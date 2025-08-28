# 📐 Naming conventions (Convenciones de nombres)
- Clases: `UpperCamelCase` → `LoginPage`, `UserModel`
- Variables: `lowerCamelCase` → `userName`, `isLoading`
- Constantes: `kPrefixUpperCamelCase` → `kMaxRetries`, `kPrimaryColor`
- Archivos: `snake_case.dart` → `login_page.dart`, `user_model.dart`

# 📁 Estructura de carpetas
- Todo módulo debe tener su propia carpeta dentro de `/features/` con las subcapetas:
  - `data/` (modelos, servicios)
  - `domain/` (entidades, casos de uso)
  - `presentation/` (páginas, widgets, controllers)

Ejemplo:

lib/features/auth/
├── data/
├── domain/
├── presentation/

---

### # 🎨 Estilos visuales

```markdown
- Los colores deben estar centralizados en `core/theme/app_colors.dart`
- Tipografías en `core/theme/app_text_styles.dart`
- Botones deben usar estilos definidos en `ButtonStyles`

Evitar hardcodear colores, tamaños o fuentes en widgets.

# 🧱 Widgets
- Evita código repetido → usa widgets reutilizables en `presentation/widgets/`
- Prefiere `const` cuando sea posible
- Divide widgets grandes en widgets más pequeños

Ejemplo:
✅ `const Text('Hola')`
❌ `Text('Hola')`

# 🔄 Navegación
- Se usa Flutter Modular para navegación
- Todas las rutas deben declararse en `AppModule`
- Evita usar Navigator.push directamente

# 🧪 Pruebas
- Los test deben estar en la carpeta `test/` replicando la estructura de `lib/`
- Cada clase importante debe tener su prueba unitaria
- Usa `mockito` o `mocktail` para pruebas de dependencias

# ❌ Cosas a evitar
- Evita lógica de negocio dentro de widgets
- Evita usar setState cuando se usa estado global (GetX, Riverpod, etc)
- Evita funciones anónimas largas en `onPressed`, mejor delegar a métodos privados

# 📄 Ejemplo de archivo style_guide.md
# 🧑‍💻 Style Guide - ChaskyTaxi

Esta guía establece convenciones de codificación y diseño para mantener consistencia y buenas prácticas.

## ✍️ Convenciones de nombres

- Clases: UpperCamelCase → `LoginPage`
- Variables: lowerCamelCase → `userName`
- Archivos: snake_case → `login_page.dart`

## 📁 Estructura de carpetas

Cada feature debe estar modularizado:
