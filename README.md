# Automation Sprint – SauceDemo Smoke Test

BDD framework with Ruby, Cucumber, Capybara, Selenium WebDriver and RSpec, using the Page Object Model.

## Requirements

- Ruby 3.2+ and the gems from `Gemfile` (`bundle install`).
- Google Chrome installed. Selenium Manager resolves the matching ChromeDriver automatically (internet connection required the first time).
- Chrome's native password save/change prompts are disabled in `features/support/env.rb` so headed runs do not pause.

## Run

```bash
bundle exec cucumber          # full suite, report: reports/cucumber_report.html
bundle exec cucumber -p smoke # only @smoke scenarios, report: reports/smoke_report.html
HEADLESS=1 bundle exec cucumber -p smoke
```

Para preparar un clon nuevo, ejecuta `ruby bin/setup`; para comprobar una
instalación existente, `ruby bin/setup --check`. Requiere Ruby 3.2 o superior y
Google Chrome. La instalación local `.tools/ruby`, cuando existe, se detecta
automáticamente; un clon nuevo utiliza el Ruby instalado en el equipo.

El avance por historia, sus comandos y sus evidencias se registran en
[`docs/sprint-hu-01-a-hu-15.md`](docs/sprint-hu-01-a-hu-15.md).
`ruby bin/story HU-01` ejecuta los casos etiquetados de esa historia y guarda
capturas y resúmenes en `evidence/sprint-hu-01-a-hu-15/`; los reportes completos
se generan en `reports/stories/`.

La rama `sprint/hu-01-a-hu-15` contiene un commit por historia y sus evidencias.
La validación conjunta del Sprint aprobó 17 escenarios y 102 pasos en cada modo
de Chrome, además del aislamiento y las comprobaciones de infraestructura.
Los enlaces para esta entrega están en
[`entrega/hu-01-a-hu-15.txt`](entrega/hu-01-a-hu-15.txt).

Los casos funcionales del Smoke Test están etiquetados con `@smoke` (positivos
y negativos). Las etiquetas `@hu_01` a `@hu_15` permiten ejecutar cada historia
por separado con `ruby bin/story HU-XX`. Los escenarios que requieren sesión
usan `@login_required`; el hook autentica con `standard_user` / `secret_sauce`.
La comprobación de aislamiento lleva `@hu_04 @isolation` y se ejecuta como pareja.

Failed scenarios produce screenshots in `screenshots/` and are embedded in the HTML report.

## Redacción de los casos BDD

Cada escenario expresa explícitamente una precondición (`Given`), las acciones
del usuario (`When`) y los resultados observables (`Then`). `And` amplía la fase
anterior. Los nombres describen la acción, los datos relevantes y el resultado
esperado; los identificadores `TC-XX` se mantienen para relacionar los
casos con sus reportes y capturas.

Por ejemplo, `TC-06` comprueba que un usuario autenticado, con el carrito vacío,
agrega Sauce Labs Backpack desde el catálogo, abre el carrito y encuentra ese
producto. El checkout mantiene un único bloque de acciones seguido de sus
resultados finales. Los dos casos temporales de aislamiento también siguen
Given–When–Then. El inicio de sesión automático de `@login_required` prepara
el estado declarado en los `Given`; las aserciones de esos pasos lo comprueban.

## Pruebas automáticas

Con Ruby 3.2 o superior y las dependencias instaladas:

```bash
gem install bundler -v 4.0.12
bundle install
ruby bin/test
```

`bin/test` ejecuta los escenarios `@smoke` en Chrome sin ventana y genera
`reports/smoke_report.html`. Si existe una instalación local en `.tools/ruby`,
la utiliza automáticamente. Para ver el navegador o elegir otra ejecución:

```bash
HEADLESS=0 ruby bin/test
ruby bin/test --dry-run
ruby bin/test features/login.feature
```

El workflow `.github/workflows/tests.yml` ejecutará las pruebas en cada `push`
y pull request cuando estos cambios se suban al repositorio. También se puede
lanzar desde **Actions → Pruebas automatizadas → Run workflow**. El reporte y
las capturas de fallos se descargan del artefacto `resultados-cucumber` de cada
ejecución; se conservan durante 14 días.

## Verificación de la historia y capturas

```bash
ruby bin/verify_story                 # Chrome sin ventana y visible
ruby bin/verify_story --headless-only # Verificación para GitHub Actions
```

El verificador ejecuta todos los escenarios `@smoke` en cada modo y guarda una captura
de cada escenario aprobado. También verifica que los hooks limpien cookies,
`localStorage` y `sessionStorage` entre dos escenarios en la misma ventana.
Por último, provoca una aserción fallida en un escenario temporal y comprueba
que se genere exactamente un PNG y que su contenido coincida con el adjunto
del reporte HTML. Ese fallo es intencional; el verificador termina correctamente
solo cuando confirma el comportamiento esperado.

Las evidencias están en [`evidence/refactorizacion-configuracion/`](evidence/refactorizacion-configuracion/):

- `summary.json`: resultado de todas las validaciones y versión del navegador.
- `headless/` y `visible/`: capturas de los casos, reporte HTML, resultados JSON y log por modo.
- `isolation/`: dos escenarios aprobados que comprueban la limpieza de estado.
- `controlled-failure/`: captura y reporte del fallo intencional verificado.

GitHub Actions ejecuta la verificación sin ventana, incluyendo el aislamiento y
la captura de fallos. El escenario temporal de fallo se elimina al terminar;
la comprobación de aislamiento está en `features/isolation.feature` y se ejecuta
por separado del Smoke Test. El archivo de entrega con los
enlaces está en [`entrega/enlaces.txt`](entrega/enlaces.txt).

## Configuration

`features/support/env.rb` loads dependencies, exposes the Capybara matchers and DSL,
and configures Chrome and Capybara. It does not register scenario hooks.
The defaults can be overridden without editing the source:

| Variable | Default | Purpose |
| --- | --- | --- |
| `APP_HOST` | `https://www.saucedemo.com` | Application URL |
| `WAIT_TIME` | `15` | Maximum wait in seconds; must be positive and finite |
| `HEADLESS` | unset | Set to `1` to run Chrome without a window |

```bash
HEADLESS=1 WAIT_TIME=20 bundle exec cucumber -p smoke
bundle exec cucumber --dry-run
```

`features/support/hooks.rb` owns scenario preparation: selecting the default
driver, visiting the application, clearing local/session storage and cookies,
and logging in for `@login_required`. The existing explicit cleanup is retained
to avoid the Chrome/CDP incompatibility described in `env.rb`.

Failure capture is handled once by the `capybara-screenshot/cucumber` integration
loaded in `hooks.rb`. Artifacts are saved directly to the project's `screenshots/`
directory, with sanitized scenario names and timestamp/random suffixes, and the
PNG is attached to the report. There is no additional manual screenshot hook.

## Historia de usuario: Refactorización de Configuración

Como responsable de automatización, quiero separar la configuración del entorno
de los hooks de ejecución para facilitar el mantenimiento y conservar el
comportamiento de las pruebas.

Criterios de aceptación:

- `env.rb` centraliza las dependencias y la configuración de Capybara y Chrome.
- `hooks.rb` concentra la preparación de escenarios y carga la integración de capturas.
- Cada escenario comienza con cookies y almacenamiento local/de sesión limpios.
- Los escenarios `@login_required` mantienen el inicio de sesión automático.
- Cada fallo genera una sola captura PNG en `screenshots/`, adjunta al reporte HTML.
- Se mantienen Chrome visible, `HEADLESS=1` y los escenarios funcionales existentes.
- Las variables de configuración y los comandos de ejecución están documentados.
