import { $, api, el, statusBox } from './common.js';
import { renderReviews } from './reviews.js';
import { ProductCard } from './product-card.js';

const slug = new URLSearchParams(location.search).get('slug') || '';
const root = $('#product-tabs');

const TABS = [
    { id: 'description', label: 'Description' },
    { id: 'specifications', label: 'Specifications' },
    { id: 'reviews', label: 'Reviews' },
];

const empty = text => el('p', { class: 'tabs-empty', text });

function descriptionPanel(product) {
    const parts = (product.description || '').split(/\n\s*\n/).map(p => p.trim()).filter(Boolean);
    return parts.length ? parts.map(p => el('p', { text: p })) : [empty('No description yet.')];
}

function specificationsPanel(product) {
    const items = product.specification_items || [];
    if (!items.length) return [empty('No specifications listed for this product.')];
    return [el('dl', { class: 'spec-list' }, items.flatMap(item => [
        el('dt', { text: item.label }),
        el('dd', { text: item.value }),
    ]))];
}

function reviewsPanel(product) {
    const root = el('div', { id: 'reviews-root' });
    renderReviews(root, product.id);
    return [root];
}

const BUILDERS = { description: descriptionPanel, specifications: specificationsPanel, reviews: reviewsPanel };

function buildTabs(product) {
    const buttons = {};
    const panels = {};

    const list = el('div', { class: 'tab-list', role: 'tablist', 'aria-label': 'Product information' });

    function select(id, { focus = false, updateHash = true } = {}) {
        for (const tab of TABS) {
            const active = tab.id === id;
            buttons[tab.id].setAttribute('aria-selected', String(active));
            buttons[tab.id].tabIndex = active ? 0 : -1;
            panels[tab.id].hidden = !active;
        }
        if (focus) buttons[id].focus();
        if (updateHash) history.replaceState(null, '', `${location.pathname}${location.search}#${id}`);
    }

    for (const tab of TABS) {
        buttons[tab.id] = el('button', {
            type: 'button', role: 'tab', class: 'tab-button', id: `tab-${tab.id}`,
            'aria-controls': `panel-${tab.id}`, 'aria-selected': 'false', tabindex: '-1', text: tab.label,
        });
        buttons[tab.id].addEventListener('click', () => select(tab.id));
        panels[tab.id] = el('div', {
            role: 'tabpanel', class: 'tab-panel', id: `panel-${tab.id}`,
            'aria-labelledby': `tab-${tab.id}`, tabindex: '0', hidden: true,
        }, BUILDERS[tab.id](product));
        list.append(buttons[tab.id]);
    }

    list.addEventListener('keydown', event => {
        const index = TABS.findIndex(tab => buttons[tab.id] === document.activeElement);
        if (index < 0) return;
        const last = TABS.length - 1;
        const next = { ArrowRight: index === last ? 0 : index + 1, ArrowLeft: index === 0 ? last : index - 1, Home: 0, End: last }[event.key];
        if (next === undefined) return;
        event.preventDefault();
        select(TABS[next].id, { focus: true });
    });

    const fromHash = () => TABS.find(tab => `#${tab.id}` === location.hash)?.id || TABS[0].id;
    window.addEventListener('hashchange', () => select(fromHash(), { updateHash: false }));
    select(fromHash(), { updateHash: false });

    return [list, ...TABS.map(tab => panels[tab.id])];
}

function renderRelated(products) {
    if (!products || !products.length) return;
    $('#related-grid').replaceChildren(...products.slice(0, 4).map(product => ProductCard(product)));
    $('#related-products').hidden = false;
}

async function load() {
    if (!slug) {
        root.replaceChildren(statusBox('Product not found', 'Open this page from a product link.'));
        root.removeAttribute('aria-busy');
        return;
    }
    try {
        const { data } = await api('product.php', { slug });
        document.title = `${data.name} | Alqoud Gifts`;
        $('#product-name').textContent = data.name;
        root.replaceChildren(...buildTabs(data));
        renderRelated(data.related);
    } catch (error) {
        const title = error.status === 404 ? 'Product not found' : 'This product could not be loaded';
        root.replaceChildren(statusBox(title, error.message));
    }
    root.removeAttribute('aria-busy');
}

load();