import { addToCartForm } from "./cart-handoff.js";
import { el } from "./common.js";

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

  const photos = product.images.filter(
    (photo, index, all) =>
      all.findIndex((item) => item.path === photo.path) === index,
  );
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
      const response = await fetch("../api/quotes.php", {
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
      message.textContent = "Thank you. Your quote request has been sent.";
    } catch (error) {
      errorLine.textContent = error.message;
    } finally {
      submitButton.disabled = false;
    }
  });
}

function renderProduct(product) {
  document.getElementById("product-category").textContent =
    product.category.name;
  document.getElementById("product-breadcrumb-name").textContent = product.name;
  document.getElementById("product-title").textContent = product.name;
  document.getElementById("product-price").textContent =
    Number(product.price).toFixed(3) + " " + product.currency;
  document.getElementById("product-summary").textContent =
    product.short_description;

  const options = renderOptions(product);
  document
    .getElementById("product-gallery")
    .replaceChildren(renderGallery(product));
  document.getElementById("product-options").replaceChildren(options);
  document
    .getElementById("product-purchase")
    .replaceChildren(
      addToCartForm(product, null, () =>
        Array.from(options.querySelectorAll("select"), (select) =>
          Number(select.value),
        ),
      ),
    );
  setupQuote(product);
  document.getElementById("product-page").hidden = false;
  document.title = product.name + " | Alqoud Gifts";
  loadReviews(product.id);
}

async function loadReviews(productId) {
  const section = document.querySelector("#product-reviews");
  section.hidden = false;
  const list = section.querySelector("[data-reviews]");
  const status = section.querySelector('[role="status"]');
  const form = section.querySelector("form");
  const endpoint = "../api/reviews.php";
  async function refresh() {
    const response = await fetch(endpoint + "?product_id=" + productId);
    const result = await response.json();
    if (!response.ok || !result.success)
      throw new Error("Reviews are temporarily unavailable.");
    const { reviews, count, average } = result.data;
    list.replaceChildren(
      el("p", {
        text: count ? `${average}/5 from ${count} reviews` : "No reviews yet.",
      }),
    );
    for (const review of reviews) {
      list.append(
        el(
          "article",
          {},
          el("strong", { text: `${review.name} · ${review.rating}/5` }),
          el("p", { text: review.comment }),
        ),
      );
    }
  }
  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    const submit = form.querySelector("button");
    if (submit.disabled) return;
    submit.disabled = true;
    try {
      const body = {
        product_id: productId,
        name: form.elements.name.value,
        rating: Number(form.elements.rating.value),
        comment: form.elements.comment.value,
      };
      const response = await fetch(endpoint, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(body),
      });
      const result = await response.json();
      if (!response.ok || !result.success)
        throw new Error(result.message || "Review could not be saved.");
      form.reset();
      status.textContent = "Thank you for your review.";
      await refresh();
    } catch (error) {
      status.textContent = error.message;
    } finally {
      submit.disabled = false;
    }
  });
  try {
    await refresh();
  } catch (error) {
    status.textContent = error.message;
  }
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
