*&---------------------------------------------------------------------*
*& Include          ZCCAI20T01
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* TABLES
*----------------------------------------------------------------------*
TABLES: ZCCAT0020, ZCCAS0040, ZCCAS0060, ZCCAS0050.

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


DATA: GV_EXIT   TYPE XFELD,
      GV_ANSWER TYPE C,
      GV_MODE   TYPE C,          "N:생성, C:변경, D:조회
      OK_CODE   TYPE SY-UCOMM,   "예외
      SAVE_OK   TYPE SY-UCOMM.   "예외

"__ ALV HEIGHT
DATA: GV_HEIGHT TYPE I.

"__ clicked table
DATA: GV_TABLE  TYPE TABNAME16.

"__ toolbar
DATA: GV_TOOLBAR TYPE XFELD.

"__ last call table
DATA: GV_LAST_TABLE TYPE DD02L-TABNAME.
*----------------------------------------------------------------------*
* STRUCTURE
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. GS_  : Global Structure
*   2. LS_  : Local Structure

*EX) DATA: GS_SFLIGHT TYPE SFLIGHT

"-- I/F MASTER
DATA: BEGIN OF GS_T0020.
        INCLUDE STRUCTURE ZCCAT0020.
DATA:   TABLE_HEAD_T  LIKE ZCCAS0060-TABLE_HEAD_T,
        TABLE_ITEM1_T LIKE ZCCAS0060-TABLE_ITEM1_T,
        TABLE_ITEM2_T LIKE ZCCAS0060-TABLE_ITEM2_T,
        TABLE_ITEM3_T LIKE ZCCAS0060-TABLE_ITEM3_T,
      END OF GS_T0020.

"__ I/F 데이터 조회
DATA: GS_DISPLAY TYPE ZCCAS0060.

"__ BDC
DATA: GS_PARMAS  TYPE CTU_PARAMS,
      GS_BDCDATA TYPE BDCDATA,
      GS_MESSAGE TYPE BDCMSGCOLL.

"__ DATA
DATA: BEGIN OF GS_TABINFO,
        TABNAME LIKE ZCCAS0060-TABLE_HEAD_T,
        TABINFO TYPE REF TO DATA,
        STRINFO TYPE REF TO DATA,
        TRYINFO TYPE REF TO DATA,
      END OF GS_TABINFO.

*----------------------------------------------------------------------*
* INTERNAL TABLE
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. GT_  : Global Internal Table
*   2. LT_  : Local Internal Table

*EX) DATA: GT_SFLIGHT TYPE TABLE OF SFLIGHT

"-- I/F MASTER
DATA: GT_T0020 LIKE TABLE OF GS_T0020.

"__ I/F 데이터 조회
DATA: GT_DISPLAY LIKE TABLE OF GS_DISPLAY. "DISPLAY DATA

"__ BDC TABLE
DATA: GT_BDCDATA LIKE TABLE OF GS_BDCDATA,
      GT_MESSAGE LIKE TABLE OF GS_MESSAGE.

"__ DATA
DATA: GT_TABINFO LIKE TABLE OF GS_TABINFO.

*----------------------------------------------------------------------*
* RANGES
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. R_  : Global, Local Ranges

* EX) RANGES: R_FKART  FOR VBRK-FKART,
*             GS_FKDAT LIKE LINE OF R_FKART.

DATA: GR_RESULT TYPE RANGE OF ZCCAS0040-E_STATUS WITH HEADER LINE,
      GR_ERRCNF TYPE RANGE OF ZCCAS0040-IFERRCNF WITH HEADER LINE.

***RANGES: R_STATUS FOR ZCCAS0040-E_STATUS,
***        R_ERRCNF FOR ZCCAS0040-IFERRCNF.

*----------------------------------------------------------------------*
* FIELD-SYMBOLS
*----------------------------------------------------------------------*
* - Prefix 정의
*   1. <FS_  >  : Global, Local Field-symbols

* EX) FIELD-SYMBOLS <FS_SFLIGHT> TYPE SFLIGHT.

FIELD-SYMBOLS: <FS_ALL_TABLE> TYPE TABLE,
               <FS_TRY_TABLE> TYPE TABLE,
               <FS_STR_TABLE>.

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
