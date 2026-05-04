--records: cursor based 
DECLARE
    CURSOR customer_cur IS
        SELECT ID, NAME, ADDRESS
        FROM CUSTOMERS;
    customer_rec customer_cur%rowtype;

BEGIN
    OPEN customer_cur;
    LOOP
        FETCH customer_cur into customer_rec;
        EXIT WHEN customer_cur%notfound;
        dbms_output.put_line(customer_rec.id || ': ' || customer_rec.name || ': ' || customer_rec.address );
    END LOOP;
END;
