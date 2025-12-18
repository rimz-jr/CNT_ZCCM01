*&---------------------------------------------------------------------*
*& Include          ZCCAI40PBO
*&---------------------------------------------------------------------*
  "==================== PBO ====================
MODULE status_0100 OUTPUT.
  SET PF-STATUS '100'.
  SET TITLEBAR 'T001' .

  IF go_dock IS INITIAL.
    " 1) Docking: 화면에 요소 없이 전체 영역 점유
    CREATE OBJECT go_dock
      EXPORTING
        side      = cl_gui_docking_container=>dock_at_top
        extension = 1000.     " 픽셀 기준, dock_at_client면 전체 사용

    " 2) Splitter: 상/하 2분할
    CREATE OBJECT go_split
      EXPORTING
        parent  = go_dock
        rows    = 2
        columns = 1.

    go_area_top = go_split->get_container( row = 1 column = 1 ).
    go_area_bot = go_split->get_container( row = 2 column = 1 ).

    " 상단 높이 비율(%) 설정
    go_split->set_row_height( id = 1 height = 45 ).

    " 3) 상단 ALV 생성
    PERFORM build_head_alv.

    " 4) 초기 하단 표시(첫 행 기준)
    " 초기 하단 표시(첫 행)
    IF gt_head IS NOT INITIAL.
      READ TABLE gt_head INDEX 1 INTO DATA(ls_head0).
      IF sy-subrc = 0.
        PERFORM refresh_param_alv USING ls_head0-if_trc_id.
      ENDIF.
    ENDIF.

  ENDIF.

ENDMODULE.
