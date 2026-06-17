@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Type'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZC_R2R_yesno as select from zr2r_pir_pjtyp
//{
//   
//     
//   key value as Value 
//   
//} where pityp = 'Value'

{
@UI.hidden: true
@ObjectModel.text.element: ['Description']
    key value as Value,

    @Semantics.text: true
    key case when value = 'X' then 'Yes' else 'No' end as Description
    
    }where pityp = 'Value'
