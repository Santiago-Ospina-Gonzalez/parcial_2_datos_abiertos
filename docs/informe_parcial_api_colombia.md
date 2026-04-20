# Informe del Proyecto parcial_2_datos_abiertos

Fecha: 20 de abril de 2026

## Repositorio publico y flujo de ramas

- Repositorio: https://github.com/Santiago-Ospina-Gonzalez/parcial_2_datos_abiertos.git
- Ramas definidas:
  - main: rama estable.
  - dev: rama de integracion.
  - feature/parcial_api_colombia: rama de desarrollo del parcial.

Flujo de trabajo aplicado:

1. Creacion de feature/parcial_api_colombia a partir de dev.
2. Commits atomicos y descriptivos con prefijos tipo feat:, fix:, docs:.
3. Pull Request de feature/parcial_api_colombia hacia dev con descripcion y evidencias.
4. Merge de dev hacia main una vez validado.

## Breve descripcion de lo realizado

Se desarrollo una aplicacion Flutter que consume la API publica de Colombia y presenta un flujo maestro-detalle con manejo de estados de carga, exito y error.

Implementacion principal:

- Dashboard inicial con tarjetas por recurso.
- Vista de listado para cada endpoint seleccionado.
- Vista de detalle por identificador.
- Reintento en errores de red.
- Configuracion de URL base en variable de entorno.

## Endpoints usados

Base URL configurada:

- https://api-colombia.com/api/v1

Recursos consumidos:

1. Department
2. Region
3. President
4. Airport

Operaciones implementadas por recurso:

- GET /{recurso}
- GET /{recurso}/{id}

## Estructura del proyecto

Estructura de alto nivel (carpeta lib):

- config/
  - endpoints_config.dart: catalogo de endpoints (key, title, path, descripcion, icono).
- models/
  - api_colombia_item.dart: modelo generico con parseo desde JSON.
- routes/
  - app_router.dart: rutas con go_router.
- services/
  - api_colombia_service.dart: consumo HTTP y parseo de respuestas.
- themes/
  - app_theme.dart: tema global de la aplicacion.
- views/
  - dashboard/dashboard_view.dart
  - list/endpoint_list_view.dart
  - detail/endpoint_detail_view.dart
- widgets/
  - custom_drawer.dart
  - endpoint_card.dart
  - state_widgets.dart
- main.dart: inicializacion de dotenv y arranque de MaterialApp.router.

Rutas implementadas:

- /
- /list/:endpointKey
- /detail/:endpointKey/:id

## Paquetes implementados

Dependencias relevantes declaradas en pubspec.yaml:

- http: consumo de API REST.
- go_router: enrutamiento declarativo.
- flutter_dotenv: lectura de variables de entorno desde .env.
- cupertino_icons: iconografia base.

## Evidencias funcionales

Se verifico el flujo completo con ejecucion local de la app:

- Inicio en Dashboard.
- Navegacion a listados por endpoint.
- Apertura de detalle por item.
- Render de estados de carga y error.

## Estado de entrega

Documento generado para adjuntar como evidencia del repositorio y del trabajo realizado en el parcial.