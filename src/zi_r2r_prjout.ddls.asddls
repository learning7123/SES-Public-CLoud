@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Project Outcome PIR'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_R2R_PRJOUT as select from ZI_R2R_domvalue as StatusText
{
key ProjectID,
@Semantics.text: true
  StatusText.status_text as description,
  @ObjectModel.text.element: ['description']
  StatusText.status as value
}
