Select count(*) COUNT from (
SELECT INVC_SID,
       TO_CLOB('{ "sapTender": [') ||
       REPLACE(
         LTRIM(
           TO_CLOB(
             MAX(
               SYS_CONNECT_BY_PATH(
                 '{"tenderNumber": "' || seq || '",' ||
                 '"tenderTypeCode": "' || REPLACE(TENDER_NAME, '"', '\"') || '",' ||
                 '"tenderAmount": "' || AMT || '",' ||
                 '"tenderCurrency": "' || CURRENCY_NAME || '",' ||
                 '"tenderId": "' || NVL(TENDER_ID, '') || '",' ||
                 '"sapCreditcard": {' ||
                 '"paymentCard": "' || NVL(CRD_NAME, '') || '",' ||
                 '"expirationDate": "' || NVL(EXP_DATE, '') || '",' ||
                 '"adjudicationCode": "' || NVL(AUTH, '') || '"' ||
                 '}}', '|'
               )
             )
           ), '|'
         ), '|', ','
       ) || ']}'
       AS JSON_TENDERS
FROM (
  SELECT tnd.*,
         ROW_NUMBER() OVER (PARTITION BY INVC_SID ORDER BY rn) AS seq
  FROM (
    SELECT INVC_SID,
           TENDER_NO,
           TENDER_NAME,
           AMT,
           CURRENCY_NAME,
           TENDER_ID,
           CRD_NAME,
           EXP_DATE,
           AUTH,
           ROW_NUMBER() OVER (PARTITION BY INVC_SID ORDER BY TENDER_NO) AS rn
    FROM (SELECT
       TNDR.SBS_NO,
       INVC_SID,
       CREATED_DATE,
       TENDER_NO,
       TENDER_TYPE,
       CASE TENDER_TYPE
          WHEN 0 THEN 'CASH'
          WHEN 1 THEN 'CHEQUE'
          WHEN 2 THEN 'CREDIT CARD'
          WHEN 3 THEN 'COD'
          WHEN 4 THEN 'CHARGE'
          WHEN 5 THEN 'STORE CREDIT'
          WHEN 6 THEN 'SPLIT'
          WHEN 7 THEN 'DEPOSIT'
          WHEN 8 THEN 'PAYMENTS'
          WHEN 9 THEN 'GIFT CERTIFICATE'
          WHEN 10 THEN 'GIFT CARD'
          WHEN 11 THEN 'DEBIT CARD'
          WHEN 12 THEN 'FOREIGN CURRENCY'
          WHEN 13 THEN 'TRAVELLERS CHEQUE'
          WHEN 14 THEN 'FOREIGN CHEQUE'
          WHEN 15 THEN 'CENTRAL GIFT CARD'
          WHEN 16 THEN 'CENTRAL GIFT CERTIFICATE'
          WHEN 17 THEN 'CENTRAL CREDIT'
          WHEN 18 THEN 'CUSTOMER LOYALTY'
          ELSE 'UNKNOWN'
       END AS TENDER_NAME,
       CURRENCY_NAME,
       AMT,
       TNDR.CRD_TYPE,
       CASE
         WHEN TENDER_TYPE = 2 THEN
           CASE WHEN (TNDR.CRD_TYPE IS NULL) AND (EFTDATA1 is not null) THEN EFTDATA1     
                WHEN (TNDR.CRD_TYPE IS NULL) AND (EFTDATA1 is null)  THEN CAST('OTHER' AS NVARCHAR2(6))
                else CRD_NAME 
           END
       END AS CRD_NAME,
       EXP_DATE,
       AUTH,
       TENDER_ID


FROM
(SELECT 
       SBS_NO,
       CREATED_DATE,
       INVC_TENDER.INVC_SID,
       INVC_TENDER.TENDER_NO,
       INVC_TENDER.TENDER_TYPE,
       INVC_TENDER.CURRENCY_NAME,
       INVC_TENDER.AMT,
       INVC_TENDER.CRD_TYPE,
       INVC_TENDER.CRD_EXP_YEAR || INVC_TENDER.CRD_EXP_MONTH AS EXP_DATE,
       REGEXP_REPLACE(INVC_TENDER.AUTH, '[^a-zA-Z0-9 _]', '') AUTH,
       CASE 
         WHEN EFTDATA7 IS NULL THEN NULL
         WHEN INSTR(EFTDATA7, 'x') > 0 THEN EFTDATA7
         ELSE NULL
       END TENDER_ID,
       EFTDATA1
  FROM CMS.INVC_TENDER
  LEFT JOIN INVOICE 
    ON invoice.INVC_SID = INVC_TENDER.INVC_SID
  WHERE  NOT ((sbs_no = 3) and (CRD_TYPE IS NULL)) AND

INVOICE.CREATED_DATE BETWEEN TO_DATE('01/01/2025 00:00:00', 'DD/MM/YYYY HH24:MI:SS') AND TO_DATE('31/12/2025 23:59:59', 'DD/MM/YYYY HH24:MI:SS')
) TNDR
  LEFT JOIN CREDIT_CARD CC
    ON TNDR.SBS_NO =cc.SBS_NO AND TNDR.CRD_TYPE = CC.CRD_TYPE

)
  ) tnd
)
CONNECT BY PRIOR INVC_SID = INVC_SID AND PRIOR seq = seq - 1
START WITH seq = 1
GROUP BY INVC_SID) CQ