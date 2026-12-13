// Artwork stays in this tab until submission. It is never part of the public catalogue.
const storageKey = 'alqoud-order-artwork-v1';
const limit = 2 * 1024 * 1024;
const allowed = ['image/png', 'image/jpeg'];

function readImage(file) {
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () => resolve(reader.result);
    reader.onerror = () => reject(new Error('The image could not be read.'));
    reader.readAsDataURL(file);
  });
}

export function orderArtwork() {
  const input = document.querySelector('#logo');
  const thumb = document.querySelector('#artwork-thumb');
  const selection = document.querySelector('#artwork-selection');
  const status = document.querySelector('#logo-status');
  const discard = document.querySelector('#discard-file');
  let dataUrl = '';
  let pending = Promise.resolve();
  let sequence = 0;
  let invalid = false;
  try {
    const saved = sessionStorage.getItem(storageKey);
    if (saved && /^data:image\/(png|jpeg);base64,/.test(saved)) dataUrl = saved;
  } catch { /* The current page still supports file selection without storage. */ }

  function paint() {
    selection.hidden = !dataUrl;
    input.hidden = Boolean(dataUrl);
    discard.hidden = !invalid;
    const images = [thumb, ...document.querySelectorAll('.preview-logo')];
    for (const image of images) {
      if (dataUrl) image.src = dataUrl;
      else image.removeAttribute('src');
      image.closest('.mockup')?.classList.toggle('has-logo', Boolean(dataUrl));
    }
  }
  function clear() {
    sequence++;
    input.value = '';
    input.setCustomValidity('');
    dataUrl = '';
    invalid = false;
    status.textContent = '';
    try { sessionStorage.removeItem(storageKey); } catch { /* Storage unavailable. */ }
    paint();
  }
  function readSelection() {
    const file = input.files[0];
    clear();
    if (!file) return;
    const current = sequence;
    pending = (async () => {
      try {
        if (!allowed.includes(file.type) || !file.size || file.size > limit) throw Error();
        const url = await readImage(file);
        const image = new Image();
        image.src = url;
        await image.decode();
        if (current !== sequence) return;
        dataUrl = url;
        paint();
        try {
          sessionStorage.setItem(storageKey, url);
          status.textContent = 'Logo selected.';
        } catch {
          status.textContent = document.body.dataset.page === 'branding'
            ? 'Preview ready. Select your file again in your quote basket because this tab could not save it.'
            : 'Logo selected for this request.';
        }
      } catch {
        if (current !== sequence) return;
        invalid = true;
        status.textContent = 'Choose a valid PNG or JPG file no larger than 2 MB, or discard this file to continue.';
        input.setCustomValidity(status.textContent);
        paint();
      }
    })();
  }
  input.addEventListener('change', readSelection);
  if (input.files.length) readSelection();
  document.querySelector('#remove-logo').addEventListener('click', clear);
  discard.addEventListener('click', clear);
  paint();
  return { clear, async file() {
    let selection;
    do {
      selection = pending;
      await selection;
    } while (selection !== pending);
    if (invalid) throw new Error(status.textContent);
    if (!dataUrl) return null;
    const [header, encoded] = dataUrl.split(',');
    const mime = header.slice(5, header.indexOf(';'));
    const bytes = Uint8Array.from(atob(encoded), c => c.charCodeAt(0));
    return new File([bytes], mime === 'image/png' ? 'logo.png' : 'logo.jpg', { type: mime });
  }};
}
