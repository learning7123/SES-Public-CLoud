@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view of PIR Attachment'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_r2r_pir_att as projection on ZC_R2R_ATT 
{
    key Zzcounter,
    key UUID,
    key attid,
    ProjectID,
    ZzfileName,
    ZzfileType,
    ZzattachmentType,
      @Semantics.largeObject : { mimeType: 'ZzfileType', 
   fileName: 'ZzfileName',
    contentDispositionPreference: #INLINE }
    Zzattachment,
    /* Associations */
    _Reg : redirected to parent ZC_R2R_PIR_REG
}
