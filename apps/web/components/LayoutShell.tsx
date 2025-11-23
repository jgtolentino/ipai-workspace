"use client";

import { ReactNode } from "react";
import { SidebarNav } from "./SidebarNav";
import { Topbar } from "./Topbar";

export function LayoutShell({ children }: { children: ReactNode }) {
  return (
    <div className="min-h-screen flex bg-slate-950 text-slate-100">
      <SidebarNav />
      <div className="flex-1 flex flex-col">
        <Topbar />
        <main className="p-6">{children}</main>
      </div>
    </div>
  );
}
