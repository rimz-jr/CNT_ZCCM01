TYPE-POOL zca01 .
*&---------------------------------------------------------------------*
*& TYPES
*&---------------------------------------------------------------------*
* 도메인 값 내역
TYPES: BEGIN OF zca01_s_dd07t,
         domnm TYPE dd07t-domvalue_l,
         domtx TYPE dd07t-ddtext,
       END OF zca01_s_dd07t.
TYPES: zca01_t_dd07t TYPE TABLE OF zca01_s_dd07t.
* 동적 SELECT문 용
TYPES: BEGIN OF zca01_s_dyn_sel,
         line(72),
       END OF zca01_s_dyn_sel.
TYPES: zca01_t_dyn_sel TYPE TABLE OF zca01_s_dyn_sel.
* Excel OLE용 Sheet 정보
TYPES: BEGIN OF zca01_s_sheet_info,
         tabname   TYPE tabname,
         sheetname TYPE text40,
         row_cnt   TYPE int4,
         fld_cnt   TYPE int4,
       END OF zca01_s_sheet_info.
TYPES: zca01_t_sheet_info TYPE TABLE OF zca01_s_sheet_info.
*----------------------------------------------------------------------*
* CONSTANTS                                                        *
*----------------------------------------------------------------------*

CONSTANTS:
  zca01_error(1)   VALUE 'E',
  zca01_SUCCESS(1) VALUE 'S'.

* 통화키
CONSTANTS:
  zca01_waers_krw TYPE waers VALUE 'KRW'.
* 갱신지시자
CONSTANTS:
  zca01_indupd_i TYPE indupd VALUE 'I',  "생성
  zca01_indupd_u TYPE indupd VALUE 'U',  "변경
  zca01_indupd_d TYPE indupd VALUE 'D'.  "삭제
* 일자
CONSTANTS:
  zca01_init_datum TYPE sy-datum VALUE '00000000',
  zca01_init_uzeit TYPE sy-uzeit VALUE '000000',
  zca01_last_datum TYPE sy-datum VALUE '99991231',
  zca01_day_01(2)  TYPE n VALUE '01',
  zca01_day_05(2)  TYPE n VALUE '05',
  zca01_day_15(2)  TYPE n VALUE '15',
  zca01_day_25(2)  TYPE n VALUE '25',
  zca01_day_31(2)  TYPE n VALUE '31'.
* 0~9, A~Z
CONSTANTS:
  zca01_0 TYPE c VALUE '0',
  zca01_1 TYPE c VALUE '1',
  zca01_2 TYPE c VALUE '2',
  zca01_3 TYPE c VALUE '3',
  zca01_4 TYPE c VALUE '4',
  zca01_5 TYPE c VALUE '5',
  zca01_6 TYPE c VALUE '6',
  zca01_7 TYPE c VALUE '7',
  zca01_8 TYPE c VALUE '8',
  zca01_9 TYPE c VALUE '9',
  zca01_a TYPE c VALUE 'A',
  zca01_b TYPE c VALUE 'B',
  zca01_c TYPE c VALUE 'C',
  zca01_d TYPE c VALUE 'D',
  zca01_e TYPE c VALUE 'E',
  zca01_f TYPE c VALUE 'F',
  zca01_g TYPE c VALUE 'G',
  zca01_h TYPE c VALUE 'H',
  zca01_i TYPE c VALUE 'I',
  zca01_j TYPE c VALUE 'J',
  zca01_k TYPE c VALUE 'K',
  zca01_l TYPE c VALUE 'L',
  zca01_m TYPE c VALUE 'M',
  zca01_n TYPE c VALUE 'N',
  zca01_o TYPE c VALUE 'O',
  zca01_p TYPE c VALUE 'P',
  zca01_q TYPE c VALUE 'Q',
  zca01_r TYPE c VALUE 'R',
  zca01_s TYPE c VALUE 'S',
  zca01_t TYPE c VALUE 'T',
  zca01_u TYPE c VALUE 'U',
  zca01_v TYPE c VALUE 'V',
  zca01_w TYPE c VALUE 'W',
  zca01_x TYPE c VALUE 'X',
  zca01_y TYPE c VALUE 'Y',
  zca01_z TYPE c VALUE 'Z'.
* 특수문자
CONSTANTS:
  zca01_asterisk TYPE c VALUE '*',
  zca01_slash    TYPE c VALUE '/',
  zca01_plus     TYPE sign VALUE '+' ,
  zca01_minus    TYPE sign VALUE '-' ,
  zca01_dot      TYPE sign VALUE '.' ,
  zca01_comma    TYPE sign VALUE ',' ,
  zca01_ampersand  type c value '&'  .
* 조회, 생성, 복사 ,변경, 삭제
CONSTANTS:
  zca01_display TYPE sychar04 VALUE '조회',
  zca01_create  TYPE sychar04 VALUE '생성',
  zca01_copy    TYPE sychar04 VALUE '복사',
  zca01_change  TYPE sychar04 VALUE '변경',
  zca01_delete  TYPE sychar04 VALUE '삭제'.
* STOP
CONSTANTS:
  zca01_stop TYPE sychar04 VALUE 'STOP'.
* 산술 연산자
CONSTANTS:
  zca01_eq TYPE sychar02 VALUE 'EQ',
  zca01_ne TYPE sychar02 VALUE 'NE',
  zca01_bt TYPE sychar02 VALUE 'BT',
  zca01_gt TYPE sychar02 VALUE 'GT',
  zca01_ge TYPE sychar02 VALUE 'GE',
  zca01_lt TYPE sychar02 VALUE 'LT',
  zca01_le TYPE sychar02 VALUE 'LE',
* 관계연산자
  zca01_cp TYPE sychar02 VALUE 'CP'.
* ABAP 데이타유형
CONSTANTS:
  zca01_inttype_lar_c TYPE inttype VALUE 'C',  "문자열
  zca01_inttype_lar_n TYPE inttype VALUE 'N',  "숫자전용의 문자열
  zca01_inttype_lar_d TYPE inttype VALUE 'D',  "Date (Date: YYYYMMDD)
  zca01_inttype_lar_t TYPE inttype VALUE 'T',  "Time (Time: HHMMSS)
  zca01_inttype_lar_x TYPE inttype VALUE 'X',  "Byte Seq. (heXadecimal),
  zca01_inttype_lar_i TYPE inttype VALUE 'I',  "Integer number (4-byte i
  zca01_inttype_sma_b TYPE inttype VALUE 'b',  "2 바이트정수, LCHR 또는 LRAW 전의
  zca01_inttype_sma_s TYPE inttype VALUE 's',  "1-바이트 정수, 정수 <=254
  zca01_inttype_lar_p TYPE inttype VALUE 'P',  "Packed number
  zca01_inttype_lar_f TYPE inttype VALUE 'F',  "8 바이트 정확도의 부동소수자리
  zca01_inttype_sma_g TYPE inttype VALUE 'g',  "Character string with va
  zca01_inttype_sma_y TYPE inttype VALUE 'y',  "Byte sequence with varia
  zca01_inttype_sma_u TYPE inttype VALUE 'u',  "Structured type, flat
  zca01_inttype_sma_v TYPE inttype VALUE 'v',  "Structured type, deep
  zca01_inttype_sma_h TYPE inttype VALUE 'h',  "테이블유형
  zca01_inttype_lar_v TYPE inttype VALUE 'V',  "Character string (old Di
  zca01_inttype_sma_r TYPE inttype VALUE 'r',  "클래스/인터페이스 참조
  zca01_inttype_sma_l TYPE inttype VALUE 'l',  "Reference to data object
  zca01_inttype_sma_a TYPE inttype VALUE 'a',  "Decimal Floating Point N
  zca01_inttype_sma_e TYPE inttype VALUE 'e',  "Decimal Floating Point N
  zca01_inttype_sma_j TYPE inttype VALUE 'j',  "Static Boxed Components
  zca01_inttype_sma_k TYPE inttype VALUE 'k'.  "Generic Boxed Components
CONSTANTS:
  zca01_datatype_char TYPE datatype_d VALUE 'CHAR',  "문자열
  zca01_datatype_numc TYPE datatype_d VALUE 'NUMC',  "숫자전용의 문자열
  zca01_datatype_dec  TYPE datatype_d VALUE 'DEC'.   "콤마와 부호를 가진 카운터 또는
** 서브루틴
*CONSTANTS:
*  ZCA01_EVAL_SUBROUTINE TYPE SUBROUTINE VALUE 'GET_EVAL_FORMULA_VALUE',
*  ZCA01_CHECK_SUBROUTINE TYPE SUBROUTINE VALUE 'GET_CHECK_FORMULA_VALUE
* BDC모드
CONSTANTS:
* 오브젝트를 교체했을때 전체화면조회
  zca01_bdcmode_a TYPE bdcmode VALUE 'A',
* 오류가 결정된 화면조회
  zca01_bdcmode_e TYPE bdcmode VALUE 'E',
* 백그라운드내 오브젝트 대체, 화면을 조회하지 않음
  zca01_bdcmode_n TYPE bdcmode VALUE 'N'.
* 레코드유형
CONSTANTS:
  zca01_recty_e TYPE ZCERECTY VALUE 'E',  "기존데이터
  zca01_recty_n TYPE ZCERECTY VALUE 'N'.  "신규데이터
* 참/거짓
CONSTANTS:
  zca01_false VALUE '0', "거짓
  zca01_true  VALUE '1'.  "참
* 메세지ID
CONSTANTS:
  zca01_msgid_zca00 TYPE sy-msgid VALUE 'ZCA00'.
* 메세지유형
CONSTANTS:
  zca01_msgty_s TYPE sy-msgty VALUE 'S',  "성공
  zca01_msgty_w TYPE sy-msgty VALUE 'W',  "경고
  zca01_msgty_i TYPE sy-msgty VALUE 'I',  "정보
  zca01_msgty_e TYPE sy-msgty VALUE 'E',  "오류
  zca01_msgty_a TYPE sy-msgty VALUE 'A'.  "종료
* 메세지유형
CONSTANTS:
  zca01_smtyp_s VALUE 'S',  "단일
  zca01_smtyp_m VALUE 'M'.  "다중
* 상태
CONSTANTS:
  zca01_statu_s TYPE ZcESTATU VALUE 'S',  "성공
  zca01_statu_w TYPE ZcESTATU VALUE 'W',  "경고
  zca01_statu_i TYPE ZcESTATU VALUE 'I',  "정보
  zca01_statu_e TYPE ZcESTATU VALUE 'E',  "오류
  zca01_statu_a TYPE ZcESTATU VALUE 'A'.  "종료
* 리턴코드
CONSTANTS:
  zca01_retcd_s TYPE ZcERETCD VALUE 'S',  "성공
  zca01_retcd_e TYPE ZcERETCD VALUE 'E'.  "오류
* 언어키
CONSTANTS:
  zca01_spras_ko TYPE t002-spras VALUE '3',
  zca01_spras_en TYPE t002-spras VALUE 'E'.
* 코드페이지
CONSTANTS:
  zca01_codepage_8500 TYPE tcp00-cpcodepage VALUE '8500'.
* 공장달력ID
CONSTANTS:
  zca01_calid_kr TYPE wfcid VALUE 'KR'. "한국
* 국가키
CONSTANTS:
  zca01_land1_kr TYPE land1 VALUE 'KR'.  "한국
** RFC 목적지
*CONSTANTS:
*  ZCA01_XX_SYNC  TYPE RFCDEST
*    VALUE 'ZCA_XX_SYNC',   "SAP -> XX인터페이스(Sync.)
*  ZCA01_XX_ASYNC TYPE RFCDEST
*    VALUE 'ZCA_XX_ASYNC'.  "SAP -> XX인터페이스(Async.)
* 기타(N)
CONSTANTS:
  zca01_n00(2) TYPE n VALUE '00',
  zca01_n01(2) TYPE n VALUE '01',
  zca01_n02(2) TYPE n VALUE '02',
  zca01_n03(2) TYPE n VALUE '03',
  zca01_n04(2) TYPE n VALUE '04',
  zca01_n05(2) TYPE n VALUE '05',
  zca01_n06(2) TYPE n VALUE '06',
  zca01_n07(2) TYPE n VALUE '07',
  zca01_n08(2) TYPE n VALUE '08',
  zca01_n09(2) TYPE n VALUE '09',
  zca01_n10(2) TYPE n VALUE '10',
  zca01_n11(2) TYPE n VALUE '11',
  zca01_n12(2) TYPE n VALUE '12',
  zca01_n13(2) TYPE n VALUE '13',
  zca01_n14(2) TYPE n VALUE '14',
  zca01_n15(2) TYPE n VALUE '15',
  zca01_n16(2) TYPE n VALUE '16',
  zca01_n17(2) TYPE n VALUE '17',
  zca01_n18(2) TYPE n VALUE '18',
  zca01_n19(2) TYPE n VALUE '19',
  zca01_n20(2) TYPE n VALUE '20',
  zca01_n21(2) TYPE n VALUE '21',
  zca01_n22(2) TYPE n VALUE '22',
  zca01_n23(2) TYPE n VALUE '23',
  zca01_n24(2) TYPE n VALUE '24'.
* 기타(C)
CONSTANTS:
  zca01_c00(2) TYPE c VALUE '00',
  zca01_c01(2) TYPE c VALUE '01',
  zca01_c02(2) TYPE c VALUE '02',
  zca01_c03(2) TYPE c VALUE '03',
  zca01_c04(2) TYPE c VALUE '04',
  zca01_c05(2) TYPE c VALUE '05',
  zca01_c06(2) TYPE c VALUE '06',
  zca01_c07(2) TYPE c VALUE '07',
  zca01_c08(2) TYPE c VALUE '08',
  zca01_c09(2) TYPE c VALUE '09',
  zca01_c10(2) TYPE c VALUE '10',
  zca01_c11(2) TYPE c VALUE '11',
  zca01_c12(2) TYPE c VALUE '12',
  zca01_c13(2) TYPE c VALUE '13',
  zca01_c14(2) TYPE c VALUE '14',
  zca01_c15(2) TYPE c VALUE '15',
  zca01_c16(2) TYPE c VALUE '16',
  zca01_c17(2) TYPE c VALUE '17',
  zca01_c18(2) TYPE c VALUE '18',
  zca01_c19(2) TYPE c VALUE '19',
  zca01_c20(2) TYPE c VALUE '20',
  zca01_c21(2) TYPE c VALUE '21',
  zca01_c22(2) TYPE c VALUE '22',
  zca01_c23(2) TYPE c VALUE '23',
  zca01_c24(2) TYPE c VALUE '24'.

*----------------------------------------------------------------------*
* FI CONSTANTS
*----------------------------------------------------------------------*
* 조직코드
CONSTANTS:
  zca01_bukrs_1000    TYPE bukrs  VALUE '1000',  "회사코드
  zca01_gsber_ba10    TYPE gsber  VALUE 'BA10',  "사업 영역 BA10
  zca01_default_bupla TYPE bupla  VALUE '0000',  "사업장
  zca01_bupla_bp10    TYPE bupla  VALUE 'BP10',  "(주)지에스아이티엠
  zca01_kokrs_1000    TYPE kokrs  VALUE '1000',  "관리회계영역
  zca01_kkber_1000    TYPE kkber VALUE  '1000',  "여신관리영역
  zca01_ktopl_1000    TYPE ktopl  VALUE '1000',  "계정과목표(제테마)
  zca01_versi_000     TYPE coversi VALUE '000',  "버전
  zca01_paledger_01   TYPE ledbo VALUE '01'.     "경영단위에 대한 통화유형 : 회사코드통화
* Message ID
CONSTANTS:
  zca01_msgid_rw TYPE syst_msgid VALUE 'RW'.
* Message Number
CONSTANTS:
  zca01_msgno_609 TYPE syst_msgno VALUE '609'.
* T-CODE
CONSTANTS:
  zca01_tcode_fb01 TYPE sy-tcode VALUE 'FB01',   "전표 전기
  zca01_tcode_fbv1 TYPE sy-tcode VALUE 'FBV1'.
* 전표유형
CONSTANTS:
  zca01_blart_sa TYPE blart VALUE 'SA'.          "G/L 계정 전표
* 원장
CONSTANTS:
  zca01_rldnr_0l TYPE rldnr VALUE '0L'.          "주요 원장
* 계정 유형
CONSTANTS:
  zca01_koart_s TYPE koart VALUE 'S',            "G/L 계정
  zca01_koart_d TYPE koart VALUE 'D',            "고객
  zca01_koart_k TYPE koart VALUE 'K',            "공급업체
  zca01_koart_a TYPE koart VALUE 'A'.            "자산
* 차변/대변
CONSTANTS:
  zca01_shkzg_s TYPE shkzg VALUE 'S',            "차변
  zca01_shkzg_h TYPE shkzg VALUE 'H'.            "대변
* 전기키
CONSTANTS:
  zca01_newbs_01 TYPE newbs VALUE '01',          "차변 입력
  zca01_newbs_16 TYPE newbs VALUE '16',          "지급 차이
  zca01_newbs_31 TYPE newbs VALUE '31',          "대변 입력
  zca01_newbs_40 TYPE newbs VALUE '40',          "차변 입력
  zca01_newbs_50 TYPE newbs VALUE '50'.          "대변 입력
* 통화 유형
CONSTANTS:
  zca01_curtp_00 TYPE curtp VALUE '00'.          "전표 통화
* 실제 감가상각 영역
CONSTANTS:
  zca01_afabe_01 TYPE afabe_d VALUE '01',        "장부감가상각
  zca01_afabe_02 TYPE afabe_d VALUE '02',        "특별세무상각
  zca01_afabe_51 TYPE afabe_d VALUE '51'.        "국고보조금
*
CONSTANTS:
  zca01_anln2_0000 TYPE anln2 VALUE '0000'.      "자산 하위 번호
* GW결재문서 결재상태
CONSTANTS:
  zca01_appsts____ TYPE zceappsts VALUE ' ',    "상신가능한 상태
  zca01_appsts_a01 TYPE zceappsts VALUE 'A01',  "기안
  zca01_appsts_a02 TYPE zceappsts VALUE 'A02',  "반려
  zca01_appsts_a03 TYPE zceappsts VALUE 'A03',  "기안취소
  zca01_appsts_a04 TYPE zceappsts VALUE 'A04',  "회수
  zca01_appsts_a06 TYPE zceappsts VALUE 'A06'.  "완료
* 결재문서 유형
CONSTANTS:
  zca01_gwdt_mm_001 TYPE zcegwdoctype VALUE 'ZMM_IF_001',  "구매오더
  zca01_gwdt_mm_005 TYPE zcegwdoctype VALUE 'ZMM_IF_005'.  "예약문서
* I/F ID
CONSTANTS:
* FI
  zca01_ifid_fi_001 TYPE zceifid VALUE 'IF_FI_001',  "급여,상여금 전표생성
  zca01_ifid_fi_002 TYPE zceifid VALUE 'IF_FI_002',  "급여,상여금 전표취소
* MM
  zca01_ifid_mm_001 TYPE zceifid VALUE 'IF_MM_001',  "구매오더 승인요청
  zca01_ifid_mm_005 TYPE zceifid VALUE 'IF_MM_005'.  "예약문서 승인요청

*2025 펌뱅킹 추가
CONSTANTS:
  zca01_full_stop(10) VALUE '.' .     "??????????????????????????????????????????????????????
**----------------------------------------------------------------------
** 원본 FI CONSTANTS
**----------------------------------------------------------------------
** 조직코드
*CONSTANTS:
*  ZFI01_BUKRS_1000    TYPE BUKRS  VALUE '1000',  "회사코드
*  ZFI01_GSBER_BA10    TYPE GSBER  VALUE 'BA10',  "사업 영역 BA10
*  ZFI01_DEFAULT_BUPLA TYPE BUPLA  VALUE '0000',  "사업장
*  ZFI01_BUPLA_BP10    TYPE BUPLA  VALUE 'BP10',  "(주)지에스아이티엠
*  ZFI01_KOKRS_1000    TYPE KOKRS  VALUE '1000',  "관리회계영역
*  ZFI01_KKBER_1000    TYPE KKBER VALUE  '1000',  "여신관리영역
*  ZFI01_KTOPL_1000    TYPE KTOPL  VALUE '1000',  "계정과목표(제테마)
*  ZFI01_VERSI_000     TYPE COVERSI VALUE '000',  "버전
*  ZFI01_PALEDGER_01   TYPE LEDBO VALUE '01'.     "경영단위에 대한 통화유형 : 회사코드통
** Message ID
*CONSTANTS:
*  ZFI01_MSGID_RW TYPE SYST_MSGID VALUE 'RW'.
** Message Number
*CONSTANTS:
*  ZFI01_MSGNO_609 TYPE SYST_MSGNO VALUE '609'.
** T-CODE
*CONSTANTS:
*  ZFI01_TCODE_FB01 TYPE SY-TCODE VALUE 'FB01',   "전표 전기
*  ZFI01_TCODE_FBV1 TYPE SY-TCODE VALUE 'FBV1'.
** 전표유형
*CONSTANTS:
*  ZFI01_BLART_SA TYPE BLART VALUE 'SA'.          "G/L 계정 전표
** 원장
*CONSTANTS:
*  ZFI01_RLDNR_0L TYPE RLDNR VALUE '0L'.          "주요 원장
** 계정 유형
*CONSTANTS:
*  ZFI01_KOART_S TYPE KOART VALUE 'S',            "G/L 계정
*  ZFI01_KOART_D TYPE KOART VALUE 'D',            "고객
*  ZFI01_KOART_K TYPE KOART VALUE 'K',            "공급업체
*  ZFI01_KOART_A TYPE KOART VALUE 'A'.            "자산
** 차변/대변
*CONSTANTS:
*  ZFI01_SHKZG_S TYPE SHKZG VALUE 'S',            "차변
*  ZFI01_SHKZG_H TYPE SHKZG VALUE 'H'.            "대변
** 전기키
*CONSTANTS:
*  ZFI01_NEWBS_01 TYPE NEWBS VALUE '01',          "차변 입력
*  ZFI01_NEWBS_16 TYPE NEWBS VALUE '16',          "지급 차이
*  ZFI01_NEWBS_31 TYPE NEWBS VALUE '31',          "대변 입력
*  ZFI01_NEWBS_40 TYPE NEWBS VALUE '40',          "차변 입력
*  ZFI01_NEWBS_50 TYPE NEWBS VALUE '50'.          "대변 입력
** 통화 유형
*CONSTANTS:
*  ZFI01_CURTP_00 TYPE CURTP VALUE '00'.          "전표 통화
** 실제 감가상각 영역
*CONSTANTS:
*  ZFI01_AFABE_01 TYPE AFABE_D VALUE '01',        "장부감가상각
*  ZFI01_AFABE_02 TYPE AFABE_D VALUE '02',        "특별세무상각
*  ZFI01_AFABE_51 TYPE AFABE_D VALUE '51'.        "국고보조금
**
*CONSTANTS:
*  ZFI01_ANLN2_0000 TYPE ANLN2 VALUE '0000'.      "자산 하위 번호
*
*
**----------------------------------------------------------------------
** 원본 PP CONSTANTS
**----------------------------------------------------------------------
** 회사코드
*CONSTANTS:
*  ZPP01_BUKRS_1000 TYPE BUKRS VALUE '1000'.    "(주)제테마
** 플랜트
*CONSTANTS:
*  ZPP01_WERKS_1010 TYPE WERKS_D VALUE '1010',  "제테마 원주공장
*  ZPP01_WERKS_1020 TYPE WERKS_D VALUE '1020'.  "제테마 용인공장
** 텍스트: 어플리케이션 오브젝트
*CONSTANTS:
*  ZPP01_TDOBJECT_MATL TYPE TDOBJECT VALUE 'MATERIAL'.  "자재 텍스트, 구매/저장
** 텍스트 ID
*CONSTANTS:
*  ZPP01_TDID_BEST TYPE TDID VALUE 'BEST',             "구매 오더 텍스트
*  ZPP01_TDID_GRUN TYPE TDID VALUE 'GRUN',             "기본 데이터 텍스트
*  ZPP01_TDID_IVER TYPE TDID VALUE 'IVER',             "내부 노트
*  ZPP01_TDID_PRUE TYPE TDID VALUE 'PRUE'.             "검사 텍스트
** 생성지시자 (구매요청/납품일정라인)
*CONSTANTS:
*  ZPP01_ESTKZ_B TYPE ESTKZ VALUE 'B',            "자재 소요량 계획
*  ZPP01_ESTKZ_D TYPE ESTKZ VALUE 'D',            "직접 조달
*  ZPP01_ESTKZ_F TYPE ESTKZ VALUE 'F',            "생산 오더
*  ZPP01_ESTKZ_G TYPE ESTKZ VALUE 'G',            "점포 오더
*  ZPP01_ESTKZ_R TYPE ESTKZ VALUE 'R',            "실시간(수동)
*  ZPP01_ESTKZ_U TYPE ESTKZ VALUE 'U',            "전환된 계획 오더
*  ZPP01_ESTKZ_V TYPE ESTKZ VALUE 'V',            "영업 및 유통 문서
*  ZPP01_ESTKZ_M TYPE ESTKZ VALUE 'M',            "압축(월별 기준)
*  ZPP01_ESTKZ_Y TYPE ESTKZ VALUE 'Y',            "압축(연별 기준)
*  ZPP01_ESTKZ_A TYPE ESTKZ VALUE 'A',            "SAP APO
*  ZPP01_ESTKZ_I TYPE ESTKZ VALUE 'I',            "SAP IBP
*  ZPP01_ESTKZ_T TYPE ESTKZ VALUE 'T',            "S4CRM 서비스 오더
*  ZPP01_ESTKZ_S TYPE ESTKZ VALUE 'S',            "셀프 서비스 조달
*  ZPP01_ESTKZ_E TYPE ESTKZ VALUE 'E',            "외부 소요량
*  ZPP01_ESTKZ_P TYPE ESTKZ VALUE 'P'.            "프로젝트 수요
** 자재유형
*CONSTANTS:
*  ZPP01_MTART_ZFRT TYPE MTART VALUE 'ZFRT',      "[제테마]완제품
*  ZPP01_MTART_ZHWA TYPE MTART VALUE 'ZHWA',      "[제테마]상품
*  ZPP01_MTART_ZMT1 TYPE MTART VALUE 'ZMT1',      "[제테마]원료
*  ZPP01_MTART_ZMT2 TYPE MTART VALUE 'ZMT2',      "[제테마]자재
*  ZPP01_MTART_ZPD1 TYPE MTART VALUE 'ZPD1',      "[제테마]균주/원액
*  ZPP01_MTART_ZPD2 TYPE MTART VALUE 'ZPD2',      "[제테마]반제품
*  ZPP01_MTART_ZUNB TYPE MTART VALUE 'ZUNB'.      "[제테마]소모품(비평가)
** 자재상태
*CONSTANTS:
*  ZPP01_MSTAE_N1 TYPE MSTAE VALUE 'N1',          "신규생성
*  ZPP01_MSTAE_N2 TYPE MSTAE VALUE 'N2',          "구매가능/입고불가
*  ZPP01_MSTAE_Y1 TYPE MSTAE VALUE 'Y1',          "정상생성완료
*  ZPP01_MSTAE_Z1 TYPE MSTAE VALUE 'Z1',          "생산중단 예정
*  ZPP01_MSTAE_Z2 TYPE MSTAE VALUE 'Z2'.          "생산중단 확정
** BOM 용도
*CONSTANTS:
*  ZPP01_STLAN_1 TYPE STLAN VALUE '1'.            "생산
** BOM 상태
*CONSTANTS:
*  ZPP01_STLST_1 TYPE STLST VALUE '1',
*  ZPP01_STLST_2 TYPE STLST VALUE '2'.
** 구매 문서 유형
*CONSTANTS:
*  ZPP01_BSART_NB TYPE ESART VALUE 'NB',  "표준 PO
*  ZPP01_BSART_UB TYPE ESART VALUE 'UB'.  "재고 전송 오더
** 셸프 라이프 만료일의 기간 지시자
*CONSTANTS:
*  ZPP01_DATTP__ TYPE DATTP VALUE ' ',  "일자
*  ZPP01_DATTP_1 TYPE DATTP VALUE '1',  "주
*  ZPP01_DATTP_2 TYPE DATTP VALUE '2',  "월
*  ZPP01_DATTP_3 TYPE DATTP VALUE '3'.  "연도
** 배치 클래스(원주공장)
*CONSTANTS:
*  ZPP01_KLASSE_D_ZW_ZMT1 TYPE KLASSE_D VALUE 'ZW_ZMT1',    "원자재
*  ZPP01_KLASSE_D_ZW_ZPD2 TYPE KLASSE_D VALUE 'ZW_ZPD2',    "반제품
*  ZPP01_KLASSE_D_ZW_ZFRT TYPE KLASSE_D VALUE 'ZW_ZFRT'.    "완제품
** 배치 클래스(용인공장)
*CONSTANTS:
*  ZPP01_KLASSE_D_ZY_ZMT1 TYPE KLASSE_D VALUE 'ZY_ZMT1',    "원자재
*  ZPP01_KLASSE_D_ZY_ZPD2 TYPE KLASSE_D VALUE 'ZY_ZPD2',    "반제품
*  ZPP01_KLASSE_D_ZY_ZFRT TYPE KLASSE_D VALUE 'ZY_ZFRT',    "완제품
*  ZPP01_KLASSE_D_ZY_ZHWA TYPE KLASSE_D VALUE 'ZY_ZHWA'.    "상품
** 계산 스키마 그룹(공급업체)
*CONSTANTS:
*  ZPP01_KALSK___ TYPE KALSK VALUE '  ',  "내자업체 (Local)
*  ZPP01_KALSK_02 TYPE KALSK VALUE '02'.  "외자업체 (Import)
** 기타
*CONSTANTS:
*  ZPP01_NA TYPE CHAR3 VALUE 'N/A'.  "해당사항 없음
