import { cache } from "react";
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { DEMO_PROFILE, isDemoMode } from "@/lib/demo";
import type { Profile } from "@/lib/types";

/**
 * Get the current authenticated user. Returns null if not logged in.
 */
export const getUser = cache(async () => {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  return user;
});

/**
 * Require authentication. Redirects to login if not authenticated.
 */
export async function requireAuth() {
  const user = await getUser();
  if (!user) {
    redirect("/login");
  }
  return user;
}

/**
 * Get user profile from database
 */
export const getUserProfile = cache(async (userId: string): Promise<Profile | null> => {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("profiles")
    .select("*")
    .eq("id", userId)
    .single();

  if (error || !data) return null;
  return data as Profile;
});

/**
 * Require authentication and return profile
 */
export const requireAuthWithProfile = cache(async () => {
  if (isDemoMode()) {
    return {
      user: { id: DEMO_PROFILE.id, email: "demo@antidrive.local" } as unknown as Awaited<
        ReturnType<typeof requireAuth>
      >,
      profile: DEMO_PROFILE,
    };
  }

  const user = await requireAuth();
  const profile = await getUserProfile(user.id);
  if (!profile) {
    redirect("/login");
  }
  return { user, profile };
});

/**
 * Require admin role. Redirects to dashboard if not admin.
 */
export async function requireAdmin() {
  const { user, profile } = await requireAuthWithProfile();
  if (profile.role !== "admin") {
    redirect("/dashboard");
  }
  return { user, profile };
}

/**
 * Check if user is admin (non-redirecting)
 */
export async function isAdmin(userId: string): Promise<boolean> {
  const profile = await getUserProfile(userId);
  return profile?.role === "admin";
}
