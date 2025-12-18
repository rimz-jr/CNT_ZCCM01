*"* use this source file for your ABAP unit test classes

CONSTANTS : c_default_str TYPE strname   VALUE 'TS_CA_STR',
            c_class_name  TYPE classname VALUE 'ZCL_CA_GRID_TOOL'.

CONSTANTS : c_ampersand TYPE char01 VALUE '&',
            c_asterisk  TYPE char01 VALUE '*'.

CONSTANTS : c_include TYPE char01 VALUE 'I',
            c_exclude TYPE char01 VALUE 'E'.

CONSTANTS : c_add    TYPE char01 VALUE 'A',
            c_modify TYPE char01 VALUE 'M'.

CONSTANTS : c_select    TYPE char01 VALUE 'S',
            c_deselect  TYPE char01 VALUE 'D',
            c_all       TYPE char01 VALUE 'A',
            c_move_up   TYPE char01 VALUE 'U',
            c_move_down TYPE char01 VALUE 'D'.

CONSTANTS : c_new      TYPE char01 VALUE 'N',
            c_change   TYPE char01 VALUE 'C',
            c_orign    TYPE char01 VALUE 'O',
            c_trash    TYPE char01 VALUE 'T',
            c_recovery TYPE char01 VALUE 'R',
            c_upload   TYPE char01 VALUE 'U',
            c_saved    TYPE char01 VALUE 'S',
            c_error    TYPE char01 VALUE 'E',
            c_multerr  TYPE char01 VALUE 'M',
            c_insert   TYPE char01 VALUE 'I',
            c_delete   TYPE char01 VALUE 'D',
            c_normal   TYPE char01 VALUE ' '.

CONSTANTS : c_success TYPE char01 VALUE 'S',
            c_warning TYPE char01 VALUE 'W',
            c_info    TYPE char01 VALUE 'I',
            c_fail    TYPE char01 VALUE 'F'.

CONSTANTS : c_enable  TYPE char01 VALUE 'E',
            c_disable TYPE char01 VALUE 'D'.

CONSTANTS : fc_change_toggle TYPE ui_func VALUE 'DICH',
            fc_change        TYPE ui_func VALUE 'CHGE',
            fc_display       TYPE ui_func VALUE 'DISP',
            fc_refresh       TYPE ui_func VALUE 'RFSH',
            fc_select_all    TYPE ui_func VALUE 'ASEL',
            fc_deselect_all  TYPE ui_func VALUE 'DSEL',
            fc_insert_row    TYPE ui_func VALUE 'IROW',
            fc_multi_insert  TYPE ui_func VALUE 'MROW',
            fc_delete_row    TYPE ui_func VALUE 'DROW',
            fc_undo          TYPE ui_func VALUE 'UNDO',
            fc_upload        TYPE ui_func VALUE 'UPLD',
            fc_download      TYPE ui_func VALUE 'DOWN',
            fc_move_down     TYPE ui_func VALUE 'MVDN',
            fc_move_up       TYPE ui_func VALUE 'MVUP'.

CONSTANTS : c_width_100p TYPE w3_qvalue VALUE '100%',
            c_width_20p  TYPE w3_qvalue VALUE '20%',
            c_width_30p  TYPE w3_qvalue VALUE '30%',
            c_width_60p  TYPE w3_qvalue VALUE '60%',
            c_zero       TYPE w3_qvalue VALUE '0'.

CONSTANTS : c_a TYPE char01 VALUE 'A',
            c_b TYPE char01 VALUE 'B',
            c_c TYPE char01 VALUE 'C',
            c_d TYPE char01 VALUE 'D',
            c_e TYPE char01 VALUE 'E',
            c_f TYPE char01 VALUE 'F',
            c_g TYPE char01 VALUE 'G',
            c_h TYPE char01 VALUE 'H',
            c_i TYPE char01 VALUE 'I',
            c_j TYPE char01 VALUE 'J',
            c_k TYPE char01 VALUE 'K',
            c_l TYPE char01 VALUE 'L',
            c_m TYPE char01 VALUE 'M',
            c_n TYPE char01 VALUE 'N',
            c_o TYPE char01 VALUE 'O',
            c_p TYPE char01 VALUE 'P',
            c_q TYPE char01 VALUE 'Q',
            c_r TYPE char01 VALUE 'R',
            c_s TYPE char01 VALUE 'S',
            c_t TYPE char01 VALUE 'T',
            c_u TYPE char01 VALUE 'U',
            c_v TYPE char01 VALUE 'V',
            c_w TYPE char01 VALUE 'W',
            c_x TYPE char01 VALUE 'X',
            c_y TYPE char01 VALUE 'Y',
            c_z TYPE char01 VALUE 'Z'.



    DEFINE _l_modi_cell.
      crf_data_changed->modify_cell( i_row_id    = ls_grp-row_id
                                     i_tabix     = ls_grp-tabix
                                     i_fieldname = &1
                                     i_value     = &2 ).
    END-OF-DEFINITION.
    DEFINE _l_event_handler.
      IF &1 IS NOT INITIAL.
        SET HANDLER &2 FOR arf_grid.
      ENDIF.
    END-OF-DEFINITION.
    DEFINE _l_add_button.
      IF &1 IS NOT INITIAL.
        APPEND VALUE #( function  = &2
                        icon      = &3
                        quickinfo = &4
                        butn_type = &5
                        disabled  = &6
                        text      = &7
                        checked   = &8 ) TO crf_object->mt_toolbar.
      ENDIF.
    END-OF-DEFINITION.
