"use client";

import { useEffect, useState } from "react";
import { EChart, EChartOption } from "../../../components/EChart";
import type { MonthCloseHierarchyView } from "../../../lib/financeTypes";

export default function MonthClosePage() {
  const [hierarchy, setHierarchy] = useState<MonthCloseHierarchyView[]>([]);
  const [timelineOption, setTimelineOption] = useState<EChartOption | null>(null);

  useEffect(() => {
    const loadData = async () => {
      const res = await fetch("/api/finance/month-close");
      const json = await res.json();
      setHierarchy(json.hierarchy ?? []);
    };
    loadData();
  }, []);

  useEffect(() => {
    if (!hierarchy.length) return;

    // Group by task for Gantt chart
    const taskMap = new Map<string, MonthCloseHierarchyView[]>();
    hierarchy.forEach((row) => {
      if (!taskMap.has(row.task_id)) {
        taskMap.set(row.task_id, []);
      }
      taskMap.get(row.task_id)!.push(row);
    });

    const ganttData: any[] = [];
    const categories: string[] = [];

    taskMap.forEach((activities, taskId) => {
      const task = activities[0];
      const categoryLabel = `${task.category_code}: ${task.task_title}`;
      categories.push(categoryLabel);

      activities.forEach((activity) => {
        if (activity.target_due_date) {
          const color =
            activity.activity_type === "preparation"
              ? "#3b82f6" // blue
              : activity.activity_type === "review"
              ? "#10b981" // green
              : "#f59e0b"; // orange

          ganttData.push({
            name: activity.activity_type,
            value: [
              categories.length - 1,
              activity.target_due_date,
              activity.target_due_date,
              1,
            ],
            itemStyle: {
              color,
              borderColor: activity.status === "overdue" ? "#ef4444" : color,
              borderWidth: activity.status === "overdue" ? 3 : 0,
            },
            label: {
              show: true,
              position: "inside",
              formatter: `${activity.employee_code}`,
              fontSize: 10,
            },
          });
        }
      });
    });

    setTimelineOption({
      tooltip: {
        trigger: "item",
        formatter: (params: any) => {
          const date = params.value[1];
          return `${params.name}<br/>Date: ${date}<br/>Assignee: ${params.data.label.formatter}`;
        },
      },
      legend: {
        data: ["preparation", "review", "approval"],
        textStyle: { color: "#cbd5e1" },
      },
      grid: {
        left: "25%",
        right: "5%",
        top: "10%",
        bottom: "5%",
      },
      xAxis: {
        type: "time",
        axisLabel: {
          color: "#cbd5e1",
          formatter: "{MM}-{dd}",
        },
        axisLine: { lineStyle: { color: "#475569" } },
        splitLine: {
          show: true,
          lineStyle: { color: "#374151", type: "dashed" },
        },
      },
      yAxis: {
        type: "category",
        data: categories,
        axisLabel: {
          color: "#cbd5e1",
          fontSize: 11,
        },
        axisLine: { lineStyle: { color: "#475569" } },
      },
      series: [
        {
          type: "custom",
          renderItem: (params: any, api: any) => {
            const categoryIndex = api.value(0);
            const start = api.coord([api.value(1), categoryIndex]);
            const end = api.coord([api.value(2), categoryIndex]);
            const height = api.size([0, 1])[1] * 0.6;

            const rectShape = {
              x: start[0],
              y: start[1] - height / 2,
              width: Math.max(end[0] - start[0], 8),
              height: height,
            };

            return {
              type: "rect",
              shape: rectShape,
              style: api.style(),
            };
          },
          encode: {
            x: [1, 2],
            y: 0,
          },
          data: ganttData,
        },
      ],
    });
  }, [hierarchy]);

  // Group hierarchy by category for display
  const categoryGroups = new Map<string, MonthCloseHierarchyView[]>();
  hierarchy.forEach((row) => {
    const key = `${row.category_code}-${row.category_name}`;
    if (!categoryGroups.has(key)) {
      categoryGroups.set(key, []);
    }
    categoryGroups.get(key)!.push(row);
  });

  // Count statuses
  const overdueCount = hierarchy.filter((h) => h.status === "overdue").length;
  const upcomingCount = hierarchy.filter((h) => h.status === "upcoming").length;
  const totalActivities = hierarchy.length;

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">Month-End Closing</h1>
        <p className="text-sm text-slate-300 mt-1">
          October 2025 Closing Cycle - Category → Task → Activity Timeline
        </p>
      </div>

      {/* Status Cards */}
      <div className="grid gap-4 md:grid-cols-3">
        <div className="border border-slate-800 bg-slate-900/50 p-4 rounded-lg">
          <div className="text-sm text-slate-400">Total Activities</div>
          <div className="text-2xl font-semibold mt-1">{totalActivities}</div>
        </div>
        {overdueCount > 0 && (
          <div className="border border-red-800 bg-red-950/30 p-4 rounded-lg">
            <div className="text-sm text-red-400">Overdue</div>
            <div className="text-2xl font-semibold text-red-300 mt-1">
              {overdueCount}
            </div>
          </div>
        )}
        {upcomingCount > 0 && (
          <div className="border border-yellow-800 bg-yellow-950/30 p-4 rounded-lg">
            <div className="text-sm text-yellow-400">Due Within 3 Days</div>
            <div className="text-2xl font-semibold text-yellow-300 mt-1">
              {upcomingCount}
            </div>
          </div>
        )}
      </div>

      {/* Gantt Timeline */}
      <div className="border border-slate-800 bg-slate-900/50 p-4 rounded-lg">
        <h2 className="text-lg font-semibold mb-3">Timeline (Gantt View)</h2>
        <p className="text-sm text-slate-400 mb-4">
          Visual timeline of all tasks with prep/review/approval activities
        </p>
        {timelineOption ? (
          <EChart option={timelineOption} height={500} />
        ) : (
          <div className="text-sm text-slate-400">Loading timeline...</div>
        )}
      </div>

      {/* Hierarchical Task List */}
      <div className="border border-slate-800 bg-slate-900/50 p-4 rounded-lg">
        <h2 className="text-lg font-semibold mb-3">Task Hierarchy</h2>
        <div className="space-y-6">
          {Array.from(categoryGroups.entries()).map(([categoryKey, rows]) => {
            const firstRow = rows[0];
            const taskMap = new Map<string, MonthCloseHierarchyView[]>();
            rows.forEach((row) => {
              if (!taskMap.has(row.task_id)) {
                taskMap.set(row.task_id, []);
              }
              taskMap.get(row.task_id)!.push(row);
            });

            return (
              <div key={categoryKey} className="space-y-3">
                <h3 className="text-md font-semibold text-blue-400">
                  {firstRow.category_code}. {firstRow.category_name}
                </h3>
                <div className="ml-4 space-y-4">
                  {Array.from(taskMap.entries()).map(([taskId, activities]) => {
                    const task = activities[0];
                    return (
                      <div key={taskId} className="space-y-2">
                        <div className="font-medium text-slate-200">
                          {task.task_title}
                        </div>
                        {task.task_description && (
                          <div className="text-xs text-slate-400 whitespace-pre-line ml-4">
                            {task.task_description}
                          </div>
                        )}
                        <div className="ml-4 overflow-x-auto">
                          <table className="w-full text-sm border-collapse">
                            <thead>
                              <tr className="border-b border-slate-800">
                                <th className="text-left py-1 pr-2 text-xs text-slate-500">
                                  Activity
                                </th>
                                <th className="text-left py-1 pr-2 text-xs text-slate-500">
                                  Assigned To
                                </th>
                                <th className="text-left py-1 pr-2 text-xs text-slate-500">
                                  Due Date
                                </th>
                                <th className="text-left py-1 pr-2 text-xs text-slate-500">
                                  Offset
                                </th>
                                <th className="text-left py-1 pr-2 text-xs text-slate-500">
                                  Status
                                </th>
                              </tr>
                            </thead>
                            <tbody>
                              {activities.map((activity) => (
                                <tr
                                  key={activity.activity_id}
                                  className="border-b border-slate-900"
                                >
                                  <td className="py-1 pr-2 text-xs capitalize">
                                    {activity.activity_type}
                                  </td>
                                  <td className="py-1 pr-2 text-xs">
                                    {activity.employee_code} ({activity.employee_name})
                                  </td>
                                  <td className="py-1 pr-2 text-xs">
                                    {activity.target_due_date || "—"}
                                  </td>
                                  <td className="py-1 pr-2 text-xs text-slate-400">
                                    {activity.relative_day_offset !== null
                                      ? `${activity.relative_day_offset} days`
                                      : "—"}
                                  </td>
                                  <td className="py-1 pr-2 text-xs">
                                    <span
                                      className={`inline-block px-2 py-0.5 rounded text-xs ${
                                        activity.status === "overdue"
                                          ? "bg-red-900/50 text-red-300"
                                          : activity.status === "upcoming"
                                          ? "bg-yellow-900/50 text-yellow-300"
                                          : "bg-slate-800 text-slate-400"
                                      }`}
                                    >
                                      {activity.status}
                                    </span>
                                  </td>
                                </tr>
                              ))}
                            </tbody>
                          </table>
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
