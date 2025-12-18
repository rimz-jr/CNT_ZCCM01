*&---------------------------------------------------------------------*
*& Include          ZCCAI20SCR
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* SCREEN 1000
*----------------------------------------------------------------------*
SELECTION-SCREEN: BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-T01.
* - Prefix 정의
*   1. PA_  : Parameters (checkbox, radiobutton... )
*   2. SO_  : Selection-options
* EX) PARAMETER: PA_DATUM TYPE DATUM DEFAULT SY-DATUM OBLIGATORY.

  SELECT-OPTIONS: SO_IFID  FOR ZCCAS0060-IFID,
                  SO_DATE  FOR ZCCAS0040-IFDATE OBLIGATORY NO-EXTENSION,
                  SO_TIME  FOR ZCCAS0040-IFTIME,
                  SO_SYS   FOR ZCCAS0060-IFSYS,
                  SO_SNR   FOR ZCCAS0060-IFSNR.

  SELECTION-SCREEN SKIP.

  "__ ERROR건만 조회
  PARAMETERS: PA_ERROR TYPE XFELD."" DEFAULT 'X'.

SELECTION-SCREEN: END OF BLOCK BL1.
