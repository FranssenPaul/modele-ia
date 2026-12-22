// @vitest-environment jsdom
import { expect, test } from 'vitest'
import { mountApp } from '../../src/ui/app'

test('la page affiche le message', () => {
  const root = document.createElement('main')
  mountApp(root)
  expect(root.textContent).toBe('Bonjour Paul !')
})
