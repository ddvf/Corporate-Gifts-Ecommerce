import { openTeamPage } from './cart-handoff.js';

// Pending routes stay usable as soon as their owners publish the pages.
document.addEventListener('click', event => {
  const link = event.target.closest('a[href="cart.html"], a[data-team-page]');
  if (!link || event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
  event.preventDefault();
  openTeamPage(link);
});
