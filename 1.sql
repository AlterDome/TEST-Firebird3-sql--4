CREATE DATABASE  './12345.fdb'     --'C:\STUDY\12345.fdb'
USER 'SYSDBA' PASSWORD 'masterkey'
PAGE_SIZE 16384
DEFAULT CHARACTER SET UNICODE_FSS;

/*
CREATE DATABASE 'C:\STUDY\12345.fdb' USER 'SYSDBA' PASSWORD 'masterkey' PAGE_SIZE 16384 DEFAULT CHARACTER SET UNICODE_FSS;
*/

CONNECT './12345.fdb' user 'SYSDBA' password 'masterkey';

--CONNECT "C:\STUDY\12345.fdb" user 'SYSDBA' password 'masterkey';

-------------------------------

CREATE TABLE adres ( 
id BIGINT PRIMARY KEY,           --- главный ключ
id_kontr smallint,    --- дата внесения записи в БД 

data_vneseniaDB date,  --- Дата внесения в БД адреса компании

data_reg_in_fns date,  --- Дата регистрации нового адреса компании в ФНС
data_end_in_fns date,  --- Дата окончания действия регистрации адреса компании в ФНС

company VARCHAR(10),  --- название компании
city VARCHAR(15),     --- название города адреса компании
street VARCHAR(15),   --- Название улицы
dom VARCHAR(8),      --- Номер дома
ofis VARCHAR (5)    --- номер офиса и квартиры ВАРЧАР для записей с знаками и литерами.
);

--------------------------------*******************************  54  5 штук
--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 8, 54, '13.02.2019', '13.02.2019', '13.02.2019', 'Romashka', 'Moscow', 'Begovaia', '1', '25');

--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 9, 54, '20.05.2022', '20.05.2022', '20.05.2022', 'Romashka', 'Moscow', 'Yuzhnaia', '2', '1' );

--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 10, 54, '06.08.2023', '06.08.2023', '06.08.2023', 'Romashka', 'Moscow', 'Twerskaia', '1', '1' );

--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 11, 54, '17.05.2024', '17.05.2024', '17.05.2024', 'Romashka', 'Moscow', 'Twerskaia', '5', '25' );


--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB,  data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES
( 12, 54, '17.05.2024', '17.05.2024', '17.05.2024', 'Romashka', 'Moscow', 'Pushkinskaya', '25', '50' );

---*********************************************

--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 15, 143, '01.01.2023', '01.01.2023', '01.01.2023', 'Studia Beta', 'Moscow', 'Khlebnaia', '79', '14' );


--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 32, 61, '21.12.2021', '21.12.2021', '20.04.2023', 'Lampa', 'Kazan', 'Tukaia', '10', '10' );


--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 33, 62, '21.12.2021', '21.12.2021', '20.04.2023', 'Samara', 'Sankt-Petersburg', 'Centralnaia', '15/24', '10/1' );


--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 34, 100, '11.11.2011', '10.10.2010', '01.04.2019', 'Studia Zagara', 'Saratov', 'Saratovskaia', '45', '7' );

--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 35, 101, '02.02.2002', '01.02.2002', '01.04.2009', 'Khlebniy', 'Moscow', 'Khlebnaia', '77', '34' );

--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 36, 105, '01.01.2023', '12.12.2022', '05.05.2024', 'Studia Beta', 'Moscow', 'Khlebnaia', '79', '14' );


--------------------------------
INSERT INTO adres (id, id_kontr, data_vneseniaDB, data_reg_in_fns, data_end_in_fns, company, city, street, dom, ofis) VALUES 
( 234, 143, '05.02.2022', '01.02.2022', '05.02.2022', 'Studia WWW', 'Moscow', 'Khlebnaia', '79', '14' );



   
--------------------------------*******************************

CREATE TABLE sklad ( 
id BIGINT PRIMARY KEY,           --- главный ключ
id_magaz smallint,    --- ид магазина

adres VARCHAR(15),  --- адрес магазина

nazva VARCHAR(10),  --- название магазина
telefon VARCHAR(10),  --- телефон магазина

visota VARCHAR(4),  --- высота склада
ploshad VARCHAR(6),     --- площадь склада
otoplenie VARCHAR(5)  --- наличие отопления, варчар для заметок
);

INSERT INTO sklad (id, id_magaz, adres, nazva, telefon, visota, ploshad, otoplenie) VALUES
( 1, 12, 'Moskva, Ulica 1', 'Glavniy', '54433', '6', '150', 'da'  );

INSERT INTO sklad (id, id_magaz, adres, nazva, telefon, visota, ploshad, otoplenie) VALUES
( 2, 13, 'Moskva, Ulica 2', 'Glavniy', '54533', '6', '250', 'da'  );

INSERT INTO sklad (id, id_magaz, adres, nazva, telefon, visota, ploshad, otoplenie) VALUES
( 3, 14, 'Moskva, Ulica 3', 'Glavniy', '5453', '6', '350', 'da'  );

INSERT INTO sklad (id, id_magaz, adres, nazva, telefon, visota, ploshad, otoplenie) VALUES
( 4, 15, 'Moskva, Ulica 4', 'Glavniy', '5453', '6', '450', 'da'  );

INSERT INTO sklad (id, id_magaz, adres, nazva, telefon, visota, ploshad, otoplenie) VALUES
( 5, 16, 'Moskva, Ulica 5', 'Glavniy', '545', '6', '550', 'da'  );

INSERT INTO sklad (id, id_magaz, adres, nazva, telefon, visota, ploshad, otoplenie) VALUES
( 6, 17, 'Moskva, Ulica 6', 'Glavniy', '5453', '6', '650', 'da'  );

INSERT INTO sklad (id, id_magaz, adres, nazva, telefon, visota, ploshad, otoplenie) VALUES
( 7, 18, 'Moskva, Ulica 7', 'Glavniy', '5453', '6', '750', 'net'  );



--------------------------------*******************************



CREATE TABLE magazin ( 
id BIGINT PRIMARY KEY,  --- главный ключ
id_sklad smallint,        --- ид склада

adres VARCHAR(20),  --- адрес склада

nazva VARCHAR(10),  --- название склада
telefon VARCHAR(10),  --- телефон склада

id_sotrud VARCHAR(8),  --- ид сотрудника
artikul VARCHAR(8)     --- артикул
);

INSERT INTO magazin ( id, id_sklad, adres, nazva, telefon, id_sotrud, artikul) VALUES
( 1, 31, 'Moskva, Ulica 12', 'Glavniy1', '111111', '12212', '345344'  );

INSERT INTO magazin ( id, id_sklad, adres, nazva, telefon, id_sotrud, artikul) VALUES
( 2, 32, 'Moskva Ulica 13', 'Glavniy2', '111112', '1221', '34534'  );

INSERT INTO magazin ( id, id_sklad, adres, nazva, telefon, id_sotrud, artikul) VALUES
( 3, 33, 'Moskva Ulica 14', 'Glavniy3', '111113', '1221', '34534'  );

INSERT INTO magazin ( id, id_sklad, adres, nazva, telefon, id_sotrud, artikul) VALUES
( 4, 34, 'Moskva Ulica 15', 'Glavniy4', '11114', '12244', '34534'  );

INSERT INTO magazin ( id, id_sklad, adres, nazva, telefon, id_sotrud, artikul) VALUES
( 5, 35, 'Moskva Ulica 16', 'Glavniy5', '11115', '12222', '34534'  );

INSERT INTO magazin ( id, id_sklad, adres, nazva, telefon, id_sotrud, artikul) VALUES
( 6, 36, 'Moskva Ulica 17', 'Glavniy6', '11116', '125552', '34324'  );

INSERT INTO magazin ( id, id_sklad, adres, nazva, telefon, id_sotrud, artikul) VALUES
( 7, 37, 'Moskva Ulica 18', 'Glavniy7', '11117', '126562', '344454'  );



--------------------------------*******************************


CREATE TABLE tovar ( 
id BIGINT PRIMARY KEY,  --- главный ключ
id_artikula smallint,        --- ид склада

proizvod VARCHAR(10),  --- производитель товара

id_kontr VARCHAR(10),  --- ид контрагента
id_magaz VARCHAR(10),  --- ид магазина

id_zakaza VARCHAR(8)   --- ид заказа

);

INSERT INTO tovar ( id, id_artikula, proizvod, id_kontr, id_magaz, id_zakaza ) VALUES
( 7, 337, 'zavod1', '54353', '1117', '12652'  );

INSERT INTO tovar ( id, id_artikula, proizvod, id_kontr, id_magaz, id_zakaza ) VALUES
( 8, 338, 'zavod2', '54344', '1118', '12652'  );

INSERT INTO tovar ( id, id_artikula, proizvod, id_kontr, id_magaz, id_zakaza ) VALUES
( 9, 339, 'zavod3', '543553', '1119', '12613'  );

INSERT INTO tovar ( id, id_artikula, proizvod, id_kontr, id_magaz, id_zakaza ) VALUES
( 10, 340, 'zavod4', '54653', '1123', '12633'  );

INSERT INTO tovar ( id, id_artikula, proizvod, id_kontr, id_magaz, id_zakaza ) VALUES
( 11, 341, 'zavod5', '54777', '11237', '12643'  );

INSERT INTO tovar ( id, id_artikula, proizvod, id_kontr, id_magaz, id_zakaza ) VALUES
( 12, 342, 'zavod6', '54853', '11237', '12645'  );

INSERT INTO tovar ( id, id_artikula, proizvod, id_kontr, id_magaz, id_zakaza ) VALUES
( 13, 343, 'zavod7', '54444', '11223', '126455'  );


--------------------------------*******************************


CREATE TABLE kontrag ( 
id BIGINT PRIMARY KEY,  --- главный ключ
id_artikula smallint,        --- ид контрагента

email VARCHAR(15),  --- емейл контрагента

fax VARCHAR(10),  --- факс контрагента
telefon VARCHAR(10),  --- телефон контрагента

prais VARCHAR(6)   --- прайс лист  контрагента

);

INSERT INTO kontrag ( id, id_artikula, email, fax, telefon, prais ) VALUES
( 45, 3443, '315@MAIL', '545453', '4545133', '545'  );

INSERT INTO kontrag ( id, id_artikula, email, fax, telefon, prais ) VALUES
( 46, 3444, '1135@MAIL', '542443', '4545333', '546'  );

INSERT INTO kontrag ( id, id_artikula, email, fax, telefon, prais ) VALUES
( 47, 3445, '3425@MAIL', '522443', '454233', '547'  );

INSERT INTO kontrag ( id, id_artikula, email, fax, telefon, prais ) VALUES
( 48, 3446, '3225@MAIL', '544443', '454233', '548'  );

INSERT INTO kontrag ( id, id_artikula, email, fax, telefon, prais ) VALUES
( 49, 3447, '3335@MAIL', '555454443', '454333', '549'  );

INSERT INTO kontrag ( id, id_artikula, email, fax, telefon, prais ) VALUES
( 50, 3448, '34435@MAIL', '5656443', '454233', '550'  );

INSERT INTO kontrag ( id, id_artikula, email, fax, telefon, prais ) VALUES
( 51, 3449, '3444@MAIL', '5457643', '45566', '551'  );


--------------------------------*******************************


CREATE TABLE artikul (  ---------------------------------------------
id BIGINT PRIMARY KEY,  --- главный ключ артикула
id_artikula smallint,        --- ид артикула

nazvane VARCHAR(10),  --- название артикула

proivodi VARCHAR(10),  --- название производителя артикула
sostav VARCHAR(20)    ---  состав артикула
);

INSERT INTO  artikul ( id, id_artikula, nazvane, proivodi, sostav ) VALUES
( 61, 449, 'nazva1', 'proizvod1', 'sahar sirop voda'  );

INSERT INTO  artikul ( id, id_artikula, nazvane, proivodi, sostav ) VALUES
( 62, 450, 'nazva2', 'proizvod2', 'sahar sirop voda'  );

INSERT INTO  artikul ( id, id_artikula, nazvane, proivodi, sostav ) VALUES
( 63, 451, 'nazva3', 'proizvod3', 'sahar sirop voda'  );

INSERT INTO  artikul ( id, id_artikula, nazvane, proivodi, sostav ) VALUES
( 64, 452, 'nazva4', 'proizvod4', 'sahar sirop voda'  );

INSERT INTO  artikul ( id, id_artikula, nazvane, proivodi, sostav ) VALUES
( 65, 453, 'nazva5', 'proizvod5', 'sahar sirop voda'  );

INSERT INTO  artikul ( id, id_artikula, nazvane, proivodi, sostav ) VALUES
( 66, 454, 'nazva6', 'proizvod6', 'sahar sirop voda'  );

INSERT INTO  artikul ( id, id_artikula, nazvane, proivodi, sostav ) VALUES
( 67, 455, 'nazva7', 'proizvod7', 'sahar sirop voda'  );


--------------------------------*******************************


CREATE TABLE sotrud ( 
id BIGINT PRIMARY KEY,  --- главный ключ сотрудника
tab smallint,            --- табельный номер сотрудника

fio VARCHAR(20),        --- фио  сотрудника

email VARCHAR(10),      --- емейл сотрудника
dolzh VARCHAR(10),      --- должность сотрудника
fax VARCHAR(10),         --- факс сотрудника
telefon VARCHAR(10)       --- телефон сотрудника 

);

INSERT INTO sotrud ( id, tab, fio, email, dolzh, fax, telefon ) VALUES
( 71, 471, 'thgegfegfg', '344@MAIL', 'povar1', '344535','455454'  );

INSERT INTO sotrud ( id, tab, fio, email, dolzh, fax, telefon ) VALUES
( 72, 472, 'thghfegfg', '34f44@MAIL', 'povar2', '344535','45454'  );

INSERT INTO sotrud ( id, tab, fio, email, dolzh, fax, telefon ) VALUES
( 73, 473, 'thfghgegfg', '33ggf@MAIL', 'povar3', '344435','45454'  );

INSERT INTO sotrud ( id, tab, fio, email, dolzh, fax, telefon ) VALUES
( 74, 474, 'thgghgfg', '3d4@MAIL', 'povar4', '344435','45454'  );

INSERT INTO sotrud ( id, tab, fio, email, dolzh, fax, telefon ) VALUES
( 75, 475, 'thggfgg', '34fd4@MAIL', 'povar5', '344535','455454'  );

INSERT INTO sotrud ( id, tab, fio, email, dolzh, fax, telefon ) VALUES
( 76, 476, 'thgffgfgfg', '34fdf@MAIL', 'povar6', '344435','45454'  );

INSERT INTO sotrud ( id, tab, fio, email, dolzh, fax, telefon ) VALUES
( 77, 477, 'thgfgffg', '3df44@MAIL', 'povar7', '344535','45454'  );



--------------------------------*******************************


CREATE TABLE zakaz ( 
id BIGINT PRIMARY KEY,  --- главный ключ Заказа
nomer smallint,           --- номер Заказа

id_sotrud VARCHAR(5),  --- ид  Заказа

timezakaza date,        --- время Заказа
status VARCHAR(3),    --- статус Заказа
cost VARCHAR(6),      --- стоимость Заказа
sposobpay VARCHAR(7), --- способ оплаты Заказа 
sposobget VARCHAR(7), --- способ получения Заказа
ves VARCHAR(4),         --- Вес заказа
obiemzak VARCHAR(5),   --- Объем заказа
datedostav date,        --- дата доставки
timedostav timestamp,   --- Время доставки
costdostav numeric(7,2),   --- стоимость доставки 
statusdos VARCHAR(3)    --- статус доставки

);

INSERT INTO zakaz ( id, nomer, id_sotrud, timezakaza, status, cost, sposobpay, sposobget, ves, obiemzak, datedostav, timedostav, costdostav, statusdos )
VALUES  (23, 321, '545', '10.01.2023', 'da', '3443', 'karta', 'pochta', '2323', '2334', '11.01.2023', '2023-01-11 11:00:00', 545.54, 'yes' );

INSERT INTO zakaz ( id, nomer, id_sotrud, timezakaza, status, cost, sposobpay, sposobget, ves, obiemzak, datedostav, timedostav, costdostav, statusdos )
VALUES  (24, 322, '545', '10.01.2023', 'da', '3433', 'karta', 'pochta', '2323', '2334', '11.01.2023', '2023-01-11 11:00:00', 545.54, 'yes' );

INSERT INTO zakaz ( id, nomer, id_sotrud, timezakaza, status, cost, sposobpay, sposobget, ves, obiemzak, datedostav, timedostav, costdostav, statusdos )
VALUES  (25, 33, '545', '10.01.2023', 'da', '34343', 'karta', 'pochta', '2323', '2344', '11.01.2023', '2023-01-11 11:00:00', 545.54, 'yes' );

INSERT INTO zakaz ( id, nomer, id_sotrud, timezakaza, status, cost, sposobpay, sposobget, ves, obiemzak, datedostav, timedostav, costdostav, statusdos )
VALUES  (26, 324, '545', '10.01.2023', 'da', '34343', 'karta', 'pochta', '2323', '2344', '11.01.2023', '2023-01-11 11:00:00', 544.54, 'yes' );

INSERT INTO zakaz ( id, nomer, id_sotrud, timezakaza, status, cost, sposobpay, sposobget, ves, obiemzak, datedostav, timedostav, costdostav, statusdos )
VALUES  (27, 32, '5445', '10.01.2023', 'da', '3443', 'karta', 'pochta', '2323', '3444', '11.01.2023', '2023-01-11 11:00:00', 554.54, 'yes' );

INSERT INTO zakaz ( id, nomer, id_sotrud, timezakaza, status, cost, sposobpay, sposobget, ves, obiemzak, datedostav, timedostav, costdostav, statusdos )
VALUES  (28, 336, '545', '10.01.2023', 'da', '3433', 'karta', 'pochta', '2323', '2344', '11.01.2023', '2023-01-11 11:00:00', 454.54, 'yes' );

INSERT INTO zakaz ( id, nomer, id_sotrud, timezakaza, status, cost, sposobpay, sposobget, ves, obiemzak, datedostav, timedostav, costdostav, statusdos )
VALUES  (29, 37, '545', '10.01.2023', 'da', '3433', 'karta', 'pochta', '2323', '2334', '11.01.2023', '2023-01-11 11:00:00', 454.54, 'yes' );




--------------------------------*******************************





commit;  --сохраняем запись базы

--------------------------------  
   
SUSPEND;  -- Ждем завершения обработки.
---------------------------------
-- SELECT * FROM adres, sklad, magazin, tovar, kontrag, artikul, sotrud, zakaz;
-- вывод на экран   8 таблиц
Select * from adres;
Select * from sklad;
Select * from magazin;
Select * from tovar;
Select * from kontrag;
Select * from artikul;
Select * from sotrud;
Select * from zakaz;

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
