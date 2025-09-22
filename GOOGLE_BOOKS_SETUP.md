# Configuración de Google Books API

## Pasos para configurar Google Books API

### 1. Obtener API Key de Google Books

1. Ve a [Google Cloud Console](https://console.cloud.google.com/)
2. Crea un nuevo proyecto o selecciona uno existente
3. Habilita la API de Google Books:
   - Ve a "APIs & Services" > "Library"
   - Busca "Books API" y habilítala
4. Crea credenciales:
   - Ve a "APIs & Services" > "Credentials"
   - Haz clic en "Create Credentials" > "API Key"
   - Copia tu API Key

### 2. Configurar la API Key en la aplicación

1. Abre el archivo `lib/core/config/google_books_config.dart`
2. Reemplaza `YOUR_GOOGLE_BOOKS_API_KEY` con tu API Key real:

```dart
class GoogleBooksConfig {
  static const String apiKey = 'TU_API_KEY_AQUI';
  // ... resto del código
}
```

### 3. Configurar restricciones de API Key (Recomendado)

Para mayor seguridad, configura restricciones en tu API Key:

1. En Google Cloud Console, ve a "APIs & Services" > "Credentials"
2. Haz clic en tu API Key
3. En "API restrictions", selecciona "Restrict key"
4. Selecciona "Books API" de la lista
5. Guarda los cambios

### 4. Configurar restricciones de aplicación (Opcional)

También puedes restringir el uso de la API Key a tu aplicación:

1. En la misma página de configuración de la API Key
2. En "Application restrictions", selecciona "Android apps" o "iOS apps"
3. Agrega el package name de tu aplicación Flutter

### 5. Límites de cuota

Google Books API tiene los siguientes límites gratuitos:

- 1,000 requests por día
- 100 requests por 100 segundos por usuario

Si necesitas más requests, puedes solicitar un aumento de cuota en Google Cloud Console.

### 6. Probar la configuración

Una vez configurada la API Key, puedes probar la aplicación:

1. Ejecuta `flutter run`
2. Busca un libro en la aplicación
3. Los resultados deberían venir de Google Books API
4. Al hacer clic en un libro, se ejecutará el scrapper para obtener precios

### 7. Solución de problemas

#### Error: "API Key de Google Books inválida"

- Verifica que la API Key esté correctamente copiada
- Asegúrate de que la Books API esté habilitada en tu proyecto

#### Error: "Cuota excedida"

- Has alcanzado el límite diario de requests
- Espera hasta el siguiente día o solicita un aumento de cuota

#### Error: "Consulta inválida"

- La consulta de búsqueda puede estar mal formateada
- Verifica que no contenga caracteres especiales problemáticos

### 8. Desarrollo vs Producción

Para desarrollo, puedes usar la API Key directamente en el código.
Para producción, considera usar variables de entorno o un servicio de configuración seguro.

## Estructura del nuevo flujo

1. **Búsqueda**: Usuario busca → Google Books API → Metadatos de libros
2. **Selección**: Usuario selecciona libro → Detalles desde Google Books
3. **Precios**: Usuario ve detalles → Scrapper ejecuta → Precios reales de tiendas

Esto mejora significativamente la experiencia del usuario al proporcionar metadatos reales y actualizados de los libros.
