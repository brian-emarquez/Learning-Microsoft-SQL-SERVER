### Elementos del diagrama entidad-relación extendido (EER)

- **Entidad**: objeto concreto o abstracto que figura en nuestra base de datos, como alumno, cliente, empresa o alergia.
- **Relación**: asociación entre entidades. Su cardinalidad indica cuántos elementos participan de cada lado (1:1, 1:N, N:M).
- **Atributo**: característica de una entidad, como nombre, edad o fecha.
- **Clave primaria**: atributo principal que identifica a cada elemento de la entidad.
- **Clave foránea**: atributo que hace referencia a la clave primaria de otra entidad.

![Modelo entidad-relación](../images/modeloRelacional.png)

---

### Ejercicio: reglas de negocio

Se desea diseñar una Base de Datos para llevar un cierto control de los soldados que realizan el servicio militar.

Los datos significativos a tener en cuenta son:

- Un soldado se define por su código de soldado (único), su nombre, apellidos y su grado.
- Existen varios cuarteles, cada uno se define por su código de cuartel, nombre y ubicación.
- Hay Cuerpos del Ejército (Infantería, Artillería, Armada,…) y cada uno se define por un código de cuerpo y denominación.
- Los soldados están agrupados en compañías, siendo significativa para cada una de éstas, el número de compañía y la actividad principal que realiza.
- Los soldados realizan servicios (guardia, cuartelero,...) y se definen por el código de servicio y actividad.

Consideraciones de diseño:

- Un soldado pertenece a un único cuerpo y a una única compañía, durante todo el servicio militar.
- Pueden pertenecer soldados de diferentes cuerpos a una compañía, no habiendo relación directa entre compañías y cuerpos.
- Una compañía puede estar ubicada en varios cuarteles, y en un cuartel puede haber varias compañías. Eso sí, un soldado sólo está en un cuartel.
- Un soldado realiza varios servicios a lo largo del SM y un mismo servicio puede ser realizado por más de un soldado (con independencia de la compañía), siendo significativa la fecha de realización.

**Solución**

![Solución del ejercicio](../images/reglaNegocio.png)
