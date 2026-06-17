@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Type'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
define view entity zc_r2r_PRJtype as select from zr2r_pir_pjtyp
//{
//    
//    key case when value = '01' then 'CapEx' else 'OpEx' end as Description,
//    key value as Value
//} where pityp = 'Type'
{
@UI.hidden: true
@ObjectModel.text.element: ['Description']
    key value as Value,

    @Semantics.text: true
    key case when value = '01' then 'CapEx' else 'OpEx' end as Description
    
    }where pityp = 'Type'
