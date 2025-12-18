*&---------------------------------------------------------------------*
*& Include          ZCCAI40CLS
*&---------------------------------------------------------------------*

CLASS lcl_events DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS on_top_dbl FOR EVENT double_click OF cl_salv_events_table
      IMPORTING row column.

    CLASS-METHODS on_bot_dbl FOR EVENT double_click OF cl_salv_events_table
      IMPORTING row column.    " ← 추가
ENDCLASS.
CLASS lcl_dlg_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS on_close FOR EVENT close OF cl_gui_dialogbox_container
      IMPORTING sender.
ENDCLASS.
" 핸들러
CLASS lcl_salv_btn_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS on_added_func
      FOR EVENT added_function OF cl_salv_events_table
      IMPORTING e_salv_function sender.  " ← name,r_sender 아님!
ENDCLASS.


CLASS lcl_events IMPLEMENTATION.
  METHOD on_top_dbl.
    READ TABLE gt_head INDEX row INTO DATA(ls_head).
    IF sy-subrc = 0.
      PERFORM refresh_param_alv USING ls_head-if_trc_id.
    ENDIF.
  ENDMETHOD.

  METHOD on_bot_dbl.
    " 하단 파라미터라인 & 클릭한 컬럼 확인
    READ TABLE gt_param INDEX row INTO DATA(ls_param).
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    " 어떤 로그를 볼지 결정: PREVIEW_I / PREVIEW_E
    DATA(lv_log) = VALUE string( ).
    IF column = 'PREVIEW_I'.
      lv_log = gv_imp_log.
    ELSEIF column = 'PREVIEW_E'.
      lv_log = gv_exp_log.
    ELSE.
      RETURN. " 다른 컬럼 더블클릭은 무시
    ENDIF.

    " 팝업으로 선택 파라미터 값 표시
    " ▼ 구조/파라미터유형도 같이 넘김
    PERFORM show_param_popup USING ls_param-parameter
                                   ls_param-structure
                                   ls_param-paramtype
                                   lv_log.
  ENDMETHOD.
ENDCLASS.
CLASS lcl_dlg_handler IMPLEMENTATION.
  METHOD on_close.
    " 1) 컨테이너 해제
    TRY.
        sender->free( ).
      CATCH cx_root.
    ENDTRY.

    " 2) 우리쪽 참조 테이블에서도 제거
    LOOP AT gt_dlg ASSIGNING FIELD-SYMBOL(<r>).
      IF <r> = sender.
        DELETE gt_dlg INDEX sy-tabix.
        EXIT.
      ENDIF.
    ENDLOOP.

    " 3) 화면 반영
    cl_gui_cfw=>flush( ).
  ENDMETHOD.
ENDCLASS.
CLASS lcl_salv_btn_handler IMPLEMENTATION.
  METHOD on_added_func.
    IF e_salv_function = 'CLOSE'.   " ← 사용자 버튼 이름 비교
      " sender: 이벤트 발신자 (REF TO cl_salv_events_table)
      FIELD-SYMBOLS <m> TYPE ty_popup_map.
      LOOP AT gt_popup_map ASSIGNING <m>.
        IF <m>-evt = sender.
          TRY. <m>-dlg->free( ). CATCH cx_root. ENDTRY.
          DELETE gt_popup_map INDEX sy-tabix.
          cl_gui_cfw=>flush( ).
          EXIT.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
