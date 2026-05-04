-- package specificatin c_package
CREATE OR REPLACE PACKAGE c_package AS
    --ADDs A CUSTOMER
    PROCEDURE addCustomer(c_id customers.ID%type,
    c_name customers.NAME%type,
    c_age customers.AGE%type,
    c_addr customers.ADDRESS%type,
    c_sal customers.SALARY%type
    );

    --REMOVES A CUSTOMER
    PROCEDURE delCustomer(c_id customers.ID%type);

    --LISTS A CUSTOMER
    PROCEDURE listCustomer; 
END c_package;
