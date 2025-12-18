*&---------------------------------------------------------------------*
*& Include          ZCCAI40T01
*&---------------------------------------------------------------------*


TABLES: zccat0020  ,  zcfbt2020  . "  zcat0021.
TYPE-POOLS :  abap , salv.



  "==================== Types ====================
  TYPES: BEGIN OF ty_join,
           ifid       TYPE zccat0020-ifid,
           ifmodule   TYPE zccat0020-ifmodule,
           to_sys     TYPE zccat0020-to_sys,
           rfc_name   TYPE zccat0020-rfc_name,
           if_trc_id  TYPE zcat0021-if_trc_id,
           e_status   TYPE zcat0021-e_status,
           e_message  TYPE zcat0021-e_message,
           import_log TYPE zcat0021-import_log,
           export_log TYPE zcat0021-export_log,
           erdat      TYPE zcat0021-erdat,
           erzet      TYPE zcat0021-erzet,
           ernam      TYPE zcat0021-ernam,
         END OF ty_join.

*  TYPES: BEGIN OF ty_json_root.
*           INCLUDE TYPE zcfbs_if_header AS is_header.
*  TYPES: END OF ty_json_root.

  DATA: lo_root  TYPE REF TO cl_abap_structdescr,
        lo_field TYPE REF TO cl_abap_datadescr,
        lr_root  TYPE REF TO data.

  FIELD-SYMBOLS: <root>      TYPE any,
                 <is_header> TYPE zcfbs_if_header.

  TYPES: BEGIN OF ty_head_disp,
           if_trc_id TYPE zcat0021-if_trc_id,
           ifid      TYPE zccat0020-ifid,
           rfc_name  TYPE zccat0020-rfc_name,
*           ifdate      TYPE char8,
*           iftime      TYPE char6,
*           corp_biz_no TYPE char20,
           e_status  TYPE zcat0021-e_status,
           e_message TYPE zcat0021-e_message,
           erdat     TYPE zcat0021-erdat,
           erzet     TYPE zcat0021-erzet,
           ernam     TYPE zcat0021-ernam,
         END OF ty_head_disp.

  TYPES: BEGIN OF ty_param_disp,
           funcname  TYPE fupararef-funcname,
           paramtype TYPE fupararef-paramtype, " I/E/C/T
           parameter TYPE fupararef-parameter,
           structure TYPE fupararef-structure,
*           ref_struc    TYPE fupararef-structure,
           optional  TYPE fupararef-optional,
*           value_source TYPE char6,                " IMPORT/EXPORT
           preview_i TYPE string,   " Import Log JSON
           preview_e TYPE string,   " Export Log JSON
         END OF ty_param_disp.
*==========
  TYPES: BEGIN OF ty_root_hd,
           is_header TYPE zcfbs_if_header,
         END OF ty_root_hd.

  TYPES: ty_tt_data TYPE STANDARD TABLE OF zcfbs1010 WITH EMPTY KEY.
  TYPES: BEGIN OF ty_root_i,
           it_data TYPE ty_tt_data,
         END OF ty_root_i.

  TYPES: ty_tt_ret TYPE STANDARD TABLE OF zcfbs_if_return WITH EMPTY KEY.
  TYPES: BEGIN OF ty_root_e,
           et_return TYPE ty_tt_ret,
         END OF ty_root_e.

  TYPES: BEGIN OF ty_kv,
           name  TYPE string,
           value TYPE string,
         END OF ty_kv.
  TYPES ty_kv_tab TYPE STANDARD TABLE OF ty_kv WITH EMPTY KEY.

  TYPES: BEGIN OF ty_line,
           text TYPE string,
         END OF ty_line.
  TYPES ty_line_tab TYPE STANDARD TABLE OF ty_line WITH EMPTY KEY.


  "==================== Globals ====================
  DATA: gt_join  TYPE STANDARD TABLE OF ty_join WITH EMPTY KEY,
        gt_head  TYPE STANDARD TABLE OF ty_head_disp WITH EMPTY KEY,
        gt_param TYPE STANDARD TABLE OF ty_param_disp WITH EMPTY KEY.

  " 열려있는 팝업 컨테이너를 보관 (GC 방지 및 닫힐 때 정리)
  DATA gt_dlg TYPE STANDARD TABLE OF REF TO cl_gui_dialogbox_container WITH EMPTY KEY.

  "=== SALV 이벤트 → 다이얼로그 매핑 ===
  TYPES: BEGIN OF ty_popup_map,
           evt TYPE REF TO cl_salv_events_table,          " SALV 이벤트 객체
           dlg TYPE REF TO cl_gui_dialogbox_container,    " 해당 팝업 컨테이너
         END OF ty_popup_map.
  DATA gt_popup_map TYPE STANDARD TABLE OF ty_popup_map WITH EMPTY KEY.

  DATA: go_dock     TYPE REF TO cl_gui_docking_container,
        go_split    TYPE REF TO cl_gui_splitter_container,
        go_area_top TYPE REF TO cl_gui_container,
        go_area_bot TYPE REF TO cl_gui_container.

  DATA: go_alv_top TYPE REF TO cl_salv_table,
        go_alv_bot TYPE REF TO cl_salv_table.

  DATA: ok_code TYPE sy-ucomm.

  DATA: gv_imp_log TYPE zcat0021-import_log,
        gv_exp_log TYPE zcat0021-export_log.

  "==================== Events ====================
