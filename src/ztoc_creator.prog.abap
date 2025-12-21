*&---------------------------------------------------------------------*
*& Report ZTOC_CREATOR
*&---------------------------------------------------------------------*

REPORT ztoc_creator.

  INCLUDE zcreate_toc_s01.
  INCLUDE zcreate_toc_lcd.
  INCLUDE zcreate_toc_lcu.
  INCLUDE zcreate_toc_lci.

  START-OF-SELECTION.

    TRY.
      go_toc = NEW #( p_order ).
    CATCH cx_task_is_released INTO go_exception.
      go_exception->show_message( ).
    ENDTRY.

    IF go_toc IS NOT BOUND.
      RETURN.
    ENDIF.

    go_toc->create_transport_of_copies( ).
    MESSAGE go_toc->v_message_to_user TYPE 'I'.
