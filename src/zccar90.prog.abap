*&--------------------------------------------------------------------&*
*& PROGRAM ID  : ZCAR9000 (서브루틴풀)                                &*
*& Title       : [ABAP] 공통 FORM                                     &*
*& Description : 공통 FORMS                                           &*
*----------------------------------------------------------------------*
* MODIFICATION LOG
*----------------------------------------------------------------------*
* Tag  Date.       Author.     Description.
*----------------------------------------------------------------------*
* N    2022.05.13  EPR05   INITIAL RELEASE
*----------------------------------------------------------------------*
PROGRAM ZCCAR90 MESSAGE-ID ZcCA01.

*----------------------------------------------------------------------*
**************************** FROM **************************************
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  RP_CALC_DATE_IN_INTERVAL
*&---------------------------------------------------------------------*
*  날짜 => 일, 월, 년도 를 주어진 인자만큼 +, - 하는 함수.
*         (SIGNUM '+' 이면 미래, '-' 이면 과거)
*----------------------------------------------------------------------*
FORM RP_CALC_DATE_IN_INTERVAL USING PV_DATE LIKE P0001-BEGDA
                                    PV_DAYS   LIKE T5A4A-DLYDY
                                    PV_MONTHS LIKE T5A4A-DLYMO
                                    PV_SIGNUM LIKE T5A4A-SPLIT
                                    PV_YEARS  LIKE T5A4A-DLYYR
                           CHANGING PV_CALC_DATE LIKE P0001-BEGDA.

  CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
    EXPORTING
      DATE      = PV_DATE
      DAYS      = PV_DAYS
      MONTHS    = PV_MONTHS
      YEARS     = PV_YEARS
      SIGNUM    = PV_SIGNUM         "'+'
    IMPORTING
      CALC_DATE = PV_CALC_DATE.

ENDFORM. " RP_CALC_DATE_IN_INTERVAL
*&---------------------------------------------------------------------*
*&      Form  RE_ADD_MONTH_TO_DATE
*&---------------------------------------------------------------------*
*  날짜 => MONTHS에 -, + 숫자를 주면 원하는 날(OLDDATE)부터
*          앞, 뒤의 월을 계산해준다.
*----------------------------------------------------------------------*
FORM RE_ADD_MONTH_TO_DATE USING PV_OLDDATE LIKE SY-DATUM
                                PV_MONTHS
                       CHANGING PV_NEWDATE LIKE SY-DATUM.

  CALL FUNCTION 'RE_ADD_MONTH_TO_DATE'
    EXPORTING
      MONTHS  = PV_MONTHS
      OLDDATE = PV_OLDDATE
    IMPORTING
      NEWDATE = PV_NEWDATE.

ENDFORM. " RE_ADD_MONTH_TO_DATE
*&---------------------------------------------------------------------*
*&      Form  RH_GET_DATE_DAYNAME
*&---------------------------------------------------------------------*
*  날짜 => 해당일자가 주의 몇일인지, 무슨요일인지, 공장휴무일인지를 return
*----------------------------------------------------------------------*
FORM RH_GET_DATE_DAYNAME USING PV_LANGU LIKE SY-LANGU
                               PV_DATE LIKE SY-DATUM
                      CHANGING PV_DAYNR LIKE HRVSCHED-DAYNR
                               PV_DAYTXT LIKE HRVSCHED-DAYTXT
                               PV_DAYFREE LIKE HRVSCHED-NODAY.

  CALL FUNCTION 'RH_GET_DATE_DAYNAME'
    EXPORTING
      LANGU               = PV_LANGU
      DATE                = PV_DATE
*     CALID               =         "달력 ID
    IMPORTING
      DAYNR               = PV_DAYNR
      DAYTXT              = PV_DAYTXT
      DAYFREE             = PV_DAYFREE
    EXCEPTIONS
      NO_LANGU            = 1
      NO_DATE             = 2
      NO_DAYTXT_FOR_LANGU = 3
      INVALID_DATE        = 4
      OTHERS              = 5.
*  CASE SY-SUBRC.
*    WHEN 0.
*    WHEN 1.
*      MESSAGE S000 WITH TEXT-E01 DISPLAY LIKE 'E'.
*    WHEN 2.
*      MESSAGE S000 WITH TEXT-E02 DISPLAY LIKE 'E'.
*    WHEN 3.
*      MESSAGE S000 WITH TEXT-E03 DISPLAY LIKE 'E'.
*    WHEN 4.
*      MESSAGE S000 WITH TEXT-E04 DISPLAY LIKE 'E'.
*    WHEN 5.
*      MESSAGE S000 WITH TEXT-E05 DISPLAY LIKE 'E'.
*  ENDCASE.

ENDFORM. " RH_GET_DATE_DAYNAME
*&---------------------------------------------------------------------*
*&      Form  DATE_COMPUTE_DAY
*&---------------------------------------------------------------------*
*  날짜 => 해당일의 요일을 숫자로 RETURN해주는 함수
*          (월:1, 화:2, 수:3, 목:4, 금:5. 토:6, 일:7)
*----------------------------------------------------------------------*
FORM DATE_COMPUTE_DAY USING PV_DATE LIKE SCAL-DATE
                      CHANGING PV_DAY LIKE SCAL-INDICATOR.

  CALL FUNCTION 'DATE_COMPUTE_DAY'
    EXPORTING
      DATE = PV_DATE
    IMPORTING
      DAY  = PV_DAY.

ENDFORM. " RH_GET_DATE_DAYNAME
*&---------------------------------------------------------------------*
*&      Form  DATE_GET_WEEK
*&---------------------------------------------------------------------*
*  날짜 => 해당일자가 해당년도의 몇번째 주차인지 RETURN
*----------------------------------------------------------------------*
FORM DATE_GET_WEEK USING PV_DATE LIKE SCAL-DATE
                CHANGING PV_WEEK LIKE SCAL-WEEK.

  CALL FUNCTION 'DATE_GET_WEEK'
    EXPORTING
      DATE         = PV_DATE
    IMPORTING
      WEEK         = PV_WEEK
    EXCEPTIONS
      DATE_INVALID = 1
      OTHERS       = 2.

*  CASE SY-SUBRC.
*    WHEN 0.
*    WHEN 1.
*      MESSAGE S000 WITH TEXT-E04 DISPLAY LIKE 'E'.
*    WHEN 2.
*      MESSAGE S000 WITH TEXT-E05 DISPLAY LIKE 'E'.
*  ENDCASE.


ENDFORM. " DATE_GET_WEEK
*&---------------------------------------------------------------------*
*&      Form  HOLIDAY_CHECK_AND_GET_INFO
*&---------------------------------------------------------------------*
*  날짜 => 해당일자가 공휴일인지 CHECK
*----------------------------------------------------------------------*
FORM HOLIDAY_CHECK_AND_GET_INFO TABLES PT_HOLIDAY_ATTR STRUCTURE THOL
                                 USING PV_DATE LIKE SCAL-DATE
                                       PV_HOLIDAY_CALENDAR_ID LIKE SCAL-HCALID
                                       PV_WITH_HOLIDAY_ATTR LIKE SCAL-INDICATOR
                              CHANGING PV_HOLIDAY_FOUND LIKE SCAL-INDICATOR.

  CALL FUNCTION 'HOLIDAY_CHECK_AND_GET_INFO'
    EXPORTING
      DATE                         = PV_DATE
      HOLIDAY_CALENDAR_ID          = PV_HOLIDAY_CALENDAR_ID
      WITH_HOLIDAY_ATTRIBUTES      = PV_WITH_HOLIDAY_ATTR
    IMPORTING
      HOLIDAY_FOUND                = PV_HOLIDAY_FOUND
    TABLES
      HOLIDAY_ATTRIBUTES           = PT_HOLIDAY_ATTR
    EXCEPTIONS
      CALENDAR_BUFFER_NOT_LOADABLE = 1
      DATE_AFTER_RANGE             = 2
      DATE_BEFORE_RANGE            = 3
      DATE_INVALID                 = 4
      HOLIDAY_CALENDAR_ID_MISSING  = 5
      HOLIDAY_CALENDAR_NOT_FOUND   = 6
      OTHERS                       = 7.


*  IF SY-SUBRC <> 0.
*    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

ENDFORM. " HOLIDAY_CHECK_AND_GET_INFO
*&---------------------------------------------------------------------*
*&      Form  WEEK_GET_FIRST_DAY
*&---------------------------------------------------------------------*
*  날짜 => 해당주차의 월요일을 return한다.
*----------------------------------------------------------------------*
FORM WEEK_GET_FIRST_DAY USING PV_WEEK LIKE SCAL-WEEK
                     CHANGING PV_DATE LIKE SCAL-DATE.

  CALL FUNCTION 'WEEK_GET_FIRST_DAY'
    EXPORTING
      WEEK         = PV_WEEK
    IMPORTING
      DATE         = PV_DATE
    EXCEPTIONS
      WEEK_INVALID = 1
      OTHERS       = 2.

*  IF SY-SUBRC <> 0.
*    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

ENDFORM. " WEEK_GET_FIRST_DAY
*&---------------------------------------------------------------------*
*&      Form  DAY_IN_WEEK
*&---------------------------------------------------------------------*
* 날짜 => 해당 주차의 몇번째 요일인지 가져오기.
*----------------------------------------------------------------------*
FORM DAY_IN_WEEK USING PV_DATE LIKE SCAL-DATE
              CHANGING PV_WOTNR TYPE P.

  CALL FUNCTION 'DAY_IN_WEEK'
    EXPORTING
      DATUM = PV_DATE
    IMPORTING
      WOTNR = PV_WOTNR.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  RP_LAST_DAY_OF_MONTHS
*&---------------------------------------------------------------------*
*  날짜 => 해당일자가 속한 월의 마지막일자를 찾아주는 함수.
*----------------------------------------------------------------------*
FORM RP_LAST_DAY_OF_MONTHS USING PV_DAY_IN LIKE SY-DATUM
                        CHANGING PV_LAST_DAY_OF_MONTH LIKE SY-DATUM.

  CALL FUNCTION 'RP_LAST_DAY_OF_MONTHS'
    EXPORTING
      DAY_IN            = PV_DAY_IN
    IMPORTING
      LAST_DAY_OF_MONTH = PV_LAST_DAY_OF_MONTH
    EXCEPTIONS
      DAY_IN_NO_DATE    = 1
      OTHERS            = 2.

*  IF SY-SUBRC <> 0.
*    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

ENDFORM. " RP_LAST_DAY_OF_MONTHS
*&---------------------------------------------------------------------*
*&      Form  LAST_DAY_IN_PERIOD_GET
*&---------------------------------------------------------------------*
*  날짜 => 입력년도(I_GJAHR)를 구간정보(I_PERIV)로 나누어서
*          입력한 구간(I_POPER)의 마지막 일자를 return해 줍니다.
*----------------------------------------------------------------------*
FORM LAST_DAY_IN_PERIOD_GET USING PV_GJAHR LIKE T009B-BDATJ
                                  PV_PERIV   LIKE T009B-PERIV
                                  PV_POPER   LIKE T009B-POPER
                         CHANGING PV_DATE    LIKE SY-DATUM.

  CALL FUNCTION 'LAST_DAY_IN_PERIOD_GET'
    EXPORTING
      I_GJAHR        = PV_GJAHR
*     I_MONMIT       = 00
      I_PERIV        = PV_PERIV
      I_POPER        = PV_POPER
    IMPORTING
      E_DATE         = PV_DATE
    EXCEPTIONS
      INPUT_FALSE    = 1
      T009_NOTFOUND  = 2
      T009B_NOTFOUND = 3
      OTHERS         = 4.
*IF SY-SUBRC <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*ENDIF.

ENDFORM. " LAST_DAY_IN_PERIOD_GET
*&---------------------------------------------------------------------*
*&      Form  FIMA_DAYS_AND_MONTHS_AND_YEARS
*&---------------------------------------------------------------------*
*  날짜 => FROM DATE와 TO DATE를 넘겨주면 그 기간을 일, 월, 년으로 RETURN
*----------------------------------------------------------------------*
FORM FIMA_DAYS_AND_MONTHS_AND_YEARS USING PV_DTFROM TYPE VTBBEWE-DBERVON
                                          PV_DTTO     TYPE VTBBEWE-DBERBIS
                                          PV_SEPARATE TYPE XFELD
                                 CHANGING PV_DAYS    TYPE VTBBEWE-ATAGE
                                          PV_MONTHS  TYPE VTBBEWE-ATAGE
                                          PV_YEARS   TYPE VTBBEWE-ATAGE.

  CALL FUNCTION 'FIMA_DAYS_AND_MONTHS_AND_YEARS'
    EXPORTING
      I_DATE_FROM    = PV_DTFROM
*     I_KEY_DAY_FROM =
      I_DATE_TO      = PV_DTTO
*     I_KEY_DAY_TO   =
      I_FLG_SEPARATE = PV_SEPARATE
    IMPORTING
      E_DAYS         = PV_DAYS
      E_MONTHS       = PV_MONTHS
      E_YEARS        = PV_YEARS.

ENDFORM. " FIMA_DAYS_AND_MONTHS_AND_YEARS
*&---------------------------------------------------------------------*
*&      Form  END_OF_MONTH_DETERMINE
*&---------------------------------------------------------------------*
*  날짜 => 해당월의 마지막 일(일수)을 return
*----------------------------------------------------------------------*
FORM END_OF_MONTH_DETERMINE USING PV_DATE TYPE SY-DATUM
                         CHANGING PV_DAY   TYPE I.

  CALL FUNCTION 'END_OF_MONTH_DETERMINE'
    EXPORTING
      DATUM = PV_DATE
    IMPORTING
      TT    = PV_DAY.

ENDFORM. " END_OF_MONTH_DETERMINE
*&---------------------------------------------------------------------*
*&      Form  DATE_CHECK_PLAUSIBILITY
*&---------------------------------------------------------------------*
*  날짜 => 날짜가 유효한지 Check
*----------------------------------------------------------------------*
FORM DATE_CHECK_PLAUSIBILITY USING PV_DATE TYPE SY-DATUM.

  CALL FUNCTION 'DATE_CHECK_PLAUSIBILITY'
    EXPORTING
      DATE                      = PV_DATE
    EXCEPTIONS
      PLAUSIBILITY_CHECK_FAILED = 1
      OTHERS                    = 2.

*  IF SY-SUBRC <> 0.
*    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

ENDFORM. " DATE_CHECK_PLAUSIBILITY
*&---------------------------------------------------------------------*
*&      Form  RH_PM_CONVERT_DATE_TO_MONTH
*&---------------------------------------------------------------------*
*  날짜 => 일자 사이의 개월 수 계산
*----------------------------------------------------------------------*
FORM RH_PM_CONVERT_DATE_TO_MONTH USING PV_BEGDA TYPE P1000-BEGDA
                                       PV_ENDDA   TYPE P1000-ENDDA
                              CHANGING PV_MONTHS  TYPE I.
  DATA : L_DAYS TYPE INT2,
         L_MON  TYPE I,
         L_RMD  TYPE I.

*  CALL FUNCTION 'RH_PM_CONVERT_DATE_TO_MONTH'
*    EXPORTING
*      BEGDA         = PV_BEGDA
*      ENDDA         = PV_ENDDA
*    IMPORTING
*      MONTHS        = PV_MONTHS
*    EXCEPTIONS
*      INVALID_BEGDA = 1
*      OTHERS        = 2.
*--  월수 계산 아래로 수정 (20210330)
*      -> 1~30 days : 1개월, 31~60 : 2개월, 61~90 : 3개월 ......
  CALL FUNCTION 'PCLO_DAY_DIFFERENCE_ACT'
    EXPORTING
      PF_1DAY   = PV_BEGDA
      PF_2DAY   = PV_ENDDA
    IMPORTING
      PFX_IDAYS = L_DAYS.

  IF L_DAYS = 0.
    PV_MONTHS = 1.
  ELSE.
    L_RMD = L_DAYS MOD 30.  " 일수 30으로 나눈 나머지
    L_MON = L_DAYS DIV 30.  " 일수 30으로 나눈 몫

    IF L_RMD = 0.
      PV_MONTHS = L_MON.
    ELSE.
      PV_MONTHS = L_MON + 1.
    ENDIF.
  ENDIF.

ENDFORM. " RH_PM_CONVERT_DATE_TO_MONTH
*&---------------------------------------------------------------------*
*&      Form  GET_WEEK_INFO_BASED_ON_DATE
*&---------------------------------------------------------------------*
*  날짜 => 일자를 입력하면 주차와 해당주차의 월요일과 일요일을 반환하는 함수
*----------------------------------------------------------------------*
FORM GET_WEEK_INFO_BASED_ON_DATE USING PV_DATE TYPE SY-DATUM
                              CHANGING PV_WEEK   TYPE SCAL-WEEK
                                       PV_MONDAY TYPE SY-DATUM
                                       PV_SUNDAY TYPE SY-DATUM.

  CALL FUNCTION 'GET_WEEK_INFO_BASED_ON_DATE'
    EXPORTING
      DATE   = PV_DATE
    IMPORTING
      WEEK   = PV_WEEK
      MONDAY = PV_MONDAY
      SUNDAY = PV_SUNDAY.


ENDFORM. " GET_WEEK_INFO_BASED_ON_DATE
*&---------------------------------------------------------------------*
*&      Form  SD_CALC_DURATION_FROM_DATETIME
*&---------------------------------------------------------------------*
*  일자와 시간사이의 시간을 구하는 함수
*----------------------------------------------------------------------*
FORM SD_CALC_DURATION_FROM_DATETIME USING PV_DATE1 TYPE D
                                          PV_TIME1   TYPE T
                                          PV_DATE2   TYPE D
                                          PV_TIME2   TYPE T
                                 CHANGING PV_DIFF   TYPE TVRO-FAHZTD
                                          PV_EARLY  TYPE RV56A-SELKZ.

  CALL FUNCTION 'SD_CALC_DURATION_FROM_DATETIME'
    EXPORTING
      I_DATE1          = PV_DATE1
      I_TIME1          = PV_TIME1
      I_DATE2          = PV_DATE2
      I_TIME2          = PV_TIME2
    IMPORTING
      E_TDIFF          = PV_DIFF
      E_DATE2_EARLY    = PV_EARLY
    EXCEPTIONS
      INVALID_DATETIME = 1
      OTHERS           = 2.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " GET_WEEK_INFO_BASED_ON_DATE
*&---------------------------------------------------------------------*
*&      Form  NUMBER_GET_NEXT
*&---------------------------------------------------------------------*
*  NUMBER GET NEXT
*----------------------------------------------------------------------*
FORM NUMBER_GET_NEXT USING PV_NRRANGENR TYPE INRI-NRRANGENR
                            PV_OBJECT     TYPE INRI-OBJECT
                            PV_SUBOBJECT
                   CHANGING PV_NUMBER.

  CALL FUNCTION 'NUMBER_GET_NEXT'
    EXPORTING
      NR_RANGE_NR             = PV_NRRANGENR
      OBJECT                  = PV_OBJECT
*     QUANTITY                = '1'
      SUBOBJECT               = PV_SUBOBJECT
*     TOYEAR                  = '0000'
*     IGNORE_BUFFER           = ' '
    IMPORTING
      NUMBER                  = PV_NUMBER
*     QUANTITY                =
*     RETURNCODE              =
    EXCEPTIONS
      INTERVAL_NOT_FOUND      = 1
      NUMBER_RANGE_NOT_INTERN = 2
      OBJECT_NOT_FOUND        = 3
      QUANTITY_IS_0           = 4
      QUANTITY_IS_NOT_1       = 5
      INTERVAL_OVERFLOW       = 6
      BUFFER_OVERFLOW         = 7
      OTHERS                  = 8.
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.



ENDFORM. " NUMBER_GET_NEXT
*&---------------------------------------------------------------------*
*&      Form  GUID_CREATE
*&---------------------------------------------------------------------*
*  GUID 생성함수
*----------------------------------------------------------------------*
FORM GUID_CREATE CHANGING PV_GUID16 TYPE GUID_16
                       PV_GUID22  TYPE GUID_22
                       PV_GUID32  TYPE GUID_32.

  CALL FUNCTION 'GUID_CREATE'
    IMPORTING
      EV_GUID_16 = PV_GUID16
      EV_GUID_22 = PV_GUID22
      EV_GUID_32 = PV_GUID32.


ENDFORM. " GUID_CREATE
*&---------------------------------------------------------------------*
*&      Form  FIEB_PASSWORD_ENCRYPT
*&---------------------------------------------------------------------*
*  암호화 함수
*----------------------------------------------------------------------*
FORM FIEB_PASSWORD_ENCRYPT USING PV_DE_PASS TYPE FIEB_DECRYPTED_PASSWD
                        CHANGING PV_EN_PASS  TYPE FIEB_ENCRYPTED_PASSWD.

  CALL FUNCTION 'FIEB_PASSWORD_ENCRYPT'
    EXPORTING
      IM_DECRYPTED_PASSWORD = PV_DE_PASS
    IMPORTING
      EX_ENCRYPTED_PASSWORD = PV_EN_PASS.

ENDFORM. " FIEB_PASSWORD_ENCRYPT
*&---------------------------------------------------------------------*
*&      Form  FIEB_PASSWORD_DECRYPT
*&---------------------------------------------------------------------*
*  복호화 함수
*----------------------------------------------------------------------*
FORM FIEB_PASSWORD_DECRYPT USING PV_EN_PASS TYPE FIEB_ENCRYPTED_PASSWD
                        CHANGING PV_DE_PASS  TYPE FIEB_DECRYPTED_PASSWD.

  CALL FUNCTION 'FIEB_PASSWORD_DECRYPT'
    EXPORTING
      IM_ENCRYPTED_PASSWORD = PV_EN_PASS
    IMPORTING
      EX_DECRYPTED_PASSWORD = PV_DE_PASS.


ENDFORM. " FIEB_PASSWORD_DECRYPT
*&---------------------------------------------------------------------*
*&      Form  CLOI_PUT_SIGN_IN_FRONT
*&---------------------------------------------------------------------*
*  - 부호를 앞으로 보내는 함수
*----------------------------------------------------------------------*
FORM CLOI_PUT_SIGN_IN_FRONT USING PV_IM_VALUE TYPE C
                        CHANGING PV_EX_VALUE TYPE C.

  DATA: LV_VALUE TYPE C LENGTH 25.

  LV_VALUE = PV_IM_VALUE.

  CALL FUNCTION 'CLOI_PUT_SIGN_IN_FRONT'
    CHANGING
      VALUE = LV_VALUE.

  PV_EX_VALUE = LV_VALUE.

ENDFORM. " CLOI_PUT_SIGN_IN_FRONT
*&---------------------------------------------------------------------*
*&      Form  NUMERIC_CHECK
*&---------------------------------------------------------------------*
*  NUMERIC을 CHECK하는 함수
*----------------------------------------------------------------------*
FORM NUMERIC_CHECK USING PV_STRING_IN
                CHANGING PV_STRING_OUT
                         PV_HTYPE.

  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      STRING_IN  = PV_STRING_IN
    IMPORTING
      STRING_OUT = PV_STRING_OUT
      HTYPE      = PV_HTYPE.


ENDFORM. " NUMERIC_CHECK
*&---------------------------------------------------------------------*
*&      Form  F4_DATE
*&---------------------------------------------------------------------*
*  F4 일자 선택 달력 POPUP
*----------------------------------------------------------------------*
FORM F4_DATE USING PV_DATE_FOR_FIRST_MONTH TYPE WORKFLDS-GKDAY
                   PV_DISPLAY              TYPE WORKFLDS-DISPL
                   PV_DATE_POSITION        TYPE CHAR1
                CHANGING PV_SELECT_DATE
                         PV_SELECT_WEEK
                         PV_SELECT_WEEK_BEGIN
                         PV_SELECT_WEEK_END.

  CALL FUNCTION 'F4_DATE'
    EXPORTING
      DATE_FOR_FIRST_MONTH         = PV_DATE_FOR_FIRST_MONTH
      DISPLAY                      = PV_DISPLAY
*     FACTORY_CALENDAR_ID          = ' '
*     GREGORIAN_CALENDAR_FLAG      = ' '
*     HOLIDAY_CALENDAR_ID          = ' '
*     PROGNAME_FOR_FIRST_MONTH     = ' '
      DATE_POSITION                = PV_DATE_POSITION
    IMPORTING
      SELECT_DATE                  = PV_SELECT_DATE
      SELECT_WEEK                  = PV_SELECT_WEEK
      SELECT_WEEK_BEGIN            = PV_SELECT_WEEK_BEGIN
      SELECT_WEEK_END              = PV_SELECT_WEEK_END
    EXCEPTIONS
      CALENDAR_BUFFER_NOT_LOADABLE = 1
      DATE_AFTER_RANGE             = 2
      DATE_BEFORE_RANGE            = 3
      DATE_INVALID                 = 4
      FACTORY_CALENDAR_NOT_FOUND   = 5
      HOLIDAY_CALENDAR_NOT_FOUND   = 6
      PARAMETER_CONFLICT           = 7
      OTHERS                       = 8.
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.


ENDFORM. " F4_DATE
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_SELECT_MONTH
*&---------------------------------------------------------------------*
*  F4 MONTH
*----------------------------------------------------------------------*
FORM POPUP_TO_SELECT_MONTH CHANGING PV_MONTH.

  DATA: LV_MONTH  TYPE SPMON,
        LV_RETURN TYPE SY-SUBRC.

  IF PV_MONTH IS INITIAL.
    LV_MONTH = SY-DATUM(06).
  ENDIF.


  CALL FUNCTION 'POPUP_TO_SELECT_MONTH'
    EXPORTING
      ACTUAL_MONTH               = LV_MONTH
*     FACTORY_CALENDAR           = ' '
*     HOLIDAY_CALENDAR           = ' '
*     LANGUAGE                   = SY-LANGU
*     START_COLUMN               = 8
*     START_ROW                  = 5
    IMPORTING
      SELECTED_MONTH             = LV_MONTH
      RETURN_CODE                = LV_RETURN
    EXCEPTIONS
      FACTORY_CALENDAR_NOT_FOUND = 1
      HOLIDAY_CALENDAR_NOT_FOUND = 2
      MONTH_NOT_FOUND            = 3
      OTHERS                     = 4.
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ELSE.
    PV_MONTH = LV_MONTH.
  ENDIF.


ENDFORM. " POPUP_TO_SELECT_MONTH
*&---------------------------------------------------------------------*
*&      Form  FIMA_NUMERICAL_VALUE_ROUND
*&---------------------------------------------------------------------*
*  반올림, 올림, 내림을 하는 함수
*----------------------------------------------------------------------*
FORM FIMA_NUMERICAL_VALUE_ROUND USING PV_RTYPE
                                      PV_RUNIT
                                      PV_VALUE
                             CHANGING PV_VALUE_RND.

  CALL FUNCTION 'FIMA_NUMERICAL_VALUE_ROUND'
    EXPORTING
      I_RTYPE     = PV_RTYPE
      I_RUNIT     = PV_RUNIT
      I_VALUE     = PV_VALUE
    IMPORTING
      E_VALUE_RND = PV_VALUE_RND.


ENDFORM. " FIMA_NUMERICAL_VALUE_ROUND
*&---------------------------------------------------------------------*
*&      Form  CONVERT_TO_FOREIGN_CURRENCY
*&---------------------------------------------------------------------*
*  외화 현재 통화금액의 전환
*----------------------------------------------------------------------*
FORM CONVERT_TO_FOREIGN_CURRENCY USING PV_DATE LIKE SYST-DATUM
                                       PV_F_CURR  TYPE WAERS
                                       PV_L_CURR  TYPE WAERS
                                       PV_L_AMT   TYPE WERTV8
                                       PV_TYPE_RATE LIKE TCURV-KURST
                              CHANGING PV_F_AMT   TYPE WERTV8.




  CALL FUNCTION 'CONVERT_TO_FOREIGN_CURRENCY'
    EXPORTING
*     CLIENT           = SY-MANDT
      DATE             = PV_DATE
      FOREIGN_CURRENCY = PV_F_CURR
      LOCAL_AMOUNT     = PV_L_AMT
      LOCAL_CURRENCY   = PV_L_CURR
*     RATE             = 0
      TYPE_OF_RATE     = PV_TYPE_RATE   "'M'
*     READ_TCURR       = 'X'
    IMPORTING
*     EXCHANGE_RATE    =
      FOREIGN_AMOUNT   = PV_F_AMT
*     FOREIGN_FACTOR   =
*     LOCAL_FACTOR     =
*     EXCHANGE_RATEX   =
*     DERIVED_RATE_TYPE       =
*     FIXED_RATE       =
    EXCEPTIONS
      NO_RATE_FOUND    = 1
      OVERFLOW         = 2
      NO_FACTORS_FOUND = 3
      NO_SPREAD_FOUND  = 4
      DERIVED_2_TIMES  = 5
      OTHERS           = 6.
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.


ENDFORM. " CONVERT_TO_FOREIGN_CURRENCY
*&---------------------------------------------------------------------*
*&      Form  CONVERT_TO_LOCAL_CURRENCY
*&---------------------------------------------------------------------*
*  현지 통화로 외화 금액의 전환
*----------------------------------------------------------------------*
FORM CONVERT_TO_LOCAL_CURRENCY USING PV_DATE LIKE SYST-DATUM
                                     PV_L_CURR  TYPE WAERS
                                     PV_F_CURR  TYPE WAERS
                                     PV_F_AMT   TYPE WERTV12
                              CHANGING PV_L_AMT   TYPE WERTV8.

  CALL FUNCTION 'CONVERT_TO_LOCAL_CURRENCY'
    EXPORTING
*     CLIENT           = SY-MANDT
      DATE             = PV_DATE
      FOREIGN_AMOUNT   = PV_F_AMT
      FOREIGN_CURRENCY = PV_F_CURR
      LOCAL_CURRENCY   = PV_L_CURR
*     RATE             = 0
*     TYPE_OF_RATE     = 'M'
*     READ_TCURR       = 'X'
    IMPORTING
*     EXCHANGE_RATE    =
*     FOREIGN_FACTOR   =
      LOCAL_AMOUNT     = PV_L_AMT
*     LOCAL_FACTOR     =
*     EXCHANGE_RATEX   =
*     FIXED_RATE       =
*     DERIVED_RATE_TYPE       =
    EXCEPTIONS
      NO_RATE_FOUND    = 1
      OVERFLOW         = 2
      NO_FACTORS_FOUND = 3
      NO_SPREAD_FOUND  = 4
      DERIVED_2_TIMES  = 5
      OTHERS           = 6.

  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.



ENDFORM. " CONVERT_TO_LOCAL_CURRENCY

*&---------------------------------------------------------------------*
*&      Form  CONVERT_TO_CURR_KO
*&---------------------------------------------------------------------*
*  금액을 한글로 전환
*----------------------------------------------------------------------*
FORM CONVERT_TO_CURR_KO USING PV_CURR TYPE WAERS
                              PV_AMT   TYPE WERTV8
                        CHANGING PV_CURR_KO   TYPE CHAR30.

  DATA: BEGIN OF LS_STACK,
          OFF   TYPE I,
          TOKEN TYPE C,
          STR   TYPE C LENGTH 10,
        END OF LS_STACK,
        LT_STACK LIKE TABLE OF LS_STACK.

  DATA: LV_AMT_C TYPE C LENGTH 30.
  DATA: LV_OFFSET TYPE I.
  DATA: LV_CNT1 TYPE I,
        LV_CNT2 TYPE I,
        LV_CNV1 TYPE C,
        LV_CNV2 TYPE C,
        LV_CNV3 TYPE C.

  CLEAR: LT_STACK, LT_STACK[].
  CLEAR: PV_CURR_KO, LV_OFFSET.

*__ 숫자를 문자로 변환 9999999 => ' 9,999,999'
  WRITE PV_AMT TO LV_AMT_C RIGHT-JUSTIFIED CURRENCY PV_CURR.
  CONDENSE LV_AMT_C.

*__ 숫자 tokening 마지막 BYTE는 -/+부호자리이므로 제외 20=>19
  LV_OFFSET = STRLEN( LV_AMT_C ).
  DO STRLEN( LV_AMT_C ) TIMES.
    SUBTRACT 1 FROM LV_OFFSET.

*__ 숫자만 tokening
    IF '0123456789' CS LV_AMT_C+LV_OFFSET(1).
      LS_STACK-OFF = LV_OFFSET. "옵셋저장
      LS_STACK-TOKEN = LV_AMT_C+LV_OFFSET(1)."1 byte 숫자 토크닝
      APPEND LS_STACK TO LT_STACK.
    ENDIF.
  ENDDO.

*__ empty 토큰 삭제
  DELETE LT_STACK WHERE TOKEN EQ ''.

*__ 숫자 문자로 컨버젼
  CLEAR: LV_CNT1, LV_CNT2.

  LOOP AT LT_STACK INTO LS_STACK.
    CLEAR: LV_CNV1, LV_CNV2 ,LV_CNV3.

*__ 만 단위
    LV_CNT1 = LV_CNT1 + 1.

* IF LV_CNT1 EQ 1.
* LV_CNV1 = '원'.
    IF LV_CNT1 EQ 5.
      LV_CNV1 = TEXT-A01. "'만'.
    ELSEIF LV_CNT1 EQ 9.
      LV_CNV1 = TEXT-A02. "'억'.
    ELSEIF LV_CNT1 EQ 13.
      LV_CNV1 = TEXT-A03. "'조'.
    ELSEIF LV_CNT1 EQ 16.
      LV_CNV1 = TEXT-A04. "'경'.
    ELSE.
    ENDIF.

*__ 단 단위
    LV_CNT2 = LV_CNT2 + 1.
    IF LV_CNT2 > 4.
      LV_CNT2 = 1.
    ENDIF.

    IF LS_STACK-TOKEN NE '0'. "0이면 단 단위 SKIP
      IF LV_CNT2 EQ 2.
        LV_CNV2 = TEXT-A05. "'십'.
      ELSEIF LV_CNT2 EQ 3.
        LV_CNV2 = TEXT-A06. "'백'.
      ELSEIF LV_CNT2 EQ 4.
        LV_CNV2 = TEXT-A07. "'천'.
      ENDIF.
    ENDIF.

*__ 숫자.
    CASE LS_STACK-TOKEN.
      WHEN '0'.
      WHEN '1'.
        LV_CNV3 = TEXT-A08. "'일'.
      WHEN '2'.
        LV_CNV3 = TEXT-A09. "'이'.
      WHEN '3'.
        LV_CNV3 = TEXT-A10. "'삼'.
      WHEN '4'.
        LV_CNV3 = TEXT-A11. "'사'.
      WHEN '5'.
        LV_CNV3 = TEXT-A12. "'오'.
      WHEN '6'.
        LV_CNV3 = TEXT-A13. "'육'.
      WHEN '7'.
        LV_CNV3 = TEXT-A14. "'칠'.
      WHEN '8'.
        LV_CNV3 = TEXT-A15. "'팔'.
      WHEN '9'.
        LV_CNV3 = TEXT-A16. "'구'.
    ENDCASE.

    CONCATENATE LV_CNV3 LV_CNV2 LV_CNV1 INTO LS_STACK-STR.
    MODIFY LT_STACK FROM LS_STACK.
  ENDLOOP.

* Concatenate token to string
  SORT LT_STACK BY OFF DESCENDING.
  LOOP AT LT_STACK INTO LS_STACK.
    CONCATENATE LS_STACK-STR PV_CURR_KO INTO PV_CURR_KO.
  ENDLOOP.

ENDFORM. " CONVERT_TO_CURR_KO
*&---------------------------------------------------------------------*
*&      Form  CURR_IDOC_TO_SAP
*&---------------------------------------------------------------------*
*       CURRENCY AMOUNT IDOC TO SAP
*----------------------------------------------------------------------*
FORM CURR_IDOC_TO_SAP USING PV_CUKY
                            PV_CURR.

  CALL FUNCTION 'CURRENCY_AMOUNT_IDOC_TO_SAP'
    EXPORTING
      CURRENCY    = PV_CUKY
      IDOC_AMOUNT = PV_CURR
    IMPORTING
      SAP_AMOUNT  = PV_CURR.

ENDFORM. "CURR_IDOC_TO_SAP
*&---------------------------------------------------------------------*
*&      Form  CURR_SAP_TO_IDOC
*&---------------------------------------------------------------------*
*       CURRENCY AMOUNT SAP TO IDOC
*----------------------------------------------------------------------*
FORM CURR_SAP_TO_IDOC USING PV_CUKY
                            PV_CURR.

  CALL FUNCTION 'CURRENCY_AMOUNT_SAP_TO_IDOC'
    EXPORTING
      CURRENCY    = PV_CUKY
      SAP_AMOUNT  = PV_CURR
    IMPORTING
      IDOC_AMOUNT = PV_CURR.

ENDFORM. "CURR_SAP_TO_IDOC
*&---------------------------------------------------------------------*
*&      Form  CALCULATE_TAX_FROM_NET_AMOUNT
*&---------------------------------------------------------------------*
*       세금코드로 세금 계산 함수
*----------------------------------------------------------------------*
FORM CALCULATE_TAX_FROM_NET_AMOUNT USING PV_BUKRS
                                         PV_MWSKZ
                                         PV_WAERS
                                         PV_WRBTR
                                         PV_WMWST.

  DATA: LS_MWDAT LIKE RTAX1U15,
        LT_MWDAT LIKE TABLE OF LS_MWDAT,

        LV_WRBTR LIKE BSEG-WRBTR.

  LV_WRBTR = PV_WRBTR.

  CALL FUNCTION 'CALCULATE_TAX_FROM_NET_AMOUNT'
    EXPORTING
      I_BUKRS           = PV_BUKRS
      I_MWSKZ           = PV_MWSKZ
      I_WAERS           = PV_WAERS
      I_WRBTR           = LV_WRBTR
    TABLES
      T_MWDAT           = LT_MWDAT
    EXCEPTIONS
      BUKRS_NOT_FOUND   = 1
      COUNTRY_NOT_FOUND = 2
      MWSKZ_NOT_DEFINED = 3
      MWSKZ_NOT_VALID   = 4
      KTOSL_NOT_FOUND   = 5
      KALSM_NOT_FOUND   = 6
      PARAMETER_ERROR   = 7
      KNUMH_NOT_FOUND   = 8
      KSCHL_NOT_FOUND   = 9
      UNKNOWN_ERROR     = 10
      ACCOUNT_NOT_FOUND = 11
      TXJCD_NOT_VALID   = 12
      OTHERS            = 13.

  IF SY-SUBRC <> 0.
  ELSE.
    READ TABLE LT_MWDAT INTO LS_MWDAT INDEX LINES( LT_MWDAT ).
    IF SY-SUBRC EQ 0.
      PV_WMWST = LS_MWDAT-WMWST. "세액.
    ENDIF.
  ENDIF.

ENDFORM. "CALCULATE_TAX_FROM_NET_AMOUNT
*&---------------------------------------------------------------------*
*&      Form  POPUP_TO_CONFIRM
*&---------------------------------------------------------------------*
*       POPUP TO CONFIRM
*----------------------------------------------------------------------*
FORM POPUP_TO_CONFIRM USING PV_PT
                            PV_QT
                   CHANGING PV_ANSWER.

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
      ANSWER         = PV_ANSWER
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
*&      Form  POPUP_TO_CONFIRM_EXIT
*&---------------------------------------------------------------------*
*       POPUP TO CONFIRM
*----------------------------------------------------------------------*
FORM POPUP_TO_CONFIRM_EXIT CHANGING PV_ANSWER.

  "-- call popup
  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      TITLEBAR       = TEXT-PT1
*     DIAGNOSE_OBJECT             = ' '
      TEXT_QUESTION  = TEXT-QT1
*     TEXT_BUTTON_1  = 'Ja'(001)
*     ICON_BUTTON_1  = ' '
*     TEXT_BUTTON_2  = 'Nein'(002)
*     ICON_BUTTON_2  = ' '
*     DEFAULT_BUTTON = '1'
*     DISPLAY_CANCEL_BUTTON       = 'X'
*     USERDEFINED_F1_HELP         = ' '
*     START_COLUMN   = 25
*     START_ROW      = 6
      POPUP_TYPE     = 'ICON_MESSAGE_CRITICAL'
*     IV_QUICKINFO_BUTTON_1       = ' '
*     IV_QUICKINFO_BUTTON_2       = ' '
    IMPORTING
      ANSWER         = PV_ANSWER
*   TABLES
*     PARAMETER      =
    EXCEPTIONS
      TEXT_NOT_FOUND = 1
      OTHERS         = 2.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " POPUP_TO_CONFIRM_EXIT
*&---------------------------------------------------------------------*
*&      Form  GET_FIELDCATLOG_DATA
*&---------------------------------------------------------------------*
*       GET FIELD CATALOG
*----------------------------------------------------------------------*
FORM GET_FIELDCATLOG_DATA TABLES PT_TABLE STRUCTURE LVC_S_FCAT
                          USING PV_TABNAME.

  DATA: LT_FIELDCAT TYPE KKBLO_T_FIELDCAT,
        LV_TABNAME  TYPE DD02L-TABNAME.

  CLEAR: PT_TABLE[].

  LV_TABNAME = PV_TABNAME.

  CALL FUNCTION 'K_KKB_FIELDCAT_MERGE'
    EXPORTING
      I_CALLBACK_PROGRAM     = SY-REPID
*     I_TABNAME              = 'ZCAT0020' "프로그램내 ITAB
      I_STRUCNAME            = LV_TABNAME "ABAP DIC. 정의된 STRUCTURE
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
*&      Form  DDIF_FIELDINFO_GET
*&---------------------------------------------------------------------*
*       GET DDIF_FIELDINFO_GET CATALOG
*----------------------------------------------------------------------*
FORM DDIF_FIELDINFO_GET TABLES PT_DFIES STRUCTURE DFIES
                         USING PV_TABNAME TYPE DDOBJNAME
                               PV_FIELDNAME TYPE DFIES-FIELDNAME.

  CLEAR PT_DFIES.
  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      TABNAME        = PV_TABNAME
      FIELDNAME      = PV_FIELDNAME
*     LANGU          = SY-LANGU
*     LFIELDNAME     = ' '
*     ALL_TYPES      = ' '
*     GROUP_NAMES    = ' '
*     UCLEN          =
*     DO_NOT_WRITE   = ' '
* IMPORTING
*     X030L_WA       =
*     DDOBJTYPE      =
*     DFIES_WA       =
*     LINES_DESCR    =
    TABLES
      DFIES_TAB      = PT_DFIES
*     FIXED_VALUES   =
    EXCEPTIONS
      NOT_FOUND      = 1
      INTERNAL_ERROR = 2
      OTHERS         = 3.
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.


ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  F4_PA_FILE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM F4_FILE CHANGING PV_FILE.

* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables

  DATA: LT_FILE_TABLE TYPE FILETABLE,
        LS_FIEL_TABLE TYPE FILE_TABLE.

  DATA: LV_SUBRC  TYPE I,
        LV_ACTION TYPE I.

  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = 'File Path'
      DEFAULT_FILENAME        = ''
      FILE_FILTER             =
                                CL_GUI_FRONTEND_SERVICES=>FILETYPE_EXCEL && CL_GUI_FRONTEND_SERVICES=>FILETYPE_ALL
      INITIAL_DIRECTORY       = 'C:\'
      MULTISELECTION          = ' '
    CHANGING
      FILE_TABLE              = LT_FILE_TABLE
      RC                      = LV_SUBRC
      USER_ACTION             = LV_ACTION
    EXCEPTIONS
      FILE_OPEN_DIALOG_FAILED = 1
      CNTL_ERROR              = 2
      ERROR_NO_GUI            = 3.

  CALL METHOD CL_GUI_CFW=>FLUSH.

  CASE LV_ACTION.

    WHEN  CL_GUI_FRONTEND_SERVICES=>ACTION_OK.

      READ TABLE LT_FILE_TABLE INDEX 1 INTO LS_FIEL_TABLE.
      PV_FILE = LS_FIEL_TABLE.

    WHEN CL_GUI_FRONTEND_SERVICES=>ACTION_CANCEL.

  ENDCASE.

*  CALL FUNCTION 'F4_FILENAME'
*    EXPORTING
*      PROGRAM_NAME  = SYST-CPROG
*      DYNPRO_NUMBER = SYST-DYNNR
*      FIELD_NAME    = 'PV_FILE'
*    IMPORTING
*      FILE_NAME     = PV_FILE.


ENDFORM. " F4_FILE
*&---------------------------------------------------------------------*
*&      Form  CONV_EXIT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM CONV_EXIT USING PV_ROUTIN TYPE CONVEXIT
                     PV_I_O    TYPE CHAR1 "I:INPUT, O:OUTPUT
                     PV_INPUT
                     PV_OUTPUT.

  DATA: LV_FUCTION TYPE FUNCNAME.

  CASE PV_I_O.
    WHEN 'I'.
      LV_FUCTION = 'CONVERSION_EXIT_' && PV_ROUTIN && '_INPUT'.
    WHEN 'O'.
      LV_FUCTION = 'CONVERSION_EXIT_' && PV_ROUTIN && '_OUTPUT'.
  ENDCASE.


  CALL FUNCTION LV_FUCTION
    EXPORTING
      INPUT  = PV_INPUT
    IMPORTING
      OUTPUT = PV_OUTPUT.

ENDFORM. " CONV_EXIT
*&---------------------------------------------------------------------*
*&      Form  CURRENCY_EXTERN_9
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM CURRENCY_EXTERN_9 USING PV_CURRENCY
                             PV_NETWR
                             PV_COND_VALUE.

  DATA: LV_CURRENCY   LIKE TCURC-WAERS,
        LV_NETWR      TYPE NETWR,
        LV_COND_VALUE TYPE BAPIKBETR1.

  LV_CURRENCY = PV_CURRENCY.
  LV_NETWR    = PV_NETWR.

  CALL FUNCTION 'BAPI_CURRENCY_CONV_TO_EXTERN_9'
    EXPORTING
      CURRENCY        = LV_CURRENCY
      AMOUNT_INTERNAL = LV_NETWR
    IMPORTING
      AMOUNT_EXTERNAL = LV_COND_VALUE.

  PV_COND_VALUE = LV_COND_VALUE.

ENDFORM. " CURRENCY_EXTERN_9
*&---------------------------------------------------------------------*
*&      Form  CURRENCY_INTERN_9
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM CURRENCY_INTERN_9 USING PV_CURRENCY
                             PV_NETWR
                             PV_COND_VALUE.

  DATA: LV_CURRENCY   LIKE TCURC-WAERS,
        LV_NETWR      TYPE NETWR,
        LV_COND_VALUE TYPE BAPIKBETR1.

  LV_CURRENCY = PV_CURRENCY.
  LV_COND_VALUE = PV_COND_VALUE.

  CALL FUNCTION 'BAPI_CURRENCY_CONV_TO_INTERN_9'
    EXPORTING
      CURRENCY             = LV_CURRENCY
      AMOUNT_EXTERNAL      = LV_COND_VALUE
      MAX_NUMBER_OF_DIGITS = 15
    IMPORTING
      AMOUNT_INTERNAL      = LV_NETWR.

  PV_NETWR = LV_NETWR.

ENDFORM. " CURRENCY_INTERN_9
*&---------------------------------------------------------------------*
*&      Form  GET_GRID_CURSOR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM GET_GRID_CURSOR USING PR_SENDER TYPE REF TO CL_GUI_ALV_GRID
                   CHANGING PV_ROW
                            PV_COL.

  DATA: LV_ROW    TYPE I,
        LV_VALUE  TYPE C,
        LV_COL    TYPE I,
        LS_ROW_ID TYPE LVC_S_ROW,
        LS_COL_ID TYPE LVC_S_COL,
        LS_ROW_NO TYPE LVC_S_ROID.

  CLEAR: PV_ROW, PV_COL.

  CALL METHOD PR_SENDER->GET_CURRENT_CELL
    IMPORTING
      E_ROW     = LV_ROW
      E_VALUE   = LV_VALUE
      E_COL     = LV_COL
      ES_ROW_ID = LS_ROW_ID
      ES_COL_ID = LS_COL_ID
      ES_ROW_NO = LS_ROW_NO.

  " ROW RETURN
  PV_ROW = LV_ROW.

  " COL RETURN
  PV_COL = LV_COL.


ENDFORM. "GET_GRID_CURSOR
*&---------------------------------------------------------------------*
*&      Form  SET_GRID_CURSOR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SET_GRID_CURSOR USING PR_SENDER TYPE REF TO CL_GUI_ALV_GRID
                           PV_ROW
                           PV_COL.

  DATA: LS_ROW_ID    TYPE LVC_S_ROW,
        LS_COLUMN_ID TYPE LVC_S_COL,
        LS_ROW_NO    TYPE LVC_S_ROID.

  IF PV_ROW IS NOT INITIAL AND PV_ROW > 0.
    LS_ROW_ID-INDEX = PV_ROW.
  ENDIF.

  IF PV_COL IS NOT INITIAL.
    LS_COLUMN_ID-FIELDNAME = PV_COL.
  ENDIF.

  CALL METHOD PR_SENDER->SET_CURRENT_CELL_VIA_ID
    EXPORTING
      IS_ROW_ID    = LS_ROW_ID
      IS_COLUMN_ID = LS_COLUMN_ID
      IS_ROW_NO    = LS_ROW_NO.

ENDFORM. " SET_GRID_CURSOR
*&---------------------------------------------------------------------*
*& Form SAPGUI_PROGRESS_INDICATOR
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SAPGUI_PROGRESS_INDICATOR USING PV_PCNT
                                     PV_TEXT.

  "__진행.
  CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
    EXPORTING
      PERCENTAGE = PV_PCNT
      TEXT       = PV_TEXT.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SAVE_TEXT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM SAVE_TEXT TABLES PT_LINES STRUCTURE TLINE
                USING PS_THEAD LIKE THEAD.

  CALL FUNCTION 'SAVE_TEXT'
    EXPORTING
      CLIENT          = SY-MANDT
      HEADER          = PS_THEAD
      SAVEMODE_DIRECT = 'X'
    TABLES
      LINES           = PT_LINES
    EXCEPTIONS
      ID              = 1
      LANGUAGE        = 2
      NAME            = 3
      OBJECT          = 4
      OTHERS          = 5.

  IF SY-SUBRC <> 0.
*     Implement suitable error handling here
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form READ_TEXT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM READ_TEXT TABLES PT_LINES STRUCTURE TLINE
                USING PS_THEAD LIKE THEAD.



  CALL FUNCTION 'READ_TEXT'
    EXPORTING
*     CLIENT                  = SY-MANDT
      ID                      = PS_THEAD-TDID
      LANGUAGE                = SY-LANGU
      NAME                    = PS_THEAD-TDNAME
      OBJECT                  = PS_THEAD-TDOBJECT
    TABLES
      LINES                   = PT_LINES
    EXCEPTIONS
      ID                      = 1
      LANGUAGE                = 2
      NAME                    = 3
      NOT_FOUND               = 4
      OBJECT                  = 5
      REFERENCE_CHECK         = 6
      WRONG_ACCESS_TO_ARCHIVE = 7
      OTHERS                  = 8.

  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form READ_TEXT_STRING
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM READ_TEXT_STRING USING PS_THEAD LIKE THEAD
                            PV_TEXT TYPE STRING.

  DATA: LT_LINES LIKE TABLE OF TLINE.

  CALL FUNCTION 'READ_TEXT'
    EXPORTING
*     CLIENT                  = SY-MANDT
      ID                      = PS_THEAD-TDID
      LANGUAGE                = SY-LANGU
      NAME                    = PS_THEAD-TDNAME
      OBJECT                  = PS_THEAD-TDOBJECT
    TABLES
      LINES                   = LT_LINES
    EXCEPTIONS
      ID                      = 1
      LANGUAGE                = 2
      NAME                    = 3
      NOT_FOUND               = 4
      OBJECT                  = 5
      REFERENCE_CHECK         = 6
      WRONG_ACCESS_TO_ARCHIVE = 7
      OTHERS                  = 8.

  IF SY-SUBRC <> 0.
    CLEAR: PV_TEXT.
  ELSE.
    LOOP AT LT_LINES INTO DATA(LS_LINES).
      CONCATENATE PV_TEXT LS_LINES-TDLINE CL_ABAP_CHAR_UTILITIES=>CR_LF
                  INTO PV_TEXT.
    ENDLOOP.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form BAPI_TRANSACTION_COMMIT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM BAPI_TRANSACTION_COMMIT.

  CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
    EXPORTING
      WAIT = ABAP_TRUE.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form BAPI_TRANSACTION_ROLLBACK
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
FORM BAPI_TRANSACTION_ROLLBACK.

  CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  DYNPRO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DYNPRO TABLES PT_BDCDATA STRUCTURE BDCDATA
              USING PV_DYNBEGIN
                    PV_FNAM
                    PV_FVAL.

* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables

  DATA: LS_BDCDATA LIKE BDCDATA.

  IF PV_DYNBEGIN EQ ABAP_TRUE.
    LS_BDCDATA-DYNBEGIN = ABAP_TRUE.
    LS_BDCDATA-PROGRAM  = PV_FNAM.
    LS_BDCDATA-DYNPRO   = PV_FVAL.
    APPEND LS_BDCDATA TO PT_BDCDATA.
  ELSE.
    LS_BDCDATA-FNAM = PV_FNAM.
    LS_BDCDATA-FVAL = PV_FVAL.
    APPEND LS_BDCDATA TO PT_BDCDATA.
  ENDIF.

ENDFORM. " DYNPRO
*&---------------------------------------------------------------------*
*&      Form  CALL_TRANSACTION
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM CALL_TRANSACTION TABLES PT_BDCDATA STRUCTURE BDCDATA
                             PT_MESSAGE STRUCTURE BDCMSGCOLL
                       USING PS_CTU_PARAMS LIKE CTU_PARAMS
                             PV_TCODE.

  CALL TRANSACTION PV_TCODE USING PT_BDCDATA
                           OPTIONS FROM PS_CTU_PARAMS
        MESSAGES INTO PT_MESSAGE.

ENDFORM. " DYNPRO
*&---------------------------------------------------------------------*
*&      Form  MESSAGE_TEXT_BUILD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM MESSAGE_TEXT_BUILD USING PS_MESSAGE LIKE BDCMSGCOLL
                     CHANGING PV_MSG TYPE BAPI_MSG.

  CALL FUNCTION 'MESSAGE_TEXT_BUILD'
    EXPORTING
      MSGID               = PS_MESSAGE-MSGID
      MSGNR               = PS_MESSAGE-MSGNR
      MSGV1               = PS_MESSAGE-MSGV1
      MSGV2               = PS_MESSAGE-MSGV2
      MSGV3               = PS_MESSAGE-MSGV3
      MSGV4               = PS_MESSAGE-MSGV4
    IMPORTING
      MESSAGE_TEXT_OUTPUT = PV_MSG.

ENDFORM. " MESSAGE_TEXT_BUILD
*&---------------------------------------------------------------------*
*&      Form  DYNP_VALUES_UPDATE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DYNP_VALUES_UPDATE TABLES PT_DYNPFIELDS STRUCTURE DYNPREAD
                        USING PV_DYNAME LIKE D020S-PROG
                              PV_DYNUMB LIKE D020S-DNUM.

  CALL FUNCTION 'DYNP_VALUES_UPDATE'
    EXPORTING
      DYNAME               = PV_DYNAME
      DYNUMB               = PV_DYNUMB
    TABLES
      DYNPFIELDS           = PT_DYNPFIELDS
    EXCEPTIONS
      INVALID_ABAPWORKAREA = 1
      INVALID_DYNPROFIELD  = 2
      INVALID_DYNPRONAME   = 3
      INVALID_DYNPRONUMMER = 4
      INVALID_REQUEST      = 5
      NO_FIELDDESCRIPTION  = 6
      UNDEFIND_ERROR       = 7
      OTHERS               = 8.
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " DYNP_VALUES_UPDATE
*&---------------------------------------------------------------------*
*&      Form  DYNP_VALUES_READ
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DYNP_VALUES_READ TABLES PT_DYNPFIELDS STRUCTURE DYNPREAD
                        USING PV_DYNAME     LIKE D020S-PROG
                              PV_DYNUMB     LIKE D020S-DNUM
                              PV_UPPER      TYPE XFELD
                              PV_CONV_EXIT  TYPE XFELD
                              PV_INPUT_CONV TYPE XFELD.

  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      DYNAME                   = PV_DYNAME
      DYNUMB                   = PV_DYNUMB
      TRANSLATE_TO_UPPER       = PV_UPPER
      PERFORM_CONVERSION_EXITS = PV_CONV_EXIT
      PERFORM_INPUT_CONVERSION = PV_INPUT_CONV
    TABLES
      DYNPFIELDS               = PT_DYNPFIELDS
    EXCEPTIONS
      INVALID_ABAPWORKAREA     = 1
      INVALID_DYNPROFIELD      = 2
      INVALID_DYNPRONAME       = 3
      INVALID_DYNPRONUMMER     = 4
      INVALID_REQUEST          = 5
      NO_FIELDDESCRIPTION      = 6
      INVALID_PARAMETER        = 7
      UNDEFIND_ERROR           = 8
      DOUBLE_CONVERSION        = 9
      STEPL_NOT_FOUND          = 10
      OTHERS                   = 11.
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " DYNP_VALUES_READ
*&---------------------------------------------------------------------*
*&      Form  DYNP_GET_STEPL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DYNP_GET_STEPL USING PV_STEPL LIKE SY-STEPL.

  CALL FUNCTION 'DYNP_GET_STEPL'
    IMPORTING
      POVSTEPL        = PV_STEPL
    EXCEPTIONS
      STEPL_NOT_FOUND = 1
      OTHERS          = 2.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM. " DYNP_GET_STEPL

*&---------------------------------------------------------------------*
*& Form CALL_F4_HELP
*&---------------------------------------------------------------------*
*& 공통코드 F4 HELP
*&---------------------------------------------------------------------*
FORM CALL_F4_HELP USING PV_CLASS
                        PV_DYNPROFIELD.

  DATA: LV_CLASS       TYPE ZCECDCLASS,
        LV_DYNPROFIELD TYPE HELP_INFO-DYNPROFLD.

  LV_CLASS       = PV_CLASS.
  LV_DYNPROFIELD = PV_DYNPROFIELD.


  CALL FUNCTION 'ZCCA_F4_HELP'
    EXPORTING
      I_CLASS           = LV_CLASS
      I_DYNPROFIELD     = LV_DYNPROFIELD
    EXCEPTIONS
      INPUT_CLASS_ERROR = 1
      PARAMETER_ERROR   = 2
      NO_VALUES_FOUND   = 3
      OTHERS            = 4.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CALL_F4_HELP
*&---------------------------------------------------------------------*
*& 공통코드 F4 HELP
*&---------------------------------------------------------------------*
FORM CALL_F4_HELP_V1 TABLES PT_RETURN STRUCTURE ZCCAS0031
                      USING PV_CLASS
                            PV_DYNPPROG
                            PV_DYNPNR
                            PV_DYNPROFIELD.

  DATA: LV_CLASS       TYPE ZCECDCLASS,
        LV_DYNPPROG    TYPE SY-REPID,
        LV_DYNPNR      TYPE SY-DYNNR,
        LV_DYNPROFIELD TYPE HELP_INFO-DYNPROFLD.

  LV_CLASS       = PV_CLASS.
  LV_DYNPPROG    = PV_DYNPPROG.
  LV_DYNPNR      = PV_DYNPNR.
  LV_DYNPROFIELD = PV_DYNPROFIELD.


  CALL FUNCTION 'ZCCA_F4_HELP'
    EXPORTING
      I_CLASS           = LV_CLASS
      I_DYNPPROG        = LV_DYNPPROG
      I_DYNPNR          = LV_DYNPNR
      I_DYNPROFIELD     = LV_DYNPROFIELD
    TABLES
      ET_RETURN         = PT_RETURN
    EXCEPTIONS
      INPUT_CLASS_ERROR = 1
      PARAMETER_ERROR   = 2
      NO_VALUES_FOUND   = 3
      OTHERS            = 4.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CALL_F4_VALUES
*&---------------------------------------------------------------------*
*& 공통코드 F4 HELP VALUES
*&---------------------------------------------------------------------*
FORM CALL_F4_VALUES TABLES PT_VALUES STRUCTURE ZCCAS0030 "대분류만 넣었을경우
                     USING PV_CLASS
                           PV_CODE
                           PS_VALUE LIKE ZCCAS0030.  "결과 값이 1개일 경우

  CALL FUNCTION 'ZCCA_F4_VALUES'
    EXPORTING
      I_CLASS           = PV_CLASS
      I_CODE            = PV_CODE
    IMPORTING
      ES_VALUE          = PS_VALUE
    TABLES
      ET_VALUES         = PT_VALUES
    EXCEPTIONS
      INPUT_CLASS_ERROR = 1
      NO_VALUES_FOUND   = 2
      OTHERS            = 3.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4
            INTO DATA(LV_MSG).
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  GET_IF_KEY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM GET_IF_KEY USING PV_TABNAME
                      PV_IFKEY.

*  DATA: LV_TABLE TYPE TABNAME16,
*        LV_IFKEY TYPE ZEIFKEY.
*
*  LV_TABLE = PV_TABNAME.
*
*  call function 'ZCA_IF_GET_KEY'
*    EXPORTING
*      I_TABLE_HEAD = LV_TABLE
*    IMPORTING
*      E_IF_KEY     = LV_IFKEY.
*
*  PV_IFKEY = LV_IFKEY.

ENDFORM. " GET_IF_KEY
*&---------------------------------------------------------------------*
*&      Form  EXCELFORM_DOWNLOAD_V1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM EXCELFORM_DOWNLOAD_V1  USING PV_OBJID TYPE WWWDATATAB-OBJID.

* - Prefix 정의 - Form Parameter
*   1. PT_  : Internal Table or Ranges
*   2. PS_  : Structure
*   3. PV_  : Variables
*   4. PR_ : Reference Variables

  DATA: LT_MIME      LIKE TABLE OF W3MIME WITH HEADER LINE.
  DATA: LS_WWWDATA   TYPE WWWDATATAB.
  DATA: LV_FILENAME     TYPE STRING,
        LV_PATH         TYPE STRING,
        LV_FULLPATH     TYPE STRING,
        LV_FILESIZE(10),
        LV_SIZE         TYPE I.

  SELECT SINGLE * FROM  WWWDATA
    INTO CORRESPONDING FIELDS OF LS_WWWDATA
   WHERE OBJID EQ PV_OBJID.   "SMW0 Object 명

  CALL FUNCTION 'WWWDATA_IMPORT'
    EXPORTING
      KEY               = LS_WWWDATA
    TABLES
      MIME              = LT_MIME
    EXCEPTIONS
      WRONG_OBJECT_TYPE = 1
      IMPORT_ERROR      = 2
      OTHERS            = 3.

  CALL FUNCTION 'WWWPARAMS_READ'
    EXPORTING
      RELID = LS_WWWDATA-RELID
      OBJID = LS_WWWDATA-OBJID
      NAME  = 'filesize'
    IMPORTING
      VALUE = LV_FILESIZE.

  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_SAVE_DIALOG
    EXPORTING
      DEFAULT_EXTENSION = 'XLSX'  "저장할 때 XLSX 확장자로 저장
    CHANGING
      FILENAME          = LV_FILENAME
      PATH              = LV_PATH
      FULLPATH          = LV_FULLPATH.

  LV_SIZE = LV_FILESIZE.

  CALL FUNCTION 'GUI_DOWNLOAD'
    EXPORTING
      FILENAME     = LV_FULLPATH
      FILETYPE     = 'BIN'
      BIN_FILESIZE = LV_SIZE
    TABLES
      DATA_TAB     = LT_MIME.

ENDFORM.                    " EXCELFORM_DOWNLOAD_V1
*&---------------------------------------------------------------------*
*&      Form  SET_USER_PARA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SET_USER_PARA  USING PV_PARID
                          PV_PARVA.

  FIELD-SYMBOLS: <FS_TABLE> TYPE TABLE,
                 <FS_STRUC> TYPE ANY,
                 <FS_VALUE> TYPE ANY.

  DATA: LR_TABLE_DESCR TYPE REF TO CL_ABAP_TABLEDESCR,
        LR_ELEM_DESCR  TYPE REF TO CL_ABAP_ELEMDESCR,
        LT_PARA        TYPE USTYP_T_PARAMETERS.

  "__ RANGES TABLE
  TRY.
      LR_TABLE_DESCR ?= CL_ABAP_TABLEDESCR=>DESCRIBE_BY_DATA( PV_PARVA ).
    CATCH CX_SY_MOVE_CAST_ERROR .
  ENDTRY.

  "__ PARAMTERS
  TRY .
      LR_ELEM_DESCR ?= CL_ABAP_ELEMDESCR=>DESCRIBE_BY_DATA( PV_PARVA ).
    CATCH CX_SY_MOVE_CAST_ERROR.
  ENDTRY.


  "__ USER PARAMETERS.
  CALL FUNCTION 'SUSR_USER_PARAMETERS_GET'
    EXPORTING
      USER_NAME           = SY-UNAME
*     WITH_TEXT           =
    TABLES
      USER_PARAMETERS     = LT_PARA
    EXCEPTIONS
      USER_NAME_NOT_EXIST = 1
      OTHERS              = 2.
  IF SY-SUBRC <> 0.
    EXIT.
  ENDIF.


  "회사코드(BUK), 구매조직(EKO), 플랜트(WRK), 영업조직(VKO), 관리회계영역(CAC), 경영단위(ERB)
  CHECK PV_PARID EQ 'BUK' OR PV_PARID EQ 'EKO' OR PV_PARID EQ 'WRK'
     OR PV_PARID EQ 'VKO' OR PV_PARID EQ 'CAC' OR PV_PARID EQ 'ERB'.


  "__ PARAMETERS SETTING.
  READ TABLE LT_PARA INTO DATA(LS_PARA) WITH KEY PARID = PV_PARID.
  IF SY-SUBRC EQ 0.

    "__ RANGES TABLE
    IF LR_TABLE_DESCR IS BOUND.

      ASSIGN PV_PARVA TO <FS_TABLE>.
      CHECK <FS_TABLE> IS ASSIGNED.

      " 기존 line 값을 지우고 추가. 기존라인이 있는 경우 error발생.
      CLEAR: <FS_TABLE>[].

      IF <FS_TABLE>[] IS INITIAL.
        APPEND INITIAL LINE TO <FS_TABLE>.
      ENDIF.

      READ TABLE <FS_TABLE> ASSIGNING <FS_STRUC> INDEX 1.

      ASSIGN COMPONENT 'SIGN' OF STRUCTURE <FS_STRUC> TO <FS_VALUE>.
      CHECK <FS_VALUE> IS ASSIGNED.
      <FS_VALUE> = 'I'.

      ASSIGN COMPONENT 'OPTION' OF STRUCTURE <FS_STRUC> TO <FS_VALUE>.
      CHECK <FS_VALUE> IS ASSIGNED.
      <FS_VALUE> = 'EQ'.

      ASSIGN COMPONENT 'LOW' OF STRUCTURE <FS_STRUC> TO <FS_VALUE>.
      CHECK <FS_VALUE> IS ASSIGNED.

      <FS_VALUE> = LS_PARA-PARVA.

      "__ ELEMENTS
    ELSEIF LR_ELEM_DESCR IS BOUND.

      PV_PARVA = LS_PARA-PARVA.

    ENDIF.

  ENDIF.

ENDFORM.                    " EXCELFORM_DOWNLOAD_V1
*&---------------------------------------------------------------------*
*&      Form  CHECK_AUTHORITY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*FORM CHECK_AUTHORITY CHANGING PS_AUTH_COND TYPE ZCAS0070.
**
**  "__ OBLIGATORY
**  IF PS_AUTH_COND-I_MODULE IS INITIAL.
**    PS_AUTH_COND-E_TYPE = 'E'.
**    MESSAGE S032 WITH TEXT-F01 INTO PS_AUTH_COND-E_MSG.  "& 필드는 필수입니다.
**    EXIT.
**  ENDIF.
**
**  "__ USER ID
**  IF PS_AUTH_COND-I_BNAME IS INITIAL.
**    PS_AUTH_COND-I_BNAME = SY-UNAME.
**  ENDIF.
**
**  CALL FUNCTION 'ZCA_CHECK_AUTH'
**    EXPORTING
**      I_MODULE = PS_AUTH_COND-I_MODULE
**      I_BNAME  = PS_AUTH_COND-I_BNAME
**      I_BUKRS  = PS_AUTH_COND-I_BUKRS
**      I_EKORG  = PS_AUTH_COND-I_EKORG
**      I_WERKS  = PS_AUTH_COND-I_WERKS
**      I_VKORG  = PS_AUTH_COND-I_VKORG
**      I_VTWEG  = PS_AUTH_COND-I_VTWEG
**      I_SPART  = PS_AUTH_COND-I_SPART
**      I_KOKRS  = PS_AUTH_COND-I_KOKRS
**      I_ERKRS  = PS_AUTH_COND-I_ERKRS
**      I_VKBUR  = PS_AUTH_COND-I_VKBUR
**      I_VKGRP  = PS_AUTH_COND-I_VKGRP
**      I_VSTEL  = PS_AUTH_COND-I_VSTEL
**      I_LGORT  = PS_AUTH_COND-I_LGORT
**    IMPORTING
**      E_TYPE   = PS_AUTH_COND-E_TYPE
**      E_MSG    = PS_AUTH_COND-E_MSG
**    TABLES
**      IT_BUKRS = PS_AUTH_COND-IT_BUKRS
**      IT_EKORG = PS_AUTH_COND-IT_EKORG
**      IT_WERKS = PS_AUTH_COND-IT_WERKS
**      IT_VKORG = PS_AUTH_COND-IT_VKORG
**      IT_VTWEG = PS_AUTH_COND-IT_VTWEG
**      IT_SPART = PS_AUTH_COND-IT_SPART
**      IT_KOKRS = PS_AUTH_COND-IT_KOKRS
**      IT_ERKRS = PS_AUTH_COND-IT_ERKRS
**      IT_VKBUR = PS_AUTH_COND-IT_VKBUR
**      IT_VKGRP = PS_AUTH_COND-IT_VKGRP
**      IT_VSTEL = PS_AUTH_COND-IT_VSTEL
**      IT_LGORT = PS_AUTH_COND-IT_LGORT.
*
*ENDFORM. "
