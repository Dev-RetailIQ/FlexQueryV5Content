SELECT INVOICE_V.SBS_NO,
       INVOICE_V.STORE_NO,
       INVC_ITEM_V.ITEM_SID,
	   
	   -- 7Day sales
	   
       SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-7 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY
                WHEN INVC_TYPE = 2 THEN QTY*-1
                ELSE 0
               END
            END  
          ) AS LAST7_SOLD_QTY,
         SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-7 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY * COST
                WHEN INVC_TYPE = 2 THEN QTY * COST * -1
                ELSE 0
               END
            END  
           ) AS LAST7_SOLD_EXT_COST,
        SUM(
            CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-7 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * ORIG_PRICE
					WHEN INVC_TYPE = 2 THEN QTY * ORIG_PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT)
					WHEN INVC_TYPE = 2 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST7_SOLD_EXT_ORIG_PRICE,
        SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-7 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * PRICE
					WHEN INVC_TYPE = 2 THEN QTY * PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0))
					WHEN INVC_TYPE = 2 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0)) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST7_SOLD_EXT_PRICE,

        -- 14Day sales
		
       SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-14 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY
                WHEN INVC_TYPE = 2 THEN QTY*-1
                ELSE 0
               END
            END  
          ) AS LAST14_SOLD_QTY,
         SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-14 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY * COST
                WHEN INVC_TYPE = 2 THEN QTY * COST * -1
                ELSE 0
               END
            END  
           ) AS LAST14_SOLD_EXT_COST,
        SUM(
            CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-14 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * ORIG_PRICE
					WHEN INVC_TYPE = 2 THEN QTY * ORIG_PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT)
					WHEN INVC_TYPE = 2 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST14_SOLD_EXT_ORIG_PRICE,
        SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-14 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * PRICE
					WHEN INVC_TYPE = 2 THEN QTY * PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0))
					WHEN INVC_TYPE = 2 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0)) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST14_SOLD_EXT_PRICE,

		-- 21 Day sales
		
       SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-21 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY
                WHEN INVC_TYPE = 2 THEN QTY*-1
                ELSE 0
               END
            END  
          ) AS LAST21_SOLD_QTY,
         SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-21 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY * COST
                WHEN INVC_TYPE = 2 THEN QTY * COST * -1
                ELSE 0
               END
            END  
           ) AS LAST21_SOLD_EXT_COST,
        SUM(
            CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-21 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * ORIG_PRICE
					WHEN INVC_TYPE = 2 THEN QTY * ORIG_PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT)
					WHEN INVC_TYPE = 2 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST21_SOLD_EXT_ORIG_PRICE,
        SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-21 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * PRICE
					WHEN INVC_TYPE = 2 THEN QTY * PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0))
					WHEN INVC_TYPE = 2 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0)) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST21_SOLD_EXT_PRICE,
		   
        -- 28Day sales
		
       SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-28 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY
                WHEN INVC_TYPE = 2 THEN QTY*-1
                ELSE 0
               END
            END  
          ) AS LAST28_SOLD_QTY,
         SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-28 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY * COST
                WHEN INVC_TYPE = 2 THEN QTY * COST * -1
                ELSE 0
               END
            END  
           ) AS LAST28_SOLD_EXT_COST,
        SUM(
            CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-28 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * ORIG_PRICE
					WHEN INVC_TYPE = 2 THEN QTY * ORIG_PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT)
					WHEN INVC_TYPE = 2 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST28_SOLD_EXT_ORIG_PRICE,
        SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-28 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * PRICE
					WHEN INVC_TYPE = 2 THEN QTY * PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0))
					WHEN INVC_TYPE = 2 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0)) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST28_SOLD_EXT_PRICE,		   

        -- 35Day sales
		
       SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-35 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY
                WHEN INVC_TYPE = 2 THEN QTY*-1
                ELSE 0
               END
            END  
          ) AS LAST35_SOLD_QTY,
         SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-35 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY * COST
                WHEN INVC_TYPE = 2 THEN QTY * COST * -1
                ELSE 0
               END
            END  
           ) AS LAST35_SOLD_EXT_COST,
        SUM(
            CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-35 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * ORIG_PRICE
					WHEN INVC_TYPE = 2 THEN QTY * ORIG_PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT)
					WHEN INVC_TYPE = 2 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST35_SOLD_EXT_ORIG_PRICE,
        SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-35 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * PRICE
					WHEN INVC_TYPE = 2 THEN QTY * PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0))
					WHEN INVC_TYPE = 2 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0)) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST35_SOLD_EXT_PRICE,		   

        -- 42Day sales
		
       SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-42 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY
                WHEN INVC_TYPE = 2 THEN QTY*-1
                ELSE 0
               END
            END  
          ) AS LAST42_SOLD_QTY,
         SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-42 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
                WHEN INVC_TYPE = 0 THEN QTY * COST
                WHEN INVC_TYPE = 2 THEN QTY * COST * -1
                ELSE 0
               END
            END  
           ) AS LAST42_SOLD_EXT_COST,
        SUM(
            CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-42 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * ORIG_PRICE
					WHEN INVC_TYPE = 2 THEN QTY * ORIG_PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT)
					WHEN INVC_TYPE = 2 THEN QTY * (ORIG_PRICE - ORIG_TAX_AMT) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST42_SOLD_EXT_ORIG_PRICE,
        SUM(
           CASE
             WHEN TRUNC(CREATED_DATE) NOT BETWEEN  TRUNC(SYSDATE)-42 AND TRUNC(SYSDATE)-1 THEN 0
             ELSE
              CASE 
			    WHEN USE_VAT = 0 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * PRICE
					WHEN INVC_TYPE = 2 THEN QTY * PRICE * -1
					ELSE 0
				  END
				WHEN USE_VAT = 1 then
				  CASE
					WHEN INVC_TYPE = 0 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0))
					WHEN INVC_TYPE = 2 THEN QTY * (PRICE - NVL(TAX_AMT,0)-NVL(TAX_AMT2,0)) * -1
					ELSE 0
				  END  
		      END   
            END  
           ) AS LAST42_SOLD_EXT_PRICE		   
		   
  FROM CMS.INVOICE_V
    INNER JOIN CMS.INVC_ITEM_V
      ON INVOICE_V.INVC_SID = INVC_ITEM_V.INVC_SID
  WHERE
       (
        (INVOICE_V.INVC_TYPE = 2 OR 
         INVOICE_V.INVC_TYPE =0 ) AND 
      INVOICE_V.INVC_NO <> 0 AND 
      INVOICE_V.HELD =0 AND
      INVOICE_V.REF_INVC_SID is null )
  AND (KIT_FLAG <>3 AND KIT_FLAG <>4)
  --AND SBS_NO=1

  GROUP BY INVOICE_V.SBS_NO,
           INVOICE_V.STORE_NO,
           INVC_ITEM_V.ITEM_SID
