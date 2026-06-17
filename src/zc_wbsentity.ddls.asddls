
@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'WBS Value Help Query List' // Corrected label to match purpose

// --- Key Annotations for Value Help and Query ---
@ObjectModel.dataCategory: #VALUE_HELP             // REQUIRED for Fiori Custom Fields App
@ObjectModel.supportedCapabilities: [ #VALUE_HELP_PROVIDER ] // REQUIRED capability
@VDM.viewType: #CONSUMPTION                       // Consumption-ready

// This links the query entity to its implementation class
@ObjectModel.query.implementedBy: 'ABAP:ZCL_WBS_QUERY_IMPL'

@ObjectModel.representativeKey: 'WbsInternalId'  // Sets the internal key to be saved


define view entity ZC_WBSENTITY
  as select from ZC_WBSVH // 👈 Select from your existing view
{
    // All fields from your source view must be included
    key WbsInternalId,
    key WBSExt,
    WbsDescription
}
