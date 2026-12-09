import { openTeamPage } from './cart-handoff.js';

if (!document.querySelector('link[rel~="icon"]')) {
  const icon = document.createElement('link');
  icon.rel = 'icon';
  icon.href = 'assets/mark.svg';
  document.head.append(icon);
}

// Pending routes stay usable as soon as their owners publish the pages.
document.addEventListener('click', event => {
  const link = event.target.closest('a[href="cart.html"], a[data-team-page]');
  if (!link || event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
  event.preventDefault();
  openTeamPage(link);
});
