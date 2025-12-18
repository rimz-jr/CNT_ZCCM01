*&---------------------------------------------------------------------*
*& Include          ZCCA001SCR
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* SCREEN 1000
*----------------------------------------------------------------------*
SELECTION-SCREEN: BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-T01.
* - Prefix 정의
*   1. PA_  : Parameters (checkbox, radiobutton... )
*   2. SO_  : Selection-options
* EX) PARAMETER: PA_DATUM TYPE DATUM DEFAULT SY-DATUM OBLIGATORY.

  SELECT-OPTIONS: SO_CLASS FOR ZCCAS0020-CD_CLASS,
                  SO_DESCR FOR ZCCAS0020-CD_DESCR.

SELECTION-SCREEN: END OF BLOCK BL1.
