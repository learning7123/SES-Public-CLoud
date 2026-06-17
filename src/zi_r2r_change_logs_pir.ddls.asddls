@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Change logs'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_r2r_change_logs_PIR as select from zr2r_pir_log_a
{
  key change_id          as ChangeId,
      piruuid        as PIRUuid,
      category           as Category,
      changing_operation as ChangingOperation,
      changed_field_name as ChangedFieldName,
      changed_value      as ChangedValue,
      existing_value     as ExistingValue,
      text               as Text,
      created_by         as CreatedBy,
      created_at         as CreatedAt
}
