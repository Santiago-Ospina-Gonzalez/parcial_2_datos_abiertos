# parcial_2_datos_abiertos

Aplicacion Flutter para el parcial 2 de Datos Abiertos, consumiendo la API publica de Colombia con arquitectura por capas, navegacion con go_router y manejo de estados (cargando, exito, error).

## API utilizada

- Base: https://api-colombia.com/
- Swagger: https://api-colombia.com/swagger/index.html
- Endpoint base configurado en .env:
	- https://api-colombia.com/api/v1

## Endpoints seleccionados (4)

1. Department
2. Region
3. President
4. Airport

## Requisitos funcionales implementados

- Dashboard (Home): tarjetas para cada endpoint y navegacion al listado.
- Listado: consumo HTTP GET con ListView.builder.
- Detalle (Maestro-Detalle): navegacion con parametros usando go_router.
- Estados:
	- Cargando: indicador de progreso.
	- Exito: render de datos.
	- Error: mensaje y boton de reintento.

## Arquitectura y estructura

lib/
	config/          configuraciones y endpoints de la API
	models/          modelos con fromJson/toJson
	routes/          configuracion de go_router
	services/        capa HTTP con package:http
	themes/          tema global de la app
	views/           Dashboard, Listado y Detalle
	widgets/         drawer, cards y widgets de estado
main.dart

## Dependencias usadas

- http
- go_router
- flutter_dotenv

## Variables de entorno

Archivo .env:

API_COLOMBIA_BASE_URL=https://api-colombia.com/api/v1

## Rutas implementadas con go_router

- / : Dashboard
- /list/:endpointKey : Listado por endpoint
- /detail/:endpointKey/:id : Detalle de registro

## Ejemplo de JSON

Solicitud:

GET https://api-colombia.com/api/v1/Department

Ejemplo de respuesta (resumido):

[
	{
		"id": 1,
		"name": "Amazonas",
		"description": "..."
	}
]

## Capturas requeridas

Agregar al repo evidencia visual de:

1. Dashboard
2. Listado (cualquier endpoint)
3. Detalle de un item
4. Estado de carga
5. Estado de error

## Flujo Git solicitado

Repositorio publico sugerido: parcial_2_datos_abiertos

Ramas:

- main: estable
- dev: integracion
- feature/parcial_api_colombia: desarrollo del parcial

Flujo:

1. Crear feature/parcial_api_colombia desde dev.
2. Hacer commits atomicos: feat:, fix:, docs:, refactor:, chore:.
3. Abrir Pull Request feature -> dev con descripcion y evidencias.
4. Merge a dev.
5. Merge de dev a main.

## Ejecucion

1. flutter pub get
2. flutter run
