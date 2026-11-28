Feature: Inicio de sesión en SauceDemo

  @smoke
  Scenario: TC-01 Inicio de sesión exitoso
    Given que estoy en la página de login
    When ingreso el usuario "standard_user"
    And ingreso la contraseña "secret_sauce"
    And presiono el botón de login
    Then debería visualizar el catálogo de productos

  @validation
  Scenario: TC-02 Inicio de sesión con credenciales incorrectas
    Given que estoy en la página de login
    When ingreso el usuario "usuario_incorrecto"
    And ingreso la contraseña "clave_incorrecta"
    And presiono el botón de login
    Then debería visualizar un mensaje de error