class CasePage {

  clickButton() {
    cy.get('.large-2.columns a.button').then(($buttons) => {
      const total = $buttons.length

      for (let i = 0; i < total; i++) {
        cy.get('.large-2.columns a.button')
          .eq(i)
          .click()

        //esperar o refresh da página terminar
        cy.get('.large-2.columns').should('exist')
      }
    })
  }

  identifyButtons() {
    cy.get('.large-2.columns')
      .find('a.button')
      .should('have.length', 3)
      cy.destacar('a.button')
      cy.screenshotComData('button', ['buttonIdentify']);
  }

  identifyTable() {
    cy.get('.large-10.columns table thead')
      .contains('Lorem')
      .should('be.visible')
      cy.destacar('.large-10.columns table')
      cy.screenshotComData('table', ['tableIdentify']);
  }

  clickAllEditButtons() {
    for (let i = 0; i < 10; i++) {
      //cy.destacar('a[href="#edit"]')
      cy.get('a[href="#edit"]')
        .eq(i)
        .click()

      cy.get('table').should('exist')
    }
  }

  clickAllDeleteButtons() {
    for (let i = 0; i < 10; i++) {
      //cy.destacar('a[href="#delete"]')
      cy.get('a[href="#delete"]')
        .eq(i)
        .click()

      cy.get('table').should('exist')
    }
  }
}
export default new CasePage();