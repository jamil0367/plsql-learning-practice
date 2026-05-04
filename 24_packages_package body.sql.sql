--create package body

CREATE OR REPLACE PACKAGE BODY cust_sal AS
    PROCEDURE find_sal(c_id customers.id%type) IS
    c_sal customers.salary%type;
    BEGIN
        SELECT SALARY into c_sal
        FROM CUSTOMERS
        WHERE id= c_id;
        dbms_output.put_line('salary: '|| c_sal);
    END find_sal;
END cust_sal;
/







