@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Profit Center Description'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_R2R_WBSTYP as select from ZI_R2R_domvalue as StatusText
{
@Semantics.text: true
  StatusText.status_text as description,
  @ObjectModel.text.element: ['description']
  StatusText.status as value
}
