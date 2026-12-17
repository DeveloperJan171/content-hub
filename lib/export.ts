// Turns the calendar into an Excel file or CSV. The post columns match the import, so a file you export can be imported again.
import type { Post, Reel } from "@/lib/types";
import { toCsv, downloadCsv } from "@/lib/perf";

const POST_COLUMNS = ["Post #", "Date", "Time slot", "Status", "Opening line", "Direction for Alex", "Theme", "Format", "Call to action",
  "Academy pathway", "Approval from Barbara", "Posting material", "Other materials", "Facebook caption", "Instagram caption", "LinkedIn caption", "Substack caption"];
const REEL_COLUMNS = ["Title", "Date", "Status", "Approval", "Link", "Length (seconds)", "Facebook caption", "Instagram caption", "LinkedIn caption", "YouTube caption"];

const cap = (list: { platform: string; body: string }[], platform: string) => list.find((c) => c.platform === platform)?.body ?? "";

export function postRows(posts: Post[]): string[][] {
  return [...posts].sort((a, b) => a.post_date.localeCompare(b.post_date) || a.post_number - b.post_number).map((p) => {
    const mats = [...p.materials].sort((a, b) => a.position - b.position).filter((m) => m.url);
    return [String(p.post_number), p.post_date, p.time_slot, p.status, p.opening_line, p.direction, p.theme ?? "", p.format ?? "", p.call_to_action,
      p.pathway ?? "", p.approval, mats[0]?.url ?? "", mats.slice(1).map((m) => `${m.label}: ${m.url}`).join("\n"),
      cap(p.captions, "Facebook"), cap(p.captions, "Instagram"), cap(p.captions, "LinkedIn"), cap(p.captions, "Substack")];
  });
}
export function reelRows(reels: Reel[]): string[][] {
  return [...reels].sort((a, b) => (a.planned_date ?? "9").localeCompare(b.planned_date ?? "9")).map((r) => [
    r.title, r.planned_date ?? "", r.status, r.approval, r.url ?? "", r.length_seconds == null ? "" : String(r.length_seconds),
    cap(r.reel_captions, "Facebook"), cap(r.reel_captions, "Instagram"), cap(r.reel_captions, "LinkedIn"), cap(r.reel_captions, "YouTube")]);
}

const stamp = () => new Date().toISOString().slice(0, 10);

export function exportCsv(posts: Post[]) {
  const rows = postRows(posts);
  downloadCsv(`content-hub-posts-${stamp()}.csv`, toCsv(rows, POST_COLUMNS.map((label, i) => ({ label, value: (r: string[]) => r[i] }))));
}

export async function exportExcel(posts: Post[], reels: Reel[]) {
  const { default: ExcelJS } = await import("exceljs");
  const wb = new ExcelJS.Workbook();
  const add = (name: string, columns: string[], rows: string[][]) => {
    const ws = wb.addWorksheet(name);
    ws.columns = columns.map((header) => ({ header, width: /caption|line|Direction|Call|Other/.test(header) ? 40 : 18 }));
    ws.addRows(rows);
    ws.getRow(1).font = { bold: true };
    ws.views = [{ state: "frozen", ySplit: 1 }];
    ws.eachRow((row) => row.eachCell((c) => { c.alignment = { wrapText: true, vertical: "top" }; }));
  };
  add("Posts", POST_COLUMNS, postRows(posts));
  add("Reels", REEL_COLUMNS, reelRows(reels));
  const buffer = await wb.xlsx.writeBuffer();
  const url = URL.createObjectURL(new Blob([buffer], { type: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" }));
  const a = document.createElement("a");
  a.href = url; a.download = `content-hub-${stamp()}.xlsx`;
  document.body.appendChild(a); a.click(); a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}
