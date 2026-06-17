@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Team'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZC_R2R_PIR_TEAM as 
 select distinct from zr2r_pir_review
//{
// 
//    key   zzteamdesc as Descriptione,
//   key zzteam as Value,
//  
//      zzdepartment as Department
//   
//     
//}

{
@UI.hidden: true
@ObjectModel.text.element: ['Description']
    key zzteam as Value,

    @Semantics.text: true
    key zzteamdesc as Description,
    @UI.hidden: true
    zzdepartment as Department
    
    }
