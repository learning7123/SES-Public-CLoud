@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZR2R_PIR_REVIEW'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_R2R_PIR_REVIEW
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_R2R_PIR_REVIEW
  association [1..1] to ZR_R2R_PIR_REVIEW as _BaseEntity on $projection.ZZDEPARTMENT = _BaseEntity.ZZDEPARTMENT and $projection.ZZTEAM = _BaseEntity.ZZTEAM and $projection.PIRUUID = _BaseEntity.PIRUUID
{
  key Zzdepartment,
  key Zzteam,
  key Piruuid,
  Zzpid,
  Zzteamdesc,
  Zzdeptdesc,
  Zzfpa1,
  Zzfpa2,
  Zzfpa3,
  Zzfpa4,
  Zzfpa5,
  Zzfpa6,
  Zzcontroling1,
  Zzcontroling2,
  Zzcontroling3,
  Zzcontroling4,
  Zzcontroling5,
  Zzcontroling6,
  Zzadmin,
  @Semantics: {
    User.Createdby: true
  }
  Createdby,
  @Semantics: {
    User.Lastchangedby: true
  }
  Changedby,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  Locallastchanged,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  Lastchanged,
  _BaseEntity
}
