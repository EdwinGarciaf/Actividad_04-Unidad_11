drop table toys cascade constraints;
create table toys (
  toy_name varchar2(30),
  price    number(4, 2)
);

insert into toys values ('Baby Turtle', 0.01);
insert into toys values ('Miss Snuggles', 0.51);
insert into toys values ('Cuteasaurus', 10.01);
insert into toys values ('Sir Stripypants', 14.03);
insert into toys values ('Purple Ninja', 14.22);

commit;

/* 2 Borrar */

/* Delete es otra forma de sentencia DML. */

delete from toys;

select * from toys;

rollback;

select * from toys;

/* También se pueden borrar filas seleccionadas */

delete toys where price < 1;

select * from toys;

rollback;

select * from toys;

/* Ejercicio 3 - Try it! */

select * from toys;

delete toys where TOY_NAME = 'Purple Ninja';

select * from toys;
rollback;

/* 4. Truncar */

/* 5. Borrado suave */

alter table toys add is_deleted varchar2(1) default 'N';

select * from TOYS;

/* Vistas */

create or replace view active_toys as
  select * from toys
  where is_deleted = 'N';

select * from active_toys;

update TOYS set IS_DELETED = 'Y' 
    where TOY_NAME = 'Baby Turtle';