# InsightPulse Workspace

> Notion AI × ClarityPPM-style workspace with ECharts dashboards on Supabase

**Version:** 0.1.0
**Status:** MVP Development

---

## Overview

InsightPulse Workspace is a unified operational platform that combines:

- **Notion-style documents and databases** for knowledge management
- **ClarityPPM-grade project/portfolio management** for execution tracking
- **Agent-powered automation and insights** with AI assistance
- **Interactive ECharts performance dashboards** for analytics

Built with Next.js, Supabase, and Apache ECharts, this platform replaces siloed tools with a single AI-native workspace.

---

## Features

### Phase 1 (Current MVP)

- ✅ Workspace + page structure
- ✅ Projects and tasks database
- ✅ Portfolio dashboard with ECharts scatter plot
- ✅ Risk vs value visualization
- ✅ Budget variance tracking
- ✅ Supabase backend with PostgreSQL
- ✅ AI endpoint scaffolding
- ✅ **Finance Workspace** - Complete finance management module

### Finance Workspace

The Finance module provides comprehensive financial operations management for TBWA SMP:

- **Finance Directory** - Team members with roles and contact information
- **Logical Framework** - Goal → Outcomes → Objectives → Activities hierarchy
- **BIR Filing Calendar** - Tax filing deadlines with approval workflows
- **Monthly Task Matrix** - Task assignments with prep/review/approval tracking
- **Workload Visualization** - ECharts bar charts showing team capacity
- **Status Alerts** - Automatic overdue and upcoming filing notifications
- **Month-End Closing** - Hierarchical task management (Category → Task → Activity)
  - Gantt timeline view with prep/review/approval activities
  - 4 major categories: Initial & Compliance, Accruals & Amortization, WIP, Final Adjustments
  - Relative day offsets for template-based scheduling
  - Real-time status tracking (overdue/upcoming/future)
  - Detailed task descriptions with responsible parties

### Coming Soon

- Resource planner + capacity management
- Roadmap/Gantt timeline views
- Budget vs actuals waterfall charts
- AI-powered summarization and insights
- Block-based page editor
- Task board (kanban view)

---

## Tech Stack

| Layer                | Technology                           |
| -------------------- | ------------------------------------ |
| **Frontend**         | Next.js 14, React 18, TypeScript     |
| **Styling**          | Tailwind CSS                         |
| **Charts**           | Apache ECharts 5                     |
| **Backend**          | Supabase (PostgreSQL + Auth)         |
| **AI Integration**   | Claude/OpenAI via custom gateway     |
| **Deployment**       | Vercel (recommended)                 |
| **Package Manager**  | pnpm                                 |

---

## Quickstart

### Prerequisites

- Node.js 18+
- pnpm 9+
- A Supabase project
- (Optional) AI API gateway for Claude/OpenAI

### 1. Clone and Install

```bash
git clone <repository-url>
cd ipai-workspace
pnpm install
```

### 2. Set up Supabase

Create a new Supabase project and apply the database schema:

```bash
# Connect to your Supabase database
psql "$DATABASE_URL" -f db/schema.sql
psql "$DATABASE_URL" -f db/seed.sql

# Apply Finance extension
psql "$DATABASE_URL" -f db/finance_schema.sql
psql "$DATABASE_URL" -f db/finance_seed.sql

# Apply Month-End Closing hierarchy
psql "$DATABASE_URL" -f db/finance_hierarchy_schema.sql
psql "$DATABASE_URL" -f db/finance_hierarchy_seed.sql
```

### 3. Configure Environment

```bash
cp .env.example .env.local
```

Edit `.env.local` with your credentials:

```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
AI_API_BASE=https://your-ai-gateway.com/api/ai
AI_API_KEY=your-ai-api-key
NEXT_PUBLIC_APP_NAME=InsightPulse Workspace
```

### 4. Run Development Server

```bash
pnpm dev
```

Open [http://localhost:3000](http://localhost:3000) to view the application.

---

## Project Structure

```
ipai-workspace/
├── apps/
│   └── web/                    # Next.js application
│       ├── app/
│       │   ├── api/            # API routes
│       │   ├── dashboard/      # Portfolio dashboard
│       │   ├── projects/       # Projects list
│       │   └── layout.tsx
│       ├── components/         # React components
│       │   ├── EChart.tsx      # ECharts wrapper
│       │   ├── LayoutShell.tsx
│       │   ├── SidebarNav.tsx
│       │   └── Topbar.tsx
│       ├── lib/                # Utilities
│       │   ├── supabaseClient.ts
│       │   ├── aiClient.ts
│       │   └── types.ts
│       └── styles/
├── db/
│   ├── schema.sql             # Database schema
│   └── seed.sql               # Demo data
├── specs/
│   └── ai-workspace/
│       ├── PRD.md             # Product requirements
│       ├── DATA_MODEL.md      # Database design
│       └── ROADMAP.md         # Development roadmap
├── package.json               # Root workspace config
└── README.md
```

---

## Key Pages

| Route                   | Description                                          |
| ----------------------- | ---------------------------------------------------- |
| `/`                     | Workspace overview / landing page                    |
| `/dashboard`            | Portfolio dashboard with ECharts scatter plot        |
| `/projects`             | Projects list with budget tracking                   |
| `/finance`              | Finance workspace with BIR calendar & workload       |
| `/finance/month-close`  | Month-end closing Gantt timeline & task hierarchy    |

---

## Database Schema

Core entities:

- **workspaces** - Workspace containers
- **workspace_members** - User memberships
- **pages** - Notion-style pages with hierarchy
- **blocks** - Content blocks within pages
- **projects** - Core PPM entity with budgets, risk, value scores
- **tasks** - Work items within projects
- **resources** - People/roles with capacity info
- **resource_allocations** - Resource assignments to projects
- **dashboard_configs** - Saved ECharts dashboard configurations

Finance entities:

- **finance_people** - Finance team directory with codes and roles
- **finance_logical_framework** - Hierarchical goal/outcome/objective structure
- **bir_forms** - BIR tax form definitions
- **bir_filing_schedule** - Tax filing deadlines and approval workflow
- **bir_process_steps** - BIR filing process workflow steps
- **finance_monthly_tasks** - Monthly task assignments with workload tracking

Month-End Closing hierarchy:

- **month_close_task_categories** - Top-level categories (I, II, III, IV)
- **month_close_tasks** - Detailed tasks under each category
- **month_close_task_activities** - Prep/review/approval activities with assignments
- **v_month_close_task_hierarchy** - Flattened view with status calculation

View `db/schema.sql`, `db/finance_schema.sql`, and `db/finance_hierarchy_schema.sql` for full schema details.

---

## API Endpoints

### Analytics

**GET** `/api/analytics/portfolio`

Returns portfolio health data from the `v_portfolio_health` view.

**Response:**
```json
{
  "projects": [
    {
      "project_id": "uuid",
      "name": "AI Workspace MVP",
      "status": "active",
      "risk_score": 30,
      "value_score": 90,
      "budget_planned": 100000,
      "budget_actual": 45000,
      "variance": -55000
    }
  ]
}
```

### AI

**POST** `/api/ai/summarize`

Summarizes text using AI gateway.

**Request:**
```json
{
  "text": "Content to summarize..."
}
```

**Response:**
```json
{
  "summary": "Brief summary..."
}
```

### Finance

**GET** `/api/finance/people`

Returns all finance team members.

**Response:**
```json
{
  "people": [
    {
      "id": "uuid",
      "code": "CKVC",
      "full_name": "Khalil Veracruz",
      "email": "khalil.veracruz@omc.com",
      "role": "Finance Director"
    }
  ]
}
```

**GET** `/api/finance/bir-calendar`

Returns BIR filing calendar with status indicators.

**GET** `/api/finance/workload`

Returns team workload aggregated by person (prep/review/approval days).

**GET** `/api/finance/tasks`

Returns all monthly finance tasks with assignments.

**GET** `/api/finance/framework`

Returns the logical framework hierarchy.

**GET** `/api/finance/month-close`

Returns month-end closing task hierarchy with status tracking.

**Response:**
```json
{
  "hierarchy": [
    {
      "category_code": "I",
      "category_name": "Initial & Compliance",
      "task_id": "uuid",
      "task_title": "Payroll Processing & Tax Provision",
      "activity_type": "preparation",
      "employee_code": "RIM",
      "employee_name": "Rey Meran",
      "target_due_date": "2025-10-24",
      "relative_day_offset": -7,
      "status": "upcoming"
    }
  ]
}
```

---

## Development

### Scripts

```bash
pnpm dev          # Start development server
pnpm build        # Build for production
pnpm start        # Start production server
pnpm lint         # Run ESLint
```

### Database Migrations

Apply schema changes:

```bash
psql "$DATABASE_URL" -f db/schema.sql
```

Seed demo data:

```bash
psql "$DATABASE_URL" -f db/seed.sql
```

---

## Roadmap

See [ROADMAP.md](specs/ai-workspace/ROADMAP.md) for detailed development plan.

**Phase 1 (Current):** Foundation + basic analytics
**Phase 2:** Advanced PPM features + resource planning
**Phase 3:** Full AI-first workspace with automation
**Phase 4:** Predictive analytics + voice interface

---

## Documentation

- [PRD - Product Requirements](specs/ai-workspace/PRD.md)
- [Data Model](specs/ai-workspace/DATA_MODEL.md)
- [Roadmap](specs/ai-workspace/ROADMAP.md)

---

## Contributing

This is an internal project for InsightPulseAI. For issues or feature requests, contact the project maintainer.

---

## License

Proprietary - InsightPulseAI © 2025

---

## Support

For questions or support:
- Email: jake@insightpulseai.net
- Project Owner: Jake Tolentino

---

## Acknowledgments

Built with:
- [Next.js](https://nextjs.org/)
- [Supabase](https://supabase.com/)
- [Apache ECharts](https://echarts.apache.org/)
- [Tailwind CSS](https://tailwindcss.com/)
