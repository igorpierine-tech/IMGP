-- Remove all legacy GLPI/Bom Jesus data that was seeded by earlier migrations.
-- Tables: projects, project_items, demands, audit_events
--> statement-breakpoint
DELETE FROM `project_items` WHERE `source` = 'glpi';
--> statement-breakpoint
DELETE FROM `projects` WHERE `source` = 'glpi';
--> statement-breakpoint
DELETE FROM `demands` WHERE `source` = 'glpi';
--> statement-breakpoint
DELETE FROM `audit_events` WHERE `entity_type` = 'integration' AND `entity_id` = 'glpi';
