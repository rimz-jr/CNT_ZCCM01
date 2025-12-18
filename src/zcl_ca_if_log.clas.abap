class ZCL_CA_IF_LOG definition
  public
  final
  create private .

public section.

  types:
    BEGIN OF ts_vanacct,
        channel     TYPE char10,
        corp_biz_no TYPE char13,
        bankcd      TYPE char3,
        acctno      TYPE char16,
        outbankcd   TYPE char3,
        trxamt      TYPE char13,
      END OF ts_vanacct .
  types:
    BEGIN OF ts_acct_return,
        rtn             TYPE char10,
        err_code        TYPE char20,
        err_msg         TYPE c LENGTH 500,
        depositor       TYPE char13,
        trxrespcode     TYPE char4,
        trxrespdesc     TYPE c LENGTH 500,
        trxrespdesc_en  TYPE c LENGTH 500,
        bankrespcode    TYPE char4,
        bankrespdesc    TYPE c LENGTH 500,
        bankrespdesc_en TYPE c LENGTH 500,
      END OF ts_acct_return .
  types:
    tt_acct_return TYPE TABLE OF ts_acct_return WITH EMPTY KEY .
  types:
    BEGIN OF ts_vanacct_return,
            errcode TYPE char4,
            errmsg  TYPE c LENGTH 500,
            result  TYPE char10,
            data    TYPE ts_acct_return,       END OF ts_vanacct_return .
  types:
    BEGIN OF ts_item_return,
        b_no               TYPE numc10,
        b_stt              TYPE text100,
        b_stt_cd           TYPE numc2,
        tax_type           TYPE text100,
        tax_type_cd        TYPE numc2,
        end_dt             TYPE dats,
        utcc_yn            TYPE char01,
        tax_type_change_dt TYPE dats,
        invoice_apply_dt   TYPE dats,
        rbf_tax_type       TYPE text100,
        rbf_tax_type_cd    TYPE numc2,
      END OF ts_item_return .
  types:
    tt_item_return TYPE TABLE OF ts_item_return WITH EMPTY KEY .
  types:
    BEGIN OF ts_bus_return,
            request_cnt TYPE i,
            status_code TYPE char10,
            data        TYPE tt_item_return,       END OF ts_bus_return .
  types:
    BEGIN OF ts_rfc_parm,
            parameter TYPE fupararef-parameter,
            paramtype TYPE fupararef-paramtype,
            value     TYPE REF TO data,       END OF ts_rfc_parm .
  types:
    tt_rfc_parm TYPE TABLE OF ts_rfc_parm WITH EMPTY KEY .

  class-data ARF_ROOT type ref to CX_ROOT .

  class-methods CHECK_RFC_SOURCE
    importing
      !IV_FUNCNAME type FUNCNAME
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods CLASS_CONSTRUCTOR .
  class-methods DELETE_EXPIRED_LOG
    importing
      !IV_IFID type ZCECA_IF_ID optional
      !IV_REF_DATE type DATS default SY-DATUM
    returning
      value(RV_DELETE_COUNT) type I .
  class-methods FREE .
  class-methods GET_INTERNAL_LOG
    returning
      value(RS_LOG) type ZCAT0021 .
  class-methods GET_RFC_PARAM_LIST
    importing
      !IV_FUNCNAME type FUNCNAME
    returning
      value(RT_LIST) type RSFB_PARAM .
  class-methods GET_TRC_ID
    returning
      value(RV_TRC_ID) type ZCECA_IF_TRC_ID .
  class-methods INSERT_IF_LOG
    importing
      !IS_IF_HEADER type ZCFBS_IF_HEADER
      !IS_LOG_HEAD type DATA optional
      !IT_LOG_ITEM type TABLE optional .
  class-methods RE_PROCESS
    importing
      !IV_IF_ID type ZCECA_IF_ID
      !IT_PARAMETER type TT_RFC_PARM .
  class-methods SET_IF_LOG
    importing
      !IV_IF_ID type ZCECA_IF_ID optional
      !IV_IF_TRC_ID type ZCECA_IF_TRC_ID optional
      !IT_PARAMETER type TT_RFC_PARM
    returning
      value(RV_END) type ABAP_BOOL .
  class-methods RECEIVE_BUS_STATUS
    importing
      !IV_BUS_CODE type STCD2        " ZCEFI_BUS_CODE
    returning
      value(RS_RETURN) type TS_ITEM_RETURN .
  class-methods SEND_ACCTHOLDER_REQUEST_ORI
    importing
      !IS_BODY type TS_VANACCT
    returning
      value(RS_RETURN) type TS_ACCT_RETURN .
  class-methods SEND_ACCTHOLDER_REQUEST
    importing
      !IS_BODY type TS_VANACCT
    returning
      value(RS_RETURN) type TS_ACCT_RETURN .
  class-methods SEND_ACCTHOLDER_REQUEST_R
    importing
      !IS_BODY type TS_VANACCT
    returning
      value(RS_RETURN) type TS_ACCT_RETURN .
**************************************************************************
*   PROTECTED section of class.                                            *
**************************************************************************
  PROTECTED SECTION.


**************************************************************************
*   Private section of class.                                            *
**************************************************************************
private section.

  class-data AT_PTAB type ABAP_FUNC_PARMBIND_TAB .
  class-data AT_ETAB type ABAP_FUNC_EXCPBIND_TAB .
  class-data AT_PARAMETER_LIST type RSFB_PARAM .
  class-data AS_LOG type ZCAT0021 .
  class-data AS_RFC_ATTR type zccat0020 .

  class-methods REQUEST_SAP_TO_API
    importing
      !IV_IF_ID type ZCECA_IF_ID
      !IV_IF_TRC_ID type ZCECA_IF_TRC_ID
      !IV_URL type STRING .
  class-methods GET_RFC_ATTR
    importing
      !IV_IF_ID type ZCECA_IF_ID optional
      !IV_FUNCNAME type FUNCNAME optional
    returning
      value(RS_ATTR) type zccat0020 .
  class-methods CATCH_RFC_NAME
    returning
      value(RV_RFC_NAME) type FUNCNAME .
  class-methods CONV_PRAM_TO_JSON
    importing
      !IV_AFTER_CALL type ABAP_BOOL optional .
  class-methods INITIALIZE_LOG
    importing
      !IV_IF_TRC_ID type ZCECA_IF_TRC_ID
    exceptions
      DB_UPDATE_ERROR .
  class-methods INTERNAL_CALL
    importing
      !IT_PARAMETER type TT_RFC_PARM
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods SAVE_LOG
    exceptions
      DB_UPDATE_ERROR .
ENDCLASS.



CLASS ZCL_CA_IF_LOG IMPLEMENTATION.


  METHOD catch_rfc_name.


    DATA: lt_callstack TYPE abap_callstack,
          lv_rfc_name  TYPE funcname.

    CALL FUNCTION 'SYSTEM_CALLSTACK'
      IMPORTING
        callstack = lt_callstack.

    lv_rfc_name = VALUE #( lt_callstack[ blocktype = 'FUNCTION' ]-blockname OPTIONAL ).

    SELECT SINGLE FROM zccat0020 FIELDS rfc_name
      WHERE rfc_name = @lv_rfc_name INTO @rv_rfc_name.


  ENDMETHOD.


  METHOD check_rfc_source.

*Code listing for: CHECK_RFC_SOURCE
*Description: RFC 로그 로직 체크
**************************************************************************
*   Method attributes.                                                   *
**************************************************************************
*Instantiation: Public
**************************************************************************


    DATA: lt_source TYPE TABLE OF abaptxt255,
          lv_off    TYPE i.

    SELECT SINGLE FROM tfdir FIELDS * WHERE funcname = @iv_funcname
      INTO @DATA(ls_func).
    IF ls_func IS INITIAL.
      MESSAGE s000 WITH TEXT-m01.
      rv_subrc = 1. RETURN.
    ENDIF.

    IF get_rfc_attr( iv_funcname = iv_funcname )-if_type = zca01_r.
      IF ls_func-fmode <> zca01_r.
        rv_subrc = 2. RETURN.
      ENDIF.
    ENDIF.

    CALL FUNCTION 'SVRS_GET_VERSION_FUNC_40'
      EXPORTING
        destination                  = ''
        object_name                  = CONV versobjnam( ls_func-funcname )
        versno                       = '00000'
        iv_no_release_transformation = abap_on
      TABLES
        uincl_tab                    = lt_source
      EXCEPTIONS
        no_version                   = 1
        system_failure               = 2
        communication_failure        = 3
        OTHERS                       = 4.
    IF sy-subrc <> 0.
      rv_subrc = 3. RETURN.
    ENDIF.

    DELETE lt_source WHERE line IS INITIAL.
    DELETE lt_source WHERE line(1) = zca01_asterisk.

    CHECK get_rfc_attr( iv_funcname = iv_funcname )-direction = zca01_i.

    FIND FIRST OCCURRENCE OF 'ZCL_CA_IF_LOG=>SET_IF_LOG' IN TABLE lt_source IGNORING CASE RESULTS DATA(ls_list).
    IF ls_list IS INITIAL.
      rv_subrc = 4. RETURN.
    ENDIF.

    LOOP AT lt_source FROM 2 TO ls_list-line INTO DATA(ls_source).
      CHECK find( val = ls_source-line pcre = `^[ ]*"` ) = -1.

      DATA(lv_cmt)  = find( val = ls_source-line sub = '"' ).


      IF sy-tabix = ls_list-line.
        DATA(lv_stop) = find( val = ls_source-line sub = zca01_full_stop ).
        IF lv_cmt > 0 AND ls_list-offset > lv_cmt.
          rv_subrc = 6. RETURN.
        ENDIF.

        IF lv_stop > 0 AND ls_list-offset > lv_stop.
          rv_subrc = 5. RETURN.
        ENDIF.

        EXIT.
      ENDIF.

      FIND ALL OCCURRENCES OF zca01_full_stop IN ls_source RESULTS DATA(lt_find).
      DATA(lv_start) = CONV i( 0 ).
      LOOP AT lt_find INTO DATA(ls_find).
        IF lv_cmt > 0 AND ls_find-offset > lv_cmt.
          EXIT.
        ENDIF.

        ls_find-offset = ls_find-offset - lv_start.


*        include = find( val = to_upper( condense( val = ls_source-line+lv_start(ls_find-offSET) SUB = 'X' ) ) ).
*        IF lv_dclr <> 0.
*          rv_subrc = 5. RETURN.
*        ENDIF.

        lv_start += ls_find-offset + 1.

        CLEAR : ls_find .
*        clear :  lv_dclr.
      ENDLOOP.

    ENDLOOP.

  ENDMETHOD.


  METHOD class_constructor.
    free( ).
  ENDMETHOD.


  METHOD conv_pram_to_json.

    DATA lr_kind TYPE RANGE OF i.

    FIELD-SYMBOLS: <fs_MSG>  TYPE any.

    IF iv_after_call IS INITIAL.
      lr_kind = VALUE #( sign   = 'I'     "zca01_include
                         option = 'EQ'
*                         ( low = abap_func_changing  )
                         ( low = abap_func_tables    )
                         ( low = abap_func_exporting ) ).
    ENDIF.

    TRY.
        DATA(lt_comp) = VALUE abap_component_tab( FOR wa IN at_ptab WHERE ( kind IN lr_kind )
                                                  ( name = wa-name
                                                    type = CAST cl_abap_datadescr( cl_abap_elemdescr=>describe_by_data_ref( wa-value ) ) ) ).
        cl_abap_itab_utilities=>delete_duplicates( EXPORTING im_keyname = 'PRIMARY_KEY'
                                                    CHANGING ch_itab    = lt_comp ).
        IF lt_comp IS NOT INITIAL.
          DATA(lrf_descr) = cl_abap_structdescr=>create( lt_comp ).
          DATA:lp_data TYPE REF TO data.

          CREATE DATA lp_data TYPE HANDLE lrf_descr.

          ASSIGN lp_data->* TO FIELD-SYMBOL(<ls_values>).
        ENDIF.
      CATCH cx_root.
        EXIT.
    ENDTRY.

    CHECK <ls_values> IS ASSIGNED.

    LOOP AT at_ptab ASSIGNING FIELD-SYMBOL(<ls_param>).
      ASSIGN COMPONENT <ls_param>-name OF STRUCTURE <ls_values> TO FIELD-SYMBOL(<lv_value>).
      CHECK <lv_value> IS ASSIGNED.

      IF <ls_param>-kind IN lr_kind.
        <lv_value> = <ls_param>-value->*.
*        CASE <ls_param>-kind.
*          WHEN abap_func_tables.
*            IF iv_after_call IS INITIAL.
*              CASE <ls_param>-name(1) .
*                WHEN 'I'.
*                  <lv_value> = <ls_param>-value->*.
*              ENDCASE.
*            ELSE.
*              CASE <ls_param>-name(1) .
*                WHEN 'E'.
*                  <lv_value> = <ls_param>-value->*.
*              ENDCASE.
*            ENDIF.
*
*          WHEN OTHERS.
*            <lv_value> = <ls_param>-value->*.
*        ENDCASE.

      ENDIF.

      CASE <ls_param>-name.
        WHEN 'ES_RETURN'.

          CHECK as_log-E_STATUS IS INITIAL AND  as_log-e_message IS INITIAL .
          MOVE-CORRESPONDING <lv_value> TO as_log.

          " TYPE → E_STATUS
          ASSIGN COMPONENT 'TYPE'   OF STRUCTURE <lv_value> TO <fs_MSG>.
          IF <fs_MSG> IS ASSIGNED .
            as_log-e_status = <fs_MSG>.
          ENDIF.

          " MESSAGE → E_MESSAGE
          ASSIGN COMPONENT 'MESSAGE'   OF STRUCTURE <lv_value> TO <fs_MSG>.
          IF <fs_MSG> IS ASSIGNED .
            as_log-e_message = <fs_MSG>.
          ENDIF.

        WHEN 'E_STATUS' OR 'EV_STATUS'.
          as_log-e_status = <ls_param>-value->*.
        WHEN 'E_MESSAGE' OR 'EV_MESSAGE'.
          as_log-e_message = <ls_param>-value->*.
        WHEN OTHERS.
      ENDCASE.

      UNASSIGN :  <lv_value> , <fs_MSG> .
    ENDLOOP.

    IF iv_after_call IS INITIAL.
      as_log-import_log = /ui2/cl_json=>serialize( data = <ls_values> ).
    ELSE.
      as_log-export_log = /ui2/cl_json=>serialize( data = <ls_values> ).
    ENDIF.

    CHECK AS_RFC_ATTR-USE_LOGTAB eq abap_off.
    save_log( ).

  ENDMETHOD.


  METHOD delete_expired_log.
    SELECT FROM zccat0020
      FIELDS  ifid,
              retention_days
        WHERE CASE WHEN @iv_ifid IS INITIAL THEN @iv_ifid ELSE ifid END EQ @iv_ifid
          AND retention_days > 0
         INTO TABLE @DATA(lt_list).

    CLEAR sy-dbcnt.
    LOOP AT lt_list INTO DATA(ls_list).
      CHECK ls_list-retention_days > 0.
      DATA(lv_ref_date) = zcl_ca_util=>calc_date_in_interval( iv_ref_date  = iv_ref_date
                                                                     iv_sign      = zca01_minus
                                                                     iv_days      = CONV #( ls_list-retention_days ) ).
      DELETE FROM zcat0021 WHERE ifid   = ls_list-ifid
                             AND erdat <= lv_ref_date.
      IF sy-subrc IS INITIAL.
        COMMIT WORK AND WAIT.
        rv_delete_count += sy-dbcnt.
      ENDIF.
      CLEAR : sy-dbcnt, lv_ref_date, ls_list.
    ENDLOOP.
  ENDMETHOD.


  METHOD free.
    CLEAR : at_ptab, at_etab, at_parameter_list, as_log, as_rfc_attr .
  ENDMETHOD.


  METHOD get_internal_log.
    rs_log = as_log.
  ENDMETHOD.


  METHOD get_rfc_attr .
    CLEAR rs_attr.

    IF iv_if_id IS NOT INITIAL.
      SELECT SINGLE FROM zccat0020 FIELDS *
        WHERE ifid = @iv_if_id INTO CORRESPONDING FIELDS OF @rs_attr.
      EXIT.
    ELSEIF iv_funcname IS INITIAL.
      DATA(lv_rfc_name) = catch_rfc_name( ).
    ELSE.
      lv_rfc_name = iv_funcname.
    ENDIF.

    CHECK lv_rfc_name IS NOT INITIAL.

    SELECT SINGLE FROM zccat0020 FIELDS *
      WHERE rfc_name = @lv_rfc_name INTO CORRESPONDING FIELDS OF @rs_attr.
  ENDMETHOD.


  METHOD get_rfc_param_list.
    CHECK iv_funcname IS NOT INITIAL.

    SELECT FROM fupararef FIELDS *
      WHERE funcname  = @iv_funcname
        AND r3state   = @zca01_a INTO CORRESPONDING FIELDS OF TABLE @rt_list.

  ENDMETHOD.


  METHOD get_trc_id.
      TRY.
        WRITE cl_system_uuid=>if_system_uuid_static~create_uuid_c32( ) TO rv_trc_id
        USING EDIT MASK '________-____-____-____-____________'.
      CATCH cx_root.
        RETURN.
    ENDTRY.
  ENDMETHOD.


  METHOD initialize_log .

    CLEAR : at_parameter_list, as_log.

    at_parameter_list = get_rfc_param_list( as_rfc_attr-rfc_name ).


    check as_rfc_attr-USE_LOGTAB =  abap_off.   "  log남김 확인

    " 서버시간 대신 로컬 시간으로   기입
    data(ls_TIMESTAMP) = ZCL_CA_UTIL=>GET_TIMESTAMP( 'L' ) .

    DATA(ls_info) = NEW cl_session_info( )->get_info( ).

    as_log = VALUE #( BASE CORRESPONDING #( ls_info )
                      ifid         = as_rfc_attr-ifid
                      if_trc_id    = COND #( WHEN iv_if_trc_id IS INITIAL THEN get_trc_id( ) ELSE iv_if_trc_id )
                      erdat =  ls_TIMESTAMP-erdat
                      erzet =  ls_TIMESTAMP-erzet
                      ernam =  ls_TIMESTAMP-ernam   )  .
*                      erdat        = sy-datum
*                      erzet        = sy-uzeit
*                      ernam        = sy-uname ).

    INSERT zcat0021 FROM as_log.
    IF sy-subrc IS INITIAL.
*      COMMIT WORK AND WAIT.
    ELSE.
      RAISE db_update_error.
    ENDIF.


  ENDMETHOD.


  METHOD insert_if_log.

    DATA: lp_data TYPE REF TO data.

    FIELD-SYMBOLS: <ls_data> TYPE any,
                   <lt_data> TYPE table.

*    CONSTANTS : lc_ifid  TYPE fieldname VALUE 'IFID',
*                lc_trcid TYPE fieldname VALUE 'IF_TRC_ID'.

    SELECT SINGLE FROM zccat0020 FIELDS *
      WHERE ifid        = @is_if_header-ifid
        AND active      = @abap_on
        AND use_logtab  = @abap_on INTO @DATA(ls_if).

    CHECK ls_if IS NOT INITIAL.

    DATA(ls_timestamp) = zcl_ca_util=>get_timestamp( ).

    TRY.
*--------------------------------------------------------------------*
        IF is_log_head IS SUPPLIED AND cl_abap_datadescr=>describe_by_data( is_log_head )->kind = zca01_s.
*--------------------------------------------------------------------*
          lp_data = zcl_ca_grid_tool=>create_table_use_ddic( ls_if-log_head ).
          ASSIGN lp_data->* TO <lt_data>.
          IF <lt_data> IS ASSIGNED.
            INSERT INITIAL LINE INTO <lt_data> ASSIGNING <ls_data>.
            <ls_data> = CORRESPONDING #( is_log_head ).
            MOVE-CORRESPONDING is_if_header TO <ls_data>.
            MOVE-CORRESPONDING ls_timestamp TO <ls_data>.
            INSERT (ls_if-log_head) FROM TABLE <lt_data> ACCEPTING DUPLICATE KEYS.
          ENDIF.

          UNASSIGN: <lt_data>, <ls_data>.
          FREE lp_data.
        ENDIF.

*--------------------------------------------------------------------*
        IF it_log_item IS SUPPLIED.
*--------------------------------------------------------------------*
          lp_data = zcl_ca_grid_tool=>create_table_use_ddic( ls_if-log_item ).
          IF <lt_data> IS ASSIGNED.
            <lt_data> = CORRESPONDING #( it_log_item ).
            LOOP AT <lt_data> ASSIGNING <ls_data>.
              MOVE-CORRESPONDING is_if_header TO <ls_data>.
              MOVE-CORRESPONDING ls_timestamp  TO <ls_data>.
            ENDLOOP.

            IF <lt_data> IS NOT INITIAL.
              INSERT (ls_if-log_item) FROM TABLE <lt_data> ACCEPTING DUPLICATE KEYS.
            ENDIF.

          ENDIF.
        ENDIF.

      CATCH cx_root.
        EXIT.
    ENDTRY.

  ENDMETHOD.


  METHOD internal_call.

    CHECK as_rfc_attr-rfc_name IS NOT INITIAL.

    CLEAR : at_ptab, at_etab.

    TRY.
        LOOP AT at_parameter_list INTO DATA(ls_parm).
          CASE ls_parm-paramtype.
*--------------------------------------------------------------------*
            WHEN 'X'.
*--------------------------------------------------------------------*
              INSERT VALUE #( value = ls_parm-pposition
                              name  = ls_parm-parameter ) INTO TABLE at_etab.

*--------------------------------------------------------------------*
            WHEN OTHERS.
*--------------------------------------------------------------------*
              IF line_exists( it_parameter[ parameter = ls_parm-parameter
                                            paramtype = ls_parm-paramtype ] ).
                INSERT VALUE #( value = it_parameter[ parameter = ls_parm-parameter
                                                      paramtype = ls_parm-paramtype ]-value
                                kind  = SWITCH #( ls_parm-paramtype WHEN 'E' THEN abap_func_importing
                                                                    WHEN 'T' THEN abap_func_tables
                                                                    WHEN 'I' THEN abap_func_exporting
                                                                    WHEN 'C' THEN abap_func_changing
                                                                             ELSE THROW cx_sy_illegal_handler( ) )
                                name  = ls_parm-parameter ) INTO TABLE at_ptab.
              ELSE.
                as_log-e_status   = zca01_error.
                as_log-e_message  = ZCL_CA_GRID_TOOL=>replace_msg( iv_msg  = TEXT-m06
                                                                   iv_with = ls_parm-parameter ). "RFC 파라메터(&)가 누락되었습니다.
                rv_subrc = 4.       save_log( ).  RETURN.
              ENDIF.

          ENDCASE.

          CLEAR ls_parm.
        ENDLOOP.

        INSERT VALUE #( value = lines( at_etab ) + 1
                        name  = |OTHER| ) INTO TABLE at_etab.

        conv_pram_to_json( abap_off ).


        CALL FUNCTION as_rfc_attr-rfc_name    " DESTINATION as_rfc_attr-rfcdest
          PARAMETER-TABLE at_ptab    EXCEPTION-TABLE at_etab.

      CATCH cx_root INTO DATA(lrf_root).
        as_log-e_status = zca01_error.
        MESSAGE s000 WITH lrf_root->get_longtext( ) INTO as_log-e_message.
*        save_log( ).
        rv_subrc = 8.
    ENDTRY.

    conv_pram_to_json( abap_on ).

  ENDMETHOD.


  METHOD receive_bus_status.

    DATA: ls_return TYPE ts_bus_return,
          lv_url    TYPE string VALUE 'https://api.odcloud.kr/api/nts-businessman/v1/status',
          lv_body   TYPE string.

    DATA(lv_key) = zcl_ca_util=>get_ca_code_value( iv_cd_class    = 'CA0005'
                                                          iv_cd_code     = 'X' )-ref5.
    CHECK lv_key IS NOT INITIAL.

    lv_url &&= |?serviceKey={ lv_key }|.
*--------------------------------------------------------------------*
*// Create Client
*--------------------------------------------------------------------*
    cl_http_client=>create_by_url( EXPORTING  url                = lv_url
                                   IMPORTING  client             = DATA(lrf_client)
                                   EXCEPTIONS argument_not_found = 1
                                              plugin_not_active  = 2
                                              internal_error     = 3
                                              OTHERS             = 4 ).
    lrf_client->propertytype_logon_popup = if_http_client=>co_disabled.


*--------------------------------------------------------------------*
*// Create Rest http client
*--------------------------------------------------------------------*
    DATA(lrf_rest_http) = NEW cl_rest_http_client( lrf_client ).


*--------------------------------------------------------------------*
*// Create Request entity
*--------------------------------------------------------------------*
    DATA(lrf_requst_entity) = lrf_rest_http->if_rest_client~create_request_entity( ).

    lrf_requst_entity->set_content_type( iv_media_type = if_rest_media_type=>gc_appl_json ).

    lrf_rest_http->if_rest_client~set_request_header( iv_name  = if_http_header_fields=>accept
                                                      iv_value = if_rest_media_type=>gc_appl_json ).

*--------------------------------------------------------------------*
*// Set body contents
*--------------------------------------------------------------------*
*    lv_body = `{  "b_no": [ "&", "&" ] }` .

    lv_body = replace( val = `{  "b_no": [ "&" ] }` sub = zca01_ampersand with = iv_bus_code occ = 0 ).

    lrf_requst_entity->set_string_data( lv_body ).              "set body contents


*--------------------------------------------------------------------*
*// POST
*--------------------------------------------------------------------*
    lrf_rest_http->if_rest_resource~post( lrf_requst_entity ).  "post


*--------------------------------------------------------------------*
*// receive data
*--------------------------------------------------------------------*
    CHECK lrf_rest_http->if_rest_client~get_status(  ) = 200.

    DATA(lrf_reponse)     = lrf_rest_http->if_rest_client~get_response_entity( ).
    DATA(lv_stat_txt)     = lrf_reponse->get_header_field( '~status_reason' ).
    DATA(lv_receive_body) = lrf_reponse->get_string_data( ).  "get receive body contents

    /ui2/cl_json=>deserialize( EXPORTING
                                 json        = lv_receive_body
                                 pretty_name = /ui2/cl_json=>pretty_mode-none
                               CHANGING
                                 data        = ls_return ). "협약된 구조형태로 리턴
    IF ls_return-data IS NOT INITIAL.
      rs_return = CORRESPONDING #( ls_return-data[ 1 ] ).
    ENDIF.

    lrf_client->close( ).

  ENDMETHOD.


  METHOD request_sap_to_api.

    CONSTANTS : lc_json_type TYPE string VALUE 'application/json',
                lc_utf_type  TYPE string VALUE 'application/json;charset=UTF-8',
                lc_mimetype  TYPE string VALUE 'application/octet-stream'.

    DATA: lv_body TYPE string.

*--------------------------------------------------------------------*
* Create Client
*--------------------------------------------------------------------*
    cl_http_client=>create_by_url( EXPORTING  url                = iv_url
                                   IMPORTING  client             = DATA(lrf_http_client)
                                   EXCEPTIONS argument_not_found = 1
                                              plugin_not_active  = 2
                                              internal_error     = 3
                                              OTHERS             = 4 ).


*--------------------------------------------------------------------*
* Create Rest http client
*--------------------------------------------------------------------*
    DATA(lrf_rest_http) = NEW cl_rest_http_client( lrf_http_client ).

*--------------------------------------------------------------------*
* Create Request object
*--------------------------------------------------------------------*
    DATA(lrf_request) = lrf_rest_http->if_rest_client~create_request_entity( ).

    lrf_request->set_content_type( iv_media_type = if_rest_media_type=>gc_appl_json ).

    lrf_rest_http->if_rest_client~set_request_header( iv_name  = if_http_header_fields=>accept
                                                      iv_value = if_rest_media_type=>gc_appl_json ).


    lrf_request->set_string_data( lv_body ).              "set body contents

    lrf_rest_http->if_rest_resource~post( lrf_request ).  "post

    lrf_rest_http->if_rest_resource~put( lrf_request ).   "put

    lrf_rest_http->if_rest_resource~get( ).               "get

    lrf_rest_http->if_rest_resource~delete( ).            "delete



    DATA(lrf_reponse) = lrf_rest_http->if_rest_client~get_response_entity( ).

    DATA(lv_receive_body) = lrf_reponse->get_string_data( ).  "get receive body contents

    lrf_reponse->get_content_type( IMPORTING ev_media_type = DATA(lv_response_ctype) ).

    DATA(lv_response_length) = lrf_reponse->get_content_length( ).

    DATA(lv_status)     = lrf_rest_http->if_rest_client~get_status(  ).
    DATA(lv_stat_txt)   = lrf_reponse->get_header_field( '~status_reason' ).
    DATA(lt_header)     = lrf_reponse->get_header_fields( ).

    lrf_http_client->close( ).




*    " Set http method POST.
*    lrf_http_client->request->set_method( if_http_request=>co_request_method_post ).
*
*    " Set protocol version.
*    lrf_http_client->request->set_version( if_http_request=>co_protocol_version_1_1 ).
*
*    lrf_http_client->request->set_content_type( content_type = lc_json_type ).
*
*    "Set accept
*    lrf_http_client->request->set_header_field( name  = if_http_header_fields=>accept
*                                                value = lc_json_type ).
*
*    "Set header parameter
*    lrf_http_client->request->set_header_field( name  = 'Content-Type'
*                                                value = lc_utf_type ).
*
**    lrf_http_client->request->set_header_field( name  = 'bsg-support-user-id'
**                                                value = 'ifuser' ).
**
**    lrf_http_client->request->set_header_field( name  = 'bsg-support-stage'
**                                                value = 'qas' ). "to_lower( sy-sysid ) ).
**
**    lrf_http_client->request->set_header_field( name  = 'bsg-support-api-key'
**                                                value = 'pdvxttcj0x' ). "'17348sl6vk' ).
**
**    lrf_http_client->request->set_header_field( name  = 'x-api-key'
**                                                value = 'mt9kiqdr32@if65bzncux' )."'f4vo1jmh31@if65bzncux' ).
**    "Set Body parameter
**    lrf_http_client->request->set_cdata( lv_body ).
*
**--------------------------------------------------------------------*
** API Request Send and Receive data
**--------------------------------------------------------------------*
*    lrf_http_client->send( EXPORTING  timeout                    = 200
*                           EXCEPTIONS http_communication_failure = 1
*                                      http_invalid_state         = 2
*                                      http_processing_failed     = 3
*                                      OTHERS                     = 4 ).
*    IF sy-subrc IS NOT INITIAL.
*      RETURN.
*    ENDIF.
*
*    lrf_http_client->receive( EXCEPTIONS http_communication_failure = 1   " Communication Error
*                                         http_invalid_state         = 2   " Invalid state
*                                         http_processing_failed     = 3   " Error when processing method
*                                         OTHERS                     = 4 ).
*    IF sy-subrc IS NOT INITIAL.
*      RETURN.
*    ENDIF.
*
*    lrf_http_client->response->get_status( IMPORTING code   = DATA(lv_code)
*                                                     reason = DATA(lv_reason) ).
*
*    DATA(lv_response) = lrf_http_client->response->get_cdata( ).
*    IF lv_response IS NOT INITIAL.
**      /ui2/cl_json=>deserialize( EXPORTING
**                                   json        = lv_response
**                                   pretty_name = /ui2/cl_json=>pretty_mode-none
**                                 CHANGING
**                                   data        = rs_return ). "협약된 구조형태로 리턴
*    ENDIF.
*
*    lrf_http_client->close( EXCEPTIONS http_invalid_state = 1
*                                       OTHERS             = 2 ).

  ENDMETHOD.


  METHOD re_process.

    set_if_log( iv_if_id     = iv_if_id
                it_parameter = it_parameter ).

*    DATA: ls_rfc_info TYPE zcat0020.
*
**-- I/F 정보 추출
*    ls_rfc_info = get_rfc_attr( iv_if_id = iv_if_id ).
*
*    IF ls_rfc_info IS INITIAL.  "미등록된 I/F의 경우 수행 중단
*      RETURN.
*    ENDIF.
*
**-- I/F 엑티브 상태 확인
*    IF ls_rfc_info-active IS INITIAL.
*      RETURN.  "활성화 상태가 아닌경우 수행 중단
*    ENDIF.
*
*    IF ls_rfc_info-use_recall IS INITIAL.
*      RETURN. "재기동 사용 불가
*    ENDIF.
*
**-- 최초 로그 수행 프로세스
*    CHECK as_rfc_attr IS INITIAL.
*
*    rv_end = abap_on.               "내부 호출후 외부 프로세스 중단 표시자
*
*    as_rfc_attr = ls_rfc_info.
*
*    initialize_log( iv_if_trc_id ). "로그 초기값 세팅
*
*    internal_call( it_parameter ).  "RFC 내부 호출
*
*    free( ).                        "로그값 초기화


*    DATA: lr_data_ref TYPE REF TO data.
*
**    SELECT SINGLE guid, fname, import, change_in, table_in
*    IF is_record IS INITIAL.
*      SELECT SINGLE *
*        FROM zcat0001
*       WHERE guid = @i_guid
*        INTO @DATA(ls_record).
*      IF sy-subrc <> 0.
*        RETURN.
*      ENDIF.
*    ENDIF.
*    CASE i_direction.
*      WHEN 'I'.
*        SELECT funcname, paramtype, pposition, parameter, structure
*          FROM fupararef
*          WHERE funcname = @ls_record-fname
*          INTO TABLE @DATA(lt_parameters_tab).
*        IF sy-subrc <> 0.
*          RETURN.
*        ENDIF.
*
*        DATA: lt_temp_dd04l TYPE STANDARD TABLE OF dd04l.
*        LOOP AT lt_parameters_tab REFERENCE INTO DATA(lr_ptab).
*          IF strlen( lr_ptab->structure ) > 30.
*            CONTINUE.
*          ENDIF.
*          lt_temp_dd04l = VALUE #( BASE lt_temp_dd04l ( domname = lr_ptab->structure ) ).
*        ENDLOOP.
*
*        IF lt_temp_dd04l IS NOT INITIAL.
*          SELECT domname FROM dd04l
*            FOR ALL ENTRIES IN @lt_temp_dd04l
*            WHERE domname = @lt_temp_dd04l-domname
*            INTO TABLE @DATA(lt_data_elements).
*        ENDIF.
*
*        DATA: l_func       TYPE string,
*              lt_ptab      TYPE abap_func_parmbind_tab,
*              ls_ptab_line TYPE abap_func_parmbind,
*              lt_etab      TYPE abap_func_excpbind_tab,
*              ls_etab_line TYPE abap_func_excpbind.
*
*        LOOP AT lt_parameters_tab REFERENCE INTO DATA(lr_parameter).
*
*          CLEAR ls_ptab_line.
*          ls_ptab_line-name = lr_parameter->parameter.
*          ls_ptab_line-kind = COND #( WHEN lr_parameter->paramtype = 'E' THEN abap_func_importing
*                                      WHEN lr_parameter->paramtype = 'I' THEN abap_func_exporting
*                                      WHEN lr_parameter->paramtype = 'T' THEN abap_func_tables
*                                      WHEN lr_parameter->paramtype = 'C' THEN abap_func_changing
*                                      ELSE                                  ''
*          ).
*
*          DATA(l_json_field_name) = COND string( WHEN ls_ptab_line-kind = abap_func_exporting THEN 'IMPORT'
*                                                 WHEN ls_ptab_line-kind = abap_func_tables    THEN 'TABLE_IN'
*                                                 WHEN ls_ptab_line-kind = abap_func_changing  THEN 'CHANGE_IN'
*                                                 ELSE                                           ''
*          ).
*
*          IF l_json_field_name IS INITIAL.
*            CONTINUE.
*          ENDIF.
*
*          ASSIGN COMPONENT l_json_field_name OF STRUCTURE ls_record TO FIELD-SYMBOL(<json_raw>).
*          IF sy-subrc <> 0 OR <json_raw> IS INITIAL.
*            CONTINUE.
*          ENDIF.
*
*          DATA(lr_json_data) = zcl_ca_json=>generate_new( json = <json_raw> ).
*          ASSIGN lr_json_data->* TO FIELD-SYMBOL(<json_data>).
*
*
*          ASSIGN COMPONENT lr_parameter->parameter OF STRUCTURE <json_data> TO FIELD-SYMBOL(<parameter_val>).
*          IF sy-subrc <> 0.
*            CONTINUE.
*          ENDIF.
*
*          IF ls_ptab_line-kind = abap_func_exporting OR ls_ptab_line-kind = abap_func_changing.
*            CREATE DATA lr_data_ref TYPE (lr_parameter->structure).
*            FIELD-SYMBOLS: <temp> TYPE any.
*            ASSIGN <parameter_val>->* TO <temp>.
*
*          ENDIF.
*
*          IF ls_ptab_line-kind = abap_func_tables.
*            DATA(lo_structure_type) = CAST cl_abap_structdescr( cl_abap_datadescr=>describe_by_name( lr_parameter->structure ) ).
*            DATA(lo_table_type) = CAST cl_abap_tabledescr( cl_abap_tabledescr=>create( lo_structure_type ) ).
*            CREATE DATA lr_data_ref TYPE HANDLE lo_table_type.
*            ASSIGN <parameter_val>->* TO <temp>.
*          ENDIF.
*
*          IF lr_data_ref IS BOUND.
*            ASSIGN lr_data_ref->* TO FIELD-SYMBOL(<data_ref>).
*          ENDIF.
*
*          DATA(lo_descr)     = cl_abap_typedescr=>describe_by_data( lr_parameter->structure ).
*          DATA(ls_ddic_info) = lo_descr->get_ddic_object( ).
*
*          IF line_exists( lt_data_elements[ domname = lr_parameter->structure ] ).
**            CASE lr_parameter->structure(01).
**              WHEN zmm01_alpha_z.
**                <data_ref> = <temp>.
**              WHEN OTHERS.
*            DATA(l_assign_field) = |<DATA_REF>-{ lr_parameter->structure }|.
*            ASSIGN (l_assign_field) TO FIELD-SYMBOL(<dst>).
*            l_assign_field       = |<TEMP>-{ lr_parameter->structure }->*|.
*            ASSIGN (l_assign_field) TO FIELD-SYMBOL(<src>).
*            IF <dst> IS ASSIGNED AND <src> IS ASSIGNED.
*              <dst> = <src>.
*            ENDIF.
**            ENDCASE.
*          ELSE.
*            DATA(l_json_temp) = zcl_ca_json=>serialize( data = <parameter_val> ).
*            zcl_ca_json=>deserialize( EXPORTING json = l_json_temp CHANGING data = <data_ref> ).
*          ENDIF.
*
*          GET REFERENCE OF <data_ref> INTO ls_ptab_line-value.
*          INSERT ls_ptab_line INTO TABLE lt_ptab.
*        ENDLOOP.
*
*        ls_etab_line-name = 'OTHERS'.
*        ls_etab_line-value = 2.
*        INSERT ls_etab_line INTO TABLE lt_etab.
*
*        CALL FUNCTION ls_record-fname
*          PARAMETER-TABLE
*          lt_ptab
*          EXCEPTION-TABLE
*          lt_etab.
*      WHEN 'O'.
*        SELECT SINGLE rfcdest INTO @DATA(l_rfcdest)
*          FROM zcat0002
*         WHERE fname   = @ls_record-fname
*           AND enabled = @abap_true.
*
*        mt_para_tab = lt_ptab.
*        SUBMIT zcai0010 WITH pa_mod    = ls_record-zmodule
*                        WITH pa_fname  = ls_record-fname
*                        WITH pa_dest   = l_rfcdest
*                        WITH pa_ignore = 'X'
*                        WITH pa_caled = 'X'
*                        WITH pa_guid   = i_guid AND RETURN.
*    ENDCASE.
  ENDMETHOD.


  METHOD save_log .

    CHECK as_log IS NOT INITIAL.

    MODIFY zcat0021 FROM as_log.
    IF sy-subrc IS INITIAL.
*      COMMIT WORK AND WAIT.
    ELSE.
      RAISE db_update_error.
    ENDIF.
  ENDMETHOD.


METHOD SEND_ACCTHOLDER_REQUEST.
  DATA:         lv_msg TYPE string,
        ls_return TYPE ts_vanacct_return.

  DATA lo_client TYPE REF TO if_http_client.

  DATA: lv_body  TYPE string,
        lv_path  TYPE string VALUE '/API/VanAcctDepositor' .
        "zcl_eacc_http=>post_json 통해 TOKEN 처리
       " lv_token TYPE string VALUE 'Token 46d6c6306f0645a394ccf508bf8ac301ab19387a'.

*  " 3) 바디(JSON)
  lv_body = /ui2/cl_json=>serialize( is_body ).

**--------------------------------------------------------------------*
**// Create Client
* Destnation :   'CTD EACC'
**  " 2) 헤더
*  " 4) POST
**--------------------------------------------------------------------*
  DATA(rs)  = zcl_eacc_http=>post_json(
             iv_path = lv_path
             iv_json = lv_body ).


  " 5) 응답 처리
  IF rs-status = 200 OR rs-status = 201.
    TRY.
    /ui2/cl_json=>deserialize( EXPORTING
                                 json        = rs-body
                                 pretty_name = /ui2/cl_json=>pretty_mode-none
                               CHANGING
                                 data        = ls_return ). "협약된 구조형태로 리턴
        IF ls_return-data IS NOT INITIAL.
          rs_return = CORRESPONDING #( ls_return-data ).
        ENDIF.
      CATCH cx_root INTO DATA(e_json).
        lv_msg = e_json->get_text( ).
        " SLG1 로깅 권장
    ENDTRY.
  ELSE.
    " 에러 응답도 JSON일 수 있으므로 파싱 시도
    lv_msg = |HTTP { rs-status }|.
    " SLG1 로깅 + lv_raw 저장
  ENDIF.

ENDMETHOD.


  METHOD SEND_ACCTHOLDER_REQUEST_ORI.

    DATA: ls_return TYPE ts_vanacct_return,
          lv_url    TYPE string,
          lv_body   TYPE string.
* JR88
    lv_url = SWITCH #( sy-sysid WHEN 'SED' THEN 'https://3.37.81.23:36975/API/VanAcctDepositor'
                                WHEN 'PRD' THEN 'https://cellfinance.celltrionph.com:36975/API/VanAcctDepositor'
                                           ELSE THROW RESUMABLE cx_invalid_client( ) ).

*--------------------------------------------------------------------*
*// Create Client
*--------------------------------------------------------------------*
*    cl_http_client=>create_by_url( EXPORTING  url                = lv_url
*                                   IMPORTING  client             = DATA(lrf_client)
*                                   EXCEPTIONS argument_not_found = 1
*                                              plugin_not_active  = 2
*                                              internal_error     = 3
*                                              OTHERS             = 4 ).
  cl_http_client=>create_by_destination(
    EXPORTING destination = 'CTD EACC'    " iv_dest
    IMPORTING client      = DATA(lrf_client) ).
    lrf_client->propertytype_logon_popup = if_http_client=>co_disabled.


*--------------------------------------------------------------------*
*// Create Rest http client
*--------------------------------------------------------------------*
    DATA(lrf_rest_http) = NEW cl_rest_http_client( lrf_client ).


*--------------------------------------------------------------------*
*// Create Request entity
*--------------------------------------------------------------------*
    DATA(lrf_requst_entity) = lrf_rest_http->if_rest_client~create_request_entity( ).

    lrf_requst_entity->set_content_type( iv_media_type = if_rest_media_type=>gc_appl_json ).

    lrf_rest_http->if_rest_client~set_request_header( iv_name  = if_http_header_fields=>accept
                                                      iv_value = if_rest_media_type=>gc_appl_json ).

    lrf_rest_http->if_rest_client~set_request_header( iv_name  = 'Authorization'
                                                      iv_value = 'Token 46d6c6306f0645a394ccf508bf8ac301ab19387a' ).

    lrf_rest_http->if_rest_client~set_request_header( iv_name  = '~request_uri'
                                                  iv_value = '/API/VanAcctDepositor' ).

*
**--------------------------------------------------------------------*
**// Set body contents
**--------------------------------------------------------------------*
    lv_body = /ui2/cl_json=>serialize( is_body ).
    lrf_requst_entity->set_string_data( lv_body ).              "set body contents


*--------------------------------------------------------------------*
*// POST
*--------------------------------------------------------------------*
    lrf_rest_http->if_rest_resource~post( lrf_requst_entity ).  "post


*--------------------------------------------------------------------*
*// receive data
*--------------------------------------------------------------------*
    CHECK lrf_rest_http->if_rest_client~get_status(  ) = 200.

    DATA(lrf_reponse)     = lrf_rest_http->if_rest_client~get_response_entity( ).
    DATA(lv_stat_txt)     = lrf_reponse->get_header_field( '~status_reason' ).
    DATA(lv_receive_body) = lrf_reponse->get_string_data( ).  "get receive body contents

    /ui2/cl_json=>deserialize( EXPORTING
                                 json        = lv_receive_body
                                 pretty_name = /ui2/cl_json=>pretty_mode-none
                               CHANGING
                                 data        = ls_return ). "협약된 구조형태로 리턴
    IF ls_return-data IS NOT INITIAL.
      rs_return = CORRESPONDING #( ls_return-data ).
    ENDIF.
*
    lrf_client->close( ).

  ENDMETHOD.


METHOD send_acctholder_request_R.
  DATA: lv_body   TYPE string,
        lv_raw    TYPE string,
        lv_msg    TYPE string,
        lo_json   TYPE REF TO zjson_util,
        lo_client TYPE REF TO if_http_client.

  " 1) HTTP Client by destination (SM59: Z_TAXINV_API)
  cl_http_client=>create_by_destination(
    EXPORTING destination = 'Z_TAXINV_API'
    IMPORTING client      = lo_client ).

  lo_client->propertytype_logon_popup = if_http_client=>co_disabled.
  lo_client->send_sap_logon_ticket(  ).

  " 2) 헤더
  lo_client->request->set_header_field( name = 'Content-Type' value = 'application/json' ).
  lo_client->request->set_header_field( name = 'Accept'       value = 'application/json' ).
*  IF iv_token IS NOT INITIAL.
**    lo_client->request->set_header_field( name = 'Authorization' value = |Token { iv_token }| ).
*  ENDIF.

  " 3) 바디(JSON)
  CREATE OBJECT lo_json.
  lo_json->data_to_json( EXPORTING data = is_body RECEIVING json = lv_body ).
  lo_client->request->set_cdata( lv_body ).

  " 4) POST
  lo_client->request->set_method( if_http_request=>co_request_method_post ).
  lo_client->send( timeout = 30000 ).
  lo_client->receive( ).

  lo_client->response->get_status( IMPORTING code =  DATA(lv_code)
                                             reason  = DATA(lv_reason) ).

  lv_raw        = lo_client->response->get_cdata( ).

  " 5) 응답 처리
  IF lv_code = 200 OR lv_code = 201.
    DATA ls_return  TYPE ts_vanacct_return.
    TRY.
        lo_json->json_to_data( EXPORTING json = lv_raw CHANGING data = ls_return ).
        IF ls_return-data IS NOT INITIAL.
          rs_return = CORRESPONDING #( ls_return-data ).
        ENDIF.
      CATCH cx_root INTO DATA(e_json).
        lv_msg = e_json->get_text( ).
        " SLG1 로깅 권장
    ENDTRY.
  ELSE.
    " 에러 응답도 JSON일 수 있으므로 파싱 시도
    lv_msg = |HTTP { lv_code }|.
    " SLG1 로깅 + lv_raw 저장
  ENDIF.

  lo_client->close( ).
ENDMETHOD.


  METHOD set_if_log.

    DATA: ls_rfc_info TYPE zccat0020.

*-- I/F 정보 추출
    ls_rfc_info = get_rfc_attr( iv_if_id = iv_if_id ).

    IF ls_rfc_info IS INITIAL.  "미등록된 I/F의 경우 수행 중단
      rv_end = abap_on. free( ). RETURN.
    ENDIF.

*-- I/F 엑티브 상태 확인
    IF ls_rfc_info-active IS INITIAL.
      LEAVE LIST-PROCESSING.
      rv_end = abap_on. free( ). RETURN.  "활성화 상태가 아닌경우 수행 중단
    ENDIF.

*-- 최초 로그 수행 프로세스
    CHECK as_rfc_attr IS INITIAL.

    rv_end = abap_on.               "내부 호출후 외부 프로세스 중단 표시자

    as_rfc_attr = ls_rfc_info.

    initialize_log( iv_if_trc_id ). "로그 초기값 세팅

    internal_call( it_parameter ).  "RFC 내부 호출

    free( ).                        "로그값 초기화


  ENDMETHOD.
ENDCLASS.
