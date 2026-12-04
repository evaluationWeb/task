describe('template spec', () => {
  it('passes', () => {
    cy.visit('/')
    cy.title().should('eq', 'Accueil')
  })
})
