*&---------------------------------------------------------------------*
*&  Subroutinenpool           ZCCAA10
*&---------------------------------------------------------------------*
PROGRAM zcaa10   MESSAGE-ID zcca02.

*&---------------------------------------------------------------------*
*&      Form  SET_RANGE_VALUE
*&---------------------------------------------------------------------*
FORM set_range_value
  TABLES
    pr_fname
  USING
    VALUE(p_sign) TYPE ddsign
    VALUE(p_option) TYPE ddoption
    VALUE(p_low)
    VALUE(p_high).
  FIELD-SYMBOLS:
    <lfs_sign>   TYPE ddsign,
    <lfs_option> TYPE ddoption,
    <lfs_low>    TYPE any,
    <lfs_high>   TYPE any.

  ASSIGN COMPONENT:
    'SIGN'   OF STRUCTURE pr_fname TO <lfs_sign>,
    'OPTION' OF STRUCTURE pr_fname TO <lfs_option>,
    'LOW'    OF STRUCTURE pr_fname TO <lfs_low>,
    'HIGH'   OF STRUCTURE pr_fname TO <lfs_high>.

  <lfs_sign> = p_sign.
  <lfs_option> = p_option.
  <lfs_low> = p_low.
  IF p_option EQ zca01_bt AND
     p_high IS NOT INITIAL.
    <lfs_high> = p_high.
  ENDIF.

  APPEND pr_fname.
  CLEAR pr_fname.

ENDFORM.                    " SET_RANGE_VALUE
*---------------------------------------------------------------------*
*&      Form  CHECK_REQUIRED_VALUE
*---------------------------------------------------------------------*
FORM check_required_value
  USING
    VALUE(p_fieldvalue)
    VALUE(p_fieldtext)
  CHANGING
    p_msg.

* 초기값인 경우 오류 처리
  CHECK p_fieldvalue IS INITIAL.

* 오류메세지
  CONCATENATE
    p_msg
    '|<'
    p_fieldtext
    '> 미입력'
    INTO p_msg.

ENDFORM.                    " CHECK_REQUIRED_VALUE
*&---------------------------------------------------------------------*
*&      Form  CONCATENATE_MSG
*&---------------------------------------------------------------------*
FORM concatenate_msg
  USING
    VALUE(p_msg_i)
  CHANGING
    p_msg_o.

  CONCATENATE
    p_msg_o
    '|'
    p_msg_i
    INTO p_msg_o.

ENDFORM.                    " CONCATENATE_MSG
*&---------------------------------------------------------------------*
*&      Form  APPEND_RANGE_VALUES_FOR_CB
*&---------------------------------------------------------------------*
FORM append_range_values_for_cb
  TABLES
    pr_fname
  USING
    VALUE(p_cb_value)
    VALUE(p_value).

  CHECK p_cb_value EQ zca01_x.

  PERFORM set_range_value(ZCCAA10)
    TABLES
      pr_fname
    USING:
      zca01_i zca01_eq p_value space.

ENDFORM.                    " APPEND_RANGE_VALUES_FOR_CB
*&--------------------------------------------------------------------*
*&      Form  WRITE_RUNNING_MSG_HD
*&--------------------------------------------------------------------*
FORM write_running_msg_hd
  USING
    p_lsz.
  DATA:
    l_datum TYPE sy-datum,
    l_uzeit TYPE sy-uzeit,
    l_title TYPE sy-title,
    l_col   TYPE i.

  GET TIME.
  l_datum = sy-datum.
  l_uzeit = sy-uzeit.

  FORMAT RESET.

* 프로그램 제목
  PERFORM get_prog_title
    USING
      sy-cprog
      sy-tcode
    CHANGING
      l_title.

  CONCATENATE
    '***'
    l_title
    '***'
    INTO l_title SEPARATED BY '   '.

* 우측상단 정보 시작컬럼 위치
  l_col = p_lsz - 21.

  WRITE AT:
*   프로그램 제목
   /001(p_lsz) l_title CENTERED,
*   프로그램ID
    001(010)   '프로그램 :',
       (010)   sy-cprog,
* 실행일자
    l_col(010) '실행일자 :',
         (010) l_datum.

* 실행시간
  WRITE AT:
   /l_col(010) '실행시간 :',
         (008) l_uzeit.

  FORMAT COLOR COL_HEADING INTENSIFIED OFF.

  WRITE AT:
   /001(p_lsz) sy-uline,
   /001(001)   sy-vline NO-GAP,
    002(010)   '수행일자' CENTERED,
    012(001)   sy-vline NO-GAP,
    013(008)   '수행시간',
    021(001)   sy-vline NO-GAP,
    022(l_col) '수행 결과 메세지',
    p_lsz(001) sy-vline NO-GAP,
   /001(p_lsz) sy-uline.

  FORMAT RESET.

ENDFORM.                    " WRITE_RUNNING_MSG_HD
*&--------------------------------------------------------------------*
*&      Form  WRITE_RUNNING_MSG_UL
*&--------------------------------------------------------------------*
FORM write_running_msg_ul
  USING
    p_lsz.
  DATA:
    l_uln TYPE i.

* Uline 길이
  l_uln = p_lsz - 2.

  FORMAT RESET.

  WRITE AT:
   /001(001)   sy-vline NO-GAP,
    002(l_uln) sy-uline,
    p_lsz(001) sy-vline NO-GAP.


ENDFORM.                    " WRITE_RUNNING_MSG_UL
*&--------------------------------------------------------------------*
*&      Form  WRITE_RUNNING_MSG
*&--------------------------------------------------------------------*
FORM write_running_msg
  USING
    p_lsz
    p_color
    p_intensified
    p_inverse
    p_msg1
    p_msg2
    p_msg3
    p_msg4.
  DATA:
    l_datum TYPE sy-datum,
    l_uzeit TYPE sy-uzeit,
    l_msg1  TYPE zcemsg255,
    l_msg2  TYPE zcemsg255,
    l_msg3  TYPE zcemsg255,
    l_msg4  TYPE zcemsg255,
    l_rmsg  TYPE zcemsg255,
    l_col   TYPE i,
    l_uln   TYPE i,
    l_ul2   TYPE i.

  GET TIME.
  l_datum = sy-datum.
  l_uzeit = sy-uzeit.

* Uline 길이
  l_uln = p_lsz - 22.

  FORMAT RESET.

* Message
  WRITE:
    p_msg1 TO l_msg1,
    p_msg2 TO l_msg2,
    p_msg3 TO l_msg3,
    p_msg4 TO l_msg4.

  CONDENSE:
    l_msg1,
    l_msg2,
    l_msg3,
    l_msg4.

  CONCATENATE
    l_msg1
    l_msg2
    l_msg3
    l_msg4
    INTO l_rmsg SEPARATED BY space.

* Color
  CASE p_color.
    WHEN '0'.
      FORMAT COLOR COL_BACKGROUND.
    WHEN '1'.
      FORMAT COLOR COL_HEADING.
    WHEN '2'.
      FORMAT COLOR COL_NORMAL.
    WHEN '3'.
      FORMAT COLOR COL_TOTAL.
    WHEN '4'.
      FORMAT COLOR COL_KEY.
    WHEN '5'.
      FORMAT COLOR COL_POSITIVE.
    WHEN '6'.
      FORMAT COLOR COL_NEGATIVE.
    WHEN '7'.
      FORMAT COLOR COL_GROUP  .
  ENDCASE.

* Intensive
  CASE p_intensified.
    WHEN 'ON'.
      FORMAT INTENSIFIED ON.
      p_intensified = 'OFF'.
    WHEN 'OFF'.
      FORMAT INTENSIFIED OFF.
      p_intensified = 'ON'.
  ENDCASE.

* Inverse
  CASE p_inverse.
    WHEN 'ON'.
      FORMAT INVERSE ON.
    WHEN 'OFF'.
      FORMAT INVERSE OFF.
  ENDCASE.

* 우측상단 정보 시작컬럼 위치
  l_col = p_lsz - 20.

  WRITE AT:
   /001(001)   sy-vline NO-GAP,
    002(010)   l_datum COLOR COL_NORMAL,
    012(001)   sy-vline NO-GAP,
    013(008)   l_uzeit COLOR COL_NORMAL,
    021(001)   sy-vline NO-GAP,
    022(l_uln) l_rmsg,
    p_lsz(001) sy-vline NO-GAP.

  FORMAT RESET.

ENDFORM.                    " WRITE_RUNNING_MSG
*---------------------------------------------------------------------*
*       FORM APPEND_BDC_DATA
*---------------------------------------------------------------------*
FORM append_bdc_data
  TABLES
    pt_bdcdata TYPE tab_bdcdata
  USING
    VALUE(p_dynbegin) TYPE bdcdata-dynbegin
    VALUE(p_name)
    VALUE(p_value).

  IF p_dynbegin = 'X'.
    pt_bdcdata-program  = p_name.
    pt_bdcdata-dynpro   = p_value.
    pt_bdcdata-dynbegin = p_dynbegin.

    APPEND pt_bdcdata.
    CLEAR pt_bdcdata.
  ELSE.
    pt_bdcdata-fnam = p_name.
    pt_bdcdata-fval = p_value.

    APPEND pt_bdcdata.
    CLEAR pt_bdcdata.
  ENDIF.

ENDFORM.                    " APPEND_BDC_DATA
*&---------------------------------------------------------------------*
*&      Form  CALL_TRANSACTION_FOR_BDC
*&---------------------------------------------------------------------*
FORM call_transaction_for_bdc
  TABLES
    pt_bdcdata
    pt_bdcmsg
  USING
    VALUE(p_bdcmode) TYPE bdcmode
    VALUE(p_tcode) TYPE sy-tcode.
  DATA:
    ls_options TYPE ctu_params.

* OPTION
  ls_options-dismode = p_bdcmode.
  ls_options-updmode = 'S'.
  ls_options-defsize = 'X'.

  CALL TRANSACTION p_tcode
    USING pt_bdcdata
    OPTIONS FROM ls_options
    MESSAGES INTO pt_bdcmsg.

ENDFORM.                    " CALL_TRANSACTION_FOR_BDC
*&---------------------------------------------------------------------*
*&      Form  CALL_TRANSACTION_FOR_BDC_X
*&---------------------------------------------------------------------*
FORM call_transaction_for_bdc_x
  TABLES
    pt_bdcdata
    pt_bdcmsg
  USING
    VALUE(p_bdcmode) TYPE bdcmode
    VALUE(p_tcode) TYPE sy-tcode.
  DATA:
    ls_options TYPE ctu_params.

* OPTION
  ls_options-dismode = p_bdcmode.
  ls_options-updmode = 'S'.
  ls_options-defsize = 'X'.
  ls_options-racommit = 'X'.

  CALL TRANSACTION p_tcode
    USING pt_bdcdata
    OPTIONS FROM ls_options
    MESSAGES INTO pt_bdcmsg.

ENDFORM.                    " CALL_TRANSACTION_FOR_BDC_X
*&---------------------------------------------------------------------*
*&      Form  APPEND_EXECUTION_MSG1
*&---------------------------------------------------------------------*
FORM append_execution_msg1
  TABLES
    pt_msg TYPE zcca_t_msg1
  USING
    VALUE(p_msgty) TYPE msgty
    VALUE(p_subjt)
    VALUE(p_msg01)
    VALUE(p_msg02)
    VALUE(p_msg03)
    VALUE(p_msg04)
    VALUE(p_msg05)
    VALUE(p_msg06)
    VALUE(p_msg07)
    VALUE(p_msg08)
    VALUE(p_msg09)
    VALUE(p_msg10).
  DATA:
    ls_msg  TYPE zcca_s_msg1,
    l_msg01 TYPE zcemsg255,
    l_msg02 TYPE zcemsg255,
    l_msg03 TYPE zcemsg255,
    l_msg04 TYPE zcemsg255,
    l_msg05 TYPE zcemsg255,
    l_msg06 TYPE zcemsg255,
    l_msg07 TYPE zcemsg255,
    l_msg08 TYPE zcemsg255,
    l_msg09 TYPE zcemsg255,
    l_msg10 TYPE zcemsg255.

* 실행유형=>아이콘
  ls_msg-msgty = p_msgty.

  CASE ls_msg-msgty.
    WHEN zca01_msgty_i.
      ls_msg-msgty_icon = icon_message_information_small.
    WHEN zca01_msgty_s.
      ls_msg-msgty_icon = icon_led_green.
    WHEN zca01_msgty_w.
      ls_msg-msgty_icon = icon_message_warning_small.
    WHEN zca01_msgty_e.
      ls_msg-msgty_icon = icon_message_error_small.
    WHEN space.
      ls_msg-msgty_icon = icon_message.
  ENDCASE.

* 메세지 제목
  ls_msg-subjt = p_subjt.

* 실행메세지
  WRITE:
    p_msg01 TO l_msg01 LEFT-JUSTIFIED NO-GAP,
    p_msg02 TO l_msg02 LEFT-JUSTIFIED NO-GAP,
    p_msg03 TO l_msg03 LEFT-JUSTIFIED NO-GAP,
    p_msg04 TO l_msg04 LEFT-JUSTIFIED NO-GAP,
    p_msg05 TO l_msg05 LEFT-JUSTIFIED NO-GAP,
    p_msg06 TO l_msg06 LEFT-JUSTIFIED NO-GAP,
    p_msg07 TO l_msg07 LEFT-JUSTIFIED NO-GAP,
    p_msg08 TO l_msg08 LEFT-JUSTIFIED NO-GAP,
    p_msg09 TO l_msg09 LEFT-JUSTIFIED NO-GAP,
    p_msg10 TO l_msg10 LEFT-JUSTIFIED NO-GAP.

  CONDENSE:
    l_msg01,
    l_msg02,
    l_msg03,
    l_msg04,
    l_msg05,
    l_msg06,
    l_msg07,
    l_msg08,
    l_msg09,
    l_msg10.

  CONCATENATE
    l_msg01
    l_msg02
    l_msg03
    l_msg04
    l_msg05
    l_msg06
    l_msg07
    l_msg08
    l_msg09
    l_msg10
    INTO ls_msg-message SEPARATED BY space.

  APPEND ls_msg TO pt_msg.

ENDFORM.                    " APPEND_EXECUTION_MSG1
*&---------------------------------------------------------------------*
*&      Form  APPEND_RETURN_MSG1
*&---------------------------------------------------------------------*
FORM append_return_msg1
  TABLES
    pt_msg TYPE zcca_t_msg1
  USING
    VALUE(ps_return) TYPE zcca_s_return
    VALUE(p_subjt)
    VALUE(p_msg01)
    VALUE(p_msg02)
    VALUE(p_msg03)
    VALUE(p_msg04)
    VALUE(p_msg05)
    VALUE(p_msg06)
    VALUE(p_msg07)
    VALUE(p_msg08)
    VALUE(p_msg09)
    VALUE(p_msg10).
  DATA:
    l_msgty TYPE sy-msgty,
    ls_msg  TYPE zcca_s_msg1,
    l_msg01 TYPE zcemsg255,
    l_msg02 TYPE zcemsg255,
    l_msg03 TYPE zcemsg255,
    l_msg04 TYPE zcemsg255,
    l_msg05 TYPE zcemsg255,
    l_msg06 TYPE zcemsg255,
    l_msg07 TYPE zcemsg255,
    l_msg08 TYPE zcemsg255,
    l_msg09 TYPE zcemsg255,
    l_msg10 TYPE zcemsg255.

* 실행유형=>아이콘
* 리턴코드에 따라
  CASE ps_return-retcd.

    WHEN zca01_retcd_s.  "성공
      l_msgty = zca01_msgty_s.
*      LS_MSG-RETMG = '성공'.            "리턴메세지 추가

    WHEN zca01_retcd_e.  "오류
      l_msgty = zca01_msgty_e.
      ls_msg-retmg = ps_return-retmg.   "리턴메세지 추가

  ENDCASE.

* 실행유형=>아이콘
  ls_msg-msgty = l_msgty.

  CASE ls_msg-msgty.
    WHEN zca01_msgty_i.
      ls_msg-msgty_icon = icon_message_information_small.
    WHEN zca01_msgty_s.
      ls_msg-msgty_icon = icon_led_green.
    WHEN zca01_msgty_w.
      ls_msg-msgty_icon = icon_message_warning_small.
    WHEN zca01_msgty_e.
      ls_msg-msgty_icon = icon_message_error_small.
    WHEN space.
      ls_msg-msgty_icon = icon_message.
  ENDCASE.

* 메세지 제목
  ls_msg-subjt = p_subjt.

  WRITE:
    p_msg01 TO l_msg01 LEFT-JUSTIFIED NO-GAP,
    p_msg02 TO l_msg02 LEFT-JUSTIFIED NO-GAP,
    p_msg03 TO l_msg03 LEFT-JUSTIFIED NO-GAP,
    p_msg04 TO l_msg04 LEFT-JUSTIFIED NO-GAP,
    p_msg05 TO l_msg05 LEFT-JUSTIFIED NO-GAP,
    p_msg06 TO l_msg06 LEFT-JUSTIFIED NO-GAP,
    p_msg07 TO l_msg07 LEFT-JUSTIFIED NO-GAP,
    p_msg08 TO l_msg08 LEFT-JUSTIFIED NO-GAP,
    p_msg09 TO l_msg09 LEFT-JUSTIFIED NO-GAP,
    p_msg10 TO l_msg10 LEFT-JUSTIFIED NO-GAP.

  CONDENSE:
    l_msg01,
    l_msg02,
    l_msg03,
    l_msg04,
    l_msg05,
    l_msg06,
    l_msg07,
    l_msg08,
    l_msg09,
    l_msg10.

* 메세지
  CONCATENATE
    l_msg01
    l_msg02
    l_msg03
    l_msg04
    l_msg05
    l_msg06
    l_msg07
    l_msg08
    l_msg09
    l_msg10
    INTO ls_msg-message SEPARATED BY space.

  APPEND ls_msg TO pt_msg.

ENDFORM.                    " APPEND_RETURN_MSG1
*&---------------------------------------------------------------------*
*&      Form  APPEND_RETURN_MSG1_T
*&---------------------------------------------------------------------*
FORM append_return_msg1_t
  TABLES
    pt_msg TYPE zcca_t_msg1
  USING
    VALUE(p_retcd) TYPE zceretcd
    VALUE(p_retmg)
    VALUE(p_subjt)
    VALUE(p_msg01)
    VALUE(p_msg02)
    VALUE(p_msg03)
    VALUE(p_msg04)
    VALUE(p_msg05)
    VALUE(p_msg06)
    VALUE(p_msg07)
    VALUE(p_msg08)
    VALUE(p_msg09)
    VALUE(p_msg10).
  DATA:
    l_msgty TYPE sy-msgty,
    ls_msg  TYPE zcca_s_msg1,
    l_msg01 TYPE zcemsg255,
    l_msg02 TYPE zcemsg255,
    l_msg03 TYPE zcemsg255,
    l_msg04 TYPE zcemsg255,
    l_msg05 TYPE zcemsg255,
    l_msg06 TYPE zcemsg255,
    l_msg07 TYPE zcemsg255,
    l_msg08 TYPE zcemsg255,
    l_msg09 TYPE zcemsg255,
    l_msg10 TYPE zcemsg255.

* 실행유형=>아이콘
* 리턴코드에 따라
  CASE p_retcd.

    WHEN zca01_retcd_s.  "성공
      l_msgty = zca01_msgty_s.
*      LS_MSG-RETMG = '성공'.            "리턴메세지 추가

    WHEN zca01_retcd_e.  "오류
      l_msgty = zca01_msgty_e.
      ls_msg-retmg = p_retmg.            "리턴메세지 추가

  ENDCASE.

* 실행유형=>아이콘
  ls_msg-msgty = l_msgty.

  CASE ls_msg-msgty.
    WHEN zca01_msgty_i.
      ls_msg-msgty_icon = icon_message_information_small.
    WHEN zca01_msgty_s.
      ls_msg-msgty_icon = icon_led_green.
    WHEN zca01_msgty_w.
      ls_msg-msgty_icon = icon_message_warning_small.
    WHEN zca01_msgty_e.
      ls_msg-msgty_icon = icon_message_error_small.
    WHEN space.
      ls_msg-msgty_icon = icon_message.
  ENDCASE.

* 메세지 제목
  ls_msg-subjt = p_subjt.

  WRITE:
    p_msg01 TO l_msg01 LEFT-JUSTIFIED NO-GAP,
    p_msg02 TO l_msg02 LEFT-JUSTIFIED NO-GAP,
    p_msg03 TO l_msg03 LEFT-JUSTIFIED NO-GAP,
    p_msg04 TO l_msg04 LEFT-JUSTIFIED NO-GAP,
    p_msg05 TO l_msg05 LEFT-JUSTIFIED NO-GAP,
    p_msg06 TO l_msg06 LEFT-JUSTIFIED NO-GAP,
    p_msg07 TO l_msg07 LEFT-JUSTIFIED NO-GAP,
    p_msg08 TO l_msg08 LEFT-JUSTIFIED NO-GAP,
    p_msg09 TO l_msg09 LEFT-JUSTIFIED NO-GAP,
    p_msg10 TO l_msg10 LEFT-JUSTIFIED NO-GAP.

  CONDENSE:
    l_msg01,
    l_msg02,
    l_msg03,
    l_msg04,
    l_msg05,
    l_msg06,
    l_msg07,
    l_msg08,
    l_msg09,
    l_msg10.

* 메세지
  CONCATENATE
    l_msg01
    l_msg02
    l_msg03
    l_msg04
    l_msg05
    l_msg06
    l_msg07
    l_msg08
    l_msg09
    l_msg10
    INTO ls_msg-message SEPARATED BY space.

  APPEND ls_msg TO pt_msg.

ENDFORM.                    " APPEND_RETURN_MSG1_T
*---------------------------------------------------------------------*
*&      Form  DISP_EXEC_MSG1_PROCESS
*---------------------------------------------------------------------*
FORM disp_exec_msg1_process
  TABLES
    pt_msg TYPE zcca_t_msg1
  USING
    VALUE(p_grid_title)
    VALUE(p_screen_start_column)
    VALUE(p_screen_start_line)
    VALUE(p_screen_end_column).

  IF pt_msg[] IS INITIAL.
    MESSAGE s000 DISPLAY LIKE 'E' WITH
      '조회할 실행결과 메시지가 없습니다.'.
    RETURN.
  ENDIF.

  PERFORM alv_fc_disp_exec_msg1(zccaa20)
    TABLES
      pt_msg
    USING
      p_grid_title
      'zcca_s_msg1'
      p_screen_start_column
      p_screen_start_line
      p_screen_end_column.

ENDFORM.                    " DISP_EXEC_MSG1_PROCESS
*---------------------------------------------------------------------*
*&      Form  DISP_EXEC_N_RET_MSG1_PROCESS
*---------------------------------------------------------------------*
FORM disp_exec_n_ret_msg1_process
  TABLES
    pt_msg TYPE zcca_t_msg1
  USING
    VALUE(p_grid_title)
    VALUE(p_screen_start_column)
    VALUE(p_screen_start_line)
    VALUE(p_screen_end_column).
  DATA:
    l_grid_title TYPE lvc_title.

  IF pt_msg[] IS INITIAL.
    MESSAGE s000 DISPLAY LIKE 'E' WITH
      '조회할 실행결과 메시지가 없습니다.'.
    RETURN.
  ENDIF.

  CONCATENATE
    p_grid_title
    '실행결과 메세지'
    INTO l_grid_title SEPARATED BY space.

  PERFORM alv_fc_disp_exec_msg1(zccaa20)
    TABLES
      pt_msg
    USING
      l_grid_title
      'zcca_s_msg1'
      p_screen_start_column
      p_screen_start_line
      p_screen_end_column.

ENDFORM.                    " DISP_EXEC_N_RET_MSG1_PROCESS
*&---------------------------------------------------------------------*
*&      Form  MESSAGE_TEXT_BUILD
*&---------------------------------------------------------------------*
FORM message_text_build
  USING
    VALUE(p_msgid)
    VALUE(p_msgno)
    VALUE(p_msgv1)
    VALUE(p_msgv2)
    VALUE(p_msgv3)
    VALUE(p_msgv4)
  CHANGING
    p_message.

  CALL FUNCTION 'MESSAGE_TEXT_BUILD'
    EXPORTING
      msgid               = p_msgid
      msgnr               = p_msgno
      msgv1               = p_msgv1
      msgv2               = p_msgv2
      msgv3               = p_msgv3
      msgv4               = p_msgv4
    IMPORTING
      message_text_output = p_message.

ENDFORM.                    " MESSAGE_TEXT_BUILD
*&---------------------------------------------------------------------*
*&      Form  MESSAGE_TEXT_BUILD_X
*&---------------------------------------------------------------------*
FORM message_text_build_x
  USING
    VALUE(p_msgid)
    VALUE(p_msgno)
    VALUE(p_msgv1)
    VALUE(p_msgv2)
    VALUE(p_msgv3)
    VALUE(p_msgv4)
  CHANGING
    p_message.
  DATA:
    l_mess_1,
    l_mess_2,
    l_mess_3,
    l_mess_4.
  FIELD-SYMBOLS:
    <lfs_msgv>.

* T100 lesen
  SELECT SINGLE
    text
    FROM t100
    INTO p_message
    WHERE sprsl EQ zca01_spras_ko
      AND arbgb EQ p_msgid
      AND msgnr EQ p_msgno.
  IF sy-subrc NE 0.
    p_message = '*** T100에 메시지가 없습니다 ***'.
    RETURN.
  ENDIF.

*1
  SEARCH p_message FOR '&1'.
  IF sy-subrc EQ 0.
    l_mess_1 = 'X'.
    sy-fdpos = strlen( p_msgv1 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv1(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&1' WITH <lfs_msgv> INTO p_message.
    ELSE.
      REPLACE '&1' WITH space INTO p_message.
    ENDIF.
  ENDIF.
*2
  SEARCH p_message FOR '&2'.
  IF sy-subrc EQ 0.
    l_mess_2 = 'X'.
    sy-fdpos = strlen( p_msgv2 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv2(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&2' WITH <lfs_msgv> INTO p_message.
    ELSE.
      REPLACE '&2' WITH space INTO p_message.
    ENDIF.
  ENDIF.
*3
  SEARCH p_message FOR '&3'.
  IF sy-subrc EQ 0.
    l_mess_3 = 'X'.
    sy-fdpos = strlen( p_msgv3 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv3(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&3' WITH <lfs_msgv> INTO p_message.
    ELSE.
      REPLACE '&3' WITH space INTO p_message.
    ENDIF.
  ENDIF.
*4
  SEARCH p_message FOR '&4'.
  IF sy-subrc EQ 0.
    l_mess_4 = 'X'.
    sy-fdpos = strlen( p_msgv4 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv4(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&4' WITH <lfs_msgv> INTO p_message.
    ELSE.
      REPLACE '&4' WITH space INTO p_message.
    ENDIF.
  ENDIF.
* 1
  IF l_mess_1 IS INITIAL.
    sy-fdpos = strlen( p_msgv1 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv1(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&1' WITH <lfs_msgv> INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH <lfs_msgv> INTO p_message.
      ENDIF.
    ELSE.
      REPLACE '&1' WITH space INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH space INTO p_message.
      ENDIF.
    ENDIF.
  ENDIF.
* 2
  IF l_mess_2 IS INITIAL.
    sy-fdpos = strlen( p_msgv2 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv2(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&2' WITH <lfs_msgv> INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH <lfs_msgv> INTO p_message.
      ENDIF.
    ELSE.
      REPLACE '&2' WITH space INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH space INTO p_message.
      ENDIF.
    ENDIF.
  ENDIF.
* 3
  IF l_mess_3 IS INITIAL.
    sy-fdpos = strlen( p_msgv3 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv3(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&3' WITH <lfs_msgv> INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH <lfs_msgv> INTO p_message.
      ENDIF.
    ELSE.
      REPLACE '&3' WITH space INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH space INTO p_message.
      ENDIF.
    ENDIF.
  ENDIF.
* 4
  IF l_mess_4 IS INITIAL.
    sy-fdpos = strlen( p_msgv4 ).
    IF sy-fdpos NE 0.
      ASSIGN p_msgv4(sy-fdpos) TO <lfs_msgv>.
      REPLACE '&4' WITH <lfs_msgv> INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH <lfs_msgv> INTO p_message.
      ENDIF.
    ELSE.
      REPLACE '&4' WITH space INTO p_message.
      IF sy-subrc NE 0.
        REPLACE '&' WITH space INTO p_message.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.                    " MESSAGE_TEXT_BUILD_X
*&---------------------------------------------------------------------*
*&      Form  SPLIT_N_DISPLAY_MESSAGE
*&---------------------------------------------------------------------*
FORM split_n_display_message
  USING
    VALUE(p_msgid) TYPE sy-msgid
    VALUE(p_msgty) TYPE sy-msgty
    VALUE(p_dp_msgty) TYPE sy-msgty
    VALUE(p_message).
  DATA:
    l_len     TYPE i,
    l_message TYPE text255,
    l_msgv1   TYPE sy-msgv1,
    l_msgv2   TYPE sy-msgv2,
    l_msgv3   TYPE sy-msgv3,
    l_msgv4   TYPE sy-msgv4.

* 빈칸조정
  l_message = p_message.

  l_len = strlen( l_message ).

  IF l_len GT 50.
    IF l_message+49(1) EQ space AND
       l_message+50 NE space.
      SHIFT l_message+50 RIGHT BY 1 PLACES.
    ENDIF.

    IF l_message+99(1) EQ space AND
       l_message+100 NE space.
      SHIFT l_message+100 RIGHT BY 1 PLACES.
    ENDIF.

    IF l_message+149(1) EQ space AND
       l_message+150 NE space.
      SHIFT l_message+150 RIGHT BY 1 PLACES.
    ENDIF.

    l_len = strlen( l_message ).

  ENDIF.

  IF l_len BETWEEN 0 AND 50.
    l_msgv1 = l_message+0(50).

    IF p_dp_msgty IS INITIAL.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '996' WITH
        l_msgv1.
    ELSE.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '996'
        DISPLAY LIKE p_dp_msgty WITH
        l_msgv1.
    ENDIF.

  ELSEIF l_len BETWEEN 51 AND 100.
    l_msgv1 = l_message+0(50).
    l_msgv2 = l_message+50(50).

    IF l_msgv1+49(1) EQ space.
      CONCATENATE
        l_msgv1+0(49)
        space
        INTO l_msgv1 RESPECTING BLANKS.
    ENDIF.

    IF p_dp_msgty IS INITIAL.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '997' WITH
        l_msgv1
        l_msgv2.
    ELSE.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '997'
        DISPLAY LIKE p_dp_msgty WITH
        l_msgv1
        l_msgv2.
    ENDIF.

  ELSEIF l_len BETWEEN 101 AND 150.
    l_msgv1 = l_message+0(50).
    l_msgv2 = l_message+50(50).
    l_msgv3 = l_message+100(50).

    IF p_dp_msgty IS INITIAL.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '998' WITH
        l_msgv1
        l_msgv2
        l_msgv3.
    ELSE.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '998'
        DISPLAY LIKE p_dp_msgty WITH
        l_msgv1
        l_msgv2
        l_msgv3.
    ENDIF.

  ELSE.
    l_msgv1 = l_message+0(50).
    l_msgv2 = l_message+50(50).
    l_msgv3 = l_message+100(50).
    l_msgv4 = l_message+150.

    IF p_dp_msgty IS INITIAL.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '999' WITH
        l_msgv1
        l_msgv2
        l_msgv3
        l_msgv4.
    ELSE.
      MESSAGE ID p_msgid TYPE p_msgty NUMBER '999'
        DISPLAY LIKE p_dp_msgty WITH
        l_msgv1
        l_msgv2
        l_msgv3
        l_msgv4.
    ENDIF.

  ENDIF.

ENDFORM.                    " SPLIT_N_DISPLAY_MESSAGE
*&---------------------------------------------------------------------*
*&      Form  CONCATENATE_TEXT
*&---------------------------------------------------------------------*
FORM concatenate_text
  USING
    VALUE(p_text_i)
  CHANGING
    p_text_o.

  CONCATENATE
    p_text_o
    p_text_i
    INTO p_text_o.

ENDFORM.                    " CONCATENATE_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_LAST_DATE_OF_THE_MONTH
*&---------------------------------------------------------------------*
FORM get_last_date_of_the_month
  USING
    VALUE(p_year)
    VALUE(p_month)
    VALUE(p_day)
  CHANGING
    p_last_date TYPE sydatum.
  DATA:
    l_datum TYPE sydatum.

  CONCATENATE
    p_year
    p_month
    p_day
    INTO l_datum.

  CALL FUNCTION 'RP_LAST_DAY_OF_MONTHS'
    EXPORTING
      day_in            = l_datum
    IMPORTING
      last_day_of_month = p_last_date.

ENDFORM.                    " GET_LAST_DATE_OF_THE_MONTH
*&---------------------------------------------------------------------*
*&      Form  GET_PREV_YRMON
*&---------------------------------------------------------------------*
FORM get_prev_yrmon
  USING
    VALUE(p_yrmon_i)
  CHANGING
    p_yrmon_o.

  CASE p_yrmon_i+4(2).

    WHEN zca01_n01. "01월
      p_yrmon_o+0(4) = p_yrmon_i+0(4) - '1'.
      p_yrmon_o+4(2) = '12'.

    WHEN OTHERS.
      p_yrmon_o = p_yrmon_i - '1'.

  ENDCASE.

ENDFORM.                    " GET_PREV_YRMON
*&---------------------------------------------------------------------*
*&      Form  GET_NEXT_YRMON
*&---------------------------------------------------------------------*
FORM get_next_yrmon
  USING
    VALUE(p_yrmon_i)
  CHANGING
    p_yrmon_o.

  CASE p_yrmon_i+4(2).

    WHEN zca01_n12. "12월
      p_yrmon_o+0(4) = p_yrmon_i+0(4) + '1'.
      p_yrmon_o+4(2) = '01'.

    WHEN OTHERS.
      p_yrmon_o = p_yrmon_i + '1'.

  ENDCASE.

ENDFORM.                    " GET_NEXT_YRMON
*&---------------------------------------------------------------------*
*&      Form  ADD_MONTHS
*&---------------------------------------------------------------------*
FORM add_months
  USING
    VALUE(p_olddate) TYPE sy-datum
    VALUE(p_add_month) TYPE i
  CHANGING
    p_newdate TYPE sy-datum.
  DATA:
    l_end_date TYPE sy-datum,
    l_last_day.

* Input일자가 속한 월의 말일을 확인하여
* Input일자가 말일이면 월의 말일로 바꾸고
* 그렇지 않은 경우는 월을 더해주는 계산을 한다

* Input일자의 말일자 확인
  PERFORM get_last_date_of_the_month
    USING
      p_olddate+0(4)
      p_olddate+4(2)
      p_olddate+6(2)
    CHANGING
      l_end_date.

* Input일자가 해당월의 말일인지 확인
  IF p_olddate EQ l_end_date.
    l_last_day = 'X'.
  ENDIF.

  CALL FUNCTION 'OIUPR_DATE_ADD_MONTH'
    EXPORTING
      months   = p_add_month
      olddate  = p_olddate
      last_day = l_last_day
    IMPORTING
      newdate  = p_newdate.

ENDFORM.                    " ADD_MONTHS
*&---------------------------------------------------------------------*
*&      Form  GET_KOKRS
*&---------------------------------------------------------------------*
FORM get_kokrs
  USING
    VALUE(p_bukrs) TYPE bukrs
  CHANGING
    p_kokrs TYPE kokrs.

  SELECT SINGLE
    kokrs
    FROM tka02
    INTO p_kokrs
    WHERE bukrs EQ p_bukrs.

ENDFORM.                    " GET_KOKRS
*&---------------------------------------------------------------------*
*&      Form  GET_KTOPL_1
*&---------------------------------------------------------------------*
FORM get_ktopl_1
  USING
    VALUE(p_kokrs) TYPE kokrs
  CHANGING
    p_ktopl TYPE ktopl.

  SELECT SINGLE
    ktopl
    FROM tka01
    INTO p_ktopl
    WHERE kokrs EQ p_kokrs.

ENDFORM.                    " GET_KTOPL_1
*&---------------------------------------------------------------------*
*&      Form  GET_KTOPL_2
*&---------------------------------------------------------------------*
FORM get_ktopl_2
  USING
    VALUE(p_bukrs) TYPE bukrs
  CHANGING
    p_ktopl TYPE ktopl.

  SELECT SINGLE
    ktopl
    FROM t001
    INTO p_ktopl
    WHERE bukrs EQ p_bukrs.

ENDFORM.                    " GET_KTOPL_2
*&---------------------------------------------------------------------*
*&      Form  CONVERSION_EXIT_ALPHA_INPUT
*&---------------------------------------------------------------------*
FORM conversion_exit_alpha_input
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = p_input
    IMPORTING
      output = p_output.

ENDFORM.                    " CONVERSION_EXIT_ALPHA_INPUT
*&---------------------------------------------------------------------*
*&      Form  CONVERSION_EXIT_ALPHA_OUTPUT
*&---------------------------------------------------------------------*
FORM conversion_exit_alpha_output
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      input  = p_input
    IMPORTING
      output = p_output.

ENDFORM.                    " CONVERSION_EXIT_ALPHA_INPUT
*&---------------------------------------------------------------------*
*&      Form  CONVERSION_EXIT_NUMCV_INPUT
*&---------------------------------------------------------------------*
FORM conversion_exit_numcv_input
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  CALL FUNCTION 'CONVERSION_EXIT_NUMCV_INPUT'
    EXPORTING
      input  = p_input
    IMPORTING
      output = p_output.

ENDFORM.                    " CONVERSION_EXIT_NUMCV_INPUT
*&---------------------------------------------------------------------*
*&      Form  CONVERSION_EXIT_GDATE_OUTPUTT
*&---------------------------------------------------------------------*
FORM conversion_exit_gdate_output
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  CALL FUNCTION 'CONVERSION_EXIT_GDATE_OUTPUT'
    EXPORTING
      input  = p_input
    IMPORTING
      output = p_output.

ENDFORM.                    " CONVERSION_EXIT_GDATE_OUTPUTT
*&---------------------------------------------------------------------*
*&      Form  CONVERSION_EXIT_MATN1_INPUT
*&---------------------------------------------------------------------*
FORM conversion_exit_matn1_input
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
    EXPORTING
      input  = p_input
    IMPORTING
      output = p_output.

ENDFORM.                    " CONVERSION_EXIT_MATN1_INPUT
*&---------------------------------------------------------------------*
*&      Form  CONVERSION_EXIT_MATN1_OUTPUT
*&---------------------------------------------------------------------*
FORM conversion_exit_matn1_output
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  CALL FUNCTION 'CONVERSION_EXIT_MATN1_OUTPUT'
    EXPORTING
      input  = p_input
    IMPORTING
      output = p_output.

ENDFORM.                    " CONVERSION_EXIT_MATN1_OUTPUT
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM
*&---------------------------------------------------------------------*
FORM popup_to_confirm
  USING
    VALUE(p_titlebar)
    VALUE(p_question)
  CHANGING
    p_answer.

  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      titlebar      = p_titlebar
      text_question = p_question
      text_button_1 = '예'
      text_button_2 = '아니오'
      start_column  = 75
    IMPORTING
      answer        = p_answer.

ENDFORM.                    " POPUP_TO_CONFIRM
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM_X
*&---------------------------------------------------------------------*
FORM popup_to_confirm_x
  USING
    VALUE(p_titlebar)
    VALUE(p_question)
  CHANGING
    p_answer.

* 취소 버턴 숨김

  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      titlebar              = p_titlebar
      text_question         = p_question
      text_button_1         = '예'
      text_button_2         = '아니오'
      display_cancel_button = space
      start_column          = 75
    IMPORTING
      answer                = p_answer.

ENDFORM.                    " POPUP_TO_CONFIRM
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM_FOR_EXECUTION
*&---------------------------------------------------------------------*
FORM popup_to_confirm_for_execution
  USING
    VALUE(p_text)
  CHANGING
    p_answer.
  DATA:
    l_title    TYPE sy-title,
    l_question TYPE string.

  CONCATENATE:
    p_text
    '확인'
    INTO l_title SEPARATED BY space,
    p_text
    '을(를) 실행하시겠습니까?'
    INTO l_question.

  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      titlebar      = l_title
      text_question = l_question
      text_button_1 = '예'
      text_button_2 = '아니오'
*     DISPLAY_CANCEL_BUTTON = ' '
      start_column  = 75
    IMPORTING
      answer        = p_answer.

ENDFORM.                    " POPUP_TO_CONFIRM_FOR_EXECUTION
*---------------------------------------------------------------------*
*       FORM POPUP_TO_DECIDE                                          *
*---------------------------------------------------------------------*
FORM popup_to_decide
  USING
    VALUE(p_textline1)
    VALUE(p_textline2)
    VALUE(p_textline3)
    VALUE(p_text_option1)
    VALUE(p_text_option2)
    VALUE(p_icon_text_option1) TYPE icon-name
    VALUE(p_icon_text_option2) TYPE icon-name
    VALUE(p_titel)
    VALUE(p_cancel_display)
  CHANGING
    p_answer.

  CALL FUNCTION 'POPUP_TO_DECIDE'
    EXPORTING
*     DEFAULTOPTION     = '1'
      textline1         = p_textline1
      textline2         = p_textline2
      textline3         = p_textline3
      text_option1      = p_text_option1
      text_option2      = p_text_option2
      icon_text_option1 = p_icon_text_option1
      icon_text_option2 = p_icon_text_option2
      titel             = p_titel
      start_column      = 75
*     START_ROW         = 6
      cancel_display    = p_cancel_display
    IMPORTING
      answer            = p_answer.

ENDFORM.                    " POPUP_TO_DECIDE
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM_STEP
*&---------------------------------------------------------------------*
FORM popup_to_confirm_step
  USING
    VALUE(p_title)
    VALUE(p_text1)
    VALUE(p_text2)
  CHANGING
    p_answer.
  DATA:
    l_title TYPE sy-title.

  CONCATENATE:
    p_title
    '확인'
    INTO l_title SEPARATED BY space.

  CALL FUNCTION 'POPUP_TO_CONFIRM_STEP'
    EXPORTING
*     DEFAULTOPTION  = 'Y'
      textline1    = p_text1
      textline2    = p_text2
      titel        = l_title
*     CANCEL_DISPLAY = 'X'
      start_column = 75
*     START_ROW    = 6
    IMPORTING
      answer       = p_answer.

ENDFORM.                    " POPUP_TO_CONFIRM_STEP
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM_WITH_MESSAGE
*&---------------------------------------------------------------------*
FORM popup_to_confirm_with_message
  USING
    VALUE(p_title)
    VALUE(p_dtext1)
    VALUE(p_dtext2)
    VALUE(p_dtext3)
    VALUE(p_text1)
    VALUE(p_text2)
  CHANGING
    p_answer.
  DATA:
    l_title    TYPE sy-title.

  CONCATENATE:
    p_title
    '확인'
    INTO l_title SEPARATED BY space.

  CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_MESSAGE'
    EXPORTING
*     DEFAULTOPTION = 'Y'
      diagnosetext1 = p_dtext1
      diagnosetext2 = p_dtext2
      diagnosetext3 = p_dtext3
      textline1     = p_text1
      textline2     = p_text2
      titel         = l_title
      start_column  = 75
*     START_ROW     = 6
*     CANCEL_DISPLAY = 'X'
    IMPORTING
      answer        = p_answer.

ENDFORM.                    " POPUP_TO_CONFIRM_STEP_WITH_MESSAGE
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM_DATA_LOSS
*&---------------------------------------------------------------------*
FORM popup_to_confirm_data_loss
  CHANGING
    p_answer.

  CALL FUNCTION 'POPUP_TO_CONFIRM_DATA_LOSS'
    EXPORTING
*     DEFAULTOPTION = 'J'
      titel        = '편집종료'
      start_column = 75
*     START_ROW    = 6
    IMPORTING
      answer       = p_answer.

ENDFORM.                    " POPUP_TO_CONFIRM_DATA_LOSS
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM_LOSS_OF_DATA
*&---------------------------------------------------------------------*
FORM popup_to_confirm_loss_of_data
  CHANGING
    p_answer.

  CALL FUNCTION 'POPUP_TO_CONFIRM_LOSS_OF_DATA'
    EXPORTING
      textline1    = '편집을'
      textline2    = '취소하겠습니까?'
      titel        = '편집취소'
      start_column = 75
*     START_ROW    = 6
*     DEFAULTOPTION = 'N'
    IMPORTING
      answer       = p_answer.

ENDFORM.                    " POPUP_TO_CONFIRM_LOSS_OF_DATA
*&---------------------------------------------------------------------*
*&      Form  ZCA_POPUP_TO_INPUT_FILENAME
*&---------------------------------------------------------------------*
FORM zca_popup_to_input_filename
  CHANGING
    p_answer
    p_filename.

  CALL FUNCTION 'ZCA_POPUP_TO_INPUT_FILENAME'
    EXPORTING
      i_filename = p_filename
    IMPORTING
      e_answer   = p_answer
      e_filename = p_filename.

ENDFORM.                    " ZCA_POPUP_TO_INPUT_FILENAME
*&---------------------------------------------------------------------*
*&      Form  UNLOCK_ALL
*&---------------------------------------------------------------------*
FORM unlock_all.

  CALL FUNCTION 'DEQUEUE_ALL'
*   EXPORTING
*     _SYNCHRON       = ' '
    .

ENDFORM.                    " UNLOCK_ALL
*&---------------------------------------------------------------------*
*&      Form  PUT_SIGN_IN_FRONT
*&---------------------------------------------------------------------*
FORM put_sign_in_front
  CHANGING
    p_value.
  DATA:
    text1(1) TYPE c.

  SEARCH p_value FOR '-'.

  IF sy-subrc = 0 AND sy-fdpos <> 0.
    SPLIT p_value AT '-' INTO p_value text1.
    CONDENSE p_value.
    CONCATENATE '-' p_value INTO p_value.
  ELSE.
    CONDENSE p_value.
  ENDIF.

  SHIFT p_value RIGHT DELETING TRAILING ' '.

ENDFORM.                    " PUT_SIGN_IN_FRONT
*&---------------------------------------------------------------------*
*&      Form  ROUND
*&---------------------------------------------------------------------*
FORM round
  USING
    VALUE(p_decimals)
    VALUE(p_sign)
    VALUE(p_input)
  CHANGING
    p_output.
* Decimals:
*   E.g.: 1234,1234 rounded to -2 decimal places equals 1200
*         1234.1234 rounded to  2 decimal places equals 1234.12
* Sign
*   SPACE : no rounding (input = output)
*   '+' : round up
*   '-' : round down
*   'X' : commercial rounding

  CALL FUNCTION 'ROUND'
    EXPORTING
      decimals = p_decimals
      sign     = p_sign
      input    = p_input
    IMPORTING
      output   = p_output
*   EXCEPTIONS
*     INPUT_INVALID       = 1
*     OVERFLOW = 2
*     TYPE_INVALID        = 3
*     OTHERS   = 4
    .
*  IF SY-SUBRC <> 0.
** Implement suitable error handling here
*  ENDIF.

ENDFORM.                    " ROUND
*&---------------------------------------------------------------------*
*&      Form  WS_FILENAME_GET
*&---------------------------------------------------------------------*
FORM ws_filename_get
  USING
    VALUE(p_mode)
  CHANGING
    p_filnm
    p_subrc TYPE sy-subrc.
  DATA:
    l_def_filename LIKE rlgrap-filename VALUE '*.XLS',
    l_def_path     LIKE rlgrap-filename, " VALUE 'C:\',
    l_tmp_filename LIKE rlgrap-filename,
    l_tmp_mask(80). " VALUE ',*.*,*.*.'.

  CALL FUNCTION 'WS_FILENAME_GET'
    EXPORTING
      def_filename     = l_def_filename
      def_path         = l_def_path
      mask             = l_tmp_mask
      mode             = p_mode
    IMPORTING
      filename         = p_filnm
    EXCEPTIONS
      inv_winsys       = 01
      no_batch         = 02
      selection_cancel = 03
      selection_error  = 04.

  p_subrc = sy-subrc.

  CASE sy-subrc.
    WHEN 3.
      MESSAGE s000(zca00) WITH
        '파일 선택을 취소했습니다.'.
  ENDCASE.
ENDFORM.                    " WS_FILENAME_GET
*&---------------------------------------------------------------------*
*&      Form  GET_MONTHS_OF_BETWEEN_PERIODS
*&---------------------------------------------------------------------*
FORM get_months_of_between_periods
  USING
    VALUE(p_frmon)
    VALUE(p_tomon)
  CHANGING
    p_times.

  IF p_tomon IS INITIAL.
    p_times = 1.
  ELSE.
    p_times = p_tomon - p_frmon + 1.
  ENDIF.
ENDFORM.                    " GET_MONTHS_OF_BETWEEN_PERIODS
*&---------------------------------------------------------------------*
*&      Form  RKD_CHECK_PACKED
*&---------------------------------------------------------------------*
FORM rkd_check_packed
  USING
    VALUE(p_input)
  CHANGING
          p_output.

  CALL FUNCTION 'RKD_CHECK_PACKED'
    EXPORTING
      char = p_input
*     DECIMALS      = 2
*     DECIMAL_PUNKT = '.'
    IMPORTING
*     CHAR1         =
*     CHAR_WRITE    =
*     FLOAT         =
      pack = p_output
*     SUBRC         =
    .

ENDFORM.                    " RKD_CHECK_PACKED
*&---------------------------------------------------------------------*
*&      Form  DOWNLOAD_FILE
*&---------------------------------------------------------------------*
FORM download_file
  TABLES
    pt_data
    pt_fieldnames
  USING
    VALUE(p_title).

  DATA:
    l_filename    TYPE string,
    l_filefilter  TYPE string,
    l_path        TYPE string,
    l_fullpath    TYPE string,
*    L_FILEPATH    TYPE RLGRAP-FILENAME,
    l_user_action TYPE i.

  CONCATENATE
    'Excel Files (*.XLS)|*.XLS|'
    'Text Files (*.TXT)|*.TXT|'
    'Rich Text Format (*.RTF)|*.RTF|'
    'PDF Files (*.PDF)|*.PDF|'
    'All files (*.*)|*.*|'
    '|'
    INTO l_filefilter.

  CALL FUNCTION 'GUI_FILE_SAVE_DIALOG'
    EXPORTING
      window_title      = p_title
      file_filter       = l_filefilter
      default_extension = 'XLS'
      default_file_name = p_title
    IMPORTING
      filename          = l_filename
      path              = l_path
      fullpath          = l_fullpath
      user_action       = l_user_action.

  CASE sy-subrc.
    WHEN 0.
    WHEN OTHERS.
*      MESSAGE I050 RAISING SOME_ERROR.
  ENDCASE.

  IF l_user_action EQ 0 OR "GENERATE를 선택
     l_user_action EQ 1.   "REPLACE를 선택
    CALL FUNCTION 'GUI_DOWNLOAD'
      EXPORTING
        filename              = l_fullpath
        filetype              = 'DBF'
        dat_mode              = 'X'
        write_field_separator = 'X'
      TABLES
        data_tab              = pt_data
        fieldnames            = pt_fieldnames
      EXCEPTIONS
        file_write_error      = 01
        no_batch              = 04
        unknown_error         = 05
        OTHERS                = 99.
    CASE sy-subrc.
      WHEN 0.
      WHEN OTHERS.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDCASE.
  ELSEIF l_user_action EQ 2.  "EXTEND를 선택
    CALL FUNCTION 'GUI_DOWNLOAD'
      EXPORTING
        filename              = l_fullpath
        filetype              = 'DBF'
        append                = 'X'
        dat_mode              = 'X'
        write_field_separator = 'X'
      TABLES
        data_tab              = pt_data
        fieldnames            = pt_fieldnames
      EXCEPTIONS
        file_write_error      = 01
        no_batch              = 04
        unknown_error         = 05
        OTHERS                = 99.
    CASE sy-subrc.
      WHEN 0.
      WHEN OTHERS.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDCASE.
  ELSEIF l_user_action EQ 9.  "취소
    MESSAGE s000(zca00) WITH
      '파일 다운로드를 취소했습니다.'.
  ENDIF.

ENDFORM.                    " DOWNLOAD_FILE
*&---------------------------------------------------------------------*
*&      Form  GUI_UPLOAD_FROM_EXCEL
*&---------------------------------------------------------------------*
FORM gui_upload_from_excel
  TABLES
    pt_updata
  USING
    VALUE(p_filename)
    VALUE(p_from_del_line)
    VALUE(p_to_del_line).
  DATA:
    l_filename  TYPE string,
    l_filename2 LIKE rlgrap-filename,
    lt_raw_data TYPE truxs_t_text_data,
    l_total     TYPE i.
*
  CLEAR: l_total.
*
  l_filename = p_filename.
*
  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      filename                = l_filename
      filetype                = 'ASC'
      has_field_separator     = ''
    TABLES
      data_tab                = lt_raw_data
    EXCEPTIONS
      file_open_error         = 1
      file_read_error         = 2
      no_batch                = 3
      gui_refuse_filetransfer = 4
      invalid_type            = 5
      no_authority            = 6
      unknown_error           = 7
      bad_data_format         = 8
      header_not_allowed      = 9
      separator_not_allowed   = 10
      header_too_long         = 11
      unknown_dp_error        = 12
      access_denied           = 13
      dp_out_of_memory        = 14
      disk_full               = 15
      dp_timeout              = 16
      OTHERS                  = 17.

  IF sy-subrc = 0.
    l_filename2 = l_filename.
    CALL FUNCTION 'TEXT_CONVERT_XLS_TO_SAP'
      EXPORTING
        i_field_seperator    = '#'
        i_tab_raw_data       = lt_raw_data
        i_filename           = l_filename2
      TABLES
        i_tab_converted_data = pt_updata.
  ENDIF.

* 상위 텍스트 행 삭제
  DELETE pt_updata
    FROM p_from_del_line TO p_to_del_line.

ENDFORM.                    " GUI_UPLOAD_FROM_EXCEL
*---------------------------------------------------------------------*
*       FORM WS_UPLOAD                                                *
*---------------------------------------------------------------------*
FORM ws_upload
  TABLES
    pt_updata
  USING
    VALUE(p_filename)
    VALUE(p_from_del_line)
    VALUE(p_to_del_line).

  CALL FUNCTION 'WS_UPLOAD'
    EXPORTING
      filename                = p_filename
      filetype                = 'DAT'
    TABLES
      data_tab                = pt_updata
    EXCEPTIONS
      conversion_error        = 1
      invalid_table_width     = 2
      invalid_type            = 3
      no_batch                = 4
      unknown_error           = 5
      gui_refuse_filetransfer = 6
      OTHERS                  = 7.

* 상위 텍스트 행 삭제
  DELETE pt_updata
    FROM p_from_del_line TO p_to_del_line.

ENDFORM.                    " WS_UPLOAD
*&---------------------------------------------------------------------*
*&      Form  GET_JOB_RUNTIME_INFO
*&---------------------------------------------------------------------*
FORM get_job_runtime_info
  CHANGING
    ps_jobinfo LIKE tbtcm.

  CALL FUNCTION 'GET_JOB_RUNTIME_INFO'
    IMPORTING
      eventid                 = ps_jobinfo-eventid
      eventparm               = ps_jobinfo-eventparm
      external_program_active = ps_jobinfo-xpgactive
      jobcount                = ps_jobinfo-jobcount
      jobname                 = ps_jobinfo-jobname
      stepcount               = ps_jobinfo-stepcount
    EXCEPTIONS
      no_runtime_info         = 1
      OTHERS                  = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " GET_JOB_RUNTIME_INFO
*&---------------------------------------------------------------------*
*&      Form  F4_HELP_FOR_GETTING_FILENAME
*&---------------------------------------------------------------------*
FORM f4_help_for_getting_filename
  CHANGING
    p_filename.
  DATA:
    lt_files       TYPE filetable,
    ls_files       TYPE file_table,
    l_rc           TYPE i,
    l_user_action  TYPE i,
    l_def_path     TYPE string,
    l_mask         TYPE string,
    l_window_title TYPE string.

  CALL METHOD cl_gui_frontend_services=>directory_get_current
    CHANGING
      current_directory = l_def_path.

  CALL METHOD cl_gui_frontend_services=>file_open_dialog
    EXPORTING
      window_title            = l_window_title
      default_filename        = space
      file_filter             = l_mask
      initial_directory       = l_def_path
*     MULTISELECTION          = 'X'
    CHANGING
      file_table              = lt_files
      rc                      = l_rc
      user_action             = l_user_action
    EXCEPTIONS
      file_open_dialog_failed = 1
      cntl_error              = 2
*     ERROR_NO_GUI            = 3
*     NOT_SUPPORTED_BY_GUI    = 4
      OTHERS                  = 5.

  IF sy-subrc EQ 0.
    IF l_user_action EQ cl_gui_frontend_services=>action_cancel.
      MESSAGE s027(zca00) DISPLAY LIKE 'E'.
    ELSE.
      READ TABLE lt_files INTO ls_files INDEX 1.
      MOVE ls_files-filename TO p_filename.
    ENDIF.
  ELSE.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " F4_HELP_FOR_GETTING_FILENAME
*&---------------------------------------------------------------------*
*&      Form  F1_HELP_FOR_FILENAME
*&---------------------------------------------------------------------*
FORM f1_help_for_filename
  USING
    VALUE(p_dokname).

  CALL FUNCTION 'DSYS_SHOW_FOR_F1HELP'
    EXPORTING
*     APPLICATION = 'SO70'
      dokclass   = 'DE'              "Data Element
      doklangu   = sy-langu
      dokname    = p_dokname
*     DOKTITLE   = ' '
*     HOMETEXT   = ' '
*     OUTLINE    = ' '
*     VIEWNAME   = 'STANDARD'
*     Z_ORIGINAL_OUTLINE       = ' '
*     CALLED_FROM_SO70         = ' '
      short_text = 'X'
*     APPENDIX   = ' '
*   IMPORTING
*     APPL       =
*     PF03       =
*     PF15       =
*     PF12       =
*   EXCEPTIONS
*     CLASS_UNKNOWN            = 1
*     OBJECT_NOT_FOUND         = 2
*     OTHERS     = 3
    .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.                    " F1_HELP_FOR_FILENAME
*&---------------------------------------------------------------------*
*&      Form  DDIF_FIELDINFO_GET
*&---------------------------------------------------------------------*
FORM ddif_fieldinfo_get
  TABLES
    pt_dfies STRUCTURE dfies
  USING
    VALUE(p_tabname).

  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      tabname        = p_tabname
*     FIELDNAME      = ' '
      langu          = sy-langu
*     LFIELDNAME     = ' '
      all_types      = 'X'
*   IMPORTING
*     X030L_WA       =
*     DDOBJTYPE      =
*     DFIES_WA       =
*     LINES_DESCR    =
    TABLES
      dfies_tab      = pt_dfies
*     FIXED_VALUES   =
    EXCEPTIONS
      not_found      = 1
      internal_error = 2
      OTHERS         = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " DDIF_FIELDINFO_GET
*&---------------------------------------------------------------------*
*&      Form  DDIF_FIELDINFO_GET_FOR_FIELD
*&---------------------------------------------------------------------*
FORM ddif_fieldinfo_get_for_field
  USING
    VALUE(p_tabname)
    VALUE(p_fieldname)
  CHANGING
    ps_dfies TYPE dfies.
  DATA:
    l_lfieldname TYPE dfies-lfieldname.

  l_lfieldname = p_fieldname.

  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      tabname        = p_tabname
*     FIELDNAME      = ' '
      langu          = sy-langu
      lfieldname     = l_lfieldname
      all_types      = 'X'
    IMPORTING
*     X030L_WA       =
*     DDOBJTYPE      =
      dfies_wa       = ps_dfies
*     LINES_DESCR    =
*    TABLES
*     DFIES_TAB      =
*     FIXED_VALUES   =
    EXCEPTIONS
      not_found      = 1
      internal_error = 2
      OTHERS         = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " DDIF_FIELDINFO_GET_FOR_FIELD
*&---------------------------------------------------------------------*
*&      Form  DDIF_FIELDINFO_GET_FOR_TEXT
*&---------------------------------------------------------------------*
FORM ddif_fieldinfo_get_for_text
  USING
    VALUE(p_tabname)
    VALUE(p_fieldname)
  CHANGING
    p_fieldtext.
  DATA:
    ls_dfies TYPE dfies.

  PERFORM ddif_fieldinfo_get_for_field
    USING
      p_tabname
      p_fieldname
    CHANGING
      ls_dfies.

* 필드텍스트
  p_fieldtext = ls_dfies-fieldtext.

ENDFORM.                    " DDIF_FIELDINFO_GET_FOR_TEXT
*&---------------------------------------------------------------------*
*&      Form  APPEND_DFIES_FOR_FIELD
*&---------------------------------------------------------------------*
FORM append_dfies_for_field
  TABLES
    pt_dfies STRUCTURE dfies
  USING
    VALUE(p_tabname)
    VALUE(p_fieldname).
  DATA:
    ls_dfies TYPE dfies.

  PERFORM ddif_fieldinfo_get_for_field
    USING
      p_tabname
      p_fieldname
    CHANGING
      ls_dfies.

* 필드정보 추가
  APPEND ls_dfies TO pt_dfies.

ENDFORM.                    " APPEND_DFIES_FOR_FIELD
*&---------------------------------------------------------------------*
*&      FORM  DD_GET_NAMETAB
*&---------------------------------------------------------------------*
FORM dd_get_nametab
  TABLES
    pt_x031l STRUCTURE x031l
  USING
    VALUE(p_tabname).
  DATA:
    l_tabname LIKE dd02l-tabname.

  l_tabname = p_tabname.

  CALL FUNCTION 'DD_GET_NAMETAB'
    EXPORTING
*     STATUS    = 'A'
      tabname   = l_tabname
*     GET_ALL   = ' '
*   IMPORTING
*     F_STATUS  =
*     R_MODEFLAG =
*     R_STATUS  =
*     X030L_WA  = PS_X030L
    TABLES
      x031l_tab = pt_x031l
    EXCEPTIONS
      not_found = 1
      no_fields = 2
      OTHERS    = 3.
  IF sy-subrc <> 0.
    RETURN.
*    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    " DD_GET_NAMETAB
*&---------------------------------------------------------------------*
*&      Form  DDIF_DTEL_GET
*&---------------------------------------------------------------------*
FORM ddif_dtel_get
  USING
    VALUE(p_name)
  CHANGING
    ps_dd04v TYPE dd04v.
  DATA:
    l_name TYPE ddobjname.

  l_name = p_name.

  CALL FUNCTION 'DDIF_DTEL_GET'
    EXPORTING
      name          = l_name
      state         = 'A'
      langu         = sy-langu
    IMPORTING
*     GOTSTATE      =
      dd04v_wa      = ps_dd04v
*     TPARA_WA      =
    EXCEPTIONS
      illegal_input = 1
      OTHERS        = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " DDIF_DTEL_GET
*&---------------------------------------------------------------------*
*&      Form  DDIF_DTEL_GET_FOR_TEXT
*&---------------------------------------------------------------------*
FORM ddif_dtel_get_for_text
  USING
    VALUE(p_name)
  CHANGING
    p_text.
  DATA:
    l_name   TYPE ddobjname,
    ls_tpara TYPE tpara.

  l_name = p_name.

  CALL FUNCTION 'DDIF_DTEL_GET'
    EXPORTING
      name          = l_name
      state         = 'A'
      langu         = sy-langu
    IMPORTING
*     GOTSTATE      =
*     DD04V_WA      =
      tpara_wa      = ls_tpara
    EXCEPTIONS
      illegal_input = 1
      OTHERS        = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    RETURN.
  ENDIF.

  p_text = ls_tpara-partext.

ENDFORM.                    " DDIF_DTEL_GET_FOR_TEXT
*&---------------------------------------------------------------------*
*&      FORM  DDUT_DOMVALUES_GET
*&---------------------------------------------------------------------*
FORM ddut_domvalues_get
  TABLES
    pt_dd07v STRUCTURE dd07v
  USING
    VALUE(p_domname).
  DATA:
    l_name TYPE ddobjname.

  l_name = p_domname.

  CALL FUNCTION 'DDUT_DOMVALUES_GET'
    EXPORTING
      name          = l_name
      langu         = sy-langu
*     TEXTS_ONLY    = ' '
    TABLES
      dd07v_tab     = pt_dd07v
    EXCEPTIONS
      illegal_input = 1
      OTHERS        = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " DDUT_DOMVALUES_GET
*&---------------------------------------------------------------------*
*&      FORM  APPEND_DYN_COLUMN_FOR_TABNAME
*&---------------------------------------------------------------------*
FORM append_dyn_column_for_tabname
  TABLES
    pt_dyn_col TYPE zca01_t_dyn_sel
  USING
    VALUE(p_tabname)
    VALUE(p_alias)
    VALUE(p_exc_mandt).
  DATA:
    lt_x031l TYPE TABLE OF x031l WITH HEADER LINE.

  PERFORM dd_get_nametab
    TABLES
      lt_x031l
    USING
      p_tabname.

* MANDT 제외 여부 적용
  IF p_exc_mandt EQ zca01_x.
    DELETE lt_x031l
      WHERE fieldname EQ 'MANDT'.
  ENDIF.

  LOOP AT lt_x031l.
    IF p_alias IS INITIAL.
      APPEND lt_x031l-fieldname TO pt_dyn_col.
    ELSE.
      CONCATENATE
        p_alias
        '~'
        lt_x031l-fieldname
        INTO pt_dyn_col.
      APPEND pt_dyn_col.
      CLEAR pt_dyn_col.
    ENDIF.

    CLEAR:
      lt_x031l.
  ENDLOOP.

ENDFORM.                    " APPEND_DYN_COLUMN_FOR_TABNAME
*---------------------------------------------------------------------*
*       FORM GET_DOMAIN_FIXED_VALUE_TEXT
*---------------------------------------------------------------------*
FORM get_domain_fixed_value_text
  USING
    VALUE(p_domname) TYPE domname
    VALUE(p_domvalue)
  CHANGING
    p_ddtext.

  SELECT SINGLE
    ddtext
    FROM dd07t
    INTO p_ddtext
    WHERE domname    EQ p_domname
      AND ddlanguage EQ zca01_spras_ko
      AND as4local   EQ zca01_a
      AND domvalue_l EQ p_domvalue.

ENDFORM.                    " GET_DOMAIN_FIXED_VALUE_TEXT
*---------------------------------------------------------------------*
*       FORM GET_DOMAIN_FIXED_TABLE
*---------------------------------------------------------------------*
FORM get_domain_fixed_table
  TABLES
    pt_dd07t
  USING
    VALUE(p_domname) TYPE domname.

  SELECT
    domvalue_l
    ddtext
    FROM dd07t
    INTO TABLE pt_dd07t
    WHERE domname    EQ p_domname
*      AND DDLANGUAGE EQ SY-LANGU
      AND ddlanguage EQ zca01_spras_ko
      AND as4local   EQ zca01_a
    ORDER BY
      domvalue_l.

ENDFORM.                    " GET_DOMAIN_FIXED_VALUE_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_DATA_ELEMENT_TEXT
*&---------------------------------------------------------------------*
FORM get_data_element_text
  USING
    VALUE(p_rollname) TYPE rollname
  CHANGING
     p_ddtext.

  SELECT SINGLE
    ddtext
    FROM dd04t
    INTO p_ddtext
    WHERE rollname   EQ p_rollname
      AND ddlanguage EQ sy-langu
      AND as4local   EQ zca01_a.

ENDFORM.                    " GET_DATA_ELEMENT_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_DATA_ELEMENT_SCRTEXT_L
*&---------------------------------------------------------------------*
FORM get_data_element_scrtext_l
  USING
    VALUE(p_rollname) TYPE rollname
  CHANGING
     p_scrtext_l.

  SELECT SINGLE
    scrtext_l
    FROM dd04t
    INTO p_scrtext_l
    WHERE rollname   EQ p_rollname
      AND ddlanguage EQ sy-langu
      AND as4local   EQ zca01_a.

ENDFORM.                    " GET_DATA_ELEMENT_SCRTEXT_L
*&---------------------------------------------------------------------*
*&      Form  GET_DATA_ELEMENT_SCRTEXT_S
*&---------------------------------------------------------------------*
FORM get_data_element_scrtext_s
  USING
    VALUE(p_rollname) TYPE rollname
  CHANGING
     p_scrtext_s.

  SELECT SINGLE
    scrtext_s
    FROM dd04t
    INTO p_scrtext_s
    WHERE rollname   EQ p_rollname
      AND ddlanguage EQ sy-langu
      AND as4local   EQ zca01_a.

ENDFORM.                    " GET_DATA_ELEMENT_SCRTEXT_S
*&---------------------------------------------------------------------*
*&      Form  GET_EXTENSION
*&---------------------------------------------------------------------*
FORM get_extension
  USING
    VALUE(p_docking_container) TYPE REF TO cl_gui_docking_container
  CHANGING
    p_docking_cont_extension TYPE i.

  CALL METHOD p_docking_container->get_extension
    IMPORTING
      extension         = p_docking_cont_extension
    EXCEPTIONS
      cntl_error        = 1
      cntl_system_error = 2
      OTHERS            = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " GET_EXTENSION
*&---------------------------------------------------------------------*
*&      Form  TELNUMBER_REMOVE_SPECIAL_CHAR
*&---------------------------------------------------------------------*
FORM telnumber_remove_special_char
  CHANGING
    p_number.
  DATA:
    l_number_in      TYPE char40,
    l_number_out     TYPE char40,
    allowed_char(37) VALUE '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ+'.

  MOVE p_number TO l_number_in.

  CLEAR l_number_out.
  CONDENSE l_number_in NO-GAPS.
  TRANSLATE l_number_in TO UPPER CASE.

  IF l_number_in CN allowed_char.
    DO.
      IF l_number_in(1) NE space.
        IF l_number_in(1) CO allowed_char.
          CONCATENATE l_number_out l_number_in(1) INTO l_number_out.
        ENDIF.
        SHIFT l_number_in.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.
    MOVE l_number_out TO p_number.
  ELSE.
    MOVE l_number_in TO p_number.
  ENDIF.

ENDFORM.                    " TELNUMBER_REMOVE_SPECIAL_CHAR
*&---------------------------------------------------------------------*
*&      Form  REMOVE_NON_NUMERIC_CHAR
*&---------------------------------------------------------------------*
FORM remove_non_numeric_char
  USING
    VALUE(p_input)
  CHANGING
    p_output.
  DATA:
    l_number_in      TYPE char40,
    l_number_out     TYPE char40,
    allowed_char(37) VALUE '0123456789.-'.

  MOVE p_input TO l_number_in.

  CLEAR l_number_out.
  CONDENSE l_number_in NO-GAPS.
  TRANSLATE l_number_in TO UPPER CASE.

  IF l_number_in CN allowed_char.
    DO.
      IF l_number_in(1) NE space.
        IF l_number_in(1) CO allowed_char.
          CONCATENATE l_number_out l_number_in(1) INTO l_number_out.
        ENDIF.
        SHIFT l_number_in.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.
    MOVE l_number_out TO p_output.
  ELSE.
    MOVE l_number_in TO p_output.
  ENDIF.

ENDFORM.                    " REMOVE_NON_NUMERIC_CHAR
*&---------------------------------------------------------------------*
*&      Form  REMOVE_NON_DATE_TIME_CHAR
*&---------------------------------------------------------------------*
FORM remove_non_date_time_char
  USING
    VALUE(p_input)
  CHANGING
    p_output.
  DATA:
    l_number_in      TYPE char40,
    l_number_out     TYPE char40,
    allowed_char(37) VALUE '0123456789'.

  MOVE p_input TO l_number_in.

  CLEAR l_number_out.
  CONDENSE l_number_in NO-GAPS.
  TRANSLATE l_number_in TO UPPER CASE.

  IF l_number_in CN allowed_char.
    DO.
      IF l_number_in(1) NE space.
        IF l_number_in(1) CO allowed_char.
          CONCATENATE l_number_out l_number_in(1) INTO l_number_out.
        ENDIF.
        SHIFT l_number_in.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.
    MOVE l_number_out TO p_output.
  ELSE.
    MOVE l_number_in TO p_output.
  ENDIF.

ENDFORM.                    " REMOVE_NON_DATE_TIME_CHAR
*&---------------------------------------------------------------------*
*&      Form  REMOVE_SPECIAL_CHAR1
*&---------------------------------------------------------------------*
FORM remove_special_char1
  USING
    VALUE(p_not_allowed_char)
  CHANGING
    p_char.
  DATA:
    l_char TYPE text100.

* 허용되지 않은 문자의 자리를 없애면서 제거
  MOVE p_char TO l_char.

  IF l_char CA p_not_allowed_char.

    DO.

      IF l_char CA p_not_allowed_char.
        l_char+sy-fdpos(1) = space.
        SHIFT l_char+sy-fdpos BY 1 PLACES.
      ELSE.
        EXIT.
      ENDIF.

    ENDDO.

    MOVE l_char TO p_char.
  ELSE.
    MOVE l_char TO p_char.
  ENDIF.

ENDFORM.                    " REMOVE_SPECIAL_CHAR1
*&---------------------------------------------------------------------*
*&      Form  REMOVE_SPECIAL_CHAR2
*&---------------------------------------------------------------------*
FORM remove_special_char2
  USING
    VALUE(p_not_allowed_char)
  CHANGING
    p_char.
  DATA:
    l_len  TYPE i,
    l_char TYPE text100.

* 허용되지 않은 문자의 자리 뿐만아니라
* 모든 공백을 없애면서 제거
  MOVE p_char TO l_char.

  CONDENSE l_char NO-GAPS.

  l_len = strlen( l_char ).

  IF l_char CA p_not_allowed_char.

    DO l_len TIMES.

      IF l_char CA p_not_allowed_char.
        l_char+sy-fdpos(1) = space.
        SHIFT l_char+sy-fdpos BY 1 PLACES.
      ELSE.
        EXIT.
      ENDIF.

    ENDDO.

    CONDENSE l_char NO-GAPS.

    MOVE l_char TO p_char.
  ELSE.
    MOVE l_char TO p_char.
  ENDIF.

ENDFORM.                    " REMOVE_SPECIAL_CHAR2
*&---------------------------------------------------------------------*
*&      Form  REMOVE_SPECIAL_CHAR3
*&---------------------------------------------------------------------*
FORM remove_special_char3
  USING
    VALUE(p_not_allowed_char)
  CHANGING
    p_char.
  DATA:
    l_char TYPE text100.

* 허용되지 않은 문자의 자리를 공백으로만 바꾸고
* 그 자리는 그대로 두면서 제거

  MOVE p_char TO l_char.

  IF l_char CA p_not_allowed_char.

    DO.

      IF l_char CA p_not_allowed_char.
        l_char+sy-fdpos(1) = space.
      ELSE.
        EXIT.
      ENDIF.

    ENDDO.

    MOVE l_char TO p_char.
  ELSE.
    MOVE l_char TO p_char.
  ENDIF.

ENDFORM.                    " REMOVE_SPECIAL_CHAR3
*&---------------------------------------------------------------------*
*&      Form  REMOVE_SPEC_CHAR_FOR_FILENAME
*&---------------------------------------------------------------------*
FORM remove_spec_char_for_filename
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  p_output = p_input.

  REPLACE ALL OCCURRENCES OF:
    '\' IN p_output WITH ``,
    '/' IN p_output WITH ``,
    ':' IN p_output WITH ``,
    '*' IN p_output WITH ``,
    '?' IN p_output WITH ``,
    '"' IN p_output WITH ``,
    '<' IN p_output WITH ``,
    '>' IN p_output WITH ``,
    '|' IN p_output WITH ``.

ENDFORM.                    " REMOVE_SPEC_CHAR_FOR_FILENAME
*&---------------------------------------------------------------------*
*&      Form  REMAIN_SPECIAL_CHAR
*&---------------------------------------------------------------------*
FORM remain_special_char
  USING
    VALUE(p_allowed_char)
  CHANGING
    p_char.
  DATA:
    l_char_in  TYPE text100,
    l_char_out TYPE text100.

  MOVE p_char TO l_char_in.

  CLEAR l_char_out.
  CONDENSE l_char_in NO-GAPS.
*  TRANSLATE L_CHAR_IN TO UPPER CASE.

  IF l_char_in CN p_allowed_char.
    DO.
      IF l_char_in(1) NE space.
        IF l_char_in(1) CO p_allowed_char.
          CONCATENATE l_char_out l_char_in(1) INTO l_char_out.
        ENDIF.
        SHIFT l_char_in.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.
    MOVE l_char_out TO p_char.
  ELSE.
    MOVE l_char_in TO p_char.
  ENDIF.

ENDFORM.                    " REMAIN_SPECIAL_CHAR
*&---------------------------------------------------------------------*
*&      Form  DATE_CHECK_PLAUSIBILITY
*&---------------------------------------------------------------------*
FORM date_check_plausibility
  USING
    VALUE(p_datum).
  DATA:
    l_datum TYPE sy-datum.

  l_datum = p_datum.

  CALL FUNCTION 'DATE_CHECK_PLAUSIBILITY'
    EXPORTING
      date                      = l_datum
    EXCEPTIONS
      plausibility_check_failed = 1
      OTHERS                    = 2.
*  IF SY-SUBRC <> 0.
*    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO WITH
*      SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.
ENDFORM.                    " DATE_CHECK_PLAUSIBILITY
*&---------------------------------------------------------------------*
*&      Form  READ_TEXT
*&---------------------------------------------------------------------*
FORM read_text
  TABLES
    pt_lines STRUCTURE tline
  USING
    VALUE(p_tdobject) TYPE thead-tdobject
    VALUE(p_tdid) TYPE thead-tdid
    VALUE(p_tdname) TYPE thead-tdname.

  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      client                  = sy-mandt
      id                      = p_tdid
      language                = sy-langu
      name                    = p_tdname
      object                  = p_tdobject
*     ARCHIVE_HANDLE          = 0
*     LOCAL_CAT               = ' '
*   IMPORTING
*     HEADER                  =
    TABLES
      lines                   = pt_lines
    EXCEPTIONS
      id                      = 1
      language                = 2
      name                    = 3
      not_found               = 4
      object                  = 5
      reference_check         = 6
      wrong_access_to_archive = 7
      OTHERS                  = 8.
*  IF SY-SUBRC NE 0.
*    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

ENDFORM.                    " READ_TEXT
*&---------------------------------------------------------------------*
*&      Form  DELETE_TEXT
*&---------------------------------------------------------------------*
FORM delete_text
  USING
    VALUE(p_tdobject) LIKE thead-tdobject
    VALUE(p_tdid) LIKE thead-tdid
    VALUE(p_tdname) LIKE thead-tdname
  CHANGING
    p_subrc TYPE sy-subrc.

  CALL FUNCTION 'DELETE_TEXT'
    EXPORTING
      client    = sy-mandt
      id        = p_tdid
      language  = sy-langu
      name      = p_tdname
      object    = p_tdobject
*     SAVEMODE_DIRECT = ' '
*     TEXTMEMORY_ONLY = ' '
*     LOCAL_CAT = ' '
    EXCEPTIONS
      not_found = 1
      OTHERS    = 2.

  p_subrc = sy-subrc.

ENDFORM.                    " DELETE_TEXT
*&---------------------------------------------------------------------*
*&      Form  SAVE_TEXT
*&---------------------------------------------------------------------*
FORM save_text
  TABLES
    pt_lines STRUCTURE tline
  USING
    VALUE(p_tdobject) LIKE thead-tdobject
    VALUE(p_tdid) LIKE thead-tdid
    VALUE(p_tdname) LIKE thead-tdname
  CHANGING
    p_subrc TYPE sy-subrc.
*  CHECK NOT PT_TXTLINE[] IS INITIAL.
  DATA:
    la_thead LIKE thead.

* SAVE_TEXT
  la_thead-tdobject   = p_tdobject.
  la_thead-tdid       = p_tdid.
  la_thead-tdname     = p_tdname.
  la_thead-tdspras    = sy-langu.

  CALL FUNCTION 'SAVE_TEXT'
    EXPORTING
      client          = sy-mandt
      header          = la_thead
      savemode_direct = 'X'
      insert          = ' '
    IMPORTING
      newheader       = la_thead
    TABLES
      lines           = pt_lines
    EXCEPTIONS
      id              = 1
      language        = 2
      name            = 3
      object          = 4
      OTHERS          = 5.

  p_subrc = sy-subrc.

ENDFORM.                    " SAVE_TEXT
*&---------------------------------------------------------------------*
*&      Form  COMMIT_TEXT
*&---------------------------------------------------------------------*
FORM commit_text
  USING
    VALUE(p_tdobject) LIKE thead-tdobject
    VALUE(p_tdid) LIKE thead-tdid
    VALUE(p_tdname) LIKE thead-tdname.

  CALL FUNCTION 'COMMIT_TEXT'
    EXPORTING
      object          = p_tdobject
      name            = p_tdname
      id              = p_tdid
      language        = sy-langu
      savemode_direct = 'X'.

ENDFORM.                    " COMMIT_TEXT
*&---------------------------------------------------------------------*
*&      Form  CONVERT_TO_LOCAL_CURRENCY_RATE
*&---------------------------------------------------------------------*
FORM convert_to_local_currency_rate
  USING
    VALUE(p_date)
    VALUE(p_famont)
    VALUE(p_fcurr)
    VALUE(p_lcurr)
    VALUE(p_rate)
    VALUE(p_kurst)
  CHANGING
    p_lamont.
  DATA:
    l_ukurs TYPE ukurs_curr.

  l_ukurs = p_rate.


  CALL FUNCTION 'CONVERT_TO_LOCAL_CURRENCY'
    EXPORTING
*     CLIENT           = SY-MANDT
      date             = p_date
      foreign_amount   = p_famont
      foreign_currency = p_fcurr
      local_currency   = p_lcurr
      rate             = l_ukurs
      type_of_rate     = p_kurst
*     READ_TCURR       = 'X'
    IMPORTING
*     EXCHANGE_RATE    =
*     FOREIGN_FACTOR   =
      local_amount     = p_lamont
*     LOCAL_FACTOR     =
*     EXCHANGE_RATEX   =
*     FIXED_RATE       =
*     DERIVED_RATE_TYPE =
    EXCEPTIONS
      no_rate_found    = 1
      overflow         = 2
      no_factors_found = 3
      no_spread_found  = 4
      derived_2_times  = 5
      OTHERS           = 6.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " CONVERT_TO_LOCAL_CURRENCY_RATE
*&---------------------------------------------------------------------*
*&      Form  CONVERT_TO_LOCAL_CURRENCY
*&---------------------------------------------------------------------*
FORM convert_to_local_currency
  USING
    VALUE(p_date)
    VALUE(p_famont)
    VALUE(p_fcurr)
    VALUE(p_lcurr)
    VALUE(p_kurst)
  CHANGING
    p_lamont.

  CALL FUNCTION 'CONVERT_TO_LOCAL_CURRENCY'
    EXPORTING
*     CLIENT           = SY-MANDT
      date             = p_date
      foreign_amount   = p_famont
      foreign_currency = p_fcurr
      local_currency   = p_lcurr
*     RATE             = 0
      type_of_rate     = p_kurst
*     READ_TCURR       = 'X'
    IMPORTING
*     EXCHANGE_RATE    =
*     FOREIGN_FACTOR   =
      local_amount     = p_lamont
*     LOCAL_FACTOR     =
*     EXCHANGE_RATEX   =
*     FIXED_RATE       =
*     DERIVED_RATE_TYPE =
    EXCEPTIONS
      no_rate_found    = 1
      overflow         = 2
      no_factors_found = 3
      no_spread_found  = 4
      derived_2_times  = 5
      OTHERS           = 6.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " CONVERT_TO_LOCAL_CURRENCY
*&---------------------------------------------------------------------*
*&      Form  BAPI_CURRENCY_CONV_TO_EXTERNAL
*&---------------------------------------------------------------------*
FORM bapi_currency_conv_to_external
  USING
    VALUE(p_waers)  "TYPE WAERS
    VALUE(p_amount_internal)
  CHANGING
    p_amount_external.
  DATA:
    l_waers           TYPE waers,
    l_amount_internal TYPE bapicurr-bapicurr,
    l_amount_external TYPE bapicurr-bapicurr.

* 통화키에 따른 SAP금액 => 외부금액필드값으로 환산
  l_waers = p_waers.
  l_amount_internal = p_amount_internal.

  CALL FUNCTION 'BAPI_CURRENCY_CONV_TO_EXTERNAL'
    EXPORTING
      currency        = l_waers
      amount_internal = l_amount_internal
    IMPORTING
      amount_external = l_amount_external.

  p_amount_external = l_amount_external.

ENDFORM.                    " BAPI_CURRENCY_CONV_TO_EXTERNAL
*&---------------------------------------------------------------------*
*&      Form  BAPI_CURRENCY_CONV_TO_INTERNAL
*&---------------------------------------------------------------------*
FORM bapi_currency_conv_to_internal
  USING
    VALUE(p_waers)  "TYPE WAERS
    VALUE(p_amount_external)
  CHANGING
    p_amount_internal.
  DATA:
    l_waers           TYPE waers,
    l_amount_external TYPE bapicurr-bapicurr,
    l_amount_internal TYPE bapicurr-bapicurr.

* 통화키에 따른 외부금액필드값 ==> SAP금액으로 환산
  l_waers = p_waers.
  l_amount_external = p_amount_external.

  CALL FUNCTION 'BAPI_CURRENCY_CONV_TO_INTERNAL'
    EXPORTING
      currency             = l_waers
      amount_external      = l_amount_external
      max_number_of_digits = 23
    IMPORTING
      amount_internal      = l_amount_internal.

  p_amount_internal = l_amount_internal.

ENDFORM.                    " BAPI_CURRENCY_CONV_TO_INTERNAL
*&---------------------------------------------------------------------*
*&      Form  GET_COST_CENTER_GROUP
*&---------------------------------------------------------------------*
FORM get_cost_center_group
  USING
    VALUE(p_kostl) TYPE kostl
    VALUE(p_datum) TYPE sy-datum
  CHANGING
    p_khinr.
  CHECK NOT p_kostl IS INITIAL.

  SELECT SINGLE
    khinr
    INTO p_khinr
    FROM csks
    WHERE kokrs EQ '1000'
      AND kostl EQ p_kostl
      AND datbi GE p_datum
      AND datab LE p_datum.
ENDFORM.                    " GET_COST_CENTER_GROUP
*&---------------------------------------------------------------------*
*&      Form  OWN_LOGICAL_SYSTEM_GET
*&---------------------------------------------------------------------*
FORM own_logical_system_get
  CHANGING
    p_own_logical_system LIKE tbdls-logsys.

  CALL FUNCTION 'OWN_LOGICAL_SYSTEM_GET'
    IMPORTING
      own_logical_system = p_own_logical_system.

ENDFORM.                    " OWN_LOGICAL_SYSTEM_GET
*&---------------------------------------------------------------------*
*&      Form  RZL_SLEEP
*&---------------------------------------------------------------------*
FORM rzl_sleep
  USING
    VALUE(p_seconds).

  CALL FUNCTION 'RZL_SLEEP'
    EXPORTING
      seconds = p_seconds.

ENDFORM.                    " RZL_SLEEP
*&---------------------------------------------------------------------*
*&      Form  PROGRESS_INDICATOR
*&---------------------------------------------------------------------*
FORM progress_indicator
  USING
    VALUE(p_per)
    VALUE(p_msg).

  CHECK sy-batch EQ space.

  CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
    EXPORTING
      percentage = p_per
      text       = p_msg.

ENDFORM.                    " PROGRESS_INDICATOR
*&---------------------------------------------------------------------*
*&      Form  GET_GL_ACCOUNT_TEXT
*&---------------------------------------------------------------------*
FORM get_gl_account_text
  USING
    VALUE(p_bukrs) TYPE bukrs
    VALUE(p_saknr)
  CHANGING
    p_text.

  SELECT SINGLE
    b~txt50
    FROM t001 AS a
      INNER JOIN skat AS b
        ON b~ktopl EQ a~ktopl
    INTO p_text
    WHERE a~bukrs EQ p_bukrs
      AND b~spras EQ sy-langu
      AND b~saknr EQ p_saknr.

ENDFORM.                    " GET_GL_ACCOUNT_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_HBKID_TEXT
*&---------------------------------------------------------------------*
FORM get_hbkid_text
  USING
    VALUE(p_bukrs) TYPE bukrs
    VALUE(p_hbkid) TYPE hbkid
    VALUE(p_hktid) TYPE hktid
  CHANGING
    p_text1.

  SELECT SINGLE
    text1
    FROM t012t
    INTO p_text1
    WHERE spras EQ sy-langu
      AND bukrs EQ p_bukrs
      AND hbkid EQ p_hbkid
      AND hktid EQ p_hktid.

ENDFORM.                    " GET_HBKID_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_COST_ELEMENT_TEXT
*&---------------------------------------------------------------------*
FORM get_cost_element_text
  USING
    VALUE(p_kokrs) TYPE kokrs
    VALUE(p_kstar)
  CHANGING
    p_text.

  SELECT SINGLE
    b~ltext
    FROM tka01 AS a
      INNER JOIN csku AS b
        ON b~ktopl EQ a~ktopl
    INTO p_text
    WHERE a~kokrs EQ p_kokrs
      AND b~spras EQ sy-langu
      AND b~kstar EQ p_kstar.

ENDFORM.                    " GET_COST_ELEMENT_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_ASSET_TEXT
*&---------------------------------------------------------------------*
FORM get_asset_text
  USING
    VALUE(p_bukrs) TYPE bukrs
    VALUE(p_anln1) TYPE anln1
    VALUE(p_anln2) TYPE anln2
  CHANGING
    p_text.

  SELECT SINGLE
    txt50
    FROM anla
    INTO p_text
    WHERE bukrs EQ p_bukrs
      AND anln1 EQ p_anln1
      AND anln2 EQ p_anln2.

ENDFORM.                    " GET_ASSET_TEXT
*&---------------------------------------------------------------------
*&      Form  GET_BANK_NAME
*&---------------------------------------------------------------------
FORM get_bank_name
  USING
    VALUE(p_banks) TYPE banks
    VALUE(p_bankl)
  CHANGING
    p_banka.

* 은행 이름
  SELECT SINGLE
    banka
    INTO p_banka
    FROM bnka
    WHERE banks EQ p_banks
      AND bankl EQ p_bankl.

ENDFORM.                    " GET_BANK_NAME
*&---------------------------------------------------------------------
*&      Form  GET_KTOKKT
*&---------------------------------------------------------------------
FORM get_ktokkt
  USING
    VALUE(p_ktokk)
  CHANGING
    p_txt30.

* 공급업체 계정그룹명
  SELECT SINGLE
    txt30
    INTO p_txt30
    FROM t077y
    WHERE spras EQ sy-langu
      AND ktokk EQ p_ktokk.

ENDFORM.                    " GET_KTOKKT
*&---------------------------------------------------------------------
*&      Form  GET_ZLSCHT
*&---------------------------------------------------------------------
FORM get_zlscht
  USING
    VALUE(p_zlsch)
  CHANGING
    p_text1.

* 지급방법내역
  SELECT SINGLE
    text1
    INTO p_text1
    FROM t042z
    WHERE land1 EQ zca01_land1_kr
      AND zlsch EQ p_zlsch.

ENDFORM.                    " GET_ZLSCHT
*&---------------------------------------------------------------------
*&      Form  GET_ZLSPRT
*&---------------------------------------------------------------------
FORM get_zlsprt
  USING
    VALUE(p_zahls)
  CHANGING
    p_textl.
  CHECK p_zahls IS NOT INITIAL.

* 지급방법명
  SELECT SINGLE
    textl
    INTO p_textl
    FROM t008t
    WHERE spras EQ sy-langu
      AND zahls EQ p_zahls.

ENDFORM.                    " GET_ZLSPRT
*&---------------------------------------------------------------------
*&      Form  GET_TCODE_TEXT
*&---------------------------------------------------------------------
FORM get_tcode_text
  USING
    VALUE(p_tcode)
  CHANGING
    p_ttext.

* 트랜잭션 텍스트
  SELECT SINGLE
    ttext
    INTO p_ttext
    FROM tstct
    WHERE sprsl EQ sy-langu
      AND tcode EQ p_tcode.

ENDFORM.                    " GET_TCODE_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_BLART
*&---------------------------------------------------------------------*
FORM get_blart
  USING
    VALUE(p_bukrs)
    VALUE(p_vblnr)
    VALUE(p_gjahr)
  CHANGING
    p_blart TYPE blart.

  SELECT SINGLE
    blart
    FROM bkpf
    INTO p_blart
    WHERE bukrs EQ p_bukrs
      AND belnr EQ p_vblnr
      AND gjahr EQ p_gjahr.

ENDFORM.                    " GET_BLART
*&---------------------------------------------------------------------*
*&      Form  GET_BLARTT
*&---------------------------------------------------------------------*
FORM get_blartt
  USING
    VALUE(p_blart)
  CHANGING
    p_ltext.

  SELECT SINGLE
    ltext
    FROM t003t
    INTO p_ltext
    WHERE blart EQ p_blart
      AND spras EQ sy-langu.

ENDFORM.                    " GET_BLARTT
*&---------------------------------------------------------------------*
*&      Form  GET_FKARTT
*&---------------------------------------------------------------------*
FORM get_fkartt
  USING
    VALUE(p_fkart)
  CHANGING
    p_vtext.

  SELECT SINGLE
    vtext
    FROM tvfkt
    INTO p_vtext
    WHERE fkart EQ p_fkart
      AND spras EQ sy-langu.

ENDFORM.                    " GET_FKARTT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_PROGRAM_SOURCE_CODE
*&---------------------------------------------------------------------*
FORM display_program_source_code
  USING
    VALUE(p_pgmname).
  DATA:
    lt_bdcdata LIKE bdcdata OCCURS 10,
    ls_options TYPE ctu_params.

  CHECK p_pgmname NE space.

* OPTION
  ls_options-dismode = 'E'.
  ls_options-updmode = 'S'.
  ls_options-defsize = 'X'.

  PERFORM append_bdc_data TABLES lt_bdcdata USING:
*   ABAP Editor:초기화면
    'X'  'SAPLWBABAP'      '0100',
    ' '  'RS38M-PROGRAMM'  p_pgmname,   "프로그램명
    ' '  'RS38M-FUNC_EDIT' 'X',         "소스코드
    ' '  'BDC_OKCODE'      '=SHOP'.

  CALL TRANSACTION 'SE38'
    USING    lt_bdcdata
    OPTIONS  FROM ls_options.

ENDFORM.                    " DISPLAY_PROGRAM_SOURCE_CODE
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DICTIONARY_TABLE
*&---------------------------------------------------------------------*
FORM display_dictionary_table
  USING
    VALUE(p_tabname).
  CHECK p_tabname NE space.

  DATA:
    lt_bdcdata LIKE bdcdata OCCURS 10,
    ls_options TYPE ctu_params.

* OPTION
  ls_options-dismode = 'E'.
  ls_options-updmode = 'S'.
  ls_options-defsize = 'X'.


  PERFORM append_bdc_data TABLES lt_bdcdata USING:
*   Dictionary Object:초기화면
    'X'  'SAPMSRD0'        '0102',
    ' '  'RSRD1-TBMA'      'X',   "테이블 선택
    ' '  'RSRD1-TBMA_VAL'  p_tabname,  "테이블명
    ' '  'BDC_OKCODE'      '=SHOW'.

  CALL TRANSACTION 'SE11'
    USING lt_bdcdata
    OPTIONS FROM ls_options.

ENDFORM.                    " DISPLAY_DICTIONARY_TABLE
*&---------------------------------------------------------------------*
*&      Form  GET_WBS_ELEMENT_TEXT
*&---------------------------------------------------------------------*
FORM get_wbs_element_text
  USING
    VALUE(p_posid)
  CHANGING
    p_post1.

  SELECT SINGLE
    post1
    FROM prps
    INTO p_post1
    WHERE posid EQ p_posid.

ENDFORM.                    " GET_WBS_ELEMENT_TEXT
*---------------------------------------------------------------------*
*       FORM CONVERT_TO_WBS_ELEMENT                                   *
*---------------------------------------------------------------------*
FORM convert_to_wbs_element
  USING
    VALUE(p_pspnr) TYPE ps_posnr
  CHANGING
    p_posid TYPE ps_posid.

  SELECT SINGLE
    posid
    FROM prps
    INTO p_posid
    WHERE pspnr EQ p_pspnr.

ENDFORM.                    " CONVERT_TO_WBS_ELEMENT
*---------------------------------------------------------------------*
*       FORM CONVERT_TO_ORG_WBS_ELEMENT                               *
*---------------------------------------------------------------------*
FORM convert_to_org_wbs_element
  USING
    VALUE(p_posid) TYPE ps_posid
  CHANGING
    p_pspnr TYPE ps_posnr.

  SELECT SINGLE
    pspnr
    FROM prps
    INTO p_pspnr
    WHERE posid EQ p_posid.

ENDFORM.                    " CONVERT_TO_ORG_WBS_ELEMENT
*&---------------------------------------------------------------------*
*&      Form  COST_CENTER_TEXT
*&---------------------------------------------------------------------*
FORM cost_center_text
  USING
    VALUE(p_kostl) TYPE kostl
    VALUE(p_datum) TYPE sy-datum
  CHANGING
    p_ltext.

  SELECT SINGLE
    b~ltext
    FROM csks AS a
      INNER JOIN cskt AS b
        ON b~kokrs EQ a~kokrs AND
           b~kostl EQ a~kostl AND
           b~datbi EQ a~datbi
    INTO p_ltext
    WHERE b~spras EQ sy-langu
      AND a~kokrs EQ '1000'
      AND a~kostl EQ p_kostl
      AND a~datbi GE p_datum
      AND a~datab LE p_datum.

ENDFORM.                    " COST_CENTER_TEXT
*&---------------------------------------------------------------------*
*&      Form  ENQUEUE_READ
*&---------------------------------------------------------------------*
FORM enqueue_read
  TABLES
    pt_enq STRUCTURE seqg3
  USING
    VALUE(p_gname) TYPE seqg3-gname
    VALUE(p_garg) TYPE seqg3-garg
  CHANGING
    p_number TYPE sy-tabix.
  DATA:
    l_subrc TYPE sy-subrc,
    lt_enq  LIKE seqg3 OCCURS 0.

  CALL FUNCTION 'ENQUEUE_READ'
    EXPORTING
      gclient               = sy-mandt
      gname                 = p_gname
      garg                  = p_garg
      guname                = ' '
*     LOCAL                 = ' '
    IMPORTING
      number                = p_number
      subrc                 = l_subrc
    TABLES
      enq                   = pt_enq
    EXCEPTIONS
      communication_failure = 1
      system_failure        = 2
      OTHERS                = 3.

ENDFORM.                    " ENQUEUE_READ
*&---------------------------------------------------------------------*
*&      Form  GET_MOVEMENT_TYPE_TEXT
*&---------------------------------------------------------------------*
FORM get_movement_type_text
  USING
    VALUE(p_bwart) TYPE bwart
  CHANGING
    p_text.

  SELECT SINGLE
    btext
    FROM t156t
    INTO p_text
    WHERE spras EQ sy-langu
      AND bwart EQ p_bwart.

ENDFORM.                    " GET_MOVEMENT_TYPE_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_MOVEMENT_TYPE_TEXT_X
*&---------------------------------------------------------------------*
FORM get_movement_type_text_x
  USING
    VALUE(p_tcode)
    VALUE(p_bwart) TYPE bwart
    VALUE(p_sobkz) TYPE sobkz
  CHANGING
    p_text.

  SELECT SINGLE
    htext
    FROM t157h
    INTO p_text
    WHERE spras EQ sy-langu
      AND tcode EQ p_tcode
      AND bwart EQ p_bwart
      AND sobkz EQ p_sobkz.

ENDFORM.                    " GET_MOVEMENT_TYPE_TEXT_X
*&---------------------------------------------------------------------*
*&      Form  GET_BUKRS_TEXT
*&---------------------------------------------------------------------*
FORM get_bukrs_text
  USING
    VALUE(p_bukrs) TYPE bukrs
  CHANGING
    p_text.

  SELECT SINGLE
    butxt
    FROM t001
    INTO p_text
    WHERE bukrs EQ p_bukrs.

ENDFORM.                    " GET_BUKRS_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_ORDER_TEXT
*&---------------------------------------------------------------------*
FORM get_order_text
  USING
    VALUE(p_aufnr) TYPE aufnr
  CHANGING
    p_text.
  CHECK NOT p_aufnr IS INITIAL.

  SELECT SINGLE
    ktext
    FROM aufk
    INTO p_text
    WHERE aufnr EQ p_aufnr.

ENDFORM.                    " GET_ORDER_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_VENDOR_NAME
*&---------------------------------------------------------------------*
FORM get_vendor_name
  USING
    VALUE(p_lifnr) TYPE lifnr
  CHANGING
    p_name.

  SELECT SINGLE
    name1
    FROM lfa1
    INTO p_name
    WHERE lifnr EQ p_lifnr.

ENDFORM.                    " GET_VENDOR_NAME
*&---------------------------------------------------------------------*
*&      Form  CO_ZK_TEXTKEY_CAUFV
*&---------------------------------------------------------------------*
FORM co_zk_textkey_caufv
  USING
    VALUE(p_aufnr) TYPE aufnr
  CHANGING
    p_tdname TYPE tdobname.

  CALL FUNCTION 'CO_ZK_TEXTKEY_CAUFV'
    EXPORTING
      aufnr = p_aufnr
    IMPORTING
      ltsch = p_tdname.

ENDFORM.                    " CO_ZK_TEXTKEY_CAUFV
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ORDER
*&---------------------------------------------------------------------*
FORM display_order
  USING
    VALUE(p_aufnr).

  IF p_aufnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '오더번호가 없습니다.'.
  ELSE.
    SET PARAMETER ID 'ANR' FIELD p_aufnr.
    CALL TRANSACTION 'IW33' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_ORDER
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_WO_CONFIRM
*&---------------------------------------------------------------------*
FORM display_wo_confirm
  USING
    VALUE(p_aufnr)
    VALUE(p_vornr)
    VALUE(p_rueck)
    VALUE(p_rmzhl).

  IF p_aufnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '오더번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'ANR' FIELD p_aufnr.
    SET PARAMETER ID 'VGN' FIELD p_vornr.
    SET PARAMETER ID 'RCK' FIELD p_rueck.
    SET PARAMETER ID 'RZL' FIELD p_rmzhl.
    CALL TRANSACTION 'IW43' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_WO_CONFIRM
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_NOTIFICATION
*&---------------------------------------------------------------------*
FORM display_notification
  USING
    VALUE(p_qmnum).

  IF p_qmnum IS INITIAL.
    MESSAGE s000(zca00) WITH
      '통지번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'IQM' FIELD p_qmnum.
    CALL TRANSACTION 'IW23' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_NOTIFICATION
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_MATERIAL
*&---------------------------------------------------------------------*
FORM display_material
  USING
    VALUE(p_matnr).

  IF p_matnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '자재번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'MXX' FIELD 'K'.
    SET PARAMETER ID 'MAT' FIELD p_matnr.
    CALL TRANSACTION 'MM03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_MATERIAL
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_SERVICE
*&---------------------------------------------------------------------*
FORM display_service
  USING
    VALUE(p_asnum).

  IF p_asnum IS INITIAL.
    MESSAGE s000(zca00) WITH
      '서비스번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'ASN' FIELD p_asnum.
    CALL TRANSACTION 'AC03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_SERVICE
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_WORK_CENTER
*&---------------------------------------------------------------------*
FORM display_work_center
  USING
    VALUE(p_arbpl)
    VALUE(p_werks).

  IF p_arbpl IS INITIAL.
    MESSAGE s000(zca00) WITH
      '작업장이 입력되지 않았습니다.'.
  ELSEIF p_werks IS INITIAL.
    MESSAGE s000(zca00) WITH
      '플랜트가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'WRK' FIELD p_werks.
    SET PARAMETER ID 'AGR' FIELD p_arbpl.
    CALL TRANSACTION 'CR03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_WORK_CENTER
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_FUNC_LOCATION
*&---------------------------------------------------------------------*
FORM display_func_location
  USING
    VALUE(p_tplnr).

  IF p_tplnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '기능위치번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'IFL' FIELD p_tplnr.
    CALL TRANSACTION 'IL03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_FUNC_LOCATION
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_EQUIPMENT
*&---------------------------------------------------------------------*
FORM display_equipment
  USING
    VALUE(p_equnr).

  IF p_equnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '설비번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'EQN' FIELD p_equnr.
    CALL TRANSACTION 'IE03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_EQUIPMENT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_MATERIAL_BOM
*&---------------------------------------------------------------------*
FORM display_material_bom
  USING
    VALUE(p_matnr)
    VALUE(p_werks)
    VALUE(p_stlan).

  IF p_matnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '자재번호가 입력되지 않았습니다.'.
  ELSEIF p_werks IS INITIAL.
    MESSAGE s000(zca00) WITH
      'P_STLAN가 입력되지 않았습니다.'.
  ELSEIF p_stlan IS INITIAL.
    MESSAGE s000(zca00) WITH
      'BOM 용도가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'MAT' FIELD p_matnr.
    SET PARAMETER ID 'WRK' FIELD p_werks.
    SET PARAMETER ID 'CSV' FIELD p_stlan.
    CALL TRANSACTION 'CS03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_MATERIAL_BOM
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_EQUIPMENT_BOM
*&---------------------------------------------------------------------*
FORM display_equipment_bom
  USING
    VALUE(p_equnr)
    VALUE(p_werks).
  DATA:
    l_werks TYPE werks_d.
*
*  IF P_EQUNR IS INITIAL.
*    MESSAGE S000(ZCA00) WITH
*      '설비번호가 입력되지 않았습니다.'.
*  ELSE.
*    L_WERKS = P_WERKS.
*
*    SET PARAMETER ID 'EQN' FIELD P_EQUNR.
*    SET PARAMETER ID 'WRK' FIELD P_WERKS.
*    SET PARAMETER ID 'CSV' FIELD ZCA01_STLAN_4.
*    CALL TRANSACTION 'IB03' AND SKIP FIRST SCREEN.
*  ENDIF.

ENDFORM.                    " DISPLAY_EQUIPMENT_BOM
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_COST_CENTER
*&---------------------------------------------------------------------*
FORM display_cost_center
  USING
    VALUE(p_kostl).

  IF p_kostl IS INITIAL.
    MESSAGE s000(zca00) WITH
      '코스트센터번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'KOS' FIELD p_kostl.
    CALL TRANSACTION 'KS03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_COST_CENTER
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_FI_ACCOUNT
*&---------------------------------------------------------------------*
FORM display_fi_account
  USING
    VALUE(p_saknr)
    VALUE(p_bukrs).

  IF p_saknr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '계정번호가 입력되지 않았습니다.'.
    RETURN.
  ELSEIF p_bukrs IS INITIAL.
    MESSAGE s000(zca00) WITH
      '회사코드가 입력되지 않았습니다.'.
    RETURN.
  ELSE.
    SET PARAMETER ID 'SAK' FIELD p_saknr.
    SET PARAMETER ID 'BUK' FIELD p_bukrs.
    CALL TRANSACTION 'FS03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_FI_ACCOUNT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_BUSINESS_PARTNER
*&---------------------------------------------------------------------*
FORM display_business_partner
  USING
    VALUE(p_partner).

  IF p_partner IS INITIAL.
    MESSAGE s000(zca00) WITH
      '비즈니스 파트너 번호가 입력되지 않았습니다.'.
    RETURN.
  ELSE.
    SET PARAMETER ID 'BPA' FIELD p_partner.
    CALL TRANSACTION 'BUP3' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_BUSINESS_PARTNER
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ASSET
*&---------------------------------------------------------------------*
FORM display_asset
  USING
    VALUE(p_anln1)
    VALUE(p_anln2)
    VALUE(p_bukrs).

  IF p_anln1 IS INITIAL.
    MESSAGE s000(zca00) WITH
      '주요자산번호가 입력되지 않았습니다.'.
  ELSEIF p_bukrs IS INITIAL.
    MESSAGE s000(zca00) WITH
      '회사코드가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'AN1' FIELD p_anln1.
    SET PARAMETER ID 'AN2' FIELD p_anln2.
    SET PARAMETER ID 'BUK' FIELD p_bukrs.
    CALL TRANSACTION 'AS03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_ASSET
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_COST_ELEMENT
*&---------------------------------------------------------------------*
FORM display_cost_element
  USING
    VALUE(p_kokrs)
    VALUE(p_kstar).

  IF p_kokrs IS INITIAL.
    MESSAGE s000(zca00) WITH
      '관리회계영역이 입력되지 않았습니다.'.
  ELSEIF p_kstar IS INITIAL.
    MESSAGE s000(zca00) WITH
      '원가요소번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'CAC' FIELD p_kokrs.
    SET PARAMETER ID 'KAT' FIELD p_kstar.
    CALL TRANSACTION 'KA03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_COST_ELEMENT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_PROFIT_CENTER
*&---------------------------------------------------------------------*
FORM display_profit_center
  USING
    VALUE(p_prctr).

  IF p_prctr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '손익센터번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'PRC' FIELD p_prctr.
    CALL TRANSACTION 'KE53' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_PROFIT_CENTER
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_WBS_ELEMENT
*&---------------------------------------------------------------------*
FORM display_wbs_element
  USING
    VALUE(p_posid).

  IF p_posid IS INITIAL.
    MESSAGE s000(zca00) WITH
      'WBS요소가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'PSP' FIELD space.
    SET PARAMETER ID 'PRO' FIELD p_posid.
    CALL TRANSACTION 'CJ13' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_WBS_ELEMENT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_RESERVATION
*&---------------------------------------------------------------------*
FORM display_reservation
  USING
    VALUE(p_rsnum).

  IF p_rsnum IS INITIAL.
    MESSAGE s000(zca00) WITH
      '예약번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'RES' FIELD p_rsnum.
    CALL TRANSACTION 'MB23' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_RESERVATION
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_BATCH
*&---------------------------------------------------------------------*
FORM display_batch
  USING
    VALUE(p_matnr)
    VALUE(p_werks)
    VALUE(p_charg).

  IF p_matnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '자재번호가 입력되지 않았습니다.'.
  ELSEIF p_werks IS INITIAL.
    MESSAGE s000(zca00) WITH
      '플랜트가 입력되지 않았습니다.'.
  ELSEIF p_charg IS INITIAL.
    MESSAGE s000(zca00) WITH
      '배치번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'MAT' FIELD p_matnr.
    SET PARAMETER ID 'WRK' FIELD p_werks.
    SET PARAMETER ID 'CHA' FIELD p_charg.
    CALL TRANSACTION 'MSC3N' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_BATCH
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_MATERIAL_DOC
*&---------------------------------------------------------------------*
FORM display_material_doc
  USING
    VALUE(p_mblnr)
    VALUE(p_mjahr).

  IF p_mblnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '자재문서번호가 입력되지 않았습니다.'.
    RETURN.
  ELSEIF p_mjahr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '자재문서연도가 입력되지 않았습니다.'.
    RETURN.
  ENDIF.

  CALL FUNCTION 'MIGO_DIALOG'
    EXPORTING
      i_action            = 'A04'
      i_refdoc            = 'R02'
      i_notree            = 'X'
      i_no_auth_check     = ' '
      i_deadend           = 'X'
      i_skip_first_screen = 'X'
      i_okcode            = 'OK_GO'
      i_mblnr             = p_mblnr
      i_mjahr             = p_mjahr.

*--------------------*
* 폐기됨
*--------------------*
*  IF P_MBLNR IS INITIAL.
*    MESSAGE S000(ZCA00) WITH
*      '자재문서번호가 입력되지 않았습니다.'.
*  ELSEIF P_MJAHR IS INITIAL.
*    MESSAGE S000(ZCA00) WITH
*      '자재문서연도가 입력되지 않았습니다.'.
*  ELSE.
*    SET PARAMETER ID 'MBN' FIELD P_MBLNR.
*    SET PARAMETER ID 'MJA' FIELD P_MJAHR.
*    CALL TRANSACTION 'MB03' AND SKIP FIRST SCREEN.
*  ENDIF.

ENDFORM.                    " DISPLAY_MATERIAL_DOC
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_FI_DOCUMENT
*&---------------------------------------------------------------------*
FORM display_fi_document
  USING
    VALUE(p_belnr)
    VALUE(p_bukrs)
    VALUE(p_gjahr).

  IF p_belnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '전표번호가 입력되지 않았습니다.'.
  ELSEIF p_bukrs IS INITIAL.
    MESSAGE s000(zca00) WITH
      '회사코드가 입력되지 않았습니다.'.
  ELSEIF p_gjahr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '회계연도가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'BLN'  FIELD p_belnr.
    SET PARAMETER ID 'BUK'  FIELD p_bukrs.
    SET PARAMETER ID 'GJR'  FIELD p_gjahr.
    CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_FI_DOCUMENT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_INVOICE_DOC
*&---------------------------------------------------------------------*
FORM display_invoice_doc
  USING
    VALUE(p_belnr)
    VALUE(p_gjahr).

  IF p_belnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '송장문서번호가 입력되지 않았습니다.'.
  ELSEIF p_gjahr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '송장문서연도가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'RBN' FIELD p_belnr.
    SET PARAMETER ID 'GJR' FIELD p_gjahr.
    CALL TRANSACTION 'MIR4' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_INVOICE_DOC
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_PURCHASE_ORDER
*&---------------------------------------------------------------------*
FORM display_purchase_order
  USING
    VALUE(p_ebeln).

  IF p_ebeln IS INITIAL.
    MESSAGE s000(zca00) WITH
      '구매오더번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'BES' FIELD p_ebeln.
    CALL TRANSACTION 'ME23N' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_PURCHASE_ORDER
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_PURCHASE_REQUISITION
*&---------------------------------------------------------------------*
FORM display_purchase_requisition
  USING
    VALUE(p_banfn).

  IF p_banfn IS INITIAL.
    MESSAGE s000(zca00) WITH
      '구매요청번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'BAN' FIELD p_banfn.
    CALL TRANSACTION 'ME53N' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_PURCHASE_REQUISITION
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_OUTLINE_AGREEMENT
*&---------------------------------------------------------------------*
FORM display_outline_agreement
  USING
    VALUE(p_evrtn).

  IF p_evrtn IS INITIAL.
    MESSAGE s000(zca00) WITH
      '계약번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'VRT' FIELD p_evrtn.
    CALL TRANSACTION 'ME33' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_OUTLINE_AGREEMENT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_SERVICE_ENTRY
*&---------------------------------------------------------------------*
FORM display_service_entry
  USING
    VALUE(p_lblni).

  IF p_lblni IS INITIAL.
    MESSAGE s000(zca00) WITH
      '서비스엔트리번호가 입력되지 않았습니다.'.
  ELSE.
    SET PARAMETER ID 'BES' FIELD ' '.
    SET PARAMETER ID 'LBL' FIELD p_lblni.
    SET PARAMETER ID 'LBD' FIELD 'X'.
    CALL TRANSACTION 'ML82' AND SKIP FIRST SCREEN.
  ENDIF.

ENDFORM.                    " DISPLAY_SERVICE_ENTRY
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_VENDOR
*&---------------------------------------------------------------------*
FORM display_vendor
  USING
    VALUE(p_lifnr)
    VALUE(p_bukrs)
    VALUE(p_ekorg).
  DATA:
    l_auswl(50).             " Parameter 선택바

  IF p_lifnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '구매처코드가 입력되지 않았습니다.'.

  ELSEIF p_lifnr IS NOT INITIAL AND
         p_bukrs IS INITIAL AND
         p_ekorg IS INITIAL.
    l_auswl = '/110/120/130/380'.
    SET PARAMETER ID 'LIF' FIELD p_lifnr.
    SET PARAMETER ID 'EKO' FIELD p_ekorg.
    CALL TRANSACTION 'MK03' AND SKIP FIRST SCREEN.

  ELSEIF p_lifnr IS NOT INITIAL AND
         p_bukrs IS NOT INITIAL AND
         p_ekorg IS INITIAL.
    l_auswl = '/110/120/130/380/210/215/220/610'.
    SET PARAMETER ID 'LIF' FIELD p_lifnr.
    SET PARAMETER ID 'BUK' FIELD p_bukrs.
    SET PARAMETER ID 'KDY' FIELD l_auswl.
    CALL TRANSACTION 'FK03' AND SKIP FIRST SCREEN.

  ELSEIF p_lifnr IS NOT INITIAL AND
         p_bukrs IS INITIAL AND
         p_ekorg IS NOT INITIAL.
    l_auswl = '/110/120/130/380/310/320'.
    SET PARAMETER ID 'LIF' FIELD p_lifnr.
    SET PARAMETER ID 'EKO' FIELD p_ekorg.
    SET PARAMETER ID 'KDY' FIELD l_auswl.
    CALL TRANSACTION 'MK03' AND SKIP FIRST SCREEN.

  ELSEIF p_lifnr IS NOT INITIAL AND
         p_bukrs IS NOT INITIAL AND
         p_ekorg IS NOT INITIAL.
    l_auswl = '/110/120/130/380/210/215/220/610/310/320'.
    SET PARAMETER ID 'LIF' FIELD p_lifnr.
    SET PARAMETER ID 'BUK' FIELD p_bukrs.
    SET PARAMETER ID 'EKO' FIELD p_ekorg.
    SET PARAMETER ID 'KDY' FIELD l_auswl.
    CALL TRANSACTION 'XK03' AND SKIP FIRST SCREEN.

  ENDIF.

* Parameter ID 'KDY' 선택값
* 일반 데이터
*   110 주소
*   120 제어
*   130 지급거래
*   380 담당자
* 회사 코드 데이터
*   210 회계정보
*   215 지급거래
*   220 통지서
*   610 원천세
* 구매_조직_데이터
*   310 구매데이터
*   320 파트너역할

ENDFORM.                    " DISPLAY_VENDOR
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_CUSTOMER
*&---------------------------------------------------------------------*
FORM display_customer
  USING
    VALUE(p_kunnr)
    VALUE(p_bukrs)
    VALUE(p_vkorg).

  IF p_kunnr IS INITIAL.
    MESSAGE s000(zca00) WITH
      '고객코드가 입력되지 않았습니다.'.

  ELSEIF p_kunnr IS NOT INITIAL AND
         p_bukrs IS INITIAL AND
         p_vkorg IS INITIAL.
    SET PARAMETER ID 'KUN' FIELD p_kunnr.
    SET PARAMETER ID 'VKO' FIELD p_vkorg.
    CALL TRANSACTION 'VD03' AND SKIP FIRST SCREEN.

  ELSEIF p_kunnr IS NOT INITIAL AND
         p_bukrs IS NOT INITIAL AND
         p_vkorg IS INITIAL.
    SET PARAMETER ID 'KUN' FIELD p_kunnr.
    SET PARAMETER ID 'BUK' FIELD p_bukrs.
    CALL TRANSACTION 'FD03' AND SKIP FIRST SCREEN.

  ELSEIF p_kunnr IS NOT INITIAL AND
         p_bukrs IS INITIAL AND
         p_vkorg IS NOT INITIAL.
    SET PARAMETER ID 'KUN' FIELD p_kunnr.
    SET PARAMETER ID 'VKO' FIELD p_vkorg.
    CALL TRANSACTION 'VD03' AND SKIP FIRST SCREEN.

  ELSEIF p_kunnr IS NOT INITIAL AND
         p_bukrs IS NOT INITIAL AND
         p_vkorg IS NOT INITIAL.
    SET PARAMETER ID 'KUN' FIELD p_kunnr.
    SET PARAMETER ID 'BUK' FIELD p_bukrs.
    SET PARAMETER ID 'VKO' FIELD p_vkorg.
    CALL TRANSACTION 'XD03' AND SKIP FIRST SCREEN.

  ENDIF.

ENDFORM.                    " DISPLAY_CUSTOMER
*&---------------------------------------------------------------------*
*&      Form  SUSR_SHOW_USER_DETAILS
*&---------------------------------------------------------------------*
FORM susr_show_user_details
  USING
    VALUE(p_uname).
  DATA:
    l_bname LIKE usr03-bname.

  l_bname = p_uname.

  CALL FUNCTION 'SUSR_SHOW_USER_DETAILS'
    EXPORTING
      bname = l_bname.

ENDFORM.                    " SUSR_SHOW_USER_DETAILS
*&---------------------------------------------------------------------*
*&      Form  BAPI_TRANSACTION_ROLLBACK
*&---------------------------------------------------------------------*
FORM bapi_transaction_rollback .

  CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.


ENDFORM.                    " BAPI_TRANSACTION_ROLLBACK
*&---------------------------------------------------------------------*
*&      Form  BAPI_TRANSACTION_COMMIT
*&---------------------------------------------------------------------*
FORM bapi_transaction_commit.

  CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
    EXPORTING
      wait = 'X'
*   IMPORTING
*     RETURN        =
    .

ENDFORM.                    " BAPI_TRANSACTION_COMMIT
*&---------------------------------------------------------------------*
*&      Form  DATE_CONVERT_TO_FACTORYDATE
*&---------------------------------------------------------------------*
FORM date_convert_to_factorydate
  USING
    VALUE(p_corr_opt)
    VALUE(p_date_i)
    VALUE(p_fc_cald_id)
  CHANGING
    p_date_o
    p_fac_date
    p_workday_ind.

  CALL FUNCTION 'DATE_CONVERT_TO_FACTORYDATE'
    EXPORTING
      correct_option               = p_corr_opt
      date                         = p_date_i
      factory_calendar_id          = p_fc_cald_id
    IMPORTING
      date                         = p_date_o
      factorydate                  = p_fac_date
      workingday_indicator         = p_workday_ind
    EXCEPTIONS
      calendar_buffer_not_loadable = 1
      correct_option_invalid       = 2
      date_after_range             = 3
      date_before_range            = 4
      date_invalid                 = 5
      factory_calendar_not_found   = 6
      OTHERS                       = 7.
  IF sy-subrc NE  0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " DATE_CONVERT_TO_FACTORYDATE
*&---------------------------------------------------------------------*
*&      Form  DATE_COMPUTE_DAY
*&---------------------------------------------------------------------*
FORM date_compute_day
  USING
    VALUE(p_date)
  CHANGING
    p_day.

  "1" Monday
  "2" Tuesday
  "3" Wednesday
  "4" Thursday
  "5" Friday
  "6" Saturday
  "7" Sunday

  CALL FUNCTION 'DATE_COMPUTE_DAY'
    EXPORTING
      date = p_date
    IMPORTING
      day  = p_day.

ENDFORM.                    " DATE_COMPUTE_DAY
*&---------------------------------------------------------------------*
*&      Form  HOLIDAY_CHECK_AND_GET_INFO
*&---------------------------------------------------------------------*
FORM holiday_check_and_get_info
  USING
    VALUE(p_date)
  CHANGING
    p_holiday_found.

  CALL FUNCTION 'HOLIDAY_CHECK_AND_GET_INFO'
    EXPORTING
      date                = p_date
      holiday_calendar_id = zca01_calid_kr
*     WITH_HOLIDAY_ATTRIBUTES  = ' '
    IMPORTING
      holiday_found       = p_holiday_found.

*  IF SY-SUBRC <> 0.
**Implement suitable error handling here
*  ENDIF.

ENDFORM.                    " HOLIDAY_CHECK_AND_GET_INFO
*&---------------------------------------------------------------------*
*&      Form  RH_GET_DATE_DAYNAME
*&---------------------------------------------------------------------*
FORM rh_get_date_dayname
  USING
    VALUE(p_date)
    VALUE(p_calid)
  CHANGING
    p_daynr
    p_daytxt
    p_dayfree.

  CALL FUNCTION 'RH_GET_DATE_DAYNAME'
    EXPORTING
      langu   = sy-langu
      date    = p_date
      calid   = p_calid
    IMPORTING
      daynr   = p_daynr
      daytxt  = p_daytxt
      dayfree = p_dayfree.
*   EXCEPTIONS
*     NO_LANGU                  = 1
*     NO_DATE                   = 2
*     NO_DAYTXT_FOR_LANGU       = 3
*     INVALID_DATE              = 4
*     OTHERS                    = 5

  IF sy-subrc <> 0.
*   Implement suitable error handling here
  ENDIF.

ENDFORM.                    " RH_GET_DATE_DAYNAME
*&---------------------------------------------------------------------*
*&      Form  MONTH_PLUS_DETERMINE
*&---------------------------------------------------------------------*
FORM month_plus_determine
  USING
    VALUE(p_months)
    VALUE(p_date)
  CHANGING
    p_sdate.

  CALL FUNCTION 'MONTH_PLUS_DETERMINE'
    EXPORTING
      months  = p_months
      olddate = p_date
    IMPORTING
      newdate = p_sdate.

ENDFORM.                    " MONTH_PLUS_DETERMINE
*&---------------------------------------------------------------------*
*&      Form  RP_LAST_DAY_OF_MONTHS
*&---------------------------------------------------------------------*
FORM rp_last_day_of_months
  USING
    VALUE(p_input)
  CHANGING
    p_output.

  CALL FUNCTION 'RP_LAST_DAY_OF_MONTHS'
    EXPORTING
      day_in            = p_input
    IMPORTING
      last_day_of_month = p_output.

ENDFORM.                    " RP_LAST_DAY_OF_MONTHS
*&---------------------------------------------------------------------*
*&      Form  DOUBLE_CLICK_COM
*&---------------------------------------------------------------------*
FORM double_click_com
  USING
    VALUE(p_struname)
    VALUE(p_fieldname)
    VALUE(ps_data)
  CHANGING
    p_not_found.
  DATA:
    l_domname  TYPE domname,
    l_rollname TYPE rollname.
  FIELD-SYMBOLS:
    <lfs_fieldvalue> TYPE any,
    <lfs_bukrs>      TYPE bukrs,
    <lfs_gjahr>      TYPE gjahr,
    <lfs_posid>      TYPE ps_posid,
    <lfs_anln1>      TYPE anln1,
    <lfs_anln2>      TYPE anln2,
    <lfs_ekorg>      TYPE ekorg,
    <lfs_vkorg>      TYPE vkorg,
    <lfs_uname>      TYPE sy-uname,
    <lfs_kokrs>      TYPE kokrs.

* Domain
  PERFORM get_domname_n_rollname
    USING
      p_struname
      p_fieldname
    CHANGING
      l_domname
      l_rollname
      p_not_found.

  ASSIGN COMPONENT
    p_fieldname OF STRUCTURE ps_data TO <lfs_fieldvalue>.

*  먼저 Domain으로 확인

  CASE l_domname.

    WHEN 'PS_POSID'.  "WBS
*     WBS정보 조회
      PERFORM display_wbs_element
        USING
          <lfs_fieldvalue>.

    WHEN 'ANLN1'.  "주요 자산 번호
*     회사코드
      ASSIGN COMPONENT
        'BUKRS' OF STRUCTURE ps_data TO <lfs_bukrs>.
      CHECK sy-subrc EQ 0.

*     자산 하위 번호
      ASSIGN COMPONENT
        'ANLN2' OF STRUCTURE ps_data TO <lfs_anln2>.
      CHECK sy-subrc EQ 0.

*     자산정보 조회
      PERFORM display_asset
        USING
          <lfs_fieldvalue>
          <lfs_anln2>
          <lfs_bukrs>.

    WHEN 'ANLN2'.  "자산하위번호
*     회사코드
      ASSIGN COMPONENT
        'BUKRS' OF STRUCTURE ps_data TO <lfs_bukrs>.
      CHECK sy-subrc EQ 0.

*     자산번호
      ASSIGN COMPONENT
        'ANLN1' OF STRUCTURE ps_data TO <lfs_anln1>.
      CHECK sy-subrc EQ 0.

*     자산정보 조회
      PERFORM display_asset
        USING
          <lfs_anln1>
          <lfs_fieldvalue>
          <lfs_bukrs>.

    WHEN 'KOSTL'.  "코스트센터
*     코스트센터정보 조회
      PERFORM display_cost_center
        USING
          <lfs_fieldvalue>.

    WHEN 'KSTAR'.  "원가요소
      ASSIGN COMPONENT
        'KOKRS' OF STRUCTURE ps_data TO <lfs_kokrs>.
      CHECK sy-subrc EQ 0.

*     원가요소정보 조회
      PERFORM display_cost_element
        USING
          <lfs_kokrs>
          <lfs_fieldvalue>.

    WHEN 'SAKNR'.  "회계계정
      ASSIGN COMPONENT
        'BUKRS' OF STRUCTURE ps_data TO <lfs_bukrs>.
      CHECK sy-subrc EQ 0.

*     G/L계정조회
      PERFORM display_fi_account
        USING
          <lfs_fieldvalue>
          <lfs_bukrs>.

*    S/4 HANA Version
    WHEN 'KUNNR'    "고객
      OR 'LIFNR'.   "공급업체
*      비즈니스 파트너정보 조회
      PERFORM display_business_partner
        USING
          <lfs_fieldvalue>.

**    ECC Version
*    WHEN 'KUNNR'.  "고객
**     회사코드
*      ASSIGN COMPONENT
*        'BUKRS' OF STRUCTURE PS_DATA TO <LFS_BUKRS>.
*      CHECK SY-SUBRC EQ 0.
*
**     판매조직
*      ASSIGN COMPONENT
*        'VKORG' OF STRUCTURE PS_DATA TO <LFS_VKORG>.
*      CHECK SY-SUBRC EQ 0.
*
**     고객정보 조회
*      PERFORM DISPLAY_CUSTOMER
*        USING
*          <LFS_FIELDVALUE>
*          <LFS_BUKRS>
*          <LFS_VKORG>.
*
*    WHEN 'LIFNR'.  "공급업체
**     회사코드
*      ASSIGN COMPONENT
*        'BUKRS' OF STRUCTURE PS_DATA TO <LFS_BUKRS>.
*      CHECK SY-SUBRC EQ 0.
*
**     구매조직
*      ASSIGN COMPONENT
*        'EKORG' OF STRUCTURE PS_DATA TO <LFS_EKORG>.
*      CHECK SY-SUBRC EQ 0.

**     공급업체정보 조회
*      PERFORM DISPLAY_VENDOR
*        USING
*          <LFS_FIELDVALUE>
*          <LFS_BUKRS>
*          <LFS_EKORG>.

    WHEN 'MATNR'.  "품목코드
*     자재정보 조회
      PERFORM display_material
        USING
          <lfs_fieldvalue>.

    WHEN 'BELNR'.  "회계전표번호
*     회사코드
      ASSIGN COMPONENT
        'BUKRS' OF STRUCTURE ps_data TO <lfs_bukrs>.
      IF sy-subrc NE 0.
        RETURN.
      ENDIF.

*     회계연도
      ASSIGN COMPONENT
        'GJAHR' OF STRUCTURE ps_data TO <lfs_gjahr>.
      CHECK sy-subrc EQ 0.

*     회계전표조회
      PERFORM display_fi_document
        USING
          <lfs_fieldvalue>
          <lfs_bukrs>
          <lfs_gjahr>.

    WHEN 'EBELN'.  "구매문서번호
*     구매문서번호 조회
      PERFORM display_purchase_order
        USING
          <lfs_fieldvalue>.

    WHEN 'UNAME'.  "사용자이름
*     사용자정보 조회
      PERFORM susr_show_user_details
        USING
          <lfs_fieldvalue>.

    WHEN OTHERS.
*     Domain으로 확인이 안되는 경우 Data element로 확인
      CASE l_rollname.

        WHEN 'VBELN_VA'.  "판매문서
*         판매문서 조회
          PERFORM display_sales_order
            USING
              <lfs_fieldvalue>.

        WHEN 'VBELN_VF'.  "대금청구문서
*         판매문서 조회
          PERFORM display_billing_document
            USING
              <lfs_fieldvalue>.

        WHEN 'PS_POST1'.  "WBS내역
          ASSIGN COMPONENT
            'POSID' OF STRUCTURE ps_data TO <lfs_posid>.
          CHECK sy-subrc EQ 0.

*         WBS정보 조회
          PERFORM display_wbs_element
            USING
              <lfs_posid>.

        WHEN 'ERNAM'   "생성자명
          OR 'AENAM'.  "변경자명
          ASSIGN COMPONENT
            p_fieldname OF STRUCTURE ps_data TO <lfs_uname>.
          CHECK sy-subrc EQ 0.

*                사용자정보 조회
          PERFORM susr_show_user_details
            USING
              <lfs_uname>.

        WHEN OTHERS.
          p_not_found = zca01_x.

      ENDCASE.

  ENDCASE.

ENDFORM.                    " DOUBLE_CLICK_COM
*---------------------------------------------------------------------*
*       FORM GET_DOMAIN_TEXT
*---------------------------------------------------------------------*
FORM get_domain_text
  USING
    VALUE(p_domname) TYPE domname
  CHANGING
    p_ddtext.

  SELECT SINGLE
    ddtext
    FROM dd01t
    INTO p_ddtext
    WHERE domname    EQ p_domname
      AND ddlanguage EQ zca01_spras_ko
      AND as4local   EQ zca01_a.

ENDFORM.                    " GET_DOMAIN_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_DOMNAME_N_ROLLNAME
*----------------------------------------------------------------------*
FORM get_domname_n_rollname
  USING
    VALUE(p_tabname)
    VALUE(p_fieldname)
  CHANGING
    p_domname TYPE domname
    p_rollname TYPE rollname
    p_not_found.
  DATA:
    l_tabname    TYPE ddobjname,
    l_lfieldname TYPE dfies-lfieldname,
    ls_dfies     TYPE dfies.

* 구조-필드의 속성
  l_tabname = p_tabname.
  l_lfieldname = p_fieldname.

  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      tabname        = l_tabname
*     FIELDNAME      = L_FIELDNAME
      langu          = sy-langu
      lfieldname     = l_lfieldname
    IMPORTING
*     X030L_WA       =
*     DDOBJTYPE      =
      dfies_wa       = ls_dfies
*     LINES_DESCR    =
*    TABLES
*     DFIES_TAB      = LT_DFIES
*     FIXED_VALUES   = LT_FIXED_VALUES
    EXCEPTIONS
      not_found      = 1
      internal_error = 2
      OTHERS         = 3.

  IF sy-subrc EQ 0.
    p_domname = ls_dfies-domname.
    p_rollname = ls_dfies-rollname.
  ELSE.
    p_not_found = zca01_x.
  ENDIF.

ENDFORM.                    " GET_DOMNAME_N_ROLLNAME
*&---------------------------------------------------------------------*
*&      Form  GET_DOMNAME
*----------------------------------------------------------------------*
FORM get_domname
  USING
    VALUE(p_tabname)
    VALUE(p_fieldname)
  CHANGING
    p_domname TYPE domname
    p_rollname TYPE rollname
    p_not_found.
  DATA:
    l_tabname    TYPE ddobjname,
    l_lfieldname TYPE dfies-lfieldname,
    ls_dfies     TYPE dfies.

* 구조-필드의 속성
  l_tabname = p_tabname.
  l_lfieldname = p_fieldname.

  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      tabname        = l_tabname
*     FIELDNAME      = L_FIELDNAME
      langu          = sy-langu
      lfieldname     = l_lfieldname
    IMPORTING
*     X030L_WA       =
*     DDOBJTYPE      =
      dfies_wa       = ls_dfies
*     LINES_DESCR    =
*    TABLES
*     DFIES_TAB      = LT_DFIES
*     FIXED_VALUES   = LT_FIXED_VALUES
    EXCEPTIONS
      not_found      = 1
      internal_error = 2
      OTHERS         = 3.

  IF sy-subrc EQ 0.
    p_domname = ls_dfies-domname.
    p_rollname = ls_dfies-rollname.
  ELSE.
    p_not_found = zca01_x.
  ENDIF.

ENDFORM.                    " GET_DOMNAME
*&---------------------------------------------------------------------*
*&      Form  GET_COMPANY_CODE_NAME
*&---------------------------------------------------------------------*
FORM get_company_code_name
  USING
    VALUE(p_bukrs) TYPE bukrs
  CHANGING
    p_butxt.

  SELECT SINGLE
    butxt
    FROM t001
    INTO p_butxt
    WHERE bukrs EQ p_bukrs.

ENDFORM.                    " GET_COMPANY_CODE_NAME
*&---------------------------------------------------------------------*
*&      Form  GET_CONTROLING_AREA_NAME
*&---------------------------------------------------------------------*
FORM get_controling_area_name
  USING
    VALUE(p_kokrs) TYPE kokrs
  CHANGING
    p_bezei.

  SELECT SINGLE
    bezei
    FROM tka01
    INTO p_bezei
    WHERE kokrs EQ p_kokrs.

ENDFORM.                    " GET_CONTROLING_AREA_NAME
*&---------------------------------------------------------------------*
*&      Form  GET_BUKRS_FROM_LIFNR
*&---------------------------------------------------------------------*
FORM get_bukrs_from_lifnr
  USING
    VALUE(p_lifnr) TYPE lifnr
  CHANGING
    p_bukrs TYPE bukrs.

  SELECT SINGLE
    bukrs
    FROM lfb1
    INTO p_bukrs
    WHERE lifnr EQ p_lifnr.

ENDFORM.                    " GET_BUKRS_FROM_LIFNR
*&---------------------------------------------------------------------*
*&      Form  GUI_UPLOAD
*&---------------------------------------------------------------------*
FORM gui_upload
  TABLES
    pt_bitmap
  USING
    VALUE(p_filnm)
  CHANGING
    p_filelength.

  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      filename                = p_filnm
      filetype                = 'BIN'
    IMPORTING
      filelength              = p_filelength
    TABLES
*     DATA_TAB                = GT_GRAPHIC_UP
      data_tab                = pt_bitmap
    EXCEPTIONS
      file_open_error         = 2
      file_read_error         = 3
      no_batch                = 1
      gui_refuse_filetransfer = 4
      invalid_type            = 5
      no_authority            = 6
      unknown_error           = 7
      bad_data_format         = 8
      header_not_allowed      = 9
      separator_not_allowed   = 10
      header_too_long         = 11
      unknown_dp_error        = 12
      access_denied           = 13
      dp_out_of_memory        = 14
      disk_full               = 15
      dp_timeout              = 16
      OTHERS                  = 17.

ENDFORM.                    " GUI_UPLOAD
*&---------------------------------------------------------------------*
*&      Form  FILE_SAVE_DIALOG
*&---------------------------------------------------------------------*
FORM file_save_dialog
  USING
    VALUE(p_filefilter)
    VALUE(p_default_file_name)
  CHANGING
    p_fullpath.
  DATA:
    l_filename    TYPE string,
    l_path        TYPE string,
    l_user_action TYPE i.

  CLASS cl_gui_frontend_services DEFINITION LOAD.

  CALL METHOD cl_gui_frontend_services=>file_save_dialog
    EXPORTING
      file_filter       = p_filefilter
      default_file_name = p_default_file_name
    CHANGING
      filename          = l_filename
      path              = l_path
      fullpath          = p_fullpath
      user_action       = l_user_action.

ENDFORM.                    " FILE_SAVE_DIALOG
*&---------------------------------------------------------------------*
*&      Form  FILE_OPEN_DIALOG
*&---------------------------------------------------------------------*
FORM file_open_dialog
  TABLES
    pt_files TYPE filetable
  USING
    VALUE(p_window_title)
    VALUE(p_file_filter)
    VALUE(p_multiselection).
  DATA:
    lv_path TYPE string,
    lv_rc   TYPE i VALUE 1.

  CALL METHOD cl_gui_frontend_services=>directory_get_current
    CHANGING
      current_directory = lv_path.

  CALL METHOD cl_gui_frontend_services=>file_open_dialog
    EXPORTING
      window_title      = p_window_title
      default_filename  = space
      file_filter       = p_file_filter
      initial_directory = lv_path
      multiselection    = p_multiselection
    CHANGING
      file_table        = pt_files[]
      rc                = lv_rc.

ENDFORM.                    " FILE_OPEN_DIALOG
*&---------------------------------------------------------------------*
*&      Form  GUID_CREATE_16
*&---------------------------------------------------------------------*
FORM guid_create_16
  CHANGING
    p_ev_guid_16 TYPE guid_16.

  CALL FUNCTION 'GUID_CREATE'
    IMPORTING
      ev_guid_16 = p_ev_guid_16
*     EV_GUID_22 =
*     EV_GUID_32 =
    .

ENDFORM.                    " GUID_CREATE_16
*&---------------------------------------------------------------------*
*&      Form  GUID_CREATE_22
*&---------------------------------------------------------------------*
FORM guid_create_22
  CHANGING
    p_ev_guid_22 TYPE guid_22.

  CALL FUNCTION 'GUID_CREATE'
    IMPORTING
*     EV_GUID_16 =
      ev_guid_22 = p_ev_guid_22
*     EV_GUID_32 =
    .

ENDFORM.                    " GUID_CREATE_22
*&---------------------------------------------------------------------*
*&      Form  GUID_CREATE_32
*&---------------------------------------------------------------------*
FORM guid_create_32
  CHANGING
    p_ev_guid_32 TYPE guid_32.

  CALL FUNCTION 'GUID_CREATE'
    IMPORTING
*     EV_GUID_16 =
*     EV_GUID_22 =
      ev_guid_32 = p_ev_guid_32.

ENDFORM.                    " GUID_CREATE_32
*&---------------------------------------------------------------------*
*&      Form  GET_COST_CENTER_TEXT
*&---------------------------------------------------------------------*
FORM get_cost_center_text
  USING
    VALUE(p_kokrs) TYPE kokrs
    VALUE(p_kostl) TYPE kostl
    VALUE(p_datum) TYPE sy-datum
  CHANGING
    p_ltext.

  SELECT SINGLE
    b~ltext
    FROM csks AS a
      INNER JOIN cskt AS b
        ON a~kokrs EQ b~kokrs AND
           a~kostl EQ b~kostl AND
           a~datbi EQ b~datbi AND
           b~spras EQ sy-langu
    INTO p_ltext
    WHERE a~kokrs EQ p_kokrs
      AND a~kostl EQ p_kostl
      AND a~datbi GE p_datum
      AND a~datab LE p_datum.

ENDFORM.                    " GET_COST_CENTER_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_COST_CENTER_TEXT_X
*&---------------------------------------------------------------------*
FORM get_cost_center_text_x
  USING
    VALUE(p_kokrs) TYPE kokrs
    VALUE(p_kostl) TYPE kostl
    VALUE(p_datum) TYPE sy-datum
  CHANGING
    p_ltext.

  SELECT SINGLE
    b~ltext
    FROM csks AS a
      INNER JOIN cskt AS b
        ON a~kokrs EQ b~kokrs AND
           a~kostl EQ b~kostl AND
           a~datbi EQ b~datbi AND
           b~spras EQ sy-langu
    INTO p_ltext
    WHERE a~kokrs EQ p_kokrs
      AND a~kostl EQ p_kostl
      AND a~datbi GE p_datum
      AND a~datab LE p_datum.
  IF sy-subrc NE 0.
    CLEAR p_ltext.
  ENDIF.

ENDFORM.                    " GET_COST_CENTER_TEXT_X
*&---------------------------------------------------------------------*
*&      Form  GET_COST_CENTER_TEXT_XX
*&---------------------------------------------------------------------*
FORM get_cost_center_text_xx
  USING
    VALUE(p_bukrs) TYPE bukrs
    VALUE(p_kostl) TYPE kostl
    VALUE(p_datum) TYPE sy-datum
  CHANGING
    p_ltext.

  SELECT SINGLE
    c~ltext
    FROM tka02 AS a
      INNER JOIN csks AS b
        ON a~kokrs EQ b~kokrs
      INNER JOIN cskt AS c
        ON b~kokrs EQ c~kokrs AND
           b~kostl EQ c~kostl AND
           b~datbi EQ c~datbi AND
           c~spras EQ sy-langu
    INTO p_ltext
    WHERE a~bukrs EQ p_bukrs
      AND b~kostl EQ p_kostl
      AND b~datbi GE p_datum
      AND b~datab LE p_datum.

ENDFORM.                    " GET_COST_CENTER_TEXT_XX
*&---------------------------------------------------------------------*
*&      Form  GET_ZTERM_TEXT
*&---------------------------------------------------------------------*
FORM get_zterm_text
  USING
    VALUE(p_zterm) TYPE dzterm
  CHANGING
    p_ztermt.

  SELECT SINGLE
    text1
    FROM t052u
    INTO p_ztermt
    WHERE spras EQ sy-langu
      AND zterm EQ p_zterm.

ENDFORM.                    " GET_ZTERM_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_MWSKZ_TEXT
*&---------------------------------------------------------------------*
FORM get_mwskz_text
  USING
    VALUE(p_bukrs) TYPE bukrs
    VALUE(p_mwskz) TYPE mwskz
  CHANGING
    p_mwskzt.
  DATA:
    l_kalsm TYPE kalsm_d.

* 절차
  SELECT SINGLE
    b~kalsm
    FROM t001 AS a
      INNER JOIN t005 AS b
        ON b~land1 EQ a~land1
    INTO l_kalsm
    WHERE a~bukrs EQ p_bukrs.
  IF sy-subrc EQ 0.
    SELECT SINGLE
      text1
      FROM t007s
      INTO p_mwskzt
      WHERE spras EQ sy-langu
        AND kalsm EQ l_kalsm
        AND mwskz EQ p_mwskz.
  ELSE.
    CLEAR p_mwskzt.
  ENDIF.

ENDFORM.                    " GET_MWSKZ_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_BUPLA_TEXT
*&---------------------------------------------------------------------*
FORM get_bupla_text
  USING
    VALUE(p_bukrs) TYPE bukrs
    VALUE(p_bupla) TYPE bupla
  CHANGING
    p_name.

  SELECT SINGLE
    name
    FROM j_1bbranch
    INTO p_name
    WHERE bukrs  EQ p_bukrs
      AND branch EQ p_bupla.
  IF sy-subrc NE 0.
    CLEAR p_name.
  ENDIF.

ENDFORM.                    " GET_BUPLA_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_VKORGT
*&---------------------------------------------------------------------*
FORM get_vkorgt
  USING
    VALUE(p_vkorg) TYPE vkorg
  CHANGING
    p_vtext.

* 판매조직 내역
  SELECT SINGLE
    vtext
    FROM tvkot
    INTO p_vtext
    WHERE spras EQ sy-langu
      AND vkorg EQ p_vkorg.

ENDFORM.                    " GET_VKORGT
*&---------------------------------------------------------------------*
*&      Form  GET_VTWEGT
*&---------------------------------------------------------------------*
FORM get_vtwegt
  USING
    VALUE(p_vtweg) TYPE vtweg
  CHANGING
    p_vtext.

* 유통경로 내역
  SELECT SINGLE
    vtext
    FROM tvtwt
    INTO p_vtext
    WHERE spras EQ sy-langu
      AND vtweg EQ p_vtweg.

ENDFORM.                    " GET_VTWEGT
*&---------------------------------------------------------------------*
*&      Form  GET_SPARTT
*&---------------------------------------------------------------------*
FORM get_spartt
  USING
    VALUE(p_spart) TYPE spart
  CHANGING
    p_vtext.

* 제품군 내역
  SELECT SINGLE
    vtext
    FROM tspat
    INTO p_vtext
    WHERE spras EQ sy-langu
      AND spart EQ p_spart.

ENDFORM.                    " GET_SPARTT
*&---------------------------------------------------------------------*
*&      Form  GET_KTGRMT
*&---------------------------------------------------------------------*
FORM get_ktgrmt
  USING
    VALUE(p_ktgrm) TYPE ktgrm
  CHANGING
    p_vtext.

* 게정지정그룹 내역
  SELECT SINGLE
    vtext
    FROM tvkmt
    INTO p_vtext
    WHERE spras EQ sy-langu
      AND ktgrm EQ p_ktgrm.

ENDFORM.                    " GET_KTGRMT
*&---------------------------------------------------------------------*
*&      Form  GET_MTPOST
*&---------------------------------------------------------------------*
FORM get_mtpost
  USING
    VALUE(p_mtpos) TYPE mtpos
  CHANGING
    p_bezei.

* 품목범주 내역
  SELECT SINGLE
    bezei
    FROM tptmt
    INTO p_bezei
    WHERE spras EQ sy-langu
      AND mtpos EQ p_mtpos.

ENDFORM.                    " GET_MTPOST
*&---------------------------------------------------------------------*
*&      Form  GET_MVGR1T
*&---------------------------------------------------------------------*
FORM get_mvgr1t
  USING
    VALUE(p_mvgr1) TYPE mvgr1
  CHANGING
    p_bezei.

* 자재그룹1 내역
  SELECT SINGLE
    bezei
    FROM tvm1t
    INTO p_bezei
    WHERE spras EQ sy-langu
      AND mvgr1 EQ p_mvgr1.

ENDFORM.                    " GET_MVGR1T
*&---------------------------------------------------------------------*
*&      Form  GET_MVGR2T
*&---------------------------------------------------------------------*
FORM get_mvgr2t
  USING
    VALUE(p_mvgr2) TYPE mvgr2
  CHANGING
    p_bezei.

* 자재그룹2 내역
  SELECT SINGLE
    bezei
    FROM tvm2t
    INTO p_bezei
    WHERE spras EQ sy-langu
      AND mvgr2 EQ p_mvgr2.

ENDFORM.                    " GET_MVGR2T
*&---------------------------------------------------------------------*
*&      Form  GET_MVGR3T
*&---------------------------------------------------------------------*
FORM get_mvgr3t
  USING
    VALUE(p_mvgr3) TYPE mvgr3
  CHANGING
    p_bezei.

* 자재그룹3 내역
  SELECT SINGLE
    bezei
    FROM tvm3t
    INTO p_bezei
    WHERE spras EQ sy-langu
      AND mvgr3 EQ p_mvgr3.

ENDFORM.                    " GET_MVGR3T
*&---------------------------------------------------------------------*
*&      Form  GET_MVGR4T
*&---------------------------------------------------------------------*
FORM get_mvgr4t
  USING
    VALUE(p_mvgr4) TYPE mvgr4
  CHANGING
    p_bezei.

* 자재그룹4 내역
  SELECT SINGLE
    bezei
    FROM tvm4t
    INTO p_bezei
    WHERE spras EQ sy-langu
      AND mvgr4 EQ p_mvgr4.

ENDFORM.                    " GET_MVGR4T
*&---------------------------------------------------------------------*
*&      Form  GET_MVGR5T
*&---------------------------------------------------------------------*
FORM get_mvgr5t
  USING
    VALUE(p_mvgr5) TYPE mvgr5
  CHANGING
    p_bezei.

* 자재그룹5 내역
  SELECT SINGLE
    bezei
    FROM tvm5t
    INTO p_bezei
    WHERE spras EQ sy-langu
      AND mvgr5 EQ p_mvgr5.

ENDFORM.                    " GET_MVGR5T
*&---------------------------------------------------------------------*
*&      Form  GET_VKBURT
*&---------------------------------------------------------------------*
FORM get_vkburt
  USING
    VALUE(p_vkbur) TYPE vkbur
  CHANGING
    p_bezei.

* 영업소 내역
  SELECT SINGLE
    bezei
    FROM tvkbt
    INTO p_bezei
    WHERE spras EQ sy-langu
      AND vkbur EQ p_vkbur.

ENDFORM.                    " GET_VKBURT
*&---------------------------------------------------------------------*
*&      Form  GET_EKOTX
*&---------------------------------------------------------------------*
FORM get_ekotx
  USING
    VALUE(p_ekorg) TYPE ekorg
  CHANGING
    p_ekotx.

* 구매조직 내역
  SELECT SINGLE
    ekotx
    FROM t024e
    INTO p_ekotx
    WHERE ekorg EQ p_ekorg.

ENDFORM.                    " GET_EKOTX
*&---------------------------------------------------------------------*
*&      Form  GET_EKNAM
*&---------------------------------------------------------------------*
FORM get_eknam
  USING
    VALUE(p_ekgrp) TYPE ekgrp
  CHANGING
    p_eknam.

* 구매그룹 내역
  SELECT SINGLE
    eknam
    FROM t024
    INTO p_eknam
    WHERE ekgrp EQ p_ekgrp.

ENDFORM.                    " GET_EKNAM
*&---------------------------------------------------------------------*
*&      Form  F4_HELP_FOR_ALV_LAYOUT
*&---------------------------------------------------------------------*
FORM f4_help_for_alv_layout
  USING
    VALUE(p_repid)
  CHANGING
    p_layout.
  DATA:
    ls_variant    TYPE disvariant,
    l_repid       TYPE sy-repid,
    lt_ddshretval TYPE TABLE OF ddshretval WITH HEADER LINE.
  DATA: BEGIN OF field_tab OCCURS 0,
          key  LIKE ltdxt-variant,
          text LIKE ltdxt-text,
        END OF field_tab.

*  L_REPID = SY-REPID.
  CONCATENATE
    p_repid
    '%'
    INTO l_repid.

  SELECT
    variant
    text
    FROM ltdxt
    INTO TABLE field_tab
    WHERE relid  EQ 'LT'
      AND report LIKE l_repid.

  IF field_tab[] IS INITIAL.
    MESSAGE s000(zca00) WITH
      '등록된 레이아웃이 없습니다.'.
    RETURN.
  ENDIF.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'KEY'
      value_org       = 'S'
    TABLES
      value_tab       = field_tab
      return_tab      = lt_ddshretval
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc = 0.
    READ TABLE lt_ddshretval
      INDEX 1.
    p_layout = lt_ddshretval-fieldval.
  ENDIF.

ENDFORM.                    " F4_HELP_FOR_ALV_LAYOUT
*&---------------------------------------------------------------------*
*&      Form  ERROR_MESSAGE_FOR_LOCK_OBJECT
*&---------------------------------------------------------------------*
FORM error_message_for_lock_object
  USING
    VALUE(p_smtyp)     "S:단일레코드, M:다중레코드
    VALUE(p_msgty) TYPE sy-msgty
    VALUE(p_object_text)
    VALUE(p_object)
    VALUE(p_uname).
  DATA:
    l_msgno TYPE sy-msgno,
    l_msgv1 TYPE sy-msgv1,
    l_msgv2 TYPE sy-msgv2,
    l_msgv3 TYPE sy-msgv3.
* 오브젝트내역
  l_msgv1 = p_object_text.
* 오브젝트
  l_msgv2 = p_object.
* 사용자
  l_msgv3 = p_uname.

  CASE p_smtyp.
    WHEN zca01_smtyp_s.
      l_msgno = '032'.
    WHEN zca01_smtyp_m.
      l_msgno = '033'.
  ENDCASE.

  CASE p_msgty.
    WHEN zca01_msgty_e.
      MESSAGE ID 'ZFI' TYPE p_msgty NUMBER l_msgno
        WITH
          l_msgv1
          l_msgv2
          l_msgv3.
    WHEN zca01_msgty_s.
      MESSAGE ID 'ZFI' TYPE zca01_msgty_s NUMBER l_msgno
        DISPLAY LIKE 'E'
        WITH
          l_msgv1
          l_msgv2
          l_msgv3.
  ENDCASE.

ENDFORM.                    " ERROR_MESSAGE_FOR_LOCK_OBJECT
*&---------------------------------------------------------------------*
*&      Form  GET_WBS_STAUTS_TEXT
*&---------------------------------------------------------------------*
FORM get_wbs_stauts_text
  USING
    VALUE(p_posid) TYPE ps_posid
  CHANGING
    p_sttxt.
  CHECK p_posid IS NOT INITIAL.

  DATA:
    l_objnr TYPE prps-objnr.

* WBS의 OBJECT번호
  SELECT SINGLE
    objnr
    FROM prps
    INTO l_objnr
    WHERE posid EQ p_posid.
  IF sy-subrc EQ 0.
    PERFORM status_text_edit
      USING
        l_objnr
      CHANGING
        p_sttxt.
  ENDIF.
* WBS상태(한글)
  PERFORM translate_sttxt_to_kr
    CHANGING
      p_sttxt.

ENDFORM.                    " GET_WBS_STAUTS_TEXT
*&---------------------------------------------------------------------*
*&      Form  TRANSLATE_STTXT_TO_KR
*&---------------------------------------------------------------------*
FORM translate_sttxt_to_kr
  CHANGING
    p_sttxt.
*
*  IF P_STTXT CS ZCA01_STTXT_LKD.
*    P_STTXT = ZCA01_STTXT_KR_LKD.  "잠금
*  ELSEIF P_STTXT CS ZCA01_STTXT_CRTD.
*    P_STTXT = ZCA01_STTXT_KR_CRTD.  "생성
*  ELSEIF P_STTXT CS ZCA01_STTXT_REL.
*    P_STTXT = ZCA01_STTXT_KR_REL.  "릴리즈
*  ELSEIF P_STTXT CS ZCA01_STTXT_CNF.
*    P_STTXT = ZCA01_STTXT_KR_CNF.  "최종확정
*  ELSEIF P_STTXT CS ZCA01_STTXT_PCNF.
*    P_STTXT = ZCA01_STTXT_KR_PCNF.  "부분확정
*  ELSEIF P_STTXT CS ZCA01_STTXT_DLT.
*    P_STTXT = ZCA01_STTXT_KR_DLT.  "작업-삭제
*  ELSEIF P_STTXT CS ZCA01_STTXT_TECO.
*    P_STTXT = ZCA01_STTXT_KR_TECO.  "기술적완료
*  ELSE.
*    P_STTXT = ZCA01_STTXT_KR_ABN.  "비정상
*  ENDIF.

ENDFORM.                    " TRANSLATE_STTXT_TO_KR
*&---------------------------------------------------------------------*
*&      Form  STATUS_TEXT_EDIT
*&---------------------------------------------------------------------*
FORM status_text_edit
  USING
    VALUE(p_objnr)
  CHANGING
    p_sttxt.

* 메모리 BUFFER REFRESH
  CALL FUNCTION 'STATUS_BUFFER_REFRESH'.

  CALL FUNCTION 'STATUS_TEXT_EDIT'
    EXPORTING
      flg_user_stat    = 'X'
      objnr            = p_objnr
      only_active      = 'X'
      spras            = sy-langu
    IMPORTING
*     ANW_STAT_EXISTING =
      line             = p_sttxt
*     USER_LINE        =
    EXCEPTIONS
      object_not_found = 01.
  IF sy-subrc NE 0.
    p_sttxt = '상태텍스트를 결정할 수 없습니다'.
  ENDIF.

ENDFORM.                    " STATUS_TEXT_EDIT
*&---------------------------------------------------------------------*
*&      Form  GET_ASSET_NO_BY_SETTLE_RULE
*&---------------------------------------------------------------------*
FORM get_asset_no_by_settle_rule
  USING
    VALUE(p_posid) TYPE ps_posid
  CHANGING
    p_anln1 TYPE anln1
    p_anln2 TYPE anln2.

** WBS 정산규칙에서 자산번호 찾아옴
*  SELECT SINGLE
*    B~ANLN1
*    B~ANLN2
*    FROM PRPS AS A
*      INNER JOIN COBRB AS B
*        ON A~OBJNR EQ B~OBJNR
*    INTO (P_ANLN1,
*          P_ANLN2)
*    WHERE A~POSID EQ P_POSID
*      AND B~PERBZ EQ ZCA01_PERBZ_GES  "본자산
*      AND B~KONTY EQ ZCA01_KONTY_AN.  "자산

ENDFORM.                    " GET_ASSET_NO_BY_SETTLE_RULE
*&---------------------------------------------------------------------*
*&      Form  F4IF_FIELD_VALUE_REQUEST
*&---------------------------------------------------------------------*
FORM f4if_field_value_request
  USING
    VALUE(p_searchhelp) TYPE shlpname
    VALUE(p_fieldvalue)
  CHANGING
    p_selectvalue.
  DATA:
    l_fieldvalue TYPE help_info-fldvalue,
    lt_return    TYPE ddshretval OCCURS 0 WITH HEADER LINE.

*  IF P_FIELDVALUE IS NOT INITIAL.
  l_fieldvalue = p_fieldvalue.
*  ENDIF.

  CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
    EXPORTING
      tabname           = space
      fieldname         = space
      searchhelp        = p_searchhelp
*     SHLPPARAM         = ' '
*     DYNPPROG          = ' '
*     DYNPNR            = ' '
*     DYNPROFIELD       = ' '
*     STEPL             = 0
      value             = l_fieldvalue
*     MULTIPLE_CHOICE   = ' '
*     DISPLAY           = ' '
    TABLES
      return_tab        = lt_return
    EXCEPTIONS
      field_not_found   = 1
      no_help_for_field = 2
      inconsistent_help = 3
      no_values_found   = 4
      OTHERS            = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
      WITH
        sy-msgv1
        sy-msgv2
        sy-msgv3
        sy-msgv4.
    RETURN.
  ENDIF.

  READ TABLE lt_return INDEX 1.
  p_selectvalue = lt_return-fieldval.

ENDFORM.                    " F4IF_FIELD_VALUE_REQUEST
*&---------------------------------------------------------------------*
*&      Form  FIMA_NUMERICAL_VALUE_ROUND
*&---------------------------------------------------------------------*
FORM fima_numerical_value_round
  USING
    VALUE(p_rtype) LIKE vtbleiste-rtype
    VALUE(p_runit) LIKE vtbfima-runit
    VALUE(p_value)
  CHANGING
    p_output.

* I_RTYPE: 반올림 ' ', 올림 '+', 버림 '-'
* I_RUNIT
* 100: 백의 자리로
* 10:  십의 자리로
* 1:   일의 자리로
* 0.1: 소수첫째 자리로
* 0.01:소수둘째 자리로
  CALL FUNCTION 'FIMA_NUMERICAL_VALUE_ROUND'
    EXPORTING
      i_rtype     = p_rtype
      i_runit     = p_runit
      i_value     = p_value
    IMPORTING
      e_value_rnd = p_output.

ENDFORM.                    " FIMA_NUMERICAL_VALUE_ROUND
*&---------------------------------------------------------------------*
*&      Form  GET_DEPARTMENT_FROM_UNAME
*&---------------------------------------------------------------------*
FORM get_department_from_uname
  USING
    VALUE(p_uname) TYPE sy-uname
  CHANGING
    p_kostl TYPE kostl.
  DATA:
    l_department TYPE ad_dprtmnt.

  SELECT SINGLE
    b~department
    FROM usr21 AS a
      INNER JOIN adcp AS b
        ON a~addrnumber	EQ b~addrnumber AND
           a~persnumber	EQ b~persnumber
    INTO l_department
    WHERE bname EQ p_uname.
  IF sy-subrc EQ 0.
    PERFORM conversion_exit_alpha_input
      USING
        l_department(10)
      CHANGING
        p_kostl.
  ENDIF.

ENDFORM.                    " GET_DEPARTMENT_FROM_UNAME
*&---------------------------------------------------------------------*
*&      Form  GET_USER_NAME_TEXT
*&---------------------------------------------------------------------*
FORM get_user_name_text
  USING
    VALUE(p_uname)
  CHANGING
    p_name_text.

  SELECT SINGLE
    name_text
    FROM user_addrp
    INTO p_name_text
    WHERE bname EQ p_uname.

ENDFORM.                    " GET_USER_NAME_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_COST_CENTER_FROM_UNAME
*&---------------------------------------------------------------------*
FORM get_cost_center_from_uname
  USING
    VALUE(p_uname)
  CHANGING
    p_kostl.
  DATA:
    l_department TYPE user_addr-department,
    l_kostl      TYPE kostl.

  SELECT SINGLE
    department
    FROM user_addr
    INTO l_department
    WHERE bname EQ p_uname.
  IF sy-subrc EQ 0.
*   Alpha Conversion
    PERFORM conversion_exit_alpha_input
      USING
         l_department(10)
      CHANGING
         l_kostl.
    p_kostl = l_kostl.
  ENDIF.

ENDFORM.                    " GET_COST_CENTER_FROM_UNAME
*&---------------------------------------------------------------------*
*&      Form  ICON_CREATE
*&---------------------------------------------------------------------*
FORM icon_create
  USING
    VALUE(p_icon_name)
    VALUE(p_icon_text)
    VALUE(p_icon_info)
  CHANGING
    p_result.

  CALL FUNCTION 'ICON_CREATE'
    EXPORTING
      name                  = p_icon_name
      text                  = p_icon_text
      info                  = p_icon_info
    IMPORTING
      result                = p_result
    EXCEPTIONS
      icon_not_found        = 1
      outputfield_too_short = 2
      OTHERS                = 3.

ENDFORM.                    " ICON_CREATE
*&---------------------------------------------------------------------*
*&      Form  ICON_CREATE_FOR_STATU
*&---------------------------------------------------------------------*
FORM icon_create_for_statu
  USING
    VALUE(p_value)
  CHANGING
    p_icon_field.
  DATA:
    l_icon_name TYPE icon-name,
    l_icon_info TYPE icont-quickinfo,
    l_icon_text TYPE icons-text.

  CASE p_value.
    WHEN space.
      l_icon_name = icon_led_inactive.
    WHEN zca01_statu_s.
      l_icon_name = icon_led_green.
    WHEN zca01_statu_e.
      l_icon_name = icon_led_red.
    WHEN zca01_statu_w.
      l_icon_name = icon_led_yellow.
    WHEN zca01_statu_i.
      l_icon_name = icon_message_information_small.
  ENDCASE.

  PERFORM get_domain_fixed_value_text
    USING
      'zccasTATU'
      p_value
    CHANGING
      l_icon_info.

  PERFORM icon_create
    USING
      l_icon_name
      l_icon_text
      l_icon_info
    CHANGING
      p_icon_field.

ENDFORM.                    " ICON_CREATE_FOR_STATU
*&---------------------------------------------------------------------*
*&      Form  ICON_CREATE_FOR_MSGTY
*&---------------------------------------------------------------------*
FORM icon_create_for_msgty
  USING
    VALUE(p_value)
  CHANGING
    p_icon_field.
  DATA:
    l_icon_name TYPE icon-name,
    l_icon_info TYPE icont-quickinfo,
    l_icon_text TYPE icons-text.

  CASE p_value.
    WHEN space.
      l_icon_name = icon_led_inactive.
      l_icon_info = space.
    WHEN zca01_msgty_s.  "성공
      l_icon_name = icon_led_green.
      l_icon_info = '성공'.
    WHEN zca01_msgty_e.  "오류
      l_icon_name = icon_led_red.
      l_icon_info = '오류'.
    WHEN zca01_msgty_w.  "경고
      l_icon_name = icon_led_yellow.
      l_icon_info = '경고'.
    WHEN zca01_msgty_i.  "정보
      l_icon_name = icon_message_information_small.
      l_icon_info = '정보'.
  ENDCASE.

  PERFORM icon_create
    USING
      l_icon_name
      l_icon_text
      l_icon_info
    CHANGING
      p_icon_field.

ENDFORM.                    " ICON_CREATE_FOR_MSGTY
*&---------------------------------------------------------------------*
*&      Form  ICON_CREATE_FOR_RETCD
*&---------------------------------------------------------------------*
FORM icon_create_for_retcd
  USING
    VALUE(p_retcd) TYPE zceretcd
  CHANGING
    p_icon_field.
  DATA:
    l_icon_name TYPE icon-name,
    l_icon_info TYPE icont-quickinfo,
    l_icon_text TYPE icons-text.

  CASE p_retcd.
    WHEN space.
      l_icon_name = icon_led_inactive.
      l_icon_info = '미정'.
    WHEN zca01_retcd_s.
      l_icon_name = icon_led_green.
      l_icon_info = '성공'.
    WHEN zca01_retcd_e.
      l_icon_name = icon_led_red.
      l_icon_info = '오류'.
  ENDCASE.

  PERFORM icon_create
    USING
      l_icon_name
      l_icon_text
      l_icon_info
    CHANGING
      p_icon_field.

ENDFORM.                    " ICON_CREATE_FOR_RETCD
*&---------------------------------------------------------------------*
*&      Form  ICON_CREATE_FOR_COMP_FLAG
*&---------------------------------------------------------------------*
FORM icon_create_for_comp_flag
  USING
    VALUE(p_value)
  CHANGING
    p_icon_field.
  DATA:
    l_icon_name TYPE icon-name,
    l_icon_info TYPE icont-quickinfo,
    l_icon_text TYPE icons-text.

  IF p_value EQ zca01_x.
    l_icon_name = 'ICON_LED_GREEN'.
    l_icon_info = '완료'.
  ELSE.
    l_icon_name = 'ICON_LED_RED'.
    l_icon_info = '미완료'.
  ENDIF.

  PERFORM icon_create
    USING
      l_icon_name
      l_icon_text
      l_icon_info
    CHANGING
      p_icon_field.

ENDFORM.                    " ICON_CREATE_FOR_COMP_FLAG
*&---------------------------------------------------------------------*
*&      Form  ICON_CREATE_FOR_DELFL
*&---------------------------------------------------------------------*
FORM icon_create_for_delfl
  USING
    VALUE(p_value)
  CHANGING
    p_icon_field.
  DATA:
    l_icon_name TYPE icon-name,
    l_icon_info TYPE icont-quickinfo,
    l_icon_text TYPE icons-text.

* 삭제여부
  CASE p_value.
    WHEN space.
      l_icon_name = icon_space.
      l_icon_info = '삭제여부 : 미삭제'.
    WHEN zca01_x.
      l_icon_name = icon_delete.
      l_icon_info = '삭제여부 : 삭제'.
  ENDCASE.

  PERFORM icon_create
    USING
      l_icon_name
      l_icon_text
      l_icon_info
    CHANGING
      p_icon_field.

ENDFORM.                    " ICON_CREATE_FOR_DELFL
*&---------------------------------------------------------------------*
*&      Form  CHECK_SELECTED_LINES
*&---------------------------------------------------------------------*
FORM check_selected_lines
  TABLES
    pt_list
  USING
    VALUE(p_box_fname)
    VALUE(p_select_one_line_only)
    VALUE(p_tabix)
  CHANGING
    p_error.
  CHECK p_box_fname IS NOT INITIAL.

  DATA:
    l_cnt        TYPE i,
    lt_dyn_where TYPE zca01_t_dyn_sel WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_box> TYPE any.

* 선택행 확인
  READ TABLE pt_list
    WITH KEY
      (p_box_fname) = zca01_x
    TRANSPORTING NO FIELDS.
  IF sy-subrc EQ 0.
*   한행만 선택여부 확인
    IF p_select_one_line_only EQ zca01_x.
*     2건 이상 선택시 오류 처리
*     조건
      CONCATENATE
        p_box_fname
        'EQ ''X'''
        INTO lt_dyn_where SEPARATED BY space.
      APPEND lt_dyn_where.
      CLEAR lt_dyn_where.

      LOOP AT pt_list
        TRANSPORTING NO FIELDS
        WHERE (lt_dyn_where). "MARK EQ 'X'.
        l_cnt = l_cnt + 1.
        IF l_cnt EQ 2.
          MESSAGE s014(zca00) DISPLAY LIKE 'E'.
          p_error = zca01_x.
          RETURN.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ELSE.
    IF p_tabix IS NOT INITIAL.
*   커서가 있는 행을 선택행으로 MARK(='X')함
      ASSIGN COMPONENT p_box_fname OF STRUCTURE pt_list
        TO <lfs_box>.
      <lfs_box> = 'X'.
      MODIFY pt_list INDEX p_tabix
        TRANSPORTING
          (p_box_fname).
      CLEAR <lfs_box>.
    ELSE.
      p_error = zca01_x.
      MESSAGE s013(zca00) DISPLAY LIKE 'E'.
      RETURN.
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_SELECTED_LINES
*&---------------------------------------------------------------------*
*&      Form  CHECK_SELECTED_LINES_X
*&---------------------------------------------------------------------*
FORM check_selected_lines_x
  TABLES
    pt_list
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(p_box_fname)
    VALUE(p_select_one_line_only)
  CHANGING
    p_error.
  CHECK p_box_fname IS NOT INITIAL.

  DATA:
    l_cnt        TYPE i,
    lt_dyn_where TYPE zca01_t_dyn_sel WITH HEADER LINE,
    lt_ceno      TYPE lvc_t_ceno WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_box_fname> TYPE any.

* 선택행 확인
  READ TABLE pt_list
    WITH KEY
      (p_box_fname) = zca01_x
    TRANSPORTING NO FIELDS.
  IF sy-subrc EQ 0.
*   한행만 선택여부 확인
    IF p_select_one_line_only EQ zca01_x.
*     2건 이상 선택시 오류 처리
*     조건
      CONCATENATE
        p_box_fname
        'EQ ''X'''
        INTO lt_dyn_where SEPARATED BY space.
      APPEND lt_dyn_where.
      CLEAR lt_dyn_where.

      LOOP AT pt_list
        TRANSPORTING NO FIELDS
        WHERE (lt_dyn_where). "MARK EQ ZCA01_X.
        l_cnt = l_cnt + 1.
        IF l_cnt EQ 2.
          MESSAGE s014(zca00) DISPLAY LIKE 'E'.
          p_error = zca01_x.
          RETURN.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ELSE.
*   체크한 행이 없을 경우 커서 있는 행 확인
    IF p_alv_grid IS NOT INITIAL.
      CALL METHOD p_alv_grid->get_selected_cells_id
        IMPORTING
          et_cells = lt_ceno[].

*     소계,총계행 제거
      DELETE lt_ceno
        WHERE row_id EQ 0.
*     중복 행 제거
      SORT lt_ceno BY
        row_id.
      DELETE ADJACENT DUPLICATES FROM lt_ceno
        COMPARING
          row_id.
    ENDIF.

    IF lt_ceno[] IS INITIAL.
      p_error = zca01_x.
      MESSAGE s013(zca00) DISPLAY LIKE 'E'.
      RETURN.
    ELSE.
*     한행만 선택여부 확인
      IF p_select_one_line_only EQ zca01_x AND
         lines( lt_ceno ) GE 2.
        MESSAGE s014(zca00) DISPLAY LIKE 'E'.
        p_error = zca01_x.
        RETURN.
      ENDIF.

      ASSIGN COMPONENT p_box_fname OF STRUCTURE pt_list
        TO <lfs_box_fname>.
      <lfs_box_fname> = zca01_x.

      LOOP AT lt_ceno
        WHERE row_id GT 0.  "소계,총계행 제외

        MODIFY pt_list INDEX lt_ceno-row_id
          TRANSPORTING
            (p_box_fname).

        CLEAR:
          lt_ceno.
      ENDLOOP.

      CLEAR <lfs_box_fname>.
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_SELECTED_LINES_X
*&---------------------------------------------------------------------*
*&      Form  INIT_ALV_LIST_STATU
*&---------------------------------------------------------------------*
FORM init_alv_list_statu
  TABLES
    pt_list.
  DATA:
    lt_dyn_where TYPE zca01_t_dyn_sel.
  FIELD-SYMBOLS:
    <lfs_statu>      TYPE zcestatu,
    <lfs_statu_icon> TYPE zcestatu_icon,
    <lfs_statu_msg>  TYPE zcestatu_msg.

* 실행상태 관련 필드 필드심볼 지정
  ASSIGN COMPONENT
    'STATU' OF STRUCTURE pt_list TO <lfs_statu>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_ICON' OF STRUCTURE pt_list TO <lfs_statu_icon>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_MSG' OF STRUCTURE pt_list TO <lfs_statu_msg>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* 실행상태 값이 있는 건 확인
  APPEND 'STATU NE SPACE' TO lt_dyn_where.

  LOOP AT pt_list
    WHERE (lt_dyn_where).
    EXIT.
  ENDLOOP.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  CLEAR:
    <lfs_statu>,
    <lfs_statu_icon>,
    <lfs_statu_msg>.

  PERFORM icon_create_for_statu
    USING
      <lfs_statu>
    CHANGING
      <lfs_statu_icon>.

* 실행상태 값이 있는 건만 초기화
  MODIFY pt_list
    TRANSPORTING
      ('STATU')
      ('STATU_ICON')
      ('STATU_MSG')
    WHERE (lt_dyn_where).

ENDFORM.                    " INIT_ALV_LIST_STATU
*&---------------------------------------------------------------------*
*&      Form  INIT_ALV_LIST_STATU_X
*&---------------------------------------------------------------------*
FORM init_alv_list_statu_x
  TABLES
    pt_list.
  DATA:
    lt_dyn_where TYPE zca01_t_dyn_sel.
  FIELD-SYMBOLS:
    <lfs_statu>      TYPE zcestatu,
    <lfs_statu_icon> TYPE zcestatu_icon,
    <lfs_statu_msg>  TYPE zcestatu_msg.

* 실행상태 관련 필드 필드심볼 지정
  ASSIGN COMPONENT
    'STATU' OF STRUCTURE pt_list TO <lfs_statu>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_ICON' OF STRUCTURE pt_list TO <lfs_statu_icon>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_MSG' OF STRUCTURE pt_list TO <lfs_statu_msg>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* 실행상태 값이 있는 건 확인
  APPEND 'STATU NE SPACE' TO lt_dyn_where.
  APPEND 'AND STATU NE ''S''' TO lt_dyn_where.

  LOOP AT pt_list
    WHERE (lt_dyn_where).
    EXIT.
  ENDLOOP.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  CLEAR:
    <lfs_statu>,
    <lfs_statu_icon>,
    <lfs_statu_msg>.

  PERFORM icon_create_for_statu
    USING
      <lfs_statu>
    CHANGING
      <lfs_statu_icon>.

* 실행상태 값이 있는 건만 초기화
  MODIFY pt_list
    TRANSPORTING
      ('STATU')
      ('STATU_ICON')
      ('STATU_MSG')
    WHERE (lt_dyn_where).

ENDFORM.                    " INIT_ALV_LIST_STATU_X
*&---------------------------------------------------------------------*
*&      Form  GET_CSKS_KOKRS
*&---------------------------------------------------------------------*
FORM get_csks_kokrs
  USING
   VALUE(p_kostl) TYPE kostl
   VALUE(p_datum) TYPE datum
 CHANGING
   p_kokrs TYPE kokrs.

  CLEAR:
    p_kokrs.

  CHECK p_kostl IS NOT INITIAL.

  SELECT SINGLE
    kokrs
    FROM csks
    INTO p_kokrs
    WHERE kostl EQ p_kostl
      AND datbi GE p_datum
      AND datab LE p_datum.

ENDFORM.                    " GET_CSKS_KOKRS
*&---------------------------------------------------------------------*
*&      Form  TH_USER_INFO
*&---------------------------------------------------------------------*
FORM th_user_info
  USING
    VALUE(p_uname) TYPE sy-uname
  CHANGING
    p_terminal
    p_addrstr.
  DATA:
    l_terminal TYPE text100,
    l_addrstr  TYPE ni_nodeaddr.

  CALL FUNCTION 'TH_USER_INFO'
    EXPORTING
      client   = sy-mandt
      user     = p_uname
*     CHECK_GUI           = 0
    IMPORTING
*     HOSTADDR =
      terminal = l_terminal
*     ACT_SESSIONS        =
*     MAX_SESSIONS        =
*     MY_SESSION          =
*     MY_INTERNAL_SESSION =
*     TASK_STATE          =
*     UPDATE_REC_EXIST    =
*     TID      =
*     GUI_CHECK_FAILED    =
      addrstr  = l_addrstr
*     RC       =
    .

* Terminal
  p_terminal = l_terminal.
* IP 주소
  p_addrstr = l_addrstr.

ENDFORM.                    " TH_USER_INFO
*&---------------------------------------------------------------------*
*&      Form  SET_TEXT_EDITOR_FREE
*&---------------------------------------------------------------------*
FORM set_text_editor_free
  USING
    VALUE(p_text_editor) TYPE REF TO cl_gui_textedit
    VALUE(p_cont) TYPE REF TO cl_gui_custom_container.

  IF p_text_editor IS NOT INITIAL.
    CALL METHOD p_text_editor->free.
  ENDIF.

  IF p_cont IS NOT INITIAL.
    CALL METHOD p_cont->free.
  ENDIF.

  CLEAR:
    p_text_editor,
    p_cont.

ENDFORM.                    " SET_TEXT_EDITOR_FREE
*&---------------------------------------------------------------------*
*&      Form  CHECK_STRUCTURE_NAME
*&---------------------------------------------------------------------*
FORM check_structure_name
  USING
    VALUE(p_struname)
  CHANGING
    p_error.
  DATA:
    ls_dd02l TYPE dd02l.

  SELECT SINGLE *
    FROM dd02l
    INTO ls_dd02l
    WHERE tabname EQ p_struname
      AND as4local EQ zca01_a.
  IF sy-subrc NE 0.
    p_error = zca01_x.
  ENDIF.

ENDFORM.                    " CHECK_STRUCTURE_NAME
*&---------------------------------------------------------------------*
*&      Form  CONVERT_CHAR_TO_PACK
*&---------------------------------------------------------------------*
FORM convert_char_to_pack
  USING
    VALUE(p_input)
  CHANGING
    p_output.
  CHECK p_input IS NOT INITIAL.

  DATA:
    l_tmp_input(30),
    l_char_len        TYPE i,
    l_dec_part_len    TYPE i,
    l_int_part_len    TYPE i,
    l_char_packed(30).

* Input값을 임시 필드로 옮김
  l_tmp_input = p_input.
* 문자 길이
  DESCRIBE FIELD p_input LENGTH l_char_len
    IN CHARACTER MODE.
* 우측정렬
  SHIFT l_tmp_input+0(l_char_len) RIGHT DELETING TRAILING space.
* 소수부 길이
  DESCRIBE FIELD p_output DECIMALS l_dec_part_len.
* 정수부 길이
  l_int_part_len = l_char_len - l_dec_part_len.

* 문자숫자로 변환
  IF l_dec_part_len IS INITIAL.
    l_char_packed = l_tmp_input+0(l_char_len).
  ELSE.
    CONCATENATE
      l_tmp_input+0(l_int_part_len)
      '.'
      l_tmp_input+l_int_part_len(l_dec_part_len)
      INTO l_char_packed.
  ENDIF.

* 숫자 여부 확인
  IF NOT l_char_packed CO ' -.,0123456789'.
    RETURN.
  ENDIF.

  p_output = l_char_packed.

ENDFORM.                    " CONVERT_CHAR_TO_PACK
*&---------------------------------------------------------------------*
*&      Form  CONVERT_PACK_TO_CHAR
*&---------------------------------------------------------------------*
FORM convert_pack_to_char
  USING
    VALUE(p_input)
  CHANGING
    p_output.
  DATA:
    l_int_part_char(20),
    l_dec_part_char(10),
    l_char_packed(30),
    l_tmp_output(30).

* 0이면 SPACE로 함
  IF p_input IS INITIAL.
    l_tmp_output = '0'.
    PERFORM conversion_exit_alpha_input
      USING
        l_tmp_output
      CHANGING
        p_output.
    RETURN.
  ENDIF.

* 문자 숫자
  l_char_packed = p_input.
  CONDENSE l_char_packed.

* 숫자 여부 확인
  IF NOT l_char_packed CO ' .0123456789'.
    RETURN.
  ENDIF.
*
* 정수부와 소수부로 나눔
  SPLIT l_char_packed AT '.'
    INTO l_int_part_char
         l_dec_part_char.
  CONDENSE:
    l_int_part_char,
    l_dec_part_char.

* 소수점을 제외한 값
  CONCATENATE
    l_int_part_char
    l_dec_part_char
    INTO l_tmp_output.

* 결과
  PERFORM conversion_exit_alpha_input
    USING
      l_tmp_output
    CHANGING
      p_output.

ENDFORM.                    " CONVERT_PACK_TO_CHAR
*&---------------------------------------------------------------------*
*&      Form  CONVERT_CHAR_TO_PACKED_NUM
*&---------------------------------------------------------------------*
FORM convert_char_to_packed_num
  USING
    VALUE(p_input)
  CHANGING
    p_output.
  DATA:
    l_message TYPE zcemsg255.

  CALL FUNCTION 'RRBA_CONVERT_PACKED_NUMBER'
    EXPORTING
      i_char               = p_input
*     I_DECIMALS           = RRSI_C_SID-NOT_EXIST
*     I_DECIMAL_MARK       = '.'
*     I_DECIMAL_MARK_IN    =
*     I_SIGN_PRSNT         = ' '
    IMPORTING
*     E_VALUE_CHAR         =
*     E_VALUE_WRITE        =
*     E_VALUE_FLOAT        =
      e_value_packed       = p_output
*     E_TOO_MANY_DECIMALS  =
    EXCEPTIONS
      too_big              = 1
      input_not_legal      = 2
      illegal_sign_prsnt   = 3
      illegal_decimal_mark = 4
      OTHERS               = 5.

  IF sy-subrc NE 0.

    CASE sy-subrc.
      WHEN 1.
        l_message = 'Number Too Large'.
      WHEN 2.
        l_message = 'Value Entered Is Not a Number'.
      WHEN 3.
        l_message = 'Plus/Minus Sign Display Not Supported'.
      WHEN 4.
        l_message = 'Decimal Character Not Supported'.
    ENDCASE.

    MESSAGE e000(zca00) WITH
      l_message.

  ENDIF.

ENDFORM.                    " CONVERT_CHAR_TO_PACKED_NUM
*&---------------------------------------------------------------------*
*&      Form  CONVERT_CHAR_TO_DATE
*&---------------------------------------------------------------------*
FORM convert_char_to_date
  USING
    VALUE(p_input)
  CHANGING
    p_output.

* 일자/시간 관련 문자 제거
  PERFORM remove_non_date_time_char
    USING
      p_input
    CHANGING
      p_input.

* 변환: 외부일자에서 내부일자로 (화면변화과 유사)
  PERFORM convert_date_to_internal
    USING
      p_input
    CHANGING
      p_output.

ENDFORM.                    " CONVERT_CHAR_TO_DATE
*&---------------------------------------------------------------------*
*&      Form  CONVERT_DATE_TO_INTERNAL
*&---------------------------------------------------------------------*
FORM convert_date_to_internal
  USING
    VALUE(p_input)
  CHANGING
    p_output.

* 변환: 외부일자에서 내부일자로 (화면변화과 유사)
  CALL FUNCTION 'CONVERT_DATE_TO_INTERNAL'
    EXPORTING
      date_external            = p_input
      accept_initial_date      = 'X'
    IMPORTING
      date_internal            = p_output
    EXCEPTIONS
      date_external_is_invalid = 1
      OTHERS                   = 2.
  IF sy-subrc NE 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " CONVERT_DATE_TO_INTERNAL
*&---------------------------------------------------------------------*
*&      Form  CONVERT_CHAR_TO_TIME
*&---------------------------------------------------------------------*
FORM convert_char_to_time
  USING
    VALUE(p_input)
  CHANGING
    p_output.

* 일자/시간 관련 문자 제거
  PERFORM remove_non_date_time_char
    USING
      p_input
    CHANGING
      p_input.

* E&P measurement: convert character in time
  PERFORM oiu_me_char_to_time
    USING
      p_input
    CHANGING
      p_output.

ENDFORM.                    " CONVERT_CHAR_TO_TIME
*&---------------------------------------------------------------------*
*&      Form  OIU_ME_CHAR_TO_TIME
*&---------------------------------------------------------------------*
FORM oiu_me_char_to_time
  USING
    VALUE(p_input)
  CHANGING
    p_output.

* E&P measurement: convert character in time
  CALL FUNCTION 'OIU_ME_CHAR_TO_TIME'
    EXPORTING
      i_char      = p_input
    IMPORTING
      e_time      = p_output
    EXCEPTIONS
      error_found = 1
      OTHERS      = 2.
  IF sy-subrc NE 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " OIU_ME_CHAR_TO_TIME
*&---------------------------------------------------------------------*
*&      Form  CONVERT_CHAR_TO_NUMC
*&---------------------------------------------------------------------*
FORM convert_char_to_numc
  USING
    VALUE(p_input)
  CHANGING
    p_output.

* 일자/시간 관련 문자 제거
  PERFORM remove_non_numeric_char
    USING
      p_input
    CHANGING
      p_input.

* Conversion Exit NUMCV Input
  PERFORM conversion_exit_numcv_input
    USING
      p_input
    CHANGING
      p_output.

ENDFORM.                    " CONVERT_CHAR_TO_NUMC
*&---------------------------------------------------------------------*
*&      Form  CL_NLS_STRUC_CONTAINER
*&---------------------------------------------------------------------*
FORM cl_nls_struc_container
  CHANGING
    p_struc_cont TYPE REF TO cl_nls_struc_container.
  DATA:
    lt_cp      TYPE nls_langu_cp_tab,
    ls_cp_line TYPE nls_langu_cp_line.

  ls_cp_line-langu    = zca01_spras_ko.
  ls_cp_line-codepage = zca01_codepage_8500.

  INSERT ls_cp_line INTO TABLE lt_cp.

  p_struc_cont = cl_nls_struc_container=>create( lt_cp ).

ENDFORM.                    " CL_NLS_STRUC_CONTAINER
*&---------------------------------------------------------------------*
*&      Form  CONVERT_STRING_TO_STRUC
*&---------------------------------------------------------------------*
FORM convert_string_to_struc
  USING
    VALUE(p_string)
  CHANGING
    p_struc.
  DATA:
    l_struc_cont TYPE REF TO cl_nls_struc_container.

* Correct Alignment of Structures in Containers
  PERFORM cl_nls_struc_container
    CHANGING
      l_struc_cont.

* Convert container to structure
  PERFORM cont_to_struc
    USING
      l_struc_cont
      p_string
    CHANGING
      p_struc.

ENDFORM.                    " CONVERT_STRING_TO_STRUC
*&---------------------------------------------------------------------*
*&      Form  CONT_TO_STRUC
*&---------------------------------------------------------------------*
FORM cont_to_struc
  USING
    VALUE(p_struc_cont) TYPE REF TO cl_nls_struc_container
    VALUE(p_cont)
  CHANGING
    p_struc.

  TRY.
      CALL METHOD p_struc_cont->cont_to_struc
        EXPORTING
          cont  = p_cont
          langu = sy-langu
        IMPORTING
          struc = p_struc.
    CATCH cx_sy_conversion_codepage .
    CATCH cx_parameter_invalid_range .
  ENDTRY.

ENDFORM.                    " CONT_TO_STRUC
*&---------------------------------------------------------------------*
*&      Form  CONVERT_STRUC_TO_STRING
*&---------------------------------------------------------------------*
FORM convert_struc_to_string
  USING
    VALUE(p_struc)
  CHANGING
    p_string.
  DATA:
    l_struc_cont TYPE REF TO cl_nls_struc_container.

* Correct Alignment of Structures in Containers
  PERFORM cl_nls_struc_container
    CHANGING
      l_struc_cont.

* Convert structure to container
  PERFORM struc_to_cont
    USING
      l_struc_cont
      p_struc
    CHANGING
      p_string.

ENDFORM.                    " CONVERT_STRUC_TO_STRING
*&---------------------------------------------------------------------*
*&      Form  STRUC_TO_CONT
*&---------------------------------------------------------------------*
FORM struc_to_cont
  USING
    VALUE(p_struc_cont) TYPE REF TO cl_nls_struc_container
    VALUE(p_struc)
  CHANGING
    p_cont.

  TRY.
      CALL METHOD p_struc_cont->struc_to_cont
        EXPORTING
          struc = p_struc
          langu = sy-langu
        IMPORTING
          cont  = p_cont.
    CATCH cx_sy_conversion_codepage .
    CATCH cx_parameter_invalid_range .
  ENDTRY.

ENDFORM.                    " STRUC_TO_CONT
*&---------------------------------------------------------------------*
*&      Form  EXTRACT_FIELDVALUE_FROM_STRING
*&---------------------------------------------------------------------*
FORM extract_fieldvalue_from_string
  USING
    VALUE(p_fieldname)
    VALUE(p_struname)
    VALUE(p_string)
  CHANGING
    p_fieldvalue.
  DATA:
    lref_s_stru TYPE REF TO data.
  FIELD-SYMBOLS:
    <lfs_s_stru>    TYPE any,
    <lfs_fieldname> TYPE any.

* 개별부 개별필드 동적선언
  CREATE DATA lref_s_stru TYPE (p_struname).
  ASSIGN lref_s_stru->* TO <lfs_s_stru>.
  CHECK sy-subrc EQ 0.

* 개별부를 개별 필드로 변환
* Convert string to structure
  PERFORM convert_string_to_struc
    USING
      p_string
    CHANGING
      <lfs_s_stru>.

  ASSIGN COMPONENT
    p_fieldname OF STRUCTURE <lfs_s_stru> TO <lfs_fieldname>.
  IF sy-subrc EQ 0.
    p_fieldvalue = <lfs_fieldname>.
  ENDIF.

ENDFORM.                    " EXTRACT_FIELDVALUE_FROM_STRING
*&---------------------------------------------------------------------*
*&      Form  APPEND_RSPARAMS_DATA
*&---------------------------------------------------------------------*
FORM append_rsparams_data
  TABLES
    pt_rsparams STRUCTURE rsparams
  USING
    VALUE(p_selname) TYPE rsscr_name
    VALUE(p_kind) TYPE rsscr_kind
    VALUE(p_sign) TYPE tvarv_sign
    VALUE(p_option) TYPE tvarv_opti
    VALUE(p_low)
    VALUE(p_high).

* SELECT-OPTION / PARAMETER 이름
  pt_rsparams-selname = p_selname.
* 선택 유형(S/P)
  pt_rsparams-kind = p_kind.
* 포함/제외(I/E)
  pt_rsparams-sign = p_sign.
* 선택옵션 (EQ/BT/CP/...)
  pt_rsparams-option  = p_option.
* LOW 값
  pt_rsparams-low = p_low.
* HIGH 값
  pt_rsparams-high = p_high.

  APPEND pt_rsparams.
  CLEAR pt_rsparams.

ENDFORM.                    " APPEND_RSPARAMS_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_MAKTX
*&---------------------------------------------------------------------*
FORM get_maktx
  USING
    VALUE(p_matnr) TYPE matnr
  CHANGING
    p_maktx.

  SELECT SINGLE
    maktx
    FROM makt
    INTO p_maktx
    WHERE matnr EQ p_matnr
      AND spras EQ sy-langu.

ENDFORM.                    " GET_MAKTX
*&---------------------------------------------------------------------*
*&      Form  GET_MAT_MEINS
*&---------------------------------------------------------------------*
FORM get_mat_meins
  USING
    VALUE(p_matnr) TYPE matnr
  CHANGING
    p_meins.

  SELECT SINGLE
    meins
    FROM mara
    INTO p_meins
    WHERE matnr EQ p_matnr.

ENDFORM.                    " GET_MAT_MEINS
*&---------------------------------------------------------------------*
*&      Form  GET_CUSTOMER_NAME
*&---------------------------------------------------------------------*
FORM get_customer_name
  USING
    VALUE(p_kunnr) TYPE kunnr
  CHANGING
    p_name.
  CHECK NOT p_kunnr IS INITIAL.

  SELECT SINGLE
    name1
    FROM kna1
    INTO p_name
    WHERE kunnr EQ p_kunnr.

ENDFORM.                    " GET_CUSTOMER_NAME
*&---------------------------------------------------------------------*
*&      Form  UPLOAD_EXCEL_FILE
*&---------------------------------------------------------------------*
FORM upload_excel_file
  TABLES
    pt_updata
  USING
    VALUE(p_filename)
    VALUE(p_from_del_line)
    VALUE(p_to_del_line).

  CALL FUNCTION 'ZCA_UPLOAD_FROM_EXCEL_FILE'
    EXPORTING
      i_filename      = p_filename
      i_from_del_line = p_from_del_line
      i_to_del_line   = p_to_del_line
    TABLES
      t_excelfile     = pt_updata.

ENDFORM.                    " UPLOAD_EXCEL_FILE
*&---------------------------------------------------------------------*
*&      Form  MOVE_DATA_FROM_EXCEL_TO_LIST
*&---------------------------------------------------------------------*
FORM move_data_from_excel_to_list
  TABLES
    pt_list
    pt_dfies TYPE zcca_t_dfies
    pt_del_fname
  USING
    VALUE(p_fullpath)
    VALUE(p_chk_program) TYPE program
    VALUE(p_chk_subroutine) TYPE subroutine
    VALUE(p_from_del_line)
    VALUE(p_to_del_line)
  CHANGING
    p_error.
  DATA:
    lrf_t_excel TYPE REF TO data,  "업로드용 엑셀양식 데이터 구조용
    lrf_s_list  TYPE REF TO data,
    l_tabix     TYPE sy-tabix,
    lt_dfies    TYPE zcca_t_dfies WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_t_excel>      TYPE table,
    <lfs_s_excel>      TYPE any,
    <lfs_s_list>       TYPE any,
    <lfs_excel_fvalue> TYPE any,
    <lfs_list_fvalue>  TYPE any,
    <lfs_mandt>        TYPE sy-mandt,
    <lfs_recty>        TYPE zcerecty.

* 업로드용 엑셀양식의 데이터 구조로 인터널 테이블을
* 동적으로 생성함
  PERFORM excel_create_dynamic_table
    TABLES
      pt_dfies
      pt_del_fname      "업로드용 엑셀양식 데이터 구조 중 사용하지 않을 필드
      lt_dfies
    CHANGING
      lrf_t_excel.

* 엑셀 데이터용 인터널 테이블
  ASSIGN lrf_t_excel->* TO <lfs_t_excel>.

** 엑셀 데이터용 인터널 테이블의 Header line
*  CREATE DATA LRF_S_EXCEL LIKE LINE OF <LFS_T_EXCEL>.
*  ASSIGN LRF_S_EXCEL->* TO <LFS_S_EXCEL>.

* 엑셀로부터 파일 업로드
  PERFORM upload_excel_file
    TABLES
      <lfs_t_excel>
    USING
      p_fullpath
      p_from_del_line
      p_to_del_line.

* Upload할 데이터가 없으면 종료
  IF <lfs_t_excel>[] IS INITIAL.
    MESSAGE s000 DISPLAY LIKE 'E' WITH
      '업로드할 엑셀 데이터가 없습니다.'.
    p_error = zca01_x.
    RETURN.
  ENDIF.

* 기존 리스트에 엑셀 데이터 추가
  l_tabix = lines( pt_list ).

  CREATE DATA lrf_s_list LIKE LINE OF pt_list.
  ASSIGN lrf_s_list->* TO <lfs_s_list>.

  ASSIGN COMPONENT:
*    'MANDT' OF STRUCTURE <LFS_S_LIST> TO <LFS_MANDT>,
    'RECTY' OF STRUCTURE <lfs_s_list> TO <lfs_recty>.

  LOOP AT <lfs_t_excel>
    ASSIGNING <lfs_s_excel>.

*   엑셀값 ==> ALV값
    LOOP AT lt_dfies.

*     엑셀 데이터 필드 지정
      ASSIGN COMPONENT
        lt_dfies-fieldname OF STRUCTURE <lfs_s_excel>
        TO <lfs_excel_fvalue>.

      CONDENSE <lfs_excel_fvalue>.

*     리스트 데이터 필드
      ASSIGN COMPONENT
        lt_dfies-fieldname OF STRUCTURE <lfs_s_list>
        TO <lfs_list_fvalue>.

*     엑셀 데이터를 필드의 상태나 조건에 맞게
*     ALV 리스트용 데이터로 옮김
      PERFORM move_data_to_abap_type
        USING
          lt_dfies
          <lfs_excel_fvalue>
        CHANGING
          <lfs_list_fvalue>.

      CLEAR:
        lt_dfies.
    ENDLOOP.

**   클라이언트
*    IF <LFS_MANDT> IS ASSIGNED.
*      <LFS_MANDT> = SY-MANDT.
*    ENDIF.

*   레코드유형
    IF <lfs_recty> IS ASSIGNED.
      <lfs_recty> = zca01_recty_n.  "신규데이터
    ENDIF.

    l_tabix = l_tabix + 1.

*   필드값 유효성 체크
    PERFORM (p_chk_subroutine) IN PROGRAM (p_chk_program) IF FOUND
      USING
        l_tabix
      CHANGING
        <lfs_s_list>.

*   고정값 유효성 확인
    PERFORM check_domains_fixed_value
      TABLES
        lt_dfies
      CHANGING
        <lfs_s_list>.

    APPEND <lfs_s_list> TO pt_list.

    CLEAR:
      <lfs_s_list>,
      <lfs_s_excel>.
  ENDLOOP.

ENDFORM.                    " MOVE_DATA_FROM_EXCEL_TO_LIST
*&---------------------------------------------------------------------*
*&      Form  MOVE_DATA_FROM_EXCEL_TO_LIST_X
*&---------------------------------------------------------------------*
FORM move_data_from_excel_to_list_x
  TABLES
    pt_list
    pt_del_fname
  USING
    VALUE(p_fullpath)
    VALUE(p_struname)
    VALUE(p_from_del_line)
    VALUE(p_to_del_line)
  CHANGING
    p_error.
  DATA:
    lrf_t_excel TYPE REF TO data,  "업로드용 엑셀양식 데이터 구조용
    lrf_s_list  TYPE REF TO data,
    l_tabix     TYPE sy-tabix,
    lt_dfies    TYPE TABLE OF dfies WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_t_excel>      TYPE table,
    <lfs_s_excel>      TYPE any,
    <lfs_s_list>       TYPE any,
    <lfs_excel_fvalue> TYPE any,
    <lfs_list_fvalue>  TYPE any.

* 테이블 필드 정보
  PERFORM ddif_fieldinfo_get(ZCCAA10)
    TABLES
      lt_dfies
    USING
      p_struname.

* 업로드용 엑셀양식의 데이터 구조로 인터널 테이블을
* 동적으로 생성함
  PERFORM excel_create_dynamic_table_x
    TABLES
      lt_dfies
      pt_del_fname      "업로드용 엑셀양식 데이터 구조 중 사용하지 않을 필드
    CHANGING
      lrf_t_excel.

* 엑셀 데이터용 인터널 테이블
  ASSIGN lrf_t_excel->* TO <lfs_t_excel>.

* 엑셀로부터 파일 업로드
  PERFORM upload_excel_file
    TABLES
      <lfs_t_excel>
    USING
      p_fullpath
      p_from_del_line
      p_to_del_line.

* Upload할 데이터가 없으면 종료
  IF <lfs_t_excel>[] IS INITIAL.
    MESSAGE s000 DISPLAY LIKE 'E' WITH
      '업로드할 엑셀 데이터가 없습니다.'.
    p_error = zca01_x.
    RETURN.
  ENDIF.

* 기존 리스트에 엑셀 데이터 추가
  l_tabix = lines( pt_list ).

  CREATE DATA lrf_s_list LIKE LINE OF pt_list.
  ASSIGN lrf_s_list->* TO <lfs_s_list>.

  LOOP AT <lfs_t_excel>
    ASSIGNING <lfs_s_excel>.

*   엑셀값 ==> ALV값
    LOOP AT lt_dfies.

*     엑셀 데이터 필드 지정
      ASSIGN COMPONENT
        lt_dfies-fieldname OF STRUCTURE <lfs_s_excel>
        TO <lfs_excel_fvalue>.

      CONDENSE <lfs_excel_fvalue>.

*     리스트 데이터 필드
      ASSIGN COMPONENT
        lt_dfies-fieldname OF STRUCTURE <lfs_s_list>
        TO <lfs_list_fvalue>.

*     엑셀 데이터를 필드의 상태나 조건에 맞게
*     ALV 리스트용 데이터로 옮김
      PERFORM move_data_to_abap_type_x
        USING
          lt_dfies
          <lfs_excel_fvalue>
        CHANGING
          <lfs_list_fvalue>.

      CLEAR:
        lt_dfies.
    ENDLOOP.

    APPEND <lfs_s_list> TO pt_list.

    CLEAR:
      <lfs_s_list>,
      <lfs_s_excel>.
  ENDLOOP.

ENDFORM.                    " MOVE_DATA_FROM_EXCEL_TO_LIST
*&---------------------------------------------------------------------*
*&      Form  EXCEL_CREATE_DYNAMIC_TABLE
*&---------------------------------------------------------------------*
FORM excel_create_dynamic_table
  TABLES
    pt_dfies_i TYPE zcca_t_dfies
    pt_del_fname
    pt_dfies_o TYPE zcca_t_dfies
  CHANGING
    prf_t_excel.
  DATA:
    l_fname      TYPE fieldname,
    lt_fcat      TYPE lvc_t_fcat WITH HEADER LINE,
    lr_del_fname TYPE RANGE OF fieldname.

  pt_dfies_o[] = pt_dfies_i[].

* 파일로 받지 않을 필드 범위값 추가
  PERFORM append_del_fname_range_value
    TABLES
      pt_del_fname
      lr_del_fname.

* 파일로 받지 않을 필드 삭제
  IF lr_del_fname[] IS NOT INITIAL.
    DELETE pt_dfies_o
      WHERE fieldname IN lr_del_fname.
  ENDIF.

  LOOP AT pt_dfies_o.
*    MOVE-CORRESPONDING PT_DFIES_O TO LT_FCAT.
    lt_fcat-fieldname = pt_dfies_o-fieldname.

    lt_fcat-convexit = space.
    lt_fcat-rollname = 'TEXT255'.     "Data Element
    lt_fcat-datatype = 'CHAR'.        "Data Type
    lt_fcat-inttype = 'C'.            "ABAP 데이타유형 (C,D,N,...)
    lt_fcat-intlen = '000255'.        "내부길이 (Byte단위)
    lt_fcat-domname = 'TEXT255'.      "Domain
    lt_fcat-dd_outlen = '000255'.     "문자의 출력길이

*    LT_FCAT-CONVEXIT = SPACE.
*    LT_FCAT-ROLLNAME = 'TEXT100'.
*    LT_FCAT-DOMNAME  = 'TEXT100'.
*    LT_FCAT-INTLEN   = '200'.
*    LT_FCAT-INTTYPE  = 'C'.
*    LT_FCAT-DATATYPE = 'CHAR'.

    APPEND lt_fcat.
    CLEAR:
      lt_fcat,
      pt_dfies_o.
  ENDLOOP.

  CALL METHOD cl_alv_table_create=>create_dynamic_table
    EXPORTING
      it_fieldcatalog = lt_fcat[]
    IMPORTING
      ep_table        = prf_t_excel.

ENDFORM.                    " EXCEL_CREATE_DYNAMIC_TABLE
*&---------------------------------------------------------------------*
*&      Form  EXCEL_CREATE_DYNAMIC_TABLE_X
*&---------------------------------------------------------------------*
FORM excel_create_dynamic_table_x
  TABLES
    pt_dfies STRUCTURE dfies
    pt_del_fname
  CHANGING
    prf_t_excel.
  DATA:
    l_fname      TYPE fieldname,
    lt_fcat      TYPE lvc_t_fcat WITH HEADER LINE,
    lr_del_fname TYPE RANGE OF fieldname.

* 파일로 받지 않을 필드 범위값 추가
  PERFORM append_del_fname_range_value
    TABLES
      pt_del_fname
      lr_del_fname.

* 파일로 받지 않을 필드 삭제
  IF lr_del_fname[] IS NOT INITIAL.
    DELETE pt_dfies
      WHERE fieldname IN lr_del_fname.
  ENDIF.

  LOOP AT pt_dfies.
*    MOVE-CORRESPONDING PT_DFIES TO LT_FCAT.
    lt_fcat-fieldname = pt_dfies-fieldname.

    lt_fcat-convexit = space.
    lt_fcat-rollname = 'TEXT255'.     "Data Element
    lt_fcat-datatype = 'CHAR'.        "Data Type
    lt_fcat-inttype = 'C'.            "ABAP 데이타유형 (C,D,N,...)
    lt_fcat-intlen = '000255'.        "내부길이 (Byte단위)
    lt_fcat-domname = 'TEXT255'.      "Domain
    lt_fcat-dd_outlen = '000255'.     "문자의 출력길이

*    LT_FCAT-CONVEXIT = SPACE.
*    LT_FCAT-ROLLNAME = 'TEXT100'.
*    LT_FCAT-DOMNAME  = 'TEXT100'.
*    LT_FCAT-INTLEN   = '200'.
*    LT_FCAT-INTTYPE  = 'C'.
*    LT_FCAT-DATATYPE = 'CHAR'.

    APPEND lt_fcat.
    CLEAR:
      lt_fcat,
      pt_dfies.
  ENDLOOP.

  CALL METHOD cl_alv_table_create=>create_dynamic_table
    EXPORTING
      it_fieldcatalog = lt_fcat[]
    IMPORTING
      ep_table        = prf_t_excel.

ENDFORM.                    " EXCEL_CREATE_DYNAMIC_TABLE_X
*&---------------------------------------------------------------------*
*&      Form  APPEND_DEL_FNAME_RANGE_VALUE
*&---------------------------------------------------------------------*
FORM append_del_fname_range_value
  TABLES
    pt_del_fname
    pr_del_fname.
  DATA:
    l_fname TYPE fieldname.

* 파일로 받지 필드 추가
  LOOP AT pt_del_fname INTO l_fname.

    PERFORM set_range_value
      TABLES
        pr_del_fname
      USING
        zca01_i zca01_eq l_fname space.

    CLEAR:
      l_fname.
  ENDLOOP.

* 파일로 받지 고정필드 추가
  PERFORM set_range_value
    TABLES
      pr_del_fname
    USING:
      zca01_i zca01_eq 'MANDT' space.

ENDFORM.                    " APPEND_DEL_FNAME_RANGE_VALUE
*&---------------------------------------------------------------------*
*&      Form  MOVE_DATA_TO_ABAP_TYPE
*&---------------------------------------------------------------------*
FORM move_data_to_abap_type
  USING
    VALUE(ps_dfies) TYPE zcca_s_dfies
    VALUE(p_fr_fvalue)
  CHANGING
    p_to_fvalue.
  DATA:
    l_funcname TYPE funcname,  "/Function Name 변수
    ls_dd01l   TYPE dd01l.

  CLEAR:
    p_to_fvalue.

  CASE ps_dfies-inttype.

    WHEN zca01_inttype_lar_c.
      IF ps_dfies-convexit EQ space.
        p_to_fvalue = p_fr_fvalue.
      ELSE.
        CONCATENATE
          'CONVERSION_EXIT_'
          ps_dfies-convexit
          '_INPUT'
          INTO l_funcname .

        CASE ps_dfies-convexit.
          WHEN 'ABPSP'.
            IF p_fr_fvalue IS NOT INITIAL AND
               p_fr_fvalue NE '00000000'.
              CALL FUNCTION l_funcname
                EXPORTING
                  input  = p_fr_fvalue
                IMPORTING
                  output = p_to_fvalue.
            ENDIF.
          WHEN OTHERS.
            CALL FUNCTION l_funcname
              EXPORTING
                input  = p_fr_fvalue
              IMPORTING
                output = p_to_fvalue.
        ENDCASE.

      ENDIF.

    WHEN zca01_inttype_lar_d.
      PERFORM convert_char_to_date
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN zca01_inttype_lar_t.
      PERFORM convert_char_to_time
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN zca01_inttype_lar_n.
      PERFORM convert_char_to_numc
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN zca01_inttype_lar_p.
      PERFORM convert_char_to_packed_num
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN OTHERS.
      p_to_fvalue = p_fr_fvalue.

  ENDCASE.

  IF ps_dfies-domname IS NOT INITIAL AND
     ps_dfies-inttype EQ zca01_inttype_lar_c AND  "문자열
     ps_dfies-valexi EQ zca01_x.
    SELECT SINGLE *
      FROM dd01l
      INTO ls_dd01l
      WHERE domname EQ ps_dfies-domname.
    IF ls_dd01l-lowercase EQ space.
      TRANSLATE p_to_fvalue TO UPPER CASE.
    ENDIF.

  ENDIF.

ENDFORM.                    " MOVE_DATA_TO_ABAP_TYPE
*&---------------------------------------------------------------------*
*&      Form  MOVE_DATA_TO_ABAP_TYPE_X
*&---------------------------------------------------------------------*
FORM move_data_to_abap_type_x
  USING
    VALUE(ps_dfies) TYPE dfies
    VALUE(p_fr_fvalue)
  CHANGING
    p_to_fvalue.
  DATA:
    l_funcname TYPE funcname,  "/Function Name 변수
    ls_dd01l   TYPE dd01l.

  CLEAR:
    p_to_fvalue.

  CASE ps_dfies-inttype.

    WHEN zca01_inttype_lar_c.
      IF ps_dfies-convexit EQ space.
        p_to_fvalue = p_fr_fvalue.
      ELSE.
        CONCATENATE
          'CONVERSION_EXIT_'
          ps_dfies-convexit
          '_INPUT'
          INTO l_funcname .

        CASE ps_dfies-convexit.
          WHEN 'ABPSP'.
            IF p_fr_fvalue IS NOT INITIAL AND
               p_fr_fvalue NE '00000000'.
              CALL FUNCTION l_funcname
                EXPORTING
                  input  = p_fr_fvalue
                IMPORTING
                  output = p_to_fvalue.
            ENDIF.

          WHEN OTHERS.
            CALL FUNCTION l_funcname
              EXPORTING
                input  = p_fr_fvalue
              IMPORTING
                output = p_to_fvalue.

        ENDCASE.

      ENDIF.

    WHEN zca01_inttype_lar_d.
      PERFORM convert_char_to_date
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN zca01_inttype_lar_t.
      PERFORM convert_char_to_time
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN zca01_inttype_lar_n.
      PERFORM convert_char_to_numc
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN zca01_inttype_lar_p.
      PERFORM convert_char_to_packed_num
        USING
          p_fr_fvalue
        CHANGING
          p_to_fvalue.

    WHEN OTHERS.
      p_to_fvalue = p_fr_fvalue.

  ENDCASE.

  IF ps_dfies-domname IS NOT INITIAL AND
     ps_dfies-inttype EQ zca01_inttype_lar_c AND  "문자열
     ps_dfies-valexi EQ zca01_x.
*   도메인
    SELECT SINGLE *
      FROM dd01l
      INTO ls_dd01l
      WHERE domname EQ ps_dfies-domname.
    IF ls_dd01l-lowercase EQ space.
      TRANSLATE p_to_fvalue TO UPPER CASE.
    ENDIF.

  ENDIF.

ENDFORM.                    " MOVE_DATA_TO_ABAP_TYPE_X
*&---------------------------------------------------------------------*
*&      Form  DDIF_FIELDINFO_GET_FOR_FILE
*&---------------------------------------------------------------------*
FORM ddif_fieldinfo_get_for_file
  TABLES
    pt_del_fname
    pt_dfies_i TYPE zcca_t_dfies
    pt_dfies_o TYPE zcca_t_dfies
  CHANGING
    p_max_fields_cnt.
  DATA:
    lr_del_fname TYPE RANGE OF fieldname,
    lt_dfies     TYPE zcca_t_dfies.

  lt_dfies[] = pt_dfies_i[].

* 파일로 받지 않을 필드 범위값 추가
  PERFORM append_del_fname_range_value
    TABLES
      pt_del_fname
      lr_del_fname.

* 파일로 받지 않을 필드 삭제
  IF lr_del_fname[] IS NOT INITIAL.
    DELETE lt_dfies
      WHERE fieldname IN lr_del_fname.
  ENDIF.

* 필드수가 더 많은 구조의 값 선택
*  DATA(L_LINES) = LINES( LT_DFIES ).

  IF lines( lt_dfies ) GT p_max_fields_cnt.
    p_max_fields_cnt = lines( lt_dfies ).
  ENDIF.

* 테이블 필드 정보 모음
  APPEND LINES OF lt_dfies TO pt_dfies_o.

ENDFORM.                    " DDIF_FIELDINFO_GET_FOR_FILE
*&---------------------------------------------------------------------*
*&      Form  CREATE_DATA_OBJ_FOR_FILE
*&---------------------------------------------------------------------*
FORM create_data_obj_for_file
  USING
    VALUE(p_max_fields_cnt)
  CHANGING
    prf_t_data TYPE REF TO data.
  DATA:
    l_idx   TYPE numc3,
    lt_fcat TYPE lvc_t_fcat WITH HEADER LINE.

* 엑셀용 데이터 구조 생성
  DO p_max_fields_cnt TIMES.
    l_idx = sy-index.

    CONCATENATE
      'FLD'
      l_idx
      INTO lt_fcat-fieldname.         "Fieldname
    lt_fcat-convexit = space.
    lt_fcat-rollname = 'TEXT255'.     "Data Element
    lt_fcat-datatype = 'CHAR'.        "Data Type
    lt_fcat-inttype = 'C'.            "ABAP 데이타유형 (C,D,N,...)
    lt_fcat-intlen = '000255'.        "내부길이 (Byte단위)
    lt_fcat-domname = 'TEXT255'.      "Domain
    lt_fcat-dd_outlen = '000255'.     "문자의 출력길이

    APPEND lt_fcat.
    CLEAR lt_fcat.
  ENDDO.

  CALL METHOD cl_alv_table_create=>create_dynamic_table
    EXPORTING
      it_fieldcatalog = lt_fcat[]
    IMPORTING
      ep_table        = prf_t_data.

ENDFORM.                    " CREATE_DATA_OBJ_FOR_FILE
*&---------------------------------------------------------------------*
*&      Form  MODIFY_DDIF_FIELDTEXT
*&---------------------------------------------------------------------*
FORM modify_ddif_fieldtext
  TABLES
    pt_dfies STRUCTURE dfies
  USING
    VALUE(p_tabname)
    VALUE(p_fieldname)
    VALUE(p_fieldtext).
  FIELD-SYMBOLS:
    <lfs_s_dfies>   TYPE any,
    <lfs_fieldtext> TYPE any.

  READ TABLE pt_dfies ASSIGNING <lfs_s_dfies>
    WITH KEY
      ('TABNAME') = p_tabname
      ('FIELDNAME') = p_fieldname.

  CHECK sy-subrc EQ 0.

  ASSIGN COMPONENT:
    'FIELDTEXT' OF STRUCTURE <lfs_s_dfies> TO <lfs_fieldtext>.

  <lfs_fieldtext> = p_fieldtext.

ENDFORM.                    " MODIFY_DDIF_FIELDTEXT
*&---------------------------------------------------------------------*
*&      Form  MODIFY_DDIF_FIELDTEXT_X
*&---------------------------------------------------------------------*
FORM modify_ddif_fieldtext_x
  TABLES
    pt_dfies TYPE zcca_t_dfies
  USING
    VALUE(p_tabname)
    VALUE(ps_fcat) TYPE lvc_s_fcat.
  FIELD-SYMBOLS:
    <lfs_s_dfies>   TYPE any,
    <lfs_fieldtext> TYPE any,
    <lfs_reptext>   TYPE any,
    <lfs_scrtext_s> TYPE any,
    <lfs_scrtext_m> TYPE any,
    <lfs_scrtext_l> TYPE any.

  CHECK pt_dfies[] IS NOT INITIAL.

  READ TABLE pt_dfies ASSIGNING <lfs_s_dfies>
    WITH KEY
      ('TABNAME') = p_tabname
      ('FIELDNAME') = ps_fcat-fieldname.

  CHECK sy-subrc EQ 0.

  ASSIGN COMPONENT:
    'FIELDTEXT' OF STRUCTURE <lfs_s_dfies> TO <lfs_fieldtext>,
    'REPTEXT'   OF STRUCTURE <lfs_s_dfies> TO <lfs_reptext>,
    'SCRTEXT_S' OF STRUCTURE <lfs_s_dfies> TO <lfs_scrtext_s>,
    'SCRTEXT_M' OF STRUCTURE <lfs_s_dfies> TO <lfs_scrtext_m>,
    'SCRTEXT_L' OF STRUCTURE <lfs_s_dfies> TO <lfs_scrtext_l>.

  IF <lfs_fieldtext> NE ps_fcat-scrtext_l.
    <lfs_fieldtext> = ps_fcat-scrtext_l.
  ENDIF.

  IF <lfs_reptext> NE ps_fcat-reptext.
    <lfs_reptext> = ps_fcat-reptext.
  ENDIF.

  IF <lfs_scrtext_s> NE ps_fcat-scrtext_s.
    <lfs_scrtext_s> = ps_fcat-scrtext_s.
  ENDIF.

  IF <lfs_scrtext_m> NE ps_fcat-scrtext_m.
    <lfs_scrtext_m> = ps_fcat-scrtext_m.
  ENDIF.

  IF <lfs_scrtext_l> NE ps_fcat-scrtext_l.
    <lfs_scrtext_l> = ps_fcat-scrtext_l.
  ENDIF.

ENDFORM.                    " MODIFY_DDIF_FIELDTEXT_X
*&---------------------------------------------------------------------*
*&      Form  CREATE_DATA_FOR_EXCEL_OLE
*&---------------------------------------------------------------------*
FORM create_data_for_excel_ole
  TABLES
    pt_dfies STRUCTURE dfies
    pt_sheet_info TYPE zcca_t_sheet_info
    pt_exl_data
    pt_src_data
  USING
    VALUE(p_tabname) TYPE tabname
    VALUE(p_sheetname).
  DATA:
    lrf_s_exl_data TYPE REF TO data,
    l_idx          TYPE numc3,
    l_exl_fname    TYPE fieldname,
    l_funcname     TYPE funcname,  "/Function Name 변수
    lt_dfies       TYPE TABLE OF dfies WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_s_exl_data>,
    <lfs_exl_fvalue>,
    <lfs_s_src_data>,
    <lfs_src_fvalue>.

  CREATE DATA lrf_s_exl_data LIKE LINE OF pt_exl_data.

  ASSIGN lrf_s_exl_data->* TO <lfs_s_exl_data>.

* 해당테이블의 테이블 필드 정보 선택하면서
* 엑셀 데이터의 첫번째 행에 필드의 DATYTYPE을 넘김
  LOOP AT pt_dfies
    WHERE tabname EQ p_tabname.

*   엑셀 데이터의 필드
    l_idx = l_idx + '1'.

    CONCATENATE
      'FLD'
      l_idx
      INTO l_exl_fname.

    ASSIGN COMPONENT
      l_exl_fname OF STRUCTURE <lfs_s_exl_data> TO <lfs_exl_fvalue>.

*   ABAP 데이터유형 (C,D,N,...)
    CASE pt_dfies-inttype.

      WHEN zca01_inttype_lar_p.
        CONCATENATE
          pt_dfies-inttype
          pt_dfies-decimals
          INTO <lfs_exl_fvalue>.

      WHEN OTHERS.
        <lfs_exl_fvalue> = pt_dfies-inttype.

    ENDCASE.

*   해당 테이블의 필드 정보만 모음
    APPEND pt_dfies TO lt_dfies.

    CLEAR:
      l_exl_fname,
      pt_dfies.
  ENDLOOP.

* 위에서 만든 데이터유형 값을 엑셀 데이터에 추가
  APPEND <lfs_s_exl_data> TO pt_exl_data.

  CLEAR:
    l_idx,
    <lfs_s_exl_data>.

* 엑셀용 데이터에 추가할 해당 테이블의 필드텍스트
  LOOP AT lt_dfies.

*   엑셀 데이터의 필드
    l_idx = l_idx + '1'.

    CONCATENATE
      'FLD'
      l_idx
      INTO l_exl_fname.

    ASSIGN COMPONENT
      l_exl_fname OF STRUCTURE <lfs_s_exl_data> TO <lfs_exl_fvalue>.

    <lfs_exl_fvalue> = lt_dfies-fieldtext.

    CLEAR:
      l_exl_fname,
      lt_dfies.
  ENDLOOP.

* 엑셀 데이터에 추가
  APPEND <lfs_s_exl_data> TO pt_exl_data.

  CLEAR:
    l_idx,
    <lfs_s_exl_data>.

* 원천데이터 => 엑셀 데이터
  LOOP AT pt_src_data
    ASSIGNING <lfs_s_src_data>.

    LOOP AT lt_dfies.

*     엑셀 데이터의 필드
      l_idx = l_idx + '1'.

*     엑셀용 데이터에 추가할 해당 테이블의 필드텍스트
      CONCATENATE
        'FLD'
        l_idx
        INTO l_exl_fname.

      ASSIGN COMPONENT
        l_exl_fname OF STRUCTURE <lfs_s_exl_data> TO <lfs_exl_fvalue>.

*     원천 데이터 필드 지정
      ASSIGN COMPONENT
        lt_dfies-fieldname OF STRUCTURE <lfs_s_src_data>
        TO <lfs_src_fvalue>.

*     ABAP 데이타유형 (C,D,N,...)
      CASE lt_dfies-inttype.

        WHEN zca01_inttype_lar_c.
          IF lt_dfies-convexit EQ space.
            <lfs_exl_fvalue> = <lfs_src_fvalue>.

          ELSE.
            CLEAR l_funcname.

            CONCATENATE
              'CONVERSION_EXIT_'
              lt_dfies-convexit
              '_OUTPUT'
              INTO l_funcname.

            CASE lt_dfies-convexit.
              WHEN 'ABPSP'.
                IF <lfs_src_fvalue> IS NOT INITIAL AND
                   <lfs_src_fvalue> NE '00000000'.
                  CALL FUNCTION l_funcname
                    EXPORTING
                      input  = <lfs_src_fvalue>
                    IMPORTING
                      output = <lfs_exl_fvalue>.
                ENDIF.
              WHEN OTHERS.
                CALL FUNCTION l_funcname
                  EXPORTING
                    input  = <lfs_src_fvalue>
                  IMPORTING
                    output = <lfs_exl_fvalue>.
            ENDCASE.

          ENDIF.

        WHEN zca01_inttype_lar_d.
          WRITE <lfs_src_fvalue> TO <lfs_exl_fvalue>
            USING EDIT MASK '____-__-__'.

        WHEN zca01_inttype_lar_t.
          WRITE <lfs_src_fvalue> TO <lfs_exl_fvalue>
            USING EDIT MASK '__:__:__'.

        WHEN zca01_inttype_lar_p.
          <lfs_exl_fvalue> = <lfs_src_fvalue>.

        WHEN OTHERS.
          <lfs_exl_fvalue> = <lfs_src_fvalue>.

      ENDCASE.

      CONDENSE <lfs_exl_fvalue>.

      CLEAR:
        lt_dfies.
    ENDLOOP.

    APPEND <lfs_s_exl_data> TO pt_exl_data.

    CLEAR:
      l_idx,
      <lfs_s_exl_data>.
  ENDLOOP.

* Sheet 정보
  pt_sheet_info-tabname = p_tabname.
  pt_sheet_info-sheetname = p_sheetname.
  pt_sheet_info-row_cnt = lines( pt_src_data ) + 2.
  pt_sheet_info-fld_cnt = lines( lt_dfies ).

  APPEND pt_sheet_info.
  CLEAR pt_sheet_info.

ENDFORM.                    " CREATE_DATA_FOR_EXCEL_OLE
*&---------------------------------------------------------------------*
*&      Form  APPEND_DATA_FOR_FILE
*&---------------------------------------------------------------------*
FORM append_data_for_file
  TABLES
    pt_fcat TYPE lvc_t_fcat
    pt_src_data
    pt_fil_data
  USING
    VALUE(p_tabname) TYPE tabname.
  DATA:
    lrf_s_fil_data TYPE REF TO data,
    l_idx          TYPE numc3,
    l_fil_fname    TYPE fieldname,
    l_funcname     TYPE funcname,  "/Function Name 변수
    lt_fcat        TYPE lvc_t_fcat WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_s_fil_data>,
    <lfs_fil_fvalue>,
    <lfs_s_src_data>,
    <lfs_src_fvalue>.

  CREATE DATA lrf_s_fil_data LIKE LINE OF pt_fil_data.

  ASSIGN lrf_s_fil_data->* TO <lfs_s_fil_data>.

* 해당테이블의 테이블 필드 정보 선택하면서
* 파일 데이터의 첫번째 행에 열의 DATYTYPE을 넘김
  LOOP AT pt_fcat
    WHERE tabname EQ p_tabname.

*   해당 테이블의 필드 정보만 모음
    APPEND pt_fcat TO lt_fcat.

    CLEAR:
      pt_fcat.
  ENDLOOP.

* 파일용 데이터에 추가할 해당 테이블의 필드텍스트
  LOOP AT lt_fcat.

*   파일 데이터의 필드
    l_idx = l_idx + '1'.

    CONCATENATE
      'FLD'
      l_idx
      INTO l_fil_fname.

    ASSIGN COMPONENT
      l_fil_fname OF STRUCTURE <lfs_s_fil_data> TO <lfs_fil_fvalue>.

    <lfs_fil_fvalue> = lt_fcat-reptext.

    CLEAR:
      l_fil_fname,
      lt_fcat.
  ENDLOOP.

* 파일 데이터에 추가
  APPEND <lfs_s_fil_data> TO pt_fil_data.

  CLEAR:
    l_idx,
    <lfs_s_fil_data>.

* 원천데이터 => 파일 데이터
  LOOP AT pt_src_data
    ASSIGNING <lfs_s_src_data>.

    LOOP AT lt_fcat.

*     파일 데이터의 필드
      l_idx = l_idx + '1'.

*     파일용 데이터에 추가할 해당 테이블의 필드텍스트
      CONCATENATE
        'FLD'
        l_idx
        INTO l_fil_fname.

      ASSIGN COMPONENT
        l_fil_fname OF STRUCTURE <lfs_s_fil_data> TO <lfs_fil_fvalue>.

*     원천 데이터 필드 지정
      ASSIGN COMPONENT
        lt_fcat-fieldname OF STRUCTURE <lfs_s_src_data>
        TO <lfs_src_fvalue>.

*     ABAP 데이타유형 (C,D,N,...)
      CASE lt_fcat-inttype.

        WHEN zca01_inttype_lar_c.
          IF lt_fcat-convexit EQ space.
            <lfs_fil_fvalue> = <lfs_src_fvalue>.

          ELSE.
            CLEAR l_funcname.

            CONCATENATE
              'CONVERSION_EXIT_'
              lt_fcat-convexit
              '_OUTPUT'
              INTO l_funcname.

            CASE lt_fcat-convexit.
              WHEN 'ABPSP'.
                IF <lfs_src_fvalue> IS NOT INITIAL AND
                   <lfs_src_fvalue> NE '00000000'.
                  CALL FUNCTION l_funcname
                    EXPORTING
                      input  = <lfs_src_fvalue>
                    IMPORTING
                      output = <lfs_fil_fvalue>.
                ENDIF.
              WHEN OTHERS.
                CALL FUNCTION l_funcname
                  EXPORTING
                    input  = <lfs_src_fvalue>
                  IMPORTING
                    output = <lfs_fil_fvalue>.
            ENDCASE.

          ENDIF.

        WHEN zca01_inttype_lar_d.
          WRITE <lfs_src_fvalue> TO <lfs_fil_fvalue>
            USING EDIT MASK '____-__-__'.

        WHEN zca01_inttype_lar_t.
          WRITE <lfs_src_fvalue> TO <lfs_fil_fvalue>
            USING EDIT MASK '__:__:__'.

        WHEN zca01_inttype_lar_p.
          <lfs_fil_fvalue> = <lfs_src_fvalue>.

        WHEN OTHERS.
          <lfs_fil_fvalue> = <lfs_src_fvalue>.

      ENDCASE.

      CONDENSE <lfs_fil_fvalue>.

      CLEAR:
        lt_fcat.
    ENDLOOP.

    APPEND <lfs_s_fil_data> TO pt_fil_data.

    CLEAR:
      l_idx,
      <lfs_s_fil_data>.
  ENDLOOP.

ENDFORM.                    " APPEND_DATA_FOR_FILE
*&---------------------------------------------------------------------*
*&      Form  NUMERIC_CHECK
*&---------------------------------------------------------------------*
FORM numeric_check
  USING
    VALUE(p_input)
  CHANGING
    p_htype.

  CLEAR:
    p_htype.

  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      string_in = p_input
    IMPORTING
*     STRING_OUT       =
      htype     = p_htype.

ENDFORM.                    " NUMERIC_CHECK
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_SALES_ORDER
*&---------------------------------------------------------------------*
FORM display_sales_order
  USING
    VALUE(p_vbeln).

  SET PARAMETER ID 'AUN' FIELD p_vbeln.

  CALL TRANSACTION 'VA03'
    AND SKIP FIRST SCREEN.

ENDFORM.                    " DISPLAY_SALES_ORDER
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_BILLING_DOCUMENT
*&---------------------------------------------------------------------*
FORM display_billing_document
  USING
    VALUE(p_vbeln).

  SET PARAMETER ID 'VF' FIELD p_vbeln.

  CALL TRANSACTION 'VF03'
    AND SKIP FIRST SCREEN.

ENDFORM.                    " DISPLAY_BILLING_DOCUMENT
*&---------------------------------------------------------------------*
*&      Form  RP_CALC_DATE_IN_INTERVAL
*&---------------------------------------------------------------------*
FORM rp_calc_date_in_interval
  USING
    VALUE(p_frdat)
    VALUE(p_days)
    VALUE(p_months)
    VALUE(p_signum)
    VALUE(p_years)
  CHANGING
    p_todat.
  DATA:
    l_date      TYPE p0001-begda,
    l_days      TYPE t5a4a-dlydy,
    l_months    TYPE  t5a4a-dlymo,
    l_signum    TYPE  t5a4a-split,
    l_years     TYPE  t5a4a-dlyyr,
    l_calc_date TYPE p0001-begda.

  l_date   = p_frdat.
  l_days   = p_days.
  l_months = p_months.
  l_signum = p_signum.
  l_years  = p_years.

  CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
    EXPORTING
      date      = l_date
      days      = l_days
      months    = l_months
      signum    = l_signum
      years     = l_years
    IMPORTING
      calc_date = l_calc_date.

  p_todat = l_calc_date.

ENDFORM.                    " RP_CALC_DATE_IN_INTERVAL
*&---------------------------------------------------------------------*
*&      Form  FIMA_DAYS_AND_MONTHS_AND_YEARS
*&---------------------------------------------------------------------*
FORM fima_days_and_months_and_years
  USING
    VALUE(p_frdat)
    VALUE(p_days)
    VALUE(p_months)
    VALUE(p_signum)
    VALUE(p_years)
  CHANGING
    p_todat.
  DATA:
    l_date      TYPE p0001-begda,
    l_days      TYPE t5a4a-dlydy,
    l_months    TYPE  t5a4a-dlymo,
    l_signum    TYPE  t5a4a-split,
    l_years     TYPE  t5a4a-dlyyr,
    l_calc_date TYPE p0001-begda.

  l_date   = p_frdat.
  l_days   = p_days.
  l_months = p_months.
  l_signum = p_signum.
  l_years  = p_years.

  CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
    EXPORTING
      date      = l_date
      days      = l_days
      months    = l_months
      signum    = l_signum
      years     = l_years
    IMPORTING
      calc_date = l_calc_date.

  p_todat = l_calc_date.

ENDFORM.                    " FIMA_DAYS_AND_MONTHS_AND_YEARS
*&---------------------------------------------------------------------*
*&      Form  SET_RSPARAMS
*&---------------------------------------------------------------------*
FORM set_rsparams
  TABLES
    pt_rsparams STRUCTURE rsparams
  USING
    VALUE(p_selname)
    VALUE(p_kind) TYPE rsscr_kind
    VALUE(p_sign) TYPE tvarv_sign
    VALUE(p_option) TYPE tvarv_opti
    VALUE(p_low)
    VALUE(p_high).

  pt_rsparams-selname = p_selname.
  pt_rsparams-kind    = p_kind.
  pt_rsparams-sign    = p_sign.
  pt_rsparams-option  = p_option.
  pt_rsparams-low     = p_low.
  pt_rsparams-high    = p_high.
  APPEND pt_rsparams.
  CLEAR  pt_rsparams.

ENDFORM.                    " SET_RSPARAMS
*&---------------------------------------------------------------------*
*&      Form  F4_HELP_FOR_MONAT
*&---------------------------------------------------------------------*
FORM f4_help_for_monat
  USING
    VALUE(p_fieldname)
  CHANGING
    p_monat TYPE monat.

  DATA:
    l_index(2) TYPE n,
    l_id       TYPE vrm_id,
    lt_values  TYPE vrm_values WITH HEADER LINE.

  l_id = p_fieldname.

  DO 12 TIMES.
    l_index = sy-index.
    lt_values-key = l_index.
    CONCATENATE
      l_index
      '월'
      INTO lt_values-text.
    APPEND lt_values.
    CLEAR lt_values.
  ENDDO.


  CALL FUNCTION 'VRM_SET_VALUES'
    EXPORTING
      id     = l_id
      values = lt_values[].

ENDFORM.                    " F4_HELP_FOR_MONAT
*&---------------------------------------------------------------------*
*&      Form  CHECK_DOMAINS_FIXED_VALUE
*&---------------------------------------------------------------------*
FORM check_domains_fixed_value
  TABLES
    pt_dfies TYPE zcca_t_dfies
  CHANGING
    ps_list.
  FIELD-SYMBOLS:
    <lfs_statu>      TYPE zcestatu,
    <lfs_statu_msg>  TYPE zcestatu_msg,
    <lfs_statu_icon> TYPE zcestatu_icon,
    <lfs_fvalue>     TYPE any.
  DATA:
    lr_fixed_value TYPE ZcCA_RT_SSTRING,
    l_check        TYPE ZCCACHARX.

* 상태
  ASSIGN COMPONENT
    'STATU' OF STRUCTURE ps_list TO <lfs_statu>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* 상태메세지
  ASSIGN COMPONENT
    'STATU_MSG' OF STRUCTURE ps_list TO <lfs_statu_msg>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* 상태메세지
  ASSIGN COMPONENT
    'STATU_ICON' OF STRUCTURE ps_list TO <lfs_statu_icon>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* 고정값이 있는 도메인을 사용하는 필드만 확인
  LOOP AT pt_dfies
    WHERE domname IS NOT INITIAL
      AND valexi EQ zca01_x
      AND text_fixed_value IS INITIAL.

*   필드값
    ASSIGN COMPONENT
      pt_dfies-fieldname OF STRUCTURE ps_list TO <lfs_fvalue>.
    IF sy-subrc NE 0.
      CLEAR:
        pt_dfies.
      CONTINUE.
    ENDIF.

*   도메인의 고정값으로 부터 범위값 만듦
    PERFORM append_fixed_value_range_value
      TABLES
        lr_fixed_value
      USING
        pt_dfies-domname.

*   고정값 확인
    IF <lfs_fvalue> NOT IN lr_fixed_value.
*     상태
      <lfs_statu> = zca01_msgty_e.

*     상태메세지 오류 처리
      CONCATENATE
        <lfs_statu_msg>
        '|<'
        pt_dfies-fieldtext
        '> 미등록 고정값 ['
        pt_dfies-domname
        ']'
        INTO <lfs_statu_msg>.
    ENDIF.

*   loop실행여부
    l_check = zca01_x.

    CLEAR:
      lr_fixed_value[],
      pt_dfies.
  ENDLOOP.

  IF l_check EQ zca01_x.
*   상태아이콘
    PERFORM icon_create_for_statu
      USING
        <lfs_statu>
      CHANGING
        <lfs_statu_icon>.
  ENDIF.

ENDFORM.                    " CHECK_DOMAINS_FIXED_VALUE
*&---------------------------------------------------------------------*
*&      Form  APPEND_FIXED_VALUE_RANGE_VALUE
*&---------------------------------------------------------------------*
FORM append_fixed_value_range_value
  TABLES
    pr_fixed_value
  USING
    VALUE(p_domname) TYPE domname.
  DATA:
    lt_dd07v TYPE TABLE OF dd07v WITH HEADER LINE.

* 고정값
  PERFORM ddut_domvalues_get
    TABLES
      lt_dd07v
    USING
      p_domname.

  LOOP AT lt_dd07v.
    IF lt_dd07v-domvalue_l IS NOT INITIAL AND
       lt_dd07v-domvalue_h IS NOT INITIAL.
*     범위값 추가
      PERFORM set_range_value
        TABLES
          pr_fixed_value
        USING
          zca01_i
          zca01_bt
          lt_dd07v-domvalue_l
          lt_dd07v-domvalue_h.

    ELSE.
*     범위값 추가
      PERFORM set_range_value
        TABLES
          pr_fixed_value
        USING
          zca01_i
          zca01_eq
          lt_dd07v-domvalue_l
          space.

    ENDIF.

    CLEAR:
      lt_dd07v.
  ENDLOOP.

ENDFORM.                    " APPEND_FIXED_VALUE_RANGE_VALUE
*&---------------------------------------------------------------------*
*&      Form  CALL_TRANSACTION_CKM3N
*&---------------------------------------------------------------------*
FORM call_transaction_ckm3n
  USING
    VALUE(p_matnr)
    VALUE(p_werks)
    VALUE(p_bwtar)
    VALUE(p_monat)
    VALUE(p_gjahr).

  DATA:
    l_poper LIKE mlkey-poper.

  CONCATENATE
    '0'
    p_monat
    INTO l_poper.

  SET PARAMETER ID 'MAT'  FIELD p_matnr.
  SET PARAMETER ID 'WRK'  FIELD p_werks.
  SET PARAMETER ID 'BWT'  FIELD p_bwtar.
  SET PARAMETER ID 'POPR' FIELD l_poper.
  SET PARAMETER ID 'BDTJ' FIELD p_gjahr.
  CALL TRANSACTION 'CKM3N'.

ENDFORM.                    " CALL_TRANSACTION_CKM3N
*&---------------------------------------------------------------------*
*&      Form  GET_TABNAME_TEXT
*&---------------------------------------------------------------------*
FORM get_tabname_text
  USING
    VALUE(p_tabname) TYPE tabname
  CHANGING
    p_ddtext.

  SELECT SINGLE
    ddtext
    FROM dd02t
    INTO p_ddtext
    WHERE tabname EQ p_tabname
      AND ddlanguage EQ sy-langu
      AND as4local EQ zca01_a.

ENDFORM.                    " GET_TABNAME_TEXT
*&---------------------------------------------------------------------*
*&      Form  GET_PROGRAM_TEXT
*&---------------------------------------------------------------------*
FORM get_program_text
  USING
    VALUE(p_name) TYPE programm
  CHANGING
    p_text.

  SELECT SINGLE
    text
    FROM trdirt
    INTO p_text
    WHERE name EQ p_name
      AND sprsl EQ sy-langu.

ENDFORM.                    " GET_PROGRAM_TEXT
*---------------------------------------------------------------------*
*&      Form  GET_PROGRAM_INFO
*---------------------------------------------------------------------*
FORM get_program_info
  CHANGING
    p_funcname
    p_progname
    p_formname.
  DATA:
*    LT_ABAP_CALLSTACK TYPE ABAP_CALLSTACK WITH HEADER LINE,
    lt_sys_callst TYPE sys_callst WITH HEADER LINE.

  CALL FUNCTION 'SYSTEM_CALLSTACK'
    EXPORTING
      max_level    = 0
    IMPORTING
*     CALLSTACK    = LT_ABAP_CALLSTACK[]
      et_callstack = lt_sys_callst[].

  DELETE lt_sys_callst
    WHERE progname  EQ 'ZCCAA10'
      AND eventtype EQ 'FORM'
      AND ( eventname EQ 'GET_PROGRAM_INFO' OR
            eventname EQ 'CREATE_IF_ERROR_DATA' ).

* Function name
  READ TABLE lt_sys_callst
    WITH KEY
      eventtype = 'FUNC'.
  IF sy-subrc EQ 0.
    p_funcname = lt_sys_callst-eventname.
    CLEAR lt_sys_callst.
  ENDIF.

* Program name 및 Form name
  READ TABLE lt_sys_callst
    WITH KEY
      eventtype = 'FORM'.
  IF sy-subrc EQ 0.
    p_progname = lt_sys_callst-progname.
    p_formname = lt_sys_callst-eventname.
    CLEAR lt_sys_callst.
  ENDIF.

ENDFORM.                    " GET_PROGRAM_INFO
*&---------------------------------------------------------------------*
*&      Form  MD_CONVERT_MATERIAL_UNIT
*&---------------------------------------------------------------------*
FORM md_convert_material_unit
  USING
    VALUE(p_matnr)
    VALUE(p_in_meins)
    VALUE(p_out_meins)
    VALUE(p_in_menge)
  CHANGING
    p_out_menge.

  CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
    EXPORTING
      i_matnr              = p_matnr
      i_in_me              = p_in_meins
      i_out_me             = p_out_meins
      i_menge              = p_in_menge
    IMPORTING
      e_menge              = p_out_menge
    EXCEPTIONS
      error_in_application = 1
      error                = 2
      OTHERS               = 3.

ENDFORM.                    " MD_CONVERT_MATERIAL_UNIT
*&---------------------------------------------------------------------*
*&      Form  ME_DISPLAY_PURCHASE_DOCUMENT
*&---------------------------------------------------------------------*
FORM me_display_purchase_document
  USING
    VALUE(p_ebeln)
    VALUE(p_ebelp).

  CALL FUNCTION 'ME_DISPLAY_PURCHASE_DOCUMENT'
    EXPORTING
      i_ebeln = p_ebeln
      i_ebelp = p_ebelp.

ENDFORM.                    " ME_DISPLAY_PURCHASE_DOCUMENT
*&---------------------------------------------------------------------*
*&      Form  SSF_FUNCTION_MODULE_NAME
*&---------------------------------------------------------------------*
FORM ssf_function_module_name
  USING
    VALUE(p_form_name)
  CHANGING
    p_func_name.

* 스마트폼용 함수
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = p_form_name
    IMPORTING
      fm_name            = p_func_name
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.

  IF sy-subrc NE 0.
    MESSAGE ID sy-msgid TYPE zca01_msgty_i
      NUMBER sy-msgno DISPLAY LIKE 'E' WITH
        sy-msgv1
        sy-msgv2
        sy-msgv3
        sy-msgv4.
  ENDIF.

ENDFORM.                    " SSF_FUNCTION_MODULE_NAME
*&---------------------------------------------------------------------*
*&      Form  SSF_SET_PRINTER_PARA
*&---------------------------------------------------------------------*
FORM ssf_set_printer_para
  USING
    VALUE(p_ucomm)
    VALUE(p_pdest)
  CHANGING
    ps_cpara TYPE ssfctrlop
    ps_oopt TYPE ssfcompop.

* 스마트 서식: 컨트롤 구조
  CASE p_ucomm.

    WHEN 'PRVW'.  "미리보기
      NEW-PAGE PRINT OFF.
      ps_cpara-preview = zca01_x.

    WHEN 'PDF'.   "OTF 테이블에 리턴
      ps_cpara-getotf = zca01_x.

  ENDCASE.

  ps_cpara-no_dialog = zca01_x.  "설정창 사용안함

* SAP 스마트 서식: 스마트 편집기 (전송) 옵션
  ps_oopt-tddest = p_pdest.           "출력 장치
  ps_oopt-tdnewid = zca01_x.          "신규 스풀 요청
*  PS_OOPT-TDIMMED = ZCA01_X.          "즉시 스풀 인쇄
  ps_oopt-tddelete = zca01_x.         "즉시 스풀 삭제

ENDFORM.                    " SSF_SET_PRINTER_PARA
*&---------------------------------------------------------------------*
*&      Form  CONVERT_OTF_N_DOWNLOAD
*&---------------------------------------------------------------------*
FORM convert_otf_n_download
  TABLES
    pt_otf TYPE tsfotf
  USING
    VALUE(p_fpath)      "TYPE ZCAFILEPATH
    VALUE(p_filename).  "TYPE STRING.

  CHECK pt_otf[] IS NOT INITIAL.

  DATA:
    l_doc_size     TYPE i,
    l_transfer_bin TYPE sx_boolean,
    lt_content_txt TYPE soli_tab,
    ls_content_txt TYPE soli,
    lt_content_bin TYPE solix_tab,
    lt_objhead     TYPE soli_tab,
    l_len_in       TYPE sood-objlen,
    lt_otf         TYPE TABLE OF solisti1 WITH HEADER LINE,
    l_fullpath     TYPE string.

  LOOP AT pt_otf.
    IF pt_otf-tdprintcom = 'RD' AND
       pt_otf-tdprintpar(1) = 'T'.
      CONTINUE.
    ENDIF.

    CONCATENATE
      pt_otf-tdprintcom
      pt_otf-tdprintpar
      INTO ls_content_txt.

    APPEND ls_content_txt TO lt_content_txt.
    CLEAR ls_content_txt.

    CLEAR:
      pt_otf.
  ENDLOOP.

  CALL FUNCTION 'SX_OBJECT_CONVERT_OTF_PDF'
    EXPORTING
      format_src      = 'OTF'
      format_dst      = 'PDF'
      devtype         = 'PRINTER'
    CHANGING
      transfer_bin    = l_transfer_bin
      content_txt     = lt_content_txt
      content_bin     = lt_content_bin
      objhead         = lt_objhead
      len             = l_len_in
    EXCEPTIONS
      err_conv_failed = 1
      OTHERS          = 2.

* 파일경로
  CONCATENATE
    p_fpath
    '\'
    p_filename
    '.pdf'
    INTO l_fullpath.

  CALL FUNCTION 'GUI_DOWNLOAD'
    EXPORTING
      bin_filesize     = l_doc_size
      filename         = l_fullpath
      filetype         = 'BIN'
*     DAT_MODE         = 'X'
*     WRITE_FIELD_SEPARATOR = 'X'
    TABLES
      data_tab         = lt_content_bin
*     FIELDNAMES       = PT_HEADER
    EXCEPTIONS
      file_write_error = 01
      no_batch         = 04
      unknown_error    = 05
      OTHERS           = 99.

  CASE sy-subrc.
    WHEN 0.

    WHEN OTHERS.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*             WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDCASE.

ENDFORM.                    " CONVERT_OTF_N_DOWNLOAD
*&---------------------------------------------------------------------*
*&      Form  GET_PRINT_PARAMETERS
*&---------------------------------------------------------------------*
FORM get_print_parameters
  USING
    VALUE(p_dest)
    VALUE(p_layout)
  CHANGING
    ps_params TYPE pri_params
    p_valid.

  CALL FUNCTION 'GET_PRINT_PARAMETERS'
    EXPORTING
      destination    = p_dest
      immediately    = zca01_x
      release        = zca01_x
      new_list_id    = zca01_x
*     LINE_SIZE      = 110
*     LINE_COUNT     = 65
      layout         = p_layout
      no_dialog      = zca01_x
    IMPORTING
      out_parameters = ps_params
      valid          = p_valid.

ENDFORM.                    " GET_PRINT_PARAMETERS
*&---------------------------------------------------------------------*
*&      Form  GET_PRINT_PARAMETERS_PDF
*&---------------------------------------------------------------------*
FORM get_print_parameters_pdf
  USING
    VALUE(p_layout)
  CHANGING
    ps_params TYPE pri_params
    p_valid.
  DATA:
    ls_arcpar TYPE arc_params.

  CALL FUNCTION 'GET_PRINT_PARAMETERS'
    EXPORTING
      in_archive_parameters  = ls_arcpar
      in_parameters          = ps_params
*     LINE_SIZE              = 110
*     LINE_COUNT             = 65
      layout                 = p_layout
      no_dialog              = zca01_x
    IMPORTING
      out_archive_parameters = ls_arcpar
      out_parameters         = ps_params
      valid                  = p_valid.

  ps_params-prrel = space.
  ps_params-primm = space.

ENDFORM.                    " GET_PRINT_PARAMETERS_PDF
*&---------------------------------------------------------------------*
*&      Form  PDF_DOWNLOAD_FILE
*&---------------------------------------------------------------------*
FORM pdf_download_file
  TABLES
    pt_content_bin
  USING
    VALUE(p_doc_size)
    VALUE(p_filename).
  DATA:
    l_fullpath TYPE string.

  CONCATENATE
    'D:\Application_Temp\'
    p_filename
    '.PDF'
    INTO l_fullpath.

  CALL FUNCTION 'GUI_DOWNLOAD'
    EXPORTING
      bin_filesize     = p_doc_size
      filename         = l_fullpath
      filetype         = 'BIN'
*     DAT_MODE         = 'X'
*     WRITE_FIELD_SEPARATOR = 'X'
    TABLES
      data_tab         = pt_content_bin
*     FIELDNAMES       = PT_HEADER
    EXCEPTIONS
      file_write_error = 01
      no_batch         = 04
      unknown_error    = 05
      OTHERS           = 99.

  CASE sy-subrc.
    WHEN 0.

    WHEN OTHERS.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*             WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDCASE.

ENDFORM.                    " PDF_DOWNLOAD_FILE
*&---------------------------------------------------------------------*
*&      Form  GET_SPOOLJOB_N_SET_OTF
*&---------------------------------------------------------------------*
FORM get_spooljob_n_set_otf
  TABLES
    pt_otf TYPE tsfotf.
  DATA:
    l_spono       TYPE tsp01-rqident,
    l_no_of_bytes TYPE i,
    l_pdf_spoolid TYPE tsp01-rqident,
    l_jobname     TYPE tbtcjob-jobname,
    l_jobcount    TYPE tbtcjob-jobcount,
    lt_pdf        TYPE tline_t WITH HEADER LINE,
    lt_otf        TYPE tsfotf WITH HEADER LINE.

  l_spono = sy-spono.

* "Convert spool to PDF & OTF
  CALL FUNCTION 'CONVERT_ABAPSPOOLJOB_2_PDF'
    EXPORTING
      src_spoolid   = l_spono
      no_dialog     = 'X'
      no_background = 'X'
    IMPORTING
      pdf_bytecount = l_no_of_bytes
      pdf_spoolid   = l_pdf_spoolid
      btc_jobname   = l_jobname
      btc_jobcount  = l_jobcount
    TABLES
      pdf           = lt_pdf
      et_otf_data   = lt_otf.

* 위 FUNCTION을 통해서 IT_PDF로 직접 파일생성 가능하나
* 다른 SMARTFORM과 같이 출력하기 위해 LT_OTF를 이용함.
  LOOP AT lt_otf.

    MOVE-CORRESPONDING lt_otf TO pt_otf.

    APPEND pt_otf.

    CLEAR:
      lt_otf,
      pt_otf.
  ENDLOOP.

ENDFORM.                    " GET_SPOOLJOB_N_SET_OTF
*&---------------------------------------------------------------------*
*&      Form  CLOI_PUT_SIGN_IN_FRONT
*&---------------------------------------------------------------------*
FORM cloi_put_sign_in_front
  CHANGING
    pv_value.

* -부호 앞으로
  CALL FUNCTION 'CLOI_PUT_SIGN_IN_FRONT'
    CHANGING
      value = pv_value.

ENDFORM.                    " CLOI_PUT_SIGN_IN_FRONT
*&---------------------------------------------------------------------*
*&      Form  GET_WERKS_NAME1
*&---------------------------------------------------------------------*
FORM get_werks_name1
  USING
    VALUE(p_werks) TYPE werks_d
  CHANGING
    p_name1.
  CHECK NOT p_werks IS INITIAL.

  SELECT SINGLE
    name1
    FROM t001w
    INTO p_name1
    WHERE werks EQ p_werks.

ENDFORM.                    " GET_WERKS_NAME1
*&---------------------------------------------------------------------*
*&      Form  GET_LGOBE
*&---------------------------------------------------------------------*
FORM get_lgobe
  USING
    VALUE(p_werks) TYPE werks_d
    VALUE(p_logrt) TYPE lgort_d
  CHANGING
    p_lgobe.
  CHECK NOT p_werks IS INITIAL.

  CHECK NOT p_logrt IS INITIAL.

  SELECT SINGLE
    lgobe
    FROM t001l
    INTO p_lgobe
    WHERE werks EQ p_werks
      AND lgort EQ p_logrt.

ENDFORM.                    " GET_LGOBE
*&---------------------------------------------------------------------*
*&      Form  SET_SCREEN_END_LINE
*&---------------------------------------------------------------------*
FORM set_screen_end_line
  TABLES
    pt_data
  CHANGING
    p_screen_end_line.

  p_screen_end_line = lines( pt_data ) + 8.

  IF p_screen_end_line LT 15.
    p_screen_end_line = 15.
  ELSEIF p_screen_end_line GT 30.
    p_screen_end_line = 30.
  ENDIF.

ENDFORM.                    " SET_SCREEN_END_LINE
*&---------------------------------------------------------------------*
*&      Form  PAGING
*&---------------------------------------------------------------------*
FORM paging
  USING
    VALUE(p_ok_code)
    VALUE(p_tc_lines)
    VALUE(p_line_count)
  CHANGING
    p_tc_top_line.
  DATA:
    l_linno    TYPE i,
    l_top_line TYPE i,
    l_i        TYPE i.

  l_top_line = p_tc_top_line.
  l_linno    = p_tc_lines.

  CASE p_ok_code.

    WHEN 'P--'.
      l_top_line = 1.

    WHEN 'P-'.
      l_i = p_line_count.
      IF l_top_line GT l_i.
        l_top_line = l_top_line - p_line_count.
      ELSE.
        l_top_line = 1.
      ENDIF.

    WHEN 'P+'.
      l_i = l_linno - p_line_count.
      IF l_top_line LT l_i.
        l_top_line = l_top_line + p_line_count.
      ENDIF.

    WHEN 'P++'.
      l_top_line = l_linno - p_line_count + 1.

  ENDCASE.

  p_tc_top_line = l_top_line.

ENDFORM.                    " PAGING
*&---------------------------------------------------------------------*
*&      Form  ADD_TEXT_TO_TEXT_LINE_FRONT
*&---------------------------------------------------------------------*
FORM add_text_to_text_line_front
  USING
    VALUE(p_text)
  CHANGING
    p_text_line.

  CONCATENATE
    p_text
    p_text_line
    INTO p_text_line.

ENDFORM.                    " ADD_TEXT_TO_TEXT_LINE_FRONT
*&---------------------------------------------------------------------*
*&      Form  ADD_TEXT_TO_TEXT_LINE_BACK
*&---------------------------------------------------------------------*
FORM add_text_to_text_line_back
  USING
    VALUE(p_text)
  CHANGING
    p_text_line.

  CONCATENATE
    p_text_line
    p_text
    INTO p_text_line.

ENDFORM.                    " ADD_TEXT_TO_TEXT_LINE_BACK
*&---------------------------------------------------------------------*
*&      Form  DOWNLOAD_FILE_FROM_MIME
*&---------------------------------------------------------------------*
FORM download_file_from_mime
  USING
    VALUE(p_devclass)
    VALUE(p_obj_name).
  DATA:
    ls_objdata LIKE wwwdatatab.

  SELECT SINGLE *
    FROM wwwdata AS a
      INNER JOIN tadir AS b
        ON b~obj_name EQ a~objid
    INTO  CORRESPONDING FIELDS OF ls_objdata
    WHERE a~srtf2 EQ 0
      AND a~relid EQ 'MI'
      AND b~pgmid EQ 'R3TR'
      AND b~object EQ 'W3MI'
      AND b~devclass EQ p_devclass  "생성시 입력한 개발클래스
      AND b~obj_name EQ p_obj_name. "오브젝트이름


  CALL FUNCTION 'DOWNLOAD_WEB_OBJECT'
    EXPORTING
      key = ls_objdata.

ENDFORM.                    " DOWNLOAD_FILE_FROM_MIME
*&---------------------------------------------------------------------*
*&      Form  LOCK_TABLE
*&---------------------------------------------------------------------*
FORM lock_table
  USING
    VALUE(p_tabname) TYPE tabname
  CHANGING
    p_foreign_lock.
  DATA:
    l_ddtext TYPE dd02t-ddtext,
    l_msgv1  TYPE sy-msgv1.

  CALL FUNCTION 'ENQUEUE_E_TABLE'
    EXPORTING
      mode_rstable   = 'E'
      tabname        = p_tabname
*     VARKEY         = P_VARKEY
*     X_TABNAME      = ' '
*     X_VARKEY       = ' '
*     _SCOPE         = '2'
*     _WAIT          = ' '
*     _COLLECT       = ' '
    EXCEPTIONS
      foreign_lock   = 1
      system_failure = 2
      OTHERS         = 3.

  CASE sy-subrc.

    WHEN 0.  "Success

    WHEN 1.  "Foreign Lock
      l_msgv1 = sy-msgv1.
*     유지보수 프로그램 Lock Message
*     테이블 내역
      PERFORM get_tabname_text
        USING
          p_tabname
        CHANGING
          l_ddtext.

      MESSAGE s059(zca00) WITH
        l_msgv1
        l_ddtext
        p_tabname.

*     Foreign Lock 여부
      p_foreign_lock = zca01_x.

    WHEN 2.  "System Failure
      MESSAGE e000(zca00) WITH
        'System Failure'.

  ENDCASE.

ENDFORM.                    " LOCK_TABLE
*&---------------------------------------------------------------------*
*&      Form  LOCK_TABLE_RECORD
*&---------------------------------------------------------------------*
FORM lock_table_record
  USING
    VALUE(p_tabname) TYPE tabname
    VALUE(p_varkey) TYPE rstable-varkey
  CHANGING
    p_foreign_lock.
  DATA:
    l_ddtext TYPE dd02t-ddtext,
    l_msgv1  TYPE sy-msgv1.

  CALL FUNCTION 'ENQUEUE_E_TABLE'
    EXPORTING
      mode_rstable   = 'E'
      tabname        = p_tabname
      varkey         = p_varkey
*     X_TABNAME      = ' '
*     X_VARKEY       = ' '
*     _SCOPE         = '2'
*     _WAIT          = ' '
*     _COLLECT       = ' '
    EXCEPTIONS
      foreign_lock   = 1
      system_failure = 2
      OTHERS         = 3.

  CASE sy-subrc.

    WHEN 0.  "Success

    WHEN 1.  "Foreign Lock
      l_msgv1 = sy-msgv1.
*     유지보수 프로그램 Lock Message
*     테이블 내역
      PERFORM get_tabname_text
        USING
          p_tabname
        CHANGING
          l_ddtext.

      MESSAGE s059(zca00) WITH
        l_msgv1
        l_ddtext
        p_tabname.

*     Foreign Lock 여부
      p_foreign_lock = zca01_x.

    WHEN 2.  "System Failure
      MESSAGE e000(zca00) WITH
        'System Failure'.

  ENDCASE.

ENDFORM.                    " LOCK_TABLE_RECORD
*&---------------------------------------------------------------------*
*&      Form  BUILD_SSCRFIELDS
*&---------------------------------------------------------------------*
FORM build_sscrfields
  USING
    VALUE(p_text)         "Function 또는 메뉴텍스트 (4.0)
    VALUE(p_icon_id)      "텍스트필드 아이콘 (대체조회, 별명)
    VALUE(p_icon_text)    "아이콘텍스트 (4.0)
    VALUE(p_quickinfo)    "정보텍스트 (4.0)
    VALUE(p_func_key)
  CHANGING
    ps_sscrfields TYPE sscrfields.
  DATA:
    ls_dyntxt       TYPE smp_dyntxt,
    l_fn_functxt_xx TYPE fieldname.
  FIELD-SYMBOLS:
    <lfs_functxt_xx> TYPE rsfunc_txt.

  ls_dyntxt-text = p_text.             "Function 또는 메뉴텍스트 (4.0)
  ls_dyntxt-icon_id = p_icon_id.       "텍스트필드 아이콘 (대체조회, 별명)
  ls_dyntxt-icon_text = p_icon_text.   "아이콘텍스트 (4.0)
  ls_dyntxt-quickinfo = p_quickinfo.   "정보텍스트 (4.0)

* 푸시버튼 텍스트
  CONCATENATE
    'FUNCTXT_'
    p_func_key
    INTO l_fn_functxt_xx.

  ASSIGN COMPONENT l_fn_functxt_xx OF STRUCTURE ps_sscrfields
    TO <lfs_functxt_xx>.

  <lfs_functxt_xx> = ls_dyntxt.

ENDFORM.                    " BUILD_SSCRFIELDS
*&---------------------------------------------------------------------*
*&      Form  SET_SEL_SCR_TITLEBAR
*&---------------------------------------------------------------------*
FORM set_sel_scr_titlebar
  USING
    VALUE(p_cprog) TYPE sy-cprog.
  DATA:
    l_title TYPE sy-title.

* 프로그램 제목
  PERFORM get_prog_title
    USING
      p_cprog
      sy-tcode
    CHANGING
      l_title.

* 트랜잭션을 사용한 경우
  IF ( sy-tcode+0(1) EQ 'Z' OR
       sy-tcode+0(1) EQ 'Y' ) AND
     l_title NP '[*'.
    CONCATENATE
      '['
      p_cprog+1(2)
      `] `
      l_title
      INTO l_title.
  ENDIF.

  CONCATENATE
    l_title
    ': 선택화면'
    INTO l_title.

  SET TITLEBAR '%_T' OF PROGRAM 'RSSYSTDB' WITH
    l_title.

ENDFORM.                    " SET_SEL_SCR_TITLEBAR
*&---------------------------------------------------------------------*
*&      Form  SET_STD_SCR_TITLEBAR
*&---------------------------------------------------------------------*
FORM set_std_scr_titlebar
  USING
    VALUE(p_cprog) TYPE sy-cprog
    VALUE(p_gui_title)
    VALUE(p_subtitle)
    VALUE(p_screen_mode).
  DATA:
    l_title    TYPE sy-title,
    l_subtitle TYPE sy-title.

* 프로그램 제목
  PERFORM get_prog_title
    USING
      p_cprog
      sy-tcode
    CHANGING
      l_title.

* 트랜잭션을 사용한 경우
  IF ( sy-tcode+0(1) EQ 'Z' OR
       sy-tcode+0(1) EQ 'Y' ) AND
     l_title NP '[*'.
    CONCATENATE
      '['
      p_cprog+1(2)
      `] `
      l_title
      INTO l_title.
  ENDIF.

* Title + Subtitle
  IF p_screen_mode EQ space.
    l_subtitle = p_subtitle.
  ELSE.
    CONCATENATE
      p_subtitle
      '('
      p_screen_mode
      ')'
      INTO l_subtitle.
  ENDIF.

  CONCATENATE
    l_title
    l_subtitle
    INTO l_title.

* Set titlebar
  SET TITLEBAR p_gui_title OF PROGRAM p_cprog WITH
    l_title.

ENDFORM.                    " SET_STD_SCR_TITLEBAR
*&---------------------------------------------------------------------*
*&      Form  SET_MNT_PROG_RETR_SCR_TITLE
*&---------------------------------------------------------------------*
FORM set_mnt_prog_retr_scr_title
  USING
    VALUE(p_cprog) TYPE sy-cprog
    VALUE(p_tcode) TYPE sy-tcode
  CHANGING
    p_title.

  CLEAR:
    p_title.

* 프로그램 제목
  PERFORM get_prog_title
    USING
      p_cprog
      p_tcode
    CHANGING
      p_title.

* 트랜잭션을 사용한 경우
  IF ( sy-tcode+0(1) EQ 'Z' OR
       sy-tcode+0(1) EQ 'Y' ) AND
     p_title+0(1) NE '['.
    CONCATENATE
      '['
      p_cprog+1(2)
      `] `
      p_title
      INTO p_title.
  ENDIF.

  CONCATENATE
    p_title
    ': 삭제데이터(복구대상)'
    INTO p_title SEPARATED BY space.

ENDFORM.                    " SET_MNT_PROG_RETR_SCR_TITLE
*&---------------------------------------------------------------------*
*&      Form  GET_ALV_GRID_TITLE
*&---------------------------------------------------------------------*
FORM get_alv_grid_title
  USING
    VALUE(p_cprog) TYPE sy-cprog
    VALUE(p_tcode) TYPE sy-tcode
    VALUE(p_subtitle)
  CHANGING
    p_title.
  DATA:
    l_fdpos TYPE sy-fdpos.

  CLEAR:
    p_title.

* 프로그램 제목
  PERFORM get_prog_title
    USING
      p_cprog
      p_tcode
    CHANGING
      p_title.

* [XX] 문구 제거
  IF p_title+0(5) CP '*]*'.
    l_fdpos = sy-fdpos + 1.
    SHIFT p_title+0(5) BY l_fdpos PLACES.
    CONDENSE p_title.
  ENDIF.

* Title
  CONCATENATE
    p_title
    p_subtitle
    INTO p_title SEPARATED BY space.

ENDFORM.                    " GET_ALV_GRID_TITLE
*&---------------------------------------------------------------------*
*&      Form  GET_PROG_TITLE
*&---------------------------------------------------------------------*
FORM get_prog_title
  USING
    VALUE(p_cprog) TYPE sy-cprog
    VALUE(p_tcode) TYPE sy-tcode
  CHANGING
    p_title.

* T-CODE로 실행하면 트랜잭션 내역을 사용하고
* 그외는 프로그램 내역을 사용함
* Title
  IF ( sy-tcode+0(1) EQ 'Z' OR
       sy-tcode+0(1) EQ 'Y' ).
*   트랜잭션 내역
    PERFORM get_tcode_text
      USING
        p_tcode
      CHANGING
        p_title.

  ELSE.
*   프로그램 내역
    PERFORM get_program_text
      USING
        p_cprog
      CHANGING
        p_title.

  ENDIF.

ENDFORM.                    " GET_PROG_TITLE
*&---------------------------------------------------------------------*
*&      Form  APPEND_PKEY_TO_SORTORDER_TAB
*&---------------------------------------------------------------------*
FORM append_pkey_to_sortorder_tab
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
  CHANGING
    pt_sortorder TYPE abap_sortorder_tab.
  DATA:
    ls_dfies TYPE zcca_s_dfies.

  LOOP AT pt_dfies INTO ls_dfies
    WHERE keyflag EQ zca01_x.

    PERFORM append_field_to_sortorder_tab
      USING
        ls_dfies-fieldname             "Fieldname
        space                          "Sort Direction
        space                          "Sorting AS TEXT or Not
      CHANGING
        pt_sortorder.

    CLEAR:
      ls_dfies.
  ENDLOOP.

ENDFORM.                    " APPEND_PKEY_TO_SORTORDER_TAB
*&---------------------------------------------------------------------*
*&      Form  APPEND_FIELD_TO_SORTORDER_TAB
*&---------------------------------------------------------------------*
FORM append_field_to_sortorder_tab
  USING
    VALUE(p_name)
    VALUE(p_descending)
    VALUE(p_astext)
  CHANGING
    pt_sortorder TYPE abap_sortorder_tab.
  DATA:
    ls_sortorder TYPE abap_sortorder.

  ls_sortorder-name = p_name.              "Name of component by which to sort
  ls_sortorder-descending = p_descending.  "Sort Direction: 'X' (Descend.) or '  ' (Ascending (Default))
  ls_sortorder-astext = p_astext.          "Sorting: 'X' (AS TEXT) or ' ' (Not AS TEXT (Default))

  APPEND ls_sortorder TO pt_sortorder.

ENDFORM.                    " APPEND_FIELD_TO_SORTORDER_TAB
*&---------------------------------------------------------------------*
*&      Form  BUILD_TEXT_FIELD_VALUE
*&---------------------------------------------------------------------*
FORM build_text_field_value
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
  CHANGING
    ps_list.
  DATA:
    ls_dfies          TYPE zcca_s_dfies,
    l_doloop          TYPE sy-index,
    l_idx(1)          TYPE n,
    l_add_param_fname TYPE fieldname,
    lt_dyn_where      TYPE zca01_t_dyn_sel WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_fvalue>            TYPE any,
    <lfs_text_fvalue>       TYPE any,
    <lfs_add_param_fname>   TYPE any,
    <lfs_add_param1_fvalue> TYPE any,
    <lfs_add_param2_fvalue> TYPE any,
    <lfs_add_param3_fvalue> TYPE any,
    <lfs_add_param4_fvalue> TYPE any,
    <lfs_add_param5_fvalue> TYPE any.

* 텍스트 필드가 있는 경우
  LOOP AT pt_dfies INTO ls_dfies
    WHERE text_fieldname IS NOT INITIAL.

*   필드값
    UNASSIGN:
      <lfs_fvalue>,
      <lfs_text_fvalue>.

    ASSIGN COMPONENT:
      ls_dfies-fieldname      OF STRUCTURE ps_list TO <lfs_fvalue>,
      ls_dfies-text_fieldname OF STRUCTURE ps_list TO <lfs_text_fvalue>.

    IF NOT ( <lfs_fvalue> IS ASSIGNED AND
             <lfs_text_fvalue> IS ASSIGNED ).
      CLEAR ls_dfies.
      CONTINUE.
    ENDIF.

*   Domain fixed value 사용
    IF ls_dfies-text_fixed_value EQ zca01_x AND
       ls_dfies-domname IS NOT INITIAL AND
       ls_dfies-valexi EQ zca01_x.
      PERFORM get_domain_fixed_value_text
        USING
          ls_dfies-domname
          <lfs_fvalue>
        CHANGING
          <lfs_text_fvalue>.
      CLEAR ls_dfies.
      CONTINUE.
    ENDIF.

*   추가 파라미터 필드값
*   추가 파라미터1
    IF ls_dfies-add_param1 IS NOT INITIAL.
      ASSIGN COMPONENT ls_dfies-add_param1 OF STRUCTURE ps_list
        TO <lfs_add_param1_fvalue>.
      IF <lfs_add_param1_fvalue> IS NOT ASSIGNED.
        CLEAR ls_dfies.
        CONTINUE.
      ENDIF.
    ENDIF.
*   추가 파라미터2
    IF ls_dfies-add_param2 IS NOT INITIAL.
      ASSIGN COMPONENT ls_dfies-add_param2 OF STRUCTURE ps_list
        TO <lfs_add_param2_fvalue>.
      IF <lfs_add_param2_fvalue> IS NOT ASSIGNED.
        CLEAR ls_dfies.
        CONTINUE.
      ENDIF.
    ENDIF.
*   추가 파라미터3
    IF ls_dfies-add_param3 IS NOT INITIAL.
      ASSIGN COMPONENT ls_dfies-add_param3 OF STRUCTURE ps_list
        TO <lfs_add_param3_fvalue>.
      IF <lfs_add_param3_fvalue> IS NOT ASSIGNED.
        CLEAR ls_dfies.
        CONTINUE.
      ENDIF.
    ENDIF.
*   추가 파라미터4
    IF ls_dfies-add_param4 IS NOT INITIAL.
      ASSIGN COMPONENT ls_dfies-add_param4 OF STRUCTURE ps_list
        TO <lfs_add_param4_fvalue>.
      IF <lfs_add_param4_fvalue> IS NOT ASSIGNED.
        CLEAR ls_dfies.
        CONTINUE.
      ENDIF.
    ENDIF.
*   추가 파라미터5
    IF ls_dfies-add_param5 IS NOT INITIAL.
      ASSIGN COMPONENT ls_dfies-add_param5 OF STRUCTURE ps_list
        TO <lfs_add_param5_fvalue>.
      IF <lfs_add_param5_fvalue> IS NOT ASSIGNED.
        CLEAR ls_dfies.
        CONTINUE.
      ENDIF.
    ENDIF.

*   서브루틴이 있는 경우
    IF ls_dfies-text_subroutine IS NOT INITIAL.
      IF ls_dfies-add_param1 IS NOT INITIAL AND
         ls_dfies-add_param2 IS NOT INITIAL AND
         ls_dfies-add_param3 IS NOT INITIAL AND
         ls_dfies-add_param4 IS NOT INITIAL AND
         ls_dfies-add_param5 IS NOT INITIAL .
        PERFORM (ls_dfies-text_subroutine)
          IN PROGRAM (ls_dfies-text_program) IF FOUND
          USING
            <lfs_add_param1_fvalue>
            <lfs_add_param2_fvalue>
            <lfs_add_param3_fvalue>
            <lfs_add_param4_fvalue>
            <lfs_add_param5_fvalue>
            <lfs_fvalue>
          CHANGING
            <lfs_text_fvalue>.
      ELSEIF ls_dfies-add_param1 IS NOT INITIAL AND
             ls_dfies-add_param2 IS NOT INITIAL AND
             ls_dfies-add_param3 IS NOT INITIAL AND
             ls_dfies-add_param4 IS NOT INITIAL.
        PERFORM (ls_dfies-text_subroutine)
          IN PROGRAM (ls_dfies-text_program) IF FOUND
          USING
            <lfs_add_param1_fvalue>
            <lfs_add_param2_fvalue>
            <lfs_add_param3_fvalue>
            <lfs_add_param4_fvalue>
            <lfs_fvalue>
          CHANGING
            <lfs_text_fvalue>.
      ELSEIF ls_dfies-add_param1 IS NOT INITIAL AND
             ls_dfies-add_param2 IS NOT INITIAL AND
             ls_dfies-add_param3 IS NOT INITIAL.
        PERFORM (ls_dfies-text_subroutine)
          IN PROGRAM (ls_dfies-text_program) IF FOUND
          USING
            <lfs_add_param1_fvalue>
            <lfs_add_param2_fvalue>
            <lfs_add_param3_fvalue>
            <lfs_fvalue>
          CHANGING
            <lfs_text_fvalue>.
      ELSEIF ls_dfies-add_param1 IS NOT INITIAL AND
             ls_dfies-add_param2 IS NOT INITIAL.
        PERFORM (ls_dfies-text_subroutine)
          IN PROGRAM (ls_dfies-text_program) IF FOUND
          USING
            <lfs_add_param1_fvalue>
            <lfs_add_param2_fvalue>
            <lfs_fvalue>
          CHANGING
            <lfs_text_fvalue>.
      ELSEIF ls_dfies-add_param1 IS NOT INITIAL.
        PERFORM (ls_dfies-text_subroutine)
          IN PROGRAM (ls_dfies-text_program) IF FOUND
          USING
            <lfs_add_param1_fvalue>
            <lfs_fvalue>
          CHANGING
            <lfs_text_fvalue>.
      ELSE.
        PERFORM (ls_dfies-text_subroutine)
          IN PROGRAM (ls_dfies-text_program) IF FOUND
          USING
            <lfs_fvalue>
          CHANGING
            <lfs_text_fvalue>.
      ENDIF.

      CLEAR ls_dfies.
      CONTINUE.
    ENDIF.

*   점검테이블 사용
    IF ls_dfies-chk_tabname IS NOT INITIAL.
*     점검테이블의 값을 읽어오는 조건 만듦
      CLEAR l_doloop.
      IF ls_dfies-add_param5 IS NOT INITIAL.
        l_doloop = 6.
      ELSEIF ls_dfies-add_param4 IS NOT INITIAL.
        l_doloop = 5.
      ELSEIF ls_dfies-add_param3 IS NOT INITIAL.
        l_doloop = 4.
      ELSEIF ls_dfies-add_param2 IS NOT INITIAL.
        l_doloop = 3.
      ELSEIF ls_dfies-add_param1 IS NOT INITIAL.
        l_doloop = 2.
      ELSE.
        l_doloop = 1.
      ENDIF.

      DO l_doloop TIMES.
        l_idx = sy-index.

        IF sy-index EQ l_doloop.
*         마지막
          CONCATENATE
            ls_dfies-fieldname
            'EQ'
            '<LFS_FVALUE>'
            INTO lt_dyn_where-line SEPARATED BY space.

        ELSE.
          CONCATENATE:
            'LS_DFIES-ADD_PARAM'
            l_idx
            INTO l_add_param_fname.
          ASSIGN (l_add_param_fname) TO <lfs_add_param_fname>.

          IF <lfs_add_param_fname> IS ASSIGNED.
            CONCATENATE:
              '<LFS_ADD_PARAM'
              l_idx
              '_FVALUE>'
              INTO lt_dyn_where-line,
              <lfs_add_param_fname>
              'EQ'
              lt_dyn_where-line
              'AND'
              INTO lt_dyn_where-line SEPARATED BY space.
          ENDIF.
        ENDIF.

        APPEND lt_dyn_where.
        CLEAR lt_dyn_where.

        CLEAR:
          l_add_param_fname,
          l_idx.
      ENDDO.

*     점검테이블을 사용하여 내역 읽어옴
      SELECT SINGLE
        (ls_dfies-text_fieldname)
        FROM (ls_dfies-chk_tabname)
        INTO <lfs_text_fvalue>
        WHERE (lt_dyn_where).

      CLEAR lt_dyn_where[].
    ENDIF.

    CLEAR:
      ls_dfies.
  ENDLOOP.

ENDFORM.                    " BUILD_TEXT_FIELD_VALUE
*&---------------------------------------------------------------------*
*&      Form  CHECK_FIELDS_VALID_N_GET_TEXT
*&---------------------------------------------------------------------*
FORM check_fields_valid_n_get_text
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
  CHANGING
    ps_list.
  DATA:
    ls_dfies TYPE zcca_s_dfies,
    l_cont   TYPE ZCCACHARX.

* Primary key이거나 Non primary key이면서 체크대상인 경우만 수행
  LOOP AT pt_dfies INTO ls_dfies
    WHERE keyflag EQ zca01_x
      OR ( keyflag EQ space AND
           chk_required EQ zca01_x ).

    CLEAR:
      l_cont.

*   초기값 허용여부 확인
    PERFORM check_field_valid_init_value
      USING
        ls_dfies
      CHANGING
        ps_list
        l_cont.
*   체크할 필요 없을 시 다음 필드 체크
    IF l_cont EQ zca01_x.
      CLEAR:
        ls_dfies.
      CONTINUE.
    ENDIF.

*   텍스트 필드값 확인
    PERFORM check_field_valid_n_get_text
      USING
        ls_dfies
      CHANGING
        ps_list.

    CLEAR:
      ls_dfies.
  ENDLOOP.

ENDFORM.                    " CHECK_FIELDS_VALID_N_GET_TEXT
*&---------------------------------------------------------------------*
*&      Form  CHECK_FIELD_VALID_INIT_VALUE
*&---------------------------------------------------------------------*
FORM check_field_valid_init_value
  USING
    VALUE(ps_dfies) TYPE zcca_s_dfies
  CHANGING
    ps_list
    p_cont.
  FIELD-SYMBOLS:
    <lfs_recty>       TYPE zcerecty,
    <lfs_statu>       TYPE zcestatu,
    <lfs_statu_msg>   TYPE zcestatu_msg,
    <lfs_fvalue>      TYPE any,
    <lfs_text_fvalue> TYPE any.
  DATA:
    l_check TYPE ZCCACHARX.

* 필드값 지정
  ASSIGN COMPONENT:
    'STATU'     OF STRUCTURE ps_list TO <lfs_statu>,
    'STATU_MSG' OF STRUCTURE ps_list TO <lfs_statu_msg>,
    'RECTY'     OF STRUCTURE ps_list TO <lfs_recty>.

  CHECK <lfs_statu> IS ASSIGNED AND
        <lfs_statu_msg> IS ASSIGNED AND
        <lfs_recty> IS ASSIGNED.

  ASSIGN COMPONENT:
    ps_dfies-fieldname OF STRUCTURE ps_list TO <lfs_fvalue>.

* 초기값을 가진 필드만 체크
  CHECK <lfs_fvalue> IS INITIAL.

  IF ps_dfies-keyflag EQ zca01_x.
*   Primary key field인 경우 신규 건만 체크
    IF <lfs_recty> NE zca01_recty_n.
      p_cont = zca01_x.
      RETURN.
    ENDIF.

*   초기값허용하지 않는 경우 체크
    IF ps_dfies-perm_init_value EQ space.
      l_check = zca01_x.
    ENDIF.

  ELSE.
*   필수입력인 경우 체크
    IF ps_dfies-inp_required EQ zca01_x.
      l_check = zca01_x.
    ENDIF.

  ENDIF.

  p_cont = zca01_x.

* 체크 대상인 경우 오류메세지 처리
  IF l_check EQ zca01_x.
    <lfs_statu> = zca01_msgty_e.
    CONCATENATE
      <lfs_statu_msg>
      '|<'
      ps_dfies-fieldtext
      '> 누락'
      INTO <lfs_statu_msg>.

  ENDIF.

* 텍스트 필드 값 지움
  IF ps_dfies-text_fieldname IS NOT INITIAL.
    ASSIGN COMPONENT:
      ps_dfies-text_fieldname OF STRUCTURE ps_list TO <lfs_text_fvalue>.

*   텍스트 필드값 삭제
    IF <lfs_text_fvalue> IS ASSIGNED.
      CLEAR <lfs_text_fvalue>.
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_FIELD_VALID_INIT_VALUE
*&---------------------------------------------------------------------*
*&      Form  CHECK_FIELD_VALID_N_GET_TEXT
*&---------------------------------------------------------------------*
FORM check_field_valid_n_get_text
  USING
    VALUE(ps_dfies) TYPE zcca_s_dfies
  CHANGING
    ps_list.
  DATA:
    l_doloop          TYPE sy-index,
    l_idx(1)          TYPE n,
    l_add_param_fname TYPE fieldname,
    l_txt_fname       TYPE fieldname,
    l_chk_tab_fname   TYPE fieldname,
    lrf_chk_fvalue    TYPE REF TO data,
    lt_dyn_where      TYPE zca01_t_dyn_sel WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_statu>             TYPE zcestatu,
    <lfs_statu_msg>         TYPE zcestatu_msg,
    <lfs_fvalue>            TYPE any,
    <lfs_chk_fvalue>        TYPE any,
    <lfs_text_fvalue>       TYPE any,
    <lfs_add_param_fname>   TYPE any,
    <lfs_add_param1_fvalue> TYPE any,
    <lfs_add_param2_fvalue> TYPE any,
    <lfs_add_param3_fvalue> TYPE any,
    <lfs_add_param4_fvalue> TYPE any,
    <lfs_add_param5_fvalue> TYPE any.

* 필드값 지정
  ASSIGN COMPONENT:
    'STATU'     OF STRUCTURE ps_list TO <lfs_statu>,
    'STATU_MSG' OF STRUCTURE ps_list TO <lfs_statu_msg>.

  CHECK <lfs_statu> IS ASSIGNED AND
        <lfs_statu_msg> IS ASSIGNED.

* 필드값
  ASSIGN COMPONENT ps_dfies-fieldname OF STRUCTURE ps_list
    TO <lfs_fvalue>.
  CHECK <lfs_fvalue> IS ASSIGNED.

  IF ps_dfies-text_fieldname IS NOT INITIAL.
*   텍스트 필드값
    ASSIGN COMPONENT ps_dfies-text_fieldname OF STRUCTURE ps_list
      TO <lfs_text_fvalue>.

    CHECK <lfs_text_fvalue> IS ASSIGNED.
*   텍스트 값 읽기 전에 기존값 지움
    CLEAR <lfs_text_fvalue>.
  ENDIF.

* Domain fixed value 사용
  IF ps_dfies-text_fieldname IS NOT INITIAL AND
     ps_dfies-text_fixed_value EQ zca01_x AND
     ps_dfies-domname IS NOT INITIAL AND
     ps_dfies-valexi EQ zca01_x.
    PERFORM get_domain_fixed_value_text
      USING
        ps_dfies-domname
        <lfs_fvalue>
      CHANGING
        <lfs_text_fvalue>.
    IF sy-subrc NE 0.
      <lfs_statu> = zca01_msgty_e.
      CONCATENATE
        <lfs_statu_msg>
        '|<'
        ps_dfies-fieldtext
        '> 미등록 고정값 ['
        ps_dfies-domname
        ']'
        INTO <lfs_statu_msg>.
    ENDIF.

    RETURN.
  ENDIF.

* 추가 파라미터 필드값
* 추가 파라미터1
  IF ps_dfies-add_param1 IS NOT INITIAL.
    ASSIGN COMPONENT ps_dfies-add_param1 OF STRUCTURE ps_list
      TO <lfs_add_param1_fvalue>.
    CHECK <lfs_add_param1_fvalue> IS ASSIGNED.
  ENDIF.
* 추가 파라미터2
  IF ps_dfies-add_param2 IS NOT INITIAL.
    ASSIGN COMPONENT ps_dfies-add_param2 OF STRUCTURE ps_list
      TO <lfs_add_param2_fvalue>.
    CHECK <lfs_add_param2_fvalue> IS ASSIGNED.
  ENDIF.
* 추가 파라미터3
  IF ps_dfies-add_param3 IS NOT INITIAL.
    ASSIGN COMPONENT ps_dfies-add_param3 OF STRUCTURE ps_list
      TO <lfs_add_param3_fvalue>.
    CHECK <lfs_add_param3_fvalue> IS ASSIGNED.
  ENDIF.
* 추가 파라미터4
  IF ps_dfies-add_param4 IS NOT INITIAL.
    ASSIGN COMPONENT ps_dfies-add_param4 OF STRUCTURE ps_list
      TO <lfs_add_param4_fvalue>.
    CHECK <lfs_add_param4_fvalue> IS ASSIGNED.
  ENDIF.
* 추가 파라미터5
  IF ps_dfies-add_param5 IS NOT INITIAL.
    ASSIGN COMPONENT ps_dfies-add_param5 OF STRUCTURE ps_list
      TO <lfs_add_param5_fvalue>.
    CHECK <lfs_add_param5_fvalue> IS ASSIGNED.
  ENDIF.

* 텍스트 필드 값 읽어옴
  IF ps_dfies-text_fieldname IS NOT INITIAL AND
     ps_dfies-text_subroutine IS NOT INITIAL.
*   서브루틴이 있는 경우
    IF ps_dfies-add_param1 IS NOT INITIAL AND
       ps_dfies-add_param2 IS NOT INITIAL AND
       ps_dfies-add_param3 IS NOT INITIAL AND
       ps_dfies-add_param4 IS NOT INITIAL AND
       ps_dfies-add_param5 IS NOT INITIAL.
      PERFORM (ps_dfies-text_subroutine)
        IN PROGRAM (ps_dfies-text_program) IF FOUND
        USING
          <lfs_add_param1_fvalue>
          <lfs_add_param2_fvalue>
          <lfs_add_param3_fvalue>
          <lfs_add_param4_fvalue>
          <lfs_add_param5_fvalue>
          <lfs_fvalue>
        CHANGING
          <lfs_text_fvalue>.
    ELSEIF ps_dfies-add_param1 IS NOT INITIAL AND
           ps_dfies-add_param2 IS NOT INITIAL AND
           ps_dfies-add_param3 IS NOT INITIAL AND
           ps_dfies-add_param4 IS NOT INITIAL.
      PERFORM (ps_dfies-text_subroutine)
        IN PROGRAM (ps_dfies-text_program) IF FOUND
        USING
          <lfs_add_param1_fvalue>
          <lfs_add_param2_fvalue>
          <lfs_add_param3_fvalue>
          <lfs_add_param4_fvalue>
          <lfs_fvalue>
        CHANGING
          <lfs_text_fvalue>.
    ELSEIF ps_dfies-add_param1 IS NOT INITIAL AND
           ps_dfies-add_param2 IS NOT INITIAL AND
           ps_dfies-add_param3 IS NOT INITIAL.
      PERFORM (ps_dfies-text_subroutine)
        IN PROGRAM (ps_dfies-text_program) IF FOUND
        USING
          <lfs_add_param1_fvalue>
          <lfs_add_param2_fvalue>
          <lfs_add_param3_fvalue>
          <lfs_fvalue>
        CHANGING
          <lfs_text_fvalue>.
    ELSEIF ps_dfies-add_param1 IS NOT INITIAL AND
           ps_dfies-add_param2 IS NOT INITIAL.
      PERFORM (ps_dfies-text_subroutine)
        IN PROGRAM (ps_dfies-text_program) IF FOUND
        USING
          <lfs_add_param1_fvalue>
          <lfs_add_param2_fvalue>
          <lfs_fvalue>
        CHANGING
          <lfs_text_fvalue>.
    ELSEIF ps_dfies-add_param1 IS NOT INITIAL.
      PERFORM (ps_dfies-text_subroutine)
        IN PROGRAM (ps_dfies-text_program) IF FOUND
        USING
          <lfs_add_param1_fvalue>
          <lfs_fvalue>
        CHANGING
          <lfs_text_fvalue>.
    ELSE.
      PERFORM (ps_dfies-text_subroutine)
        IN PROGRAM (ps_dfies-text_program) IF FOUND
        USING
          <lfs_fvalue>
        CHANGING
          <lfs_text_fvalue>.
    ENDIF.

*   해당값이 없으면 미등록 오류
    IF sy-subrc NE 0.
      <lfs_statu> = zca01_msgty_e.
      CONCATENATE
        <lfs_statu_msg>
        '|<'
        ps_dfies-fieldtext
        '> 미등록 ['
        ps_dfies-chk_tabname
        ']'
        INTO <lfs_statu_msg>.
    ENDIF.

    RETURN.
  ENDIF.

* 점검테이블 사용
  IF ps_dfies-chk_tabname IS NOT INITIAL.
*   점검테이블의 값을 읽어오는 조건 만듦
    IF ps_dfies-add_param5 IS NOT INITIAL.
      l_doloop = 6.
    ELSEIF ps_dfies-add_param4 IS NOT INITIAL.
      l_doloop = 5.
    ELSEIF ps_dfies-add_param3 IS NOT INITIAL.
      l_doloop = 4.
    ELSEIF ps_dfies-add_param2 IS NOT INITIAL.
      l_doloop = 3.
    ELSEIF ps_dfies-add_param1 IS NOT INITIAL.
      l_doloop = 2.
    ELSE.
      l_doloop = 1.
    ENDIF.

    DO l_doloop TIMES.
      l_idx = sy-index.

      IF sy-index EQ l_doloop.
*       마지막
        CONCATENATE
          ps_dfies-fieldname
          'EQ'
          '<LFS_FVALUE>'
          INTO lt_dyn_where-line SEPARATED BY space.

      ELSE.
        CONCATENATE:
          'PS_DFIES-ADD_PARAM'
          l_idx
          INTO l_add_param_fname.
        ASSIGN (l_add_param_fname) TO <lfs_add_param_fname>.

        IF <lfs_add_param_fname> IS ASSIGNED.
          CONCATENATE:
            '<LFS_ADD_PARAM'
            l_idx
            '_FVALUE>'
            INTO lt_dyn_where-line,
            <lfs_add_param_fname>
            'EQ'
            lt_dyn_where-line
            'AND'
            INTO lt_dyn_where-line SEPARATED BY space.
        ENDIF.
      ENDIF.

      APPEND lt_dyn_where.
      CLEAR lt_dyn_where.

      CLEAR:
        l_add_param_fname,
        l_idx.
    ENDDO.

*   텍스트 필드의 사용여부 따라
*   텍스트 필드값 및 등록여부 확인
    IF ps_dfies-text_fieldname IS INITIAL.
*     텍스트 필드는 사용하지 않고
*     등록여부만 확인하는 경우
      CONCATENATE
        ps_dfies-chk_tabname
        '-'
        ps_dfies-fieldname
        INTO l_chk_tab_fname.

      CREATE DATA lrf_chk_fvalue TYPE (l_chk_tab_fname).
      CHECK sy-subrc EQ 0.

      ASSIGN lrf_chk_fvalue->* TO <lfs_chk_fvalue>.
      CHECK <lfs_chk_fvalue> IS ASSIGNED.

      SELECT SINGLE
        (ps_dfies-fieldname)
        FROM (ps_dfies-chk_tabname)
        INTO <lfs_chk_fvalue>
        WHERE (lt_dyn_where).

    ELSE.
*     텍스트 필드를 사용하여
*     등록여부를 경우
      SELECT SINGLE
        (ps_dfies-text_fieldname)
        FROM (ps_dfies-chk_tabname)
        INTO <lfs_text_fvalue>
        WHERE (lt_dyn_where).

    ENDIF.

*   해당값이 없으면 미등록 오류
    IF sy-subrc NE 0.
      <lfs_statu> = zca01_msgty_e.
      CONCATENATE
        <lfs_statu_msg>
        '|<'
        ps_dfies-fieldtext
        '> 미등록 ['
        ps_dfies-chk_tabname
        ']'
        INTO <lfs_statu_msg>.
    ENDIF.

    RETURN.
  ENDIF.

ENDFORM.                    " CHECK_FIELD_VALID_N_GET_TEXT
*&---------------------------------------------------------------------*
*&      Form  MODIFY_TEXT_FIELD_CELLS_VALUE
*&---------------------------------------------------------------------*
FORM modify_text_field_cells_value
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
    VALUE(ps_list_old)
    VALUE(ps_list_new)
    VALUE(pr_data_changed) TYPE REF TO cl_alv_changed_data_protocol
    VALUE(p_row_id).
  DATA:
    ls_dfies TYPE zcca_s_dfies.
  FIELD-SYMBOLS:
    <lfs_recty>      TYPE zcerecty,
    <lfs_old_fvalue> TYPE any,
    <lfs_new_fvalue> TYPE any.

* 필드값 지정
  ASSIGN COMPONENT:
    'RECTY' OF STRUCTURE ps_list_new TO <lfs_recty>.

  CHECK <lfs_recty> IS ASSIGNED.

* 텍스트 필드가 있는 경우 변경된 텍스트 값으로 셀값 변경함
  LOOP AT pt_dfies INTO ls_dfies
    WHERE text_fieldname IS NOT INITIAL.

*   Primary key field인 경우 신규 건만 처리
    IF ls_dfies-keyflag EQ zca01_x AND
       <lfs_recty> NE zca01_recty_n.
      CLEAR:
        ls_dfies.
      CONTINUE.
    ENDIF.

*   Old & New 필드값
    ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE:
      ps_list_old TO <lfs_old_fvalue>,
      ps_list_new TO <lfs_new_fvalue>.

    IF <lfs_old_fvalue> NE <lfs_new_fvalue>.
*     셀값 갱신
      PERFORM alv_cl_modify_cell(zccaa20)
        USING
          pr_data_changed
          p_row_id
          ps_list_new
          ls_dfies-text_fieldname.   "Text 필드명
    ENDIF.

    UNASSIGN:
      <lfs_old_fvalue>,
      <lfs_new_fvalue>.

    CLEAR:
      ls_dfies.
  ENDLOOP.

ENDFORM.                    " MODIFY_TEXT_FIELD_CELLS_VALUE
*&---------------------------------------------------------------------*
*&      Form  CHECK_MAIN_TAB_DATA_DUPLICATES
*&---------------------------------------------------------------------*
FORM check_main_tab_data_duplicates
  TABLES
    pt_list
    pt_list_dl
  USING
    VALUE(p_row_id)
    VALUE(pt_dfies) TYPE zcca_t_dfies
    VALUE(p_tabname) TYPE tabname
  CHANGING
    ps_list.
  DATA:
    l_tabix            TYPE sy-tabix,
    l_idx              TYPE numc2,
    ls_dfies           TYPE zcca_s_dfies,
    lt_dyn_where       TYPE zca01_t_dyn_sel WITH HEADER LINE,
    l_fn_pkey_fvaluexx TYPE fieldname,
    lrf_s_data         TYPE REF TO data.
  FIELD-SYMBOLS:
    <lfs_statu>         TYPE zcestatu,
    <lfs_statu_msg>     TYPE zcestatu_msg,
    <lfs_recty>         TYPE zcerecty,
    <lfs_pkey_fvalue01> TYPE any,
    <lfs_pkey_fvalue02> TYPE any,
    <lfs_pkey_fvalue03> TYPE any,
    <lfs_pkey_fvalue04> TYPE any,
    <lfs_pkey_fvalue05> TYPE any,
    <lfs_pkey_fvalue06> TYPE any,
    <lfs_pkey_fvalue07> TYPE any,
    <lfs_pkey_fvalue08> TYPE any,
    <lfs_pkey_fvalue09> TYPE any,
    <lfs_pkey_fvalue10> TYPE any,
    <lfs_s_data>        TYPE any.

* 필드값 지정
  ASSIGN COMPONENT:
    'RECTY' OF STRUCTURE ps_list TO <lfs_recty>.

  CHECK <lfs_recty> EQ zca01_recty_n.

* 필드값 지정
  ASSIGN COMPONENT:
    'STATU'     OF STRUCTURE ps_list TO <lfs_statu>,
    'STATU_MSG' OF STRUCTURE ps_list TO <lfs_statu_msg>.

* 중복 확인을 위한 조건 만듦
  LOOP AT pt_dfies INTO ls_dfies
    WHERE keyflag EQ zca01_x.
    l_tabix = sy-tabix.
    l_idx = l_tabix.

    IF l_tabix NE 1.
      lt_dyn_where-line = 'AND'.
    ENDIF.

*   삭제할 데이터의 키필드 값을 조건으로 사용하기 위한 설정
    CONCATENATE:
      '<LFS_PKEY_FVALUE'
      l_idx
      '>'
      INTO l_fn_pkey_fvaluexx,
      lt_dyn_where-line
      ls_dfies-fieldname
      'EQ'
      l_fn_pkey_fvaluexx
      INTO lt_dyn_where-line SEPARATED BY space.

    CONDENSE lt_dyn_where-line.

    APPEND lt_dyn_where.
    CLEAR lt_dyn_where.

********************
* <<공통수정부분>> *
********************
*   조건에 사용할 Primary key 값 지정
    CASE l_idx.

      WHEN '01'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue01>.

      WHEN '02'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue02>.

      WHEN '03'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue03>.

      WHEN '04'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue04>.

      WHEN '05'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue05>.

      WHEN '06'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue06>.

      WHEN '07'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue07>.

      WHEN '08'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue08>.

      WHEN '09'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue09>.

      WHEN '10'.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE ps_list
          TO <lfs_pkey_fvalue10>.

    ENDCASE.

    CLEAR:
      l_fn_pkey_fvaluexx,
      ls_dfies.
  ENDLOOP.

* 리스트내 중복 확인
  LOOP AT pt_list
    TRANSPORTING NO FIELDS
    WHERE (lt_dyn_where).
    l_tabix = sy-tabix.

    IF l_tabix NE p_row_id.
      <lfs_statu> = zca01_msgty_e.
      CONCATENATE
        <lfs_statu_msg>
        '|리스트내 중복키 존재'
        INTO <lfs_statu_msg>.
      RETURN.
    ENDIF.

  ENDLOOP.

* 삭제리스트내 중복 확인
  LOOP AT pt_list_dl
    TRANSPORTING NO FIELDS
    WHERE (lt_dyn_where).

    <lfs_statu> = zca01_msgty_e.
    CONCATENATE
      <lfs_statu_msg>
      '|삭제리스트내 중복키 존재'
      INTO <lfs_statu_msg>.
    RETURN.

  ENDLOOP.

* 리스트내 중복이 없는 경우
* 저장되어 있는 데이터 내 중복 확인

* 변경/생성 데이터 Backup용 Internal table
  CREATE DATA lrf_s_data TYPE (p_tabname).
  ASSIGN lrf_s_data->* TO <lfs_s_data>.

  SELECT SINGLE *
    FROM (p_tabname)
    INTO <lfs_s_data>
    WHERE (lt_dyn_where).
  IF sy-subrc EQ 0.
    <lfs_statu> = zca01_msgty_e.
    CONCATENATE
      <lfs_statu_msg>
      '|저장되어 있는 데이터 내 중복키 존재'
      INTO <lfs_statu_msg>.
  ENDIF.

ENDFORM.                    " CHECK_MAIN_TAB_DATA_DUPLICATES
*&---------------------------------------------------------------------*
*&      Form  CHECK_CHANGED_LIST_DATA
*&---------------------------------------------------------------------*
FORM check_changed_list_data
  TABLES
    pt_list
    pt_list_dl
    pt_data
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
    VALUE(p_tabname) TYPE tabname
  CHANGING
    p_stop.
  DATA:
    l_cnt          TYPE i,
    l_idx          TYPE numc2,
    ls_dfies       TYPE zcca_s_dfies,
    lt_dyn_where   TYPE zca01_t_dyn_sel WITH HEADER LINE,
    l_pkey_fname01 TYPE fieldname,
    l_pkey_fname02 TYPE fieldname,
    l_pkey_fname03 TYPE fieldname,
    l_pkey_fname04 TYPE fieldname,
    l_pkey_fname05 TYPE fieldname,
    l_pkey_fname06 TYPE fieldname,
    l_pkey_fname07 TYPE fieldname,
    l_pkey_fname08 TYPE fieldname,
    l_pkey_fname09 TYPE fieldname,
    l_pkey_fname10 TYPE fieldname,
    lrf_s_list     TYPE REF TO data,
    lrf_s_data_chk TYPE REF TO data.
  FIELD-SYMBOLS:
    <lfs_s_list>        TYPE any,
    <lfs_pkey_fvalue01> TYPE any,
    <lfs_pkey_fvalue02> TYPE any,
    <lfs_pkey_fvalue03> TYPE any,
    <lfs_pkey_fvalue04> TYPE any,
    <lfs_pkey_fvalue05> TYPE any,
    <lfs_pkey_fvalue06> TYPE any,
    <lfs_pkey_fvalue07> TYPE any,
    <lfs_pkey_fvalue08> TYPE any,
    <lfs_pkey_fvalue09> TYPE any,
    <lfs_pkey_fvalue10> TYPE any,
    <lfs_s_data>        TYPE any,
    <lfs_s_data_chk>    TYPE any,
    <lfs_mandt>         TYPE sy-mandt.

* 기존데이터중 삭제된 데이터가 있으면 저장여부확인
  READ TABLE pt_list_dl
    WITH KEY
      ('RECTY') = zca01_recty_e
    TRANSPORTING NO FIELDS.
  IF sy-subrc EQ 0.
    p_stop = zca01_stop.
    RETURN.
  ENDIF.

* PT_LIST의 Header line용 구조
  CREATE DATA lrf_s_list LIKE LINE OF pt_list.
  ASSIGN lrf_s_list->* TO <lfs_s_list>.

  LOOP AT pt_dfies INTO ls_dfies        "키필드(에 체크된 행)에 한하여, 테이블 필드 정보를 LOOP
    WHERE keyflag EQ zca01_x.
    l_idx = sy-tabix.

*   신규데이터건이 있으면 저장여부확인용 Where조건
*   - 키필드이면서 초기값 허용하지 않고,
*     기본값이 있지 않은 경우에만 조건 추가
    IF ls_dfies-perm_init_value EQ space.

      l_cnt = l_cnt + 1.

      IF l_cnt EQ 1.
        APPEND 'NOT (' TO lt_dyn_where.  "첫 행
      ELSE.
        lt_dyn_where-line = 'AND'.
      ENDIF.

      CONCATENATE
        lt_dyn_where-line
        ls_dfies-fieldname
        'IS INITIAL'
        INTO lt_dyn_where-line SEPARATED BY space.

      CONDENSE lt_dyn_where-line.

      APPEND lt_dyn_where.
      CLEAR lt_dyn_where.

    ENDIF.

    CASE l_idx.

      WHEN '01'.
        l_pkey_fname01 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue01>.

      WHEN '02'.
        l_pkey_fname02 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue02>.

      WHEN '03'.
        l_pkey_fname03 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue03>.

      WHEN '04'.
        l_pkey_fname04 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue04>.

      WHEN '05'.
        l_pkey_fname05 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue05>.

      WHEN '06'.
        l_pkey_fname06 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue06>.

      WHEN '07'.
        l_pkey_fname07 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue07>.

      WHEN '08'.
        l_pkey_fname08 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue08>.

      WHEN '09'.
        l_pkey_fname09 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue09>.

      WHEN '10'.
        l_pkey_fname10 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_pkey_fvalue10>.

    ENDCASE.

    CLEAR:
      ls_dfies.
  ENDLOOP.

* 레코드유형 신규여부 조건
  IF lt_dyn_where[] IS INITIAL.
    APPEND 'RECTY EQ ZCA01_RECTY_N' TO lt_dyn_where. "INITIAL이 될 수 없음
  ELSE.
    APPEND ')' TO lt_dyn_where.
    APPEND 'AND RECTY EQ ZCA01_RECTY_N' TO lt_dyn_where.
  ENDIF.

** 상태값 성공여부 조건
*  APPEND 'AND STATU EQ ZCA01_STATU_S' TO LT_DYN_WHERE.

* 오류가 없는 신규데이터건이 있으면 저장여부확인
  LOOP AT pt_list
    TRANSPORTING NO FIELDS
    WHERE (lt_dyn_where).
    p_stop = zca01_stop.
    RETURN.
  ENDLOOP.

* 데이터 변경여부 Check용 구조
  CREATE DATA lrf_s_data_chk TYPE (p_tabname).
  ASSIGN lrf_s_data_chk->* TO <lfs_s_data_chk>.

  ASSIGN COMPONENT 'MANDT' OF STRUCTURE <lfs_s_data_chk>
    TO <lfs_mandt>.

* 기존데이터 변경여부
  LOOP AT pt_list INTO <lfs_s_list>
    WHERE ('RECTY EQ ZCA01_RECTY_E').  "기존

********************
* <<공통수정부분>> *
********************
    READ TABLE pt_data
      ASSIGNING <lfs_s_data>
      WITH KEY
        (l_pkey_fname01) = <lfs_pkey_fvalue01>
        (l_pkey_fname02) = <lfs_pkey_fvalue02>
        (l_pkey_fname03) = <lfs_pkey_fvalue03>
        (l_pkey_fname04) = <lfs_pkey_fvalue04>
        (l_pkey_fname05) = <lfs_pkey_fvalue05>
        (l_pkey_fname06) = <lfs_pkey_fvalue06>
        (l_pkey_fname07) = <lfs_pkey_fvalue07>
        (l_pkey_fname08) = <lfs_pkey_fvalue08>
        (l_pkey_fname09) = <lfs_pkey_fvalue09>
        (l_pkey_fname10) = <lfs_pkey_fvalue10>
      BINARY SEARCH.

    IF sy-subrc EQ 0.
      MOVE-CORRESPONDING <lfs_s_data> TO <lfs_s_data_chk>.
      MOVE-CORRESPONDING <lfs_s_list> TO <lfs_s_data_chk>.
      <lfs_mandt> = sy-mandt.

      IF <lfs_s_data> NE <lfs_s_data_chk>.
*       기존데이터가 변경되었으면 저장여부확인
        p_stop = zca01_stop.
        RETURN.
      ENDIF.
    ENDIF.

    CLEAR:
      <lfs_s_data_chk>,
      <lfs_s_list>.
  ENDLOOP.

ENDFORM.                    " CHECK_CHANGED_LIST_DATA
*&---------------------------------------------------------------------*
*&      Form  CHECK_LIST_DATA_VALID
*&---------------------------------------------------------------------*
FORM check_list_data_valid
  TABLES
    pt_list
  USING
    VALUE(p_gubun)
    VALUE(pt_dfies) TYPE zcca_t_dfies
    VALUE(p_chk_program) TYPE program
    VALUE(p_chk_subroutine) TYPE subroutine
  CHANGING
    p_error.
  DATA:
    l_cnt        TYPE i,
    l_tabix      TYPE sy-tabix,
    lt_dyn_where TYPE zca01_t_dyn_sel WITH HEADER LINE,
    ls_dfies     TYPE zcca_s_dfies.
  FIELD-SYMBOLS:
    <lfs_s_list> TYPE any,
    <lfs_statu>  TYPE zcestatu.

* 저장인 경우 초기값 허용하지 않은 Primary key값 입력되지 않은 건 제거
  IF p_gubun EQ 'SAVE'.

*   Primary key 값 미입력 건 삭제를 위한
*   조건 만듦
    LOOP AT pt_dfies INTO ls_dfies
      WHERE keyflag EQ zca01_x
        AND perm_init_value EQ space.
      l_cnt = l_cnt + 1.

      IF l_cnt EQ 1.
        APPEND '(' TO lt_dyn_where.
      ELSE.
        lt_dyn_where-line = 'AND'.
      ENDIF.

      CONCATENATE
        lt_dyn_where-line
        ls_dfies-fieldname
        'IS INITIAL'
        INTO lt_dyn_where-line SEPARATED BY space.

      CONDENSE lt_dyn_where-line.

      APPEND lt_dyn_where.
      CLEAR lt_dyn_where.

      CLEAR:
        ls_dfies.
    ENDLOOP.

*   레코드유형 신규여부 조건
    IF lt_dyn_where[] IS INITIAL.
      APPEND 'RECTY EQ ZCA01_RECTY_N' TO lt_dyn_where.
    ELSE.
      APPEND ')' TO lt_dyn_where.
      APPEND 'AND RECTY EQ ZCA01_RECTY_N' TO lt_dyn_where.
    ENDIF.

*   상태값 오류여부 조건
    APPEND 'AND STATU EQ ZCA01_STATU_E' TO lt_dyn_where.

*   저장할 수 없는 데이터 삭제
    DELETE pt_list
      WHERE (lt_dyn_where).

  ENDIF.

  LOOP AT pt_list ASSIGNING <lfs_s_list>.
    l_tabix = sy-tabix.

*   필드값 유효성 체크
    PERFORM (p_chk_subroutine) IN PROGRAM (p_chk_program) IF FOUND
      USING
        l_tabix
      CHANGING
        <lfs_s_list>.

    ASSIGN COMPONENT 'STATU' OF STRUCTURE <lfs_s_list>
      TO <lfs_statu>.

    IF <lfs_statu> EQ zca01_msgty_e.
*     리스트 전체 오류를 체크하기 위해
*     오류가 발생해도 바로 종료하지 않음
      p_error = zca01_x.
    ENDIF.

  ENDLOOP.

ENDFORM.                    " CHECK_LIST_DATA_VALID
*&---------------------------------------------------------------------*
*&      Form  DELETE_MAIN_TAB_DATA
*&---------------------------------------------------------------------*
FORM delete_main_tab_data
  TABLES
    pt_list_dl
    pt_data
    pt_data_dl
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
    VALUE(p_tabname) TYPE tabname
    VALUE(p_tabname_text) TYPE dd02t-ddtext
  CHANGING
    p_error.
  DATA:
    l_tabix            TYPE sy-tabix,
    l_idx              TYPE numc2,
    ls_dfies           TYPE zcca_s_dfies,
    l_pkey_fname01     TYPE fieldname,
    l_pkey_fname02     TYPE fieldname,
    l_pkey_fname03     TYPE fieldname,
    l_pkey_fname04     TYPE fieldname,
    l_pkey_fname05     TYPE fieldname,
    l_pkey_fname06     TYPE fieldname,
    l_pkey_fname07     TYPE fieldname,
    l_pkey_fname08     TYPE fieldname,
    l_pkey_fname09     TYPE fieldname,
    l_pkey_fname10     TYPE fieldname,
    lt_dyn_where       TYPE zca01_t_dyn_sel WITH HEADER LINE,
    l_fn_pkey_fvaluexx TYPE fieldname,
    lrf_s_list_dl      TYPE REF TO data,
    lrf_s_data_dl      TYPE REF TO data.
  FIELD-SYMBOLS:
    <lfs_s_list_dl>     TYPE any,
    <lfs_s_data>        TYPE any,
    <lfs_s_data_dl>     TYPE any,
    <lfs_pkey_fvalue01> TYPE any,
    <lfs_pkey_fvalue02> TYPE any,
    <lfs_pkey_fvalue03> TYPE any,
    <lfs_pkey_fvalue04> TYPE any,
    <lfs_pkey_fvalue05> TYPE any,
    <lfs_pkey_fvalue06> TYPE any,
    <lfs_pkey_fvalue07> TYPE any,
    <lfs_pkey_fvalue08> TYPE any,
    <lfs_pkey_fvalue09> TYPE any,
    <lfs_pkey_fvalue10> TYPE any.

  CREATE DATA lrf_s_list_dl LIKE LINE OF pt_list_dl.
  ASSIGN lrf_s_list_dl->* TO <lfs_s_list_dl>.

* 데이터 삭제를 위한 조건 만듦
  LOOP AT pt_dfies INTO ls_dfies
    WHERE keyflag EQ zca01_x.
    l_tabix = sy-tabix.
    l_idx = l_tabix.

    IF l_tabix NE 1.
      lt_dyn_where-line = 'AND'.
    ENDIF.

*   삭제할 데이터의 키필드 값을 조건으로 사용하기 위한 설정
    CONCATENATE:
      '<LFS_PKEY_FVALUE'
      l_idx
      '>'
      INTO l_fn_pkey_fvaluexx,
      lt_dyn_where-line
      ls_dfies-fieldname
      'EQ'
      l_fn_pkey_fvaluexx
      INTO lt_dyn_where-line SEPARATED BY space.

    CONDENSE lt_dyn_where-line.

    APPEND lt_dyn_where.
    CLEAR lt_dyn_where.

********************
* <<공통수정부분>> *
********************
    CASE l_idx.

      WHEN '01'.
        l_pkey_fname01 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue01>.

      WHEN '02'.
        l_pkey_fname02 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue02>.

      WHEN '03'.
        l_pkey_fname03 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue03>.

      WHEN '04'.
        l_pkey_fname04 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue04>.

      WHEN '05'.
        l_pkey_fname05 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue05>.

      WHEN '06'.
        l_pkey_fname06 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue06>.

      WHEN '07'.
        l_pkey_fname07 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue07>.

      WHEN '08'.
        l_pkey_fname08 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue08>.

      WHEN '09'.
        l_pkey_fname09 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue09>.

      WHEN '10'.
        l_pkey_fname10 = ls_dfies-fieldname.
        ASSIGN COMPONENT ls_dfies-fieldname OF STRUCTURE <lfs_s_list_dl>
          TO <lfs_pkey_fvalue10>.

    ENDCASE.

    CLEAR:
      l_fn_pkey_fvaluexx,
      ls_dfies.
  ENDLOOP.

* PT_DATA_DL의 Header line용 구조
  CREATE DATA lrf_s_data_dl LIKE LINE OF pt_data_dl.
  ASSIGN lrf_s_data_dl->* TO <lfs_s_data_dl>.

* 삭제
  LOOP AT pt_list_dl INTO <lfs_s_list_dl>
    WHERE ('RECTY EQ ZCA01_RECTY_E').  "기존 데이터 중 삭제된 건만

    READ TABLE pt_data
      ASSIGNING <lfs_s_data>
      WITH KEY
        (l_pkey_fname01) = <lfs_pkey_fvalue01>
        (l_pkey_fname02) = <lfs_pkey_fvalue02>
        (l_pkey_fname03) = <lfs_pkey_fvalue03>
        (l_pkey_fname04) = <lfs_pkey_fvalue04>
        (l_pkey_fname05) = <lfs_pkey_fvalue05>
        (l_pkey_fname06) = <lfs_pkey_fvalue06>
        (l_pkey_fname07) = <lfs_pkey_fvalue07>
        (l_pkey_fname08) = <lfs_pkey_fvalue08>
        (l_pkey_fname09) = <lfs_pkey_fvalue09>
        (l_pkey_fname10) = <lfs_pkey_fvalue10>
      BINARY SEARCH.
    IF sy-subrc EQ 0.

*     기존 데이터 삭제
      DELETE FROM (p_tabname)
        WHERE (lt_dyn_where).

      IF sy-subrc EQ 0.
*       기존 데이터를 저장용 데이터로 이동
        MOVE-CORRESPONDING <lfs_s_data> TO <lfs_s_data_dl>.

        APPEND <lfs_s_data_dl> TO pt_data_dl.
        CLEAR <lfs_s_data_dl>.
      ELSE.
        ROLLBACK WORK.
        p_error = zca01_x.
        MESSAGE s025(zca00) DISPLAY LIKE 'E' WITH
          p_tabname_text.
        RETURN.
      ENDIF.

    ENDIF.

    CLEAR:
      <lfs_s_list_dl>.
  ENDLOOP.

ENDFORM.                    " DELETE_MAIN_TAB_DATA
*&---------------------------------------------------------------------*
*&      Form  DOWNLOAD_EXCEL_FORM_COM
*&---------------------------------------------------------------------*
FORM download_excel_form_com
  TABLES
    pt_dfies TYPE zcca_t_dfies
    pt_del_fname
  USING
    VALUE(p_tabname) TYPE tabname
    VALUE(pt_fcat) TYPE lvc_t_fcat.
  DATA:
    lt_dfies         TYPE zcca_t_dfies,
    ls_fcat          TYPE lvc_s_fcat,
    l_max_fields_cnt TYPE i,
    lrf_t_exl_data   TYPE REF TO data,
    lrf_t_main_data  TYPE REF TO data,
    lt_sheet_info    TYPE zcca_t_sheet_info,
    l_ddtext         TYPE dd02t-ddtext,
    l_sheetname      TYPE dd02t-ddtext,
    l_filename       TYPE file_name.
  FIELD-SYMBOLS:
    <lfs_t_exl_data>  TYPE table,
    <lfs_t_main_data> TYPE table.

* 테이블 필드 정보
  PERFORM ddif_fieldinfo_get_for_file
    TABLES
      pt_del_fname
      pt_dfies
      lt_dfies
    CHANGING
      l_max_fields_cnt.

* ALV fieldcatalog로 fieldtext 수정
  LOOP AT pt_fcat INTO ls_fcat.

    PERFORM modify_ddif_fieldtext
      TABLES
        lt_dfies
      USING
        ls_fcat-tabname
        ls_fcat-fieldname
        ls_fcat-scrtext_l.

    CLEAR:
      ls_fcat.
  ENDLOOP.

* 테이블을 기준으로 엑셀용 데이터 만듦
  PERFORM create_data_obj_for_file
    USING
      l_max_fields_cnt
    CHANGING
      lrf_t_exl_data.

* 엑셀용 Internal table
  ASSIGN lrf_t_exl_data->* TO <lfs_t_exl_data>.

* Main data용 Internal table
  CREATE DATA lrf_t_main_data TYPE TABLE OF (p_tabname).
  ASSIGN lrf_t_main_data->* TO <lfs_t_main_data>.

* 빈행 추가
  APPEND INITIAL LINE TO <lfs_t_main_data>.

* 테이블 내역
  PERFORM get_tabname_text
    USING
      p_tabname  "주테이블
    CHANGING
      l_ddtext.

* Sheet명
  l_sheetname = 'Sheet1'.
*  L_SHEETNAME = L_DDTEXT.
*  REPLACE `[펌뱅킹] ` IN L_SHEETNAME WITH SPACE
*    IN CHARACTER MODE.
*  CONDENSE L_SHEETNAME.

* OLE용 데이터 생성
  PERFORM create_data_for_excel_ole
    TABLES
      lt_dfies
      lt_sheet_info
      <lfs_t_exl_data>
      <lfs_t_main_data>
    USING
      p_tabname              "주테이블
      l_sheetname.           "Sheet명

* 파일이름
  CASE l_ddtext+0(4).
    WHEN '[CA]'.
      REPLACE `[CA] ` IN l_ddtext WITH 'CA-'
        IN CHARACTER MODE.
    WHEN '[SD]'.
      REPLACE `[SD] ` IN l_ddtext WITH 'SD-'
        IN CHARACTER MODE.
    WHEN '[MM]'.
      REPLACE `[MM] ` IN l_ddtext WITH 'MM-'
        IN CHARACTER MODE.
    WHEN '[PP]'.
      REPLACE `[PP] ` IN l_ddtext WITH 'PP-'
        IN CHARACTER MODE.
    WHEN '[FI]'.
      REPLACE `[FI] ` IN l_ddtext WITH 'FI-'
        IN CHARACTER MODE.
    WHEN '[CO]'.
      REPLACE `[CO] ` IN l_ddtext WITH 'CO-'
        IN CHARACTER MODE.
  ENDCASE.

** [펌뱅킹] => 펌뱅킹-
*  REPLACE `[펌뱅킹] ` IN L_DDTEXT WITH '펌뱅킹-'
*    IN CHARACTER MODE.

* 파일이름 = 테이블명 + 내역
  CONCATENATE:
    '('
    p_tabname       "주테이블
    ')'
    INTO l_filename,
    l_ddtext
    l_filename
    INTO l_filename SEPARATED BY space.
  CONDENSE l_filename.

* Excel OLE Download
  CALL FUNCTION 'ZCA_EXCEL_OLE_DOWNLOAD'
    EXPORTING
      i_fname       = l_filename
      i_smw0_id     = 'ZCA_DOWNLOAD_EXCEL_OLE_FOR_TABLE_DATA'
      i_excel_macro = 'SAP_EXECUTE_MACRO'
      i_etnam01     = 'IT_SHEET_INFO'
      i_etnam02     = 'IT_DATA'
    TABLES
      it_data01     = lt_sheet_info
      it_data02     = <lfs_t_exl_data>.

ENDFORM.                    " DOWNLOAD_EXCEL_FORM_COM
*&---------------------------------------------------------------------*
*&      Form  TRINT_FILE_GET_EXTENSION
*&---------------------------------------------------------------------*
FORM trint_file_get_extension
  USING
    VALUE(p_filename)
  CHANGING
    p_extension.
  DATA:
    l_filename TYPE txt1024.

  l_filename = p_filename.

* 확장자 읽기
  CALL FUNCTION 'TRINT_FILE_GET_EXTENSION'
    EXPORTING
      filename  = l_filename
*     UPPERCASE = 'X'
    IMPORTING
      extension = p_extension.

ENDFORM.                    " TRINT_FILE_GET_EXTENSION
*&---------------------------------------------------------------------*
*&      Form  APPEND_TEXT_FIELDCAT
*&---------------------------------------------------------------------*
FORM append_text_fieldcat
  TABLES
    pt_fcat TYPE lvc_t_fcat
    pt_fcat_text
    pt_dfies TYPE zcca_t_dfies.
  DATA:
    l_tabix  TYPE sy-tabix,
    ls_dfies TYPE zcca_s_dfies,
    ls_fcat  TYPE lvc_s_fcat.
  FIELD-SYMBOLS:
    <lfs_code_fieldname> TYPE lvc_s_fcat-fieldname,
    <lfs_s_fcat>         TYPE lvc_s_fcat.

  ASSIGN COMPONENT:
    'CODE_FIELDNAME' OF STRUCTURE pt_fcat_text TO <lfs_code_fieldname>,
    'S_FCAT'         OF STRUCTURE pt_fcat_text TO <lfs_s_fcat>.

  LOOP AT pt_dfies
    WHERE text_fieldname IS NOT INITIAL.

    READ TABLE pt_fcat
      WITH KEY
        fieldname = pt_dfies-text_fieldname.
    IF sy-subrc EQ 0.
      l_tabix = sy-tabix.

      <lfs_code_fieldname> = pt_dfies-fieldname.
      <lfs_s_fcat> = pt_fcat.

      APPEND pt_fcat_text.
      CLEAR pt_fcat_text.

      DELETE pt_fcat INDEX l_tabix.

      CLEAR pt_fcat.
    ENDIF.

    CLEAR:
      pt_dfies.
  ENDLOOP.

ENDFORM.                    " APPEND_TEXT_FIELDCAT
*&---------------------------------------------------------------------*
*&      Form  SPLITTER_CREATE_OBJECT
*&---------------------------------------------------------------------*
FORM splitter_create_object
  USING
    VALUE(p_container)
    VALUE(p_rows)
    VALUE(p_columns)
  CHANGING
    p_splitter TYPE REF TO cl_gui_splitter_container.

  CREATE OBJECT p_splitter
    EXPORTING
      parent  = p_container
      rows    = p_rows
      columns = p_columns.

ENDFORM.                    " SPLITTER_CREATE_OBJECT
*&---------------------------------------------------------------------*
*&      Form  SPLITTER_GET_CONTAINER
*&---------------------------------------------------------------------*
FORM splitter_get_container
  USING
    VALUE(p_splitter) TYPE REF TO cl_gui_splitter_container
    VALUE(p_row) TYPE i
    VALUE(p_column) TYPE i
  CHANGING
    p_container TYPE REF TO cl_gui_container.

  CLEAR p_container.

  CALL METHOD p_splitter->get_container
    EXPORTING
      row       = p_row
      column    = p_column
    RECEIVING
      container = p_container.

ENDFORM.                    " SPLITTER_GET_CONTAINER
*&---------------------------------------------------------------------*
*&      Form  SPLITTER_SET_ROW_HEIGHT
*&---------------------------------------------------------------------*
FORM splitter_set_row_height
  USING
    VALUE(p_splitter) TYPE REF TO cl_gui_splitter_container
    VALUE(p_id)
    VALUE(p_height).

  CALL METHOD p_splitter->set_row_height
    EXPORTING
      id     = p_id
      height = p_height.

ENDFORM.                    " SPLITTER_SET_ROW_HEIGHT
*&---------------------------------------------------------------------*
*&      Form  SPLITTER_SET_COLUMN_WIDTH
*&---------------------------------------------------------------------*
FORM splitter_set_column_width
  USING
    VALUE(p_splitter) TYPE REF TO cl_gui_splitter_container
    VALUE(p_id)
    VALUE(p_width).

  CALL METHOD p_splitter->set_column_width
    EXPORTING
      id    = p_id
      width = p_width.

ENDFORM.                    " SPLITTER_SET_COLUMN_WIDTH
*&---------------------------------------------------------------------*
*&      Form  SPLITTER_SET_CONT_ROW_HEIGHT01
*&---------------------------------------------------------------------*
FORM splitter_set_cont_row_height01
  TABLES
    pt_list
  USING
    VALUE(p_splitter) TYPE REF TO cl_gui_splitter_container
    VALUE(p_min_height) TYPE i
    VALUE(p_max_height) TYPE i.
  DATA:
    l_height TYPE i.

  CASE lines( pt_list ).
    WHEN 1
      OR 2.
      l_height = 16.
    WHEN 3.
      l_height = 18.
    WHEN 4.
      l_height = 21.
    WHEN 5.
      l_height = 23.
    WHEN 6.
      l_height = 25.
    WHEN 7.
      l_height = 28.
    WHEN 8.
      l_height = 30.
    WHEN 9.
      l_height = 32.
    WHEN 10.
      l_height = 34.
    WHEN 11.
      l_height = 37.
    WHEN 12.
      l_height = 39.
    WHEN 13.
      l_height = 41.
    WHEN 14.
      l_height = 43.
    WHEN 15.
      l_height = 45.
    WHEN 16.
      l_height = 48.
    WHEN OTHERS.
      l_height = p_max_height.
  ENDCASE.

* Sets the height of a line
  PERFORM splitter_set_row_height
    USING
      p_splitter
      1             "ID
      l_height.

ENDFORM.                    " SPLITTER_SET_CONT_ROW_HEIGHT01
*&---------------------------------------------------------------------*
*&      Form  SPLITTER_SET_CONT_ROW_HEIGHT02
*&---------------------------------------------------------------------*
FORM splitter_set_cont_row_height02
  TABLES
    pt_list
  USING
    VALUE(p_splitter) TYPE REF TO cl_gui_splitter_container
    VALUE(p_min_height) TYPE i
    VALUE(p_max_height) TYPE i.
  DATA:
    l_height TYPE i.

  CASE lines( pt_list ).
    WHEN 1
      OR 2.
      l_height = 20.
    WHEN 3.
      l_height = 22.
    WHEN 4.
      l_height = 25.
    WHEN 5.
      l_height = 27.
    WHEN 6.
      l_height = 29.
    WHEN 7.
      l_height = 32.
    WHEN 8.
      l_height = 34.
    WHEN 9.
      l_height = 36.
    WHEN 10.
      l_height = 38.
    WHEN 11.
      l_height = 41.
    WHEN 12.
      l_height = 43.
    WHEN 13.
      l_height = 45.
    WHEN 14.
      l_height = 47.
    WHEN 15.
      l_height = 49.
*    WHEN 16.
*      L_HEIGHT = 52.
    WHEN OTHERS.
      l_height = p_max_height.
  ENDCASE.

* Sets the height of a line
  PERFORM splitter_set_row_height
    USING
      p_splitter
      1             "ID
      l_height.

ENDFORM.                    " SPLITTER_SET_CONT_ROW_HEIGHT02
*&---------------------------------------------------------------------*
*&      Form  CHECK_PKEY_N_TEXT_FIELD
*&---------------------------------------------------------------------*
FORM check_pkey_n_text_field
  TABLES
    pt_dfies TYPE zcca_t_dfies
  USING
    VALUE(p_fieldname) TYPE lvc_fname
  CHANGING
    p_pkey_field TYPE ZCCACHARX
    p_pkey_text_field TYPE ZCCACHARX.
  DATA:
    ls_dfies TYPE zcca_s_dfies.

  READ TABLE pt_dfies INTO ls_dfies
    WITH KEY
      fieldname = p_fieldname.
  IF sy-subrc EQ 0.
    IF ls_dfies-keyflag EQ zca01_x.
      p_pkey_field = zca01_x.
    ENDIF.
  ELSE.
    READ TABLE pt_dfies
      WITH KEY
        keyflag = zca01_x
        text_fieldname = p_fieldname
      TRANSPORTING NO FIELDS.
    IF sy-subrc EQ 0.
      p_pkey_text_field = zca01_x.
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_PKEY_N_TEXT_FIELD
*---------------------------------------------------------------------*
*&      Form  GET_MESSAGE_FOR_TABLE_ERROR
*---------------------------------------------------------------------*
FORM get_message_for_table_error
  USING
    VALUE(p_indupd) TYPE indupd
    VALUE(p_tabname)
  CHANGING
    p_message.
  DATA:
    l_tabname_text TYPE text100,
    l_msgno        TYPE sy-msgno.

  CHECK p_tabname IS NOT INITIAL.

* [Tabname] + Tabname Text
  PERFORM set_tabname_n_text
    USING
      p_tabname
    CHANGING
      l_tabname_text.

* Message
  CASE p_indupd.

    WHEN zca01_indupd_i.  "생성
      l_msgno = '023'.

    WHEN zca01_indupd_u.  "변경
      l_msgno = '024'.

    WHEN zca01_indupd_d.  "삭제
      l_msgno = '025'.

  ENDCASE.

  MESSAGE ID 'ZCA00' TYPE zca01_msgty_e NUMBER l_msgno
    WITH l_tabname_text
    INTO p_message.

ENDFORM.                    " GET_MESSAGE_FOR_TABLE_ERROR
*---------------------------------------------------------------------*
*&      Form  MESSAGE_FOR_TABLE_ERROR
*---------------------------------------------------------------------*
FORM message_for_table_error
  USING
    VALUE(p_indupd) TYPE indupd
    VALUE(p_tabname).
  DATA:
    l_tabname_text TYPE text100,
    l_msgno        TYPE sy-msgno.

  CHECK p_tabname IS NOT INITIAL.

* [Tabname] + Tabname Text
  PERFORM set_tabname_n_text
    USING
      p_tabname
    CHANGING
      l_tabname_text.

* Message
  CASE p_indupd.

    WHEN zca01_indupd_i.  "생성
      l_msgno = '023'.

    WHEN zca01_indupd_u.  "변경
      l_msgno = '024'.

    WHEN zca01_indupd_d.  "삭제
      l_msgno = '025'.

  ENDCASE.

  MESSAGE ID 'ZCA00' TYPE zca01_msgty_s NUMBER l_msgno
    DISPLAY LIKE 'E'
    WITH l_tabname_text.

ENDFORM.                    " MESSAGE_FOR_TABLE_ERROR
*---------------------------------------------------------------------*
*&      Form  SET_TABNAME_N_TEXT
*---------------------------------------------------------------------*
FORM set_tabname_n_text
  USING
    VALUE(p_tabname)
  CHANGING
    p_tabname_text.
  DATA:
    l_ddtext TYPE dd02t-ddtext,
    l_text   TYPE text100.

  CHECK p_tabname IS NOT INITIAL.

* Table Name : [Tabname]
  CONCATENATE
    '['
    p_tabname
    ']'
    INTO l_text.

* Table Text
  PERFORM get_tabname_text
    USING
      p_tabname
    CHANGING
      l_ddtext.

* Table Text + [Tabname]
  IF l_ddtext IS NOT INITIAL.
    CONCATENATE
      l_ddtext
      l_text
      INTO p_tabname_text SEPARATED BY space.
  ENDIF.

ENDFORM.                    " SET_TABNAME_N_TEXT
*---------------------------------------------------------------------*
*&      Form  SWI_DURATION_DETERMINE
*---------------------------------------------------------------------*
FORM swi_duration_determine
  USING
    VALUE(p_strdt)
    VALUE(p_strtm)
    VALUE(p_enddt)
    VALUE(p_endtm)
  CHANGING
    p_duration.
  DATA:
    l_strdt    TYPE dats,
    l_strtm    TYPE tims,
    l_enddt    TYPE dats,
    l_endtm    TYPE tims,
    l_duration TYPE  sytabix.

  l_strdt = p_strdt.
  l_strtm = p_strtm.
  l_enddt = p_enddt.
  l_endtm = p_endtm.

  CALL FUNCTION 'SWI_DURATION_DETERMINE'
    EXPORTING
      start_date = l_strdt
      end_date   = l_enddt
      start_time = l_strtm
      end_time   = l_endtm
    IMPORTING
      duration   = l_duration.

  p_duration = l_duration.

ENDFORM.                    " SWI_DURATION_DETERMINE
*&---------------------------------------------------------------------*
*&      Form  DAY_ATTRIBUTES_GET
*&---------------------------------------------------------------------*
FORM day_attributes_get
  USING
    VALUE(p_date)
  CHANGING
    ps_return TYPE zcca_s_return
    ps_day_attr TYPE casdayattr.
  DATA:
    lt_day_attr TYPE TABLE OF casdayattr WITH HEADER LINE.

* 휴일여부 확인하여 오류처리
  CALL FUNCTION 'DAY_ATTRIBUTES_GET'
    EXPORTING
      factory_calendar           = zca01_calid_kr
      date_from                  = p_date
      date_to                    = p_date
      language                   = sy-langu
    TABLES
      day_attributes             = lt_day_attr
    EXCEPTIONS
      factory_calendar_not_found = 1
      holiday_calendar_not_found = 2
      date_has_invalid_format    = 3
      date_inconsistency         = 4
      OTHERS                     = 5.
  IF sy-subrc EQ 0.
    READ TABLE lt_day_attr INTO ps_day_attr
      INDEX 1.
  ELSE.
    ps_return-retcd = zca01_retcd_e.  "오류
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH
      sy-msgv1
      sy-msgv2
      sy-msgv3
      sy-msgv4
      INTO ps_return-retmg.

  ENDIF.

ENDFORM.                    " DAY_ATTRIBUTES_GET
*&---------------------------------------------------------------------*
*&      Form  SET_PROG_INDC_IND
*&---------------------------------------------------------------------*
FORM set_prog_indc_ind
  TABLES
    pr_piidx
  USING
    p_tot_idx
    p_div_cnt.
  DATA:
    l_index          TYPE sy-index,
    l_piidx_type(16) TYPE p DECIMALS 3,
    l_piidx          TYPE int4.

  DO p_div_cnt TIMES.
    l_index = sy-index.

    l_piidx_type =
      ( l_index / p_div_cnt ) * p_tot_idx.
    l_piidx = ceil( l_piidx_type ).

    PERFORM set_range_value(ZCCAA10)
      TABLES
         pr_piidx
      USING
         zca01_i zca01_eq l_piidx 0.

  ENDDO.

ENDFORM.                    " SET_PROG_INDC_IND
*&---------------------------------------------------------------------*
*&      Form  GET_FRGET
*&---------------------------------------------------------------------*
FORM get_frget
  USING
    VALUE(p_frgke) TYPE frgke
  CHANGING
    p_frget.

  SELECT SINGLE
    frget
    FROM t16fe
    INTO p_frget
    WHERE frgke EQ p_frgke
      AND spras EQ sy-langu.

ENDFORM.                    " GET_FRGET
*&---------------------------------------------------------------------*
*&      Form  GET_WGBEZ
*&---------------------------------------------------------------------*
FORM get_wgbez
  USING
    VALUE(p_matkl) TYPE matkl
  CHANGING
    p_wgbez.

  SELECT SINGLE
    wgbez
    FROM t023t
    INTO p_wgbez
    WHERE matkl EQ p_matkl
      AND spras EQ sy-langu.

ENDFORM.                    " GET_WGBEZ
*&---------------------------------------------------------------------*
*&      Form  GET_MTSTB
*&---------------------------------------------------------------------*
FORM get_mtstb
  USING
    VALUE(p_mstae)
  CHANGING
    p_mtstb.

  SELECT SINGLE
    mtstb
    FROM t141t
    INTO p_mtstb
    WHERE mmsta EQ p_mstae
      AND spras EQ sy-langu.

ENDFORM.                    " GET_MTSTB
*&---------------------------------------------------------------------*
*&      Form  GET_TBTXT
*&---------------------------------------------------------------------*
FORM get_tbtxt
  USING
    VALUE(p_tempb) TYPE tempb
  CHANGING
    p_tbtxt.

  SELECT SINGLE
    tbtxt
    FROM t143t
    INTO p_tbtxt
    WHERE spras EQ sy-langu
      AND tempb EQ p_tempb.

ENDFORM.                    " GET_TBTXT
*&---------------------------------------------------------------------*
*&      Form  GET_TEMPB
*&---------------------------------------------------------------------*
FORM get_tempb
  USING
    VALUE(p_matnr) TYPE matnr
  CHANGING
    p_tempb.

  SELECT SINGLE
    tempb
    FROM mara
    INTO p_tempb
    WHERE matnr EQ p_matnr.

ENDFORM.                    " GET_TEMPB
*&---------------------------------------------------------------------*
*&      Form  GET_BATXT
*&---------------------------------------------------------------------*
FORM get_batxt
  USING
    VALUE(p_bsart) TYPE esart
    VALUE(p_bstyp) TYPE bstyp
  CHANGING
    p_batxt.

  SELECT SINGLE
    batxt
    FROM t161t
    INTO p_batxt
    WHERE bsart EQ p_bsart
      AND bstyp EQ p_bstyp
      AND spras EQ sy-langu.

ENDFORM.                    " GET_BATXT
*&---------------------------------------------------------------------*
*&      Form  GET_DSNAME
*&---------------------------------------------------------------------*
FORM get_dsname
  USING
    VALUE(p_werks) TYPE werks_d
    VALUE(p_dispo) TYPE dispo
  CHANGING
    p_dsnam.

  SELECT SINGLE
    dsnam
    FROM t024d
    INTO p_dsnam
    WHERE werks EQ p_werks
      AND dispo EQ p_dispo.

ENDFORM.                    " GET_DSNAME
*&---------------------------------------------------------------------*
*&      Form  GET_KDGRPT
*&---------------------------------------------------------------------*
FORM get_kdgrpt
  USING
    VALUE(p_kdgrp) TYPE kdgrp
  CHANGING
    p_ktext.

  SELECT SINGLE
    ktext
    FROM t151t
    INTO p_ktext
    WHERE spras EQ sy-langu
      AND kdgrp EQ p_kdgrp.

ENDFORM.                    " GET_KDGRPT
*&---------------------------------------------------------------------*
*&      Form  GET_BP_LIFNRT
*&---------------------------------------------------------------------*
FORM get_bp_lifnrt
  USING
    VALUE(p_partner) TYPE bu_partner
  CHANGING
    p_name_org1.

  SELECT SINGLE
    name_org1
    FROM but000
    INTO p_name_org1
    WHERE partner EQ p_partner.

ENDFORM.                    " GET_BP_LIFNRT
*&---------------------------------------------------------------------*
*&      Form  GET_MTBEZ
*&---------------------------------------------------------------------*
FORM get_mtbez
  USING
    VALUE(p_mtart) TYPE mtart
  CHANGING
    p_mtbez.

  SELECT SINGLE
    mtbez
    FROM t134t
    INTO p_mtbez
    WHERE spras EQ sy-langu
      AND mtart EQ p_mtart.

ENDFORM.                    " GET_MTBEZ

*&---------------------------------------------------------------------*
*&      Form  CALL_GW_URL
*&---------------------------------------------------------------------*
*FORM call_gw_url
*  USING
*    VALUE(ps_return)   TYPE zccas0089
*    VALUE(p_gwdoctype) TYPE zegwdoctype.
*  DATA:
*    l_domain   TYPE text100,
*    l_sapdocno TYPE zegwsapno,
*    l_doctype  TYPE zegwdoctype,
*    l_pernr    TYPE text30,
*    l_url      TYPE string.
*
** 서버별 GW Domain 추출  >>>>   L_DOMAIN
*  SELECT SINGLE
*    ref5
*    FROM zcat0011
*    INTO l_domain
*   WHERE cd_class EQ 'CA0003'
*     AND cd_code  EQ sy-sysid.
*
*  l_sapdocno = ps_return-sapdocno.  "[GW] SAP 내부번호
*  l_doctype  = p_gwdoctype.         "결재문서유형
*
** SAP  ID로  사번 추출
*  SELECT SINGLE
*    zempno
*    FROM zcat0400
*    INTO l_pernr
*   WHERE bname EQ sy-uname.
*
*  IF l_pernr IS INITIAL.
*    MESSAGE s000 DISPLAY LIKE 'E' WITH
*      '인사정보에서 존재하지 않는 ID입니다' .
*    RETURN.
*  ENDIF.
*
*
** 전자결재 상신 URL
*  CONCATENATE
*    l_domain
*    'I_SAPDOCNO='
*    l_sapdocno
*    '&doctype='
*    l_doctype
*    '&pernr='
*    l_pernr
*    INTO l_url.
*
*  "웹브라우저 오픈
*  CALL METHOD cl_gui_frontend_services=>execute
*    EXPORTING
*      application = l_url.

*ENDFORM.                    " CALL_GW_URL
*&---------------------------------------------------------------------*
*&      Form  GET_IF_KEY_DATA
*&---------------------------------------------------------------------*
FORM get_if_key_data
  USING
    VALUE(p_ifid) TYPE zceifid
  CHANGING
    ps_if_key TYPE zccas0044.

* I/F ID
  ps_if_key-ifid = p_ifid.

* I/F Tracking ID
  PERFORM get_iftrackingid
    USING
      ps_if_key-ifid
    CHANGING
      ps_if_key-IF_TRC_ID.

ENDFORM.                    " GET_IF_KEY_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_IFTRACKINGID
*&---------------------------------------------------------------------*
FORM get_iftrackingid
  USING
    VALUE(p_ifid) TYPE zceifid
  CHANGING
    p_iftrackingid.

* [CA] Make UUID
*  CALL FUNCTION 'ZCA_MAKE_UUID'
*    IMPORTING
*      e_uuid = p_iftrackingid.

ENDFORM.                    " GET_IFTRACKINGID
