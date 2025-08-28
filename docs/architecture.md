# Arquitectura general de la app

Esta aplicación Flutter está organizada siguiendo principios de modularidad y escalabilidad para facilitar su mantenimiento y crecimiento.

## Estructura principal

- `lib/core/`: Contiene servicios globales, utilidades, configuración y temas.
- `lib/features/`: Cada módulo o funcionalidad principal está aquí, con su propia estructura interna (data, domain, presentation).
- `lib/main.dart`: Punto de entrada que arranca el módulo principal con Flutter Modular.

## Patrones y tecnologías

- Se sigue una arquitectura limpia con separación en capas.
- Flutter Modular se utiliza para la gestión modular y rutas.
- El estado se maneja con [GetX / Riverpod / Bloc].
- SharedPreferences se usa para persistencia local simple.

## Flujo inicial

Al iniciar la app, se carga la ruta raíz (`/`) que apunta a la página `StartupPage`. Esta página consulta el estado almacenado para decidir si se muestra el onboarding (`/onboarding`) o la pantalla de login (`/login`).

---

*Esta documentación se actualizará conforme el proyecto crezca.*
