@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'User to Business Partner Link'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_UserToBP as select from I_User as User

  association [1..1] to I_BusinessPartner as _BusinessPartner 
                     on _BusinessPartner.PersonNumber = User.AddressPersonID
{
  key User.UserID                       as BNAME,
      key _BusinessPartner.BusinessPartner as BusinessPartnerID,
      User.IsTechnicalUser              as IDADTYPE
}
