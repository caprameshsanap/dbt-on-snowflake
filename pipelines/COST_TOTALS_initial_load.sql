-- ============================================================================
-- INITIAL LOAD: COST_TOTALS
-- Bronze (COSS) to Silver (COST_TOTALS) transformation (Full table load)
-- Generated: 2026-07-21 11:19:33
-- ============================================================================

-- Step 1: Truncate target Silver table
TRUNCATE TABLE IF EXISTS INTERMEDIATE.SAP_HANA.COST_TOTALS;

-- Step 2: Load all data from Bronze to Silver with field mapping
INSERT INTO INTERMEDIATE.SAP_HANA.COST_TOTALS (
    client,
    controlling_area,
    cost_center,
    fiscal_year,
    value_type,
    version,
    cost_element,
    account_assignment,
    origin_group,
    company_code,
    business_transaction,
    value_period_01,
    value_period_02,
    value_period_03,
    value_period_04,
    value_period_05,
    value_period_06,
    value_period_07,
    value_period_08,
    value_period_09,
    value_period_10,
    value_period_11,
    value_period_12,
    value_period_13,
    value_period_14,
    value_period_15,
    value_period_16,
    quantity_period_01,
    quantity_period_02,
    quantity_period_03,
    quantity_period_04,
    quantity_period_05,
    quantity_period_06,
    quantity_period_07,
    quantity_period_08,
    quantity_period_09,
    quantity_period_10,
    quantity_period_11,
    quantity_period_12,
    unit_of_measure
)
SELECT
    MANDT AS client,
    KOKRS AS controlling_area,
    KOSTL AS cost_center,
    GJAHR AS fiscal_year,
    WRTTP AS value_type,
    VERSN AS version,
    KSTAR AS cost_element,
    BEKNZ AS account_assignment,
    HRKFT AS origin_group,
    BUKRS AS company_code,
    VRGNG AS business_transaction,
    WT001 AS value_period_01,
    WT002 AS value_period_02,
    WT003 AS value_period_03,
    WT004 AS value_period_04,
    WT005 AS value_period_05,
    WT006 AS value_period_06,
    WT007 AS value_period_07,
    WT008 AS value_period_08,
    WT009 AS value_period_09,
    WT010 AS value_period_10,
    WT011 AS value_period_11,
    WT012 AS value_period_12,
    WT013 AS value_period_13,
    WT014 AS value_period_14,
    WT015 AS value_period_15,
    WT016 AS value_period_16,
    ME001 AS quantity_period_01,
    ME002 AS quantity_period_02,
    ME003 AS quantity_period_03,
    ME004 AS quantity_period_04,
    ME005 AS quantity_period_05,
    ME006 AS quantity_period_06,
    ME007 AS quantity_period_07,
    ME008 AS quantity_period_08,
    ME009 AS quantity_period_09,
    ME010 AS quantity_period_10,
    ME011 AS quantity_period_11,
    ME012 AS quantity_period_12,
    MEINH AS unit_of_measure
FROM LANDING.SAP_HANA.COSS
WHERE 1=1;

-- Step 3: Verify row counts
SELECT 
    'Bronze' as LAYER,
    COUNT(*) as ROW_COUNT
FROM LANDING.SAP_HANA.COSS
UNION ALL
SELECT 
    'Silver' as LAYER,
    COUNT(*) as ROW_COUNT
FROM INTERMEDIATE.SAP_HANA.COST_TOTALS;

-- ============================================================================
-- END OF INITIAL LOAD
-- ============================================================================
