@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Registration Projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true

define root view entity ZC_R2R_PIR_REG provider contract transactional_query as projection on ZR2R_PIR_REg
{
  key UUID,
  
  // All fields from the root view are projected here.
  // The UI annotations for these fields are in the DDLX file.
  
  ProjectID,
  ProjectName,
     @ObjectModel.text.association: '_RequestedFor'
  @ObjectModel.text.element: [ 'FullName' ]
 @Semantics.text: true
  RequestedFor,
  FullName,
      @ObjectModel.text.association: '_ProjectManager'
  @ObjectModel.text.element: [ 'PMName' ]
 @Semantics.text: true
  ProjectManager,
  PMName,
        @ObjectModel.text.association: '_SecondApprover'
  @ObjectModel.text.element: [ 'SAName' ]
 @Semantics.text: true
  SecondApprover,
  SAName,
  Entity,
  CostCenter,
   @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Currency', element: 'Currency' } }]
  Currency,
   @ObjectModel.text.association: '_prjtypVH'
  @ObjectModel.text.element: [ 'ProjectText' ]
 @Semantics.text: true
  ProjectType,
  ProjectText,
  IsProjectType,
  SubType,
   @ObjectModel.text.association: '_DepartmentVH'
  @ObjectModel.text.element: [ 'DepartmentText' ]
 @Semantics.text: true
  Department,
  DepartmentText,
  DeptDesc,
     @ObjectModel.text.association: '_TeamVH'
  @ObjectModel.text.element: [ 'TeamText' ]
 @Semantics.text: true
  Team,
  TeamText,
  TeamDesc,
  ProjectDescription,
  //@ObjectModel.text.association: '_WBSVH'
  WBSElement,
  StartDate,
  ExpectedInServiceDate,
  @Semantics.amount.currencyCode : 'Currency'
  BudgetAmount,
       @ObjectModel.text.association: '_YesNoVH'
  @ObjectModel.text.element: [ 'BudDesc' ]
 @Semantics.text: true
  BudgIncl,
  BudDesc,
         @ObjectModel.text.association: '_VMVH'
  @ObjectModel.text.element: [ 'VMDesc' ]
 @Semantics.text: true
  VmInvolved,
  VMDesc,
  IsOneyearType,
  Information,
         @ObjectModel.text.association: '_AssetVH'
  @ObjectModel.text.element: [ 'AssetDesc' ]
 @Semantics.text: true
  AssetTouched,
  AssetDesc,
  IsAssetType,
  IsAsset2Type,
  AssetLocation,
 // @ObjectModel.text.association: '_outcomeVH'
  @ObjectModel.text.element: [ 'outdesc' ]
 @Semantics.text: true
  ProjectOutcome,
  outdesc,
         @ObjectModel.text.association: '_POEVH'
  @ObjectModel.text.element: [ 'POEDesc' ]
 @Semantics.text: true
  PartOfExistingProject,
  POEDesc,
  IsExistingType,
  UsageSpan,
  IntEmployee,
           @ObjectModel.text.association: '_ExstVH'
  @ObjectModel.text.element: [ 'EXSTDesc' ]
 @Semantics.text: true
  ExstTN,
 
  EXSTDesc,
  SesTN,

  RelCP,
  CPWBSElement,
         @ObjectModel.text.association: '_PresalesVH'
  @ObjectModel.text.element: [ 'PreSalesDesc' ]
 @Semantics.text: true
  PreSales,
  PreSalesDesc,
  ProfitSegment,
  Status,
  FPReviewer,
  CoreReviewer,
  Lifecycle,
  CreatedBy,
  ChangedBy,
  ChangedOn,
           @ObjectModel.text.association: '_sesVH'
  @ObjectModel.text.element: [ 'sesdesc' ]
 @Semantics.text: true
  CodeText,
  sesdesc,
  IsCodeType,
  IsPartially,
          @ObjectModel.text.association: '_codeVH'
  @ObjectModel.text.element: [ 'codedesc' ]
 @Semantics.text: true
  CodeBy,
  codedesc,
         @ObjectModel.text.association: '_SaasVH'
  @ObjectModel.text.element: [ 'SAASDesc' ]
 @Semantics.text: true
  SAAS,
  SAASDesc,
  ResultAsset,
         @ObjectModel.text.association: '_CustsignVH'
  @ObjectModel.text.element: [ 'CCSignDesc' ]
 @Semantics.text: true
  CustContSign,
  CCSignDesc,
  BusinessRationale,
           @ObjectModel.text.association: '_finalVH'
  @ObjectModel.text.element: [ 'finalvh' ]
 @Semantics.text: true
  AssemblyLoc,
  finalvh,
  AssemblyLocNo,
  WBSType,
  ZProgram,
  ProfitCenter,
  IsSESType,
  Controling,
         @ObjectModel.text.association: '_CustrelVH'
  @ObjectModel.text.element: [ 'CRDesc' ]
 @Semantics.text: true
  CustomerRelated,
  CRDesc,
  IsCustomerType,
  TicketCreatedDate,
  FirstUseDate,
 // OUTCOMEDESC,
  LocalLastChangedAt,
  LastChangedAt,
context,
  _Attachments : redirected to composition child ZC_r2r_pir_att ,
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
  _POEVH,
  _SestnVH,
  _SaasVH,
  _PresalesVH,
  _CustsignVH,
  _CustrelVH,
  _prjtypVH,
  _sesVH,
  _codeVH,
  _ExstVH,
  _finalVH,
  _Currency
}
