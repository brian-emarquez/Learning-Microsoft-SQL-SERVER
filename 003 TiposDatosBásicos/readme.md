## Tipos de datos

[Documentación oficial: tipos de datos de Transact-SQL](https://learn.microsoft.com/es-es/sql/t-sql/data-types/data-types-transact-sql)

| Tipo | Descripción |
|------|-------------|
| `CHAR(n)` | Texto de ancho fijo; completa con espacios hasta `n` |
| `VARCHAR(n)` | Texto de ancho variable |
| `NCHAR(n)` | Texto Unicode de ancho fijo; completa con espacios hasta `n` |
| `NVARCHAR(n)` | Texto Unicode de ancho variable |
| `TEXT` | Texto largo. **Obsoleto**: use `VARCHAR(MAX)` |
| `BIT` | 0, 1 o `NULL` |
| `INT` | De -2.147.483.648 a 2.147.483.647 |
| `BIGINT` | De -9.223.372.036.854.775.808 a 9.223.372.036.854.775.807 |
| `DECIMAL(p,s)` | Valor exacto, de -10^38 + 1 a 10^38 - 1 |
| `NUMERIC(p,s)` | Equivalente a `DECIMAL` |
| `MONEY` | De -922.337.203.685.477,5808 a 922.337.203.685.477,5807 |
| `FLOAT` | Valor aproximado: de -1,79E+308 a -2,23E-308, 0 y de 2,23E-308 a 1,79E+308 |

Para importes de dinero conviene `DECIMAL`: `FLOAT` es aproximado y puede producir errores de redondeo. Los ejercicios usan `FLOAT` en algunos precios solo para presentar el tipo.
