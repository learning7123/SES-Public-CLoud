@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Business Partner Address Details'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_BPAddressDetails as select from I_BusinessPartner as BP
  left outer join I_BPCurrentDefaultAddress as Addr
    on BP.BusinessPartner = Addr.BusinessPartner
{
  // Client – not available in public CDS; return empty
 // cast( '' as abap.char(3))                as MANDT,
  
  // User Name in User Master Record – using BP number
  BP.BusinessPartner                      as BNAME,
  
  // First and Last Names from BP master data
  BP.FirstName                            as NAME_FIRST,
  BP.LastName                             as NAME_LAST,
  BP.PersonFullName                        as full_name,
  // Full Name of Person, using published concatenated field
  BP.BusinessPartnerFullName              as NAME_TEXTC,
  BP.BusinessPartnerCategory              as user_type,
  // Telephone Extension – not available; return empty
  cast( '' as abap.char(10))               as TEL_EXTENS,
  
  // Cost center – not available in standard views; return empty
  cast( '' as abap.char(8))                as KOSTL,
  
  // Address details coming from the current default address association
  //Addr.Building                           as BUILDING,
  //Addr.RoomNumber                         as ROOMNUMBER,
  
  // Department & Internal Mail Postal Code – not available; return empty
  cast( '' as abap.char(40))               as DEPARTMENT,
  cast( '' as abap.char(10))               as INHOUSE_ML,
  
  // Name1 – we use the address full name as a substitute
  //Addr.FullName                           as NAME1,
  
  // City, Postal Code from the address
  //Addr.CityName                           as CITY1,
  //Addr.PostalCode                         as POST_CODE1,
  
  // Uppercase search help fields
  upper( BP.FirstName )                   as MC_NAMEFIR,
  upper( BP.LastName )                    as MC_NAMELAS,
 // upper( Addr.FullName )                  as MC_NAME1,
  //upper( Addr.CityName )                  as MC_CITY1,
  
  // Company address (cross‑system key) – mapped from the CompanyPostalCode field of the address
 // Addr.CompanyPostalCode                  as COMPANY,
  
  // Address Type – not available in standard APIs; return a default value
  cast( '00' as abap.numc(2))              as IDADTYPE
}
