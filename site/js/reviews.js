import { el, preview } from './common.js';

const ENDPOINT = '../api/reviews.php';

const stars = rating => '★'.repeat(rating) + '☆'.repeat(5 - rating);

function formatDate(value) {
    const date = new Date(String(value).replace(' ', 'T'));
    return Number.isNaN(date.getTime())
        ? ''
        : date.toLocaleDateString('en-GB', { day: 'numeric', month: 'short', year: 'numeric' });
}

async function request(url, options) {
    let payload, status;
    try {
        const response = await fetch(url, { credentials: 'same-origin', ...options });
        status = response.status;
        payload = await response.json();
    } catch {
        throw new Error('Reviews are temporarily unavailable. Please try again.');
    }
    if (!payload.success) {
        const error = new Error(payload.message || 'Something went wrong. Please try again.');
        error.status = status;
        throw error;
    }
    return payload.data;
}

function reviewItem(review) {
    return el('li', { class: 'review' },
        el('div', { class: 'review-head' },
            el('strong', { text: review.name }),
            el('span', { class: 'review-stars', role: 'img', 'aria-label': `${review.rating} out of 5`, text: stars(review.rating) }),
            el('time', { class: 'review-date', text: formatDate(review.created_at) })),
        el('p', { text: review.comment }));
}

function renderSummary(box, data) {
    if (!data.count) {
        box.replaceChildren(el('span', { text: 'No reviews yet. Be the first to write one.' }));
        return;
    }
    box.replaceChildren(
        el('span', { text: `${data.average} out of 5` }),
        el('span', { text: `${data.count} ${data.count === 1 ? 'review' : 'reviews'}` }));
}

function signInPrompt() {
    return el('div', { class: 'review-form' },
        el('h3', { text: 'Write a review' }),
        el('p', {}, el('a', { href: 'login.html', class: 'review-signin',  text: 'Sign in' }), ' to write a review.'));
}

function starRating() {
    const row = el('div', { class: 'star-row' });
    for (const value of [5, 4, 3, 2, 1]) {
        row.append(
            el('input', { type: 'radio', name: 'rating', id: `star-${value}`, value }),
            el('label', { for: `star-${value}`, title: `${value} ${value === 1 ? 'star' : 'stars'}`, text: '★' }));
    }
    return el('fieldset', { class: 'star-rating' }, el('legend', { text: 'Rating' }), row);
}

export async function renderReviews(root, productId) {
    if (preview) {
        root.textContent = 'Customer reviews are available on the live store.';
        return;
    }
    const summary = el('p', { class: 'review-summary', text: 'Loading reviews…' });
    const list = el('ul', { class: 'review-list' });
    const formArea = el('div');
    root.replaceChildren(summary, list, formArea);

    function buildForm(userName) {
        const comment = el('textarea', { id: 'review-comment', name: 'comment', rows: 4, maxlength: 1000, required: true });
        const submit = el('button', { type: 'submit', class: 'btn buy-button', text: 'Submit review' });
        const message = el('p', { class: 'review-message', role: 'status' });
        const notice = el('p', { class: 'review-message', role: 'status' });
        const close = el('button', { type: 'button', class: 'dialog-close', 'aria-label': 'Close review form', text: '×' });

        const form = el('form', { class: 'review-form', novalidate: true },
            el('h2', { text: 'Write a review' }),
            el('label', { for: 'review-name', text: 'Your name' }),
            el('input', { id: 'review-name', type: 'text', value: userName, readonly: true }),
            starRating(),
            el('label', { for: 'review-comment', text: 'Your review' }), comment,
            submit, message);

        const dialog = el('dialog', { class: 'product-dialog review-dialog', 'aria-label': 'Write a review' }, close, form);
        const open = el('button', { type: 'button', class: 'btn buy-button', text: 'Write a review' });
        open.addEventListener('click', () => {
            notice.textContent = '';
            message.textContent = '';
            dialog.showModal();
        });
        close.addEventListener('click', () => dialog.close());

        form.addEventListener('submit', async event => {
            event.preventDefault();
            message.className = 'review-message';
            message.textContent = '';

            const ratingValue = form.querySelector('input[name="rating"]:checked')?.value;
            if (!ratingValue || !comment.value.trim()) {
                message.classList.add('is-error');
                message.textContent = 'Please choose a rating and write a review.';
                return;
            }

            submit.disabled = true;
            try {
                await request(ENDPOINT, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
                    body: JSON.stringify({
                        product_id: productId,
                        rating: Number(ratingValue),
                        comment: comment.value.trim(),
                    }),
                });
                form.reset();
                dialog.close();
                notice.textContent = 'Thank you for your review.';
                await load({ keepForm: true });
            } catch (error) {
                message.classList.add('is-error');
                message.textContent = error.message;
                if (error.status === 401) await load();
            } finally {
                submit.disabled = false;
            }
        });

        return el('div', { class: 'review-write' }, open, notice, dialog);
    }

    async function load({ keepForm = false } = {}) {
        try {
            const data = await request(`${ENDPOINT}?${new URLSearchParams({ product_id: productId })}`, { headers: { Accept: 'application/json' } });
            renderSummary(summary, data);
            list.replaceChildren(...data.reviews.map(reviewItem));
            if (!keepForm) formArea.replaceChildren(data.user ? buildForm(data.user) : signInPrompt());
        } catch (error) {
            summary.textContent = error.message;
        }
    }

    await load();
}
