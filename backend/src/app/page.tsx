export default function HomePage() {
  const endpoints = [
    { method: "GET", path: "/api/health", desc: "Database & server health check" },
    { method: "POST", path: "/api/auth/register", desc: "Register user (returns JWT access + refresh tokens)" },
    { method: "POST", path: "/api/auth/login", desc: "Login with email & password" },
    { method: "POST", path: "/api/auth/refresh", desc: "Rotate refresh token & issue new access token" },
    { method: "POST", path: "/api/auth/logout", desc: "Revoke refresh token" },
    { method: "GET", path: "/api/auth/me", desc: "Authenticated user profile" },
    { method: "POST", path: "/api/sync", desc: "Combined push + delta pull in one round-trip (LWW)" },
    { method: "POST", path: "/api/sync/push", desc: "Push local mutations batch" },
    { method: "GET", path: "/api/sync/pull?since=ISO", desc: "Pull delta changes since watermark" },
    { method: "CRUD", path: "/api/{accounts,transactions,categories,people,debts,subscriptions,settings}", desc: "Direct REST endpoints" },
  ];

  return (
    <main className="min-h-screen bg-zinc-950 text-zinc-100 p-8 md:p-16 font-sans">
      <div className="max-w-3xl mx-auto space-y-8">
        <header className="space-y-2">
          <div className="inline-flex items-center gap-2 rounded-full border border-emerald-500/30 bg-emerald-500/10 px-3 py-1 text-xs font-medium text-emerald-400">
            <span className="h-2 w-2 rounded-full bg-emerald-400" />
            Online-First Backend Ready
          </div>
          <h1 className="text-3xl font-bold tracking-tight">
            Gelo Koi API Server
          </h1>
          <p className="text-zinc-400">
            Next.js + Prisma (PostgreSQL) backend powering Gelo Koi&apos;s
            online-first personal finance sync with local SQLite offline backup.
          </p>
        </header>

        <section className="rounded-xl border border-zinc-800 bg-zinc-900/60 overflow-hidden">
          <div className="px-5 py-3 border-b border-zinc-800 text-sm font-semibold text-zinc-300">
            API Endpoints
          </div>
          <ul className="divide-y divide-zinc-800/80">
            {endpoints.map((ep) => (
              <li
                key={ep.path}
                className="px-5 py-3 flex flex-col sm:flex-row sm:items-center gap-1 sm:gap-4 text-sm"
              >
                <span className="inline-block w-14 shrink-0 font-mono text-xs font-semibold text-teal-400">
                  {ep.method}
                </span>
                <code className="font-mono text-zinc-200 break-all">
                  {ep.path}
                </code>
                <span className="text-zinc-400 sm:ml-auto text-xs">
                  {ep.desc}
                </span>
              </li>
            ))}
          </ul>
        </section>
      </div>
    </main>
  );
}
