

------------------------------
--- isql-fb -input 1.sql  Запуск из файла 

CONNECT "./12345.fdb" user 'SYSDBA' password 'masterkey';

-------------------------------
/*
CREATE TABLE adres ( 
id BIGINT PRIMARY KEY,           --- главный ключ
id_kontr BIGINT,    --- дата внесения записи в БД 

data_vneseniaDB date,  --- Дата внесения в БД адреса компании

data_reg_in_fns date,  --- Дата регистрации нового адреса компании в ФНС
data_end_in_fns date,  --- Дата окончания действия регистрации адреса компании в ФНС

company VARCHAR(20),  --- название компании
city VARCHAR(20),     --- название города адреса компании
street VARCHAR(20),   --- Название улицы
dom VARCHAR(10),      --- Номер дома
ofis VARCHAR (10)    --- номер офиса и квартиры ВАРЧАР для записей с знаками и литерами.
);

--------------------------------*******************************

CREATE TABLE sklad ( 
id BIGINT PRIMARY KEY,           --- главный ключ
id_magaz BIGINT,    --- ид магазина

adres VARCHAR(20),  --- адрес магазина

nazva VARCHAR(20),  --- название магазина
telefon VARCHAR(20),  --- телефон магазина

visota VARCHAR(8),  --- высота склада
ploshad VARCHAR(8),     --- площадь склада
otoplenie VARCHAR(5),   --- наличие отопления, варчар для заметок
);

--------------------------------*******************************



CREATE TABLE magazin ( 
id BIGINT PRIMARY KEY,  --- главный ключ
id_sklad BIGINT,        --- ид склада

adres VARCHAR(20),  --- адрес склада

nazva VARCHAR(20),  --- название склада
telefon VARCHAR(20),  --- телефон склада

id_sotrud VARCHAR(8),  --- ид сотрудника
artikul VARCHAR(8),     --- артикул

);

--------------------------------*******************************

CREATE TABLE tovar ( 
id BIGINT PRIMARY KEY,  --- главный ключ
id_artikula BIGINT,        --- ид склада

proizvod VARCHAR(20),  --- производитель товара

id_kontr VARCHAR(20),  --- ид контрагента
id_magaz VARCHAR(20),  --- ид магазина

id_zakaza VARCHAR(8)   --- ид заказа

);

--------------------------------*******************************

CREATE TABLE kontrag ( 
id BIGINT PRIMARY KEY,  --- главный ключ
id_artikula BIGINT,        --- ид контрагента

email VARCHAR(20),  --- емейл контрагента

fax VARCHAR(20),  --- факс контрагента
telefon VARCHAR(20),  --- телефон контрагента

prais VARCHAR(8)   --- прайс лист  контрагента

);

--------------------------------*******************************

CREATE TABLE artikul ( 
id BIGINT PRIMARY KEY,  --- главный ключ артикула
id_artikula BIGINT,        --- ид артикула

nazvane VARCHAR(20),  --- название артикула

proivodi VARCHAR(20),  --- название производителя артикула
sostav VARCHAR(20)    ---  состав артикула

);

--------------------------------*******************************

CREATE TABLE sotrud ( 
id BIGINT PRIMARY KEY,  --- главный ключ сотрудника
tab BIGINT,            --- табельный номер сотрудника

fio VARCHAR(30),        --- фио  сотрудника

email VARCHAR(20),      --- емейл сотрудника
dolzh VARCHAR(20),      --- должность сотрудника
fax VARCHAR(20),         --- факс сотрудника
telefon VARCHAR(20)       --- телефон сотрудника 

);

--------------------------------*******************************

CREATE TABLE zakaz ( 
id BIGINT PRIMARY KEY,  --- главный ключ Заказа
nomer BIGINT,           --- номер Заказа

id_sotrud VARCHAR(10),  --- ид  Заказа

timezakaza date,        --- время Заказа
status VARCHAR(10),    --- статус Заказа
cost VARCHAR(20),      --- стоимость Заказа
sposobpay VARCHAR(10), --- способ оплаты Заказа 
sposobget VARCHAR(10), --- способ получения Заказа
ves VARCHAR(6),         --- Вес заказа
obiemzak VARCHAR(10),   --- Объем заказа
datedostav date,        --- дата доставки
timedostav timestamp,   --- Время доставки
costdostav float(10),   --- стоимость доставки 
statusdos VARCHAR(8)    --- статус доставки
);

*/
   


-- вывод на экран   8 таблиц
Select * from adres;
Select * from sklad;
Select * from magazin;
Select * from tovar;
Select * from kontrag;
Select * from artikul;
Select * from sotrud;
Select * from zakaz;



-----------------------------------

--------------------------------------
/*
CREATE VIEW VI (
    id INTEGER NOT NULL,
    sklad  VARCHAR(30),
    adres VARCHAR(50))
SELECT CAST(adres) FROM SCLAD WHERE (ID=1) GROUP_BY adres;
                                           -- группирует по адресам
*/
-----------------------------------------
