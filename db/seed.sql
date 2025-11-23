-- InsightPulse Workspace Seed Data
-- Version: 1.0.0

-- Demo workspace
INSERT INTO workspaces (id, name, slug)
VALUES
  ('00000000-0000-0000-0000-000000000001', 'InsightPulse Demo', 'insightpulse-demo')
ON CONFLICT DO NOTHING;

-- Demo projects
INSERT INTO projects (workspace_id, name, code, status, start_date, end_date,
                      risk_score, value_score, budget_planned, budget_actual)
VALUES
  ('00000000-0000-0000-0000-000000000001', 'AI Workspace MVP', 'AIW-001', 'active',
   '2025-11-01', '2026-01-31', 30, 90, 100000, 45000),
  ('00000000-0000-0000-0000-000000000001', 'Odoo Finance Integration', 'OD-INT', 'planned',
   '2025-12-01', '2026-03-31', 40, 80, 150000, 0),
  ('00000000-0000-0000-0000-000000000001', 'ECharts Analytics Dashboard', 'ECHART-001', 'active',
   '2025-11-15', '2026-02-15', 25, 85, 75000, 30000),
  ('00000000-0000-0000-0000-000000000001', 'Mattermost Integration', 'MTRST-001', 'planned',
   '2026-01-01', '2026-04-30', 35, 70, 120000, 0);
