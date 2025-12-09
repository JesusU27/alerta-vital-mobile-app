# Alerta Vital — Documentación del Proyecto

Última actualización: 2025-12-09

Este documento resume la arquitectura, estructura de carpetas, funcionamiento y pasos para ejecutar y desarrollar la aplicación móvil "Alerta Vital".

**Proyecto**: `app_alerta_vital`

## Descripción general
- **Propósito**: Aplicación Flutter para alertas en tiempo real, localizada y con gestión de sesiones/usuarios (login/registro). Incluye manejo de lecturas de dispositivos, alertas, ubicaciones de pacientes y generación/uso de códigos de invitación.
- **Plataforma**: Flutter (Android, iOS y Web parcialmente). Usa Firebase y servicios REST/WebSocket.

## Requisitos / Pre-requisitos
- **Flutter SDK**: versión compatible con el proyecto (ver `pubspec.yaml`).
- **Android SDK / Android Studio**: para builds Android.
- **Xcode**: para builds iOS (macOS únicamente).
- **Python 3.x**: solo para scripts opcionales (carpeta `scripts/`).

## Comandos útiles (Windows PowerShell)
``powershell
# Obtener dependencias
flutter pub get

# Ejecutar en modo debug en dispositivo conectado
flutter run -d <device-id>

# Ejecutar en un emulador Android
flutter emulators --launch <emulator-id> ; flutter run

# Ejecutar tests
flutter test

# Build release Android (APK)
flutter build apk --release
``

## Estructura del proyecto (resumen)
La estructura principal (filtrada) para ayudar a navegar el código:

- `android/`, `ios/`, `web/` — platform folders
- `assets/` — imágenes y recursos estáticos
- `env/` — archivos de configuración/entorno
- `lib/` — código Dart principal
  - `main.dart` — entrypoint de la app
  - `app/` — configuración de la app (router, core, services)
    - `core/network/auth_interceptor.dart` — interceptor para autenticación en requests
    - `router/app_router.dart` — rutas de la aplicación
    - `services/` — proveedores y servicios (ver lista abajo)
  - `features/` — dominios y pantallas por funcionalidad
    - `alerts/` — lectura de alertas en tiempo real y presentación
    - `auth/` — login, registro, tokens y repositorios
    - `home/` — pantallas principales y datos en tiempo real
    - `invitecode/` — generación y uso de códigos de invitación
    - `locations/` — servicios y modelos para localización de pacientes
    - `readings/` — dispositivos de lectura y repositorios
- `scripts/` — utilidades externas (por ejemplo `edge_simulator.py`)

## Servicios y proveedores clave (`lib/app/services`)
- `dio_provider.dart`: configuración de `Dio` para llamadas HTTP.
- `auth_interceptor.dart`: añade tokens/headers y maneja renovaciones de sesión.
- `websockets_service.dart`: cliente para recibir datos en tiempo real.
- `session_provider.dart` / `session_service.dart`: gestión de sesión y tokens.
- `location_provider.dart` / `location_service.dart`: servicios para obtener/compartir ubicaciones.

## Features (resumen por carpeta `lib/features`)
- `alerts`:
  - API: `reading_alerts_api.dart`
  - Repositorio: `reading_alerts_repository.dart`
  - Presentación: `reading_alert_page.dart`, `reading_alerts_controller.dart`, `reading_alert_state.dart`
- `auth`:
  - API: `auth_api.dart`
  - Repositorio: `auth_repository.dart`
  - Modelos: `auth_tokens.dart`, `user.dart`
  - Presentación: login y registro en `presentation/` (controladores y vistas)
- `home`:
  - Modelos: `realtime_data.dart`
  - Vistas: `home_page.dart`, `caregiver_home_page.dart`, controladores y estado relacionados
- `invitecode`:
  - API/servicio para generar y consumir códigos de invitación
  - Páginas: `invite_page.dart`, `confirm_code_page.dart`
- `locations`:
  - Módulo para manejo de localizaciones de pacientes (`access_api_service.dart`, `access_provider.dart`)
- `readings`:
  - Api/Repositorios para dispositivos de lectura y su presentación

## Flujo de autenticación
- Al iniciar sesión, se usan `auth_api.dart` y `auth_repository.dart` para obtener tokens (`auth_tokens.dart`).
- `auth_interceptor.dart` añade los tokens a las llamadas HTTP y maneja refresco o re-direccionamiento en caso de expiración.

## Integraciones externas
- **Firebase**: hay un `google-services.json` en `android/app/`, por lo que el proyecto está integrado con Firebase (Analytics, Auth, Cloud Firestore u otros) según configuración.
- **WebSockets / Realtime**: `websockets_service.dart` maneja la comunicación en tiempo real para lecturas/alertas.

## Variables de entorno / Configuración
- Revisa la carpeta `env/` para archivos de configuración (no incluidos en este README por seguridad).
- Evita subir `google-services.json` o archivos sensibles a repositorios públicos si contienen credenciales.

## Scripts externos
- `scripts/edge_simulator.py`: script Python para simular dispositivos/edge — instalar dependencias desde `scripts/requirements.txt` antes de ejecutarlo.

## Tests
- Las pruebas de widget unitarias están en `test/`.
- Ejecutar: `flutter test`.

## Buenas prácticas y recomendaciones
- Mantener secretos fuera del repo; usar `env/` y variables de entorno en CI.
- Mantener `Dio` interceptors y manejo de errores centralizado en `core/network/`.
- Documentar nuevos endpoints y modelos en `lib/features/...` al agregarlos.

## Cómo contribuir
- Crear una rama con prefijo `feat/` o `fix/` según corresponda.
- Abrir Pull Request con descripción clara y pasos para probar el cambio.

## Contacto y mantenimiento
- Mantenedor(es): equipo TF-SolucionesIoT (repositorio `mobile_app`).

---

Si quieres, puedo:
- Generar un `README.md` condensado en la raíz con instrucciones de ejecución rápidas.
- Añadir documentación por cada archivo/servicio importante (`dio_provider`, `websockets_service`, `auth_interceptor`, controladores de UI).

Indica si prefieres que lo deje como `README.md` o `docs/PROJECT_DOCUMENTATION.md` y si quieres que incluya diagramas o ejemplos más detallados.
