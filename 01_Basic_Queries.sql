--Basic SQL Queries – Egyszerű SQL-lekérdezések
--1. A termékmenedzser szeretné áttekinteni a tíz legalacsonyabb listaárú terméket. A lekérdezés kizárólag pozitív listaárú termékeket tartalmazzon, amelyek nevében nem szerepel a „frame” kifejezés. Az eredményben jelenjen meg a termékazonosító, a terméknév és a listaár, listaár szerint növekvő sorrendben.
SELECT Top 10 Product.Name, Product.ProductID, Product.ListPrice
FROM Product
WHERE Product.ListPrice > 0 AND Product.Name NOT like '%frame%'
ORDER BY Product.ListPrice ASC;

/*2. A termékmenedzser egy meghatározott termékválogatás összeállításához szeretné lekérni a következő szín- és stíluskombinációknak megfelelő termékeket:
Sárga női termékek.
Fekete férfitermékek.
Kék uniszex termékek.
A lekérdezés tartalmazza a termékazonosítót, a terméknevet, a színt és a stílust, terméknév szerint növekvő sorrendben.)*/

SELECT Product.ProductID, Product.Name, Product.Color, Product.Style
FROM Product
WHERE (Product.Style = 'W' AND Product.Color = 'Yellow')
   OR (Product.Style = 'M' AND Product.Color = 'Black')
   OR (Product.Style = 'U' AND Product.Color = 'Blue')
ORDER BY Product.Name ASC;

/*3. A termékmenedzser szeretné áttekinteni az 1000 alatti listaárú termékek különböző szín-, osztály- és stíluskombinációit.
Minden kombináció csak egyszer szerepeljen.
Azokat a termékeket ne vedd figyelembe, amelyeknél a három tulajdonság bármelyike NULL.
Az eredményben kizárólag a szín, az osztály és a stílus szerepeljen.*/

SELECT DISTINCT Product.Color, Product.Style, Product.Class
FROM Product
WHERE Product.ListPrice < 1000 
    AND Product.Color IS NOT NULL
    AND Product.Style IS NOT NULL
    AND Product.Class IS NOT NULL;

 /*4. A termékadatok ellenőrzéséhez az adatkezelési munkatárs szeretné azonosítani azokat a termékeket, amelyek:
 a 33-as, 34-es vagy 35-ös termék-alkategóriába tartoznak;
sem stílus-, sem osztálybesorolással nem rendelkeznek.
Jelenítsd meg a termékazonosítót, a terméknevet, az alkategória azonosítóját, a stílust és az osztályt.*/

SELECT Product.ProductSubcategoryID, Product.ProductID, Product.Name, Product.Class, Product.Style
FROM Product
WHERE ProductSubcategoryID IN ('33' , '34' , '35') AND Product.Class IS NULL AND Product.Style IS NULL;

--5. Az ügyfélszolgálat számára készíts vásárlói névlistát, amely a vásárló azonosítója mellett egyetlen oszlopban jeleníti meg a titulust, a teljes nevet és zárójelben a várost. A hiányzó titulus és város ne jelenjen meg.

SELECT CustomerID, CONCAT(Title + ' ', FirstName, ' ', LastName, ' (' + City + ')') AS FullName
FROM Customer;

--6. Az értékesítési vezető szeretné áttekinteni a 2012.február 1. és szeptember 30. között leadott, 50 000 feletti részösszegű rendeléseket.

SELECT OrderID, SubTotal, FORMAT(OrderDate, 'yyyy MMM dd') AS Date
FROM Orders
WHERE OrderDate BETWEEN '2012-02-01' AND '2012-09-30' AND Subtotal > 50000;
