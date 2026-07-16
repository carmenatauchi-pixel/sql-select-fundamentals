-- ══════════════════════════════════════════
-- TechStore — Consultas Básicas SELECT
-- Autor: Carmen Atauchi Pacheco
-- Fecha: 16/07/2026
-- ══════════════════════════════════════════
-- Consulta 1: Exploración general de la tabla sales
-- Se utiliza el * cuando se quiere visualizar todas las columna existentes en la tabla, mostrando todo el detalle. 
-- El * no es recomendable cuando solo buscamos ciertas columnas dentro de la tabla, debido a que genera mayor procesamiento de información. 

SELECT * FROM sales;

-- Consulta 2: Selección de columnas específicas para finanzas
-- Cuando se requiere columnas especificas, es preferible detallarlas en el orden que se requiere
SELECT customer_id, product_id, total_amount FROM sales;

-- Consulta 3: Selección con alias en español para stakeholders
-- El comando AS se utiliza para renombrar columnas permitiendo un mejor entendimiento de los datos
SELECT 
    order_date AS fecha_pedido, 
    product_name AS nombre_producto, 
    quantity AS cantidad_unidades 
FROM sales;




-- [Tu consulta aquí]
