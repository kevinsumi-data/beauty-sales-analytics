USE oriflame_db;
select * from ventas limit 10;

select product ,sum(total_sales) as TOTAL_VENTAS
from ventas
group by product 
order by TOTAL_VENTAS DESC;

select region, sum(total_sales) as TOTAL_VENTAS
from ventas
group by region 
order by TOTAL_VENTAS DESC
limit 3 ;

select sales_channel,
	sum(total_sales) as TOTALVENTAS,
    count(*) as NUMEROT
from ventas
group by sales_channel;

select sales_channel as CANAL,
avg(total_sales) as ticketProm
from ventas
group by sales_channel 
order by ticketProm;

SELECT 
    Month,
    SUM(Total_Sales) as Total_Ventas
FROM ventas
GROUP BY Month
ORDER BY MIN(Date);
USE oriflame_db;
SET SQL_SAFE_UPDATES = 0;
UPDATE ventas SET Month = 'Enero' WHERE Month = 'January';
UPDATE ventas SET Month = 'Febrero' WHERE Month = 'February';
UPDATE ventas SET Month = 'Marzo' WHERE Month = 'March';
UPDATE ventas SET Month = 'Abril' WHERE Month = 'April';
UPDATE ventas SET Month = 'Mayo' WHERE Month = 'May';
UPDATE ventas SET Month = 'Junio' WHERE Month = 'June';
UPDATE ventas SET Month = 'Julio' WHERE Month = 'July';
UPDATE ventas SET Month = 'Agosto' WHERE Month = 'August';
UPDATE ventas SET Month = 'Setiembre' WHERE Month = 'September';
UPDATE ventas SET Month = 'Octubre' WHERE Month = 'October';
UPDATE ventas SET Month = 'Noviembre' WHERE Month = 'November';
UPDATE ventas SET Month = 'Diciembre' WHERE Month = 'December';
SELECT DISTINCT Month FROM ventas;

USE oriflame_db;
ALTER TABLE ventas 
CHANGE COLUMN Order_ID ID_Orden INT,
CHANGE COLUMN Date Fecha DATE,
CHANGE COLUMN Product Producto VARCHAR(50),
CHANGE COLUMN Category Categoria VARCHAR(50),
CHANGE COLUMN Price Precio DECIMAL(10,2),
CHANGE COLUMN Quantity Cantidad INT,
CHANGE COLUMN Customer_ID ID_Cliente INT,
CHANGE COLUMN Region Region VARCHAR(50),
CHANGE COLUMN Sales_Channel Canal_Venta VARCHAR(50),
CHANGE COLUMN Total_Sales Venta_Total DECIMAL(10,2),
CHANGE COLUMN Month Mes VARCHAR(20),
CHANGE COLUMN Weekday Dia_Semana VARCHAR(20);
SHOW COLUMNS FROM ventas;






