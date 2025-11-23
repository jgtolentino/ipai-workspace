# ROADMAP — InsightPulse Workspace

## Phase 1 — Foundation (MVP)

**Status:** In Progress
**Timeline:** Weeks 1-4

### Core Infrastructure
- [x] Database schema design (workspaces, projects, tasks, resources)
- [x] Supabase setup + migrations
- [x] Next.js app scaffold with TypeScript
- [x] Tailwind CSS + styling system

### Workspace Features
- [ ] Workspaces + auth wiring to Supabase
- [ ] Basic page editor (text blocks)
- [ ] Page navigation and hierarchy

### Project Management
- [x] Projects database + CRUD operations
- [x] Tasks database structure
- [ ] Projects list UI (table view)
- [ ] Basic task board (kanban)
- [ ] Task creation and editing

### Analytics Layer
- [x] ECharts component wrapper
- [x] `v_portfolio_health` view
- [x] Portfolio dashboard with scatter plot
- [x] API endpoint for analytics data

### AI Integration
- [x] AI client setup
- [x] AI summarize endpoint scaffolding
- [ ] Wire to Claude/OpenAI gateway
- [ ] Basic summarization actions

---

## Phase 2 — PPM & Portfolio Intelligence

**Status:** Planned
**Timeline:** Weeks 5-10

### Advanced PPM Features
- [ ] Resource planner + allocations UI
- [ ] Capacity visualization (heatmap)
- [ ] Budget vs actuals tracking
- [ ] Variance waterfall chart
- [ ] Risk matrix visualization
- [ ] OKR tracking system

### Roadmap & Planning
- [ ] Timeline/Gantt view for projects
- [ ] Dependency mapping
- [ ] Milestone tracking
- [ ] Scenario modeling (what-if planning)
- [ ] Multi-project roadmap view

### Enhanced Analytics
- [ ] Burndown/burnup charts
- [ ] Velocity tracking
- [ ] Custom dashboard builder
- [ ] Dashboard templates
- [ ] Real-time data subscriptions

### AI Capabilities
- [ ] AI workload planning + constraints solver
- [ ] Project health predictions
- [ ] Resource optimization suggestions
- [ ] Automated risk detection

---

## Phase 3 — Full AI-First Workspace

**Status:** Planned
**Timeline:** Weeks 11-16

### Advanced Workspace Features
- [ ] Block-based page editor (full feature set)
- [ ] Database blocks with multiple views
- [ ] Comments + mentions system
- [ ] Version history + rollback
- [ ] Templates system
- [ ] Search across all content

### AI-Powered Features
- [ ] Block-level AI actions (summarize, rewrite, expand)
- [ ] Dashboard explainability + insights
- [ ] Anomaly detection in metrics
- [ ] Automated reporting generation
- [ ] PRD/spec generation from notes
- [ ] Meeting notes → action items extraction

### Automation & Integrations
- [ ] n8n workflow integration
- [ ] Automated recurring jobs + reporting
- [ ] Odoo CE integration (Finance + HR)
- [ ] Mattermost webhooks + notifications
- [ ] GitHub integration for dev projects
- [ ] Calendar integrations

### Enterprise Features
- [ ] Advanced permissions (workspace/page/object RLS)
- [ ] Audit logs
- [ ] Team management
- [ ] SSO/SAML support
- [ ] Data export/import
- [ ] API documentation + developer portal

---

## Phase 4 — Advanced Intelligence

**Status:** Future
**Timeline:** TBD

### Predictive Analytics
- [ ] Time-series ML for resource forecasting
- [ ] Project success prediction models
- [ ] Budget forecasting
- [ ] Capacity planning AI

### Voice & Conversational AI
- [ ] Voice-first execution with VoxCPM
- [ ] Natural language queries
- [ ] Voice commands for task management
- [ ] AI assistant chat interface

### Advanced Visualizations
- [ ] 3D portfolio visualizations
- [ ] Network graphs for dependencies
- [ ] Interactive risk simulations
- [ ] Custom chart builder

### CI/CD Integration
- [ ] GitHub Actions integration
- [ ] Deployment tracking
- [ ] Build status in dashboards
- [ ] Automated test reporting

---

## Success Metrics

| Metric                          | Baseline | Phase 1 Target | Phase 2 Target | Phase 3 Target |
| ------------------------------- | -------- | -------------- | -------------- | -------------- |
| Planning → reporting cycle time | 5 days   | 3 days         | 2 days         | 8 hours        |
| Manual data entry               | 100%     | 60%            | 40%            | 20%            |
| Report generation effort        | 4 hours  | 2 hours        | 1 hour         | 10 minutes     |
| Portfolio health accuracy       | 60%      | 75%            | 85%            | 95%            |
| User adoption rate              | -        | 25%            | 50%            | 80%            |

---

## Dependencies & Risks

### Technical Dependencies
- Supabase infrastructure availability
- Claude/OpenAI API access and rate limits
- n8n workflow engine stability
- Odoo CE module compatibility

### Risks
| Risk                         | Mitigation                                     | Priority |
| ---------------------------- | ---------------------------------------------- | -------- |
| Feature creep                | Strict governance + phased rollout             | High     |
| User adoption resistance     | Guided onboarding + AI assistant               | High     |
| Data architecture complexity | Modular DB + views + strict naming conventions | Medium   |
| AI response latency          | Caching + async processing + fallbacks         | Medium   |
| Integration breakage         | Version pinning + comprehensive testing        | Low      |

---

## Next Immediate Actions

1. Complete Supabase auth setup
2. Implement basic workspace creation flow
3. Build project list and detail pages
4. Wire AI gateway to production endpoint
5. Add real-time subscriptions for dashboard
6. User testing with pilot team
