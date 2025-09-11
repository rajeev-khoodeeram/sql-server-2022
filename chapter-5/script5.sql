use test_db;

CREATE TABLE orders (
		order_id integer not null CONSTRAINT order_primary PRIMARY KEY (order_id),
		customer_id char(5) not null,
		orderdate date null,
		shippeddate date null,
		freight money null,
		shipname varchar(40) null,
		shipaddress varchar(60) null,
		quanty integer null	
)
