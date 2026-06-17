@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'User Address Details'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_UserAddressDetails as select from I_Country


{
_hier,
key Country,
CountryThreeLetterISOCode,
CountryThreeDigitISOCode,
CountryISOCode,
IsEuropeanUnionMember,
BankAndBankInternalIDCheckRule,
BankInternalIDLength,
BankInternalIDCheckRule,
BankNumberLength,
BankCheckRule,
BankAccountLength,
BankPostalCheckRule,
BankDataCheckIsCountrySpecific,
CountryCurrency,
IndexBasedCurrency,
HardCurrency,
TaxCalculationProcedure,
CountryAlternativeCode,
/* Associations */
_hier as _Hierarchy,
_Text

}
//as select from ZI_UserToBP as UserBP
//  association [1..1] to ZI_AddressDetails as _AddressDetails 
//                     on _AddressDetails.AddressID = UserBP.AddressID
//                    and _AddressDetails.AddressPersonID = UserBP.AddressPersonID
//{
//  key UserBP.BNAME,
//      _AddressDetails.FirstName         as NAME_FIRST,
//      _AddressDetails.LastName          as NAME_LAST,
//      _AddressDetails.FullName          as NAME_TEXTC,
//      _AddressDetails.TEL_EXTENS,
//      _AddressDetails.BUILDING,
//      _AddressDetails.ROOMNUMBER,
//      _AddressDetails.DEPARTMENT,
//      _AddressDetails.INHOUSE_ML,
//      _AddressDetails.CITY1,
//      _AddressDetails.POST_CODE1,
//
//      // KOSTL (Cost Center) and other company fields are not available in the address views.
//      // You would need to add another view to link to a financial or HR view.
//      cast( '' as abap.char(8) )       as KOSTL,
//      cast( '' as abap.char(35) )      as NAME1,
//      cast( '' as abap.char(35) )      as COMPANY,
//
//      UserBP.IDADTYPE,
//
//      // Legacy search fields mapped to modern VDM fields
//      _AddressDetails.FirstName         as MC_NAMEFIR,
//      _AddressDetails.LastName          as MC_NAMELAS,
//      cast( '' as abap.char(35) )      as MC_NAME1,
//      _AddressDetails.CITY1             as MC_CITY1
//}
