--EXCEPTION USER DEFINED 
DECLARE
    c_id customers.id%type := &cc_id;
    c_name customers.name%type;
    c_addr customers.address%type;

    --user defined exception
    ex_invalid_id EXCEPTION;
BEGIN
    IF c_id <= 0 THEN
        RAISE ex_invalid_id;
    ELSE
        SELECT name, address into c_name, c_addr
        FROM CUSTOMERS
        WHERE id = c_id;
        dbms_output.put_line('Name: '|| c_name);
        dbms_output.put_line('address: '|| c_addr);
    END IF;
EXCEPTION
    WHEN ex_invalid_id THEN
        dbms_output.put_line('ID MUST BE GREATER THEN ZERO');
    WHEN no_data_found THEN
        dbms_output.put_line('NO SUCH CUSTOMERS');
    WHEN OTHERS THEN
    dbms_output.put_line('error');
end;





