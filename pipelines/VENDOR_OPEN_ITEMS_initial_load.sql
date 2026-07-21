-- ============================================================================
-- INITIAL LOAD: VENDOR_OPEN_ITEMS
-- Bronze (BSIK) to Silver (VENDOR_OPEN_ITEMS) transformation (Full table load)
-- Generated: 2026-07-21 21:01:22
-- ============================================================================

-- Step 1: Truncate target Silver table
TRUNCATE TABLE IF EXISTS INTERMEDIATE.SAP_HANA.VENDOR_OPEN_ITEMS;

-- Step 2: Load all data from Bronze to Silver with field mapping
INSERT INTO INTERMEDIATE.SAP_HANA.VENDOR_OPEN_ITEMS (
    client,
    company_code,
    vendor_number,
    special_gl_transaction,
    special_gl_indicator,
    clearing_date,
    clearing_document,
    assignment,
    fiscal_year,
    document_number,
    line_item,
    posting_date,
    document_date,
    document_type,
    posting_key,
    account_type,
    debit_credit_indicator,
    business_area,
    tax_code,
    amount_local_currency,
    amount_document_currency,
    original_reduction_amount,
    amount_in_second_local_currency,
    amount_in_third_local_currency,
    amount_global_currency,
    global_currency,
    currency,
    gl_account,
    profit_center,
    cost_center,
    order_number,
    purchasing_document,
    purchasing_item,
    baseline_date,
    payment_terms,
    cash_discount_days_1,
    cash_discount_percent_1,
    cash_discount_days_2,
    cash_discount_percent_2,
    net_payment_terms,
    cash_discount_amount,
    cash_discount_taken,
    cash_discount_in_document_currency,
    payment_method,
    payment_block,
    item_text,
    dunning_block,
    reference_key_1,
    reference_key_2,
    invoice_reference
)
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
FROM LANDING.SAP_HANA.BSIK
WHERE 1=1;

-- Step 3: Verify row counts
SELECT 
    'Bronze' as LAYER,
    COUNT(*) as ROW_COUNT
FROM LANDING.SAP_HANA.BSIK
UNION ALL
SELECT 
    'Silver' as LAYER,
    COUNT(*) as ROW_COUNT
FROM INTERMEDIATE.SAP_HANA.VENDOR_OPEN_ITEMS;

-- ============================================================================
-- END OF INITIAL LOAD
-- ============================================================================
