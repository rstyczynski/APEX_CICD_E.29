-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684795118 stripComments:false  logicalFilePath:e29-hello/e29_author/procedures/hello_consumer.sql
-- sqlcl_snapshot src/database/e29_author/procedures/hello_consumer.sql:60b3958367a6ce24e3bf596eb0a917e361e3cd08:12ddfa1b1a03d09b7a42e7f3f9ca60785122bcf9:alter

create or replace procedure hello_consumer (
    p_request varchar2
) as
begin
    e29_bridge.template_write('Hello',
                              p_request,
                              'configured-greeting',
                              sys.odcivarchar2list('Hello'));
end;
/

