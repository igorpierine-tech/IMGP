-- Recover épicos and tasks for "Workshop Cadê o Lucro" project (lost during RESET_DB).
-- Uses subqueries so nothing is inserted if the project does not exist.

-- ============ ÉPICOS ============
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', '1. Iniciação e estratégia', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Workshop Cadê o Lucro' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', '2. Funil, página e mensuração', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Workshop Cadê o Lucro' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', '3. Conteúdo e criação', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Workshop Cadê o Lucro' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', '4. Mídia paga e divulgação', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Workshop Cadê o Lucro' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', '5. Conteúdo e produção da live', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Workshop Cadê o Lucro' AND source = 'platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT id, 'epic', '6. Pós-evento e encerramento', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects WHERE name = 'Workshop Cadê o Lucro' AND source = 'platform' LIMIT 1;

-- ============ TASKS under "2. Funil, página e mensuração" ============
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Definir jornada e campos de inscrição', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='2. Funil, página e mensuração'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Redigir conteúdo da landing page', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='2. Funil, página e mensuração'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Construir landing page e confirmação', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='2. Funil, página e mensuração'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Configurar UTMs Pixel e eventos', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='2. Funil, página e mensuração'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Configurar confirmação e lembretes', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='2. Funil, página e mensuração'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Testar inscrição ponta a ponta', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='2. Funil, página e mensuração'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;

-- ============ TASKS under "3. Conteúdo e criação" ============
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Definir identidade e conceito criativo', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='3. Conteúdo e criação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Produzir vídeos verticais para anúncios', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='3. Conteúdo e criação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Produzir peças estáticas carrossel e Stories', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='3. Conteúdo e criação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Redigir copies e variações de anúncios', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='3. Conteúdo e criação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Montar calendário orgânico', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='3. Conteúdo e criação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Aprovar kit inicial de campanha', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='3. Conteúdo e criação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Produzir criativos de urgência', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='3. Conteúdo e criação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;

-- ============ TASKS under "4. Mídia paga e divulgação" ============
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Configurar campanhas públicos e exclusões', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='4. Mídia paga e divulgação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Revisar anúncios e páginas de destino', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='4. Mídia paga e divulgação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Monitorar e otimizar captação', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='4. Mídia paga e divulgação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Ativar remarketing de não inscritos', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='4. Mídia paga e divulgação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Publicar conteúdo orgânico de aquecimento', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='4. Mídia paga e divulgação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Ativar campanha de urgência', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='4. Mídia paga e divulgação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Executar campanha pós-live', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='4. Mídia paga e divulgação'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;

-- ============ TASKS under "5. Conteúdo e produção da live" ============
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Criar roteiro macro do workshop', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Produzir slides versão 1', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Revisar conteúdo e exercícios', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Finalizar slides CTA e materiais', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Definir plataforma cenas e equipamentos', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Preparar run of show e plano de contingência', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Realizar ensaio de conteúdo', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Realizar teste técnico completo', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Enviar lembrete D-3', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Enviar lembrete D-1', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Passagem final e checagem H-2', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Realizar workshop ao vivo 08h às 12h', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='5. Conteúdo e produção da live'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;

-- ============ TASKS under "6. Pós-evento e encerramento" ============
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Enviar agradecimento replay e CTA', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='6. Pós-evento e encerramento'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Segmentar presentes ausentes e interessados', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='6. Pós-evento e encerramento'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Produzir e publicar cortes da live', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='6. Pós-evento e encerramento'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Executar nutrição e follow-up comercial', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='6. Pós-evento e encerramento'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Consolidar métricas e custos', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='6. Pós-evento e encerramento'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
--> statement-breakpoint
INSERT INTO project_items (project_id, parent_id, kind, name, status, source, raw_json, created_at, updated_at)
SELECT p.id, e.id, 'task', 'Realizar retrospectiva e registrar aprendizados', 'A fazer', 'platform', '{"priority":"Média"}', strftime('%s','now')*1000, strftime('%s','now')*1000
FROM projects p JOIN project_items e ON e.project_id=p.id AND e.kind='epic' AND e.name='6. Pós-evento e encerramento'
WHERE p.name='Workshop Cadê o Lucro' AND p.source='platform' LIMIT 1;
