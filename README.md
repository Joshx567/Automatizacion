# Automation Sprint - SauceDemo BDD Automation

BDD automation framework for [SauceDemo](https://www.saucedemo.com/) using Ruby, Cucumber, Capybara, Selenium WebDriver, RSpec, and the Page Object Model.

## Stack / Scope

- **AUT only**: https://www.saucedemo.com/`r
- **Language/Tools**: Ruby, Cucumber (Gherkin), Capybara, Selenium WebDriver, RSpec expectations
- **Pattern**: Page Object Model (eatures/support/pages/)
- **Browser**: Google Chrome (headed or HEADLESS=1)
- **Selectors**: mix of CSS (data-test, stable classes/ids) and XPath (text/row-based lookups in POM)

## GWT / Quality Rules

- Scenarios follow strict Given-When-Then: preconditions in Background/Given, actions in When, validations in Then.
- No When...Then...When...Then in a single scenario.
- No scenario without an explicit action.
- Then steps validate observable application behavior/state (URL/page state, visible elements, messages, cart state, totals), not only navigation.
- Scenario Outline and data tables are used for data-driven cases.

## Test Suites

- @smoke: critical smoke coverage (login, catalog, cart, checkout).
- @regression: broader functional coverage (negative login, sorting, cart actions, checkout validations, menu/session, E2E).
- @login_required: hook logs in as standard_user / secret_sauce before the scenario.

## Run

`ash
bundle install
bundle exec cucumber                # full suite
bundle exec cucumber -p smoke       # smoke only
bundle exec cucumber -p regression  # regression only
HEADLESS=1 bundle exec cucumber -p smoke
``r

Reports:
- eports/cucumber_report.html`r
- eports/smoke_report.html`r
- eports/regression_report.html`r

Failed scenarios save screenshots in screenshots/ and attach them to the HTML report.

## Configuration

eatures/support/env.rb configures Capybara/Chrome and loads dependencies. eatures/support/hooks.rb owns scenario setup and failure capture.

| Variable | Default | Purpose |
| --- | --- | --- |
| APP_HOST | https://www.saucedemo.com | Application URL |
| WAIT_TIME | 15 | Capybara max wait; must be positive and finite |
| HEADLESS | unset | Set to 1 for headless Chrome |

Chrome password manager/change-password prompts are disabled for deterministic runs. Capybara eset_sessions! is avoided due Chrome 158/CDP behavior; hooks clear local/session storage and cookies explicitly.

## Pruebas automÃ¡ticas

Con Ruby 3.2 o superior y las dependencias instaladas:

```bash
gem install bundler -v 4.0.12
bundle install
ruby bin/test
```

`bin/test` ejecuta los siete escenarios `@smoke` en Chrome sin ventana y genera
`reports/smoke_report.html`. Si existe una instalaciÃ³n local en `.tools/ruby`,
la utiliza automÃ¡ticamente. Para ver el navegador o elegir otra ejecuciÃ³n:

```bash
HEADLESS=0 ruby bin/test
ruby bin/test --dry-run
ruby bin/test features/login.feature
```

El workflow `.github/workflows/tests.yml` ejecutarÃ¡ las pruebas en cada `push`
y pull request cuando estos cambios se suban al repositorio. TambiÃ©n se puede
lanzar desde **Actions â†’ Pruebas automatizadas â†’ Run workflow**. El reporte y
las capturas de fallos se descargan del artefacto `resultados-cucumber` de cada
ejecuciÃ³n; se conservan durante 14 dÃ­as.

## VerificaciÃ³n de la historia y capturas

```bash
ruby bin/verify_story                 # Chrome sin ventana y visible
ruby bin/verify_story --headless-only # VerificaciÃ³n para GitHub Actions
```

El verificador ejecuta los siete escenarios en cada modo y guarda una captura
de cada escenario aprobado. TambiÃ©n verifica que los hooks limpien cookies,
`localStorage` y `sessionStorage` entre dos escenarios en la misma ventana.
Por Ãºltimo, provoca una aserciÃ³n fallida en un escenario temporal y comprueba
que se genere exactamente un PNG y que su contenido coincida con el adjunto
del reporte HTML. Ese fallo es intencional; el verificador termina correctamente
solo cuando confirma el comportamiento esperado.

Las evidencias estÃ¡n en [`evidence/refactorizacion-configuracion/`](evidence/refactorizacion-configuracion/):

- `summary.json`: resultado de todas las validaciones y versiÃ³n del navegador.
- `headless/` y `visible/`: siete capturas, reporte HTML, resultados JSON y log por modo.
- `isolation/`: dos escenarios aprobados que comprueban la limpieza de estado.
- `controlled-failure/`: captura y reporte del fallo intencional verificado.

GitHub Actions ejecuta la verificaciÃ³n sin ventana, incluyendo el aislamiento y
la captura de fallos. Los escenarios temporales se eliminan al terminar y no
forman parte de las siete pruebas funcionales. El archivo de entrega con los
enlaces estÃ¡ en [`entrega/enlaces.txt`](entrega/enlaces.txt).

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

## Historia de usuario: RefactorizaciÃ³n de ConfiguraciÃ³n

Como responsable de automatizaciÃ³n, quiero separar la configuraciÃ³n del entorno
de los hooks de ejecuciÃ³n para facilitar el mantenimiento y conservar el
comportamiento de las pruebas.

Criterios de aceptaciÃ³n:

- `env.rb` centraliza las dependencias y la configuraciÃ³n de Capybara y Chrome.
- `hooks.rb` concentra la preparaciÃ³n de escenarios y carga la integraciÃ³n de capturas.
- Cada escenario comienza con cookies y almacenamiento local/de sesiÃ³n limpios.
- Los escenarios `@login_required` mantienen el inicio de sesiÃ³n automÃ¡tico.
- Cada fallo genera una sola captura PNG en `screenshots/`, adjunta al reporte HTML.
- Se mantienen Chrome visible, `HEADLESS=1` y los siete escenarios existentes.
- Las variables de configuraciÃ³n y los comandos de ejecuciÃ³n estÃ¡n documentados.
