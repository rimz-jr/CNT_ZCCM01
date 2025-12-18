*&---------------------------------------------------------------------*
*& Include          ZCCAI0010T01
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*& Include          ZCAR0020T01
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* TABLES
*----------------------------------------------------------------------*
TABLES: zccat0020, ZcCAS0050.

*----------------------------------------------------------------------*
* CONSTANTS
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. GC_  : Global Constants
*   2. LC_  : Local Constants
* - EX). CONSTANTS: GC_E  TYPE C VALUE 'E'.

*----------------------------------------------------------------------*
* TYPES
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. TY_  : Global, Local Types

*----------------------------------------------------------------------*
* VARIABLE
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. GV_  : Global Variable
*   2. LV_  : Local Variable

*EX) DATA: GV_EXIT   TYPE C,
*          GV_ANSWER TYPE C,
*          OK_CODE   TYPE SY-UCOMM,   "예외
*          SAVE_OK   TYPE SY-UCOMM.   "예외


DATA: gv_exit   TYPE xfeld,
      gv_answer TYPE c,
      gv_mode   TYPE c,          "N:생성, C:변경, D:조회
      ok_code   TYPE sy-ucomm,   "예외
      save_ok   TYPE sy-ucomm.   "예외

*----------------------------------------------------------------------*
* STRUCTURE
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. GS_  : Global Structure
*   2. LS_  : Local Structure

*EX) DATA: GS_SFLIGHT TYPE SFLIGHT

"__ 리스트 조회
DATA: gs_display TYPE ZcCAS0050.

"__ 상세.
DATA: BEGIN OF gs_detail,
        ifid           LIKE zccas0050-ifid,
        ifmodule       LIKE zccas0050-ifmodule,
***        IFSEQ         LIKE ZCCAS0050-IFSEQ,
        iftxt          LIKE zccas0050-iftxt,
        TO_SYS          LIKE zccas0050-TO_SYS,
        direction      LIKE zccas0050-direction,
        rfc_name       LIKE zccas0050-rfc_name,        "IFPOSRV       LIKE ZCCAS0050-IFPOSRV,
        iftcode        LIKE zccas0050-iftcode,
        table_head     LIKE zccas0050-table_head,
        table_head_t   LIKE zccas0050-table_head_t,
        table_item1    LIKE zccas0050-table_item1,
        table_item1_t  LIKE zccas0050-table_item1_t,
        table_item2    LIKE zccas0050-table_item2,
        table_item2_t  LIKE zccas0050-table_item2_t,
        table_item3    LIKE zccas0050-table_item3,
        table_item3_t  LIKE zccas0050-table_item3_t,
        table_log      LIKE zccas0050-table_log,
*        DELMONTH      LIKE ZCCAS0050-DELMONTH,
        retention_days LIKE zccas0050-retention_days,
        active         LIKE zccas0050-active,

        erdat          LIKE zccat0020-erdat,
        erzet          LIKE zccat0020-erzet,
        ernam          LIKE zccat0020-ernam,
      END OF gs_detail.

"__ 삭제 정보 주석
DATA: BEGIN OF gs_text,
        text1 TYPE c LENGTH 132,
        text2 TYPE c LENGTH 132,
      END OF gs_text.

*----------------------------------------------------------------------*
* INTERNAL TABLE
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. GT_  : Global Internal Table
*   2. LT_  : Local Internal Table

*EX) DATA: GT_SFLIGHT TYPE TABLE OF SFLIGHT

"__ 리스트 조회
DATA: gt_display LIKE TABLE OF gs_display. "DISPLAY DATA

*----------------------------------------------------------------------*
* RANGES
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. R_  : Global, Local Ranges

* EX) RANGES: R_FKART  FOR VBRK-FKART,
*             GS_FKDAT LIKE LINE OF R_FKART.
*----------------------------------------------------------------------*
* FIELD-SYMBOLS
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. <FS_  >  : Global, Local Field-symbols

* EX) FIELD-SYMBOLS <FS_SFLIGHT> TYPE SFLIGHT.

*----------------------------------------------------------------------*
* MACRO (Define)
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. _ : '_' 1개로 시작; Global, Local 구분 없음.

*----------------------------------------------------------------------*
* Table Controls
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. TC_ : Table Controls

*----------------------------------------------------------------------*
* Custom Controls
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. CC_ : Custom Controls

*----------------------------------------------------------------------*
* Tabstrip Controls
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. TS_ : Tabstrip Controls
