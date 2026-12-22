import { greeting } from '../core/greeting'

export function mountApp(root: HTMLElement): void {
  const title = document.createElement('h1')
  title.textContent = greeting('Paul')
  root.replaceChildren(title)
}
