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

  product.images.forEach(function (image, index) {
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

  const qtyLabel = document.createElement("label");
  qtyLabel.textContent = "Quantity: ";

  const qty = document.createElement("input");
  qty.type = "number";
  qty.id = "quantity";
  qty.min = 1;
  qty.value = 1;

  qtyLabel.append(qty);
  box.append(qtyLabel);

  return box;
}

function renderActions(product) {
  const box = document.createElement("div");
  box.className = "product-actions";

  const addButton = document.createElement("button");
  addButton.type = "button";
  addButton.textContent = "Add to Cart";

  const message = document.createElement("p");
  message.setAttribute("role", "status");

  addButton.addEventListener("click", function () {
    const quantity = parseInt(document.getElementById("quantity").value, 10);

    if (!quantity || quantity < 1) {
      message.textContent = "Please enter a quantity of 1 or more.";
      return;
    }

    const optionIds = [];
    document
      .querySelectorAll(".product-options select")
      .forEach(function (select) {
        optionIds.push(Number(select.value));
      });

    // The cart API will be called here later.
    console.log({
      product_id: product.id,
      option_ids: optionIds,
      quantity: quantity,
    });
    message.textContent =
      "Ready to add " + quantity + " x " + product.name + " to the cart.";
  });

  box.append(addButton, message);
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

  const info = document.createElement("div");
  info.className = "product-info";
  info.append(
    title,
    price,
    summary,
    renderOptions(product),
    renderActions(product),
    renderQuote(product),
  );

  const layout = document.createElement("div");
  layout.className = "product-layout";
  layout.append(renderGallery(product), info);

  page.append(breadcrumb, layout);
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
