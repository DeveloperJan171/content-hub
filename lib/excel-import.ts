// Reads the marketing plan spreadsheet and turns each row into a post.
// Used now to create the starting data, and later by the "Import Excel" button.
import ExcelJS from "exceljs";

export const PLATFORMS = ["Facebook", "Instagram", "LinkedIn", "Substack"] as const;
export type Platform = (typeof PLATFORMS)[number];

export type ImportedPost = {
  post_number: number | null; // blank in the sheet = numbered automatically
  post_date: string; // YYYY-MM-DD
  time_slot: "Morning" | "Afternoon" | "Evening";
  status: string;
  opening_line: string;
  direction: string;
  theme: string | null;
  format: string | null;
  call_to_action: string;
  pathway: string | null;
  approval: "Pending" | "Approved" | "Changes requested";
  materials: { label: string; url: string }[];
  captions: Partial<Record<Platform, string>>;
};

/** Plain text of a cell, whether it holds text, a link, styled text or a formula. */
function text(value: ExcelJS.CellValue): string {
  if (value === null || value === undefined) return "";
  if (value instanceof Date) return value.toISOString().slice(0, 10);
  if (typeof value === "object") {
    if ("richText" in value) return value.richText.map((r) => r.text).join("").trim();
    if ("text" in value) return text(value.text as ExcelJS.CellValue); // link cell
    if ("result" in value) return text(value.result as ExcelJS.CellValue); // formula
    return "";
  }
  return String(value).replace(/\r\n/g, "\n").trim();
}

function approvalFrom(value: string): ImportedPost["approval"] {
  const v = value.toLowerCase();
  if (v === "true" || v === "approved") return "Approved"; // ticked checkbox
  if (v === "changes requested") return "Changes requested";
  return "Pending";
}

export async function readPlan(workbook: ExcelJS.Workbook): Promise<ImportedPost[]> {
  const sheet = workbook.worksheets[0];

  // Find columns by their heading, so reordering them in Excel is harmless.
  const column: Record<string, number> = {};
  sheet.getRow(1).eachCell((cell, i) => (column[text(cell.value).toLowerCase()] = i));
  if (!column["date"]) throw new Error(`The spreadsheet needs a "date" column.`);

  const posts: ImportedPost[] = [];
  sheet.eachRow((row, rowNumber) => {
    if (rowNumber === 1) return;
    const cell = (name: string) => (column[name] ? row.getCell(column[name]) : null);
    const get = (name: string) => text(cell(name)?.value ?? null);

    const number = Number(get("post #")) || null;
    const date = get("date");
    if (!number && !date) return; // empty row
    if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) {
      throw new Error(`Row ${rowNumber}: the date is missing or not a date.`);
    }

    const direction = get("direction for alex");
    // The original sheet has no time column: the direction says "Evening post".
    const slot = get("time slot") || (/^evening post/i.test(direction) ? "Evening" : "Morning");

    const materialCell = cell("posting material");
    const materialText = get("posting material");
    const link = materialCell?.hyperlink || (/^https?:\/\//i.test(materialText) ? materialText : "");

    const captions: ImportedPost["captions"] = {};
    for (const platform of PLATFORMS) {
      const body = get(`${platform.toLowerCase()} caption`);
      if (body) captions[platform] = body;
    }

    posts.push({
      post_number: number,
      post_date: date,
      time_slot: slot as ImportedPost["time_slot"],
      status: get("status") || "Not Started",
      opening_line: get("opening line"),
      direction,
      theme: get("theme") || null,
      format: get("format") || null,
      call_to_action: get("call to action"),
      pathway: get("academy pathway") || null,
      approval: approvalFrom(get("approval from barbara")),
      materials: link ? [{ label: materialText || "Posting material", url: link }] : [],
      captions,
    });
  });
  return posts;
}
