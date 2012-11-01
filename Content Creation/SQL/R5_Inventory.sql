SELECT invn_sbs.sbs_no, 
       subsidiary.sbs_name, 
       country.country_name, 
       currency.currency_id, 
       currency.currency_abbr, 
       currency.currency_name, 
       inventory.upc, 
       invn_sbs.item_sid, 
       invn_sbs.style_sid, 
       invn_sbs.dcs_code, 
       dcs.d_name, 
       dcs.c_name, 
       dcs.s_name, 
       dcs.d_long_name, 
       dcs.c_long_name, 
       invn_sbs.vend_code, 
       vendor.vend_name, 
       invn_sbs.scale_no, 
       invn_sbs.description1, 
       invn_sbs.description2, 
       invn_sbs.description3, 
       invn_sbs.description4, 
       invn_sbs.attr, 
       invn_sbs.siz, 
       invn_sbs.cost, 
       invn_sbs.fc_cost, 
       invn_sbs.fst_rcvd_date, 
       invn_sbs.lst_rcvd_date, 
       invn_sbs.lst_sold_date, 
       invn_sbs.marked_date, 
       invn_sbs.discont_date, 
       invn_sbs.created_date, 
       invn_sbs.modified_date, 
       invn_sbs.tax_code, 
       invn_sbs.comm_code, 
       invn_sbs.fst_price, 
       invn_sbs.markdown_price, 
       invn_sbs.qty_per_case, 
       invn_sbs.lst_rcvd_cost, 
       invn_sbs.flag, 
       invn_sbs.ext_flag, 
       invn_sbs.edi_flag, 
       invn_sbs.kit_type, 
       invn_sbs.max_disc_perc1, 
       invn_sbs.max_disc_perc2, 
       invn_sbs.min_ord_qty, 
       invn_sbs.vend_lead_time, 
       invn_sbs.vend_list_cost, 
       invn_sbs.trade_disc_perc, 
       invn_sbs.udf1_date, 
       invn_sbs.udf2_value, 
       invn_sbs.unorderable, 
       invn_sbs.print_tag, 
       invn_sbs.mark_for_del, 
       invn_sbs.cms, 
       invn_sbs.active, 
       invn_sbs.item_no, 
       invn_sbs.cms_post_date, 
       invn_sbs.regional, 
       invn_sbs.gift_flag, 
       invn_sbs.item_state, 
       invn_sbs.orderable_date, 
       invn_sbs.sellable_date, 
       invn_sbs.long_description, 
       invn_sbs.ship_weight1, 
       invn_sbs.ship_weight2, 
       invn_sbs.oversized_item, 
       invn_sbs.text1, 
       invn_sbs.text2, 
       invn_sbs.text3, 
       invn_sbs.text4, 
       invn_sbs.text5, 
       invn_sbs.text6, 
       invn_sbs.text7, 
       invn_sbs.text8, 
       invn_sbs.text9, 
       invn_sbs.text10, 
       invn_sbs.featured_flag, 
       invn_sbs.non_return_flag, 
       invn_sbs.archived, 
       invn_sbs.height, 
       invn_sbs.length, 
       invn_sbs.width, 
       invn_sbs.weight_unit, 
       invn_sbs.dim_unit, 
       invn_sbs.lty_price_in_points, 
       invn_sbs.lty_points_earned, 
       invn_sbs.prod_cost, 
       invn_sbs.local_upc, 
       tag_code.tag_name, 
       tag_code.doc_design, 
       invn_style.style_code, 
       invn_sbs.tag_id, 
       invn_sbs.range_id, 
       item_range.range_name, 
       invn_sbs.keyitem_group_id, 
       item_group.keyitem_group_name, 
       invn_sbs.spif, 
       invn_sbs.ship_method, 
       ship_method.ship_method, 
       invn_sbs.subloc_flag, 
       invn_sbs.eci_flag, 
       invn_sbs.createdby_id, 
       invn_sbs.modifiedby_id, 
       invn_sbs.sched_no, 
       invn_sbs.alu 
FROM   cms.invn_sbs 
       LEFT OUTER JOIN cms.inventory 
                    ON invn_sbs.item_sid = inventory.item_sid 
       LEFT OUTER JOIN cms.subsidiary 
                    ON invn_sbs.sbs_no = subsidiary.sbs_no 
       LEFT OUTER JOIN cms.country 
                    ON subsidiary.country_id = country.country_id 
       LEFT OUTER JOIN cms.currency 
                    ON invn_sbs.currency_id = currency.currency_id 
       LEFT OUTER JOIN cms.vendor 
                    ON invn_sbs.sbs_no = vendor.sbs_no 
                       AND invn_sbs.vend_code = vendor.vend_code 
       LEFT OUTER JOIN cms.dcs 
                    ON invn_sbs.sbs_no = dcs.sbs_no 
                       AND invn_sbs.dcs_code = dcs.dcs_code 
       LEFT OUTER JOIN cms.tag_code 
                    ON invn_sbs.tag_id = tag_code.tag_id 
                       AND invn_sbs.sbs_no = tag_code.sbs_no 
       LEFT OUTER JOIN cms.invn_style 
                    ON invn_sbs.style_sid = invn_style.style_sid 
       LEFT OUTER JOIN cms.item_range 
                    ON invn_sbs.range_id = item_range.range_id 
                       AND invn_sbs.sbs_no = item_range.sbs_no 
       LEFT OUTER JOIN cms.item_group 
                    ON invn_sbs.keyitem_group_id = item_group.keyitem_group_id 
                       AND invn_sbs.sbs_no = item_group.sbs_no 
       LEFT OUTER JOIN cms.ship_method 
                    ON invn_sbs.ship_method = ship_method.ship_id 
                       AND invn_sbs.sbs_no = ship_method.sbs_no 