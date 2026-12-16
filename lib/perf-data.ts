// Loads and saves the Performance tables. Uses the same Supabase connection as the rest of the app.
import { useCallback, useEffect, useRef, useState } from "react";
import { supabase } from "@/lib/supabase";
import type { PerfData } from "@/lib/perf";

export const TABLES = {
  stats: "perf_platform_stats", content: "perf_content", campaigns: "perf_campaigns", groups: "perf_groups", leads: "perf_leads",
} as const;
export type TableKey = keyof typeof TABLES;

type LoadError = "" | "missing" | "failed";

export function usePerfData() {
  const [data, setData] = useState<PerfData | null>(null);
  const [role, setRole] = useState<string | null | undefined>(undefined);
  const [error, setError] = useState<LoadError>("");
  const latest = useRef(0);

  const load = useCallback(async () => {
    const mine = ++latest.current;
    const db = supabase!;
    const [r, ...res] = await Promise.all([
      db.rpc("my_role"),
      ...(Object.values(TABLES).map((t) => db.from(t).select("*"))),
    ]);
    if (mine !== latest.current) return; // a newer load is on its way
    const bad = res.find((x) => x.error);
    if (r.error || bad) {
      const text = `${bad?.error?.code ?? ""} ${bad?.error?.message ?? ""}`;
      // The tables don't exist until performance.sql has been run in Supabase.
      setError(/42P01|PGRST205|does not exist|schema cache/i.test(text) ? "missing" : "failed");
      setRole(r.data ?? null);
      return;
    }
    setError("");
    setRole(r.data);
    const [stats, content, campaigns, groups, leads] = res.map((x) => x.data ?? []);
    setData({ stats, content, campaigns, groups, leads } as PerfData);
  }, []);

  useEffect(() => {
    load();
    const wake = () => document.visibilityState === "visible" && load();
    window.addEventListener("focus", load);
    document.addEventListener("visibilitychange", wake);
    return () => { window.removeEventListener("focus", load); document.removeEventListener("visibilitychange", wake); };
  }, [load]);

  return { data, role, error, reload: load };
}

function friendly(error: { code?: string; message?: string } | null): string {
  if (!error) return "";
  if (error.code === "23505") return "There is already an entry for this platform and period. Open it from the list to change it.";
  if (error.code === "23514") return "One of the numbers isn't allowed. Numbers can't be negative, and an end date can't be before the start date.";
  if (error.code === "42501") return "You don't have permission to change this. Turn Editing on first.";
  return "That couldn't be saved. Please check your connection and try again.";
}

/** Adds (id = null) or updates a row. Returns an error message, or "" when it worked. */
export async function saveRow(table: TableKey, id: string | null, values: Record<string, unknown>): Promise<string> {
  const db = supabase!.from(TABLES[table]);
  const { data, error } = id ? await db.update(values).eq("id", id).select("id") : await db.insert(values).select("id");
  if (error) return friendly(error);
  // A change that the rules block quietly returns no rows.
  if (!data?.length) return "You don't have permission to change this. Turn Editing on first.";
  return "";
}

export async function deleteRow(table: TableKey, id: string): Promise<string> {
  const { data, error } = await supabase!.from(TABLES[table]).delete().eq("id", id).select("id");
  if (error) return friendly(error);
  if (!data?.length) return "You don't have permission to delete this. Turn Editing on first.";
  return "";
}
