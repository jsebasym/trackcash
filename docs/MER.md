# Modelo Entidad-Relación (MER) y Esquema SQLite - CashTrack

Este documento define el modelo de datos de **CashTrack** para su implementación local en **Flutter** mediante **SQLite + Drift**, diseñado para garantizar integridad referencial, atomicidad contable (ACID), velocidad de consulta y soporte para flujos financieros complejos (transferencias, metas de ahorro, abonos a deudas, recurrencias y reembolsos).

---

## 1. Convenciones Técnicas de SQLite y Drift

* **Integridad referencial:** La conexión de Drift debe ejecutar `PRAGMA foreign_keys = ON;` en `beforeOpen`.
* **Montos monetarios:** Todos los montos se almacenan como `INTEGER` en **Pesos Colombianos (COP)** enteros (ej. `50000` representa `$50.000`), evitando errores de coma flotante y alineándose con el formato sin decimales obligatorios (`RF-23`, `RNF-21`).
* **Fechas y horas:** Se almacenan como `INTEGER` (Unix epoch en milisegundos, `DateTimeColumn` en Drift) para acelerar filtros por rango e índices.
* **Booleanos:** `INTEGER` (`0` = falso, `1` = verdadero, `BoolColumn` en Drift).
* **Seguridad de acceso:** El PIN numérico y las preferencias biométricas se resguardan en el almacenamiento seguro del sistema operativo (`Keystore` / `Keychain`), fuera de la base de datos SQLite.
* **Campos calculados:** Valores derivados como `monto_gastado`, `porcentaje_usado` (presupuestos) y `porcentaje_completado` (metas) **no se persisten** en tablas para evitar desincronización; se calculan mediante consultas agregadas y `Stream` reactivos en Drift.

---

## 2. Diagrama Entidad-Relación

```mermaid
erDiagram
    CONFIGURACION_APP {
        int id PK
        text nombre_perfil
        text google_email
        int ultimo_respaldo_at
        int respaldo_automatico
        int recordatorio_recurrentes
        text ultimo_mes_presupuesto_heredado
    }

    CUENTAS {
        int id PK
        text nombre
        text entidad_bancaria
        text tipo_cuenta
        int saldo_actual
        int es_predeterminada
        text estado
    }

    CATEGORIAS {
        int id PK
        text nombre
        text naturaleza
        int es_predeterminada
        int es_sistema
        text estado
    }

    TIPOS_TRANSACCION {
        int id PK
        text codigo
        text nombre
        int afecta_reporte
    }

    TRANSACCIONES_RECURRENTES {
        int id PK
        int monto
        text frecuencia
        int fecha_proxima_ejecucion
        text estado
        int tipo_transaccion_id FK
        int categoria_id FK
        int cuenta_origen_id FK
        int cuenta_destino_id FK
        int meta_id FK
        int deuda_id FK
    }

    TRANSACCIONES {
        int id PK
        int monto
        int fecha
        text descripcion
        text ruta_recibo
        int tipo_transaccion_id FK
        int categoria_id FK
        int cuenta_origen_id FK
        int cuenta_destino_id FK
        int transaccion_recurrente_id FK
    }

    PRESUPUESTOS {
        int id PK
        int categoria_id FK
        int mes
        int anio
        int monto_limite
        int alerta_80_enviada
        int alerta_100_enviada
        int heredado_de_id FK
    }

    METAS_AHORRO {
        int id PK
        text nombre
        text descripcion
        int monto_objetivo
        int monto_actual
        int fecha_limite
        text estado
        int alerta_50_enviada
        int alerta_80_enviada
        int alerta_100_enviada
    }

    APORTES_META {
        int id PK
        int transaccion_id FK
        int meta_id FK
    }

    DEUDAS {
        int id PK
        text tipo_deuda
        text contacto
        int monto_inicial
        int monto_restante
        int fecha_adquisicion
        int fecha_vencimiento
        text estado
        int transaccion_origen_id FK
    }

    ABONOS_DEUDA {
        int id PK
        int transaccion_id FK
        int deuda_id FK
    }

    REEMBOLSOS {
        int id PK
        int transaccion_original_id FK
        int transaccion_devolucion_id FK
    }

    TIPOS_TRANSACCION ||--o{ TRANSACCIONES : clasifica
    CATEGORIAS ||--o{ TRANSACCIONES : categoriza
    CUENTAS ||--o{ TRANSACCIONES : origen
    CUENTAS ||--o{ TRANSACCIONES : destino
    TRANSACCIONES_RECURRENTES ||--o{ TRANSACCIONES : genera

    TIPOS_TRANSACCION ||--o{ TRANSACCIONES_RECURRENTES : clasifica
    CATEGORIAS ||--o{ TRANSACCIONES_RECURRENTES : categoriza
    CUENTAS ||--o{ TRANSACCIONES_RECURRENTES : origen
    CUENTAS ||--o{ TRANSACCIONES_RECURRENTES : destino

    CATEGORIAS ||--o{ PRESUPUESTOS : limita
    PRESUPUESTOS ||--o{ PRESUPUESTOS : hereda_de

    TRANSACCIONES ||--o| APORTES_META : vincula
    METAS_AHORRO ||--o{ APORTES_META : recibe

    TRANSACCIONES ||--o| DEUDAS : origina_opcional
    TRANSACCIONES ||--o| ABONOS_DEUDA : paga
    DEUDAS ||--o{ ABONOS_DEUDA : registra

    TRANSACCIONES ||--o{ REEMBOLSOS : egreso_original
    TRANSACCIONES ||--o| REEMBOLSOS : devolucion
```

---

## 3. Entidades de Configuración y Catálogos

### 3.1 `configuracion_app`
* **Descripción:** Registro único (`id = 1`) con preferencias operativas y metadatos de la aplicación.
* **Columnas:**
  * `id` (`INTEGER PK`, `CHECK (id = 1)`)
  * `nombre_perfil` (`TEXT`, nullable) — Nombre opcional para mostrar en el saludo del dashboard.
  * `google_email` (`TEXT`, nullable) — Correo informativo de la cuenta de Google vinculada para copias de seguridad.
  * `ultimo_respaldo_at` (`INTEGER`, nullable) — Fecha/hora del último respaldo exitoso en Google Drive.
  * `respaldo_automatico` (`INTEGER NOT NULL DEFAULT 0`) — Bandera de respaldo periódico opcional.
  * `recordatorio_recurrentes` (`INTEGER NOT NULL DEFAULT 1`) — Bandera de notificación local informativa al generar recurrencias.
  * `ultimo_mes_presupuesto_heredado` (`TEXT`, nullable) — Formato `YYYY-MM` para controlar la herencia automática al iniciar un nuevo mes sin duplicar registros.
  * `updated_at` (`INTEGER NOT NULL`)

### 3.2 `cuentas`
* **Descripción:** Repositorios reales de dinero del usuario (cuentas bancarias y efectivo).
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `nombre` (`TEXT NOT NULL`)
  * `entidad_bancaria` (`TEXT`, nullable) — Obligatoria cuando `tipo_cuenta = 'BANCO'`; `NULL` para `'EFECTIVO'`.
  * `tipo_cuenta` (`TEXT NOT NULL`, `CHECK (tipo_cuenta IN ('BANCO', 'EFECTIVO'))`)
  * `saldo_actual` (`INTEGER NOT NULL DEFAULT 0`) — Saldo real actual en COP.
  * `es_predeterminada` (`INTEGER NOT NULL DEFAULT 0`) — `1` para la cuenta de `Efectivo` inicial (no eliminable).
  * `estado` (`TEXT NOT NULL DEFAULT 'ACTIVA'`, `CHECK (estado IN ('ACTIVA', 'INACTIVA'))`)
  * `icono` (`TEXT`, nullable)
  * `color` (`TEXT`, nullable)
  * `created_at` (`INTEGER NOT NULL`)
  * `updated_at` (`INTEGER NOT NULL`)

### 3.3 `categorias`
* **Descripción:** Clasificación de transacciones por naturaleza (`INGRESO` o `EGRESO`), diferenciando categorías base del sistema y personalizadas.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `nombre` (`TEXT NOT NULL`)
  * `naturaleza` (`TEXT NOT NULL`, `CHECK (naturaleza IN ('INGRESO', 'EGRESO'))`)
  * `icono` (`TEXT`, nullable)
  * `color` (`TEXT`, nullable)
  * `es_predeterminada` (`INTEGER NOT NULL DEFAULT 0`) — `1` para categorías iniciales no eliminables.
  * `es_sistema` (`INTEGER NOT NULL DEFAULT 0`) — `1` para categorías reservadas de control (`Otros`, `Ajuste de Saldo`, `Ahorro`).
  * `estado` (`TEXT NOT NULL DEFAULT 'ACTIVA'`, `CHECK (estado IN ('ACTIVA', 'INACTIVA'))`)
  * `created_at` (`INTEGER NOT NULL`)
* **Restricciones:** `UNIQUE (nombre, naturaleza)`.

### 3.4 `tipos_transaccion`
* **Descripción:** Catálogo estático que define la semántica matemática de cada movimiento financiero en la capa de dominio.
* **Columnas:**
  * `id` (`INTEGER PK`)
  * `codigo` (`TEXT NOT NULL UNIQUE`)
  * `nombre` (`TEXT NOT NULL`)
  * `afecta_reporte` (`INTEGER NOT NULL`) — `1` si impacta los reportes mensuales de Ingresos vs. Egresos; `0` si es un movimiento neutro/patrimonial.

#### Matriz de comportamiento contable (`tipos_transaccion`)

| ID | `codigo` | `cuenta_origen_id` | `cuenta_destino_id` | Efecto en `cuentas.saldo_actual` | Efecto en `balance_disponible` | Efecto en `presupuestos` | Efecto en reportes (Ingresos vs. Egresos) |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | `INGRESO` | `NULL` | Obligatoria | `+ monto` en destino | `+ monto` | Ninguno | **+ Ingresos** |
| **2** | `EGRESO` | Obligatoria | `NULL` | `- monto` en origen | `- monto` | **+ Gastado** en categoría | **+ Egresos** |
| **3** | `TRANSFERENCIA` | Obligatoria | Obligatoria (`!= origen`) | `- monto` origen, `+ monto` destino | Neutro (`0`) | Ninguno | Excluido |
| **4** | `REEMBOLSO` | `NULL` | Obligatoria | `+ monto` en destino | `+ monto` | **- Gastado** en categoría original | **- Egresos** (no suma a Ingresos) |
| **5** | `APORTE_META` | Obligatoria (respaldo) | `NULL` | Sin cambio (`0`)* | `- monto` (comprometido en meta) | Ninguno | Excluido |
| **6** | `RETIRO_META` | `NULL` | Obligatoria (respaldo) | Sin cambio (`0`)* | `+ monto` (libera compromiso) | Ninguno | Excluido |
| **7** | `PRESTAMO_RECIBIDO` | `NULL` | Obligatoria | `+ monto` en destino | `+ monto` | Ninguno | Excluido |
| **8** | `PRESTAMO_OTORGADO` | Obligatoria | `NULL` | `- monto` en origen | `- monto` | Ninguno | Excluido |
| **9** | `PAGO_DEUDA` | Obligatoria | `NULL` | `- monto` en origen | `- monto` | Ninguno | Excluido |
| **10** | `COBRO_DEUDA` | `NULL` | Obligatoria | `+ monto` en destino | `+ monto` | Ninguno | Excluido |

> [!IMPORTANT]
> **Consistencia de Metas de Ahorro y Balance Disponible (`*`):**
> Para cumplir el SRS (`RF-10`, `RF-13`, `RF-37`) sin descontar el dinero dos veces:
> $$\text{Balance Global Disponible} = \sum \text{cuentas.saldo\_actual (activas)} - \sum \text{metas\_ahorro.monto\_actual (activas)}$$
> `APORTE_META` reserva dinero ya existente en la cuenta elegida incrementando `metas_ahorro.monto_actual` (lo que reduce inmediatamente el `balance_disponible`), manteniendo `cuentas.saldo_actual` fiel al saldo real del banco/efectivo. Si el usuario retira de la meta (`RETIRO_META`), archiva/completa o elimina la meta, ese monto vuelve a quedar disponible sin distorsionar los saldos bancarios ni los reportes mensuales.

---

## 4. Núcleo Transaccional

### 4.1 `transacciones`
* **Descripción:** Tabla central plana que registra todos los movimientos reales o compromisos de ahorro del usuario.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `monto` (`INTEGER NOT NULL`, `CHECK (monto > 0)`)
  * `fecha` (`INTEGER NOT NULL`) — Unix epoch en milisegundos.
  * `descripcion` (`TEXT`, nullable)
  * `ruta_recibo` (`TEXT`, nullable) — Ruta relativa dentro del almacenamiento privado de la app para la imagen adjunta (JPG/PNG/WEBP máx. 2 MB).
  * `tipo_transaccion_id` (`INTEGER NOT NULL`, `FK -> tipos_transaccion.id`)
  * `categoria_id` (`INTEGER NOT NULL`, `FK -> categorias.id`)
  * `cuenta_origen_id` (`INTEGER`, nullable, `FK -> cuentas.id`)
  * `cuenta_destino_id` (`INTEGER`, nullable, `FK -> cuentas.id`)
  * `transaccion_recurrente_id` (`INTEGER`, nullable, `FK -> transacciones_recurrentes.id ON DELETE SET NULL`)
  * `created_at` (`INTEGER NOT NULL`)
  * `updated_at` (`INTEGER NOT NULL`)
* **Reglas de consistencia:** Validación en capa de dominio (y `CHECK` donde aplique) asegurando que `cuenta_origen_id` y `cuenta_destino_id` cumplan la matriz de `tipos_transaccion`.

### 4.2 `transacciones_recurrentes`
* **Descripción:** Reglas de movimientos automáticos periódicos. Al abrir la app, el motor evalúa los registros activos con `fecha_proxima_ejecucion <= hoy` y genera en `transacciones` todas las ocurrencias pendientes hasta la fecha actual.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `monto` (`INTEGER NOT NULL`, `CHECK (monto > 0)`)
  * `descripcion` (`TEXT`, nullable)
  * `tipo_transaccion_id` (`INTEGER NOT NULL`, `FK -> tipos_transaccion.id`)
  * `categoria_id` (`INTEGER NOT NULL`, `FK -> categorias.id`)
  * `cuenta_origen_id` (`INTEGER`, nullable, `FK -> cuentas.id`)
  * `cuenta_destino_id` (`INTEGER`, nullable, `FK -> cuentas.id`)
  * `meta_id` (`INTEGER`, nullable, `FK -> metas_ahorro.id ON DELETE SET NULL`) — Opcional si la recurrencia es un aporte automático a una meta.
  * `deuda_id` (`INTEGER`, nullable, `FK -> deudas.id ON DELETE SET NULL`) — Opcional si la recurrencia es un abono automático a una deuda.
  * `frecuencia` (`TEXT NOT NULL`, `CHECK (frecuencia IN ('DIARIA', 'SEMANAL', 'MENSUAL', 'ANUAL'))`)
  * `fecha_inicio` (`INTEGER NOT NULL`)
  * `fecha_proxima_ejecucion` (`INTEGER NOT NULL`)
  * `fecha_fin` (`INTEGER`, nullable)
  * `estado` (`TEXT NOT NULL DEFAULT 'ACTIVA'`, `CHECK (estado IN ('ACTIVA', 'PAUSADA', 'FINALIZADA'))`)
  * `created_at` (`INTEGER NOT NULL`)
  * `updated_at` (`INTEGER NOT NULL`)

---

## 5. Módulos de Gestión y Tablas Puente

### 5.1 `presupuestos`
* **Descripción:** Define el límite mensual por categoría de egreso. Al iniciar un nuevo mes, la app puede copiar automáticamente los presupuestos activos del mes anterior si aún no existen para el mes en curso.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `categoria_id` (`INTEGER NOT NULL`, `FK -> categorias.id`)
  * `mes` (`INTEGER NOT NULL`, `CHECK (mes BETWEEN 1 AND 12)`)
  * `anio` (`INTEGER NOT NULL`, `CHECK (anio >= 2020)`)
  * `monto_limite` (`INTEGER NOT NULL`, `CHECK (monto_limite > 0)`)
  * `alerta_80_enviada` (`INTEGER NOT NULL DEFAULT 0`) — Evita repetir la notificación local del 80% en el mismo mes.
  * `alerta_100_enviada` (`INTEGER NOT NULL DEFAULT 0`) — Evita repetir la notificación local del 100% en el mismo mes.
  * `heredado_de_id` (`INTEGER`, nullable, `FK -> presupuestos.id ON DELETE SET NULL`) — Referencia opcional al presupuesto origen cuando se hereda del mes anterior.
  * `created_at` (`INTEGER NOT NULL`)
  * `updated_at` (`INTEGER NOT NULL`)
* **Restricciones:** `UNIQUE (categoria_id, mes, anio)`.

### 5.2 `metas_ahorro`
* **Descripción:** Objetivos financieros personales con seguimiento de progreso e hitos de notificación local (50%, 80%, 100%).
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `nombre` (`TEXT NOT NULL`)
  * `descripcion` (`TEXT`, nullable)
  * `monto_objetivo` (`INTEGER NOT NULL`, `CHECK (monto_objetivo > 0)`)
  * `monto_actual` (`INTEGER NOT NULL DEFAULT 0`, `CHECK (monto_actual >= 0)`)
  * `fecha_limite` (`INTEGER`, nullable)
  * `estado` (`TEXT NOT NULL DEFAULT 'ACTIVA'`, `CHECK (estado IN ('ACTIVA', 'COMPLETADA', 'ARCHIVADA'))`)
  * `icono` (`TEXT`, nullable)
  * `color` (`TEXT`, nullable)
  * `alerta_50_enviada` (`INTEGER NOT NULL DEFAULT 0`)
  * `alerta_80_enviada` (`INTEGER NOT NULL DEFAULT 0`)
  * `alerta_100_enviada` (`INTEGER NOT NULL DEFAULT 0`)
  * `created_at` (`INTEGER NOT NULL`)
  * `updated_at` (`INTEGER NOT NULL`)

### 5.3 `aportes_meta` (Tabla Puente)
* **Descripción:** Vincula una transacción (`APORTE_META` o `RETIRO_META`) con una meta específica, garantizando trazabilidad exacta para edición o eliminación de movimientos.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `transaccion_id` (`INTEGER NOT NULL UNIQUE`, `FK -> transacciones.id ON DELETE CASCADE`)
  * `meta_id` (`INTEGER NOT NULL`, `FK -> metas_ahorro.id ON DELETE CASCADE`)

### 5.4 `deudas`
* **Descripción:** Registra obligaciones por pagar (propias) o por cobrar (terceros). Al crearla, el usuario decide si genera movimiento inicial en una cuenta (`PRESTAMO_RECIBIDO` / `PRESTAMO_OTORGADO`) o si registra una deuda previa sin afectar saldos actuales.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `tipo_deuda` (`TEXT NOT NULL`, `CHECK (tipo_deuda IN ('POR_PAGAR', 'POR_COBRAR'))`)
  * `contacto` (`TEXT NOT NULL`)
  * `monto_inicial` (`INTEGER NOT NULL`, `CHECK (monto_inicial > 0)`) — Inmutable tras la creación.
  * `monto_restante` (`INTEGER NOT NULL`, `CHECK (monto_restante >= 0)`) — Se actualiza en cada abono dentro de la misma transacción Drift.
  * `fecha_adquisicion` (`INTEGER NOT NULL`)
  * `fecha_vencimiento` (`INTEGER`, nullable)
  * `descripcion` (`TEXT`, nullable)
  * `estado` (`TEXT NOT NULL DEFAULT 'ACTIVA'`, `CHECK (estado IN ('ACTIVA', 'SALDADA'))`)
  * `transaccion_origen_id` (`INTEGER`, nullable, `FK -> transacciones.id ON DELETE SET NULL`) — `NULL` si es deuda preexistente; apuntando a la transacción inicial si afectó una cuenta.
  * `created_at` (`INTEGER NOT NULL`)
  * `updated_at` (`INTEGER NOT NULL`)

### 5.5 `abonos_deuda` (Tabla Puente)
* **Descripción:** Conecta un movimiento real de cuenta (`PAGO_DEUDA` o `COBRO_DEUDA`) con la deuda correspondiente.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `transaccion_id` (`INTEGER NOT NULL UNIQUE`, `FK -> transacciones.id ON DELETE CASCADE`)
  * `deuda_id` (`INTEGER NOT NULL`, `FK -> deudas.id ON DELETE CASCADE`)

### 5.6 `reembolsos` (Tabla Puente)
* **Descripción:** Vincula un gasto original (`EGRESO`) con una o más transacciones de devolución (`REEMBOLSO`), permitiendo reembolsos totales o parciales sin superar el monto original.
* **Columnas:**
  * `id` (`INTEGER PK AUTOINCREMENT`)
  * `transaccion_original_id` (`INTEGER NOT NULL`, `FK -> transacciones.id ON DELETE CASCADE`)
  * `transaccion_devolucion_id` (`INTEGER NOT NULL UNIQUE`, `FK -> transacciones.id ON DELETE CASCADE`)
* **Regla de dominio:** La suma de los montos de todas las devoluciones vinculadas a `transaccion_original_id` nunca puede exceder el `monto` de la transacción original.

---

## 6. Índices de Optimización en SQLite

Para cumplir con los tiempos de respuesta locales (`RNF-01 < 100 ms` y `RNF-02 < 2 s`), se crean los siguientes índices en el esquema Drift:

```sql
CREATE INDEX idx_transacciones_fecha ON transacciones(fecha DESC);
CREATE INDEX idx_transacciones_categoria_fecha ON transacciones(categoria_id, fecha);
CREATE INDEX idx_transacciones_tipo_fecha ON transacciones(tipo_transaccion_id, fecha);
CREATE INDEX idx_transacciones_origen ON transacciones(cuenta_origen_id);
CREATE INDEX idx_transacciones_destino ON transacciones(cuenta_destino_id);
CREATE INDEX idx_recurrentes_proxima ON transacciones_recurrentes(estado, fecha_proxima_ejecucion);
CREATE INDEX idx_reembolsos_original ON reembolsos(transaccion_original_id);
CREATE INDEX idx_abonos_deuda ON abonos_deuda(deuda_id);
CREATE INDEX idx_aportes_meta ON aportes_meta(meta_id);
```

---

## 7. Datos Semilla (Seed Inicial en `onCreate`)

Al crear la base de datos por primera vez en el dispositivo, Drift ejecuta dentro de una transacción la carga inicial:

1. **`configuracion_app`:** Fila única `id = 1` con valores por defecto.
2. **`cuentas`:** Cuenta `"Efectivo"` (`tipo_cuenta = 'EFECTIVO'`, `es_predeterminada = 1`, `saldo_actual = 0`, `estado = 'ACTIVA'`).
3. **`tipos_transaccion`:** Los 10 tipos definidos en la Sección 3.4 (`ID 1` al `10`).
4. **`categorias`:**
   * **Egreso (`es_predeterminada = 1`):** `Alimentación`, `Transporte`, `Vivienda`, `Entretenimiento`, `Educación`, `Ropa`, `Servicios Públicos`.
   * **Egreso de sistema (`es_predeterminada = 1`, `es_sistema = 1`):** `Ahorro`, `Otros`, `Ajuste de Saldo`.
   * **Ingreso (`es_predeterminada = 1`):** `Salario`, `Ventas`, `Otros Ingresos`.
   * **Ingreso de sistema (`es_predeterminada = 1`, `es_sistema = 1`):** `Ajuste de Saldo`.

---

## 8. Estrategia de Copias de Seguridad (Google Drive)

Al estar toda la contabilidad encapsulada en un único archivo SQLite (más la subcarpeta de imágenes `recibos/`):
* **Antes de generar el respaldo:** Ejecutar `PRAGMA wal_checkpoint(TRUNCATE);` para asegurar un archivo `.sqlite` autocontenido e íntegro.
* **Empaquetado:** Comprimir en un archivo `.zip` la base de datos junto con las imágenes referenciadas en `transacciones.ruta_recibo` y subirlo a `appDataFolder` en Google Drive.
* **Restauración segura:** Descargar el paquete, verificar integridad con `PRAGMA integrity_check;`, guardar una copia temporal de respaldo de la base actual para poder revertir ante fallos, reemplazar los archivos y reabrir la conexión de Drift.
