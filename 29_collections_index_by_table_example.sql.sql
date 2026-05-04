--INDEX-BY TABLE or associative array
DECLARE 
    TYPE salary IS TABLE OF NUMBER INDEX BY VARCHAR2(20);
    salary_list salary;
    name VARCHAR2(20);
BEGIN
    --adding elements into the table
    salary_list('Rajnish') := 62000;
    salary_list('Minakshi') := 75000;
    salary_list('Martin') := 100000;
    salary_list('Jamil') := 78000;

    --print the table
    name := salary_list.FIRST;
    WHILE name IS NOT NULL LOOP
        dbms_output.put_line
        ('salary of: '|| name || ' is ' || TO_CHAR(salary_list(name)));
        name := salary_list.Next(name);
    END LOOP;
END;
