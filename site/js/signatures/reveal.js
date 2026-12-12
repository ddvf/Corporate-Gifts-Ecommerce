import { makeLights } from './lights.js';
const $ = (id) => document.getElementById(id);
export function createReveal(groups, choose) {
  const journey = $('journey'),
    stage = $('stage'),
    scene = $('boxScene'),
    copy = $('intro');
  const chooser = $('chooser'),
    heading = $('categoryTitle'),
    spark = $('spark'),
    controls = $('controls');
  const reduce = matchMedia('(prefers-reduced-motion: reduce)');
  journey.classList.toggle('is-quiet', reduce.matches);
  const parts = [];
  const rows = Math.ceil(groups.length / 2);
  chooser.style.setProperty('--rows', rows);
  for (const [index, [category, label, path]] of groups.entries()) {
    const el = document.createElement('button');
    const count = groups[index][3];
    el.className = 'choice' + (category ? '' : ' all');
    el.type = 'button';
    el.dataset.category = category;
    el.innerHTML =
      '<svg aria-hidden="true" viewBox="0 0 24 24"><path d="' +
      path +
      '"/></svg><span></span><span class="num">' +
      count +
      '</span>';
    el.querySelector('span').textContent = label;
    el.setAttribute('aria-label', label + ', ' + count + ' gifts');
    el.onclick = () => {
      cancelRide();
      choose(category);
    };
    $(index < Math.ceil(groups.length / 2) ? 'west' : 'east').append(el);
    parts.push(el);
  }
  const clamp = (x) => Math.min(1, Math.max(0, x));
  function phase(p, start, end) {
    const t = clamp((p - start) / (end - start));
    return t * t * (3 - 2 * t);
  }
  let layout,
    sceneUpdate,
    frame = 0,
    prev = -1;
  const fx = makeLights(spark, $('aura'), stage, parts, reduce);
  function layer(el, opacity, transform) {
    el.style.opacity = opacity;
    el.style.transform = transform;
    el.inert = opacity < 0.55;
    el.style.visibility = opacity === 0 ? 'hidden' : 'visible';
  }
  function draw() {
    frame = 0;
    const { w, h, phone, startY, startX, stopY, initialSize, focusSize, finalSize, locations } = layout;
    const p = clamp((layout.bar - journey.getBoundingClientRect().top) / layout.animationRange);
    if (prev === p) return;
    prev = p;
    const quiet = reduce.matches;
    const centre = quiet ? +(p > 0.25) : phase(p, 0, 0.34);
    const open = quiet ? centre : phase(p, 0.32, 0.63);
    const settle = quiet ? centre : phase(p, 0.52, 0.79);
    const fade = quiet ? centre : phase(p, 0.02, 0.23);
    const reveal = quiet ? centre : phase(p, 0.57, 0.75);
    const rest = quiet ? centre : phase(p, 0.66, 0.86);
    const boxY = startY + (h * 0.5 - startY) * centre + (stopY - h * 0.5) * settle;
    const scale = initialSize + (focusSize - initialSize) * centre + (finalSize - focusSize) * settle;
    const x = startX * (1 - centre);
    scene.style.transform =
      'translate(-50%,-50%) translate3d(' + x + 'px,' + (boxY - h * 0.5) + 'px,0) scale(' + scale + ')';
    $('halo').style.transform =
      'translate(-50%,-50%) translate3d(' + x + 'px,' + (boxY - h * 0.5) * 0.75 + 'px,0)';
    layer(copy, 1 - fade, phone ? 'translateY(' + -45 * fade + 'px)' : 'translate(-' + 22 * fade + '%,-50%)');
    layer($('introHint'), 1 - fade, 'translate(-50%,' + 24 * fade + 'px)');
    layer(heading, reveal, 'translate(-50%,' + 20 * (1 - reveal) + 'px)');
    layer(controls, rest, 'translate(-50%,' + 14 * (1 - rest) + 'px)');
    chooser.inert = p < (quiet ? 0.25 : 0.66);
    parts.forEach((el, i) => {
      const j = i % rows,
        rank = j + (i >= rows ? 0.45 : 0);
      const t = quiet ? centre : phase(p, 0.555 + rank * 0.027, 0.755 + rank * 0.027);
      const fromX = (w / 2 - locations[i].x) * (phone ? 0.68 : 0.6),
        fromY = (h * 0.5 - locations[i].y) * (phone ? 0.56 : 0.68);
      const a = 1 - t;
      layer(
        el,
        phase(t, 0.33, 1),
        'translate3d(' +
          fromX * a +
          'px,' +
          (fromY * a - (phone ? 12 : 26) * Math.sin(t * Math.PI)) +
          'px,0) scale(' +
          (1 - 0.65 * a) +
          ')'
      );
    });
    const glow = quiet ? 0 : phase(p, 0.287, 0.44) * (1 - phase(p, 0.452, 0.72));
    const position = quiet ? centre : p;
    if (sceneUpdate) sceneUpdate(open, centre, position, glow);
    fx.move({ x: w / 2 + x, y: boxY, p: position, glow, open, settle, centre, scale });
  }
  function measure() {
    const header = $('site-header');
    const bar = getComputedStyle(header).position === 'sticky' ? header.offsetHeight : 0;
    document.documentElement.style.setProperty('--bar', bar + 'px');
    const w = stage.clientWidth,
      h = stage.clientHeight;
    const phone = getComputedStyle(chooser).display === 'grid';
    const root = stage.getBoundingClientRect();
    const sw = scene.offsetWidth,
      sh = scene.offsetHeight;
    const startX = phone ? 0 : Math.min(w * 0.211, 345);
    const copyBottom = copy.offsetTop + copy.offsetHeight;
    const hintTop = $('introHint').offsetTop;
    const startY = phone ? (copyBottom + hintTop) / 2 : h * 0.47;
    const stopY = phone ? (heading.offsetTop + heading.offsetHeight + controls.offsetTop) / 2 : h * 0.51;
    const usableHeight = phone ? Math.max(150, hintTop - copyBottom) : Math.min(h * 0.7, w * 0.45);
    const initialSize = Math.min(usableHeight / (sh * 0.82), (w * (phone ? 0.88 : 0.48)) / (sw * 0.86), 1.08);
    const focusSize = Math.min(1.04, (w * 0.94) / (sw * 0.86), (h * 0.91) / (sh * 0.88));
    const finalSize = phone
      ? Math.min((controls.offsetTop - heading.offsetTop - heading.offsetHeight) / (sh * 0.9), 0.85)
      : Math.min((h * 0.7) / (sh * 0.91), ($('east').offsetLeft - $('west').offsetWidth) / (sw * 0.9), 0.97);
    const locations = parts.map((el) => {
      el.style.transform = 'none';
      const rect = el.getBoundingClientRect();
      return {
        x: rect.left + rect.width / 2 - root.left,
        y: rect.top + rect.height / 2 - root.top,
        width: rect.width,
      };
    });
    const range = journey.offsetHeight - h;
    layout = {
      w,
      h,
      bar,
      sw,
      sh,
      phone,
      startX,
      startY,
      stopY,
      initialSize,
      focusSize,
      finalSize,
      locations,
      range,
      animationRange: range - h * 0.22,
    };
    fx.resize(layout);
    prev = -1;
    draw();
  }
  function queue() {
    if (!frame) frame = requestAnimationFrame(draw);
  }
  let ride = 0;
  function cancelRide() {
    if (ride) cancelAnimationFrame(ride);
    ride = 0;
  }
  // Mobile browser toolbars resize the viewport while scrolling.
  // Interrupt only when the visitor actually takes over.
  for (const type of ['wheel', 'touchstart', 'pointerdown', 'keydown'])
    window.addEventListener(type, cancelRide, { passive: true });
  function jump(end) {
    cancelRide();
    const from = window.scrollY,
      top = journey.getBoundingClientRect().top + from - layout.bar;
    const dest = end ? top + layout.range : 0;
    const duration = reduce.matches ? 0 : end && from < dest ? 2700 * (1 - prev) : end ? 510 : 1280;
    const start = performance.now();
    function tick(now) {
      if (duration && reduce.matches) {
        cancelRide();
        return;
      }
      const t = duration ? clamp((now - start) / duration) : 1;
      const mix = t * 0.4 + 0.6 * phase(t, 0, 1);
      const done = t >= 1 || Math.abs((dest - from) * (1 - mix)) < 2;
      window.scrollTo({ top: done ? dest : from + (dest - from) * mix, behavior: 'instant' });
      draw();
      if (!done) ride = requestAnimationFrame(tick);
      else {
        ride = 0;
        (end ? heading : $('explore')).focus({ preventScroll: true });
      }
    }
    tick(start);
  }
  $('explore').onclick = $('introHint').onclick = $('changeCategory').onclick = () => jump(true);
  $('showAll').onclick = () => {
    cancelRide();
    choose('');
  };
  $('closeBox').onclick = () => jump(false);
  window.addEventListener('scroll', queue, { passive: true });
  window.addEventListener('pageshow', measure);
  const sizes = new ResizeObserver(measure);
  sizes.observe(stage);
  sizes.observe($('site-header'));
  reduce.addEventListener('change', () => {
    cancelRide();
    // Change the sticky distance and compensate the scroll position in the
    // same frame. Otherwise a media-query reflow can skip past the last row.
    const before = layout.range;
    const start = journey.getBoundingClientRect().top + window.scrollY - layout.bar;
    const offset = window.scrollY - start;
    journey.classList.toggle('is-quiet', reduce.matches);
    measure();
    if (offset > 0) {
      const after =
        offset >= before - 2 ? layout.range + Math.max(0, offset - before) : (layout.range * offset) / before;
      window.scrollTo({ top: start + after, behavior: 'instant' });
      draw();
    }
  });
  document.fonts.ready.then(measure);
  measure();
  return {
    select(slug) {
      for (const el of parts) el.setAttribute('aria-current', String(el.dataset.category === slug));
    },
    bind(fn) {
      sceneUpdate = fn;
      prev = -1;
      draw();
    },
    track: fx.track,
    toggle() {
      jump(prev < 0.5);
    },
  };
}
