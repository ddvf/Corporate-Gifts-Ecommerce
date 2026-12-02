import { addToCartForm } from './cart-handoff.js';
import { el } from './common.js';

const status = document.getElementById("product-status");
const params = new URLSearchParams(window.location.search);
const slug = params.get("slug");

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
  dialog.setAttribute("aria-labelledby", "quote-title");

  const form = document.createElement("form");

  const heading = document.createElement("h2");
  heading.id = "quote-title";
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
    return input;
  }

  addField("Full name", "text", "name", true).maxLength = 120;
  addField("Email", "email", "email", true).maxLength = 254;
  addField("Company", "text", "company", true).maxLength = 160;
  const quantity = addField("Quantity needed", "number", "quantity", true);
  quantity.min = "1";
  quantity.max = "1000000";
  addField("Message", "textarea", "message", false).maxLength = 3000;
  const formStatus = el("p", { role: "status" });

  const sendButton = document.createElement("button");
  sendButton.type = "submit";
  sendButton.textContent = "Send request";

  const cancelButton = document.createElement("button");
  cancelButton.type = "button";
  cancelButton.className = "quote-cancel";
  cancelButton.textContent = "Cancel";

  form.append(formStatus, sendButton, cancelButton);
  dialog.append(form);

  openButton.addEventListener("click", function () {
    message.textContent = "";
    formStatus.textContent = "";
    dialog.showModal();
  });

  cancelButton.addEventListener("click", function () {
    dialog.close();
  });

  dialog.addEventListener("cancel", function (event) {
    if (sendButton.disabled) event.preventDefault();
  });

  form.addEventListener("submit", async function (event) {
    event.preventDefault();
    if (sendButton.disabled) return;
    const data = new FormData(form);
    data.set("product", product.name);
    sendButton.disabled = cancelButton.disabled = true;
    formStatus.textContent = "Sending request…";
    try {
      const response = await fetch("../api/quotes.php", { method: "POST", body: data });
      const result = await response.json();
      if (!response.ok || !result.success) {
        formStatus.textContent = result.message || "Your request could not be sent. Please try again.";
        return;
      }
      form.reset();
      dialog.close();
      message.textContent = `Quote request ${result.data.request_id} received.`;
    } catch {
      formStatus.textContent = "Your request could not be confirmed. Please check your connection.";
    } finally {
      sendButton.disabled = cancelButton.disabled = false;
    }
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
    renderQuote(product),
  );

  const layout = document.createElement("div");
  layout.className = "product-layout";
  layout.append(renderGallery(product), info);

  page.append(breadcrumb, layout);
  document.title = product.name + ' | Alqoud Gifts';
  loadReviews(product.id);
}

async function loadReviews(productId) {
  const section = document.querySelector('#product-reviews');
  section.hidden = false;
  const list = section.querySelector('[data-reviews]');
  const status = section.querySelector('[role="status"]');
  const form = section.querySelector('form');
  const endpoint = '../api/reviews.php';
  async function refresh() {
    const response = await fetch(endpoint + '?product_id=' + productId);
    const result = await response.json();
    if (!response.ok || !result.success) throw new Error('Reviews are temporarily unavailable.');
    const { reviews, count, average } = result.data;
    list.replaceChildren(el('p', { text: count ? `${average}/5 from ${count} reviews` : 'No reviews yet.' }));
    for (const review of reviews) {
      list.append(el('article', {}, el('strong', { text: `${review.name} · ${review.rating}/5` }), el('p', { text: review.comment })));
    }
  }
  form.addEventListener('submit', async event => {
    event.preventDefault();
    const submit = form.querySelector('button');
    if (submit.disabled) return;
    submit.disabled = true;
    try {
      const body = { product_id: productId, name: form.elements.name.value, rating: Number(form.elements.rating.value), comment: form.elements.comment.value };
      const response = await fetch(endpoint, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });
      const result = await response.json();
      if (!response.ok || !result.success) throw new Error(result.message || 'Review could not be saved.');
      form.reset();
      status.textContent = 'Thank you for your review.';
      await refresh();
    } catch (error) { status.textContent = error.message; }
    finally { submit.disabled = false; }
  });
  try { await refresh(); } catch (error) { status.textContent = error.message; }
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
  } catch (error) {
    status.textContent = "Something went wrong. Please try again.";
  }
}

loadProduct();
