import "../styles/globals.css";
import { ReactNode } from "react";
import { LayoutShell } from "../components/LayoutShell";

export const metadata = {
  title: "InsightPulse Workspace",
  description: "Notion AI × ClarityPPM with ECharts analytics"
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="en">
      <body>
        <LayoutShell>{children}</LayoutShell>
      </body>
    </html>
  );
}
