DECLARE 
    a number(2) := 10;
BEGIN
    while a < 20 LOOP
        dbms_output.put_line('THIS TIME value of a: ' || a);
        a := a + 1;
        IF a > 15 THEN
            --terminate the loop using the exit statement
            EXIT;
        END IF;
    END LOOP;
END;