@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Domain Value'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_R2R_domvalue as select from zr2r_prj_stat as StatusText
{
key zzprojid as ProjectID,
  @Semantics.text: true
  StatusText.status_text,
  @ObjectModel.text.element: ['status_text']
  StatusText.status
}
