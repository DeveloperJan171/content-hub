// Shared lists, types and helpers for the Performance page.
// Rule used everywhere: a blank (null) means "not known". It is never counted as zero.

export const PLATFORMS = ["Facebook", "Instagram", "LinkedIn", "Substack", "YouTube"] as const;
export const GROUP_PLATFORMS = ["Facebook", "LinkedIn"] as const;
export const SOURCE_PLATFORMS = [...PLATFORMS, "Website", "Referral", "Other"] as const;
export const CONTENT_TYPES = ["post", "reel", "video", "article", "newsletter"] as const;
export const CAMPAIGN_STATUSES = ["planned", "active", "completed", "paused"] as const;
export const DECISIONS = ["rerun", "revise", "test_again", "do_not_rerun"] as const;
export const MEMBERSHIP = ["researching", "requested", "joined", "declined", "excluded"] as const;
export const ACTIVITY = ["active", "quiet", "inactive", "unknown"] as const;
export const PROMO = ["yes", "no", "unknown"] as const;
export const LEAD_STATUSES = ["new", "contacted", "follow_up", "converted", "not_proceeding"] as const;
export const SOURCE_TYPES = ["platform", "group", "post", "ad", "other"] as const;

export const LABEL: Record<string, string> = {
  rerun: "Rerun", revise: "Revise", test_again: "Test again", do_not_rerun: "Do not rerun",
  planned: "Planned", active: "Active", completed: "Completed", paused: "Paused",
  researching: "Researching", requested: "Requested", joined: "Joined", declined: "Declined",
  excluded: "Excluded / Do not post",
  quiet: "Quiet", inactive: "Inactive", unknown: "Unknown", yes: "Yes", no: "No",
  new: "New", contacted: "Contacted", follow_up: "Follow-up", converted: "Converted", not_proceeding: "Not proceeding",
  platform: "Social platform", group: "Group", post: "Post", ad: "Ad", other: "Other",
  reel: "Reel", video: "Video", article: "Article", newsletter: "Newsletter",
};
export const label = (v: string | null | undefined) => (v ? LABEL[v] ?? v : "");

// Line colours for the charts. The legend always carries the names too.
export const PLATFORM_COLOR: Record<string, string> = {
  Facebook: "#2f6fe4", Instagram: "#d6336c", LinkedIn: "#0f9d8f", Substack: "#f08a24", YouTube: "#d93025",
};

export type Stat = {
  id: string; platform: string; period_type: "week" | "month"; period_start: string; period_end: string;
  total_followers: number | null; new_followers: number | null; reach: number | null; impressions: number | null;
  views: number | null; engagement: number | null; link_clicks: number | null; page_visits: number | null;
  inquiries: number | null; notes: string | null;
};
export type ContentRow = {
  id: string; title: string; platform: string; content_type: string; published_on: string | null;
  reach: number | null; impressions: number | null; views: number | null; engagement: number | null;
  clicks: number | null; inquiries: number | null; notes: string | null;
};
export type Campaign = {
  id: string; name: string; platform: string; start_date: string | null; end_date: string | null;
  budget: number | null; spend: number | null; reach: number | null; impressions: number | null; views: number | null;
  link_clicks: number | null; conversations: number | null; inquiries: number | null; qualified_leads: number | null;
  status: string; decision: string | null; notes: string | null;
};
export type Group = {
  id: string; name: string; platform: string; url: string | null; audience: string | null; member_count: number | null;
  rules: string | null; promo_allowed: string; membership_status: string; activity_status: string;
  last_post_date: string | null; engagement: number | null; inquiries_received: number | null; notes: string | null;
};
export type Lead = {
  id: string; contact_name: string; received_on: string; source_type: string; source_platform: string | null;
  campaign_id: string | null; group_id: string | null; content_id: string | null; source_detail: string | null;
  service: string | null; details: string | null; status: string; follow_up_on: string | null; notes: string | null;
};
export type PerfData = { stats: Stat[]; content: ContentRow[]; campaigns: Campaign[]; groups: Group[]; leads: Lead[] };

// ---------- dates (kept as YYYY-MM-DD text so time zones can't shift them) ----------

const p2 = (n: number) => String(n).padStart(2, "0");
export const ymd = (d: Date) => `${d.getFullYear()}-${p2(d.getMonth() + 1)}-${p2(d.getDate())}`;
export const parseDay = (s: string) => { const [y, m, d] = s.split("-").map(Number); return new Date(y, m - 1, d); };
export const today = () => ymd(new Date());
const addDays = (s: string, n: number) => { const d = parseDay(s); d.setDate(d.getDate() + n); return ymd(d); };

export type PeriodType = "week" | "month";
export type Period = { type: PeriodType; start: string; end: string };

/** The week (Sunday to Saturday, like the calendar) or month that contains a day. */
export function periodFor(type: PeriodType, day: string): Period {
  const d = parseDay(day);
  if (type === "week") { const start = addDays(day, -d.getDay()); return { type, start, end: addDays(start, 6) }; }
  return { type, start: ymd(new Date(d.getFullYear(), d.getMonth(), 1)), end: ymd(new Date(d.getFullYear(), d.getMonth() + 1, 0)) };
}
export function shiftPeriod(p: Period, n: number): Period {
  if (p.type === "week") return periodFor("week", addDays(p.start, 7 * n));
  const d = parseDay(p.start);
  return periodFor("month", ymd(new Date(d.getFullYear(), d.getMonth() + n, 1)));
}
const MONTH = (d: Date, long = false) => d.toLocaleDateString("en-US", { month: long ? "long" : "short" });
export function periodLabel(p: Period) {
  const a = parseDay(p.start), b = parseDay(p.end);
  if (p.type === "month") return `${MONTH(a, true)} ${a.getFullYear()}`;
  const sameMonth = a.getMonth() === b.getMonth();
  return `${MONTH(a)} ${a.getDate()} – ${sameMonth ? "" : MONTH(b) + " "}${b.getDate()}, ${b.getFullYear()}`;
}
export function shortLabel(p: Period) {
  const a = parseDay(p.start);
  return p.type === "month" ? `${MONTH(a)} ${String(a.getFullYear()).slice(2)}` : `${MONTH(a)} ${a.getDate()}`;
}
export const inPeriod = (day: string | null | undefined, p: Period) => !!day && day >= p.start && day <= p.end;
export function niceDate(s: string | null | undefined) {
  return s ? parseDay(s).toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric" }) : "";
}

// ---------- numbers: blank is not zero ----------

export type Num = number | null | undefined;
/** Adds up the numbers that were entered. Returns null when none were, so "no data" never shows as 0. */
export function sum(values: Num[]): number | null {
  const known = values.filter((v): v is number => typeof v === "number");
  return known.length ? known.reduce((a, b) => a + b, 0) : null;
}
export const fmt = (n: Num) => (typeof n === "number" ? n.toLocaleString("en-US") : "—");
export const money = (n: Num) => (typeof n === "number" ? n.toLocaleString("en-US", { style: "currency", currency: "USD" }) : "—");
/** a ÷ b, only when both were entered and b is above zero. */
export const ratio = (a: Num, b: Num): number | null => (typeof a === "number" && typeof b === "number" && b > 0 ? a / b : null);

/** Cost figures, worked out only when the needed numbers are there. */
export const costs = (c: Campaign) => ({
  perConversation: ratio(c.spend, c.conversations),
  perInquiry: ratio(c.spend, c.inquiries),
  perLead: ratio(c.spend, c.qualified_leads),
});

/** Turns what was typed in a box into a number, null (blank), or NaN (not a valid number). */
export function parseNum(text: string, opts: { decimals?: boolean; negative?: boolean } = {}): number | null {
  const t = text.trim().replace(/,/g, "").replace(/^\$/, "");
  if (t === "") return null;
  const ok = (opts.decimals ? /^-?\d+(\.\d{1,2})?$/ : /^-?\d+$/).test(t);
  const n = Number(t);
  if (!ok || Number.isNaN(n) || (!opts.negative && n < 0)) return NaN;
  return n;
}

// ---------- which social numbers belong to a period ----------

export const STAT_METRICS = [
  { key: "total_followers", label: "Total followers" },
  { key: "new_followers", label: "New followers" },
  { key: "reach", label: "Reach" },
  { key: "impressions", label: "Impressions" },
  { key: "views", label: "Views" },
  { key: "engagement", label: "Engagement" },
  { key: "link_clicks", label: "Link clicks" },
  { key: "page_visits", label: "Profile or page visits" },
  { key: "inquiries", label: "Inquiries generated" },
] as const;
export type StatKey = (typeof STAT_METRICS)[number]["key"];

/**
 * The entries to use for one platform in one period. An entry for exactly that week or month wins.
 * Otherwise weekly entries that fall fully inside a month are added together.
 */
export function statsInPeriod(stats: Stat[], platform: string, p: Period): Stat[] {
  const mine = stats.filter((s) => s.platform === platform);
  const exact = mine.filter((s) => s.period_type === p.type && s.period_start === p.start);
  if (exact.length) return exact;
  return mine.filter((s) => s.period_start >= p.start && s.period_end <= p.end);
}

/** One number for a platform in a period. Follower totals use the latest figure; other numbers are added up. */
export function metricFor(stats: Stat[], platform: string, p: Period, key: StatKey): number | null {
  const rows = statsInPeriod(stats, platform, p);
  if (key === "total_followers") {
    const known = rows.filter((r) => r.total_followers != null).sort((a, b) => a.period_end.localeCompare(b.period_end));
    return known.length ? known[known.length - 1].total_followers : null;
  }
  return sum(rows.map((r) => r[key]));
}

/** The latest follower total on or before a date, for each platform that has one. */
export function latestFollowers(stats: Stat[], asOf: string) {
  const out: { platform: string; value: number; date: string }[] = [];
  for (const platform of PLATFORMS) {
    const rows = stats.filter((s) => s.platform === platform && s.total_followers != null && s.period_end <= asOf)
      .sort((a, b) => a.period_end.localeCompare(b.period_end));
    const last = rows[rows.length - 1];
    if (last) out.push({ platform, value: last.total_followers as number, date: last.period_end });
  }
  return out;
}

// ---------- CSV ----------

export type CsvColumn<T> = { label: string; value: (row: T) => string | number | null | undefined };

export function toCsv<T>(rows: T[], columns: CsvColumn<T>[]) {
  const cell = (v: string | number | null | undefined) => {
    if (v == null) return ""; // blank stays blank
    let s = String(v);
    if (typeof v === "string" && /^[=+\-@\t\r]/.test(s)) s = `'${s}`; // stops spreadsheets running typed text as a formula
    return /[",\n\r]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
  };
  return [columns.map((c) => cell(c.label)).join(","), ...rows.map((r) => columns.map((c) => cell(c.value(r))).join(","))].join("\r\n");
}

export function downloadCsv(filename: string, csv: string) {
  const url = URL.createObjectURL(new Blob(["\ufeff" + csv], { type: "text/csv;charset=utf-8" }));
  const a = document.createElement("a");
  a.href = url; a.download = filename;
  document.body.appendChild(a); a.click(); a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}
