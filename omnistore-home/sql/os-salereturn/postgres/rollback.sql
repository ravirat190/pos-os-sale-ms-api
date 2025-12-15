-- liquibase formatted sql
-- changeset rollback_initial:8.1_111_160425
delete from omnistore_salesreturn.pos_omnistore_db_version where db_version='DM_V1.0_111_160425';

delete from omnistore_salesreturn.databasechangelog where id='8.1_111_160425';

alter table omnistore_salesreturn.arch_purg_audit drop column dc_dy_bsn;

drop procedure if exists omnistore_salesreturn.salesreturn_purge_db;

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