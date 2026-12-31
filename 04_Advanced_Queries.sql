--Advanced SQL Queries, Összetett SQLlekérdezések
/*1. feladat – Above-Average Product Prices / Átlag feletti termékárak
A beszerzési vezető szeretné azonosítani azokat a termékeket, amelyek listaára meghaladja az összes termék átlagos listaárát.
Jelenítsd meg:
- A termék azonosítóját.
- A termék nevét.
- A termék listaárát.
Rendezd az eredményt listaár szerint csökkenő sorrendbe.*/

SELECT Product.ProductID, Product.Name, Product.Listprice
FROM Product
WHERE Product.Listprice > (
    SELECT AVG(ListPrice)
    FROM Product
)
ORDER BY Product.Listprice DESC;

/*2. Above-Average Customer Spending / Átlag feletti vásárlói költések
Az értékesítési vezető szeretné azonosítani azokat a vásárlókat, akiknek az összes rendelési értéke meghaladja a rendelést leadó vásárlók összesített rendelési értékének átlagát.
Jelenítsd meg:
- A vásárló azonosítóját.
- A vásárló összes rendelési értékét.
Rendezd az eredményt az összes rendelési érték szerint csökkenő sorrendbe.*/

WITH CustomerSpending AS (
    SELECT CustomerID AS Customers, SUM(Subtotal) AS TotalSpending
    FROM Orders
    GROUP BY CustomerID
)
SELECT Customers, TotalSpending
FROM CustomerSpending 
WHERE TotalSpending > (
    Select AVG(TotalSpending)
    FROM CustomerSpending
)
ORDER BY TotalSpending DESC;

/*3. Az adatminőség-ellenőrzés során szeretnénk azonosítani azokat a vásárlókat, akiknek a vezeték- és keresztneve egyaránt megegyezik egy másik vásárlóéval.
Jelenítsd meg minden érintett vásárló:
- Azonosítóját.
- Keresztnevét.
- Vezetéknevét.
Az azonos nevű vásárlók külön sorokban szerepeljenek.
Rendezd az eredményt vezetéknév, majd keresztnév szerint növekvő sorrendbe.*/

WITH DuplicateNames AS (
    SELECT FirstName, LastName, COUNT(*) AS NameCount
    FROM Customer
    GROUP BY FirstName, LastName
    HAVING COUNT(*) > 1
)
SELECT Customer.CustomerID, Customer.FirstName, Customer.LastName
FROM Customer
INNER JOIN DuplicateNames ON Customer.FirstName = DuplicateNames.FirstName
    AND Customer.LastName = DuplicateNames.LastName
ORDER BY Customer.LastName, Customer.FirstName;



/* 4. A marketingosztály szeretne közös listát készíteni a 2011-ben és a 2012-ben rendelést leadó vásárlók azonosítóiból.
Két külön lekérdezés eredményét egyesítsd úgy, hogy minden vásárlói azonosító csak egyszer szerepeljen.*/

SELECT CustomerID FROM Orders WHERE YEAR(OrderDate) = 2011
UNION 
SELECT CustomerID FROM Orders WHERE YEAR(OrderDate) = 2012;

/*5. Az értékesítési vezető szeretné azonosítani azokat a 2012-es rendeléseket, amelyek értéke meghaladja a 2012-es napi összbevételek átlagát.
Az átlagba csak azok a napok számítsanak bele, amelyeken történt értékesítés.
Jelenítsd meg:
- A rendelés azonosítóját.
- A rendelés dátumát.
- A rendelés részösszegét.*/

WITH Napi_értékesítés AS (
    SELECT OrderDate, SUM(SubTotal) AS Napi_összbevétel
    FROM Orders
    WHERE YEAR(OrderDate) = 2012
    GROUP BY OrderDate
),
Átlagos_napi_értékesítés AS (
    SELECT AVG(Napi_összbevétel) AS Átlagos_napi_bevétel
    FROM Napi_értékesítés
)
SELECT OrderID, OrderDate, SubTotal
FROM Orders
WHERE YEAR(OrderDate) = 2012 AND SubTotal > (
    SELECT Átlagos_napi_bevétel
    FROM Átlagos_napi_értékesítés
);

/*6. Az értékesítési vezető szeretné azonosítani azokat a termékeket, amelyek 2012-es összbevétele meghaladta a 2012-ben értékesített termékek termékenkénti összbevételének átlagát.
Jelenítsd meg:
- A termék azonosítóját.
- A termék nevét.
- Az összes értékesített darabszámot.
- A termék összbevételét.
Rendezd az eredményt összbevétel szerint csökkenő sorrendbe.*/

WITH Termékértékesítés AS (
    SELECT Product.ProductID, Product.Name,
        SUM(OrderDetail.OrderQty) AS Összes_értékesített_darabszám,
        SUM(OrderDetail.LineTotal) AS Összbevétel
    FROM Product
    INNER JOIN OrderDetail ON Product.ProductID = OrderDetail.ProductID
    INNER JOIN Orders ON OrderDetail.OrderID = Orders.OrderID
    WHERE YEAR(OrderDate) = 2012
    GROUP BY Product.ProductID, Product.Name
)
SELECT ProductID, Name, Összes_értékesített_darabszám, Összbevétel
FROM Termékértékesítés
WHERE Összbevétel > (
    SELECT AVG(Összbevétel)
    FROM Termékértékesítés
)
ORDER BY Összbevétel DESC;





