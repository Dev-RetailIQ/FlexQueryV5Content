SELECT 
  INVCITM.*,
  CASE
    WHEN INVC_TYPE_ID = 7 then HISEC_TYPE
    ELSE INVC_TYPE
  END AS CTRL_INVC_TYPE, 
  CASE
    WHEN INVC_TYPE_ID = 7 and HISEC_TYPE_ID = 3 then cast((select COMMENTS from INVC_COMMENT_V IC WHERE IC.INVC_SID = INVCITM.INVC_SID and COMMENT_NO=1) AS NVARCHAR2(40))
    WHEN INVC_TYPE_ID = 7 and HISEC_TYPE_ID = 2 THEN NOTE
    WHEN INVC_TYPE_ID = 3 then cashierId
    WHEN INVC_TYPE_ID = 4 then cashierId
    WHEN HISEC_TYPE_ID = 10 then (SELECT EMPL_NAME from EMPLOYEE_V EMP where EMPL_ID=(Select CREATEDBY_ID from ZOUT_CONTROL_V ZO where ZO.OPEN_INVC_SID = INVCITM.INVC_SID))
    WHEN HISEC_TYPE_ID = 11 then (SELECT EMPL_NAME from EMPLOYEE_V EMP where EMPL_ID=(Select CREATEDBY_ID from ZOUT_CONTROL_V ZO where ZO.CLOSE_INVC_SID = INVCITM.INVC_SID))
    ELSE DISB_REASON
  END AS CTRL_INFO1,
  CASE
    WHEN INVC_TYPE_ID = 7 and HISEC_TYPE_ID = 3 then cast((select COMMENTS from INVC_COMMENT_V IC WHERE IC.INVC_SID = INVCITM.INVC_SID and COMMENT_NO=2) AS NVARCHAR2(40))
    WHEN INVC_TYPE_ID = 3 then CAST(beginTimestamp AS NVARCHAR2(40))
    WHEN INVC_TYPE_ID = 4 then CAST(beginTimestamp AS NVARCHAR2(40))
    WHEN HISEC_TYPE_ID = 10 then (Select CAST(TENDER_TOTAL_OPEN as NVARCHAR2(40)) from ZOUT_CONTROL_V ZO where ZO.OPEN_INVC_SID = INVCITM.INVC_SID)
    WHEN HISEC_TYPE_ID = 11 then (Select CAST(TENDER_TOTAL_CLOSE as NVARCHAR2(40)) from ZOUT_CONTROL_V ZO where ZO.CLOSE_INVC_SID = INVCITM.INVC_SID)||' DIFF = '||(Select CAST(OVER_SHORT_AMT as NVARCHAR2(40)) from ZOUT_CONTROL_V ZO where ZO.CLOSE_INVC_SID = INVCITM.INVC_SID)
    WHEN HISEC_TYPE_ID = 4 then CAST((Select AMT from INVC_FEE_V IF where if.invc_sid = INVCITM.INVC_SID) as NVARCHAR2(40))
    WHEN HISEC_TYPE_ID between 12 and 14 then CAST((Select AMT from INVC_FEE_V IF where if.invc_sid = INVCITM.INVC_SID) as NVARCHAR2(40))
  END AS CTRL_INFO2, 
  
   (SELECT UPC FROM INVN_SBS_V ISI WHERE ISI.SBS_NO = INVCITM.SBS_NO AND ISI.ITEM_SID = INVCITM.ITEM_SID) ITEMID,
          INVENTORY_V.VEND_CODE,
          INVENTORY_V.DCS_CODE,
          SUBSTR(DCS_CODE,1,3) AS DEPT, 
          SUBSTR(DCS_CODE,4,3) AS CLASS, 
          SUBSTR(DCS_CODE,7,3) AS SUB_CLASS,
          FNAME,
          LNAME,
          ADDR1,
          CITY,
          STATE,
          ZIP,
          COUNTRY,
          EMAIL,
          PHONE,
          CUST_ID
from
(SELECT        INVOICE_V.INVC_SID,
               INVOICE_V.SBS_NO,
               INVOICE_V.STORE_NO,
               (SELECT GLOB_STORE_CODE FROM STORE WHERE STORE.STORE_NO =INVOICE_V.STORE_NO AND STORE.SBS_NO=INVOICE_V.SBS_NO) retailStoreId, 
               INVOICE_V.CREATED_DATE,
               TO_CHAR(INVOICE_V.CREATED_DATE, 'YYYYMMDD') AS businessDayDate,
               '1002' AS transTypeCode,
               INVOICE_V.WORKSTATION,
               INVOICE_V.WORKSTATION AS workstationId,
               INVOICE_V.INVC_NO AS transNumber,
               (SELECT GLOB_STORE_CODE FROM STORE WHERE STORE.STORE_NO =INVOICE_V.STORE_NO AND STORE.SBS_NO=INVOICE_V.SBS_NO)||INVOICE_V.WORKSTATION||TO_CHAR(INVOICE_V.CREATED_DATE, 'YYMMDDHH24MISS') AS CTRL_DOC_NO,
               TO_CHAR(INVOICE_V.CREATED_DATE, 'YYYYMMDDHH24MISS') AS beginTimestamp,
               CASE 
                 WHEN INVOICE_V.POST_DATE < INVOICE_V.CREATED_DATE  THEN TO_CHAR(INVOICE_V.CREATED_DATE, 'YYMMDDHH24MISS')
                 ELSE TO_CHAR(INVOICE_V.POST_DATE, 'YYYYMMDDHH24MISS')
               END AS endTimeStamp,
               'RETAIL_PRO9' AS department,
               DISB_REASON_ID,
               (Select DISBUR_REASON_NAME from DISBUR_REASON_V DR WHERE DR.SBS_NO = INVOICE_V.SBS_NO and DR.DISB_REASON_ID = INVOICE_V.DISB_REASON_ID) DISB_REASON,
               INVOICE_V.NOTE,
               INVOICE_V.INVC_TYPE as INVC_TYPE_ID,
               CASE INVOICE_V.INVC_TYPE
    WHEN 0 THEN 'NORMAL'
    WHEN 2 THEN 'RETURN'
    WHEN 3 THEN 'CHECK IN'
    WHEN 4 THEN 'CHECK OUT'
    WHEN 5 THEN 'LOST SALE'
    WHEN 6 THEN 'LOST SALE 2'
    WHEN 7 THEN 'HIGH SECURITY'
    WHEN 10 THEN 'OPEN REGISTER'
    WHEN 11 THEN 'CLOSE REGISTER'
    WHEN 12 THEN 'PAYOUT'
    WHEN 13 THEN 'OVERRIDE'
    ELSE 'UNKNOWN'
  
  END AS INVC_TYPE, 

  INVOICE_V.HISEC_TYPE as HISEC_TYPE_ID,
  CASE INVOICE_V.HISEC_TYPE
    WHEN 0 THEN ''
    WHEN 1 THEN 'EXIT POS'
    WHEN 2 THEN 'OPEN DRAWER'
    WHEN 3 THEN 'REBOOT'
    WHEN 4 THEN 'CASH DROP'
    WHEN 5 THEN 'MANAGER OVERRIDE'
    WHEN 10 THEN 'OPEN REGISTER'
    WHEN 11 THEN 'CLOSE REGISTER'
    WHEN 12 THEN 'PAID OUT'
    WHEN 13 THEN 'PAID IN'
    WHEN 14 THEN 'MISC DRAWER OPEN'
    ELSE ''  
  END AS HISEC_TYPE,
   
  INVOICE_V.STATUS as STATUS_ID,
  CASE INVOICE_V.STATUS
    WHEN 0 THEN 'CHANGED'
    WHEN 1 THEN 'CANCELLED'
    WHEN 2 THEN 'NORMAL'
    ELSE 'UNKNOWN'
  END AS STATUS, 
  INVOICE_V.PROC_STATUS,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,1)=1 THEN 'YES'
  END AS GL,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,2)=2 THEN 'YES'
  END AS AR1,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,4)=4 THEN 'YES'
  END AS AR2,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,8)=8 THEN 'YES'
  END AS PR,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,16)=16 THEN 'YES'
  END AS RECORDED_FROM_REGISTRY,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,32)=32 THEN 'YES'
  END AS SO_DEPOSIT,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,64)=64 THEN 'YES'
  END AS SENT_BY_V8_CORP_STATION,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,256)=256 THEN 'YES'
  END AS BRIDGE_EXPORTED,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,512)=512 THEN 'YES'
  END AS STORE_CREDIT_NOT_UPDATED,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,1024)=1024 THEN 'YES'
  END AS HIGH_SECURITY,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,2048)=2048 THEN 'YES'
  END AS V7_GLOBAL_DISC_SPREAD,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,4096)=4096 THEN 'YES'
  END AS ODB_SENT,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,8192)=8192 THEN 'YES'
  END AS ODB_CANCELLED,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,16384)=16384 THEN 'YES'
  END AS COST_ADJUSTED_BY_POLLING,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,32768)=32768 THEN 'YES'
  END AS RDW_SENT,
  
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,65536)=65536 THEN 'YES'
  END AS REVERSED,
   CASE 
    when bitand(INVOICE_V.PROC_STATUS,131072)=131072 THEN 'YES'
  END AS REVERSING,

  CASE 
    when bitand(INVOICE_V.PROC_STATUS,67108864)=67108864 THEN 'YES'
  END AS V8_CONSOLIDATED,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,134217728)=134217728 THEN 'YES'
  END AS V8_QBPOST_FAILURE,
  CASE 
    when bitand(INVOICE_V.PROC_STATUS,268435456)=268435456 THEN 'YES'
  END AS V8_EFT_OFFLINE,
               INVOICE_V.CLERK_ID,
               (Select EMPL_NAME FROM EMPLOYEE_V EMP WHERE EMP.SBS_NO = INVOICE_V.SBS_NO and EMP.EMPL_ID = INVOICE_V.CLERK_ID) AS operatorId,
               (Select EMPL_NAME FROM EMPLOYEE_V EMP WHERE EMP.SBS_NO = INVOICE_V.SBS_NO and EMP.EMPL_ID = INVOICE_V.CASHIER_ID) AS cashierId,
               INVOICE_V.CLERK_ID2,
               INVOICE_V.CLERK_ID3,
               INVOICE_V.CLERK_ID4,
               INVOICE_V.CLERK_ID5,
               INVOICE_V.ACTIVITY_PERC,
               INVOICE_V.ACTIVITY_PERC2,
               INVOICE_V.ACTIVITY_PERC3,
               INVOICE_V.ACTIVITY_PERC4,
               INVOICE_V.ACTIVITY_PERC5,
               INVOICE_V.DISC_PERC,
               INVOICE_V.DISC_AMT,
               INVOICE_V.ROUNDING_OFFSET,
               INVOICE_V.TAX_AREA_NAME,
               (SELECT Tax_Area_Name
               FROM Tax_Area taxa
               WHERE taxa.Sbs_No = invoice_v.Sbs_No
                 AND taxa.Tax_Area_Id = invc_item_V.Tax_Area2_Id) TAX_AREA2_NAME,
               INVOICE_V.CUST_FLD,
               (SELECT REASON_NAME FROM INVC_ITEM_REASON_V IIR WHERE IIR.sbs_no = INVOICE_V.SBS_NO AND IIR.Reason_ID = INVC_ITEM_V.DISC_REASON_ID) RETAILREASONCODE,
               INVC_ITEM_V.ITEM_POS,
               INVC_ITEM_V.ITEM_SID,
               (SELECT TAX_NAME FROM TAX_CODE_V TC WHERE tc.SBS_NO = INVOICE_V.SBS_NO and TC.TAX_CODE= INVC_ITEM_V.TAX_CODE) TAX_CODE1,
               (SELECT TAX_NAME FROM TAX_CODE_V TC WHERE tc.SBS_NO = INVOICE_V.SBS_NO and TC.TAX_CODE= INVC_ITEM_V.TAX_CODE2) TAX_CODE2,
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

                CASE INVOICE_V.INVC_TYPE
                  WHEN 0 THEN INVC_ITEM_V.QTY
                  WHEN 2 THEN INVC_ITEM_V.QTY*-1
                  ELSE 0
                END AS RETAILQUANTITY,
                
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
                      WHEN 1 THEN ROUND((INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT),2)*INVC_ITEM_V.QTY
                      ELSE ROUND(INVC_ITEM_V.ORIG_PRICE,2)*INVC_ITEM_V.QTY
                    END
                  WHEN 2 THEN 
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN ROUND((INVC_ITEM_V.ORIG_PRICE-INVC_ITEM_V.ORIG_TAX_AMT),2)*INVC_ITEM_V.QTY*-1
                      ELSE ROUND(INVC_ITEM_V.ORIG_PRICE,2)*INVC_ITEM_V.QTY*-1
                    END
                  ELSE 0
                END AS salesAmount,
              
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
                          WHEN 0 THEN ROUND((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT),2)*INVC_ITEM_V.QTY
                          WHEN 2 THEN ROUND((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT),2)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN ROUND(INVC_ITEM_V.PRICE,2)*INVC_ITEM_V.QTY
                          WHEN 2 THEN ROUND(INVC_ITEM_V.PRICE,2)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                    END
                  ELSE  
                    CASE INVOICE_V.USE_VAT
                      WHEN 1 THEN 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN ROUND((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2),2)*INVC_ITEM_V.QTY
                          WHEN 2 THEN ROUND((INVC_ITEM_V.PRICE-INVC_ITEM_V.TAX_AMT-INVC_ITEM_V.TAX_AMT2),2)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                        
                      ELSE 
                        CASE INVOICE_V.INVC_TYPE
                          WHEN 0 THEN ROUND(INVC_ITEM_V.PRICE,2)*INVC_ITEM_V.QTY
                          WHEN 2 THEN ROUND(INVC_ITEM_V.PRICE,2)*INVC_ITEM_V.QTY*-1
                          ELSE 0
                        END 
                    END
                END AS normalSalesAmt,
              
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
                      WHEN 2 then ((INVC_ITEM_V.TAX_AMT2+INVC_ITEM_V.TAX_AMT)*INVC_ITEM_V.QTY)*-1
                      else 0
                    END
              
                END AS LINE_EXT_TOTAL_TAX,

               CASE 
                  WHEN (INVC_ITEM_V.TAX_AMT2 IS NULL) OR (INVC_ITEM_V.TAX_AMT2=0) THEN 
                   CASE INVOICE_V.INVC_TYPE
                      WHEN 0 then (ROUND(INVC_ITEM_V.TAX_AMT,2)*INVC_ITEM_V.QTY)
                      WHEN 2 then (ROUND(INVC_ITEM_V.TAX_AMT,2)*INVC_ITEM_V.QTY)*-1
                      else 0
                    END 
                    
                  ELSE
                    CASE INVOICE_V.INVC_TYPE
                      WHEN 0 then (ROUND((INVC_ITEM_V.TAX_AMT2+INVC_ITEM_V.TAX_AMT),2)*INVC_ITEM_V.QTY)
                      WHEN 2 then (ROUND((INVC_ITEM_V.TAX_AMT2+INVC_ITEM_V.TAX_AMT),2)*INVC_ITEM_V.QTY) * -1
                      else 0
                    END
              
                END AS taxAmount,
              
                            
                             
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
                END AS LINE_EXT_MARGIN,

             (SELECT GLOB_STORE_CODE FROM STORE WHERE STORE.STORE_NO =INVOICE_V.STORE_NO AND STORE.SBS_NO=INVOICE_V.SBS_NO) origRetailStoreId_It, 
              
               TO_CHAR(INVOICE_V.CREATED_DATE, 'YYYYMMDD') AS origBusinessDayDate_It,
               INVOICE_V.WORKSTATION AS origWorkstationId_It,
               INVOICE_V.INVC_NO AS origTransNumber_It   
               



      FROM CMS.INVOICE_V
        LEFT JOIN CMS.INVC_ITEM_V
          ON INVC_ITEM_V.INVC_SID = INVOICE_V.INVC_SID
              
     WHERE
	              INVOICE_V.CREATED_DATE BETWEEN TO_DATE('30/12/1899 00:00:00', 'DD/MM/YYYY HH24:MI:SS') AND TO_DATE('31/12/2030 23:59:59', 'DD/MM/YYYY HH24:MI:SS')  AND  
     
                 (INVC_TYPE != 2 AND INVC_TYPE !=0 ) AND 
                 
                  INVOICE_V.HELD =0 AND
                  INVOICE_V.REF_INVC_SID IS NULL) INVCITM
		   LEFT JOIN
    (SELECT INVOICE.INVC_SID,
             INVOICE.CUST_SID,
             FIRST_NAME AS FNAME,
             LAST_NAME AS LNAME,
             CASE
               WHEN ADDRESS2 IS NULL THEN ADDRESS1
               ELSE ADDRESS1 || ', ' || ADDRESS2
             END AS ADDR1,
             ADDRESS3 AS CITY,
             ADDRESS4 AS STATE,
             ZIP,
             COUNTRY_NAME AS COUNTRY,
             EMAIL_ADDR AS EMAIL,
             PHONE1 AS PHONE,
             CUST_ID
      FROM CMS.INVOICE
      LEFT JOIN (SELECT CUSTOMER.SBS_NO,
                        CUSTOMER.CUST_SID,
                        CUST_ADDRESS.ADDR_NO,
                        CUSTOMER.FIRST_NAME,
                        CUSTOMER.LAST_NAME,
                        CUST_ADDRESS.ADDRESS1,
                        CUST_ADDRESS.ADDRESS2,
                        CUST_ADDRESS.ADDRESS3,
                        CUST_ADDRESS.ADDRESS4,
                        CUST_ADDRESS.ADDRESS5,
                        CUST_ADDRESS.ADDRESS6,
                        CUST_ADDRESS.ZIP,
                        COUNTRY.COUNTRY_NAME,
                        CUST_ADDRESS.EMAIL_ADDR,
                        CUST_ADDRESS.PHONE1,
                        CUSTOMER.CUST_ID
                 FROM CMS.CUSTOMER
                 LEFT JOIN CMS.CUST_ADDRESS
                 ON CUSTOMER.CUST_SID = CUST_ADDRESS.CUST_SID
                 LEFT JOIN CMS.COUNTRY
                 ON CUST_ADDRESS.COUNTRY_ID = COUNTRY.COUNTRY_ID) Cust_Detail
      ON INVOICE.SBS_NO = Cust_Detail.SBS_NO
      AND INVOICE.CUST_SID = Cust_Detail.CUST_SID
      AND INVOICE.ADDR_NO = Cust_Detail.ADDR_NO
      WHERE INVOICE.CUST_SID IS NOT NULL) CUST
ON   CUST.INVC_SID = INVCITM.INVC_SID	 
   
	LEFT JOIN INVENTORY_V 
          ON INVCITM.ITEM_SID = INVENTORY_V.ITEM_SID  AND INVCITM.SBS_NO = INVENTORY_V.SBS_NO
          WHERE(KIT_FLAG <> 4 AND KIT_FLAG <6 AND KIT_FLAG <>3)	 OR (KIT_FLAG IS NULL)	  