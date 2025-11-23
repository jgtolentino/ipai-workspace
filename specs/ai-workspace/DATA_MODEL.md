# DATA_MODEL — InsightPulse Workspace

## Core Entities

### Primary Tables

#### `workspaces`
- `id` (UUID, PK)
- `name` (TEXT)
- `slug` (TEXT, UNIQUE)
- `created_at` (TIMESTAMPTZ)

#### `workspace_members`
- `id` (UUID, PK)
- `workspace_id` (UUID, FK → workspaces)
- `user_id` (UUID, references auth.users)
- `role` (TEXT) - 'admin', 'member', 'viewer'
- `created_at` (TIMESTAMPTZ)

#### `pages`
Notion-style hierarchical pages.
- `id` (UUID, PK)
- `workspace_id` (UUID, FK → workspaces)
- `parent_page_id` (UUID, FK → pages, nullable)
- `title` (TEXT)
- `path` (TEXT) - Breadcrumb/URL path
- `order_index` (INT)
- `created_by` (UUID)
- `created_at` (TIMESTAMPTZ)
- `updated_at` (TIMESTAMPTZ)

#### `blocks`
Content blocks within pages (paragraphs, headings, charts, databases, etc.)
- `id` (UUID, PK)
- `page_id` (UUID, FK → pages)
- `type` (TEXT) - 'paragraph', 'heading', 'todo', 'chart', 'database'
- `content` (JSONB) - Block-specific payload
- `order_index` (INT)
- `created_at` (TIMESTAMPTZ)
- `updated_at` (TIMESTAMPTZ)

#### `projects`
Core PPM entity.
- `id` (UUID, PK)
- `workspace_id` (UUID, FK → workspaces)
- `name` (TEXT)
- `code` (TEXT) - Project code/identifier
- `owner_id` (UUID)
- `status` (TEXT) - 'planned', 'active', 'on_hold', 'completed'
- `start_date` (DATE)
- `end_date` (DATE)
- `risk_score` (NUMERIC(5,2))
- `value_score` (NUMERIC(5,2))
- `budget_planned` (NUMERIC(14,2))
- `budget_actual` (NUMERIC(14,2))
- `created_at` (TIMESTAMPTZ)
- `updated_at` (TIMESTAMPTZ)

#### `tasks`
Work items within projects.
- `id` (UUID, PK)
- `project_id` (UUID, FK → projects)
- `title` (TEXT)
- `description` (TEXT)
- `status` (TEXT) - 'todo', 'in_progress', 'done', 'blocked'
- `priority` (TEXT) - 'low', 'medium', 'high', 'urgent'
- `assignee_id` (UUID)
- `due_date` (DATE)
- `created_at` (TIMESTAMPTZ)
- `updated_at` (TIMESTAMPTZ)

#### `resources`
People, roles, or teams with capacity information.
- `id` (UUID, PK)
- `workspace_id` (UUID, FK → workspaces)
- `name` (TEXT)
- `role` (TEXT)
- `hourly_rate` (NUMERIC(12,2))
- `capacity_hours_per_week` (NUMERIC(6,2))

#### `resource_allocations`
Resource assignments to projects.
- `id` (UUID, PK)
- `resource_id` (UUID, FK → resources)
- `project_id` (UUID, FK → projects)
- `allocation_pct` (NUMERIC(5,2)) - Percentage (0-100)
- `start_date` (DATE)
- `end_date` (DATE)

#### `dashboard_configs`
Saved ECharts dashboard configurations.
- `id` (UUID, PK)
- `workspace_id` (UUID, FK → workspaces)
- `name` (TEXT)
- `slug` (TEXT)
- `description` (TEXT)
- `config` (JSONB) - ECharts option + filters
- `created_at` (TIMESTAMPTZ)
- `updated_at` (TIMESTAMPTZ)

---

## Views

### `v_portfolio_health`
Aggregated view for portfolio dashboard analytics.

```sql
SELECT
  p.workspace_id,
  p.id AS project_id,
  p.name,
  p.status,
  p.risk_score,
  p.value_score,
  p.budget_planned,
  p.budget_actual,
  (COALESCE(p.budget_actual, 0) - COALESCE(p.budget_planned, 0)) AS variance
FROM projects p;
```

---

## Relationships

- **Workspaces** → **Projects** (1:N)
- **Workspaces** → **Pages** (1:N)
- **Workspaces** → **Resources** (1:N)
- **Pages** → **Blocks** (1:N)
- **Pages** → **Pages** (parent-child, self-referential)
- **Projects** → **Tasks** (1:N)
- **Projects** → **Resource Allocations** (1:N)
- **Resources** → **Resource Allocations** (1:N)

---

## Indexes

Performance indexes are created on:
- `workspace_members.workspace_id`
- `pages.workspace_id`
- `blocks.page_id`
- `projects.workspace_id`
- `tasks.project_id`
- `resources.workspace_id`
- `resource_allocations.resource_id`
- `resource_allocations.project_id`

---

See `db/schema.sql` for canonical definitions.
