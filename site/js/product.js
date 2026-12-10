import { $, api, el, imageManifest, preview, storeFetch } from "./common.js";
import { renderReviews } from "./reviews.js";
import { ProductCard } from "./product-card.js";

const status = document.getElementById("product-status");
const params = new URLSearchParams(window.location.search);
const slug = params.get("slug");
const tabsRoot = document.getElementById("product-tabs");

function renderGallery(product) {
  const zoomBox = document.getElementById("gallery-zoom");
  const mainImage = document.getElementById("gallery-main");
  const thumbs = document.getElementById("gallery-thumbs");
  const template = document.getElementById("thumb-template");
  thumbs.replaceChildren();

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

  function showImage(image, button) {
    mainImage.src = image.path;
    mainImage.alt = image.alt;
    thumbs.querySelectorAll("button").forEach(function (b) {
      b.classList.toggle("active", b === button);
    });
  }

  const photos = product.images.filter(
    (photo, index, all) =>
      all.findIndex((item) => item.path === photo.path) === index,
  );

  photos.forEach(function (image, index) {
    const copy = template.content.cloneNode(true);
    const button = copy.querySelector("button");
    button.setAttribute("aria-label", "Show image " + (index + 1));
    button.querySelector("img").src = image.path;
    button.addEventListener("click", function () {
      showImage(image, button);
    });
    thumbs.append(copy);
    if (index === 0) {
      showImage(image, button);
    }
  });
}

function renderOptions(product) {
  const box = document.getElementById("product-options");
  const template = document.getElementById("option-template");
  box.replaceChildren();

  product.options.forEach(function (option) {
    const row = template.content.cloneNode(true);
    row.querySelector("[data-option-name]").textContent = option.name + ": ";

    const select = row.querySelector("select");
    select.name = option.name;
    option.values.forEach(function (item) {
      select.add(new Option(item.value, item.id));
    });

    box.append(row);
  });

  return box;
}

function setupQuote(product) {
  const dialog = document.getElementById("quote-dialog");
  const form = document.getElementById("quote-form");
  const message = document.getElementById("quote-message");

  document.getElementById("quote-product").textContent = product.name;

  document.getElementById("quote-open").addEventListener("click", function () {
    dialog.showModal();
  });

  document
    .getElementById("quote-cancel")
    .addEventListener("click", function () {
      dialog.close();
    });

  form.addEventListener("submit", async function (event) {
    event.preventDefault();

    const submitButton = form.querySelector('button[type="submit"]');
    const errorLine = document.getElementById("quote-error");
    if (submitButton.disabled) return;

    submitButton.disabled = true;
    errorLine.textContent = "";

    const body = new FormData(form);
    body.set("product", product.name);

    try {
      const response = await storeFetch("../api/quotes.php", {
        method: "POST",
        body: body,
      });
      const result = await response.json();

      if (!response.ok || !result.success) {
        throw new Error(
          result.message || "Your quote request could not be sent.",
        );
      }

      form.reset();
      dialog.close();
      message.textContent = preview ? "Quote reference: " + result.data.request_id : "Thank you. Your quote request has been sent.";
    } catch (error) {
      errorLine.textContent = error.message;
    } finally {
      submitButton.disabled = false;
    }
  });
}

function setupCart(product, options) {
  const form = document.getElementById("cart-form");
  const quantity = document.getElementById("quantity");
  const down = document.getElementById("quantity-down");
  const up = document.getElementById("quantity-up");
  const button = form.querySelector(".buy-button");
  const message = document.getElementById("cart-message");

  function updateSteps() {
    down.disabled = !(quantity.valueAsNumber > Number(quantity.min));
    up.disabled = quantity.valueAsNumber >= Number(quantity.max);
  }
  updateSteps();

  down.addEventListener("click", function () {
    quantity.stepDown();
    updateSteps();
  });
  up.addEventListener("click", function () {
    quantity.stepUp();
    updateSteps();
  });
  quantity.addEventListener("input", updateSteps);

  form.addEventListener("submit", async function (event) {
    event.preventDefault();
    if (button.disabled || !quantity.reportValidity()) return;

    button.disabled = true;
    message.textContent = "";

    const payload = {
      product_id: product.id,
      quantity: quantity.valueAsNumber,
      option_ids: Array.from(
        options.querySelectorAll("select"),
        function (select) {
          return Number(select.value);
        },
      ),
    };

    try {
      const response = await storeFetch("../api/cart.php", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Accept: "application/json",
        },
        body: JSON.stringify(payload),
      });
      const result = response.status === 204 ? null : await response.json();

      if (!response.ok || (result && result.success !== true)) {
        throw new Error(
          (result && result.message) || "The cart could not add this item.",
        );
      }
      location.assign("cart.html");
    } catch (error) {
      message.textContent = error.message;
    } finally {
      button.disabled = false;
    }
  });
}

function renderProduct(product) {
  const categoryLink = document.getElementById("product-category");
  categoryLink.textContent = product.category.name;
  categoryLink.href =
    "category.html?slug=" + encodeURIComponent(product.category.slug);
  document.getElementById("product-breadcrumb-name").textContent = product.name;
  document.getElementById("product-title").textContent = product.name;
  document.getElementById("product-price").textContent =
    product.price === null ? "Price on request" : Number(product.price).toFixed(3) + " " + product.currency;
  document.getElementById("product-summary").textContent =
    product.short_description;

  const options = renderOptions(product);
  renderGallery(product);
  if (product.price === null) {
    document.getElementById("cart-form").remove();
  } else {
    setupCart(product, options);
  }
  setupQuote(product);
  if (location.hash === "#request-quote") document.getElementById("quote-open").click();
  const sourcePage = product.specification_items.find(item => item.label === "Catalogue page");
  if (sourcePage && /^[1-9][0-9]*$/.test(sourcePage.value)) {
    document.getElementById("product-summary").after(el("a", {
      href: "assets/alqoud-gifts-catalogue.pdf#page=" + sourcePage.value,
      target: "_blank", rel: "noopener noreferrer", text: "View in the catalogue"
    }));
  }

  document.getElementById("product-page").hidden = false;
  document.title = product.name + " | Alqoud Gifts";
}

const TABS = [
  { id: "description", label: "Description" },
  { id: "specifications", label: "Specifications" },
  { id: "reviews", label: "Reviews" },
];

const empty = (text) => el("p", { class: "tabs-empty", text });

function descriptionPanel(product) {
  const parts = (product.description || "")
    .split(/\n\s*\n/)
    .map((p) => p.trim())
    .filter(Boolean);
  return parts.length
    ? parts.map((p) => el("p", { text: p }))
    : [empty("No description yet.")];
}

function specificationsPanel(product) {
  const items = product.specification_items || [];
  if (!items.length)
    return [empty("No specifications listed for this product.")];
  return [
    el(
      "dl",
      { class: "spec-list" },
      items.flatMap((item) => [
        el("dt", { text: item.label }),
        el("dd", { text: item.value }),
      ]),
    ),
  ];
}

function reviewsPanel(product) {
  const reviewsRoot = el("div", { id: "reviews-root" });
  renderReviews(reviewsRoot, product.id);
  return [reviewsRoot];
}

const BUILDERS = {
  description: descriptionPanel,
  specifications: specificationsPanel,
  reviews: reviewsPanel,
};

function buildTabs(product) {
  const buttons = {};
  const panels = {};

  const list = el("div", {
    class: "tab-list",
    role: "tablist",
    "aria-label": "Product information",
  });

  function select(id, { focus = false, updateHash = true } = {}) {
    for (const tab of TABS) {
      const active = tab.id === id;
      buttons[tab.id].setAttribute("aria-selected", String(active));
      buttons[tab.id].tabIndex = active ? 0 : -1;
      panels[tab.id].hidden = !active;
    }
    if (focus) buttons[id].focus();
    if (updateHash)
      history.replaceState(
        null,
        "",
        `${location.pathname}${location.search}#${id}`,
      );
  }

  for (const tab of TABS) {
    buttons[tab.id] = el("button", {
      type: "button",
      role: "tab",
      class: "tab-button",
      id: `tab-${tab.id}`,
      "aria-controls": `panel-${tab.id}`,
      "aria-selected": "false",
      tabindex: "-1",
      text: tab.label,
    });
    buttons[tab.id].addEventListener("click", () => select(tab.id));
    panels[tab.id] = el(
      "div",
      {
        role: "tabpanel",
        class: "tab-panel",
        id: `panel-${tab.id}`,
        "aria-labelledby": `tab-${tab.id}`,
        tabindex: "0",
        hidden: true,
      },
      BUILDERS[tab.id](product),
    );
    list.append(buttons[tab.id]);
  }

  list.addEventListener("keydown", (event) => {
    const index = TABS.findIndex(
      (tab) => buttons[tab.id] === document.activeElement,
    );
    if (index < 0) return;
    const last = TABS.length - 1;
    const next = {
      ArrowRight: index === last ? 0 : index + 1,
      ArrowLeft: index === 0 ? last : index - 1,
      Home: 0,
      End: last,
    }[event.key];
    if (next === undefined) return;
    event.preventDefault();
    select(TABS[next].id, { focus: true });
  });

  const fromHash = () =>
    TABS.find((tab) => `#${tab.id}` === location.hash)?.id || TABS[0].id;
  window.addEventListener("hashchange", () =>
    select(fromHash(), { updateHash: false }),
  );
  select(fromHash(), { updateHash: false });

  return [list, ...TABS.map((tab) => panels[tab.id])];
}

async function renderRelated({ related = [], complementary = [] }) {
  const products = [...related, ...complementary].slice(0, 4);
  if (!products.length) return;
  const images = await imageManifest();
  $("#related-grid").replaceChildren(
    ...products.map((product) => ProductCard(product, { images })),
  );
  if (complementary.length) $("#related-products h2").textContent = "You may also like";
  $("#related-products").hidden = false;
}

function showProductError(message, retry = false) {
  status.replaceChildren(
    el("span", { text: message }),
    " ",
    el("a", { href: "all-products.html", text: "Browse all products" }),
  );
  if (retry) {
    const button = el("button", { type: "button", text: "Try again" });
    button.addEventListener("click", loadProduct);
    status.append(" ", button);
  }
}

async function loadProduct() {
  if (!slug) {
    showProductError("No product selected.");
    return;
  }

  status.textContent = "Loading…";
  let product;
  try {
    product = (await api("product.php", { slug })).data;
  } catch (error) {
    if (error.status === 400 || error.status === 404) {
      showProductError("Product not found.");
    } else {
      showProductError("Product temporarily unavailable.", true);
    }
    return;
  }

  renderProduct(product);
  tabsRoot.replaceChildren(...buildTabs(product));
  tabsRoot.hidden = false;
  status.hidden = true;
  await renderRelated(product);
}

loadProduct();
