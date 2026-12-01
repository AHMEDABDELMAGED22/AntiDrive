#!/usr/bin/env node
/**
 * One-off import of a local folder tree into Supabase Storage + the materials table.
 *
 * Usage:
 *   npm run import:materials -- ./1st-term
 *
 * Expected layout (matches the Drive folder "1st Term"):
 *   <root>/IT303 - Operating Systems/Lectures/*.pdf
 *   <root>/IT303 - Operating Systems/Sections/*.pdf
 *   <root>/IT303 - Operating Systems/Exams/*.pdf
 *
 * The script reads NEXT_PUBLIC_SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY from .env.local
 * (loaded by `node --env-file=.env.local`). It never prints the key.
 */
import fs from "node:fs";
import path from "node:path";
import { createClient } from "@supabase/supabase-js";

const BUCKET = "materials";
const MAX_BYTES = 50 * 1024 * 1024;

const SUBJECT_BY_CODE = {
  IT301: "kotlin-it301",
  IT302: "system-analysis-it302",
  IT303: "operating-systems-it303",
  IT304: "advanced-database-it304",
  IT351: "advanced-web-it351",
};

const KIND_BY_FOLDER = {
  lectures: "lecture",
  lecture: "lecture",
  sections: "section",
  section: "section",
  exams: "exam",
  exam: "exam",
  summaries: "summary",
  summary: "summary",
};

const MIME_BY_EXT = {
  ".pdf": "application/pdf",
  ".doc": "application/msword",
  ".docx": "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
  ".ppt": "application/vnd.ms-powerpoint",
  ".pptx": "application/vnd.openxmlformats-officedocument.presentationml.presentation",
  ".jpg": "image/jpeg",
  ".jpeg": "image/jpeg",
  ".png": "image/png",
  ".txt": "text/plain",
  ".sql": "text/plain",
  ".zip": "application/zip",
  ".rar": "application/vnd.rar",
};

const root = path.resolve(process.argv[2] ?? "./1st-term");
const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
const key = process.env.SUPABASE_SERVICE_ROLE_KEY;

if (!fs.existsSync(root)) {
  console.error(`Folder not found: ${root}`);
  process.exit(1);
}
if (!url || !key) {
  console.error("Missing NEXT_PUBLIC_SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY (use --env-file=.env.local)");
  process.exit(1);
}

const supabase = createClient(url, key, { auth: { persistSession: false } });

function walk(dir) {
  const out = [];
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (entry.name.startsWith(".") || entry.name === "node_modules") continue;
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) out.push(...walk(full));
    else out.push(full);
  }
  return out;
}

function resolveTarget(file) {
  const rel = path.relative(root, file);
  const parts = rel.split(path.sep);
  const subjectDir = parts[0] ?? "";
  const code = Object.keys(SUBJECT_BY_CODE).find((candidate) => subjectDir.includes(candidate));
  if (!code) return null;

  const kindFolder = (parts[1] ?? "").toLowerCase();
  const kind = KIND_BY_FOLDER[kindFolder] ?? "lecture";
  return { slug: SUBJECT_BY_CODE[code], kind, rel };
}

async function main() {
  const files = walk(root).map((file) => ({ file, target: resolveTarget(file) }))
    .filter((item) => item.target);

  console.log(`Found ${files.length} files under ${root}`);

  const { data: subjects, error: subjectError } = await supabase
    .from("grade_subjects")
    .select("id, slug");
  if (subjectError) throw subjectError;

  const subjectIdBySlug = new Map(subjects.map((subject) => [subject.slug, subject.id]));

  let uploaded = 0;
  let skipped = 0;
  const failed = [];

  for (const { file, target } of files) {
    const { slug, kind, rel } = target;
    const subjectId = subjectIdBySlug.get(slug);
    const size = fs.statSync(file).size;

    if (!subjectId) {
      failed.push({ file: rel, reason: "subject not found in grade_subjects" });
      continue;
    }
    if (size > MAX_BYTES) {
      skipped += 1;
      console.log(`skip (too big ${Math.round(size / 1024 / 1024)}MB): ${rel}`);
      continue;
    }

    const title = path.basename(file, path.extname(file)).replace(/[_]+/g, " ").trim();
    const safeName = path.basename(file).replace(/[^\w.\-]+/g, "_");
    const storagePath = `${slug}/${kind}/${safeName}`;

    const { data: existing } = await supabase
      .from("materials")
      .select("id")
      .eq("subject_id", subjectId)
      .eq("storage_path", storagePath)
      .maybeSingle();

    if (existing) {
      skipped += 1;
      continue;
    }

    const ext = path.extname(file).toLowerCase();
    const { error: uploadError } = await supabase.storage
      .from(BUCKET)
      .upload(storagePath, fs.readFileSync(file), {
        contentType: MIME_BY_EXT[ext] ?? "application/octet-stream",
        upsert: false,
      });

    if (uploadError) {
      failed.push({ file: rel, reason: uploadError.message });
      continue;
    }

    const { error: insertError } = await supabase.from("materials").insert({
      subject_id: subjectId,
      kind,
      title,
      storage_path: storagePath,
      mime_type: MIME_BY_EXT[ext] ?? "application/octet-stream",
      size_bytes: size,
      sort_order: Number((title.match(/\d+/) ?? ["0"])[0]) || 0,
    });

    if (insertError) {
      failed.push({ file: rel, reason: insertError.message });
      continue;
    }

    uploaded += 1;
    console.log(`ok ${uploaded}/${files.length}: ${rel}`);
  }

  console.log(`\nDone. uploaded=${uploaded} skipped=${skipped} failed=${failed.length}`);
  if (failed.length) {
    console.log("Failures:");
    for (const item of failed.slice(0, 30)) console.log(` - ${item.file}: ${item.reason}`);
  }
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
