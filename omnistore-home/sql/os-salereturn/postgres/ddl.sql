-- liquibase formatted sql
-- changeset ddl_initial:8.1_103_041223 splitStatements:false

  
  SET search_path TO omnistore_salesreturn;
  
CREATE TABLE pos_emp_disc
(
    emp_disc_grp_id integer NOT NULL,
    emp_disc_val numeric(16,5),
    emp_disc_per numeric(16,5),
    pos_crt_by character varying(32) ,
    pos_crt_on timestamp without time zone,
    pos_mod_by character varying(32) ,
    pos_mod_on timestamp without time zone,
    CONSTRAINT pos_emp_disc_pkey PRIMARY KEY (emp_disc_grp_id)
);	
	
CREATE TABLE pos_ful_sta
(
    id_trn character varying(32)  NOT NULL,
    cart_id character varying(100)  NOT NULL,
    id_bsngp character varying(32)  NOT NULL,
    id_opr character varying(32)  NOT NULL,
    status character varying(32)  NOT NULL,
    pos_crt_on timestamp without time zone,
    pos_mod_on timestamp without time zone,
    CONSTRAINT pos_ful_sta_pkey PRIMARY KEY (id_trn)
);

CREATE TABLE pos_rtn_history
(
    id_trn character varying(32)  NOT NULL,
    pos_rtn_itm_xml text ,
    pos_rtn_tnd_xml text ,
    pos_crt_on timestamp without time zone,
    pos_mod_on timestamp without time zone,
    CONSTRAINT pos_rtn_history_pkey PRIMARY KEY (id_trn)
);

CREATE TABLE pos_rtn_tracker
(
    id_trn character varying(32)  NOT NULL,
    pos_rtn_tracker_xml text ,
    rtn_store_status character varying(2) ,
    rtn_central_status character varying(2) ,
    pos_crt_on timestamp without time zone,
    pos_mod_on timestamp without time zone,
    CONSTRAINT pos_rtn_tracker_pkey PRIMARY KEY (id_trn)
);

CREATE TABLE pos_rtn_lock_status
(
    id_trn character varying(32)  NOT NULL,
    id_bsn_un character varying(32)  NOT NULL,
    id_opr character varying(32)  NOT NULL,
    id_ws character varying(32)  NOT NULL,
    lock_flag character varying(1) ,
    lock_timestamp timestamp without time zone,
    unlock_timestamp timestamp without time zone,
    CONSTRAINT pos_rtn_lock_status_pkey PRIMARY KEY (id_trn, id_bsn_un, id_opr, id_ws)
);

CREATE TABLE pos_trn_sta
(
    id_trn character varying(32)  NOT NULL,
    dc_dy_bsn date,
    id_bsn_un character varying(32) ,
    id_ws character varying(32) ,
    id_opr_spnd character varying(32) ,
    trn_sta character varying(20) ,
    id_opr_resm character varying(32) ,
    fl_trg_trn integer,
    susp_trn_idn character varying(100) ,
    susp_trn_pos_log text ,
    trn_timestamp timestamp without time zone,
    prnt_cnt integer,
    checkout_stream bytea,
    bskt_type character(100) ,
    CONSTRAINT pos_trn_sta_pkey PRIMARY KEY (id_trn)
);

CREATE TABLE pos_omnistore_db_version
(
  db_name character varying(40) NOT NULL,
  db_version character varying(40) NOT NULL,
  db_license character varying(255),
  db_revision_date timestamp without time zone,
  db_change_details text,
  CONSTRAINT pos_omnistore_db_version_pkey PRIMARY KEY (db_name, db_version)
);

CREATE TABLE pos_str_cpn
(
  str_cp_id character varying(50) NOT NULL,
  id_bsn_un character varying(32),
  eff_dt timestamp without time zone,
  exp_dt timestamp without time zone,
  mo_vl_fc_gf_cf numeric(16,5),
  pos_crt_on timestamp without time zone,
  pos_mod_on timestamp without time zone,
  CONSTRAINT pos_str_cpn_pkey PRIMARY KEY (str_cp_id)
);

ALTER TABLE pos_str_cpn ALTER COLUMN str_cp_id TYPE character varying(150);

ALTER TABLE pos_trn_sta ADD cust_ref varchar(255);

-- changeset ddl_initial:8.1_104_280624
ALTER TABLE omnistore_salesreturn.pos_trn_sta ADD susp_rsn varchar(255), add trn_tot_amt  DECIMAL(16, 5);

-- changeset ddl_initial:8.1_105_191124
alter table omnistore_salesreturn.pos_trn_sta alter column id_opr_spnd type varchar(255);

-- changeset ddl_initial:8.1_105_191124_1
alter table omnistore_salesreturn.pos_trn_sta alter column id_opr_spnd type varchar(64);

-- changeset ddl_initial:8.1_106_201124
alter table omnistore_salesreturn.pos_trn_sta alter column id_opr_resm type varchar(64);

-- changeset ddl_initial:8.1_107_261124
CREATE TABLE omnistore_salesreturn.pos_slsrtn_audit_trail
(
    audit_trail_id character varying(255) NOT NULL,
    app_name character varying(255),
    request_type character varying(255),
    service_name character varying(255),
    operator_id character varying(255),
    client_ip_addr character varying(255),
    request_url character varying(255),
    response_code character varying(255),
    request_payload text,
    response_payload text,
    request_payload_json jsonb,
    response_payload_json jsonb,
    request_date timestamp without time zone,
    CONSTRAINT pos_slsrtn_audit_trail_pkey PRIMARY KEY (audit_trail_id)
);

-- changeset ddl_initial:8.1_108_030125 splitStatements:false
CREATE SEQUENCE IF NOT EXISTS omnistore_salesreturn.arch_purg_audit_sl_no_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    MAXVALUE 2147483647
    CACHE 1;
	
CREATE TABLE IF NOT EXISTS omnistore_salesreturn.arch_purg_audit
(
    sl_no integer NOT NULL DEFAULT nextval('omnistore_salesreturn.arch_purg_audit_sl_no_seq'::regclass),
    job_name character varying(32) ,
    table_name character varying(32) ,
    rows_impacted integer,
    job_start_time timestamp without time zone,
    job_end_time timestamp without time zone,
    job_status character varying(15) ,
    CONSTRAINT arch_purg_audit_pkey PRIMARY KEY (sl_no)
);

create or replace procedure omnistore_salesreturn.salesreturn_purge_db(
	job_name varchar(40),
	posting_date date,
	INOUT v_job_exec_start_time timestamp without time zone default null,
    INOUT v_job_exec_end_time timestamp without time zone default null,
    INOUT v_process_count bigint default 0, 
    INOUT v_failed_count bigint default 0,
	inout v_err_msg character varying(2000) default null,
	inout v_status character varying(15) default null
) 
language plpgsql    
as $$
begin
	DECLARE
		post_date date:=posting_date;
		row_cnt integer:=0;
		table_nm varchar(50);
		nm_jb varchar(50):=job_name;
		v_start timestamp without time zone;
		v_end timestamp without time zone;
		job_start timestamp without time zone;
		job_end timestamp without time zone;
		row_cnt1 integer;
		cnt_processed integer:=0;
		cnt_failed integer:=0;
		cnt_total integer:=0;
		v_state   TEXT;
		v_msg     TEXT;
		v_detail  TEXT;
		v_hint    TEXT;
		v_context TEXT;
		
	BEGIN
		job_start:=clock_timestamp();
	
		if job_name = 'slsrtn_audit_purge_job' then 

		
		v_start:=clock_timestamp();	
			
		 Execute ('select * from omnistore_salesreturn.pos_slsrtn_audit_trail where SUBSTRING(cast(request_date as text),1 , 10 )<='||''''||cast(post_date as text)||'''');
			
		GET DIAGNOSTICS row_cnt1 := ROW_COUNT;
				
		cnt_total:=cnt_total+row_cnt1;
			
		Execute ('delete from omnistore_salesreturn.pos_slsrtn_audit_trail where SUBSTRING(cast(request_date as text),1 , 10 )<='||''''||cast(post_date as text)||'''');
				
		GET DIAGNOSTICS row_cnt := ROW_COUNT;
			
		cnt_processed:=cnt_processed+row_cnt;
				
		v_end:=clock_timestamp();
				
		execute('insert into omnistore_salesreturn.arch_purg_audit (job_name,table_name,rows_impacted,job_start_time,job_end_time,job_status) 
		values ('''||nm_jb||''',''pos_slsrtn_audit_trail'','||row_cnt||','''||v_start||''','''||v_end||''',''Success'')');
			
		cnt_failed:=cnt_total-cnt_processed;
		
		end if;
		
		job_end:=clock_timestamp();
		
		v_job_exec_start_time:=job_start;
		v_job_exec_end_time:=job_end;
		v_process_count:=cnt_processed; 
		v_failed_count:=cnt_failed;
		v_err_msg:='';
		v_status:='Success';
		
		exception when others then 

		get stacked diagnostics
        v_state   = returned_sqlstate,
        v_msg     = message_text,
        v_detail  = pg_exception_detail,
        v_hint    = pg_exception_hint,
        v_context = pg_exception_context;
		


		job_end:=clock_timestamp();
		v_job_exec_start_time:=job_start;
		v_job_exec_end_time:=job_end;
		v_process_count:=0; 
		v_failed_count:=cnt_processed;
		v_err_msg:='Got exception : state :'||v_state||' message: '||v_msg||' detail : '||v_detail||' hint   : '||v_hint||' context: '||v_context;
		v_status:='Failure';

 


end;
end;
$$
;

-- changeset ddl_initial:8.1_109_090125 

ALTER TABLE omnistore_salesreturn.pos_rtn_tracker ADD pos_ext_strng1 VARCHAR(255);

-- changeset ddl_initial:8.1_110_310125
create index idx_pos_ext_string1 on omnistore_salesreturn.pos_rtn_tracker(pos_ext_strng1); 

-- changeset ddl_initial:8.1_111_160425 splitStatements:false
alter table omnistore_salesreturn.arch_purg_audit add dc_dy_bsn date;

create or replace procedure omnistore_salesreturn.salesreturn_purge_db(
	job_name varchar(40),
	posting_date date,
	INOUT v_job_exec_start_time timestamp without time zone default null,
    INOUT v_job_exec_end_time timestamp without time zone default null,
    INOUT v_process_count bigint default 0, 
    INOUT v_failed_count bigint default 0,
	inout v_err_msg character varying(2000) default null,
	inout v_status character varying(15) default null
) 
language plpgsql    
as $$
begin
	DECLARE
		post_date date:=posting_date;
		row_cnt integer:=0;
		table_nm varchar(50);
		nm_jb varchar(50):=job_name;
		v_start timestamp without time zone;
		v_end timestamp without time zone;
		job_start timestamp without time zone;
		job_end timestamp without time zone;
		row_cnt1 integer;
		cnt_processed integer:=0;
		cnt_failed integer:=0;
		cnt_total integer:=0;
		v_state   TEXT;
		v_msg     TEXT;
		v_detail  TEXT;
		v_hint    TEXT;
		v_context TEXT;
		
	BEGIN
		job_start:=clock_timestamp();
	
		if job_name = 'slsrtn_audit_purge_job' then 

		
		v_start:=clock_timestamp();	
			
		 Execute ('select * from omnistore_salesreturn.pos_slsrtn_audit_trail where SUBSTRING(cast(request_date as text),1 , 10 )<='||''''||cast(post_date as text)||'''');
			
		GET DIAGNOSTICS row_cnt1 := ROW_COUNT;
				
		cnt_total:=cnt_total+row_cnt1;
			
		Execute ('delete from omnistore_salesreturn.pos_slsrtn_audit_trail where SUBSTRING(cast(request_date as text),1 , 10 )<='||''''||cast(post_date as text)||'''');
				
		GET DIAGNOSTICS row_cnt := ROW_COUNT;
			
		cnt_processed:=cnt_processed+row_cnt;
				
		v_end:=clock_timestamp();
				
		execute('insert into omnistore_salesreturn.arch_purg_audit (job_name,table_name,rows_impacted,job_start_time,job_end_time,job_status) 
		values ('''||nm_jb||''',''pos_slsrtn_audit_trail'','||row_cnt||','''||v_start||''','''||v_end||''',''Success'')');
			
		cnt_failed:=cnt_total-cnt_processed;
		
		end if;
		
		job_end:=clock_timestamp();
		
		v_job_exec_start_time:=job_start;
		v_job_exec_end_time:=job_end;
		v_process_count:=cnt_processed; 
		v_failed_count:=cnt_failed;
		v_err_msg:='';
		v_status:='Success';
		
		exception when others then 

		get stacked diagnostics
        v_state   = returned_sqlstate,
        v_msg     = message_text,
        v_detail  = pg_exception_detail,
        v_hint    = pg_exception_hint,
        v_context = pg_exception_context;
		


		job_end:=clock_timestamp();
		v_job_exec_start_time:=job_start;
		v_job_exec_end_time:=job_end;
		v_process_count:=0; 
		v_failed_count:=cnt_processed;
		v_err_msg:='Got exception : state :'||v_state||' message: '||v_msg||' detail : '||v_detail||' hint   : '||v_hint||' context: '||v_context;
		v_status:='Failure';

 


end;
end;
$$
;
