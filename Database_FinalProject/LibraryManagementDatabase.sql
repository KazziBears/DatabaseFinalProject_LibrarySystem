create database LibrarySystem;
use LibrarySystem;

-- 2. Database Construction
create table library (
	libraryid int primary key,
    libraryname varchar(64) unique,
    libraryaddress varchar(64) unique,
    city varchar(32) not null
);

create table book (
	bookid int primary key,
    libraryid int,
    title varchar(128) not null,
    genre varchar(32) default 'Unknown',
    author varchar(64),
    foreign key(libraryid) references library(libraryid)
);

create table librarymember (
	memberid int primary key,
    membername varchar(32) not null,
    phonenumber varchar(10) unique
);

create table borrowing (
	borrowid int primary key,
    bookid int,
    memberid int,
    borrowdate date not null,
    returndate date not null,
    foreign key(bookid) references book(bookid),
    foreign key(memberid) references librarymember(memberid)
);

-- 3. Data Insertion
insert into library values (1, 'Waterloo Public Library', '35 Albert St', 'Waterloo');
insert into library values (2, 'Davis Centre Library', '200 University Ave W', 'Waterloo');
insert into library values (3, 'Kitchener Public Library', '85 Queen St N', 'Kitchener');
insert into library values (4, 'Country Hills Library', '1500 Block Line Rd', 'Kitchener');
insert into library values (5, 'Cambridge Public Library', '435 King St E', 'Cambridge');

insert into book values (1, 1, 'Brave New World', 'Science Fiction', 'Aldous Huxley');
insert into book values (2, 2, 'Brave New World', 'Science Fiction', 'Aldous Huxley');
insert into book values (3, 3, 'Brave New World', 'Science Fiction', 'Aldous Huxley');
insert into book values (4, 3, 'Celeste Piano Collection', 'Sheet Music', 'Materia Collective');
insert into book values (5, 4, 'Celeste Piano Collection', 'Sheet Music', 'Materia Collective');
insert into book values (6, 5, 'Celeste Piano Collection', 'Sheet Music', 'Materia Collective');
insert into book values (7, 1, 'Learn Chess with Bobby Fischer', 'Strategy Book', 'Bobby Fischer');
insert into book values (8, 3, 'Learn Chess with Bobby Fischer', 'Strategy Book', 'Bobby Fischer');
insert into book values (9, 4, 'Wumbo Coaching', 'Strategy Book', 'Wumbo');
insert into book values (10, 5, 'Wumbo Coaching', 'Strategy Book', 'Wumbo');
insert into book values (11, 4, 'Python for Beginners', 'Educational', 'Python foundation');

insert into librarymember values (1, "Jane Doe", 5197250354);
insert into librarymember values (2, "John Doe", 5199236634);
insert into librarymember values (3, "Richard Louse", 2264339884);
insert into librarymember values (4, "Lauren Truffle", 5192580003);
insert into librarymember values (5, "Mason Carter", 5196269369);
insert into librarymember values (6, "Steve Sifter", 5197729923);
insert into librarymember values (7, "Noelle Holliday", 2269225467);
insert into librarymember values (8, "Lilah Stille", 5193321124);

insert into borrowing values(1, 1, 4, 20261207, 20261221);
insert into borrowing values(2, 2, 1, 20261205, 20261219);
insert into borrowing values(3, 4, 7, 20261203, 20261224);
insert into borrowing values(4, 5, 8, 20261204, 20261218);
insert into borrowing values(5, 3, 2, 20261208, 20261222);
insert into borrowing values(6, 6, 6, 20261206, 20261220);
insert into borrowing values(7, 10, 1, 20261205, 20261219);
insert into borrowing values(8, 8, 3, 20261204, 20261218);

-- 4. Update Operations
update borrowing set returndate=20261217 where borrowdate=20261203;
update borrowing set returndate = 20261225 where borrowing.memberid = (
	select librarymember.memberid 
    from librarymember
    where librarymember.membername = "Lilah Stille");

-- 5. Delete Operations
-- insert entries to be deleted
insert into librarymember values (9, "Jonas Booktheft", 2260010002);
insert into borrowing values(9, 9, 9, 20261121, 20261205);

delete from borrowing where borrowing.memberid = (
	select librarymember.memberid 
    from librarymember
    where librarymember.membername = "Jonas Booktheft");
    
delete from librarymember where librarymember.memberid = 9;

-- 6. Data Retrieval
select librarymember.membername
	from librarymember
    left join borrowing on librarymember.memberid = borrowing.memberid
    left join book on borrowing.bookid = book.bookid
    where book.bookid = 10;
    
select book.genre, count(book.genre)
	from book
    group by book.genre
    having count(book.genre) > 2;
    
select librarymember.memberid
	from librarymember
    where librarymember.memberid = (
		select borrowing.memberid 
        from borrowing
        where borrowing.bookid = (
			select book.bookid
            from book
            where book.bookid = 8
		)
	);
     
-- intersect of books and borrowed books
select distinct book.title
	from book
    inner join borrowing on book.bookid = borrowing.bookid;
     
select librarymember.membername, count(borrowing.borrowid) as BorrowedCount
	from borrowing
    left join librarymember on borrowing.memberid = librarymember.memberid
    group by borrowing.memberid
    having count(borrowing.borrowid) > 1;
    
select * from library;
select * from librarymember;
select * from book;
select * from borrowing;
