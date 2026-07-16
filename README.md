¿Por qué es mala práctica usar SELECT * en producción?
Aunque utilizar SELECT * es una forma rápida de consultar una tabla, considero que en un entorno de producción no es recomendable por varias razones.

1. Rendimiento
Cuando usamos SELECT *, la base de datos devuelve todas las columnas de la tabla, incluso aquellas que no necesitamos. Esto puede hacer que las consultas sean más lentas y consumir más recursos, especialmente cuando se trabaja con tablas grandes.
Por ejemplo, si solo necesito conocer el nombre y el correo de los clientes, es más eficiente escribir:

SELECT nombre, correo
FROM clientes;

en lugar de:

SELECT *
FROM clientes;

2. Mantenibilidad
Otra desventaja es que, si en el futuro la estructura de la tabla cambia (por ejemplo, se agregan nuevas columnas), las consultas con SELECT * también cambiarán automáticamente. Esto puede afectar reportes o aplicaciones que esperaban recibir únicamente determinadas columnas.

3. Seguridad
Además, utilizar SELECT * puede exponer información que realmente no es necesaria para el usuario. Por eso considero que es una buena práctica seleccionar únicamente los datos que se van a utilizar.

_________________________________________________________________


¿Por qué son importantes los alias para un stakeholder no técnico?
Los alias ayudan a que la información sea mucho más fácil de entender para personas que no trabajan directamente con bases de datos. Muchas veces los nombres de las columnas están pensados para los desarrolladores y no son tan claros para usuarios de otras áreas.
Por ejemplo, una columna llamada total_amount puede no ser tan intuitiva para alguien del área de Finanzas. Si utilizamos un alias como:

SELECT total_amount AS "Monto Total de Venta"
FROM ventas;

el resultado será mucho más claro y fácil de interpretar.
En mi opinión, usar alias mejora la comunicación entre el área técnica y las áreas de negocio, ya que los reportes son más fáciles de leer y cualquier persona puede comprender la información sin necesidad de conocer la estructura de la base de datos.










3. Seguridad

Además, utilizar SELECT * puede exponer información que realmente no es necesaria para el usuario. Por eso considero que es una buena práctica seleccionar únicamente los datos que se van a utilizar.
