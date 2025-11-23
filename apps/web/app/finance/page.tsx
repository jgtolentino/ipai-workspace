"use client";

import { useEffect, useState } from "react";
import { EChart, EChartOption } from "../../components/EChart";
import type {
  FinancePerson,
  BIRCalendarView,
  FinanceWorkloadView,
} from "../../lib/financeTypes";

export default function FinancePage() {
  const [people, setPeople] = useState<FinancePerson[]>([]);
  const [birCalendar, setBirCalendar] = useState<BIRCalendarView[]>([]);
  const [workload, setWorkload] = useState<FinanceWorkloadView[]>([]);
  const [workloadChartOption, setWorkloadChartOption] = useState<EChartOption | null>(null);

  useEffect(() => {
    const loadData = async () => {
      // Load people
      const peopleRes = await fetch("/api/finance/people");
      const peopleJson = await peopleRes.json();
      setPeople(peopleJson.people ?? []);

      // Load BIR calendar
      const calendarRes = await fetch("/api/finance/bir-calendar");
      const calendarJson = await calendarRes.json();
      setBirCalendar(calendarJson.calendar ?? []);

      // Load workload
      const workloadRes = await fetch("/api/finance/workload");
      const workloadJson = await workloadRes.json();
      setWorkload(workloadJson.workload ?? []);
    };
    loadData();
  }, []);

  useEffect(() => {
    if (!workload.length) return;

    const top10 = workload.slice(0, 10);

    setWorkloadChartOption({
      tooltip: {
        trigger: "axis",
        axisPointer: {
          type: "shadow",
        },
      },
      legend: {
        data: ["Preparation", "Review", "Approval"],
        textStyle: { color: "#cbd5e1" },
      },
      grid: {
        left: "3%",
        right: "4%",
        bottom: "3%",
        containLabel: true,
      },
      xAxis: {
        type: "value",
        name: "Days",
        nameTextStyle: { color: "#cbd5e1" },
        axisLabel: { color: "#cbd5e1" },
        axisLine: { lineStyle: { color: "#475569" } },
      },
      yAxis: {
        type: "category",
        data: top10.map((w) => w.code),
        axisLabel: { color: "#cbd5e1" },
        axisLine: { lineStyle: { color: "#475569" } },
      },
      series: [
        {
          name: "Preparation",
          type: "bar",
          stack: "total",
          data: top10.map((w) => w.total_prep_days),
          itemStyle: { color: "#3b82f6" },
        },
        {
          name: "Review",
          type: "bar",
          stack: "total",
          data: top10.map((w) => w.total_review_days),
          itemStyle: { color: "#10b981" },
        },
        {
          name: "Approval",
          type: "bar",
          stack: "total",
          data: top10.map((w) => w.total_approval_days),
          itemStyle: { color: "#f59e0b" },
        },
      ],
    });
  }, [workload]);

  const upcomingFilings = birCalendar.filter((b) => b.status === "upcoming");
  const overdueFilings = birCalendar.filter((b) => b.status === "overdue");

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">Finance Workspace</h1>
        <p className="text-sm text-slate-300 mt-1">
          TBWA SMP Finance Directory, BIR Calendar, and Monthly Task Management
        </p>
      </div>

      {/* BIR Calendar Alerts */}
      {(overdueFilings.length > 0 || upcomingFilings.length > 0) && (
        <div className="grid gap-4 md:grid-cols-2">
          {overdueFilings.length > 0 && (
            <div className="border border-red-800 bg-red-950/30 p-4 rounded-lg">
              <h3 className="text-sm font-semibold text-red-400 mb-2">
                Overdue Filings ({overdueFilings.length})
              </h3>
              <ul className="space-y-1 text-xs text-slate-300">
                {overdueFilings.slice(0, 3).map((filing, i) => (
                  <li key={i}>
                    <strong>{filing.form_code}</strong> - {filing.period_label} (Due: {filing.filing_deadline})
                  </li>
                ))}
              </ul>
            </div>
          )}
          {upcomingFilings.length > 0 && (
            <div className="border border-yellow-800 bg-yellow-950/30 p-4 rounded-lg">
              <h3 className="text-sm font-semibold text-yellow-400 mb-2">
                Upcoming Filings ({upcomingFilings.length})
              </h3>
              <ul className="space-y-1 text-xs text-slate-300">
                {upcomingFilings.slice(0, 3).map((filing, i) => (
                  <li key={i}>
                    <strong>{filing.form_code}</strong> - {filing.period_label} (Due: {filing.filing_deadline})
                  </li>
                ))}
              </ul>
            </div>
          )}
        </div>
      )}

      {/* Workload Chart */}
      <div className="border border-slate-800 bg-slate-900/50 p-4 rounded-lg">
        <h2 className="text-lg font-semibold mb-3">Monthly Workload by Person</h2>
        <p className="text-sm text-slate-400 mb-4">
          Stacked bar chart showing preparation, review, and approval days per person
        </p>
        {workloadChartOption ? (
          <EChart option={workloadChartOption} height={400} />
        ) : (
          <div className="text-sm text-slate-400">Loading workload chart...</div>
        )}
      </div>

      {/* Finance Directory */}
      <div className="border border-slate-800 bg-slate-900/50 p-4 rounded-lg">
        <h2 className="text-lg font-semibold mb-3">Finance Directory</h2>
        <div className="overflow-x-auto">
          <table className="w-full text-sm border-collapse">
            <thead>
              <tr className="border-b border-slate-800">
                <th className="text-left py-2 pr-2">Code</th>
                <th className="text-left py-2 pr-2">Name</th>
                <th className="text-left py-2 pr-2">Email</th>
                <th className="text-left py-2 pr-2">Role</th>
              </tr>
            </thead>
            <tbody>
              {people.map((person) => (
                <tr key={person.id} className="border-b border-slate-900">
                  <td className="py-2 pr-2 font-mono text-slate-300">{person.code}</td>
                  <td className="py-2 pr-2">{person.full_name}</td>
                  <td className="py-2 pr-2 text-slate-400">{person.email}</td>
                  <td className="py-2 pr-2 text-slate-300">{person.role}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>

      {/* BIR Filing Calendar */}
      <div className="border border-slate-800 bg-slate-900/50 p-4 rounded-lg">
        <h2 className="text-lg font-semibold mb-3">BIR Filing Calendar</h2>
        <div className="overflow-x-auto">
          <table className="w-full text-sm border-collapse">
            <thead>
              <tr className="border-b border-slate-800">
                <th className="text-left py-2 pr-2">Form</th>
                <th className="text-left py-2 pr-2">Period</th>
                <th className="text-left py-2 pr-2">Filing Deadline</th>
                <th className="text-left py-2 pr-2">Prep Due</th>
                <th className="text-left py-2 pr-2">Report Approval</th>
                <th className="text-left py-2 pr-2">Payment Approval</th>
                <th className="text-left py-2 pr-2">Status</th>
              </tr>
            </thead>
            <tbody>
              {birCalendar.map((filing, i) => (
                <tr key={i} className="border-b border-slate-900">
                  <td className="py-2 pr-2 font-mono">{filing.form_code}</td>
                  <td className="py-2 pr-2">{filing.period_label}</td>
                  <td className="py-2 pr-2">{filing.filing_deadline}</td>
                  <td className="py-2 pr-2 text-slate-400">{filing.prep_due || "—"}</td>
                  <td className="py-2 pr-2 text-slate-400">{filing.report_approval_due || "—"}</td>
                  <td className="py-2 pr-2 text-slate-400">{filing.payment_approval_due || "—"}</td>
                  <td className="py-2 pr-2">
                    <span
                      className={`inline-block px-2 py-0.5 rounded text-xs ${
                        filing.status === "overdue"
                          ? "bg-red-900/50 text-red-300"
                          : filing.status === "upcoming"
                          ? "bg-yellow-900/50 text-yellow-300"
                          : "bg-slate-800 text-slate-400"
                      }`}
                    >
                      {filing.status}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}
