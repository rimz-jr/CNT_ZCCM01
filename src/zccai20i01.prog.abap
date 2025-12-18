*&---------------------------------------------------------------------*
*& Include          ZCCAI20I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Include          ZCAR0030I01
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

*      "-- ALV 높이 적용
*      PERFORM SET_ROW_HEIGHT USING 100 00.

      "-- 하단 detail clear.
      IF <FS_ALL_TABLE> IS ASSIGNED.
        CLEAR: <FS_ALL_TABLE>[].

        CALL METHOD GR_GRID_DATA->SET_TOOLBAR_INTERACTIVE( ).
        PERFORM REFRESH_GRID_0100_01.
      ENDIF.

      "__ 조회조건
    WHEN '&SELO'.
      CALL SELECTION-SCREEN '1000' STARTING AT 2 2.

      CHECK SY-SUBRC EQ 0.
      PERFORM SELECTED_DATA_RTN.

      "-- ALV 높이 적용
      PERFORM SET_ROW_HEIGHT USING 100 00.

      "-- 하단 detail clear.
      IF <FS_ALL_TABLE> IS ASSIGNED.
        CLEAR: <FS_ALL_TABLE>[].
        PERFORM REFRESH_GRID_0100_01.
      ENDIF.

    WHEN OTHERS.
  ENDCASE.

ENDMODULE. " USER_COMMAND_0100 INPUT
