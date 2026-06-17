@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Review'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_R2R_PIRRVW as select from zr2r_pir_details as zr2r_pir_details
  inner join zr2r_pir_review as zr2r_pir_review
 //   on zr2r_pir_details.client = zr2r_pir_review.client
   on zr2r_pir_details.zzdepartment = zr2r_pir_review.zzdepartment
   and zr2r_pir_details.zzteam = zr2r_pir_review.zzteam
  inner join zr2r_pir_doa as zr2r_pir_doa
  //  on zr2r_pir_details.client = zr2r_pir_doa.client
   on zr2r_pir_details.zzproj_id = zr2r_pir_doa.pirno
  

{
 // zr2r_pir_details.client,
 
 key zr2r_pir_details.piruuid as UUID,
  zr2r_pir_details.zzproj_id as PROJECTID,
  zr2r_pir_doa.current_appr as REVIEWER,
  zr2r_pir_details.zzprj_name as PROJECTNAME,
  cast('' as abap.char(1024)) as DESCRIPTION,
  zr2r_pir_details.zzrequested_for as REQUESTEDFOR,
  zr2r_pir_details.zzstatus as STATUS,
  cast('' as abap.char(25)) as STATUSTEXT,
  zr2r_pir_details.zzdepartment as DEPARTMENT,
  zr2r_pir_details.zzteam as TEAM,
  cast('' as abap.char(1)) as ACTION,
  zr2r_pir_details.zzlifecycle as LIFECYCLE,
  zr2r_pir_details.zzcreated_by as REQUESTEDFROM,
  cast('' as abap.char(1024)) as REQUESTEDINFO,
  zr2r_pir_details.zzwbs_type as WBSTYPE,
  zr2r_pir_details.zzprogram as PROGRM,
  zr2r_pir_details.zzprof_center as PROFITCENTER,
  zr2r_pir_details.zzwbs_element as WBSELEMENT,
  zr2r_pir_details.zzcp_wbs as CPWBSELEMENT,
  zr2r_pir_details.zzccenter as COSTCENTER,
  cast('' as abap.char(1024)) as COMMENTS,
  cast('' as abap.char(1024)) as ADDLINFOREQCOMMENTS,
  cast('' as abap.char(1024)) as REJECTIONCOMMENTS
}
