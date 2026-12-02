# Sprint: HU-01 a HU-15

Rama: `sprint/hu-01-a-hu-15`. Base: `9dc489f`.
Cada historia se valida y se guarda en un commit separado. Las historias que
ya tenían funcionalidad incorporan comprobaciones y trazabilidad adicionales.

| Historia | Alcance | Estado |
| --- | --- | --- |
| HU-01 | Instalar y ejecutar el entorno | Completada |
| HU-02 | Configurar URL y esperas | Pendiente |
| HU-03 | Chrome visible y sin ventana | Pendiente |
| HU-04 | Aislar escenarios | Pendiente |
| HU-05 | Inicio de sesión válido | Pendiente |
| HU-06 | Credenciales incorrectas | Pendiente |
| HU-07 | Usuario bloqueado | Pendiente |
| HU-08 | Campos obligatorios del login | Pendiente |
| HU-09 | Cierre de sesión | Pendiente |
| HU-10 | Acceso restringido al inventario | Pendiente |
| HU-11 | Catálogo y precios | Pendiente |
| HU-12 | Detalle del producto | Pendiente |
| HU-13 | Ordenamiento alfabético | Pendiente |
| HU-14 | Ordenamiento por precio | Pendiente |
| HU-15 | Agregar un producto al carrito | Pendiente |

## HU-01 — Instalar y ejecutar el entorno

Como integrante de QA quiero instalar las dependencias y ejecutar las pruebas
siguiendo instrucciones reproducibles.

```gherkin
Given un clon del proyecto con Ruby 3.2 o superior y Chrome instalado
When ejecuto ruby bin/setup y después ruby bin/story HU-01
Then las dependencias quedan disponibles y el login de comprobación aprueba
And se generan un reporte HTML, un resumen JSON y una captura
```

`bin/setup` usa la versión de Bundler del lockfile, verifica las dependencias e
instala las que falten. `--check` comprueba el entorno sin instalar paquetes.
`bin/story` rechaza selecciones vacías o pasos/hooks que no hayan aprobado.
Evidencia: [`HU-01`](../evidence/sprint-hu-01-a-hu-15/HU-01/).
