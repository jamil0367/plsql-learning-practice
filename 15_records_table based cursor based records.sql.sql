--records table based / cursor based
DECLARE 
    customer_rec customers%rowtype; --table based

BEGIN
    SELECT * INTO customer_rec
    FROM CUSTOMERS
    WHERE ID = 3;
    dbms_output.put_line('CUSTOMER ID: ' || customer_rec.ID);
    dbms_output.put_line('CUSTOMER name: ' || customer_rec.NAME);
    dbms_output.put_line('CUSTOMER address: ' || customer_rec.address);
    dbms_output.put_line('CUSTOMER salary: ' || customer_rec.SALARY);
    dbms_output.put_line('CUSTOMER age: ' || customer_rec.AGE);
end;
