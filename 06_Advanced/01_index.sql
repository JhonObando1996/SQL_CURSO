/*index sirve para mejorar el rendimiento de las consultas, especialmente en tablas grandes.
Un índice es una estructura de datos que almacena una copia ordenada de los valores de una o 
más columnas de una tabla, junto con punteros a las filas correspondientes en la tabla original.
Los índices permiten a la base de datos buscar y recuperar datos de manera más eficiente, 
ya que pueden reducir significativamente el tiempo de búsqueda 
al evitar la necesidad de escanear toda la tabla para encontrar los registros coincidentes.
Los índices se pueden crear en una o más columnas de una tabla, 
y pueden ser únicos (no permiten valores duplicados) o no únicos (permiten valores duplicados).   
*/

//busqueda por nombre de usuario
CREATE INDEX idx_users_name ON users(name);

CREATE UNIQUE INDEX idx_companies_name ON companies(company_name);

CREATE INDEX idx_languages_name ON languages(language_name, language_id);

DROP INDEX idx_users_name ON users;