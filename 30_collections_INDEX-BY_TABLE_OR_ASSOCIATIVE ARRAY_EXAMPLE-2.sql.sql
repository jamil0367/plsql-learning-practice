--INDEX-BY TABLE OR ASSOCIATIVE ARRAY EXAMPLE 2

DECLARE 
    CURSOR c_customer IS
        SELECT name FROM CUSTOMERS;
    TYPE c_list IS TABLE OF customers.NAME%type INDEX BY binary_integer;
    name_list c_list;
    counter integer := 0;

BEGIN
    FOR n IN c_customer LOOP
        counter := counter + 1;
        name_list(counter) := n.name;
        dbms_output.put_line
        ('Customer:  (' || counter || ': )' || name_list(counter));
    END LOOP;
END;
