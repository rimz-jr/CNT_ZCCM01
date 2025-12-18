FUNCTION ZCCA_MAKE_UUID.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_PREFIX) TYPE  CHAR5 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_UUID)
*"----------------------------------------------------------------------

CONSTANTS: LC_DASH   VALUE '-'.

  DATA: L_UUID   TYPE SYSUUID_C32,
        L_RESULT TYPE STRING.



  TRY.
      "Get UUID
      CALL METHOD CL_SYSTEM_UUID=>IF_SYSTEM_UUID_STATIC~CREATE_UUID_C32
        RECEIVING
          UUID = L_UUID.

    CATCH CX_UUID_ERROR INTO DATA(LO_ERR).

      CALL METHOD LO_ERR->IF_MESSAGE~GET_LONGTEXT
        RECEIVING
          RESULT = L_RESULT.

*      g_msg = l_result.

      EXIT.
  ENDTRY.


  "소문자
  TRANSLATE L_UUID TO LOWER CASE.


  IF I_PREFIX IS INITIAL.

    "36자리
    "2f48f241-9d64-4d16-bf56-70b9d4e0e79a
    E_UUID         = L_UUID+0(8)  && LC_DASH &&  L_UUID+8(4)  && LC_DASH &&
                     L_UUID+12(4) && LC_DASH &&  L_UUID+16(4) && LC_DASH &&
                     L_UUID+20(12).

  ELSE.
    " 42자리
    "ERPCO-2f48f241-9d64-4d16-bf56-70b9d4e0e79a
    E_UUID         = I_PREFIX     && LC_DASH &&
                     L_UUID+0(8)  && LC_DASH &&  L_UUID+8(4)  && LC_DASH &&
                     L_UUID+12(4) && LC_DASH &&  L_UUID+16(4) && LC_DASH &&
                     L_UUID+20(12).

  ENDIF.





ENDFUNCTION.
