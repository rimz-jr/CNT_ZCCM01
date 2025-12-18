class ZCL_CA_GRID_TOOL definition
  public
  create public .

**************************************************************************
*   Publoc section of class.                                          *
**************************************************************************
public section.

  types:
*  include structure ZCA01 .
    BEGIN OF ts_attach,
        subject  TYPE so_obj_des,
        filename TYPE so_obj_des,
        data     TYPE solix_tab,
      END OF ts_attach .
  types:
    BEGIN OF ts_textedit_opt,
        display_mode               TYPE i,
        max_number_chars           TYPE i,
        wordwrap_mode              TYPE i,
        wordwrap_position          TYPE i,
        wordwrap_to_linebreak_mode TYPE i,
        filedrop_mode              TYPE i,
        toolbar_mode               TYPE i,
        statusbar_mode             TYPE i,
      END OF ts_textedit_opt .
  types:
    tt_code_master TYPE TABLE OF zccacs_0010 .
  types:
    BEGIN OF ts_display_option,
        i_buffer_active     TYPE char01,
        i_bypassing_buffer  TYPE char01,
        i_consistency_check TYPE char01,
        i_save              TYPE char01,
        i_default           TYPE char01,
      END OF ts_display_option .
  types:
    BEGIN OF ts_ca_str,
        status   TYPE iconname,
        return   TYPE tt_return,
        stat_flg TYPE char01, "'N':New line, 'C':Change line, 'D':Deletion flag, ' ':No event line(orignal) (Do not change!!!)
        err_flg  TYPE char01,
        cells    TYPE lvc_t_styl,
        cellc    TYPE lvc_t_scol,
      END OF ts_ca_str .
  types:
    BEGIN OF ts_set_event,
        button_click          TYPE abap_bool,
        data_changed          TYPE abap_bool,
        data_changed_by_cell  TYPE abap_bool,
        data_changed_finished TYPE abap_bool,
        double_click          TYPE abap_bool,
        hotspot_click         TYPE abap_bool,
        onf1                  TYPE abap_bool,
        onf4                  TYPE abap_bool,
        drop_down             TYPE abap_bool,
        subtotal_text         TYPE abap_bool,
        toolbar               TYPE abap_bool,
        user_command          TYPE abap_bool,
        use_multi_error       TYPE abap_bool,
        no_use_int_changed    TYPE abap_bool,
      END OF ts_set_event .
  types:
    BEGIN OF ts_button,
        change_toggle    TYPE abap_bool,
        change           TYPE abap_bool,
        display          TYPE abap_bool,
        refresh          TYPE abap_bool,
        select_all       TYPE abap_bool,
        deselect_all     TYPE abap_bool,
        insert_row       TYPE abap_bool,
        multi_insert_num TYPE n LENGTH 3,
        delete_row       TYPE abap_bool,
        undo             TYPE abap_bool,
        upload           TYPE abap_bool,
        download         TYPE abap_bool,
        move_down        TYPE abap_bool,
        move_up          TYPE abap_bool,
      END OF ts_button .
  types:
    BEGIN OF ts_header,
        index    TYPE i,
        col1     TYPE char30,
        col2     TYPE char30,
        col3     TYPE char50,
        par_name TYPE fieldname.
*        attr     TYPE tt_head_attr.
    TYPES: END OF ts_header .
  types:
    tt_header TYPE TABLE OF ts_header WITH EMPTY KEY .
  types:
    BEGIN OF ts_info.
        INCLUDE TYPE rsscr.
        INCLUDE TYPE selopt.
    TYPES:
        desc       TYPE ddtext,
        tabname    TYPE tabname,
        fieldname  TYPE fieldname,
        convexit   TYPE convexit,
        obligatory TYPE abap_bool,
        radiogroup TYPE abap_bool,
        no_display TYPE abap_bool,
        chk_box    TYPE abap_bool,
      END OF ts_info .
  types:
    tt_info TYPE TABLE OF ts_info .

  constants AC_STAT_FLG type FIELDNAME value 'STAT_FLG' ##NO_TEXT.
  constants AC_STATUS type FIELDNAME value 'STATUS' ##NO_TEXT.
  constants AC_ICON_DELETED type ICONNAME value ICON_DELETE ##NO_TEXT.
  constants AC_ICON_DEL_FLAG type ICONNAME value ICON_ERASE ##NO_TEXT.
  constants AC_ICON_ERROR type ICONNAME value ICON_LED_RED ##NO_TEXT.
  constants AC_ICON_ERROR_MULTI type ICONNAME value ICON_MESSAGE_ERROR_SMALL ##NO_TEXT.
  constants AC_ICON_NEW_LINE type ICONNAME value ICON_CREATE_TEXT ##NO_TEXT.
  constants AC_ICON_NORMAL type ICONNAME value ICON_LED_GREEN ##NO_TEXT.
  constants AC_ICON_SAVED type ICONNAME value ICON_SYSTEM_SAVE ##NO_TEXT.
  constants AC_ICON_UNDO type ICONNAME value ICON_SYSTEM_UNDO ##NO_TEXT.
  constants AC_ICON_CHG_LINE type ICONNAME value ICON_CHANGE_TEXT ##NO_TEXT.
  constants AC_ICON_UPLOAD type ICONNAME value ICON_XLS ##NO_TEXT.
  data AV_ERROR type CHAR01 .

  methods SET_MULTI_MESSAGE
    importing
      value(IRF_CHANGED) type ref to CL_ALV_CHANGED_DATA_PROTOCOL optional
      !IV_CASE type CHAR01 default 'A'
      !IV_INDEX type INDEX optional
      !IV_MSG_FNAME type FIELDNAME default 'RETURN'
      !IT_RETURN type BAPIRET2_T optional
    changing
      !CS_LINE type ANY optional .
  methods REFRESH_DISPLAY_WITH_ATTR
    importing
      !IV_OPTIMIZE_COLS type ABAP_BOOL optional .
  methods SET_HEADER_DISPLAY
    importing
      !IT_HEADER type TT_HEADER optional .
  methods OPTIMIZE_COL_WIDTH .
  class-methods SET_FIELDCAT
    importing
      value(IT_TABLE) type TABLE
    returning
      value(RT_FCAT) type LVC_T_FCAT .
  methods CONSTRUCTOR
    importing
      !IV_GRID_NAME type STRING default 'ALV_GRID' .
  methods GET_CHANGED_STATUS
    returning
      value(RV_CHANGED) type CHAR01 .
  methods SET_CHANGED_STATUS
    importing
      value(IV_CHANGED) type CHAR01 optional
    changing
      !CS_LINE type ANY optional .
  class-methods GET_SCREEN_PARM_INFO
    importing
      !IV_PROGNAME type PROGNAME default SY-CPROG
      !IV_ONLY_OBLIGATORY type ABAP_BOOL optional
    exporting
      !ET_INFO type TT_INFO
    returning
      value(RT_HEADER) type TT_HEADER .
  class-methods ASSIGNING_INLINE
    importing
      !IS_STR type ANY
      !IV_FNAME type FIELDNAME optional
    returning
      value(RP_VALUE) type ref to DATA
    exceptions
      NOT_ASSIGNED .
  class-methods ASSIGN_TIMESTAMP
    changing
      !CS_LINE type ANY .
  class-methods AUTHORITY_CHECK
    importing
      !IV_ERKRS type ERKRS optional
      !IV_KOKRS type KOKRS optional
      !IV_BUKRS type BUKRS optional
      !IV_ACTVT type NUMC2 default '01'
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods AUTHORITY_CHECK_TCODE
    importing
      !IV_UNAME type XUBNAME default SY-UNAME
      !IV_TCODE type TCODE
    returning
      value(RV_SUBRC) type SY-SUBRC .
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
  class-methods CALL_MAINTENANCE_VIEW
    importing
      !IV_VIEWNAME type TABNAME
      !IV_ACTION type CHAR01 default 'U'
      !IT_VIMSELLIST type TT_VIMSELLIST optional
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods CALL_TRANSACTION
    importing
      !IV_TCODE type SY-TCODE
      !IV_SKIP_SCREEN type ABAP_BOOL default 'X'
      !IV_NEW_WINDOW type ABAP_BOOL optional
      !IV_1ST_VAL type ANY optional
      !IV_2ND_VAL type ANY optional
      !IV_3RD_VAL type ANY optional
      value(IT_PARAM_VAL) type RFC_T_SPAGPA optional
      value(IT_BDCDATA) type TAB_BDCDATA optional .
  class-methods CHECK_DATE
    importing
      !IV_DATE type ANY
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods CONV_CUR_AMT_TO_EXTR
    importing
      !IV_CUR_AMOUNT type WRBTR
      value(IV_CURRENCY) type WAERS default 'KRW'
    returning
      value(RV_EXT_AMOUNT) type STRING .
  class-methods CONV_EXT_AMT_TO_CURR
    importing
      !IV_EXT_AMOUNT type ANY
      value(IV_CURRENCY) type WAERS default 'KRW'
      !IV_USER_FORMAT type XUDCPFM default 'X'
    returning
      value(RV_CUR_AMOUNT) type WRBTR .
  class-methods CREATE_DYNAMIC_TABLE
    importing
      !IO_OBJECT type ANY optional
      !IT_FCAT type LVC_T_FCAT optional
      !IV_SORT_KEY_NAME type ABAP_COMPNAME optional
    returning
      value(RP_DATA) type ref to DATA .
  class-methods CREATE_TABLE_USE_DDIC
    importing
      !IV_NAME type TABNAME
      !IT_COLUMNS type TT_FIELDNAME optional
    returning
      value(RP_DATA) type ref to DATA .
  class-methods DETERMINE_DECIMALS
    importing
      !IV_VALUE type CLIKE
      !IV_USER_FORMAT type XUDCPFM default 'X'
    returning
      value(RV_DECIMALS) type I .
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
      !IV_WITH_STR type ABAP_BOOL optional
      value(IT_ENTRY) type ANY TABLE
      value(IT_FIELD_TAB) type DDFIELDS optional
    exporting
      !ES_STR type ANY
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
  class-methods F4_HELP_USE_TABLE
    importing
      !IV_TABNAME type TABNAME
      !IV_FNAME type FIELDNAME
      !IV_MAX_ROWS type I default 500
      value(IV_DISPLAY) type ABAP_BOOL optional
      !IV_WITH_STR type ABAP_BOOL optional
      !IT_FILTER type PPE_SEARCH_ARGUMENT optional
      value(IT_FIELD_TAB) type DDFIELDS optional
    exporting
      !ES_STR type ANY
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
  class-methods GET_BDC_RECORDING_DATA
    importing
      !IV_GROUPID type APQ_GRPN optional
      value(IV_QID) type APQ_QUID optional
    returning
      value(RT_BDCDATA) type TAB_BDCDATA .
  class-methods GET_CA_CODE_VALUE
    importing
      !IV_CD_CLASS type ZCECDCLASS
      !IV_CD_CODE type ANY optional
      !IV_INCLUDE_DEL type ABAP_BOOL optional
      !IV_WITH_CONV type ABAP_BOOL optional
    exporting
      !ET_MASTER type TT_CODE_MASTER
    returning
      value(RS_MASTER) type ZCCACS_0010 .
  class-methods GET_DOMAIN_TEXT
    importing
      !IV_VALUE type ANY
      !IV_DOMAIN type DOMNAME
      !IV_LANGU type SY-LANGU default SY-LANGU
    returning
      value(RV_TEXT) type DDTEXT .
  class-methods GET_DOMAIN_VALUE
    importing
      !IV_DOMAIN type DOMNAME
      !IV_LANGU type SY-LANGU default SY-LANGU
    returning
      value(RT_VALUES) type DD07V_TAB .
  class-methods GET_FIELDCATALOG
    importing
      value(IO_OBJECT) type ANY optional
      !IV_TABNAME type TABNAME optional
    returning
      value(RT_FCAT) type LVC_T_FCAT .
  class-methods GET_HEADER_TEXT
    importing
      !IV_FIELD type ANY
    returning
      value(RV_TEXT) type DDTEXT .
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
  class-methods GET_SCRTEXT_M
    importing
      !IV_ROLLNAME type ROLLNAME
    returning
      value(RV_SCRTEXT_M) type SCRTEXT_M .
  class-methods GET_SYSTEM_CALLSTACK
    importing
      !IV_MAX_LEVEL type I default 0
    exporting
      !ET_CALLSTACK type SYS_CALLST
    returning
      value(RT_CALLSTACK) type ABAP_CALLSTACK .
  class-methods GET_SYSTEM_MESSAGE
    importing
      !IV_SHOW_MESSAGE type ABAP_BOOL optional
    returning
      value(RV_MESSAGE) type BAPI_MSG .
  class-methods GET_TIMESTAMP
    importing
      !IV_TIME_CASE type CHAR01 default 'S'
    returning
      value(RS_TIMESTAMP) type ZCCAS0010 .
  class-methods GET_VALUE_SIZE
    importing
      !IV_VALUE type ANY
    returning
      value(RV_SIZE) type I .
  class-methods KEEP_CORRESPONDING
    importing
      !IS_SOURCE type ANY
    changing
      !CS_TARGET type ANY .
  class-methods LAST_DAY_OF_MONTHS
    importing
      !IV_DATE type DATS
    returning
      value(RV_LAST_DATE) type DATS .
  class-methods MULTI_LOCK
    importing
      !IT_INFO type TABLE optional
      !IT_LOCK type TABLE optional
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods POPUP_ALV_GRID
    importing
      !IV_TITLE type SY-TITLE optional
      !IV_INIT type ABAP_BOOL optional
      !IV_POS type CHAR20 default '5:100:5:20'
      !IV_ADD_BUTTON_TEXT type CHAR10 optional
      !IT_FCAT type LVC_T_FCAT optional
      value(IT_DATA) type TABLE
    returning
      value(RRF_GRID) type ref to CL_GUI_ALV_GRID .
*        is_hier_column_set TYPE zcl_ca_custom_alv_tree=>ts_recv_field OPTIONAL
*        it_composition_set TYPE zcl_ca_custom_alv_tree=>tt_node_info OPTIONAL
  class-methods POPUP_ALV_TREE
    importing
      !IV_TITLE type SY-TITLE optional
      !IV_INIT type ABAP_BOOL optional
      !IV_POS type CHAR20 default '5:100:5:20'
      !IV_ADD_BUTTON_TEXT type CHAR10 optional
      !IT_FCAT type LVC_T_FCAT optional
      value(IT_DATA) type TABLE
    returning
      value(RRF_TREE) type ref to CL_GUI_ALV_TREE .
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
  class-methods POPUP_TEXT_BOX
    importing
      !IV_TITLE type SY-TITLE optional
      !IV_INIT type ABAP_BOOL optional
      !IV_POS type CHAR20 default '5:100:5:20'
      !IV_ADD_BUTTON_TEXT type CHAR10 optional
      value(IS_OPTION) type TS_TEXTEDIT_OPT optional
    changing
      !CRF_CONT type ref to CL_GUI_CONTAINER optional
      !CT_DATA type STANDARD TABLE
    returning
      value(RRF_TEXT) type ref to CL_GUI_TEXTEDIT .
  class-methods POPUP_TO_CONFIRM
    importing
      !IV_TYPE type CHAR1 optional
      value(IV_TITLE) type ANY default 'Confirm Window'
      value(IV_TEXT1) type ANY
      value(IV_TEXT2) type ANY optional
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
      !IV_WITH_MSG type ABAP_BOOL default 'X'
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods READ_SCREEN_VALUE
    importing
      !IV_FIELDNAME type DYNFNAM
      !IV_CPROG type SY-CPROG default SY-CPROG
      value(IV_DYNNR) type SY-DYNNR default SY-DYNNR
    returning
      value(RV_FIELDVALUE) type DYNFIELDVALUE .
  class-methods REPLACE_MSG
    importing
      !IV_MSG type ANY
      !IV_WITH type ANY optional
      !IV_WITH2 type ANY optional
      !IV_WITH3 type ANY optional
    returning
      value(RV_MESSAGE) type STRING .
  class-methods REQUEST_API_TO_EAI
    importing
      !IV_IFID type ANY
      !IV_USRID type UNAME default SY-UNAME
      !IV_EX_PARM_NAME type FIELDNAME default 'ET_DATA'
      !IV_FNAME type STRING optional
      !IT_DATA type TABLE .
*    returning
*      value(RS_RETURN) type ZCAS0047 .
  class-methods REQUEST_API_TO_EAI_BY_LINE
    importing
      !IV_IFID type ANY               "ZEIFID
      !IV_USRID type UNAME default SY-UNAME
      !IV_FNAME type STRING optional
      !IS_DATA type ANY .
  class-methods REQUIRED_CHECK_STRUC
    importing
      !IS_LINE type ANY
      value(IT_RFIELD) type FIELDNAME_TAB optional
      value(IT_RFCAT) type LVC_T_FCAT optional
      !IV_INDEX type SY-TABIX optional
    exporting
      !ET_RETURN type TT_RETURN
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods REQUIRED_CHECK_TABLE
    importing
      !IT_TAB type ANY TABLE
      !IT_RFIELD type FIELDNAME_TAB
    exporting
      !ET_RETURN type TT_RETURN
    returning
      value(RV_SUBRC) type SY-SUBRC .
  class-methods RETRIEVE_DESCRIPTION
    changing
      !CT_DATA type ANY TABLE .
  class-methods SEND_EMAIL
    importing
      !IV_SUBJECT type SO_OBJ_DES optional
      !IV_SENDER type ANY optional
      !IT_RECEIVER type TABLE
      !IT_CONTENTS type TABLE
      !IS_ATTACH type TS_ATTACH optional
    returning
      value(RV_RETURN) type ABAP_BOOL .
*    returning
*      value(RS_RETURN) type ZCAS0047 .
  class-methods SET_PROCESS_LOG
    importing
      !IV_LOG_KEY type ANY optional .
  class-methods SET_SCREEN_SELECT_OPTIONS
    importing
      !IV_PROGRAM type SY-CPROG default SY-CPROG
      !IT_SEL_PARM_NAME type TT_FIELDNAME .
  class-methods SHOW_PROGRESS_PERCENTAGE
    importing
      !IV_TOTAL_LINES type INT4 optional
      !IV_COUNT type INT4 optional
      !IV_TEXT type TEXT100 optional .
  methods SET_DISPLAY
    importing
      !IS_SET_EVENT type TS_SET_EVENT optional
      !IS_BUTTON type TS_BUTTON optional
      !IS_DISPLAY_OPTION type TS_DISPLAY_OPTION optional
      !IV_MANUAL_PORTING type ABAP_BOOL optional
      !IV_DEFAULT_CHANGE type ABAP_BOOL optional
      !IV_WITH_HTML_HEADER type ABAP_BOOL default ABAP_ON
      !IV_OPT_WIDTH_BY_VAL type ABAP_BOOL optional
      !IV_HEAD_HEIGHT type I optional
    changing
      !CRF_MAIN type ref to CL_GUI_DOCKING_CONTAINER optional
      !CRF_HEAD type ref to CL_GUI_CONTAINER optional
      !CRF_BODY type ref to CL_GUI_CONTAINER optional
      !CT_DATA type TABLE optional .
  methods SET_ICON
    importing
      !IV_STATUS type CHAR01 optional
    returning
      value(RV_ICON) type ICONNAME .
  methods GET_GRID
    returning
      value(RRF_GRID) type ref to CL_GUI_ALV_GRID .
protected section.

  methods ON_SAPEVENT
    importing
      !IV_ACTION type C
      !IV_FRAME type C
      !IV_GETDATA type C
      !IT_POSTDATA type CNHT_POST_DATA_TAB
      !IT_QUERY_TABLE type CNHT_QUERY_TABLE .
  methods ON_EXCLUDE_STD_TOOLBAR
    changing
      !CT_EXCLUD_TOOLBAR type UI_FUNCTIONS .
  methods ON_SET_FCAT
    changing
      !CT_FCAT type LVC_T_FCAT .
  methods ON_SET_DATA_TABLE
    changing
      !CT_DATA_TABLE type LVC_T_DATA
    returning
      value(RV_CALL) type ABAP_BOOL .
  methods ON_SET_LAYOUT
    changing
      !CS_LAYO type LVC_S_LAYO .
  methods ON_SET_LINE_STYLE
    importing
      !IV_INDEX type INDEX
      !IS_LINE type ANY
    changing
      !CT_CELLS type LVC_T_STYL optional
      !CT_CELLC type LVC_T_SCOL optional .
  methods ON_SET_SORT
    exporting
      !ET_SORT type LVC_T_SORT .
  methods ON_SET_VARIANT
    changing
      !CS_VARIANT type DISVARIANT .
  methods ON_SET_F4_FIELDS
    returning
      value(RT_F4_FIELDS) type LVC_T_F4 .
  methods ON_SET_DROP_DOWN
    exporting
      value(ET_DROP_DOWN) type LVC_T_DROP
      value(ET_DROP_DOWN_ALIAS) type LVC_T_DRAL .
  methods ON_SET_HEADER_ITEM
    exporting
      !EV_COL1_RATIO type NUMC2
      !EV_COL2_RATIO type NUMC2
      !EV_COL3_RATIO type NUMC2
      !EV_EXCLUD_INFO type ABAP_BOOL
    changing
      !CT_HEADER type TT_HEADER .
  methods ON_EVT_ALV_BUTTON_CLICK
    importing
      value(ES_COL_ID) type LVC_S_COL optional
      value(ES_ROW_NO) type LVC_S_ROID optional .
  methods ON_EVT_DATA_CHANGED
    importing
      value(ER_DATA_CHANGED) type ref to CL_ALV_CHANGED_DATA_PROTOCOL optional
      value(E_ONF4) type CHAR01 optional
      value(E_ONF4_BEFORE) type CHAR01 optional
      value(E_ONF4_AFTER) type CHAR01 optional
      value(E_UCOMM) type SY-UCOMM optional .
  methods ON_EVT_DATA_CHANGED_BY_CELL
    importing
      value(ER_DATA_CHANGED) type ref to CL_ALV_CHANGED_DATA_PROTOCOL optional
      value(E_ROW) type ANY optional
      value(E_S_MODI) type LVC_S_MODI optional
      value(E_VALUE) type ANY optional
    exporting
      !I_ERR_FLG type CHAR01
      !I_ERR_MSG type BAPI_MSG .
  methods ON_EVT_DATA_CHANGED_FINISHED
    importing
      value(E_MODIFIED) type CHAR01 optional
      value(ET_GOOD_CELLS) type LVC_T_MODI optional .
  methods ON_EVT_DOUBLE_CLICK
    importing
      value(E_ROW) type LVC_S_ROW optional
      value(E_COLUMN) type LVC_S_COL optional
      value(ES_ROW_NO) type LVC_S_ROID optional .
  methods ON_EVT_HOTSPOT_CLICK
    importing
      value(E_ROW_ID) type LVC_S_ROW optional
      value(E_COLUMN_ID) type LVC_S_COL optional
      value(ES_ROW_NO) type LVC_S_ROID optional .
  methods ON_EVT_ONF1
    importing
      value(E_FIELDNAME) type LVC_FNAME optional
      value(ES_ROW_NO) type LVC_S_ROID optional
      value(ER_EVENT_DATA) type ref to CL_ALV_EVENT_DATA optional .
  methods ON_EVT_ONF4
    importing
      value(E_FIELDNAME) type LVC_FNAME optional
      value(E_FIELDVALUE) type LVC_VALUE optional
      value(ES_ROW_NO) type LVC_S_ROID optional
      value(ER_EVENT_DATA) type ref to CL_ALV_EVENT_DATA optional
      value(ET_BAD_CELLS) type LVC_T_MODI optional
      value(E_DISPLAY) type CHAR01 optional
    exporting
      value(IT_FIELD_TAB) type DDFIELDS
      !IP_ENTRY type ref to DATA
      !IV_RETFIELD type FIELDNAME .
  methods ON_EVT_SUBTOTAL_TEXT
    importing
      value(ES_SUBTOTTXT_INFO) type LVC_S_STXT optional
      value(EP_SUBTOT_LINE) type ref to DATA optional
      value(E_EVENT_DATA) type ref to CL_ALV_EVENT_DATA optional .
  methods ON_EVT_TOOLBAR
    importing
      value(E_OBJECT) type ref to CL_ALV_EVENT_TOOLBAR_SET optional
      value(E_INTERACTIVE) type CHAR01 optional .
  methods ON_EVT_USER_COMMAND
    importing
      value(E_UCOMM) type SY-UCOMM optional
    returning
      value(RV_SKIP) type ABAP_BOOL .
  methods ON_COMMAND_DELETE_ROW
    importing
      !IV_INDEX type INDEX
      value(IS_LINE) type ANY optional
    returning
      value(RV_SKIP) type CHAR01 .
  methods ON_COMMAND_INSERT_ROW
    importing
      !IV_INDEX type INDEX
    changing
      !CS_LINE type ANY optional
    returning
      value(RV_SKIP) type CHAR01 .
  methods ON_COMMAND_UNDO_ROW
    importing
      !IV_INDEX type INDEX
      !IS_LINE type ANY
    returning
      value(RV_SKIP) type CHAR01 .
private section.

  class-data AV_PERCENT type INT4 .
  data ARF_CON_MAIN type ref to CL_GUI_DOCKING_CONTAINER .
  data ARF_DOCU type ref to CL_DD_DOCUMENT .
  data ARF_HTML type ref to CL_GUI_HTML_VIEWER .
  data AS_BUTTON type TS_BUTTON .
  data AS_DISPLAY_OPTION type TS_DISPLAY_OPTION .
  data AS_EVENT_LIST type TS_SET_EVENT .
  data AS_LAYO type LVC_S_LAYO .
  data AS_VARIANT type DISVARIANT .
  data AT_FCAT type LVC_T_FCAT .
  data AT_FILTER type LVC_T_FILT .
  data AT_SORT type LVC_T_SORT .
  data AT_TOOLBAR_EXCLUD type UI_FUNCTIONS .
  data AV_CHANGED type CHAR01 .
  data AV_CHANGE_MODE type ABAP_BOOL .
  data AV_GRID_NAME type STRING .
  data AT_HEADER type TT_HEADER .
  data AV_SAVED type ABAP_BOOL .
  data AP_COL_OPT_WIDTH type ref to DATA .
  data AP_DATA type ref to DATA .
  data ARF_CON_BODY type ref to CL_GUI_CONTAINER .
  data ARF_CON_HEAD type ref to CL_GUI_CONTAINER .
  data AC_CELLC type FIELDNAME value 'CELLC' ##NO_TEXT.
  data AC_CELLS type FIELDNAME value 'CELLS' ##NO_TEXT.
  data AC_ERR_FLG type FIELDNAME value 'ERR_FLG' ##NO_TEXT.
  data AC_F_CHANGE type UI_FUNC value 'CHGE' ##NO_TEXT.
  data AC_F_CHANGE_TOGGLE type UI_FUNC value 'DICH' ##NO_TEXT.
  data AC_F_DELETE_ROW type UI_FUNC value 'DROW' ##NO_TEXT.
  data AC_F_DESELECT_ALL type UI_FUNC value 'DSEL' ##NO_TEXT.
  data AC_F_DISPLAY type UI_FUNC value 'DISP' ##NO_TEXT.
  data AC_F_DOWNLOAD type UI_FUNC value 'DOWN' ##NO_TEXT.
  data AC_F_INSERT_ROW type UI_FUNC value 'IROW' ##NO_TEXT.
  data AC_F_MOVE_DOWN type UI_FUNC value 'MVDN' ##NO_TEXT.
  data AC_F_MOVE_UP type UI_FUNC value 'MVUP' ##NO_TEXT.
  data AC_F_MULTI_INSERT type UI_FUNC value 'MROW' ##NO_TEXT.
  data AC_F_REFRESH type UI_FUNC value 'RFSH' ##NO_TEXT.
  data AC_F_SELECT_ALL type UI_FUNC value 'ASEL' ##NO_TEXT.
  data AC_F_UNDO type UI_FUNC value 'UNDO' ##NO_TEXT.
  data AC_F_UPLOAD type UI_FUNC value 'UPLD' ##NO_TEXT.
  data AC_RETURN type FIELDNAME value 'RETURN' ##NO_TEXT.
  data AC_STYLE_HOTSPOT_NO_ULINE type RAW4 value '00210000' ##NO_TEXT.
  data AT_QINFO type ALV_T_QINF .
  data ARF_GRID type ref to LCL_GUI_ALV_GRID .

  methods SET_HTML_CONTENTS
    importing
      !IS_HEADER type TS_HEADER
      !IV_COL_INDEX type INDEX
    changing
      !CRF_AREA type ref to CL_DD_AREA .
  methods SET_TOOLBAR_BUTTON
    importing
      !IS_BUTTON type TS_BUTTON
    changing
      !CRF_OBJECT type ref to CL_ALV_EVENT_TOOLBAR_SET .
  methods SHOW_MULTI_MESSAGE
    importing
      !IT_RETURN type BAPIRET2_T .
  methods DATA_CHANGED_PROCESS
    changing
      !CRF_DATA_CHANGED type ref to CL_ALV_CHANGED_DATA_PROTOCOL .
  methods SET_LINE_STYLE
    importing
      value(IT_EDIT_FCAT) type LVC_T_FCAT optional
      !IV_CASE type CHAR01 optional
      !IV_INDEX type INDEX optional
    changing
      !CS_LINE type ANY .
  methods SET_PORTING_DATA .
  methods SET_EVENT_HANDLER
    importing
      !IS_SET_EVENT type TS_SET_EVENT .
  methods SET_MAIN_CONTAINER
    importing
      !IV_WITH_HEADER type ABAP_BOOL optional
      !IV_HEAD_HEIGHT type I optional
    changing
      !CRF_MAIN type ref to CL_GUI_DOCKING_CONTAINER optional
      !CRF_HEAD type ref to CL_GUI_CONTAINER optional
      !CRF_BODY type ref to CL_GUI_CONTAINER optional .
  class-methods ON_SALV_DOUBLE_CLICK
    importing
      !EV_INDEX type I .
  methods EVT_ALV_BUTTON_CLICK
    for event BUTTON_CLICK of CL_GUI_ALV_GRID
    importing
      !ES_COL_ID
      !ES_ROW_NO .
  methods EVT_ON_DOUBLE_CLICK .
  methods EVT_DATA_CHANGED
    for event DATA_CHANGED of CL_GUI_ALV_GRID
    importing
      !ER_DATA_CHANGED
      !E_ONF4
      !E_ONF4_BEFORE
      !E_ONF4_AFTER
      !E_UCOMM .
  methods EVT_DATA_CHANGED_FINISHED
    for event DATA_CHANGED_FINISHED of CL_GUI_ALV_GRID
    importing
      !E_MODIFIED
      !ET_GOOD_CELLS .
  methods EVT_DOUBLE_CLICK
    for event DOUBLE_CLICK of CL_GUI_ALV_GRID
    importing
      !E_ROW
      !E_COLUMN
      !ES_ROW_NO .
  methods EVT_DROP_EXTERNAL_FILES
    for event DROP_EXTERNAL_FILES of CL_GUI_ALV_GRID
    importing
      !FILES .
  methods EVT_HOTSPOT_CLICK
    for event HOTSPOT_CLICK of CL_GUI_ALV_GRID
    importing
      !E_ROW_ID
      !E_COLUMN_ID
      !ES_ROW_NO .
  methods EVT_ONF1
    for event ONF1 of CL_GUI_ALV_GRID
    importing
      !E_FIELDNAME
      !ES_ROW_NO
      !ER_EVENT_DATA .
  methods EVT_ONF4
    for event ONF4 of CL_GUI_ALV_GRID
    importing
      !E_FIELDNAME
      !E_FIELDVALUE
      !ES_ROW_NO
      !ER_EVENT_DATA
      !ET_BAD_CELLS
      !E_DISPLAY .
  methods EVT_ON_SAPEVENT
    for event SAPEVENT of CL_GUI_HTML_VIEWER
    importing
      !ACTION
      !FRAME
      !GETDATA
      !POSTDATA
      !QUERY_TABLE .
  methods EVT_SUBTOTAL_TEXT
    for event SUBTOTAL_TEXT of CL_GUI_ALV_GRID
    importing
      !ES_SUBTOTTXT_INFO
      !EP_SUBTOT_LINE
      !E_EVENT_DATA .
  methods EVT_TOOLBAR
    for event TOOLBAR of CL_GUI_ALV_GRID
    importing
      !E_OBJECT
      !E_INTERACTIVE .
  methods EVT_TOP_OF_PAGE
    for event TOP_OF_PAGE of CL_GUI_ALV_GRID .
  methods EVT_USER_COMMAND
    for event USER_COMMAND of CL_GUI_ALV_GRID
    importing
      !E_UCOMM
      !SENDER .
  methods COMMAND_DELETE_ROW .
  methods COMMAND_INSERT_ROW
    importing
      value(IV_ADD_COUNT) type I optional .
  methods COMMAND_MOVE_LINES
    importing
      !IV_MODE type CHAR01 .
  methods COMMAND_REFRESH
    importing
      !IT_DATA type TABLE optional .
  methods COMMAND_SELECT_ROW
    importing
      !IV_MODE type CHAR01 default 'S' .
  methods COMMAND_UNDO .
ENDCLASS.



CLASS ZCL_CA_GRID_TOOL IMPLEMENTATION.


  METHOD  assigning_inline         .

    TRY.
        IF iv_fname IS SUPPLIED.
          ASSIGN COMPONENT iv_fname OF STRUCTURE is_str TO FIELD-SYMBOL(<lv_val>)  . "   ELSE UNASSIGN .
          IF <lv_val> IS ASSIGNED.
            rp_value = REF #( <lv_val> ).
          ELSE .
            UNASSIGN <lv_val>.
          ENDIF.
        ELSE.
          ASSIGN is_str TO FIELD-SYMBOL(<fs_str>).
          IF <fs_str> IS ASSIGNED .
            rp_value = REF #( <fs_str> ).
          ENDIF.
        ENDIF.
      CATCH cx_root INTO DATA(lrf_root).
        EXIT.
    ENDTRY.


  ENDMETHOD .


  METHOD  assign_timestamp         .

    FIELD-SYMBOLS : <lv_erdat> TYPE any,
                    <lv_erzet> TYPE any,
                    <lv_ernam> TYPE any,
                    <lv_aedat> TYPE any,
                    <lv_aezet> TYPE any,
                    <lv_aenam> TYPE any.

    DEFINE _l_assign.
      ASSIGN COMPONENT: &1 OF STRUCTURE cs_line TO <&2>.
      IF <&2> IS NOT ASSIGNED.
        RETURN.
      ENDIF.
    END-OF-DEFINITION.

    _l_assign : 'ERDAT' lv_erdat,
                'ERZET' lv_erzet,
                'ERNAM' lv_ernam.
    IF <lv_erdat> IS INITIAL.
      <lv_erdat> = sy-datum.
      <lv_erzet> = sy-uzeit.
      <lv_ernam> = sy-uname.
    ENDIF.

    _l_assign : 'AEDAT' lv_aedat,
                'AEZET' lv_aezet,
                'AENAM' lv_aenam.
    <lv_aedat> = sy-datum.
    <lv_aezet> = sy-uzeit.
    <lv_aenam> = sy-uname.

  ENDMETHOD .


  METHOD  authority_check      .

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
        MESSAGE ID      'ZCCA01'
                TYPE    zca01_error
                NUMBER  006
                WITH    lv_object lv_fname. "사용자마스터에 권한오브젝트(&)가 없습니다. 필드: &
      WHEN 4.
        SELECT SINGLE FROM dd04t FIELDS ddtext WHERE rollname   = @lv_fname
                                                 AND ddlanguage = @sy-langu INTO @DATA(lv_text).
        MESSAGE ID      'ZCCA01'
                TYPE    zca01_error
                NUMBER  007
                WITH    lv_text iv_bukrs. "& ( & )에 대한 권한이 없습니다.
    ENDCASE.

  ENDMETHOD .


  METHOD  authority_check_tcode    .

    IF iv_uname IS INITIAL OR iv_tcode IS INITIAL.
      rv_subrc = 9.
    ENDIF.

    AUTHORITY-CHECK OBJECT 'S_TCODE' ID 'TCD' FIELD iv_tcode.
    rv_subrc = sy-subrc.


  ENDMETHOD .


  METHOD  bapi_message_show    .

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
*       batch_list_type    = 'B'
        show_linno         = abap_on
        i_use_grid         = iv_use_grid
        i_amodal_window    = iv_amodal_window
      EXCEPTIONS
        inconsistent_range = 1
        no_messages        = 2
        OTHERS             = 3.

  ENDMETHOD .


  METHOD  calc_date_in_interval    .

    CASE iv_sign.
      WHEN zca01_plus OR zca01_minus.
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
  ENDMETHOD .


  METHOD  call_maintenance_view  .


*    ls_sellist-viewfield = 'KOKRS'.
*    ls_sellist-operator  = 'EQ'.
*    ls_sellist-value     = ls_t001-kokrs.
*    APPEND ls_sellist TO lt_sellist.
*
*    ls_sellist-viewfield = 'BUKRS'.
*    ls_sellist-operator  = 'EQ'.
*    ls_sellist-value     = ls_t001-bukrs.
*    APPEND ls_sellist TO lt_sellist.

    CALL FUNCTION 'VIEW_MAINTENANCE_CALL'
      EXPORTING
        action                       = iv_action
        view_name                    = iv_viewname
        suppress_wa_popup            = 'X'
      TABLES
        dba_sellist                  = it_vimsellist
      EXCEPTIONS
        client_reference             = 1
        foreign_lock                 = 2
        invalid_action               = 3
        no_clientindependent_auth    = 4
        no_database_function         = 5
        no_editor_function           = 6
        no_show_auth                 = 7
        no_tvdir_entry               = 8
        no_upd_auth                  = 9
        only_show_allowed            = 10
        system_failure               = 11
        unknown_field_in_dba_sellist = 12
        view_not_found               = 13
        maintenance_prohibited       = 14
        OTHERS                       = 15.
    IF sy-subrc <> 0.
      rv_subrc = sy-subrc.
    ENDIF.

  ENDMETHOD .


  METHOD  call_transaction         .


    DATA: lt_ddic TYPE dd_x031l_table.

    DEFINE _set_parm.
      IF &1 IS NOT INITIAL.
        lt_ddic = cl_abap_typedescr=>describe_by_data( &1 )->get_ddic_object( ).
        IF lt_ddic IS NOT INITIAL.
          APPEND VALUE #( parid   = lt_ddic[ 1 ]-memoryid
                          parval  = &1 ) TO it_param_val.
        ENDIF.
      ENDIF.
      CLEAR lt_ddic.
    END-OF-DEFINITION.

    CHECK iv_tcode IS NOT INITIAL.

    _set_parm iv_1st_val.
    _set_parm iv_2nd_val.
    _set_parm iv_3rd_val.

    IF it_param_val IS INITIAL AND it_bdcdata IS INITIAL.
      RETURN.
    ENDIF.

    IF iv_new_window IS INITIAL.
      CALL FUNCTION 'ABAP4_CALL_TRANSACTION'
        EXPORTING
          tcode                   = iv_tcode
          skip_screen             = iv_skip_screen
*         mode_val                = zca01_e
        TABLES
          using_tab               = it_bdcdata
          spagpa_tab              = it_param_val
        EXCEPTIONS
          call_transaction_denied = 1
          tcode_invalid           = 2
          OTHERS                  = 3.
    ELSE.
      CALL FUNCTION 'ABAP4_CALL_TRANSACTION' STARTING NEW TASK 'NEW_WINDOWS'
        EXPORTING
          tcode                   = iv_tcode
          skip_screen             = iv_skip_screen
          mode_val                = zca01_e
        TABLES
          using_tab               = it_bdcdata
          spagpa_tab              = it_param_val
        EXCEPTIONS
          call_transaction_denied = 1
          tcode_invalid           = 2
          OTHERS                  = 3.
    ENDIF.


  ENDMETHOD .


  METHOD  check_date               .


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
  ENDMETHOD .


  METHOD command_delete_row.

    FIELD-SYMBOLS : <lt_data> TYPE table.

    CHECK ap_data IS BOUND.
    ASSIGN ap_data->* TO <lt_data>.

    arf_grid->get_selected_rows( IMPORTING et_index_rows = DATA(lt_rows) ).
    DELETE lt_rows WHERE rowtype IS NOT INITIAL.
    IF lt_rows IS INITIAL.
      MESSAGE TEXT-009 TYPE c_success DISPLAY LIKE c_error. "Select the line.
      RETURN.
    ENDIF.

    SORT lt_rows DESCENDING.

    LOOP AT lt_rows INTO DATA(ls_rows).
      ASSIGN <lt_data>[ ls_rows-index ] TO FIELD-SYMBOL(<ls_data>).
      CHECK <ls_data> IS ASSIGNED.
*-- Redefine Area ---------------------------------------------------*
      CASE on_command_delete_row( iv_index = CONV #( ls_rows-index )
                                  is_line  = <ls_data> ) .
        WHEN abap_true.
          UNASSIGN <ls_data>. CLEAR ls_rows.
          CONTINUE.
        WHEN c_error.
          RETURN.
      ENDCASE.
*--------------------------------------------------------------------*
      ASSIGN COMPONENT ac_stat_flg OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_flag>).
      CASE <lv_flag>.
        WHEN c_new OR c_upload. "New record is direct delete target
          DELETE <lt_data> INDEX ls_rows-index.

        WHEN c_delete OR c_trash.
          CONTINUE.

        WHEN OTHERS.
          <lv_flag> = c_delete. "Deletion
          ASSIGN COMPONENT ac_status OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_icon>).
          IF <lv_icon> IS ASSIGNED.
            <lv_icon> = set_icon( <lv_flag> ).
          ENDIF.

          set_line_style( EXPORTING iv_case = c_delete
                          CHANGING  cs_line = <ls_data> ).
          set_changed_status( abap_on ).
      ENDCASE.

      UNASSIGN: <lv_flag>, <ls_data>. CLEAR : ls_rows.
    ENDLOOP.

    arf_grid->refresh_table_display( is_stable = VALUE #( col = abap_on row = abap_on ) ).

  ENDMETHOD.


  METHOD command_insert_row.

    DATA: lv_index TYPE index.

    FIELD-SYMBOLS : <lt_data> TYPE table.

    CHECK ap_data IS BOUND.
    ASSIGN ap_data->* TO <lt_data>.

    arf_grid->get_selected_rows( IMPORTING et_index_rows = DATA(lt_rows) ).
    DELETE lt_rows WHERE rowtype IS NOT INITIAL.
    IF lt_rows IS INITIAL.
      lv_index = lines( <lt_data> ) + 1.
    ELSE.
      lv_index = lt_rows[ 1 ]-index.
    ENDIF.

    IF iv_add_count < 1.
      iv_add_count = 1.
    ENDIF.

    DATA(lt_edit_fcat) = VALUE lvc_t_fcat( FOR fcat IN at_fcat WHERE ( edit = abap_true ) ( fcat ) ).

    DO iv_add_count TIMES.
      INSERT INITIAL LINE INTO <lt_data> INDEX lv_index ASSIGNING FIELD-SYMBOL(<ls_data>).
*-- Redefine Area ---------------------------------------------------*
      CASE on_command_insert_row( EXPORTING iv_index = CONV #( lv_index )
                                  CHANGING  cs_line  = <ls_data> ) .
        WHEN abap_true.
          UNASSIGN <ls_data>.
          CONTINUE.
        WHEN c_error.
          DELETE <lt_data> INDEX lv_index.
          RETURN.
      ENDCASE.
*--------------------------------------------------------------------*
      set_line_style( EXPORTING it_edit_fcat = lt_edit_fcat
                                iv_case      = c_insert
                      CHANGING  cs_line      = <ls_data> ).

      ASSIGN COMPONENT ac_stat_flg OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_stat>).
      IF <lv_stat> IS ASSIGNED.
        <lv_stat> = c_new. "NEW
      ENDIF.
      ASSIGN COMPONENT ac_status OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_icon>).
      IF <lv_icon> IS ASSIGNED.
        <lv_icon> = set_icon( <lv_stat> ).
      ENDIF.

    ENDDO.

    set_changed_status( abap_on ).
    arf_grid->refresh_table_display( is_stable    = VALUE #( col = abap_on row = abap_on ) ).
    arf_grid->set_current_cell_via_id( is_row_id  = VALUE #( index = lv_index ) ).

  ENDMETHOD.


  METHOD command_move_lines.

    FIELD-SYMBOLS : <lt_data> TYPE table.

    CHECK ap_data IS BOUND.
    ASSIGN ap_data->* TO <lt_data>.

    arf_grid->get_selected_rows( IMPORTING et_index_rows = DATA(lt_rows) ).
    DELETE lt_rows WHERE rowtype IS NOT INITIAL.
    IF lt_rows IS INITIAL.
      arf_grid->get_selected_cells_id( IMPORTING et_cells = DATA(lt_cell) ).
      lt_rows = VALUE #( ( index = VALUE #( lt_cell[ 1 ]-row_id OPTIONAL ) ) ).
    ENDIF.

    CASE iv_mode.
      WHEN c_move_up.   SORT lt_rows BY index ASCENDING.
      WHEN c_move_down. SORT lt_rows BY index DESCENDING.
    ENDCASE.


    DATA lp_data    TYPE REF TO data.
    DATA lv_add_idx TYPE i.

    LOOP AT lt_rows ASSIGNING FIELD-SYMBOL(<ls_rows>).
      lv_add_idx = SWITCH #( iv_mode WHEN c_move_up   THEN <ls_rows>-index - 1
                                     WHEN c_move_down THEN <ls_rows>-index + 1 ).

      CHECK lv_add_idx BETWEEN 1 AND lines( <lt_data> ).

      READ TABLE <lt_data> INDEX <ls_rows>-index ASSIGNING FIELD-SYMBOL(<ls_data>).
      CREATE DATA lp_data LIKE <ls_data>.
      lp_data->* = <ls_data>.

      DELETE <lt_data>                 INDEX <ls_rows>-index.
      INSERT lp_data->* INTO <lt_data> INDEX lv_add_idx.

      <ls_rows>-index = lv_add_idx.

      CLEAR : lv_add_idx.
      FREE lp_data.
    ENDLOOP.

    arf_grid->refresh_table_display( ).
    arf_grid->set_selected_rows( it_index_rows = lt_rows ).

  ENDMETHOD.


  METHOD COMMAND_REFRESH.

*-- Redefine Area ---------------------------------------------------*
* on_table_refresh( it_data ).
*--------------------------------------------------------------------*
    refresh_display_with_attr( ).

  ENDMETHOD.


  METHOD command_select_row.

    FIELD-SYMBOLS <lt_data> TYPE table.

    ASSIGN ap_data->* TO <lt_data>.
    CHECK <lt_data> IS ASSIGNED.

    CASE iv_mode.
      WHEN c_select. "select all
        arf_grid->set_selected_rows( it_index_rows = VALUE #( FOR <wa> IN <lt_data> INDEX INTO lv_index
                                                              ( index = lv_index ) ) ).
      WHEN c_deselect. "deselect all
        arf_grid->set_selected_rows( ).
    ENDCASE.

  ENDMETHOD.


  METHOD command_undo.

    FIELD-SYMBOLS : <lt_data> TYPE table.

    CHECK ap_data IS BOUND.
    ASSIGN ap_data->* TO <lt_data>.

    arf_grid->get_selected_rows( IMPORTING et_index_rows = DATA(lt_rows) ).
    DELETE lt_rows WHERE rowtype IS NOT INITIAL.
    IF lt_rows IS INITIAL.
      MESSAGE TEXT-009 TYPE c_success DISPLAY LIKE c_warning. "Select the line.
      RETURN.
    ENDIF.

    DATA(lt_edit_fcat) = VALUE lvc_t_fcat( FOR fcat IN at_fcat WHERE ( edit = abap_true ) ( fcat ) ).

    LOOP AT lt_rows INTO DATA(ls_rows).
      ASSIGN <lt_data>[ ls_rows-index ] TO FIELD-SYMBOL(<ls_data>).
      CHECK <ls_data> IS ASSIGNED.
*-- Redefine Area ---------------------------------------------------*
      CASE on_command_undo_row( iv_index = CONV #( ls_rows-index )
                                is_line  = <ls_data> ).
        WHEN abap_true.
          UNASSIGN <ls_data>. CLEAR ls_rows.
          CONTINUE.
        WHEN c_error.
          RETURN.
      ENDCASE.
*--------------------------------------------------------------------*
      ASSIGN COMPONENT ac_stat_flg OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_flag>).
      CASE <lv_flag>.
        WHEN c_delete.
          <lv_flag> = c_change. "Deletion -> change
          set_line_style( EXPORTING it_edit_fcat = lt_edit_fcat
                                    iv_index     = CONV #( ls_rows-index )
                          CHANGING  cs_line      = <ls_data> ).
          set_changed_status( abap_on ).
        WHEN c_trash.
          <lv_flag> = c_new. "trash -> new record
          set_line_style( EXPORTING it_edit_fcat = lt_edit_fcat
                                    iv_case      = c_insert
                                    iv_index     = CONV #( ls_rows-index )
                          CHANGING  cs_line      = <ls_data> ).
          set_changed_status( abap_on ).
        WHEN OTHERS.
          CONTINUE.
      ENDCASE.

      ASSIGN COMPONENT ac_status OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_icon>).
      IF <lv_icon> IS ASSIGNED.
        <lv_icon> = set_icon( c_recovery ).
      ENDIF.

      UNASSIGN: <lv_flag>, <ls_data>. CLEAR : ls_rows.
    ENDLOOP.

    arf_grid->refresh_table_display( is_stable = VALUE #( col = abap_on row = abap_on ) ).

  ENDMETHOD.


  method CONSTRUCTOR.
************************************************************************
* System       : SAP(S4HANA)
* Modules      : CA
* Class Name   : ZCL_CA_GRID_TOOL
* Method Name  : CONSTRUCTOR
* Method Desc. : Constructring Class
* Create Date  : 2025.01.14
* Create User  : Hyungwook-Her
************************************************************************
*                       Change History
* ---------  ----------  --------------  ------------------------------
* Chg. No    Chg. Date   Chg. User          Change Desc.
* ---------  ----------  --------------  ------------------------------
*
************************************************************************

    av_grid_name      = iv_grid_name.
    at_header         = get_screen_parm_info( ).
*    arf_excel_adapter = NEW #( ).
    at_toolbar_exclud = VALUE ui_functions(
      ( cl_gui_alv_grid=>mc_fc_check                 )
      ( cl_gui_alv_grid=>mc_fc_refresh               )
      ( cl_gui_alv_grid=>mc_fc_loc_cut               )
      ( cl_gui_alv_grid=>mc_fc_loc_copy              )
      ( cl_gui_alv_grid=>mc_fc_loc_paste             )
      ( cl_gui_alv_grid=>mc_fc_loc_paste_new_row     )
      ( cl_gui_alv_grid=>mc_fc_loc_undo              )
      ( cl_gui_alv_grid=>mc_fc_loc_paste             )
      ( cl_gui_alv_grid=>mc_fc_loc_append_row        )
      ( cl_gui_alv_grid=>mc_fc_loc_insert_row        )
      ( cl_gui_alv_grid=>mc_fc_loc_delete_row        )
      ( cl_gui_alv_grid=>mc_fc_loc_copy_row          )
      ( cl_gui_alv_grid=>mc_fc_print                 )
      ( cl_gui_alv_grid=>mc_fc_views                 )
      ( cl_gui_alv_grid=>mc_fc_view_grid             )
      ( cl_gui_alv_grid=>mc_fc_view_excel            )
      ( cl_gui_alv_grid=>mc_fc_view_crystal          )
      ( cl_gui_alv_grid=>mc_fc_call_xxl              )
      ( cl_gui_alv_grid=>mc_fc_word_processor        )
      ( cl_gui_alv_grid=>mc_fc_pc_file               )
      ( cl_gui_alv_grid=>mc_fc_send                  )
      ( cl_gui_alv_grid=>mc_fc_to_office             )
      ( cl_gui_alv_grid=>mc_fc_call_abc              )
      ( cl_gui_alv_grid=>mc_fc_expcrdesig            )
      ( cl_gui_alv_grid=>mc_fc_expcrtempl            )
      ( cl_gui_alv_grid=>mc_fc_html                  )
      ( cl_gui_alv_grid=>mc_fc_url_copy_to_clipboard )
      ( cl_gui_alv_grid=>mc_fc_graph                 )
      ( cl_gui_alv_grid=>mc_fc_info                  )
      ).
  endmethod.


  METHOD  conv_cur_amt_to_extr     .
    rv_ext_amount = |{ iv_cur_amount CURRENCY = iv_currency }|.
  ENDMETHOD .


  METHOD  conv_ext_amt_to_curr     .

    DATA: ls_bapireturn TYPE bapireturn,
          lv_amount     TYPE string,
          lv_separator  TYPE char01.

    CLEAR rv_cur_amount.

    lv_amount = replace( val = iv_ext_amount sub = SWITCH #( iv_user_format WHEN 'X' THEN zca01_comma ELSE zca01_dot ) with = space occ = 0 ).

    CHECK lv_amount IS NOT INITIAL.

    CALL FUNCTION 'BAPI_CURRENCY_CONV_TO_INT_31'
      EXPORTING
        currency             = iv_currency
        amount_external      = CONV bapicurx31-bapicurx( lv_amount )
        max_number_of_digits = 25
      IMPORTING
        amount_internal      = rv_cur_amount
        return               = ls_bapireturn.

    ASSERT ls_bapireturn IS INITIAL.

  ENDMETHOD .


  METHOD  create_dynamic_table     .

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
              DATA(lv_name) = cl_abap_typedescr=>describe_by_data( io_object )->get_relative_name( ).
              IF lv_name IS NOT INITIAL.
                lt_comp = VALUE #( ( name = lv_name
                                     type = CAST cl_abap_elemdescr( cl_abap_typedescr=>describe_by_name( lv_name ) ) ) ).
              ENDIF.

*            DATA(lt_tab) = cl_abap_typedescr=>describe_by_name( io_object )->get_ddic_object( ).
          ENDCASE.
        ENDIF.
*--------------------------------------------------------------------*
        IF it_fcat IS NOT INITIAL.
*--------------------------------------------------------------------*
          LOOP AT it_fcat INTO DATA(ls_fcat).
            CHECK ls_fcat-tech IS INITIAL.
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

  ENDMETHOD .


  METHOD  create_table_use_ddic  .

    DATA: lt_columns TYPE SORTED TABLE OF fieldnames WITH UNIQUE KEY fieldname,
          lt_fcat    TYPE lvc_t_fcat.

    SELECT SINGLE FROM dd02l
      FIELDS @abap_true AS valid WHERE tabname = @iv_name INTO @DATA(lv_valid).
    CHECK lv_valid IS NOT INITIAL.

    CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
      EXPORTING
        i_structure_name       = iv_name
      CHANGING
        ct_fieldcat            = lt_fcat
      EXCEPTIONS
        inconsistent_interface = 1
        program_error          = 2
        OTHERS                 = 3.

    CHECK lt_fcat IS NOT INITIAL.

    TRY.
        IF it_columns IS NOT INITIAL.
          lt_columns = CORRESPONDING #( it_columns DISCARDING DUPLICATES ).
          lt_fcat = FILTER #( lt_fcat IN lt_columns WHERE fieldname = fieldname ).
        ENDIF.
      CATCH cx_root.
        EXIT.
    ENDTRY.

    cl_alv_table_create=>create_dynamic_table( EXPORTING
                                                 it_fieldcatalog           = lt_fcat
                                               IMPORTING
                                                 ep_table                  = rp_data
                                               EXCEPTIONS
                                                 generate_subpool_dir_full = 1
                                                 OTHERS                    = 2 ).


  ENDMETHOD .


  METHOD data_changed_process.

    DATA: lt_edit_fcat   TYPE lvc_t_fcat,
          lt_return      TYPE tt_return,
          lv_status_icon TYPE iconname.

    FIELD-SYMBOLS : <lt_rows>   TYPE table,
                    <lt_return> TYPE bapiret2_t.

    ASSIGN crf_data_changed->mp_mod_rows->* TO <lt_rows>.
    DATA(lt_modi) = crf_data_changed->mt_mod_cells.

    LOOP AT lt_modi ASSIGNING FIELD-SYMBOL(<key>) GROUP BY ( row_id = <key>-row_id
                                                             tabix  = <key>-tabix ) INTO DATA(ls_grp).
      ASSIGN <lt_rows>[ ls_grp-tabix ] TO FIELD-SYMBOL(<ls_rows>).

*// 라인 상태에 따라 기초 상태값, 상태 아이콘 업데이트
      ASSIGN COMPONENT ac_stat_flg OF STRUCTURE <ls_rows> TO FIELD-SYMBOL(<lv_stat_flg>).
      ASSIGN COMPONENT ac_err_flg  OF STRUCTURE <ls_rows> TO FIELD-SYMBOL(<lv_err_flg>).
      CLEAR <lv_err_flg>.

*// 임의로 추가된 신규라인의 경우 신규라인 속성 세팅
      IF <lv_stat_flg> IS INITIAL.
        IF lt_edit_fcat IS INITIAL.
          lt_edit_fcat = VALUE lvc_t_fcat( FOR fcat IN at_fcat WHERE ( edit = abap_true ) ( fcat ) ).
        ENDIF.
        <lv_stat_flg> = c_new.
        set_line_style( EXPORTING it_edit_fcat = lt_edit_fcat
                                  iv_case      = c_insert
                                  iv_index     = ls_grp-tabix
                         CHANGING cs_line      = <ls_rows> ).
      ENDIF.

*// 셀 변경으로 인항 상태아이콘 및 상태값 업데이트
      CASE <lv_stat_flg>.
        WHEN c_new OR c_upload OR "신규인 경우, 값을 변경해도 신규상태 유지
             c_change.            "이미 변경상태인 경우, 상태 아이콘만 변경
          lv_status_icon = set_icon( <lv_stat_flg> ).
        WHEN OTHERS.
          lv_status_icon = set_icon( c_change ).
          _l_modi_cell ac_stat_flg c_change.
      ENDCASE.

      ASSIGN COMPONENT ac_return OF STRUCTURE <ls_rows> TO <lt_return>.
*// 셀 단위 로직 처리 수행
      LOOP AT GROUP ls_grp ASSIGNING FIELD-SYMBOL(<ls_cell>).
        DELETE <lt_return> WHERE field = <ls_cell>-fieldname. "변경된값은 이전 에러가 있는경우 초기화처리

        ASSIGN COMPONENT <ls_cell>-fieldname OF STRUCTURE <ls_rows> TO FIELD-SYMBOL(<lv_val>).
*--Redefine area-----------------------------------------------------*
        on_evt_data_changed_by_cell( EXPORTING er_data_changed = crf_data_changed
                                               e_row           = <ls_rows>
                                               e_s_modi        = <ls_cell>
                                               e_value         = <lv_val>
                                     IMPORTING i_err_flg       = <lv_err_flg>
                                               i_err_msg       = DATA(lv_msg) ).
*--------------------------------------------------------------------*
      ENDLOOP.

*// 멀티 메시지 업데이트
      IF as_event_list-use_multi_error IS NOT INITIAL.
        IF <lv_err_flg> IS NOT INITIAL.
          "사용자 에러 멀티메시지테이블에 추가
          set_multi_message( EXPORTING it_return = VALUE #( ( type    = c_error
                                                              message = lv_msg
                                                              field   = <ls_cell>-fieldname
                                                              row     = <ls_cell>-row_id ) )
                              CHANGING cs_line   = <ls_rows> ).
        ENDIF.
        "ERROR 프로토콜 멀티메시지테이블에 추가
        set_multi_message( EXPORTING it_return   = VALUE #( FOR wa IN crf_data_changed->mt_protocol WHERE ( row_id = ls_grp-row_id )
                                                            ( type       = wa-msgty
                                                              id         = wa-msgid
                                                              number     = wa-msgno
                                                              message_v1 = wa-msgv1
                                                              message_v2 = wa-msgv2
                                                              message_v3 = wa-msgv3
                                                              message_v4 = wa-msgv4
                                                              row        = wa-row_id
                                                              field      = wa-fieldname ) )
                            CHANGING cs_line     = <ls_rows> ).
        IF <lt_return> IS NOT INITIAL.
          MESSAGE TEXT-020 TYPE c_success DISPLAY LIKE c_error. "Error occurred. double-click the status icon to check.
        ENDIF.
        _l_modi_cell ac_return <lt_return>.
      ENDIF.

      "에러테이블 또는 프로토콜 테이블에 에러가 존재할경우 에러상태 업데이트
      IF <lt_return> IS NOT INITIAL OR crf_data_changed->mt_protocol IS NOT INITIAL.
        <lv_err_flg> = abap_true.
      ENDIF.

      "에러상태에 따라 상태 아이콘 업데이트
      IF <lv_err_flg> IS NOT INITIAL.
        lv_status_icon = set_icon( COND #( WHEN as_event_list-use_multi_error IS INITIAL THEN c_error ELSE c_multerr ) ).
      ENDIF.

      _l_modi_cell: ac_err_flg  <lv_err_flg>,
                    ac_status   lv_status_icon.

      UNASSIGN: <lv_stat_flg>, <lt_return>, <lv_err_flg>.
      CLEAR : ls_grp.
    ENDLOOP.

*    IF as_event_list-multi_error IS NOT INITIAL.
*      CLEAR crf_data_changed->mt_protocol.
*    ENDIF.

  ENDMETHOD.


  METHOD  determine_decimals       .



    DATA: lv_separator TYPE char01.

    lv_separator = SWITCH #( iv_user_format WHEN 'X' THEN zca01_dot ELSE zca01_comma ).

    DATA(lv_off) = ( find( val = iv_value sub = lv_separator ) + 1 ).
    IF lv_off > 1.
      rv_decimals = strlen( iv_value+lv_off ).
    ENDIF.


  ENDMETHOD .


  METHOD  dynamic_sql              .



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

  ENDMETHOD .


  METHOD evt_alv_button_click.
    on_evt_alv_button_click( es_col_id = es_col_id
                             es_row_no = es_row_no ).
  ENDMETHOD.


  METHOD evt_data_changed.

    set_changed_status( abap_on ).

    IF as_event_list-no_use_int_changed IS INITIAL.  "skip internal data changed process
      data_changed_process( CHANGING crf_data_changed = er_data_changed ).
    ENDIF.

*--Redefine area-----------------------------------------------------*
    on_evt_data_changed( er_data_changed = er_data_changed
                         e_onf4          = e_onf4
                         e_onf4_before   = e_onf4_before
                         e_onf4_after    = e_onf4_after
                         e_ucomm         = e_ucomm  ).
*--------------------------------------------------------------------*
  ENDMETHOD.


  METHOD evt_data_changed_finished.
    on_evt_data_changed_finished(
      e_modified    = e_modified                    " Modified
      et_good_cells = et_good_cells                 " ALV Control: Table of Modified Cells for the Application
    ).
  ENDMETHOD.


  METHOD evt_double_click.

    FIELD-SYMBOLS : <lt_data>   TYPE table,
                    <lt_return> TYPE bapiret2_t.
    ASSIGN ap_data->* TO <lt_data>.

    TRY.
        IF as_event_list-use_multi_error IS NOT INITIAL.
          IF e_column = ac_status.
            ASSIGN COMPONENT ac_return OF STRUCTURE <lt_data>[ e_row-index ] TO <lt_return>.
            IF <lt_return> IS ASSIGNED.
              show_multi_message( <lt_return> ).
            ENDIF.
            RETURN.
          ENDIF.
        ENDIF.

      CATCH cx_root INTO DATA(lrf_root).
        MESSAGE lrf_root->get_text( ) TYPE 'S' DISPLAY LIKE 'E'.
        RETURN.
    ENDTRY.

    on_evt_double_click(
      e_row     = e_row                     " Line ID
      e_column  = e_column                  " Column Name
      es_row_no = es_row_no                 " Numeric Row ID
    ).
  ENDMETHOD.


  method EVT_DROP_EXTERNAL_FILES.
  endmethod.


  METHOD evt_hotspot_click.
    on_evt_hotspot_click(
      e_row_id    = e_row_id         " Row ID
      e_column_id = e_column_id      " Column ID
      es_row_no   = es_row_no        " Numeric Row ID
    ).
  ENDMETHOD.


  METHOD evt_onf1.
    on_evt_onf1(
      e_fieldname   = e_fieldname      " Field name
      es_row_no     = es_row_no        " Line ID
      er_event_data = er_event_data    " Event Data
    ).
  ENDMETHOD.


  METHOD evt_onf4.

    FIELD-SYMBOLS : <lt_modi>  TYPE lvc_t_modi,
                    <lt_entry> TYPE table.

    on_evt_onf4( EXPORTING e_fieldname   = e_fieldname      " Field name
                           e_fieldvalue  = e_fieldvalue     " ALV Control: Cell Content
                           es_row_no     = es_row_no        " Line ID
                           er_event_data = er_event_data    " Event Data
                           et_bad_cells  = et_bad_cells     " Incorrect Cells
                           e_display     = e_display        " Display Only
                 IMPORTING ip_entry      = DATA(lp_data)
                           it_field_tab  = DATA(lt_field_tab)
                           iv_retfield   = DATA(lv_retfield) ).
    CHECK lp_data IS BOUND.

    er_event_data->m_event_handled = abap_true.

    ASSIGN lp_data->* TO <lt_entry>.

    CHECK <lt_entry> IS ASSIGNED.

*    e_fieldvalue = yhhw_common_util=>f4_help( iv_fname     = COND #( WHEN lv_retfield IS INITIAL THEN e_fieldname ELSE lv_retfield )
*                                              iv_display   = e_display
*                                              it_field_tab = lt_field_tab
*                                              it_entry     = <lt_entry> ).
    CHECK e_fieldvalue IS NOT INITIAL.

    ASSIGN er_event_data->m_data->* TO <lt_modi>.
    <lt_modi> = VALUE #( ( row_id     = es_row_no-row_id
                           fieldname  = e_fieldname
                           value      = e_fieldvalue ) ).

  ENDMETHOD.


  METHOD evt_on_double_click .
    EXIT.
  ENDMETHOD .


  METHOD evt_on_sapevent.
    on_sapevent(
      iv_action      = action
      iv_frame       = frame
      iv_getdata     = getdata
      it_postdata    = postdata
      it_query_table = query_table ).
  ENDMETHOD.


  METHOD evt_subtotal_text.
    on_evt_subtotal_text(
      es_subtottxt_info = es_subtottxt_info  " Total Text Element Default
      ep_subtot_line    = ep_subtot_line     " Subtotal Line
      e_event_data      = e_event_data       " Subtotal Text in Data Container
    ).
  ENDMETHOD.


  METHOD evt_toolbar.

    IF as_button IS NOT INITIAL.
      set_toolbar_button( EXPORTING is_button   = as_button
                          CHANGING  crf_object  = e_object ).
    ENDIF.
    on_evt_toolbar(
      e_object      = e_object         " Toolbar Object
      e_interactive = e_interactive    " Interactive Call
    ).
  ENDMETHOD.


  METHOD evt_top_of_page.

    IF arf_html IS NOT BOUND.
      arf_html = NEW cl_gui_html_viewer( parent = arf_con_head ).
      arf_html->set_registered_events( VALUE #( ( eventid    = arf_html->m_id_sapevent
                                                  appl_event = abap_true ) ) ).
      SET HANDLER evt_on_sapevent FOR arf_html.
    ENDIF.

    arf_docu->html_control = arf_html.

    set_header_display( ).

  ENDMETHOD.


  METHOD evt_user_command.
************************************************************************
* System       : SAP(S4HANA)
* Modules      : CA
* Class Name   : ZCL_CA_GRID_TOOL
* Method Name  : EVT_USER_COMMAND
* Method Desc. : Event trigging for User command
* Create Date  : 2025.01.15
* Create User  : Hyungwook-Her
************************************************************************
*                       Change History
* ---------  ----------  --------------  ------------------------------
* Chg. No    Chg. Date   Chg. User          Change Desc.
* ---------  ----------  --------------  ------------------------------
*
************************************************************************

*-- Redefine Area ---------------------------------------------------*
    DATA(lv_skip) = on_evt_user_command( e_ucomm ).
*--------------------------------------------------------------------*
    CHECK lv_skip IS INITIAL.

    CASE e_ucomm.
      WHEN ac_f_change_toggle.
        av_change_mode = COND #( WHEN av_change_mode IS INITIAL THEN abap_on
                                                                ELSE abap_off ).
        refresh_display_with_attr( ).
      WHEN ac_f_display.
        IF av_change_mode = abap_off.
          EXIT.
        ELSE.
          av_change_mode = abap_off.
          refresh_display_with_attr( ).
        ENDIF.
      WHEN ac_f_change.
        IF av_change_mode = abap_on.
          EXIT.
        ELSE.
          av_change_mode = abap_on.
          refresh_display_with_attr( ).
        ENDIF.
      WHEN ac_f_refresh.
        command_refresh( ).

      WHEN ac_f_insert_row.
        command_insert_row( ).

      WHEN ac_f_multi_insert.
        command_insert_row( CONV #( as_button-multi_insert_num ) ).

      WHEN ac_f_delete_row.
        command_delete_row( ).

      WHEN ac_f_select_all.
        command_select_row( c_select ).

      WHEN ac_f_deselect_all.
        command_select_row( c_deselect ).

      WHEN ac_f_undo.
        command_undo( ).

*      WHEN ac_f_download.
*        command_download( ).
*
*      WHEN ac_f_upload.
*        command_upload( ).

      WHEN ac_f_move_up.
        command_move_lines( c_move_up ).

      WHEN ac_f_move_down.
        command_move_lines( c_move_down ).

    ENDCASE.

  ENDMETHOD.


  METHOD  export_web_object        .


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
          MESSAGE s021 DISPLAY LIKE zca01_error.
          RETURN. "File path is too long. Please indicate another short file path.
        ENDIF.

        CALL FUNCTION 'DOWNLOAD_WEB_OBJECT'
          EXPORTING
            key         = lv_key
            destination = lv_destination
          IMPORTING
            rc          = rv_subrc
          EXCEPTIONS
            OTHERS      = 1.
        IF rv_subrc IS NOT INITIAL.
          rv_subrc = sy-subrc.
          MESSAGE s022 DISPLAY LIKE zca01_error.
          RETURN. "file transfer failed.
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

  ENDMETHOD .


  METHOD  f4_help                  .


    DATA: lt_return TYPE TABLE OF ddshretval,
          lt_dselc  TYPE TABLE OF dselc,
          lv_off    TYPE i.

    FIELD-SYMBOLS <lt_entry> TYPE table.

    ASSIGN it_entry TO <lt_entry>.

    CHECK <lt_entry> IS ASSIGNED.

    IF iv_with_str IS NOT INITIAL.
      IF it_field_tab IS INITIAL.
        cl_salv_table=>factory( IMPORTING r_salv_table   = DATA(lrf_salv)
                                CHANGING  t_table        = <lt_entry> ).
        it_field_tab = CORRESPONDING #( cl_salv_controller_metadata=>get_lvc_fieldcatalog(
                                          r_columns      = lrf_salv->get_columns( )
                                          r_aggregations = lrf_salv->get_aggregations( ) ) ).
      ENDIF.

      LOOP AT it_field_tab ASSIGNING FIELD-SYMBOL(<ls_dfies>).
        <ls_dfies>-offset     = lv_off.
        <ls_dfies>-intlen     = <ls_dfies>-intlen * 2.
        <ls_dfies>-outputlen  = <ls_dfies>-intlen.
        lv_off               += <ls_dfies>-intlen.
        APPEND VALUE #( fldname   = <ls_dfies>-fieldname
                        dyfldname = <ls_dfies>-fieldname ) TO lt_dselc.
      ENDLOOP.
    ENDIF.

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
        dynpfld_mapping = lt_dselc
      EXCEPTIONS
        parameter_error = 1
        no_values_found = 2
        OTHERS          = 3.
    CHECK lt_return IS NOT INITIAL.

    IF es_str IS SUPPLIED.
      LOOP AT lt_return INTO DATA(ls_return).
        ASSIGN COMPONENT ls_return-fieldname OF STRUCTURE es_str TO FIELD-SYMBOL(<lv_val>).
        IF <lv_val> IS ASSIGNED.
          <lv_val> = ls_return-fieldval.  UNASSIGN <lv_val>.
        ENDIF.
      ENDLOOP.
    ELSE.
      rv_value = lt_return[ 1 ]-fieldval.
    ENDIF.

  ENDMETHOD .


  METHOD  f4_help_use_chktab       .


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



  ENDMETHOD .


  METHOD  f4_help_use_ddic         .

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

  ENDMETHOD .


  METHOD f4_help_use_table.

    DATA: lt_return TYPE TABLE OF ddshretval,
          lt_dselc  TYPE TABLE OF dselc,
          lp_data   TYPE REF TO data,

          lv_cond   TYPE string,
          lv_off    TYPE i.

    FIELD-SYMBOLS <lt_entry> TYPE table.

*-- Create dynamic entry table
    DATA(lp_tabl) = zcl_ca_grid_tool=>create_table_use_ddic( iv_name = iv_tabname
                                                        it_columns = CORRESPONDING #( it_field_tab ) ).
    CHECK lp_tabl IS BOUND.

    ASSIGN lp_tabl->* TO <lt_entry>.


*-- Set Search help layout
    IF iv_with_str IS INITIAL.
      CLEAR it_field_tab.
    ELSE.
      IF it_field_tab IS INITIAL.
        cl_salv_table=>factory( IMPORTING r_salv_table   = DATA(lrf_salv)
                                CHANGING  t_table        = <lt_entry> ).
        it_field_tab = CORRESPONDING #( cl_salv_controller_metadata=>get_lvc_fieldcatalog(
                                          r_columns      = lrf_salv->get_columns( )
                                          r_aggregations = lrf_salv->get_aggregations( ) ) ).
      ENDIF.

      LOOP AT it_field_tab ASSIGNING FIELD-SYMBOL(<ls_dfies>).
        <ls_dfies>-offset     = lv_off.
        <ls_dfies>-intlen     = <ls_dfies>-intlen * 2.
        <ls_dfies>-outputlen  = <ls_dfies>-intlen.
        lv_off               += <ls_dfies>-intlen.
        APPEND VALUE #( fldname   = <ls_dfies>-fieldname
                        dyfldname = <ls_dfies>-fieldname ) TO lt_dselc.
      ENDLOOP.
    ENDIF.

*-- Set Condition
    lv_cond   = REDUCE #( INIT cond = VALUE #( )
                          FOR wa IN it_filter INDEX INTO _index
                          LET _cond = |{ wa-shlpfield } = '{ wa-shlpvalue }'|
                          IN
                          NEXT
                          cond = SWITCH #( _index WHEN 1 THEN _cond
                                                         ELSE cond && | AND { _cond }| ) ).
*-- Call dynamic query
    TRY.
        SELECT FROM (iv_tabname) FIELDS *
          WHERE (lv_cond)
          INTO CORRESPONDING FIELDS OF TABLE @<lt_entry> UP TO @iv_max_rows ROWS.
        SORT <lt_entry>.
      CATCH cx_root INTO DATA(lrf_root).
        MESSAGE lrf_root->get_text( ) TYPE 'S' DISPLAY LIKE 'E'.
        RETURN.
    ENDTRY.

*-- Call search help function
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
        dynpfld_mapping = lt_dselc
      EXCEPTIONS
        parameter_error = 1
        no_values_found = 2
        OTHERS          = 3.
    CHECK lt_return IS NOT INITIAL.

*-- Assign return value
    IF es_str IS SUPPLIED.
      LOOP AT lt_return INTO DATA(ls_return).
        ASSIGN COMPONENT ls_return-fieldname OF STRUCTURE es_str TO FIELD-SYMBOL(<lv_val>).
        IF <lv_val> IS ASSIGNED.
          <lv_val> = ls_return-fieldval.  UNASSIGN <lv_val>.
        ENDIF.
      ENDLOOP.
    ELSE.
      rv_value = lt_return[ 1 ]-fieldval.
    ENDIF.

  ENDMETHOD.


  METHOD  file_open_dialog         .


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

  ENDMETHOD .


  METHOD  file_save_dialog         .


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

  ENDMETHOD .


  METHOD  get_bdc_recording_data   .




    IF iv_qid IS INITIAL.
      SELECT SINGLE FROM apqi
        FIELDS MAX( qid )
        WHERE groupid = @iv_groupid INTO @iv_qid.
    ENDIF.

    CHECK iv_qid IS NOT INITIAL.

    CALL FUNCTION 'BDC_OBJECT_READ'
      EXPORTING
        queue_id         = iv_qid
      TABLES
        dynprotab        = rt_bdcdata
      EXCEPTIONS
        not_found        = 1
        system_failure   = 2
        invalid_datatype = 3
        OTHERS           = 4.
  ENDMETHOD .


  METHOD  get_ca_code_value        .

    CHECK iv_cd_class IS NOT INITIAL.

*    IF iv_cd_code IS SUPPLIED.
*      SELECT SINGLE FROM zcaddl_code_master
*        FIELDS *
*        WHERE cd_class  EQ @iv_cd_class
*          AND cd_code   EQ @( CONV zeca_cdcode( iv_cd_code ) )
*          AND lvorm     IN ( @iv_include_del, @space ) INTO CORRESPONDING FIELDS OF @rs_master.
*    ELSE.
*      SELECT FROM zcaddl_code_master
*        FIELDS *
*        WHERE cd_class  EQ @iv_cd_class
*          AND lvorm     IN ( @iv_include_del, @space ) INTO CORRESPONDING FIELDS OF TABLE @et_master.
*    ENDIF.


  ENDMETHOD .


  method GET_CHANGED_STATUS.
    RV_CHANGED = AV_CHANGED.
  endmethod.


  METHOD  get_domain_text      .

    SELECT SINGLE FROM dd07v FIELDS ddtext
      WHERE domname     = @iv_domain
        AND ddlanguage  = @iv_langu
        AND domvalue_l  = @iv_value INTO @rv_text.


  ENDMETHOD .


  METHOD  get_domain_value         .

    SELECT FROM dd07v FIELDS *
      WHERE domname     = @iv_domain
        AND ddlanguage  = @iv_langu INTO CORRESPONDING FIELDS OF TABLE @rt_values.

  ENDMETHOD .


  METHOD  get_fieldcatalog         .



    DATA: lrf_salv TYPE REF TO cl_salv_table,
          lt_ddic  TYPE ddfields.

    TRY.

        IF io_object IS SUPPLIED.
          CASE cl_abap_datadescr=>get_data_type_kind( io_object ).
*--------------------------------------------------------------------*
            WHEN 'u' OR 'v'.  "flat str or deep str.
*--------------------------------------------------------------------*
              lt_ddic = cl_salv_data_descr=>read_structdescr( CAST cl_abap_structdescr( cl_abap_structdescr=>describe_by_data( io_object ) ) ).


*--------------------------------------------------------------------*
            WHEN 'h'. "Internal table
*--------------------------------------------------------------------*
              cl_salv_table=>factory( IMPORTING r_salv_table   = lrf_salv
                                      CHANGING  t_table        = io_object ).

            WHEN 'l'. "Data ref.
              IF io_object IS NOT BOUND. EXIT. ENDIF.
              CASE cl_abap_structdescr=>describe_by_data_ref( io_object )->kind.
*--------------------------------------------------------------------*
                WHEN 'T'. "Ref. table type
*--------------------------------------------------------------------*
                  cl_salv_table=>factory( IMPORTING r_salv_table   = lrf_salv
                                          CHANGING  t_table        = io_object->* ).

*--------------------------------------------------------------------*
                WHEN 'S'. "Ref. structure type
*--------------------------------------------------------------------*
                  lt_ddic = cl_salv_data_descr=>read_structdescr( CAST cl_abap_structdescr( cl_abap_structdescr=>describe_by_data_ref( io_object ) ) ).
              ENDCASE.
            WHEN OTHERS.
              EXIT.
          ENDCASE.

          IF lrf_salv IS BOUND.
            rt_fcat = cl_salv_controller_metadata=>get_lvc_fieldcatalog( r_columns      = lrf_salv->get_columns( )
                                                                         r_aggregations = lrf_salv->get_aggregations( ) ).
          ENDIF.

          IF lt_ddic IS NOT INITIAL.
            rt_fcat = CORRESPONDING #( lt_ddic MAPPING col_pos    = position
                                                       coltext    = reptext
                                                       ref_field  = reffield
                                                       ref_table  = reftable
                                                       edit_mask  = mask ).
          ENDIF.

*--------------------------------------------------------------------*
        ELSEIF iv_tabname IS NOT INITIAL. "SAP Table name
*--------------------------------------------------------------------*
          SELECT SINGLE FROM dd02l
            FIELDS @abap_true AS valid WHERE tabname = @iv_tabname INTO @DATA(lv_valid).
          IF lv_valid IS NOT INITIAL.
            CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
              EXPORTING
                i_structure_name       = iv_tabname
              CHANGING
                ct_fieldcat            = rt_fcat
              EXCEPTIONS
                inconsistent_interface = 1
                program_error          = 2
                OTHERS                 = 3.
          ENDIF.
        ENDIF.

      CATCH cx_root.
        EXIT.
    ENDTRY.
  ENDMETHOD .


  METHOD get_grid.

    rrf_grid ?= arf_grid.

  ENDMETHOD.


  METHOD  get_header_text          .

    TRY.
        SELECT SINGLE FROM dd04t FIELDS ddtext WHERE rollname   = @( cl_abap_typedescr=>describe_by_data( iv_field )->get_relative_name( ) )
                                                 AND ddlanguage = @sy-langu INTO @rv_text.
      CATCH cx_root.
        EXIT.
    ENDTRY.

  ENDMETHOD .


  METHOD  get_max_value            .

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

  ENDMETHOD .


  METHOD  get_message_from_class   .
    TRY.
        MESSAGE ID      iv_msgid
                TYPE    zca01_success
                NUMBER  iv_msgno
                WITH    iv_msg_v1
                        iv_msg_v2
                        iv_msg_v3
                        iv_msg_v4 INTO rv_message.
      CATCH cx_root.
        RETURN.
    ENDTRY.

  ENDMETHOD .


  METHOD  get_period_rangetab      .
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
    IF check_date( iv_fr ) IS NOT INITIAL.
      RETURN.
    ENDIF.

    IF check_date( iv_to ) IS NOT INITIAL.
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


  ENDMETHOD .


  method GET_SCREEN_PARM_INFO.
  endmethod.


  METHOD  get_scrtext_m            .

    DATA:
      lt_dd04t TYPE STANDARD TABLE OF dd04t.


    CALL FUNCTION 'DD_DTEL_GET'
      EXPORTING
        langu         = sy-langu
        roll_name     = iv_rollname
      TABLES
        dd04t_tab_a   = lt_dd04t
      EXCEPTIONS
        illegal_value = 1
        OTHERS        = 2.

    IF sy-subrc <> 0.
      CLEAR rv_scrtext_m.
    ELSE.
      LOOP AT lt_dd04t INTO DATA(ls_dd04t).
        rv_scrtext_m = ls_dd04t-scrtext_m.
        EXIT.
      ENDLOOP.
    ENDIF.


  ENDMETHOD .


  METHOD  get_system_callstack     .



    CALL FUNCTION 'SYSTEM_CALLSTACK'
      EXPORTING
        max_level    = iv_max_level
      IMPORTING
        callstack    = rt_callstack
        et_callstack = et_callstack.

  ENDMETHOD .


  METHOD  get_system_message       .

    CHECK sy-msgid IS NOT INITIAL.

    IF iv_show_message IS INITIAL.
      MESSAGE ID      sy-msgid
              TYPE    sy-msgty
              NUMBER  sy-msgno
              WITH    sy-msgv1
                      sy-msgv2
                      sy-msgv3
                      sy-msgv4 INTO rv_message.
    ELSE.
      MESSAGE ID      sy-msgid
              TYPE    sy-msgty
              NUMBER  sy-msgno
              WITH    sy-msgv1
                      sy-msgv2
                      sy-msgv3
                      sy-msgv4.
    ENDIF.
  ENDMETHOD .


  METHOD  get_timestamp            .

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

  ENDMETHOD .


  METHOD  get_value_size           .

    TRY .
        DATA(lv_xstr) = cl_abap_conv_codepage=>create_out( )->convert( iv_value ). "CONVERT OUT ENCODING UTF-8
        rv_size = xstrlen( lv_xstr ).
      CATCH cx_root.
        RETURN.
    ENDTRY.

  ENDMETHOD .


  METHOD  keep_corresponding   .

    TRY.
        CASE cl_abap_datadescr=>get_data_type_kind( cs_target ) .
          WHEN cl_abap_typedescr=>typekind_struct1 OR cl_abap_typedescr=>typekind_struct2.
*            cl_abap_corresponding=>create(
*                source       = is_source
*                destination  = cs_target
*                mapping      = VALUE #( FOR wa IN cl_abap_struct_utilities=>filled_components( cs_target )
*                                       ( level = 0 kind = 2 srcname = wa-name dstname = wa-name ) )
*                                        )->execute( EXPORTING source      = is_source
*                                                     CHANGING destination = cs_target ).
          WHEN OTHERS.
            EXIT.
        ENDCASE.
      CATCH cx_root INTO DATA(lo_root).
        MESSAGE lo_root->get_text( ) TYPE zca01_success DISPLAY LIKE zca01_error.
    ENDTRY.

  ENDMETHOD .


  METHOD  last_day_of_months       .

    CHECK check_date( iv_date ) IS INITIAL.

    CALL FUNCTION 'RP_LAST_DAY_OF_MONTHS'
      EXPORTING
        day_in            = iv_date
      IMPORTING
        last_day_of_month = rv_last_date
      EXCEPTIONS
        day_in_no_date    = 1
        OTHERS            = 2.

  ENDMETHOD .


  METHOD  multi_lock               .

    TYPES: BEGIN OF ts_info.
             INCLUDE TYPE rsscr.
             INCLUDE TYPE selopt.
    TYPES:   desc       TYPE ddtext,
             tabname    TYPE tabname,
             fieldname  TYPE fieldname,
             convexit   TYPE convexit,
             obligatory TYPE abap_bool,
             radiogroup TYPE abap_bool,
             no_display TYPE abap_bool,
             chk_box    TYPE abap_bool,
           END OF ts_info,
           tt_info TYPE TABLE OF ts_info WITH NON-UNIQUE SORTED KEY sort_fld COMPONENTS name kind.

    TYPES: BEGIN OF typ_lock,
             mandt   TYPE mandt,
             tabname TYPE tabname,
             prc_grp TYPE char10,
             key_fld TYPE fieldname,
             fld_len TYPE n LENGTH 2,
             kind    TYPE char01,
             scr_fld TYPE fieldname,
           END OF typ_lock.

    DATA: lt_lock TYPE TABLE OF typ_lock,
          lt_info TYPE tt_info,
          lt_data TYPE TABLE OF typ_lock.

    DATA: lt_comp TYPE cl_abap_structdescr=>component_table.

    DATA: lp_sref   TYPE REF TO data,
          lp_dref_f TYPE REF TO data,
          lp_dref_t TYPE REF TO data.

    FIELD-SYMBOLS : <ls_lock_line> TYPE any,
                    <lt_lock_s>    TYPE table,
                    <lt_lock_t>    TYPE table,

                    <lv_key_val>   TYPE any,
                    <lv_scr_val>   TYPE any.

    IF it_info IS INITIAL.
*      get_screen_parm_info( IMPORTING et_info = lt_info ).
    ELSE.
      lt_info = CORRESPONDING #( it_info ).
    ENDIF.

    IF it_lock IS NOT INITIAL.
      lt_lock = CORRESPONDING #( it_lock ).
    ENDIF.

    CHECK lt_lock IS NOT INITIAL.

    LOOP AT lt_lock ASSIGNING FIELD-SYMBOL(<grp1>) GROUP BY ( tabname = <grp1>-tabname
                                                              prc_grp = <grp1>-prc_grp ) INTO DATA(ls_prc_grp).

      lt_data = VALUE #( FOR _prc IN GROUP ls_prc_grp ( _prc ) ).

      lt_comp = VALUE #( BASE lt_comp
                        ( name = 'TABNAME'
                          type = cl_abap_elemdescr=>get_c( CONV #( 16 ) ) )
                        ( name = 'PRC_GRP'
                          type = cl_abap_elemdescr=>get_c( CONV #( 4 ) ) ) ).

      lt_comp = VALUE #( BASE lt_comp
                        FOR _data IN lt_data
                        ( name = _data-key_fld
                          type = cl_abap_elemdescr=>get_c( CONV #( _data-fld_len ) ) ) ).

      DATA(lrf_str) = cl_abap_structdescr=>create( lt_comp ).

      IF lrf_str IS BOUND.
        DATA(lrf_tab) = cl_abap_tabledescr=>create( lrf_str ).

        CREATE DATA lp_sref TYPE HANDLE lrf_str.
        ASSIGN lp_sref->* TO <ls_lock_line>.

      ENDIF.

      IF lrf_tab IS BOUND.
        CREATE DATA lp_dref_f TYPE HANDLE lrf_tab.
        ASSIGN lp_dref_f->* TO <lt_lock_s>.

        CREATE DATA lp_dref_t TYPE HANDLE lrf_tab.
        ASSIGN lp_dref_t->* TO <lt_lock_t>.

      ENDIF.

      LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<grp2>) GROUP BY <grp2>-kind ASCENDING INTO DATA(lv_kind).

        CASE lv_kind.
          WHEN 'P'.
            LOOP AT GROUP lv_kind INTO DATA(ls_data).
              DATA(ls_scr) = VALUE #( lt_info[ KEY sort_fld COMPONENTS name = ls_data-scr_fld
                                                                       kind = lv_kind ] ).
              ASSIGN COMPONENT ls_data-key_fld OF STRUCTURE <ls_lock_line> TO <lv_key_val>.
              IF <lv_key_val> IS ASSIGNED.
                <lv_key_val> = ls_scr-low(ls_data-fld_len).
              ELSE.
*                RV_SUBRC = 3.
                RETURN.
              ENDIF.

              UNASSIGN <lv_key_val>. CLEAR : ls_scr, ls_data.
            ENDLOOP.

            APPEND <ls_lock_line> TO <lt_lock_s>. CLEAR <ls_lock_line>.

          WHEN 'S'.
            LOOP AT GROUP lv_kind INTO ls_data.
              DATA(lt_scr) = FILTER #( lt_info USING KEY sort_fld WHERE name = CONV #( ls_data-scr_fld )
                                                                    AND kind = lv_kind ).
              IF lt_scr IS NOT INITIAL.
                LOOP AT lt_scr INTO ls_scr.
                  DATA(ls_range) = VALUE rsdsselopt( sign   = ls_scr-sign
                                                     option = ls_scr-option ).
                  CASE ls_range(3).
                    WHEN 'IEQ'.
                      ls_range-low = ls_scr-low.
                  ENDCASE.

                  IF <lt_lock_s> IS INITIAL.
                    INSERT INITIAL LINE INTO TABLE <lt_lock_t> ASSIGNING FIELD-SYMBOL(<ls_new_line>).
                    ASSIGN COMPONENT ls_data-key_fld OF STRUCTURE <ls_new_line> TO <lv_key_val>.
                    <lv_key_val> = ls_range-low(ls_data-fld_len).

                    UNASSIGN: <ls_new_line>, <lv_key_val>.

                  ELSE.
                    LOOP AT <lt_lock_s> ASSIGNING FIELD-SYMBOL(<ls_s_line>).
                      INSERT <ls_s_line> INTO TABLE <lt_lock_t> ASSIGNING <ls_new_line>.
                      ASSIGN COMPONENT ls_data-key_fld OF STRUCTURE <ls_new_line> TO <lv_key_val>.
                      <lv_key_val> = ls_range-low(ls_data-fld_len).

                      UNASSIGN: <ls_new_line>, <lv_key_val>.
                    ENDLOOP.

                  ENDIF.

                  CLEAR ls_scr.
                ENDLOOP.

                <lt_lock_s> = <lt_lock_t>.
                CLEAR <lt_lock_t>.
              ENDIF.


              CLEAR : lt_scr, ls_data.
            ENDLOOP.
        ENDCASE.

        CLEAR lv_kind.
      ENDLOOP.

      LOOP AT <lt_lock_s> ASSIGNING FIELD-SYMBOL(<ls_lock>).


*--------------------------------------------------------------------*
* ADD DEVIVATION LOGIC
        <ls_lock_line> = CORRESPONDING #( ls_prc_grp ).
*        ASSIGN COMPONENT 'TABNAME' OF STRUCTURE <ls_lock> TO <lv_key_val>.
*        <lv_key_val> = ls_prc_grp-tabname.
*        ASSIGN COMPONENT 'PRC_GRP' OF STRUCTURE <ls_lock> TO <lv_key_val>.
*        <lv_key_val> = ls_prc_grp-prc_grp.
*--------------------------------------------------------------------*

        OVERLAY <ls_lock> WITH <ls_lock_line>.

        LOOP AT lt_comp INTO DATA(ls_comp).
          ASSIGN COMPONENT ls_comp-name OF STRUCTURE <ls_lock> TO FIELD-SYMBOL(<lv_val>).
          CHECK <lv_val> IS ASSIGNED.
          IF <lv_val> IS INITIAL.
            REPLACE ALL OCCURRENCES OF ` ` IN <lv_val> WITH '@'.
          ELSE.
            REPLACE ALL OCCURRENCES OF ` ` IN <lv_val> WITH '+'.
          ENDIF.
*          <lv_val> = replace( val   = <lv_val>
*                              sub   = ` `
*                              occ   = 0
*                              with  = COND #( WHEN <lv_val> IS INITIAL THEN '@' ELSE '+' ) ).
          UNASSIGN <lv_val>.
        ENDLOOP.



        IF process_lock( iv_job   = CONV #( <ls_lock> ) ) IS NOT INITIAL.
*          RV_SUBRC = 4.
          RETURN.
        ENDIF.

      ENDLOOP.

      CLEAR : ls_data, lt_comp, ls_prc_grp.
      FREE : lrf_str, lrf_tab, lp_dref_f, lp_dref_t, lp_sref.
      UNASSIGN: <lt_lock_s>, <lt_lock_t>, <lv_key_val>, <lv_key_val>, <ls_lock_line>.
    ENDLOOP.

  ENDMETHOD .


  METHOD ON_COMMAND_DELETE_ROW.
* REDEFINITION METHOD
* 이후 공통 라인 로직을 제외하고자 하는경우 RV_SKIP = 'X',
* 강제 종료하고자 하는경우 'E' 값을 선언
  ENDMETHOD.


  METHOD ON_COMMAND_INSERT_ROW.
* REDEFINITION METHOD
* 이후 공통 라인 로직을 제외하고자 하는경우 RV_SKIP = 'X',
* 강제 종료하고자 하는경우 'E' 값을 선언
  ENDMETHOD.


  METHOD ON_COMMAND_UNDO_ROW.
* REDEFINITION METHOD
* 이후 공통 라인 로직을 제외하고자 하는경우 RV_SKIP = 'X',
* 강제 종료하고자 하는경우 'E' 값을 선언
  ENDMETHOD.


  method ON_EVT_ALV_BUTTON_CLICK.
* REDEFINITION METHOD
  endmethod.


  method ON_EVT_DATA_CHANGED.
* REDEFINITION METHOD
  endmethod.


  method ON_EVT_DATA_CHANGED_BY_CELL.
  endmethod.


  method ON_EVT_DATA_CHANGED_FINISHED.
* REDEFINITION METHOD
  endmethod.


  method ON_EVT_DOUBLE_CLICK.
  endmethod.


  method ON_EVT_HOTSPOT_CLICK.
  endmethod.


  method ON_EVT_ONF1.
* REDEFINITION METHOD
  endmethod.


  method ON_EVT_ONF4.
* REDEFINITION METHOD
  endmethod.


  method ON_EVT_SUBTOTAL_TEXT.
* REDEFINITION METHOD
  endmethod.


  method ON_EVT_TOOLBAR.
* REDEFINITION METHOD
  endmethod.


  method ON_EVT_USER_COMMAND.
* REDEFINITION METHOD
* 이후 USER COMMAND 로직을 제외하고자 하는경우 RV_SKIP = 'X'값을 선언
  endmethod.


  method ON_EXCLUDE_STD_TOOLBAR.
*--------------------------------------------------------------------*
* Optional redefinition method
*--------------------------------------------------------------------*
*    ct_exclud_toolbar = VALUE ui_functions(
**                                ( cl_gui_alv_grid=>mc_fc_detail                    )
*                                ( cl_gui_alv_grid=>mc_fc_check                     )
*                                ( cl_gui_alv_grid=>mc_fc_refresh                   )
*                                ( cl_gui_alv_grid=>mc_fc_loc_cut                   )
*                                ( cl_gui_alv_grid=>mc_fc_loc_copy                  )
*                                ( cl_gui_alv_grid=>mc_fc_loc_paste                 )
*                                ( cl_gui_alv_grid=>mc_fc_loc_paste_new_row         )
*                                ( cl_gui_alv_grid=>mc_fc_loc_undo                  )
*                                ( cl_gui_alv_grid=>mc_fc_loc_paste                 )
*                                ( cl_gui_alv_grid=>mc_fc_loc_append_row            )
*                                ( cl_gui_alv_grid=>mc_fc_loc_insert_row            )
*                                ( cl_gui_alv_grid=>mc_fc_loc_delete_row            )
*                                ( cl_gui_alv_grid=>mc_fc_loc_copy_row              )
**                                ( cl_gui_alv_grid=>mc_fc_sort_asc                  )
**                                ( cl_gui_alv_grid=>mc_fc_sort_dsc                  )
**                                ( cl_gui_alv_grid=>mc_fc_find                      )
**                                ( cl_gui_alv_grid=>mc_fc_filter                    )
**                                ( cl_gui_alv_grid=>mc_fc_sum                       )
**                                ( cl_gui_alv_grid=>mc_fc_average                   )
**                                ( cl_gui_alv_grid=>mc_fc_minimum                   )
**                                ( cl_gui_alv_grid=>mc_fc_maximum                   )
**                                ( cl_gui_alv_grid=>mc_fc_subtot                    )
*                                ( cl_gui_alv_grid=>mc_fc_print                     )
*                                ( cl_gui_alv_grid=>mc_fc_views                     )
*                                ( cl_gui_alv_grid=>mc_fc_view_grid                 )
*                                ( cl_gui_alv_grid=>mc_fc_view_excel                )
*                                ( cl_gui_alv_grid=>mc_fc_view_crystal              )
*                                ( cl_gui_alv_grid=>mc_fc_call_xxl                  )
*                                ( cl_gui_alv_grid=>mc_fc_word_processor            )
*                                ( cl_gui_alv_grid=>mc_fc_pc_file                   )
*                                ( cl_gui_alv_grid=>mc_fc_send                      )
*                                ( cl_gui_alv_grid=>mc_fc_to_office                 )
*                                ( cl_gui_alv_grid=>mc_fc_call_abc                  )
*                                ( cl_gui_alv_grid=>mc_fc_expcrdesig                )
*                                ( cl_gui_alv_grid=>mc_fc_expcrtempl                )
*                                ( cl_gui_alv_grid=>mc_fc_html                      )
*                                ( cl_gui_alv_grid=>mc_fc_url_copy_to_clipboard     )
**                                ( cl_gui_alv_grid=>mc_fc_current_variant           )
**                                ( cl_gui_alv_grid=>mc_fc_load_variant              )
**                                ( cl_gui_alv_grid=>mc_fc_maintain_variant          )
**                                ( cl_gui_alv_grid=>mc_fc_save_variant              )
**                                ( cl_gui_alv_grid=>mc_fc_variant_admin             )
*                                ( cl_gui_alv_grid=>mc_fc_graph                     )
**                               ( cl_gui_alv_grid=>cl_gui_alv_grid=>mc_fc_excl_all )
*                                ( cl_gui_alv_grid=>mc_fc_info                      ) ).
  endmethod.


  METHOD on_salv_double_click.

  ENDMETHOD.


  method ON_SAPEVENT.
*--------------------------------------------------------------------*
* REDEFINITION METHOD
*--------------------------------------------------------------------*
*    CHECK action IS NOT INITIAL.
*    RAISE EVENT button_click EXPORTING es_col_id = ls_col_id.
  endmethod.


  method ON_SET_DATA_TABLE.

  endmethod.


  method ON_SET_DROP_DOWN.
  endmethod.


  method ON_SET_F4_FIELDS.
  endmethod.


  method ON_SET_FCAT.
*    * REDEFINITION METHOD
  endmethod.


  method ON_SET_HEADER_ITEM.
* REDEFINITION METHOD
  endmethod.


  method ON_SET_LAYOUT.
*    REDEFINITION METHOD
  endmethod.


  method ON_SET_LINE_STYLE.
*--------------------------------------------------------------------*
* REDEFINITION METHOD
*--------------------------------------------------------------------*
  endmethod.


  method ON_SET_SORT.
* REDEFINITION METHOD
  endmethod.


  method ON_SET_VARIANT.
* REDEFINITION METHOD
  endmethod.


  METHOD optimize_col_width.

    DATA: lv_string TYPE string.

    FIELD-SYMBOLS <lt_data> TYPE table.

    ASSIGN ap_data->* TO <lt_data>.

    CHECK <lt_data> IS ASSIGNED.

    as_layo-col_opt     = abap_off.
    as_layo-cwidth_opt  = abap_off.

    LOOP AT at_fcat ASSIGNING FIELD-SYMBOL(<ls_fcat>).
      lv_string = COND #( WHEN <ls_fcat>-coltext    IS NOT INITIAL THEN <ls_fcat>-coltext
                          WHEN <ls_fcat>-scrtext_l  IS NOT INITIAL THEN <ls_fcat>-scrtext_l
                          WHEN <ls_fcat>-reptext    IS NOT INITIAL THEN <ls_fcat>-reptext
                                                                   ELSE <ls_fcat>-scrtext_s ).
      <ls_fcat>-outputlen = trunc( cl_abap_list_utilities=>dynamic_output_length( CONV #( lv_string ) ) * '0.85' ).
      <ls_fcat>-col_opt   = abap_off.
    ENDLOOP.

    DATA: lv_base  TYPE p DECIMALS 2,
          lv_width TYPE i.

    LOOP AT <lt_data> ASSIGNING FIELD-SYMBOL(<ls_data>).
      LOOP AT at_fcat ASSIGNING <ls_fcat>.
        ASSIGN COMPONENT <ls_fcat>-fieldname OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_value>).
        IF <lv_value> IS ASSIGNED.
          IF <ls_fcat>-outputlen > 10.
            lv_base = '0.7'.
          ELSE.
            lv_base = 1.
          ENDIF.

          lv_string = <lv_value>.
          TRY.
              lv_width  = trunc( cl_abap_list_utilities=>dynamic_output_length( lv_string ) * lv_base ).
              IF <ls_fcat>-outputlen < lv_width.
                <ls_fcat>-outputlen = lv_width.
              ENDIF.
            CATCH cx_root.
          ENDTRY.

          UNASSIGN  <lv_value>. CLEAR : lv_base, lv_string, lv_width.
        ENDIF.
      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.


  METHOD  popup_alv_grid           .


*    DATA: lrf_object TYPE REF TO object,
*          lv_pos     TYPE char20.
*
**    lv_pos = |{ iv_from_x }:{ iv_to_x }:{ iv_from_y }:{ iv_to_y }|.
**    '5:100:5:30'
*
*    call function 'ZCA_POPUP_CONTAINER'
*      EXPORTING
*        iv_title       = iv_title
*        iv_case        = 'GRID'
*        iv_init        = iv_init
*        iv_position    = iv_pos
*        iv_button_text = iv_add_button_text
*        it_fcat        = it_fcat
*      IMPORTING
*        erf_object     = lrf_object
*      TABLES
*        ct_data        = it_data
*      EXCEPTIONS
*        exists_error   = 1
*        OTHERS         = 2.
*
*    CHECK lrf_object IS BOUND.
*
*    CASE cl_abap_typedescr=>describe_by_object_ref( lrf_object )->get_relative_name( ).
*      WHEN 'ZCL_CA_CUSTOM_ALV_GRID'.
*        rrf_grid ?= lrf_object.
*    ENDCASE.
*

  ENDMETHOD .


  METHOD  popup_alv_tree           .

    DATA: lrf_object TYPE REF TO object,
          lv_pos     TYPE char20.

    CALL FUNCTION 'ZCA_POPUP_CONTAINER'
      EXPORTING
        iv_title       = iv_title
        iv_case        = 'TREE'
        iv_init        = iv_init
        iv_position    = iv_pos
        iv_button_text = iv_add_button_text
        it_fcat        = it_fcat
      IMPORTING
        erf_object     = lrf_object
      TABLES
        ct_data        = it_data
      EXCEPTIONS
        exists_error   = 1
        OTHERS         = 2.

    CHECK lrf_object IS BOUND.

    CASE cl_abap_typedescr=>describe_by_object_ref( lrf_object )->get_relative_name( ).
      WHEN 'ZCL_CA_CUSTOM_ALV_TREE'.
        rrf_tree ?= lrf_object.
    ENDCASE.


  ENDMETHOD .


  METHOD  popup_salv_display       .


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

*        lo_salv_events = lr_table->get_event( ).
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

  ENDMETHOD .


  METHOD  popup_text_box           .

    DATA: lrf_object TYPE REF TO object,
          ls_option  TYPE ts_textedit_opt,
          lv_pos     TYPE char20.

    ls_option = VALUE #( max_number_chars           = 700
                         wordwrap_mode              = cl_gui_textedit=>wordwrap_at_windowborder
                         wordwrap_position          = -1
                         wordwrap_to_linebreak_mode = cl_gui_textedit=>true
                         filedrop_mode              = cl_gui_textedit=>dropfile_event_multiple ).

    DESCRIBE FIELD is_option TYPE DATA(ls_data) COMPONENTS DATA(lv_comp_number).
    DO lv_comp_number TIMES.
      ASSIGN COMPONENT sy-index OF STRUCTURE is_option TO FIELD-SYMBOL(<lv_fr>).
      ASSIGN COMPONENT sy-index OF STRUCTURE ls_option TO FIELD-SYMBOL(<lv_to>).
      IF <lv_fr> IS NOT INITIAL.
        <lv_to> = <lv_fr>.
      ENDIF.
    ENDDO.

    CALL FUNCTION 'ZCA_POPUP_CONTAINER'
      EXPORTING
        iv_title       = iv_title
        iv_case        = 'TEXT'
        iv_init        = iv_init
        iv_position    = iv_pos
        iv_button_text = iv_add_button_text
        is_text_option = ls_option
      IMPORTING
        erf_object     = lrf_object
      TABLES
        ct_data        = ct_data
      CHANGING
        crf_container  = crf_cont
      EXCEPTIONS
        exists_error   = 1
        OTHERS         = 2.

    CHECK lrf_object IS BOUND AND rrf_text IS SUPPLIED.

    CASE cl_abap_typedescr=>describe_by_object_ref( lrf_object )->get_relative_name( ).
      WHEN 'CL_GUI_TEXTEDIT'.
        rrf_text ?= lrf_object.
    ENDCASE.

  ENDMETHOD .


  METHOD  popup_to_confirm         .

    DATA: lv_ans  TYPE c,
          lv_type TYPE icon-name.

    lv_type = SWITCH #( iv_type WHEN 'E' THEN 'ICON_MESSAGE_ERROR'
                                WHEN 'W' THEN 'ICON_MESSAGE_WARNING'
                                WHEN 'C' THEN 'ICON_MESSAGE_CRITICAL'
                                WHEN 'I' THEN 'ICON_MESSAGE_INFORMATION'
                                         ELSE 'ICON_MESSAGE_QUESTION' ).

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
        popup_type            = lv_type
      IMPORTING
        answer                = rv_answer  "Return values: '1', '2', 'A'
      EXCEPTIONS
        text_not_found        = 1
        OTHERS                = 2.

  ENDMETHOD .


  METHOD  process_lock             .
  ENDMETHOD .


  METHOD  read_screen_value        .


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


  ENDMETHOD .


  METHOD refresh_display_with_attr.

    FIELD-SYMBOLS <lt_data> TYPE table.

    CHECK ap_data IS BOUND.

    ASSIGN ap_data->* TO <lt_data>.

*// Set fieldcatalog
    on_set_fcat( CHANGING ct_fcat = at_fcat ).

    IF iv_optimize_cols IS NOT INITIAL.
      optimize_col_width( ).
    ENDIF.

    arf_grid->set_frontend_fieldcatalog( at_fcat ).

*// Set Layout
    on_set_layout( CHANGING cs_layo = as_layo ).

    arf_grid->set_frontend_layout( as_layo ).

    on_set_sort( IMPORTING et_sort = at_sort ).

*// Set cell style
    DATA(lt_edit_fcat) = VALUE lvc_t_fcat( FOR fcat IN at_fcat WHERE ( edit = abap_true ) ( fcat ) ).
    LOOP AT <lt_data> ASSIGNING FIELD-SYMBOL(<ls_data>).
      set_line_style( EXPORTING it_edit_fcat = lt_edit_fcat
                                iv_index     = sy-tabix
                      CHANGING  cs_line      = <ls_data> ).

      ASSIGN COMPONENT: ac_stat_flg OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_flag>),
                        ac_err_flg  OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_err>),
                        ac_status   OF STRUCTURE <ls_data> TO FIELD-SYMBOL(<lv_icon>).
      IF <lv_icon> IS ASSIGNED AND <lv_icon> IS INITIAL.
        IF <lv_err> IS INITIAL.
          <lv_icon> = set_icon( <lv_flag> ).
        ELSE.
          <lv_icon> = set_icon( c_error ).
        ENDIF.

      ENDIF.
    ENDLOOP.

    IF as_button-change_toggle IS NOT INITIAL.
      arf_grid->set_ready_for_input( COND #( WHEN av_change_mode IS INITIAL THEN 0 ELSE 1 ) ).
    ENDIF.

    arf_grid->list_processing_events( i_event_name = 'TOP_OF_PAGE'
                                      i_dyndoc_id  = arf_docu ).

    arf_grid->refresh_table_display( is_stable = VALUE #( row = abap_on
                                                          col = abap_on ) ).

  ENDMETHOD.


  METHOD  replace_msg              .

    TRY.
        rv_message = replace( val = iv_msg sub = zca01_ampersand with = iv_with ).
        IF iv_with2 IS NOT INITIAL.
          rv_message = replace( val = rv_message sub = zca01_ampersand with = iv_with2 ).
        ENDIF.
        IF iv_with3 IS NOT INITIAL.
          rv_message = replace( val = rv_message sub = zca01_ampersand with = iv_with3 ).
        ENDIF.
      CATCH cx_root.
        rv_message = iv_msg.
    ENDTRY.

  ENDMETHOD .


  METHOD  request_api_to_eai       .

**    CONSTANTS : lc_json_type TYPE string VALUE 'application/json',
**                lc_utf_type  TYPE string VALUE 'application/json;charset=UTF-8',
**                lc_mimetype  TYPE string VALUE 'application/octet-stream'.
**
***    CONSTANTS : lc_success TYPE string VALUE 'https://api.bsg.support/gpro', "'https://api.bsg.support/test_connection_success',
***                lc_failure TYPE string VALUE 'https://api.bsg.support/test_return_failure'.
**
**    TYPES: BEGIN OF ts_function,
**             userid   TYPE string,
**             usertext TYPE string,
**             sysid    TYPE string,
**             type     TYPE string,
**             name     TYPE string,
**           END OF ts_function.
**
**    TYPES: BEGIN OF ts_body,
**             interfaceid TYPE zeifid,
**             function    TYPE ts_function,
**           END OF ts_body.
**
**    DATA: lt_comp TYPE abap_component_tab,
**          lp_data TYPE REF TO data.
**
**    FIELD-SYMBOLS <ls_top> TYPE any.
**    FIELD-SYMBOLS <lt_data> TYPE table.
**
***--------------------------------------------------------------------*
*** Get Target system URL
***--------------------------------------------------------------------*
**    SELECT SINGLE FROM zcat0020
**      FIELDS ifsys
**      WHERE ifid      = @iv_ifid
**        AND lvorm     = @space INTO @DATA(lv_ifsys).
**
**    DATA(lv_url) = get_ca_code_value( iv_cd_class    = 'CA0001'
**                                      iv_cd_code     = CONV #( lv_ifsys ) )-ref5.
**    IF lv_url IS INITIAL.
**      rs_return-e_status  = 'E'.
**      rs_return-e_message = '공통코드 시스템 URL 미등록'.
**      RETURN.
**    ENDIF.
**
***--------------------------------------------------------------------*
*** JSON 파싱시 배열명을 명시 하기 위해 Deep structure 구조로 변환하여 데이터 생성
***--------------------------------------------------------------------*
**
**    TRY.
**        APPEND VALUE #( name = iv_ex_parm_name  "EXPORTING PARMETER가 배열명으로 명시됨
**                        type = CAST cl_abap_tabledescr( cl_abap_structdescr=>describe_by_data( it_data ) ) ) TO lt_comp.
**        DATA(lp_descr) = cl_abap_structdescr=>create( lt_comp ).
**        CREATE DATA lp_data TYPE HANDLE lp_descr.
**
**        ASSIGN : lp_data->* TO <ls_top>.
**
**        IF <ls_top> IS ASSIGNED.
**          ASSIGN COMPONENT iv_ex_parm_name OF STRUCTURE <ls_top> TO <lt_data>.
**        ENDIF.
**
**        CHECK <lt_data> IS ASSIGNED.
**        <lt_data> = it_data.
**
***--------------------------------------------------------------------*
*** 전송되는 BODY 구조의 값 설정
***--------------------------------------------------------------------*
**        SELECT SINGLE FROM v_usr_name
**          FIELDS name_text
**          WHERE bname = @iv_usrid INTO @DATA(lv_usertext).
**
***// Interfaceid, Function 값
**        DATA(lv_function) = VALUE ts_body( interfaceid       = iv_ifid
**                                           function-userid   = iv_usrid
**                                           function-usertext = lv_usertext
**                                           function-sysid    = 'SAP'
**                                           function-type     = 'API'
**                                           function-name     = iv_fname ).
**
***// Data 값 (Json 형태로 변환)
**        DATA(lv_body_key) = /ui2/cl_json=>serialize( lv_function ).
**        DATA(lv_body_con) = /ui2/cl_json=>serialize( EXPORTING data = <ls_top>
**                                                               name = 'Data' ) .
**
**
***// Interfaceid, Function 변환값과  Data 변환값을 취합하여 BODY값 생성
**        DATA(lv_body)     = replace( val  = lv_body_key
**                                     sub  = '}}'
**                                     with = '},' ) && lv_body_con && '}'.
**
***// Json 변수명 대소문자 변환
**        lv_body = replace( val = lv_body  sub = 'INTERFACEID'  with = 'InterfaceId' ).
**        lv_body = replace( val = lv_body  sub = 'FUNCTION'     with = 'Function' ).
**        lv_body = replace( val = lv_body  sub = 'USERID'       with = 'UserId' ).
**        lv_body = replace( val = lv_body  sub = 'USERTEXT'     with = 'UserText' ).
**        lv_body = replace( val = lv_body  sub = 'SYSID'        with = 'SysId' ).
**        lv_body = replace( val = lv_body  sub = 'TYPE'         with = 'Type' ).
**        lv_body = replace( val = lv_body  sub = 'NAME'         with = 'Name' ).
**
**      CATCH cx_root INTO DATA(lo_root).
**        rs_return = VALUE #( e_status   = 'E'
**                             e_message  = lo_root->get_text( ) ).
**        RETURN.
**    ENDTRY.
**
**    CHECK lv_body IS NOT INITIAL.
***--------------------------------------------------------------------*
*** Create Client
***--------------------------------------------------------------------*
**    cl_http_client=>create_by_url( EXPORTING  url                = CONV #( lv_url )
**                                   IMPORTING  client             = DATA(lrf_http_client)
**                                   EXCEPTIONS argument_not_found = 1
**                                              plugin_not_active  = 2
**                                              internal_error     = 3
**                                              OTHERS             = 4 ).
**
***--------------------------------------------------------------------*
*** Set Header
***--------------------------------------------------------------------*
**    " Set http method POST.
**    lrf_http_client->request->set_method( if_http_request=>co_request_method_post ).
**
**    " Set protocol version.
**    lrf_http_client->request->set_version( if_http_request=>co_protocol_version_1_1 ).
**
**    lrf_http_client->request->set_content_type( content_type = lc_json_type ).
**
**    "Set accept
**    lrf_http_client->request->set_header_field( name  = if_http_header_fields=>accept
**                                                value = lc_json_type ).
**
**    "Set header parameter
**    lrf_http_client->request->set_header_field( name  = 'Content-Type'
**                                                value = lc_utf_type ).
**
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
**
**    "Set Body parameter
**    lrf_http_client->request->set_cdata( lv_body ).
**
**
***--------------------------------------------------------------------*
*** API Request Send and Receive data
***--------------------------------------------------------------------*
**    lrf_http_client->send( EXPORTING  timeout                    = 200
**                           EXCEPTIONS http_communication_failure = 1
**                                      http_invalid_state         = 2
**                                      http_processing_failed     = 3
**                                      OTHERS                     = 4 ).
**    IF sy-subrc IS NOT INITIAL.
**      RETURN.
**    ENDIF.
**
**    lrf_http_client->receive( EXCEPTIONS http_communication_failure = 1   " Communication Error
**                                         http_invalid_state         = 2   " Invalid state
**                                         http_processing_failed     = 3   " Error when processing method
**                                         OTHERS                     = 4 ).
**    IF sy-subrc IS NOT INITIAL.
**      RETURN.
**    ENDIF.
**
**    lrf_http_client->response->get_status( IMPORTING code   = DATA(lv_code)
**                                                     reason = DATA(lv_reason) ).
**    DATA(lv_response) = lrf_http_client->response->get_cdata( ).
**    IF lv_response IS NOT INITIAL.
**      /ui2/cl_json=>deserialize( EXPORTING
**                                   json        = lv_response
**                                   pretty_name = /ui2/cl_json=>pretty_mode-none
**                                 CHANGING
**                                   data        = rs_return ). "협약된 구조형태로 리턴
**    ENDIF.
**
**    IF rs_return-e_status IS INITIAL.
**      rs_return-e_status = 'E'. "정상적인 구조형태가 아닌경우 에러 처리
**    ENDIF.
**
**    rs_return-json_code = lv_body.
**    lrf_http_client->close( EXCEPTIONS http_invalid_state = 1
**                                       OTHERS             = 2 ).
**
**
**
**
**
***    cl_http_utility=>set_request_uri( request = lrf_http_client->request uri = 'userid' ).
***--------------------------------------------------------------------*
*** Set body
***--------------------------------------------------------------------*
***    lrf_http_client->request->set_form_field( name  = 'InterfaceId'
***                                              value = '인터페이스아이디' ).
***
***    lrf_http_client->request->set_form_field( name  = 'Function'
***                                              value = '데이터??' ).
**
***    DATA(lrf_rest_http) = NEW cl_rest_http_client( io_http_client = lrf_http_client ).
***    DATA(lrf_request_rest) = lrf_rest_http->if_rest_client~create_request_entity( ).
***    lrf_request_rest->set_content_type( lc_json_type ).
***    lrf_request_rest->set_string_data( '데이터' ).
**
**
**
***    " Set content type.
***    lrf_http_client->request->set_content_type( content_type = 'multipart/form-data'  ).
****>> loop source
***    "Set Parameter name
***    lrf_entity = lrf_http_client->request->add_multipart( ).
***    lrf_entity->set_header_field( name  = if_http_header_fields=>content_disposition
***                                  value = 'form-data; name="XXXX"' ).
***    lrf_entity->set_cdata( ' ' ). "parameter value
****<< loop source
***
**
***LO_CLIENT->REQUEST->SET_CDATA( LV_SEND_XML ).
***LO_CLIENT->REQUEST->SET_CONTENT_TYPE( 'application/json' ).
***LO_CLIENT->REQUEST->SET_METHOD( 'POST' ).

  ENDMETHOD .


  METHOD  request_api_to_eai_by_line  .
**    CONSTANTS : lc_json_type TYPE string VALUE 'application/json',
**                lc_utf_type  TYPE string VALUE 'application/json;charset=UTF-8',
**                lc_mimetype  TYPE string VALUE 'application/octet-stream'.
**
***    CONSTANTS : lc_success TYPE string VALUE 'https://api.bsg.support/gpro', "'https://api.bsg.support/test_connection_success',
***                lc_failure TYPE string VALUE 'https://api.bsg.support/test_return_failure'.
**
**    TYPES: BEGIN OF ts_function,
**             userid   TYPE string,
**             usertext TYPE string,
**             sysid    TYPE string,
**             type     TYPE string,
**             name     TYPE string,
**           END OF ts_function.
**
**    TYPES: BEGIN OF ts_body,
**             interfaceid TYPE zeifid,
**             function    TYPE ts_function,
**           END OF ts_body.
**
**
***--------------------------------------------------------------------*
*** Get Target system URL
***--------------------------------------------------------------------*
**    SELECT SINGLE FROM zcat0020
**      FIELDS ifsys
**      WHERE ifid      = @iv_ifid
**        AND lvorm     = @space INTO @DATA(lv_ifsys).
**
**    DATA(lv_url) = get_ca_code_value( iv_cd_class    = 'CA0001'
**                                      iv_cd_code     = CONV #( lv_ifsys ) )-ref5.
**    IF lv_url IS INITIAL.
**      rs_return-e_status  = 'E'.
**      rs_return-e_message = '공통코드 시스템 URL 미등록'.
**      RETURN.
**    ENDIF.
**
***--------------------------------------------------------------------*
*** 전송되는 BODY 구조의 값 설정
***--------------------------------------------------------------------*
**    SELECT SINGLE FROM v_usr_name
**      FIELDS name_text
**      WHERE bname = @iv_usrid INTO @DATA(lv_usertext).
**
**    TRY.
**
***// Interfaceid, Function 값
**        DATA(lv_function) = VALUE ts_body( interfaceid       = iv_ifid
**                                           function-userid   = iv_usrid
**                                           function-usertext = lv_usertext
**                                           function-sysid    = 'SAP'
**                                           function-type     = 'API'
**                                           function-name     = iv_fname ).
**
***// Data 값 (Json 형태로 변환)
**        DATA(lv_body_key) = /ui2/cl_json=>serialize( lv_function ).
**        DATA(lv_body_con) = /ui2/cl_json=>serialize( EXPORTING data = is_data
**                                                               name = 'Data' ) .
**
***// Interfaceid, Function 변환값과  Data 변환값을 취합하여 BODY값 생성
**        DATA(lv_body)     = replace( val  = lv_body_key
**                                     sub  = '}}'
**                                     with = '},' ) && lv_body_con && '}'.
**
***// Json 변수명 대소문자 변환
**        lv_body = replace( val = lv_body  sub = 'INTERFACEID'  with = 'InterfaceId' ).
**        lv_body = replace( val = lv_body  sub = 'FUNCTION'     with = 'Function' ).
**        lv_body = replace( val = lv_body  sub = 'USERID'       with = 'UserId' ).
**        lv_body = replace( val = lv_body  sub = 'USERTEXT'     with = 'UserText' ).
**        lv_body = replace( val = lv_body  sub = 'SYSID'        with = 'SysId' ).
**        lv_body = replace( val = lv_body  sub = 'TYPE'         with = 'Type' ).
**        lv_body = replace( val = lv_body  sub = 'NAME'         with = 'Name' ).
**
**      CATCH cx_root INTO DATA(lo_root).
**        rs_return = VALUE #( e_status   = 'E'
**                             e_message  = lo_root->get_text( ) ).
**        RETURN.
**    ENDTRY.
**
***--------------------------------------------------------------------*
*** Create Client
***--------------------------------------------------------------------*
**    cl_http_client=>create_by_url( EXPORTING  url                = CONV #( lv_url )
**                                   IMPORTING  client             = DATA(lrf_http_client)
**                                   EXCEPTIONS argument_not_found = 1
**                                              plugin_not_active  = 2
**                                              internal_error     = 3
**                                              OTHERS             = 4 ).
**
***--------------------------------------------------------------------*
*** Set Header
***--------------------------------------------------------------------*
**    " Set http method POST.
**    lrf_http_client->request->set_method( if_http_request=>co_request_method_post ).
**
**    " Set protocol version.
**    lrf_http_client->request->set_version( if_http_request=>co_protocol_version_1_1 ).
**
**    lrf_http_client->request->set_content_type( content_type = lc_json_type ).
**
**    "Set accept
**    lrf_http_client->request->set_header_field( name  = if_http_header_fields=>accept
**                                                value = lc_json_type ).
**
***======================================================================================
***    "Set header parameter
***    lrf_http_client->request->set_header_field( name  = 'Content-Type'
***                                                value = lc_utf_type ).
***
***    lrf_http_client->request->set_header_field( name  = 'bsg-support-user-id'
***                                                value = 'if_sap' ).
***
***    lrf_http_client->request->set_header_field( name  = 'bsg-support-stage'
***                                                value = 'prd' ). "to_lower( sy-sysid ) ).
***
***    lrf_http_client->request->set_header_field( name  = 'bsg-support-api-key'
***                                                value = 'lw9rmvnm3t' ). "'17348sl6vk' ).
***
***    lrf_http_client->request->set_header_field( name  = 'x-api-key'
***                                                value = 'cq3ea4555s@if65bzncux' )."'f4vo1jmh31@if65bzncux' ).
***======================================================================================
**
***======================================================================================
**    "Set header parameter
**    lrf_http_client->request->set_header_field( name  = 'Content-Type'
**                                                value = lc_utf_type ).
**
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
***======================================================================================
**    "Set Body parameter
**    lrf_http_client->request->set_cdata( lv_body ).
**
**
***--------------------------------------------------------------------*
*** API Request Send and Receive data
***--------------------------------------------------------------------*
**    lrf_http_client->send( EXPORTING  timeout                    = 200
**                           EXCEPTIONS http_communication_failure = 1
**                                      http_invalid_state         = 2
**                                      http_processing_failed     = 3
**                                      OTHERS                     = 4 ).
**    IF sy-subrc IS NOT INITIAL.
**      RETURN.
**    ENDIF.
**
**    lrf_http_client->receive( EXCEPTIONS http_communication_failure = 1   " Communication Error
**                                         http_invalid_state         = 2   " Invalid state
**                                         http_processing_failed     = 3   " Error when processing method
**                                         OTHERS                     = 4 ).
**    IF sy-subrc IS NOT INITIAL.
**      RETURN.
**    ENDIF.
**
**    lrf_http_client->response->get_status( IMPORTING code   = DATA(lv_code)
**                                                     reason = DATA(lv_reason) ).
**    DATA(lv_response) = lrf_http_client->response->get_cdata( ).
**    IF lv_response IS NOT INITIAL.
**      /ui2/cl_json=>deserialize( EXPORTING
**                                   json        = lv_response
**                                   pretty_name = /ui2/cl_json=>pretty_mode-none
**                                 CHANGING
**                                   data        = rs_return ). "협약된 구조형태로 리턴
**    ENDIF.
**
**    IF rs_return-e_status IS INITIAL.
**      rs_return-e_status = 'E'. "정상적인 구조형태가 아닌경우 에러 처리
**    ENDIF.
**
**    rs_return-json_code = lv_body.
**    lrf_http_client->close( EXCEPTIONS http_invalid_state = 1
**                                       OTHERS             = 2 ).


  ENDMETHOD .


  METHOD  required_check_struc        .


    TYPES: tt_field TYPE SORTED TABLE OF fieldname WITH UNIQUE KEY table_line.

    TRY.
        IF it_rfcat IS INITIAL.
          it_rfcat = CORRESPONDING #( cl_salv_data_descr=>read_structdescr( CAST cl_abap_structdescr( cl_abap_structdescr=>describe_by_data( is_line ) ) ) MAPPING coltext = reptext ).
        ELSE.
          DELETE it_rfcat WHERE key IS INITIAL.
        ENDIF.

        IF it_rfield IS NOT INITIAL.
          it_rfcat = FILTER #( it_rfcat IN CONV tt_field( it_rfield ) WHERE fieldname = table_line ).
        ENDIF.

*        et_return = REDUCE #( INIT _return = VALUE #( ) FOR wa IN it_rfcat
*                              NEXT
*                              _return = COND #( WHEN is_line-(wa-fieldname) IS INITIAL
*                              THEN VALUE #( BASE _return
*                                           ( type       = zca01_e
*                                             id         = 'ZCO01'
*                                             number     = 5
*                                             row        = iv_index
*                                             field      = wa-fieldname
**                                             message    = zcl_ca_util=>get_message_from_class( iv_msgid = 'ZCO01'
**                                                                                                      iv_msgno = 5
**                                                                                                      iv_msg_v1 = |{ wa-scrtext_l }({ wa-fieldname })| )
*                                             message_v1 = |{ wa-scrtext_l }({ wa-fieldname })| ) )
*                              ELSE _return ) ).
        IF et_return IS NOT INITIAL.
          rv_subrc = 4.
        ENDIF.

      CATCH cx_root INTO DATA(lrf_root).
        rv_subrc = 1.
        APPEND VALUE #( type       = zca01_e
                        row        = iv_index
                        message    = lrf_root->get_longtext( ) ) TO et_return.
        MESSAGE lrf_root->get_longtext( ) TYPE zca01_success DISPLAY LIKE zca01_error.
    ENDTRY.
  ENDMETHOD .


  METHOD  required_check_table        .

*    IF it_tab IS INITIAL.
*      APPEND  VALUE #( type = 'E'
*                       message = zcl_ca_util=>get_message_from_class( iv_msgid = 'ZCCA01'
*                                                                       iv_msgno = 32 ) ) TO et_return.
*      rv_subrc = 4. RETURN.
*    ENDIF.
*
*    DATA(lt_fcat) = zcl_ca_grid_tool=>set_fieldcat( it_tab ).
*    LOOP AT it_tab ASSIGNING FIELD-SYMBOL(<ls_tab>).
*      IF required_check_struc( EXPORTING is_line   = <ls_tab>
*                                         it_rfield = it_rfield
*                                         it_rfcat  = lt_fcat
*                               IMPORTING et_return = et_return ) NE 0.
*        rv_subrc = 4. EXIT.
*      ENDIF.
*    ENDLOOP.

  ENDMETHOD .


  METHOD  retrieve_description        .

*   DATA: lt_desc TYPE TABLE OF zcas_retrieve_desc,
*          ls_desc TYPE zcas_retrieve_desc.
*
*    FIELD-SYMBOLS: <fs_data> TYPE ANY TABLE.
*    "Assign
*    ASSIGN ct_data TO <fs_data>.
*    "Get DDic
*    DATA(lt_ddic) = cl_salv_data_descr=>read_structdescr( CAST cl_abap_structdescr( cl_abap_structdescr=>describe_by_data( ls_desc ) ) ).
*    DELETE lt_ddic WHERE fieldname NP '*DESC'.
*    "Material Descriptiopn
*    lt_desc = CORRESPONDING #( <fs_data> ).
*    SORT lt_desc BY matnr.
*    DELETE lt_desc WHERE matnr IS INITIAL.
*    DELETE ADJACENT DUPLICATES FROM lt_desc COMPARING matnr.
*    "Get
*    IF lines( lt_desc ) > 0.
*      SELECT FROM i_materialtext AS a INNER JOIN @lt_desc AS b
*                                              ON a~material = b~matnr
*                                             AND a~language = @sy-langu
*      FIELDS a~material AS matnr, a~materialname AS matnr_desc
*        INTO TABLE @DATA(lt_matnr_desc).
*    ENDIF.
*
*    "Plant Description
*    lt_desc = CORRESPONDING #( <fs_data> ).
*    SORT lt_desc BY werks.
*    DELETE lt_desc WHERE werks IS INITIAL.
*    DELETE ADJACENT DUPLICATES FROM lt_desc COMPARING werks.
*    "Get
*    IF lines( lt_desc ) > 0.
*      SELECT FROM i_plant AS a INNER JOIN @lt_desc AS b
*                                              ON a~plant = b~werks
*      FIELDS a~plant AS werks, a~plantname AS werks_desc
*        INTO TABLE @DATA(lt_werks_desc).
*    ENDIF.
*
*    "Lgort Description
*    lt_desc = CORRESPONDING #( <fs_data> ).
*    SORT lt_desc BY werks lgort.
*    DELETE lt_desc WHERE werks IS INITIAL OR lgort IS INITIAL.
*    DELETE ADJACENT DUPLICATES FROM lt_desc COMPARING werks lgort.
*    "Get
*    IF lines( lt_desc ) > 0.
*      SELECT FROM i_storagelocation AS a INNER JOIN @lt_desc AS b
*                                              ON a~plant = b~werks
*                                             AND a~storagelocation = b~lgort
*      FIELDS a~plant AS werks, a~storagelocation AS lgort, a~storagelocationname AS lgort_desc
*        INTO TABLE @DATA(lt_lgort_desc).
*    ENDIF.
*
*    "Vendor Description
*    lt_desc = CORRESPONDING #( <fs_data> ).
*    SORT lt_desc BY lifnr.
*    DELETE lt_desc WHERE lifnr IS INITIAL.
*    DELETE ADJACENT DUPLICATES FROM lt_desc COMPARING lifnr.
*    "Get
*    IF lines( lt_desc ) > 0.
*      SELECT FROM i_businesspartner AS a INNER JOIN @lt_desc AS b
*                                              ON a~businesspartner = b~lifnr
*      FIELDS a~businesspartner AS lifnr, a~businesspartnername AS lifnr_desc
*        INTO TABLE @DATA(lt_lifnr_desc).
*    ENDIF.
*
*    "Cost Center Description
*    lt_desc = CORRESPONDING #( <fs_data> ).
*    SORT lt_desc BY kostl.
*    DELETE lt_desc WHERE kostl IS INITIAL.
*    DELETE ADJACENT DUPLICATES FROM lt_desc COMPARING kostl.
*    "Get
*    IF lines( lt_desc ) > 0.
*      SELECT FROM i_costcenter AS a INNER JOIN @lt_desc AS b
*                                              ON a~costcenter = b~kostl
*      FIELDS a~costcenter AS kostl, a~\_text-costcentername AS kostl_desc, a~validitystartdate AS datab
*        INTO TABLE @DATA(lt_kostl_desc).
*      SORT lt_kostl_desc BY datab DESCENDING.
*      DELETE ADJACENT DUPLICATES FROM lt_kostl_desc COMPARING kostl.
*    ENDIF.
*
*    "G/L Account Description
*    lt_desc = CORRESPONDING #( <fs_data> ).
*    SORT lt_desc BY saknr.
*    DELETE lt_desc WHERE saknr IS INITIAL.
*    DELETE ADJACENT DUPLICATES FROM lt_desc COMPARING saknr.
*    "Get
*    IF lines( lt_desc ) > 0.
*      SELECT FROM i_glaccount AS a INNER JOIN @lt_desc AS b
*                                              ON a~glaccount = b~saknr
*      FIELDS a~glaccount AS saknr, \_text-glaccountname AS saknr_desc
*        INTO TABLE @DATA(lt_saknr_desc).
*    ENDIF.
*    "Retrieve
*    LOOP AT <fs_data> ASSIGNING FIELD-SYMBOL(<fs_wa>).
*      "Move
*      ls_desc = CORRESPONDING #( <fs_wa> ).
*      "Material
*      ls_desc-matnr_desc = VALUE #( lt_matnr_desc[ matnr = ls_desc-matnr ]-matnr_desc OPTIONAL ).
*      "Plant
*      ls_desc-werks_desc = VALUE #( lt_werks_desc[ werks = ls_desc-werks ]-werks_desc OPTIONAL ).
*      "Lgort
*      ls_desc-lgort_desc = VALUE #( lt_lgort_desc[ werks = ls_desc-werks lgort = ls_desc-lgort ]-lgort_desc OPTIONAL ).
*      "Business Partner
*      ls_desc-lifnr_desc = VALUE #( lt_lifnr_desc[ lifnr = ls_desc-lifnr ]-lifnr_desc OPTIONAL ).
*      "Cost Center
*      ls_desc-kostl_desc = VALUE #( lt_kostl_desc[ kostl = ls_desc-kostl ]-kostl_desc OPTIONAL ).
*      "G/L Account
*      ls_desc-saknr_desc = VALUE #( lt_saknr_desc[ saknr = ls_desc-saknr ]-saknr_desc OPTIONAL ).
*      "Re Move
**      DO lines( lt_ddic ) TIMES.
**        DATA(l_tgt_value) = |<FS_WA>-{ VALUE #( lt_ddic[ sy-index ]-fieldname OPTIONAL ) }|.
**        DATA(l_src_value) = |LS_DESC-{ VALUE #( lt_ddic[ sy-index ]-fieldname OPTIONAL ) }|.
**        ASSIGN: (l_tgt_value) TO FIELD-SYMBOL(<fs_tgt_value>),
**                (l_src_value) TO FIELD-SYMBOL(<fs_src_value>).
**        <fs_tgt_value> = <fs_src_value>.
**      ENDDO.
**      OVERLAY <fs_wa> WITH ls_desc.
**      <fs_wa> = CORRESPONDING #( ls_desc ).
**      MOVE-CORRESPONDING ls_desc TO <fs_wa> KEEPING TARGET LINES.
*
*      zcl_ca_common_util=>keep_corresponding(
*        EXPORTING
*          is_source = ls_desc
*        CHANGING
*          cs_target = <fs_wa>
*      ).
*    ENDLOOP.

  ENDMETHOD .


  METHOD  send_email                  .

    DATA: lrf_bcs       TYPE REF TO cl_bcs,
          lt_contents   TYPE soli_tab,
          lv_send_email TYPE adr6-smtp_addr.

*
    IF iv_sender IS INITIAL.
      SELECT SINGLE FROM iv_sadl_cpluser
        FIELDS smtp_addr
        WHERE bname = @sy-uname INTO @lv_send_email.
    ELSE.
      lv_send_email = iv_sender.
    ENDIF.

    TRY .
        CHECK it_contents IS NOT INITIAL.

        lt_contents = it_contents.

        lrf_bcs  = cl_bcs=>create_persistent( ).

        DATA(lrf_document) = cl_document_bcs=>create_document( i_type    = 'HTM'
                                                                 i_subject = iv_subject
                                                                 i_text    = lt_contents ).
        IF is_attach-data IS NOT INITIAL.
          lrf_document->add_attachment(
            i_attachment_type     = 'BIN'
            i_attachment_subject  = is_attach-subject
            i_att_content_hex     = is_attach-data ) .
*          i_attachment_filename = is_attach-filename ).
        ENDIF.

        lrf_bcs->set_document( lrf_document ).

        lrf_bcs->set_sender( cl_cam_address_bcs=>create_internet_address( i_address_string = lv_send_email
                                                                          i_address_name   = TEXT-009 ) ).

        LOOP AT it_receiver ASSIGNING FIELD-SYMBOL(<ls_recv>).
          ASSIGN COMPONENT 'UNAME' OF STRUCTURE <ls_recv> TO FIELD-SYMBOL(<lv_uname>)  . "ELSE UNASSIGN.
          IF <lv_uname> IS ASSIGNED AND <lv_uname> IS NOT INITIAL.
            SELECT SINGLE FROM iv_sadl_cpluser
              FIELDS name_text, smtp_addr
              WHERE bname = @<lv_uname> INTO @DATA(ls_mail).
            lrf_bcs->add_recipient( cl_cam_address_bcs=>create_internet_address( i_address_string = CONV #( ls_mail-smtp_addr )
                                                                                 i_address_name   = CONV #( ls_mail-smtp_addr ) ) ).
          ELSE.
            ASSIGN COMPONENT 'EMAIL' OF STRUCTURE <ls_recv> TO FIELD-SYMBOL(<lv_mail>).   " ELSE UNASSIGN.
            ASSIGN COMPONENT 'NAME'  OF STRUCTURE <ls_recv> TO FIELD-SYMBOL(<lv_name>) . " ELSE UNASSIGN.
            IF <lv_mail> IS ASSIGNED AND <lv_name> IS ASSIGNED.
              lrf_bcs->add_recipient( cl_cam_address_bcs=>create_internet_address( i_address_string = CONV #( <lv_mail> )
                                                                                   i_address_name   = CONV #( <lv_name> ) ) ).
            ENDIF.
          ENDIF.
        ENDLOOP.

        lrf_bcs->set_send_immediately( abap_true ).  "true:async
        lrf_bcs->set_status_attributes( zca01_n ).
        rv_return = lrf_bcs->send( i_with_error_screen = abap_on ).
        CHECK rv_return = abap_true.
        COMMIT WORK.

      CATCH cx_root.
        rv_return = zca01_error.
    ENDTRY.

  ENDMETHOD .


  method SET_CHANGED_STATUS.

    FIELD-SYMBOLS : <lt_data> TYPE table,
                    <lv_flg>  TYPE any,
                    <lv_icon> TYPE any.

    CASE iv_changed.
*--------------------------------------------------------------------*
      WHEN c_saved. "SAVED STATUS
*--------------------------------------------------------------------*
        av_saved = abap_true.

        CLEAR av_changed.

        ASSIGN ap_data->* TO <lt_data>.
        CHECK <lt_data> IS ASSIGNED.

        LOOP AT <lt_data> ASSIGNING FIELD-SYMBOL(<ls_data>).
          ASSIGN COMPONENT ac_stat_flg  OF STRUCTURE <ls_data> TO <lv_flg>.
          ASSIGN COMPONENT ac_status    OF STRUCTURE <ls_data> TO <lv_icon>.
          CHECK <lv_flg> IS ASSIGNED.
          CASE <lv_flg>.
            WHEN c_new OR c_change OR c_upload. "New or changed flag line -> normal line
              <lv_flg>  = c_orign.
              <lv_icon> = set_icon( c_saved ).
            WHEN c_delete.  "deletion flag line -> trash (db delete )
              <lv_flg>  = c_trash.
              <lv_icon> = set_icon( c_trash ).
            WHEN OTHERS.
              "그외에 상태값은 현상 유지(아이콘 포함)
          ENDCASE.
        ENDLOOP.

*--------------------------------------------------------------------*
      WHEN OTHERS.
*--------------------------------------------------------------------*
        av_saved   = abap_false.
        av_changed = iv_changed.

        IF cs_line IS SUPPLIED.
          ASSIGN COMPONENT ac_stat_flg  OF STRUCTURE cs_line TO <lv_flg>.
          ASSIGN COMPONENT ac_status    OF STRUCTURE cs_line TO <lv_icon>.

          CASE <lv_flg>.
            WHEN c_orign OR c_normal.
              <lv_flg>  = c_change.
              <lv_icon> = set_icon( <lv_flg> ).
            WHEN OTHERS.
              <lv_icon> = set_icon( <lv_flg> ).
          ENDCASE.
        ENDIF.

    ENDCASE.

  endmethod.


  METHOD set_display.
    DATA : lv_save    TYPE char01,
           ls_variant TYPE disvariant,
           lv_default TYPE char01.

    FIELD-SYMBOLS : <lrf_main> TYPE REF TO cl_gui_docking_container,
                    <lrf_body> TYPE REF TO cl_gui_container,
                    <lrf_head> TYPE REF TO cl_gui_container.

    IF crf_main IS SUPPLIED.
      ASSIGN crf_main TO <lrf_main>.
    ELSE.
      ASSIGN arf_con_main TO <lrf_main>.
    ENDIF.

    IF crf_head IS SUPPLIED.
      ASSIGN crf_head TO <lrf_head>.
    ELSE.
      ASSIGN arf_con_head TO <lrf_head>.
    ENDIF.

    IF crf_body IS SUPPLIED.
      ASSIGN crf_body TO <lrf_body>.
    ELSE.
      ASSIGN arf_con_body TO <lrf_body>.
    ENDIF.

    GET REFERENCE OF ct_data INTO ap_data.

    DATA(lt_comp) = CAST cl_abap_structdescr( CAST cl_abap_tabledescr( cl_abap_structdescr=>describe_by_data( ct_data ) )->get_table_line_type( ) )->get_components( ).
    DELETE lt_comp WHERE as_include IS INITIAL.
    LOOP AT lt_comp INTO DATA(ls_comp).
      IF ls_comp-type->get_relative_name( ) = c_default_str.
        DATA(lv_valid) = abap_true. EXIT.
      ENDIF.
    ENDLOOP.
    IF lv_valid IS INITIAL.
      MESSAGE |{ replace( val = TEXT-004 sub = c_ampersand with = c_class_name ) }| TYPE c_success DISPLAY LIKE c_error.
      LEAVE TO CURRENT TRANSACTION. "Declare 'Include type &=>TS_CA_STR' in the CT_DATA.
    ENDIF.
*// Sample for create dynamic table
*--------------------------------------------------------------------*
*    DATA: lt_comp TYPE abap_component_tab,
*          lp_data TYPE REF TO data.
*    lt_comp = VALUE #( ( name = ''
*                         type = CAST cl_abap_structdescr( cl_abap_typedescr=>describe_by_data(  VALUE c_class_name=>ts_ca_str( ) ) )
*                         as_include = 'X'
*                         ) ).
*
*    DATA(lp_descr) = cl_abap_tabledescr=>create( cl_abap_structdescr=>create( lt_comp ) ).
*    CREATE DATA lp_data TYPE HANDLE lp_descr.
*--------------------------------------------------------------------*

    as_display_option = COND #( WHEN is_display_option IS INITIAL
                                  THEN VALUE #( i_save = c_all
                                                i_bypassing_buffer = abap_on )
                                  ELSE is_display_option ).

    IF <lrf_body> IS NOT BOUND.
      set_main_container( EXPORTING iv_with_header = iv_with_html_header
                                    iv_head_height = iv_head_height
                           CHANGING crf_main       = <lrf_main>
                                    crf_head       = <lrf_head>
                                    crf_body       = <lrf_body> ).
    ENDIF.

    CHECK <lrf_body> IS BOUND.

    arf_grid = NEW #( i_parent = <lrf_body> ).
    arf_grid->set_grid_name( av_grid_name ).

*// Set Layout
    as_layo = VALUE #( sel_mode   = c_d
                       cwidth_opt = abap_on
                       no_author  = abap_on
                       no_keyfix  = abap_on
                       no_rowins  = abap_on
                       no_rowmove = abap_on
                       ctab_fname = ac_cellc
                       stylefname = ac_cells ).
    on_set_layout( CHANGING cs_layo = as_layo ).

*// Set fieldcatalog
    at_fcat = set_fieldcat( ct_data ).
    LOOP AT at_fcat ASSIGNING FIELD-SYMBOL(<ls_fcat>).
      CASE <ls_fcat>-fieldname.
        WHEN ac_status.
          <ls_fcat>-icon = abap_true.
        WHEN ac_stat_flg OR 'CELLS' OR 'CELLC' OR 'RETURN'.
          <ls_fcat>-tech = abap_true.
      ENDCASE.
      IF <ls_fcat>-no_sign IS NOT INITIAL.
        <ls_fcat>-no_sign = abap_off.
      ENDIF.
    ENDLOOP.
    on_set_fcat( CHANGING ct_fcat = at_fcat ).

*// Optimize column width by heading & column values
    IF iv_opt_width_by_val IS NOT INITIAL.
      optimize_col_width( ).
    ENDIF.

    IF <lrf_head> IS BOUND.
      arf_con_head = <lrf_head>.
      IF arf_docu IS NOT BOUND.
        arf_docu = NEW #( style = 'ALV_GRID' ).
      ELSE.
        arf_docu->initialize_document( ).
      ENDIF.
    ENDIF.

*// Set Event handler
    as_button     = is_button.
    as_event_list = is_set_event.

    IF as_event_list-use_multi_error IS NOT INITIAL.
      as_event_list-double_click = abap_on.
    ENDIF.

    set_event_handler( as_event_list ).

*// Exclude standard toolbar button
    on_exclude_std_toolbar( CHANGING ct_exclud_toolbar = at_toolbar_exclud ).

    av_change_mode = iv_default_change.

*// Default set table data
    IF iv_manual_porting IS INITIAL.
      set_porting_data( ).
    ENDIF.

*// Set sort
    on_set_sort( IMPORTING et_sort = at_sort ).

*// Set Variant
    on_set_variant( CHANGING cs_variant = as_variant ).
    IF as_variant IS INITIAL.
      as_variant = VALUE #( report = sy-cprog ).
    ENDIF.

*--------------------------------------------------------------------*
* SET_TABLE_FOR_FIRST_DISPLAY
*--------------------------------------------------------------------*
    arf_grid->arf_tool = me.
    CALL METHOD arf_grid->set_table_for_first_display
      EXPORTING
        i_buffer_active               = as_display_option-i_buffer_active
        i_bypassing_buffer            = as_display_option-i_bypassing_buffer
        i_consistency_check           = as_display_option-i_consistency_check
        i_save                        = as_display_option-i_save    "A:ALL, X:GLOBAL, U:USER
        i_default                     = as_display_option-i_default "user default layout
        is_variant                    = as_variant
        is_layout                     = as_layo
        it_toolbar_excluding          = at_toolbar_exclud
        it_except_qinfo               = at_qinfo
      CHANGING
        it_outtab                     = ct_data
        it_fieldcatalog               = at_fcat
        it_sort                       = at_sort
        it_filter                     = at_filter
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.


  ENDMETHOD.


  METHOD set_event_handler.

    _l_event_handler is_set_event-button_click           evt_alv_button_click     .
    _l_event_handler is_set_event-data_changed           evt_data_changed         .
    _l_event_handler is_set_event-data_changed_finished  evt_data_changed_finished.
    _l_event_handler is_set_event-double_click           evt_double_click         .
    _l_event_handler is_set_event-hotspot_click          evt_hotspot_click        .
    _l_event_handler is_set_event-onf1                   evt_onf1                 .
    _l_event_handler is_set_event-onf4                   evt_onf4                 .
    _l_event_handler is_set_event-subtotal_text          evt_subtotal_text        .
    _l_event_handler is_set_event-toolbar                evt_toolbar              .
    _l_event_handler is_set_event-user_command           evt_user_command         .

    IF is_set_event-data_changed          IS NOT INITIAL OR
       is_set_event-data_changed_by_cell  IS NOT INITIAL OR
       is_set_event-data_changed_finished IS NOT INITIAL.
      arf_grid->register_edit_event( cl_gui_alv_grid=>mc_evt_modified ).
      arf_grid->register_edit_event( cl_gui_alv_grid=>mc_evt_enter ).
    ENDIF.

    IF is_set_event-onf4 IS NOT INITIAL.
      arf_grid->register_f4_for_fields( it_f4 = on_set_f4_fields( ) ).
    ENDIF.

    IF is_set_event-drop_down IS NOT INITIAL.
      on_set_drop_down( IMPORTING
                          et_drop_down       = DATA(lt_drop_down)
                          et_drop_down_alias = DATA(lt_drop_down_alias) ).
      arf_grid->set_drop_down_table( it_drop_down       = lt_drop_down
                                     it_drop_down_alias = lt_drop_down_alias ).
    ENDIF.

    IF arf_docu IS BOUND.
      SET HANDLER evt_top_of_page FOR arf_grid.
      arf_grid->list_processing_events( i_event_name = 'TOP_OF_PAGE'
                                        i_dyndoc_id  = arf_docu ).
    ENDIF.

  ENDMETHOD.


  METHOD set_fieldcat.

    TRY.
        cl_salv_table=>factory( IMPORTING r_salv_table   = DATA(lrf_salv)
                                CHANGING  t_table        = it_table ).

        rt_fcat = cl_salv_controller_metadata=>get_lvc_fieldcatalog(
                    r_columns      = lrf_salv->get_columns( )
                    r_aggregations = lrf_salv->get_aggregations( ) ).
      CATCH cx_root.
        RETURN.
    ENDTRY.
  ENDMETHOD.


  METHOD set_header_display.

    CHECK arf_docu IS BOUND.

    DATA(lt_header) = COND #( WHEN it_header IS INITIAL THEN at_header
                                                        ELSE it_header ).

    arf_docu->initialize_document( ).

*-- Redefine area ---------------------------------------------------*
    on_set_header_item( IMPORTING ev_col1_ratio   = DATA(lv_col1_ratio)
                                  ev_col2_ratio   = DATA(lv_col2_ratio)
                                  ev_col3_ratio   = DATA(lv_col3_ratio)
                                  ev_exclud_info  = DATA(lv_ex_info)
                        CHANGING ct_header = lt_header ).
*--------------------------------------------------------------------*

*// Set document object
    arf_docu->add_table( EXPORTING no_of_columns = 3
                                   with_heading  = abap_off
                                   width         = c_width_100p
                                   border        = c_zero
                         IMPORTING table         = DATA(lrf_table) ).

    lrf_table->add_column( EXPORTING width  = COND #( WHEN lv_col1_ratio IS INITIAL THEN c_width_20p ELSE lv_col1_ratio )
                           IMPORTING column = DATA(lrf_col1) ).

    lrf_table->add_column( EXPORTING width  = COND #( WHEN lv_col2_ratio IS INITIAL THEN c_width_20p ELSE lv_col2_ratio )
                           IMPORTING column = DATA(lrf_col2) ).

    lrf_table->add_column( EXPORTING width  = COND #( WHEN lv_col3_ratio IS INITIAL THEN c_width_60p ELSE lv_col3_ratio )
                           IMPORTING column = DATA(lrf_col3) ).

*// Set heder item
    LOOP AT lt_header INTO DATA(ls_header).
      lrf_table->new_row( ).
      IF ls_header-index IS INITIAL.
        lrf_col1->new_line( ). CONTINUE.
      ENDIF.
      DO 3 TIMES.
        CASE sy-index.
          WHEN 1. "COLUMN1
            set_html_contents( EXPORTING iv_col_index = sy-index
                                         is_header    = ls_header
                                CHANGING crf_area     = lrf_col1 ).
          WHEN 2. "COLUMN2
            ls_header-col2 = |{ ls_header-col2 WIDTH = 30 ALIGN = RIGHT PAD = ` ` }|.
            set_html_contents( EXPORTING iv_col_index = sy-index
                                         is_header    = ls_header
                                CHANGING crf_area     = lrf_col2 ).
          WHEN 3. "COLUMN3
            set_html_contents( EXPORTING iv_col_index = sy-index
                                         is_header    = ls_header
                                CHANGING crf_area     = lrf_col3 ).
        ENDCASE.
      ENDDO.
      CLEAR ls_header.
    ENDLOOP.

*// Add information line
    IF lv_ex_info IS INITIAL.
      arf_docu->add_table( EXPORTING no_of_columns = 1
                                     width         = c_width_100p
                                     border        = c_zero
                           IMPORTING table         = DATA(lrf_sub_tab) ).
      lrf_sub_tab->add_column( EXPORTING width  = c_width_100p
                               IMPORTING column = DATA(lrf_sub_col) ).
      lrf_sub_col->new_line( ).
      lrf_sub_col->add_icon( sap_icon       = 'ICON_PARAMETER'
                             sap_size       = cl_dd_area=>small ).
      lrf_sub_col->add_text( text           = |T-CODE : { sy-tcode }{ COND #( WHEN sy-tcode <> sy-cprog THEN |( { sy-cprog } )| ) } / { CONV dats( sy-datum ) DATE = ISO } / { CONV tims( sy-uzeit  ) TIME = ENVIRONMENT }|
                             sap_fontstyle  = cl_dd_area=>sans_serif
                             sap_fontsize   = cl_dd_area=>small ).
    ENDIF.

*// Display Viewer
    arf_docu->merge_document( ).
    CALL METHOD arf_docu->display_document
      EXPORTING
        reuse_control      = abap_true
        parent             = arf_con_head
      EXCEPTIONS
        html_display_error = 1.

  ENDMETHOD.


  METHOD set_html_contents.

*    DATA: lv_pos TYPE i.
*
*    ASSIGN COMPONENT |COL{ iv_col_index }| OF STRUCTURE is_header TO FIELD-SYMBOL(<lv_col>).
*    CHECK <lv_col> IS ASSIGNED.
*
*    DATA(ls_attr) = VALUE #( is_header-attr[ col_pos = iv_col_index ] OPTIONAL ).
*
*    IF ls_attr-input IS NOT INITIAL.
*      SEARCH crf_area->html_table FOR crf_area->cursor.
*      IF sy-subrc IS INITIAL.
*        lv_pos = sy-tabix.
*      ENDIF.
*
*      crf_area->html_insert( EXPORTING contents = |<FORM method=post action=SAPEVENT:{ <lv_col> }?COL1={ is_header-col1 }&COL2={ is_header-col2 }&COL3={ is_header-col3 }&COL4={ is_header-par_name }>|
*                             CHANGING  position = lv_pos ).
*      crf_area->add_icon( sap_icon = 'ICON_SEARCH' ).
*      crf_area->html_insert( EXPORTING contents = |<INPUT type=text name={ is_header-par_name } VALUE={ <lv_col> }>|
*                             CHANGING  position = lv_pos ).
*      crf_area->html_insert( EXPORTING contents = |</FORM>|
*                             CHANGING  position = lv_pos ).
*      RETURN.
*    ENDIF.
*
*    IF ls_attr-button IS NOT INITIAL.
*      SEARCH crf_area->html_table FOR crf_area->cursor.
*      IF sy-subrc IS INITIAL.
*        lv_pos = sy-tabix.
*      ENDIF.
*
*      crf_area->html_insert( EXPORTING contents = |<FORM method=post action=SAPEVENT:{ <lv_col> }?COL1={ is_header-col1 }&COL2={ is_header-col2 }&COL3={ is_header-col3 }&COL4={ is_header-par_name }>|
*                             CHANGING  position = lv_pos ).
*
*      IF ls_attr-icon_name IS INITIAL.
*        crf_area->html_insert( EXPORTING contents = |<INPUT type=submit VALUE={ <lv_col> }>|
*                               CHANGING  position = lv_pos ).
*      ELSE.
*        crf_area->html_insert( EXPORTING contents = |<button style="width:22px;border:0" onClick="toggle( );">|
*                               CHANGING  position = lv_pos ).
*
*        crf_area->add_icon( sap_icon = ls_attr-icon_name
*                            sap_size = 'SMALL' ).
*        crf_area->html_insert( EXPORTING contents = |</button>|
*                               CHANGING  position = lv_pos ).
*        IF <lv_col> IS NOT INITIAL.
*          crf_area->add_text( text         = CONV #( <lv_col> )
*                              sap_style    = ls_attr-sap_style
*                              sap_emphasis = ls_attr-sap_emphasis
*                              sap_color    = ls_attr-sap_color ).
*        ENDIF.
*      ENDIF.
*
*      crf_area->html_insert( EXPORTING contents = |</FORM>|
*                             CHANGING  position = lv_pos ).
*      RETURN.
*    ENDIF.
*
*    IF ls_attr-icon_name IS NOT INITIAL.
*      crf_area->add_icon( sap_icon = ls_attr-icon_name
*                          sap_size = 'SMALL' ).
*    ENDIF.
*
*    CHECK <lv_col> IS NOT INITIAL.
*
*    crf_area->add_text( text         = CONV #( <lv_col> )
*                        sap_style    = ls_attr-sap_style
*                        sap_emphasis = ls_attr-sap_emphasis
*                        sap_color    = ls_attr-sap_color ).

  ENDMETHOD.


  method SET_ICON.

    rv_icon = SWITCH #( iv_status WHEN c_new      THEN ac_icon_new_line    "NEW LINE                 ( only New )
                                  WHEN c_change   THEN ac_icon_chg_line    "CHANGE LINE
                                  WHEN c_delete   THEN ac_icon_del_flag    "DELETION FLAG LINE       ( can not Change )
                                  WHEN c_trash    THEN ac_icon_deleted     "TRASH (DB DELETE ) LINE  ( Internal status )
                                  WHEN c_upload   THEN ac_icon_upload      "EXCEL UPLOAD LINE        ( New or Change )
                                  WHEN c_error    THEN ac_icon_error       "ERROR LINE               ( New or Change )
                                  WHEN c_multerr  THEN ac_icon_error_multi "MULTI ERROR LINE         ( New or Change )
                                  WHEN c_saved    THEN ac_icon_saved       "SAVE LINE                ( Internal status )
                                  WHEN c_recovery THEN ac_icon_undo        "RECOVERY LINE            ( Internal status )
                                  WHEN c_orign    THEN ac_icon_normal      "NORMAL LINE ( ORIGNAL )  ( only Change )
                                  WHEN c_normal   THEN ac_icon_normal      "LINE LINE                ( if not porting data -> required custom logic )
                                                  ELSE space ).
    IF iv_status = c_error.
      av_error = abap_true.
    ENDIF.

  endmethod.


  METHOD set_line_style.

    FIELD-SYMBOLS : <lt_cell> TYPE lvc_t_styl,
                    <lt_scol> TYPE lvc_t_scol.

    ASSIGN COMPONENT ac_cells    OF STRUCTURE cs_line TO <lt_cell>.
    ASSIGN COMPONENT ac_cellc    OF STRUCTURE cs_line TO <lt_scol>.
    ASSIGN COMPONENT ac_stat_flg OF STRUCTURE cs_line TO FIELD-SYMBOL(<lv_flag>).

    CLEAR <lt_cell>.
    <lt_cell> = VALUE #( LET
      t_fcat = SWITCH #( iv_case WHEN c_insert            THEN it_edit_fcat
                                 WHEN c_delete            THEN at_fcat
                                 WHEN c_recovery          THEN VALUE #( FOR wa IN it_edit_fcat WHERE ( key = abap_off ) ( wa ) )
        ELSE SWITCH #( <lv_flag> WHEN c_delete OR c_trash THEN at_fcat
                                                          ELSE it_edit_fcat )
                                                               )
     v_style = SWITCH #( iv_case WHEN c_insert            THEN c_enable
                                 WHEN c_delete            THEN c_disable
                                 WHEN c_recovery          THEN c_enable
        ELSE SWITCH #( <lv_flag> WHEN c_new OR c_upload   THEN c_enable
                                 WHEN c_delete OR c_trash THEN c_disable
                                                          ELSE abap_false  )
                                                          )
     IN
     FOR wa IN t_fcat ( fieldname = wa-fieldname
                        style     = SWITCH #( v_style WHEN c_enable  THEN cl_gui_alv_grid=>mc_style_enabled
                                                      WHEN c_disable THEN cl_gui_alv_grid=>mc_style_disabled
                                 ELSE COND #( WHEN wa-key IS INITIAL THEN cl_gui_alv_grid=>mc_style_enabled
                                                                     ELSE cl_gui_alv_grid=>mc_style_disabled )
                       ) ) ).

    "Useable style set by line
    on_set_line_style( EXPORTING iv_index = iv_index
                                 is_line  = cs_line
                       CHANGING  ct_cells = <lt_cell>
                                 ct_cellc = <lt_scol> ).

  ENDMETHOD.


  method SET_MAIN_CONTAINER.
    DATA: lv_height TYPE i.

    IF crf_main IS NOT BOUND.
*// Create Docking Container
      crf_main = NEW cl_gui_docking_container( repid     = sy-cprog
                                               dynnr     = sy-dynnr
                                               side      = cl_gui_docking_container=>dock_at_top
                                               extension = 10000 ).
    ENDIF.

*// Split Container (1 Row:header 2 Row: ALV Grid)
    DATA(lrf_splitter) = NEW cl_gui_splitter_container( parent                  = crf_main
                                                        no_autodef_progid_dynnr = 'X'
                                                        rows                    = COND #( WHEN iv_with_header IS INITIAL THEN 1 ELSE 2 )
                                                        columns                 = 1 ).

    IF iv_with_header IS INITIAL.
      crf_body = lrf_splitter->get_container( row = 1 column = 1 ).
    ELSE.
      lv_height = COND #( WHEN iv_head_height IS INITIAL
                            THEN LET v_height = 30 * lines( at_header )
                                 IN
                                 COND #( WHEN v_height IS INITIAL THEN 50 ELSE v_height )
                                                                  ELSE iv_head_height ).

      lrf_splitter->set_row_mode( mode = cl_gui_splitter_container=>type_movable ).
      lrf_splitter->set_row_height( id = 1 height = lv_height ).
*  lrf_splitter->set_border( border = space ).

*// Set Header Cocntainer
      crf_head = lrf_splitter->get_container( row = 1 column = 1 ).

*// Set Body Container
      crf_body = lrf_splitter->get_container( row = 2 column = 1 ).

    ENDIF.

  endmethod.


  METHOD SET_MULTI_MESSAGE.

    FIELD-SYMBOLS <lt_return> TYPE bapiret2_t.

    ASSIGN COMPONENT iv_msg_fname OF STRUCTURE cs_line TO <lt_return>.
    CHECK <lt_return> IS ASSIGNED.
    CASE iv_case.
      WHEN c_add.
        INSERT LINES OF it_return INTO TABLE <lt_return>.
      WHEN c_delete.
        DELETE <lt_return>.
      WHEN c_modify.
        LOOP AT it_return INTO DATA(ls_return).
          MODIFY <lt_return> FROM ls_return TRANSPORTING type
                                                         id
                                                         number
                                                         message
                                                         log_no
                                                         log_msg_no
                                                         message_v1
                                                         message_v2
                                                         message_v3
                                                         message_v4
                                                         parameter
                                                         system     WHERE field = ls_return-field
                                                                      AND row   = ls_return-row.
          IF sy-subrc IS NOT INITIAL.
            APPEND ls_return TO <lt_return>.
          ENDIF.
        ENDLOOP.
    ENDCASE.

    CHECK irf_changed IS SUPPLIED.

    irf_changed->modify_cell( i_row_id    = iv_index
                              i_fieldname = iv_msg_fname
                              i_value     = <lt_return> ).

  ENDMETHOD.


  METHOD set_porting_data.
    FIELD-SYMBOLS : <lt_data> TYPE table,
                    <lv_flag> TYPE any,
                    <lv_icon> TYPE any.

    CHECK ap_data IS BOUND.

    ASSIGN ap_data->* TO <lt_data>.

    DATA(lt_edit_fcat) = VALUE lvc_t_fcat( FOR fcat IN at_fcat WHERE ( edit = abap_true ) ( fcat ) ).

    LOOP AT <lt_data> ASSIGNING FIELD-SYMBOL(<ls_data>).
      DATA(lv_index) = sy-tabix.

      ASSIGN COMPONENT: ac_stat_flg OF STRUCTURE <ls_data> TO <lv_flag>,
                        ac_status   OF STRUCTURE <ls_data> TO <lv_icon>.

      "STAT_FLG 'N':New line, 'C':Change line, 'D':Deletion flag, 'O'or' ':No event line(orignal)
      IF <lv_icon> IS ASSIGNED AND <lv_icon> IS INITIAL.
        <lv_flag> = c_orign.
        <lv_icon> = set_icon( <lv_flag> ).
      ENDIF.

      "Set line style
      set_line_style( EXPORTING it_edit_fcat = lt_edit_fcat
                                iv_index     = lv_index
                      CHANGING  cs_line      = <ls_data> ).

      CLEAR : lv_index.
    ENDLOOP.

    "When use change toggle button
    IF as_button-change_toggle IS NOT INITIAL.
      arf_grid->set_ready_for_input( COND #( WHEN av_change_mode IS INITIAL THEN 0 ELSE 1 ) ).
    ELSEIF av_change_mode IS NOT INITIAL.
      arf_grid->set_ready_for_input( 1 ).
    ENDIF.

  ENDMETHOD.


  METHOD  set_process_log             .
  ENDMETHOD .


  METHOD  set_screen_select_options   .
    CALL FUNCTION 'SELECT_OPTIONS_RESTRICT'
      EXPORTING
        program     = CONV programm( iv_program )
        restriction = VALUE sscr_restrict( opt_list_tab   = VALUE #( FOR s_opt IN it_sel_parm_name
                                                                    ( VALUE #( name       = s_opt-fieldname
                                                                               options-eq = 'X'
                                                                               options-cp = 'X' ) ) )
                                           ass_tab        = VALUE #( FOR s_ass IN it_sel_parm_name
                                                                    ( VALUE #( kind       = 'S'
                                                                               name       = s_ass-fieldname
                                                                               sg_main    = 'I'
                                                                               op_main    = s_ass-fieldname ) ) )
                                                                       )
      EXCEPTIONS
        OTHERS      = 9.
  ENDMETHOD .


  METHOD set_toolbar_button.

    IF is_button-change_toggle IS NOT INITIAL.
      DATA(lrf_cl_ctmenu) = NEW cl_ctmenu( ).

      INSERT VALUE #( function  = ac_f_change_toggle
                      icon      = icon_toggle_display_change
                      quickinfo = TEXT-001  "'Change ->Display mode toggle'
                      butn_type = 1 ) INTO crf_object->mt_toolbar INDEX 1.
      INSERT VALUE #( butn_type = 3 ) INTO crf_object->mt_toolbar INDEX 2.

      lrf_cl_ctmenu->add_function( fcode = ac_f_change
                                   text  = TEXT-002 "'Change mode'
                                   checked = av_change_mode
                                   icon  = icon_change ).
      lrf_cl_ctmenu->add_function( fcode = ac_f_display
                                   text  = TEXT-003 "'Display mode'
                                   checked = SWITCH #( av_change_mode WHEN abap_on THEN abap_off ELSE abap_on )
                                   icon  = icon_display ).

      APPEND VALUE stb_btnmnu( function = ac_f_change_toggle
                               ctmenu   = lrf_cl_ctmenu ) TO crf_object->mt_btnmnu.
    ENDIF.

    _l_add_button   is_button-refresh       ac_f_refresh       icon_refresh                TEXT-010 '0' '' '' ''.
    _l_add_button   is_button-select_all    ac_f_select_all    icon_select_all             TEXT-011 '0' '' '' ''.
    _l_add_button   is_button-deselect_all  ac_f_deselect_all  icon_deselect_all           TEXT-012 '0' '' '' ''.

    IF av_change_mode IS NOT INITIAL.
      IF is_button-multi_insert_num IS NOT INITIAL.
        DATA(lv_madd_txt) = |Add { is_button-multi_insert_num ALPHA = OUT }rows|.
      ENDIF.
      _l_add_button is_button-insert_row       ac_f_insert_row    icon_insert_row             TEXT-013 '0' '' '' ''.
      _l_add_button is_button-multi_insert_num ac_f_multi_insert  icon_insert_multiple_lines  TEXT-014 '0' '' lv_madd_txt ''.
      _l_add_button is_button-delete_row       ac_f_delete_row    icon_delete_row             TEXT-015 '0' '' '' ''.
      _l_add_button is_button-undo             ac_f_undo          icon_system_redo            TEXT-016 '0' '' '' ''.
      _l_add_button is_button-upload           ac_f_upload        icon_xls                    TEXT-017 '0' '' '' ''.
    ENDIF.
    _l_add_button   is_button-download         ac_f_download      icon_xxl                    TEXT-018 '0' '' '' ''.
    _l_add_button   is_button-move_up          ac_f_move_up       icon_next_value             ''       '0' '' '' ''.
    _l_add_button   is_button-move_down        ac_f_move_down     icon_previous_value         ''       '0' '' '' ''.
  ENDMETHOD.


  METHOD SHOW_MULTI_MESSAGE.

    CHECK it_return IS NOT INITIAL.

    CALL FUNCTION 'MESSAGES_INITIALIZE'
      EXCEPTIONS
        log_not_active       = 1
        wrong_identification = 2
        OTHERS               = 3.

    LOOP AT it_return INTO DATA(ls_return).
      IF ls_return-id IS INITIAL.
        ls_return-id      = '00'.
        ls_return-number  = '001'.
      ENDIF.

      IF ls_return-message IS NOT INITIAL.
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
        object             = 'Show Message'
        i_use_grid         = 'X'
      EXCEPTIONS
        inconsistent_range = 1
        no_messages        = 2
        OTHERS             = 3.

  ENDMETHOD.


  METHOD  show_progress_percentage    .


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


  ENDMETHOD .
ENDCLASS.
