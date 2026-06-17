@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@VDM.viewType: #CONSUMPTION              // Correct VDM type for consumption
@ObjectModel.dataCategory: #VALUE_HELP   // REQUIRED for the Fiori 'Custom Fields' app
@ObjectModel.usageType: { 
    serviceQuality: #C,                  // Consumption stable
    sizeCategory:   #M,
    dataClass:      #MASTER 
}
@Search.searchable: true
@Consumption.ranked: true
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.supportedCapabilities: [ #VALUE_HELP_PROVIDER ] // REQUIRED capability for value help

@EndUserText.label: 'WBS Search Help'

@ObjectModel.representativeKey: 'WbsInternalId' // Field to be saved in the database

define view entity ZC_WBSVH  as select from I_EntProjWrkBrkdwnStrucElmntVH
{
      // 1. Internal ID: This is the VALUE to be saved. Must be a KEY.
  key WBSElementInternalID      as WbsInternalId,

      // 2. External ID: This is the VALUE to be DISPLAYED. Must be a KEY for display stability.
      // It is marked as the TEXT element for the WbsInternalId.
  @ObjectModel.text.element: [ 'WBSExt' ]  // Correct: This links the display field to the saved field
  @Search.defaultSearchElement: true
  @EndUserText.label: 'WBS Element (ID)'
  key ProjectElement            as WBSExt ,// 🛑 CRITICAL FIX: Mark the display field as a KEY
                                          // to ensure it is correctly used as the primary display value.
      
      // 3. WBS Description (Recommended to include for clarity in the search dialog)
  @Search.defaultSearchElement: true
  @EndUserText.label: 'WBS Element Description'
      ProjectElementDescription as WbsDescription
}
