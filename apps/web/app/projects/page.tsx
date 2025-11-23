"use client";

import { useEffect, useState } from "react";

type Project = {
  id: string;
  name: string;
  code: string | null;
  status: string;
  budget_planned: number;
  budget_actual: number;
};

export default function ProjectsPage() {
  const [projects, setProjects] = useState<Project[]>([]);

  useEffect(() => {
    const load = async () => {
      const res = await fetch("/api/analytics/portfolio");
      const json = await res.json();
      setProjects(json.projects ?? []);
    };
    load();
  }, []);

  return (
    <div className="space-y-4">
      <h1 className="text-xl font-semibold">Projects</h1>
      <table className="w-full text-sm border-collapse">
        <thead>
          <tr className="border-b border-slate-800">
            <th className="text-left py-2 pr-2">Code</th>
            <th className="text-left py-2 pr-2">Name</th>
            <th className="text-left py-2 pr-2">Status</th>
            <th className="text-right py-2 pr-2">Budget Planned</th>
            <th className="text-right py-2 pr-2">Budget Actual</th>
          </tr>
        </thead>
        <tbody>
          {projects.map((p) => (
            <tr key={p.id} className="border-b border-slate-900">
              <td className="py-2 pr-2 text-slate-300">{p.code ?? "—"}</td>
              <td className="py-2 pr-2">{p.name}</td>
              <td className="py-2 pr-2 text-slate-300">{p.status}</td>
              <td className="py-2 pr-2 text-right">
                ₱{p.budget_planned.toLocaleString()}
              </td>
              <td className="py-2 pr-2 text-right">
                ₱{p.budget_actual.toLocaleString()}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
