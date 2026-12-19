// Shared lists, colours and shapes used across the app.
export const STATUSES = ["Not Started", "Work in Progress", "Scheduled", "Posted"] as const;
export const SLOTS = ["Morning", "Afternoon", "Evening"] as const;
export const THEMES = ["Recognition", "Faith", "Publishing Practices", "Brand New Day", "Year-End Bridge"] as const;
export const FORMATS = ["Question graphic", "Checklist graphic", "Text post", "Story post",
  "Scripture graphic", "Short video (Barbara)", "Reel"] as const;
export const PATHWAYS = [
  "Pathway 1: The Publishing Landscape", "Pathway 2: Manuscript Foundation",
  "Pathway 3: Editing, Formatting & Production", "Pathway 4: Contracts, Rights & Red Flags",
  "Pathway 5: Building Your Author Platform", "Pathway 6: The Author Growth Blueprint",
  "Complete Academy", "Barbara to confirm"] as const;
export const APPROVALS = ["Pending", "Approved", "Changes requested"] as const;

// Theme colour = chip colour. The classes (tc-*, chip, tag, bar) live in globals.css and have light and dark versions.
export const THEME_STYLE: Record<string, { family: string }> = {
  "Recognition": { family: "tc-blue" },
  "Faith": { family: "tc-violet" },
  "Publishing Practices": { family: "tc-green" },
  "Brand New Day": { family: "tc-orange" },
  "Year-End Bridge": { family: "tc-pink" },
};
export const NO_THEME = { family: "tc-gray" };
export const themeStyle = (t: string | null) => (t && THEME_STYLE[t]) || NO_THEME;

export const STATUS_DOT: Record<string, string> = {
  "Not Started": "st-not-started", "Work in Progress": "st-progress",
  "Scheduled": "st-scheduled", "Posted": "st-posted",
};
export const STATUS_LINE: Record<string, string> = {
  "Not Started": "st-line-not-started", "Work in Progress": "st-line-progress",
  "Scheduled": "st-line-scheduled", "Posted": "st-line-posted",
};

export type Post = {
  id: string; post_number: number; post_date: string; time_slot: string; status: string;
  opening_line: string; direction: string; theme: string | null; format: string | null;
  call_to_action: string; pathway: string | null; approval: string;
  captions: { platform: string; body: string }[];
  materials: Material[];
  comments: Comment[];
};
export type Comment = { id: string; body: string; created_at: string; author: { name: string } | null };
export type Material = { id: string; label: string; url: string | null; file_path: string | null; position: number };
export type Reel = {
  id: string; title: string; url: string | null; planned_date: string | null; length_seconds: number | null;
  status: string; approval: string;
  reel_captions: { platform: string; body: string }[];
  reel_comments: Comment[];
};

/* Dates are handled as plain "YYYY-MM-DD" text so time zones can never shift a post. */
export const toKey = (d: Date) =>
  `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
export const fromKey = (k: string) => new Date(`${k}T12:00:00`);
export const niceDate = (k: string) =>
  fromKey(k).toLocaleDateString("en-US", { weekday: "short", month: "short", day: "numeric" });
export const bySlot = (a: Post, b: Post) =>
  SLOTS.indexOf(a.time_slot as never) - SLOTS.indexOf(b.time_slot as never) || a.post_number - b.post_number;
