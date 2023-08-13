SELECT 
    rpsods.invn_sbs_item.sid                      AS INVN_SID, 
    CREATEDBY.created_datetime                    AS INVN_CREATEDBY_CREATED_DATETIME, 
    CREATEDBY.active                              AS INVN_CREATEDBY_ACTIVE, 
    CREATEDBY.empl_id                             AS INVN_CREATEDBY_EMPL_ID, 
    CREATEDBY.empl_name                           AS INVN_CREATEDBY_EMPL_NAME, 
    CREATEDBY.empl_no1                            AS INVN_CREATEDBY_EMPL_NO1, 
    CREATEDBY.empl_no2                            AS INVN_CREATEDBY_EMPL_NO2, 
    CREATEDBY.full_name                           AS INVN_CREATEDBY_FULL_NAME, 
    CREATEDBY.admin                               AS INVN_CREATEDBY_ADMIN, 
    MODIFIEDBY.modified_datetime                  AS INVN_MODIFIEDBY_MODIFIED_DATETIME, 
    MODIFIEDBY.active                             AS INVN_MODIFIEDBY_ACTIVE, 
    MODIFIEDBY.empl_id                            AS INVN_MODIFIEDBY_EMPL_ID, 
    MODIFIEDBY.empl_name                          AS INVN_MODIFIEDBY_EMPL_NAME, 
    MODIFIEDBY.empl_no1                           AS INVN_MODIFIEDBY_EMPL_NO1, 
    MODIFIEDBY.empl_no2                           AS INVN_MODIFIEDBY_EMPL_NO2, 
    MODIFIEDBY.full_name                          AS INVN_MODIFIEDBY_FULLNAME, 
    MODIFIEDBY.admin                              AS INVN_MODIFIEDBY_ADMIN, 
    rpsods.invn_sbs_item.active                   AS INVN_ACTIVE, 
    rpsods.invn_sbs_item.invn_item_uid            AS INVN_ITEM_UID, 
    rpsods.invn_sbs_item.origin_application       AS INVN_ORIGIN_APPLICATION, 
    rpsods.invn_sbs_item.use_qty_decimals         AS INVN_USE_QTY_DECIMALS, 
    rpsods.invn_sbs_item.alu                      AS INVN_ALU, 
    rpsods.invn_sbs_item.description              AS INVN_DESCRIPTION, 
    rpsods.invn_sbs_item.description1             AS INVN_DESCRIPTION1, 
    rpsods.invn_sbs_item.description2             AS INVN_DESCRIPTION2, 
    rpsods.invn_sbs_item.description3             AS INVN_DESCRIPTION2, 
    rpsods.invn_sbs_item.description4             AS INVN_DESCRIPTION3, 
    rpsods.invn_sbs_item.discontinued_date        AS INVN_DISCONTINUED_DATE, 
    rpsods.invn_sbs_item.disc_schedule_sid        AS INVN_DISC_SCHEDULE_SID, 
    rpsods.invn_sbs_item.dcs_sid                  AS INVN_DCS_SID, 
    rpsods.invn_sbs_item.vend_sid                 AS INVN_VEND_SID, 
    rpsods.dcs.dcs_code                           AS INVN_DCS_CODE, 
    rpsods.invn_sbs_item.sbs_sid                  AS INVN_SBS_SID, 
    rpsods.invn_sbs_item.description1_uc          AS INVN_DESCRIPTION1_UC, 
    rpsods.invn_sbs_item.long_description         AS INVN_LONG_DESCRIPTION, 
    rpsods.vendor.vend_code                       AS INVN_VEND_CODE, 
    rpsods.vendor.vend_name                       AS INVN_VEND_NAME, 
    rpsods.vendor.vend_lead_time                  AS INVN_VEND_LEAD_TIME, 
    rpsods.vendor.active                          AS INVN_VEND_ACTIVE, 
    rpsods.dcs.active                             AS INVN_DCS_ACTIVE, 
    rpsods.dcs.d_name                             AS INVN_DEPT_NAME, 
    rpsods.dcs.d_long_name                        AS INVN_DEPT_LONG_NAME, 
    rpsods.dcs.c_name                             AS INVN_CLASS_NAME, 
    rpsods.dcs.c_long_name                        AS INVN_CLASS_LONG_NAME, 
    rpsods.dcs.s_name                             AS INVN_SUBCLASS_NAME, 
    rpsods.dcs.s_long_name                        AS INVN_SUBCLASS_LONG_NAME, 
    rpsods.currency.alphabetic_code               AS INVN_CURRENCY_ALPHABETIC_CODE, 
    rpsods.currency.currency_name                 AS INVN_CURRENCY_NAME, 
    rpsods.invn_sbs_item.attribute                AS INVN_ATTRIBUTE, 
    rpsods.invn_sbs_item.item_size                AS INVN_ITEM_SIZE, 
    rpsods.invn_sbs_item.cost                     AS INVN_COST, 
    rpsods.invn_sbs_item.fc_cost                  AS INVN_FC_COST, 
    rpsods.invn_sbs_item.last_rcvd_cost           AS INVN_LAST_RCVD_COST, 
    rpsods.invn_sbs_item.non_inventory            AS INVN_NON_INVENTORY, 
    rpsods.invn_sbs_item.non_commited             AS INVN_NON_COMMITTED, 
    rpsods.invn_sbs_item.orderable                AS INVN_ORDERABLE, 
    rpsods.invn_sbs_item.upc                      AS INVN_UPC, 
    rpsods.invn_sbs_item.item_no                  AS INVN_ITEM_NO, 
    rpsods.invn_sbs_item.fst_price                AS INVN_FST_PRICE, 
    rpsods.invn_sbs_item.first_rcvd_date          AS INVN_FIRST_RCVD_DATE, 
    rpsods.invn_sbs_item.last_rcvd_date           AS INVN_LAST_RCVD_DATE, 
    rpsods.invn_sbs_item.last_sold_date           AS INVN_LAST_SOLD_DATE, 
    rpsods.invn_sbs_item.markdown_date            AS INVN_MARKDOWN_DATE, 
    rpsods.invn_sbs_item.max_disc_perc1           AS INVN_MAX_DISC_PERC1, 
    rpsods.invn_sbs_item.max_disc_perc2           AS INVN_MAX_DISC_PERC2, 
    rpsods.invn_sbs_item.orderable_date           AS INVN_ORDERABLE_DATE, 
    rpsods.invn_sbs_item.qty_per_case             AS INVN_QTY_PER_CASE, 
    rpsods.invn_sbs_item.regional                 AS INVN_REGIONAL, 
    rpsods.invn_sbs_item.sellable_date            AS INVN_SELLABLE_DATE, 
    rpsods.invn_sbs_item.spif                     AS INVN_SPIF, 
    rpsods.invn_sbs_item.style_sid                AS INVN_STYLE_SID, 
    rpsods.invn_style.style_code                  AS INVN_STYLE_CODE, 
    rpsods.invn_sbs_item.tax_code_sid             AS INVN_TAX_CODE_SID, 
    rpsods.tax_code.tax_code                      AS INVN_TAX_CODE, 
    rpsods.tax_code.tax_name                      AS INVN_TAX_CODE_NAME, 
    rpsods.invn_sbs_item.udf1_date                AS INVN_UDF1_DATE, 
    rpsods.invn_sbs_item.udf1_float               AS INVN_UDF1_FLOAT, 
    rpsods.invn_sbs_item.udf1_string              AS INVN_UDF1_STRING, 
    rpsods.invn_sbs_item.udf2_date                AS INVN_UDF2_DATE, 
    rpsods.invn_sbs_item.udf2_float               AS INVN_UDF2_FLOAT, 
    rpsods.invn_sbs_item.udf2_string              AS INVN_UDF2_STRING, 
    rpsods.invn_sbs_item.udf3_date                AS INVN_UDF3_DATE, 
    rpsods.invn_sbs_item.udf3_float               AS INVN_UDF3_FLOAT, 
    rpsods.invn_sbs_item.udf3_string              AS INVN_UDF3_STRING, 
    rpsods.invn_sbs_item.udf4_string              AS INVN_UDF4_STRING, 
    rpsods.invn_sbs_item.udf5_string              AS INVN_UDF5_STRING, 
    rpsods.invn_sbs_item.serial_type              AS INVN_SERIAL_TYPE, 
    rpsods.invn_sbs_item.lot_type                 AS INVN_LOT_TYPE, 
    rpsods.invn_sbs_item.kit_type                 AS INVN_KIT_TYPE, 
    rpsods.scale.scale_name                       AS INVN_SCALE_NAME, 
    rpsods.invn_sbs_item.promo_qtydiscweight      AS INVN_PROMO_QTYDISCWEIGHT, 
    rpsods.invn_sbs_item.promo_invenexclude       AS INVN_PROMO_INVNEXCLUDE, 
    rpsods.invn_sbs_item.lty_price_in_points      AS INVN_LTY_PRICE_IN_POINTS, 
    rpsods.invn_sbs_item.lty_points_earned        AS INVN_LTY_POINTS_EARNED, 
    rpsods.invn_sbs_item.item_state               AS INVN_ITEM_STATE, 
    rpsods.invn_sbs_item.publish_status           AS INVN_PUBLISH_STATUS, 
    rpsods.invn_sbs_item.vendor_list_cost         AS INVN_VENDOR_LIST_COST, 
    rpsods.invn_sbs_item.min_ord_qty              AS INVN_MIN_ORD_QTY, 
    rpsods.invn_sbs_item.trade_disc_perc          AS INVN_TRADE_DISC_PERC, 
    rpsods.invn_sbs_item.text1                    AS INVN_TEXT1, 
    rpsods.invn_sbs_item.text2                    AS INVN_TEXT2, 
    rpsods.invn_sbs_item.text3                    AS INVN_TEXT3, 
    rpsods.invn_sbs_item.text4                    AS INVN_TEXT4, 
    rpsods.invn_sbs_item.text5                    AS INVN_TEXT5, 
    rpsods.invn_sbs_item.text6                    AS INVN_TEXT6, 
    rpsods.invn_sbs_item.text7                    AS INVN_TEXT7, 
    rpsods.invn_sbs_item.text8                    AS INVN_TEXT8, 
    rpsods.invn_sbs_item.text9                    AS INVN_TEXT9, 
    rpsods.invn_sbs_item.text10                   AS INVN_TEXT10, 
    rpsods.invn_sbs_item.alu_uc                   AS INVN_ALU_UC, 
    rpsods.invn_sbs_item.height                   AS INVN_HEIGHT, 
    rpsods.invn_sbs_item.length                   AS INVN_LENGTH, 
    rpsods.invn_sbs_item.width                    AS INVN_WIDTH, 
    rpsods.invn_sbs_item.special_order            AS INVN_SPECIAL_ORDER, 
    rpsods.invn_sbs_item.external_transfer_status AS INVN_EXTERNAL_TRANSFER_STATUS, 
    rpsods.invn_sbs_item.MEASURE_UNIT             AS INVN_MEASURE_UNIT, 
    rpsods.invn_sbs_item.SHIP_MEASUREMENT1        AS INVN_SHIP_MEASUREMENT1, 
    rpsods.invn_sbs_item.SHIP_MEASUREMENT2        AS INVN_SHIP_MEASUREMENT2 
FROM 
    rpsods.invn_sbs_item 
LEFT OUTER JOIN 
    rpsods.employee CREATEDBY 
ON 
    ( 
        rpsods.invn_sbs_item.created_by = CREATEDBY.sid) 
LEFT OUTER JOIN 
    rpsods.employee MODIFIEDBY 
ON 
    ( 
        rpsods.invn_sbs_item.modified_by = MODIFIEDBY.created_by) 
LEFT OUTER JOIN 
    rpsods.dcs 
ON 
    ( 
        rpsods.invn_sbs_item.dcs_sid = rpsods.dcs.sid) 
AND 
    ( 
        rpsods.invn_sbs_item.sbs_sid = rpsods.dcs.sbs_sid) 
LEFT OUTER JOIN 
    rpsods.vendor 
ON 
    ( 
        rpsods.invn_sbs_item.vend_sid = rpsods.vendor.sid) 
AND 
    ( 
        rpsods.invn_sbs_item.sbs_sid = rpsods.vendor.sbs_sid) 
LEFT OUTER JOIN 
    rpsods.currency 
ON 
    ( 
        rpsods.invn_sbs_item.currency_sid = rpsods.currency.sid) 
LEFT OUTER JOIN 
    rpsods.invn_style 
ON 
    ( 
        rpsods.invn_sbs_item.style_sid = rpsods.invn_style.sid) 
LEFT OUTER JOIN 
    rpsods.tax_code 
ON 
    ( 
        rpsods.invn_sbs_item.tax_code_sid = rpsods.tax_code.sid) 
AND 
    ( 
        rpsods.invn_sbs_item.sbs_sid = rpsods.tax_code.sbs_sid) 
LEFT OUTER JOIN 
    rpsods.scale 
ON 
    ( 
        rpsods.invn_sbs_item.scale_sid = rpsods.scale.sid) 
AND 
    ( 
        rpsods.invn_sbs_item.sbs_sid = rpsods.scale.sbs_sid) ;