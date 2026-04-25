create database book_worm;
use book_worm;

create table authors(
	author_id int primary key auto_increment,
    full_name varchar(100) not null,
    birth_year int not null,
    nationality varchar(100) not null
);

create table books(
	book_id int primary key auto_increment,
    book_name varchar(100) not null,
    category varchar(100) not null,
    author_id int not null,
    price decimal(18,4) not null default 0 check(price>0),
    publish_year int not null,
    foreign key(author_id) references authors(author_id)
);

create table customers(
	id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(100) unique not null,
    phone varchar(15) unique not null,
    registration_date datetime default current_timestamp
);