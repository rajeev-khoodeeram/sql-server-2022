use test_db

CREATE TABLE CUSTOMERS (
			customer_id char(5) not null constraint customer_primary PRIMARY KEY (customer_id),
			company_name varchar(40) not null,
			contactname char(30) null,
			address varchar(60) null,
			city char(15) null,
			phone char(24) null,
			fax char(24) null
)
