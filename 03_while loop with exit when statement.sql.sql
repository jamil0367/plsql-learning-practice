declare
    a number(2) := 10;
BEGIN
    while a < 20 LOOP
    dbms_output.put_line('value of a: ' || a);
        a := a + 1;
        --terminate loop using the EXIT WHEN statement
        EXIT WHEN a > 15;
    END LOOP;
END;
