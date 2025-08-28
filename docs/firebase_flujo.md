# 📊 Documentación del flujo de autenticación con Firebase (modularizado)

## 📍 **1. Inicio del proyecto (`main.dart`)**

* El punto de entrada de la app es `main.dart`.
* Allí se ejecuta esta línea clave:

```dart
await FirebaseInitializer.initialize();
```

* Esta línea **manda la señal para inicializar Firebase**, antes de que se construya la interfaz.
* Esa señal se redirige al archivo `firebase_initializer.dart`.

---

## ⚙️ **2. Inicialización de Firebase (`firebase_initializer.dart`)**

* Aquí se hace la conexión real con Firebase, usando el archivo generado `firebase_options.dart`.
* Detecta automáticamente si la plataforma es Android, iOS, Web, etc., y usa la configuración adecuada.
* Este archivo solo se encarga de **conectar tu app con el backend de Firebase** (no tiene lógica de login todavía).

---

## 🔑 **3. Inyección de dependencias (`app_module.dart`)**

* En `app_module.dart` se configura que cada vez que se solicite un `AuthService`, se entregue una instancia de `FirebaseAuthService`.
* Esto es lo que permite que el resto de la app no dependa directamente de Firebase, sino de una abstracción (`AuthService`).

---

## 👤 **4. Llamada desde la interfaz (botón de login)**

* En una pantalla, cuando el usuario toca el botón "Iniciar sesión con Google", se ejecuta:

```dart
await auth.signInWithGoogle();
```

* Esta línea **no llama directamente a Firebase**, sino que se comunica con la interfaz abstracta `AuthService`.

---

## 🧠 **5. Contrato de autenticación (`auth_service.dart`)**

* Este archivo define qué funciones debe tener cualquier servicio de autenticación: `signInWithGoogle`, `signOut` y el stream `onAuthStateChanged`.
* No contiene lógica concreta, solo la estructura.
* Así, tu app no sabe si se está usando Firebase, Supabase, o MySQL. Solo llama a `AuthService`.

---

## 🔥 **6. Lógica real de autenticación (`firebase_auth_service.dart`)**

* Aquí es donde realmente se conecta con Firebase.

* Cuando `auth.signInWithGoogle()` es llamado, este archivo:

  * Abre el selector de cuentas de Google.
  * Obtiene las credenciales del usuario.
  * Envía esas credenciales a Firebase.
  * Firebase autentica al usuario y mantiene su sesión activa.

* También maneja el cierre de sesión y detecta cambios en el estado de login (login/logout).

---

## 🎯 Resumen visual del flujo

```text
main.dart
   │
   └▶ firebase_initializer.dart
             │
             └▶ Conexión con Firebase (firebase_options.dart)

Usuario toca botón de login
   │
   └▶ auth.signInWithGoogle() (desde UI)
             │
             └▶ auth_service.dart (interfaz)
                       │
                       └▶ firebase_auth_service.dart (implementación real)
                                 │
                                 └▶ Firebase autentica con Google
```

---

## 🪩 Ventajas de este diseño

* **Modularidad:** puedes cambiar de backend fácilmente (por ejemplo, a Supabase o backend propio).
* **Reutilización:** la interfaz `AuthService` se puede implementar con diferentes tecnologías sin tocar la lógica UI.
* **Escalabilidad:** puedes agregar nuevos métodos de autenticación (email/password, Apple, Facebook) implementando otras clases.
