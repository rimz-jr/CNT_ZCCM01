*&--------------------------------------------------------------------&*
*& PROGRAM ID  : ZCCAI0010                                             &*
*& Title       : [CA] I/F 관리                                        &*
*& Description :                                                      &*
*----------------------------------------------------------------------*
* MODIFICATION LOG
*----------------------------------------------------------------------*
* Tag  Date.       Author.     Description.
*----------------------------------------------------------------------*
* N    2022.05.13  ERP05       INITIAL RELEASE
*----------------------------------------------------------------------*
REPORT ZCCAI10  MESSAGE-ID ZCCA01.

*----------------------------------------------------------------------*
* INCLUDE
*----------------------------------------------------------------------*
INCLUDE ZCCAI10T01.       "Top
INCLUDE ZCCAI10ALV.       "Alv
INCLUDE ZCCAI10SCR.       "Screen - Condition screen
INCLUDE ZCCAI10O01.       "Process Befor Output
INCLUDE ZCCAI10I01.       "Process After Input
INCLUDE ZCCAI10F01.       "Form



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
AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_SYS-LOW.
  PERFORM F4_HELP_SYS USING 'SO_SYS-LOW'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_SYS-HIGH.
  PERFORM F4_HELP_SYS USING 'SO_SYS-HIGH'.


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
    " 100번 screen을 호출
    CALL SCREEN 0100.
  ENDIF.
