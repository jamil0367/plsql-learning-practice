--using c_package elements
-- this code ran successfully.

DECLARE 
   code customers.id%type:= 8; 
BEGIN 
   c_package.addCustomer(7, 'Rajnish', 25, 'Chennai', 3500); 
   c_package.addCustomer(8, 'Subham', 32, 'Delhi', 7500); 
   c_package.listCustomer; 
   c_package.delCustomer(code); 
   c_package.listCustomer; 
END; 
/  