*&--------------------------------------------------------------------&*
*& PROGRAM ID  : ZCCAI40                                              &*
*& Title       : [CA] I/F Log Detail                                  &*
*& Description :                                                      &*
*----------------------------------------------------------------------*
* MODIFICATION LOG
*----------------------------------------------------------------------*
* Tag  Date.       Author.     Description.
*----------------------------------------------------------------------*
* N    2025.07.31  bsg_dev01    INITIAL RELEASE
*----------------------------------------------------------------------*

REPORT ZCCAI40          .


*----------------------------------------------------------------------*
* INCLUDE
*----------------------------------------------------------------------*
include ZCCAI40T01. "Data 선언부
include ZCCAI40CLS. "Class ALV Grid를 위한 선언부
include ZCCAI40ALV. "Class ALV Form Sub-routines
*include ZCFI004F01. "Form Sub-routines
include ZCCAI40PBO. "PBO Modules
include ZCCAI40PAI. "PAI Modules


"==================== Selection Screen ====================
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-t01.
  SELECT-OPTIONS: s_ifmod FOR zccat0020-ifmodule,
                  s_ifid  FOR zccat0020-ifid,
                  s_TRC_ID FOR zcfbt2020-send_if_trc_id ,
                  s_tosys FOR zccat0020-to_sys,
                  s_erdat FOR zccat0020-erdat ,
                  s_ernam FOR zccat0020-ernam  .
  PARAMETERS: p_max TYPE i DEFAULT 200.
SELECTION-SCREEN END OF BLOCK b1.



INITIALIZATION.




"==================== Start ====================

START-OF-SELECTION.
  PERFORM select_data.
  CALL SCREEN 0100.



"==================== Select Data ====================
FORM select_data.
  SELECT a~ifid, a~ifmodule, a~to_sys, a~rfc_name,
         b~if_trc_id, b~e_status, b~e_message,
         b~import_log, b~export_log, b~erdat, b~erzet, b~ernam
    FROM zccat0020 AS a
    INNER JOIN zcat0021 AS b ON a~ifid = b~ifid
    INTO TABLE @gt_join     UP TO @p_max ROWS
    WHERE a~ifmodule IN @s_ifmod
      AND a~ifid   IN @s_ifid
      AND b~if_trc_id IN @s_TRC_ID
      AND a~to_sys   IN @s_tosys
      AND b~erdat    IN @s_erdat
  AND b~ernam    IN @s_ernam .

  SELECT *
    INTO  TABLE @DATA(gt_FUPARAREF)
    FROM fupararef
    FOR ALL ENTRIES IN @gt_join
   WHERE funcname  = @gt_join-rfc_name  .



  CLEAR gt_head.
  LOOP AT gt_join ASSIGNING FIELD-SYMBOL(<row>).

    READ TABLE gt_FUPARAREF INTO DATA(ls_param)  WITH  KEY funcname = <row>-rfc_name
                                                         paramtype = 'I'
                                                         pposition =  1 .
    IF sy-subrc = 0 .    " 예: 하단 ALV에서 선택한 파라미터 메타
      " ls_param-parameter  : 파라미터명 (예: IS_HEADER / IT_DATA / ET_RETURN / ...)
      " ls_param-structure  : FUPARAREF-STRUCTURE 원문
      " ls_param-paramtype  : 'I' / 'E' / 'C' / 'T'
      PERFORM build_root_from_meta USING  ls_param-parameter
                                          ls_param-structure
                                          ls_param-paramtype
                                   CHANGING lo_root lo_field.

      IF lo_root IS BOUND AND lo_field IS BOUND.
        " 이후는 동일: 인스턴스 생성 → /UI2/CL_JSON 역직렬화 → 값 추출/표시
        DATA lr_root TYPE REF TO data.
        FIELD-SYMBOLS <root> TYPE any.
        CREATE DATA lr_root TYPE HANDLE lo_root.
        ASSIGN lr_root->* TO <root>.

        TRY.
            /ui2/cl_json=>deserialize( EXPORTING json = <row>-import_log CHANGING data = <root> ).
          CATCH cx_root.
        ENDTRY.
      ENDIF.
      " 3) 값 꺼내기 (타입드 FS로 바로 받기)
      FIELD-SYMBOLS <val> TYPE any.
      ASSIGN COMPONENT ls_param-parameter OF STRUCTURE <root> TO <val>. " JSON 키 = 파라미터명(대문자)
*      IF sy-subrc = 0.
**    DATA(ls_root) = VALUE ty_json_root( ).
*    TRY.
*        /ui2/cl_json=>deserialize(
*          EXPORTING json = <row>-import_log
*          CHANGING  data = ls_root ).
*      CATCH cx_root.
*        CLEAR ls_root.
*    ENDTRY.
    ENDIF.
    APPEND VALUE ty_head_disp(
      if_trc_id   = <row>-if_trc_id
      ifid        = <row>-ifid
      rfc_name    = <row>-rfc_name
*          ifdate      = <val>-is_header-ifdate
*          iftime      = <val>-is_header-iftime
*          corp_biz_no = <val>-is_header-corp_biz_no
      e_status    = <row>-e_status
      e_message   = <row>-e_message
      erdat       = <row>-erdat
      erzet       = <row>-erzet
      ernam       = <row>-ernam ) TO gt_head.
*        endif.

  ENDLOOP.
ENDFORM.

"==================== Build Top ALV ====================
FORM build_head_alv.

  DATA :   "lo_col     TYPE REF TO cl_salv_column_table ,
    lo_col     TYPE REF TO cl_salv_column,
    lo_columns TYPE REF TO cl_salv_columns_table.

  cl_salv_table=>factory(
    EXPORTING
      r_container  = go_area_top
    IMPORTING
      r_salv_table = go_alv_top
    CHANGING
      t_table      = gt_head ).

  go_alv_top->get_functions( )->set_all( ).

  lo_columns = go_alv_top->get_columns( ).
  lo_columns->set_optimize( ). " 컬럼폭 자동 조정

  " 3) 개별 컬럼 설정 (필드카탈로그 대체)
  lo_col = lo_columns->get_column( 'IFID' ).   " 필드명 대문자
  lo_col->set_short_text(  'I/F ID' ).
  lo_col->set_medium_text( 'I/F ID' ).
  lo_col->set_long_text(   'I/F ID' ).
  lo_col->set_output_length( 10 ).             " 출력 폭
  lo_col->set_visible( abap_true ).           " 표시/비표시
  lo_col->set_technical( abap_false ).        " 기술필드 여부(숨김 시 TRUE 도 자주 사용)
  lo_col->set_alignment( if_salv_c_alignment=>centered ). " 좌/중/우


  lo_col = lo_columns->get_column( 'E_STATUS' ).   " 필드명 대문자
  lo_col->set_short_text(  'MSG Ty' ).
  lo_col->set_medium_text( 'MSG Type' ).
  lo_col->set_long_text(   'MSG Type' ).
  lo_col->set_output_length( 1 ).             " 출력 폭
  lo_col->set_visible( abap_true ).           " 표시/비표시
  lo_col->set_technical( abap_false ).        " 기술필드 여부(숨김 시 TRUE 도 자주 사용)
  lo_col->set_alignment( if_salv_c_alignment=>centered ). " 좌/중/우


  DATA(lo_evt) = go_alv_top->get_event( ).
  SET HANDLER lcl_events=>on_top_dbl FOR lo_evt.

  go_alv_top->display( ).
ENDFORM.

"==================== Build/Refresh Bottom ALV ====================
FORM refresh_param_alv USING iv_trc_id TYPE zcat0021-if_trc_id.

  CLEAR: gt_param, gv_imp_log, gv_exp_log.

  " 선택된 Trace 찾기
  READ TABLE gt_join ASSIGNING FIELD-SYMBOL(<sel>) WITH KEY if_trc_id = iv_trc_id.
  IF sy-subrc <> 0.
    RETURN.
  ENDIF.

  " 현재 로그 전역 보관 (더블클릭 시 사용)
  gv_imp_log = <sel>-import_log.
  gv_exp_log = <sel>-export_log.

  " 함수 인터페이스
  SELECT funcname, paramtype, parameter, structure, optional, reference, table_of, line_of
    FROM fupararef
    WHERE funcname = @<sel>-rfc_name
  INTO TABLE @DATA(lt_ref).

  LOOP AT lt_ref ASSIGNING FIELD-SYMBOL(<p>).
    DATA(lv_prev_i) = VALUE string( ).
    DATA(lv_prev_e) = VALUE string( ).
    " 간단 미리보기(앞 200자)
    PERFORM get_value_preview USING gv_imp_log <p>-parameter CHANGING lv_prev_i.
    PERFORM get_value_preview USING gv_exp_log <p>-parameter CHANGING lv_prev_e.

    " 너무 길면 자르기
    IF strlen( lv_prev_i ) > 200. lv_prev_i = lv_prev_i(200) && ' ...'. ENDIF.
    IF strlen( lv_prev_e ) > 200. lv_prev_e = lv_prev_e(200) && ' ...'. ENDIF.

    APPEND VALUE ty_param_disp(
      funcname   = <p>-funcname
      paramtype  = <p>-paramtype
      parameter  = <p>-parameter
      structure  = <p>-structure
      optional   = <p>-optional
*      reference  = <p>-reference
*      table_of   = <p>-table_of
*      line_of    = <p>-line_of
      preview_i  = lv_prev_i
      preview_e  = lv_prev_e ) TO gt_param.
  ENDLOOP.


  DATA : lo_col2  TYPE REF TO cl_salv_column,
         lo_cols2 TYPE REF TO cl_salv_columns_table.

  " ALV2 생성/갱신 + 더블클릭 이벤트 연결
  IF go_alv_bot IS INITIAL.
    cl_salv_table=>factory(
      EXPORTING
        r_container  = go_area_bot
      IMPORTING
        r_salv_table = go_alv_bot
      CHANGING
        t_table      = gt_param ).

    go_alv_bot->get_functions( )->set_all( ).
    lo_cols2 = go_alv_bot->get_columns( ).
    lo_cols2->set_optimize( ). " 컬럼폭 자동 조정


    " 컬럼 라벨
    lo_cols2 = go_alv_bot->get_columns( ).
    lo_cols2->get_column( 'PARAMTYPE' )->set_long_text( 'I/E/C/T' ).
    lo_cols2->get_column( 'STRUCTURE' )->set_long_text( 'Ref.Type' ).
    lo_cols2->get_column( 'PREVIEW_I' )->set_long_text( 'Import Log' ).
    lo_cols2->get_column( 'PREVIEW_I' )->set_output_length( 20 ).
    lo_cols2->get_column( 'PREVIEW_E' )->set_long_text( 'Export Log' ).
    lo_cols2->get_column( 'PREVIEW_E' )->set_output_length( 20 ).

    " 더블클릭 이벤트: PREVIEW_I/ PREVIEW_E 셀에서 팝업 오픈
    DATA(lo_evt2) = go_alv_bot->get_event( ).
    SET HANDLER lcl_events=>on_bot_dbl FOR lo_evt2.

    go_alv_bot->display( ).
  ELSE.
    go_alv_bot->refresh( ).
  ENDIF.
ENDFORM.



"==================== JSON Preview helper ====================
FORM get_value_preview  USING iv_json    TYPE string
                                iv_param   TYPE rs38l_par_
                       CHANGING cv_preview TYPE string.

  DATA: lv_json2  TYPE string,
        lv_param2 TYPE string,
        lv_idx    TYPE i,
        lv_colon  TYPE i,
        lv_start  TYPE i,
        lv_len    TYPE i,
        lv_total  TYPE i,
        lv_rest   TYPE string.

  CLEAR cv_preview.

*  " 1) 대문자/공백 제거(키/본문 동일 처리)
  lv_json2  = iv_json.
*  TRANSLATE lv_json2 TO UPPER CASE.
*  REPLACE ALL OCCURRENCES OF space IN lv_json2 WITH ''.
*
  lv_param2 = iv_param.
*  TRANSLATE lv_param2 TO UPPER CASE.
*  REPLACE ALL OCCURRENCES OF space IN lv_param2 WITH ''.
*  CONCATENATE '"' lv_param2 '"' INTO lv_param2.  " → "PARAM"


  " 1) 대문자화
  TRANSLATE lv_json2  TO UPPER CASE.
  TRANSLATE lv_param2 TO UPPER CASE.

  " 2) 공백류 제거 (택1)
  " (a) 간단: 리터럴 스페이스만
  " REPLACE ALL OCCURRENCES OF ' ' IN lv_json2  WITH ''.
  " REPLACE ALL OCCURRENCES OF ' ' IN lv_param2 WITH ''.

  " (b) 권장: 공백류(스페이스/탭/개행) 전부
  REPLACE ALL OCCURRENCES OF REGEX '[[:space:]]+' IN lv_json2  WITH ''.
  REPLACE ALL OCCURRENCES OF REGEX '[[:space:]]+' IN lv_param2 WITH ''.


  " 2) 키 위치 찾기
  FIND lv_param2 IN lv_json2 MATCH OFFSET lv_idx.
  IF sy-subrc <> 0.
    RETURN.
  ENDIF.

  " 3) 콜론 위치 찾기 (키 바로 뒤)
  lv_rest = lv_json2+lv_idx.
  FIND ':' IN lv_rest MATCH OFFSET lv_colon.
  IF sy-subrc <> 0.
    RETURN.
  ENDIF.

  " 4) 시작 오프셋 계산 (문자 바로 뒤)
  lv_start = lv_idx + lv_colon + 1.

  " 5) 범위 체크 + 길이 결정 (최대 200)
  lv_total = strlen( lv_json2 ).
  IF lv_start >= lv_total.
    RETURN.  " 시작점이 문자열 끝/밖이면 미리보기 없음
  ENDIF.

  lv_len = lv_total - lv_start.  " 남은 길이
  IF lv_len > 200.
    lv_len = 200.
  ENDIF.

  " 6) 안전한 슬라이스
  cv_preview = lv_json2+lv_start(lv_len).

ENDFORM.
*&---------------------------------------------------------------------*
*& Form show_param_popup
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> LS_PARAM_PARAMETER
*&      --> LV_LOG
*&---------------------------------------------------------------------*
FORM show_param_popup USING iv_param    TYPE fupararef-parameter
                            iv_struct   TYPE fupararef-structure
                            iv_ptype    TYPE fupararef-paramtype
                            iv_log      TYPE string.


  "=== 팝업 기본 셋업 ===
  DATA: lv_param_uc TYPE rs38l_par_,
        lv_caption  TYPE c,
        lo_dlg      TYPE REF TO cl_gui_dialogbox_container,
        lo_salv     TYPE REF TO cl_salv_table.

  DATA : lo_col_p     TYPE REF TO cl_salv_column,
         lo_columns_p TYPE REF TO cl_salv_columns_table.

  lv_param_uc = iv_param.
  TRANSLATE lv_param_uc TO UPPER CASE.
  CONCATENATE 'Param:' lv_param_uc INTO lv_caption SEPARATED BY space.

  CREATE OBJECT lo_dlg
    EXPORTING
      width   = 1000
      height  = 400
      top     = 30
      left    = 30
      caption = lv_caption.

  " (이미 구현하신 닫기 핸들러/매핑이 있다면 유지)
  SET HANDLER lcl_dlg_handler=>on_close FOR lo_dlg.
  APPEND lo_dlg TO gt_dlg.

  "=== 1) FUPARAREF-STRUCTURE 기반으로 동적 루트 생성 ===
  DATA: lo_root  TYPE REF TO cl_abap_structdescr,
        lo_field TYPE REF TO cl_abap_datadescr. "★★ 여기

* show_param_popup 시작부/루트 만들기 직전 어딘가에 임시 로그
  PERFORM build_dynamic_root USING lv_param_uc iv_struct iv_ptype
                             CHANGING lo_root lo_field.

  IF lo_root IS BOUND AND lo_field IS BOUND.
    " 루트 데이터 생성 & 역직렬화
    DATA lr_root TYPE REF TO data.
    FIELD-SYMBOLS <root> TYPE any.
    CREATE DATA lr_root TYPE HANDLE lo_root.
    ASSIGN lr_root->* TO <root>.

    TRY.
        CALL METHOD /ui2/cl_json=>deserialize
          EXPORTING
            json = iv_log
          CHANGING
            data = <root>.
      CATCH cx_root.
    ENDTRY.

    " 파라미터 값 추출
    FIELD-SYMBOLS <val> TYPE any.
    ASSIGN COMPONENT lv_param_uc OF STRUCTURE <root> TO <val>.
    IF sy-subrc = 0.

      " 값의 종류에 따라 표시
      DATA lo_desc TYPE REF TO cl_abap_typedescr.
      lo_desc = cl_abap_typedescr=>describe_by_data( <val> ).
      " (a) 테이블인 경우: 그대로 ALV
      IF lo_desc IS INSTANCE OF cl_abap_tabledescr.          ">>> FIX: 먼저 타입 체크
        FIELD-SYMBOLS <itab> TYPE ANY TABLE.
        ASSIGN <val> TO <itab>.

        " 1) SALV 객체 먼저 생성 (lo_salv 확보)
        cl_salv_table=>factory(
          EXPORTING
            r_container  = lo_dlg
          IMPORTING
            r_salv_table = lo_salv
          CHANGING
            t_table      = <itab> ).

        PERFORM attach_close_button USING lo_salv lo_dlg.
        lo_salv->get_functions( )->set_all( ).

        "=== 여기 삽입 (컬럼숨김 처리)
        " 내부테이블 필드가 있으면 ALV에서 숨기기
        PERFORM hide_tabletype_columns USING lo_salv <itab>.

        " 2) DDIC 구조명 결정 (라인타입이 DDIC 구조/테이블타입일 때만)
        DATA(lv_structname) = VALUE tabname( ).
        DATA(lo_tab)  = CAST cl_abap_tabledescr( lo_desc ).
        DATA(lo_line) = lo_tab->get_table_line_type( ).

        IF lo_line IS BOUND AND lo_line IS INSTANCE OF cl_abap_structdescr.
          DATA(lo_str) = CAST cl_abap_structdescr( lo_line ).
          DATA lv_rel TYPE string.

          " 구버전 호환: 상대명만 사용
          lv_rel = lo_str->get_relative_name( ).      " 'ZMY_STRUC' 또는 '\TYPE=ZMY_STRUC' 등

          IF lv_rel CS '\TYPE='.
            DATA(lv_dummy) = VALUE string( ).
            SPLIT lv_rel AT '\TYPE=' INTO lv_dummy lv_rel.
          ENDIF.

          " Z*/Y* 인 경우만 DDIC 후보로 인정
          IF lv_rel CP 'Z*' OR lv_rel CP 'Y*'.
            TRANSLATE lv_rel TO UPPER CASE.
            lv_structname = lv_rel.
          ENDIF.
        ENDIF.

        " 3) DDIC 라벨/길이/정렬 적용 (SALV가 이미 생성된 뒤 호출!)
        IF lv_structname IS NOT INITIAL AND lo_salv IS BOUND.   ">>> FIX: NULL 가드
          PERFORM apply_ddic_texts_from_ddic USING lo_salv lv_structname.
        ENDIF.

        " 4) 컬럼 자동폭 + 표시
*  DATA lo_columns_p TYPE REF TO cl_salv_columns_table.
        lo_columns_p = lo_salv->get_columns( ).

*  DELETE LO_COLUMNS_P->T_COLUMNS WHERE COLUMNNAME = 'ITEMLIST' .
        lo_columns_p->set_optimize( ).
        lo_salv->display( ).
        RETURN.
      ENDIF.

      " (b) 구조인 경우: KV 테이블로 노출
      IF lo_desc IS INSTANCE OF cl_abap_structdescr.
        TYPES: BEGIN OF ty_kv,
                 name  TYPE string,
                 value TYPE string,
               END OF ty_kv.
        TYPES ty_kv_tab TYPE STANDARD TABLE OF ty_kv WITH EMPTY KEY.

        DATA lt_kv TYPE ty_kv_tab.
        CLEAR lt_kv.
        PERFORM any_struct_to_kv USING <val> CHANGING lt_kv.

        cl_salv_table=>factory(
          EXPORTING
            r_container  = lo_dlg
          IMPORTING
            r_salv_table = lo_salv
          CHANGING
            t_table      = lt_kv ).
        PERFORM attach_close_button USING lo_salv lo_dlg.
        lo_salv->get_functions( )->set_all( ).
        lo_columns_p = lo_salv->get_columns( ).
        lo_columns_p->set_optimize( ). " 컬럼폭 자동 조정
        lo_salv->display( ).
        RETURN.
      ENDIF.

      " (c) 단일값: 1줄로 표시
      TYPES: BEGIN OF ty_line, text TYPE string, END OF ty_line.
      TYPES ty_line_tab TYPE STANDARD TABLE OF ty_line WITH EMPTY KEY.
      DATA lt_lines TYPE ty_line_tab.
      DATA ls_line  TYPE ty_line.
      ls_line-text = |{ <val> }|.
      APPEND ls_line TO lt_lines.

      cl_salv_table=>factory(
        EXPORTING
          r_container  = lo_dlg
        IMPORTING
          r_salv_table = lo_salv
        CHANGING
          t_table      = lt_lines ).
      PERFORM attach_close_button USING lo_salv lo_dlg.
      lo_salv->get_functions( )->set_all( ).
      lo_columns_p = lo_salv->get_columns( ).
      lo_columns_p->set_optimize( ). " 컬럼폭 자동 조정
      lo_salv->display( ).
      RETURN.
    ENDIF.
  ENDIF.

  "=== 2) 실패 시: JSON 스니펫 fallback ===
  DATA lv_snip TYPE string.
  CLEAR lv_snip.
  PERFORM get_value_preview USING iv_log lv_param_uc CHANGING lv_snip.
  IF strlen( lv_snip ) > 1000.
    lv_snip = lv_snip(1000).
    CONCATENATE lv_snip ' ...' INTO lv_snip.
  ENDIF.

  TYPES: BEGIN OF ty_line2, text TYPE string, END OF ty_line2.
  TYPES ty_line2_tab TYPE STANDARD TABLE OF ty_line2 WITH EMPTY KEY.
  DATA lt_lines2 TYPE ty_line2_tab.
  DATA ls_line2  TYPE ty_line2.
  ls_line2-text = lv_snip.
  APPEND ls_line2 TO lt_lines2.



  cl_salv_table=>factory(
    EXPORTING
      r_container  = lo_dlg
    IMPORTING
      r_salv_table = lo_salv
    CHANGING
      t_table      = lt_lines2 ).
  PERFORM attach_close_button USING lo_salv lo_dlg.

  lo_salv->get_functions( )->set_all( ).

  lo_columns_p = lo_salv->get_columns( ).
  lo_columns_p->set_optimize( ). " 컬럼폭 자동 조정

  lo_salv->display( ).


ENDFORM.
FORM attach_close_button USING io_salv TYPE REF TO cl_salv_table
                               io_dlg  TYPE REF TO cl_gui_dialogbox_container.

  DATA lo_funcs TYPE REF TO cl_salv_functions_list.
  DATA lo_evt   TYPE REF TO cl_salv_events_table.
  DATA ls_map   TYPE ty_popup_map.

  " 1) 사용자 버튼 추가
  lo_funcs = io_salv->get_functions( ).
  lo_funcs->set_all( ).  " 기본 버튼 켜기(원하면 유지)
  lo_funcs->add_function(
    name     = 'CLOSE'
    text     = 'Close'
    icon     = '@0S@'                                " 아이콘은 취향대로
    tooltip  = 'Close this window'
    position = if_salv_c_function_position=>right_of_salv_functions ).

  " 2) 이벤트 핸들러 연결
  lo_evt = io_salv->get_event( ).
  SET HANDLER lcl_salv_btn_handler=>on_added_func FOR lo_evt.

  " 3) 매핑 저장(이벤트 → 컨테이너)
  CLEAR ls_map.
  ls_map-evt = lo_evt.
  ls_map-dlg = io_dlg.
  APPEND ls_map TO gt_popup_map.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form build_dynamic_root
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> LV_PARAM_UC
*&      --> IV_STRUCT
*&      <-- LO_ROOT
*&      <-- LO_FIELD
*&---------------------------------------------------------------------*
FORM build_dynamic_root USING    iv_param_uc TYPE rs38l_par_
                                 iv_struct   TYPE fupararef-structure
                                 iv_ptype    TYPE fupararef-paramtype
                        CHANGING ro_root     TYPE REF TO cl_abap_structdescr
                                 ro_field    TYPE REF TO cl_abap_datadescr.
*                                 ro_field    TYPE REF TO cl_abap_typedescr.

  CLEAR: ro_root, ro_field.
  IF iv_struct IS INITIAL.
    RETURN.
  ENDIF.

  "--- STRUCTURE 이름 정규화
  DATA lv_name TYPE string.
  lv_name = iv_struct.
  TRANSLATE lv_name TO UPPER CASE.
  SHIFT lv_name LEFT  DELETING LEADING space.
  SHIFT lv_name RIGHT DELETING TRAILING space.
  CONDENSE lv_name.

  REPLACE ALL OCCURRENCES OF 'STANDARD TABLE OF ' IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'HASHED TABLE OF '   IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'SORTED TABLE OF '   IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'INDEX TABLE OF '    IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'TABLE OF '          IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'LINE OF '           IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'LIKE LINE OF '      IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'LIKE '              IN lv_name WITH ''.
  REPLACE ALL OCCURRENCES OF 'TYPE '              IN lv_name WITH ''.
  IF lv_name CP '*[]'.
    REPLACE ALL OCCURRENCES OF '[]' IN lv_name WITH ''.
  ENDIF.

  "--- DDIC/글로벌 타입 동적 생성
  DATA lr_any TYPE REF TO data.
  FIELD-SYMBOLS <any> TYPE any.
  TRY.
      CREATE DATA lr_any TYPE (lv_name).
      ASSIGN lr_any->* TO <any>.
      ro_field ?= cl_abap_typedescr=>describe_by_data( <any> ). "datadescr로 캐스팅
    CATCH cx_sy_create_data_error.
      RETURN.
  ENDTRY.

  "--- TABLES 파라미터면 테이블 타입 보장
  IF iv_ptype = 'T'.
    IF NOT ro_field IS INSTANCE OF cl_abap_tabledescr.
      DATA(lo_tab) = cl_abap_tabledescr=>create( p_line_type = ro_field ). "OK: datadescr
      ro_field = lo_tab. "상향 캐스트(테이블 → datadescr)
    ENDIF.
  ENDIF.

  "--- { <PARAM> : <TYPE> } 루트 구조 생성
  DATA lt_comp TYPE abap_component_tab.
  DATA ls_comp TYPE abap_componentdescr.
  CLEAR lt_comp.

  ls_comp-name = iv_param_uc.

  " 릴리스마다 abap_componentdescr-type의 정적 타입이 다를 수 있어 안전 캐스트
  " (보통은 REF TO cl_abap_datadescr라서 바로 대입 가능)
  ls_comp-type ?= ro_field.

  APPEND ls_comp TO lt_comp.

  TRY.
      ro_root = cl_abap_structdescr=>create( lt_comp ).
    CATCH cx_sy_struct_creation.
      CLEAR ro_root.
      CLEAR ro_field.
      RETURN.
  ENDTRY.


ENDFORM.
*&---------------------------------------------------------------------*
*& Form any_struct_to_kv
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> <VAL>
*&      <-- LT_KV
*&---------------------------------------------------------------------*
FORM any_struct_to_kv USING    is_any TYPE any
                      CHANGING ct_kv  TYPE STANDARD TABLE.

  FIELD-SYMBOLS: <comp> TYPE any,
                 <kv>   TYPE any.

  DATA lo_s TYPE REF TO cl_abap_structdescr.
  lo_s ?= cl_abap_typedescr=>describe_by_data( is_any ).
  IF lo_s IS INITIAL.
    RETURN.
  ENDIF.

  LOOP AT lo_s->components INTO DATA(ls_c).
    ASSIGN COMPONENT ls_c-name OF STRUCTURE is_any TO <comp>.
    IF sy-subrc = 0.
      APPEND INITIAL LINE TO ct_kv ASSIGNING <kv>.
      ASSIGN COMPONENT 'NAME'  OF STRUCTURE <kv> TO FIELD-SYMBOL(<n>).
      ASSIGN COMPONENT 'VALUE' OF STRUCTURE <kv> TO FIELD-SYMBOL(<v>).
      IF sy-subrc = 0.
        <n> = ls_c-name.
        <v> = |{ <comp> }|.
      ENDIF.
    ENDIF.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form normalize_struct_name
*&---------------------------------------------------------------------*
FORM normalize_struct_name USING    iv_raw TYPE rs38l_typ
                           CHANGING cv_ddic TYPE string.
  DATA lv TYPE string.
  lv = iv_raw.
  TRANSLATE lv TO UPPER CASE.
  SHIFT lv LEFT  DELETING LEADING space.
  SHIFT lv RIGHT DELETING TRAILING space.
  CONDENSE lv.

  REPLACE ALL OCCURRENCES OF 'STANDARD TABLE OF ' IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'HASHED TABLE OF '   IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'SORTED TABLE OF '   IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'INDEX TABLE OF '    IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'TABLE OF '          IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'LINE OF '           IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'LIKE LINE OF '      IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'LIKE '              IN lv WITH ''.
  REPLACE ALL OCCURRENCES OF 'TYPE '              IN lv WITH ''.
  IF lv CP '*[]'.
    REPLACE ALL OCCURRENCES OF '[]' IN lv WITH ''.
  ENDIF.

  cv_ddic = lv.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form build_root_from_meta
*&---------------------------------------------------------------------*
FORM build_root_from_meta USING    iv_parameter TYPE fupararef-parameter
                                   iv_struct    TYPE fupararef-structure
                                   iv_ptype     TYPE fupararef-paramtype  " 'I/E/C/T'
                          CHANGING ro_root      TYPE REF TO cl_abap_structdescr
                                   ro_field     TYPE REF TO cl_abap_datadescr.

  DATA: lv_field TYPE string,
        lv_ddic  TYPE string.

  CLEAR: ro_root, ro_field.

  " 1) 필드명(JSON 키) 정리
  lv_field = iv_parameter.
  TRANSLATE lv_field TO UPPER CASE.

  " 2) DDIC명 정리(STRUCTURE 원문 → DDIC 타입명)
  PERFORM normalize_struct_name USING iv_struct CHANGING lv_ddic.

  " 2-1) STRUCTURE가 비어 있거나 못쓸 때, 최소한의 fallback(원하면 커스터마이즈)
  IF lv_ddic IS INITIAL.
    CASE lv_field.
      WHEN 'IS_HEADER'.
        lv_ddic = 'ZCFBS_IF_HEADER'.
      WHEN 'ET_RETURN'.
        lv_ddic = 'ZCFBS_IF_RETURN'.
      WHEN 'IT_DATA'.
        lv_ddic = 'ZCFBS1010'.
        " WHEN OTHERS.  여기에 자주 쓰는 매핑 더 추가 가능
    ENDCASE.
  ENDIF.
  IF lv_ddic IS INITIAL.
    RETURN. " 그래도 못 찾으면 호출부에서 스니펫 fallback
  ENDIF.

  " 3) DDIC/글로벌 타입 → 데이터디스크립터
  DATA lr_any TYPE REF TO data.
  FIELD-SYMBOLS <any> TYPE any.
  TRY.
      CREATE DATA lr_any TYPE (lv_ddic).
      ASSIGN lr_any->* TO <any>.
      ro_field ?= cl_abap_typedescr=>describe_by_data( <any> ).
    CATCH cx_sy_create_data_error.
      RETURN.
  ENDTRY.

  " 4) TABLES 파라미터면 테이블타입으로 승격
  IF iv_ptype = 'T' AND NOT ro_field IS INSTANCE OF cl_abap_tabledescr.
    DATA(lo_tab) = cl_abap_tabledescr=>create( p_line_type = ro_field ).
    ro_field = lo_tab.  " 상향 캐스트 (테이블 → datadescr)
  ENDIF.

  " 5) { <PARAM> : <TYPE> } 루트 생성
  DATA lt_comp TYPE abap_component_tab.
  DATA ls_comp TYPE abap_componentdescr.
  CLEAR lt_comp.
  ls_comp-name = lv_field.
  ls_comp-type ?= ro_field.
  APPEND ls_comp TO lt_comp.

  TRY.
      ro_root = cl_abap_structdescr=>create( lt_comp ).
    CATCH cx_sy_struct_creation.
      CLEAR ro_root.
      CLEAR ro_field.
      RETURN.
  ENDTRY.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form refresh_current_param_alv
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM refresh_current_param_alv .
  DATA: lt_rows  TYPE salv_t_row,
        lv_index TYPE salv_de_row,
        ls_head  TYPE ty_head_disp.

  " 상단 선택행 확인
  IF go_alv_top IS BOUND.
    lt_rows = go_alv_top->get_selections( )->get_selected_rows( ).
  ENDIF.

  IF lines( lt_rows ) > 0.
    lv_index = lt_rows[ 1 ].
    READ TABLE gt_head INDEX lv_index INTO ls_head.
  ELSE.
    READ TABLE gt_head INDEX 1 INTO ls_head.
  ENDIF.

  IF sy-subrc = 0.
    " 선택/첫 행 기준 하단 재생성/리프레시
    PERFORM refresh_param_alv USING ls_head-if_trc_id.
  ELSE.
    " 데이터가 없으면 하단 비우고 리프레시
    CLEAR gt_param.
    IF go_alv_bot IS BOUND.
      go_alv_bot->refresh( ).
    ENDIF.
  ENDIF.

  " 화면 반영
  cl_gui_cfw=>flush( ).

ENDFORM.
*&---------------------------------------------------------------------*
*& Form apply_ddic_texts_from_ddic
*&---------------------------------------------------------------------*
FORM apply_ddic_texts_from_ddic USING    io_salv       TYPE REF TO cl_salv_table
                                         iv_structname TYPE tabname.
*
  DATA: lt_dfies TYPE ddfields,
        ls_dfies TYPE dfies.

  CHECK io_salv       IS BOUND.               " <<< 중요
  CHECK iv_structname IS NOT INITIAL.

  " DDIC 필드 메타(텍스트 포함) 조회
  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      tabname        = iv_structname
      langu          = sy-langu
      all_types      = abap_true
    TABLES
      dfies_tab      = lt_dfies
    EXCEPTIONS
      not_found      = 1
      internal_error = 2
      OTHERS         = 3.
  IF sy-subrc <> 0 OR lt_dfies IS INITIAL.
    RETURN.
  ENDIF.

  DATA(lo_cols) = io_salv->get_columns( ).
  DATA :  lv_colname(30) .
  LOOP AT lt_dfies INTO ls_dfies.
    TRY.
*      DATA(lv_colname) = CONV salv_de_columnname( ls_dfies-fieldname ).
*      DATA(lo_col)     = lo_cols->get_column( lv_colname ).
*        lo_col = lo_cols->get_column( CONV salv_de_columnname( ls_dfies-fieldname ) ).

        lv_colname = ls_dfies-fieldname.        "필드명 대입(대소문자 상관X)
        DATA(lo_col) = lo_cols->get_column( lv_colname ).

        " 텍스트
        IF ls_dfies-scrtext_s IS INITIAL AND ls_dfies-scrtext_m IS INITIAL AND ls_dfies-scrtext_l IS INITIAL  .
          IF ls_dfies-fieldtext IS NOT INITIAL.

            ls_dfies-scrtext_s = ls_dfies-fieldtext .
            ls_dfies-scrtext_M = ls_dfies-fieldtext .
            ls_dfies-scrtext_L = ls_dfies-fieldtext .

          ENDIF.

        ENDIF.


        IF ls_dfies-scrtext_s IS NOT INITIAL.
          lo_col->set_short_text(  ls_dfies-scrtext_s ).
        ENDIF.
        IF ls_dfies-scrtext_m IS NOT INITIAL.
          lo_col->set_medium_text( ls_dfies-scrtext_m ).
        ENDIF.
        IF ls_dfies-scrtext_l IS NOT INITIAL.
          lo_col->set_long_text(   ls_dfies-scrtext_l ).
        ENDIF.

        " 폭(DDIC 출력길이)
        IF ls_dfies-outputlen > 0.
          lo_col->set_output_length( ls_dfies-outputlen ).
        ENDIF.

        " 키
*        IF ls_dfies-keyflag = 'X'.
*          lo_col->set_key( abap_true ).
*        ENDIF.

        " 숫자형 우측정렬
        IF ls_dfies-datatype = 'DEC'
        OR ls_dfies-datatype = 'CURR'
        OR ls_dfies-datatype = 'QUAN'
        OR ls_dfies-datatype = 'FLTP'
        OR ls_dfies-datatype = 'INT1'
        OR ls_dfies-datatype = 'INT2'
        OR ls_dfies-datatype = 'INT4'
        OR ls_dfies-datatype = 'INT8'.
          lo_col->set_alignment( if_salv_c_alignment=>right ).
        ENDIF.

      CATCH cx_salv_not_found.
        " ALV에 없는 컬럼이면 무시
    ENDTRY.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form hide_tabletype_columns
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> LO_SALV
*&      --> <ITAB>
*&---------------------------------------------------------------------*
FORM hide_tabletype_columns USING io_salv TYPE REF TO cl_salv_table
                                  it_data TYPE STANDARD TABLE.

  DATA: lo_tab       TYPE REF TO cl_abap_tabledescr,
        lo_line      TYPE REF TO cl_abap_datadescr,
        lo_str       TYPE REF TO cl_abap_structdescr,
        lt_comp      TYPE cl_abap_structdescr=>component_table,
        lo_columns_p TYPE REF TO cl_salv_columns_table,
        lo_col       TYPE REF TO cl_salv_column.

  CHECK io_salv IS BOUND.

  lo_columns_p = io_salv->get_columns( ).
  lo_tab ?= cl_abap_typedescr=>describe_by_data( it_data ).
  lo_line = lo_tab->get_table_line_type( ).

  DATA lv_colname TYPE lvc_fname  .

  TRANSLATE lv_colname TO UPPER CASE.
  IF lo_line IS BOUND AND lo_line IS INSTANCE OF cl_abap_structdescr.
    lo_str = CAST cl_abap_structdescr( lo_line ).
    lt_comp = lo_str->get_components( ).

    LOOP AT lt_comp ASSIGNING FIELD-SYMBOL(<c>).
      IF <c>-type IS INSTANCE OF cl_abap_tabledescr.
        TRY.
            lv_colname = <c>-name.
            TRANSLATE lv_colname TO UPPER CASE.
*            lo_col = lo_columns_p->get_column( lv_colname ).

            TRY.
                lo_col = lo_columns_p->get_column( lv_colname ). " string 그대로 넘김
                lo_col->set_visible( abap_false ).
              CATCH cx_salv_not_found.
            ENDTRY.
            lo_col->set_visible( abap_false ).
          CATCH cx_salv_not_found.
        ENDTRY.
      ENDIF.
    ENDLOOP.
  ENDIF.

ENDFORM.
