@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Project Type'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_R2R_PRJtyp as select from ZI_R2R_domvalue as StatusText
{
  key ProjectID,
  @Semantics.text: true
  StatusText.status_text as description,
  @ObjectModel.text.element: ['description']
  StatusText.status as value
}
