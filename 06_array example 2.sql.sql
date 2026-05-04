-- tested on oracle apex, with the table CURSORT, LITTLE HAPPINESS

DECLARE
    CURSOR c_customers IS
    SELECT name from customers;
    type c_list IS VARRAY(6) OF customers.name%type;
    name_list c_list:= c_list();
    counter integer:= 0;

begin
    for n IN c_customers LOOP
        counter:= counter + 1;
        name_list.extend;
        name_list(counter):= n.name;
        dbms_output.put_line('Customers (' || counter || ') : ' || name_list(counter));
    END LOOP;
END;