// The Marketing Performance page: sign-in check, header, tabs and data loading.
"use client";
import { ReactNode, useEffect, useState } from "react";
import Link from "next/link";
import type { Session } from "@supabase/supabase-js";
import { CLIENT_EMAIL, adminDb, linkDb, setConnection, supabase } from "@/lib/supabase";
import PasswordForm from "@/components/SignIn";
import { Logo, SidePanel, ThemeToggle } from "@/components/ui";
import { Period, periodFor, today } from "@/lib/perf";
import { usePerfData } from "@/lib/perf-data";
import Overview, { PeriodBar } from "./Overview";
import SocialSection from "./SocialSection";
import ContentSection from "./ContentSection";
import AdsSection from "./AdsSection";
import GroupsSection from "./GroupsSection";
import LeadsSection from "./LeadsSection";

const Message = ({ children }: { children: ReactNode }) => (
  <main className="grid min-h-screen place-items-center p-6 text-center">
    <div className="fixed right-4 top-4"><ThemeToggle /></div>
    <div className="flex max-w-md flex-col items-center space-y-3">{children}</div>
  </main>
);

export default function PerfApp() {
  const [admin, setAdmin] = useState<Session | null | undefined>(undefined);
  const [link, setLink] = useState<Session | null | undefined>(undefined);
  const [badLink, setBadLink] = useState(false);

  // Same sign-in rules as the calendar page.
  useEffect(() => {
    if (!adminDb || !linkDb) return;
    const a = adminDb.auth.onAuthStateChange((_e, s) => setAdmin(s));
    let unsubscribe = () => {};
    (async () => {
      const key = new URLSearchParams(window.location.hash.slice(1)).get("key");
      if (key) {
        const { error } = await linkDb.auth.signInWithPassword({ email: CLIENT_EMAIL, password: key });
        if (error) { setBadLink(true); await linkDb.auth.signOut({ scope: "local" }); }
      }
      const l = linkDb.auth.onAuthStateChange((_e, s) => setLink(s));
      unsubscribe = () => l.data.subscription.unsubscribe();
    })();
    return () => { a.data.subscription.unsubscribe(); unsubscribe(); };
  }, []);

  if (!adminDb) return <Message><p>Content Hub isn't connected to its database yet. Add the Supabase values in Vercel, then redeploy.</p></Message>;
  if (admin === undefined || link === undefined) return <Message><p className="text-muted">Loading…</p></Message>;

  const session = admin ?? link;
  setConnection(admin ? adminDb : linkDb);
  if (session) return <Dashboard key={session.user.id} editing={!!admin} />;

  return (
    <Message>
      <Logo size={120} />
      <h1 className="text-xl font-semibold">Marketing Performance</h1>
      <p className="text-muted">{badLink ? "This link no longer works. Please ask for a new one." : "Open the private link you were sent to see the numbers."}</p>
      <details className="w-full rounded-2xl border border-line bg-card p-4 text-left">
        <summary className="cursor-pointer text-sm font-medium">I manage this calendar</summary>
        <div className="mt-3"><PasswordForm /></div>
      </details>
      <Link href="/" className="text-sm underline">Back to the Content Hub</Link>
    </Message>
  );
}

const TABS = [
  { id: "overview", label: "Overview" }, { id: "social", label: "Social media" }, { id: "content", label: "Content" },
  { id: "ads", label: "Ads" }, { id: "groups", label: "Groups" }, { id: "leads", label: "Leads" },
] as const;
type Tab = (typeof TABS)[number]["id"];

function Dashboard({ editing }: { editing: boolean }) {
  const { data, role, error, reload } = usePerfData();
  const [tab, setTab] = useState<Tab>("overview");
  const [period, setPeriod] = useState<Period>(() => periodFor("month", today()));
  const [askPassword, setAskPassword] = useState(false);
  const canEdit = role === "admin";

  // Keep the tab in the address (?tab=ads) so a refresh stays put. The # part is used by the private link.
  useEffect(() => {
    const t = new URLSearchParams(window.location.search).get("tab");
    if (TABS.some((x) => x.id === t)) setTab(t as Tab);
  }, []);
  const pick = (t: Tab) => {
    setTab(t);
    const url = new URL(window.location.href);
    url.searchParams.set("tab", t);
    window.history.replaceState(null, "", url);
  };

  if (role === undefined && !error) return <Message><p className="text-muted">Loading the numbers…</p></Message>;
  if (role === null) return (
    <Message><p>You're signed in, but this account hasn't been given access yet. Run the "add me" step in the setup guide.</p>
      <button className="btn" onClick={() => supabase!.auth.signOut({ scope: "local" })}>Sign out</button></Message>
  );
  if (error === "missing") return (
    <Message>
      <h1 className="text-lg font-semibold">The Performance tables aren't set up yet</h1>
      <p className="text-muted">Run the file <b>performance.sql</b> once in Supabase (SQL Editor), then refresh this page. The update guide has the steps.</p>
      <Link href="/" className="btn">Back to the Content Hub</Link>
    </Message>
  );
  if (error === "failed" && !data) return <Message><p>We couldn't load the numbers. Check your connection and refresh.</p></Message>;
  if (!data) return <Message><p className="text-muted">Loading the numbers…</p></Message>;

  const props = { data, canEdit, reload, period };

  return (
    <div className="mx-auto max-w-7xl p-3 sm:p-6">
      <header className="flex flex-wrap items-center gap-3">
        <Logo size={56} />
        <div className="mr-auto"><h1 className="text-lg font-semibold leading-tight">Marketing Performance</h1>
          <p className="text-xs text-muted">Keys On Fire Publishing</p></div>
        <nav className="flex rounded-xl border border-line bg-card p-1" aria-label="Pages">
          <Link href="/" className="rounded-lg px-3 py-1 text-sm font-medium text-muted">Content</Link>
          <span aria-current="page" className="rounded-lg bg-[var(--primary)] px-3 py-1 text-sm font-medium text-white">Performance</span>
        </nav>
        <ThemeToggle />
        <button role="switch" aria-checked={editing} className="btn flex items-center gap-2"
          onClick={() => (editing ? adminDb!.auth.signOut({ scope: "local" }) : setAskPassword(true))}>
          Editing
          <span className={`flex h-5 w-9 rounded-full p-0.5 ${editing ? "justify-end bg-flame" : "justify-start bg-line"}`}><span className="h-4 w-4 rounded-full bg-white shadow" /></span>
        </button>
      </header>

      {error === "failed" && <p role="alert" className="mt-4 rounded-xl bg-rose-100 p-3 text-sm text-rose-900">Some numbers couldn't be refreshed. Check your connection.</p>}
      {!canEdit && <p className="mt-4 text-xs text-muted">You're viewing these numbers. Only the person who manages the Content Hub can add or change them.</p>}

      <div role="tablist" aria-label="Sections" className="mt-4 flex gap-1 overflow-x-auto border-b border-line">
        {TABS.map((t) => (
          <button key={t.id} role="tab" aria-selected={tab === t.id} onClick={() => pick(t.id)}
            className={`whitespace-nowrap border-b-2 px-3 py-2 text-sm font-medium ${tab === t.id ? "border-[var(--primary)] text-[var(--primary)]" : "border-transparent text-muted"}`}>{t.label}</button>
        ))}
      </div>

      {(tab === "overview" || tab === "social") && <div className="mt-4"><PeriodBar period={period} onChange={setPeriod} /></div>}

      <main className="mt-4">
        {tab === "overview" && <Overview data={data} period={period} />}
        {tab === "social" && <SocialSection {...props} />}
        {tab === "content" && <ContentSection {...props} />}
        {tab === "ads" && <AdsSection {...props} />}
        {tab === "groups" && <GroupsSection {...props} />}
        {tab === "leads" && <LeadsSection {...props} />}
      </main>

      {askPassword && <SidePanel title="Editing" onClose={() => setAskPassword(false)}><PasswordForm /></SidePanel>}
    </div>
  );
}
