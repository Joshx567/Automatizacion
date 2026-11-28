Feature: Catálogo de productos

  @smoke @login_required
  Scenario: TC-03 Visualización de productos
    Given que el usuario inició sesión
    When accede al catálogo de productos
    Then debería visualizar la lista de productos

  @smoke @login_required
  Scenario: TC-04 Acceso al detalle de un producto
    Given que el usuario está en el catálogo
    When selecciona un producto
    Then debería visualizar el detalle del producto