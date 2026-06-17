CLASS zcl_r2r_pir_registration DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES:
      BEGIN OF ty_approvers,
        userid  TYPE c LENGTH 12,
        emailid TYPE c LENGTH 241,
      END OF ty_approvers,
      BEGIN OF lty_approver,
        userid TYPE c LENGTH 12,
      END OF lty_approver,
      BEGIN OF ty_validate,
        FieldName TYPE c LENGTH 50,
        msgid     TYPE symsgid,
        msgno     TYPE symsgno,
        attr1     TYPE scx_attrname,
      END OF ty_validate,
      tt_approvers      TYPE TABLE OF ty_approvers,
      tt_apr            TYPE TABLE OF lty_approver,
      tt_keys_fun_imp   TYPE TABLE FOR FUNCTION IMPORT zr2r_pir_reg\\pirreg~getdefaultsforcreate,
      tt_result_fun     TYPE TABLE FOR FUNCTION RESULT zr2r_pir_reg\\pirreg~getdefaultsforcreate,
      tt_failed         TYPE RESPONSE FOR FAILED EARLY zr2r_pir_reg,
      tt_reported_late  TYPE RESPONSE FOR REPORTED LATE zr2r_pir_reg,
      tt_reported       TYPE RESPONSE FOR REPORTED EARLY zr2r_pir_reg,
      tt_key            TYPE TABLE FOR ACTION IMPORT zr2r_pir_reg\\pirreg~Approve,
      "tt_res            TYPE TABLE FOR ACTION RESULT zr2r_pir_reg\\pirreg~Approve,
      tt_ekey           TYPE TABLE FOR ACTION IMPORT zr2r_pir_reg\\pirreg~editpir,
      " tt_eres           TYPE TABLE FOR ACTION RESULT zr2r_pir_reg\\pirreg~editpir,
      tt_rkey           TYPE TABLE FOR ACTION IMPORT zr2r_pir_reg\\pirreg~reject,
      " tt_rres           TYPE TABLE FOR ACTION RESULT zr2r_pir_reg\\pirreg~reject,
      tt_aven           TYPE TABLE FOR ACTION IMPORT zr2r_pir_reg\\pirreg~RequestAdditionalDetail,
      " tt_ares           TYPE TABLE FOR ACTION RESULT zr2r_pir_reg\\pirreg~RequestAdditionalDetail,
      tt_mapped         TYPE RESPONSE FOR MAPPED EARLY zr2r_pir_reg,
      tt_body           TYPE TABLE OF string,
      tt_zr2r_pir_log_a TYPE TABLE OF zr2r_pir_log_a,
      tt_messasge       TYPE TABLE OF ty_validate.



    CLASS-METHODS modify
      IMPORTING im_data TYPE sysuuid_x16.
    CLASS-METHODS pircreatemmail
      IMPORTING im_result TYPE zr2r_pir_reg
                im_fpa    TYPE abap_boolean OPTIONAL
      RAISING   cx_abap_context_info_error.

    CLASS-METHODS send_mail
      IMPORTING im_subject   TYPE string
                im_mailbody  TYPE string
                it_approvers TYPE tt_approvers.

    CLASS-METHODS update_doa_hist
      IMPORTING im_projectid TYPE char10
                im_operation TYPE char1
                it_approvers TYPE tt_approvers.

    CLASS-METHODS approve
      IMPORTING it_keys     TYPE tt_key
      CHANGING  "ch_result   TYPE tt_res
                ch_mapped   TYPE tt_mapped
                ch_failed   TYPE tt_failed
                ch_reported TYPE tt_reported.

    CLASS-METHODS reject
      IMPORTING it_keys     TYPE tt_rkey
      CHANGING  "ch_result   TYPE tt_rres
                ch_mapped   TYPE tt_mapped
                ch_failed   TYPE tt_failed
                ch_reported TYPE tt_reported.

    CLASS-METHODS request_additional_info
      IMPORTING it_keys     TYPE tt_aven
      CHANGING " ch_result   TYPE tt_ares
                ch_mapped   TYPE tt_mapped
                ch_failed   TYPE tt_failed
                ch_reported TYPE tt_reported.

    CLASS-METHODS get_appover
      IMPORTING im_requested_for TYPE char12 OPTIONAL
                im_created_by    TYPE char12 OPTIONAL
                it_appr          TYPE tt_apr OPTIONAL
                im_result        TYPE zr2r_pir_reg OPTIONAL
                im_fpa           TYPE abap_boolean OPTIONAL
                im_co            TYPE abap_boolean OPTIONAL
      EXPORTING et_approver      TYPE tt_approvers.

    CLASS-METHODS change_logs
      IMPORTING iv_pir_uuid      TYPE sysuuid_x16
                iv_message       TYPE string
      RETURNING VALUE(rv_result) TYPE ZI_r2r_change_logs_PIR.

    CLASS-METHODS get_mail_body_with_vars
      IMPORTING iv_template_name TYPE string
                iv_projectid     TYPE char10 OPTIONAL
                iv_requestedfor  TYPE string OPTIONAL
                iv_wbs           TYPE char1 OPTIONAL
      RETURNING VALUE(rv_body)   TYPE string.

    CLASS-METHODS validate_mandatory_fields
      IMPORTING im_result   TYPE zr2r_pir_reg
      EXPORTING et_message  TYPE tt_messasge
                et_reported TYPE tt_reported_late.

    CLASS-METHODS default_values
      IMPORTING it_keys     TYPE tt_keys_fun_imp
      CHANGING  ch_result   TYPE tt_result_fun
                ch_failed   TYPE tt_failed
                ch_reported TYPE tt_reported.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_R2R_PIR_REGISTRATION IMPLEMENTATION.


  METHOD reject.
    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
      ENTITY pirreg
      ALL FIELDS WITH CORRESPONDING #( it_keys )
      RESULT DATA(lt_pir_requests).
    DATA(ls_data) = VALUE #( it_keys[ 1 ] OPTIONAL ).
    IF ls_data-%param-pop_up_msg IS NOT INITIAL.
      TRY.
          DATA(lo_log) = NEW zcl_r2r_pir_registration( ).
          " TODO: variable is assigned but never used (ABAP cleaner)
          DATA(lv_result) = lo_log->change_logs( iv_pir_uuid = ls_data-%key-Uuid
                                                 iv_message     = ls_data-%param-pop_up_msg ).
        CATCH cx_bali_runtime INTO DATA(lx_bali_error). " TODO: variable is assigned but never used (ABAP cleaner)
      ENDTRY.
    ENDIF.

    LOOP AT lt_pir_requests ASSIGNING FIELD-SYMBOL(<fs_pir_request>).
      <fs_pir_request>-status = '5'.

      MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
        ENTITY pirreg
        UPDATE FIELDS ( status context reject1  )
        WITH VALUE #( ( %tky = <fs_pir_request>-%tky status = <fs_pir_request>-status
               costatus = 1
                          fpstatus = 1
                          generalstatus = 1
                          statustext = 'Rejected'
         reject1 = ls_data-%param-pop_up_msg
          %control-costatus = if_abap_behv=>mk-on
                               %control-fpstatus = if_abap_behv=>mk-on
                               %control-generalstatus = if_abap_behv=>mk-on
                               %control-statustext = if_abap_behv=>mk-on
        context = 'Reject' ) ).

      DATA(lv_subject) = |PIR Request { <fs_pir_request>-projectid } - Rejected|.
      DATA : lt_approvers  TYPE tt_approvers.
      get_appover( EXPORTING im_requested_for = <fs_pir_request>-requestedfor im_fpa = abap_true IMPORTING et_approver = lt_approvers ).
      IF sy-mandt NE '080'.
        send_mail( EXPORTING im_subject = lv_subject
                             im_mailbody = get_mail_body_with_vars( 'rejected' )
                             it_approvers = lt_approvers ).
      ENDIF.
      DATA(ls_keys) = VALUE #( it_keys[ 1 ] OPTIONAL ).
      change_logs( EXPORTING
          iv_pir_uuid = <fs_pir_request>-uuid
          iv_message  = ls_keys-%param-pop_up_msg
           RECEIVING rv_result      = DATA(lv_result1) ).


      " APPEND VALUE #( %tky = <fs_pir_request>-%tky ) TO ch_result.
    ENDLOOP.
  ENDMETHOD.


  METHOD update_doa_hist.


    DATA : ls_pir_doa TYPE zr2r_pir_doa,
           lv_uname   TYPE uname.

    ls_pir_doa-pirno    = im_projectid.
    DO 7 TIMES VARYING lv_uname FROM ls_pir_doa-appr1 NEXT ls_pir_doa-appr2.
      DATA(lv_index) = sy-index.
      READ TABLE it_approvers INTO DATA(ls_approver) INDEX sy-index.
      IF sy-subrc EQ 0.
        lv_uname = ls_approver+02.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.

    ls_pir_doa-current_appr = ls_pir_doa-appr1.
    ls_pir_doa-frgsx+00(01) = 'S'.
    ls_pir_doa-frgsx+01(01) = lv_index.
    ls_pir_doa-erdat        = sy-datum.
    ls_pir_doa-ernam        = sy-uname.

    MODIFY zr2r_pir_doa FROM @ls_pir_doa.

  ENDMETHOD.


  METHOD request_additional_info.
    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
      ENTITY pirreg
      ALL FIELDS WITH CORRESPONDING #( it_keys )
      RESULT DATA(lt_pir_requests).
    DATA(ls_data) = VALUE #( it_keys[ 1 ] OPTIONAL ).
    IF ls_data-%param-pop_up_msg IS NOT INITIAL.
      TRY.
          DATA(lo_log) = NEW zcl_r2r_pir_registration( ).
          " TODO: variable is assigned but never used (ABAP cleaner)
          DATA(lv_result) = lo_log->change_logs( iv_pir_uuid = ls_data-%key-Uuid
                                                 iv_message     = ls_data-%param-pop_up_msg ).
        CATCH cx_bali_runtime INTO DATA(lx_bali_error). " TODO: variable is assigned but never used (ABAP cleaner)
      ENDTRY.
    ENDIF.
    LOOP AT lt_pir_requests ASSIGNING FIELD-SYMBOL(<fs_pir_req>).
      " <fs_pir_req>-status = '7'. " Status for 'Additional Info Required'

      DATA : lv_subject   TYPE string,
             lv_body      TYPE string,
             lt_approvers TYPE tt_approvers.

      " Determine recipient based on original status
      CASE <fs_pir_req>-status. " Note: This should use the original status before the update to determine recipient
        WHEN '2'. " Sent from FPA Reviewer to Requester
          " add requested infor pop up content
          get_appover( EXPORTING im_requested_for = <fs_pir_req>-requestedfor IMPORTING et_approver = lt_approvers ).
          lv_subject = |PIR Request { <fs_pir_req>-projectid } - Additional Information Required|.
          lv_body    = get_mail_body_with_vars( 'additional_info' ).
        WHEN '3' OR '4'. " Sent from FPA Reviewer or Controlling Approver
          get_appover( EXPORTING im_requested_for = <fs_pir_req>-fpreviewer IMPORTING et_approver = lt_approvers ).
          lv_subject = |PIR Request { <fs_pir_req>-projectid } - Additional Information Required|.
          lv_body    = get_mail_body_with_vars( 'additional_info' ).
        WHEN OTHERS.
          get_appover( EXPORTING im_requested_for = <fs_pir_req>-requestedfor IMPORTING et_approver = lt_approvers ).
          lv_subject = |PIR Request { <fs_pir_req>-projectid } - Additional Information Required|.
          lv_body    = get_mail_body_with_vars( 'additional_info' ).
      ENDCASE.

      " Update entity and report
*      MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
*        ENTITY pirreg
*        UPDATE FIELDS ( status )
*        WITH VALUE #( ( %tky = <fs_pir_req>-%tky status = <fs_pir_req>-status ) ).

      " Log and send email after all logic is executed

      DATA(ls_keys) = VALUE #( it_keys[ 1 ] OPTIONAL ).
      change_logs( EXPORTING
          iv_pir_uuid = <fs_pir_req>-uuid
          iv_message  = ls_keys-%param-pop_up_msg
           RECEIVING
                                                                                    rv_result      = DATA(lv_result1) ).
      IF lt_approvers IS NOT INITIAL.
        CONCATENATE lv_body ls_data-%param-pop_up_msg INTO lv_body.
        IF sy-mandt NE '080'.
          send_mail( EXPORTING im_subject = lv_subject im_mailbody = lv_body it_approvers = lt_approvers ).
        ENDIF.
      ENDIF.
      "    APPEND VALUE #( %tky = <fs_pir_req>-%tky ) TO ch_result.
    ENDLOOP.
  ENDMETHOD.


  METHOD get_appover.
    TYPES : tt_userid TYPE TABLE OF char12.
    DATA: lt_userids TYPE TABLE OF char12.

    IF im_requested_for IS NOT INITIAL.
      APPEND im_requested_for TO lt_userids.
    ENDIF.

    IF im_created_by IS NOT INITIAL.
      APPEND im_created_by TO lt_userids.
    ENDIF.

    IF it_appr IS NOT INITIAL.
      lt_userids = VALUE #( BASE lt_userids FOR ls_appr IN it_appr ( ls_appr-userid ) ).
    ENDIF.

    IF im_result IS NOT INITIAL AND im_fpa = abap_true.
      SELECT SINGLE zzfpa1, zzfpa2, zzfpa3, zzfpa4, zzfpa5, zzfpa6
        FROM zr2r_pir_review
        WHERE zzdepartment = @im_result-Department
        AND zzteam = @im_result-Team
        INTO @DATA(ls_approvers_fpa).

      lt_userids = VALUE #( BASE lt_userids
          ( ls_approvers_fpa-zzfpa1 )
          ( ls_approvers_fpa-zzfpa2 )
          ( ls_approvers_fpa-zzfpa3 )
          ( ls_approvers_fpa-zzfpa4 )
          ( ls_approvers_fpa-zzfpa5 )
          ( ls_approvers_fpa-zzfpa6 )
        ) .
    ENDIF.

    IF im_result IS NOT INITIAL AND im_co = abap_true.
      SELECT SINGLE zzcontroling1,zzcontroling2,zzcontroling3,zzcontroling4,zzcontroling5,zzcontroling6
        FROM zr2r_pir_review
        WHERE zzdepartment = @im_result-Department
        AND zzteam = @im_result-Team
        INTO @DATA(ls_approvers_co).

      lt_userids = VALUE #( BASE lt_userids
          ( ls_approvers_co-zzcontroling1 )
          ( ls_approvers_co-zzcontroling2 )
          ( ls_approvers_co-zzcontroling3 )
          ( ls_approvers_co-zzcontroling4 )
          ( ls_approvers_co-zzcontroling5 )
          ( ls_approvers_co-zzcontroling6 )
        ) .
    ENDIF.

    IF lt_userids IS NOT INITIAL.
      SELECT userid, defaultemailaddress
        FROM i_businessuservh
        FOR ALL ENTRIES IN @lt_userids
        WHERE userid = @lt_userids-table_line
        INTO TABLE @DATA(lt_businessuser).

      et_approver = VALUE #( FOR ls_businessuser IN lt_businessuser
                             ( userid  = ls_businessuser-userid
                               emailid = ls_businessuser-defaultemailaddress ) ).
    ENDIF.
  ENDMETHOD.


  METHOD pircreatemmail.
    DATA: ls_fpa TYPE abap_boolean.
    IF im_fpa IS NOT INITIAL.
      ls_fpa = abap_true.
    ENDIF.

    get_appover( EXPORTING im_result = im_result im_fpa = ls_fpa IMPORTING et_approver = DATA(lt_approvers) ).
    IF lines( lt_approvers ) IS INITIAL.
      RETURN.
    ENDIF.
    IF im_result-WBSElement IS NOT INITIAL.
      DATA(lv_fl) = 'X'.
    ENDIF.
    DATA(lv_subject) = |Project Intitation Request: Approve request for { im_result-projectid }|.
    DATA(lv_mailbody) = get_mail_body_with_vars( iv_template_name = 'pir_created'
                                                  iv_projectid = im_result-projectid
                                                  iv_wbs = lv_fl ).
    DATA : lv_amount TYPE char30.
    DATA : lv_am TYPE char10.
    lv_am = im_result-BudgetAmount.
    CONCATENATE  lv_am   im_result-Currency INTO lv_amount.
    REPLACE ALL OCCURRENCES OF '&TICKET&' IN lv_mailbody WITH im_result-projectid.
    REPLACE ALL OCCURRENCES OF '&TYPE&' IN lv_mailbody WITH im_result-ProjectText.
    REPLACE ALL OCCURRENCES OF '&DEPARTMENT&' IN lv_mailbody WITH im_result-DeptDesc.
    REPLACE ALL OCCURRENCES OF '&TEAM&' IN lv_mailbody WITH im_result-TeamdESC.
    REPLACE ALL OCCURRENCES OF '&AMOUNT&' IN lv_mailbody WITH lv_amount.
    REPLACE ALL OCCURRENCES OF '&ENTITY&' IN lv_mailbody WITH im_result-Entity.
    REPLACE ALL OCCURRENCES OF '&PRJNAME&' IN lv_mailbody WITH im_result-ProjectName.
    REPLACE ALL OCCURRENCES OF '&WBS&' IN lv_mailbody WITH im_result-WBSElement.
    DATA(lv_uuid_hyphenated) = to_lower(
            xco_cp=>uuid( im_result-uuid )->as( io_format = xco_cp_uuid=>format->c36 )->value ).

    REPLACE ALL OCCURRENCES OF '&AMOUNT' IN lv_mailbody WITH |<a href=https://my424296.s4hana.cloud.sap/ui#zs2pmangsupreq-manage&/ZC_R2R_PIR_Registration(pirUuid={ lv_uuid_hyphenated },IsActiveEntity=true)> Review Request </a>|.
    IF sy-mandt NE '080'.
      send_mail( EXPORTING im_subject = lv_subject im_mailbody = lv_mailbody it_approvers = lt_approvers ).
    ENDIF.
  ENDMETHOD.


  METHOD change_logs.
    DATA(lv_message) = iv_message.
    DATA(lo_log) = cl_bali_log=>create( ).
    DATA(lo_header) = cl_bali_header_setter=>create(
        object      = 'ZR2R_PIR_REG_LOG'
        subobject   = 'ZR2R_PIR_SUB_LOG'
        external_id = |{ iv_pir_uuid }|
    ).
    lo_log->set_header( lo_header ).
    DATA(lo_free) = cl_bali_free_text_setter=>create(
        severity = if_bali_constants=>c_severity_information
        text     = | { lv_message }|
    ).
    lo_log->add_item( lo_free ).
    cl_bali_log_db=>get_instance( )->save_log( lo_log ).
  ENDMETHOD.


  METHOD default_values.
    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
      ENTITY pirreg
      ALL FIELDS WITH CORRESPONDING #( it_keys )
      RESULT DATA(lt_result)
      FAILED ch_failed
      REPORTED ch_reported.

    lt_result[] = VALUE #(
      BASE lt_result
      ( projecttype               = '00'
        partofexistingproject     = ''
        customerrelated           = ''
        assettouched              = ''
        codetext                  = ''
        vminvolved                = ''
        ticketcreateddate         = sy-datum ) ).

    ch_result = VALUE #(
      FOR ls_result IN lt_result
      ( %cid   = it_keys[ 1 ]-%cid
        %param = CORRESPONDING #( ls_result ) )
    ).
  ENDMETHOD.


  METHOD approve.
    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
      ENTITY pirreg
      ALL FIELDS WITH CORRESPONDING #( it_keys )
      RESULT DATA(lt_pir_requests).
    DATA(ls_data) = VALUE #( it_keys[ 1 ] OPTIONAL ).
    IF ls_data-%param-pop_up_msg IS NOT INITIAL.
      TRY.
          DATA(lo_log) = NEW zcl_r2r_pir_registration( ).
          " TODO: variable is assigned but never used (ABAP cleaner)
          DATA(lv_result) = lo_log->change_logs( iv_pir_uuid = ls_data-%key-Uuid
                                                 iv_message     = ls_data-%param-pop_up_msg ).
        CATCH cx_bali_runtime INTO DATA(lx_bali_error). " TODO: variable is assigned but never used (ABAP cleaner)
      ENDTRY.
    ENDIF.
    LOOP AT lt_pir_requests ASSIGNING FIELD-SYMBOL(<fs_pir_request>).
      DATA: lv_subject   TYPE string,
            lt_approvers TYPE tt_approvers,
            ls_body      TYPE string,
            ls_pir       TYPE zr2r_pir_reg.
      "     ls_keys      TYPE tt_key.

      DATA(ls_keys) = VALUE #( it_keys[ 1 ] OPTIONAL ).
      ls_pir = CORRESPONDING #( <fs_pir_request> ).
      CASE <fs_pir_request>-status.
        WHEN '2'. " Pending Submission -> Pending Controlling Approval
          DATA(is_lifecycle_x) = COND #( WHEN <fs_pir_request>-lifecycle = 'X' THEN abap_true ELSE abap_false ).

          <fs_pir_request>-status = COND #( WHEN is_lifecycle_x = 'X' THEN '3' ELSE '4' ).
          IF <fs_pir_request>-status = '4'.
            <fs_pir_request>-Controling = 'X'.
            <fs_pir_request>-FPReviewer = sy-uname.

            lv_subject = |PIR Request { <fs_pir_request>-projectid } - Pending Controlling Approval|.
            SELECT * FROM zr2r_pir_review WHERE zzdepartment = @<fs_pir_request>-Department AND zzteam = @<fs_pir_request>-Team INTO TABLE @DATA(lt_approvers_data) .
            get_appover( EXPORTING im_result = ls_pir im_fpa = abap_false im_co = abap_true
            IMPORTING et_approver = lt_approvers ).
            IF sy-mandt NE '080'.
              send_mail( im_subject = lv_subject
     im_mailbody = get_mail_body_with_vars( 'cont_appr' )
      it_approvers = lt_approvers ).
            ENDIF.
            MODIFY ENTITIES OF ZR2r_pir_reg IN LOCAL MODE
                         ENTITY pirreg
                         UPDATE FIELDS ( Controling FPReviewer Status approver4 costatus fpstatus generalstatus statustext )
                         WITH VALUE #( FOR key IN it_keys
                                       ( %tky            = key-%tky
                                       controling   = 'X'
                                       FPReviewer = sy-uname
                                          costatus = 1
                                      fpstatus = 1
                                      generalstatus = 3
                                      statustext = 'Pending CO Review'
                                       approver3 = ls_data-%param-pop_up_msg
                                         status          = <fs_pir_request>-status
                                         %control-Status = if_abap_behv=>mk-on
                                           %control-approver3 = if_abap_behv=>mk-on
                                                                          %control-costatus = if_abap_behv=>mk-on
                                           %control-fpstatus = if_abap_behv=>mk-on
                                           %control-generalstatus = if_abap_behv=>mk-on
                                           %control-statustext = if_abap_behv=>mk-on ) )
                         FAILED ch_failed
                         REPORTED ch_reported.

          ELSE.
            <fs_pir_request>-Controling = 'X'.
            <fs_pir_request>-FPReviewer = sy-uname.
            <fs_pir_request>-status = '3'.


            lv_subject = |PIR Request { <fs_pir_request>-projectid } - Pending FPA Approval|.
*      ***GET DOD Approver list not from review
            SELECT * FROM zr2r_pir_review WHERE zzdepartment = @<fs_pir_request>-Department AND zzteam = @<fs_pir_request>-Team INTO TABLE @lt_approvers_data .
            get_appover( EXPORTING im_result = ls_pir im_fpa = 'X' im_co = abap_false
            IMPORTING et_approver = lt_approvers ).
*update_doa_hist( EXPORTING im_projectid      = <fs_pir_request>-projectid
*                                                im_operation  = ' '
*                                                it_approvers   = lt_approvers_data ).

*         *Update DOA
            IF sy-mandt NE '080'.
              send_mail( im_subject = lv_subject
     im_mailbody = get_mail_body_with_vars( 'fpa_appr' )
      it_approvers = lt_approvers ).
            ENDIF.
            MODIFY ENTITIES OF ZR2r_pir_reg IN LOCAL MODE
                     ENTITY pirreg
                     UPDATE FIELDS ( Controling FPReviewer Status approver3 costatus fpstatus generalstatus statustext )
                     WITH VALUE #( FOR key IN it_keys
                                   ( %tky            = key-%tky
                                   controling   = 'X'
                                   FPReviewer = sy-uname
                                      costatus = 1
                                  fpstatus = 3
                                  generalstatus = 1
                                  statustext = 'Pending FPA Review'
                                    approver2 = ls_data-%param-pop_up_msg
                                     status          = <fs_pir_request>-status
                                     %control-Status = if_abap_behv=>mk-on
                                       %control-approver2 = if_abap_behv=>mk-on
                                       %control-costatus = if_abap_behv=>mk-on
                                       %control-fpstatus = if_abap_behv=>mk-on
                                       %control-generalstatus = if_abap_behv=>mk-on
                                       %control-statustext = if_abap_behv=>mk-on
                                     ) )
                     FAILED ch_failed
                     REPORTED ch_reported.
          ENDIF.



        WHEN '3'. " Pending Controlling Approval -> Pending FPA Approval
          TYPES : BEGIN OF lty_approver,
                    approver TYPE uname,
                  END OF lty_approver.
          DATA :lt_approver           TYPE STANDARD TABLE OF lty_approver.
          <fs_pir_request>-status = '4'.
          DATA(lv_current_appr) = <fs_pir_request>-fpreviewer. " Assuming FPA Reviewer is the current approver for simplicity

          SELECT SINGLE * FROM zr2r_pir_doa
                                  WHERE pirno = @<fs_pir_request>-projectid INTO  @DATA(ls_approvers).
          IF sy-subrc EQ 0.
            APPEND VALUE #( approver = ls_approvers-appr1 ) TO lt_approver.
            APPEND VALUE #( approver = ls_approvers-appr2 ) TO lt_approver.
            APPEND VALUE #( approver = ls_approvers-appr3 ) TO lt_approver.
            APPEND VALUE #( approver = ls_approvers-appr4 ) TO lt_approver.
            APPEND VALUE #( approver = ls_approvers-appr5 ) TO lt_approver.
            APPEND VALUE #( approver = ls_approvers-appr6 ) TO lt_approver.
            APPEND VALUE #( approver = ls_approvers-appr7 ) TO lt_approver.
            APPEND VALUE #( approver = ls_approvers-vmpus ) TO lt_approver.
            DELETE lt_approver WHERE approver IS INITIAL.

            DATA(lv_releasestate)   = ls_approvers-releasestate && 'X'.
            READ TABLE lt_approver TRANSPORTING NO FIELDS
              WITH KEY approver = ls_approvers-current_appr.      "ls_review_entity-reviewer.
            IF sy-subrc EQ 0.
              DATA(lv_tabix) = sy-tabix.
              ADD 1 TO lv_tabix.
              READ TABLE lt_approver INTO DATA(ls_approver) INDEX lv_tabix.
              IF sy-subrc EQ 0.
                UPDATE zr2r_pir_doa SET   current_appr = @ls_approver-approver,
                                         releasestate = @lv_releasestate
                                   WHERE pirno        = @<fs_pir_request>-projectid.
                " This logic is complex and should be reviewed for clarity.
                " For a refactoring, it is better to have a clear state machine.
                " The direct DB updates are a major issue here.
                " Use modify entities instead for full RAP integration.

                get_appover( EXPORTING im_requested_for = ls_approver-approver IMPORTING et_approver = lt_approvers ).
                lv_subject = |PIR Request { <fs_pir_request>-projectid } - Pending for Approval|.
                IF sy-mandt NE '080'.
                  send_mail( im_subject = lv_subject im_mailbody = get_mail_body_with_vars( 'cont_appr' ) it_approvers = lt_approvers ).
                ENDIF.
              ELSE.

                UPDATE zr2r_pir_details SET   zzstatus     = '4'
                                                                  WHERE zzproj_id    = @<fs_pir_request>-projectid.
                IF sy-subrc IS INITIAL.
                  lv_subject = |PIR Request { <fs_pir_request>-projectid } - Pending Controlling Approval|.
                  SELECT * FROM zr2r_pir_review WHERE zzdepartment = @<fs_pir_request>-Department AND zzteam = @<fs_pir_request>-Team INTO TABLE @lt_approvers_data .
                  get_appover( EXPORTING im_result = ls_pir im_fpa = abap_false im_co = abap_true
                  IMPORTING et_approver = lt_approvers ).
                  IF sy-mandt NE '080'.
                    send_mail( im_subject = lv_subject
           im_mailbody = get_mail_body_with_vars( 'cont_appr' )
            it_approvers = lt_approvers ).
                  ENDIF.
                ENDIF.
                UPDATE zr2r_pir_doa     SET   current_appr = @space,
                                                                        releasestate = @lv_releasestate,
                                                                        status       = @abap_true
                                                                  WHERE pirno        = @<fs_pir_request>-projectid.
              ENDIF.
            ENDIF.
            MODIFY ENTITIES OF ZR2r_pir_reg IN LOCAL MODE
             ENTITY pirreg
             UPDATE FIELDS (  Status  approver4 costatus fpstatus generalstatus statustext )
             WITH VALUE #( FOR key IN it_keys
                           ( %tky            = key-%tky
                             status          = <fs_pir_request>-status
                                 costatus = 1
                          fpstatus = 1
                          generalstatus = 3
                          statustext = 'Pending CO Review'
                              approver3 = ls_data-%param-pop_up_msg
                             %control-Status = if_abap_behv=>mk-on
                             %control-approver3 = if_abap_behv=>mk-on
                             %control-fpstatus = if_abap_behv=>mk-on
                             %control-costatus = if_abap_behv=>mk-on
                             %control-generalstatus = if_abap_behv=>mk-on
                             %control-statustext = if_abap_behv=>mk-on
                              ) )
             FAILED ch_failed
             REPORTED ch_reported.
          ENDIF.
        WHEN '4'. " Pending FPA Approval -> Approved (Final Status)
          <fs_pir_request>-status = '7'.
          get_appover( EXPORTING im_requested_for = <fs_pir_request>-requestedfor im_fpa = abap_true IMPORTING et_approver = lt_approvers ).
          lv_subject = |PIR Request { <fs_pir_request>-projectid } - Final Approval|.
          IF sy-mandt NE '080'.
            send_mail( im_subject = lv_subject im_mailbody = get_mail_body_with_vars( 'final_appr' ) it_approvers = lt_approvers ).
          ENDIF.
          MODIFY ENTITIES OF ZR2r_pir_reg IN LOCAL MODE
                       ENTITY pirreg
                       UPDATE FIELDS (  Status context approver4 costatus generalstatus fpstatus statustext )
                       WITH VALUE #( FOR key IN it_keys
                                     ( %tky            = key-%tky
                                       status          = <fs_pir_request>-status
                                       context        = 'Approve'
                                              costatus = 1
                                    fpstatus = 1
                                    generalstatus = 1
                                    statustext = 'Compelted'
                                        approver4 = ls_data-%param-pop_up_msg
                                       %control-Status = if_abap_behv=>mk-on
                                        %control-context = if_abap_behv=>mk-on
                                        %control-approver4 = if_abap_behv=>mk-on
                                         %control-costatus = if_abap_behv=>mk-on
                                         %control-fpstatus = if_abap_behv=>mk-on
                                         %control-generalstatus = if_abap_behv=>mk-on
                                         %control-statustext = if_abap_behv=>mk-on  ) )
                       FAILED ch_failed
                       REPORTED ch_reported.
        WHEN OTHERS.
          " Handle invalid status transitions
          "RAISE "SHORTDUMP. " Or return a failed message to the user
      ENDCASE.



      " Update the entity and report back to the framework

      " Log the change once after the status is updated
      NEW zcl_r2r_pir_registration( )->change_logs(
          iv_pir_uuid = <fs_pir_request>-uuid
          iv_message  = ls_keys-%param-pop_up_msg
      ).

      "  APPEND VALUE #( %tky = <fs_pir_request>-%tky ) TO ch_result.
    ENDLOOP.
  ENDMETHOD.


  METHOD get_mail_body_with_vars.
    DATA: lv_body TYPE string.

    CASE iv_template_name.
      WHEN 'cont_appr'.
        lv_body = |<p>Dear Controlling Approver,</p><p>A new Project Initiation Request requires your approval.</p>|.
      WHEN 'fpa_appr'.
        lv_body = |<p>Dear FPA Approver,</p><p>A Project Initiation Request has been approved by Controlling and now requires your approval.</p>|.
      WHEN 'final_appr'.
        lv_body = |<p>Dear { iv_requestedfor },</p><p>Your Project Initiation Request has been fully approved.</p>|.
      WHEN 'additional_info'.
        lv_body = |<p>Dear { iv_requestedfor },</p><p>Additional information is required for your Project Initiation Request. Please review the comments in the Fiori app.</p>|.
      WHEN 'rejected'.
        lv_body = |<p>Dear { iv_requestedfor },</p><p>Your Project Initiation Request has been rejected. Please review the comments in the Fiori app.</p>|.
      WHEN 'pir_created'.
        DATA(lv_personfullname) = cl_abap_context_info=>get_user_formatted_name( iv_buser = sy-uname ).
        DATA(lv_date) = |{ sy-datum+6(2) }.{ sy-datum+4(2) }.{ sy-datum+0(4) }|.
        lv_body = |<p>Dear FPA Reviewer,</p><p>Request to approve { iv_projectid } created by { lv_personfullname } on { lv_date } date.</p>|.
        "<p>Click here to Review & approve the request.</p><p><a href='#'> Review Request </a></p>|.

        DATA: lv_details_table TYPE string.
        lv_details_table = |<table style="border-collapse: collapse;"><tbody><tr><td style="border: 1px solid black; padding: 5px;">Ticket Number</td><td style="border: 1px solid black; padding: 5px;">&TICKET&</td></tr>|
              && |<tr><td style="border: 1px solid black; padding: 5px;"> Requestedfor </td><td style="border: 1px solid black; padding: 5px;">&REQUESTEDFOR&</td></tr>|
              && |<tr><td style="border: 1px solid black; padding: 5px;">Department</td><td style="border: 1px solid black; padding: 5px;">&DEPARTMENT&</td></tr>|
              && |<tr><td style="border: 1px solid black; padding: 5px;">Type</td><td style="border: 1px solid black; padding: 5px;">&TYPE&</td></tr>|.
        IF iv_wbs IS NOT INITIAL.
          CONCATENATE lv_details_table '|<tr><td style="border: 1px solid black; padding: 5px;">WBS Element</td><td style="border: 1px solid black; padding: 5px;">&WBS&</td></tr>|'  INTO lv_details_table.
        ENDIF.
        lv_details_table = lv_details_table &&  |<tr><td style="border: 1px solid black; padding: 5px;">Entity</td><td style="border: 1px solid black; padding: 5px;">&ENTITY&</td></tr>|
             && |<tr><td style="border: 1px solid black; padding: 5px;">Project Name</td><td style="border: 1px solid black; padding: 5px;">&PRJNAME&</td></tr>|
             && |<tr><td style="border: 1px solid black; padding: 5px;">Amount</td><td style="border: 1px solid black; padding: 5px;">&AMOUNT&</td></tr></tbody></table>|
       && |<tr><td style="border: 1px solid black; padding: 5px;">Amount</td><td style="border: 1px solid black; padding: 5px;">&TEAM&</td></tr></tbody></table>|.

        " Append the details table and the review link to the body.
        lv_body = lv_body && lv_details_table && |<br><p>Click here to see the requested item: <a href="&LINK&">Link</a></p>|.

      WHEN OTHERS.
        " Default body if template name is not recognized
        lv_body = |<p>Dear user,</p><p>A PIR has been updated. Please check the Fiori app.</p>|.
    ENDCASE.

    rv_body = |<!DOCTYPE html><html><body>{ lv_body }</body></html>|.
  ENDMETHOD.


  METHOD modify.
    DATA : ls_data1 TYPE zr2r_pir_details.
    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
             ENTITY Pirreg
             ALL FIELDS WITH VALUE #( ( uuid = im_data ) )
         RESULT DATA(lt_pir_requests).
    DATA(ls_data) = VALUE #( lt_pir_requests[ 1 ] OPTIONAL ).

    UPDATE zr2r_pir_details
            SET
              zzstatus = '2'
            WHERE
              piruuid = @im_data AND
              zzproj_id = @ls_data-ProjectID.
  ENDMETHOD.


  METHOD send_mail.
    DATA(lo_mail) = cl_bcs_mail_message=>create_instance( ).
    lo_mail->set_sender( 'fiori-PIR@ses.com' ).

    LOOP AT it_approvers INTO DATA(ls_approver).
      lo_mail->add_recipient( iv_address = CONV #( ls_approver-emailid )
 iv_copy = cl_bcs_mail_message=>to ).
    ENDLOOP.

    lo_mail->set_subject( CONV #( im_subject ) ).
    lo_mail->set_main( cl_bcs_mail_textpart=>create_instance( iv_content = im_mailbody iv_content_type = 'text/html' ) ).
    lo_mail->send( ).
  ENDMETHOD.


  METHOD validate_mandatory_fields.
    IF im_result-requestedfor IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'RequestedFor'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '025' ) ).
    ENDIF.

    IF im_result-entity IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'Entity'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '002' ) ).
    ENDIF.

    IF im_result-team IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'Team'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '003' ) ).
    ENDIF.

    IF im_result-department IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'Department'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '004' ) ).
    ENDIF.

    IF im_result-projecttype IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'ProjectType'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '005' ) ).
    ENDIF.

    IF im_result-projectname IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'ProjectName'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '006' ) ).
    ENDIF.

    IF im_result-projectmanager IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'ProjectManager'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '007' ) ).
    ENDIF.

    IF im_result-secondapprover IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'SecondApprover'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '008' ) ).
    ENDIF.

    IF im_result-projectdescription IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'ProjectDescription'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '009' ) ).
    ENDIF.

    IF im_result-ticketcreateddate IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'TicketCreatedDate'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '010' ) ).
    ENDIF.

    IF im_result-expectedinservicedate IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'ExpectedInServiceDate'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '011' ) ).
    ENDIF.
    IF im_result-expectedinservicedate IS NOT INITIAL AND im_result-expectedinservicedate LE im_result-TicketCreatedDate.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'ExpectedInServiceDate'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '032' ) ).
    ENDIF.
    IF im_result-budgincl IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'BudgIncl'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '012' ) ).
    ENDIF.

    IF im_result-wbselement IS INITIAL AND im_result-partofexistingproject = 'X'.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'WBSElement'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '014' ) ).
    ENDIF.

    IF im_result-projecttype = '01' AND im_result-assettouched IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'AssetTouched'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '016' ) ).
    ENDIF.
    IF im_result-assettouched IS NOT INITIAL AND im_result-assettouched = 'N'.
      IF im_result-vminvolved IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'VmInvolved'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '016' ) ).
      ENDIF.

      IF im_result-saas IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'SAAS'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '020' ) ).
      ENDIF.

      IF im_result-projectoutcome IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'ProjectOutcome'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '013' ) ).
      ENDIF.

      IF im_result-codeby IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'CodeBy'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '021' ) ).
      ENDIF.

    ENDIF.

    IF im_result-vminvolved IS NOT INITIAL AND im_result-usagespan = 'X'.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'UsageSpan'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '019' ) ).
    ENDIF.
    IF im_result-codeby IS NOT INITIAL AND im_result-codetext IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'CodeText'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '022' ) ).
    ENDIF.

    IF im_result-assettouched IS NOT INITIAL AND im_result-assettouched = 'X'.
      IF im_result-assemblylocno IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'AssemblyLocNo'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '018' ) ).
      ENDIF.
      IF im_result-projectoutcome IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'ProjectOutcome'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '013' ) ).
      ENDIF.
      IF im_result-vminvolved IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'VMInvolved'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '015' ) ).
      ENDIF.
      IF im_result-vminvolved = 'X'  AND im_result-usagespan IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'UsageSpan'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '019' ) ).
      ENDIF.
      IF im_result-assemblyloc IS INITIAL.
        et_message[] = VALUE #( BASE et_message
                                ( fieldname = 'AssemblyLoc'
                                  msgid     = 'ZR2R_PIR_MSG'
                                  msgno     = '017' ) ).
      ENDIF.
    ENDIF.

    IF im_result-budgetamount IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'BudgetAmount'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '025' ) ).
    ENDIF.
    IF im_result-budgetamount IS NOT INITIAL AND im_result-currency IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'Currency'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '026' ) ).
    ENDIF.
    IF im_result-customerrelated = 'X' AND im_result-ExstTN IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'ExstTN'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '027' ) ).
    ENDIF.
    IF im_result-customerrelated = 'X' AND im_result-PreSales IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'PreSales'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '028' ) ).
    ENDIF.
    IF im_result-customerrelated = 'X' AND im_result-ExstTN IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'CustContSign'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '029' ) ).
    ENDIF.

    IF im_result-customerrelated = 'X' AND im_result-exsttn = 'X' AND im_result-sestn IS INITIAL.
      et_message[] = VALUE #( BASE et_message
                              ( fieldname = 'SesTN'
                                msgid     = 'ZR2R_PIR_MSG'
                                msgno     = '030' ) ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
