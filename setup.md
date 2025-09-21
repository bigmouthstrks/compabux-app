# Configuración del Proyecto Compabux

## Pasos para ejecutar el proyecto

### 1. Instalar Flutter

Asegúrate de tener Flutter 3.x instalado y configurado:

```bash
flutter --version
```

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Generar archivos de código

Ejecuta el generador de código para crear los archivos de Freezed:

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

Si tienes problemas con el comando anterior, intenta:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Ejecutar la aplicación

```bash
flutter run
```

## Solución de problemas

### Error: "Target of URI doesn't exist"

Este error ocurre porque los archivos generados por Freezed no existen aún. Ejecuta el comando de build_runner para generarlos.

### Error: "flutter: command not found"

Instala Flutter siguiendo la guía oficial: https://flutter.dev/docs/get-started/install

### Error de dependencias

Si hay conflictos de dependencias, ejecuta:

```bash
flutter clean
flutter pub get
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## Estructura del proyecto

El proyecto está organizado siguiendo Clean Architecture:

- **lib/core/**: Configuraciones y utilidades centrales
- **lib/data/**: Capa de datos (modelos, repositorios, servicios)
- **lib/domain/**: Capa de dominio (entidades, casos de uso)
- **lib/presentation/**: Capa de presentación (UI, providers)

## Datos Mock

La aplicación viene con datos mock incluidos para testing. Para cambiar a API real, modifica `lib/core/providers/repository_providers.dart`:

```dart
final isProduction = true; // Cambiar de false a true
```
