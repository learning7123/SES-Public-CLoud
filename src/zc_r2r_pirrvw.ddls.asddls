@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view of PIR Review'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_R2R_PIRRVW as select from ZI_R2R_PIRRVW
{
    PROJECTID,
    REVIEWER,
    PROJECTNAME,
    DESCRIPTION,
    REQUESTEDFOR,
    STATUS,
    STATUSTEXT,
    DEPARTMENT,
    TEAM,
    ACTION,
    LIFECYCLE,
    REQUESTEDFROM,
    REQUESTEDINFO,
    WBSTYPE,
    PROGRM,
    PROFITCENTER,
    WBSELEMENT,
    CPWBSELEMENT,
    COSTCENTER,
    COMMENTS,
    ADDLINFOREQCOMMENTS,
    REJECTIONCOMMENTS
}
