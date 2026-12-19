// Overview tab: five headline numbers for the chosen week or month.
"use client";
import { Badge, Card, Segmented, StatCard } from "./parts";
import {
  PLATFORMS, PerfData, Period, PeriodType, fmt, inPeriod, latestFollowers, periodFor, periodLabel, shiftPeriod,
  sum, statsInPeriod, today, label,
} from "@/lib/perf";

export function PeriodBar({ period, onChange }: { period: Period; onChange: (p: Period) => void }) {
  const type = period.type;
  return (
    <div className="space-y-2 sm:flex sm:flex-wrap sm:items-center sm:gap-2 sm:space-y-0">
      <Segmented<PeriodType> label="Reporting period" value={type} onChange={(t) => onChange(periodFor(t, period.start))} className="w-full sm:w-auto"
        options={[{ value: "week", label: "Weekly" }, { value: "month", label: "Monthly" }]} />
      <div className="flex items-center gap-2">
        <button className="btn" aria-label={`Previous ${type}`} onClick={() => onChange(shiftPeriod(period, -1))}>‹</button>
        <span className="min-w-0 flex-1 text-center text-sm font-semibold sm:min-w-[10rem] sm:flex-none">{periodLabel(period)}</span>
        <button className="btn" aria-label={`Next ${type}`} onClick={() => onChange(shiftPeriod(period, 1))}>›</button>
        <button className="btn whitespace-nowrap" onClick={() => onChange(periodFor(type, today()))}>This {type}</button>
      </div>
    </div>
  );
}

export default function Overview({ data, period }: { data: PerfData; period: Period }) {
  const followers = latestFollowers(data.stats, period.end);
  const totalFollowers = followers.length ? followers.reduce((a, f) => a + f.value, 0) : null;

  const newF = sum(PLATFORMS.map((p) => sum(statsInPeriod(data.stats, p, period).map((s) => s.new_followers))));
  const reporting = PLATFORMS.filter((p) => statsInPeriod(data.stats, p, period).some((s) => s.new_followers != null)).length;

  const leads = data.leads.filter((l) => inPeriod(l.received_on, period));
  const active = data.campaigns.filter((c) => c.status === "active");

  const best = data.content
    .filter((c) => inPeriod(c.published_on, period) && c.engagement != null)
    .sort((a, b) => (b.engagement as number) - (a.engagement as number))[0];

  const anyData = data.stats.length + data.content.length + data.campaigns.length + data.groups.length + data.leads.length > 0;

  return (
    <div className="space-y-4">
      {!anyData && (
        <Card><p className="text-sm">Nothing has been entered yet. Use the tabs above to add your first numbers. Anything left blank shows as “—”, which means “not entered”, never zero.</p></Card>
      )}
      <div className="grid grid-cols-2 gap-2 sm:gap-3 lg:grid-cols-3">
        <StatCard label="Total followers and subscribers" value={fmt(totalFollowers)}
          sub={followers.length ? `${followers.length} of ${PLATFORMS.length} platforms have a total · as of ${periodLabel(period).split(" – ").pop()}` : "No follower totals entered yet"} />
        <StatCard label={`New followers this ${period.type}`} value={fmt(newF)}
          sub={newF == null ? "None entered for this period" : `${reporting} of ${PLATFORMS.length} platforms reporting`} />
        <StatCard label={`Inquiries and leads this ${period.type}`} value={leads.length}
          sub={leads.length ? `${leads.filter((l) => l.status === "converted").length} converted` : "No leads recorded in this period"} />
        <StatCard label="Active ad campaigns" value={active.length}
          sub={active.length ? active.map((c) => c.name).slice(0, 2).join(", ") + (active.length > 2 ? "…" : "") : "None running right now"} />
        <StatCard className="col-span-2" label="Best-performing content (most engagement)"
          value={best ? <span className="text-xl">{best.title}</span> : <span className="text-base font-normal text-muted">No content results entered for this period</span>}
          sub={best && <span className="flex flex-wrap items-center gap-2"><Badge tone="blue">{best.platform}</Badge><span>{label(best.content_type)}</span><span>Engagement {fmt(best.engagement)}</span><span>Reach {fmt(best.reach)}</span></span>} />
      </div>

      {followers.length > 0 && (
        <Card title="Followers by platform">
          <ul className="grid gap-2 text-sm sm:grid-cols-2 lg:grid-cols-5">
            {PLATFORMS.map((p) => {
              const f = followers.find((x) => x.platform === p);
              return <li key={p} className="rounded-xl border border-line p-3"><span className="block text-xs text-muted">{p}</span>
                <span className="text-lg font-semibold">{fmt(f?.value)}</span>
                {!f && <span className="block text-xs text-muted">Not entered</span>}</li>;
            })}
          </ul>
        </Card>
      )}

      <p className="text-xs text-muted">
        How the totals work: follower totals use the latest figure on or before the end of the period. Other numbers add up the entries for that period.
        If you enter a whole week, it counts in a monthly view only when the entire week sits inside that month.
        Blank numbers are left out, never counted as zero.
      </p>
    </div>
  );
}
