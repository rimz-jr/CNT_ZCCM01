FUNCTION-POOL ZCCA001 MESSAGE-ID ZCCA01 .                      "MESSAGE-ID ..

* INCLUDE LZCCA001D...                       " Local class definition


*==================== {{ BEGIN OF WEB 템플레이트 다운로드 }} ================
TABLES: WWWDATA, WWWPARAMS, MIMETYPES.

DATA HTML LIKE W3HTML OCCURS 100 WITH HEADER LINE.
DATA MIME LIKE W3MIME OCCURS 100 WITH HEADER LINE.
DATA: OBJDATA LIKE WWWDATATAB,
      OBJID   LIKE WWWDATAID.
DATA SUBRC TYPE I.

DATA: D_MIMETYPE LIKE W3PARAM-CONT_TYPE.
DATA: D_APPLICATION LIKE W3FILE-NAME,
      FILENAME      LIKE RLGRAP-FILENAME.

CONSTANTS: GC_FILENAME    LIKE WWWPARAMS-NAME VALUE 'filename',
           GC_FILESIZE    LIKE WWWPARAMS-NAME  VALUE 'filesize',
           GC_MIMETYPE    LIKE WWWPARAMS-NAME  VALUE 'mimetype',
           GC_CHECKOUTDIR LIKE WWWPARAMS-NAME  VALUE 'checkoutdir',
           GC_EXTENSION   LIKE WWWPARAMS-NAME  VALUE 'fileextension',
           GC_UPLOAD      LIKE WWWDATA-OBJID   VALUE 'upload',
           GC_DOWNLOAD    LIKE WWWDATA-OBJID   VALUE 'download',
           GC_MIMEAPPL    LIKE WWWDATA-OBJID   VALUE 'mimeappl',
*** fuer ITS
           GC_HOSTNAME    LIKE WWWPARAMS-NAME  VALUE 'hostname',
           GC_LONGNAME    LIKE WWWPARAMS-NAME  VALUE 'longname'.
*==================== {{ END OF WEB 템플레이트 다운로드 }} ================


CONSTANTS: GC_DASH VALUE '-',

           GC_ERP  TYPE CHAR03         VALUE 'ERP',

           GC_E    VALUE 'E',
           GC_X    VALUE 'X',
           GC_S    VALUE 'S'.


DEFINE _TEXT_BUILD.

  CALL FUNCTION 'MESSAGE_TEXT_BUILD'
    EXPORTING
      MSGID               = &2
      MSGNR               = &3
      MSGV1               = &4
      MSGV2               = &5
      MSGV3               = &6
      MSGV4               = &7
    IMPORTING
      MESSAGE_TEXT_OUTPUT = &1.

END-OF-DEFINITION.
