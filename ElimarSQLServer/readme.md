## Eliminar SQL Server

> ⚠️ Haga antes una copia de seguridad de sus bases de datos.

Tutorial: [Cómo desinstalar correctamente SQL Server](https://www.youtube.com/watch?v=vFwkkK6TU9o)

### 1. Desactivar los servicios

Presione `Windows + R` y ejecute:

```text
services.msc
```

![Servicio Agente SQL Server](../images/agente_sql.png)

![Servicio SQL Server](../images/sql_server.png)

- Cambie el tipo de inicio a manual.
- Reinicie el equipo.

### 2. Desinstalar SQL Server Management Studio

Abra el Panel de control y desinstale SQL Server Management Studio.

![Desinstalar Management Studio](../images/delete_managestudio.png)

![Desinstalación de Management Studio completada](../images/delete_managestudio_01.png)

### 3. Desinstalar Microsoft SQL Server

![SQL Server en el Panel de control](../images/delete_sqlserver_engine.png)

Elija Microsoft SQL Server:

![Elegir Microsoft SQL Server](../images/delete_sqlserver_engine_01.png)

Elija **Quitar**:

![Elegir Quitar](../images/delete_sqlserver_engine_02.png)

Seleccione todas las características:

![Seleccionar todo](../images/delete_sqlserver_engine_03.png)

Espere la validación:

![Validación](../images/delete_sqlserver_engine_04.png)

Salga del asistente:

![Salir](../images/delete_sqlserver_engine_05.png)

### 4. Eliminar los componentes restantes

![Eliminar los componentes restantes](../images/delete_sqlserver_engine_06.png)
