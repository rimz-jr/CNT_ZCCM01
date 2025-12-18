*&---------------------------------------------------------------------*
*& Include          ZCCA001F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form INIT_VALUE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM INIT_VALUE .

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  SELECTED_DATA_RTN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SELECTED_DATA_RTN .
* - Prefix 정의 - Form Parameter
*   1. PT_ : Internal Table or Ranges
*   2. PS_ : Structure
*   3. PV_ : Variables
*   4. PR_ : Reference Variables

*-- SELECTED MAIN DATA
  PERFORM SELECTED_MAIN_DATA_RTN.

*-- MODIFY_DATA
  PERFORM MODIFY_DATA.


  IF GT_DISPLAY[] IS INITIAL.
    MESSAGE S011 DISPLAY LIKE 'E'.
  ELSE.
    MESSAGE S010.
  ENDIF.


ENDFORM. " SELECTED_DATA_RTN
*&---------------------------------------------------------------------*
*&      Form  SELECTED_MAIN_DATA_RTN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SELECTED_MAIN_DATA_RTN .
* - Prefix 정의 - Form Parameter
*   1. PT_ : Internal Table or Ranges
*   2. PS_ : Structure
*   3. PV_ : Variables
*   4. PR_ : Reference Variables

  DATA: LS_DESCR_UP LIKE LINE OF SO_DESCR,
        LT_DESCR_UP LIKE TABLE OF LS_DESCR_UP.

  "__ 내역 대문자 검색
  LOOP AT SO_DESCR.
    CLEAR: LS_DESCR_UP.
    MOVE-CORRESPONDING SO_DESCR TO LS_DESCR_UP.

    TRANSLATE LS_DESCR_UP TO UPPER CASE.
    APPEND LS_DESCR_UP TO LT_DESCR_UP.
  ENDLOOP.


  "__ 데이터 조회
  SELECT *
    FROM ZCCAT0010
   WHERE CD_CLASS          IN @SO_CLASS
     AND UPPER( CD_DESCR ) IN @LT_DESCR_UP
   ORDER BY CD_CLASS
    INTO CORRESPONDING FIELDS OF TABLE @GT_DISPLAY.

ENDFORM. " SELECTED_MAIN_DATA_RTN
*&---------------------------------------------------------------------*
*&      Form  MODIFY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM MODIFY_DATA.

* - Prefix 정의 - Form Parameter
*   1. PT_ : Internal Table or Ranges
*   2. PS_ : Structure
*   3. PV_ : Variables
*   4. PR_ : Reference Variables



ENDFORM. " MODIFY_DATA
*&---------------------------------------------------------------------*
*&      Form  EVENT_TOOLBAR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EVENT_TOOLBAR
       USING PR_OBJECT     TYPE REF TO CL_ALV_EVENT_TOOLBAR_SET
             PV_INTERACTIVE TYPE CHAR01
             PR_SENDER     TYPE REF TO CL_GUI_ALV_GRID.

* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables

* - BUTTON TYPE - BTYPE.
*  0 버튼(일반)
*  1 메뉴 및 기본 버튼
*  2 메뉴
*  3 분리자
*  4 라디오 버튼
*  5 체크박스
*  6 메뉴 엔트리

  CASE PR_SENDER.
    WHEN GR_GRID_DATA.

      "ADD_BUTTON : OBJECT, BTYPE, FUNC, ICON, INFO, TEXT, DISABLE
      PERFORM ADD_BUTTON
        USING: PR_OBJECT '3' SPACE SPACE SPACE SPACE SPACE, "분리자

               PR_OBJECT '0' '&SAV' ICON_SYSTEM_SAVE TEXT-BT1
                 TEXT-BT1 SPACE.

    WHEN OTHERS.
  ENDCASE.


ENDFORM. " EVENT_TOOLBAR
*&---------------------------------------------------------------------*
*&      Form ADD_BUTTON
*&---------------------------------------------------------------------*
FORM ADD_BUTTON USING PR_OBJECT TYPE REF TO CL_ALV_EVENT_TOOLBAR_SET
                    PV_BTYPE
                    PV_FUNC
                    PV_ICON
                    PV_INFO
                    PV_TEXT
                    PV_DISA.

  DATA: LS_BUTTON TYPE STB_BUTTON,
        LS_BTNMNU TYPE STB_BTNMNU,

        LT_BUTTON TYPE TTB_BUTTON,
        LT_BTNMNU TYPE TTB_BTNMNU.

  CLEAR LS_BUTTON.
  LS_BUTTON-BUTN_TYPE = PV_BTYPE.
  LS_BUTTON-FUNCTION  = PV_FUNC.
  LS_BUTTON-ICON      = PV_ICON.
  LS_BUTTON-QUICKINFO = PV_INFO.

  LS_BUTTON-TEXT      = PV_TEXT.
  LS_BUTTON-DISABLED  = PV_DISA.

  APPEND LS_BUTTON TO PR_OBJECT->MT_TOOLBAR.

ENDFORM. " ADD_BUTTON

*&---------------------------------------------------------------------*
*&      Form  EVENT_USER_COMMAND
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EVENT_USER_COMMAND USING PV_UCOMM TYPE SY-UCOMM
                               PR_SENDER TYPE REF TO CL_GUI_ALV_GRID.

* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_  : Reference Variables

**  CLEAR: GT_ROWS, GT_ROWS[].
**  "선택 ROW가져오기
**  CALL METHOD PR_SENDER->GET_SELECTED_ROWS
**    IMPORTING
**      ET_INDEX_ROWS = GT_ROWS[].

  CLEAR: GV_EXIT, GV_ANSWER.

  CASE PR_SENDER.
    WHEN GR_GRID_DATA.
      CASE PV_UCOMM.
*        WHEN '&APD'.   "-- 행 추가
*        WHEN '&INS'.   "-- 행 삽입
*        WHEN '&DEL'.   "-- 행 삭제
        WHEN '&SAV'.

          "__ 대분류 선택여부
          IF GS_SEL_CLASS-CD_CLASS IS INITIAL.
            MESSAGE S000 WITH TEXT-E01 DISPLAY LIKE 'E'.
            EXIT.
          ENDIF.

          "__ CHECK DATA
          PERFORM CHECK_SAVED_CODE_DATA_RTN.
          CHECK GV_EXIT IS INITIAL.


          "__ POPUP TO CONFIRM
          PERFORM POPUP_TO_CONFIRM USING TEXT-PT1
                                         TEXT-QT1.
          CHECK GV_ANSWER EQ '1'.

          "__ SAVE
          PERFORM SAVE_CODE_DATA_RTN USING PR_SENDER.

      ENDCASE.
    WHEN OTHERS.
  ENDCASE.


ENDFORM. " EVENT_USER_COMMAND
*&---------------------------------------------------------------------*
*&      Form  EVENT_DATA_CHANGED
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EVENT_DATA_CHANGED
       USING PR_DATA_CHANGED TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL
             PV_ONF4          TYPE CHAR01
             PV_ONF4_BEFORE   TYPE CHAR01
             PV_ONF4_AFTER    TYPE CHAR01
             PV_UCOMM         TYPE SY-UCOMM
             PR_SENDER       TYPE REF TO CL_GUI_ALV_GRID.


* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_  : Reference Variables

*--- Begin or Example
  DATA: LS_MOD_CELLS TYPE LVC_S_MODI,
        LS_INS_CELLS TYPE LVC_S_MOCE,
        LS_DEL_CELLS TYPE LVC_S_MOCE.

  DEFINE _MODIFY_CELL.

    CALL METHOD PR_DATA_CHANGED->MODIFY_CELL
      EXPORTING
        I_FIELDNAME = &1
        I_ROW_ID    = &2
        I_VALUE     = &3.

  END-OF-DEFINITION.

  DEFINE _GET_CELL_VALUE.
    CALL METHOD PR_DATA_CHANGED->GET_CELL_VALUE
      EXPORTING
        I_FIELDNAME = &1
        I_ROW_ID    = &2
      IMPORTING
        E_VALUE     = &3.
  END-OF-DEFINITION.

  DEFINE _ADD_PROTOCOL.
    CALL METHOD PR_DATA_CHANGED->ADD_PROTOCOL_ENTRY
      EXPORTING
        I_FIELDNAME = &1
        I_ROW_ID    = &2
        I_MSGID     = 'ZCA01'
        I_MSGTY     = &3
        I_MSGNO     = &4
        I_MSGV1     = &5
        I_MSGV2     = &6
        I_MSGV3     = &7
        I_MSGV4     = &8.
  END-OF-DEFINITION.

*--- End of Example


  CASE PR_SENDER.
*    WHEN GR_GRID1.
*      LOOP AT PR_DATA_CHANGED->MT_MOD_CELLS INTO LS_MOD_CELLS.
*        CASE LS_MOD_CELLS-FIELDNAME.
*          WHEN 'VBELN'.
*          WHEN OTHERS.
*        ENDCASE.
*      ENDLOOP.

    WHEN GR_GRID_DATA.
      "__ 라인 삭제.
      LOOP AT PR_DATA_CHANGED->MT_DELETED_ROWS INTO LS_DEL_CELLS.
        READ TABLE GT_DETAIL INTO GS_DETAIL INDEX LS_DEL_CELLS-ROW_ID.
        CHECK SY-SUBRC EQ 0 AND GS_DETAIL-LVORM IS NOT INITIAL.

        APPEND GS_DETAIL TO GT_DETAIL_DEL.
      ENDLOOP.
  ENDCASE.


ENDFORM. " EVENT_DATA_CHANGED
*&---------------------------------------------------------------------*
*&      Form  EVENT_DATA_CHANGED_FINISHED
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EVENT_DATA_CHANGED_FINISHED
       USING P_MODIFIED    TYPE CHAR01
             PT_GOOD_CELLS TYPE LVC_T_MODI
             PR_SENDER    TYPE REF TO CL_GUI_ALV_GRID.


* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables


ENDFORM. " EVENT_DATA_CHANGED_FINISHED
*&---------------------------------------------------------------------*
*&      Form  EVENT_HOTSPOT_CLICK
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EVENT_HOTSPOT_CLICK USING PS_ROW_ID TYPE LVC_S_ROW
                               PS_COLUMN_ID TYPE LVC_S_COL
                               PS_ROW_NO    TYPE LVC_S_ROID
                               PR_SENDER   TYPE REF TO CL_GUI_ALV_GRID.


* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables


  CASE PR_SENDER.
    WHEN GR_GRID_INFO.

      READ TABLE GT_DISPLAY INTO GS_DISPLAY INDEX PS_ROW_ID-INDEX.
      CHECK SY-SUBRC EQ 0.

      CASE PS_COLUMN_ID-FIELDNAME.
        WHEN 'CD_CLASS'.  "코드
          CLEAR: GS_SEL_CLASS, GS_DETAIL, GT_DETAIL, GT_DETAIL[].

          "__ 선택된 대분류 KEEP.
          MOVE-CORRESPONDING GS_DISPLAY TO GS_SEL_CLASS.

          "__ 공통코드
          PERFORM SELECTED_CODE_DATA_RTN.

          "__ set style
          PERFORM SET_STYLE_CODE_RTN.

          "__ set grid title
          PERFORM SET_GRID_TITLE USING GR_GRID_DATA.

          "__ set frontend fieldcatalog
          PERFORM SET_FRONTEND_FIELDCAT_REFRESH USING GR_GRID_DATA.

          "__ refresh
          PERFORM REFRESH_GRID_0100 USING GR_GRID_DATA.

        WHEN 'CD_DESCR'.  "코드명
          CLEAR: GS_NEW_CD.

          "__ SELECTED CODE DATA
          SELECT SINGLE *
            INTO CORRESPONDING FIELDS OF @GS_NEW_CD
            FROM ZCCAT0010
           WHERE CD_CLASS EQ @GS_DISPLAY-CD_CLASS.

          CHECK SY-SUBRC EQ 0.

          "__ MODULE / 구분자
          GS_NEW_CD-MODULE = GS_NEW_CD-CD_CLASS(02).
          GS_NEW_CD-INDICT = GS_NEW_CD-CD_CLASS+02(04).

          "__ 모드
          GV_MODE = 'C'. "변경

          CALL SCREEN 0200 STARTING AT 2 2.

          "__REFRESH
          PERFORM REFRESH_GRID_0100 USING GR_GRID_INFO.

      ENDCASE.

    WHEN OTHERS.
  ENDCASE.



ENDFORM. " EVENT_HOTSPOT_CLICK
*&---------------------------------------------------------------------*
*&      Form  EVENT_DOUBLE_CLICK
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EVENT_DOUBLE_CLICK USING PS_ROW TYPE LVC_S_ROW
                               PS_COLUMN  TYPE LVC_S_COL
                               PS_ROW_NO  TYPE LVC_S_ROID
                               PR_SENDER TYPE REF TO CL_GUI_ALV_GRID.


* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables


  CASE PR_SENDER.
    WHEN GR_GRID_INFO.

    WHEN OTHERS.
  ENDCASE.

ENDFORM. " EVENT_DOUBLE_CLICK
*&---------------------------------------------------------------------*
*&      Form  EVENT_HELP_ON_F4
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EVENT_HELP_ON_F4
       USING PV_FIELDNAME   TYPE LVC_FNAME
             PV_FIELDVALUE  TYPE LVC_VALUE
             PS_ROW_NO      TYPE LVC_S_ROID
             PR_EVENT_DATA TYPE REF TO CL_ALV_EVENT_DATA
             PT_BAD_CELLS   TYPE LVC_T_MODI
             PV_DISPLAY     TYPE CHAR01
             PR_SENDER     TYPE REF TO CL_GUI_ALV_GRID.

* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables


*  CASE PR_SENDER.
*    WHEN GR_GRID1.
*    WHEN OTHERS.
*  ENDCASE.






ENDFORM. " EVENT_HELP_ON_F4
*&---------------------------------------------------------------------*
*&      Form  CREATE_INSTANCE_0100
*&---------------------------------------------------------------------*
*       Postfix : _xxxx ( Screen No ).
*         부가적으로 더 필요한 경우 : _xx ( Seq No )를 추가로 붙임.
*----------------------------------------------------------------------*
FORM CREATE_INSTANCE_0100 .

*-- 1. customer container
  CREATE OBJECT GR_CON1
    EXPORTING
      CONTAINER_NAME = GV_CONTAINER. "USER가 정의한 CONTAINER

  CREATE OBJECT GR_SPLITTER1
    EXPORTING
      ROWS    = 1
      COLUMNS = 2
      PARENT  = GR_CON1.



*-- 2. full screen
*  CREATE OBJECT GR_SPLITTER1
*    EXPORTING
*      ROWS    = 3
*      COLUMNS = 1
*      PARENT  = CL_GUI_SPLITTER_CONTAINER=>SCREEN0.

  "CL_GUI_CONTAINER=>SCREEN0 : Dummy for Top Level 0 Screen Container




*== get container instance
**-- 1. top of page
*  GR_PARENT_HTML = GR_SPLITTER1->GET_CONTAINER(
*      ROW       = 1
*      COLUMN    = 1 ).

*-- 2. head data
  GR_INFO_CONTAINER = GR_SPLITTER1->GET_CONTAINER(
      ROW       = 1
      COLUMN    = 1 ).

*-- 3. data
  GR_DATA_CONTAINER = GR_SPLITTER1->GET_CONTAINER(
      ROW       = 1
      COLUMN    = 2 ).


*== setting height
**-- 1. top of page
*  CALL METHOD GR_SPLITTER1->SET_ROW_HEIGHT
*    EXPORTING
*      ID     = 1
*      HEIGHT = 0.

*-- 2. head data
  CALL METHOD GR_SPLITTER1->SET_COLUMN_WIDTH
    EXPORTING
      ID    = 1
      WIDTH = 50.

*-- 3. data
  CALL METHOD GR_SPLITTER1->SET_COLUMN_WIDTH
    EXPORTING
      ID    = 2
      WIDTH = 50.



*== setting grid - contiainer
*-- 1. top of page... skip.  => top of page envent에서 mapping.

*-- 2. head data
  CREATE OBJECT GR_GRID_INFO
    EXPORTING
      I_PARENT = GR_INFO_CONTAINER.

*-- 3. data
  CREATE OBJECT GR_GRID_DATA
    EXPORTING
      I_PARENT = GR_DATA_CONTAINER.


ENDFORM. " CREATE_INSTANCE_0100
*&---------------------------------------------------------------------*
*&      Form  INIT_LAYOUT_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM INIT_LAYOUT_0100.
  CLEAR: GS_LAYOUT.

  GS_LAYOUT-EDIT_MODE  = ABAP_TRUE.
  GS_LAYOUT-ZEBRA      = ABAP_TRUE.
  GS_LAYOUT-CWIDTH_OPT = ABAP_TRUE.
*  GS_LAYOUT-STYLEFNAME = 'STYLE'.
  GS_LAYOUT-SEL_MODE   = SPACE.     "B:단일,C:복수,D:셀,A:행/열
  GS_LAYOUT-BOX_FNAME  = SPACE.
  GS_LAYOUT-NO_ROWMARK = SPACE.

*  GS_LAYOUT-CTAB_FNAME = 'COLOR'.
*  GS_LAYOUT-INFO_FNAME = 'INFO'.

**  "alv title
**  GS_LAYOUT-GRID_TITLE = TEXT-GT1.

ENDFORM. " INIT_LAYOUT_0100
*&---------------------------------------------------------------------*
*&      Form  SET_GRID_EXCLUDE_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SET_GRID_EXCLUDE_0100 .

  DATA: LS_EXCLUDE LIKE LINE OF GT_EXCLUDE.
  REFRESH: GT_EXCLUDE.

  "-- DEFINE _SET_EX
  DEFINE _SET_EX.
    CLEAR: LS_EXCLUDE.
    LS_EXCLUDE = &1.
    APPEND LS_EXCLUDE TO GT_EXCLUDE.
  END-OF-DEFINITION.


  _SET_EX:
*   CL_GUI_ALV_GRID=>MC_FC_FIND,
*   CL_GUI_ALV_GRID=>MC_FC_SORT_ASC,
*   CL_GUI_ALV_GRID=>MC_FC_SORT_DSC,
*   CL_GUI_ALV_GRID=>MC_MB_SUBTOT,
*   CL_GUI_ALV_GRID=>MC_MB_SUM,

    CL_GUI_ALV_GRID=>MC_FC_LOC_COPY_ROW,
    CL_GUI_ALV_GRID=>MC_FC_LOC_APPEND_ROW,
    CL_GUI_ALV_GRID=>MC_FC_LOC_INSERT_ROW,
    CL_GUI_ALV_GRID=>MC_FC_LOC_MOVE_ROW,
    CL_GUI_ALV_GRID=>MC_FC_LOC_DELETE_ROW,
    CL_GUI_ALV_GRID=>MC_FC_LOC_COPY,
    CL_GUI_ALV_GRID=>MC_FC_LOC_CUT,
    CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE,
    CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE_NEW_ROW,
    CL_GUI_ALV_GRID=>MC_FC_LOC_UNDO,
    CL_GUI_ALV_GRID=>MC_FC_CHECK,

*   CL_GUI_ALV_GRID=>MC_FC_DETAIL,
*   CL_GUI_ALV_GRID=>MC_FC_FILTER,
    CL_GUI_ALV_GRID=>MC_FC_GRAPH,
    CL_GUI_ALV_GRID=>MC_FC_HTML,
    CL_GUI_ALV_GRID=>MC_FC_INFO,
    CL_GUI_ALV_GRID=>MC_FC_REFRESH,

*   CL_GUI_ALV_GRID=>MC_FC_VIEWS,
    CL_GUI_ALV_GRID=>MC_FC_LOAD_VARIANT,
*   CL_GUI_ALV_GRID=>MC_FC_PRINT,
    CL_GUI_ALV_GRID=>MC_MB_VARIANT,
*   CL_GUI_ALV_GRID=>MC_MB_EXPORT,

    CL_GUI_ALV_GRID=>MC_FC_VIEW_CRYSTAL,
    CL_GUI_ALV_GRID=>MC_FC_VIEW_EXCEL,
    CL_GUI_ALV_GRID=>MC_FC_VIEW_GRID,
    CL_GUI_ALV_GRID=>MC_FC_VIEW_LOTUS,
    CL_GUI_ALV_GRID=>MC_FC_EXPCRDATA,
    CL_GUI_ALV_GRID=>MC_FC_EXPCRDESIG,
    CL_GUI_ALV_GRID=>MC_FC_EXPCRTEMPL,
    CL_GUI_ALV_GRID=>MC_FC_CALL_ABC,
    CL_GUI_ALV_GRID=>MC_FC_CALL_CRBATCH.

ENDFORM. " SET_GRID_EXCLUDE_0100
*&---------------------------------------------------------------------*
*&      Form  ALV_SORT_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM ALV_SORT_0100 .

  CLEAR: GS_SORT, GT_SORT.
  REFRESH: GT_SORT.


ENDFORM. " ALV_SORT_0100
*&---------------------------------------------------------------------*
*&      Form  APPEND_FIELDCAT_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM APPEND_FIELDCAT_0100 .

  "-- field catalog data
  "   field catalog merge or set fieldcatalog를 사용할 수 있음.

  "{ FIELDCATLOG MERGE 사용
  PERFORM GET_FIELDCATLOG_DATA TABLES GT_FIELDCAT
                                USING 'ZCCAS0020'.

  PERFORM MODIFY_FIELDCATLOG_DATA.
  "}

  "{ SET FIELDCATLOG 사용
*  PERFORM SET_FIELDCATLOG_DATA.
  "}


ENDFORM. " APPEND_FIELDCAT_0100
*&---------------------------------------------------------------------*
*&      Form  GET_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM GET_FIELDCATLOG_DATA TABLES PT_TABLE STRUCTURE LVC_S_FCAT
                           USING PV_TABNAME TYPE DD02L-TABNAME.

  DATA: LT_FIELDCAT TYPE KKBLO_T_FIELDCAT.

  CALL FUNCTION 'K_KKB_FIELDCAT_MERGE'
    EXPORTING
      I_CALLBACK_PROGRAM     = SY-REPID
*     I_TABNAME              = 'GS_DISPLAY' "프로그램내 ITAB
      I_STRUCNAME            = PV_TABNAME "ABAP DIC. 정의된 STRUCTURE
      I_BYPASSING_BUFFER     = ABAP_TRUE
      I_INCLNAME             = SY-REPID
    CHANGING
      CT_FIELDCAT            = LT_FIELDCAT[]
    EXCEPTIONS
      INCONSISTENT_INTERFACE = 1
      OTHERS                 = 2.

  IF SY-SUBRC EQ 0.

    "-- Trasnfer LVC.
    CALL FUNCTION 'LVC_TRANSFER_FROM_KKBLO'
      EXPORTING
        IT_FIELDCAT_KKBLO = LT_FIELDCAT[]
      IMPORTING
        ET_FIELDCAT_LVC   = PT_TABLE[]
      EXCEPTIONS
        IT_DATA_MISSING   = 1.
  ELSE.

    " Error Fieldcatalog merge!!
    MESSAGE E020.

  ENDIF.

ENDFORM. " GET_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*&      Form  MODIFY_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM MODIFY_FIELDCATLOG_DATA .

  DATA:  LV_TEXT(50).

  "--- Change Fieldcat.
  LOOP AT GT_FIELDCAT INTO GS_FIELDCAT.
    CLEAR: LV_TEXT.

    "-- Change fieldcat Attribute
    CASE GS_FIELDCAT-FIELDNAME.
      WHEN 'CD_CLASS'.
        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.
        GS_FIELDCAT-HOTSPOT    = ABAP_TRUE.
      WHEN 'CD_DESCR'.
        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.
        GS_FIELDCAT-HOTSPOT    = ABAP_TRUE.

      WHEN 'REF1_USED' OR 'REF2_USED' OR 'REF3_USED' OR
            'REF4_USED' OR 'REF5_USED'.
        GS_FIELDCAT-NO_OUT = ABAP_TRUE.

      WHEN OTHERS.
*        GS_FIELDCAT-NO_OUT = ABAP_TRUE.
    ENDCASE.

    GS_FIELDCAT-COL_OPT = ABAP_TRUE.

    "-- Common attribute
    IF LV_TEXT IS NOT INITIAL.
      GS_FIELDCAT-COLTEXT   = LV_TEXT.
      GS_FIELDCAT-SCRTEXT_L = LV_TEXT.
      GS_FIELDCAT-SCRTEXT_M = LV_TEXT.
      GS_FIELDCAT-SCRTEXT_S = LV_TEXT.
    ENDIF.

    MODIFY GT_FIELDCAT FROM GS_FIELDCAT.
  ENDLOOP.

ENDFORM. " MODIFY_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*&      Form  SET_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SET_FIELDCATLOG_DATA.

  CLEAR GT_FIELDCAT[].

*  PERFORM FILL_FIELD_CATEGORY USING :
*        'S' 'FIELDNAME'   'ICON',
*        ' ' 'OUTPUTLEN'   '4',
*        ' ' 'FIX_COLUMN'  'X',
*        'E' 'COLTEXT'     'ID'.

ENDFORM. " SET_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*&      Form  fill_field_category
*&---------------------------------------------------------------------*
FORM FILL_FIELD_CATEGORY USING PV_GUB PV_FNAME PV_CON.

  IF PV_GUB = 'S'.
    CLEAR GS_FIELDCAT.
  ENDIF.

* 속성 MOVE
  DATA LV_COL(40).
  FIELD-SYMBOLS <FS>.
  CONCATENATE 'GS_FIELDCAT-' PV_FNAME  INTO LV_COL.
  ASSIGN      (LV_COL)       TO        <FS>.
  MOVE         PV_CON        TO        <FS>.

  IF PV_GUB = 'E'.
    APPEND GS_FIELDCAT TO GT_FIELDCAT.
  ENDIF.
ENDFORM. " fill_field_category
*&---------------------------------------------------------------------*
*&      Form  REGIST_ALV_EVENT_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM REGIST_ALV_EVENT_0100 USING PR_GRID TYPE REF TO CL_GUI_ALV_GRID
                                 PV_READY.

* REGISTER EVENT
  CALL METHOD PR_GRID->REGISTER_EDIT_EVENT
    EXPORTING
      I_EVENT_ID = CL_GUI_ALV_GRID=>MC_EVT_MODIFIED.
*
  CALL METHOD PR_GRID->SET_READY_FOR_INPUT
    EXPORTING
      I_READY_FOR_INPUT = PV_READY.

*-- GR_EVENT_RECEIVER
  IF GR_EVENT_RECEIVER IS INITIAL.
    CREATE OBJECT GR_EVENT_RECEIVER.
  ENDIF.

* Handler Event
  SET HANDLER:
    GR_EVENT_RECEIVER->HANDLE_TOOLBAR       FOR ALL INSTANCES,
    GR_EVENT_RECEIVER->HANDLE_DATA_CHANGED  FOR ALL INSTANCES,
    GR_EVENT_RECEIVER->HANDLE_USER_COMMAND  FOR ALL INSTANCES,
    GR_EVENT_RECEIVER->HANDLE_HOTSPOT_CLICK FOR ALL INSTANCES,
    GR_EVENT_RECEIVER->HANDLE_DOUBLE_CLICK  FOR ALL INSTANCES,
    GR_EVENT_RECEIVER->HANDLE_ONF4          FOR ALL INSTANCES.

ENDFORM. " REGIST_ALV_EVENT_0100
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ALV_TITLE_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DISPLAY_ALV_TITLE_0100 .

  DATA: LV_TITLE TYPE LVC_TITLE.

  LV_TITLE = TEXT-GT1.

  CALL METHOD GR_GRID1->SET_GRIDTITLE
    EXPORTING
      I_GRIDTITLE = LV_TITLE.

ENDFORM. " DISPLAY_ALV_TITLE_0100
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ALV_GRID_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DISPLAY_ALV_GRID_0100 .

  GS_VARIANT-REPORT = SY-REPID.
  GS_VARIANT-HANDLE = SY-DYNNR.

  GV_SAVE = 'A'.

  "*-- Build field catalog for the alv control
  CALL METHOD GR_GRID_INFO->SET_TABLE_FOR_FIRST_DISPLAY
    EXPORTING
      I_DEFAULT                     = ABAP_TRUE
      IS_LAYOUT                     = GS_LAYOUT
      IS_VARIANT                    = GS_VARIANT
      I_SAVE                        = GV_SAVE
      IT_TOOLBAR_EXCLUDING          = GT_EXCLUDE
    CHANGING
      IT_FIELDCATALOG               = GT_FIELDCAT
      IT_SORT                       = GT_SORT
      IT_OUTTAB                     = GT_DISPLAY[]
    EXCEPTIONS
      INVALID_PARAMETER_COMBINATION = 1
      PROGRAM_ERROR                 = 2
      TOO_MANY_LINES                = 3.

  IF SY-SUBRC NE 0.
    MESSAGE E000(0K) WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " DISPLAY_ALV_GRID_0100
*&---------------------------------------------------------------------*
*&      Form  REFRESH_GRID_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM REFRESH_GRID_0100 USING PR_GRID TYPE REF TO CL_GUI_ALV_GRID.

  GS_STABLE-ROW = ABAP_TRUE. "Row
  GS_STABLE-COL = ABAP_TRUE. "column

  CALL METHOD PR_GRID->SET_FRONTEND_LAYOUT
    EXPORTING
      IS_LAYOUT = GS_LAYOUT.

  CALL METHOD PR_GRID->REFRESH_TABLE_DISPLAY
    EXPORTING
      IS_STABLE      = GS_STABLE
      I_SOFT_REFRESH = SPACE.

ENDFORM. " REFRESH_GRID_0100
*&---------------------------------------------------------------------*
*& Form APPEND_FIELDCAT_0100_01
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM APPEND_FIELDCAT_0100_01 .

  "__ FIELDCAT
  PERFORM GET_FIELDCATLOG_DATA TABLES GT_FIELDCAT1
                                USING 'ZCCAS0021'.

  "__ MODIFY FIELDCAT
  PERFORM MODIFY_FIELDCATLOG_DATA_01 TABLES GT_FIELDCAT1.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ALV_GRID_0100_01
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DISPLAY_ALV_GRID_0100_01.

  GS_VARIANT-REPORT = SY-REPID.
  GS_VARIANT-HANDLE = '0101'.

  GV_SAVE = 'A'.

  "*-- Build field catalog for the alv control
  CALL METHOD GR_GRID_DATA->SET_TABLE_FOR_FIRST_DISPLAY
    EXPORTING
      I_DEFAULT                     = ABAP_TRUE
      IS_LAYOUT                     = GS_LAYOUT
      IS_VARIANT                    = GS_VARIANT
      I_SAVE                        = GV_SAVE
      IT_TOOLBAR_EXCLUDING          = GT_EXCLUDE
    CHANGING
      IT_FIELDCATALOG               = GT_FIELDCAT1[]
      IT_SORT                       = GT_SORT
      IT_OUTTAB                     = GT_DETAIL[]
    EXCEPTIONS
      INVALID_PARAMETER_COMBINATION = 1
      PROGRAM_ERROR                 = 2
      TOO_MANY_LINES                = 3.

  IF SY-SUBRC NE 0.
    MESSAGE E000(0K) WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " DISPLAY_ALV_GRID_0100_01
*&---------------------------------------------------------------------*
*&      Form  REFRESH_GRID_0100_01
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM REFRESH_GRID_0100_01.

  GS_STABLE-ROW = ABAP_TRUE. "Row
  GS_STABLE-COL = ABAP_TRUE. "column

  CALL METHOD GR_GRID_INFO->REFRESH_TABLE_DISPLAY
    EXPORTING
      IS_STABLE      = GS_STABLE
      I_SOFT_REFRESH = SPACE.

ENDFORM. " REFRESH_GRID_0100_01
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM POPUP_TO_CONFIRM USING PV_PT
                            PV_QT.

  "-- call popup
  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      TITLEBAR       = PV_PT
*     DIAGNOSE_OBJECT             = ' '
      TEXT_QUESTION  = PV_QT
*     TEXT_BUTTON_1  = 'Ja'(001)
*     ICON_BUTTON_1  = ' '
*     TEXT_BUTTON_2  = 'Nein'(002)
*     ICON_BUTTON_2  = ' '
*     DEFAULT_BUTTON = '1'
*     DISPLAY_CANCEL_BUTTON       = 'X'
*     USERDEFINED_F1_HELP         = ' '
*     START_COLUMN   = 25
*     START_ROW      = 6
*     POPUP_TYPE     =
*     IV_QUICKINFO_BUTTON_1       = ' '
*     IV_QUICKINFO_BUTTON_2       = ' '
    IMPORTING
      ANSWER         = GV_ANSWER
*   TABLES
*     PARAMETER      =
    EXCEPTIONS
      TEXT_NOT_FOUND = 1
      OTHERS         = 2.
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " POPUP_TO_CONFIRM
*&---------------------------------------------------------------------*
*& Form MODIFY_FIELDCATLOG_DATA_01
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MODIFY_FIELDCATLOG_DATA_01 TABLES PT_FIELDCAT STRUCTURE LVC_S_FCAT.

  DATA:  LV_TEXT(50).

  "--- Change Fieldcat.
  LOOP AT PT_FIELDCAT INTO GS_FIELDCAT.
    CLEAR: LV_TEXT.

    "-- Change fieldcat Attribute
    CASE GS_FIELDCAT-FIELDNAME.
      WHEN 'CD_CLASS'.
        GS_FIELDCAT-NO_OUT = ABAP_TRUE.
      WHEN 'CD_CODE'.
        GS_FIELDCAT-EDIT = ABAP_TRUE.
      WHEN 'CD_TEXT'.
        GS_FIELDCAT-EDIT = ABAP_TRUE.
      WHEN 'LVORM'.
        GS_FIELDCAT-CHECKBOX = ABAP_TRUE.
        GS_FIELDCAT-EDIT = ABAP_TRUE.

      WHEN 'REF1' OR 'REF2' OR 'REF3' OR 'REF4' OR 'REF5'.
        GS_FIELDCAT-EDIT = ABAP_TRUE.

      WHEN 'EXIST'.
        GS_FIELDCAT-NO_OUT = ABAP_TRUE.

      WHEN OTHERS.
*        GS_FIELDCAT-NO_OUT = ABAP_TRUE.
    ENDCASE.

    GS_FIELDCAT-COL_OPT = ABAP_TRUE.

    "-- Common attribute
    IF LV_TEXT IS NOT INITIAL.
      GS_FIELDCAT-COLTEXT   = LV_TEXT.
      GS_FIELDCAT-SCRTEXT_L = LV_TEXT.
      GS_FIELDCAT-SCRTEXT_M = LV_TEXT.
      GS_FIELDCAT-SCRTEXT_S = LV_TEXT.
    ENDIF.

    MODIFY PT_FIELDCAT FROM GS_FIELDCAT.
  ENDLOOP.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CHECKED_SAVED_DATA
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM CHECKED_SAVED_DATA .

  DATA: LV_CD_CLASS LIKE ZCCAT0010-CD_CLASS.

  "__ 필수 필드 체크
  IF GS_NEW_CD-MODULE IS INITIAL OR
     GS_NEW_CD-INDICT IS INITIAL OR
     GS_NEW_CD-REF_FIELD IS INITIAL.

    "모든 필수 입력 필드에 값을 입력하십시오.
    MESSAGE S055(00) DISPLAY LIKE 'E'.
    GV_EXIT = ABAP_TRUE. EXIT.
  ENDIF.


  "__ 해당 데이터가 이미 존재하는지 체크
  CASE GV_MODE.
    WHEN 'N'. "신규
      CONCATENATE GS_NEW_CD-MODULE GS_NEW_CD-INDICT INTO LV_CD_CLASS.

      SELECT SINGLE CD_CLASS
        INTO @DATA(LV_CD_CLASS_TMP)
        FROM ZCCAT0010
       WHERE CD_CLASS EQ @LV_CD_CLASS.
      IF SY-SUBRC EQ 0.
        "중복된 key값이 이미 존재 합니다.
        MESSAGE S023 WITH LV_CD_CLASS DISPLAY LIKE 'E'.
        GV_EXIT = ABAP_TRUE. EXIT.
      ENDIF.

      "신규 생성 key
      GS_NEW_CD-CD_CLASS = LV_CD_CLASS.

    WHEN 'C'. "변경

  ENDCASE.

  "__ 값체크
  "__ table or structure
  IF GS_NEW_CD-REF_TABNM IS NOT INITIAL.

    SELECT SINGLE TABNAME
      INTO @DATA(LV_TABNAME_TMP)
      FROM DD02L
     WHERE TABNAME EQ @GS_NEW_CD-REF_TABNM
       AND AS4LOCAL EQ 'A'.

    IF SY-SUBRC NE 0.
      "참조테이블 필드값이 유효하지 않습니다.
      MESSAGE S033 WITH TEXT-F01 DISPLAY LIKE 'E'.
      GV_EXIT = ABAP_TRUE. EXIT.
    ENDIF.

    "__ field ( table or structure에 포함된 필드)
    SELECT SINGLE TABNAME
      INTO @LV_TABNAME_TMP
      FROM DD03L
     WHERE TABNAME   EQ @GS_NEW_CD-REF_TABNM
       AND FIELDNAME EQ @GS_NEW_CD-REF_FIELD
       AND AS4LOCAL  EQ 'A'.

    IF SY-SUBRC NE 0.
      "참조필드 필드값이 유효하지 않습니다.
      MESSAGE S033 WITH TEXT-F02 DISPLAY LIKE 'E'.
      GV_EXIT = ABAP_TRUE. EXIT.
    ENDIF.

  ELSE.

    "__ data element
    SELECT SINGLE ROLLNAME
      INTO @DATA(LV_ROLLNAME_TMP)
      FROM DD04L
     WHERE ROLLNAME  EQ @GS_NEW_CD-REF_FIELD
       AND AS4LOCAL  EQ 'A'.

    IF SY-SUBRC NE 0.
      "참조필드 필드값이 유효하지 않습니다.
      MESSAGE S033 WITH TEXT-F02 DISPLAY LIKE 'E'.
      GV_EXIT = ABAP_TRUE. EXIT.
    ENDIF.

  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SAVE_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SAVE_DATA_RTN .

  DATA: LS_T0010 LIKE ZCCAT0010.

  MOVE-CORRESPONDING GS_NEW_CD TO LS_T0010.

  IF GV_MODE EQ 'N'.
    LS_T0010-ERDAT = SY-DATUM.
    LS_T0010-ERZET = SY-UZEIT.
    LS_T0010-ERNAM = SY-UNAME.
  ENDIF.

  LS_T0010-AEDAT = SY-DATUM.
  LS_T0010-AEZET = SY-UZEIT.
  LS_T0010-AENAM = SY-UNAME.


**
  TRY .
      "... SAVE DATA
      MODIFY ZCCAT0010 FROM LS_T0010.

      "-- 데이터를 저장하고 REFRESH 한다.
      PERFORM SELECTED_MAIN_DATA_RTN.

      "성공적으로 저장하였습니다.
      MESSAGE S012.

      LEAVE TO SCREEN 0.

    CATCH CX_SY_SQL_ERROR INTO DATA(LR_ERROR).

      ROLLBACK WORK.

      MESSAGE S001 WITH LR_ERROR->GET_TEXT( ) DISPLAY LIKE 'E'.

  ENDTRY.


ENDFORM.
*&---------------------------------------------------------------------*
*& Form SELECTED_CODE_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SELECTED_CODE_DATA_RTN .

  CLEAR: GT_DETAIL[], GT_DETAIL_DEL[].

  SELECT A~*,
         B~CD_TEXT,
         B~SPRAS,
         @ABAP_TRUE AS EXIST
    INTO CORRESPONDING FIELDS OF TABLE @GT_DETAIL
    FROM ZCCAT0011 AS A LEFT OUTER JOIN ZCCAT0012 AS B
                               ON B~CD_CLASS EQ A~CD_CLASS
                              AND B~CD_CODE  EQ A~CD_CODE
                              AND B~SPRAS    EQ @SY-LANGU
   WHERE A~CD_CLASS EQ @GS_SEL_CLASS-CD_CLASS
   ORDER BY B~CD_CODE.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_GRID_TITLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SET_GRID_TITLE USING PR_GRID TYPE REF TO CL_GUI_ALV_GRID.

  DATA: LV_TITLE TYPE LVC_TITLE.

  IF GS_SEL_CLASS-CD_CLASS IS NOT INITIAL.
    LV_TITLE = |{ TEXT-F02 } : { GS_SEL_CLASS-CD_CLASS } ( { GS_SEL_CLASS-CD_DESCR } )|.
  ENDIF.

  CALL METHOD PR_GRID->SET_GRIDTITLE
    EXPORTING
      I_GRIDTITLE = LV_TITLE.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_FRONTEND_FIELDCAT_REFRESH
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SET_FRONTEND_FIELDCAT_REFRESH USING PR_GRID TYPE REF TO CL_GUI_ALV_GRID.

  DATA: LT_FIELDCAT TYPE LVC_T_FCAT,
        LV_TEXT     TYPE C LENGTH 50,
        LV_COL_POS  TYPE I.


  "__ get fieldcat
  CALL METHOD PR_GRID->GET_FRONTEND_FIELDCATALOG
    IMPORTING
      ET_FIELDCATALOG = LT_FIELDCAT[].

  "__ change desc
  LOOP AT LT_FIELDCAT ASSIGNING FIELD-SYMBOL(<FS_TCAT>).
    CLEAR: LV_TEXT.

    <FS_TCAT>-COL_POS = SY-TABIX.

    CASE <FS_TCAT>-FIELDNAME.
      WHEN 'CD_CODE'.
        IF GS_SEL_CLASS-CODE_NAME IS NOT INITIAL.
          LV_TEXT   = GS_SEL_CLASS-CODE_NAME.
        ENDIF.
      WHEN 'CD_TEXT'.
        IF GS_SEL_CLASS-CODE_TEXT IS NOT INITIAL.
          LV_TEXT   = GS_SEL_CLASS-CODE_TEXT.
        ENDIF.

      WHEN 'REF1'.
        LV_TEXT   = GS_SEL_CLASS-REF1_TEXT.

        IF GS_SEL_CLASS-REF1_USED IS INITIAL.
          <FS_TCAT>-NO_OUT = ABAP_TRUE.
        ELSE.
          <FS_TCAT>-NO_OUT = SPACE.

        ENDIF.
      WHEN 'REF2'.
        LV_TEXT   = GS_SEL_CLASS-REF2_TEXT.

        IF GS_SEL_CLASS-REF2_USED IS INITIAL.
          <FS_TCAT>-NO_OUT = ABAP_TRUE.
        ELSE.
          <FS_TCAT>-NO_OUT = SPACE.
        ENDIF.
      WHEN 'REF3'.
        LV_TEXT   = GS_SEL_CLASS-REF3_TEXT.

        IF GS_SEL_CLASS-REF3_USED IS INITIAL.
          <FS_TCAT>-NO_OUT = ABAP_TRUE.
        ELSE.
          <FS_TCAT>-NO_OUT = SPACE.
        ENDIF.
      WHEN 'REF4'.
        LV_TEXT   = GS_SEL_CLASS-REF4_TEXT.

        IF GS_SEL_CLASS-REF4_USED IS INITIAL.
          <FS_TCAT>-NO_OUT = ABAP_TRUE.
        ELSE.
          <FS_TCAT>-NO_OUT = SPACE.
        ENDIF.

      WHEN 'REF5'.
        LV_TEXT   = GS_SEL_CLASS-REF5_TEXT.

        IF GS_SEL_CLASS-REF5_USED IS INITIAL.
          <FS_TCAT>-NO_OUT = ABAP_TRUE.
        ELSE.
          <FS_TCAT>-NO_OUT = SPACE.
        ENDIF.

      WHEN OTHERS.
    ENDCASE.
    IF LV_TEXT IS NOT INITIAL.
      <FS_TCAT>-TOOLTIP   = LV_TEXT.
      <FS_TCAT>-REPTEXT   = LV_TEXT.
      <FS_TCAT>-COLTEXT   = LV_TEXT.
      <FS_TCAT>-SCRTEXT_L = LV_TEXT.
      <FS_TCAT>-SCRTEXT_M = LV_TEXT.
      <FS_TCAT>-SCRTEXT_S = LV_TEXT.
    ENDIF.
  ENDLOOP.

  "__ Set fieldcat
  CALL METHOD PR_GRID->SET_FRONTEND_FIELDCATALOG
    EXPORTING
      IT_FIELDCATALOG = LT_FIELDCAT[].

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_STYLE_CODE_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SET_STYLE_CODE_RTN .

  CLEAR: GS_STYLE, GT_STYLE[].

  "__ 이미 저장된 공통코드는 변경금지
  GS_STYLE-FIELDNAME = 'CD_CODE'.
  GS_STYLE-STYLE     = CL_GUI_ALV_GRID=>MC_STYLE_DISABLED.
  INSERT GS_STYLE INTO TABLE GT_STYLE.

  LOOP AT GT_DETAIL ASSIGNING FIELD-SYMBOL(<FS_DETAIL_TMP>).
    <FS_DETAIL_TMP>-STYLE[] = GT_STYLE[].
  ENDLOOP.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form MODIFY_INIT_EXCL_TABLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MODIFY_INIT_EXCL_TABLE .

  GS_LAYOUT-STYLEFNAME = 'STYLE'.

  DELETE GT_EXCLUDE WHERE TABLE_LINE EQ CL_GUI_ALV_GRID=>MC_FC_LOC_APPEND_ROW.
  DELETE GT_EXCLUDE WHERE TABLE_LINE EQ CL_GUI_ALV_GRID=>MC_FC_LOC_DELETE_ROW.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CHECK_SAVED_CODE_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM CHECK_SAVED_CODE_DATA_RTN .

  DATA: BEGIN OF LS_DUP_KEY,
          CD_CODE LIKE GS_DETAIL-CD_CODE,
          COUNT   TYPE I,
        END OF LS_DUP_KEY,
        LT_DUP_KEY LIKE TABLE OF LS_DUP_KEY.

  "__ 중복 키 체크
  LOOP AT GT_DETAIL INTO GS_DETAIL WHERE CD_CODE IS NOT INITIAL.
    CLEAR: LS_DUP_KEY.
    LS_DUP_KEY-CD_CODE = GS_DETAIL-CD_CODE.
    LS_DUP_KEY-COUNT   = 1.
    COLLECT LS_DUP_KEY INTO LT_DUP_KEY.
  ENDLOOP.

  "__ KEY 갯수가 1이하는 삭제
  DELETE LT_DUP_KEY WHERE COUNT LE 1.

  IF LT_DUP_KEY[] IS NOT INITIAL.
    MESSAGE S023 DISPLAY LIKE 'E'.
    GV_EXIT = ABAP_TRUE. EXIT.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SAVE_CODE_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SAVE_CODE_DATA_RTN USING PR_GRID TYPE REF TO CL_GUI_ALV_GRID.

  DATA: LS_T0011 LIKE ZCCAT0011,
        LT_T0011 LIKE TABLE OF LS_T0011,
        LS_T0012 LIKE ZCCAT0012,
        LT_T0012 LIKE TABLE OF LS_T0012.

  DATA: BEGIN OF LS_COMP,
          CD_CODE LIKE GS_DETAIL-CD_CODE,
          CD_TEXT LIKE GS_DETAIL-CD_TEXT,
          LVORM   LIKE GS_DETAIL-LVORM,
          REF1    LIKE GS_DETAIL-REF1,
          REF2    LIKE GS_DETAIL-REF2,
          REF3    LIKE GS_DETAIL-REF3,
          REF4    LIKE GS_DETAIL-REF4,
          REF5    LIKE GS_DETAIL-REF5,
        END OF LS_COMP,

        LS_SOURCE LIKE LS_COMP,
        LT_SOURCE LIKE TABLE OF LS_SOURCE.


  "__ DB의 SOURCE 읽기.
  SELECT A~CD_CODE, B~CD_TEXT, A~LVORM
    INTO CORRESPONDING FIELDS OF TABLE @LT_SOURCE
    FROM ZCCAT0011 AS A LEFT OUTER JOIN ZCCAT0012 AS B
                               ON B~CD_CLASS EQ A~CD_CLASS
                              AND B~CD_CODE  EQ A~CD_CODE
                              AND B~SPRAS    EQ @SY-LANGU
   WHERE A~CD_CLASS EQ @GS_SEL_CLASS-CD_CLASS
   ORDER BY A~CD_CODE.

*   TRY.
*     SELECT SINGLE FROM ZCCAT0010 FIELDS REF_FIELD, CONVEXIT WHERE CD_CLASS = @GS_SEL_CLASS-CD_CLASS
*       INTO ( @DATA(LV_REF_FIELD),  @DATA(LV_CONV_EXIT) ).
*     IF LV_CONV_EXIT IS NOT INITIAL.
*       DATA: LP_DATA TYPE REF TO DATA.
*       DATA(LP_TYPE) = CAST cl_abap_datadescr( cl_abap_elemdescr=>describe_by_name( LV_REF_FIELD ) ).
*       CREATE DATA LP_DATA TYPE HANDLE LP_TYPE.
*       ASSIGN LP_DATA->* TO FIELD-SYMBOL(<LV_VAL>).
*     ENDIF.
*   CATCH CX_ROOT.
*
*   ENDTRY.

  "__ 데이터 비교.
**  "   공통코드값이 비어 있는 것 삭제.
  SORT GT_DETAIL BY CD_CODE.
**  DELETE GT_DETAIL WHERE CD_CODE IS INITIAL.

  "   값비교하여 생성 및 변경정보 KEEP.
  LOOP AT GT_DETAIL INTO GS_DETAIL.
    CLEAR: LS_COMP, LS_T0011, LS_T0012.

    MOVE-CORRESPONDING GS_DETAIL TO LS_COMP.

    READ TABLE LT_SOURCE INTO LS_SOURCE WITH KEY CD_CODE = GS_DETAIL-CD_CODE.
    IF SY-SUBRC EQ 0.
      IF LS_SOURCE EQ LS_COMP.
        "같다면 저장할 필요가 없다.
        CONTINUE.
      ELSE.
        MOVE-CORRESPONDING GS_DETAIL TO: LS_T0011,
                                         LS_T0012.

        LS_T0011-AEDAT = SY-DATUM.
        LS_T0011-AEZET = SY-UZEIT.
        LS_T0011-AENAM = SY-UNAME.

        LS_T0012-SPRAS = SY-LANGU.
      ENDIF.
    ELSE.
      "__ 신규생성
      MOVE-CORRESPONDING GS_DETAIL TO: LS_T0011,
                                       LS_T0012.
      LS_T0011-ERDAT = SY-DATUM.
      LS_T0011-ERZET = SY-UZEIT.
      LS_T0011-ERNAM = SY-UNAME.
      LS_T0011-AEDAT = SY-DATUM.
      LS_T0011-AEZET = SY-UZEIT.
      LS_T0011-AENAM = SY-UNAME.

      LS_T0012-SPRAS = SY-LANGU.
    ENDIF.

    "__ 대분류 코드.
    LS_T0011-CD_CLASS = GS_SEL_CLASS-CD_CLASS.
    LS_T0012-CD_CLASS = GS_SEL_CLASS-CD_CLASS.

    APPEND LS_T0011 TO LT_T0011.
    APPEND LS_T0012 TO LT_T0012.

  ENDLOOP.

**
  TRY .
      "... DELETE DATA
      LOOP AT GT_DETAIL_DEL INTO GS_DETAIL.
        DELETE FROM ZCCAT0011 WHERE CD_CLASS EQ @GS_SEL_CLASS-CD_CLASS
                               AND CD_CODE  EQ @GS_DETAIL-CD_CODE.

        DELETE FROM ZCCAT0012 WHERE CD_CLASS EQ @GS_SEL_CLASS-CD_CLASS
                               AND CD_CODE  EQ @GS_DETAIL-CD_CODE.
      ENDLOOP.

      "... SAVE DATA
      MODIFY ZCCAT0011 FROM TABLE LT_T0011.
      MODIFY ZCCAT0012 FROM TABLE LT_T0012.

      "-- 데이터를 저장하고 REFRESH 한다.
      PERFORM SELECTED_CODE_DATA_RTN.   "<<== 삭제 데이터 CLEAR도 포함.
      PERFORM SET_STYLE_CODE_RTN.

      "__ 성공적으로 저장하였습니다.
      MESSAGE S012.

      "__ DATA REFRESH
      PERFORM REFRESH_GRID_0100 USING PR_GRID.

    CATCH CX_SY_SQL_ERROR INTO DATA(LR_ERROR).

      ROLLBACK WORK.

      MESSAGE S001 WITH LR_ERROR->GET_TEXT( ) DISPLAY LIKE 'E'.

  ENDTRY.

ENDFORM.
