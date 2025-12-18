*&---------------------------------------------------------------------*
*& Include          ZCCAI30SCR
*&---------------------------------------------------------------------*
SELECTION-SCREEN: BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-T01.
* - Prefix 정의
*   1. PA_  : Parameters (checkbox, radiobutton... )
*   2. SO_  : Selection-options
* EX) PARAMETER: PA_DATUM TYPE DATUM DEFAULT SY-DATUM OBLIGATORY.

PARAMETERS: PA_DATUM TYPE ZCCAT0020-ERDAT OBLIGATORY DEFAULT SY-DATUM.

SELECT-OPTIONS: SO_MODUL FOR ZCCAT0020-IFMODULE,
                SO_IFID   FOR ZCCAT0020-IFID.

SELECTION-SCREEN: END OF BLOCK BL1.
