WITH ITEM_SALES AS
(SELECT INVC_ITEM_V.INVC_SID,
               INVOICE_V.SBS_NO,
               INVOICE_V.STORE_NO,
               INVOICE_V.CREATED_DATE,
               INVOICE_V.INVC_NO,
               INVOICE_V.CLERK_ID,
               INVOICE_V.CLERK_ID2,
               INVOICE_V.CLERK_ID3,
               INVOICE_V.CLERK_ID4,
               INVOICE_V.CLERK_ID5,
               INVOICE_V.ACTIVITY_PERC,
               INVOICE_V.ACTIVITY_PERC2,
               INVOICE_V.ACTIVITY_PERC3,
               INVOICE_V.ACTIVITY_PERC4,
               INVOICE_V.ACTIVITY_PERC5,
               INVC_ITEM_V.ITEM_POS,
               INVC_ITEM_V.ITEM_SID,
               INVENTORY_V.VEND_CODE,
               INVENTORY_V.DCS_CODE,
               SUBSTR(DCS_CODE,1,3) AS DEPT, 
               SUBSTR(DCS_CODE,4,3) AS CLASS, 
               SUBSTR(DCS_CODE,7,3) AS SUB_CLASS, 
                INVC_ITEM_V.CLERK_ID AS LINE_CLERK_ID,
               INVC_ITEM_V.CLERK_ID2 AS LINE_CLERK_ID2,
               INVC_ITEM_V.CLERK_ID3 AS LINE_CLERK_ID3,
               INVC_ITEM_V.CLERK_ID4 AS LINE_CLERK_ID4,
               INVC_ITEM_V.CLERK_ID5 AS LINE_CLERK_ID5,
               INVC_ITEM_V.activity_perc AS LINE_ACTIVITY_PERC,
               INVC_ITEM_V.activity_perc2 AS LINE_ACTIVITY_PERC2,
               INVC_ITEM_V.activity_perc3 AS LINE_ACTIVITY_PERC3,
               INVC_ITEM_V.activity_perc4 AS LINE_ACTIVITY_PERC4,
               INVC_ITEM_V.activity_perc5 AS LINE_ACTIVITY_PERC5,
               INVC_ITEM_V.KIT_FLAG,
               INVC_ITEM_V.COMM_AMT2,
               INVC_ITEM_V.COMM_AMT3,
               INVC_ITEM_V.COMM_AMT4,
               INVC_ITEM_V.COMM_AMT5,
               CASE INVC_ITEM_V.KIT_FLAG 
                  WHEN 1 THEN 'Kit'
                  WHEN 2 THEN 'Broken Kit'
                  WHEN 3 THEN 'Package'
                  WHEN 4 THEN 'Kit Item'
                  WHEN 5 THEN 'Package Item'
                  WHEN 6 THEN 'Gift Card Stored Value'
                  WHEN 7 THEN 'Gift Card Prepaid'
                  WHEN 8 THEN 'Gift Certificate'
                  ELSE NULL
                END AS INVC_KIT_FLAG_DESC,
                
               
               
              
              CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN 
                    CASE 
                     WHEN INVC_ITEM_V.TAX_AMT IS NULL THEN 0
                     ELSE INVC_ITEM_V.TAX_AMT*INVC_ITEM_V.QTY
                       
                    END
                  WHEN 2 THEN 
                    CASE 
                     WHEN INVC_ITEM_V.TAX_AMT IS NULL THEN 0
                     ELSE INVC_ITEM_V.TAX_AMT*INVC_ITEM_V.QTY*-1
                       
                    END
                  ELSE 0
                END AS LINE_TAX_AMT,
              
                 CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN 
                    CASE 
                     WHEN INVC_ITEM_V.TAX_AMT2 IS NULL THEN 0
                     ELSE INVC_ITEM_V.TAX_AMT2*INVC_ITEM_V.QTY
                       
                    END
                  WHEN 2 THEN 
                    CASE 
                     WHEN INVC_ITEM_V.TAX_AMT2 IS NULL THEN 0
                     ELSE INVC_ITEM_V.TAX_AMT2*INVC_ITEM_V.QTY*-1
                       
                    END
                  ELSE 0
                END AS LINE_TAX_AMT2,
              
              
                
                CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN INVC_ITEM_V.QTY
                  WHEN 2 THEN INVC_ITEM_V.QTY*-1
                  ELSE 0
                END AS LINE_QTY,
                
              --EXT NETT PRICE
              
              
                 CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN INVC_ITEM_V.COST*INVC_ITEM_V.QTY
                  WHEN 2 THEN INVC_ITEM_V.COST*INVC_ITEM_V.QTY*-1
                  ELSE 0
                END AS LINE_EXT_COST,
              
                CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN
                  
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN (INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT)*INVC_ITEM_V.QTY
                      ELSE INVC_ITEM_V.ORIG_PRICE*INVC_ITEM_V.QTY
                    END
                  WHEN 2 THEN 
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN (INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT)*INVC_ITEM_V.QTY*-1
                      ELSE INVC_ITEM_V.ORIG_PRICE*INVC_ITEM_V.QTY*-1
                    END
                  ELSE 0
                END AS LINE_EXT_ORIG_PRICE,
              
                CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN
                  
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN (INVC_ITEM_V.ORIG_PRICE)*INVC_ITEM_V.QTY
                      ELSE (INVC_ITEM_V.ORIG_PRICE+INVC_ITEM_V.ORIG_TAX_AMT)*INVC_ITEM_V.QTY
                    END
                  WHEN 2 THEN 
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN (INVC_ITEM_V.ORIG_PRICE)*INVC_ITEM_V.QTY*-1
                      ELSE (INVC_ITEM_V.ORIG_PRICE+INVC_ITEM_V.ORIG_TAX_AMT)*INVC_ITEM_V.QTY*-1
                    END
                  ELSE 0
                END AS LINE_EXT_ORIG_PRICE_WT,
              
                 CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN INVC_ITEM_V.ORIG_TAX_AMT*INVC_ITEM_V.QTY
                  WHEN 2 THEN INVC_ITEM_V.ORIG_TAX_AMT*INVC_ITEM_V.QTY*-1
                  ELSE 0
                END AS LINE_EXT_ORIG_TAX_AMT,
              
                CASE 
                  WHEN INVC_ITEM_V.TAX_AMT2 IS NULL THEN 
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY
                          WHEN 2 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                    END
                  ELSE  
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY
                          WHEN 2 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                    END
                END AS LINE_EXT_PRICE,
              
                 CASE 
                  WHEN INVC_ITEM_V.TAX_AMT2 IS NULL THEN 
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY
                          WHEN 2 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.PRICE+INVC_ITEM_V.TAX_AMT)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.PRICE+INVC_ITEM_V.TAX_AMT)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                    END
                  ELSE  
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY
                          WHEN 2 THEN INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.PRICE+INVC_ITEM_V.TAX_AMT+INVC_ITEM_V.TAX_AMT2)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.PRICE+INVC_ITEM_V.TAX_AMT+INVC_ITEM_V.TAX_AMT2)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                    END
                END AS LINE_EXT_PRICE_WT,
              
              
                 --DISCOUNT
                CASE 
                  WHEN INVC_ITEM_V.TAX_AMT2 IS NULL THEN 
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN ((INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT)-(INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT))*INVC_ITEM_V.QTY
                          WHEN 2 THEN ((INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT)-(INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT))*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.PRICE)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.PRICE*INVC_ITEM_V.QTY)*-1
                          ELSE 0
                        END 
                    END
                  ELSE  
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN ((INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT)-(INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2))*INVC_ITEM_V.QTY
                          WHEN 2 THEN ((INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT)-(INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2))*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.PRICE)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.ORIG_PRICE- INVC_ITEM_V.PRICE)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                    END
                END AS LINE_EXT_DISCOUNT,
              
               
                CASE 
                  WHEN (INVC_ITEM_V.TAX_AMT2 IS NULL) OR (INVC_ITEM_V.TAX_AMT2=0) THEN 0
                    
                  ELSE
                    CASE INVOICE_V.INVC_TYPE
                      WHEN 0 then (INVC_ITEM_V.TAX_AMT2*INVC_ITEM_V.QTY)
                      WHEN 2 then (INVC_ITEM_V.TAX_AMT2*INVC_ITEM_V.QTY)*-1
                      else 0
                    END
              
                END AS LINE_EXT_TAX_AMT2,
              
                CASE 
                  WHEN (INVC_ITEM_V.TAX_AMT IS NULL) OR (INVC_ITEM_V.TAX_AMT=0) THEN 0
                    ELSE
                      CASE INVOICE_V.INVC_TYPE
                        WHEN 0 then (INVC_ITEM_V.TAX_AMT*INVC_ITEM_V.QTY)
                        WHEN 2 then (INVC_ITEM_V.TAX_AMT*INVC_ITEM_V.QTY)*-1
                        else 0
                      END
                 
              
                END AS LINE_EXT_TAX_AMT,
              
               CASE 
                  WHEN (INVC_ITEM_V.TAX_AMT2 IS NULL) OR (INVC_ITEM_V.TAX_AMT2=0) THEN 
                   CASE INVOICE_V.INVC_TYPE
                      WHEN 0 then (INVC_ITEM_V.TAX_AMT*INVC_ITEM_V.QTY)
                      WHEN 2 then (INVC_ITEM_V.TAX_AMT*INVC_ITEM_V.QTY)*-1
                      else 0
                    END 
                    
                  ELSE
                    CASE INVOICE_V.INVC_TYPE
                      WHEN 0 then ((INVC_ITEM_V.TAX_AMT2+INVC_ITEM_V.TAX_AMT)*INVC_ITEM_V.QTY)
                      WHEN 2 then ((INVC_ITEM_V.TAX_AMT2+INVC_ITEM_V.TAX_AMT))*-1
                      else 0
                    END
              
                END AS LINE_EXT_TOTAL_TAX,
              
                            
                             
                 --MARGIN
                CASE 
                  WHEN INVC_ITEM_V.TAX_AMT2 IS NULL THEN 
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN ((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT)-INVC_ITEM_V.COST)*INVC_ITEM_V.QTY
                          WHEN 2 THEN ((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT)-INVC_ITEM_V.COST)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.COST)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.COST*INVC_ITEM_V.QTY)*-1
                          ELSE 0
                        END 
                    END
                  ELSE  
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN ((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2)-INVC_ITEM_V.COST)*INVC_ITEM_V.QTY
                          WHEN 2 THEN ((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2)-INVC_ITEM_V.COST)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.COST)*INVC_ITEM_V.QTY
                          WHEN 2 THEN (INVC_ITEM_V.PRICE-INVC_ITEM_V.COST*INVC_ITEM_V.QTY)*-1
                          ELSE 0
                        END 
                    END
                END AS LINE_EXT_MARGIN
                
               



      FROM CMS.INVC_ITEM_V
        LEFT JOIN CMS.INVOICE_V
          ON INVC_ITEM_V.INVC_SID = INVOICE_V.INVC_SID
        LEFT JOIN INVENTORY_V 
          ON INVC_ITEM_V.ITEM_SID = INVENTORY_V.ITEM_SID
          WHERE (KIT_FLAG <> 4 AND KIT_FLAG <6 AND KIT_FLAG <>3) 
     AND INVOICE_V.CREATED_DATE BETWEEN TO_DATE('01/01/2021 00:00:00', 'DD/MM/YYYY HH24:MI:SS') AND TO_DATE('31/12/2021 23:59:59', 'DD/MM/YYYY HH24:MI:SS')    
     AND
                 (INVC_TYPE = 2 OR INVC_TYPE =0 ) AND 
                  INVC_NO <> 0 AND 
                  INVOICE_V.HELD =0 AND
                  INVOICE_V.REF_INVC_SID IS NULL)
   

SELECT
  ISA.*,
  CASE
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN 0.2
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.25
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN 0.25
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN 0.25
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN 0.25
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.33
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.33
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.33
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.33
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN 0.33
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN 0.33
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.5
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.5
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN 0.5
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN 0.5

    ELSE 1
  END AS LINE_CLERK_RATIO,
    CASE
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN (LINE_QTY/INVC_QTY)/5 
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN (LINE_QTY/INVC_QTY)/4
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN (LINE_QTY/INVC_QTY)/4
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN (LINE_QTY/INVC_QTY)/4
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN (LINE_QTY/INVC_QTY)/4
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN (LINE_QTY/INVC_QTY)/3
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN (LINE_QTY/INVC_QTY)/3
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN (LINE_QTY/INVC_QTY)/3
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN (LINE_QTY/INVC_QTY)/3
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN (LINE_QTY/INVC_QTY)/3
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN (LINE_QTY/INVC_QTY)/3
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NOT NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN (LINE_QTY/INVC_QTY)/2
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NOT NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NULL THEN (LINE_QTY/INVC_QTY)/2
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NOT NULL AND  LINE_CLERK_ID5 IS NULL THEN(LINE_QTY/INVC_QTY)/2
    WHEN LINE_CLERK_ID IS NOT NULL AND LINE_CLERK_ID2 IS NULL AND LINE_CLERK_ID3 IS NULL AND LINE_CLERK_ID4 IS NULL AND  LINE_CLERK_ID5 IS NOT NULL THEN (LINE_QTY/INVC_QTY)/2

    ELSE 1
  END AS LINE_CLERK_INV_COUNT_SHARE

FROM
  ITEM_SALES ISA
LEFT JOIN 
  (SELECT 
   INVC_SID,
   SUM(LINE_QTY) INVC_QTY

FROM 
  ITEM_SALES
  GROUP BY 
    INVC_SID) IQ
ON IQ.INVC_SID = ISA.INVC_SID