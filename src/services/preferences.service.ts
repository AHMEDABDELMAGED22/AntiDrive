import { createClient } from "@/lib/supabase/server";

/**
 * Whether this user asked to hide their own grades on screen. Display only:
 * nothing is deleted and no grade or rank calculation changes.
 */
export async function getHideGrades(userId: string): Promise<boolean> {
  try {
    const supabase = await createClient();
    const { data, error } = await supabase
      .from("user_preferences")
      .select("hide_grades")
      .eq("user_id", userId)
      .maybeSingle();
    if (error || !data) return false;
    return Boolean(data.hide_grades);
  } catch {
    // A missing table or a read error must never break the grades page.
    return false;
  }
}
