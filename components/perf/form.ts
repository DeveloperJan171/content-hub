// Helpers shared by the Performance forms.
import { parseNum, PerfData, Period } from "@/lib/perf";

export type SectionProps = { data: PerfData; canEdit: boolean; reload: () => Promise<void>; period: Period };

export const txt = (v: string | number | null | undefined) => (v == null ? "" : String(v));
export const orNull = (s: string) => (s.trim() === "" ? null : s.trim());

/**
 * Turns the typed numbers into values for saving. A blank box becomes null (not entered), never 0.
 * Returns an error message when something isn't a valid number.
 */
export function readNumbers(form: Record<string, string>, fields: { key: string; label: string; decimals?: boolean; negative?: boolean }[]) {
  const out: Record<string, number | null> = {};
  for (const f of fields) {
    const n = parseNum(form[f.key] ?? "", f);
    if (Number.isNaN(n)) return { error: `“${f.label}” must be ${f.negative ? "a whole number" : f.decimals ? "a number like 25 or 25.50" : "a whole number"}${f.negative ? "" : " (0 or more)"}. Leave it blank if you don't know it.` };
    out[f.key] = n;
  }
  return { values: out };
}

