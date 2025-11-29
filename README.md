# Tienda Agence — Catálogo de Productos (Flutter)

Proyecto Flutter de ejemplo/POC que implementa un catálogo de productos con autenticación social (Google y Facebook), mapas (Google Maps), geolocalización y gestión básica de perfil.

**Importante de seguridad**

- Este repositorio NO contiene información sensible: no hay claves API, secretos, tokens o credenciales incluidas en el código ni en archivos de configuración versionados.
- Todas las credenciales (API keys, `google-services.json`, `GoogleService-Info.plist`, Facebook App ID/Secret, etc.) deben colocarse localmente y nunca subirse al control de versiones.
- Use un archivo `.env` o el gestor de secretos de su CI para almacenar claves y configure `.gitignore` para no versionar esos archivos.

## Contenido del README

- Descripción del proyecto
- Requisitos y tecnologías
- Cómo configurar variables sensibles (Firebase, Google Maps, Facebook)
- Cómo ejecutar y construir la app
- Notas sobre seguridad y buenas prácticas

## Tecnologías y dependencias clave

- Flutter 3.x / Dart 3 (null-safety)
- flutter_bloc / Cubit para gestión de estado
- Firebase (auth, core) — configuración externa requerida
- Google Sign-In, Facebook Login
- google_maps_flutter, geolocator
- sqflite, shared_preferences, flutter_secure_storage

## Cómo configurar credenciales (resumen seguro)

1) Archivo `.env` (no commitear)

	 - Cree un archivo `.env` en la raíz del proyecto y añada claves y valores que no deben ir al repositorio, por ejemplo:

```
API_BASE_URL=https://api.example.com
GOOGLE_MAPS_API_KEY=AIza... (no subir)
FACEBOOK_APP_ID=1234567890
FACEBOOK_APP_SECRET=abcd... (no subir)
```

	 - Asegúrese de que `.env` está en `.gitignore`.

2) Firebase

	 - Agregue `google-services.json` (Android) en `android/app/` y `GoogleService-Info.plist` (iOS) en `ios/Runner/` **localmente**, no en el repo.

3) Google Maps

	 - Genere una API Key en Google Cloud Console y configúrela en:
		 - Android: `android/app/src/main/AndroidManifest.xml` (meta-data)
		 - iOS: `ios/Runner/Info.plist` (NSAppTransportSecurity/ls)

4) Facebook Login — pasos mínimos

	 - Cree una app en Facebook Developers: https://developers.facebook.com/
	 - Tome el **App ID** y **App Secret** y guárdelos en su `.env` o en su gestor de secretos.

	 - Android
		 - En `android/app/src/main/res/values/strings.xml` agregue:

```xml
<string name="facebook_app_id">YOUR_FACEBOOK_APP_ID</string>
<string name="fb_login_protocol_scheme">fbYOUR_FACEBOOK_APP_ID</string>
```

		 - En `AndroidManifest.xml` (dentro de `<application>`) añada el meta-data necesario para Facebook SDK:

```xml
<meta-data android:name="com.facebook.sdk.ApplicationId" android:value="@string/facebook_app_id"/>
```

		 - Configure el `facebook_app_id` y los hashes de firma (release/debug) en la consola de Facebook.

	 - iOS
		 - En `ios/Runner/Info.plist` añada las claves necesarias:

```plist
<key>CFBundleURLTypes</key>
<array>
	<dict>
		<key>CFBundleURLSchemes</key>
		<array>
			<string>fbYOUR_FACEBOOK_APP_ID</string>
		</array>
	</dict>
</array>
<key>FacebookAppID</key>
<string>YOUR_FACEBOOK_APP_ID</string>
<key>FacebookDisplayName</key>
<string>Your App Name</string>
```

	 - En la configuración de la app en Facebook Developers, añada los paquetes/bundle ids y las URIs de redirección que correspondan.

	 - Nunca coloque el `App Secret` en el código cliente; úselo únicamente en un servidor seguro si necesita intercambiar tokens.

## Ejecutar la App

Instale dependencias:

```pwsh
flutter pub get
```

Ejecutar en dispositivo/emulador:

```pwsh
flutter run
```

Construir release (Android APK):

```pwsh
flutter build apk --release
```

## Buenas prácticas

- Añada `.env`, `android/app/google-services.json` y `ios/Runner/GoogleService-Info.plist` a `.gitignore`.
- Nunca suba `FACEBOOK_APP_SECRET`, `GOOGLE_MAPS_API_KEY` u otras claves a repositorios públicos.
- Use `flutter_secure_storage` para guardar tokens en el dispositivo.
- En CI, inyecte variables sensibles desde el gestor de secretos del proveedor (GitHub Actions Secrets, GitLab CI variables, etc.).

## Estado actual del repositorio

- Este repositorio es una prueba de concepto y NO contiene claves ni secretos.
- Las instrucciones anteriores describen cómo añadir localmente las credenciales necesarias para ejecutar todas las funcionalidades.



