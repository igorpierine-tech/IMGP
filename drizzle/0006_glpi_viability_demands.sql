ALTER TABLE `demands` ADD `source_status` text;
--> statement-breakpoint
ALTER TABLE `demands` ADD `source_entity` text;
--> statement-breakpoint
ALTER TABLE `demands` ADD `source_category` text;
--> statement-breakpoint
ALTER TABLE `demands` ADD `source_opened_at` text;
--> statement-breakpoint
ALTER TABLE `demands` ADD `raw_json` text;
-- [CLEANED] GLPI demand inserts removed — purged by 0019_purge_glpi_data.sql
