"use client";

import { useEffect, useRef } from "react";
import * as echarts from "echarts/core";
import {
  GridComponent,
  TooltipComponent,
  LegendComponent
} from "echarts/components";
import { BarChart, LineChart, ScatterChart } from "echarts/charts";
import { CanvasRenderer } from "echarts/renderers";

echarts.use([
  GridComponent,
  TooltipComponent,
  LegendComponent,
  BarChart,
  LineChart,
  ScatterChart,
  CanvasRenderer
]);

export type EChartOption = echarts.EChartsOption;

type Props = {
  option: EChartOption;
  height?: number;
};

export function EChart({ option, height = 320 }: Props) {
  const ref = useRef<HTMLDivElement | null>(null);

  useEffect(() => {
    if (!ref.current) return;
    const chart = echarts.init(ref.current);
    chart.setOption(option);

    const handleResize = () => chart.resize();
    window.addEventListener("resize", handleResize);

    return () => {
      window.removeEventListener("resize", handleResize);
      chart.dispose();
    };
  }, [option]);

  return (
    <div
      ref={ref}
      style={{
        width: "100%",
        height
      }}
    />
  );
}
