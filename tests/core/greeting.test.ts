import { expect, test } from 'vitest'
import { greeting } from '../../src/core/greeting'

test('le nom est salué sans ses espaces autour', () => {
  expect(greeting('  Paul ')).toBe('Bonjour Paul !')
})
