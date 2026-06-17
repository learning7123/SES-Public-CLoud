CLASS zcl_test_populate DEFINITION
 PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES: if_oo_adt_classrun,
     if_apj_dt_exec_object,if_apj_rt_exec_object.

  PRIVATE SECTION.
    METHODS: insert_sample_data.

ENDCLASS.



CLASS ZCL_TEST_POPULATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    TRY.
        insert_sample_data( ).
        out->write( `Sample data inserted successfully.` ).
      CATCH cx_root INTO DATA(lx_error).
        out->write( |Error: { lx_error->get_text( ) }| ).
    ENDTRY.
  ENDMETHOD.


  METHOD insert_sample_data.
*    DATA : gt_data TYPE TABLE OF zr2r_pir_review,
*           gs_data TYPE zr2r_pir_review.
*
*    " Department 01: Aero
*  gs_data-zzdepartment = '01'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Aero HQ'.
*  gs_data-zzdeptdesc   = 'Aero'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '01'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'TEST'.
*  gs_data-zzdeptdesc   = 'Aero'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '01'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'Sales Aero'.
*  gs_data-zzdeptdesc   = 'Aero'.
*  APPEND gs_data TO gt_data.
*
*  " Department 02: Development
*  gs_data-zzdepartment = '02'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Development'.
*  gs_data-zzdeptdesc   = 'Development'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '02'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'Development HQ'.
*  gs_data-zzdeptdesc   = 'Development'.
*  APPEND gs_data TO gt_data.
*
*  " Department 03: Engineering & Operations
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Chief Technology Officer'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'Customer Operations'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'E&O Program Office'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'Information & Cyber Security'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '05'.
*  gs_data-zzteamdesc   = 'Information Technology'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '06'.
*  gs_data-zzteamdesc   = 'Infrastructure Engineering & Operations'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '07'.
*  gs_data-zzteamdesc   = 'Satellite Engineering & Operations'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '08'.
*  gs_data-zzteamdesc   = 'Service Engineering & Delivery'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '09'.
*  gs_data-zzteamdesc   = 'Space Procurement Programmes'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '10'.
*  gs_data-zzteamdesc   = 'Space Software Systems'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '03'.
*  gs_data-zzteam       = '11'.
*  gs_data-zzteamdesc   = 'Video HW/SW Engineering'.
*  gs_data-zzdeptdesc   = 'Engineering & Operations'.
*  APPEND gs_data TO gt_data.
*
*  " Department 04: Enterprise & Cloud
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'E&C Americas'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'E&C APAC'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'E&C Commercial Account Management'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'E&C Europe & Africa'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '05'.
*  gs_data-zzteamdesc   = 'E&C Market Dev. & Bid Management'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '06'.
*  gs_data-zzteamdesc   = 'E&C MECA'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '07'.
*  gs_data-zzteamdesc   = 'E&C Partner Management'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '08'.
*  gs_data-zzteamdesc   = 'E&C Service Delivery'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '09'.
*  gs_data-zzteamdesc   = 'Enterprise & Cloud HQ'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '04'.
*  gs_data-zzteam       = '10'.
*  gs_data-zzteamdesc   = 'E&C Solutions Engineering'.
*  gs_data-zzdeptdesc   = 'Enterprise & Cloud'.
*  APPEND gs_data TO gt_data.
*
*  " Department 05: Finance
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Accounting, Consolidation & Reporting'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'Chief Financial Officer'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'E&C Finance and Commercial Management'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'FP&A and Business Performance Analysis'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '05'.
*  gs_data-zzteamdesc   = 'Insurance'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '06'.
*  gs_data-zzteamdesc   = 'Investor Relations'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '07'.
*  gs_data-zzteamdesc   = 'Media Finance & Commercial Management'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '08'.
*  gs_data-zzteamdesc   = 'Mobility Finance & Commerical Management'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '09'.
*  gs_data-zzteamdesc   = 'Order-to-Cash'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '10'.
*  gs_data-zzteamdesc   = 'Strategic Finance'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '11'.
*  gs_data-zzteamdesc   = 'Tax and Transfer Pricing'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '12'.
*  gs_data-zzteamdesc   = 'Treasury'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '05'.
*  gs_data-zzteam       = '13'.
*  gs_data-zzteamdesc   = 'Vendor Management and Procurement'.
*  gs_data-zzdeptdesc   = 'Finance'.
*  APPEND gs_data TO gt_data.
*
*  " Department 06: Legal and Regulatory
*  gs_data-zzdepartment = '06'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Chief Legal Officer'.
*  gs_data-zzdeptdesc   = 'Legal and Regulatory'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '06'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'Commercial Legal Services'.
*  gs_data-zzdeptdesc   = 'Legal and Regulatory'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '06'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'Environmental Social and Governance'.
*  gs_data-zzdeptdesc   = 'Legal and Regulatory'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '06'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'Legal Services Corporate and Finance'.
*  gs_data-zzdeptdesc   = 'Legal and Regulatory'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '06'.
*  gs_data-zzteam       = '05'.
*  gs_data-zzteamdesc   = 'Legal Services Tech, P&I & Development'.
*  gs_data-zzdeptdesc   = 'Legal and Regulatory'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '06'.
*  gs_data-zzteam       = '06'.
*  gs_data-zzteamdesc   = 'Regulatory Affairs & Govt Strategy'.
*  gs_data-zzdeptdesc   = 'Legal and Regulatory'.
*  APPEND gs_data TO gt_data.
*
*  " Department 07: M&A and Development
*  gs_data-zzdepartment = '07'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'M&A and Development'.
*  gs_data-zzdeptdesc   = 'M&A and Development'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '07'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'M&A and Development HQ'.
*  gs_data-zzdeptdesc   = 'M&A and Development'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '07'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'Product & Fleet Advancement'.
*  gs_data-zzdeptdesc   = 'Strategy'.
*  APPEND gs_data TO gt_data.
*
*  " Department 08: Maritime
*  gs_data-zzdepartment = '08'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Maritime Sales'.
*  gs_data-zzdeptdesc   = 'Maritime'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '08'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'Maritime Service Delivery'.
*  gs_data-zzdeptdesc   = 'Maritime'.
*  APPEND gs_data TO gt_data.
*
*  " Department 09: Market Verticals Support
*  gs_data-zzdepartment = '09'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Commercial Operations'.
*  gs_data-zzdeptdesc   = 'Market Verticals Support'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '09'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'Marketing and Communications'.
*  gs_data-zzdeptdesc   = 'Market Verticals Support'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '09'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'Vertical Markets HQ'.
*  gs_data-zzdeptdesc   = 'Market Verticals Support'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '09'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'Yield Excellence'.
*  gs_data-zzdeptdesc   = 'Market Verticals Support'.
*  APPEND gs_data TO gt_data.
*
*  " Department 10: Media
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'HD Plus Germany'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'HD Plus Ghana'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'Media Commercial Account Management'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'Media HQ'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '05'.
*  gs_data-zzteamdesc   = 'Media Sales APAC & Africa'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '07'.
*  gs_data-zzteamdesc   = 'Media Sales EMEA'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '08'.
*  gs_data-zzteamdesc   = 'Media Sales LATAM & Caribbean'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '09'.
*  gs_data-zzteamdesc   = 'Media Sales North America'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '10'.
*  gs_data-zzteamdesc   = 'Media Sales YahLive'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '11'.
*  gs_data-zzteamdesc   = 'Media Sol. Eng. & Service Delivery'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '10'.
*  gs_data-zzteam       = '12'.
*  gs_data-zzteamdesc   = 'S&E UK, France, Spain'.
*  gs_data-zzdeptdesc   = 'Media'.
*  APPEND gs_data TO gt_data.
*
*  " Department 11: People & Culture
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Chief People Officer'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'People Analytics, Payroll & Mobility'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'People Operations'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'Process, Improvement and Change'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '05'.
*  gs_data-zzteamdesc   = 'Reward & Benefits'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '06'.
*  gs_data-zzteamdesc   = 'Talent & Culture E&O and P&I'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '07'.
*  gs_data-zzteamdesc   = 'Talent & Culture Vertical Markets & Supp'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '08'.
*  gs_data-zzteamdesc   = 'Talent Acquisition, Management & DEI'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '11'.
*  gs_data-zzteam       = '09'.
*  gs_data-zzteamdesc   = 'Talent, Development & Enablement'.
*  gs_data-zzdeptdesc   = 'People & Culture'.
*  APPEND gs_data TO gt_data.
*
*  " Department 12: President and CEO office
*  gs_data-zzdepartment = '12'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Internal Audit'.
*  gs_data-zzdeptdesc   = 'President and CEO office'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '12'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'President and CEO'.
*  gs_data-zzdeptdesc   = 'President and CEO office'.
*  APPEND gs_data TO gt_data.
*
*  " Department 13: Product & Innovation
*  gs_data-zzdepartment = '13'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'Future Business & Innovation'.
*  gs_data-zzdeptdesc   = 'Product & Innovation'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '13'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'IRIS2'.
*  gs_data-zzdeptdesc   = 'Product & Innovation'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '13'.
*  gs_data-zzteam       = '03'.
*  gs_data-zzteamdesc   = 'New Systems Execution'.
*  gs_data-zzdeptdesc   = 'Product & Innovation'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '13'.
*  gs_data-zzteam       = '04'.
*  gs_data-zzteamdesc   = 'Product & Innovation HQ'.
*  gs_data-zzdeptdesc   = 'Product & Innovation'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '13'.
*  gs_data-zzteam       = '05'.
*  gs_data-zzteamdesc   = 'Product Strategy, Management & Develop.'.
*  gs_data-zzdeptdesc   = 'Product & Innovation'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '13'.
*  gs_data-zzteam       = '06'.
*  gs_data-zzteamdesc   = 'Spectrum Management and Development'.
*  gs_data-zzdeptdesc   = 'Product & Innovation'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '13'.
*  gs_data-zzteam       = '07'.
*  gs_data-zzteamdesc   = 'Systems Engineering'.
*  gs_data-zzdeptdesc   = 'Product & Innovation'.
*  APPEND gs_data TO gt_data.
*
*  " Department 14: Space & Defense
*  gs_data-zzdepartment = '14'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'SES Space & Defense ROW'.
*  gs_data-zzdeptdesc   = 'Space & Defense'.
*  APPEND gs_data TO gt_data.
*
*  gs_data-zzdepartment = '14'.
*  gs_data-zzteam       = '02'.
*  gs_data-zzteamdesc   = 'SES Space & Defense US'.
*  gs_data-zzdeptdesc   = 'Space & Defense'.
*  APPEND gs_data TO gt_data.
*
*  " Department 15: TEST - Strategy Deparment Change
*  gs_data-zzdepartment = '15'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'TEST - Strategy Deparment Change'.
*  gs_data-zzdeptdesc   = 'TEST - Strategy Deparment Change'.
*  APPEND gs_data TO gt_data.
*
*  " Department 16: TEST department
*  gs_data-zzdepartment = '16'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'TEST department'.
*  gs_data-zzdeptdesc   = 'TEST department'.
*  APPEND gs_data TO gt_data.
*
*  " Department 17: TEST - Strategy Deparment Change
*  gs_data-zzdepartment = '17'.
*  gs_data-zzteam       = '01'.
*  gs_data-zzteamdesc   = 'TEST - Strategy Deparment Change'.
*  gs_data-zzdeptdesc   = 'TEST - Strategy Deparment Change'.
*  APPEND gs_data TO gt_data.
*
*
*   INSERT zr2r_pir_review FROM TABLE @gt_data.
data : lt_table type TABLE of zr2r_pir_pjtyp,
ls_table type zr2r_pir_pjtyp.

*select * from zr2r_pir_pjtyp into TABLE @lt_Table.
delete from zr2r_pir_det_d UP TO 50 rows.

*ls_table-value = 'X'.
*ls_table-pityp = 'Value'.
*append ls_table to lt_table.
*ls_table-value = 'N'.
*ls_table-pityp = 'Value'.
*append ls_table to lt_table.
*ls_table-value = '01'.
*ls_table-pityp = 'Type'.
*append ls_table to lt_table.
*ls_table-value = '02'.
*ls_table-pityp = 'Type'.
*append ls_table to lt_table.
*
*
*ls_table-value = 'X'.
*ls_table-pityp = 'Final'.
*append ls_table to lt_table.
*ls_table-value = 'N'.
*ls_table-pityp = 'Final'.
*append ls_table to lt_table.
*ls_table-value = 'P'.
*ls_table-pityp = 'Final'.
*append ls_table to lt_table.
*ls_table-value = '1'.
*ls_table-pityp = 'Out'.
*append ls_table to lt_table.
*ls_table-value = '2'.
*ls_table-pityp = 'Out'.
*append ls_table to lt_table.
*ls_table-value = '1'.
*ls_table-pityp = 'Code'.
*append ls_table to lt_table.
*ls_table-value = '2'.
*ls_table-pityp = 'Code'.
*append ls_table to lt_table.
*ls_table-value = '1'.
*ls_table-pityp = 'SES'.
*append ls_table to lt_table.
*ls_table-value = '2'.
*ls_table-pityp = 'SES'.
*append ls_table to lt_table.
*ls_table-value = '3'.
*ls_table-pityp = 'SES'.
*append ls_table to lt_table.
*insert zr2r_pir_pjtyp from TABLE @lt_Table.
    IF sy-subrc <> 0.
      " In a real background job, you'd want more robust error handling and logging.
      " For instance, raising an exception that can be caught by the job framework,
      " or writing detailed messages to the application log (using classes like CL_ABAP_APPL_LOG).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
