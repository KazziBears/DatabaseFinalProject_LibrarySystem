create database LibrarySystem;
use LibrarySystem;

create table library (
	libraryid int primary key,
    libraryname varchar(64) unique,
    libraryaddress varchar(64) unique,
    city varchar(32) not null
);

create table book (
	bookid int primary key,
    libid int,
    title varchar(128) not null,
    genre varchar(32) default 'Unknown',
    author varchar(64),
    foreign key(libid) references library(libraryid)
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

insert into library values (1, 'Waterloo Public Library', '35 Albert St', 'Waterloo');
insert into library values (2, 'Davis Centre Library', '200 University Ave W', 'Waterloo');
insert into library values (3, 'Kitchener Public Library', '85 Queen St N', 'Kitchener');
insert into library values (4, 'Country Hills Library', '1500 Block Line Rd', 'Kitchener');
insert into library values (5, 'Cambridge Public Library', '435 King St E', 'Cambridge');
select * from library;

insert into book values (1, 2, 'Brave New World', 'Science Fiction', 'Aldous Huxley');