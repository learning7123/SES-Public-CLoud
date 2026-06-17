@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZR2R_PIR_REVIEW'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_R2R_PIR_REVIEW
  as select from ZR2R_PIR_REVIEW
{
  key zzdepartment as Zzdepartment,
  key zzteam as Zzteam,
  key piruuid as Piruuid,
  zzpid as Zzpid,
  zzteamdesc as Zzteamdesc,
  zzdeptdesc as Zzdeptdesc,
  zzfpa1 as Zzfpa1,
  zzfpa2 as Zzfpa2,
  zzfpa3 as Zzfpa3,
  zzfpa4 as Zzfpa4,
  zzfpa5 as Zzfpa5,
  zzfpa6 as Zzfpa6,
  zzcontroling1 as Zzcontroling1,
  zzcontroling2 as Zzcontroling2,
  zzcontroling3 as Zzcontroling3,
  zzcontroling4 as Zzcontroling4,
  zzcontroling5 as Zzcontroling5,
  zzcontroling6 as Zzcontroling6,
  zzadmin as Zzadmin,
  @Semantics.user.createdBy: true
  createdby as Createdby,
  @Semantics.user.lastChangedBy: true
  changedby as Changedby,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  locallastchanged as Locallastchanged,
  @Semantics.systemDateTime.lastChangedAt: true
  lastchanged as Lastchanged
}
