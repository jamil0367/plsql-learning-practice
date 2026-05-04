declare 
    a number;

procedure squareNum(x in out number) IS
BEGIN
    x:= x * x;
end;


BEGIN
    a:= 23;
    squareNum(a);
    dbms_output.put_line('square of 23: ' || a);
end;
