import { createServerClient } from "@supabase/ssr";
import { NextResponse } from "next/server";
import { cookies } from "next/headers";
import type { EmailOtpType } from "@supabase/supabase-js";

/**
 * Handles email links that carry a token_hash instead of a PKCE code.
 *
 * The PKCE code flow only works in the browser that asked for the link, because the
 * code verifier lives in that browser's storage. A recovery link opened on another
 * device (a phone, a different browser) has no verifier, so it fails and the student
 * just sees the sign-in page. Verifying the token_hash here makes the link work anywhere.
 */
export async function GET(request: Request) {
  const { searchParams, origin } = new URL(request.url);
  const tokenHash = searchParams.get("token_hash");
  const type = searchParams.get("type") as EmailOtpType | null;
  const nextParam = searchParams.get("next");
  const next = nextParam ?? (type === "recovery" ? "/update-password" : "/dashboard");

  if (tokenHash && type) {
    try {
      const cookieStore = await cookies();
      const supabase = createServerClient(
        process.env.NEXT_PUBLIC_SUPABASE_URL!,
        process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
        {
          cookies: {
            getAll() {
              return cookieStore.getAll();
            },
            setAll(cookiesToSet) {
              try {
                cookiesToSet.forEach(({ name, value, options }) =>
                  cookieStore.set(name, value, options),
                );
              } catch {
                // Called from a context that cannot set cookies; the middleware refreshes the session.
              }
            },
          },
        },
      );

      const { error } = await supabase.auth.verifyOtp({ type, token_hash: tokenHash });
      if (!error) {
        return NextResponse.redirect(`${origin}${next}`);
      }
    } catch {
      // Fall through to the expired-link message instead of showing a 500 to the student.
    }
  }

  const reason = type === "recovery" ? "recovery" : "auth";
  return NextResponse.redirect(`${origin}/reset-password?error=${reason}_link_expired`);
}
