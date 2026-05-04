-- records - user defined records
DECLARE
    TYPE books IS record
        (title varchar2(50),
        author varchar2(50),
        subject varchar2(50),
        book_id varchar2(50));
    book1 books;
    book2 books;
BEGIN
    --BOOK1 SPECIFICATIONS
    book1.title:= 'C PROGRAMMING';
    book1.author:= 'jamil hussain';
    book1.subject:= 'C PROGRAMMING tutorial';
    book1.book_id:= 64954070;

    --book2 specifications
    book2.title:= 'telecom billing';
    book2.author:= 'tanvir hussain';
    book2.subject:= 'telecom billing tutorial';
    book2.book_id:= 6495700;

    --print book1
    dbms_output.put_line('BOOK 1 TITLE: ' || book1.title);
    dbms_output.put_line('BOOK 1 AUTHOR: ' || book1.author);
    dbms_output.put_line('BOOK 1 SUBJECT: ' || book1.subject);
    dbms_output.put_line('BOOK 1 book ID: ' || book1.book_id);
    dbms_output.put_line(' ################################## ');

    --PRINT BOOK2 
    dbms_output.put_line('BOOK 2 TITLE: ' || book2.title);
    dbms_output.put_line('BOOK 2 AUTHOR: ' || book2.author);
    dbms_output.put_line('BOOK 2 SUBJECT: ' || book2.subject);
    dbms_output.put_line('BOOK 2 book ID: ' || book2.book_id);
end;
