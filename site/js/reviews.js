import { el } from './common.js';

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
        el('p', {}, el('a', { href: 'login.html', text: 'Sign in' }), ' to write a review.'));
}

export async function renderReviews(root, productId) {
    const summary = el('p', { class: 'review-summary', text: 'Loading reviews…' });
    const list = el('ul', { class: 'review-list' });
    const formArea = el('div');
    root.replaceChildren(summary, list, formArea);

    function buildForm(userName) {
        const rating = el('select', { id: 'review-rating', name: 'rating', required: true },
            el('option', { value: '', text: 'Choose a rating' }),
            ...[5, 4, 3, 2, 1].map(value => el('option', { value, text: `${value} ${value === 1 ? 'star' : 'stars'}` })));
        const comment = el('textarea', { id: 'review-comment', name: 'comment', rows: 4, maxlength: 1000, required: true });
        const submit = el('button', { type: 'submit', class: 'review-submit', text: 'Submit review' });
        const message = el('p', { class: 'review-message', role: 'status' });

        const form = el('form', { class: 'review-form', novalidate: true },
            el('h3', { text: 'Write a review' }),
            el('p', { class: 'review-as', text: `Posting as ${userName}` }),
            el('label', { for: 'review-rating', text: 'Rating' }), rating,
            el('label', { for: 'review-comment', text: 'Your review' }), comment,
            submit, message);

        form.addEventListener('submit', async event => {
            event.preventDefault();
            message.className = 'review-message';
            message.textContent = '';

            if (!rating.value || !comment.value.trim()) {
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
                        rating: Number(rating.value),
                        comment: comment.value.trim(),
                    }),
                });
                form.reset();
                message.textContent = 'Thank you for your review.';
                await load({ keepForm: true });
            } catch (error) {
                message.classList.add('is-error');
                message.textContent = error.message;
                if (error.status === 401) await load();
            } finally {
                submit.disabled = false;
            }
        });

        return form;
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