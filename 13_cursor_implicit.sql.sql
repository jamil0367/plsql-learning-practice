--implicit cursor

DECLARE
    total_rows number(2);
BEGIN
    UPDATE CUSTOMERS
    SET SALARY = SALARY -10000;
    IF sql%notfound THEN
        dbms_output.put_line('no records found: ');
    ELSIF sql%found THEN
        total_rows:= sql%rowcount;
        dbms_output.put_line(total_rows || ' customer selected');
    END IF;
END;