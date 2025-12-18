*&---------------------------------------------------------------------*
*& Include          ZCCAI40PAI
*&---------------------------------------------------------------------*

"==================== PAI ====================
MODULE user_command_0100 INPUT.
  ok_code = sy-ucomm.
  CASE ok_code.
    WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
      LEAVE TO SCREEN 0.
    WHEN 'REFRESH' .
      " 1) DB 재조회
      PERFORM select_data.

      " 2) 상단 ALV 갱신 (처음이면 생성)
      IF go_alv_top IS INITIAL.
        PERFORM build_head_alv.
      ELSE.
        go_alv_top->refresh( ).
      ENDIF.

      " 3) 하단 ALV 갱신
      PERFORM refresh_current_param_alv.
  ENDCASE.
  CLEAR ok_code.
ENDMODULE.
