@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Attachments'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define  view entity ZC_R2R_ATT as select from zr2r_pir_attmnt
association to parent ZR2R_PIR_REG as _Reg on   _Reg.UUID = $projection.UUID //_Reg.ProjectID = $projection.ProjectID

{


    key zzcounter as Zzcounter,
key piruuid as UUID,
key attid as  attid,
 zzproj_id as ProjectID,
     zzfile_name as ZzfileName,
     @Semantics.mimeType: true
    zzfile_type as ZzfileType,
    zzattachment_type as ZzattachmentType,
        @Semantics.largeObject : { mimeType: 'ZzfileType', 
   fileName: 'ZzfileName',
    contentDispositionPreference: #INLINE }
    zzattachment as Zzattachment,

    _Reg
  
}
