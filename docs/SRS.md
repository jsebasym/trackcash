# CashTrack - Especificación de Requisitos de Software (SRS) · IEEE Std 830-1998

| Campo | Detalle |
| :--- | :--- |
| **Proyecto** | CashTrack |
| **Documento** | Especificación de Requisitos de Software (SRS) |
| **Versión** | 2.0 — Arquitectura Local-First en Flutter (Sin Servidor) |
| **Autor** | Juan Sebastian Yepes Montes |
| **Fecha** | Diciembre 2026 |
| **Estándar** | IEEE Std 830-1998 |
| **Plataforma objetivo** | Flutter (Android 10+ / iOS 15+) |
| **Idioma de la app** | Español |
| **Estado** | Base aprobada para implementación |

---

## 1. Introducción
Este documento describe los requisitos de software de la aplicación **CashTrack**, siguiendo el estándar IEEE 830-1998. En esta versión (2.0), la arquitectura evoluciona de un modelo cliente-servidor web a una **aplicación móvil nativa en Flutter bajo un enfoque 100% local (*offline-first*, sin servidor propio)**, integrando respaldo opcional en la cuenta personal de Google Drive del usuario.

### 1.1 Propósito
* Definir de manera formal y precisa los requisitos funcionales y no funcionales de **CashTrack**, una aplicación móvil de gestión de finanzas personales ejecutada íntegramente en el dispositivo del usuario.
* Servir como contrato técnico y funcional para el desarrollador del proyecto —quien a su vez actúa como cliente— y como fundamento directo para el diseño de la arquitectura local en Flutter, la base de datos en dispositivo y las pruebas de validación.
* Ofrecer al usuario un control claro, ordenado, privado y sin dependencia de internet sobre sus ingresos y egresos mensuales, diferenciando el medio de pago (efectivo o cuenta bancaria), categorizando cada movimiento, gestionando deudas y proveyendo herramientas de ahorro por metas y presupuestos.

### 1.2 Alcance
CashTrack es una aplicación móvil de finanzas personales de uso individual, ejecutada localmente en smartphones **Android** e **iOS** sin servidor backend propio. El sistema permitirá:
* Proteger el acceso local a la aplicación mediante PIN numérico y autenticación biométrica opcional.
* Registrar ingresos y egresos categorizados por tipo y naturaleza.
* Diferenciar transacciones según el medio de pago: efectivo o cuenta bancaria.
* Gestionar múltiples cuentas bancarias y saldo en efectivo de forma independiente, incluyendo transferencias entre cuentas propias y reembolsos de gastos.
* Definir presupuestos mensuales por categoría y recibir alertas locales (en interfaz y en la bandeja de notificaciones del sistema) al alcanzar umbrales de consumo.
* Crear y hacer seguimiento a metas de ahorro personales con alertas locales de avance.
* Registrar deudas propias o de terceros con seguimiento de abonos vinculados a cuentas reales.
* Automatizar transacciones recurrentes mediante procesamiento local al abrir la aplicación.
* Visualizar reportes y gráficas del comportamiento financiero mensual en tiempo real.
* Respaldar y restaurar opcionalmente la base de datos local y los recibos adjuntos en la cuenta de **Google Drive** del usuario.

Quedan fuera del alcance de esta versión (V2.0):
* Backend propio, base de datos remota centralizada o API REST de contabilidad.
* Versión web de escritorio o aplicaciones de escritorio (Windows/macOS/Linux).
* Integración con APIs bancarias o sincronización automática de extractos.
* Soporte multiusuario, modo familiar/compartido o sincronización en tiempo real entre múltiples dispositivos.
* Exportación de datos a formatos contables externos (NIIF, etc.).
* Asesoría financiera automatizada basada en inteligencia artificial.

### 1.3 Personal involucrado

| Nombre | Rol | Responsabilidad |
| :--- | :--- | :--- |
| Juan Sebastian Yepes Montes | Desarrollador / Cliente | Diseño, desarrollo en Flutter, documentación y validación del sistema. |

### 1.4 Definiciones, acrónimos y abreviaturas

| Término | Definición |
| :--- | :--- |
| **SRS** | *Software Requirements Specification*. Documento formal que describe los requisitos de un sistema de software. |
| **IEEE 830** | Estándar del IEEE para la especificación de requisitos de software. |
| **Local-First / Offline-First** | Enfoque arquitectónico donde toda la lógica de negocio y almacenamiento residen localmente en el dispositivo, operando sin conexión a internet. |
| **Flutter** | Framework de desarrollo multiplataforma basado en Dart utilizado para construir la aplicación móvil nativa para Android e iOS. |
| **SQLite** | Motor de base de datos relacional embebido en el dispositivo que garantiza transacciones atómicas (ACID) sin necesidad de servidor. |
| **ACID** | Propiedades de atomicidad, consistencia, aislamiento y durabilidad en transacciones de base de datos locales. |
| **Ingreso** | Entrada de dinero al balance del usuario (salario, ventas, transferencias recibidas, etc.). |
| **Egreso** | Salida de dinero del balance del usuario (gastos, pagos, ahorros comprometidos, etc.). |
| **Categoría** | Clasificación temática asignada a una transacción, diferenciada por naturaleza (Ingreso o Egreso). |
| **Meta de ahorro** | Objetivo financiero con monto y fecha objetivo, financiado mediante aportes periódicos. |
| **Cuenta bancaria** | Cuenta real del usuario en una entidad bancaria, registrada en el sistema. |
| **Efectivo** | Dinero físico del usuario, registrado como medio de pago independiente no eliminable. |
| **PIN** | Código numérico personal almacenado localmente de forma segura para controlar el acceso a la aplicación. |
| **Biometría** | Autenticación nativa del sistema operativo mediante huella dactilar o reconocimiento facial (Face ID). |
| **Notificación local** | Alerta generada por la propia aplicación en la bandeja de notificaciones del sistema operativo sin requerir servidor ni internet. |
| **OAuth 2.0** | Protocolo estándar utilizado únicamente para autenticar al usuario con su cuenta de Google y autorizar el respaldo en Google Drive. |
| **AppDataFolder** | Espacio privado oculto dentro de Google Drive asignado a la aplicación para almacenar copias de seguridad sin interferir con los archivos visibles del usuario. |
| **COP** | Peso Colombiano. Única moneda soportada por el sistema. |
| **DIAN** | Dirección de Impuestos y Aduanas Nacionales de Colombia. Regula la facturación electrónica. |
| **RF** | Requisito Funcional. Define un comportamiento específico que el sistema debe realizar. |
| **RNF** | Requisito No Funcional. Define atributos de calidad del sistema (rendimiento, seguridad, fiabilidad, etc.). |

### 1.5 Referencias
* IEEE Std 830-1998 — *IEEE Recommended Practice for Software Requirements Specifications*.
* OWASP Mobile Application Security Verification Standard (MASVS) & OWASP Mobile Top 10 ([https://mas.owasp.org/](https://mas.owasp.org/)).
* Documentación oficial de Flutter & Dart ([https://docs.flutter.dev/](https://docs.flutter.dev/)).
* Google Drive API v3 — *Store application-specific data (`appDataFolder`)* ([https://developers.google.com/drive/api/guides/appdata](https://developers.google.com/drive/api/guides/appdata)).
* Conceptos de gestión financiera personal — metodologías de ahorro por metas y control presupuestal.

### 1.6 Resumen
Este documento se organiza en cuatro secciones principales:
* **Sección 1 — Introducción:** propósito, alcance local-first, personal involucrado, glosario y referencias.
* **Sección 2 — Descripción General:** perspectiva del producto sin servidor, funciones principales, características del usuario, restricciones y dependencias.
* **Sección 3 — Requisitos Específicos:** interfaces, requisitos funcionales por módulo (Módulos 1 al 9) y requisitos no funcionales adaptados a dispositivos móviles.
* **Sección 4 — Decisiones Arquitectónicas de Migración:** trazabilidad de los cambios realizados respecto a la arquitectura original con servidor (V1.0).

---

## 2. Descripción General
Esta sección presenta una visión de alto nivel del sistema CashTrack en su arquitectura local para Flutter, describiendo su contexto, funciones principales, perfil del usuario, restricciones y dependencias.

### 2.1 Perspectiva del producto
* CashTrack es una aplicación móvil independiente, construida en **Flutter**, diseñada para reemplazar la gestión manual de finanzas personales llevada mediante hojas de cálculo (Excel) o registros físicos (cuadernos, libretas), sin depender de servidores externos ni suscripciones en la nube.
* Toda la contabilidad, el cálculo de balances, el almacenamiento de recibos y las reglas de negocio se ejecutan directamente en el dispositivo del usuario.

El sistema reemplaza los métodos manuales ofreciendo:
* Registro digital privado y disponible en todo momento (100% *offline*).
* Cálculo automático y atómico de balances por cuenta y balance global disponible.
* Visualizaciones y reportes financieros inmediatos sin procesamiento manual.
* Alertas locales automáticas de presupuesto y avance en metas de ahorro.
* Respaldo opcional cifrado/privado en la cuenta personal de Google Drive para evitar pérdida de información ante cambio o extravío del dispositivo.

Desde el punto de vista de componentes, CashTrack se compone de:

| Componente | Descripción |
| :--- | :--- |
| **Aplicación móvil (Flutter)** | Interfaz gráfica, gestión de estado y motor completo de lógica contable ejecutándose localmente en Android e iOS. |
| **Base de datos local (SQLite)** | Almacenamiento relacional embebido en el dispositivo para cuentas, transacciones, categorías, presupuestos, metas, deudas y reglas de recurrencia. |
| **Almacenamiento local de archivos** | Directorio privado en el sandbox de la aplicación para guardar imágenes de recibos adjuntos. |
| **Almacenamiento seguro del SO** | Keystore (Android) / Keychain (iOS) para resguardar el hash del PIN local, preferencias de seguridad y tokens de sesión de Google Drive. |
| **Servicio de notificaciones locales** | Integración con el sistema de notificaciones nativas de Android e iOS para alertas de presupuesto, metas y recordatorios. |
| **Google Drive (Opcional)** | Servicio externo conectado bajo demanda mediante Google Sign-In para guardar y restaurar copias de seguridad del usuario. |

### 2.2 Funciones del producto
Funciones principales de CashTrack V2.0, agrupadas por módulo:

**Seguridad y acceso local**
* Configuración de PIN numérico local de acceso.
* Desbloqueo rápido mediante biometría nativa del dispositivo (huella dactilar / Face ID) opcional.
* Bloqueo automático configurable al enviar la aplicación a segundo plano.
* Bloqueo temporal tras intentos fallidos consecutivos de PIN.

**Gestión de cuentas y medios de pago**
* Registro de múltiples cuentas bancarias con nombre y entidad.
* Registro de saldo en efectivo como cuenta independiente no eliminable.
* Visualización de saldo individual por cuenta y saldo global disponible.

**Transacciones — Ingresos, Egresos, Transferencias y Reembolsos**
* Registro de ingresos y egresos con: monto en COP, categoría, medio de pago, fecha y nota opcional.
* Transferencias entre cuentas propias (origen y destino).
* Registro de reembolsos asociados a egresos previos con restitución matemática del presupuesto de la categoría.
* Edición y eliminación de transacciones con recálculo automático de saldos.
* Adjuntar foto o imagen del recibo desde cámara o galería (máximo 2 MB).
* Configuración de transacciones recurrentes (diarias, semanales, mensuales) con generación automática al abrir la app.

**Categorías**
* Categorías predeterminadas del sistema diferenciadas por naturaleza (Ingreso / Egreso) y categorías de control ("Otros", "Ajuste de Saldo").
* Creación, edición y eliminación de categorías personalizadas.

**Presupuestos**
* Definición de presupuesto mensual por categoría de egreso.
* Alerta mediante notificación local y aviso visual en la UI al alcanzar el 80% y el 100% del presupuesto.
* Visualización del porcentaje consumido por categoría en el mes actual.

**Metas de ahorro**
* Creación de metas con nombre, monto objetivo y fecha límite opcional.
* Asociación de aportes mediante egresos de categoría "Ahorro".
* Notificación local y aviso visual en la UI al alcanzar el 50%, 80% y 100% de una meta.

**Deudas**
* Registro de deudas propias y de terceros con seguimiento de abonos vinculados obligatoriamente a una cuenta real (banco o efectivo).
* Visualización del saldo pendiente por deuda y cierre automático al saldarla.

**Reportes y visualizaciones**
* Dashboard con balance disponible, gasto del mes vs. mes anterior, meta prioritaria y categoría con mayor consumo.
* Gráfica de torta de egresos por categoría y gráfica de barras comparativa de ingresos vs. egresos (últimos 6 meses).
* Historial filtrable por rango de fechas, categoría, tipo y medio de pago.

**Respaldo y restauración (Google Drive)**
* Vinculación opcional de cuenta de Google para copias de seguridad.
* Exportación/carga de respaldo completo (base de datos y recibos) y restauración en el dispositivo.

### 2.3 Características del usuario

| Característica | Descripción |
| :--- | :--- |
| **Perfil** | Usuario individual sin conocimientos técnicos avanzados, familiarizado con aplicaciones móviles Android o iOS. |
| **Conocimiento financiero** | Básico. Comprende ingresos, gastos y ahorro, sin terminología contable especializada. |
| **Frecuencia de uso** | Regular — preferiblemente diaria o semanal, en movilidad y frecuentemente sin conexión estable. |
| **Dispositivos** | Smartphone con Android 10+ o iOS 15+. |
| **Motivación** | Control del dinero con total privacidad local, identificación de patrones de gasto y cumplimiento de metas de ahorro. |

### 2.4 Restricciones

**Restricciones técnicas**
* Toda la funcionalidad contable debe operar **100% sin conexión a internet** (*offline-first*).
* El desarrollo debe realizarse en **Flutter (Dart)** para **Android 10 (API 29)+** e **iOS 15+**.
* La persistencia local debe garantizar integridad transaccional (ACID) mediante **SQLite**.
* Las credenciales locales (PIN) deben protegerse mediante hash seguro con sal y almacenamiento seguro del sistema operativo (Keystore/Keychain).
* La conexión a internet se restringe exclusivamente a la comunicación oficial con Google Sign-In / Google Drive API cuando el usuario utilice el módulo opcional de copias de seguridad.

**Restricciones de negocio**
* Uso personal individual en un dispositivo principal; no se contempla multiusuario ni edición concurrente entre dispositivos en V2.0.
* Registro de transacciones exclusivamente manual en V2.0 (salvo ocurrencias generadas por reglas de recurrencia configuradas por el usuario).
* No constituye software contable certificado ni reemplaza asesoría financiera profesional.

**Restricciones de seguridad**
* Todos los datos y recibos deben almacenarse dentro del directorio privado (sandbox) de la aplicación para impedir acceso no autorizado desde otras apps.
* Secretos o configuraciones sensibles de OAuth/Google Drive no deben comprometer credenciales privadas en el código fuente.
* Si el usuario no vincula Google Drive, ningún dato financiero abandona el dispositivo.

### 2.5 Suposiciones y dependencias

**Suposiciones**
* El usuario cuenta con un smartphone Android (10+) o iOS (15+) con espacio suficiente para la base de datos local y las imágenes de recibos.
* La fecha y hora del dispositivo son correctas (utilizadas para el registro de transacciones, presupuestos mensuales y evaluación de transacciones recurrentes).
* Los montos se registran exclusivamente en Pesos Colombianos (COP), sin conversión de divisas en V2.0.
* El usuario es responsable de la exactitud de los datos ingresados y de activar o ejecutar el respaldo en Google Drive si desea proteger su historial ante pérdida o cambio de teléfono.

**Dependencias actuales (V2.0)**
* Permisos nativos del sistema operativo (previa autorización del usuario): Cámara/Galería (adjuntar recibos), Notificaciones locales (alertas de presupuestos, metas y recordatorios) y Biometría local (desbloqueo opcional).
* Servicios de Google (**Google Sign-In** y **Google Drive API v3**), únicamente requeridos si el usuario decide habilitar las copias de seguridad opcionales en la nube.

**Dependencias futuras**
* Requerimiento Futuro: Lectura automática local de facturas electrónicas (PDF o XML) emitidas bajo el estándar DIAN en Colombia directamente desde el dispositivo.
* Requerimiento Futuro: Exportación local de reportes en formato PDF o CSV/Excel.
* Los requerimientos futuros no forman parte del alcance de V2.0.

---

## 3. Requisitos Específicos
Esta sección detalla de forma precisa y verificable todos los requisitos del sistema CashTrack, tanto funcionales como no funcionales, adaptados a su ejecución local en Flutter. Cada requisito está identificado con un código único para facilitar su trazabilidad durante el desarrollo y las pruebas.

### 3.1 Requisitos comunes de las interfaces

#### 3.1.1 Interfaces de usuario
La interfaz de usuario de CashTrack en Flutter debe cumplir los siguientes lineamientos:
* La UI debe adaptarse correctamente a teléfonos móviles desde **360 px** de ancho en orientación vertical (portrait), respetando áreas seguras (*SafeArea*, muescas y barras de navegación del sistema).
* El idioma de la interfaz es **español**. Todos los textos, etiquetas, formatos de fecha, mensajes de error y notificaciones deben estar en español.
* Los formularios deben incluir validación en tiempo real o al perder foco/enviar, indicando el error específico junto al campo afectado.
* Las acciones destructivas (eliminar transacción, eliminar cuenta, eliminar meta, restaurar copia de seguridad) deben solicitar confirmación explícita del usuario mediante un diálogo modal antes de ejecutarse.
* El dashboard principal debe ser la vista inicial tras superar el bloqueo de seguridad (o directamente al abrir si no está activo), mostrando los 4 indicadores clave: balance disponible, gasto del mes vs. mes anterior, meta prioritaria y categoría con mayor consumo de presupuesto.
* La aplicación debe respetar las preferencias de tema del sistema operativo del usuario (**modo claro / modo oscuro**) y permitir su selección manual opcional.
* Los mensajes de feedback al usuario (éxito, error, advertencia) deben mostrarse mediante notificaciones visuales no bloqueantes (*SnackBars* o *banners*).

#### 3.1.2 Interfaces de hardware
CashTrack operará exclusivamente en dispositivos móviles sin requerir hardware externo especializado:
* Smartphones con **Android 10 (API 29) o superior**, o **iOS 15 o superior**.
* Acceso a la **cámara** del dispositivo (y selector de galería) para capturar o seleccionar fotos de recibos adjuntos, previa solicitud explícita de permiso en tiempo de ejecución.
* Acceso al **sensor biométrico** del dispositivo (lector de huellas o Face ID) cuando el usuario active el desbloqueo biométrico opcional.

#### 3.1.3 Interfaces de software
El sistema interactúa localmente con los siguientes componentes y servicios:

| Componente / Servicio | Tipo de interfaz | Propósito |
| :--- | :--- | :--- |
| **Base de datos SQLite local** | Driver / ORM Flutter (ej. Drift o sqflite) | Almacenamiento relacional persistente y transacciones atómicas ACID de toda la contabilidad. |
| **Sistema de archivos local** | Almacenamiento privado de la app | Guardado y lectura de imágenes de recibos adjuntas a transacciones. |
| **Almacenamiento seguro del SO** | Keystore (Android) / Keychain (iOS) | Custodia segura del hash del PIN local, estado de bloqueo y credenciales OAuth de respaldo. |
| **Motor de notificaciones del SO** | Notificaciones locales nativas | Entrega de alertas de presupuestos (80%/100%), metas (50%/80%/100%) y recordatorios de recurrencia. |
| **Google Sign-In / Google Drive API v3 (Opcional)** | SDK / API REST sobre HTTPS | Autenticación con cuenta Google y subida/descarga de copias de seguridad en `appDataFolder`. |

#### 3.1.4 Interfaces de comunicación
Al operar sin servidor propio, la aplicación no requiere comunicación de red para su funcionamiento contable diario:
* **Operación local:** Comunicación directa en memoria hacia la base de datos SQLite y sistema de archivos local, sin protocolos de red.
* **Respaldo opcional en Google Drive:** Comunicación cifrada exclusivamente mediante **HTTPS (TLS 1.2 como mínimo)** usando el flujo estándar **OAuth 2.0** y formato JSON / multipart para la transferencia de la base de datos y recibos hacia la carpeta privada de la aplicación en Google Drive.

### 3.2 Requisitos funcionales
Los requisitos funcionales se presentan agrupados por módulo. Convención de prioridades:
* **Alta:** indispensable para V2.0.
* **Media:** importante, implementable en iteraciones tempranas de V2.0.
* **Baja:** deseable, puede diferirse sin afectar el núcleo del sistema.

---

**Módulo 1 — Seguridad y acceso local**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-01** | Configuración de PIN local | El sistema debe permitir al usuario configurar un PIN numérico de acceso (entre 4 y 6 dígitos) para proteger la aplicación, así como habilitar o deshabilitar el bloqueo al abrir la app. | Alta |
| **RF-02** | Desbloqueo mediante PIN | Cuando el bloqueo esté activo, el sistema debe solicitar el PIN configurado al iniciar la aplicación y validar su hash almacenado localmente antes de mostrar la información financiera. | Alta |
| **RF-03** | Desbloqueo biométrico opcional | El sistema debe permitir activar la autenticación biométrica nativa del dispositivo (huella dactilar o Face ID) como método rápido de desbloqueo, manteniendo el PIN como método de respaldo. | Alta |
| **RF-04** | Bloqueo temporal por intentos fallidos | Tras 5 intentos fallidos consecutivos de ingreso de PIN, el sistema debe bloquear temporalmente el acceso en el dispositivo durante 15 minutos, mostrando el tiempo restante de espera. | Alta |
| **RF-05** | Cambio de PIN y bloqueo automático | El usuario debe poder modificar su PIN actual (validando el PIN anterior o biometría) y configurar el bloqueo automático cuando la app pase a segundo plano. | Media |

---

**Módulo 2 — Gestión de cuentas y medios de pago**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-06** | Registro de cuenta bancaria | El usuario debe poder registrar una o más cuentas bancarias indicando nombre de la cuenta y entidad bancaria. El sistema debe asignar un saldo inicial de $0 a cada cuenta creada. | Alta |
| **RF-07** | Cuenta de efectivo | El sistema debe proveer una cuenta de efectivo predeterminada en la base de datos local, no eliminable, que funciona como medio de pago independiente a las cuentas bancarias. | Alta |
| **RF-08** | Edición de cuenta | El usuario debe poder editar el nombre y entidad de una cuenta bancaria registrada. | Media |
| **RF-09** | Eliminación de cuenta | El usuario debe poder eliminar una cuenta bancaria. El sistema debe advertir si la cuenta tiene transacciones asociadas y solicitar confirmación antes de proceder. | Media |
| **RF-10** | Visualización de saldos | El sistema debe mostrar el saldo actual de cada cuenta (bancaria y efectivo) y el saldo global disponible, descontando los montos comprometidos en metas de ahorro activas. | Alta |

---

**Módulo 3 — Registro de transacciones**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-11** | Registro de ingreso | El usuario debe poder registrar un ingreso indicando: monto, categoría, cuenta o efectivo, fecha y nota opcional. | Alta |
| **RF-12** | Registro de egreso | El usuario debe poder registrar un egreso indicando: monto, categoría, cuenta o efectivo, fecha y nota opcional. | Alta |
| **RF-13** | Asociación a meta de ahorro | Al registrar un egreso de categoría 'Ahorro', el usuario debe poder asociarlo a una meta de ahorro activa. El monto se descuenta del balance disponible y se acumula como progreso de la meta. | Alta |
| **RF-14** | Edición de transacción | El usuario debe poder editar cualquier campo de una transacción ya registrada. El sistema debe recalcular automáticamente los saldos afectados dentro de una transacción atómica local. | Alta |
| **RF-15** | Eliminación de transacción | El usuario debe poder eliminar una transacción (y su archivo de recibo local si existe). El sistema debe solicitar confirmación y recalcular los saldos afectados tras la eliminación. | Alta |
| **RF-16** | Adjuntar imagen de recibo local | El usuario debe poder capturar con cámara o seleccionar de galería una imagen (JPG, PNG o WEBP) de hasta 2 MB y adjuntarla a cualquier transacción, almacenándola en el directorio privado local de la app. | Media |
| **RF-17** | Transacciones recurrentes (procesamiento al abrir) | El usuario debe poder marcar una transacción como recurrente definiendo la frecuencia (diaria, semanal o mensual). Al abrir la aplicación, el sistema debe evaluar todas las recurrencias activas y generar automáticamente las ocurrencias pendientes hasta la fecha actual del dispositivo, con opción de notificación/recordatorio local informativo. | Media |
| **RF-18** | Historial de transacciones | El sistema debe mostrar el historial completo de transacciones almacenadas localmente, con filtros por: rango de fechas, categoría, tipo (ingreso/egreso) y medio de pago. | Alta |
| **RF-19** | Transferencia entre cuentas | El usuario debe poder registrar una transferencia entre dos cuentas propias (ej. de "Cuenta Ahorros" a "Efectivo"). El sistema debe descontar el monto de la cuenta origen y sumarlo a la cuenta destino de forma atómica. | Alta |
| **RF-20** | Reembolso de gastos | El usuario debe poder registrar un reembolso o devolución partiendo exclusivamente de un egreso previamente registrado. | Alta |
| **RF-21** | Impacto matemático del reembolso | Al procesar un reembolso, el sistema debe devolver el dinero a la cuenta destino y restar dicho monto del total gastado en la categoría original, restituyendo la capacidad del presupuesto mensual sin contar como un nuevo ingreso. | Alta |
| **RF-22** | Gestión de divisa única | El sistema debe registrar, calcular y mostrar todos los valores monetarios exclusivamente en Pesos Colombianos (COP). | Alta |
| **RF-23** | Formato de moneda | La interfaz de usuario debe formatear los montos monetarios utilizando el estándar de localización colombiana (símbolo "$", separador de miles con punto "." y sin decimales obligatorios). | Alta |

---

**Módulo 4 — Categorías**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-24** | Categorías predeterminadas y de sistema | Al inicializar la base de datos local por primera vez, el sistema debe crear categorías base no eliminables como: De consumo general (Alimentación, Transporte, Vivienda, Entretenimiento, Educación, Ropa, Servicios Públicos y Ahorro), categorías base de ingreso (ej. Salario, Ventas, Otros Ingresos) y de control del sistema ("Otros" para reasignar gastos de categorías eliminadas y "Ajuste de Saldo" para cuadrar descuadres físicos de efectivo). | Alta |
| **RF-25** | Naturaleza de la categoría | Toda categoría (predeterminada o personalizada) debe estar clasificada por su naturaleza: "Ingreso" o "Egreso". El sistema debe filtrar las opciones disponibles en la interfaz según el tipo de transacción que el usuario esté registrando. | Alta |
| **RF-26** | Categorías personalizadas | El usuario debe poder crear categorías personalizadas con nombre, naturaleza (Ingreso o Egreso) e ícono/color opcional. | Media |
| **RF-27** | Edición y eliminación de categorías | El usuario debe poder editar o eliminar sus categorías personalizadas. Si una categoría tiene transacciones asociadas, el sistema debe advertirlo antes de eliminar y reasignar dichas transacciones a 'Otros' manteniendo la integridad histórica. | Baja |

---

**Módulo 5 — Presupuestos mensuales**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-28** | Definición de presupuesto | El usuario debe poder definir un monto máximo de gasto mensual por cada categoría de egreso. | Alta |
| **RF-29** | Seguimiento de presupuesto | El sistema debe calcular y mostrar en tiempo real el porcentaje del presupuesto consumido por cada categoría en el mes en curso. | Alta |
| **RF-30** | Alerta de presupuesto al 80% | Cuando el gasto acumulado en una categoría alcance el 80% de su presupuesto mensual, el sistema debe disparar una notificación local en el dispositivo y mostrar una alerta visual en la interfaz (evitando duplicar la notificación para el mismo mes y umbral). | Alta |
| **RF-31** | Alerta de presupuesto al 100% | Cuando el gasto acumulado en una categoría alcance o supere el 100% de su presupuesto mensual, el sistema debe disparar una segunda notificación local en el dispositivo y destacar visualmente la categoría excedida en la UI. | Alta |

---

**Módulo 6 — Metas de ahorro**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-32** | Creación de meta | El usuario debe poder crear una meta de ahorro indicando: nombre, descripción opcional, monto objetivo y fecha límite opcional. | Alta |
| **RF-33** | Aporte a meta | El usuario realiza aportes a una meta registrando un egreso de tipo 'Ahorro' vinculado a ella. El sistema debe actualizar automáticamente el progreso de la meta. | Alta |
| **RF-34** | Visualización de progreso | El sistema debe mostrar para cada meta: monto aportado, monto restante, porcentaje de avance y fecha límite si fue definida. | Alta |
| **RF-35** | Notificaciones locales de meta | El sistema debe emitir una notificación local en el dispositivo y un aviso visual en la UI cuando una meta alcance por primera vez el 50%, el 80% y el 100% de su objetivo. | Media |
| **RF-36** | Cierre de meta | Al alcanzar el 100% del objetivo, el sistema debe marcar la meta como completada y notificar localmente al usuario. Las metas completadas se archivan y no afectan el cálculo del balance disponible actual. | Media |
| **RF-37** | Edición y eliminación de meta | El usuario debe poder editar nombre, descripción, monto objetivo y fecha límite de una meta. También puede eliminarla; el sistema debe reasignar los aportes comprometidos al balance general disponible tras confirmación. | Media |

---

**Módulo 7 — Gestión de deudas**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-38** | Registro de deuda | El usuario debe poder registrar una deuda indicando: tipo (propia o de tercero), nombre del acreedor/deudor, monto total, fecha de inicio y descripción opcional. | Media |
| **RF-39** | Registro de abono | El usuario debe poder registrar abonos parciales o totales a una deuda. El sistema debe actualizar automáticamente el saldo pendiente. | Media |
| **RF-40** | Origen y destino de abonos | Al registrar un abono a una deuda (pago realizado por el usuario o pago recibido de un tercero), el sistema debe exigir la selección de una Cuenta (Banco o Efectivo). Este abono debe generar automáticamente una transacción subyacente en la base de datos local que afecte el saldo real de dicha cuenta. | Media |
| **RF-41** | Visualización de deudas | El sistema debe mostrar el listado de deudas activas con: nombre, monto original, total abonado, saldo pendiente y fecha de inicio. | Media |
| **RF-42** | Cierre de deuda | Cuando el saldo pendiente de una deuda llegue a cero, el sistema debe marcarla automáticamente como saldada. | Baja |

---

**Módulo 8 — Reportes y visualizaciones**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-43** | Dashboard principal | El sistema debe mostrar en la pantalla principal: (1) balance global disponible, (2) total gastado en el mes vs. mes anterior, (3) meta de ahorro con mayor porcentaje de avance, (4) categoría con mayor consumo de presupuesto. | Alta |
| **RF-44** | Gráfica de egresos por categoría | El sistema debe mostrar una gráfica de torta con la distribución porcentual de egresos por categoría del mes seleccionado. | Alta |
| **RF-45** | Gráfica comparativa mensual | El sistema debe mostrar una gráfica de barras con ingresos vs. egresos de los últimos 6 meses. | Alta |
| **RF-46** | Filtro de historial | El historial de transacciones debe ser filtrable por: rango de fechas, categoría, tipo (ingreso/egreso) y medio de pago (efectivo/cuenta específica). | Alta |
| **RF-47** | Resumen mensual | El sistema debe proveer un resumen mensual con: total de ingresos, total de egresos, balance neto del mes y desglose por categoría. | Media |

---

**Módulo 9 — Respaldo y restauración en Google Drive (Opcional)**

| ID | Nombre | Descripción | Prioridad |
| :--- | :--- | :--- | :--- |
| **RF-48** | Vinculación opcional con Google Drive | El sistema debe permitir al usuario vincular o desvincular su cuenta personal de Google mediante Google Sign-In (OAuth 2.0) para habilitar copias de seguridad. El rechazo o ausencia de vinculación no debe limitar ninguna función contable local. | Alta |
| **RF-49** | Copia de seguridad manual | Con una cuenta Google vinculada e internet disponible, el usuario debe poder generar un respaldo manual que empaquete la base de datos SQLite local y las imágenes de recibos adjuntas, subiéndolo a la carpeta privada de la app (`appDataFolder`) en Google Drive. | Alta |
| **RF-50** | Restauración desde Google Drive | El sistema debe permitir consultar si existe una copia de seguridad en la cuenta Google vinculada (mostrando fecha y tamaño) y restaurarla en el dispositivo. Antes de sobrescribir los datos locales actuales, el sistema debe solicitar confirmación explícita y validar la integridad del archivo descargado. | Alta |
| **RF-51** | Respaldo automático periódico (opcional) | El usuario debe poder activar o desactivar respaldos automáticos periódicos hacia Google Drive (ej. diarios o semanales al abrir la app con conexión disponible, preferiblemente por Wi-Fi). | Media |
| **RF-52** | Estado e historial de respaldo | La pantalla de ajustes/respaldo debe mostrar la cuenta Google conectada, la fecha y hora del último respaldo exitoso y notificaciones claras en caso de error de conexión o falta de espacio. | Media |

---

### 3.3 Requisitos no funcionales
Los requisitos no funcionales definen los atributos de calidad que la aplicación móvil en Flutter debe satisfacer.

#### 3.3.1 Requisitos de rendimiento

| ID | Atributo | Criterio de aceptación |
| :--- | :--- | :--- |
| **RNF-01** | Tiempo de respuesta local | El 95% de las operaciones contables locales (registro, edición, filtrado y cálculo de balances en SQLite) deben completarse en menos de **100 ms**. La generación de gráficas y reportes complejos no debe superar **1 segundo**. |
| **RNF-02** | Arranque y carga del dashboard | La aplicación debe iniciar y mostrar el dashboard completamente funcional (incluyendo el procesamiento de recurrencias pendientes) en menos de **2 segundos** en dispositivos de gama media, sin depender de conectividad. |
| **RNF-03** | Tamaño de adjuntos | El sistema debe validar y rechazar (o comprimir previa aceptación) imágenes de recibos que superen **2 MB**, mostrando un mensaje descriptivo al usuario para proteger el almacenamiento local y el tamaño del respaldo. |

#### 3.3.2 Seguridad

| ID | Atributo | Criterio de aceptación |
| :--- | :--- | :--- |
| **RNF-04** | Protección del PIN y credenciales locales | El PIN de acceso debe almacenarse usando un algoritmo de hash seguro con sal o resguardado en el almacenamiento cifrado del sistema operativo (Android Keystore / iOS Keychain). Nunca debe almacenarse en texto plano en `SharedPreferences` ni en tablas abiertas de SQLite. |
| **RNF-05** | Autenticación biométrica nativa | El desbloqueo biométrico debe delegarse exclusivamente a las APIs nativas seguras del sistema operativo (`BiometricPrompt` en Android / `LocalAuthentication` en iOS), sin almacenar datos biométricos dentro de la app. |
| **RNF-06** | Aislamiento en sandbox local | La base de datos SQLite y las imágenes de recibos deben residir en el directorio privado de la aplicación, inaccesible para otras aplicaciones del dispositivo sin permisos de superusuario. |
| **RNF-07** | Transporte seguro en respaldos | Toda comunicación con Google Sign-In y Google Drive API debe realizarse exclusivamente sobre **HTTPS (TLS 1.2 como mínimo)** utilizando los SDK oficiales. |
| **RNF-08** | Gestión de configuración y secretos | Ninguna credencial privada, token OAuth de prueba o clave sensible debe incluirse en el repositorio de código fuente. |

#### 3.3.3 Fiabilidad

| ID | Atributo | Criterio de aceptación |
| :--- | :--- | :--- |
| **RNF-09** | Consistencia atómica (ACID) | Toda operación que modifique saldos o múltiples entidades (transacciones, transferencias, reembolsos, abonos a deudas, aportes a metas, eliminación de categorías y generación de recurrencias) debe ejecutarse dentro de una **transacción atómica de SQLite**, garantizando reversión completa ante fallos parciales. |
| **RNF-10** | Manejo elegante de errores | Ante fallos locales (espacio insuficiente, error de lectura de imagen, archivo corrupto) o fallos de red durante un respaldo en Drive, la aplicación debe capturar la excepción, mantener la integridad de la base de datos y mostrar un mensaje legible en español sin cierres inesperados (*crashes*). |
| **RNF-11** | Validación de entradas en dominio | Toda entrada del usuario debe validarse tanto en los formularios de UI como en la capa de lógica de negocio/dominio antes de escribir en SQLite (ej. impedir montos negativos o cero, cuentas inexistentes o abonos mayores al saldo pendiente de la deuda). |
| **RNF-12** | Recuperabilidad de datos | El sistema debe garantizar la integridad de los backups empaquetados para Google Drive y verificar su validez antes de reemplazar la base de datos local durante una restauración (creando un punto de respaldo temporal previo para revertir si la restauración falla). |

#### 3.3.4 Disponibilidad

| ID | Atributo | Criterio de aceptación |
| :--- | :--- | :--- |
| **RNF-13** | Operación 100% Offline-First | El núcleo financiero de la aplicación debe estar disponible el **100% del tiempo** en el dispositivo del usuario sin requerir internet, servidores activos ni ventanas de mantenimiento externas. |
| **RNF-14** | Degradación elegante | Si el usuario no tiene conexión a internet, deniega permisos de cámara/galería o desactiva las notificaciones del sistema, el registro de transacciones, consultas y reportes deben seguir funcionando normalmente, mostrando alertas visuales dentro de la propia app como respaldo. |

#### 3.3.5 Mantenibilidad

| ID | Atributo | Criterio de aceptación |
| :--- | :--- | :--- |
| **RNF-15** | Documentación del código | El código fuente en Dart/Flutter debe incluir comentarios explicativos en funciones de lógica contable compleja (reembolsos, recurrencias, cálculo de balance disponible, migraciones de esquema). El repositorio debe mantener un `README.md` actualizado con instrucciones de compilación y ejecución. |
| **RNF-16** | Estructura modular | El proyecto Flutter debe organizarse con una arquitectura limpia y modular separada por dominios/funcionalidades (seguridad, cuentas, transacciones, categorías, presupuestos, metas, deudas, reportes, respaldo) y con clara separación entre capa de presentación (UI), lógica de negocio y acceso a datos (SQLite). |
| **RNF-17** | Control de versiones y migraciones | El proyecto debe gestionarse con Git usando mensajes convencionales (*Conventional Commits*). Los cambios futuros en el esquema de SQLite deben gestionarse mediante migraciones versionadas que preserven los datos existentes del usuario. |
| **RNF-18** | Calidad y formato de código | El código debe superar sin errores las reglas de análisis estático de Dart/Flutter (`flutter analyze`) y mantener formato estándar (`dart format`). |
| **RNF-19** | Parámetros centralizados | Constantes del sistema (límites de adjuntos, umbrales de alerta 80%/100% y 50%/80%/100%, tiempos de bloqueo, configuración de respaldo) deben estar centralizadas y nunca dispersas como valores literales arbitrarios. |

#### 3.3.6 Portabilidad

| ID | Atributo | Criterio de aceptación |
| :--- | :--- | :--- |
| **RNF-20** | Compatibilidad móvil nativa | La aplicación en Flutter debe compilar y ejecutarse correctamente en **Android 10 (API 29) o superior** e **iOS 15 o superior**. |
| **RNF-21** | Representación numérica y formato COP | La base de datos SQLite y la capa de dominio en Dart deben almacenar y operar los valores monetarios de forma numérica limpia y precisa (enteros o decimales exactos sin errores de coma flotante en cálculos financieros), delegando el formateo visual en Pesos Colombianos (`$`, punto `.` como separador de miles) exclusivamente a la capa de presentación en Flutter. |

---

## 4. Decisiones Arquitectónicas de Migración (V1.0 Servidor → V2.0 Flutter Local-First)

La siguiente tabla resume las decisiones tomadas durante el proceso de actualización del SRS para trasladar todo el sistema contable desde una arquitectura con backend a una aplicación móvil local en Flutter:

| Área afectada | Diseño original (V1.0 con servidor) | Decisión aprobada (V2.0 Flutter Local-First) | Requisitos impactados |
| :--- | :--- | :--- | :--- |
| **Plataformas objetivo** | Web responsiva (Chromium, Gecko, WebKit) + app móvil complementaria. | App móvil nativa en **Flutter** exclusiva para **Android 10+** e **iOS 15+**. | Alcance, 3.1.1, 3.1.2, RNF-20 |
| **Arquitectura y persistencia** | Backend (Django / API REST) + Base de datos remota + S3 para recibos. | **100% local sin servidor**: Lógica contable en Dart/Flutter, base de datos **SQLite** con transacciones ACID y recibos en almacenamiento privado del dispositivo. | 2.1, 2.4, 3.1.3, RNF-01, RNF-09 |
| **Autenticación y seguridad** | Registro con email, verificación por correo, JWT, refresh token, TOTP 2FA, rate limit por IP y filtro `user_id`. | **PIN local + Biometría opcional** (huella / Face ID) almacenados en Keystore/Keychain, con bloqueo temporal tras 5 intentos fallidos. Sin correo ni registro. | Módulo 1 (RF-01 a RF-05), RNF-04 a RNF-06 |
| **Notificaciones y alertas** | Servicio externo de correo electrónico (SendGrid / Resend / Mailgun). | **Notificaciones push locales** del sistema operativo (Android/iOS) + **alertas visuales dentro de la app**. | 2.1, RF-30, RF-31, RF-35, RF-36 |
| **Respaldos y portabilidad** | Backups diarios automáticos en servidor remoto. | **Copia de seguridad opcional en Google Drive** (`appDataFolder` mediante Google Sign-In) con respaldo manual, periódico opcional y restauración validada en dispositivo. | 2.5, Módulo 9 (RF-48 a RF-52), RNF-12 |
| **Transacciones recurrentes** | Tareas programadas ejecutadas en servidor 24/7. | **Evaluación automática al abrir la app**, poniéndose al día con todas las fechas pendientes hasta el día actual + recordatorio local opcional. | RF-17 |

---

**Fin del documento — Versión 2.0 (Flutter Local-First).**
