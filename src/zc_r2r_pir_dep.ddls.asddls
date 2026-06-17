@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Team'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
define  view entity ZC_R2R_PIR_DEP as select distinct from 
zr2r_pir_review

//{
//key zzdepartment as Value,
// key zzdeptdesc as Description
//
//
//}
{
@UI.hidden: true
@ObjectModel.text.element: ['Description']
    key zzdepartment as Value,

    @Semantics.text: true
    key zzdeptdesc as Description
    
    }
