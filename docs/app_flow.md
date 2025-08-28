# 🚀 App Flow - Inicio de la aplicación

## 1. App se abre
🔹 Se ejecuta el archivo `lib/features/startup_page/startup_page.dart`

```dart
final seenOnboarding = prefs.getBool('seen_onboarding') ?? false;

🔁 Rama A: Si seenOnboarding == false
Se navega a /onboarding

Se muestra OnboardingPage (features/onboarding/onboarding_page.dart)

Imagen de bienvenida, texto y botón "Continuar"

Al presionar "Continuar":

Se guarda seen_onboarding = true

Se redirige a /login

🔁 Rama B: Si seenOnboarding == true
Se navega directamente a /login

Se muestra LoginPage (features/auth/presentation/pages/login_page.dart)


### 📊 ¿Puedo hacerlo en forma de diagrama?

Sí, y queda mucho más claro. Puedes:

- Dibujarlo en **diagrams.net** (gratis y exportable)
- O usar herramientas como **Lucidchart**, **Figma**, **Whimsical**, etc.
- También puedes hacerlo en texto con un árbol:

Inicio App
└── startup_page.dart
├── Si no vio onboarding → onboarding_page.dart
│ └── Presiona "Continuar" → login_page.dart
└── Si ya vio onboarding → login_page.dart

# 🚀 App Flow - Inicio de la aplicación

![Flujo de la app](app_flow.png)
