"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

/**
 * Store the student's "hide my grades" choice on their account so it follows them
 * to any device. This only changes what the grades page shows them.
 */
export async function setHideGradesAction(hide: boolean) {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { error: "Not authenticated" };

  const { error } = await supabase.from("user_preferences").upsert(
    { user_id: user.id, hide_grades: hide, updated_at: new Date().toISOString() },
    { onConflict: "user_id" }
  );

  if (error) return { error: error.message };
  revalidatePath("/grades");
  return { success: true, hidden: hide };
}
