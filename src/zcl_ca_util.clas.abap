class ZCL_CA_UTIL definition
  public
  final
  create public .

public section.

  types:
    tt_cacd_master TYPE TABLE OF zccacs_0010 .

  class-methods BAPI_MESSAGE_SHOW
    importing
      !IT_BAPI_RETURN type BAPIRET2_T
      !IV_TITLE type ANY optional
      !IV_USE_GRID type ABAP_BOOL default 'X'
      !IV_AMODAL_WINDOW type ABAP_BOOL optional .
  class-methods CALC_DATE_IN_INTERVAL
    importing
      !IV_REF_DATE type DATS
      !IV_SIGN type CHAR01 default '+'
      !IV_DAYS type DLYDY optional
      !IV_MONTHS type DLYMO optional
      !IV_YEARS type DLYYR optional
    returning
      value(RV_CALC_DATE) type DATS .
  class-methods CHECK_DATE
    importing
      !IV_DATE type ANY
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods CREATE_DYNAMIC_TABLE
    importing
      !IO_OBJECT type ANY optional
      !IT_FCAT type LVC_T_FCAT optional
      !IV_SORT_KEY_NAME type ABAP_COMPNAME optional
    returning
      value(RP_DATA) type ref to DATA .
  class-methods DYNAMIC_SQL
    importing
      !IV_SOURCE_TAB type TABNAME
      value(IV_SQL_FIELDS) type STRING
      value(IV_SQL_COND) type STRING optional
      value(IV_SQL_GROUPBY) type STRING optional
    exporting
      !ET_DATA type STANDARD TABLE
      !EP_DATA type ref to DATA
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods EXPORT_WEB_OBJECT
    importing
      !IV_OBJID type ANY
      !IV_FULLPATH type STRING optional
      !IV_DIALOG type CHAR01 default 'X'
      !IV_EXTENSION type STRING default 'XLSX'
      !IV_FILE_FILTER type STRING default 'XLSX'
      !IV_EXECUTE type CHAR01 default 'X'
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods F4_HELP
    importing
      !IV_FNAME type FIELDNAME
      value(IV_DISPLAY) type ABAP_BOOL optional
      value(IT_ENTRY) type ANY TABLE
      value(IT_FIELD_TAB) type DDFIELDS optional
    returning
      value(RV_VALUE) type LVC_VALUE .
  class-methods F4_HELP_USE_CHKTAB
    importing
      !IV_CHKTAB type CHECKTABLE
      !IV_FIELDNAME type FIELDNAME
      !IV_TITLE type AS4TEXT optional
      !IV_DISPLAY type ABAP_BOOL optional
      !IT_MAPPING type VEC_T_DSELC optional
    returning
      value(RV_VALUE) type LVC_VALUE .
  class-methods F4_HELP_USE_DDIC
    importing
      !IV_TABNAME type TABNAME
      !IV_FIELDNAME type FIELDNAME
      !IV_SEARCHHELP type SHLPNAME optional
      !IV_SHLPPARAM type SHLPFIELD optional
      !IV_DYNPPROG type SY-REPID optional
      !IV_DYNPNR type SY-DYNNR optional
      !IV_DYNPROFIELD type DYNFNAM optional
      !IV_DISPLAY type ABAP_BOOL optional
    returning
      value(RV_VALUE) type LVC_VALUE .
  class-methods FILE_OPEN_DIALOG
    importing
      !IV_TITLE type STRING optional
      !IV_DEFAULT_FILENAME type STRING optional
      !IV_DEFAULT_EXTENSION type STRING optional
      !IV_FILE_FILTER type STRING optional
      !IV_INIT_DIRECTORY type STRING optional
      !IV_MULTISELECTION type ABAP_BOOL optional
    exporting
      !ET_FILETABLE type FILETABLE
      !EV_PATH type STRING
      !EV_FILENAME type STRING
    returning
      value(RV_FULLPATH) type STRING .
  class-methods FILE_SAVE_DIALOG
    importing
      !IV_TITLE type STRING optional
      !IV_DEFAULT_FILENAME type STRING optional
      !IV_DEFAULT_EXTENSION type STRING optional
      !IV_FILE_FILTER type STRING optional
      !IV_INIT_DIRECTORY type STRING optional
      !IV_EXCEL_CHK type STRING optional
    exporting
      !EV_PATH type STRING
      !EV_FILENAME type STRING
    returning
      value(RV_FULLPATH) type STRING .
  class-methods GET_MAX_VALUE
    changing
      !CV_VALUE type ANY .
  class-methods GET_MESSAGE_FROM_CLASS
    importing
      !IV_MSGID type SYMSGID
      !IV_MSGNO type SYMSGNO
      !IV_MSG_V1 type SYMSGV optional
      !IV_MSG_V2 type SYMSGV optional
      !IV_MSG_V3 type SYMSGV optional
      !IV_MSG_V4 type SYMSGV optional
    returning
      value(RV_MESSAGE) type STRING .
  class-methods GET_PERIOD_RANGETAB
    importing
      value(IV_FR) type ANY
      value(IV_TO) type ANY optional
    returning
      value(RT_RANGETAB) type RSELOPTION .
  class-methods GET_TIMESTAMP
    importing
      !IV_TIME_CASE type CHAR01 default 'L'
    returning
      value(RS_TIMESTAMP) type ZCCAS0010 .
  class-methods GET_VALUE_SIZE
    importing
      !IV_VALUE type ANY
    returning
      value(RV_SIZE) type I .
  class-methods INSERT_IF_LOG
    importing
      !IS_LOG_HEADER type ZCCAS0047
      !IS_LOG_STR type ANY optional
      !IV_TABNAME type TABNAME optional
      !IT_DATA type TABLE optional .
  class-methods LAST_DAY_OF_MONTHS
    importing
      !IV_DATE type DATS
    returning
      value(RV_LAST_DATE) type DATS .
  class-methods POPUP_SALV_DISPLAY
    importing
      !IV_TITLE type SY-TITLE optional
      !IV_USE_FUNCTION type ABAP_BOOL default 'X'
      value(IT_DATA) type TABLE
      !IT_FCAT type LVC_T_FCAT optional
      !IV_START_COL type I optional
      !IV_END_COL type I optional
      !IV_START_ROW type I optional
      !IV_END_ROW type I optional .
  class-methods POPUP_TO_CONFIRM
    importing
      !IV_TYPE type CHAR1 optional
      value(IV_TITLE) type STRING default 'Confirm Window'
      value(IV_TEXT1) type STRING
      value(IV_TEXT2) type STRING optional
      !IV_TEXT_BUTTON_1 type STRING default 'Yes'
      !IV_TEXT_BUTTON_2 type STRING default 'No'
      !IV_CANCEL_BUTTON type CHAR1 optional
    returning
      value(RV_ANSWER) type CHAR01 .
  class-methods PROCESS_LOCK
    importing
      !IV_MODE type CHAR01 default 'E'
      !IV_TCODE type TCODE default SY-TCODE
      !IV_JOB type CHAR40 optional
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods READ_SCREEN_VALUE
    importing
      !IV_FIELDNAME type DYNFNAM
      !IV_CPROG type SY-CPROG default SY-CPROG
      value(IV_DYNNR) type SY-DYNNR default SY-DYNNR
    returning
      value(RV_FIELDVALUE) type DYNFIELDVALUE .
  class-methods REQUEST_API_TO_EAI
    importing
      !IV_IFID type ZCEIFID
      !IV_USRID type UNAME default SY-UNAME
      !IV_EX_PARM_NAME type FIELDNAME default 'ET_DATA'
      !IV_FNAME type STRING optional
      !IT_DATA type TABLE
    returning
      value(RS_RETURN) type ZCCAS0047 .
  class-methods SET_TRC_ID
    returning
      value(RV_TRC_ID) type CHAR36 .
  class-methods SHOW_PROGRESS_PERCENTAGE
    importing
      !IV_TOTAL_LINES type INT4 optional
      !IV_COUNT type INT4 optional
      !IV_TEXT type TEXT100 optional .
  class-methods SET_PROCESS_LOG
    importing
      !IV_LOG_KEY type ANY optional .
  class-methods GET_SYSTEM_CALLSTACK
    importing
      !IV_MAX_LEVEL type I default 0
    exporting
      !ET_CALLSTACK type SYS_CALLST
    returning
      value(RT_CALLSTACK) type ABAP_CALLSTACK .
  class-methods AUTHORITY_CHECK
    importing
      !IV_ERKRS type ERKRS optional
      !IV_KOKRS type KOKRS optional
      !IV_BUKRS type BUKRS optional
      !IV_ACTVT type NUMC2 default '01'
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods REQUEST_API_TO_EAI_BY_LINE
    importing
      !IV_IFID type ZCEIFID
      !IV_USRID type UNAME default SY-UNAME
      !IV_FNAME type STRING optional
      !IS_DATA type ANY
    returning
      value(RS_RETURN) type ZCCAS0047 .
  class-methods GET_MONTH_OF_PERIOD
    importing
      !IV_FR type DATS
      !IV_TO type DATS
      !IV_STD_DAYS type I default 15
    returning
      value(RV_MONTH) type I .
  class-methods GET_CA_CODE_VALUE
    importing
      !IV_CD_CLASS type ZCECDCLASS
      !IV_CD_CODE type ZCECDCODE optional
      !IV_INCLUDE_DEL type ABAP_BOOL optional
    exporting
      !ET_MASTER type TT_CACD_MASTER
    returning
      value(RS_MASTER) type ZCCACS_0010 .
  class-methods GET_EACC_CODE
    importing
      value(I_BUKRS) type BUKRS optional
    exporting
      value(E_BIZNO) type CHAR13
      value(E_CHANNEL) type CHAR10 .
protected section.
private section.

  class-data AV_PERCENT type INT4 .
ENDCLASS.



CLASS ZCL_CA_UTIL IMPLEMENTATION.


  METHOD authority_check.

    DATA: lv_object TYPE xuobject,
          lv_fname  TYPE fieldname.

    DEFINE _l_check.
      IF &1 IS NOT INITIAL AND sy-subrc IS INITIAL.
        lv_object = &3.
        lv_fname  = &4.
        AUTHORITY-CHECK OBJECT lv_object ID lv_fname  FIELD &1
                                         ID 'ACTVT'   FIELD &2.
      ENDIF.
    END-OF-DEFINITION.

    CLEAR sy-subrc.

*    _l_check iv_erkrs iv_actvt 'ZCA_ERKRS' 'ERKRS'.
*
*    _l_check iv_kokrs iv_actvt 'ZCA_KOKRS' 'KOKRS'.

*    _l_check iv_bukrs iv_actvt 'ZCO_BUKRS' 'BUKRS'.

    rv_subrc = sy-subrc.

    CASE rv_subrc.
      WHEN 12.
        MESSAGE ID      'ZCA01'
                TYPE    'E'
                NUMBER  006
                WITH    lv_object lv_fname. "사용자마스터에 권한오브젝트(&)가 없습니다. 필드: &
      WHEN 4.
        SELECT SINGLE FROM dd04t FIELDS ddtext WHERE rollname   = @lv_fname
                                                 AND ddlanguage = @sy-langu INTO @DATA(lv_text).
        MESSAGE ID      'ZCA01'
                TYPE    'E'
                NUMBER  007
                WITH    lv_text iv_bukrs. "& ( & )에 대한 권한이 없습니다.
    ENDCASE.

  ENDMETHOD.


  METHOD bapi_message_show.

    CHECK it_bapi_return IS NOT INITIAL.

    CALL FUNCTION 'MESSAGES_INITIALIZE'
      EXCEPTIONS
        log_not_active       = 1
        wrong_identification = 2
        OTHERS               = 3.

    LOOP AT it_bapi_return INTO DATA(ls_return).
      IF ls_return-message IS NOT INITIAL AND ls_return-message_v1 IS INITIAL.
        ls_return-message_v1 = ls_return-message.
      ENDIF.

      CALL FUNCTION 'MESSAGE_STORE'
        EXPORTING
          msgty                  = ls_return-type
          arbgb                  = ls_return-id
          txtnr                  = ls_return-number
          msgv1                  = ls_return-message_v1
          msgv2                  = ls_return-message_v2
          msgv3                  = ls_return-message_v3
          msgv4                  = ls_return-message_v4
          zeile                  = sy-tabix
        EXCEPTIONS
          message_type_not_valid = 1
          not_active             = 2
          OTHERS                 = 3.

      CLEAR ls_return.
    ENDLOOP.

    CALL FUNCTION 'MESSAGES_SHOW'
      EXPORTING
        object             = iv_title
*        batch_list_type    = 'B'
        show_linno         = 'X'
        i_use_grid         = iv_use_grid
        i_amodal_window    = iv_amodal_window
      EXCEPTIONS
        inconsistent_range = 1
        no_messages        = 2
        OTHERS             = 3.


  ENDMETHOD.


  METHOD calc_date_in_interval.

    CASE iv_sign.
      WHEN '+' OR '-'.
        CALL FUNCTION 'DATE_CHECK_PLAUSIBILITY'
          EXPORTING
            date                      = iv_ref_date
          EXCEPTIONS
            plausibility_check_failed = 1
            OTHERS                    = 2.
        IF sy-subrc <> 0.
          RETURN.
        ENDIF.

      WHEN OTHERS.
        RETURN.
    ENDCASE.

    CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
      EXPORTING
        date      = iv_ref_date
        days      = iv_days
        months    = iv_months
        signum    = iv_sign
        years     = iv_years
      IMPORTING
        calc_date = rv_calc_date.

  ENDMETHOD.


  METHOD check_date.

    DATA: lv_date  TYPE datum.

* MM or MMM or YYYY.MM or YYYY.MMM or YYYY.MM.DD 타입으로 입력을 받고 날짜값이 맞는지 체크

    CHECK iv_date IS NOT INITIAL.

    TRY.
*--- Numeric Check
        IF iv_date CN '0123456789'.
          rv_subrc = 1. RETURN.
        ENDIF.

        CASE strlen( iv_date ).
          WHEN 2.
            IF iv_date(2) NOT BETWEEN '01' AND '12'.
              rv_subrc = 1.
            ENDIF.
          WHEN 3.
            IF iv_date NOT BETWEEN '001' AND '012'.
              rv_subrc = 1.
            ENDIF.
          WHEN OTHERS.
            lv_date = COND #( LET lv_len = strlen( iv_date )
                              IN
                              WHEN lv_len = 4                                   THEN CONV dats( iv_date && '0101' )
                              WHEN lv_len = 6                                   THEN CONV dats( iv_date && '01' )
                              WHEN lv_len = 7 AND CONV num1( iv_date+4(1) ) = 0 THEN CONV dats( iv_date(4) && iv_date+5(2) && '01' )
                              WHEN lv_len = 8                                   THEN CONV dats( iv_date )
                                                                                ELSE THROW cx_sy_illegal_handler( ) ).
        ENDCASE.

        CHECK lv_date IS NOT INITIAL.

*-- Check Date format
        CALL FUNCTION 'RP_CHECK_DATE'
          EXPORTING
            date         = lv_date
          EXCEPTIONS
            date_invalid = 1
            OTHERS       = 2.
        IF sy-subrc <> 0.
          rv_subrc = sy-subrc.
        ENDIF.

      CATCH cx_root.
        rv_subrc = 9.
    ENDTRY.

  ENDMETHOD.


  METHOD create_dynamic_table.

    DATA: lt_comp     TYPE abap_component_tab,
          lt_pkey     TYPE abap_component_tab,
          lt_key      TYPE abap_component_tab,
          ls_comp     TYPE abap_componentdescr,
          lt_fcat_key TYPE lvc_t_fcat.

    TRY .

*--------------------------------------------------------------------*
        IF io_object IS SUPPLIED.
*--------------------------------------------------------------------*
          CASE cl_abap_datadescr=>get_data_type_kind( io_object ).
            WHEN 'u' OR 'v'.  "flat str or deep str.
              lt_comp = CORRESPONDING #( CAST cl_abap_structdescr( cl_abap_structdescr=>describe_by_data( io_object ) )->get_included_view( ) ).

            WHEN 'h'. "Internal table
              lt_comp = CORRESPONDING #( CAST cl_abap_structdescr( CAST cl_abap_tabledescr( cl_abap_structdescr=>describe_by_data( io_object ) )->get_table_line_type( ) )->get_included_view( ) ).

            WHEN 'l'. "Data ref.
              CASE cl_abap_structdescr=>describe_by_data_ref( io_object )->kind.
                WHEN 'T'.
                  lt_comp = CORRESPONDING #( CAST cl_abap_structdescr( CAST cl_abap_tabledescr( cl_abap_structdescr=>describe_by_data_ref( io_object ) )->get_table_line_type( ) )->get_included_view( ) ).
                WHEN 'S'.
                  lt_comp = CORRESPONDING #( CAST cl_abap_structdescr( cl_abap_structdescr=>describe_by_data_ref( io_object ) )->get_included_view( ) ).
              ENDCASE.

            WHEN OTHERS.
              RETURN.
*            DATA(lt_tab) = cl_abap_typedescr=>describe_by_name( io_object )->get_ddic_object( ).
          ENDCASE.
        ENDIF.
*--------------------------------------------------------------------*
        IF it_fcat IS NOT INITIAL.
*--------------------------------------------------------------------*
          LOOP AT it_fcat INTO DATA(ls_fcat).

            IF ls_fcat-rollname IS NOT INITIAL.
              ls_comp = VALUE #( name = ls_fcat-fieldname
                                 type = CAST cl_abap_elemdescr( cl_abap_typedescr=>describe_by_name( ls_fcat-rollname ) ) ).
            ELSEIF ls_fcat-inttype IS NOT INITIAL.
              ls_comp = VALUE #( name = ls_fcat-fieldname
                                 type = cl_abap_elemdescr=>get_by_kind( p_type_kind = ls_fcat-inttype
                                                                        p_length    = COND #( WHEN ls_fcat-intlen IS INITIAL THEN ls_fcat-outputlen - ls_fcat-decimals
                                                                                                                             ELSE ls_fcat-intlen )
                                                                        p_decimals  = CONV #( ls_fcat-decimals ) ) ).
            ENDIF.

            IF ls_comp IS NOT INITIAL.
              APPEND ls_comp TO lt_pkey.
              IF ls_fcat-key IS NOT INITIAL.
                APPEND ls_comp TO lt_key.
              ENDIF.
            ENDIF.

            CLEAR : ls_comp, ls_fcat.
          ENDLOOP.

          IF lt_comp IS INITIAL.
            lt_comp = lt_pkey.
          ENDIF.

        ENDIF.

        CHECK lt_comp IS NOT INITIAL.
*--------------------------------------------------------------------*

*--------------------------------------------------------------------*
        cl_abap_itab_utilities=>delete_duplicates( EXPORTING im_keyname = 'PRIMARY_KEY'
                                                    CHANGING ch_itab    = lt_comp ).

        IF iv_sort_key_name IS INITIAL.
          DATA(lp_descr) = cl_abap_tabledescr=>create( cl_abap_structdescr=>create( lt_comp ) ).
        ELSE.
          lp_descr = cl_abap_tabledescr=>create_with_keys(
                       p_line_type    = cl_abap_structdescr=>create( lt_comp )
                       p_keys         = VALUE #( ( "Primary key
                                                   components  = VALUE #( FOR comp IN lt_pkey ( VALUE #( name = comp-name ) ) )
                                                   is_primary  = abap_true
                                                   access_kind = cl_abap_tabledescr=>tablekind_std
                                                   key_kind    = cl_abap_tabledescr=>keydefkind_user )
                                                   "secondery key
                                                 ( components  = VALUE #( FOR comp IN lt_key ( VALUE #( name = comp-name ) ) )
                                                   name        = iv_sort_key_name
                                                   access_kind = cl_abap_tabledescr=>tablekind_sorted
                                                   key_kind    = cl_abap_tabledescr=>keydefkind_user )
                                                   ) ).
        ENDIF.

        CREATE DATA rp_data TYPE HANDLE lp_descr.

      CATCH cx_root INTO DATA(lo_root).
        MESSAGE lo_root->get_text( ) TYPE 'S' DISPLAY LIKE 'E'.
        RETURN.
    ENDTRY.

  ENDMETHOD.


  METHOD dynamic_sql.

    DATA : lr_result TYPE REF TO cl_sql_result_set,
           lr_statmt TYPE REF TO cl_sql_statement,
           lr_conect TYPE REF TO cl_sql_connection,
           lr_except TYPE REF TO cx_sql_exception.

    DATA : lt_adbc_field TYPE TABLE OF adbc_name.

    DATA : ls_return TYPE msg_return.

    DATA : lv_cfields TYPE string,
           lv_vfields TYPE string,
           lv_groups  TYPE string VALUE 'GROUP BY',
           lv_calc    TYPE c,
           lv_sql     TYPE string.

    TRY.

*--------------------------------------------------------------------*
* make sql statements
*--------------------------------------------------------------------*
        lv_sql = |SELECT { iv_sql_fields } FROM { iv_source_tab }|.
        IF iv_sql_cond IS NOT INITIAL.
          lv_sql = lv_sql && | WHERE { iv_sql_cond }|.
        ENDIF.
        IF iv_sql_groupby IS NOT INITIAL.
          lv_sql = lv_sql && | GROUP BY { iv_sql_groupby }|.
        ENDIF.

        TRY.
*--------------------------------------------------------------------*
*// EXECUTE SQL QUERY
*--------------------------------------------------------------------*
            IF et_data IS SUPPLIED AND ep_data IS NOT BOUND.
              GET REFERENCE OF et_data INTO ep_data.
            ENDIF.

            "Opens a Connection to a Database
            lr_conect = cl_sql_connection=>get_connection( ).
            lr_statmt = NEW #( con_ref = lr_conect ).

            "execute sql query
            lr_result = lr_statmt->execute_query( lv_sql ).

            "get result column name
            DATA(lt_meta) = lr_result->get_metadata( ).
            IF sy-subrc IS INITIAL.
              lt_adbc_field = VALUE #( FOR wa IN lt_meta ( wa-column_name ) ).
            ENDIF.

            "Create Reference table
            IF ep_data IS NOT BOUND.
              DATA(lr_sref) = lr_result->get_struct_ref( md_tab   = lt_meta
                                                         p_strict = abap_true ).

              DATA(lr_tabledescr) = cl_abap_tabledescr=>create( CAST cl_abap_structdescr( cl_abap_structdescr=>describe_by_data_ref( lr_sref ) ) ).
              CREATE DATA ep_data TYPE HANDLE lr_tabledescr.
            ENDIF.

            "assign result data to output table
            lr_result->set_param_table( itab_ref             = ep_data
                                        corresponding_fields = lt_adbc_field ).

            "Read Next Set of Data Records into the Internal Table
            lr_result->next_package( ).

            lr_result->close( ).

            lr_conect->close( ).

          CATCH : cx_sql_exception INTO lr_except.
            rv_subrc = 4.
            MESSAGE lr_except->get_text( ) TYPE 'E'.
        ENDTRY.

      CATCH cx_root INTO DATA(lo_root).
        rv_subrc = 4.
        MESSAGE lo_root->get_text( ) TYPE 'E'.
    ENDTRY.

  ENDMETHOD.


  METHOD export_web_object.

    DATA: lv_destination TYPE rlgrap-filename,
          lv_filename    TYPE string,
          lv_path        TYPE string,
          lv_fullpath    TYPE string,
          lv_key         TYPE wwwdatatab,
          lv_exten       TYPE string,
          lv_user_action TYPE i.

    CONSTANTS : lc_title TYPE string         VALUE 'Select File',
                lc_mi(2) TYPE c              VALUE 'MI'.

    CHECK iv_objid IS NOT INITIAL.

    TRY .
*--------------------------------------------------------------------*
* Pop-up for select file saving path
*--------------------------------------------------------------------*
        IF iv_dialog = abap_on.

          lv_exten    = iv_extension.
          lv_fullpath = iv_fullpath.

          CALL METHOD cl_gui_frontend_services=>file_save_dialog
            EXPORTING
              window_title         = lc_title
              default_extension    = lv_exten
              default_file_name    = lv_fullpath
              file_filter          = iv_file_filter
              prompt_on_overwrite  = abap_on
            CHANGING
              filename             = lv_filename
              path                 = lv_path
              fullpath             = lv_fullpath
              user_action          = lv_user_action
            EXCEPTIONS
              cntl_error           = 1
              error_no_gui         = 2
              not_supported_by_gui = 3
              OTHERS               = 4.
          IF sy-subrc <> 0.
            MESSAGE e162(alvht).
            EXIT.
          ENDIF.

          IF lv_user_action = cl_gui_frontend_services=>action_cancel .
            MESSAGE s161(alvht). RETURN.
          ENDIF.

        ELSE.
          lv_fullpath = iv_fullpath.
        ENDIF.

*-- check file path
        IF lv_fullpath IS INITIAL.
          rv_subrc = 1. RETURN.
        ENDIF.

*--------------------------------------------------------------------*
* Download Object File
*--------------------------------------------------------------------*
        CONCATENATE lc_mi iv_objid INTO lv_key.
        lv_destination = lv_fullpath.

        DATA(lv_len) = strlen( lv_fullpath ).
        IF lv_len > 128.
          rv_subrc = 2.
          MESSAGE 'File path is too long. Please indicate another short file path.' TYPE 'S' DISPLAY LIKE 'E'.
          RETURN.
        ENDIF.

        CALL FUNCTION 'DOWNLOAD_WEB_OBJECT'
          EXPORTING
            key         = lv_key
            destination = lv_destination
          IMPORTING
            rc          = rv_subrc
          EXCEPTIONS
            OTHERS      = 1.
        IF sy-subrc IS NOT INITIAL.
          rv_subrc = sy-subrc.
          MESSAGE 'file transfer failed' TYPE 'S' DISPLAY LIKE 'E'.
        ENDIF.

*--------------------------------------------------------------------*
* Excute save document
*--------------------------------------------------------------------*
        IF iv_execute = abap_on.
          CALL METHOD cl_gui_frontend_services=>execute
            EXPORTING
              document               = lv_fullpath
            EXCEPTIONS
              cntl_error             = 1
              error_no_gui           = 2
              bad_parameter          = 3
              file_not_found         = 4
              path_not_found         = 5
              file_extension_unknown = 6
              error_execute_failed   = 7
              synchronous_failed     = 8
              not_supported_by_gui   = 9
              OTHERS                 = 10.
          IF sy-subrc IS NOT INITIAL.
            rv_subrc = sy-subrc.
            MESSAGE e162(alvht).
            EXIT.
          ENDIF.
        ENDIF.

      CATCH cx_root.
        rv_subrc  = 5.
    ENDTRY.

  ENDMETHOD.


  METHOD f4_help.

    DATA: lt_return TYPE TABLE OF ddshretval.
    FIELD-SYMBOLS <lt_entry> TYPE TABLE.

    ASSIGN it_entry TO <lt_entry>.

    CHECK <lt_entry> IS ASSIGNED.

    CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
      EXPORTING
        retfield        = iv_fname
        dynpprog        = sy-cprog
        dynpnr          = sy-dynnr
        value_org       = 'S'
        display         = iv_display
      TABLES
        value_tab       = <lt_entry>
        field_tab       = it_field_tab
        return_tab      = lt_return
      EXCEPTIONS
        parameter_error = 1
        no_values_found = 2
        OTHERS          = 3.
    CHECK lt_return IS NOT INITIAL.

    rv_value = lt_return[ 1 ]-fieldval.

  ENDMETHOD.


  METHOD f4_help_use_chktab.

    DATA: lt_return TYPE TABLE OF ddshretval.

    CALL FUNCTION 'F4TOOL_CHECKTABLE_HELP'
      EXPORTING
        checktable       = iv_chktab
        retfield         = iv_fieldname
        window_title     = iv_title
        display          = iv_display
      TABLES
        dynpfld_mapping  = it_mapping
        return_tab       = lt_return
      EXCEPTIONS
        tabl_not_exists  = 1
        field_not_exists = 2
        illegal_call     = 3
        OTHERS           = 4.
    IF sy-subrc IS NOT INITIAL.
      RETURN.
    ENDIF.

    CHECK iv_display IS INITIAL.
    CHECK lt_return IS NOT INITIAL.
    rv_value = lt_return[ 1 ]-fieldval.

  ENDMETHOD.


  METHOD f4_help_use_ddic.

    DATA: lt_return TYPE TABLE OF ddshretval.

    CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
      EXPORTING
        tabname           = iv_tabname
        fieldname         = iv_fieldname
        searchhelp        = iv_searchhelp
        shlpparam         = iv_shlpparam
        dynpprog          = iv_dynpprog
        dynpnr            = iv_dynpnr
        dynprofield       = iv_dynprofield
        display           = iv_display
      TABLES
        return_tab        = lt_return
      EXCEPTIONS
        field_not_found   = 1
        no_help_for_field = 2
        inconsistent_help = 3
        no_values_found   = 4
        OTHERS            = 5.
    IF sy-subrc IS NOT INITIAL.
      RETURN.
    ENDIF.

    CHECK iv_display IS INITIAL.
    CHECK lt_return IS NOT INITIAL.
    rv_value = lt_return[ 1 ]-fieldval.

  ENDMETHOD.


  METHOD file_open_dialog.

    DATA : lv_user_action TYPE i,
           lv_rc          TYPE i.

    cl_gui_frontend_services=>file_open_dialog(
      EXPORTING
        window_title            = iv_title
        default_extension       = iv_default_extension
        default_filename        = iv_default_filename
        file_filter             = iv_file_filter
        initial_directory       = iv_init_directory
        multiselection          = iv_multiselection
      CHANGING
        file_table              = et_filetable
        user_action             = lv_user_action
        rc                      = lv_rc
      EXCEPTIONS
        file_open_dialog_failed = 1
        cntl_error              = 2
        error_no_gui            = 3
        not_supported_by_gui    = 4
        OTHERS                  = 5 ).
    IF sy-subrc IS NOT INITIAL.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      RETURN.
    ENDIF.

    IF lv_user_action = cl_gui_frontend_services=>action_cancel .
      MESSAGE s161(alvht).
      RETURN.
    ENDIF.

    CHECK et_filetable IS NOT INITIAL.

    rv_fullpath  = et_filetable[ 1 ]-filename.

    CALL FUNCTION 'SO_SPLIT_FILE_AND_PATH'
      EXPORTING
        full_name     = rv_fullpath
      IMPORTING
        stripped_name = ev_filename
        file_path     = ev_path
      EXCEPTIONS
        x_error       = 1
        OTHERS        = 2.

  ENDMETHOD.


  METHOD file_save_dialog.

    DATA: lv_user_action TYPE i.

    cl_gui_frontend_services=>file_save_dialog(
      EXPORTING
        window_title              = iv_title
        default_extension         = iv_default_extension
        default_file_name         = iv_default_filename
        file_filter               = iv_file_filter
        initial_directory         = iv_init_directory
      CHANGING
        filename                  = ev_filename
        path                      = ev_path
        fullpath                  = rv_fullpath
        user_action               = lv_user_action   " User Action (C Class Const ACTION_OK, ACTION_OVERWRITE etc)
      EXCEPTIONS
        cntl_error                = 1                " Control error
        error_no_gui              = 2                " No GUI available
        not_supported_by_gui      = 3                " GUI does not support this
        invalid_default_file_name = 4                " Invalid default file name
        OTHERS                    = 5 ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      RETURN.
    ENDIF.

    IF  lv_user_action = cl_gui_frontend_services=>action_cancel .
      MESSAGE s161(alvht).
      RETURN.
    ENDIF.

  ENDMETHOD.


  METHOD get_ca_code_value.

    CHECK iv_cd_class IS NOT INITIAL.

    IF iv_cd_code IS INITIAL.
*      SELECT FROM zcaddl_ca_code_master
*        FIELDS *
*        WHERE cd_class  EQ @iv_cd_class
*          AND lvorm     IN ( @iv_include_del, @space ) INTO CORRESPONDING FIELDS OF TABLE @et_master.
    SELECT
    z1~cd_class     AS Cd_Class,
    z2~cd_code      AS Cd_Code,
    z3~spras        AS Spras,
    z1~cd_descr     AS Cd_Descr,
    z3~cd_text      AS Cd_Text,
    z2~ref1         AS Ref1,
    z2~ref2         AS Ref2,
    z2~ref3         AS Ref3,
    z2~ref4         AS Ref4,
    z2~ref5         AS Ref5,
    z1~convexit     AS Convexit,
    z1~ref_tabnm    AS RefTabnm,
    z1~ref_field    AS RefField,
    z1~code_name    AS CodeName,
    z1~code_text    AS CodeText,
    z1~ref1_text    AS Ref1Text,
    z1~ref2_text    AS Ref2Text,
    z1~ref3_text    AS Ref3Text,
    z1~ref4_text    AS Ref4Text,
    z1~ref5_text    AS Ref5Text,
    z1~ref1_used    AS Ref1Used,
    z1~ref2_used    AS Ref2Used,
    z1~ref3_used    AS Ref3Used,
    z1~ref4_used    AS Ref4Used,
    z1~ref5_used    AS Ref5Used,
    z2~lvorm        AS Lvorm,
    z2~erdat        AS Erdat,
    z2~erzet        AS Erzet,
    z2~ernam        AS Ernam,
    z2~aedat        AS Aedat,
    z2~aezet        AS Aezet,
    z2~aenam        AS Aenam
    FROM zccat0010  AS z1 LEFT OUTER JOIN zccat0011 AS z2
                                           ON  z1~cd_class = z2~cd_class
                                LEFT OUTER JOIN zccat0012 AS z3
                                           ON  z2~cd_class = z3~cd_class
                                           AND z2~cd_code = z3~cd_code
                                           AND z3~spras = @sy-langu
            WHERE z1~cd_class  EQ @iv_cd_class
              AND z2~lvorm     IN ( @iv_include_del, @space )
             INTO CORRESPONDING FIELDS OF TABLE @et_master.
  ELSE.
*    SELECT SINGLE FROM zcaddl_ca_code_master
*      FIELDS *
*      WHERE cd_class  EQ @iv_cd_class
*        AND cd_code   EQ @iv_cd_code
*        AND lvorm     IN ( @iv_include_del, @space ) INTO CORRESPONDING FIELDS OF @rs_master.
*    ENDIF.

    SELECT SINGLE
    z1~cd_class   AS Cd_Class,
    z2~cd_code    AS Cd_Code,
    z3~spras      AS Spras,
    z1~cd_descr   AS Cd_Descr,
    z3~cd_text    AS Cd_Text,
    z2~ref1       AS Ref1,
    z2~ref2       AS Ref2,
    z2~ref3       AS Ref3,
    z2~ref4       AS Ref4,
    z2~ref5       AS Ref5,
    z1~convexit   AS Convexit,
    z1~ref_tabnm  AS RefTabnm,
    z1~ref_field  AS RefField,
    z1~code_name  AS CodeName,
    z1~code_text  AS CodeText,
    z1~ref1_text  AS Ref1Text,
    z1~ref2_text  AS Ref2Text,
    z1~ref3_text  AS Ref3Text,
    z1~ref4_text  AS Ref4Text,
    z1~ref5_text  AS Ref5Text,
    z1~ref1_used  AS Ref1Used,
    z1~ref2_used  AS Ref2Used,
    z1~ref3_used  AS Ref3Used,
    z1~ref4_used  AS Ref4Used,
    z1~ref5_used  AS Ref5Used,
    z2~lvorm      AS Lvorm,
    z2~erdat      AS Erdat,
    z2~erzet      AS Erzet,
    z2~ernam      AS Ernam,
    z2~aedat      AS Aedat,
    z2~aezet      AS Aezet,
    z2~aenam      AS Aenam
    FROM zccat0010 AS z1 LEFT OUTER JOIN zccat0011 AS z2
                                           ON  z1~cd_class = z2~cd_class
                                LEFT OUTER JOIN zccat0012 AS z3
                                           ON  z2~cd_class = z3~cd_class
                                           AND z2~cd_code = z3~cd_code
                                           AND z3~spras = @sy-langu
      WHERE z1~cd_class  EQ @iv_cd_class
        AND z2~cd_code   EQ @iv_cd_code
        AND z2~lvorm     IN ( @iv_include_del, @space )
      INTO CORRESPONDING FIELDS OF @rs_master.

   endif.
  ENDMETHOD.


  method GET_EACC_CODE.

data : lv_bukrs type bukrs.

  if i_bukrs is INITIAL .
    lv_bukrs =  'CTDF'.
  else .
    lv_bukrs = i_bukrs .
  endif.
    "EACC API 호출 매개변수 지정
    SELECT SINGLE stcd2 INTO @e_bizno
      FROM j_1bbranch
     WHERE bukrs = @lv_bukrs.

    CASE lv_bukrs.
      WHEN 'CTDF'.
        e_channel = 'CNT'.

      WHEN OTHERS.
    ENDCASE.




  endmethod.


  METHOD get_max_value.

    CONSTANTS : lc_xmax TYPE x VALUE '99',
                lc_lmax TYPE x VALUE '9C'.

    DATA(lrf_descr) = cl_abap_typedescr=>describe_by_data( cv_value ).

    CHECK lrf_descr->type_kind = cl_abap_typedescr=>typekind_packed.

    TRY .
        ASSIGN cv_value TO FIELD-SYMBOL(<lv_cast>) CASTING TYPE x.

        CLEAR <lv_cast> WITH lc_xmax IN BYTE MODE.

        DATA(lv_len) = ( lrf_descr->length - 1 ).

        <lv_cast>+lv_len(1) = lc_lmax.

      CATCH cx_root.
        RETURN.
    ENDTRY.

  ENDMETHOD.


  METHOD get_message_from_class.

    TRY.
        MESSAGE ID      iv_msgid
                TYPE    'S'
                NUMBER  iv_msgno
                WITH    iv_msg_v1
                        iv_msg_v2
                        iv_msg_v3
                        iv_msg_v4 INTO rv_message.
      CATCH cx_root.
        RETURN.
    ENDTRY.

  ENDMETHOD.


  METHOD get_month_of_period.

    DATA: lv_years_out  TYPE  p0000_af-noyrs,
          lv_months_out TYPE  p0000_af-nomns,
          lv_days_out   TYPE  p0000_af-nodys.

    TRY.
        CALL FUNCTION 'HR_CALC_YEAR_MONTH_DAY'
          EXPORTING
            begda      = iv_fr
            endda      = iv_to
          IMPORTING
            years_out  = lv_years_out
            months_out = lv_months_out
            days_out   = lv_days_out
          EXCEPTIONS
            OTHERS     = 4.

        rv_month = ( lv_years_out * 12 ) + lv_months_out + COND #( WHEN lv_days_out > iv_std_days THEN 1 ELSE 0 ).

      CATCH cx_root.

    ENDTRY.

  ENDMETHOD.


  METHOD get_period_rangetab.


    DATA: lv_day2  TYPE n LENGTH 2,
          lv_mon2  TYPE n LENGTH 2,
          lv_mon3  TYPE n LENGTH 3,
          lv_year4 TYPE n LENGTH 4.

    FIELD-SYMBOLS : <lv_date> TYPE any,
                    <lv_year> TYPE any,
                    <lv_mont> TYPE any,
                    <lv_day>  TYPE any.

    CHECK iv_fr IS NOT INITIAL.

    IF iv_to IS INITIAL.
      iv_to = iv_fr.
    ENDIF.

*-- check valid date format
    IF zcl_ca_util=>check_date( iv_fr ) IS NOT INITIAL.
      RETURN.
    ENDIF.

    IF zcl_ca_util=>check_date( iv_to ) IS NOT INITIAL.
      RETURN.
    ENDIF.

    IF iv_to IS NOT INITIAL AND iv_fr > iv_to.
      EXIT.
    ENDIF.

*-- assign date type
    DATA(lv_len) = strlen( iv_fr ).
    CASE lv_len.
      WHEN 6. "YYYYMM
        ASSIGN iv_fr    TO <lv_date>.
        ASSIGN lv_mon2  TO <lv_mont>.
        ASSIGN lv_year4 TO <lv_year>.
      WHEN 7. "YYYYMMM
        ASSIGN iv_fr    TO <lv_date>.
        ASSIGN lv_mon3  TO <lv_mont>.
        ASSIGN lv_year4 TO <lv_year>.
      WHEN 8. "YYYYMMDD
        ASSIGN iv_fr    TO <lv_date>.
        ASSIGN lv_mon2  TO <lv_mont>.
        ASSIGN lv_year4 TO <lv_year>.
        ASSIGN lv_day2  TO <lv_day>.
      WHEN OTHERS.
        RETURN.
    ENDCASE.

    CHECK <lv_date> IS ASSIGNED AND <lv_mont> IS ASSIGNED AND <lv_year> IS ASSIGNED.

    "start period
    CASE lv_len.
      WHEN 6.
        <lv_mont> = iv_fr+4(2).
      WHEN 7.
        <lv_mont> = iv_fr+4(3).
      WHEN 8.
        <lv_mont> = iv_fr+4(2).
        <lv_day>  = iv_fr+6(2).
    ENDCASE.

*-- make range table
    WHILE <lv_date> <= iv_to.
      rt_rangetab = VALUE #( BASE rt_rangetab ( sign    = 'I'
                                                option  = COND #( WHEN <lv_day> IS ASSIGNED THEN 'BT' ELSE 'EQ' )
                                                low     = <lv_date>
                                                high    = COND #( WHEN <lv_day> IS ASSIGNED THEN last_day_of_months( CONV #( <lv_date> ) )
                                                                                            ELSE space ) ) ).
      IF <lv_year> = 9999 AND <lv_mont> = 12.
        EXIT.
      ENDIF.

      IF <lv_mont> EQ 12.
        <lv_year> = <lv_date>(4) + 1.
        <lv_mont> = 1.
      ELSE.
        <lv_year> = <lv_date>(4).
        <lv_mont> = <lv_mont> + 1.
      ENDIF.

      IF <lv_day> IS ASSIGNED.
        <lv_date> = <lv_year> && <lv_mont> && '01'.
      ELSE.
        <lv_date> = <lv_year> && <lv_mont>.
      ENDIF.

    ENDWHILE.

  ENDMETHOD.


  METHOD get_system_callstack.

    CALL FUNCTION 'SYSTEM_CALLSTACK'
      EXPORTING
        max_level    = iv_max_level
      IMPORTING
        callstack    = rt_callstack
        et_callstack = et_callstack.

  ENDMETHOD.


  METHOD get_timestamp.
    CASE iv_time_case.
      WHEN 'S'.
        rs_timestamp = VALUE #( erdat = sy-datum
                                erzet = sy-uzeit
                                ernam = sy-uname
                                aedat = sy-datum
                                aezet = sy-uzeit
                                aenam = sy-uname ).
      WHEN 'L'.
        rs_timestamp = VALUE #( erdat = sy-datlo
                                erzet = sy-timlo
                                ernam = sy-uname
                                aedat = sy-datlo
                                aezet = sy-timlo
                                aenam = sy-uname ).
    ENDCASE.

  ENDMETHOD.


  METHOD get_value_size.
    TRY .
        DATA(lv_xstr) = cl_abap_conv_codepage=>create_out( )->convert( iv_value ). "CONVERT OUT ENCODING UTF-8
        rv_size = xstrlen( lv_xstr ).
      CATCH cx_root.
        RETURN.
    ENDTRY.
  ENDMETHOD.


  METHOD insert_if_log.

    DATA: lt_fcat      TYPE lvc_t_fcat,
          ls_timestamp TYPE zccas0010.
    FIELD-SYMBOLS <lt_data> TYPE table.

    IF iv_tabname IS INITIAL.
      SELECT SINGLE FROM zCcat0020
        FIELDS table_head
        WHERE ifid      = @is_log_header-ifid
          AND table_log = @space
          AND active    = @abap_on INTO @DATA(lv_tabname).
*      lv_tabname = CONV tabname( get_ca_code_value( iv_cd_class = 'CA0002'
*                                                          iv_cd_code  = CONV #( is_log_header-ifid ) )-ref1 ).
    ELSE.
      lv_tabname = iv_tabname.
    ENDIF.

    SELECT SINGLE FROM dd02l
      FIELDS @abap_true AS valid WHERE tabname = @lv_tabname INTO @DATA(lv_valid).
    IF lv_valid IS INITIAL.
      RETURN.
    ENDIF.

    CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
      EXPORTING
        i_structure_name       = lv_tabname
      CHANGING
        ct_fieldcat            = lt_fcat
      EXCEPTIONS
        inconsistent_interface = 1
        program_error          = 2
        OTHERS                 = 3.
    cl_alv_table_create=>create_dynamic_table( EXPORTING
                                                 it_fieldcatalog           = lt_fcat
                                               IMPORTING
                                                 ep_table                  = DATA(lp_data)
                                               EXCEPTIONS
                                                 generate_subpool_dir_full = 1
                                                 OTHERS                    = 2 ).
    ASSIGN lp_data->* TO <lt_data>.
    CHECK <lt_data> IS ASSIGNED.

    <lt_data>    = CORRESPONDING #( it_data ).
    ls_timestamp = get_timestamp( ).

    IF <lt_data> IS INITIAL.
      INSERT INITIAL LINE INTO TABLE <lt_data> ASSIGNING FIELD-SYMBOL(<ls_data>).
      IF is_log_str IS SUPPLIED AND is_log_str IS NOT INITIAL.
        MOVE-CORRESPONDING is_log_str TO <ls_data>.
      ENDIF.
      MOVE-CORRESPONDING is_log_header  TO <ls_data>.
      MOVE-CORRESPONDING ls_timestamp   TO <ls_data>.
    ELSE.
      LOOP AT <lt_data> ASSIGNING <ls_data>.
        MOVE-CORRESPONDING is_log_header TO <ls_data>.
        MOVE-CORRESPONDING ls_timestamp  TO <ls_data>.
        IF is_log_str IS SUPPLIED AND is_log_str IS NOT INITIAL.
          MOVE-CORRESPONDING is_log_str TO <ls_data>.
        ENDIF.
      ENDLOOP.
    ENDIF.

    TRY.
        INSERT (lv_tabname) FROM TABLE <lt_data> ACCEPTING DUPLICATE KEYS.
      CATCH cx_root.
        RETURN.
    ENDTRY.

  ENDMETHOD.


  METHOD last_day_of_months.

    CHECK check_date( iv_date ) IS INITIAL.

    CALL FUNCTION 'RP_LAST_DAY_OF_MONTHS'
      EXPORTING
        day_in            = iv_date
      IMPORTING
        last_day_of_month = rv_last_date
      EXCEPTIONS
        day_in_no_date    = 1
        OTHERS            = 2.

  ENDMETHOD.


  METHOD popup_salv_display.

    DATA: lr_table  TYPE REF TO cl_salv_table,
          lo_layout TYPE REF TO cl_salv_layout,
          lr_cols   TYPE REF TO cl_salv_columns_table,
          lr_col    TYPE REF TO cl_salv_column_table,
          lr_aggr   TYPE REF TO cl_salv_aggregations,
          lr_func   TYPE REF TO cl_salv_functions_list.

    DATA: lo_salv_events TYPE REF TO cl_salv_events_table.

    TRY.
        sy-title = iv_title.  "Screen title

        cl_salv_table=>factory( IMPORTING r_salv_table = lr_table
                                CHANGING  t_table      = it_data ).

        lo_layout = lr_table->get_layout( ).
        lo_layout->set_default( abap_true ).

        IF iv_use_function = 'X'.
          lr_func = lr_table->get_functions( ).
*          lr_func->set_default( abap_true ).
*          lr_func->set_export_spreadsheet( abap_true ).
          lr_func->set_all( abap_true ).
        ENDIF.

        lr_cols = lr_table->get_columns( ).
        lr_aggr = lr_table->get_aggregations( ).

        LOOP AT it_fcat INTO DATA(ls_fcat).

          lr_col ?= lr_cols->get_column( ls_fcat-fieldname ).

*-- Set column header text
          IF ls_fcat-coltext IS NOT INITIAL.
            lr_col->set_long_text( ls_fcat-coltext ).
          ELSE.
            lr_col->set_long_text( ls_fcat-scrtext_l ).
          ENDIF.

*-- Set checkbox type
          IF ls_fcat-checkbox IS NOT INITIAL.
            lr_col->set_cell_type( 1 ).
          ENDIF.

*-- Set Reference DDIc info
          IF ls_fcat-ref_table IS NOT INITIAL AND ls_fcat-ref_field IS NOT INITIAL.
            lr_col->set_ddic_reference( value = VALUE #( field = ls_fcat-ref_field
                                                         table = ls_fcat-ref_table ) ).
          ENDIF.

*-- Set column info
          lr_col->set_medium_text( ls_fcat-scrtext_m ).
          lr_col->set_short_text( ls_fcat-scrtext_s ).
          lr_col->set_output_length( ls_fcat-outputlen ).

*-- Set Curr/Qty type ref.fieldname
          lr_col->set_currency_column( ls_fcat-cfieldname ).
          lr_col->set_quantity_column( ls_fcat-qfieldname ).

*-- Set technical field
          lr_col->set_technical( ls_fcat-tech ).

*-- Set column position
          lr_cols->set_column_position( columnname = ls_fcat-fieldname
                                        position   = ls_fcat-col_pos ).

*-- Set column alignment
          CASE ls_fcat-just.
            WHEN 'L'.
              lr_col->set_alignment( 1 ).
            WHEN 'R'.
              lr_col->set_alignment( 2 ).
            WHEN 'C'.
              lr_col->set_alignment( 3 ).
          ENDCASE.

*-- Set column optimize
          lr_cols->set_optimize( abap_true ).

*-- Set column aggregate
          IF ls_fcat-do_sum = 'X'.
            lr_aggr->add_aggregation( ls_fcat-fieldname ).
          ENDIF.

          CLEAR ls_fcat.
        ENDLOOP.

        lo_salv_events = lr_table->get_event( ).

*        CREATE OBJECT lo_events.
*
*        SET HANDLER evt_on_double_click FOR lo_salv_events.

        lr_table->set_screen_popup(  start_column = iv_start_col
                                     end_column   = iv_end_col
                                     start_line   = iv_start_row
                                     end_line     = iv_end_row ).
        lr_table->display( ).

      CATCH : cx_root INTO DATA(lo_root).
        RETURN.
    ENDTRY.

  ENDMETHOD.


  METHOD popup_to_confirm.

    DATA: lv_ans TYPE c.

    CONCATENATE iv_text1 iv_text2 INTO DATA(lv_msg) SEPARATED BY space.

    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        titlebar              = iv_title
        text_question         = lv_msg
        text_button_1         = iv_text_button_1
        icon_button_1         = 'ICON_OKAY'
        text_button_2         = iv_text_button_2
        icon_button_2         = 'ICON_INCOMPLETE'
        default_button        = '2'
        display_cancel_button = iv_cancel_button
        popup_type            = 'ICON_MESSAGE_QUESTION'
      IMPORTING
        answer                = rv_answer  "Return values: '1', '2', 'A'
      EXCEPTIONS
        text_not_found        = 1
        OTHERS                = 2.

  ENDMETHOD.


  METHOD process_lock.

    DATA: lv_lock_name TYPE trdir-name,
          ls_usr03     TYPE usr03.

    IF iv_tcode IS INITIAL OR iv_tcode(1) <> 'Z'.
      lv_lock_name = sy-mandt && sy-cprog && iv_job.
    ELSE.
      lv_lock_name = sy-mandt && iv_tcode && iv_job.
    ENDIF.

    CASE iv_mode.
      WHEN 'E'.
        CALL FUNCTION 'ENQUEUE_E_TRDIR'
          EXPORTING
            name           = lv_lock_name
          EXCEPTIONS
            foreign_lock   = 1
            system_failure = 2
            OTHERS         = 3.

      WHEN 'D'.
        CALL FUNCTION 'DEQUEUE_E_TRDIR'
          EXPORTING
            name   = lv_lock_name
          EXCEPTIONS
            OTHERS = 1.
    ENDCASE.

    CHECK sy-subrc IS NOT INITIAL.

    rv_subrc = sy-subrc.

    CALL FUNCTION 'SUSR_USER_ADDRESS_READ'
      EXPORTING
        user_name              = CONV xubname( sy-msgv1 )
      IMPORTING
        user_usr03             = ls_usr03
      EXCEPTIONS
        user_address_not_found = 1
        OTHERS                 = 2.

    CALL FUNCTION 'POPUP_DISPLAY_MESSAGE'
      EXPORTING
        titel = 'Program Lock'
        msgid = '00'
        msgty = 'W'
        msgno = '001'
        msgv1 = CONV symsgv( |( { ls_usr03-name1 }{ ls_usr03-name2 } )| )
        msgv2 = CONV symsgv( |님이 해당 프로그램을 사용중으로| )
        msgv3 = CONV symsgv( | 프로그램이 잠금 상태입니다.| )
        msgv4 = ''.





*    DATA : lv_org_time TYPE syuzeit,
*           lv_prs_time TYPE syuzeit,
*           lv_time     TYPE i.
*
*    DATA : lv_lock_str TYPE char255.
*
*    DATA : lv_slock_obj TYPE zscn00005-object,
*           lv_rlock_obj TYPE zscn00005-object.
*
*    DATA : lv_tcode   TYPE sytcode.
*
*    DATA : lt_enq       TYPE TABLE OF seqg3,
*           ls_enq       TYPE seqg3,
*           lv_wait      TYPE i,
*           lv_msg(70),
*           lv_obj_flag  TYPE char01,
*           lv_crt_flag  TYPE char01,
*           lv_exit_flag TYPE char01.
*
**-----------------------
** Set Lock Name..
**-----------------------
*    "Set T-Code
*    IF iv_tcode IS INITIAL.
*      lv_tcode = sy-cprog.
*    ELSE.
*      lv_tcode = iv_tcode.
*    ENDIF.
*
*    CONCATENATE lv_tcode iv_jobtype INTO lv_slock_obj.
*
*    lv_wait = iv_wait_time.
*
**-----------------------------
*    "Dequeue Lock
**-----------------------------
*    CASE iv_queue.
*      WHEN 'D'.
*        CALL FUNCTION 'DEQUEUE_EZLCN_QUEUE'
*          EXPORTING
*            mode_zscn00005 = 'E'
*            object         = lv_slock_obj
*          EXCEPTIONS
*            OTHERS         = 1.
*
*        rv_subrc = sy-subrc.
*
*        IF sy-subrc NE 0.
*          CONCATENATE '(Lock Object ID : ' lv_slock_obj ') is failed' INTO lv_msg
*          SEPARATED BY space.
*        ENDIF.
*        MESSAGE s000(zcn00) WITH lv_msg DISPLAY LIKE 'E'.
*        RETURN.
*    ENDCASE.
*
**-----------------------------
*    "Start Lock Process
**-----------------------------
*
*    GET TIME FIELD lv_org_time.
*
*    DO.
*      CLEAR : lt_enq, lv_obj_flag.
*      CLEAR : lv_obj_flag, lv_msg, rv_subrc.
*
*      CALL FUNCTION 'ENQUEUE_READ'
*        EXPORTING
*          gname                 = 'ZSCN00005'
*          garg                  = space
*          guname                = space
*        TABLES
*          enq                   = lt_enq[]
*        EXCEPTIONS
*          communication_failure = 1
*          system_failure        = 2
*          OTHERS                = 3.
*
*      IF lv_obj_flag IS INITIAL.
*        EXIT.
*      ENDIF.
*
*      IF lv_wait > 0.
*        CLEAR lv_prs_time.
*        GET TIME FIELD lv_prs_time.
*        lv_time = lv_prs_time - lv_org_time.
*        IF lv_time > lv_wait.
*          CONCATENATE lv_lock_str TEXT-m02 INTO lv_lock_str.
*          lv_msg = lv_lock_str.
*          rv_subrc = 4.
*          MESSAGE s000(zcn00) WITH lv_msg DISPLAY LIKE 'E'.
*          RETURN.
*        ENDIF.
*        WAIT UP TO 5 SECONDS.
*      ELSE.
*        RETURN.
*      ENDIF.
*    ENDDO.
*
*    lv_wait = lv_wait - lv_time.
*
**------------------------------
** Create Lock Object
**------------------------------
*    GET TIME FIELD lv_org_time.
*
*    DO.
*      CLEAR : lt_enq, lv_obj_flag.
*      CALL FUNCTION 'ENQUEUE_READ'
*        EXPORTING
*          gname                 = 'ZSCN00005'
*          garg                  = space
*          guname                = space
*        TABLES
*          enq                   = lt_enq[]
*        EXCEPTIONS
*          communication_failure = 1
*          system_failure        = 2
*          OTHERS                = 3.
*
*      LOOP AT lt_enq INTO ls_enq.
*
*        IF  ls_enq-garg  CP lv_slock_obj
*         OR lv_slock_obj CP ls_enq-garg.
*          lv_obj_flag = 'X'.
*          EXIT.
*        ENDIF.
*
*      ENDLOOP.
*
*      IF lv_obj_flag IS INITIAL.
*        IF lv_crt_flag IS INITIAL.
*          CALL FUNCTION 'ENQUEUE_EZLCN_QUEUE'
*            EXPORTING
*              mode_zscn00005 = 'E'
*              object         = lv_slock_obj
*              _scope         = iv_scope
*              _collect       = iv_collect
*            EXCEPTIONS
*              foreign_lock   = 1
*              system_failure = 2
*              OTHERS         = 3.
*
*          IF sy-subrc = 0.
*            lv_exit_flag = 'X'.
*            CLEAR:lv_msg, rv_subrc.
*          ELSE.
*            CALL FUNCTION 'MESSAGE_TEXT_BUILD'
*              EXPORTING
*                msgid               = sy-msgid
*                msgnr               = sy-msgno
*                msgv1               = sy-msgv1
*                msgv2               = sy-msgv2
*                msgv3               = sy-msgv3
*                msgv4               = sy-msgv4
*              IMPORTING
*                message_text_output = lv_lock_str
*              EXCEPTIONS
*                OTHERS              = 1.
*
*            lv_msg = lv_lock_str.
*            rv_subrc = 4.
*            CLEAR lv_exit_flag.
*          ENDIF.
*        ELSE.
*          lv_exit_flag = 'X'.
*        ENDIF.
*      ENDIF.
*
*      IF lv_exit_flag EQ 'X'.
*        EXIT.
*      ENDIF.
*
*      IF lv_wait > 0.
*        CLEAR lv_prs_time.
*        GET TIME FIELD lv_prs_time.
*        lv_time = lv_prs_time - lv_org_time.
*        IF lv_time > lv_wait.
*          CONCATENATE lv_lock_str TEXT-m03  INTO lv_lock_str.
*          lv_msg = lv_lock_str.
*          rv_subrc = 4.
*          MESSAGE s000(zcn00) WITH lv_msg DISPLAY LIKE 'E'.
*          RETURN.
*        ENDIF.
*        WAIT UP TO 5 SECONDS.
*      ELSE.
*        lv_msg = lv_lock_str.
*        rv_subrc = 4.
*      ENDIF.
*    ENDDO.
*
*    CHECK rv_subrc <> 0.
*    MESSAGE s000(zcn00) WITH lv_msg DISPLAY LIKE 'E'.

  ENDMETHOD.


METHOD read_screen_value.

  DATA lt_dynp TYPE TABLE OF dynpread.

  CHECK iv_fieldname IS NOT INITIAL.

  lt_dynp = VALUE #( ( fieldname = iv_fieldname ) ).

* Read Screen Field Value
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = iv_cprog
      dynumb               = iv_dynnr
    TABLES
      dynpfields           = lt_dynp
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.

  CHECK lt_dynp IS NOT INITIAL.

  rv_fieldvalue = lt_dynp[ 1 ]-fieldvalue.


ENDMETHOD.


  METHOD request_api_to_eai.

    CONSTANTS : lc_json_type TYPE string VALUE 'application/json',
                lc_utf_type  TYPE string VALUE 'application/json;charset=UTF-8',
                lc_mimetype  TYPE string VALUE 'application/octet-stream'.

*    CONSTANTS : lc_success TYPE string VALUE 'https://api.bsg.support/gpro', "'https://api.bsg.support/test_connection_success',
*                lc_failure TYPE string VALUE 'https://api.bsg.support/test_return_failure'.

    TYPES: BEGIN OF ts_function,
             userid   TYPE string,
             usertext TYPE string,
             sysid    TYPE string,
             type     TYPE string,
             name     TYPE string,
           END OF ts_function.

    TYPES: BEGIN OF ts_body,
             interfaceid TYPE zceifid,
             function    TYPE ts_function,
           END OF ts_body.

    DATA: lt_comp TYPE abap_component_tab,
          lp_data TYPE REF TO data.

    FIELD-SYMBOLS <ls_top> TYPE any.
    FIELD-SYMBOLS <lt_data> TYPE table.

*--------------------------------------------------------------------*
* Get Target system URL
*--------------------------------------------------------------------*
    SELECT SINGLE FROM ZCCAT0020
      FIELDS TO_SYS
      WHERE ifid      = @iv_ifid
        AND active    = @abap_on INTO @DATA(lv_ifsys).

    DATA(lv_url) = get_ca_code_value( iv_cd_class    = 'CA0001'
                                      iv_cd_code     = CONV #( lv_ifsys ) )-ref5.


    IF lv_url IS INITIAL.
      rs_return-e_status  = 'E'.
      rs_return-e_message = '공통코드 시스템 URL 미등록'.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* JSON 파싱시 배열명을 명시 하기 위해 Deep structure 구조로 변환하여 데이터 생성
*--------------------------------------------------------------------*

    TRY.
        APPEND VALUE #( name = iv_ex_parm_name  "EXPORTING PARMETER가 배열명으로 명시됨
                        type = CAST cl_abap_tabledescr( cl_abap_structdescr=>describe_by_data( it_data ) ) ) TO lt_comp.
        DATA(lp_descr) = cl_abap_structdescr=>create( lt_comp ).
        CREATE DATA lp_data TYPE HANDLE lp_descr.

        ASSIGN : lp_data->* TO <ls_top>.

        IF <ls_top> IS ASSIGNED.
          ASSIGN COMPONENT iv_ex_parm_name OF STRUCTURE <ls_top> TO <lt_data>.
        ENDIF.

        CHECK <lt_data> IS ASSIGNED.
        <lt_data> = it_data.

*--------------------------------------------------------------------*
* 전송되는 BODY 구조의 값 설정
*--------------------------------------------------------------------*
        SELECT SINGLE FROM v_usr_name
          FIELDS name_text
          WHERE bname = @iv_usrid INTO @DATA(lv_usertext).

*// Interfaceid, Function 값
        DATA(lv_function) = VALUE ts_body( interfaceid       = iv_ifid
                                           function-userid   = iv_usrid
                                           function-usertext = lv_usertext
                                           function-sysid    = 'SAP'
                                           function-type     = 'API'
                                           function-name     = iv_fname ).

*// Data 값 (Json 형태로 변환)
        DATA(lv_body_key) = /ui2/cl_json=>serialize( lv_function ).
        DATA(lv_body_con) = /ui2/cl_json=>serialize( EXPORTING data = <ls_top>
                                                               name = 'Data' ) .


*// Interfaceid, Function 변환값과  Data 변환값을 취합하여 BODY값 생성
        DATA(lv_body)     = replace( val  = lv_body_key
                                     sub  = '}}'
                                     with = '},' ) && lv_body_con && '}'.

*// Json 변수명 대소문자 변환
        lv_body = replace( val = lv_body  sub = 'INTERFACEID'  with = 'InterfaceId' ).
        lv_body = replace( val = lv_body  sub = 'FUNCTION'     with = 'Function' ).
        lv_body = replace( val = lv_body  sub = 'USERID'       with = 'UserId' ).
        lv_body = replace( val = lv_body  sub = 'USERTEXT'     with = 'UserText' ).
        lv_body = replace( val = lv_body  sub = 'SYSID'        with = 'SysId' ).
        lv_body = replace( val = lv_body  sub = 'TYPE'         with = 'Type' ).
        lv_body = replace( val = lv_body  sub = 'NAME'         with = 'Name' ).

      CATCH cx_root INTO DATA(lo_root).
        rs_return = VALUE #( e_status   = 'E'
                             e_message  = lo_root->get_text( ) ).
        RETURN.
    ENDTRY.

    CHECK lv_body IS NOT INITIAL.
*--------------------------------------------------------------------*
* Create Client
*--------------------------------------------------------------------*

*    DATA LV_URL TYPE  STRING .
    cl_http_client=>create_by_url( EXPORTING  url                =  CONV #( lv_url )
                                   IMPORTING  client             = DATA(lrf_http_client)
                                   EXCEPTIONS argument_not_found = 1
                                              plugin_not_active  = 2
                                              internal_error     = 3
                                              OTHERS             = 4 ).

*--------------------------------------------------------------------*
* Set Header
*--------------------------------------------------------------------*
    " Set http method POST.
    lrf_http_client->request->set_method( if_http_request=>co_request_method_post ).

    " Set protocol version.
    lrf_http_client->request->set_version( if_http_request=>co_protocol_version_1_1 ).

    lrf_http_client->request->set_content_type( content_type = lc_json_type ).

    "Set accept
    lrf_http_client->request->set_header_field( name  = if_http_header_fields=>accept
                                                value = lc_json_type ).

    "Set header parameter
    lrf_http_client->request->set_header_field( name  = 'Content-Type'
                                                value = lc_utf_type ).

    lrf_http_client->request->set_header_field( name  = 'bsg-support-user-id'
                                                value = 'ifuser' ).

    lrf_http_client->request->set_header_field( name  = 'bsg-support-stage'
                                                value = 'qas' ). "to_lower( sy-sysid ) ).

    lrf_http_client->request->set_header_field( name  = 'bsg-support-api-key'
                                                value = 'pdvxttcj0x' ). "'17348sl6vk' ).

    lrf_http_client->request->set_header_field( name  = 'x-api-key'
                                                value = 'mt9kiqdr32@if65bzncux' )."'f4vo1jmh31@if65bzncux' ).

    "Set Body parameter
    lrf_http_client->request->set_cdata( lv_body ).


*--------------------------------------------------------------------*
* API Request Send and Receive data
*--------------------------------------------------------------------*
    lrf_http_client->send( EXPORTING  timeout                    = 200
                           EXCEPTIONS http_communication_failure = 1
                                      http_invalid_state         = 2
                                      http_processing_failed     = 3
                                      OTHERS                     = 4 ).
    IF sy-subrc IS NOT INITIAL.
      RETURN.
    ENDIF.

    lrf_http_client->receive( EXCEPTIONS http_communication_failure = 1   " Communication Error
                                         http_invalid_state         = 2   " Invalid state
                                         http_processing_failed     = 3   " Error when processing method
                                         OTHERS                     = 4 ).
    IF sy-subrc IS NOT INITIAL.
      RETURN.
    ENDIF.

    lrf_http_client->response->get_status( IMPORTING code   = DATA(lv_code)
                                                     reason = DATA(lv_reason) ).
    DATA(lv_response) = lrf_http_client->response->get_cdata( ).
    IF lv_response IS NOT INITIAL.
      /ui2/cl_json=>deserialize( EXPORTING
                                   json        = lv_response
                                   pretty_name = /ui2/cl_json=>pretty_mode-none
                                 CHANGING
                                   data        = rs_return ). "협약된 구조형태로 리턴
    ENDIF.

    IF rs_return-e_status IS INITIAL.
      rs_return-e_status = 'E'. "정상적인 구조형태가 아닌경우 에러 처리
    ENDIF.

    rs_return-json_code = lv_body.
    lrf_http_client->close( EXCEPTIONS http_invalid_state = 1
                                       OTHERS             = 2 ).





*    cl_http_utility=>set_request_uri( request = lrf_http_client->request uri = 'userid' ).
*--------------------------------------------------------------------*
* Set body
*--------------------------------------------------------------------*
*    lrf_http_client->request->set_form_field( name  = 'InterfaceId'
*                                              value = '인터페이스아이디' ).
*
*    lrf_http_client->request->set_form_field( name  = 'Function'
*                                              value = '데이터??' ).

*    DATA(lrf_rest_http) = NEW cl_rest_http_client( io_http_client = lrf_http_client ).
*    DATA(lrf_request_rest) = lrf_rest_http->if_rest_client~create_request_entity( ).
*    lrf_request_rest->set_content_type( lc_json_type ).
*    lrf_request_rest->set_string_data( '데이터' ).



*    " Set content type.
*    lrf_http_client->request->set_content_type( content_type = 'multipart/form-data'  ).
**>> loop source
*    "Set Parameter name
*    lrf_entity = lrf_http_client->request->add_multipart( ).
*    lrf_entity->set_header_field( name  = if_http_header_fields=>content_disposition
*                                  value = 'form-data; name="XXXX"' ).
*    lrf_entity->set_cdata( ' ' ). "parameter value
**<< loop source
*

*LO_CLIENT->REQUEST->SET_CDATA( LV_SEND_XML ).
*LO_CLIENT->REQUEST->SET_CONTENT_TYPE( 'application/json' ).
*LO_CLIENT->REQUEST->SET_METHOD( 'POST' ).

  ENDMETHOD.


  METHOD request_api_to_eai_by_line.

    CONSTANTS : lc_json_type TYPE string VALUE 'application/json',
                lc_utf_type  TYPE string VALUE 'application/json;charset=UTF-8',
                lc_mimetype  TYPE string VALUE 'application/octet-stream'.

*    CONSTANTS : lc_success TYPE string VALUE 'https://api.bsg.support/gpro', "'https://api.bsg.support/test_connection_success',
*                lc_failure TYPE string VALUE 'https://api.bsg.support/test_return_failure'.

    TYPES: BEGIN OF ts_function,
             userid   TYPE string,
             usertext TYPE string,
             sysid    TYPE string,
             type     TYPE string,
             name     TYPE string,
           END OF ts_function.

    TYPES: BEGIN OF ts_body,
             interfaceid TYPE zCeifid,
             function    TYPE ts_function,
           END OF ts_body.


*--------------------------------------------------------------------*
* Get Target system URL
*--------------------------------------------------------------------*
    SELECT SINGLE FROM zccat0020
      FIELDS TO_SYS
      WHERE ifid      = @iv_ifid
        AND active    = @abap_on INTO @DATA(lv_ifsys).
*
*    DATA(lv_url) = get_ca_code_value( iv_cd_class    = 'CA0001'
*                                      iv_cd_code     = CONV #( lv_ifsys ) )-ref5.


    DATA LV_URL TYPE  STRING .
    IF lv_url IS INITIAL.
      rs_return-e_status  = 'E'.
      rs_return-e_message = '공통코드 시스템 URL 미등록'.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* 전송되는 BODY 구조의 값 설정
*--------------------------------------------------------------------*
    SELECT SINGLE FROM v_usr_name
      FIELDS name_text
      WHERE bname = @iv_usrid INTO @DATA(lv_usertext).

    TRY.

*// Interfaceid, Function 값
        DATA(lv_function) = VALUE ts_body( interfaceid       = iv_ifid
                                           function-userid   = iv_usrid
                                           function-usertext = lv_usertext
                                           function-sysid    = 'SAP'
                                           function-type     = 'API'
                                           function-name     = iv_fname ).

*// Data 값 (Json 형태로 변환)
        DATA(lv_body_key) = /ui2/cl_json=>serialize( lv_function ).
        DATA(lv_body_con) = /ui2/cl_json=>serialize( EXPORTING data = is_data
                                                               name = 'Data' ) .

*// Interfaceid, Function 변환값과  Data 변환값을 취합하여 BODY값 생성
        DATA(lv_body)     = replace( val  = lv_body_key
                                     sub  = '}}'
                                     with = '},' ) && lv_body_con && '}'.

*// Json 변수명 대소문자 변환
        lv_body = replace( val = lv_body  sub = 'INTERFACEID'  with = 'InterfaceId' ).
        lv_body = replace( val = lv_body  sub = 'FUNCTION'     with = 'Function' ).
        lv_body = replace( val = lv_body  sub = 'USERID'       with = 'UserId' ).
        lv_body = replace( val = lv_body  sub = 'USERTEXT'     with = 'UserText' ).
        lv_body = replace( val = lv_body  sub = 'SYSID'        with = 'SysId' ).
        lv_body = replace( val = lv_body  sub = 'TYPE'         with = 'Type' ).
        lv_body = replace( val = lv_body  sub = 'NAME'         with = 'Name' ).

      CATCH cx_root INTO DATA(lo_root).
        rs_return = VALUE #( e_status   = 'E'
                             e_message  = lo_root->get_text( ) ).
        RETURN.
    ENDTRY.

*--------------------------------------------------------------------*
* Create Client
*--------------------------------------------------------------------*
    cl_http_client=>create_by_url( EXPORTING  url                = CONV #( lv_url )
                                   IMPORTING  client             = DATA(lrf_http_client)
                                   EXCEPTIONS argument_not_found = 1
                                              plugin_not_active  = 2
                                              internal_error     = 3
                                              OTHERS             = 4 ).

*--------------------------------------------------------------------*
* Set Header
*--------------------------------------------------------------------*
    " Set http method POST.
    lrf_http_client->request->set_method( if_http_request=>co_request_method_post ).

    " Set protocol version.
    lrf_http_client->request->set_version( if_http_request=>co_protocol_version_1_1 ).

    lrf_http_client->request->set_content_type( content_type = lc_json_type ).

    "Set accept
    lrf_http_client->request->set_header_field( name  = if_http_header_fields=>accept
                                                value = lc_json_type ).

*======================================================================================
*    "Set header parameter
*    lrf_http_client->request->set_header_field( name  = 'Content-Type'
*                                                value = lc_utf_type ).
*
*    lrf_http_client->request->set_header_field( name  = 'bsg-support-user-id'
*                                                value = 'if_sap' ).
*
*    lrf_http_client->request->set_header_field( name  = 'bsg-support-stage'
*                                                value = 'prd' ). "to_lower( sy-sysid ) ).
*
*    lrf_http_client->request->set_header_field( name  = 'bsg-support-api-key'
*                                                value = 'lw9rmvnm3t' ). "'17348sl6vk' ).
*
*    lrf_http_client->request->set_header_field( name  = 'x-api-key'
*                                                value = 'cq3ea4555s@if65bzncux' )."'f4vo1jmh31@if65bzncux' ).
*======================================================================================

*======================================================================================
    "Set header parameter
    lrf_http_client->request->set_header_field( name  = 'Content-Type'
                                                value = lc_utf_type ).

    lrf_http_client->request->set_header_field( name  = 'bsg-support-user-id'
                                                value = 'ifuser' ).

    lrf_http_client->request->set_header_field( name  = 'bsg-support-stage'
                                                value = 'qas' ). "to_lower( sy-sysid ) ).

    lrf_http_client->request->set_header_field( name  = 'bsg-support-api-key'
                                                value = 'pdvxttcj0x' ). "'17348sl6vk' ).

    lrf_http_client->request->set_header_field( name  = 'x-api-key'
                                                value = 'mt9kiqdr32@if65bzncux' )."'f4vo1jmh31@if65bzncux' ).
*======================================================================================
    "Set Body parameter
    lrf_http_client->request->set_cdata( lv_body ).


*--------------------------------------------------------------------*
* API Request Send and Receive data
*--------------------------------------------------------------------*
    lrf_http_client->send( EXPORTING  timeout                    = 200
                           EXCEPTIONS http_communication_failure = 1
                                      http_invalid_state         = 2
                                      http_processing_failed     = 3
                                      OTHERS                     = 4 ).
    IF sy-subrc IS NOT INITIAL.
      RETURN.
    ENDIF.

    lrf_http_client->receive( EXCEPTIONS http_communication_failure = 1   " Communication Error
                                         http_invalid_state         = 2   " Invalid state
                                         http_processing_failed     = 3   " Error when processing method
                                         OTHERS                     = 4 ).
    IF sy-subrc IS NOT INITIAL.
      RETURN.
    ENDIF.

    lrf_http_client->response->get_status( IMPORTING code   = DATA(lv_code)
                                                     reason = DATA(lv_reason) ).
    DATA(lv_response) = lrf_http_client->response->get_cdata( ).
    IF lv_response IS NOT INITIAL.
      /ui2/cl_json=>deserialize( EXPORTING
                                   json        = lv_response
                                   pretty_name = /ui2/cl_json=>pretty_mode-none
                                 CHANGING
                                   data        = rs_return ). "협약된 구조형태로 리턴
    ENDIF.

    IF rs_return-e_status IS INITIAL.
      rs_return-e_status = 'E'. "정상적인 구조형태가 아닌경우 에러 처리
    ENDIF.

    rs_return-json_code = lv_body.
    lrf_http_client->close( EXCEPTIONS http_invalid_state = 1
                                       OTHERS             = 2 ).

  ENDMETHOD.


  METHOD set_process_log.

    DATA: callstack TYPE  abap_callstack.

    CHECK sy-uname <> 'BSGABAP2'.

    IF iv_log_key IS NOT INITIAL.
      CHECK iv_log_key(1) = 'Z' OR iv_log_key(1) = 'Y'.
    ENDIF.

    CALL FUNCTION 'SYSTEM_CALLSTACK'
      IMPORTING
        callstack = callstack.
    TRY.
        INSERT ZCCAT0009 FROM TABLE @( VALUE #( LET ls_callstack = VALUE #( callstack[ 2 ] OPTIONAL )
                                                   ls_info      = NEW cl_session_info( )->get_info( )
                                               IN
                                               ( uuid           = cl_system_uuid=>if_system_uuid_static~create_uuid_x16( )
                                                 progname       = COND #( WHEN iv_log_key IS NOT INITIAL THEN iv_log_key
                                                                                                         ELSE ls_callstack-mainprogram )
                                                 tcode          = sy-tcode
                                                 blockname      = ls_callstack-blockname
                                                 act_program    = ls_info-act_program
                                                 application    = ls_info-application
                                                 location_info  = ls_info-location_info
                                                 client_ip_addr = ls_info-client_ip_addr
                                                 erdat          = sy-datum
                                                 erzet          = sy-uzeit
                                                 ernam          = sy-uname ) ) ).
      CATCH cx_root.
        EXIT.
    ENDTRY.

  ENDMETHOD.


  METHOD set_trc_id.
    TRY.
        WRITE cl_system_uuid=>if_system_uuid_static~create_uuid_c32( ) TO rv_trc_id USING EDIT MASK '________-____-____-____-____________'.
      CATCH cx_root.
        RETURN.
    ENDTRY.
  ENDMETHOD.


  METHOD show_progress_percentage.

    DATA : lv_percent TYPE p DECIMALS 2,
           lv_text    TYPE string.

    IF iv_total_lines IS NOT INITIAL AND iv_count IS NOT INITIAL.
      TRY.
          lv_percent = trunc( ( iv_count / iv_total_lines ) * 100 ).
        CATCH cx_sy_arithmetic_overflow.
          EXIT.
      ENDTRY.

      IF lv_percent <> av_percent. "Except duplicate message
        av_percent = lv_percent.
        DATA(lv_percentt) = CONV char6( lv_percent ).
        CONCATENATE iv_text lv_percentt '%' INTO lv_text.

        CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
          EXPORTING
            percentage = av_percent
            text       = lv_text.
      ENDIF.

      IF av_percent = 100.
        CLEAR av_percent.
      ENDIF.

    ELSE.
      CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
        EXPORTING
          text = iv_text.
    ENDIF.



  ENDMETHOD.
ENDCLASS.
