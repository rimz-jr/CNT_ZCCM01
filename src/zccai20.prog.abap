*&--------------------------------------------------------------------&*
*& PROGRAM ID  : ZCAR0030                                             &*
*& Title       : [CA] I/F 모니터링                                    &*
*& Description :                                                      &*
*----------------------------------------------------------------------*
* MODIFICATION LOG
*----------------------------------------------------------------------*
* Tag  Date.       Author.     Description.
*----------------------------------------------------------------------*
* N    2022.05.13  ERP05   INITIAL RELEASE
*----------------------------------------------------------------------*

REPORT ZCCAI20 MESSAGE-ID ZCCA01.

*----------------------------------------------------------------------*
* INCLUDE
*----------------------------------------------------------------------*
INCLUDE ZCCAI20T01. "Top
INCLUDE ZCCAI20ALV. "Alv
INCLUDE ZCCAI20SCR. "Screen - Condition screen
INCLUDE ZCCAI20O01. "Process Befors Output
INCLUDE ZCCAI20I01. "Process After Input
INCLUDE ZCCAI20F01. "Form


*----------------------------------------------------------------------*
* INITIALIZATION
*----------------------------------------------------------------------*
INITIALIZATION.
  PERFORM INIT_VALUE.
*----------------------------------------------------------------------*
* AT SELECTION-SCREEN OUTPUT
*----------------------------------------------------------------------*
*----------------------------------------------------------------------*
* AT SELECTION-SCREEN
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
*----------------------------------------------------------------------*
* AT SELECTION-SCREEN ON VALUE-REQUEST
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_IFID-LOW.
  PERFORM F4_HELP_IFID USING 'SO_IFID-LOW'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_IFID-HIGH.
  PERFORM F4_HELP_IFID USING 'SO_IFID-HIGH'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_SYS-LOW.
  PERFORM F4_HELP_SYS(ZCCAI10) USING 'SO_SYS-LOW'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_SYS-HIGH.
  PERFORM F4_HELP_SYS(ZCCAI10) USING 'SO_SYS-HIGH'.

*----------------------------------------------------------------------*
* START-OF-SELECTION
*----------------------------------------------------------------------*
START-OF-SELECTION.

  "-- 데이터를 조회한다.
  PERFORM SELECTED_DATA_RTN.

*----------------------------------------------------------------------*
* END-OF-SELECTION
*----------------------------------------------------------------------*
END-OF-SELECTION.

  IF GV_EXIT IS INITIAL.
    "-- 100번 SCREEN을 호출
    CALL SCREEN 0100.
  ENDIF.
