-- =====================================
-- REPORTE SQL - CHALLENGER SISTEMA VENTAS
-- =====================================

-- 1. Mostrar todos los clientes registrados
select * from clientes;

-- 2. Mostrar todos los productos disponibles
select * from productos;

-- 3. Mostrar todas las ventas realizadas
select * from ventas;

-- 4. Mostrar solo nombre y email de clientes
select nombre,email from clientes;

-- 5. Mostrar solo nombre y precio de productos
select nombre,precio from productos;

-- 6. Productos con precio mayor a 50000
select nombre,precio from productos where precio > 50000;

-- 7. Ventas realizadas el 2026-04-02
select * from ventas where fecha = '2026-04-02';

-- 8. Productos ordenados de mayor a menor precio
select * from productos order by precio DESC;

-- 9. Clientes ordenados por nombre
select * from clientes order by nombre ASC;

-- 10. Detalles de venta con cantidad >= 2
select * from detalle_venta where cantidad >= 2;

-- 11. Total de clientes
select count(nombre) from clientes;

-- 12. Total de productos
select count(nombre) from productos;

-- 13. Total de ventas
select count(id_venta) from ventas;

-- 14. Precio promedio de productos
select avg(precio) from productos;

-- 15. Suma total de precios de productos
select sum(precio) from productos;

-- 16. Mostrar venta + nombre del cliente + fecha
select v.id_venta id_venta, c.nombre cliente, v.fecha
from ventas v
join clientes c on v.id_cliente = c.id_cliente;

-- 17. Mostrar detalle de ventas con id_venta + nombre producto + cantidad
select d.id_venta id_venta, p.nombre producto, d.cantidad cantidad
from detalle_venta d
join ventas v on v.id_venta = d.id_venta
join productos p on d.id_producto = p.id_producto;

-- 18. Mostrar nombre del cliente + id de venta + fecha
select c.nombre cliente, v.id_venta id_ventas, v.fecha fecha
from ventas v
join clientes c on c.id_cliente = v.id_cliente;

-- 19. Mostrar nombre del producto + cantidad vendida + id de venta
select p.nombre nombre_producto, d.cantidad cantidad, d.id_venta id_venta
from detalle_venta d
join productos p on d.id_producto = p.id_producto;

-- 20. Mostrar cuántas ventas ha realizado cada cliente
select c.nombre nombre, count(v.id_venta) total_ventas
from ventas v
join clientes c on c.id_cliente = v.id_cliente
group by c.id_cliente, c.nombre


-- 21. Mostrar solo los clientes con más de una venta
select c.nombre nombre, count(v.id_venta) total_ventas
from ventas v
join clientes c on c.id_cliente = v.id_cliente
group by c.id_cliente, c.nombre
having count(v.id_venta) > 1

-- 22. Mostrar cuántas veces aparece cada producto en detalle_venta
select p.nombre nombre_prod, count(d.id_producto) total
from detalle_venta d
join productos p on p.id_producto = d.id_producto
group by d.id_producto, p.nombre

-- 23. Mostrar solo los productos que aparecen más de una vez
select p.nombre nombre_prod, count(d.id_producto) total
from detalle_venta d
join productos p on p.id_producto = d.id_producto
group by d.id_producto, p.nombre
having count(d.id_producto) > 1

-- 24. Mostrar las ventas que tienen más de un producto asociado
select d.id_venta id_venta, count(d.id_producto) total 
from detalle_venta d
group by d.id_venta
having count(d.id_producto) > 1;

-- 25. Mostrar clientes cuya suma total de unidades compradas sea mayor a 2
select c.id_cliente id, c.nombre cliente, sum(d.cantidad) total_productos
from detalle_venta d
join ventas v on v.id_venta = d.id_venta
join clientes c on v.id_cliente = c.id_cliente 
group by c.id_cliente, c.nombre 
having sum(d.cantidad) > 2;

-- 26. Consulta trampa que no devuelva resultados
select * from clientes where id_cliente = -1;

-- Explicar por qué el resultado vacío es correcto
-- Debido a que la consulta desglosada corresponde a lo siguiente:

-- Selecciona todo (*)
-- desde clientes
-- donde id_cliente sea -1

-- En este caso, no existen clientes con id -1, por lo que el resultado es "Nadie tiene este ID"

-- Extras:

-- producto más caro
select nombre producto, precio
from productos
order by precio desc
limit 1;

-- cliente con más ventas
select c.nombre cliente, count(v.id_venta) total_ventas
from ventas v
join clientes c on v.id_cliente = c.id_cliente
group by c.id_cliente, c.nombre
order by count (v.id_venta) desc
limit 1;

-- fecha con más ventas
select fecha, count(id_venta) AS total_ventas
from ventas
group by fecha desc
limit 1;