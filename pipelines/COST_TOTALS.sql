/*
    DBT Model: COST_TOTALS
    Description: Bronze (COSS) to Silver (COST_TOTALS) transformation
    Pipeline Type: INITIAL
    Generated: 2026-07-21 11:23:56
*/

{{
    config(
        materialized='table',
        schema='sap_hana',
        tags=['bronze_to_silver', 'initial_load', 'sap']
    )
}}

-- Source: Bronze layer table COSS
WITH source_data AS (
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
    FROM {{ source('bronze', 'COSS') }}
    
)

SELECT * FROM source_data
