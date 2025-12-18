*&---------------------------------------------------------------------*
*& Include          ZCCA001I01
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

*-- SAVE_OK ACTIONS.
  CASE SAVE_OK.

    WHEN '&BCK'.
      LEAVE TO SCREEN 0.

    WHEN '&RFSH'. "REFRESH
      PERFORM SELECTED_DATA_RTN.

      "__ 공통코드는 CLEAR
      CLEAR: GS_SEL_CLASS, GS_DETAIL, GT_DETAIL[].
      PERFORM SET_GRID_TITLE USING GR_GRID_DATA.

      "__ NEW
    WHEN '&NEW'.

      CLEAR: GS_NEW_CD.

      GV_MODE = 'N'. "생성


      CALL SCREEN 0200 STARTING AT 2 2.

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

    WHEN '&CLS'.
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
