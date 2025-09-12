use test_db;

ALTER TABLE orders
	ALTER COLUMN shipregion char(8) null;
