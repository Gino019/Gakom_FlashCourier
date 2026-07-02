# Plan de implementación de base de datos con datos simulados a medida

**Proyecto analizado:** Flash Courier  
**Archivo revisado:** `com.flashcourier.zip`  
**Objetivo:** implementar una base de datos funcional, coherente y demostrable para el sistema de rastreo de envíos de Flash Courier, usando datos simulados adaptados al negocio de courier en Perú.

---

## 1. Diagnóstico rápido del proyecto

El proyecto corresponde a una aplicación web de rastreo de envíos desarrollada con:

| Elemento | Tecnología detectada |
|---|---|
| Backend | Spring Boot |
| Lenguaje | Java 17 |
| Persistencia | Spring Data JPA / Hibernate |
| Base de datos | MySQL |
| Frontend | Thymeleaf + Bootstrap |
| Seguridad | Spring Security |
| Funcionalidad principal | Rastreo público por número de guía y correo del cliente |

La aplicación ya cuenta con un flujo base de rastreo:

1. El cliente ingresa a `/rastreo`.
2. Escribe su número de guía y correo electrónico.
3. El sistema busca el envío con `numeroGuia` + `emailCliente`.
4. Si existe, muestra los datos generales del envío y su historial de estados.

---

## 2. Modelo actual de base de datos detectado

El proyecto ya tiene entidades JPA creadas. La estructura principal es la siguiente:

```mermaid
erDiagram
    CLIENTES ||--o{ ENVIOS : realiza
    SUCURSALES ||--o{ ENVIOS : origen
    SUCURSALES ||--o{ ENVIOS : destino
    ENVIOS ||--o{ ESTADOS_ENVIO : tiene
    SUCURSALES ||--o{ ESTADOS_ENVIO : registra

    CLIENTES {
        bigint id PK
        varchar nombre
        varchar email UK
        varchar telefono
    }

    SUCURSALES {
        bigint id PK
        varchar nombre
        varchar ciudad
        varchar direccion
    }

    ENVIOS {
        bigint id PK
        varchar numero_guia UK
        double peso
        varchar dimensiones
        varchar tipo_paquete
        double costo_envio
        datetime fecha_registro
        bigint cliente_id FK
        bigint sucursal_origen_id FK
        bigint sucursal_destino_id FK
    }

    ESTADOS_ENVIO {
        bigint id PK
        varchar estado
        datetime fecha
        varchar descripcion
        bigint envio_id FK
        bigint sucursal_id FK
    }
```

Además, el proyecto incluye entidades adicionales:

| Entidad | Uso actual | Observación |
|---|---|---|
| `Usuario` | Preparada para seguridad interna | Todavía no se usa en el flujo público de rastreo. |
| `Rol` | Enum: `ADMIN`, `OPERADOR`, `CLIENTE` | Puede servir para panel administrativo. |
| `Vehiculo` | Preparada para flota | Existe como tabla, pero no está relacionada con `Envio` ni `EstadoEnvio`. |
| `CalculadoraTarifaUtil` | Cálculo de tarifa | Actualmente devuelve `BigDecimal.ZERO`, falta implementar lógica real. |

---

## 3. Problema actual de los datos de prueba

El proyecto tiene un `DataInitializer`, pero actualmente solo carga datos mínimos:

- 2 sucursales.
- 1 cliente.
- 1 envío.
- 3 estados de seguimiento.

Esto permite probar el sistema, pero no es suficiente para una presentación o validación completa, porque no muestra variedad de rutas, clientes, estados, paquetes, costos ni casos reales de uso.

Por eso se recomienda implementar una carga simulada más completa y a medida, manteniendo compatibilidad con el modelo actual.

---

## 4. Objetivo de la nueva base de datos simulada

Crear una base de datos de demostración que represente una empresa courier real, con:

- Clientes de distintas ciudades del Perú.
- Sucursales en ciudades estratégicas.
- Envíos con rutas coherentes.
- Estados de seguimiento ordenados por fecha.
- Paquetes de distintos pesos, dimensiones y tipos.
- Costos calculados de manera razonable.
- Datos suficientes para probar búsquedas exitosas y búsquedas fallidas.
- Información lista para ser usada en una exposición o entrega académica.

---

## 5. Alcance recomendado de datos simulados

Para que la base de datos se vea completa, pero sin ser exagerada, se recomienda el siguiente volumen:

| Tabla | Cantidad recomendada | Propósito |
|---|---:|---|
| `sucursales` | 8 a 10 registros | Simular cobertura nacional. |
| `clientes` | 20 a 30 registros | Tener variedad de personas y correos. |
| `vehiculos` | 8 a 12 registros | Preparar la flota aunque aún no esté relacionada. |
| `usuarios` | 5 a 8 registros | Simular administrador y operadores. |
| `envios` | 50 a 80 registros | Tener suficientes guías para probar. |
| `estados_envio` | 150 a 280 registros | Historial realista por envío. |

Para una primera versión entregable se recomienda usar:

- **8 sucursales**
- **20 clientes**
- **8 vehículos**
- **6 usuarios**
- **50 envíos**
- **Entre 150 y 200 estados de envío**

---

## 6. Sucursales simuladas a medida

Como el proyecto representa una empresa courier en Perú, la base de datos debe usar ciudades reconocibles. Se recomienda incluir Tacna porque el proyecto puede presentarse en contexto local.

| Nombre de sucursal | Ciudad | Dirección simulada |
|---|---|---|
| Sucursal Central Lima | Lima | Av. Javier Prado Este 4200, San Borja |
| Sucursal Tacna Centro | Tacna | Av. San Martín 625, Cercado de Tacna |
| Sucursal Arequipa | Arequipa | Av. Ejército 710, Yanahuara |
| Sucursal Trujillo | Trujillo | Jr. Pizarro 830, Centro Histórico |
| Sucursal Cusco | Cusco | Av. El Sol 540, Cusco |
| Sucursal Puno | Puno | Jr. Lima 320, Puno |
| Sucursal Moquegua | Moquegua | Calle Ancash 215, Moquegua |
| Sucursal Ica | Ica | Av. Municipalidad 102, Ica |

Estas sucursales permiten crear rutas realistas como:

- Tacna → Lima
- Lima → Trujillo
- Arequipa → Cusco
- Tacna → Moquegua
- Lima → Ica
- Puno → Arequipa

---

## 7. Clientes simulados

Los clientes deben tener nombres, correos y teléfonos coherentes. Se recomienda usar datos ficticios, pero con formato peruano.

Ejemplos:

| Nombre | Email | Teléfono |
|---|---|---|
| Juan García López | juan.garcia@demo.com | +51 987 654 321 |
| María Torres Salazar | maria.torres@demo.com | +51 956 112 340 |
| Carlos Mamani Quispe | carlos.mamani@demo.com | +51 945 220 118 |
| Lucía Vargas Rojas | lucia.vargas@demo.com | +51 998 430 221 |
| Diego Flores Chino | diego.flores@demo.com | +51 974 510 602 |
| Andrea Ramos Paredes | andrea.ramos@demo.com | +51 963 741 852 |

Recomendación importante: los correos deben ser únicos porque la entidad `Cliente` tiene `email` con restricción `unique = true`.

---

## 8. Tipos de paquete recomendados

El sistema ya guarda `tipoPaquete`, `peso`, `dimensiones` y `costoEnvio`. Por eso, los datos simulados deben variar según el tipo de envío.

| Tipo de paquete | Peso sugerido | Dimensiones sugeridas | Costo referencial |
|---|---:|---|---:|
| Sobre documentario | 0.2 kg a 0.8 kg | 30x20x2 cm | S/ 10 a S/ 18 |
| Caja pequeña | 1 kg a 3 kg | 25x20x15 cm | S/ 18 a S/ 35 |
| Caja mediana | 3 kg a 8 kg | 40x30x25 cm | S/ 35 a S/ 70 |
| Caja grande | 8 kg a 20 kg | 60x45x40 cm | S/ 70 a S/ 140 |
| Paquete frágil | 1 kg a 10 kg | Variable | S/ 40 a S/ 120 |
| Repuestos | 2 kg a 15 kg | Variable | S/ 35 a S/ 130 |

---

## 9. Formato recomendado para números de guía

Actualmente el proyecto usa una guía tipo `FLASH-12345`. Para datos más profesionales se recomienda usar este formato:

```text
FLASH-YYYYMMDD-0001
```

Ejemplos:

```text
FLASH-20260609-0001
FLASH-20260609-0002
FLASH-20260610-0003
FLASH-20260611-0004
```

Ventajas:

- Es fácil de leer.
- Evita duplicados.
- Muestra fecha de registro.
- Se ve más realista para un sistema courier.

---

## 10. Estados de envío que debe manejar la simulación

El proyecto ya tiene el enum `EstadoEnvioEnum` con estos valores:

```java
REGISTRADO,
EN_TRANSITO,
EN_OFICINA_DESTINO,
ENTREGADO
```

La carga de datos debe respetar ese orden lógico.

### Flujo completo

```text
REGISTRADO -> EN_TRANSITO -> EN_OFICINA_DESTINO -> ENTREGADO
```

### Flujo parcial para envíos todavía no entregados

```text
REGISTRADO -> EN_TRANSITO
```

O también:

```text
REGISTRADO -> EN_TRANSITO -> EN_OFICINA_DESTINO
```

Esto permite que la base de datos tenga envíos en diferentes situaciones:

| Situación | Estados incluidos |
|---|---|
| Envío recién creado | `REGISTRADO` |
| Envío en camino | `REGISTRADO`, `EN_TRANSITO` |
| Envío en destino | `REGISTRADO`, `EN_TRANSITO`, `EN_OFICINA_DESTINO` |
| Envío finalizado | `REGISTRADO`, `EN_TRANSITO`, `EN_OFICINA_DESTINO`, `ENTREGADO` |

---

## 11. Reglas para generar fechas realistas

Para que el historial no parezca inventado de forma desordenada, las fechas deben seguir reglas:

1. `REGISTRADO` debe tener la misma fecha que `fechaRegistro` del envío.
2. `EN_TRANSITO` debe ocurrir horas después o al día siguiente.
3. `EN_OFICINA_DESTINO` debe ocurrir entre 1 y 4 días después, según la distancia.
4. `ENTREGADO` debe ocurrir después de llegar a oficina destino.
5. Nunca debe existir un estado con fecha anterior al estado previo.

Ejemplo:

| Estado | Fecha | Descripción |
|---|---|---|
| REGISTRADO | 09/06/2026 08:00 | Paquete recibido y registrado en sucursal Tacna Centro. |
| EN_TRANSITO | 09/06/2026 17:30 | Paquete salió hacia Lima en unidad de transporte. |
| EN_OFICINA_DESTINO | 11/06/2026 10:15 | Paquete llegó a la Sucursal Central Lima. |
| ENTREGADO | 11/06/2026 16:40 | Paquete entregado correctamente al destinatario. |

---

## 12. Criterio para costos simulados

El proyecto tiene `costoEnvio`, pero la clase `CalculadoraTarifaUtil` aún no implementa una fórmula real. Para la base simulada se recomienda usar una fórmula sencilla:

```text
costo = tarifa_base + costo_por_peso + costo_por_ruta + recargo_tipo_paquete
```

Propuesta:

| Concepto | Regla |
|---|---|
| Tarifa base | S/ 10.00 |
| Peso | S/ 4.50 por kg |
| Ruta local | S/ 5.00 adicional |
| Ruta regional cercana | S/ 12.00 adicional |
| Ruta nacional | S/ 25.00 adicional |
| Paquete frágil | S/ 15.00 adicional |
| Caja grande | S/ 20.00 adicional |

Ejemplo:

```text
Envío Tacna -> Lima
Peso: 3.5 kg
Tipo: Caja mediana
Cálculo: 10 + (3.5 * 4.5) + 25 = 50.75
Costo recomendado: S/ 50.80
```

---

## 13. Plan de implementación por fases

### Fase 1: Preparar la base de datos MySQL

Crear la base de datos principal:

```sql
CREATE DATABASE IF NOT EXISTS flash_courier_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
```

Verificar que la conexión en `application.yml` apunte a esa base de datos:

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/flash_courier_db?createDatabaseIfNotExist=true&serverTimezone=UTC&useSSL=false&allowPublicKeyRetrieval=true
    username: root
    password: tu_password
```

Recomendación: no dejar credenciales personales quemadas en el proyecto final. Para una entrega académica puede usarse configuración local, pero para algo más ordenado conviene usar variables de entorno.

---

### Fase 2: Definir estrategia de creación de tablas

Para desarrollo rápido se puede usar:

```yaml
spring:
  jpa:
    hibernate:
      ddl-auto: update
```

Pero para una entrega más limpia se recomienda:

```yaml
spring:
  jpa:
    hibernate:
      ddl-auto: validate
```

Y manejar la estructura con scripts o migraciones.

Opciones recomendadas:

| Opción | Recomendación |
|---|---|
| `ddl-auto: update` | Útil mientras se desarrolla. |
| `schema.sql` + `data.sql` | Fácil para una entrega académica. |
| Flyway | Más profesional, ideal para versiones de base de datos. |
| Liquibase | Similar a Flyway, más detallado. |

Para este proyecto, la opción más práctica es mantener `DataInitializer` mejorado o crear un `SeedDataInitializer` específico para datos simulados.

---

### Fase 3: Cargar datos maestros

Primero se deben insertar datos que no dependen de otros registros:

1. Sucursales.
2. Vehículos.
3. Usuarios.
4. Clientes.

Orden recomendado:

```text
sucursales -> vehiculos -> usuarios -> clientes -> envios -> estados_envio
```

Esto evita errores de llaves foráneas.

---

### Fase 4: Cargar envíos

Cada envío debe tener:

- Número de guía único.
- Cliente asociado.
- Sucursal de origen.
- Sucursal de destino.
- Peso.
- Dimensiones.
- Tipo de paquete.
- Costo calculado.
- Fecha de registro.

Reglas importantes:

- La sucursal de origen no debe ser igual a la de destino en envíos interprovinciales.
- El costo debe ser coherente con peso y distancia.
- La fecha de registro debe ser anterior al último estado del historial.
- El email usado en la búsqueda debe coincidir con el cliente del envío.

---

### Fase 5: Cargar historial de estados

Por cada envío se deben generar entre 1 y 4 estados, dependiendo de su situación.

Distribución recomendada:

| Tipo de envío | Porcentaje aproximado | Estados |
|---|---:|---|
| Recién registrado | 10% | 1 estado |
| En tránsito | 25% | 2 estados |
| En oficina destino | 25% | 3 estados |
| Entregado | 40% | 4 estados |

Con 50 envíos, esto produciría aproximadamente 150 a 170 registros en `estados_envio`.

---

### Fase 6: Probar el rastreo público

Se deben preparar guías conocidas para probar la pantalla `/rastreo`.

| Caso | Guía | Email | Resultado esperado |
|---|---|---|---|
| Envío entregado | FLASH-20260609-0001 | juan.garcia@demo.com | Muestra 4 estados. |
| Envío en tránsito | FLASH-20260610-0008 | maria.torres@demo.com | Muestra 2 estados. |
| Envío en oficina destino | FLASH-20260611-0015 | carlos.mamani@demo.com | Muestra 3 estados. |
| Guía incorrecta | FLASH-00000 | juan.garcia@demo.com | Muestra mensaje de error. |
| Email incorrecto | FLASH-20260609-0001 | otro@demo.com | Muestra mensaje de error. |

---

## 14. Estructura recomendada para el nuevo inicializador

Se recomienda reemplazar o ampliar el archivo actual:

```text
src/main/java/com/flashcourier/util/DataInitializer.java
```

Por una versión más ordenada:

```text
src/main/java/com/flashcourier/util/SeedDataInitializer.java
```

Estructura sugerida:

```java
@Component
public class SeedDataInitializer implements CommandLineRunner {

    @Override
    public void run(String... args) {
        if (envioRepository.count() > 0) {
            return;
        }

        List<Sucursal> sucursales = crearSucursales();
        List<Cliente> clientes = crearClientes();
        List<Vehiculo> vehiculos = crearVehiculos();
        List<Usuario> usuarios = crearUsuarios();
        List<Envio> envios = crearEnvios(clientes, sucursales);
        crearHistorialEstados(envios, sucursales);
    }
}
```

Métodos recomendados:

| Método | Responsabilidad |
|---|---|
| `crearSucursales()` | Insertar ciudades y oficinas. |
| `crearClientes()` | Insertar clientes ficticios. |
| `crearVehiculos()` | Insertar flota simulada. |
| `crearUsuarios()` | Insertar usuarios internos. |
| `crearEnvios()` | Crear guías y asignar rutas. |
| `crearHistorialEstados()` | Crear timeline de cada envío. |
| `calcularCosto()` | Calcular costo según peso, tipo y ruta. |

---

## 15. Datos simulados base recomendados

### 15.1 Sucursales

```text
1. Sucursal Central Lima - Lima
2. Sucursal Tacna Centro - Tacna
3. Sucursal Arequipa - Arequipa
4. Sucursal Trujillo - Trujillo
5. Sucursal Cusco - Cusco
6. Sucursal Puno - Puno
7. Sucursal Moquegua - Moquegua
8. Sucursal Ica - Ica
```

### 15.2 Vehículos

```text
ABC-123 | Hyundai H100 | Camioneta
FCR-204 | Toyota Hiace | Van de reparto
TAC-512 | Nissan Urvan | Van urbana
LIM-870 | Isuzu NPR | Camión ligero
AQP-330 | Kia K2700 | Camión pequeño
CUS-712 | Renault Kangoo | Furgón
MOQ-118 | Chevrolet N300 | Reparto local
ICA-450 | Mercedes Sprinter | Van interprovincial
```

### 15.3 Usuarios

```text
admin.flash | admin@flashcourier.demo | ADMIN
operador.lima | operador.lima@flashcourier.demo | OPERADOR
operador.tacna | operador.tacna@flashcourier.demo | OPERADOR
operador.arequipa | operador.arequipa@flashcourier.demo | OPERADOR
cliente.demo | cliente.demo@flashcourier.demo | CLIENTE
soporte.flash | soporte@flashcourier.demo | OPERADOR
```

Nota: las contraseñas no deberían guardarse en texto plano. Para una siguiente mejora deben almacenarse con BCrypt.

### 15.4 Envíos de prueba principales

| Guía | Cliente | Origen | Destino | Estado final |
|---|---|---|---|---|
| FLASH-20260609-0001 | Juan García López | Tacna | Lima | ENTREGADO |
| FLASH-20260609-0002 | María Torres Salazar | Lima | Trujillo | EN_TRANSITO |
| FLASH-20260610-0003 | Carlos Mamani Quispe | Puno | Arequipa | EN_OFICINA_DESTINO |
| FLASH-20260610-0004 | Lucía Vargas Rojas | Arequipa | Cusco | ENTREGADO |
| FLASH-20260611-0005 | Diego Flores Chino | Tacna | Moquegua | REGISTRADO |
| FLASH-20260611-0006 | Andrea Ramos Paredes | Lima | Ica | ENTREGADO |

---

## 16. Reglas de negocio que debe respetar la base simulada

1. Un cliente puede tener muchos envíos.
2. Un envío pertenece a un solo cliente.
3. Un envío tiene una sucursal de origen y una sucursal de destino.
4. Un envío debe tener al menos un estado en su historial.
5. El estado `ENTREGADO` solo debe aparecer si antes existe `EN_OFICINA_DESTINO`.
6. El campo `numero_guia` debe ser único.
7. El campo `email` de cliente debe ser único.
8. Las fechas del historial deben estar ordenadas cronológicamente.
9. El costo debe aumentar si el peso o la distancia aumentan.
10. Los envíos en tránsito pueden tener `sucursal` nula en `EstadoEnvio`, porque el código actual ya contempla ese caso mostrando “En tránsito”.

---

## 17. Mejoras recomendadas al modelo

Estas mejoras no son obligatorias para que funcione el rastreo actual, pero harían el proyecto más completo.

### 17.1 Relacionar vehículos con envíos

Actualmente `Vehiculo` existe, pero no está conectado a los envíos. Se recomienda agregar en `Envio`:

```java
@ManyToOne(fetch = FetchType.LAZY)
@JoinColumn(name = "vehiculo_id")
private Vehiculo vehiculo;
```

Esto permitiría saber qué unidad transporta cada paquete.

### 17.2 Agregar destinatario

Actualmente el cliente parece ser quien consulta el envío, pero no existe información del destinatario. Se recomienda agregar:

```text
nombre_destinatario
telefono_destinatario
direccion_destino
```

Esto haría más realista el sistema courier.

### 17.3 Agregar estado de pago

Para un sistema más completo se puede agregar:

```text
estado_pago: PENDIENTE, PAGADO, CONTRA_ENTREGA
metodo_pago: EFECTIVO, YAPE, PLIN, TARJETA, TRANSFERENCIA
```

### 17.4 Mejorar cálculo de tarifa

La clase `CalculadoraTarifaUtil` debería dejar de devolver cero y aplicar una fórmula real:

```java
public BigDecimal calcularTarifa(BigDecimal peso, double distanciaKm) {
    BigDecimal tarifaBase = BigDecimal.valueOf(10.00);
    BigDecimal costoPeso = peso.multiply(BigDecimal.valueOf(4.50));
    BigDecimal costoDistancia = BigDecimal.valueOf(distanciaKm * 0.08);
    return tarifaBase.add(costoPeso).add(costoDistancia);
}
```

---

## 18. Validaciones recomendadas después de implementar

Después de cargar los datos simulados, ejecutar estas revisiones:

### Cantidad de registros

```sql
SELECT COUNT(*) FROM sucursales;
SELECT COUNT(*) FROM clientes;
SELECT COUNT(*) FROM envios;
SELECT COUNT(*) FROM estados_envio;
SELECT COUNT(*) FROM usuarios;
SELECT COUNT(*) FROM vehiculos;
```

### Guías duplicadas

```sql
SELECT numero_guia, COUNT(*)
FROM envios
GROUP BY numero_guia
HAVING COUNT(*) > 1;
```

### Clientes con email duplicado

```sql
SELECT email, COUNT(*)
FROM clientes
GROUP BY email
HAVING COUNT(*) > 1;
```

### Envíos sin historial

```sql
SELECT e.id, e.numero_guia
FROM envios e
LEFT JOIN estados_envio ee ON e.id = ee.envio_id
WHERE ee.id IS NULL;
```

### Historial ordenado por guía

```sql
SELECT e.numero_guia, ee.estado, ee.fecha, ee.descripcion
FROM envios e
INNER JOIN estados_envio ee ON e.id = ee.envio_id
ORDER BY e.numero_guia, ee.fecha;
```

---

## 19. Criterios de aceptación

La implementación se considera correcta cuando:

- La aplicación inicia sin errores.
- Hibernate crea o valida las tablas correctamente.
- La base de datos contiene datos en todas las tablas principales.
- El formulario `/rastreo` encuentra envíos con guías válidas.
- El sistema rechaza combinaciones incorrectas de guía y correo.
- Cada envío mostrado tiene datos generales completos.
- El historial aparece ordenado y con descripciones coherentes.
- Existen envíos en diferentes estados: registrados, en tránsito, en oficina destino y entregados.
- Los datos se ven realistas y relacionados con una empresa courier peruana.

---

## 20. Plan de trabajo resumido

| Paso | Actividad | Resultado esperado |
|---|---|---|
| 1 | Revisar entidades actuales | Confirmar tablas y relaciones existentes. |
| 2 | Ajustar conexión MySQL | Aplicación conectada a `flash_courier_db`. |
| 3 | Mejorar `DataInitializer` | Carga inicial más completa. |
| 4 | Crear datos maestros | Sucursales, clientes, usuarios y vehículos. |
| 5 | Generar envíos | 50 guías con rutas y costos coherentes. |
| 6 | Generar historial | Estados ordenados por fecha. |
| 7 | Probar `/rastreo` | Consultas correctas desde la interfaz. |
| 8 | Validar con SQL | Sin duplicados ni envíos huérfanos. |
| 9 | Documentar guías de prueba | Lista de casos para exposición. |
| 10 | Preparar entrega | Proyecto listo para demostración. |

---

## 21. Recomendación final

Para este proyecto, la mejor opción es **mantener el modelo actual y mejorar la carga de datos simulados**, porque el flujo principal de rastreo ya funciona y solo necesita una base de datos más completa.

La implementación ideal sería:

1. Conservar las entidades actuales.
2. Ampliar el `DataInitializer`.
3. Insertar datos realistas de sucursales, clientes, envíos e historial.
4. Agregar usuarios y vehículos para que la base se vea más completa.
5. Preparar una lista de guías de prueba para demostrar el funcionamiento del sistema.

Con esto, Flash Courier pasaría de tener una base mínima de prueba a una base simulada completa, coherente y lista para presentación.
