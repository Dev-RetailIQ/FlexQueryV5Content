SELECT ReceivedItems.CREATED_DATE AS RCVD_DATE,
       ReceivedItems.SBS_NO,
       ReceivedItems.STORE_NO,
       ReceivedItems.VOU_NO,
       ReceivedItems.VOU_TYPE,
       ReceivedItems.VOU_CLASS,
       ReceivedItems.VEND_CODE,
       ReceivedItems.ITEM_POS,
       ReceivedItems.ITEM_SID,
       ReceivedItems.QTY,
       ReceivedItems.PRICE,
       ReceivedItems.COST,
       INVENTORY_V.DCS_CODE,
       INVENTORY_V.VEND_CODE AS INVN_VEND_CODE,
       INVENTORY_V.DESCRIPTION1,
       INVENTORY_V.DESCRIPTION2,
       INVENTORY_V.DESCRIPTION3,
       INVENTORY_V.DESCRIPTION4,
       INVENTORY_V.ATTR,
       INVENTORY_V.SIZ,
       INVENTORY_V.COST AS INVN_COST,
       INVENTORY_V.UPC,
       INVENTORY_V.LST_RCVD_COST,
       INVENTORY_V.ALU
  FROM (SELECT VOUCHER_V.CREATED_DATE,
               VOUCHER_V.SBS_NO,
               VOUCHER_V.STORE_NO,
               VOUCHER_V.VOU_NO,
               VOUCHER_V.VOU_TYPE,
               VOUCHER_V.VOU_CLASS,
               VOUCHER_V.VEND_CODE,
               VOU_ITEM_V.ITEM_POS,
               VOU_ITEM_V.ITEM_SID,
               VOU_ITEM_V.QTY,
               VOU_ITEM_V.PRICE,
               VOU_ITEM_V.COST
      FROM CMS.VOU_ITEM_V
        LEFT OUTER JOIN CMS.VOUCHER_V
          ON VOU_ITEM_V.VOU_SID = VOUCHER_V.VOU_SID
      WHERE VOUCHER_V.VOU_CLASS = 0) ReceivedItems
    LEFT OUTER JOIN CMS.INVENTORY_V
      ON ReceivedItems.SBS_NO = INVENTORY_V.SBS_NO
      AND ReceivedItems.ITEM_SID = INVENTORY_V.ITEM_SID
  ORDER BY INVN_VEND_CODE,
           INVENTORY_V.DCS_CODE,
           INVENTORY_V.DESCRIPTION1,
           INVENTORY_V.DESCRIPTION2,
           INVENTORY_V.ATTR,
           INVENTORY_V.SIZ,
           RCVD_DATE
