--TESTED IN ORACLE APEX ACCOUNT. FUNCTION WAS CREATED.

CREATE OR REPLACE FUNCTION totalCustomers
RETURN number IS
    total number(2):= 0;

BEGIN
    SELECT COUNT(*) INTO total
    FROM CURSORT;

    return total;
END;

-- BELOW IS CALLING OF THIS FUNCTION

DECLARE 
    c number(2);
BEGIN
    c:= totalCustomers();
    dbms_output.put_line('Total number of Customers: '|| c);
END;
