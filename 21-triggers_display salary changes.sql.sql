CREATE OR REPLACE TRIGGER display_salary_changes
BEFORE DELETE OR INSERT OR UPDATE ON CUSTOMERS
FOR EACH ROW
WHEN (NEW.ID > 0)
DECLARE
    sal_diff number;
BEGIN
    sal_diff:= :NEW.salary - :OLD.salary;
    dbms_output.put_line('old salary: '|| :OLD.salary);
    dbms_output.put_line('new salary: '|| :NEW.salary);
    dbms_output.put_line('salary difference: '|| sal_diff);
END;
