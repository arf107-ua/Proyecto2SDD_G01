-- Cart [pkg1#ent3]
create table "CART" (
   "OID"  integer  not null,
   "DATE"  timestamp,
   "WROWNERID"  integer,
  primary key ("OID")
);


-- Cart Item [pkg1#ent5]
create table "CART_ITEM" (
   "OID"  integer  not null,
   "UNITARY_AMOUNT"  double,
   "PRODUCT"  varchar,
   "QUANTITY"  integer,
   "TITLE"  varchar,
   "COVER_THUMBNAIL"  varchar,
   "WROWNERID"  integer,
   "CART_OID"  integer,
  primary key ("OID")
);


-- Cart_Item Cart [rel18]
alter table "CART_ITEM"   add constraint FK1 foreign key ("CART_OID") references "CART" ("OID");


-- Cart Item.partial amount [pkg1#ent5#att46]
create view "CART_ITEM_PARTIAL_AMOUNT_VIEW" as
select AL1."OID" as "OID", AL1."QUANTITY" * AL1."UNITARY_AMOUNT" as "DER_ATTR"
from  "CART_ITEM" AL1 ;


-- Cart.total amount [pkg1#ent3#att29]
create view "CART_TOTAL_AMOUNT_VIEW" as
select AL1."OID" as "OID", sum(AL3."DER_ATTR") as "DER_ATTR"
from  "CART" AL1 
               left outer join "CART_ITEM" AL2 on AL1."OID"=AL2."CART_OID"
               left outer join "CART_ITEM_PARTIAL_AMOUNT_VIEW" AL3 on AL2."OID"=AL3."OID"
group by AL1."OID";


