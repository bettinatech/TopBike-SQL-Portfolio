-- Table Joins – Adatok összekapcsolása
/*1. Az értékesítési vezető szeretné áttekinteni a 2011-ben leadott rendeléseket.
Jelenítsd meg:
- A rendelés azonosítóját.
- A rendelés dátumát.
- A vásárló teljes nevét egy oszlopban.
- Az értékesítő azonosítóját.
- A rendelés részösszegét.*/

SELECT Orders.OrderID, 
    Orders.OrderDate,
    Orders.SalesPersonID, 
    Orders.SubTotal,
    CONCAT(Customer.Firstname, ' ', Customer.Lastname) AS Fullname
FROM Orders
INNER JOIN Customer ON Orders.CustomerID = Customer.CustomerID
WHERE YEAR(OrderDate) = '2011';

/* 2. Az értékesítési vezető szeretné áttekinteni a 2012-ben értékesített termékek rendelési tételeit.
Jelenítsd meg:
- A rendelés azonosítóját és dátumát.
- A vásárló teljes nevét.
- A termék nevét.
- A megrendelt darabszámot.
- A rendelési tétel értékét.
Minden rendelési tétel külön sorban szerepeljen.*/

SELECT Orders.OrderID, 
    Orders.OrderDate,
    CONCAT(Customer.Firstname, ' ', Customer.Lastname) AS Fullname,
    OrderDetail.OrderQty,
    Product.Name,
    OrderDetail.LineTotal
FROM Orders
INNER JOIN Customer ON Orders.CustomerID = Customer.CustomerID
INNER JOIN OrderDetail ON Orders.OrderID = OrderDetail.OrderID
INNER JOIN Product ON OrderDetail.Productid = Product.ProductID
WHERE YEAR(OrderDate) = 2012;

/*3. Az értékesítési vezető szeretné áttekinteni a 2012-ben értékesített termékek teljesítményét.
Jelenítsd meg termékenként:
- A termék azonosítóját.
- A termék nevét.
- Az összes értékesített darabszámot.
Csak a 2012-ben értékesített termékek szerepeljenek.

Rendezd az eredményt az értékesített darabszám szerint csökkenő sorrendbe.*/

SELECT Product.ProductID, Product.Name, SUM(OrderDetail.OrderQty) AS TotalQuantitySold
FROM Product
INNER JOIN OrderDetail ON Product.ProductID = OrderDetail.ProductID
INNER JOIN Orders ON OrderDetail.OrderID = Orders.OrderID
WHERE YEAR(OrderDate) = 2012
GROUP BY Product.ProductID, Product.Name
ORDER BY TotalQuantitySold DESC;

/* 4. A beszerzési vezető szeretné azonosítani azokat a termékeket, amelyekből még egyetlen darabot sem rendeltek az adatbázisban szereplő teljes időszak során.
Jelenítsd meg:
- A termék azonosítóját.
- A termék nevét.
- A termék listaárát.
Csak azok a termékek jelenjenek meg, amelyekhez nem tartozik egyetlen rendelési tétel sem.*/

SELECT Product.ProductID, Product.Name, Product.ListPrice
FROM Product
LEFT JOIN OrderDetail ON Product.ProductID = OrderDetail.ProductID
WHERE OrderDetail.OrderID IS NULL;

