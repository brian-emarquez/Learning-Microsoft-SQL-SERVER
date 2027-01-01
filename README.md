<h1 align="center">Learning Microsoft SQL Server</h1>

<p align="center">
  <a href="https://github.com/brian-emarquez/Learning-Microsoft-SQL-SERVER"><img src="https://img.shields.io/github/stars/brian-emarquez/Learning-Microsoft-SQL-SERVER?style=flat" alt="Estrellas"></a>
  <a href="https://github.com/brian-emarquez/Learning-Microsoft-SQL-SERVER/forks"><img src="https://img.shields.io/github/forks/brian-emarquez/Learning-Microsoft-SQL-SERVER?style=flat" alt="Forks"></a>
  <a href="https://github.com/brian-emarquez/Learning-Microsoft-SQL-SERVER/commits/main"><img src="https://img.shields.io/github/last-commit/brian-emarquez/Learning-Microsoft-SQL-SERVER?color=darkred" alt="Último commit"></a>
  <img src="https://img.shields.io/github/languages/top/brian-emarquez/Learning-Microsoft-SQL-SERVER?color=darkred" alt="Lenguaje principal">
  <a href="LICENCE"><img src="https://img.shields.io/badge/licencia-MIT-blue" alt="Licencia MIT"></a>
</p>

<p align="center">
  <img src="images/logo2.jpg" alt="Microsoft SQL Server">
</p>

Curso práctico de Transact-SQL en español: 36 lecciones cortas, de `create table` a `group by` y claves foráneas. Cada carpeta contiene una explicación (`readme.md`) y, en casi todas, scripts listos para ejecutar.

## Contenido

- [Requisitos](#requisitos)
- [Cómo usar el repositorio](#cómo-usar-el-repositorio)
- [Lecciones](#lecciones)
- [Material adicional](#material-adicional)
- [Buenas prácticas](#buenas-prácticas)
- [Recursos](#recursos)
- [Licencia](#licencia)
- [Donaciones](#donaciones)

## Requisitos

- **SQL Server 2017 o superior.** Las ediciones Developer y Express son gratuitas: 📦 [descargar SQL Server](https://www.microsoft.com/es-es/sql-server/sql-server-downloads)
- **Un cliente**, a elección:
  - 📦 [SQL Server Management Studio (SSMS)](https://learn.microsoft.com/es-es/ssms/install/install), para Windows
  - 📦 [Visual Studio Code](https://code.visualstudio.com/) con la [extensión MSSQL](https://marketplace.visualstudio.com/items?itemName=ms-mssql.mssql), para Windows, macOS y Linux

> Azure Data Studio se retiró el 28 de febrero de 2026. Microsoft recomienda Visual Studio Code con la extensión MSSQL ([más información](https://learn.microsoft.com/en-us/sql/tools/whats-happening-azure-data-studio)).

## Cómo usar el repositorio

1. Clone el repositorio:

   ```bash
   git clone https://github.com/brian-emarquez/Learning-Microsoft-SQL-SERVER.git
   ```

2. Ejecute primero el script de la lección 001, que crea la base de datos `bd1`.
3. Abra el script de cualquier otra lección y ejecútelo. Todos usan `bd1`, salvo el 036, que crea `MaestroDetalle`.

También se pueden ejecutar desde la terminal:

```bash
sqlcmd -S localhost -E -C -i "001 crear Base de Datos/crearbasededatos.sql"
```

`-E` usa la autenticación de Windows y `-C` acepta el certificado del servidor local sin validarlo; no use `-C` con servidores remotos.

Tenga en cuenta que:

- **Cada script borra y vuelve a crear sus tablas**, así que se puede repetir. Use una instancia de práctica, no una con datos reales.
- Algunas sentencias fallan a propósito para mostrar una restricción. Un comentario lo avisa antes de cada una, por ejemplo `(genera error)`.

## Lecciones

### Primeros pasos

| N.º | Lección | Scripts |
|:---:|---------|---------|
| 001 | [Crear base de datos](001%20crear%20Base%20de%20Datos/readme.md) | [crearbasededatos.sql](001%20crear%20Base%20de%20Datos/crearbasededatos.sql) |
| 002 | [Insertar datos](002%20InsertarDatos/readme.md) | [InsertarDatos.sql](002%20InsertarDatos/InsertarDatos.sql) |
| 003 | [Tipos de datos básicos](003%20TiposDatosB%C3%A1sicos/readme.md) | [tiposbasicos.sql](003%20TiposDatosB%C3%A1sicos/tiposbasicos.sql) |

### Consultar y modificar registros

| N.º | Lección | Scripts |
|:---:|---------|---------|
| 004 | [Recuperar algunos campos (select)](004%20Recuperar%20algunos%20campos%20%28select%29/readme.md) | [recuperarCampos.sql](004%20Recuperar%20algunos%20campos%20%28select%29/recuperarCampos.sql) |
| 005 | [Select y comando go](005%20recuperarCampos%28SELECT%29/readme.md) | [select.sql](005%20recuperarCampos%28SELECT%29/select.sql) |
| 006 | [Recuperar algunos registros (where)](006%20Recuperar%20algunos%20registros%20WHERE/readme.md) | [where.sql](006%20Recuperar%20algunos%20registros%20WHERE/where.sql) |
| 007 | [Where: ejercicios](007%20Recuperar%20algunos%20registros%20EJERCICIO/readme.md) | [Where_Ejercicio.sql](007%20Recuperar%20algunos%20registros%20EJERCICIO/Where_Ejercicio.sql) · [Where_Ejercicio_2.sql](007%20Recuperar%20algunos%20registros%20EJERCICIO/Where_Ejercicio_2.sql) |
| 008 | [Operadores relacionales](008%20Operadores%20relacionales/readme.md) | [Operadores_relacionales.sql](008%20Operadores%20relacionales/Operadores_relacionales.sql) |
| 009 | [Operadores relacionales: ejercicio](009%20Operadores%20Relacional%20-%20Ejercicio/readme.md) | [operadoresRelacionalesEjercicio.sql](009%20Operadores%20Relacional%20-%20Ejercicio/operadoresRelacionalesEjercicio.sql) |
| 010 | [Borrar registros (delete)](010%20Borrar%20registros%20%28delete%29/readme.md) | [BorrarDatos.sql](010%20Borrar%20registros%20%28delete%29/BorrarDatos.sql) |
| 011 | [Actualizar registros (update)](011%20Actualizar%20Registros%20%28update%29/readme.md) | [ActializarRegistros.sql](011%20Actualizar%20Registros%20%28update%29/ActializarRegistros.sql) |
| 012 | [Update: ejercicio](012%20Actualizar%20Registros%20%28update%29%20Ejercicio/readme.md) | Solución: [ActializarRegistros.sql](011%20Actualizar%20Registros%20%28update%29/ActializarRegistros.sql) |
| 013 | [Comentarios](013%20Comentarios/readme.md) | — |

### Definir tablas

| N.º | Lección | Scripts |
|:---:|---------|---------|
| 014 | [Null](014%20Null/readme.md) | [Null Ejercicio.sql](014%20Null/Null%20Ejercicio.sql) · [null.sql](014%20Null/null.sql) |
| 015 | [Clave primaria](015%20Clave%20Primaria/readme.md) | [claveprimaria.sql](015%20Clave%20Primaria/claveprimaria.sql) · [claveprimaria_Ejercicio.sql](015%20Clave%20Primaria/claveprimaria_Ejercicio.sql) |
| 016 | [Campo con atributo identity](016%20Campo%20con%20atributo%20identy/readme.md) | [campoAtributoIdenty.sql](016%20Campo%20con%20atributo%20identy/campoAtributoIdenty.sql) |
| 017 | [Características del atributo identity](017%20Caracteristicas%20del%20atributo%20identy/readme.md) | [CaracteristicasAtributoIdenty.sql](017%20Caracteristicas%20del%20atributo%20identy/CaracteristicasAtributoIdenty.sql) |
| 018 | [Truncate table](018%20Truncate%20table/readme.md) | [Truncate.sql](018%20Truncate%20table/Truncate.sql) |
| 019 | [Otros tipos de datos](019%20Otros%20tipos%20de%20datos/readme.md) | [TipoDatoFechaHora.sql](019%20Otros%20tipos%20de%20datos/TipoDatoFechaHora.sql) · [TipoDatosNumerico.sql](019%20Otros%20tipos%20de%20datos/TipoDatosNumerico.sql) · [TipoDatoTexto.sql](019%20Otros%20tipos%20de%20datos/TipoDatoTexto.sql) |
| 020 | [Ingresar algunos campos (insert into)](020%20Ingredar%20Alguno%20scampos%28insertInto%29/readme.md) | [InsertoINTO.sql](020%20Ingredar%20Alguno%20scampos%28insertInto%29/InsertoINTO.sql) |
| 021 | [Valores por defecto (default)](021%20Valores%20por%20Defecto/readme.md) | [EjercicioValorDefecto.sql](021%20Valores%20por%20Defecto/EjercicioValorDefecto.sql) · [ValoresPorDefecto.sql](021%20Valores%20por%20Defecto/ValoresPorDefecto.sql) |

### Expresiones y funciones

| N.º | Lección | Scripts |
|:---:|---------|---------|
| 022 | [Columnas calculadas](022%20Columnas%20Calculadas/readme.md) | [ColumnasCalculadas.sql](022%20Columnas%20Calculadas/ColumnasCalculadas.sql) · [EjercicioColumnasCalculadas.sql](022%20Columnas%20Calculadas/EjercicioColumnasCalculadas.sql) |
| 023 | [Alias](023%20Alias/readme.md) | [alias.sql](023%20Alias/alias.sql) |
| 024 | [Funciones de cadena](024%20Funciones/readme.md) | [Funciones.sql](024%20Funciones/Funciones.sql) · [FuncionesEjercicios.sql](024%20Funciones/FuncionesEjercicios.sql) |
| 025 | [Funciones matemáticas](025%20Funciones%20matemaricas/readme.md) | [FuncionesMatemaricas.sql](025%20Funciones%20matemaricas/FuncionesMatemaricas.sql) · [FuncionesMatemaricasEjercicio.sql](025%20Funciones%20matemaricas/FuncionesMatemaricasEjercicio.sql) |

### Ordenar y filtrar

| N.º | Lección | Scripts |
|:---:|---------|---------|
| 026 | [Order by](026%20ORDER%20BY/readme.md) | [orderby.sql](026%20ORDER%20BY/orderby.sql) |
| 027 | [Operadores lógicos](027%20Operadores%20Logicos/readme.md) | [OperadoresLogicos.sql](027%20Operadores%20Logicos/OperadoresLogicos.sql) |
| 028 | [Is null](028%20Operadores%20relacionales%20NULL/readme.md) | [Null.sql](028%20Operadores%20relacionales%20NULL/Null.sql) · [NullEjercicio.sql](028%20Operadores%20relacionales%20NULL/NullEjercicio.sql) |
| 029 | [Between](029%20Operadores%20Relacion%20BETWEEN/readme.md) | [Between.sql](029%20Operadores%20Relacion%20BETWEEN/Between.sql) · [BetweenEjercicio.sql](029%20Operadores%20Relacion%20BETWEEN/BetweenEjercicio.sql) |
| 030 | [In](030%20Operadores%20Relaciones%20IN/readme.md) | [IN.sql](030%20Operadores%20Relaciones%20IN/IN.sql) · [INEjercicio.sql](030%20Operadores%20Relaciones%20IN/INEjercicio.sql) |
| 031 | [Búsqueda de patrones (like)](031%20Busqueda%20de%20patrones%20LIKE/readme.md) | [Like.sql](031%20Busqueda%20de%20patrones%20LIKE/Like.sql) |

### Agrupar y relacionar

| N.º | Lección | Scripts |
|:---:|---------|---------|
| 032 | [Contar registros (count)](032%20Contar%20registros%20COUNT/readme.md) | [count.sql](032%20Contar%20registros%20COUNT/count.sql) |
| 033 | [Contar registros (count_big)](033%20Contar%20Regstros%20COUNT%20BIG/readme.md) | [countBig.sql](033%20Contar%20Regstros%20COUNT%20BIG/countBig.sql) |
| 034 | [Funciones de agrupamiento](034%20Funciones%20agrupamiento/readme.md) | [agrupamiento.sql](034%20Funciones%20agrupamiento/agrupamiento.sql) |
| 035 | [Agrupar registros (group by)](035%20Agrupar%20Registros/readme.md) | [GroupBy.sql](035%20Agrupar%20Registros/GroupBy.sql) |
| 036 | [Tabla maestro / detalle con C#](036%20Tabla%20Maestro/readme.md) | [scripts.sql](036%20Tabla%20Maestro/scripts.sql) · [MestroDetalle1.rar](036%20Tabla%20Maestro/MestroDetalle1.rar) |

## Material adicional

| Tema | Descripción |
|------|-------------|
| [Modelo entidad-relación](Modelo%20Entidad%20Relacion/readme.md) | Elementos del diagrama y un ejercicio resuelto |
| [Crear usuario](Crear%20usuario/readme.md) | Logins, usuarios y permisos |
| [Comandos](Comands/readme.md) | Consultas útiles |
| [AdventureWorks](AdventureWorks/readme.md) | Base de datos de ejemplo y cómo restaurarla |
| [SSMA](SSMA/readme.md) | Migrar de MySQL a SQL Server |
| [Eliminar SQL Server](ElimarSQLServer/readme.md) | Desinstalación paso a paso |
| [Azure Data Studio](Azure%20Data%20Studio/readme.md) | Herramienta retirada; se conserva como referencia |
| [Scripts](SCRIPS/readme.md) | Pendiente |
| [Base de datos Biblioteca](baseDatosBiblioteca/readme.md) | Pendiente |

## Buenas prácticas

- Ejecute un `select` con el mismo `where` antes de un `update` o un `delete`.
- Indique la lista de campos en cada `insert` y evite `select *` en aplicaciones.
- Compare cada campo con un valor de su mismo tipo: los teléfonos son texto y van entre comillas.
- Use `decimal` para importes; `float` es aproximado.
- Escriba las fechas como `'aaaammdd'`, que no depende del idioma de la sesión.
- Busque valores nulos con `is null`, nunca con `= null`.
- Defina una clave primaria en cada tabla y claves foráneas entre tablas relacionadas.
- Separe con `go` la creación de una tabla de las sentencias que la usan.
- No guarde claves como texto en una aplicación real.

Algunos ejercicios se apartan de estas reglas para presentar un tema a la vez.

## Recursos

**Material creador**

Las lecciones se basan en [SQL Server Ya](https://www.tutorialesprogramacionya.com/sqlserverya/), un proyecto de Diego Moisset.

**Documentación y herramientas**

- [Referencia de Transact-SQL](https://learn.microsoft.com/es-es/sql/t-sql/language-reference)
- [Lista de versiones de SQL Server](https://sqlserverbuilds.blogspot.com/)
- [SQL Manager for SQL Server](https://www.sqlmanager.net/products/mssql/manager)
- [Tema oscuro para Management Studio](https://www.sqlshades.com/)
- [SQLite Online](https://sqliteonline.com/), editor en línea
- [Ranking DB-Engines](https://db-engines.com/en/)

**Libros**

| Título | Autores | Editorial | ISBN |
|--------|---------|-----------|------|
| [Database System Concepts](https://www.db-book.com/) | Abraham Silberschatz, Henry F. Korth, S. Sudarshan | McGraw Hill | 978-0-07-802215-9 |

## Licencia

Distribuido bajo la [licencia MIT](LICENCE).

## Donaciones

🍵 [Hacer una donación por PayPal](https://www.paypal.com/donate?hosted_button_id=98U3T62494H9Y)

<p align="center">
  <img src="images/circle2.gif" alt="">
</p>
