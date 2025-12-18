*&---------------------------------------------------------------------*
*& Include          ZCCAI0010I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE EXIT INPUT.

*-- OK_CODE ACTIONS.
  CASE OK_CODE.
    WHEN '&CNC'.
      LEAVE TO SCREEN 0.
    WHEN '&EXT'.
      LEAVE PROGRAM.
    WHEN OTHERS.
  ENDCASE.

ENDMODULE. " EXIT INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0100 INPUT.

  CLEAR: SAVE_OK, GV_EXIT, GV_ANSWER.

  "-- move ok code.
  SAVE_OK = OK_CODE.   CLEAR: OK_CODE.

*-- ALV CHECKED CHANGE DATA
  CALL METHOD GR_GRID1->CHECK_CHANGED_DATA( ).

*-- SAVE_OK ACTIONS.
  CASE SAVE_OK.

    WHEN '&BCK'.
      LEAVE TO SCREEN 0.

    WHEN '&RFSH'. "REFRESH
      PERFORM SELECTED_DATA_RTN.

    WHEN '&NEW'.  "생성
      CLEAR: GS_DETAIL, GV_MODE.

      GV_MODE = 'N'. "신규

      CALL SCREEN '0200'.

    WHEN OTHERS.
  ENDCASE.

ENDMODULE. " USER_COMMAND_0100 INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0200 INPUT.

  CLEAR: SAVE_OK, GV_EXIT, GV_ANSWER.

  "-- move ok code.
  SAVE_OK = OK_CODE.   CLEAR: OK_CODE.

*-- SAVE_OK ACTIONS.
  CASE SAVE_OK.

    WHEN '&BCK'.
      LEAVE TO SCREEN 0.

    WHEN '&CHG'.
      GV_MODE = 'C'. "변경모드로.

    WHEN '&SAV'.

      "-- checked saved data.
      PERFORM CHECKED_SAVED_DATA.

      CHECK GV_EXIT IS INITIAL.

      "-- Popup to confirm
      PERFORM POPUP_TO_CONFIRM USING TEXT-PT1
                                     TEXT-QT1.

      CHECK GV_ANSWER EQ '1'.


      "-- Save data
      PERFORM SAVE_DATA_RTN.


    WHEN OTHERS.
  ENDCASE.

ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  GET_TEXT_VALUE  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE GET_TEXT_VALUE INPUT.

  FIELD-SYMBOLS: <FS_TAB> LIKE GS_DETAIL-TABLE_HEAD,
                 <FS_DES> LIKE GS_DETAIL-TABLE_HEAD_T.

  CLEAR: GS_DETAIL-TABLE_HEAD_T,
         GS_DETAIL-TABLE_ITEM1_T,
         GS_DETAIL-TABLE_ITEM2_T,
         GS_DETAIL-TABLE_ITEM3_T.

  "__ 테이블명 읽기
  DO 4 TIMES.
    UNASSIGN : <FS_TAB>, <FS_DES>.

    CASE SY-INDEX.
      WHEN 1.
        ASSIGN GS_DETAIL-TABLE_HEAD   TO <FS_TAB>.
        ASSIGN GS_DETAIL-TABLE_HEAD_T TO <FS_DES>.
      WHEN 2.
        ASSIGN GS_DETAIL-TABLE_ITEM1   TO <FS_TAB>.
        ASSIGN GS_DETAIL-TABLE_ITEM1_T TO <FS_DES>.
      WHEN 3.
        ASSIGN GS_DETAIL-TABLE_ITEM2   TO <FS_TAB>.
        ASSIGN GS_DETAIL-TABLE_ITEM2_T TO <FS_DES>.
      WHEN 4.
        ASSIGN GS_DETAIL-TABLE_ITEM3   TO <FS_TAB>.
        ASSIGN GS_DETAIL-TABLE_ITEM3_T TO <FS_DES>.
    ENDCASE.

    CHECK <FS_TAB> IS ASSIGNED.

    SELECT SINGLE DDTEXT
      INTO @<FS_DES>
      FROM DD02T
     WHERE TABNAME    EQ @<FS_TAB>
       AND AS4LOCAL   EQ 'A'
       AND DDLANGUAGE EQ @SY-LANGU.

  ENDDO.


ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  F4_SYS  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE F4_SYS INPUT.

  PERFORM F4_HELP_SYS USING 'GS_DETAIL-TO_SYS'.

ENDMODULE.
