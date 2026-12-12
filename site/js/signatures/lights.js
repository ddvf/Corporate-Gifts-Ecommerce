// The WebGL scene supplies positions in camera space. Paint the glow and
// trails separately so the model can stay idle between scrolls and drags.
export function makeLights(front, back, stage, choices, reduce) {
  const fg = front.getContext('2d'),
    bg = back.getContext('2d');
  const { PI, sin, cos, pow, min, max } = Math,
    TAU = PI * 2;
  const sat = (x) => min(1, max(0, x));
  function fade(v, a, b) {
    const t = sat((v - a) / (b - a));
    return t * t * (3 - 2 * t);
  }
  function light(stops) {
    const c = document.createElement('canvas');
    c.width = c.height = 192;
    const g = c.getContext('2d'),
      grad = g.createRadialGradient(96, 96, 0, 96, 96, 96);
    stops.forEach(([s, col]) => grad.addColorStop(s, col));
    g.fillStyle = grad;
    g.fillRect(0, 0, 192, 192);
    return c;
  }
  const honey = light([
    [0, '#fffce5'],
    [0.095, '#ffdc90ce'],
    [0.29, '#ffb74670'],
    [0.55, '#eb8b2b27'],
    [1, '#ff950000'],
  ]);
  const ocean = light([
    [0, '#79ffec'],
    [0.19, '#45eed2ad'],
    [0.52, '#1bd4be4d'],
    [1, '#20c1af00'],
  ]);
  const pearl = light([
    [0, '#fff'],
    [0.15, '#fff5ca'],
    [0.48, '#ffe39a64'],
    [1, '#ffe5ae00'],
  ]);
  function glow(g, s, x, y, rx, ry, a) {
    if (a < 0.003 || rx < 0.1 || ry < 0.1) return;
    g.globalAlpha = min(a, 1);
    g.drawImage(s, x - rx, y - ry, rx * 2, ry * 2);
  }
  function star(g, x, y, r, a, tilt = 0) {
    if (a < 0.01) return;
    glow(g, honey, x, y, r * 3, r * 3, a * 0.64);
    g.save();
    g.globalAlpha = min(1, a);
    g.translate(x, y);
    g.rotate(tilt);
    g.fillStyle = '#fffbdf';
    g.beginPath();
    g.moveTo(0, -r * 1.18);
    g.quadraticCurveTo(0.08 * r, -0.09 * r, r * 0.87, 0);
    g.quadraticCurveTo(0.08 * r, 0.12 * r, 0, r * 1.18);
    g.quadraticCurveTo(-0.08 * r, 0.09 * r, -r * 0.87, 0);
    g.quadraticCurveTo(-0.08 * r, -0.12 * r, 0, -r * 1.18);
    g.fill();
    g.restore();
  }
  let seed = 304742;
  const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
  const dust = Array.from({ length: 420 }, () => ({
    x: rnd(),
    y: rnd(),
    r: rnd(),
    s: rnd() * TAU,
    k: rnd(),
    u: rnd(),
    v: rnd(),
  }));
  let model,
    view,
    anchors,
    active = -1,
    hoverAt = 0,
    loop = 0,
    last = 0,
    visible = false;
  let mx = 0,
    my = 0,
    tx = 0,
    ty = 0;
  choices.forEach((b, i) => {
    function spark(e) {
      if (e.type === 'pointerenter' && e.pointerType !== 'mouse') return;
      if (active !== i) {
        active = i;
        hoverAt = performance.now() / 1000;
      }
    }
    const leave = () => {
      if (active === i) active = -1;
    };
    b.addEventListener('pointerenter', spark);
    b.addEventListener('pointerleave', leave);
    b.addEventListener('focus', spark);
    b.addEventListener('blur', leave);
  });
  stage.addEventListener(
    'pointermove',
    (e) => {
      if (e.pointerType === 'mouse') {
        tx = e.clientX / innerWidth - 0.5;
        ty = e.clientY / innerHeight - 0.5;
      }
    },
    { passive: true }
  );
  stage.addEventListener('pointerleave', () => (tx = ty = 0));
  function anchor(key) {
    const a = anchors && anchors[key],
      { x, y, scale } = view;
    return a ? { x: x + a.x * model.sw * scale, y: y + a.y * model.sh * scale } : { x, y };
  }
  function draw(ms) {
    last = ms;
    const t = ms * 0.001,
      { w, h, phone, locations } = model,
      { x, y, p, glow: fire, settle, open, centre } = view;
    fg.clearRect(0, 0, w, h);
    bg.clearRect(0, 0, w, h);
    if (reduce.matches) return;
    mx += (tx - mx) * 0.11;
    my += (ty - my) * 0.11;
    const u = min(model.sw * view.scale * 0.86, model.sh * view.scale * (1.29 - 0.27 * fade(open, 0.14, 0.76)));
    const mul = min(1, w / 780 + 0.37),
      px = mul * (phone ? 0.88 : 1);
    const left = anchor('left'),
      right = anchor('right'),
      clasp = anchor('clasp'),
      inside = anchor('inside');
    const start = 1 - fade(p, 0.14, 0.37),
      peak = fade(p, 0.17, 0.41) * (1 - fade(p, 0.52, 0.78));
    bg.globalCompositeOperation = 'lighter';
    fg.globalCompositeOperation = 'lighter';
    // Two cool pools of light behind the silhouette.
    glow(bg, ocean, x + u * 0.21 + mx * 48, y - u * 0.27 + my * 44, u * 0.81, u * 0.77, 0.4 + 0.19 * peak);
    glow(bg, ocean, x - u * 0.31, y + u * 0.16, u * 0.65, u * 0.56, 0.23);
    glow(bg, honey, x, y - u * 0.15, u * 1.2, u, fire * 0.58);
    const n = phone ? 152 : 305;
    for (let i = 0; i < n; i++) {
      const d = dust[i],
        a = d.s + t * (0.4 + d.k * 0.95);
      const dx = d.x * w + 14 * sin(d.s + t * 0.32) + 44 * mx * d.v;
      const dy = ((((d.y + 1.1 - t * (0.002 + 0.011 * d.u)) % 1) + 1) % 1) * (h + 80) - 40 + 35 * my * d.v;
      const alpha =
        (0.16 + 0.7 * pow(0.5 + 0.5 * sin(a), 3)) *
        (phone && dy < h * 0.3 ? 0.29 + 0.71 * centre : !phone && dx < w * 0.4 ? 0.15 + 0.85 * centre : 1);
      const r = (0.53 + 1.33 * d.r ** 3) * px;
      if (d.r > 0.951) glow(bg, d.k < 0.6 ? honey : ocean, dx, dy, r * 8, r * 8, alpha * 0.52);
      else if (d.k > 0.968) star(bg, dx, dy, (2 + 4 * d.u) * px, alpha * 0.95, 0.2 * sin(a));
      else {
        bg.globalAlpha = alpha * (d.r * 0.67 + 0.28);
        bg.fillStyle = d.k > 0.28 ? '#ffdf94' : '#80f9e5';
        bg.fillRect(dx, dy, r, r);
      }
    }
    // Orbiting gold threads pass behind the lid and in front of the base.
    const orbitAlpha = (1 - fade(p, 0.27, 0.48)) * 0.91 + settle * 0.38;
    const spin = t * 0.42 + centre * 2.1;
    const reach = u * (0.69 + peak * 0.24);
    const clearance = max(0, w / 2 - locations[0].x - locations[0].width * 0.5 - 15);
    const radius = phone ? reach : reach - settle * max(0, reach - clearance);
    const orbit = (a, dr = 0) => {
      const ex = cos(a),
        ey = sin(a),
        rq = radius + dr;
      return [
        x + ex * rq,
        y + u * 0.04 + rq * (ey * (0.43 + 0.035 * cos(t * 0.31)) - 0.25 * ex + 0.061 * sin(2 * a + t * 0.52)),
      ];
    };
    if (orbitAlpha > 0.01) {
      for (let layer = 0; layer < 2; layer++) {
        const g = layer === 1 ? fg : bg;
        const base = layer ? 0 : PI;
        const opacity = orbitAlpha * (layer ? 1 - 0.86 * settle : 1);
        const grad = g.createLinearGradient(x - radius, y, x + radius, y);
        [
          [0, '#efa44700'],
          [0.15, '#ffd99073'],
          [0.47, '#fff2bc'],
          [0.69, '#ffdb80cc'],
          [0.95, '#ffac4822'],
          [1, '#e3ae5600'],
        ].forEach(([f, c]) => grad.addColorStop(f, c));
        g.strokeStyle = grad;
        for (let j = -2; j <= 2; j++) {
          g.globalAlpha = opacity * (j === 0 ? 0.56 : 0.21);
          g.lineWidth = j === 0 ? 1.04 : 0.58;
          g.beginPath();
          for (let i = 0; i <= 88; i++) {
            const a = base + (i / 88) * PI;
            const [ox, oy] = orbit(a, j * u * 0.017 * sin(a * 2 + spin) * sin(a));
            if (i === 0) g.moveTo(ox, oy);
            else g.lineTo(ox, oy);
          }
          g.stroke();
        }
      }
      for (let i = 0; i < (phone ? 155 : 280); i++) {
        const d = dust[i],
          a = spin + d.x * TAU;
        const g = sin(a) > 0 ? fg : bg;
        const [ax, ay] = orbit(a, (d.k - 0.5) * u * 0.109 * sin(d.s + t * 0.5));
        const alpha = orbitAlpha * (0.13 + d.r * 0.66) * (g === fg ? 1 - settle * 0.8 : 1);
        const r = px * (0.64 + 2.15 * d.r ** 4);
        glow(g, honey, ax, ay + u * 0.024 * (d.v - 0.5), r * 1.9, r * 1.9, alpha);
      }
      for (let i = 0; i < 2; i++) {
        const a = spin + PI * i + 0.68;
        const g = sin(a) > 0 ? fg : bg;
        for (let j = 0; j < 30; j++) {
          const [sx, sy] = orbit(a - j * 0.009);
          glow(g, honey, sx, sy, 6 * px, 5 * px, 0.32 * orbitAlpha * (1 - j / 30));
        }
        const [sx, sy] = orbit(a);
        star(g, sx, sy, 8.8 * px, orbitAlpha, 0.22);
      }
    }
    // A travelling gleam across the bow and the foil.
    if (anchors && p < 0.33) {
      const knot = anchor('knot'),
        mark = anchor('mark');
      const pop = fade(p, 0.14, 0.21) * (1 - fade(p, 0.21, 0.3));
      star(fg, knot.x, knot.y, px * (8 + 12 * pop), (0.5 + 0.49 * sin(3 * t)) * start + pop, 0.18);
      glow(fg, honey, knot.x, knot.y, u * 0.2, u * 0.15, pop * 0.8);
      for (let i = 0; pop > 0.01 && i < 50; i++) {
        const d = dust[i],
          length = fade(p, 0.14, 0.31) * u * 0.38 * d.x;
        const ax = knot.x + cos(d.s) * length,
          ay = knot.y + sin(d.s) * length;
        glow(fg, pearl, ax, ay, px * 3, px * 3, pop * d.u);
      }
      star(fg, mark.x, mark.y, px * 11, start * pow(0.5 + 0.5 * sin(t * 2.8 - 1.5), 4), -0.18);
    }
    if (anchors && fire > 0.001) {
      const slit = fade(p, 0.28, 0.36) * (1 - fade(p, 0.355, 0.455));
      fg.save();
      fg.translate(clasp.x, clasp.y);
      fg.rotate(Math.atan2(right.y - left.y, right.x - left.x));
      glow(fg, honey, 0, 0, u * 0.69, u * 0.095, slit);
      glow(fg, pearl, 0, 0, u * 0.55, u * 0.009, slit);
      fg.restore();
      star(fg, clasp.x, clasp.y, px * 19, slit);
      const shine = fade(p, 0.349, 0.433) * (1 - fade(p, 0.473, 0.645));
      const ox = inside.x,
        oy = inside.y;
      glow(fg, honey, ox, oy, u * 0.58, u * 0.23, shine * 0.78);
      glow(fg, pearl, ox, oy, u * 0.37, u * 0.042, shine * 0.76);
      const rays = fg.createLinearGradient(0, oy, 0, oy - u * 0.64);
      rays.addColorStop(0, '#ffd989b3');
      rays.addColorStop(0.28, '#ffd98961');
      rays.addColorStop(1, '#ffdb8a00');
      fg.fillStyle = rays;
      for (let i = 0; shine > 0.015 && i < 38; i++) {
        const d = dust[i],
          slope = (d.r - 0.5) * 1.28 + 0.072 * sin(d.s + t * 1.5),
          ray = u * (0.4 + 0.47 * d.k);
        fg.globalAlpha = (0.061 + d.u * 0.188) * shine;
        fg.beginPath();
        fg.moveTo(ox + slope * u * 0.15, oy + 4);
        fg.lineTo(ox + slope * ray, oy - ray);
        fg.lineTo(ox + slope * ray + u * (0.013 + 0.08 * d.x), oy - ray);
        fg.closePath();
        fg.fill();
      }
      for (let i = 0; i < (phone ? 110 : 225); i++) {
        const d = dust[i],
          k = fade(p, 0.339 + 0.073 * d.v, 0.565 + 0.17 * d.u);
        const angle = (d.s / TAU - 0.5) * 3.98;
        const r = u * (0.15 + 0.77 * d.r) * k;
        const ax = ox + sin(angle) * r + u * 0.23 * (d.x - 0.5),
          ay = oy - cos(angle) * r + k * u * 0.04 * sin(t * 2 + d.s);
        const a = sin(k * PI) * (0.46 + d.v * 0.54) * (0.69 + 0.31 * cos(2 * t + d.s));
        const size = px * (1.2 + d.k ** 3 * 4.5);
        glow(fg, honey, ax, ay, size * 2.5, size * 2.5, a);
        if (i % 8 === 0) star(fg, ax, ay, size * 1.7, a, 0.2 * d.x);
        else glow(fg, pearl, ax, ay, size * 0.98, size * 0.98, a);
      }
    }
    // Stagger the paths with the physical category labels. Re-light a path on hover.
    for (let i = 0; i < locations.length; i++) {
      const rows = Math.ceil(locations.length / 2),
        side = i >= rows ? 1 : -1,
        rank = (i % rows) + (side === 1 ? 0.45 : 0);
      const hvr = i === active && p > 0.89 && !phone;
      const step = hvr ? sat((t - hoverAt) / 0.43) : fade(p, 0.533 + rank * 0.027, 0.78 + rank * 0.027);
      if (step === 0 || (!hvr && step >= 1)) continue;
      const to = locations[i],
        ex = to.x - side * (phone ? 0 : to.width * 0.5 + 4),
        ey = to.y;
      const sx = inside.x + side * 0.18 * u,
        sy = inside.y;
      const amp = phone ? u * 0.13 : u * (0.07 + 0.17 * (1 - (i % rows) / rows));
      const show = hvr ? 0.72 : 0.74 * sin(step * PI);
      const sample = (k) => [
        sx + (ex - sx) * k + side * amp * sin(PI * k) * 0.41,
        sy + (ey - sy) * k - amp * sin(PI * k),
      ];
      const [hx, hy] = sample(step);
      const line = fg.createLinearGradient(sx, sy, hx, hy);
      line.addColorStop(0, '#ffc97400');
      line.addColorStop(0.64, '#ffe8a675');
      line.addColorStop(1, '#ffdf8c');
      fg.globalAlpha = show * (hvr ? 0.73 : 0.5);
      fg.strokeStyle = line;
      fg.lineWidth = 1.15;
      fg.beginPath();
      for (let j = 0; j <= 28; j++) {
        const [ax, ay] = sample((j * step) / 28);
        if (j === 0) fg.moveTo(ax, ay);
        else fg.lineTo(ax, ay);
      }
      fg.stroke();
      for (let k = 1; k < 25; k++) {
        const d = dust[k + i * 23];
        const [ax, ay] = sample(step * (hvr ? (d.r + 0.79 * t) % 1 : d.r));
        glow(fg, honey, ax + (d.v - 0.5) * 9, ay + 9 * sin(t * 1.6 + d.s), px * 4, px * 4, d.u * show);
      }
      star(fg, hx, hy, px * (hvr ? 10 : 7), show, 0.17);
      glow(fg, honey, hx, hy, px * 65, px * 39, show * 0.43);
    }
  }
  function animate(ms) {
    loop = 0;
    if (document.hidden || !visible || !view || reduce.matches) return;
    if (ms - last >= 32) draw(ms);
    loop = requestAnimationFrame(animate);
  }
  function resume() {
    if (!loop && !reduce.matches && visible && !document.hidden) loop = requestAnimationFrame(animate);
  }
  new IntersectionObserver(([entry]) => {
    visible = entry.isIntersecting;
    resume();
  }).observe(stage);
  document.addEventListener('visibilitychange', resume);
  return {
    resize(m) {
      model = m;
      const ratio = min(devicePixelRatio, 1.55, 1750 / m.w);
      for (const g of [fg, bg]) {
        g.canvas.width = m.w * ratio;
        g.canvas.height = m.h * ratio;
        g.setTransform(ratio, 0, 0, ratio, 0, 0);
      }
    },
    track(points) {
      anchors = points;
    },
    move(data) {
      view = data;
      draw(performance.now());
      resume();
    },
  };
}

function silk() {
  const c = document.getElementById('lines'),
    g = c.getContext('2d'),
    w = c.clientWidth,
    h = c.clientHeight;
  c.width = w * 1.5;
  c.height = h * 1.5;
  g.scale(1.5, 1.5);
  g.lineWidth = 0.7;
  for (let i = 0; i < 28; i++) {
    const t = i / 27;
    g.beginPath();
    g.moveTo(w * (0.38 + 0.2 * t), h * 1.15);
    g.bezierCurveTo(
      w * 0.72,
      h * (0.6 + t * 0.22),
      w * 0.86,
      h * (0.9 - 0.44 * t),
      w * 1.07,
      h * (0.12 + 0.58 * t)
    );
    g.strokeStyle = 'rgba(237,209,147,' + (0.09 + 0.13 * t) + ')';
    g.stroke();
    g.beginPath();
    g.moveTo(-2, h * (0.7 + 0.25 * t));
    g.bezierCurveTo(w * 0.1, h * (1.15 - 0.21 * t), w * 0.25, h * (0.83 + 0.13 * t), w * 0.38, h * 1.09);
    g.strokeStyle = 'rgba(238,211,145,' + (0.075 + 0.08 * t) + ')';
    g.stroke();
  }
}
new ResizeObserver(silk).observe(document.getElementById('lines'));
silk();
