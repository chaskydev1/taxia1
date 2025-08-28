# Arquitectura: StartupPage

La clase `StartupPage` es la encargada de la lógica inicial para determinar
si el usuario debe ver la pantalla de Onboarding o pasar directamente al Login.

Se basa en un valor almacenado en `SharedPreferences` llamado `seen_onboarding` que indica
si el usuario ya vio el onboarding alguna vez.

Esta página se muestra inicialmente como ruta raíz (`/`) y tras decidir redirige usando Flutter Modular:

- Si `seen_onboarding == true` → redirige a `/login`
- Si `seen_onboarding == false` → redirige a `/onboarding`

Mientras se realiza esta comprobación, se muestra un `CircularProgressIndicator` para indicar carga.
