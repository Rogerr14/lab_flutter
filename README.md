# Pokedex Flutter

Aplicacion mobile desarrollada en Flutter que consume la PokeAPI para listar Pokemon, buscar por nombre, administrar favoritos y visualizar el detalle de cada criatura. El proyecto usa GetX para manejo de estado, navegacion e inyeccion de dependencias.

## Demo

![Demo de funcionalidades](docs/media/funcionalidad.gif)

## Descripcion de la aplicacion

Esta aplicacion implementa una Pokedex con una experiencia simple y visual. Incluye:

- Pantalla de splash.
- Login local de demostracion.
- Home con listado paginado de Pokemon.
- Busqueda por nombre.
- Marcacion y consulta de favoritos.
- Vista de detalle por Pokemon.
- Manejo de ambientes por configuracion interna.

## Funcionalidades

### 1. Login

- Valida que usuario y clave no esten vacios.
- Simula un login local antes de navegar al home.
- Credenciales demo actuales: `flutter / flutter`.

### 2. Home / Pokedex

- Lista paginada de Pokemon.
- Navegacion entre paginas.
- Precarga de detalles para enriquecer las cards.
- Visualizacion de tipos y accion para favoritos.

### 3. Busqueda de Pokemon

- Busqueda por nombre usando el endpoint de detalle de la PokeAPI.
- Estado vacio cuando el Pokemon no existe.
- Loader liviano durante la consulta.

### 4. Favoritos

- Marcacion y desmarcacion desde el home y desde el detalle.
- Persistencia local de favoritos usando `shared_preferences`.
- Filtro local por nombre dentro de la pestaña de favoritos.

### 5. Detalle del Pokemon

- Informacion general del Pokemon.
- Tipos y habilidades.
- Altura, peso y base stats.
- Accion para agregar o quitar de favoritos.

## Ambientes y configuracion

Actualmente la app cuenta solo con un ambiente:

- `prod`

Configuracion actual:

- Ambiente por defecto: `prod`
- Archivo de entorno: `lib/env/config/config_prod.dart`
- Base URL: `https://pokeapi.co/api/v2/pokemon`

La aplicacion lee el ambiente desde:

![Manejo de ambientes](docs/media/config_env.png)



## Complementos utilizados

### Manejador de versiones

- FVM

Configuracion actual de FVM:

- Archivo: `.fvmrc`
- Version de Flutter definida: `3.38.5`

### Versiones de Flutter y Dart

- Dart SDK: `>=3.10.4 <4.0.0`
- Flutter configurado con FVM: `3.38.5`
- Flutter SDK compatible segun lockfile: `>=3.38.4`
- Canal detectado en `.metadata`: `stable`

### Librerias principales

Dependencias directas declaradas en `pubspec.yaml`:

- `get: ^4.7.3`
- `http: ^1.6.0`
- `shared_preferences: ^2.5.5`
- `cached_network_image: ^3.4.1`
- `animate_do: ^5.1.0`
- `flutter_secure_storage: ^10.3.0`
- `cupertino_icons: ^1.0.8`

Dependencias de desarrollo:

- `flutter_lints: ^6.0.0`
- `flutter_test`

## Arquitectura

El proyecto sigue una separacion por capas y responsabilidades:

### `lib/presentation`

Contiene la capa de UI:

- `view/page`: pantallas.
- `widget`: widgets reutilizables y composicion de interfaz.
- `controller`: controladores GetX por modulo.

### `lib/data`

Contiene la capa de datos:

- `models`: modelos como `PokemonListItem`, `PokemonDetail` y respuestas.
- `repository`: persistencia local, por ejemplo favoritos.

### `lib/services`

Contiene servicios transversales:

- consumo HTTP
- interceptor
- modales
- servicio de Pokemon

### `lib/routes`

Centraliza rutas, nombres de rutas y configuracion de paginas con GetX.

### `lib/env`

Maneja la configuracion de ambientes y base URL.

### `lib/shared`

Widgets y componentes compartidos entre modulos.

### `lib/theme`

Tema visual, colores base y configuracion global de la app.

## Flujo general de la app

1. La app inicia en splash.
2. Desde splash navega al login.
3. El login permite acceso al home.
4. El home consume la PokeAPI para listar Pokemon.
5. Desde el home se puede:
   - paginar
   - buscar por nombre
   - agregar a favoritos
   - abrir detalle
6. Favoritos persiste IDs localmente y reconstruye los detalles necesarios.

## Pasos para clonar desde GitHub

```bash
git clone https://github.com/Rogerr14/lab_flutter.git
cd lab_flutter
```

## Preparacion para levantar el proyecto

### 1. Instalar FVM

Si no lo tienes instalado:

```bash
dart pub global activate fvm
```

Verifica la instalacion:

```bash
fvm --version
```

### 2. Configurar Flutter con FVM y obtener dependencias

El proyecto ya incluye `.fvmrc`, por lo que puedes instalar y usar la version configurada:

```bash
fvm install 3.38.5
fvm use 3.38.5
fvm flutter pub get
```

Tambien puedes dejar que FVM tome la version desde `.fvmrc`:

```bash
fvm install
fvm use
fvm flutter pub get
```

### 3. Ejecutar el proyecto

Ejecucion normal:

```bash
fvm flutter run
```

