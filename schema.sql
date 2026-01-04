#                            create the database 
use ecommerce_sales ;
#                            create table coustmers 
create table coustmers(
id int unique,
name varchar(50)  ,
email varchar(50),
joining_date date);
#                             inserting values in coustmers table
insert into coustmers
values 
(647467,"rohin","rohinbhatti2003@gmail.com","2018-01-12"),
(258369,"gopal","gopal2004@gmail.com","2019-01-13"),
(478135,"saksham","saksham2003@gmail.com","2020-02-14"),
(147258,"vishal","vishal2004@gmail.com","2021-03-15"),
(123856,"gurdeep","gurdeep2005@gmail.com","2022-04-18"),
(478256,"arpit","arpit2003@gmail.com","2023-05-20"),
(423458,"akshay","akshay2004@gmail.com","2024-06-23"),
(478123,"nitin","nitin2004@gmail.com","2025-08-28"),
(749248,"ayush","ayush2005@gmail.com","2017-04-29"),
(471089,"yashvir","yashvir12005@gmail.com","2016-05-30");
#                               create table products
create table products(
product_id int unique,
product_name varchar(50),
price float ,
category varchar(50));
#                              inserting values in products table
insert into products values 
(101,"smartphone",15000,"mobile device"),
(102,"pulsar",95000,"bike"),
(103,"swift",750000,"car"),
(104,"hayabusa",1300000,"bike"),
(105,"microwave",6000,"electronics"),
(106,"table",4500,"furniture"),
(107,"trimmer",1500,"grooming"),
(108,"gyser",6800,"electronics"),
(109,"bed",10500,"furniture"),
(110,"punch",850000,"car");
#                         creating table orders
create table orders 
(order_id int ,
coustmer_id int,
order_date date);
#                            inserting into table orders 
insert into orders values
(111,647467,"2023-12-07"),
(112,258369,"2024-11-11"),
(113,478135,"2023-10-20"),
(114,147258,"2026-01-27"),
(115,123856,"2023-04-23"),
(116,478256,"2025-07-27"),
(117,423458,"2021-12-20"),
(118,478123,"2022-10-28"),
(119,749248,"2025-05-27"),
(120,471089,"2023-03-21");
#                            creating table order_items
create table order_items 
(order_item_id int unique,
order_id int ,
product_id int,
quanity int);
#                            inserting into table order_items
insert into order_items values
(11,111,101,45),
(12,112,102,71),
(13,113,103,14),
(14,114,104,17),
(15,115,105,69),
(16,116,106,79),
(17,117,107,55),
(18,118,108,25),
(19,119,109,87),
(20,120,110,90);

# doing some mofications 

ALTER TABLE products
MODIFY price DECIMAL(10,2);
ALTER TABLE order_items
CHANGE quanity quantity INT;
ALTER TABLE coustmers
ADD PRIMARY KEY (id);

ALTER TABLE products
ADD PRIMARY KEY (product_id);

ALTER TABLE orders
ADD PRIMARY KEY (order_id);

ALTER TABLE order_items
ADD PRIMARY KEY (order_item_id);
ALTER TABLE orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (coustmer_id) REFERENCES coustmers(id);
ALTER TABLE order_items;
ALTER TABLE order_items
ADD CONSTRAINT fk_product
FOREIGN KEY (product_id) REFERENCES products(product_id);


ALTER TABLE order_items
ADD CONSTRAINT fk_order
FOREIGN KEY (order_id) REFERENCES orders(order_id);
ALTER TABLE order_items
ADD CONSTRAINT fk_order
FOREIGN KEY (order_id) REFERENCES orders(order_id);

ALTER TABLE order_items
ADD CONSTRAINT fk_order
FOREIGN KEY (order_id) REFERENCES orders(order_id);

 INSERT INTO order_items VALUES
(21, 111, 102, 2),   
(22, 111, 105, 1),   
(23, 112, 101, 3),   
(24, 113, 108, 2),   
(25, 113, 107, 4),   
(26, 114, 110, 1),   
(27, 115, 106, 2),   
(28, 116, 109, 1),   
(29, 118, 102, 1),  
(30, 119, 101, 2);   
                  
                                                              










