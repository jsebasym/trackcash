# CashTrack

Aplicación móvil de gestión de finanzas personales desarrollada en **Flutter** bajo una arquitectura **100% local (*offline-first*, sin servidor propio)**, con copia de seguridad opcional en **Google Drive**.

> [!NOTE]
> Este repositorio (`TrackCash`) se encuentra actualmente en fase de fundamento documental previo a la implementación de la app móvil en `app/`. La especificación completa de requisitos está disponible en [docs/SRS.md](docs/SRS.md).

---

## Descripción general

**CashTrack** permite llevar el control personal de ingresos, egresos, cuentas bancarias, efectivo, presupuestos, metas de ahorro y deudas directamente en el teléfono, sin depender de servidores externos ni conexión permanente a internet.

### Enfoque técnico y arquitectónico

* **Plataforma objetivo:** Flutter (Dart) para **Android 10 (API 29)+** e **iOS 15+**.
* **Persistencia local:** Base de datos relacional embebida **SQLite** con transacciones atómicas (ACID) y almacenamiento privado en el dispositivo para imágenes de recibos (hasta 2 MB).
* **Seguridad local:** Acceso protegido mediante **PIN numérico** (resguardado en Keystore / Keychain) y **biometría opcional** (huella dactilar / Face ID), con bloqueo temporal tras intentos fallidos.
* **Notificaciones locales:** Alertas de presupuestos y metas entregadas en el dispositivo mediante notificaciones nativas del sistema operativo y avisos visuales en la interfaz.
* **Respaldo opcional en la nube:** Vinculación voluntaria con la cuenta de Google del usuario (OAuth 2.0) para guardar y restaurar copias de seguridad (base de datos y recibos) en el espacio privado de la app en **Google Drive** (`appDataFolder`).
* **Moneda:** Operación exclusiva en **Pesos Colombianos (COP)** con formato de localización colombiana (`$`, separador de miles `.`).

---

## Módulos principales

1. **Seguridad y acceso local:** PIN, biometría opcional, bloqueo automático en segundo plano y bloqueo temporal por intentos fallidos.
2. **Cuentas y medios de pago:** Múltiples cuentas bancarias y cuenta de efectivo independiente (no eliminable), con cálculo de saldo global disponible.
3. **Transacciones:** Ingresos, egresos, transferencias entre cuentas, reembolsos vinculados a egresos (con restitución matemática del presupuesto), adjuntos de recibos y transacciones recurrentes procesadas al abrir la app.
4. **Categorías:** Categorías predeterminadas y de control del sistema (`Otros`, `Ajuste de Saldo`), diferenciadas por naturaleza (`Ingreso` / `Egreso`), más categorías personalizadas.
5. **Presupuestos mensuales:** Límites por categoría de egreso con alertas locales al 80% y 100% de consumo.
6. **Metas de ahorro:** Objetivos financieros vinculados a egresos de categoría `Ahorro`, con seguimiento de avance y notificaciones al 50%, 80% y 100%.
7. **Gestión de deudas:** Deudas propias y de terceros con registro de abonos asociados obligatoriamente a una cuenta real.
8. **Reportes y visualizaciones:** Dashboard con 4 indicadores clave, gráfica de torta por categoría, comparativa mensual (6 meses), resumen mensual e historial filtrable.
9. **Respaldo y restauración en Google Drive:** Copias de seguridad manuales o periódicas opcionales y restauración validada en el dispositivo.

---

## Estructura del repositorio

```text
TrackCash/
├── app/          # Espacio reservado para el proyecto Flutter (pendiente de inicialización)
├── docs/
│   ├── SRS.md    # Especificación de Requisitos de Software (IEEE Std 830-1998, v2.0)
│   └── MER.md    # Modelo Entidad-Relación (MER) v1.0
└── README.md     # Descripción general del proyecto
```

---

## Documentación

* [Especificación de Requisitos de Software (SRS v2.0)](docs/SRS.md) — Requisitos funcionales (`RF-01` a `RF-52`), requisitos no funcionales (`RNF-01` a `RNF-21`) y decisiones de migración a arquitectura *Local-First*.

* [Modelo Entidad-Relación (MER) v1.0](docs/MER.md) — Modelo relacional completo para SQLite, incluyendo tablas, columnas, claves primarias, foráneas y restricciones.

---

## Autor

* **Juan Sebastian Yepes Montes** — Diseño, desarrollo y documentación.
