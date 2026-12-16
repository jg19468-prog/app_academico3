# Mini Universidad

Proyecto académico de Flutter, sesión 6: navegación con GoRouter y ShellRoute.

## Ejecutar

Desde la carpeta app_academico3:

```sh
flutter pub get
flutter run
```

El proyecto original registra Flutter 3.19.5 y Dart 3.3.3. Se fijó go_router 14.2.5, compatible con Flutter 3.19 y Dart 3.3. No es necesario ejecutar flutter pub add go_router. El comando flutter pub get actualiza pubspec.lock y genera la configuración local de dependencias.

## Comprobar

1. Abrir la app: Inicio con la tarjeta Bienvenido y la barra inferior.
2. Pulsar Ver estudiantes: aparecen Juan, María, Pedro, Ana y Luis.
3. Pulsar Pedro: detalle con carrera y correo, sin barra inferior.
4. Pulsar Abrir chat: se muestran los dos mensajes de ejemplo.
5. Volver dos veces: chat → detalle → estudiantes.
6. Pulsar Perfil: José Rodríguez, con barra inferior.

El chat es demostrativo (mensajes fijos), según el Word de la práctica. Los datos están en memoria.
"# app_academico3" 
