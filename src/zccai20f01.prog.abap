*&---------------------------------------------------------------------*
*& Include          ZCCAI20F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Include          ZCAR0030F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form INIT_VALUE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM INIT_VALUE .

  "__ 기간설정
*  SO_DATE-SIGN   = 'I'.
*  SO_DATE-OPTION = 'BT'.
*  SO_DATE-LOW    = SY-DATUM - 7. "일주일
*  SO_DATE-HIGH   = SY-DATUM.
*  APPEND SO_DATE.
  SO_DATE[] = VALUE #( ( SIGN = 'I' OPTION = 'EQ' LOW = SY-DATUM ) ).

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

*-- SELECTED I/F MASTER
  PERFORM SELECTED_IF_MASTER_RTN.

*-- SELECTED MAIN DATA
  PERFORM SELECTED_MAIN_DATA_RTN.


  IF GT_DISPLAY[] IS INITIAL.
    MESSAGE S011 DISPLAY LIKE 'E'.
  ELSE.
    MESSAGE S010.
  ENDIF.


ENDFORM. " SELECTED_DATA_RTN
*&---------------------------------------------------------------------*
*&      Form  SELECTED_IF_MASTER_RTN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SELECTED_IF_MASTER_RTN .


*-- 해당 INTEFACE MASTER 읽기
  SELECT A~IFMODULE,
         A~IFID,
         A~IFTXT,
         A~TO_SYS,
         A~DIRECTION,
         A~RFC_NAME,
         A~IFTCODE,
         a~Cls_name,
         a~CALL_PROGRAM,
        a~USE_LOGTAB,
        a~LOG_HEAD,
        a~LOG_ITEM,
        a~USE_REPROC,
        a~RFCDEST,
        a~RETENTION_DAYS,
        a~ZIF_CYCLE,
        a~ZIF_CYCLE_DETAIL,
        a~ZCOMMENT  ,
         A~TABLE_HEAD,
         A~TABLE_ITEM1,
         A~TABLE_ITEM2,
         A~TABLE_ITEM3,
         A~TABLE_LOG,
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
   WHERE A~IFID     IN @SO_IFID
     AND A~TO_SYS    IN @SO_SYS
     AND A~DIRECTION    IN @SO_SNR
     AND A~ACTIVE EQ @ABAP_ON
   ORDER BY A~IFMODULE, A~IFID
    INTO CORRESPONDING FIELDS OF TABLE @GT_T0020.

ENDFORM. " SELECTED_IF_MASTER_RTN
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

*  DATA: LV_KEY     TYPE ZCCAS0050-IFKEY,
*        LV_TABNAME TYPE TABNAME.

  CLEAR: GS_DISPLAY, GT_DISPLAY[].


  LOOP AT GT_T0020 INTO GS_T0020.
    CLEAR: GS_DISPLAY.


    MOVE-CORRESPONDING GS_T0020 TO GS_DISPLAY.

    GS_DISPLAY-TABLE_HEAD = GS_T0020-TABLE_HEAD.
    GS_DISPLAY-IFID       = GS_T0020-IFID.


*-- SELECTED DATA

*
*    " TO_SYS = 'GW'일 경우 하나의 Log Table을 사용하기 때문에 조건을 더 추가함
*    IF GS_DISPLAY-TO_SYS = 'GW' OR
*       GS_DISPLAY-TO_SYS = 'DASH'.
*
*      TRY .
*
*          SELECT SINGLE COUNT( * ) AS IFALLCNT,
*                        SUM( CASE E_STATUS WHEN 'S' THEN 1 ELSE 0 END ) AS IFSUCCNT,
*                        SUM( CASE WHEN E_STATUS EQ 'E' AND IFERRCNF NE 'X' THEN 1 ELSE 0 END ) AS IFERRCNT,
*                        SUM( CASE IFERRCNF WHEN 'X' THEN 1 ELSE 0 END ) AS IFCHKCNT
*            FROM (GS_DISPLAY-TABLE_HEAD)
*           WHERE IFDATE IN @SO_DATE
*             AND IFTIME IN @SO_TIME
*             AND IFID   =  @GS_DISPLAY-IFID
*            INTO CORRESPONDING FIELDS OF @GS_DISPLAY.
*
*        CATCH CX_SY_SQL_ERROR INTO DATA(LR_ERROR).
*
*          GS_DISPLAY-STATUS = ICON_LED_RED.
*          GS_DISPLAY-MSG    = LR_ERROR->GET_TEXT( ).
*
*      ENDTRY.

*
*    ELSE.
*
*      TRY .
*
*          SELECT SINGLE COUNT( * ) AS IFALLCNT,
**>> 20230922-수정
*                        SUM( CASE E_STATUS WHEN 'S' THEN 1 ELSE 0 END ) AS IFSUCCNT,
*                        SUM( CASE E_STATUS WHEN 'E' THEN 1 ELSE 0 END ) AS IFERRCNT
**                        SUM( CASE WHEN E_STATUS EQ 'E' AND IFERRCNF NE 'X' THEN 1 ELSE 0 END ) AS IFERRCNT,
**                        SUM( CASE IFERRCNF WHEN 'X' THEN 1 ELSE 0 END ) AS IFCHKCNT
**<< 20230922-수정
*            FROM (GS_DISPLAY-TABLE_HEAD)
*           WHERE IFDATE IN @SO_DATE
*             AND IFTIME IN @SO_TIME
*             AND IFID   EQ @GS_T0020-IFID
*            INTO CORRESPONDING FIELDS OF @GS_DISPLAY.
*
*        CATCH CX_SY_SQL_ERROR INTO LR_ERROR.
*
*          GS_DISPLAY-STATUS = ICON_LED_RED.
*          GS_DISPLAY-MSG    = LR_ERROR->GET_TEXT( ).
*
*      ENDTRY.
*
*    ENDIF.




    "__ 건수에 따른 전체 상태 표시.
    GS_DISPLAY-STATUS = ICON_LED_GREEN.

    IF GS_DISPLAY-IFERRCNT <> 0.
      GS_DISPLAY-STATUS = ICON_LED_RED.
    ELSEIF GS_DISPLAY-IFCHKCNT <> 0.
      GS_DISPLAY-STATUS = ICON_LED_YELLOW.
    ENDIF.


    "__ error건만 조회일 경우.
    IF PA_ERROR IS NOT INITIAL.
      CHECK GS_DISPLAY-STATUS EQ ICON_LED_RED.
    ENDIF.

    APPEND GS_DISPLAY TO GT_DISPLAY.
  ENDLOOP.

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

      "__ 주 테이블 클릭시만 활성화 하면됨.
      IF GV_TOOLBAR EQ ABAP_TRUE.

        "ADD_BUTTON : OBJECT, BTYPE, FUNC, ICON, INFO, TEXT, DISABLE
        PERFORM ADD_BUTTON
          USING: PR_OBJECT '3' SPACE SPACE SPACE SPACE SPACE, "분리자

                 PR_OBJECT '0' '&ERROR' ICON_STATUS_OK TEXT-BT1 TEXT-BT1 SPACE.

***                 PR_OBJECT '3' SPACE SPACE SPACE SPACE SPACE, "분리자
***
***                 PR_OBJECT '0' '&RETRY' ICON_GENERATE TEXT-BT2 TEXT-BT2 SPACE.

*               PR_OBJECT '0' '&INS' ICON_INSERT_ROW TEXT-BT2
*                 TEXT-BT2 SPACE,
*
*               PR_OBJECT '0' '&DEL' ICON_DELETE_ROW TEXT-BT3
*                 TEXT-BT3 SPACE.
      ENDIF.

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


  CONSTANTS : LC_RESULT TYPE FIELDNAME VALUE 'E_STATUS'.
  CONSTANTS : LC_ERRCNF TYPE FIELDNAME VALUE 'IFERRCNF'.
  CONSTANTS : LC_ERRUSR TYPE FIELDNAME VALUE 'IFERRUSR'.
  CONSTANTS : LC_ERRTMS TYPE FIELDNAME VALUE 'IFERRTMS'.

  DATA: LV_FUNCTION TYPE RS38L_FNAM.

  CLEAR: GT_ROWS, GT_ROWS[], GV_EXIT, GV_ANSWER.

*  "선택 ROW가져오기
  CALL METHOD PR_SENDER->GET_SELECTED_ROWS
    IMPORTING
      ET_INDEX_ROWS = GT_ROWS[].

  CASE PR_SENDER.
    WHEN GR_GRID_DATA.
      CASE PV_UCOMM.

        WHEN '&ERROR'.  " __ 에러확인

          IF GT_ROWS[] IS INITIAL.
            MESSAGE S021 DISPLAY LIKE 'E'.
            GV_EXIT = ABAP_TRUE. EXIT.
          ELSE.
            PERFORM POPUP_TO_CONFIRM(ZCCAR90) USING TEXT-PT1
                                                     TEXT-QT1
                                        CHANGING GV_ANSWER.
            CHECK GV_ANSWER EQ '1'.

            LOOP AT GT_ROWS INTO DATA(LS_ROWS).
              READ TABLE <FS_ALL_TABLE> ASSIGNING FIELD-SYMBOL(<FS_ERROR>)
                                        INDEX LS_ROWS-INDEX.
              CHECK <FS_ERROR> IS ASSIGNED.

              ASSIGN COMPONENT LC_RESULT OF STRUCTURE <FS_ERROR> TO FIELD-SYMBOL(<FS_RESULT>).
              ASSIGN COMPONENT LC_ERRTMS OF STRUCTURE <FS_ERROR> TO FIELD-SYMBOL(<FS_ERRTMS>).
              ASSIGN COMPONENT LC_ERRCNF OF STRUCTURE <FS_ERROR> TO FIELD-SYMBOL(<FS_ERRCNF>).
              ASSIGN COMPONENT LC_ERRUSR OF STRUCTURE <FS_ERROR> TO FIELD-SYMBOL(<FS_ERRUSR>).

              CHECK SY-SUBRC = 0 AND  <FS_RESULT> IS ASSIGNED AND
                                      <FS_ERRTMS> IS ASSIGNED AND
                                      <FS_ERRCNF> IS ASSIGNED AND
                                      <FS_ERRUSR> IS ASSIGNED.

              IF <FS_RESULT> EQ 'E'.
                <FS_ERRCNF> = 'X'.
                <FS_ERRUSR> = SY-UNAME.
                <FS_ERRTMS> = |{ SY-DATUM }{ SY-UZEIT }|.
                CHECK GV_TABLE IS NOT INITIAL.
                MODIFY (GV_TABLE) FROM <FS_ERROR>.
              ENDIF.

            ENDLOOP.
            PERFORM REFRESH_GRID_0100_01.
          ENDIF.

        WHEN '&RETRY'.   "__ 재처리
          IF GT_ROWS[] IS INITIAL.
            MESSAGE S021 DISPLAY LIKE 'E'.
            GV_EXIT = ABAP_TRUE. EXIT.
          ELSE.
            IF <FS_TRY_TABLE> IS ASSIGNED.
              CLEAR: <FS_TRY_TABLE>[].
            ENDIF.

            LOOP AT GT_ROWS INTO LS_ROWS.
              READ TABLE <FS_ALL_TABLE> ASSIGNING FIELD-SYMBOL(<FS_DATA>)
                                        INDEX LS_ROWS-INDEX.

              APPEND <FS_DATA> TO <FS_TRY_TABLE>.
            ENDLOOP.

            "__ CALL FUNCTION
            LV_FUNCTION = |Z{ GS_DISPLAY-IFMODULE }_IF_REPROCESSING|.
*            LV_FUNCTION = |ZCA_IF_REPROCESSING|.

            "__ function 체크
            CALL FUNCTION 'FUNCTION_EXISTS'
              EXPORTING
                FUNCNAME           = LV_FUNCTION
              EXCEPTIONS
                FUNCTION_NOT_EXIST = 1
                OTHERS             = 2.
            IF SY-SUBRC <> 0.
              "__ 링크된 재처리 프로그램이 없습니다.
              MESSAGE S038 DISPLAY LIKE 'E'.
              EXIT.
            ENDIF.

            "__ 재처리 호출.
            CALL FUNCTION LV_FUNCTION
              EXPORTING
                IS_IFHEAD = GS_DISPLAY
              TABLES
                IT_TABLE  = <FS_TRY_TABLE>[].

          ENDIF.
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

  CLEAR: GR_RESULT, GR_RESULT[], GR_ERRCNF, GR_ERRCNF[].

  CASE PR_SENDER.
    WHEN GR_GRID_INFO.

      READ TABLE GT_DISPLAY INTO GS_DISPLAY INDEX PS_ROW_ID-INDEX.
      CHECK SY-SUBRC EQ 0.

      CLEAR GV_TABLE.
      GV_TABLE = GS_DISPLAY-TABLE_HEAD.


      CASE PS_COLUMN_ID-FIELDNAME.
        WHEN 'TABLE_HEAD'.
          CHECK GS_DISPLAY-TABLE_HEAD IS NOT INITIAL.
          PERFORM MAKE_DATA_GRID USING 'H' GS_DISPLAY-TABLE_HEAD GS_DISPLAY-TABLE_HEAD.

        WHEN 'TABLE_ITEM1'.
          CHECK GS_DISPLAY-TABLE_ITEM1 IS NOT INITIAL.
          PERFORM MAKE_DATA_GRID USING 'Z' GS_DISPLAY-TABLE_ITEM1 GS_DISPLAY-TABLE_HEAD.

        WHEN 'TABLE_ITEM2'.
          CHECK GS_DISPLAY-TABLE_ITEM2 IS NOT INITIAL.
          PERFORM MAKE_DATA_GRID USING 'Z' GS_DISPLAY-TABLE_ITEM2 GS_DISPLAY-TABLE_HEAD.

        WHEN 'TABLE_ITEM3'.
          CHECK GS_DISPLAY-TABLE_ITEM3 IS NOT INITIAL.
          PERFORM MAKE_DATA_GRID USING 'Z' GS_DISPLAY-TABLE_ITEM3 GS_DISPLAY-TABLE_HEAD.

        WHEN 'IFERRCNT'.
          CHECK GS_DISPLAY-IFERRCNT IS NOT INITIAL.

          APPEND VALUE #( SIGN = 'I' OPTION = 'EQ' LOW = 'E' ) TO GR_RESULT.
          APPEND VALUE #( SIGN = 'I' OPTION = 'EQ' LOW = ''  ) TO GR_ERRCNF.

          PERFORM MAKE_DATA_GRID USING 'H' GS_DISPLAY-TABLE_HEAD GS_DISPLAY-TABLE_HEAD.

        WHEN 'IFSUCCNT'.
          CHECK GS_DISPLAY-IFSUCCNT IS NOT INITIAL.

          APPEND VALUE #( SIGN = 'I' OPTION = 'EQ' LOW = 'S' ) TO GR_RESULT.

          PERFORM MAKE_DATA_GRID USING 'H' GS_DISPLAY-TABLE_HEAD GS_DISPLAY-TABLE_HEAD.

        WHEN 'IFCHKCNT'.
          CHECK GS_DISPLAY-IFCHKCNT IS NOT INITIAL.

          APPEND VALUE #( SIGN = 'I' OPTION = 'EQ' LOW = 'E' ) TO GR_RESULT.
          APPEND VALUE #( SIGN = 'I' OPTION = 'EQ' LOW = 'X' ) TO GR_ERRCNF.

          PERFORM MAKE_DATA_GRID USING 'H' GS_DISPLAY-TABLE_HEAD GS_DISPLAY-TABLE_HEAD.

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

  DATA: LV_FIELDNAME TYPE FIELDNAME VALUE '<FS_$WA>-MSMGUID'.

  FIELD-SYMBOLS <FS_MGUID> TYPE ANY.


  CASE PR_SENDER.
    WHEN GR_GRID_INFO.
      DATA LV_PROGNAME TYPE PROGNAME.

      READ TABLE GT_DISPLAY ASSIGNING FIELD-SYMBOL(<LS_DISP>) INDEX PS_ROW-INDEX.
      ASSIGN COMPONENT PS_COLUMN-FIELDNAME OF STRUCTURE <LS_DISP> TO FIELD-SYMBOL(<LV_VAL>).
      IF <LV_VAL> IS ASSIGNED.
        CALL FUNCTION 'FUNCTION_EXISTS'
          EXPORTING
            FUNCNAME           = CONV FUNCNAME( <LV_VAL> )
          IMPORTING
            INCLUDE            = LV_PROGNAME
          EXCEPTIONS
            FUNCTION_NOT_EXIST = 1
            OTHERS             = 2.
        IF LV_PROGNAME IS NOT INITIAL.
          CALL FUNCTION 'EDITOR_PROGRAM'
            EXPORTING
              DISPLAY     = ABAP_TRUE
              PROGRAM     = LV_PROGNAME
            EXCEPTIONS
              APPLICATION = 1
              OTHERS      = 2.
        ENDIF.
      ENDIF.

    WHEN GR_GRID_DATA.  " 하단 테이블 ALV

      " SAP PO 시스템을 쓰지 않아서 주석처리

**      READ TABLE <FS_ALL_TABLE> ASSIGNING FIELD-SYMBOL(<FS_$WA>) INDEX PS_ROW_NO-ROW_ID.
**      CHECK SY-SUBRC EQ 0.

**      ASSIGN (LV_FIELDNAME) TO <FS_MGUID>.
**      CHECK <FS_MGUID> IS ASSIGNED.
**      CHECK <FS_MGUID> IS NOT INITIAL.
**
**      "__ MAKE BDC
**      PERFORM MAKE_BDC_DATA USING <FS_MGUID>.
**
**      "__ BDC OPTIONS.
**      GS_PARMAS-DISMODE = 'E'.
**
**      "__ CALL BDC
**      PERFORM CALL_TRANSACTION(ZCCAR90) TABLES GT_BDCDATA GT_MESSAGE
**                                         USING  GS_PARMAS  'SXI_MONITOR'.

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
*  CREATE OBJECT GR_CON1
*    EXPORTING
*      CONTAINER_NAME = GV_CONTAINER. "USER가 정의한 CONTAINER




*-- 2. full screen
*  CREATE OBJECT GR_SPLITTER1
*    EXPORTING
*      ROWS    = 3
*      COLUMNS = 1
*      PARENT  = CL_GUI_SPLITTER_CONTAINER=>SCREEN0.

  "CL_GUI_CONTAINER=>SCREEN0 : Dummy for Top Level 0 Screen Container


  CREATE OBJECT GR_SPLITTER1
    EXPORTING
      ROWS    = 2
      COLUMNS = 1
      PARENT  = CL_GUI_SPLITTER_CONTAINER=>SCREEN0. "GR_CON1.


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
      ROW       = 2
      COLUMN    = 1 ).


*== setting height
**-- 1. top of page
*  CALL METHOD GR_SPLITTER1->SET_ROW_HEIGHT
*    EXPORTING
*      ID     = 1
*      HEIGHT = 0.

*-- 2. head data
  CALL METHOD GR_SPLITTER1->SET_ROW_HEIGHT
    EXPORTING
      ID     = 1
      HEIGHT = 100.

*-- 3. data
  CALL METHOD GR_SPLITTER1->SET_ROW_HEIGHT
    EXPORTING
      ID     = 2
      HEIGHT = 0.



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
  PERFORM GET_FIELDCATLOG_DATA TABLES GT_FIELDCAT
                                USING 'ZCCAS0060'.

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
*     I_TABNAME              = 'ZCCAT0020' "프로그램내 ITAB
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
      WHEN 'STATUS'.
        LV_TEXT = TEXT-F01.
        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.
      WHEN 'IFMODULE'.
        GS_FIELDCAT-NO_OUT     = ABAP_TRUE.
        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.

***      WHEN 'IFSEQ'.
***        GS_FIELDCAT-NO_OUT     = ABAP_TRUE.
***        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.
      WHEN 'IFID'.
        GS_FIELDCAT-FIX_COLUMN = ABAP_TRUE.

      WHEN 'IFALLCNT'.
        GS_FIELDCAT-EMPHASIZE = 'C300'.
      WHEN 'IFSUCCNT'.
        GS_FIELDCAT-EMPHASIZE = 'C500'.
        GS_FIELDCAT-HOTSPOT = ABAP_TRUE.
      WHEN 'IFERRCNT'.
        GS_FIELDCAT-EMPHASIZE = 'C600'.
        GS_FIELDCAT-HOTSPOT = ABAP_TRUE.
      WHEN 'IFCHKCNT'.
        GS_FIELDCAT-TECH = ABAP_TRUE. "20230922 ADD
        GS_FIELDCAT-EMPHASIZE = 'C700'.
        GS_FIELDCAT-HOTSPOT = ABAP_TRUE.
      WHEN 'TABLE_HEAD'.
        LV_TEXT = TEXT-F02.
        GS_FIELDCAT-HOTSPOT = ABAP_TRUE.

      WHEN 'TABLE_ITEM1'.
        LV_TEXT = TEXT-F03.
        GS_FIELDCAT-NO_OUT  = ABAP_TRUE.
***        GS_FIELDCAT-HOTSPOT = ABAP_TRUE.
      WHEN 'TABLE_ITEM2'.
        LV_TEXT = TEXT-F04.
        GS_FIELDCAT-NO_OUT  = ABAP_TRUE.
***        GS_FIELDCAT-HOTSPOT = ABAP_TRUE.
      WHEN 'TABLE_ITEM3'.
        LV_TEXT = TEXT-F05.
        GS_FIELDCAT-NO_OUT  = ABAP_TRUE.
***        GS_FIELDCAT-HOTSPOT = ABAP_TRUE.
      WHEN 'MSG'.
        GS_FIELDCAT-NO_OUT = ABAP_TRUE.
*      WHEN 'IFPOSRV'.
*        LV_TEXT = TEXT-F06.

      WHEN 'RFC_NAME'.
        LV_TEXT = TEXT-F06.

      WHEN 'TABLE_LOG'.
        GS_FIELDCAT-CHECKBOX = ABAP_TRUE.
        GS_FIELDCAT-JUST     = 'C'.

      WHEN 'TABLE_ITEM1_T' OR 'TABLE_ITEM2_T' OR
           'TABLE_ITEM3_T'.
        GS_FIELDCAT-NO_OUT = ABAP_TRUE.

*      WHEN OTHERS.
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
FORM REFRESH_GRID_0100 .

  GS_STABLE-ROW = ABAP_TRUE. "Row
  GS_STABLE-COL = ABAP_TRUE. "column

  CALL METHOD GR_GRID_INFO->REFRESH_TABLE_DISPLAY
    EXPORTING
      IS_STABLE      = GS_STABLE
      I_SOFT_REFRESH = SPACE.

ENDFORM. " REFRESH_GRID_0100
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ALV_GRID_0100_01
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DISPLAY_ALV_GRID_0100_01 TABLES PT_FIELCAT STRUCTURE LVC_S_FCAT
                               USING PR_GRID TYPE REF TO CL_GUI_ALV_GRID
                                     PV_HANDLE
                                     PV_TABNAME.

  DATA: LS_LAYOUT LIKE GS_LAYOUT.

  GS_VARIANT-REPORT = SY-REPID.
  GS_VARIANT-HANDLE = PV_HANDLE.

  GV_SAVE = 'A'.

  LS_LAYOUT-SMALLTITLE = ABAP_TRUE.
  LS_LAYOUT-GRID_TITLE = GV_GRID_TITLE.

  "*-- Build field catalog for the alv control
  CALL METHOD PR_GRID->SET_TABLE_FOR_FIRST_DISPLAY
    EXPORTING
      I_DEFAULT                     = ABAP_TRUE
      IS_LAYOUT                     = LS_LAYOUT
      IS_VARIANT                    = GS_VARIANT
      I_SAVE                        = GV_SAVE
      IT_TOOLBAR_EXCLUDING          = GT_EXCLUDE
    CHANGING
      IT_FIELDCATALOG               = PT_FIELCAT[]
      IT_SORT                       = GT_SORT
      IT_OUTTAB                     = <FS_ALL_TABLE>[]
    EXCEPTIONS
      INVALID_PARAMETER_COMBINATION = 1
      PROGRAM_ERROR                 = 2
      TOO_MANY_LINES                = 3.

  IF SY-SUBRC NE 0.
    MESSAGE E000(0K) WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " DISPLAY_ALV_GRID_0100_01
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ALV_TITLE_0100_01
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DISPLAY_ALV_TITLE_0100_01.

  DATA: LV_TITLE TYPE LVC_TITLE.

  LV_TITLE = GV_GRID_TITLE.

  CALL METHOD GR_GRID_DATA->SET_GRIDTITLE
    EXPORTING
      I_GRIDTITLE = LV_TITLE.

ENDFORM. " DISPLAY_ALV_TITLE_0100
*&---------------------------------------------------------------------*
*&      Form  REFRESH_GRID_0100_01
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM REFRESH_GRID_0100_01.

  GS_STABLE-ROW = ABAP_TRUE. "Row
  GS_STABLE-COL = ABAP_TRUE. "column

  CALL METHOD GR_GRID_DATA->REFRESH_TABLE_DISPLAY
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
*& Form MAKE_DATA_GRID
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MAKE_DATA_GRID USING PV_GB PV_TABNAME PV_HDTAB.

  DATA: LV_TABNAME TYPE DD02L-TABNAME,
        LV_HDTABNM TYPE DD02L-TABNAME.

  LV_TABNAME = PV_TABNAME.
  LV_HDTABNM = PV_HDTAB.

  "__ DYNAMIC TABLE이 동일하면 생성 SKIP.
  IF GV_LAST_TABLE NE PV_TABNAME.

    "__ FIELDCAT
    PERFORM GET_FIELDCATLOG_DATA TABLES GT_FIELDCAT1
                                  USING LV_TABNAME.

    "__ MODIFY FIELDCAT
    PERFORM MODIFY_FIELDCATLOG_DATA_01 TABLES GT_FIELDCAT1
                                        USING LV_TABNAME.


    "__ MAKE TABLE
    PERFORM MAKE_INTERNAL_TABLE USING LV_TABNAME.
*   PERFORM MAKE_DYNAMIC_TABLE TABLES GT_FIELDCAT1.

  ENDIF.

  "__ SELECT DATA
  CASE PV_GB.
    WHEN 'H'.
      PERFORM SELECTED_SUB_DATA_RTN TABLES <FS_ALL_TABLE>
                                    USING LV_TABNAME.
    WHEN OTHERS.
      PERFORM SELECTED_SUB_ITEM_RTN TABLES <FS_ALL_TABLE>
                                     USING LV_TABNAME
                                           LV_HDTABNM.
  ENDCASE.

*  CHECK <FS_ALL_TABLE>[] IS NOT INITIAL.
  "__ GRID TITLE.
  IF PV_TABNAME IS NOT INITIAL AND <FS_ALL_TABLE> IS ASSIGNED.
    GV_GRID_TITLE = |[{ GS_DISPLAY-IFID }] - { PV_TABNAME } / { LINES( <FS_ALL_TABLE>[] ) }{ TEXT-G01 }|.
  ENDIF.

  "__ DISPLAY.
  IF GV_LAST_TABLE NE PV_TABNAME.

    IF GV_LAST_TABLE IS INITIAL.
      "-- ALV 높이 적용
      PERFORM SET_ROW_HEIGHT USING 50 50.

      "-- ALV Events 등록
      PERFORM REGIST_ALV_EVENT_0100 USING GR_GRID_DATA.

      "-- ALV TOOLBAR
      CALL METHOD GR_GRID_DATA->SET_TOOLBAR_INTERACTIVE( ).

    ENDIF.

    "-- ALV Display
    PERFORM DISPLAY_ALV_GRID_0100_01 TABLES GT_FIELDCAT1
                                      USING GR_GRID_DATA
                                            '01'           "HANDLE
                                            PV_TABNAME.
    GV_LAST_TABLE = PV_TABNAME.

  ELSE.

    PERFORM DISPLAY_ALV_TITLE_0100_01.
    PERFORM REFRESH_GRID_0100_01.

  ENDIF.

  CALL METHOD CL_GUI_CFW=>FLUSH.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form MAKE_DYNAMIC_TABLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MAKE_DYNAMIC_TABLE TABLES PT_FIELDCAT STRUCTURE LVC_S_FCAT.

*  CLEAR: GR_TAB, GR_TRY.
*  UNASSIGN : <FS_ALL_TABLE>, <FS_STR_TABLE>, <FS_TRY_TABLE>.
*
*  CALL METHOD CL_ALV_TABLE_CREATE=>CREATE_DYNAMIC_TABLE
*    EXPORTING
*      IT_FIELDCATALOG = PT_FIELDCAT[]
*    IMPORTING
*      EP_TABLE        = GR_TAB.
*
*
*  "__ 화면 DATA를 위한 처리.
*  ASSIGN  GR_TAB->* TO <FS_ALL_TABLE>.
*  CREATE DATA GR_TAB LIKE LINE OF <FS_ALL_TABLE>.
*  ASSIGN  GR_TAB->* TO <FS_STR_TABLE>.
*
*
*  CALL METHOD CL_ALV_TABLE_CREATE=>CREATE_DYNAMIC_TABLE
*    EXPORTING
*      IT_FIELDCATALOG = PT_FIELDCAT[]
*    IMPORTING
*      EP_TABLE        = GR_TRY.
*
*  "__ 재처리를 위한 TABLE
*  ASSIGN GR_TRY->* TO <FS_TRY_TABLE>.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form MAKE_INTERNAL_TABLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MAKE_INTERNAL_TABLE USING PV_TABNAME.

  READ TABLE GT_TABINFO INTO GS_TABINFO WITH KEY TABNAME = PV_TABNAME.
  IF SY-SUBRC NE 0.
    CLEAR: GS_TABINFO.

    TRY.
        "db table : body
        CREATE DATA GS_TABINFO-TABINFO TYPE STANDARD TABLE OF (PV_TABNAME).

        "db structure : header
        CREATE DATA GS_TABINFO-STRINFO TYPE (PV_TABNAME).

        "db try table
        CREATE DATA GS_TABINFO-TRYINFO TYPE STANDARD TABLE OF (PV_TABNAME).

*      "file structure : if str
*      CREATE DATA GR_FLSTR TYPE (LAYNM).
      CATCH CX_SY_CREATE_DATA_ERROR INTO DATA(LR_OREF).
        DATA(LV_ERROR_TEXT) = LR_OREF->GET_TEXT( ).
    ENDTRY.

    GS_TABINFO-TABNAME = PV_TABNAME.
    APPEND GS_TABINFO TO GT_TABINFO.

  ENDIF.

  "__ 화면 DATA를 위한 처리.
  ASSIGN  GS_TABINFO-TABINFO->* TO <FS_ALL_TABLE>.
  ASSIGN  GS_TABINFO-STRINFO->* TO <FS_STR_TABLE>.

  "__ 재처리를 위한 TABLE
  ASSIGN GS_TABINFO-TRYINFO->* TO <FS_TRY_TABLE>.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SELECTED_SUB_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SELECTED_SUB_DATA_RTN TABLES PT_TABLE
                             USING PV_TABNAME.

  DATA: LS_KEYS LIKE DFIES,
        LT_KEYS LIKE TABLE OF LS_KEYS.
  DATA: LV_ORDER TYPE STRING,
        LV_WHERE TYPE STRING.

  "__ WHERE.
  LV_WHERE = | IFDATE IN @SO_DATE AND IFTIME IN @SO_TIME |.

  LOOP AT GT_FIELDCAT1 INTO DATA(LS_TEMP_FCAT).
    CASE LS_TEMP_FCAT-FIELDNAME.
      WHEN 'E_STATUS'.
        LV_WHERE = |{ LV_WHERE } AND E_STATUS IN @GR_RESULT |.
*      WHEN 'IFERRCNF'.
*        LV_WHERE = |{ LV_WHERE } AND IFERRCNF IN @GR_ERRCNF |. "20230922 OUT
    ENDCASE.
  ENDLOOP.

  "__ GW일 경우 조회조건 추가
  "__ DASH 일경우 조회조건 추가
*  IF GS_DISPLAY-TO_SYS = 'GW' OR
*     GS_DISPLAY-TO_SYS = 'DASH'.
    LV_WHERE = |{ LV_WHERE } AND IFID = @GS_DISPLAY-IFID |.
*  ENDIF.



  "__ HD TABLE KEY.
  CALL FUNCTION 'GET_KEY_FIELDS_OF_TABLE'
    EXPORTING
      TABNAME      = PV_TABNAME
    TABLES
      KEY_FIELDTAB = LT_KEYS.

  LV_ORDER = | IFDATE DESCENDING, IFTIME DESCENDING |.

  LOOP AT LT_KEYS INTO LS_KEYS.
    LV_ORDER = |{ LV_ORDER }, { LS_KEYS-FIELDNAME }|.
  ENDLOOP.



  TRY.

      SELECT *
        FROM (PV_TABNAME)
        INTO CORRESPONDING FIELDS OF TABLE @PT_TABLE
       WHERE (LV_WHERE)
       ORDER BY (LV_ORDER).

    CATCH CX_SY_SQL_ERROR INTO DATA(LR_ERROR).
      MESSAGE S000 WITH LR_ERROR->GET_TEXT( ) DISPLAY LIKE 'E'.
  ENDTRY.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SELECTED_SUB_ITEM_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SELECTED_SUB_ITEM_RTN TABLES PT_TABLE
                             USING PV_TABNAME PV_HDTABNM.

  DATA: LS_KEYS     LIKE DFIES,
        LT_KEYS     LIKE TABLE OF LS_KEYS,
        LT_KEYS_TAB LIKE TABLE OF LS_KEYS.

  DATA: LV_FROM  TYPE STRING,
        LV_WHERE TYPE STRING,
        LV_ORDER TYPE STRING,
        LV_FIRST TYPE XFELD.

  "__ HD TABLE key.
  CALL FUNCTION 'GET_KEY_FIELDS_OF_TABLE'
    EXPORTING
      TABNAME      = PV_HDTABNM
    TABLES
      KEY_FIELDTAB = LT_KEYS.

  "__ SUB TABLE KEYS.
  CALL FUNCTION 'GET_KEY_FIELDS_OF_TABLE'
    EXPORTING
      TABNAME      = PV_TABNAME
    TABLES
      KEY_FIELDTAB = LT_KEYS_TAB.

  LV_FROM = |{ PV_TABNAME } AS A INNER JOIN { PV_HDTABNM } AS B |.

  "__ HD TABLE KEY.
  CLEAR: LV_FIRST.
  LOOP AT LT_KEYS INTO LS_KEYS.

    READ TABLE LT_KEYS_TAB WITH KEY FIELDNAME = LS_KEYS-FIELDNAME TRANSPORTING NO FIELDS.
    CHECK SY-SUBRC EQ 0.

    IF LV_FIRST IS INITIAL.
      LV_FROM = LV_FROM && | ON B~{ LS_KEYS-FIELDNAME } EQ A~{ LS_KEYS-FIELDNAME }|.

      LV_FIRST = ABAP_TRUE.
    ELSE.
      LV_FROM = LV_FROM && | AND B~{ LS_KEYS-FIELDNAME } EQ A~{ LS_KEYS-FIELDNAME }|.
    ENDIF.
  ENDLOOP.

  "__ SUB TABLE KEYS.
  LV_ORDER = | B~IFDATE DESCENDING, B~IFTIME DESCENDING |.
  LOOP AT LT_KEYS_TAB INTO LS_KEYS.
    LV_ORDER = |{ LV_ORDER }, A~{ LS_KEYS-FIELDNAME }|.
  ENDLOOP.

  TRY.
      "__ SELECTED DATA.
      SELECT A~*
        FROM (LV_FROM)
       WHERE B~IFDATE IN @SO_DATE
         AND B~IFTIME IN @SO_TIME
       ORDER BY (LV_ORDER) " B~IFDATE DESCENDING, B~IFTIME DESCENDING
        INTO CORRESPONDING FIELDS OF TABLE @PT_TABLE.

    CATCH CX_SY_SQL_ERROR INTO DATA(LR_ERROR).
      MESSAGE S000 WITH LR_ERROR->GET_TEXT( ) DISPLAY LIKE 'E'.
  ENDTRY.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_ROW_HEIGHT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SET_ROW_HEIGHT USING PV_HIGHT1 PV_HIGHT2.

  CLEAR: GV_HEIGHT.

*  "__ 높이 설정이 되었는지 확인
*  CALL METHOD GR_SPLITTER1->GET_ROW_HEIGHT
*    EXPORTING
*      ID     = 2
*    IMPORTING
*      RESULT = GV_HEIGHT.
*
*  CHECK GV_HEIGHT IS INITIAL.

  GV_HEIGHT = PV_HIGHT1.
  CALL METHOD GR_SPLITTER1->SET_ROW_HEIGHT
    EXPORTING
      ID     = 1
      HEIGHT = GV_HEIGHT.

  GV_HEIGHT = PV_HIGHT2.
  CALL METHOD GR_SPLITTER1->SET_ROW_HEIGHT
    EXPORTING
      ID     = 2
      HEIGHT = GV_HEIGHT.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form MODIFY_FIELDCATLOG_DATA_01
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MODIFY_FIELDCATLOG_DATA_01 TABLES PT_FIELDCAT STRUCTURE LVC_S_FCAT
                                 USING PV_TABNAME TYPE DD02L-TABNAME.


*  DELETE PT_FIELDCAT WHERE FIELDNAME = 'MANDT'.

  CLEAR: GV_TOOLBAR.

  LOOP AT PT_FIELDCAT ASSIGNING FIELD-SYMBOL(<FS_CAT>).
    IF <FS_CAT>-KEY = ABAP_TRUE.
      <FS_CAT>-FIX_COLUMN = ABAP_TRUE.
    ENDIF.

    CASE <FS_CAT>-FIELDNAME.
      WHEN 'MANDT'.
        <FS_CAT>-NO_OUT = ABAP_TRUE.
      WHEN 'IFERRCNF'.
        <FS_CAT>-TECH = ABAP_TRUE.  "20230922 ADD
        <FS_CAT>-CHECKBOX = ABAP_TRUE.

        "__ TOOLBAR CONTROLS.
        GV_TOOLBAR = ABAP_TRUE.
    ENDCASE.

    <FS_CAT>-COL_OPT = ABAP_TRUE.

    "__ TEXT추가 읽기.
    IF <FS_CAT>-REPTEXT IS INITIAL AND
       <FS_CAT>-SCRTEXT_S IS INITIAL AND
       <FS_CAT>-SCRTEXT_M IS INITIAL AND
       <FS_CAT>-SCRTEXT_L IS INITIAL.

      SELECT SINGLE DDTEXT
        INTO @<FS_CAT>-REPTEXT
        FROM DD03T
       WHERE TABNAME    EQ @PV_TABNAME
         AND DDLANGUAGE EQ @SY-LANGU
         AND FIELDNAME  EQ @<FS_CAT>-FIELDNAME.

    ENDIF.
  ENDLOOP.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form MAKE_BDC_DATA
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MAKE_BDC_DATA  USING    PV_MGUID.

  CLEAR: GT_BDCDATA, GT_BDCDATA[], GT_MESSAGE, GT_MESSAGE[].

  PERFORM DYNPRO(ZCCAR90)
    : TABLES GT_BDCDATA USING 'X' 'RSXMB_SELECT_MESSAGES' '1000',
      TABLES GT_BDCDATA USING ' ' 'BDC_OKCODE'            '=''EXTD''',
      TABLES GT_BDCDATA USING 'X' 'RSXMB_SELECT_MESSAGES' '1000',
      TABLES GT_BDCDATA USING ' ' 'MSGGUID-LOW'           PV_MGUID,
      TABLES GT_BDCDATA USING ' ' 'BDC_OKCODE'           '=ONLI'.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form F4_HELP_IFID
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM F4_HELP_IFID  USING  VALUE(P_FIELDNAME).

  DATA: BEGIN OF LS_TEMP,
          IFID  LIKE ZCCAS0060-IFID,
          IFTXT LIKE ZCCAS0060-IFTXT,
*          TO_SYS LIKE ZCCAS0060-TO_SYS,
        END OF LS_TEMP,
        LT_TEMP LIKE TABLE OF LS_TEMP.

  DATA: LV_DYNPROFIELD TYPE HELP_INFO-DYNPROFLD.
  DATA: LT_RETURN LIKE TABLE OF DDSHRETVAL.

  LV_DYNPROFIELD = P_FIELDNAME.


*-- SELECTED VALUE DATA
*  SELECT  A~IFID,
*          A~IFTXT,
*          A~TO_SYS
*    FROM ZCCAT0020 AS A
*   ORDER BY IFID
*    INTO CORRESPONDING FIELDS OF TABLE @LT_TEMP.

  IF SY-SUBRC NE 0.
    "값이 없습니다.
    MESSAGE S801(DH) RAISING NO_VALUES_FOUND.
  ENDIF.


*-- F4 FUNCTION.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      RETFIELD        = 'IFID'  "RETURN FIELD
      DYNPPROG        = SY-CPROG "I_DYNPPROG
      DYNPNR          = SY-DYNNR "I_DYNPNR
      DYNPROFIELD     = LV_DYNPROFIELD "I_DYNPROFIELD
      VALUE_ORG       = 'S'
    TABLES
      VALUE_TAB       = LT_TEMP[]
      RETURN_TAB      = LT_RETURN
    EXCEPTIONS
      PARAMETER_ERROR = 1
      NO_VALUES_FOUND = 2
      OTHERS          = 3.


  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.
