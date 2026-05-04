--PACKAGE BODY c_package
-- Package Body C_PACKAGE compiled
CREATE OR REPLACE PACKAGE BODY c_package AS
    PROCEDURE addCustomer(c_id customers.ID%type,
    c_name customers.NAME%type,
    c_age customers.AGE%type,
    c_addr customers.ADDRESS%type,
    c_sal customers.SALARY%type)
    IS
    BEGIN
        INSERT INTO CUSTOMERS (ID, NAME, AGE, ADDRESS, SALARY)
            VALUES (c_id, c_name, c_age, c_addr, c_sal);
    END addCustomer;

    PROCEDURE delCustomer(c_id customers.ID%type)
    IS
    BEGIN
        DELETE FROM CUSTOMERS
        WHERE ID = c_id;
    END delCustomer;
   
    PROCEDURE listCustomer IS
    CURSOR c_customers IS
        SELECT name FROM CUSTOMERS;
    TYPE c_list IS TABLE OF CUSTOMERS.NAME%type;
    name_list c_list := c_list();
    counter integer := 0;
    BEGIN
        FOR n IN c_customers LOOP
        counter := counter + 1;
        name_list.extend;
        name_list(counter) := n.name;
        dbms_output.put_line('Customer (' || counter || ')' || name_list(counter));
        END LOOP;
    END listCustomer;
END c_package;
