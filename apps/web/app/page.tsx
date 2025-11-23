export default function HomePage() {
  return (
    <div className="space-y-4">
      <h1 className="text-2xl font-semibold">InsightPulse Workspace</h1>
      <p className="text-sm text-slate-300 max-w-xl">
        Notion AI × ClarityPPM foundation. Start with the Portfolio Dashboard
        for high-level health, and the Projects view for detailed execution.
      </p>
      <ul className="list-disc list-inside text-sm text-slate-300">
        <li>ECharts-powered analytics on top of Supabase views.</li>
        <li>Workspace/Projects/Tasks as the core PPM entities.</li>
        <li>AI endpoint ready for dashboard explanations and summaries.</li>
      </ul>
    </div>
  );
}
