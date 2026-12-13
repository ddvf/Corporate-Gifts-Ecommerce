// Included only in the GitHub Pages build. Browser requests to the shop API end here.
const storageKey = 'alqoud-gifts:pages:v2';
const fixtures = [
  { id: 'customer', name: 'Sample Customer', email: 'customer@example.com', role: 'customer' },
  { id: 'dealer', name: 'Sample Dealer', email: 'dealer@example.com', role: 'dealer' },
];

function readState() {
  const value = sessionStorage.getItem(storageKey);
  return value ? JSON.parse(value) : {
    lines: [], version: 0, accounts: [], signedIn: null, quotes: [], reviews: [], subscriptions: [], receipts: [],
  };
}
function requireValue(ok, message, status = 400) {
  if (!ok) throw Object.assign(new Error(message), { status });
}
function field(data, name, limit) {
  const value = String(data[name] ?? '').trim();
  requireValue(value.length && value.length <= limit, 'Check the ' + name + ' field.');
  return value;
}
function emailOf(data) {
  const email = field(data, 'email', 254).toLowerCase();
  requireValue(/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email), 'Enter a valid email address.');
  return email;
}
function integer(value, min, max, message) {
  const n = Number(value);
  requireValue(Number.isInteger(n) && n >= min && n <= max, message);
  return n;
}
const reference = kind => kind + '-' + crypto.randomUUID().slice(0, 8).toUpperCase();
const encode = x => new TextEncoder().encode(x);
const hex = buffer => Array.from(new Uint8Array(buffer), x => x.toString(16).padStart(2, '0')).join('');
async function passwordHash(password, salt) {
  const key = await crypto.subtle.importKey('raw', encode(password), 'PBKDF2', false, ['deriveBits']);
  return hex(await crypto.subtle.deriveBits({ name: 'PBKDF2', hash: 'SHA-256', salt: encode(salt), iterations: 160000 }, key, 256));
}
function userFor(state) {
  return [...fixtures, ...state.accounts].find(user => user.id === state.signedIn);
}
function signedIn(state) {
  const user = userFor(state);
  requireValue(user, 'Sign in to continue.', 401);
  return user;
}
function profile(user) {
  return { id: user.id, name: user.name, email: user.email, role: user.role };
}

function cart(state) {
  const count = state.lines.reduce((sum, item) => sum + item.quantity, 0);
  return { items: state.lines, item_count: count, version: String(state.version) };
}

// A saved cart can outlive a catalogue update. Check its own product pages
// so that opening the home page never needs the full catalogue index.
async function removeRetiredLines(state, file) {
  const available = await Promise.all(state.lines.map(async line => {
    try {
      const product = await file('products/' + encodeURIComponent(line.slug) + '.json');
      return product.id === line.product_id && product.sku === line.sku;
    } catch (error) {
      if (error.status === 404) return false;
      throw error;
    }
  }));
  if (available.every(Boolean)) return;
  state.lines = state.lines.filter((_, index) => available[index]);
  state.version++;
  sessionStorage.setItem(storageKey, JSON.stringify(state));
}

async function editCart(state, method, data, file) {
  if (method === 'GET') return cart(state);
  const id = Number(data.product_id);
  const options = data.option_ids ?? [];
  requireValue(Array.isArray(options) && options.every(Number.isInteger), 'Choose valid product options.');
  const ids = [...options].sort((a, b) => a - b);
  const line = state.lines.find(item => item.product_id === id && item.option_ids.join() === ids.join());
  if (method === 'DELETE') {
    state.lines = state.lines.filter(item => item !== line);
  } else {
    const qty = integer(data.quantity, 50, 65535, 'Enter a whole quantity from 50 to 65,535.');
    if (method === 'PUT') {
      requireValue(line, 'This item is no longer in your quote basket.', 409);
      line.quantity = qty;
    } else if (line) {
      line.quantity = integer(line.quantity + qty, 50, 65535, 'A quote item can contain up to 65,535 units.');
    } else {
      const item = (await file('products.json')).find(product => product.id === id);
      requireValue(item, 'Product not found.', 404);
      const labels = [];
      if (ids.length) {
        const detail = await file('products/' + item.slug + '.json');
        for (const group of detail.options) {
          const selected = group.values.filter(option => ids.includes(option.id));
          requireValue(selected.length <= 1, 'Choose one value per option.');
          if (selected.length) labels.push(group.name + ': ' + selected[0].value);
        }
        requireValue(labels.length === ids.length, 'Choose valid product options.');
      }
      state.lines.push({ product_id: id, name: item.name, slug: item.slug, sku: item.sku, image: item.image,
        quantity: qty, option_ids: ids, option_label: labels.join(' · ') });
    }
  }
  state.version++;
  return cart(state);
}

function checkLogo(file) {
  requireValue(file instanceof File && file.size > 0 && file.size <= 2097152 &&
    ['image/png', 'image/jpeg'].includes(file.type), 'Choose a PNG or JPG logo up to 2 MB.');
}

function quotes(state, method, data) {
  if (method === 'GET') {
    const user = signedIn(state);
    return state.quotes.filter(quote => quote.owner === user.id);
  }
  emailOf(data);
  for (const [key, max] of [['name', 120], ['company', 160], ['phone', 40], ['delivery_location', 255]]) field(data, key, max);
  if (data.required_date) {
    const today = new Intl.DateTimeFormat('sv-SE', { timeZone: 'Asia/Bahrain' }).format(new Date());
    requireValue(data.required_date >= today && new Date(data.required_date).toISOString().slice(0,10) === data.required_date,
      'Choose today or a later date.');
  }
  if (data.has_logo || data.logo?.size) checkLogo(data.logo);
  if (data.cart_version !== undefined) {
    requireValue(state.lines.length && data.cart_version === String(state.version),
      'Your selection changed. Refresh and review your gifts.', 409);
    const items = JSON.parse(data.items || '[]');
    requireValue(items.length === state.lines.length, 'Check your gift selection.', 409);
    items.forEach(({ mode, instructions }, index) => {
      requireValue(['shared', 'custom', 'none'].includes(mode) && (instructions || '').length <= 600,
        'Check your branding instructions.');
      if (mode === 'custom') checkLogo(data['logo_' + index]);
      integer(state.lines[index].quantity, 50, 65535, 'Choose at least 50 units per gift.');
    });
    state.lines = [];
    state.version++;
  } else {
    field(data, 'product', 200);
    integer(data.quantity, 50, 1000000, 'Choose at least 50 units.');
  }
  // Keep only receipt metadata in this tab. No contact details, artwork or notes.
  const receipt = { reference: reference('AQ'), owner: state.signedIn,
    created_at: new Date().toISOString().slice(0, 10), status: 'Preview' };
  state.quotes.unshift(receipt);
  return receipt;
}

function reviews(state, method, data, params) {
  const id = integer(method === 'GET' ? params.get('product_id') : data.product_id, 1, Number.MAX_SAFE_INTEGER, 'Choose a product.');
  if (method === 'POST') {
    const user = signedIn(state);
    const review = { product_id: id, name: user.name, rating: integer(data.rating, 1, 5, 'Choose a rating.'),
      comment: field(data, 'comment', 1000), created_at: new Date().toISOString() };
    state.reviews.unshift(review);
  }
  const rows = state.reviews.filter(review => review.product_id === id);
  const sum = rows.reduce((n, review) => n + review.rating, 0);
  return { reviews: rows, count: rows.length, average: rows.length ? +(sum / rows.length).toFixed(1) : null, user: userFor(state)?.name ?? null };
}

const methods = {
  'cart.php': ['GET', 'POST', 'PUT', 'DELETE'], 'reviews.php': ['GET', 'POST'],
  'register.php': ['POST'], 'login.php': ['POST'], 'sample-login': ['POST'], 'logout.php': ['POST'], 'me.php': ['GET'],
  'dealer.php': ['GET'], 'quotes.php': ['GET', 'POST'], 'contact.php': ['POST'], 'newsletter.php': ['POST'],
};

async function processRequest(path, options, file) {
  const url = new URL(path, document.baseURI);
  const name = url.pathname.split('/').pop();
  const method = options.method || 'GET';
  requireValue(methods[name]?.includes(method), 'This action is unavailable.', 405);
  const data = options.body instanceof FormData ? Object.fromEntries(options.body) : JSON.parse(options.body || '{}');
  const state = readState();
  if (state.lines.length && (name === 'cart.php' || (name === 'quotes.php' && method === 'POST'))) {
    await removeRetiredLines(state, file);
  }
  let result, message = 'OK';
  switch (name) {
    case 'cart.php': result = await editCart(state, method, data, file); break;
    case 'reviews.php': result = reviews(state, method, data, url.searchParams); break;
    case 'register.php': {
      const email = emailOf(data);
      const display = field(data, 'name', 120);
      const password = String(data.password ?? '');
      requireValue([...password].length >= 8 && encode(password).length <= 72, 'Choose a password between 8 characters and 72 bytes.');
      requireValue(![...state.accounts, ...fixtures].some(user => user.email === email), 'This email is already registered.', 409);
      const salt = crypto.randomUUID();
      state.accounts.push({ id: crypto.randomUUID(), email, name: display, role: 'customer', salt, hash: await passwordHash(password, salt) });
      break;
    }
    case 'sample-login': {
      const sample = fixtures.find(user => user.role === data.role);
      requireValue(sample, 'Choose an account.');
      state.signedIn = sample.id;
      result = profile(sample);
      break;
    }
    case 'login.php': {
      const email = emailOf(data);
      const user = state.accounts.find(account => account.email === email);
      requireValue(user && await passwordHash(String(data.password ?? ''), user.salt) === user.hash, 'Check your email and password.', 401);
      state.signedIn = user.id;
      result = profile(user);
      break;
    }
    case 'logout.php': state.signedIn = null; break;
    case 'me.php': result = profile(signedIn(state)); break;
    case 'dealer.php':
      requireValue(signedIn(state).role === 'dealer', 'Sign in with a dealer account.', 403);
      result = { catalogues: { 'corporate-gifts': 'Corporate Gifts Catalogue', branding: 'Custom Branding Catalogue' },
        faq: [{ question: 'How do I request a quote?', answer: 'Add at least 50 units per gift and send your details from the quote basket.' },
          { question: 'Where can I try my logo?', answer: 'Open Custom Branding and select a PNG or JPG file.' }] };
      break;
    case 'quotes.php': result = quotes(state, method, data); break;
    case 'contact.php':
      field(data, 'name', 120); emailOf(data); field(data, 'message', 5000);
      result = { reference: reference('C') };
      state.receipts.push(result);
      message = 'Message reference: ' + result.reference;
      break;
    case 'newsletter.php': {
      const key = hex(await crypto.subtle.digest('SHA-256', encode(emailOf(data))));
      if (!state.subscriptions.includes(key)) state.subscriptions.push(key);
      message = 'Signup saved for this session.';
      break;
    }
  }
  if (method !== 'GET') sessionStorage.setItem(storageKey, JSON.stringify(state));
  return { success: true, data: result ?? null, message };
}

// Serialize reads and writes within the tab, including requests that await catalogue files.
let queue = Promise.resolve();
export function respond(path, options = {}, file) {
  const task = queue.then(() => processRequest(path, options, file));
  queue = task.catch(() => {});
  return task.then(payload => Response.json(payload), error =>
    Response.json({ success: false, message: error.status ? error.message : 'Could not save this session. Please retry.' }, { status: error.status || 503 }));
}
