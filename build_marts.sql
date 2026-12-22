-- Step 1 Building the mart for customer data
.read 1_create_table_dw.sql

-- Step 2 DW Load data
.read 2_load_schema_dw.sql

-- Step 3: Mart - Create flat mart table (denormalized data warehouse)
.read 3_create_flat_mart.sql

-- Step 4: Mart - Create skills mart table
.read 4_create_skills_mart.sql

-- Step 5: Mart - Create priority roles mart (snapshot mart)
.read 5_create_priority_mart.sql

-- Step 6: Mart - Update priority mart
.read 6_update_priorityMart.sql

-- Step 7: Mart - Create company mart table
.read 7_create_company_mart.sql