"use server";

import { revalidatePath } from "next/cache";
import { requireAdmin, requireAuth } from "@/services/auth.service";
import * as materialService from "@/services/material.service";
import {
  createLessonSchema,
  createMaterialSchema,
  deleteLessonSchema,
  deleteMaterialSchema,
  uploadMaterialSchema,
} from "@/lib/validators/material";
import { MAX_MATERIAL_FILE_SIZE } from "@/lib/constants";

function refresh(subjectSlug?: string) {
  revalidatePath("/materials");
  revalidatePath("/admin/materials");
  if (subjectSlug) revalidatePath(`/materials/${subjectSlug}`);
}

export async function createLessonAction(formData: FormData) {
  await requireAdmin();

  const parsed = createLessonSchema.safeParse({
    subject_id: formData.get("subject_id") as string,
    number: (formData.get("number") as string) || "1",
    code: (formData.get("code") as string) || "",
    title: formData.get("title") as string,
    summary_md: (formData.get("summary_md") as string) || "",
    video_url: (formData.get("video_url") as string) || "",
  });

  if (!parsed.success) return { error: parsed.error.issues[0].message };

  try {
    await materialService.createLesson({
      subject_id: parsed.data.subject_id,
      number: parsed.data.number,
      code: parsed.data.code || null,
      title: parsed.data.title,
      summary_md: parsed.data.summary_md,
      video_url: parsed.data.video_url,
    });
    refresh();
    return { success: true };
  } catch (e: unknown) {
    return { error: e instanceof Error ? e.message : "Could not create lesson" };
  }
}

export async function deleteLessonAction(formData: FormData) {
  await requireAdmin();

  const parsed = deleteLessonSchema.safeParse({
    lesson_id: formData.get("lesson_id") as string,
  });
  if (!parsed.success) return { error: parsed.error.issues[0].message };

  try {
    await materialService.deleteLesson(parsed.data.lesson_id);
    refresh();
    return { success: true };
  } catch (e: unknown) {
    return { error: e instanceof Error ? e.message : "Could not delete lesson" };
  }
}

export async function uploadMaterialAction(formData: FormData) {
  const { user } = await requireAdmin();

  const parsed = uploadMaterialSchema.safeParse({
    subject_id: formData.get("subject_id") as string,
    lesson_id: (formData.get("lesson_id") as string) || "",
    kind: formData.get("kind") as string,
    title: formData.get("title") as string,
    description: (formData.get("description") as string) || "",
    sort_order: (formData.get("sort_order") as string) || "0",
  });

  if (!parsed.success) return { error: parsed.error.issues[0].message };

  const file = formData.get("file") as File | null;
  if (!file || file.size === 0) return { error: "Choose a file to upload" };
  if (file.size > MAX_MATERIAL_FILE_SIZE) {
    return { error: `File is larger than ${MAX_MATERIAL_FILE_SIZE / 1024 / 1024}MB` };
  }

  try {
    const subject = await materialService.getSubjectBySlug(
      (formData.get("subject_slug") as string) || ""
    );

    const uploaded = await materialService.uploadMaterialFile({
      subjectSlug: subject?.slug ?? parsed.data.subject_id,
      kind: parsed.data.kind,
      file,
    });

    await materialService.createMaterial({
      subject_id: parsed.data.subject_id,
      lesson_id: parsed.data.lesson_id,
      kind: parsed.data.kind,
      title: parsed.data.title,
      description: parsed.data.description,
      sort_order: parsed.data.sort_order ?? 0,
      storage_path: uploaded.storage_path,
      mime_type: uploaded.mime_type,
      size_bytes: uploaded.size_bytes,
      created_by: user.id,
    });

    refresh(subject?.slug);
    return { success: true };
  } catch (e: unknown) {
    return { error: e instanceof Error ? e.message : "Upload failed" };
  }
}

export async function addMaterialLinkAction(formData: FormData) {
  const { user } = await requireAdmin();

  const parsed = createMaterialSchema.safeParse({
    subject_id: formData.get("subject_id") as string,
    lesson_id: (formData.get("lesson_id") as string) || "",
    kind: formData.get("kind") as string,
    title: formData.get("title") as string,
    description: (formData.get("description") as string) || "",
    external_url: (formData.get("external_url") as string) || "",
    body_md: (formData.get("body_md") as string) || "",
    sort_order: (formData.get("sort_order") as string) || "0",
  });

  if (!parsed.success) return { error: parsed.error.issues[0].message };

  try {
    await materialService.createMaterial({
      subject_id: parsed.data.subject_id,
      lesson_id: parsed.data.lesson_id,
      kind: parsed.data.kind,
      title: parsed.data.title,
      description: parsed.data.description,
      external_url: parsed.data.external_url,
      body_md: parsed.data.body_md,
      sort_order: parsed.data.sort_order ?? 0,
      created_by: user.id,
    });

    refresh();
    return { success: true };
  } catch (e: unknown) {
    return { error: e instanceof Error ? e.message : "Could not save material" };
  }
}

export async function deleteMaterialAction(formData: FormData) {
  await requireAdmin();

  const parsed = deleteMaterialSchema.safeParse({
    material_id: formData.get("material_id") as string,
  });
  if (!parsed.success) return { error: parsed.error.issues[0].message };

  try {
    await materialService.deleteMaterial(parsed.data.material_id);
    refresh();
    return { success: true };
  } catch (e: unknown) {
    return { error: e instanceof Error ? e.message : "Delete failed" };
  }
}

export async function getMaterialUrlAction(materialId: string) {
  await requireAuth();
  const url = await materialService.getMaterialDownloadUrl(materialId);
  if (!url) return { error: "File is not available" };
  return { url };
}
