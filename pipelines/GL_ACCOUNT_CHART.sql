/*
    DBT Model: GL_ACCOUNT_CHART
    Description: Bronze (SKA1) to Silver (GL_ACCOUNT_CHART) transformation
    Pipeline Type: INITIAL
    Generated: 2026-07-28 12:12:30
*/

{{
    config(
        materialized='table',
        schema='sap_hana',
        tags=['bronze_to_silver', 'initial_load', 'sap']
    )
}}

-- Source: Bronze layer table SKA1
WITH source_data AS (
    SELECT
    MANDT AS client,
    KTOPL AS chart_of_accounts,
    SAKNR AS gl_account_number,
    XBILK AS balance_sheet_account,
    SAKAN AS g_l_account_short_text,
    ERDAT AS created_on,
    ERNAM AS created_by,
    KTOKS AS g_l_account_group,
    XSPEB AS blocked_for_posting,
    XLOEV AS marked_for_deletion,
    FUNC_AREA AS functional_area,
    XSPEA AS blocked_for_planning,
    MUSTR AS sample_account_number,
    MPROF AS matchcode_profile,
    MCOD1 AS search_term,
    BILKT AS account_group,
    GVTYP AS pandl_statement_account_type,
    GVTXT AS description_pandl_account_type,
    VBUND AS trading_partner,
    XINTB AS interest_calculation,
    XSALH AS relevant_to_cash_flow,
    XGKOM AS commitments_management,
    XKRES AS consolidation_in_group_chart_of_accounts,
    XLGCLR AS post_automatically_only,
    BEGRU AS authorization_group,
    FIPRO AS fund,
    TMVTY AS treasury_account_type,
    KTOPM AS reference_account,
    KTOPV AS reference_account_consolidated,
    XVCTR AS balance_audit_trail
    FROM {{ source('bronze', 'SKA1') }}
    
)

SELECT * FROM source_data
