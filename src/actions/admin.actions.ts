"use server";

import { requireAdmin } from "@/services/auth.service";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { revalidatePath } from "next/cache";
import { randomBytes } from "crypto";

export async function getAllUsersAction() {
  await requireAdmin();
  const supabase = await createClient();
  
  const { data: users, error } = await supabase
    .from("profiles")
    .select("*, workspaces(id, name)")
    .order("created_at", { ascending: false });
    
  if (error) return { error: error.message };

  const { data: links, error: linksError } = await supabase
    .from("user_grade_links")
    .select("user_id, student_code");

  const linksMap = new Map((links || []).map((link) => [link.user_id, link.student_code]));

  const usersWithCode = (users || []).map((user) => ({
    ...user,
    student_code: linksMap.get(user.id) || null,
  }));

  return { users: usersWithCode };
}

export async function toggleUserActiveAction(formData: FormData) {
  await requireAdmin();
  const userId = formData.get("user_id") as string;
  const isActive = formData.get("is_active") === "true";
  const adminClient = createAdminClient();
  const { error } = await adminClient.from("profiles").update({ is_active: !isActive }).eq("id", userId);
  if (error) return { error: error.message };
  revalidatePath("/admin");
  return { success: true };
}

export async function getAllActivityAction(limit = 50) {
  await requireAdmin();
  const supabase = await createClient();
  const { data, error } = await supabase.from("activity_logs").select("*, profiles(full_name)").order("created_at", { ascending: false }).limit(limit);
  if (error) return { error: error.message };
  return { activities: data };
}

export async function deleteUserAction(formData: FormData) {
  const { user } = await requireAdmin();
  const targetUserId = formData.get("user_id") as string;
  
  if (!targetUserId) return { error: "User ID is required" };
  if (user.id === targetUserId) return { error: "You cannot delete your own account" };
  
  try {
    const { deleteUserAccount } = await import("@/services/admin.service");
    await deleteUserAccount(targetUserId);
    revalidatePath("/admin");
    return { success: true };
  } catch (e: unknown) {
    return { error: e instanceof Error ? e.message : "Failed to delete user" };
  }
}

export async function getAllUploadedFilesAction() {
  await requireAdmin();
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("files")
    .select("owner_id, name, size_bytes, created_at")
    .order("created_at", { ascending: false });
  if (error) return { error: error.message };
  return { files: data };
}

export async function toggleSystemSettingAction(formData: FormData) {
  await requireAdmin();
  const key = formData.get("key") as string;
  const value = formData.get("value") === "true";
  
  try {
    const { updateSystemSetting } = await import("@/services/admin.service");
    await updateSystemSetting(key, value);
    revalidatePath("/admin");
    revalidatePath("/grades"); // Revalidate grades page so students see changes immediately
    return { success: true };
  } catch (e: unknown) {
    return { error: e instanceof Error ? e.message : "Failed to update setting" };
  }
}

/**
 * Search students by code or name for the admin password reset tool.
 * Each result says whether a login account is linked to that student code.
 */
export async function searchStudentsForResetAction(query: string) {
  await requireAdmin();
  const q = (query || "").trim();
  if (q.length < 2) return { students: [] as ResetSearchResult[] };

  const adminClient = createAdminClient();
  const isCode = /^[0-9]+$/.test(q);
  let builder = adminClient
    .from("students")
    .select("student_code, canonical_name")
    .limit(20);
  builder = isCode
    ? builder.ilike("student_code", `%${q}%`)
    : builder.ilike("canonical_name", `%${q}%`);

  const { data: students, error } = await builder;
  if (error) return { error: error.message };
  if (!students || students.length === 0) return { students: [] as ResetSearchResult[] };

  const codes = students.map((s) => s.student_code);
  const { data: links } = await adminClient
    .from("user_grade_links")
    .select("student_code, user_id")
    .in("student_code", codes);

  const linkMap = new Map((links || []).map((l) => [l.student_code, l.user_id]));

  const results: ResetSearchResult[] = await Promise.all(
    students.map(async (s) => {
      const userId = linkMap.get(s.student_code) || null;
      let email: string | null = null;
      if (userId) {
        const { data } = await adminClient.auth.admin.getUserById(userId);
        email = data?.user?.email ?? null;
      }
      return { student_code: s.student_code, name: s.canonical_name, user_id: userId, email };
    })
  );

  return { students: results };
}

interface ResetSearchResult {
  student_code: string;
  name: string;
  user_id: string | null;
  email: string | null;
}

const PASSWORD_ALPHABET = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789";

function generateTempPassword(length = 10) {
  const bytes = randomBytes(length);
  let out = "";
  for (let i = 0; i < length; i++) out += PASSWORD_ALPHABET[bytes[i] % PASSWORD_ALPHABET.length];
  return out;
}

/**
 * Admin-only password reset. Sets a new password on the login account linked to a
 * student code (or a given user id) through the Supabase admin API, and returns the
 * password once so the admin can pass it to the student. No email is involved.
 */
export async function resetStudentPasswordAction(input: {
  userId?: string;
  studentCode?: string;
  password?: string;
}) {
  const { user: adminUser } = await requireAdmin();
  const adminClient = createAdminClient();

  let userId = (input.userId || "").trim();
  const studentCode = (input.studentCode || "").trim();

  if (!userId && studentCode) {
    const { data: link } = await adminClient
      .from("user_grade_links")
      .select("user_id")
      .eq("student_code", studentCode)
      .maybeSingle();
    if (!link) return { error: "No account is linked to this student code yet." };
    userId = link.user_id;
  }
  if (!userId) return { error: "Pick a student with a linked account first." };

  const typed = (input.password || "").trim();
  const password = typed || generateTempPassword();
  if (password.length < 8) return { error: "Password must be at least 8 characters." };

  const { data: target, error: getError } = await adminClient.auth.admin.getUserById(userId);
  if (getError || !target?.user) return { error: "Account not found for this student." };

  const { error } = await adminClient.auth.admin.updateUserById(userId, { password });
  if (error) return { error: `Could not reset the password: ${error.message}` };

  try {
    await adminClient.from("activity_logs").insert({
      user_id: adminUser.id,
      action: "admin.password_reset",
      target_type: "user",
      target_id: userId,
      metadata: {
        student_code: studentCode || null,
        email: target.user.email ?? null,
        generated: !typed,
      },
    });
  } catch {
    // Logging must never block the reset itself.
  }

  return {
    success: true,
    password,
    email: target.user.email ?? null,
    student_code: studentCode || null,
  };
}
