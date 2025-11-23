// Finance domain types for InsightPulse Workspace

export type FinancePerson = {
  id: string;
  code: string;
  full_name: string;
  email: string;
  role: string | null;
  created_at: string;
};

export type FrameworkLevel =
  | 'goal'
  | 'outcome'
  | 'immediate_objective'
  | 'output'
  | 'activity';

export type LogicalFramework = {
  id: string;
  level: FrameworkLevel;
  code: string | null;
  title: string | null;
  description: string | null;
  indicators: string | null;
  means_of_verification: string | null;
  assumptions: string | null;
  parent_id: string | null;
  sort_order: number;
  created_at: string;
};

export type BIRForm = {
  id: string;
  form_code: string;
  description: string | null;
};

export type BIRFilingSchedule = {
  id: string;
  bir_form_id: string;
  period_label: string;
  period_start: string | null;
  period_end: string | null;
  filing_deadline: string;
  prep_due: string | null;
  report_approval_due: string | null;
  payment_approval_due: string | null;
  created_at: string;
};

export type BIRProcessStep = {
  id: string;
  step_number: number;
  step_name: string;
  process_detail: string;
  target_completion: string;
  responsible_role: string;
  responsible_person_code: string | null;
  created_at: string;
};

export type FinanceMonthlyTask = {
  id: string;
  employee_code: string;
  task_category: string;
  detailed_monthly_tasks: string;
  reviewed_by_code: string | null;
  approved_by_code: string | null;
  prep_days: number | null;
  review_days: number | null;
  approval_days: number | null;
  created_at: string;
};

// View types
export type BIRCalendarView = {
  form_code: string;
  form_description: string | null;
  period_label: string;
  filing_deadline: string;
  prep_due: string | null;
  report_approval_due: string | null;
  payment_approval_due: string | null;
  status: 'overdue' | 'upcoming' | 'future';
};

export type FinanceWorkloadView = {
  code: string;
  full_name: string;
  role: string | null;
  task_count: number;
  total_prep_days: number;
  total_review_days: number;
  total_approval_days: number;
  total_days: number;
};

// Month-End Closing Hierarchy types
export type MonthCloseActivityType = 'preparation' | 'review' | 'approval';

export type MonthCloseTaskCategory = {
  id: string;
  code: string | null;
  name: string;
  sort_order: number;
  created_at: string;
};

export type MonthCloseTask = {
  id: string;
  category_id: string;
  title: string;
  description: string | null;
  sort_order: number;
  created_at: string;
};

export type MonthCloseTaskActivity = {
  id: string;
  task_id: string;
  activity_type: MonthCloseActivityType;
  employee_code: string;
  relative_day_offset: number | null;
  target_due_date: string | null;
  created_at: string;
};

export type MonthCloseHierarchyView = {
  category_code: string | null;
  category_name: string;
  category_sort: number;
  task_id: string;
  task_title: string;
  task_description: string | null;
  task_sort: number;
  activity_id: string;
  activity_type: MonthCloseActivityType;
  employee_code: string;
  employee_name: string | null;
  relative_day_offset: number | null;
  target_due_date: string | null;
  status: 'overdue' | 'upcoming' | 'future';
};
