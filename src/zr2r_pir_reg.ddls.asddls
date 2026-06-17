@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Registration'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZR2R_PIR_REg
  as select from zr2r_pir_details
  composition [0..*] of ZC_R2R_ATT    as _Attachments // on $projection.uuid = _attachments.uuid
  association [1] to I_BusinessUserVH as _RequestedFor   on  $projection.RequestedFor = _RequestedFor.UserID
  association [1] to I_BusinessUserVH as _ProjectManager on  $projection.ProjectManager = _ProjectManager.UserID
  association [1] to I_BusinessUserVH as _SecondApprover on  $projection.SecondApprover = _SecondApprover.UserID
  association [1] to I_CompanyCode    as _Entity         on  $projection.Entity = _Entity.CompanyCode
  association [1] to I_CostCenter     as _CostCenter     on  $projection.CostCenter = _CostCenter.CostCenter
  association [1] to I_Currency       as _Currency       on  $projection.Currency = _Currency.Currency
  association [1] to ZC_R2R_PIR_OUT   as _outcomeVH      on  $projection.ProjectOutcome = _outcomeVH.Value
  association [1] to ZC_R2R_PIR_DEP   as _DepartmentVH   on  $projection.Department = _DepartmentVH.Value
  association [1] to ZC_R2R_PIR_TEAM  as _TeamVH         on  $projection.Team       = _TeamVH.Value
                                                         and $projection.Department = _TeamVH.Department                                                         
  association [1] to ZC_R2R_yesno     as _YesNoVH        on  $projection.BudgIncl = _YesNoVH.Value
  association [1] to ZC_R2R_yesno     as _VMVH           on  $projection.VmInvolved = _VMVH.Value
  association [1] to ZC_R2R_yesno     as _AssetVH        on  $projection.AssetTouched = _AssetVH.Value
  association [1] to ZC_R2R_yesno     as _POEVH          on  $projection.PartOfExistingProject = _POEVH.Value
  association [1] to ZC_R2R_yesno     as _SestnVH        on  $projection.SesTN = _SestnVH.Value
  association [1] to ZC_R2R_yesno     as _PresalesVH     on  $projection.PreSales = _PresalesVH.Value
  association [1] to ZC_R2R_yesno     as _SaasVH         on  $projection.SAAS = _SaasVH.Value
  association [1] to ZC_R2R_yesno     as _CustsignVH     on  $projection.CustContSign = _CustsignVH.Value
  association [1] to ZC_R2R_yesno     as _CustrelVH      on  $projection.CustomerRelated = _CustrelVH.Value
  association [1] to ZC_R2R_yesno     as _ExstVH      on  $projection.ExstTN = _ExstVH.Value
  association [1] to I_EntProjWrkBrkdwnStrucElmntVH    as _WBSVH      on  $projection.WBSElement = _WBSVH.WBSElementInternalID
  
  association [1] to zc_r2r_PRJtype   as _prjtypVH       on  $projection.ProjectType = _prjtypVH.Value
  association [1] to ZC_R2R_PIR_SES   as _sesVH          on  $projection.CodeText = _sesVH.Value
  association [1] to ZC_R2R_PIR_CODE  as _codeVH         on  $projection.CodeBy = _codeVH.Value
  association [1] to ZC_R2R_PIR_FINAL as _finalVH        on  $projection.AssemblyLoc = _finalVH.Value
{



  key piruuid                        as UUID,
      zzproj_id                      as ProjectID,
      zzprj_name                     as ProjectName, // Free text
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BusinessUserVH', element: 'UserID' } }]
      zzrequested_for                as RequestedFor,
      _RequestedFor.PersonFullName   as FullName,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BusinessUserVH', element: 'UserID' } }]


      zzprj_manager                  as ProjectManager,
      _ProjectManager.PersonFullName as PMName,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BusinessUserVH', element: 'UserID' } }]
      zzcc_owner                     as SecondApprover,
      _SecondApprover.PersonFullName as SAName,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CompanyCode', element: 'CompanyCode' } }]
      zzentity                       as Entity,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CostCenter', element: 'CostCenter' } }]
      zzccenter                      as CostCenter,

      //       zzcurrency       as Currency1,
      //          @Consumption.filter : { selectionType: #SINGLE }
      //@Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_PRJTYPE', element: 'Value' } }]
      // case when zztype = '01' then 'CapEx' else 'OpEx'   end  as ProjectType,
      //_prjtypVH.Description as ProjectTypeText,
      @ObjectModel.text.association: '_prjtypVH'
      // @ObjectModel.text.element: ['ProjectTypeText']
       @UI.textArrangement: #TEXT_ONLY
      zztype                         as ProjectType,
      _prjtypVH.Description          as ProjectText,

      case zztype
         when '01' then cast( ' ' as abap_boolean preserving type )
         else cast( 'X'  as abap_boolean preserving type )
       end                           as IsProjectType,
      zzsub_type                     as SubType,
      //    zzentity                as Entity,
      //   @Consumption.filter : { selectionType: #SINGLE }
      //  @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_PIR_DEP', element: 'Value' } }]
      //      zzdepartment            as Department,

      @Consumption.filter: { selectionType: #SINGLE }
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'ZC_R2R_PIR_DEP', element: 'Value' }
      }]
      @ObjectModel.text.association: '_DepartmentVH'
      @UI.textArrangement: #TEXT_ONLY
      zzdepartment                   as Department,
      _DepartmentVH.Description      as DepartmentText,

      // @ObjectModel.text.element: ['DeptDesc']
      //_DepartmentVH.Description as DepartmentDescription,
      zzdeptdesc                     as DeptDesc,
      // @Consumption.filter : { selectionType: #SINGLE }
      //@Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_PIR_TEAM', element: 'Value' }
      //, additionalBinding: [{ element: 'Department' , localElement: 'Department' }]  }]

      @Consumption.filter : { selectionType: #SINGLE }
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_PIR_TEAM', element: 'Value' }
      , additionalBinding: [{ element: 'Department' , localElement: 'Department' }]  }]
      @ObjectModel.text.association: '_TeamVH'
      @UI.textArrangement: #TEXT_ONLY
      zzteam                         as Team,
      _TeamVH.Description            as TeamText,

      zzteamdesc                     as TeamDesc,
      //    zzprj_manager           as ProjectManager,
      //    zzcc_owner              as SecondApprover,
      //    zzccenter               as CostCenter,
      zzprj_desc                     as ProjectDescription,
      //   zzexprj_flag            as ExprjFlag,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_EntProjWrkBrkdwnStrucElmntVH', element: 'WBSElementInternalID' } }]
      @ObjectModel.text.association: '_WBSVH'
      zzwbs_element                  as WBSElement,
      zzstart_date                   as StartDate,
      zzend_date                     as ExpectedInServiceDate,
      @Semantics.amount.currencyCode : 'Currency'
      zzbudget_amount                as BudgetAmount,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Currency', element: 'Currency' } }]

      zzcurrency                     as Currency,
      @Consumption.filter : { selectionType: #SINGLE }
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
       //case when  zzbudg_incl = 'X' then 'Yes' else 'No'   end          as BudgIncl,
      @ObjectModel.text.association: '_YesNoVH'
      @UI.textArrangement: #TEXT_ONLY
      zzbudg_incl                    as BudgIncl,
      _YesNoVH.Description           as BudDesc,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
      @ObjectModel.text.association: '_VMVH'
      @UI.textArrangement: #TEXT_ONLY
      zzvm_invlv                     as VmInvolved,
     _VMVH.Description           as VMDesc,
      case zzvm_invlv
      when 'X' then cast( ' ' as abap_boolean preserving type )
      else cast( 'X'  as abap_boolean preserving type )
      end                            as IsOneyearType,
      zzinformation                  as Information,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
      @ObjectModel.text.association: '_AssetVH'
      @UI.textArrangement: #TEXT_ONLY
      zzasset_touched                as AssetTouched,
      _AssetVH.Description           as AssetDesc,

      case zzasset_touched
      when 'N' then cast( ' ' as abap_boolean preserving type )
      else cast( 'X'  as abap_boolean preserving type )
      end                            as IsAssetType, // IsAssetType is false (unhidden) only when AssetTouched is 'N'.

      case zzasset_touched
      when 'N' then cast( 'X' as abap_boolean preserving type )
      else cast( ' '  as abap_boolean preserving type )
      end                            as IsAsset2Type,

      zzasset_location               as AssetLocation,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_PIR_OUT', element: 'Value' } }]
      @ObjectModel.text.association: '_outcomeVH'
      @UI.textArrangement: #TEXT_ONLY
      zzprj_outcome                  as ProjectOutcome,
      _outcomeVH.Description         as outdesc,
      @Consumption.filter : { selectionType: #SINGLE }
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
        // case when  zzexprj_flag = 'X' then 'Yes' else 'No'   end      as OfExistingProject,
      @ObjectModel.text.association: '_poevh'
      @UI.textArrangement: #TEXT_ONLY
      zzexprj_flag                   as PartOfExistingProject,
      _POEVH.Description           as POEDesc,
      case zzexprj_flag
       when 'X' then cast( ' ' as abap_boolean preserving type )
       else cast( 'X'  as abap_boolean preserving type )
      end                            as IsExistingType,
      zzuse_span                     as UsageSpan,
      // firstusedate            as FirstUseDate,
      zzint_employee                 as IntEmployee,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
      @ObjectModel.text.association: '_sestnvh'
      @UI.textArrangement: #TEXT_ONLY
      zzexst_tn                      as ExstTN,
      _ExstVH.Description           as EXSTDesc,
      case zzexst_tn
      when 'X' then cast( ' ' as abap_boolean preserving type )
      else cast( 'X'  as abap_boolean preserving type )
      end                            as IsSESType,

      zzses_tn                       as SesTN,
      zzrel_cp                       as RelCP,
      zzcp_wbs                       as CPWBSElement,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]

      @ObjectModel.text.association: '_presalesvh'
      @UI.textArrangement: #TEXT_ONLY
      zzpresales                     as PreSales,
    _PresalesVH.Description           as PreSalesDesc,
      zzprof_segment                 as ProfitSegment,
      zzstatus                       as Status,
      zzfpreviewer                   as FPReviewer,
      zzcoreviewer                   as CoreReviewer,
      zzlifecycle                    as Lifecycle,
      zzcreated_by                   as CreatedBy,
      //     ticketcreateddate       as TicketCreatedDate,
      zzchanged_by                   as ChangedBy,
      zzchanged_on                   as ChangedOn,
      //   customerrelated         as CustomerRelated,
      @ObjectModel.text.association: '_sesVH'
      @UI.textArrangement: #TEXT_ONLY
      zzcodetext                     as CodeText,
      _sesVH.Description             as sesdesc,
      case zzcodetext
      when '1' then cast( ' ' as abap_boolean preserving type )
      else cast( 'X'  as abap_boolean preserving type )
      end                            as IsCodeType,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_PIR_CODE', element: 'Value' } }]
      @ObjectModel.text.association: '_codeVH'
      @UI.textArrangement: #TEXT_ONLY
      zzcodeby                       as CodeBy,
      _codeVH.Description            as codedesc,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
      @ObjectModel.text.association: '_saasvh'
      @UI.textArrangement: #TEXT_ONLY
      zzsaas                         as SAAS,
     _SaasVH.Description           as SAASDesc,
      zzresultasset                  as ResultAsset,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
      @ObjectModel.text.association: '_custsignvh'
      @UI.textArrangement: #TEXT_ONLY
      zzcustcontsign                 as CustContSign,
      _CustsignVH.Description           as CCSignDesc,
      zzbusirationale                as BusinessRationale,
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_PIR_FINAL', element: 'Value' } }]
      @ObjectModel.text.association: '_finalVH'
      @UI.textArrangement: #TEXT_ONLY
      zzassemloc                     as AssemblyLoc,
      case zzassemloc
      when 'X' then cast( 'X' as abap_boolean preserving type )
      else cast( ' '  as abap_boolean preserving type )
      end                            as IsPartially,
      _finalVH.Description           as finalvh,
      zzassemlocno                   as AssemblyLocNo,
      zzwbs_type                     as WBSType,
      zzprogram                      as ZProgram,
      zzprof_center                  as ProfitCenter,
      zzcontroling                   as Controling,
      //     zztype           as ProjectType,          // Dropdown: Capex/Opex (use domain or value help view)
      @Consumption.valueHelpDefinition: [{ entity:{name: 'ZC_R2R_YESNO', element: 'Value' } }]
      @ObjectModel.text.association: '_custrelvh'
      @UI.textArrangement: #TEXT_ONLY
      zzcust_flag                    as CustomerRelated, // Dropdown: Yes/No (use domain or value help view)
     _CustrelVH.Description           as CRDesc,
      case zzcust_flag
      when 'X' then cast( ' ' as abap_boolean preserving type )
      else cast( 'X'  as abap_boolean preserving type )
      end                            as IsCustomerType,
      //      zzdepartment     as Department,           // Dropdown: set of values (use domain or value help view)
      //      zzteam           as Team,                 // Dropdown: set of values (use domain or value help view)
      //      zzprj_desc       as ProjectDescription,
      //    zzuse_oneyear    as PartOfExistingProject,
      zzcreated_on                   as TicketCreatedDate,
      //      zzend_date       as ExpectedInServiceDate,
      //       @Semantics.amount.currencyCode : 'Currency'
      //      zzbudget_amount  as BudgetAmount,         // Amount
      //      zzsaas as SAAS,
      //      zzprj_outcome as ProjectOutcome,
      //      zzuse_oneyear as USEONEYEAR,
      //      zzuse_span as USAGESPAN,
      //zzwbs_element as WBSElement,
      zzfirst_usedate                as FirstUseDate,
      //    _outcome.Description as OUTCOMEDESC,
      locallastchangedat             as LocalLastChangedAt,
      lastchangedat                  as LastChangedAt,
      context as context,
      zzappcomm1 as Approver1,
      zzappcomm2 as Approver2,
      zzappcomm3 as Approver3,
      zzappcomm4 as Approver4,
      zzreject1 as Reject1,
      zzreject2 as Reject2,
      zzreject3 as reject3,
      zzreject4 as reject4,
      zzpartially  as Partially,
      gx_c_co as COStatus,
      gx_c_fp as FPStatus,
      gx_general as Generalstatus,
      zzstatustext  as Statustext,

      _Attachments,
      _RequestedFor,
      _ProjectManager,
      _SecondApprover,
      _Entity,
      _CostCenter,
      _DepartmentVH,
      _TeamVH,
      _YesNoVH,
      _VMVH,
      _WBSVH,
      _AssetVH,
      _SestnVH,
      _SaasVH,
      _PresalesVH,
      _outcomeVH,
      _CustsignVH,
      _CustrelVH,
      _prjtypVH,
      _POEVH,
      _sesVH,
      _codeVH,
      _ExstVH,
      _finalVH,
      _Currency
}
