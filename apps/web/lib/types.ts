// Core domain types for InsightPulse Workspace

export type Workspace = {
  id: string;
  name: string;
  slug: string;
  created_at: string;
};

export type Project = {
  id: string;
  workspace_id: string;
  name: string;
  code: string | null;
  owner_id: string | null;
  status: "planned" | "active" | "on_hold" | "completed";
  start_date: string | null;
  end_date: string | null;
  risk_score: number;
  value_score: number;
  budget_planned: number;
  budget_actual: number;
  created_at: string;
  updated_at: string;
};

export type Task = {
  id: string;
  project_id: string;
  title: string;
  description: string | null;
  status: "todo" | "in_progress" | "done" | "blocked";
  priority: "low" | "medium" | "high" | "urgent";
  assignee_id: string | null;
  due_date: string | null;
  created_at: string;
  updated_at: string;
};

export type PortfolioHealthRow = {
  workspace_id: string;
  project_id: string;
  name: string;
  status: string;
  risk_score: number;
  value_score: number;
  budget_planned: number;
  budget_actual: number;
  variance: number;
};
