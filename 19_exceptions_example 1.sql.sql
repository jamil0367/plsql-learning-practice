DECLARE
    c_id customers.id%type:= 8;
    c_name customers.name%type;
    c_addr customers.address%type;
BEGIN
    SELECT name, address into c_name, c_addr
    from CUSTOMERS
    WHERE ID = c_id;
    dbms_output.put_line('Name: '|| c_name);
    dbms_output.put_line('Address: '|| c_addr);

EXCEPTION
    WHEN no_data_found THEN
        dbms_output.put_line('no such customer ');
    WHEN OTHERS THEN
        dbms_output.put_line('Error');
END;
