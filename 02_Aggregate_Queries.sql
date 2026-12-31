-- Aggregate SQL Queries – Összesítő lekérdezések
--1. Az értékesítési vezető éves és havi bontásban szeretné áttekinteni a rendelések számát és összértékét.
SELECT YEAR(OrderDate) AS Year, MONTH(OrderDate) AS Month, COUNT(OrderID) AS OrderCount, SUM(SubTotal) AS TotalRevenue
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate) 
ORDER BY YEAR(OrderDate), MONTH(OrderDate);

/*2. A beszerzési vezető szeretné áttekinteni a különböző termék-alkategóriák kínálatát.
Alkategóriánként jelenítsd meg:
- Az alkategória azonosítóját (ProductSubcategoryID).
- A termékek számát.
- A legalacsonyabb listaárat.
- A legmagasabb listaárat.
Ne vedd figyelembe a nulla listaárú, illetve az alkategóriával nem rendelkező termékeket.*/

SELECT ProductSubcategoryID, COUNT(ProductID) AS ProductCount, MIN(ListPrice) AS LowestPrice, MAX(ListPrice) AS HighestPrice
FROM Product
WHERE ProductSubcategoryID IS NOT NULL AND ListPrice <> 0
GROUP BY ProductSubcategoryID;

/*3. Az értékesítési vezető termékenként szeretné áttekinteni:
- A termékazonosítót.
- Az értékesített termékek összes darabszámát.
- Az értékesítésből származó összbevételt.
- A rendelési tételek átlagos egységárát.
Csak azok a termékek jelenjenek meg, amelyekből legalább 2000 darabot értékesítettek, és amelyek összbevétele meghaladja a 20 000-et.*/

SELECT ProductID, SUM(OrderQty) AS Összes_darabszám,
    SUM(LineTotal) AS Összbevétel,
    AVG(UnitPrice) AS Átlagos_egységár
FROM OrderDetail
GROUP BY ProductID
HAVING SUM(OrderQty) >= 2000 AND SUM(LineTotal) > 20000;


/* 4. Az értékesítési vezető szeretné áttekinteni az egyes értékesítők éves teljesítményét.
Jelenítsd meg értékesítőnként:
- Az értékesítő azonosítóját (SalesPersonID).
- A 2011-es, 2012-es, 2013-as és 2014-es eladások összértékét, évenként külön oszlopban.
- Az összes év eladásainak együttes értékét (TotalSales).
A hiányzó értékesítői azonosítókat ne jelenítsd meg.*/

SELECT SalesPersonID,
    SUM(CASE WHEN YEAR(OrderDate) = 2011 THEN SubTotal END) AS [2011],
    SUM(CASE WHEN YEAR(OrderDate) = 2012 THEN SubTotal END) AS [2012],
    SUM(CASE WHEN YEAR(OrderDate) = 2013 THEN SubTotal END) AS [2013],
    SUM(CASE WHEN YEAR(OrderDate) = 2014 THEN SubTotal END) AS [2014],
    SUM(SubTotal) AS TotalSales
FROM Orders
WHERE YEAR(OrderDate) BETWEEN 2011 AND 2014
    AND SalesPersonID IS NOT NULL
GROUP BY SalesPersonID;

/*5. feladat – Termékek rendelési gyakorisága
Az értékesítési vezető szeretné áttekinteni, hogy az egyes termékeket milyen gyakran rendelték meg.
Jelenítsd meg termékenként:
- A termék azonosítóját.
- Hány különböző rendelésben szerepelt a termék.
- Az összes értékesített darabszámot.
Rendezd az eredményt a rendelések száma szerint csökkenő sorrendbe.*/

SELECT ProductID, COUNT(DISTINCT OrderID) AS OrderCount, SUM(OrderQty) AS TotalQuantity
FROM OrderDetail
GROUP BY ProductID
ORDER BY OrderCount DESC;

/*6. Az értékesítési vezető napi bontásban szeretné áttekinteni a rendelések számát és az összbevételt.
A lekérdezés a napi eredmények mellett külön sorokban jelenítse meg a havi és éves részösszegeket, valamint a teljes időszak végösszegét is.*/

SELECT YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS Month,
    DAY(OrderDate) AS Day,
    COUNT(*) AS Count,
    SUM(SubTotal) AS Total
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate), DAY(OrderDate)
WITH ROLLUP;


/*7. A beszerzési vezető szeretné látni, hogy termékosztályonként hány termék található a kínálatban.
A termékosztályonkénti darabszámok mellett jelenjen meg egy külön sorban az összes termék száma is.
A termékosztállyal nem rendelkező termékeket ne vedd figyelembe.*/

SELECT Class, COUNT(ProductNumber) AS ProductCount
FROM Product
WHERE Class IS NOT NULL
GROUP BY Class
WITH ROLLUP;

/*8. A marketingvezető két csoportba szeretné sorolni a vásárlókat:
- Amerikai egyesült államokbeli vásárlók (US) – United States.
- Minden egyéb vásárló – Other.
Jelenítsd meg a két csoport nevét és a hozzájuk tartozó vásárlók számát.
Az eredmény két sorból álljon.*/

SELECT COUNT(CustomerID) AS Customers,
    IIF(Country = 'US', 'United States', 'Other') AS Countries
FROM Customer
GROUP BY IIF(Country = 'US', 'United States', 'Other');
