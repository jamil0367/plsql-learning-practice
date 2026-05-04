DECLARE
    a number;
    b number;
    c number;
FUNCTION findMax(x IN number, y IN number)
RETURN number IS
    z number;
BEGIN
    IF x > y THEN
        z:= x;
    ELSE
        z:= y;
    END IF;
    RETURN Z;
END;

BEGIN
    a:= 23;
    b:= 45;
    c:= findMax(a, b);
    dbms_output.put_line('Maximum number is: ' || c);
END;
