@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Team'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZC_R2R_PIR_SES as select from zr2r_pir_pjtyp
//{
//   
//     key case when value = '1' then 'SES Employee Only'
//     when value = '2' then 'Employees and Externals' 
//     else 'Externals Only' end as Description,
//   key value as Value 
//   
//} where pityp = 'SES'

{
@UI.hidden: true
@ObjectModel.text.element: ['Description']
    key value as Value,

    @Semantics.text: true
    key case when value = '1' then 'SES Employee Only'
     when value = '2' then 'Employees and Externals' 
     else 'Externals Only' end as Description
    
    }where pityp = 'SES'
