import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";
import casePage from "./casePage";

Given('que o usuário acessou o website', () => {
  cy.visit('/challenging_dom')
});

When('identifica os 3 botões apresentados', () => {
  casePage.identifyButtons()
  cy.log("os botões foram identificados com sucesso");
});

Then('deverá clicar nos 3 botões apresentados', () => {
  casePage.clickButton()
  cy.wait(5000)
});

//Scenario 2
When('identifica que a grid foi apresentada', () => {
  casePage.identifyTable()
  cy.log("a tabela foi identificada")
});

Then('deverá clicar em todos os botões Edit apresentados', () => {
  casePage.clickAllEditButtons()
});

Then('deverá clicar em todos os botões Delete apresentados', () => {
  casePage.clickAllDeleteButtons()
});
