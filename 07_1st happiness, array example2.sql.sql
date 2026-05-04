--1st happiness, array example2, i was able to fetch display all 
--the first_name from the actual HR.EMPLOYEES db on this website

DECLARE
    CURSOR c_customers IS
    SELECT FIRST_NAME from HR.EMPLOYEES;
    type c_list IS VARRAY(200) OF HR.EMPLOYEES.FIRST_NAME%type;
    FIRST_NAME c_list:= c_list();
    counter integer:= 0;

begin
    for n IN c_customers LOOP
        counter:= counter + 1;
        FIRST_NAME.extend;
        FIRST_NAME(counter):= n.FIRST_NAME;
        dbms_output.put_line('Customers (' || counter || ') : ' || FIRST_NAME(counter));
    END LOOP;
END;