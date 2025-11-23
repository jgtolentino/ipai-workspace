"use client";

export function Topbar() {
  return (
    <header className="h-12 border-b border-slate-800 flex items-center justify-between px-4 text-sm">
      <div>Workspace Overview</div>
      <div className="flex items-center gap-3 text-slate-300">
        <span className="text-xs uppercase tracking-wide">ENV: Dev</span>
      </div>
    </header>
  );
}
