/*
    DBT Model: VENDOR_OPEN_ITEMS
    Description: Bronze (BSIK) to Silver (VENDOR_OPEN_ITEMS) transformation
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

-- Source: Bronze layer table BSIK
WITH source_data AS (
    SELECT
    MANDT AS client,
    BUKRS AS company_code,
    LIFNR AS vendor_number,
    UMSKS AS special_gl_transaction,
    UMSKZ AS special_gl_indicator,
    AUGDT AS clearing_date,
    AUGBL AS clearing_document,
    ZUONR AS assignment,
    GJAHR AS fiscal_year,
    BELNR AS document_number,
    BUZEI AS line_item,
    BUDAT AS posting_date,
    BLDAT AS document_date,
    BLART AS document_type,
    BSCHL AS posting_key,
    KOART AS account_type,
    SHKZG AS debit_credit_indicator,
    GSBER AS business_area,
    MWSKZ AS tax_code,
    DMBTR AS amount_local_currency,
    WRBTR AS amount_document_currency,
    KZBTR AS original_reduction_amount,
    DMBE2 AS amount_in_second_local_currency,
    DMBE3 AS amount_in_third_local_currency,
    PSWBT AS amount_global_currency,
    PSWSL AS global_currency,
    WAERS AS currency,
    HKONT AS gl_account,
    PRCTR AS profit_center,
    KOSTL AS cost_center,
    AUFNR AS order_number,
    EBELN AS purchasing_document,
    EBELP AS purchasing_item,
    ZFBDT AS baseline_date,
    ZTERM AS payment_terms,
    ZBD1T AS cash_discount_days_1,
    ZBD1P AS cash_discount_percent_1,
    ZBD2T AS cash_discount_days_2,
    ZBD2P AS cash_discount_percent_2,
    ZBD3T AS net_payment_terms,
    SKFBT AS cash_discount_amount,
    SKNTO AS cash_discount_taken,
    WSKTO AS cash_discount_in_document_currency,
    ZLSCH AS payment_method,
    ZLSPR AS payment_block,
    SGTXT AS item_text,
    MANSP AS dunning_block,
    XREF1 AS reference_key_1,
    XREF2 AS reference_key_2,
    REBZG AS invoice_reference
    FROM {{ source('bronze', 'BSIK') }}
    
)

SELECT * FROM source_data
