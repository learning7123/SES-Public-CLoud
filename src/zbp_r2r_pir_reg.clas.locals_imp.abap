*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lhc_zr_r2r_pir_reg DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys   REQUEST requested_authorizations FOR pirreg
      RESULT    result.
    METHODS getrequestid FOR DETERMINE ON SAVE
      IMPORTING keys FOR pirreg~getrequestid.

    METHODS validate_mandatory_field FOR VALIDATE ON SAVE
      IMPORTING keys FOR pirreg~validate_mandatory_field.
    METHODS set_dept_team_desc FOR DETERMINE ON SAVE
      IMPORTING keys FOR pirreg~set_dept_team_desc.

    METHODS setVisiblity FOR DETERMINE ON MODIFY
      IMPORTING keys FOR pirreg~setVisibility.
    METHODS GetDefaultForCreate FOR READ
      IMPORTING keys FOR FUNCTION pirreg~GetDefaultsForCreate RESULT result.
    METHODS approve FOR MODIFY
      IMPORTING keys   FOR ACTION PIRreg~approve.
*      RESULT    result.
    METHODS RequestAdditionalDetail FOR MODIFY
      IMPORTING keys   FOR ACTION PIRreg~RequestAdditionalDetail.
      "RESULT    result.
*         METHODS editPIR FOR MODIFY
*      IMPORTING keys   FOR ACTION PIRreg~editpir
*      RESULT    result.
    METHODS Reject FOR MODIFY
      IMPORTING keys   FOR ACTION PIRreg~Reject.
      "RESULT    result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR pirreg RESULT result.
 methods update_precheck for precheck importing entities for update pirreg.
"methods create_precheck for precheck importing entities for create pirreg.

ENDCLASS.


CLASS lhc_zr_r2r_pir_reg IMPLEMENTATION.
  METHOD get_instance_authorizations.
    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
      APPEND VALUE #(
        %tky    = <ls_key>-%tky
        %update = if_abap_behv=>auth-allowed
        %delete = if_abap_behv=>auth-allowed
      ) TO result.
    ENDLOOP.
  ENDMETHOD.


  METHOD approve.
    " Reading entities of Manage supplier request/ Manage supplier Registration app
    " Calling Approve method of auxiliary class
    NEW zcl_r2r_pir_registration( )->approve( EXPORTING it_keys     = keys
                                                 CHANGING  "ch_result   = result
                                                           ch_mapped   = mapped
                                                           ch_failed   = failed
                                                           ch_reported = reported ).

*     APPEND VALUE #( %tky             = result[ 1 ]-%tky
*                     %element-step    = if_abap_behv=>mk-on
*                     %action-approve  = if_abap_behv=>mk-on )
*           TO reported-VendorRequest.
  ENDMETHOD.

* Method RequestAdditonaldetail is called when action button Request
* additional detail is selected
  METHOD requestadditionaldetail.
*   Reading entities of Manage supplier request/ Manage supplier Registration app
*   Calling Approve method of auxiliary class
    NEW zcl_r2r_pir_registration( )->request_additional_info( EXPORTING  it_keys     = keys
                                                  CHANGING  "ch_result   = result
                                                            ch_mapped   = mapped
                                                            ch_failed   = failed
                                                            ch_reported = reported ).

  ENDMETHOD.


*    METHOD editPIR.
**   Reading entities of Manage supplier request/ Manage supplier Registration app
**   Calling Approve method of auxiliary class
*    NEW zcl_r2r_pir_registration( )->editPIR( EXPORTING  it_keys     = keys
*                                                  CHANGING  ch_result   = result
*                                                            ch_mapped   = mapped
*                                                            ch_failed   = failed
*                                                            ch_reported = reported ).
*
*  ENDMETHOD.
  METHOD reject.
*   Reading entities of Manage supplier request/ Manage supplier Registration app
*   Calling Approve method of auxiliary class
    NEW zcl_r2r_pir_registration( )->reject( EXPORTING  it_keys     = keys
                                                  CHANGING  "ch_result   = result
                                                            ch_mapped   = mapped
                                                            ch_failed   = failed
                                                            ch_reported = reported ).

  ENDMETHOD.
  METHOD get_instance_features.
*    DATA lv_primaryClass TYPE n length 2.

    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
         ENTITY pirreg
         ALL FIELDS
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_result).


    IF line_Exists( lt_result[ 1 ] ).
      DATA(ls_result1) = lt_result[ 1 ].
    ENDIF.

    IF ls_result1-status GE '2' ."AND ls_result1-Status <> '4'.

      DATA(lv_userid) = cl_abap_context_info=>get_user_technical_name( ).
      result = VALUE #( FOR LS_result IN lt_result
                               ( %tky                             = ls_result-%tky

                                 %action-Approve                  = if_abap_behv=>fc-o-enabled
                                 %action-RequestAdditionalDetail  = if_abap_behv=>fc-o-enabled
                                 %action-reject = if_abap_behv=>fc-o-enabled ) ).

    ELSE.
      result = VALUE #( FOR LS_result IN lt_result
                        ( %tky                             = ls_result-%tky

                          %action-Approve                  = if_abap_behv=>fc-o-disabled
                          %action-RequestAdditionalDetail  = if_abap_behv=>fc-o-disabled
                          %action-reject = if_abap_behv=>fc-o-disabled  ) ).
    ENDIF.

  ENDMETHOD.
  METHOD setVisiblity.
    DATA: lt_update TYPE TABLE FOR UPDATE zr2r_pir_reg.

    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
        ENTITY PirReg
        FIELDS ( ProjectType  PartOfExistingProject )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_pir_data).


    DATA lt_update_fields TYPE TABLE FOR UPDATE zr2r_pir_reg.
    DATA ls_update_fields LIKE LINE OF lt_update_fields.

*
data(ls_entity) = lt_pir_data[ 1 ]-entity.
if ls_entity is not INITIAL.
select single Currency from I_CompanyCode  where CompanyCode = @ls_entity  into @data(lv_curr).
endif.

    lt_update = VALUE #( FOR ls_pir IN lt_pir_data (
          %tky = ls_pir-%tky

          " Set the boolean field based on ProjectType
          IsProjectType = xsdbool( ls_pir-ProjectType <> '01' OR ls_pir-ProjectType IS INITIAL )
          IsExistingType = xsdbool( ls_pir-PartOfExistingProject <> 'X' OR ls_pir-PartOfExistingProject IS INITIAL )
          IsCustomerType = xsdbool( ls_pir-CustomerRelated <> 'X' OR ls_pir-CustomerRelated IS INITIAL )
          IsAssetType = xsdbool( ls_pir-AssetTouched <> 'N' OR ls_pir-AssetTouched IS INITIAL )
          IsOneyearType = xsdbool( ls_pir-VmInvolved <> 'X' OR ls_pir-VmInvolved IS INITIAL )
          IsAsset2Type = xsdbool( ls_pir-AssetTouched <> 'X' OR ls_pir-AssetTouched IS INITIAL )
          IsCodeType = xsdbool( ls_pir-AssetTouched <> 'N' OR ls_pir-AssetTouched IS INITIAL )
          IsSESType = xsdbool( ls_pir-ExstTN <> 'X' OR ls_pir-ExstTN IS INITIAL )

          " Conditionally clear data fields based on the validation logic
          " PartOfExistingProject = 'X' requires WBSElement
          " So, clear WBSElement if PartOfExistingProject is NOT 'X'
          wbsElement = COND #( WHEN ls_pir-PartOfExistingProject <> 'X' THEN '' ELSE ls_pir-WBSElement )

          " AssetTouched = 'N' requires VmInvolved, SAAS, CodeBy, CodeText
          " So, clear these if AssetTouched is NOT 'N'
          VmInvolved = COND #( WHEN ls_pir-AssetTouched <> 'N' THEN '' ELSE ls_pir-VmInvolved )
          saas = COND #( WHEN ls_pir-AssetTouched <> 'N' THEN '' ELSE ls_pir-saas )
          codeBy = COND #( WHEN ls_pir-AssetTouched <> 'N' THEN '' ELSE ls_pir-CodeBy )
          codeText = COND #( WHEN ls_pir-AssetTouched <> 'N' THEN '' ELSE ls_pir-CodeText )

          " VmInvolved is NOT initial requires UsageSpan
          " So, clear UsageSpan if VmInvolved is initial
          usageSpan = COND #( WHEN ls_pir-VmInvolved IS INITIAL THEN '' ELSE ls_pir-UsageSpan )

          " AssetTouched = 'X' requires AssemblyLoc and AssemblyLocNo
          " So, clear these if AssetTouched is NOT 'X'
          assemblyLoc = COND #( WHEN ls_pir-AssetTouched <> 'X' THEN '' ELSE ls_pir-AssemblyLoc )
          assemblyLocNo = COND #( WHEN ls_pir-AssetTouched <> 'X' THEN '' ELSE ls_pir-AssemblyLocNo )
          IsPartially = xsdbool( ls_pir-assemblyLoc = 'X' OR ls_pir-assemblyLoc IS INITIAL )
          " BudgetAmount is NOT initial requires Currency
          " So, clear Currency if BudgetAmount is initial
          currency = COND #( WHEN ls_pir-BudgetAmount IS INITIAL THEN '' ELSE lv_curr )

          " CustomerRelated = 'X' requires ExstTN, PreSales, CustContSign
          " So, clear these if CustomerRelated is NOT 'X'
          exstTn = COND #( WHEN ls_pir-CustomerRelated <> 'X' THEN '' ELSE ls_pir-ExstTN )
          preSales = COND #( WHEN ls_pir-CustomerRelated <> 'X' THEN '' ELSE ls_pir-PreSales )
          custContSign = COND #( WHEN ls_pir-CustomerRelated <> 'X' THEN '' ELSE ls_pir-CustContSign )
          AssetTouched = COND #( WHEN ls_pir-projecttype IS INITIAL or ls_pir-projecttype = '02' THEN '' ELSE ls_pir-AssetTouched )
          " CustomerRelated = 'X' AND ExstTN = 'X' requires SesTN
          " So, clear SesTN if either of these conditions are NOT met
          sesTn = COND #( WHEN ls_pir-CustomerRelated <> 'X' OR ls_pir-ExstTN <> 'X' THEN '' ELSE ls_pir-SesTN )

          " Use the control structure to signal which fields should be updated
          %control = VALUE #(
                              IsProjectType = if_abap_behv=>mk-on
                              IsExistingType = if_abap_behv=>mk-on
                              IsCustomerType = if_abap_behv=>mk-on
                              IsAssetType = if_abap_behv=>mk-on
                              IsAsset2Type = if_abap_behv=>mk-on
                              IsCodeType = if_abap_behv=>mk-on
                              IsOneYearType = if_abap_behv=>mk-on
                              IsSESType = if_abap_behv=>mk-on
                              Ispartially = if_abap_behv=>mk-on
                              AssetTouched = if_abap_behv=>mk-off
                              wbsElement = if_abap_behv=>mk-on "COND #( WHEN ls_pir-PartOfExistingProject <> 'X' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              VmInvolved = if_abap_behv=>mk-off  "COND #( WHEN ls_pir-AssetTouched <> 'N' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              saas = if_abap_behv=>mk-on "COND #( WHEN ls_pir-AssetTouched <> 'N' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              codeBy = if_abap_behv=>mk-off"COND #( WHEN ls_pir-AssetTouched <> 'N' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              codeText = if_abap_behv=>mk-off"COND #( WHEN ls_pir-AssetTouched <> 'N' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              usageSpan = if_abap_behv=>mk-on"COND #( WHEN ls_pir-VmInvolved IS INITIAL THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              assemblyLoc = if_abap_behv=>mk-on"COND #( WHEN ls_pir-AssetTouched <> 'X' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              assemblyLocNo = if_abap_behv=>mk-on"COND #( WHEN ls_pir-AssetTouched <> 'X' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              currency = if_abap_behv=>mk-on"COND #( WHEN ls_pir-BudgetAmount IS INITIAL THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              exstTn = if_abap_behv=>mk-on"COND #( WHEN ls_pir-CustomerRelated <> 'X' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                             preSales = if_abap_behv=>mk-on"COND #( WHEN ls_pir-CustomerRelated <> 'X' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              custContSign = if_abap_behv=>mk-on"COND #( WHEN ls_pir-CustomerRelated <> 'X' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
                              sesTn = if_abap_behv=>mk-on"COND #( WHEN ls_pir-CustomerRelated <> 'X' OR ls_pir-ExstTN <> 'X' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
    ) ) ).

    MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
         ENTITY PirReg
         UPDATE FROM lt_update
         REPORTED DATA(lt_reported).

    reported = CORRESPONDING #( DEEP lt_reported ).


  ENDMETHOD.


  METHOD set_dept_team_desc.
    " This determination runs on 'CREATE' to enrich the data with descriptions
    " It's a best practice to perform data enrichment in the behavior handler,
    " not the saver, so the framework can properly track the changes.

    " Read the entities that triggered the determination
    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
      ENTITY pirreg
      FIELDS ( department )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_pir_to_enrich).

    " Internal table to hold the data we want to modify and pass to the framework
    DATA lt_update TYPE TABLE FOR UPDATE zr2r_pir_reg.

    LOOP AT lt_pir_to_enrich ASSIGNING FIELD-SYMBOL(<fs_req>).
      " Use the SELECT SINGLE from the user's request
      SELECT SINGLE zzdeptdesc, zzteamdesc
        FROM zr2r_pir_review
        WHERE zzdepartment = @<fs_req>-department AND zzteam = @<fs_req>-team
        INTO (@DATA(lv_deptdesc), @DATA(lv_teamdesc)).

      " If a record is found, add the new values to the update table
      IF sy-subrc = 0.
        APPEND VALUE #(
          %tky       = <fs_req>-%tky
          deptdesc = lv_deptdesc
          teamdesc   = lv_teamdesc
        ) TO lt_update.
      ENDIF.
    ENDLOOP.

    " Inform the RAP framework about the updated fields
    " The framework will then know to persist these changes during the save
    MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
      ENTITY pirreg
      UPDATE FIELDS ( deptdesc teamdesc ) WITH lt_update.

  ENDMETHOD.

  METHOD getdefaultforcreate.
    NEW zcl_r2r_pir_registration( )->default_values( EXPORTING it_keys     = keys
                                                        CHANGING  ch_result   = result
                                                                  ch_failed   = failed
                                                                  ch_reported = reported ).
  ENDMETHOD.
  METHOD validate_mandatory_field.
    DATA ls_result1 TYPE zr2r_pir_reg.

    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
         ENTITY pirreg
         ALL FIELDS
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_result).

    LOOP AT lt_result INTO DATA(ls_result).

      MOVE-CORRESPONDING ls_result TO ls_result1.

      NEW zcl_r2r_pir_registration( )->validate_mandatory_fields( EXPORTING im_result   = ls_result1
                                                                     IMPORTING et_message  = DATA(lt_message)
                                                                               et_reported = reported ).
      APPEND VALUE #( %tky        = ls_result-%tky
                      %state_Area = 'VALIDATE_PIR' ) TO reported-pirreg.

      LOOP AT lt_message INTO DATA(ls_message).
        APPEND VALUE #( %tky = ls_result-%tky ) TO failed-pirreg.
        APPEND VALUE #( %tky                           = ls_result-%tky
                        %state_Area                    = 'VALIDATE_PIR'
                        %msg                           = new_message( id       = ls_message-msgid
                                                                      number   = ls_message-msgno
                                                                      severity = if_abap_behv_message=>severity-error
                                                                      v1       = ls_message-attr1 )
%element-ProjectID = COND #( WHEN ls_message-fieldname = 'ProjectID' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ProjectName = COND #( WHEN ls_message-fieldname = 'ProjectName' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-RequestedFor = COND #( WHEN ls_message-fieldname = 'RequestedFor' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ProjectType = COND #( WHEN ls_message-fieldname = 'ProjectType' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-CustomerRelated = COND #( WHEN ls_message-fieldname = 'CustomerRelated' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-Entity = COND #( WHEN ls_message-fieldname = 'Entity' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-Department = COND #( WHEN ls_message-fieldname = 'Department' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-Team = COND #( WHEN ls_message-fieldname = 'Team' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ProjectManager = COND #( WHEN ls_message-fieldname = 'ProjectManager' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-SecondApprover = COND #( WHEN ls_message-fieldname = 'SecondApprover' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-CostCenter = COND #( WHEN ls_message-fieldname = 'CostCenter' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ProjectDescription = COND #( WHEN ls_message-fieldname = 'ProjectDescription' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-PartOfExistingProject = COND #( WHEN ls_message-fieldname = 'PartOfExistingProject' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-WBSElement = COND #( WHEN ls_message-fieldname = 'WBSElement' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-TicketCreatedDate = COND #( WHEN ls_message-fieldname = 'TicketCreatedDate' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ExpectedInServiceDate = COND #( WHEN ls_message-fieldname = 'ExpectedInServiceDate' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-BudgetAmount = COND #( WHEN ls_message-fieldname = 'BudgetAmount' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-BudgIncl = COND #( WHEN ls_message-fieldname = 'BudgIncl' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-Information = COND #( WHEN ls_message-fieldname = 'Information' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-AssetTouched = COND #( WHEN ls_message-fieldname = 'AssetTouched' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ProjectOutcome = COND #( WHEN ls_message-fieldname = 'ProjectOutcome' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-VmInvolved = COND #( WHEN ls_message-fieldname = 'VmInvolved' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-UsageSpan = COND #( WHEN ls_message-fieldname = 'UsageSpan' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ExstTN = COND #( WHEN ls_message-fieldname = 'ExstTN' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-SesTN = COND #( WHEN ls_message-fieldname = 'SesTN' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-CustContSign = COND #( WHEN ls_message-fieldname = 'CustContSign' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-PreSales = COND #( WHEN ls_message-fieldname = 'PreSales' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-CodeText = COND #( WHEN ls_message-fieldname = 'CodeText' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-saas = COND #( WHEN ls_message-fieldname = 'SAAS' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-ResultAsset = COND #( WHEN ls_message-fieldname = 'ResultAsset' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-AssemblyLoc = COND #( WHEN ls_message-fieldname = 'AssemblyLoc' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-AssemblyLocNo = COND #( WHEN ls_message-fieldname = 'AssemblyLocNo' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
%element-CodeBy = COND #( WHEN ls_message-fieldname = 'CodeBy' THEN if_abap_behv=>mk-on ELSE if_abap_behv=>mk-off )
) TO reported-pirreg.

      ENDLOOP.
    ENDLOOP.



  ENDMETHOD.
METHOD update_precheck.
*   READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
*      ENTITY pirreg
*      ALL FIELDS
*      WITH CORRESPONDING #( keys )
*      RESULT DATA(lt_result).

    " Loop through each entity to perform validation
    LOOP AT entities ASSIGNING FIELD-SYMBOL(<lfs_entity>).

      " Check if any of the mandatory fields have been changed by the user.
      " If so, trigger the validation.
      IF <lfs_entity>-%control-Projectname EQ '01'.
*         ls_result-%control-ProjectName EQ '01' OR
*         ls_result-%control-RequestedFor EQ '01' OR
*         ls_result-%control-ProjectType EQ '01' OR
*         ls_result-%control-CustomerRelated EQ '01' OR
*         ls_result-%control-Entity EQ '01' OR
*         ls_result-%control-Department EQ '01' OR
*         ls_result-%control-Team EQ '01' OR
*         ls_result-%control-ProjectManager EQ '01' OR
*         ls_result-%control-SecondApprover EQ '01' OR
*         ls_result-%control-CostCenter EQ '01' OR
*         ls_result-%control-ProjectDescription EQ '01' OR
*         ls_result-%control-PartOfExistingProject EQ '01' OR
*         ls_result-%control-WBSElement EQ '01' OR
*         ls_result-%control-TicketCreatedDate EQ '01' OR
*         ls_result-%control-ExpectedInServiceDate EQ '01' OR
*         ls_result-%control-BudgetAmount EQ '01' OR
*         ls_result-%control-BudgIncl EQ '01' OR
*         ls_result-%control-Information EQ '01' OR
*         ls_result-%control-AssetTouched EQ '01' OR
*         ls_result-%control-ProjectOutcome EQ '01' OR
*         ls_result-%control-VmInvolved EQ '01' OR
*         ls_result-%control-UsageSpan EQ '01' OR
*         ls_result-%control-ExstTN EQ '01' OR
*         ls_result-%control-SesTN EQ '01' OR
*         ls_result-%control-CustContSign EQ '01' OR
*         ls_result-%control-PreSales EQ '01' OR
*         ls_result-%control-CodeText EQ '01' OR
*         ls_result-%control-saas EQ '01' OR
*         ls_result-%control-ResultAsset EQ '01' OR
*         ls_result-%control-AssemblyLoc EQ '01' OR
*         ls_result-%control-AssemblyLocNo EQ '01' OR
*         ls_result-%control-CodeBy EQ '01'.



 READ ENTITIES OF zr2r_pir_Reg IN LOCAL MODE
         ENTITY pirreg
         FIELDS ( projectname ) WITH VALUE #(  (  %key = <lfs_entity>-%key ) )
         RESULT DATA(lt_proj).
 IF sy-subrc IS INITIAL.
        READ TABLE lt_proj ASSIGNING FIELD-SYMBOL(<lfs_db_course>) INDEX 1.
        IF sy-subrc IS INITIAL.

        "Collect the updated value from Frontend. If user has updated value on Frontend then get updated value
        "Else get the value from Database
          <lfs_db_course>-projectname = COND #(  WHEN <lfs_entity>-%control-projectname EQ '01' THEN
                                          <lfs_entity>-projectname ELSE ' '
          ).



         "Business logic per requirement, We are validating Course Duration for Computers can not be less then 5 Yerars
          IF <lfs_db_course>-projectname is INITIAL.

              "Return Error Message to Frontend.
              APPEND VALUE #(  %tky =  <lfs_entity>-%tky ) TO failed-pirreg.
              APPEND VALUE #(  %tky =  <lfs_entity>-%tky
                               %msg = new_message_with_text(
                                  severity = if_abap_behv_message=>severity-error
                                  text = 'Please enter Project Name'
                                )  ) TO reported-pirreg.

          ENDIF.
        ENDIF.
      ENDIF.
        " Local structure to hold a single record for validation
     endif.
    ENDLOOP.
  ENDMETHOD.
*METHOD create_precheck.
**   READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
**      ENTITY pirreg
**      ALL FIELDS
**      WITH CORRESPONDING #( keys )
**      RESULT DATA(lt_result).
*
*    " Loop through each entity to perform validation
*    LOOP AT entities ASSIGNING FIELD-SYMBOL(<lfs_entity>).
*
*      " Check if any of the mandatory fields have been changed by the user.
*      " If so, trigger the validation.
*      IF <lfs_entity>-%control-Projectname EQ '01'.
**         ls_result-%control-ProjectName EQ '01' OR
**         ls_result-%control-RequestedFor EQ '01' OR
**         ls_result-%control-ProjectType EQ '01' OR
**         ls_result-%control-CustomerRelated EQ '01' OR
**         ls_result-%control-Entity EQ '01' OR
**         ls_result-%control-Department EQ '01' OR
**         ls_result-%control-Team EQ '01' OR
**         ls_result-%control-ProjectManager EQ '01' OR
**         ls_result-%control-SecondApprover EQ '01' OR
**         ls_result-%control-CostCenter EQ '01' OR
**         ls_result-%control-ProjectDescription EQ '01' OR
**         ls_result-%control-PartOfExistingProject EQ '01' OR
**         ls_result-%control-WBSElement EQ '01' OR
**         ls_result-%control-TicketCreatedDate EQ '01' OR
**         ls_result-%control-ExpectedInServiceDate EQ '01' OR
**         ls_result-%control-BudgetAmount EQ '01' OR
**         ls_result-%control-BudgIncl EQ '01' OR
**         ls_result-%control-Information EQ '01' OR
**         ls_result-%control-AssetTouched EQ '01' OR
**         ls_result-%control-ProjectOutcome EQ '01' OR
**         ls_result-%control-VmInvolved EQ '01' OR
**         ls_result-%control-UsageSpan EQ '01' OR
**         ls_result-%control-ExstTN EQ '01' OR
**         ls_result-%control-SesTN EQ '01' OR
**         ls_result-%control-CustContSign EQ '01' OR
**         ls_result-%control-PreSales EQ '01' OR
**         ls_result-%control-CodeText EQ '01' OR
**         ls_result-%control-saas EQ '01' OR
**         ls_result-%control-ResultAsset EQ '01' OR
**         ls_result-%control-AssemblyLoc EQ '01' OR
**         ls_result-%control-AssemblyLocNo EQ '01' OR
**         ls_result-%control-CodeBy EQ '01'.
*
*
*
* READ ENTITIES OF zr2r_pir_Reg IN LOCAL MODE
*         ENTITY pirreg
*         FIELDS ( projectname ) WITH VALUE #(  (  %key = <lfs_entity>-%key ) )
*         RESULT DATA(lt_proj).
* IF sy-subrc IS INITIAL.
*        READ TABLE lt_proj ASSIGNING FIELD-SYMBOL(<lfs_db_course>) INDEX 1.
*        IF sy-subrc IS INITIAL.
*
*        "Collect the updated value from Frontend. If user has updated value on Frontend then get updated value
*        "Else get the value from Database
*          <lfs_db_course>-projectname = COND #(  WHEN <lfs_entity>-%control-projectname EQ '01' THEN
*                                          <lfs_entity>-projectname ELSE ' '
*          ).
*
*
*
*         "Business logic per requirement, We are validating Course Duration for Computers can not be less then 5 Yerars
*          IF <lfs_db_course>-projectname is INITIAL.
*
*              "Return Error Message to Frontend.
*              APPEND VALUE #(  %key =  <lfs_entity>-%key ) TO failed-pirreg.
*              APPEND VALUE #(  %key =  <lfs_entity>-%key
*                               %msg = new_message_with_text(
*                                  severity = if_abap_behv_message=>severity-error
*                                  text = 'Please enter Project Name'
*                                )  ) TO reported-pirreg.
*
*          ENDIF.
*        ENDIF.
*      ENDIF.
*        " Local structure to hold a single record for validation
*     endif.
*    ENDLOOP.
*  ENDMETHOD.
  METHOD GetRequestID.
    DATA: lv_num TYPE n LENGTH 7.
    DATA: ls_modify TYPE TABLE FOR UPDATE zr2r_pir_reg.

    " Read the entities that triggered the determination
    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
         ENTITY pirreg
         FIELDS ( ProjectID )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_result).


    IF lt_result[] IS INITIAL.
      RETURN.
    ENDIF.

    DATA(ls_result) = VALUE #( lt_result[ 1 ] OPTIONAL ).
    " Check if ProjectID is already set to prevent duplicate IDs
    IF ls_result-ProjectID IS NOT INITIAL.

      MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
               ENTITY pirreg
               UPDATE FIELDS ( ProjectID status changedon changedby costatus fpstatus generalstatus statustext ) WITH VALUE #( (
                          %tky      = ls_result-%tky
                          ProjectID = ls_result-ProjectID
                          status = 2
                          FPReviewer = ' '
                          changedon = sy-datum
                          changedby = sy-uname
                          costatus = 1
                          fpstatus = 3
                          generalstatus = 1
                          statustext = 'Pending FPA Review'
                          ) ).

      RETURN.
    ENDIF.

    IF sy-mandt = 080.
      SELECT MAX( zzproj_id )  FROM zr2r_pir_details INTO @DATA(lv_prjid).

      IF lv_prjid IS NOT INITIAL.
        lv_prjid = lv_prjid+3(5) + 1.
      ELSE.
        lv_prjid = 000001.
      ENDIF.
      condense lv_prjid.
      DATA(lv_projectid) =  lv_prjid.
    ELSE.
      TRY.
          " Call the number range object to get a new number
          cl_numberrange_runtime=>number_get( EXPORTING nr_range_nr       = '5'
                                                        object            = 'ZR2R_PIRID'
                                              IMPORTING number            = DATA(number_range_key)
                                                        returncode        = DATA(returncode)
                                                        returned_quantity = DATA(returned_quantity) ).
        CATCH cx_number_ranges INTO DATA(lx_number_ranges).
          " Report the error to the user via the reported table
          APPEND VALUE #( %key = ls_result-%key
                          %msg = lx_number_ranges )
                 TO reported-pirreg.
          " Exit the determination to prevent further processing
          EXIT.
      ENDTRY.

      lv_num = number_range_key.
      " Construct the new ProjectID
      lv_projectid = |PIR{ lv_num }|.

    ENDIF.
    " Correctly inform the framework about the change using MODIFY
    MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
           ENTITY pirreg
           UPDATE FIELDS ( ProjectID status createdby ) WITH VALUE #( (
                      %tky      = ls_result-%tky
                      ProjectID = lv_projectid
                      status = 2
                      createdby = sy-uname
                         costatus = 1
                          fpstatus = 3
                          generalstatus = 1
                          statustext = 'Pending FPA Review'
                      ) ).


  ENDMETHOD.
ENDCLASS.
CLASS lhc_attachments DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS validate_mandatory_Attach FOR VALIDATE ON SAVE
      IMPORTING keys FOR piratt~validate_mandatory_Attach.

ENDCLASS.

CLASS lhc_attachments IMPLEMENTATION.
  METHOD validate_mandatory_Attach.

    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
         ENTITY piratt
         ALL FIELDS
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_Attachment).

    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
             ENTITY piratt
             BY \_Reg
             ALL FIELDS
             WITH CORRESPONDING #( lt_Attachment )
             RESULT DATA(lt_pirRequest).

*    READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
*         ENTITY pirreg BY \_Attachments
*         FROM CORRESPONDING #( lt_Attachment )
*         RESULT DATA(lt_PIRRequest).

    LOOP AT lt_Attachment ASSIGNING FIELD-SYMBOL(<fs_Attachment>).
      " Check if the attachment content is initial.
      IF <fs_Attachment>-zzAttachment IS INITIAL.

        " Find the corresponding parent PIR entity using the UUID
*        ASSIGN lt_PIRRequest[ KEY entity COMPONENTS uuid = <fs_Attachment>-uuid ] TO FIELD-SYMBOL(<fs_pirRequest>).
        ASSIGN lt_PIRRequest[ KEY entity COMPONENTS Uuid = <fs_Attachment>-Uuid ] TO FIELD-SYMBOL(<fs_pirRequest>).
        CHECK sy-subrc = 0. " Check that the parent was found

        " Assign the ProjectID from the parent to the child (this should be done in FOR CREATE)
        "<fs_attachment>-ProjectID = <fs_pirrequest>-ProjectID. " <-- This line is not needed here

        " Append to the failed and reported tables to block the save
        APPEND VALUE #( %tky = <fs_Attachment>-%tky ) TO failed-piratt.

        APPEND VALUE #( %tky                = <fs_Attachment>-%tky
                        %msg                = new_message( id       = 'ZR2R_PIR_MSG'
                                                           number   = '024'
                                                           severity = if_abap_behv_message=>severity-error )
                        %element-ZzAttachment = if_abap_behv=>mk-on
                        ) TO reported-piratt.
      ELSEIF  ( <fs_Attachment>-zzFILETYPE NE 'text/plain' AND <fs_Attachment>-zzFILETYPE NE 'application/pdf '
      AND <fs_Attachment>-zzFILETYPE NE 'image/jpeg' ).
        APPEND VALUE #( %tky = <fs_Attachment>-%tky ) TO failed-piratt.

        APPEND VALUE #( %tky                = <fs_Attachment>-%tky
                        %msg                = new_message( id       = 'ZR2R_PIR_MSG'
                                                           number   = '31'
                                                           severity = if_abap_behv_message=>severity-error )
                        %element-ZzAttachment = if_abap_behv=>mk-on
                        ) TO reported-piratt.

      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
CLASS lsc_ZR_r2r_pir_registration DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.
    METHODS save_modified    REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

    DATA lo_helper          TYPE REF TO zcl_r2r_pir_registration.
private section.
DATA mv_is_action TYPE abap_bool VALUE abap_false.
ENDCLASS.


CLASS lsc_zr_r2r_pir_registration IMPLEMENTATION.
  METHOD save_modified.
    DATA lt_r2r_pir_log_a TYPE TABLE OF zr2r_pir_log_a.
    DATA : ls_body TYPE string.

*
*
**
    IF create-pirreg IS NOT INITIAL.
      TYPES : BEGIN OF lty_approver,
                userid TYPE c LENGTH 12,
              END OF lty_approver.
      TYPES : BEGIN OF ty_approvers,
                userid  TYPE c LENGTH 12,
                emailid TYPE c LENGTH 241,
              END OF ty_approvers.
      DATA : lt_apr       TYPE TABLE OF lty_approver,
             lt_approvers TYPE TABLE OF ty_approvers.
      DATA : lt_body    TYPE TABLE OF string,
             ls_pir_Reg TYPE zr2r_pir_reg,
             lv_subject TYPE string.
      LOOP AT create-pirreg ASSIGNING FIELD-SYMBOL(<fs_new_pir>).
        " Set initial status to '2'
        " <fs_new_pir>-Status = '2'.
        ls_pir_reg = CORRESPONDING #( <fs_new_pir> ).
        " --- Approver Identification & Email Notification ---
        " Placeholder: Query DOA table for approvers based on department and team.
        " DATA lt_approvers TYPE ...
*SELECT single * FROM zr2r_pir_review WHERE zzdepartment = @<fs_new_pir>-Department AND zzteam = @<fs_new_pir>-Team INTO  @data(ls_approvers) .
*
* IF sy-subrc EQ 0.
*            APPEND VALUE #( userid = ls_approvers-zzfpa1 ) TO lt_apr.
*            APPEND VALUE #( userid = ls_approvers-zzfpa2 ) TO lt_apr.
*            APPEND VALUE #( userid = ls_approvers-zzfpa3 ) TO lt_apr.
*            APPEND VALUE #( userid = ls_approvers-zzfpa4 ) TO lt_apr.
*            APPEND VALUE #( userid = ls_approvers-zzfpa5 ) TO lt_apr.
*            APPEND VALUE #( userid = ls_approvers-zzfpa1 ) TO lt_apr.
*
*            DELETE lt_apr WHERE userid IS INITIAL.
*          ENDIF.

*           NEW zcl_r2r_pir_registration( )->get_appover( EXPORTING im_requested_for = <fs_new_pir>-requestedfor
*           it_appr          = lt_apr[]
*                       IMPORTING et_approver      = lt_approvers[] ).
*       lv_subject = |PIR Request { <fs_new_pir>-projectid  } - has been submitted for Approval|.
*                 ls_body = |<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 3.2//EN">| &&
*             |<html>| &&
*             |<head>| &&
*             |<meta name="generator" content="HTML Tidy for HTML5 for ABAP version 5.6.0">| &&
*             |<title></title>| &&
*             |</head>| &&
*             |<body>| &&
*             |<p>Dear FPA Reviewer,</p>| &&
*
*             |<p>'Additional information is required for your Project Initiation Request.</p>| &&
*             |<p>'Please provide the necessary details in the Fiori app.</p>| &&
*             |</body>| &&
*             |</html>|.
*
*          "REPLACE ALL OCCURRENCES OF '&REQUESTOR&' IN ls_body WITH <fs_new_pir>-RequestedFor.
*
*
*        " Placeholder: Send mail to approvers
*         NEW zcl_r2r_pir_registration( )->send_mail( exporting im_subject = lv_subject
*                                                     im_mailbody = ls_body
*                 CHANGING  ch_approvers = lt_approvers[] ).
        NEW zcl_r2r_pir_registration( )->PirCreatemmail( im_result = ls_pir_reg
                                        im_fpa = 'X'  ).

        " Update the entity with the new status
*        MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
*          ENTITY pirreg
*          UPDATE FIELDS ( Status )
*          WITH VALUE #( ( %key = <fs_new_pir>-%key Status = '2' ) )
*          REPORTED DATA(reported_cre)
*          FAILED DATA(failed_cre).
*       update zr2r_pir_details SET zzstatus = 2  where zzproj_id = @<fs_new_pir>-projectid.
      ENDLOOP.
    ENDIF.

    " --- 2. Ticket Modification (Change Save) ---
    IF update-pirreg IS NOT INITIAL.
      LOOP AT update-pirreg ASSIGNING FIELD-SYMBOL(<fs_mod_pir>).
        " Get the old data to compare with the new changes
        READ ENTITIES OF zr2r_pir_reg IN LOCAL MODE
          ENTITY Pirreg
          ALL FIELDS WITH VALUE #( ( %key = <fs_mod_pir>-%key   ) )
          RESULT DATA(lt_pir_old).
        SELECT * FROM zr2r_pir_reg FOR ALL ENTRIES IN @lt_pir_old WHERE projectid = @lt_pir_old-projectid  INTO TABLE @DATA(lt_pir_old1).
        DATA(ls_old_pir) = VALUE #( lt_pir_old[ 1 ] OPTIONAL ).
        DATA(ls_old_pir1) = VALUE #( lt_pir_old1[ 1 ] OPTIONAL ).
        IF ls_old_pir IS INITIAL. CONTINUE. ENDIF.

        " Set Status to '2' and handle previous '3' status
*        <fs_mod_pir>-Status = '2'.
*        IF ls_old_pir-Status = '3'.
*          <fs_mod_pir>-FPReviewer = ''. " Clear the FPreviewer
*        ENDIF.

if ls_old_pir-context = 'Approve' or ls_old_pir-context = 'Reject'. CONTINUE. endif.
        " Department change handling
        IF ls_old_pir1-Department <> ls_old_pir-Department.
          " Placeholder: Delete the PIR record from the DOA table for the old department
          DELETE FROM zr2r_pir_doa WHERE piruuid = @<fs_mod_pir>-Uuid AND pirno = @<Fs_mod_pir>-ProjectID.

          " Placeholder: Retrieve and send email to new approvers
          " DATA lt_new_approvers TYPE ...
          SELECT SINGLE * FROM zr2r_pir_review WHERE zzdepartment = @<fs_mod_pir>-Department AND zzteam = @<fs_mod_pir>-Team INTO @DATA(ls_approvers) .

          IF sy-subrc EQ 0.
            APPEND VALUE #( userid = ls_approvers-zzfpa1 ) TO lt_apr.
            APPEND VALUE #( userid = ls_approvers-zzfpa2 ) TO lt_apr.
            APPEND VALUE #( userid = ls_approvers-zzfpa3 ) TO lt_apr.
            APPEND VALUE #( userid = ls_approvers-zzfpa4 ) TO lt_apr.
            APPEND VALUE #( userid = ls_approvers-zzfpa5 ) TO lt_apr.
            APPEND VALUE #( userid = ls_approvers-zzfpa6 ) TO lt_apr.

            DELETE lt_apr WHERE userid IS INITIAL.
          ENDIF.
          IF <fs_mod_pir>-requestedfor IS NOT INITIAL.
            NEW zcl_r2r_pir_registration( )->get_appover( EXPORTING im_requested_for = <fs_mod_pir>-requestedfor
            it_appr          = lt_apr[]
                        IMPORTING et_approver      = lt_approvers[] ).
          ELSE.
            NEW zcl_r2r_pir_registration( )->get_appover( EXPORTING im_requested_for = ls_old_pir-requestedfor
                     it_appr          = lt_apr[]
                                 IMPORTING et_approver      = lt_approvers[] ).
          ENDIF.




          lv_subject = |PIR Request { ls_old_pir-projectid  } - Additional Information Required|.
          ls_body = |<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 3.2//EN">| &&
      |<html>| &&
      |<head>| &&
      |<meta name="generator" content="HTML Tidy for HTML5 for ABAP version 5.6.0">| &&
      |<title></title>| &&
      |</head>| &&
      |<body>| &&
      |<p>Dear &REQUESTOR&,</p>| &&

      |<p>'Additional information is required for your Project Initiation Request.</p>| &&
      |<p>'Please provide the necessary details in the Fiori app.</p>| &&
      |</body>| &&
      |</html>|.
          IF <fs_mod_pir>-requestedfor IS NOT INITIAL.
            REPLACE ALL OCCURRENCES OF '&REQUESTOR&' IN ls_body WITH <fs_mod_pir>-RequestedFor.
          ELSE.
            REPLACE ALL OCCURRENCES OF '&REQUESTOR&' IN ls_body WITH ls_old_pir-RequestedFor.
          ENDIF.

          " Placeholder: Send mail to approvers
          NEW zcl_r2r_pir_registration( )->send_mail( EXPORTING im_subject = lv_subject
                                                      im_mailbody = ls_body
                   it_approvers = lt_approvers[] ).

 ELSE.
      NEW zcl_r2r_pir_registration( )->modify( <fs_mod_pir>-uuid ).
          " NEW zcl_r2r_pir_registration( )->send_mail_to_approvers( im_subject = 'PIR Request Changed and Re-submitted' im_ticket = <fs_mod_pir> ).
        ENDIF.

        " Update the entity with the new status and cleared reviewer
*        MODIFY ENTITIES OF zr2r_pir_reg IN LOCAL MODE
*          ENTITY pirreg
*          UPDATE FIELDS ( Status FPReviewer )
*          WITH VALUE #( ( %key = <fs_mod_pir>-%key Status = <fs_mod_pir>-Status FPReviewer = <fs_mod_pir>-FPReviewer ) )
*          REPORTED DATA(reported_upd)
*          FAILED DATA(failed_upd).
      ENDLOOP.

    ENDIF.



    IF lt_r2r_pir_log_a[] IS NOT INITIAL.
      INSERT zr2r_pir_log_a FROM TABLE @lt_r2r_pir_log_a.
    ENDIF.
  ENDMETHOD.







  METHOD cleanup_finalize.
  ENDMETHOD.
ENDCLASS.
