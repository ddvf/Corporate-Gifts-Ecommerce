import { $, el, api, button, imageManifest, imageNode, dateLabel, statusBox, pagination, route } from './common.js';

let assets = {};
const assetsReady = imageManifest().then(records => { assets = records; });
const fileKey = post => (post.image || '').split('/').pop().replace(/\.[^.]+$/, '');
const asset = post => assets[fileKey(post)] || Object.values(assets).find(record => record.image === post.image);
const postURL = slug => route('blog-post.html', { slug });
const textLink = (text, href) => el('a', { class: 'text-link', text, href });
const byline = post => el('p', { class: 'byline' }, el('time', { datetime: post.published_at?.split(' ')[0], text: dateLabel(post.published_at) }), ' · ', post.author);
function card(post, index) {
  const href = postURL(post.slug);
  const record = asset(post);
  return el('article', { class: 'story-card' },
    el('a', { href, tabindex: '-1', 'aria-hidden': 'true' }, imageNode(record?.image || post.image, '', 'story-photo', index === 0, {
      preview: record?.preview, sizes: '(max-width: 430px) 92vw, (max-width: 700px) 40vw, (max-width: 1320px) 28vw, 370px'
    })),
    el('div', { class: 'story-copy' }, byline(post), el('h3', {}, el('a', { href, text: post.title })), el('p', { text: post.excerpt }), textLink('Read article', href)));
}

let listRequest;
const perPage = 3;
function navigate(page, query) {
  const params = new URLSearchParams();
  if (page > 1) params.set('page', page);
  if (query) params.set('search', query);
  history.pushState({}, '', 'blog.html' + (params.size ? '?' + params : ''));
  loadList();
  $('#post-list').scrollIntoView({ block: 'start' });
}
async function loadList() {
  listRequest?.abort();
  const controller = listRequest = new AbortController();
  const params = new URLSearchParams(location.search);
  const page = Math.max(1, Math.min(10000, parseInt(params.get('page'), 10) || 1));
  const query = (params.get('search') || '').trim().slice(0, 100);
  const list = $('#post-list');
  $('#article-search').value = query;
  list.setAttribute('aria-busy', 'true');
  list.replaceChildren(el('p', { text: 'Loading stories…' }));
  $('#pagination').replaceChildren();
  $('#story-count').textContent = '';
  try {
    let data, meta;
    if (query) {
      // Sara's blog API paginates without a search parameter. Search every
      // published title and excerpt, including those beyond the current page.
      let batch = await api('blog.php', { page: 1, per_page: 24 }, controller.signal);
      const stories = [...batch.data];
      for (let i = 2; i <= batch.meta.total_pages; i++) {
        const next = await api('blog.php', { page: i, per_page: 24 }, controller.signal);
        stories.push(...next.data);
      }
      const matches = stories.filter(post => (post.title + ' ' + post.excerpt).toLowerCase().includes(query.toLowerCase()));
      meta = { page, total: matches.length, total_pages: Math.ceil(matches.length / perPage) };
      if (page > 1 && page > meta.total_pages) throw Object.assign(new Error('This results page does not exist.'), { status: 404 });
      data = matches.slice((page - 1) * perPage, page * perPage);
    } else ({ data, meta } = await api('blog.php', { page, per_page: perPage }, controller.signal));
    await assetsReady;
    if (controller.signal.aborted) return;
    $('#story-count').textContent = meta.total + (meta.total === 1 ? ' article' : ' articles');
    list.replaceChildren(...(data.length ? data.map(card) : [statusBox('No stories found', 'Try another search or view all journal articles.', textLink('View all articles', 'blog.html'))]));
    $('#pagination').replaceChildren(pagination(meta, p => navigate(p, query)));
  } catch (error) {
    if (!controller.signal.aborted) list.replaceChildren(statusBox('Stories unavailable', error.message, error.status === 404 ? textLink('View all articles', 'blog.html') : button('Try again', loadList)));
  } finally { if (!controller.signal.aborted) list.setAttribute('aria-busy', 'false'); }
}

async function loadPost() {
  const article = $('#article');
  const slug = new URLSearchParams(location.search).get('slug');
  try {
    if (!slug) throw Object.assign(new Error('Choose a story from the journal.'), { status: 404 });
    const [{ data }] = await Promise.all([api('blog-post.php', { slug }), assetsReady]);
    document.title = data.title + ' | AlQoud Gifts';
    const title = el('header', { class: 'article-intro' }, el('p', { class: 'eyebrow', text: 'AlQoud Blog' }), el('h1', { text: data.title }), el('p', { class: 'standfirst', text: data.excerpt }), byline(data));
    const body = el('div', { class: 'article-body' });
    for (const para of data.content.split(/\r?\n\s*\r?\n/).filter(Boolean)) body.append(el('p', { text: para }));
    article.replaceChildren(title, imageNode(asset(data)?.image || data.image, '', 'article-photo', true), body,
      el('nav', { class: 'article-nav', 'aria-label': 'After the article' }, textLink('Back to the blog', 'blog.html'), textLink('Browse gifts', 'all-products.html')));
  } catch (error) {
    const unavailable = error.status === 404 || error.status === 400;
    article.replaceChildren(statusBox(unavailable ? 'Article not found' : 'Article unavailable', error.message, unavailable ? textLink('Back to the blog', 'blog.html') : button('Try again', loadPost)));
  } finally { article.setAttribute('aria-busy', 'false'); }
}
if (document.body.dataset.page === 'post') loadPost();
else {
  $('#journal-search').addEventListener('submit', e => { e.preventDefault(); navigate(1, $('#article-search').value.trim()); });
  window.addEventListener('popstate', loadList);
  loadList();
}
