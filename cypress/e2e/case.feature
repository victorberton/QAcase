Feature: Clicar nos botões apresentados
   
  Scenario: Clicar nos 3 botões apresentados em tela
    Given que o usuário acessou o website
    When identifica os 3 botões apresentados
    Then deverá clicar nos 3 botões apresentados

  Scenario: Clicar em todos os botões Edit e Delete da grid
    Given que o usuário acessou o website
    When identifica que a grid foi apresentada
    Then deverá clicar em todos os botões Edit apresentados
    And deverá clicar em todos os botões Delete apresentados
    