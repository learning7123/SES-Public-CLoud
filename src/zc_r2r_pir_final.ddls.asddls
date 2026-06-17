@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Team'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZC_R2R_PIR_FINAL as select from zr2r_pir_pjtyp
//{
//   
//    key case when value = 'X' then 'Yes' when value = 'N' then 'No 'else 'Partially' end as Description,
//   key value as Value 
//   
//} where pityp = 'Final'

{
@UI.hidden: true
@ObjectModel.text.element: ['Description']
    key value as Value,

    @Semantics.text: true
    key case when value = 'X' then 'Yes' when value = 'N' then 'No 'else 'Partially' end as Description
    
    }where pityp = 'Final'

