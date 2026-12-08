// Turns the spreadsheet + reel list into supabase/seed.sql (the starting data).
// Usage: node --experimental-strip-types scripts/make-seed.ts "path/to/plan.xlsx"
import { readFileSync, writeFileSync } from "node:fs";
import ExcelJS from "exceljs";
import { readPlan } from "../lib/excel-import.ts";

// Safely quote a value for SQL.
const q = (v: string | number | null) =>
  v === null ? "null" : typeof v === "number" ? String(v) : `'${v.replace(/'/g, "''")}'`;

const workbook = new ExcelJS.Workbook();
await workbook.xlsx.readFile(process.argv[2]);
const posts = await readPlan(workbook);
const reels = readFileSync("data/reels.csv", "utf8").trim().split("\n").slice(1)
  .map((line) => line.split(","));

const sql: string[] = [
  `-- Starting data: ${posts.length} posts and ${reels.length} reels.`,
  "-- Run ONCE, after schema.sql. Running it again does not overwrite your",
  "-- edits, but it does bring back posts you have deleted.",
  "begin;",
];

for (const p of posts) {
  // Captions and materials are only filled in for posts created by this run.
  const body: string[] = [
    `insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)`,
    `values (${[p.post_number, p.post_date, p.time_slot, p.status, p.opening_line, p.direction,
      p.theme, p.format, p.call_to_action, p.pathway, p.approval].map(q).join(", ")})`,
    `on conflict (post_number) do nothing returning id into new_id;`,
    `if new_id is not null then`,
  ];
  for (const [platform, caption] of Object.entries(p.captions)) {
    body.push(`  update public.captions set body = ${q(caption)} where post_id = new_id and platform = ${q(platform)};`);
  }
  p.materials.forEach((m, i) => {
    body.push(`  insert into public.materials (post_id, label, url, position) values (new_id, ${q(m.label)}, ${q(m.url)}, ${i});`);
  });
  body.push("  null;", "end if;");
  sql.push(`do $post$ declare new_id uuid; begin`, ...body, `end $post$;`);
}

for (const [date, name] of reels) {
  sql.push(`insert into public.reels (title, planned_date) select ${q(name.replace(/_/g, " "))}, ${q(date)} where not exists (select 1 from public.reels where title = ${q(name.replace(/_/g, " "))});`);
}

sql.push("commit;", "",
  "-- A quick check: you should see 51 posts and 21 reels.",
  "select (select count(*) from public.posts) as posts, (select count(*) from public.reels) as reels;");

writeFileSync("supabase/seed.sql", sql.join("\n") + "\n");
console.log(`Wrote supabase/seed.sql: ${posts.length} posts, ${reels.length} reels`);
