"use client";

import { useEffect, useState } from "react";
import { EChart, EChartOption } from "../../components/EChart";

type PortfolioProject = {
  project_id: string;
  name: string;
  status: string;
  risk_score: number;
  value_score: number;
  budget_planned: number;
  budget_actual: number;
  variance: number;
};

export default function DashboardPage() {
  const [projects, setProjects] = useState<PortfolioProject[]>([]);
  const [option, setOption] = useState<EChartOption | null>(null);

  useEffect(() => {
    const load = async () => {
      const res = await fetch("/api/analytics/portfolio");
      const json = await res.json();
      setProjects(json.projects ?? []);
    };
    load();
  }, []);

  useEffect(() => {
    if (!projects.length) return;

    setOption({
      tooltip: { trigger: "item" },
      legend: { data: ["Projects"] },
      xAxis: {
        name: "Risk",
        type: "value"
      },
      yAxis: {
        name: "Value",
        type: "value"
      },
      series: [
        {
          name: "Projects",
          type: "scatter",
          symbolSize: (val: any) => {
            const variance = val[2];
            return 10 + Math.min(Math.abs(variance) / 5000, 20);
          },
          data: projects.map((p) => [
            p.risk_score,
            p.value_score,
            p.variance,
            p.name
          ])
        }
      ]
    });
  }, [projects]);

  return (
    <div className="space-y-4">
      <h1 className="text-xl font-semibold">Portfolio Dashboard</h1>
      <p className="text-sm text-slate-300">
        Scatter plot of projects by risk vs value, bubble size = budget variance.
      </p>
      {option ? (
        <EChart option={option} height={420} />
      ) : (
        <div className="text-sm text-slate-400">Loading chart…</div>
      )}
    </div>
  );
}
