-- duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"

-- STEP 1: Create star schema tables
.read 01_create_tables_dw.sql

-- STEP 2: Load data from CSV files into tables
.read 02_load_schema_dw.sql

-- STEP 3: Create flat mart table
.read 03_create_flat_mart.sql

-- STEP 4: Create the skills demand mart
.read 04_create_skills_mart.sql

-- STEP 5: Create the priority mart
.read 05_create_priority_mart.sql

-- STEP 6: Update the priority mart
.read 06_update_priority_mart.sql