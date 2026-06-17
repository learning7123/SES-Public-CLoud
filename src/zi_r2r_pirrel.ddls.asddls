@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PIR Release'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zi_r2r_pirrel as select from zr2r_pir_details      as Detail
  /* Join PIR_DOA on MANDT and project number */
  left outer join zr2r_pir_doa        as Doa
       on //Detail.MANDT    = Doa.MANDT
       Detail.zzproj_id = Doa.pirno
  /* Join for Primary Approver (from details) */
  left outer join ZI_BPAddressDetails as Addr_Primary
    //   on Detail.MANDT         = Addr_Primary.MANDT
      on Detail.zzfpreviewer = Addr_Primary.BNAME
  /* Join DOA Approver 1 */
  left outer join ZI_BPAddressDetails as Addr_Appr1
     //  on Doa.MANDT = Addr_Appr1.MANDT
      on Doa.appr1 = Addr_Appr1.BNAME
  /* Join DOA Approver 2 */
  left outer join ZI_BPAddressDetails as Addr_Appr2
       //on Doa.MANDT = Addr_Appr2.MANDT
      on Doa.appr2 = Addr_Appr2.BNAME
  /* Join DOA Approver 3 */
  left outer join ZI_BPAddressDetails as Addr_Appr3
      // on Doa.MANDT = Addr_Appr3.MANDT
      on Doa.appr3 = Addr_Appr3.BNAME
  /* Join DOA Approver 4 */
  left outer join ZI_BPAddressDetails as Addr_Appr4
      // on Doa.MANDT = Addr_Appr4.MANDT
      on Doa.appr4 = Addr_Appr4.BNAME
  /* Join DOA Approver 5 */
  left outer join ZI_BPAddressDetails as Addr_Appr5
      // on Doa.MANDT = Addr_Appr5.MANDT
      on Doa.appr5 = Addr_Appr5.BNAME
  /* Join DOA Approver 6 */
  left outer join ZI_BPAddressDetails as Addr_Appr6
     //  on Doa.MANDT = Addr_Appr6.MANDT
      on Doa.appr6 = Addr_Appr6.BNAME
  /* Join DOA Approver 7 */
  left outer join ZI_BPAddressDetails as Addr_Appr7
     //  on Doa.MANDT = Addr_Appr7.MANDT
      on Doa.appr7 = Addr_Appr7.BNAME
  /* Join Core Reviewer from details */
  left outer join ZI_BPAddressDetails as Addr_Core
     //  on Detail.MANDT        = Addr_Core.MANDT
      on Detail.zzcoreviewer = Addr_Core.BNAME
{
  // Key fields
 // key Detail.MANDT                 as MANDT,
  key Detail.zzproj_id             as PROJECTID,
  Detail.zzrel_cp             as RELEASECODE,

  // Primary Approver from Details
  Detail.zzfpreviewer            as APPROVER_0,
  Addr_Primary.NAME_FIRST      as FIRSTNAME_0,
  Addr_Primary.NAME_LAST       as LASTNAME_0,
  Detail.zzrel_cp              as RELEASED_0,

  // Approver 1 from DOA
  Doa.appr1                  as APPROVER_1,
  Addr_Appr1.NAME_FIRST      as FIRSTNAME_1,
  Addr_Appr1.NAME_LAST       as LASTNAME_1,
  Doa.releasestate               as RELEASED_1,

  // Approver 2 from DOA
  Doa.appr2                  as APPROVER_2,
  Addr_Appr2.NAME_FIRST      as FIRSTNAME_2,
  Addr_Appr2.NAME_LAST       as LASTNAME_2,
  Doa.releasestate              as RELEASED_2,

  // Approver 3 from DOA
  Doa.appr3                  as APPROVER_3,
  Addr_Appr3.NAME_FIRST      as FIRSTNAME_3,
  Addr_Appr3.NAME_LAST       as LASTNAME_3,
  Doa.releasestate               as RELEASED_3,

  // Approver 4 from DOA
  Doa.appr4                  as APPROVER_4,
  Addr_Appr4.NAME_FIRST      as FIRSTNAME_4,
  Addr_Appr4.NAME_LAST       as LASTNAME_4,
  Doa.releasestate               as RELEASED_4,

  // Approver 5 from DOA
  Doa.appr5                  as APPROVER_5,
  Addr_Appr5.NAME_FIRST      as FIRSTNAME_5,
  Addr_Appr5.NAME_LAST       as LASTNAME_5,
  Doa.releasestate               as RELEASED_5,

  // Approver 6 from DOA
  Doa.appr6                  as APPROVER_6,
  Addr_Appr6.NAME_FIRST      as FIRSTNAME_6,
  Addr_Appr6.NAME_LAST       as LASTNAME_6,
  Doa.releasestate               as RELEASED_6,

  // Approver 7 from DOA
  Doa.appr7                  as APPROVER_7,
  Addr_Appr7.NAME_FIRST      as FIRSTNAME_7,
  Addr_Appr7.NAME_LAST       as LASTNAME_7,
  Doa.releasestate               as RELEASED_7,

  // Core Reviewer from Details
  Detail.zzcoreviewer          as APPROVER_CORE,
  Addr_Core.NAME_FIRST       as FIRSTNAME_CORE,
  Addr_Core.NAME_LAST        as LASTNAME_CORE,
  Detail.zzrel_cp            as RELEASED_CORE
}
