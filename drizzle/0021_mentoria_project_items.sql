-- Recover épicos for "Mentoria Líder Áurea" project (lost during RESET_DB).
-- These are the IMGP ERP development roadmap phases (Fase 0–25) that were tracked as épicos.
-- Uses subqueries so nothing is inserted if the project does not exist.

-- ============ ÉPICOS ============
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 0 — Discovery e Arquitetura', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 1 — Fundação SaaS', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 2 — Obrigações e Documentos', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 3 — Faturamento e Motor Tributário', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 4 — Pró-labore e Financeiro', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 5 — Contabilidade', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 6 — SPED e Integrações', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 7 — Produto Comercial', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 8 — Hardening & QA', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 9 — Deploy & Infraestrutura', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 10 — Performance & Caching', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 11 — Observabilidade', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 12 — Multi-tenancy RLS', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 13 — Security Hardening', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 14 — E2E Testing', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 15 — Background Jobs', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 16 — Reports & Exports', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 17 — Frontend Dashboard', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 18 — Monitoring & Observability', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 19 — API Documentation', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 20 — E2E Testing (Suite Completa)', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 21 — Frontend Polish', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 22 — Contratos & NFS-e', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 23 — DAS/DARF & Guias', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 24 — Conciliação Bancária', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', 'Fase 25 — Dashboard com KPIs', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Mentoria Líder Áurea' AND source = 'platform' LIMIT 1;
