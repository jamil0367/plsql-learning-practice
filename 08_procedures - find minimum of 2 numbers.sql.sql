DECLARE
    a number;
    b number;
    c number;

PROCEDURE findMin(x in number, y in number, z out number) IS
BEGIN
    if x < y then
        z:= x;
    else
        z:= y;
    end if;
end;

BEGIN
    a:= 23;
    b:= 45;
    findMin(a, b, c);
    dbms_output.put_line('Minimum of 23, 45 is : ' || c);
end;
