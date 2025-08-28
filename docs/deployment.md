# Deployment - ChaskyTaxi

Este documento describe cómo construir y desplegar la app móvil para producción.

## Requisitos previos

- Flutter SDK instalado (versión >= 3.0.0)
- Android Studio configurado con SDK y emuladores
- Cuenta activa en Google Play Console
- Cuenta activa en Apple Developer Program (para iOS)

## Construcción de la app

### Android

1. Corre el siguiente comando para generar el APK de release:
O para Android App Bundle (recomendado):

2. El archivo generado estará en `build/app/outputs/flutter-apk/app-release.apk`

### iOS

1. Asegúrate de tener Xcode instalado y configurado.
2. Corre:

3. Abre el proyecto en Xcode y configura los perfiles de aprovisionamiento.
4. Sube la app a App Store Connect desde Xcode.

## Publicación en Google Play

1. Accede a Google Play Console.
2. Crea una nueva app y completa la información solicitada.
3. Sube el APK/AAB generado.
4. Añade capturas de pantalla, descripción y políticas.
5. Envía para revisión.

## Publicación en App Store

1. Desde Xcode, sube la build a App Store Connect.
2. Completa la metadata y revisa los requisitos.
3. Envía la app para revisión.

## Problemas comunes

- Error de firma: revisa que los certificados estén bien configurados.
- Build fallido: limpia el proyecto con `flutter clean` y vuelve a construir.

---

Para más detalles, consulta la documentación oficial de Flutter:

- [Publicar en Google Play](https://flutter.dev/docs/deployment/android)
- [Publicar en App Store](https://flutter.dev/docs/deployment/ios)
