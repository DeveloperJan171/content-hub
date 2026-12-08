import { createClient, SupabaseClient } from "@supabase/supabase-js";

// These values come from your Supabase project (set them in Vercel).
// They are safe to be public: the database rules decide what each person can do.
const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

// The two sign-ins are kept apart, so switching editing off returns you to the
// private-link view without signing in again.
export const adminDb = url && key ? createClient(url, key) : null;
export const linkDb = url && key ? createClient(url, key, { auth: { storageKey: "content-hub-link" } }) : null;

/** The connection the screens use right now. */
export let supabase: SupabaseClient | null = linkDb;
export function setConnection(db: SupabaseClient | null) { supabase = db; }

export const ADMIN_EMAIL = process.env.NEXT_PUBLIC_ADMIN_EMAIL ?? "";
export const CLIENT_EMAIL = "barbara@example.com"; // the account behind the private link
