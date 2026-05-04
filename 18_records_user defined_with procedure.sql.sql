-- records - user defined records: one time practice only

DECLARE
    TYPE books IS record
        (title varchar2(100),
        author varchar2(100),
        subject varchar2(100),
        book_id number);
    book1 books;
    book2 books;
PROCEDURE printbook(book books) IS

BEGIN
    dbms_output.put_line('BOOK TITLE : ' || book.title);
    dbms_output.put_line('BOOK author : ' || book.author);
    dbms_output.put_line('BOOK subject : ' || book.subject);
    dbms_output.put_line('BOOK book_id : ' || book.book_id);
END;

   
BEGIN 
   -- Book 1 specification 
   book1.title  := 'C Programming'; 
   book1.author := 'Nuha Ali ';  
   book1.subject := 'C Programming Tutorial'; 
   book1.book_id := 6495407;
   
   -- Book 2 specification 
   book2.title := 'Telecom Billing'; 
   book2.author := 'Zara Ali'; 
   book2.subject := 'Telecom Billing Tutorial'; 
   book2.book_id := 6495700;  
   
    --USE PROCEDURE TO PRINT BOOK
    printbook(book1);
    printbook(book2);

END; 
/  