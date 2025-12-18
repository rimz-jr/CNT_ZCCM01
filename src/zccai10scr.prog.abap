*&---------------------------------------------------------------------*
*& Include          ZCCAI0010SCR
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* SCREEN 1000
*----------------------------------------------------------------------*
SELECTION-SCREEN: BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-T01.
* - Prefix 정의
*   1. PA_  : Parameters (checkbox, radiobutton... )
*   2. SO_  : Selection-options
* EX) PARAMETER: PA_DATUM TYPE DATUM DEFAULT SY-DATUM OBLIGATORY.

  SELECT-OPTIONS: SO_MODUL FOR ZCCAS0050-IFMODULE,
                  SO_SYS FOR ZCCAS0050-TO_SYS,
                  SO_SNR FOR ZCCAS0050-DIRECTION.

SELECTION-SCREEN: END OF BLOCK BL1.
