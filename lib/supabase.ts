import { createClient } from "@supabase/supabase-js";

// These two values come from your Supabase project (set them in Vercel).
// They are safe to be public: the database rules decide what each person can do.
const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

export const supabase = url && key ? createClient(url, key) : null;
