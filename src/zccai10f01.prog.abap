*&---------------------------------------------------------------------*
*& Include          ZCCAI0010F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form INIT_VALUE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM INIT_VALUE .

  GS_TEXT-TEXT1 = TEXT-X01.
  GS_TEXT-TEXT2 = TEXT-X02.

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

*-- SELECTED DATA
  SELECT A~*,
         B~DDTEXT AS TABLE_HEAD_T,
         C~DDTEXT AS TABLE_ITEM1_T,
         D~DDTEXT AS TABLE_ITEM2_T,
         E~DDTEXT AS TABLE_ITEM3_T
    FROM ZCCAT0020 AS A LEFT OUTER JOIN DD02T AS B
                         ON B~TABNAME    EQ A~TABLE_HEAD
                        AND B~DDLANGUAGE EQ @SY-LANGU
                        AND B~AS4LOCAL   EQ 'A'
                       LEFT OUTER JOIN DD02T AS C
                         ON C~TABNAME    EQ A~TABLE_ITEM1
                        AND C~DDLANGUAGE EQ @SY-LANGU
                        AND C~AS4LOCAL   EQ 'A'
                       LEFT OUTER JOIN DD02T AS D
                         ON D~TABNAME    EQ A~TABLE_ITEM2
                        AND D~DDLANGUAGE EQ @SY-LANGU
                        AND D~AS4LOCAL   EQ 'A'
                       LEFT OUTER JOIN DD02T AS E
                         ON E~TABNAME    EQ A~TABLE_ITEM3
                        AND E~DDLANGUAGE EQ @SY-LANGU
                        AND E~AS4LOCAL   EQ 'A'
   WHERE A~IFMODULE IN @SO_MODUL
     AND A~DIRECTION    IN @SO_SNR
     AND A~TO_SYS    IN @SO_SYS
   ORDER BY A~IFMODULE, A~IFID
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

*  CASE PR_SENDER.
*    WHEN GR_GRID1.
*
*      "ADD_BUTTON : OBJECT, BTYPE, FUNC, ICON, INFO, TEXT, DISABLE
*      PERFORM ADD_BUTTON
*        USING: PR_OBJECT '3' SPACE SPACE SPACE SPACE SPACE, "분리자
*
*               PR_OBJECT '0' '&APD' ICON_CREATE TEXT-BT1
*                 TEXT-BT1 SPACE,
*
*               PR_OBJECT '0' '&INS' ICON_INSERT_ROW TEXT-BT2
*                 TEXT-BT2 SPACE,
*
*               PR_OBJECT '0' '&DEL' ICON_DELETE_ROW TEXT-BT3
*                 TEXT-BT3 SPACE.
*
*    WHEN OTHERS.
*  ENDCASE.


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

*  CLEAR: GT_ROWS, GT_ROWS[].
*  "선택 ROW가져오기
*  CALL METHOD PR_SENDER->GET_SELECTED_ROWS
*    IMPORTING
*      ET_INDEX_ROWS = GT_ROWS[].

*  CASE PR_SENDER.
*    WHEN GR_GRID1.
*      CASE PV_UCOMM.
*        WHEN '&APD'.   "-- 행 추가
*        WHEN '&INS'.   "-- 행 삽입
*        WHEN '&DEL'.   "-- 행 삭제
*      ENDCASE.
*    WHEN OTHERS.
*  ENDCASE.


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
*  DATA: LS_MOD_CELLS TYPE LVC_S_MODI,
*        LS_INS_CELLS TYPE LVC_S_MOCE,
*        LS_DEL_CELLS TYPE LVC_S_MOCE.
*
*  DEFINE _MODIFY_CELL.
*
*    CALL METHOD PR_DATA_CHANGED->MODIFY_CELL
*      EXPORTING
*        I_FIELDNAME = &1
*        I_ROW_ID    = &2
*        I_VALUE     = &3.
*
*  END-OF-DEFINITION.
*
*  DEFINE _GET_CELL_VALUE.
*    CALL METHOD PR_DATA_CHANGED->GET_CELL_VALUE
*      EXPORTING
*        I_FIELDNAME = &1
*        I_ROW_ID    = &2
*      IMPORTING
*        E_VALUE     = &3.
*  END-OF-DEFINITION.
*
*  DEFINE _ADD_PROTOCOL.
*    CALL METHOD PR_DATA_CHANGED->ADD_PROTOCOL_ENTRY
*      EXPORTING
*        I_FIELDNAME = &1
*        I_ROW_ID    = &2
*        I_MSGID     = 'ZMSTD'
*        I_MSGTY     = &3
*        I_MSGNO     = &4
*        I_MSGV1     = &5
*        I_MSGV2     = &6
*        I_MSGV3     = &7
*        I_MSGV4     = &8.
*  END-OF-DEFINITION.
*
*--- End of Example


*  CASE PR_SENDER.
*    WHEN GR_GRID1.
*      LOOP AT PR_DATA_CHANGED->MT_MOD_CELLS INTO LS_MOD_CELLS.
*        CASE LS_MOD_CELLS-FIELDNAME.
*          WHEN 'VBELN'.
*          WHEN OTHERS.
*        ENDCASE.
*      ENDLOOP.
*    WHEN OTHERS.
*  ENDCASE.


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
    WHEN GR_GRID1.

      CASE PS_COLUMN_ID-FIELDNAME.
        WHEN 'IFID'.
          CLEAR: GS_DETAIL.

          READ TABLE GT_DISPLAY INTO GS_DISPLAY INDEX PS_ROW_ID-INDEX.
          CHECK SY-SUBRC EQ 0.
          CHECK GS_DISPLAY-IFID IS NOT INITIAL.

          MOVE-CORRESPONDING GS_DISPLAY TO GS_DETAIL.

          "MODE
          GV_MODE = 'D'. "조회

          CALL SCREEN '0200'.

          "GRID REFESH
          PERFORM REFRESH_GRID_0100.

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


*  CASE PR_SENDER.
*    WHEN GR_GRID1.
*
*    WHEN OTHERS.
*  ENDCASE.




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

  CREATE OBJECT GR_GRID1
    EXPORTING
      I_PARENT = GR_CON1.



*-- 2. full screen

*  CREATE OBJECT GR_GRID1
*    EXPORTING
*      I_PARENT = CL_GUI_CONTAINER=>SCREEN0.

  "CL_GUI_CONTAINER=>SCREEN0 : Dummy for Top Level 0 Screen Container


ENDFORM. " CREATE_INSTANCE_0100
*&---------------------------------------------------------------------*
*&      Form  INIT_LAYOUT_0100
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM INIT_LAYOUT_0100.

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
*   CL_GUI_ALV_GRID=>MC_FC_LOAD_VARIANT,
*   CL_GUI_ALV_GRID=>MC_FC_PRINT,
*   CL_GUI_ALV_GRID=>MC_MB_VARIANT,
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
  PERFORM GET_FIELDCATLOG_DATA.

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
FORM GET_FIELDCATLOG_DATA .

  DATA: LT_FIELDCAT TYPE KKBLO_T_FIELDCAT.

  CALL FUNCTION 'K_KKB_FIELDCAT_MERGE'
    EXPORTING
      I_CALLBACK_PROGRAM     = SY-REPID
*     I_TABNAME              = 'ZCCAT0020' "프로그램내 ITAB
      I_STRUCNAME            = 'ZCCAS0050' "ABAP DIC. 정의된 STRUCTURE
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
        ET_FIELDCAT_LVC   = GT_FIELDCAT[]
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
      WHEN 'IFMODULE'.
        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.
        GS_FIELDCAT-NO_OUT     = ABAP_TRUE.
      WHEN 'IFID'.
        GS_FIELDCAT-HOTSPOT    = ABAP_TRUE.
      WHEN 'IFTXT'.
        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.
      WHEN 'TO_SYS'.
      WHEN 'DIRECTION'.

      WHEN 'RFC_NAME'.
        LV_TEXT = TEXT-F09.
      WHEN 'TABLE_HEAD'.
        LV_TEXT = TEXT-F01.
      WHEN 'TABLE_HEAD_T'.
        LV_TEXT = TEXT-F02.
      WHEN 'TABLE_ITEM1'.
        LV_TEXT = TEXT-F03.
      WHEN 'TABLE_ITEM1_T'.
        LV_TEXT = TEXT-F04.
      WHEN 'TABLE_ITEM2'.
        LV_TEXT = TEXT-F05.
      WHEN 'TABLE_ITEM2_T'.
        LV_TEXT = TEXT-F06.
      WHEN 'TABLE_ITEM3'.
        LV_TEXT = TEXT-F07.
      WHEN 'TABLE_ITEM3_T'.
        LV_TEXT = TEXT-F08.
      WHEN 'TABLE_LOG'.
        GS_FIELDCAT-CHECKBOX = ABAP_TRUE.
      WHEN 'DELMONTH'.
      WHEN 'RETENTION_DAYS'.
        GS_FIELDCAT-NO_ZERO = ABAP_TRUE.
      WHEN 'ACTIVE'.
        GS_FIELDCAT-CHECKBOX = ABAP_TRUE.

      WHEN 'ERDAT'.
      WHEN 'ERZET'.
      WHEN 'ERNAM'.
      WHEN 'AEDAT'.
      WHEN 'AEZET'.
      WHEN 'AENAM'.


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
FORM REGIST_ALV_EVENT_0100 USING PR_GRID TYPE REF TO CL_GUI_ALV_GRID.

* REGISTER EVENT
  CALL METHOD PR_GRID->REGISTER_EDIT_EVENT
    EXPORTING
      I_EVENT_ID = CL_GUI_ALV_GRID=>MC_EVT_MODIFIED.
*
  CALL METHOD PR_GRID->SET_READY_FOR_INPUT
    EXPORTING
      I_READY_FOR_INPUT = 1.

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
  CALL METHOD GR_GRID1->SET_TABLE_FOR_FIRST_DISPLAY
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
FORM REFRESH_GRID_0100 .

  GS_STABLE-ROW = ABAP_TRUE. "Row
  GS_STABLE-COL = ABAP_TRUE. "column

  CALL METHOD GR_GRID1->REFRESH_TABLE_DISPLAY
    EXPORTING
      IS_STABLE      = GS_STABLE
      I_SOFT_REFRESH = SPACE.

ENDFORM. " REFRESH_GRID_0100
*&---------------------------------------------------------------------*
*&      Form  CHECKED_SAVED_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM CHECKED_SAVED_DATA .

  "__ 필수 필드 체크
  IF GS_DETAIL-IFMODULE   IS INITIAL OR
     GS_DETAIL-IFID       IS INITIAL OR
     GS_DETAIL-IFTXT      IS INITIAL OR
     GS_DETAIL-TO_SYS      IS INITIAL ."OR
*     GS_DETAIL-TABLE_HEAD IS INITIAL.

    "모든 필수 입력 필드에 값을 입력하십시오.
    MESSAGE S055(00) DISPLAY LIKE 'E'.
    GV_EXIT = ABAP_TRUE. EXIT.

  ENDIF.


ENDFORM. " CHECKED_SAVED_DATA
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
*&      Form  SAVE_DATA_RTN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SAVE_DATA_RTN .
*
  DATA: LS_T0020 LIKE ZCCAT0020.

* 프로그램 도움말 TABLEL 저장데이터
  MOVE-CORRESPONDING GS_DETAIL TO LS_T0020.

  "신규 생성정보
  IF GV_MODE EQ 'N'.

    "기존 ID가 존재하는지 체크
    SELECT SINGLE IFID INTO LS_T0020-IFID
      FROM ZCCAT0020
     WHERE IFID EQ LS_T0020-IFID.

    IF SY-SUBRC = 0.
      MESSAGE S000 WITH TEXT-M01 DISPLAY LIKE 'E'.
      EXIT.
    ENDIF.

    LS_T0020-ERDAT = SY-DATUM.
    LS_T0020-ERZET = SY-UZEIT.
    LS_T0020-ERNAM = SY-UNAME.

  ENDIF.

  LS_T0020-AEDAT = SY-DATUM.
  LS_T0020-AEZET = SY-UZEIT.
  LS_T0020-AENAM = SY-UNAME.


**
  TRY .

      "... SAVE DATA
      MODIFY ZCCAT0020 FROM LS_T0020.

      "-- 데이터를 저장하고 REFRESH 한다.
      PERFORM SELECTED_MAIN_DATA_RTN.

      "성공적으로 저장하였습니다.
      MESSAGE S012.

      LEAVE TO SCREEN 0.

    CATCH CX_SY_SQL_ERROR INTO DATA(LR_ERROR).

      ROLLBACK WORK.

      MESSAGE S001 WITH LR_ERROR->GET_TEXT( ) DISPLAY LIKE 'E'.

  ENDTRY.


ENDFORM. " SAVE_DATA_RTN
*&---------------------------------------------------------------------*
*& Form F4_HELP_SYS
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM F4_HELP_SYS  USING    PV_FNAME.

  PERFORM CALL_F4_HELP(ZCCAR90) USING 'CA0001'
                                       PV_FNAME.

ENDFORM.
