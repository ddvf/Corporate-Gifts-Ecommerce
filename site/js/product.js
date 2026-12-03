import { $, el, imageManifest } from './common.js';
import { renderReviews } from './reviews.js';
import { ProductCard } from './product-card.js';
import { addToCartForm } from './cart-handoff.js';

const status = document.getElementById("product-status");
const params = new URLSearchParams(window.location.search);
const slug = params.get("slug");
const tabsRoot = document.getElementById("product-tabs");

function renderGallery(product) {
  const gallery = document.createElement("div");
  gallery.className = "product-gallery";

  const mainImage = document.createElement("img");
  mainImage.className = "gallery-main";

  const zoomBox = document.createElement("div");
  zoomBox.className = "gallery-zoom";
  zoomBox.append(mainImage);

  zoomBox.addEventListener("mouseenter", function () {
    zoomBox.classList.add("zoomed");
  });
  zoomBox.addEventListener("mouseleave", function () {
    zoomBox.classList.remove("zoomed");
  });
  zoomBox.addEventListener("mousemove", function (event) {
    const rect = zoomBox.getBoundingClientRect();
    const x = ((event.clientX - rect.left) / rect.width) * 100;
    const y = ((event.clientY - rect.top) / rect.height) * 100;
    mainImage.style.transformOrigin = x + "% " + y + "%";
  });

  const thumbs = document.createElement("div");
  thumbs.className = "gallery-thumbs";

  function showImage(image, button) {
    mainImage.src = image.path;
    mainImage.alt = image.alt;
    thumbs.querySelectorAll("button").forEach(function (b) {
      b.classList.toggle("active", b === button);
    });
  }

  const photos = product.images.filter((photo, index, all) => all.findIndex(item => item.path === photo.path) === index);
  photos.forEach(function (image, index) {
    const button = document.createElement("button");
    button.type = "button";
    button.setAttribute("aria-label", "Show image " + (index + 1));

    const thumb = document.createElement("img");
    thumb.src = image.path;
    thumb.alt = "";
    button.append(thumb);

    button.addEventListener("click", function () {
      showImage(image, button);
    });

    thumbs.append(button);
    if (index === 0) {
      showImage(image, button);
    }
  });

  gallery.append(zoomBox, thumbs);
  return gallery;
}

function renderOptions(product) {
  const box = document.createElement("div");
  box.className = "product-options";

  product.options.forEach(function (option) {
    const label = document.createElement("label");
    label.textContent = option.name + ": ";

    const select = document.createElement("select");
    select.name = option.name;

    option.values.forEach(function (item) {
      const choice = document.createElement("option");
      choice.value = item.id;
      choice.textContent = item.value;
      select.append(choice);
    });

    label.append(select);
    box.append(label);
  });

  return box;
}

function renderQuote(product) {
  const box = document.createElement("div");
  box.className = "product-quote";

  const openButton = document.createElement("button");
  openButton.type = "button";
  openButton.textContent = "Request a Quote";

  const message = document.createElement("p");
  message.setAttribute("role", "status");

  const dialog = document.createElement("dialog");
  dialog.className = "quote-dialog";

  const form = document.createElement("form");

  const heading = document.createElement("h2");
  heading.textContent = "Request a quote";

  const productName = document.createElement("p");
  productName.textContent = product.name;

  form.append(heading, productName);

  function addField(labelText, type, name, required) {
    const label = document.createElement("label");
    label.textContent = labelText;

    let input;
    if (type === "textarea") {
      input = document.createElement("textarea");
      input.rows = 4;
    } else {
      input = document.createElement("input");
      input.type = type;
    }
    input.name = name;
    input.required = required;

    label.append(input);
    form.append(label);
  }

  addField("Full name", "text", "name", true);
  addField("Email", "email", "email", true);
  addField("Company", "text", "company", false);
  addField("Quantity needed", "number", "quantity", true);
  addField("Message", "textarea", "message", false);

  const sendButton = document.createElement("button");
  sendButton.type = "submit";
  sendButton.textContent = "Send request";

  const cancelButton = document.createElement("button");
  cancelButton.type = "button";
  cancelButton.className = "quote-cancel";
  cancelButton.textContent = "Cancel";

  form.append(sendButton, cancelButton);
  dialog.append(form);

  openButton.addEventListener("click", function () {
    dialog.showModal();
  });

  cancelButton.addEventListener("click", function () {
    dialog.close();
  });

  form.addEventListener("submit", function (event) {
    event.preventDefault();
    const data = Object.fromEntries(new FormData(form));
    data.product_id = product.id;

    // The quotes API will be called here later.
    console.log(data);

    form.reset();
    dialog.close();
    message.textContent = "Thank you. Your quote request is ready to be sent.";
  });

  box.append(openButton, message, dialog);
  return box;
}

function renderProduct(product) {
  const page = document.getElementById("product-page");
  page.replaceChildren();

  const breadcrumb = document.createElement("nav");
  breadcrumb.className = "breadcrumb";
  breadcrumb.setAttribute("aria-label", "Breadcrumb");

  const catalogueLink = document.createElement("a");
  catalogueLink.href = "all-products.html";
  catalogueLink.textContent = "Catalogue";

  const categoryName = document.createElement("span");
  categoryName.textContent = product.category.name;

  const current = document.createElement("span");
  current.textContent = product.name;

  breadcrumb.append(catalogueLink, " / ", categoryName, " / ", current);

  const title = document.createElement("h1");
  title.textContent = product.name;

  const price = document.createElement("p");
  price.className = "product-price";
  price.textContent = Number(product.price).toFixed(3) + " " + product.currency;

  const summary = document.createElement("p");
  summary.textContent = product.short_description;

  const options = renderOptions(product);
  const purchase = addToCartForm(product, null, () => Array.from(options.querySelectorAll("select"), select => Number(select.value)));
  const info = document.createElement("div");
  info.className = "product-info";
  info.append(
    title,
    price,
    summary,
    options,
    purchase,
  );

  const layout = document.createElement("div");
  layout.className = "product-layout";
  layout.append(renderGallery(product), info);

  page.append(breadcrumb, layout);
  document.title = product.name + ' | Alqoud Gifts';
}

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
    const reviewsRoot = el('div', { id: 'reviews-root' });
    renderReviews(reviewsRoot, product.id);
    return [reviewsRoot];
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

async function renderRelated(products) {
    if (!products || !products.length) return;
    const images = await imageManifest();
    $('#related-grid').replaceChildren(...products.slice(0, 4).map(product => ProductCard(product, { images })));
    $('#related-products').hidden = false;
}

async function loadProduct() {
  if (!slug) {
    status.textContent = "No product selected.";
    return;
  }

  try {
    const response = await fetch(
      "../api/product.php?slug=" + encodeURIComponent(slug),
    );
    const result = await response.json();

    if (!result.success) {
      status.textContent = "Product not found.";
      return;
    }

    const product = result.data;
    status.hidden = true;
    renderProduct(product);
    tabsRoot.replaceChildren(...buildTabs(product));
    tabsRoot.removeAttribute('aria-busy');
    await renderRelated(product.related);
  } catch (error) {
    status.textContent = "Something went wrong. Please try again.";
  }
}

loadProduct();
