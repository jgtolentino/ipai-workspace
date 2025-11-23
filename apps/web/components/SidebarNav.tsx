"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

const navItems = [
  { href: "/", label: "Workspace" },
  { href: "/dashboard", label: "Portfolio Dashboard" },
  { href: "/projects", label: "Projects" },
  { href: "/finance", label: "Finance" },
  { href: "/finance/month-close", label: "Month-End Closing" }
];

export function SidebarNav() {
  const pathname = usePathname();

  return (
    <aside className="w-60 border-r border-slate-800 bg-slate-950/90">
      <div className="px-4 py-4 text-lg font-semibold tracking-tight">
        InsightPulse
      </div>
      <nav className="mt-2 flex flex-col gap-1 px-2">
        {navItems.map((item) => {
          const active = pathname === item.href;
          return (
            <Link
              key={item.href}
              href={item.href}
              className={`px-3 py-2 rounded-md text-sm ${
                active
                  ? "bg-slate-800 text-white"
                  : "text-slate-300 hover:bg-slate-900 hover:text-white"
              }`}
            >
              {item.label}
            </Link>
          );
        })}
      </nav>
    </aside>
  );
}
