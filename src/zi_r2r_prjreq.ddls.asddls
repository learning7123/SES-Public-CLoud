@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Request Initiation'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_R2R_PRJREQ as select from zr2r_pir_details as PirDetails
  
  // Join for ZIMMUSER (Requested For)
  inner join ZI_BPAddressDetails as UserRequested on  //UserRequested.MANDT = PirDetails.MANDT
     UserRequested.BNAME = PirDetails.zzrequested_for
  
  // Join for ZIMMPRJTYP
  inner join ZI_R2R_PRJtyp as PrjType on PrjType.value = PirDetails.zztype
  
  // Join for ZIMMPRJSUBTYP
  inner join ZI_R2R_PIRSUB as PrjSubType on PrjSubType.value = PirDetails.zzsub_type
  
  // Join for ZIMMUSER (Project Manager)
  inner join ZI_BPAddressDetails as UserManager on //UserManager.MANDT = PirDetails.MANDT
     UserManager.BNAME = PirDetails.zzprj_manager
  
  // Join for ZIMMUSER (CC Owner)
  inner join ZI_BPAddressDetails as UserCCOwner on //UserCCOwner.MANDT = PirDetails.MANDT
     UserCCOwner.BNAME = PirDetails.zzcc_owner
  
  // Join for ZIMMPRJOUTCOME
  inner join ZI_R2R_PRJOUT as PrjOutcome on PrjOutcome.value = PirDetails.zzprj_outcome
  
  // Join for ZIMMPRFSEGMENT
  inner join ZI_R2R_PRFSeg as ProfSegment on ProfSegment.value = PirDetails.zzprof_segment
  
  // Join for ZIWBSTYPE
  inner join ZI_R2R_WBSTYP as WbsType on WbsType.value = PirDetails.zzwbs_type
  
  // Join for ZIPRFCTR
  inner join ZI_R2R_PFCTR as ProfCenter on ProfCenter.value = PirDetails.zzprof_center
  
  // Join for ZMM_PIR_REVIEW
  inner join zr2r_pir_review as PirReview on  //PirReview.MANDT = PirDetails.MANDT
     PirReview.zzdepartment = PirDetails.zzdepartment
    and PirReview.zzteam = PirDetails.zzteam
  
  // Join for ZMM_PIR_DOA
  inner join zr2r_pir_doa as PirDoa on //PirDoa.MANDT = PirDetails.MANDT
     PirDoa.pirno = PirDetails.zzproj_id
{
  //key PirDetails.mandt as Client,
 
  key PirDetails.piruuid as UUID,
    PirDetails.zzproj_id as ProjectID,
      PirDetails.zzprj_name as ProjectName,
      PirDetails.zzrequested_for as RequestedFor,
      UserRequested.full_name as RequestedForName,
      PirDetails.zztype as ProjectType,
      PrjType.description as PrjTypeDesc,
      PirDetails.zzsub_type as SubType,
      PrjSubType.description as SubTypeDesc,
      PirDetails.zzentity as Entity,
      PirDetails.zzdepartment as Department,
      PirDetails.zzdeptdesc as DeptDesc,
      PirDetails.zzteam as Team,
      PirDetails.zzteamdesc as TeamDesc,
      PirDetails.zzprj_manager as ProjectManager,
      UserManager.full_name as ManagerName,
      PirDetails.zzcc_owner as CostCenterOwner,
      UserCCOwner.full_name as OwnerName,
      PirDetails.zzccenter as CostCenter,
      PirDetails.zzinformation as OtherInformation,
      PirDetails.zzasset_touched as AssetTouched,
      PirDetails.zzasset_location as AssetLocation,
      PirDetails.zzprj_outcome as ProjectOutcome,
      PrjOutcome.description as OutcomeDesc,
      PirDetails.zzuse_oneyear as UseMoreOneYear,
      PirDetails.zzuse_span as UsageSapn,
      PirDetails.zzfirst_usedate as FirstUseDate,
      PirDetails.zzint_employee as IntEmployeeInvlv,
      PirDetails.zzexst_tn as PartExistingTN,
      PirDetails.zzses_tn as SesTNNumber,
      PirDetails.zzrel_cp as PartExistingCP,
      PirDetails.zzcp_wbs as CPWBSElement,
      PirDetails.zzpresales as PartPreSales,
      PirDetails.zzprof_segment as ProfitabilitySegment,
      ProfSegment.description as SegmentDesc,
      PirDetails.zzstatus as PIRStatus,
      PirDetails.zzlifecycle as Lifecycle,
      PirDetails.zzcreated_by as CreatedBy,
      PirDetails.zzcreated_on as CreatedOn,
      PirDetails.zzchanged_by as ChangedBy,
      PirDetails.zzchanged_on as ChangedOn,
      PirDetails.zzcust_flag as CustomerFlag,
      PirDetails.zzcodetext as CodeWrittenBySesOrReady,
      PirDetails.zzcodeby as IntWriteCodeOrHireCons,
      PirDetails.zzsaas as SoftwareAsAServices,
      PirDetails.zzresultasset as SesGainResultAsset,
      PirDetails.zzcustcontsign as CustContSign,
      PirDetails.zzbusirationale as BusinessRationale,
      PirDetails.zzassemloc as AssemblyLocation,
      PirDetails.zzwbs_type as WbsType,
      WbsType.description as WbsTypeDescription,
      PirDetails.zzprogram as Progrm,
      PirDetails.zzprof_center as ProfitCenter,
      ProfCenter.description as ProfitCenterDescription,
      PirReview.zzfpa1 as FPA1,
      PirReview.zzfpa2 as FPA2,
      PirReview.zzfpa3 as FPA3,
      PirReview.zzfpa4 as FPA4,
      PirReview.zzfpa5 as FPA5,
      PirReview.zzfpa6 as FPA6,
      PirReview.zzcontroling1 as Controlling1,
      PirReview.zzcontroling2 as Controlling2,
      PirReview.zzcontroling3 as Controlling3,
      PirReview.zzcontroling4 as Controlling4,
      PirReview.zzcontroling5 as Controlling5,
      PirReview.zzcontroling6 as Controlling6,
      PirReview.zzadmin as Admin
//      PirDoa.approver_name as CurrentApprover,
//      PirDoa.comments as Comments,
//      PirDoa.rejection_comments as RejectionComments,
//      PirDetails.zzproj_desc as ProjectDescription,
//      PirDetails.zzasset_location as AssetLocation,
//      PirDetails.zzpartially_ses_site as PartiallySessites,
//      PirDetails.zzass_loc_no as AssemblocNo,
  //    PirDetails.zzcust_flag as CustomerFlag
}
