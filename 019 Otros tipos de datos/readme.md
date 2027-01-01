### Otros tipos de datos en SQL Server

Al crear una tabla debemos elegir la estructura adecuada, esto es, definir los campos y sus tipos más precisos, según el caso. El tipo de dato de cada campo indica los valores permitidos para él.

Hasta ahora hemos visto 3 tipos de datos: varchar, integer y float. Hay más tipos, incluso subtipos.

- **Texto**: letras, símbolos y dígitos con los que no se realizan operaciones matemáticas, por ejemplo, códigos de identificación, números de documento o telefónicos. Las cadenas se colocan entre comillas simples. Tipos: `char`, `nchar`, `varchar` y `nvarchar`. Los tipos `text` y `ntext` están obsoletos: use `varchar(max)` y `nvarchar(max)`.
- **Números**: enteros, decimales exactos, decimales aproximados y monetarios.
- **Fechas y horas**: `date`, `time`, `datetime2`, `datetimeoffset`, `datetime` y `smalldatetime`.

---

### Tipo de dato (texto)

| Tipo | Uso |
|------|-----|
| `char(n)` | Longitud fija, hasta 8000 bytes |
| `varchar(n)` | Longitud variable, hasta 8000 bytes, o `varchar(max)` hasta 2 GB |
| `nchar(n)` / `nvarchar(n)` | Igual, pero en Unicode (hasta 4000 pares de bytes) |

Los literales Unicode llevan el prefijo `N`: `N'texto'`.

---

### Tipo de dato (numérico)

| Tipo | Rango | Bytes |
|------|-------|:-----:|
| `tinyint` | 0 a 255 | 1 |
| `smallint` | -32.768 a 32.767 | 2 |
| `int` / `integer` | -2.147.483.648 a 2.147.483.647 | 4 |
| `bigint` | -9.223.372.036.854.775.808 a 9.223.372.036.854.775.807 | 8 |
| `decimal(t,d)` / `numeric(t,d)` | Exacto, hasta 38 dígitos | 5 a 17 |
| `real` | Aproximado, hasta ±3,40E+38 | 4 |
| `float` | Aproximado, hasta ±1,79E+308 | 4 u 8 |
| `smallmoney` | -214.748,3648 a 214.748,3647 | 4 |
| `money` | -922.337.203.685.477,5808 a 922.337.203.685.477,5807 | 8 |

**decimal o numeric (t,d)**: el primer argumento indica el total de dígitos y el segundo, la cantidad de decimales. Para almacenar valores entre -99.99 y 99.99 definimos "decimal(4,2)". Si no se indica el segundo argumento, es 0: "decimal(4)" guarda valores entre -9999 y 9999.

Se utiliza el punto como separador de decimales.

Si ingresamos un valor con más decimales que los permitidos, redondea al más cercano. Con "decimal(4,2)", el valor "12.686" se guarda como "12.69" y "12.682" como "12.68".

---

### Tipo de dato (fecha y hora)

| Tipo | Rango | Bytes |
|------|-------|:-----:|
| `date` | 0001-01-01 a 9999-12-31, sin hora | 3 |
| `time` | 00:00:00 a 23:59:59.9999999 | 3 a 5 |
| `smalldatetime` | 1900-01-01 a 2079-06-06, precisión de un minuto | 4 |
| `datetime` | 1753-01-01 a 9999-12-31 | 8 |
| `datetime2` | 0001-01-01 a 9999-12-31, hasta 100 nanosegundos | 6 a 8 |
| `datetimeoffset` | Como `datetime2`, con zona horaria | 8 a 10 |

Para tablas nuevas se recomiendan `date`, `time` y `datetime2` en lugar de `datetime`.

Las fechas se ingresan entre comillas simples y se permiten como separadores "/", "-" y ".". El orden en que se interpretan depende de "dateformat":

| Formato | Ejemplo |
|---------|---------|
| mdy | 4/15/1996 |
| myd | 4/1996/15 |
| dmy | 15/4/1996 |
| dym | 15/1996/4 |
| ymd | 1996/4/15 |
| ydm | 1996/15/4 |

Para ingresar una fecha con formato "día-mes-año":

```sql
set dateformat dmy;
```

El formato inicial depende del idioma de la sesión; en inglés (us_english) es "mdy". Para no depender de él use el formato `'aaaammdd'`, por ejemplo `'19960415'`.

En un campo `datetime`:

- si ingresamos una fecha sin hora, la hora se guarda como "00:00:00". Por ejemplo, con formato "dmy", '25-12-01' se muestra '2001-12-25 00:00:00.000'.
- si ingresamos una hora sin fecha, se guarda la fecha "1900-01-01". Por ejemplo, '10:15' se muestra '1900-01-01 10:15:00.000'.
