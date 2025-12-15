-- liquibase formatted sql
-- changeset dml_initial:8.1_103_041223
SET search_path TO omnistore_salesreturn;

INSERT INTO pos_emp_disc (emp_disc_grp_id, emp_disc_val, emp_disc_per, pos_crt_by, pos_crt_on, pos_mod_by, pos_mod_on) VALUES (999999, 10.00000, 5.00000, 'OmniAdmin', '2013-02-02 00:00:00', 'OmniAdmin', '2013-02-02 00:00:00');

INSERT INTO pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_100_200420', NULL, '2020-04-20 20:00:00', '1. pos_omnistore_db_version table has been added to maintain the versioning. ');

INSERT INTO pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_101_180920', NULL, '2020-09-20 20:00:00', '1. pos_str_cpn table has been added . 2. New rows added to pos_str_cpn table . ');

INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('SC00001', NULL, '2013-02-02 00:00:00', '2049-02-02 00:00:00', 5.00000, '2013-02-02 00:00:00', '2013-02-02 00:00:00');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('SC00002', NULL, '2013-02-02 00:00:01', '2049-02-02 00:00:01', 10.00000, '2013-02-02 00:00:01', '2013-02-02 00:00:01');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('SC00003', NULL, '2013-02-02 00:00:02', '2049-02-02 00:00:02', 15.00000, '2013-02-02 00:00:02', '2013-02-02 00:00:02');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('SC00004', NULL, '2013-02-02 00:00:03', '2049-02-02 00:00:03', 20.00000, '2013-02-02 00:00:03', '2013-02-02 00:00:03');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('SC00005', NULL, '2013-02-02 00:00:04', '2049-02-02 00:00:04', 25.00000, '2013-02-02 00:00:04', '2013-02-02 00:00:04');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('SC00006', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 30.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');

INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('45454545454', NULL, '2015-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('45879698985', NULL, '2015-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234568888', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('42234568888', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570000', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('42234570000', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234580000', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('42234580000', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234590000', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234600000', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('43333333333', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('44444444444', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('46666666666', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('45555555555', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570001', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570002', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570003', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570004', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570005', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570006', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570007', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('41234570008', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('566666666661', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('598756321632', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');
INSERT INTO pos_str_cpn (str_cp_id, id_bsn_un, eff_dt, exp_dt, mo_vl_fc_gf_cf, pos_crt_on, pos_mod_on) VALUES ('SC00000', NULL, '2013-02-02 00:00:05', '2049-02-02 00:00:05', 5.00000, '2013-02-02 00:00:05', '2013-02-02 00:00:05');

INSERT INTO pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_102_171120', NULL, '2020-11-17 20:00:00', '1. Modified data type size of str_cp_id column of table pos_str_cpn ');

INSERT INTO pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_103_041223', NULL, '2023-12-04 20:00:00', '1. A new column cust_ref has been added in pos_trn_sta table.');

-- changeset dml_initial:8.1_104_280624
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_104_280624', NULL, '2024-06-28 20:00:00', '1. New columns susp_rsn and trn_tot_amt have been added in pos_trn_sta table.');

-- changeset dml_initial:8.1_105_191124
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_105_191124', NULL, '2024-11-19 20:00:00', '1. id_opr_spnd column in pos_trn_sta table datatype has changed to varchar(255)');
-- changeset dml_initial:8.1_105_191124_1
delete from omnistore_salesreturn.pos_omnistore_db_version where db_version = 'DM_V1.0_105_191124';

INSERT INTO omnistore_salesreturn.pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_105_191124', NULL, '2024-11-19 20:00:00', '1. id_opr_spnd column in pos_trn_sta table datatype has changed to varchar(64)');

-- changeset dml_initial:8.1_106_201124
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_106_201124', NULL, '2024-11-20 20:00:00', '1. Length of column id_opr_resm has been changed from 32 to 64 in pos_trn_sta table');

-- changeset dml_initial:8.1_107_261124
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_107_261124', NULL, '2024-11-26 20:00:00', '1. New table pos_slsrtn_audit_trail has been created.');

-- changeset dml_initial:8.1_108_030125
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_108_030125', NULL, '2025-01-03 20:00:00', '1. Purging script has been modified for postgresql db. 2.arch_purg_audit table is created in postgres db');

-- changeset dml_initial:8.1_109_090125
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_109_090125', NULL, '2025-01-09 20:00:00', '1. pos_ext_strng1 column has been added in  pos_rtn_tracker table');

-- changeset dml_initial:8.1_110_310125
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version 
VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_110_310125', NULL, '2025-01-31 20:00:00', '1. Index has been created on pos_ext_strng1 column of pos_rtn_tracker table');

-- changeset dml_initial:8.1_111_160425
INSERT INTO omnistore_salesreturn.pos_omnistore_db_version 
VALUES ('POS_OMNISTORE_SALESRETURN_1.0', 'DM_V1.0_111_160425', NULL, '2025-04-16 20:00:00', '1. Purging script has been modified with audit changes. 2.arch_purg_audit table has been created for mysql and sqlserver dbs 3. column dc_dy_bsn has been added in postgres');
