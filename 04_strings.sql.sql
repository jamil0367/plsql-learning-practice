DECLARE 
   greetings varchar2(11) := 'hello world'; 
BEGIN 
   dbms_output.put_line('UPPER: ' || UPPER(greetings)); 
    
   dbms_output.put_line('LOWER: ' || LOWER(greetings));

   dbms_output.put_line('INITCAP: ' || INITCAP(greetings));

    --'retrieve the first character in the string
    dbms_output.put_line('1st char in STR: SUBSTR 1, 1:  ' || SUBSTR (greetings, 1, 1));
    
    --'retrieve the last character in the string
    dbms_output.put_line('last char in STR: SUBSTR -1, 1: ' || SUBSTR (greetings, -1, 1));

    --'retrieve five character
    -- starting from the 7th position
    dbms_output.put_line('five char from 7th position: SUBSTR 7, 5: ' || SUBSTR (greetings, 7, 5));

    --'retrieve the remainder of the string
    -- starting from the second position
    dbms_output.put_line('remainder of STR from 2nd position: SUBSTR 2: ' || SUBSTR (greetings, 2));

    --'find the location of first 'e'
    dbms_output.put_line('location of first e: INSTR e: ' || INSTR (greetings, 'e'));

END; 
/ 