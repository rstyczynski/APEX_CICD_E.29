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


-- sqlcl_snapshot {"hash":"12ddfa1b1a03d09b7a42e7f3f9ca60785122bcf9","type":"PROCEDURE","name":"HELLO_CONSUMER","schemaName":"E29_AUTHOR","sxml":""}