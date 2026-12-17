-- Checks to run in Workbench (take screenshots of the results)
SELECT VERSION();
SHOW DATABASES;
SELECT SCHEMA_NAME, DEFAULT_CHARACTER_SET_NAME, DEFAULT_COLLATION_NAME
  FROM information_schema.SCHEMATA WHERE SCHEMA_NAME = 'canteen_db';
USE canteen_db;
SHOW TABLES;
SHOW GRANTS FOR 'canteen_app'@'localhost';
SELECT * FROM menu_items;
