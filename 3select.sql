

------------------------------
--- isql-fb -input 1.sql  Запуск из файла 

CONNECT "./12345.fdb" user 'SYSDBA' password 'masterkey';

-------------------------------
/*
CREATE TABLE adres ( 
id INT,        --- индекс
adrstart date,    --- дата внесения записи в БД 
adrend date,      --- дата окончания действия записи в БД
newadr date,      --- Дата нового адреса регистрации компании
oldadr date,      --- Дата окончания действия регистрации адреса компании
company VARCHAR(10), --- название компании
city VARCHAR(10)     --- название города адреса компании
);


*/
---Select * from adres;
-- вывод на экран

select * from adres where id_kontr = 54 AND '01.01.2023'  BETWEEN data_reg_in_fns AND Coalesce (data_end_in_fns, CURRENT_DATE );

/*
-- вывод на экран   8 таблиц
Select * from adres;
Select * from sklad;
Select * from magazin;
Select * from tovar;
Select * from kontrag;
Select * from artikul;
Select * from sotrud;
Select * from zakaz;
	 */
	 
--SELECT * FROM TableA WHERE ID IN (SELECT ID FROM TableB)
-- SELECT * FROM adres, sklad, magazin, tovar, kontrag, artikul, sotrud, zakaz;
	 
SELECT * FROM sklad;
	  	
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
