*&---------------------------------------------------------------------*
*& Include          ZCCAI30F01
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*& Include          ZCAR0040F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form SELECTED_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SELECTED_DATA_RTN .

  CHECK GV_EXIT IS INITIAL.


  "__ I/F Master 읽기
  PERFORM SELECTED_IF_MASTER_RTN.
  CHECK GV_EXIT IS INITIAL.

  "__ 데이터 삭제
  PERFORM DELETE_LOG_DATA_RTN.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SELECTED_IF_MASTER_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SELECTED_IF_MASTER_RTN .


  "__ 사용중인 I/F에서 삭제기준월과 삭제기준일자가 들어 있는 것만이 대상.
  SELECT *
    FROM ZCCAT0020
   WHERE IFMODULE  IN @SO_MODUL
     AND IFID      IN @SO_IFID
     AND active     EQ @abap_on
     AND TABLE_LOG EQ @SPACE
     AND RETENTION_DAYS IS NOT INITIAL
   ORDER BY PRIMARY KEY
    INTO CORRESPONDING FIELDS OF TABLE @GT_T0020.

  IF SY-SUBRC NE 0.
    "I/F 삭제를 진행할 마스터데이터가 없습니다.
    MESSAGE S034 DISPLAY LIKE 'E'.
    GV_EXIT = ABAP_TRUE.
    EXIT.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form DELETE_LOG_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM DELETE_LOG_DATA_RTN .

  LOOP AT GT_T0020 INTO GS_T0020.

    CLEAR: GV_DELDT, GT_FIELDCAT_HD, GT_FIELDCAT.

    "__ FIELDCAT : 주 테이블
    PERFORM GET_FIELDCATLOG_DATA(ZCCAR90) TABLES GT_FIELDCAT_HD
                                            USING GS_T0020-TABLE_HEAD.

    "__ KEY 필드 외 삭제
    DELETE GT_FIELDCAT_HD WHERE KEY NE ABAP_TRUE.


    check GS_T0020-RETENTION_DAYS IS NOT INITIAL.
      "__ 일자 계산
      PERFORM DELETE_CALC_DATE.

      "__ 일기준 삭제.
      PERFORM DELETE_ITEM_DATA_RTN USING GS_T0020-TABLE_ITEM1.
      PERFORM DELETE_ITEM_DATA_RTN USING GS_T0020-TABLE_ITEM2.
      PERFORM DELETE_ITEM_DATA_RTN USING GS_T0020-TABLE_ITEM3.
      PERFORM DELETE_HEAD_DATA_RTN USING GS_T0020-TABLE_HEAD.    "마지막 삭제
      PERFORM DELETE_ITEM_DATA_RTN USING GS_T0020-LOG_ITEM.
      PERFORM DELETE_HEAD_DATA_RTN USING GS_T0020-LOG_HEAD.    "마지막 삭제


  ENDLOOP.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form DELETE_HEAD_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM DELETE_HEAD_DATA_RTN USING PV_TABNAME.


  CHECK PV_TABNAME IS NOT INITIAL.
  CHECK GV_DELDT   IS NOT INITIAL.

  "해당 테이블 과거 데이터 삭제.
  DELETE FROM (PV_TABNAME) WHERE IFDATE LT @GV_DELDT.
  COMMIT WORK AND WAIT.

  IF SY-BATCH EQ ABAP_TRUE.
    MESSAGE S035 WITH GS_T0020-IFID PV_TABNAME SY-DBCNT GV_DELDT.
  ELSE.
    MESSAGE S035 WITH GS_T0020-IFID PV_TABNAME SY-DBCNT GV_DELDT INTO DATA(LV_MSG).
    WRITE:/ LV_MSG.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form DELETE_ITEM_DATA_RTN
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM DELETE_ITEM_DATA_RTN USING PV_TABNAME.

  CHECK PV_TABNAME IS NOT INITIAL.
  CHECK GV_DELDT   IS NOT INITIAL.

  "__ FIELDCAT
  PERFORM GET_FIELDCATLOG_DATA(ZCCAR90) TABLES GT_FIELDCAT
                                          USING PV_TABNAME.

  "__ MODIFY FIELDCAT KEY DATA 제외 삭제
  PERFORM MODIFY_FIELDCATLOG_DATA TABLES GT_FIELDCAT.

  "__ MAKE TABLE
  PERFORM MAKE_DYNAMIC_TABLE TABLES GT_FIELDCAT.

  "__ 삭제할 데이터 읽기
  PERFORM SELECTED_DELETE_TARGET USING PV_TABNAME.

  "해당 테이블 과거 데이터 삭제.
  CHECK <FS_ALL_TABLE>[] IS NOT INITIAL.
  DELETE (PV_TABNAME) FROM TABLE @( <FS_ALL_TABLE> ).
  COMMIT WORK AND WAIT.


  IF SY-BATCH EQ ABAP_TRUE.
    MESSAGE S035 WITH GS_T0020-IFID PV_TABNAME SY-DBCNT GV_DELDT.
  ELSE.
    MESSAGE S035 WITH GS_T0020-IFID PV_TABNAME SY-DBCNT GV_DELDT INTO DATA(LV_MSG).
    WRITE:/ LV_MSG.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form DELETE_CALC_DATE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM DELETE_CALC_DATE .

  DATA: LV_DAYS  LIKE T5A4A-DLYDY.

  "__ 일자 계산
  LV_DAYS = GS_T0020-RETENTION_DAYS.

  PERFORM RP_CALC_DATE_IN_INTERVAL(ZCCAR90)
            USING PA_DATUM LV_DAYS '00' '-' '00'
         CHANGING GV_DELDT.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form MODIFY_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MODIFY_FIELDCATLOG_DATA  TABLES   PT_FIELDCAT STRUCTURE GS_FIELDCAT.

  DELETE PT_FIELDCAT WHERE KEY NE ABAP_TRUE.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form MAKE_DYNAMIC_TABLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM MAKE_DYNAMIC_TABLE  TABLES   PT_FIELDCAT STRUCTURE GS_FIELDCAT.

  CLEAR: GR_TAB.
  UNASSIGN : <FS_ALL_TABLE>, <FS_STR_TABLE>.

  CALL METHOD CL_ALV_TABLE_CREATE=>CREATE_DYNAMIC_TABLE
    EXPORTING
      IT_FIELDCATALOG = PT_FIELDCAT[]
    IMPORTING
      EP_TABLE        = GR_TAB.

  ASSIGN  GR_TAB->* TO <FS_ALL_TABLE>.
  CREATE DATA GR_TAB LIKE LINE OF <FS_ALL_TABLE>.
  ASSIGN  GR_TAB->* TO <FS_STR_TABLE>.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SELECTED_DELETE_TARGET
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SELECTED_DELETE_TARGET USING PV_TABNAME.

  DATA: LV_FIELDS TYPE STRING,
        LV_FROM   TYPE STRING,
        LV_FIRST  TYPE XFELD.

  "__ 읽어올 KEY FIELD
  LOOP AT GT_FIELDCAT INTO GS_FIELDCAT.

    IF LV_FIELDS IS INITIAL.
      LV_FIELDS = |A~{ GS_FIELDCAT-FIELDNAME }|.
    ELSE.
      LV_FIELDS = |{ LV_FIELDS }, A~{ GS_FIELDCAT-FIELDNAME }|.
    ENDIF.

  ENDLOOP.

  "__ TABLE
  LV_FROM = |{ PV_TABNAME } AS A INNER JOIN { GS_T0020-TABLE_HEAD } AS B |.

  LOOP AT GT_FIELDCAT_HD INTO GS_FIELDCAT_HD WHERE FIELDNAME NE 'MANDT'.
    IF LV_FIRST IS INITIAL.
      LV_FROM = LV_FROM && | ON B~{ GS_FIELDCAT_HD-FIELDNAME } EQ A~{ GS_FIELDCAT_HD-FIELDNAME }|.

      LV_FIRST = ABAP_TRUE.
    ELSE.
      LV_FROM = LV_FROM && | AND B~{ GS_FIELDCAT_HD-FIELDNAME } EQ A~{ GS_FIELDCAT_HD-FIELDNAME }|.
    ENDIF.
  ENDLOOP.

  "__ SELECTED DATA
  SELECT (LV_FIELDS)
    FROM (LV_FROM)
   WHERE B~IFDATE LT @GV_DELDT
    INTO CORRESPONDING FIELDS OF TABLE @<FS_ALL_TABLE>.

ENDFORM.
