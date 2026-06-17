
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Approval View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_R2R_PIR_APPR as projection on ZI_R2R_PIR_REG
{
  key PirUuid,
      ProjectId,
      ProjectName,
      ProjectManager,
      RequestedFor,
      CreatedBy,
      CreatedOn,
      StartDate,
      EndDate,
      Status,
      CostCenter,
      Entity,
      Department,
      Team,
      ProjectType,
      ProjectDesc,
      ProjectOutcome,
      AssetTouched,
      UseOneYear,
      InternalEmployee,
      VmInvolved,
      Presales,
      WbsType,
      ProgramX,
      ProfSegment,
      LastChangedAt,
      _Review,
      _DoA
}
