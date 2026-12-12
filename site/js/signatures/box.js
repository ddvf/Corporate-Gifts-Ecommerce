import * as T from '../../vendor/three/three.module.min.js';
export async function presentation(reveal) {
  const canvas = document.getElementById('viewer');
  const renderer = new T.WebGLRenderer({ canvas, alpha: true, antialias: true, powerPreference: 'low-power' });
  const scene = new T.Scene(),
    camera = new T.OrthographicCamera(-5, 5, 4, -4, 0.1, 80);
  renderer.setPixelRatio(Math.min(devicePixelRatio, 1.7));
  renderer.shadowMap.enabled = true;
  renderer.shadowMap.type = T.PCFSoftShadowMap;
  renderer.outputColorSpace = T.SRGBColorSpace;
  const group = new T.Group();
  scene.add(group);
  const PI = Math.PI;
  const ambient = new T.HemisphereLight(0xfff9ed, 0x9fcac6, 1.6);
  scene.add(ambient);
  const light = new T.DirectionalLight(0xffedd1, 2.35);
  light.position.set(-5, 9, 5);
  light.castShadow = true;
  light.shadow.mapSize.set(1024, 1024);
  Object.assign(light.shadow.camera, { near: 0.5, far: 28, left: -5, right: 5, top: 5, bottom: -5 });
  light.shadow.normalBias = 0.011;
  light.shadow.bias = -0.00015;
  scene.add(light);
  const rim = new T.DirectionalLight(0xb0eaff, 2);
  rim.position.set(5, 5, -4);
  scene.add(rim);
  function paint(w, h, draw) {
    const surface = document.createElement('canvas');
    surface.width = w;
    surface.height = h;
    draw(surface.getContext('2d'), w, h);
    const texture = new T.CanvasTexture(surface);
    texture.colorSpace = T.SRGBColorSpace;
    texture.anisotropy = Math.min(8, renderer.capabilities.getMaxAnisotropy());
    return texture;
  }
  const studio = paint(1024, 512, (g, w, h) => {
    const grad = g.createLinearGradient(0, 0, 0, h);
    for (const [s, c] of [
      [0, '#fff8ea'],
      [0.28, '#c3cfd3'],
      [0.44, '#242a2d'],
      [0.61, '#0a2023'],
      [1, '#72716a'],
    ])
      grad.addColorStop(s, c);
    g.fillStyle = grad;
    g.fillRect(0, 0, w, h);
    for (const [x, y, b, d] of [
      [50, 45, 118, 240],
      [340, 70, 30, 264],
      [528, 48, 137, 211],
      [870, 56, 56, 264],
    ]) {
      g.fillStyle = '#fffdf7';
      g.fillRect(x, y, b, d);
    }
  });
  studio.mapping = T.EquirectangularReflectionMapping;
  scene.environment = studio;
  const noise = paint(256, 256, (g, w, h) => {
    const field = g.createImageData(w, h);
    for (let k = 0; k < field.data.length; k += 4) {
      const v = Math.floor(Math.random() * 254);
      field.data.set([v, v, v, 255], k);
    }
    g.putImageData(field, 0, 0);
  });
  noise.wrapS = noise.wrapT = T.RepeatWrapping;
  noise.repeat.set(4, 4);
  noise.colorSpace = T.NoColorSpace;
  function material(color, roughness = 0.56, metalness = 0, grain = 0) {
    const mat = new T.MeshStandardMaterial({ color, roughness, metalness, envMapIntensity: 0.52 });
    if (grain) {
      mat.bumpMap = noise;
      mat.bumpScale = grain;
    }
    return mat;
  }
  const boxMat = material(0x084144, 0.41, 0.19, 0.04),
    edge = material(0x082c2d, 0.5, 0.08, 0.015),
    inner = material(0x0b3d3d, 0.59, 0.05, 0.03);
  const brass = material(0xddaf59, 0.28, 0.73),
    paper = material(0xe7dcc5),
    foam = material(0x181f20, 0.94, 0.03, 0.095);
  const leather = material(0x282a2b, 0.65, 0.08, 0.06),
    bottle = material(0x24292a, 0.39, 0.29, 0.008),
    silver = material(0xcad3d4, 0.24, 0.93);
  const penMat = material(0x11191b, 0.27, 0.32),
    voidMat = material(0x080f10, 0.86),
    rubber = material(0x151a19, 0.95);
  function add(parent, geo, mat, x = 0, y = 0, z = 0) {
    const m = new T.Mesh(geo, mat);
    m.position.set(x, y, z);
    m.receiveShadow = true;
    m.castShadow = true;
    parent.add(m);
    return m;
  }
  function brick(parent, w, h, d, mat, x, y, z, rad = 0.01) {
    const r = Math.min(rad, h * 0.48, d * 0.46, w * 0.46);
    const sx = w / 2 - r,
      sz = d / 2 - r,
      f = new T.Shape();
    const corner = Math.min(sx * 0.95, sz * 0.95, rad * 0.74);
    f.moveTo(-sx + corner, -sz);
    f.lineTo(sx - corner, -sz);
    f.quadraticCurveTo(sx, -sz, sx, -sz + corner);
    f.lineTo(sx, sz - corner);
    f.quadraticCurveTo(sx, sz, sx - corner, sz);
    f.lineTo(-sx + corner, sz);
    f.quadraticCurveTo(-sx, sz, -sx, sz - corner);
    f.lineTo(-sx, -sz + corner);
    f.quadraticCurveTo(-sx, -sz, -sx + corner, -sz);
    const geo = new T.ExtrudeGeometry(f, {
      depth: h - 2 * r,
      bevelEnabled: true,
      bevelSegments: 3,
      bevelThickness: r,
      bevelSize: r,
      curveSegments: 4,
    });
    geo.rotateX(-PI / 2);
    geo.center();
    return add(parent, geo, mat, x, y, z);
  }
  function axis(parent, profile, mat, x, y, z) {
    const geo = new T.LatheGeometry(
      profile.map(([radius, pos]) => new T.Vector2(radius, pos)),
      64
    );
    const item = add(parent, geo, mat, x, y, z);
    item.rotation.x = -PI / 2;
    return item;
  }
  function band(parent, r, len, m, x, y, z) {
    const obj = add(parent, new T.CylinderGeometry(r, r, len, 64), m, x, y, z);
    obj.rotation.x = -PI / 2;
    return obj;
  }
  const shadowTex = paint(256, 256, (g, w, h) => {
    const gr = g.createRadialGradient(128, 128, 10, 128, 128, 128);
    gr.addColorStop(0, '#000');
    gr.addColorStop(0.55, '#000b');
    gr.addColorStop(1, '#0000');
    g.fillStyle = gr;
    g.fillRect(0, 0, w, h);
  });
  function shadow(w, d, x, y, z, opacity) {
    const m = new T.Mesh(
      new T.PlaneGeometry(w, d),
      new T.MeshBasicMaterial({ map: shadowTex, transparent: true, opacity, depthWrite: false })
    );
    m.rotation.x = -PI / 2;
    m.position.set(x, y, z);
    group.add(m);
  }
  shadow(7.45, 5.6, 0.15, -0.51, 0.07, 0.7);
  shadow(6.5, 4.6, 0.06, -0.5, 0.07, 0.5);
  const W = 4.7,
    D = 3.68;
  group.scale.set(1.1, 0.97, 0.94);
  brick(group, W, 0.84, D, boxMat, 0, -0.02, 0, 0.045);
  brick(group, W + 0.003, 0.024, D + 0.003, brass, 0, 0.298, 0, 0.006);
  brick(group, W - 0.08, 0.072, D - 0.08, edge, 0, 0.408, 0, 0.018);
  brick(group, W - 0.185, 0.043, D - 0.185, brass, 0, 0.435, 0, 0.008);
  brick(group, W - 0.215, 0.05, D - 0.215, foam, 0, 0.438, 0, 0.014);
  brick(group, 0.635, 0.16, 0.05, brass, 0, 0.28, D / 2 + 0.013, 0.018);
  brick(group, 0.505, 0.068, 0.015, edge, 0, 0.28, D / 2 + 0.042, 0.011);
  const cap = new T.Group();
  cap.position.set(0, 0.448, -D / 2 + 0.02);
  group.add(cap);
  brick(cap, W + 0.025, 0.245, D + 0.02, boxMat, 0, 0.143, D / 2, 0.044);
  brick(cap, W - 0.12, 0.022, D - 0.12, brass, 0, 0.021, D / 2, 0.008);
  brick(cap, W - 0.168, 0.025, D - 0.168, inner, 0, 0.003, D / 2, 0.009);
  await Promise.all([document.fonts.load('600 92px Fraunces'), document.fonts.load('700 32px Manrope')]);
  const foil = paint(1536, 1200, (g, w, h) => {
    const gold = g.createLinearGradient(0, 0, w, h);
    ['#b18745', '#ffdf98', '#fff3c9', '#d89f50', '#ffe9af'].forEach((c, i) => gold.addColorStop(i / 4, c));
    g.fillStyle = gold;
    g.strokeStyle = gold;
    g.textAlign = 'center';
    g.lineWidth = 4;
    g.strokeRect(42, 42, w - 84, h - 84);
    for (let i = 0; i < 20; i++) {
      const a = i * 24;
      g.globalAlpha = 0.4 + 0.011 * i;
      g.lineWidth = 2.4;
      g.beginPath();
      g.moveTo(43, 900 - a);
      g.bezierCurveTo(250, 1000 - a * 0.58, 240 + a * 0.5, 1060 - a * 0.28, 380 + a, 1157);
      g.stroke();
      g.beginPath();
      g.moveTo(w - 43, 300 + a);
      g.bezierCurveTo(w - 250, 200 + a * 0.58, w - 240 - a * 0.5, 140 + a * 0.28, w - 380 - a, 43);
      g.stroke();
    }
    g.globalAlpha = 1;
    g.font = '600 160px Fraunces';
    g.fillText('AlQoud', w / 2, 620);
    g.font = '700 32px Manrope';
    g.fillText('S  I  G  N  A  T  U  R  E  S', w / 2, 704);
    g.beginPath();
    g.moveTo(w / 2 - 140, 405);
    g.lineTo(w / 2 - 40, 405);
    g.moveTo(w / 2 + 40, 405);
    g.lineTo(w / 2 + 140, 405);
    g.stroke();
    g.translate(w / 2, 405);
    for (let i = 0; i < 4; i++) {
      g.beginPath();
      g.moveTo(0, -36);
      g.quadraticCurveTo(1, -4, 28, 0);
      g.lineTo(0, 1);
      g.fill();
      g.rotate(PI / 2);
    }
  });
  function print(parent, tex, w, h, x, y, z, up) {
    const mesh = add(
      parent,
      new T.PlaneGeometry(w, h),
      new T.MeshBasicMaterial({ map: tex, transparent: true, depthWrite: false }),
      x,
      y,
      z
    );
    mesh.rotation.x = up ? -PI / 2 : PI / 2;
    mesh.castShadow = false;
    mesh.receiveShadow = false;
  }
  print(cap, foil, W - 0.18, D - 0.18, 0, -0.014, D / 2, false);
  print(cap, foil, W - 0.12, D - 0.12, 0, 0.269, D / 2, true);
  const bottleX = -1.435,
    bookX = 0.35,
    penX = 1.795;
  const lift = new T.Group();
  group.add(lift);
  brick(group, 1.2, 0.05, 3.21, voidMat, bottleX, 0.471, -0.015, 0.18);
  brick(group, 1.997, 0.047, 2.88, voidMat, bookX, 0.472, 0, 0.085);
  brick(group, 0.292, 0.042, 2.63, voidMat, penX, 0.47, 0.02, 0.085);
  const y = 0.6;
  axis(
    lift,
    [
      [0, -1.47],
      [0.34, -1.47],
      [0.394, -1.456],
      [0.432, -1.42],
      [0.455, -1.36],
      [0.46, -1.26],
      [0.46, 0.42],
      [0.454, 0.58],
      [0.43, 0.73],
      [0.378, 0.896],
      [0.303, 1.076],
      [0.286, 1.13],
      [0.286, 1.225],
      [0, 1.225],
    ],
    bottle,
    bottleX,
    y,
    0
  );
  band(lift, 0.46, 0.018, rubber, bottleX, y, 1.255);
  band(lift, 0.294, 0.057, rubber, bottleX, y, -1.18);
  axis(
    lift,
    [
      [0, -0.17],
      [0.28, -0.17],
      [0.303, -0.16],
      [0.306, 0.123],
      [0.295, 0.153],
      [0.263, 0.164],
      [0, 0.164],
    ],
    silver,
    bottleX,
    y,
    -1.353
  );
  band(lift, 0.309, 0.016, silver, bottleX, y, -1.203);
  brick(lift, 1.885, 0.062, 2.76, leather, bookX, 0.525, 0, 0.089);
  brick(lift, 1.826, 0.166, 2.681, paper, bookX - 0.004, 0.63, 0, 0.058);
  brick(lift, 0.129, 0.234, 2.721, leather, bookX - 0.883, 0.633, 0, 0.054);
  brick(lift, 1.896, 0.076, 2.77, leather, bookX, 0.734, 0, 0.098);
  brick(lift, 0.008, 0.004, 2.665, rubber, bookX - 0.811, 0.773, 0, 0.002);
  const monogram = paint(512, 256, (g, w, h) => {
    const f = g.createLinearGradient(100, 0, 340, 210);
    f.addColorStop(0, '#d8a859');
    f.addColorStop(0.54, '#fff1ba');
    f.addColorStop(1, '#d7aa5e');
    g.fillStyle = f;
    g.textAlign = 'center';
    g.font = '600 103px Fraunces';
    g.fillText('AlQoud', w / 2, 160);
  });
  print(lift, monogram, 0.91, 0.455, bookX, 0.775, 0.8, true);
  brick(lift, 0.11, 0.015, 0.29, brass, bookX - 0.46, 0.55, 1.425, 0.003);
  const py = 0.566;
  band(lift, 0.083, 1.99, penMat, penX, py, -0.09);
  axis(
    lift,
    [
      [0, -0.16],
      [0.025, -0.138],
      [0.081, 0.11],
      [0.083, 0.157],
      [0, 0.157],
    ],
    silver,
    penX,
    py,
    1.015
  );
  band(lift, 0.085, 0.034, silver, penX, py, 0.05);
  band(lift, 0.088, 0.05, silver, penX, py, -1.059);
  band(lift, 0.066, 0.119, rubber, penX, py, -1.145);
  brick(lift, 0.053, 0.042, 0.69, silver, penX + 0.016, py + 0.086, -0.704, 0.02);
  brick(lift, 0.046, 0.083, 0.064, silver, penX + 0.016, py + 0.065, -1.023, 0.015);
  // Dress the closed case in gold satin. Each strip has a woven edge and a
  // slight crown across its width, so the highlights follow its folds.
  const foilPhase = { value: -0.3 };
  const satinTex = paint(512, 128, (g, w, h) => {
    const grad = g.createLinearGradient(0, 0, w, 0);
    [
      [0, '#af6824'],
      [0.018, '#fff0a9'],
      [0.035, '#cf8835'],
      [0.044, '#ffcf6c'],
      [0.18, '#f3b84c'],
      [0.51, '#ffdb80'],
      [0.83, '#f7bc56'],
      [0.958, '#ffda75'],
      [0.965, '#ba772c'],
      [0.986, '#fff5ba'],
      [1, '#af6824'],
    ].forEach(([s, c]) => grad.addColorStop(s, c));
    g.fillStyle = grad;
    g.fillRect(0, 0, w, h);
    for (let x = 0; x < w; x += 3) {
      g.fillStyle = 'rgba(106,63,4,' + (0.04 + 0.08 * Math.cos(x * 1.6) ** 2) + ')';
      g.fillRect(x, 0, 1, h);
    }
    for (let y = 0; y < h; y += 4) {
      g.fillStyle = '#fff7b911';
      g.fillRect(0, y, w, 1);
    }
  });
  satinTex.wrapT = T.RepeatWrapping;
  const goldCloth = new T.MeshStandardMaterial({
    map: satinTex,
    side: T.DoubleSide,
    metalness: 0.54,
    roughness: 0.32,
    envMapIntensity: 0.83,
  });
  const wrap = new T.Group();
  group.add(wrap);
  const originX = -1.47,
    originZ = -1.05;
  const knot = new T.Group();
  wrap.add(knot);
  knot.position.set(originX, 0.77, originZ);
  const vec = (x, y, z) => new T.Vector3(x, y, z);
  function cloth(parent, steps, crown, cut = 0) {
    const across = 12,
      count = (steps + 1) * (across + 1);
    const geo = new T.BufferGeometry(),
      pos = new T.BufferAttribute(new Float32Array(count * 3), 3);
    const uv = new T.BufferAttribute(new Float32Array(count * 2), 2),
      indices = [];
    for (let i = 0; i <= steps; i++)
      for (let j = 0; j <= across; j++) {
        const k = i * (across + 1) + j;
        uv.setXY(k, j / across, (i / steps) * 5);
        if (j < across && i < steps) indices.push(k, k + 1, k + across + 1, k + 1, k + across + 2, k + across + 1);
      }
    geo.setAttribute('position', pos);
    geo.setAttribute('uv', uv);
    geo.setIndex(indices);
    const mesh = add(parent, geo, goldCloth);
    mesh.frustumCulled = false;
    const side = vec(),
      axis = vec(),
      normal = vec(),
      point = vec();
    function update(path, width) {
      for (let i = 0; i <= steps; i++) {
        const f = i / steps;
        width.getPoint(f, side);
        const mid = path.getPoint(f);
        path.getTangent(f, axis);
        normal.crossVectors(side, axis).normalize();
        for (let j = 0; j <= across; j++) {
          const u = (j / across) * 2 - 1;
          point
            .copy(mid)
            .addScaledVector(side, u)
            .addScaledVector(normal, crown * (1 - u * u) * (1 + 0.25 * Math.sin(f * 11)))
            .addScaledVector(axis, -cut * (1 - Math.abs(u)) * Math.pow(f, 12));
          pos.setXYZ(i * (across + 1) + j, point.x, point.y, point.z);
        }
      }
      pos.needsUpdate = true;
      geo.computeVertexNormals();
    }
    return update;
  }
  function curve(points) {
    return new T.CatmullRomCurve3(points, false, 'catmullrom', 0.46);
  }
  function fold(points, cut = 0) {
    const path = curve(points.map((a) => vec(...a.slice(0, 3))));
    const width = curve(points.map((a) => vec(...a.slice(3, 6))));
    cloth(knot, 52, 0.012, cut)(path, width);
  }
  for (const s of [-1, 1]) {
    // Two loops tilted towards one another, with the inside of the fold visible.
    const len = s === 1 ? 1.07 : 0.94;
    const loop = [
      [0, 0.05, 0, 0, 0.012, 0.072],
      [0.24, 0.24, -0.026, -0.023, 0.071, 0.117],
      [0.54, 0.375, -0.095, -0.012, 0.088, 0.135],
      [0.76, 0.32, -0.12, 0.02, 0.081, 0.136],
      [0.84, 0.155, -0.112, 0.038, 0.008, 0.156],
      [0.73, 0.04, -0.067, 0.02, -0.024, 0.151],
      [0.46, 0.005, 0.014, 0, -0.011, 0.143],
      [0.22, 0.025, 0.049, 0.01, -0.014, 0.112],
      [0, 0.051, 0, 0, -0.01, 0.07],
    ];
    fold(loop.map(([x, y, z, a, b, c]) => [s * x * len, y, z - s * x * 0.11, s * a, b, c]));
  }
  fold(
    [
      [0, 0, 0, 0.07, 0, 0.034],
      [-0.13, 0.027, 0.15, 0.123, 0.028, 0.046],
      [-0.3, 0.071, 0.4, 0.144, 0.045, 0.04],
      [-0.42, 0.006, 0.7, 0.142, 0.009, 0.03],
      [-0.42, -0.022, 0.92, 0.155, -0.002, 0.005],
      [-0.5, 0.017, 1.25, 0.153, 0.025, 0.054],
    ],
    0.117
  );
  fold(
    [
      [0, 0.02, 0, -0.068, 0.006, 0.05],
      [0.2, 0.072, 0.126, -0.097, 0.043, 0.115],
      [0.39, 0.025, 0.24, -0.081, 0.018, 0.133],
      [0.58, -0.02, 0.365, -0.092, 0.002, 0.122],
      [0.73, 0.029, 0.57, -0.131, 0.031, 0.086],
      [0.86, 0.085, 0.83, -0.14, 0.049, 0.072],
    ],
    0.13
  );
  const tie = brick(knot, 0.305, 0.29, 0.305, material(0xeab853, 0.31, 0.57), 0, 0.112, 0.013, 0.091);
  tie.rotation.z = -0.09;
  tie.rotation.y = 0.14;
  const bands = [];
  for (const horizontal of [true, false])
    for (const dir of [-1, 1]) {
      const extent = (horizontal ? W : D) / 2 - dir * (horizontal ? originX : originZ);
      const strip = cloth(wrap, 42, 0.005);
      const half = horizontal ? vec(0, 0, 0.147) : vec(0.147, 0, 0);
      const widths = curve([half, half]);
      bands.push((t) => {
        const floor = horizontal ? 0.738 : 0.755;
        const away = 2.35 * t * t * t,
          peel = Math.sin(PI * t);
        const side = extent + (horizontal ? 0.037 : 0.059) + away;
        const first = extent * t;
        const point = (l, y) => vec(originX + (horizontal ? dir * l : 0), y, originZ + (horizontal ? 0 : dir * l));
        const rail = curve([
          point(first + away - 0.024, floor + 0.89 * peel),
          point(first + 0.24 * (extent - first) + away, floor + 0.72 * peel),
          point(first + 0.55 * (extent - first) + away, floor + 0.26 * peel),
          point(first + 0.8 * (extent - first) + away, floor + 0.09 * peel),
          point(side - 0.112, floor + 0.025 * peel),
          point(side - 0.023, floor - 0.02),
          point(side, floor - 0.086),
          point(side + 0.06 * t, 0.32 - 0.35 * t),
          point(side + 0.08 * t, -0.13 - 0.57 * t),
          point(side + 0.14 * t, -0.397 - 0.88 * t),
          point(side - 0.027 + 0.13 * t, -0.45 - 0.9 * t),
          point(side - 0.23 + 0.29 * t, -0.454 - t),
        ]);
        strip(rail, widths);
      });
    }
  let wrappedAt = -1;
  function unwrap(p) {
    if (p === wrappedAt) return;
    wrappedAt = p;
    wrap.visible = p < 1;
    if (!wrap.visible) return;
    const bowT = Math.min(p * 1.55, 1),
      a = bowT * bowT * (3 - 2 * bowT);
    knot.visible = bowT < 1;
    knot.position.set(originX - 0.28 * a, 0.77 + 0.72 * a, originZ - 0.64 * a);
    knot.rotation.y = 0.06 + 1.41 * a;
    knot.rotation.z = -0.29 * a;
    knot.scale.setScalar(0.001 + 1 - a + 0.15 * Math.sin(a * PI));
    const peel = Math.max(0, (p - 0.16) / 0.84);
    for (const strip of bands) strip(peel * peel * (3 - 2 * peel));
    goldCloth.transparent = true;
    goldCloth.opacity = Math.min(1, Math.max(0, (0.88 - p) * 2.8));
    if (p > 0.88) wrap.visible = false;
  }
  // The highlight is painted in the lid's UV space to follow it through rotation.
  for (const face of cap.children.filter((o) => o.material.map === foil)) {
    face.material.onBeforeCompile = (shader) => {
      shader.uniforms.foilPhase = foilPhase;
      shader.fragmentShader =
        'uniform float foilPhase;\n' +
        shader.fragmentShader.replace(
          '#include <map_fragment>',
          '#include <map_fragment>\n' +
            'float d=abs(vMapUv.x+.26*vMapUv.y-foilPhase);' +
            'diffuseColor.rgb+=vec3(1.,.90,.71)*(.99*exp(-94.*d*d)+.20*exp(-18.*d*d));'
        );
    };
  }
  const giftLight = new T.PointLight(0xffca70, 0, 5.4, 1.2);
  giftLight.position.set(0, 1.36, 0.43);
  group.add(giftLight);
  const seam = brick(
    group,
    W - 0.07,
    0.024,
    D - 0.066,
    new T.MeshBasicMaterial({ color: 0xffedbe }),
    0,
    0.45,
    0,
    0.008
  );
  seam.castShadow = seam.receiveShadow = false;

  const reduce = matchMedia('(prefers-reduced-motion: reduce)');
  const aim = { x: 0, y: 0 },
    look = { x: 0, y: 0 };
  let progress = 0,
    burst = 0;
  const step = (v, a, b) => ease(Math.max(0, Math.min(1, (v - a) / (b - a))));
  let opening = 0,
    centreProgress = 0,
    angle = 0,
    target = 0,
    pointer = null,
    frame = 0,
    last = 0;
  const ease = (t) => t * t * (3 - 2 * t);
  function render(now) {
    frame = 0;
    const dt = Math.min(48, now - last || 16);
    last = now;
    angle = reduce.matches ? target : angle + (target - angle) * (1 - Math.exp(-dt / 76));
    const damping = reduce.matches ? 1 : 1 - Math.exp(-dt / 115);
    look.x += (aim.x - look.x) * damping;
    look.y += (aim.y - look.y) * damping;
    const t = opening,
      dramatic = reduce.matches ? 0 : Math.sin(Math.PI * t);
    unwrap(step(progress, 0.115, 0.327));
    giftLight.intensity = burst * 5.7 + 0.4 * t;
    seam.visible = burst > 0.04 && t < 0.42;
    foilPhase.value =
      (progress < 0.43 ? -0.25 + step(progress, 0.001, 0.35) * 1.75 : -0.18 + step(progress, 0.55, 0.88) * 1.68) +
      look.x * 0.46;
    light.position.x = -5 + centreProgress * 4 - t * 3 + look.x * 2;
    cap.rotation.x = -1.74 * t - 0.085 * Math.sin(t * PI);
    lift.position.y =
      -0.65 * (1 - step(t, 0.035, 0.39)) + 0.22 * step(t, 0.53, 0.9) * (1 - step(progress, 0.61, 0.78));
    const elevation = 0.84 - 0.028 * t - 0.17 * dramatic + look.y * 0.068;
    group.rotation.y = angle - 0.39 + 0.5 * centreProgress - 0.29 * t + look.x * 0.14 + dramatic * 0.15;
    camera.position.set(0, 13 * Math.sin(elevation), 13 * Math.cos(elevation));
    camera.lookAt(0, 0, 0);
    camera.updateMatrixWorld();
    group.updateMatrixWorld();
    const points = [];
    function corners(parent, y0, y1, z0, z1) {
      const transform = new T.Matrix4().multiplyMatrices(camera.matrixWorldInverse, parent.matrixWorld);
      for (const x of [-W / 2, W / 2])
        for (const y of [y0, y1])
          for (const z of [z0, z1]) {
            points.push(new T.Vector3(x, y, z).applyMatrix4(transform));
          }
    }
    corners(group, -0.46, 0.45, -D / 2, D / 2);
    corners(cap, -0.02, 0.27, 0, D);
    const bounds = new T.Box3().setFromPoints(points);
    const centre = bounds.getCenter(new T.Vector3());
    const size = bounds.getSize(new T.Vector3());
    const aspect = canvas.clientWidth / canvas.clientHeight;
    const halfHeight = Math.max(size.y / 0.88, size.x / (aspect * 0.86), 5.25) / 2;
    const halfWidth = halfHeight * aspect;
    Object.assign(camera, {
      left: centre.x - halfWidth,
      right: centre.x + halfWidth,
      top: centre.y + halfHeight - 0.045,
      bottom: centre.y - halfHeight - 0.045,
    });
    camera.updateProjectionMatrix();
    renderer.render(scene, camera);
    function project(parent, x, y, z) {
      const v = vec(x, y, z).applyMatrix4(parent.matrixWorld).project(camera);
      return { x: v.x * 0.5, y: -v.y * 0.5 };
    }
    reveal.track({
      left: project(group, -W * 0.49, 0.46, D * 0.49),
      right: project(group, W * 0.49, 0.46, D * 0.49),
      clasp: project(group, 0, 0.46, D * 0.49),
      neck: project(group, 0, 0.51, -D * 0.39),
      knot: project(knot, 0, 0.21, 0),
      mark: project(cap, 0, 0.27, D * 0.34),
      inside: project(group, 0, 0.79, 0.27),
      lid: project(cap, 0, -0.02, D * 0.52),
    });
    if (Math.abs(angle - target) > 0.0006 || Math.abs(aim.x - look.x) + Math.abs(aim.y - look.y) > 0.005)
      request();
  }
  function request() {
    if (!frame) frame = requestAnimationFrame(render);
  }
  function layout() {
    const w = canvas.clientWidth,
      h = canvas.clientHeight;
    if (!w || !h) return;
    renderer.setSize(w, h, false);
    request();
  }
  reveal.bind((open, centre, p, glow) => {
    if (progress === p && opening === open && centreProgress === centre) return;
    opening = open;
    centreProgress = centre;
    progress = p;
    burst = glow;
    if (reduce.matches) aim.x = aim.y = 0;
    if (frame) cancelAnimationFrame(frame);
    render(performance.now());
  });
  const stage = document.getElementById('stage');
  stage.addEventListener(
    'pointermove',
    (e) => {
      if (e.pointerType !== 'mouse' || pointer || reduce.matches) return;
      const r = stage.getBoundingClientRect();
      aim.x = (2 * (e.clientX - r.left)) / r.width - 1;
      aim.y = (2 * (e.clientY - r.top)) / r.height - 1;
      request();
    },
    { passive: true }
  );
  stage.addEventListener('pointerleave', () => {
    aim.x = aim.y = 0;
    request();
  });
  function reset() {
    target = 0;
    request();
  }
  canvas.onpointerdown = (e) => {
    if (pointer || e.button !== 0) return;
    pointer = { id: e.pointerId, x: e.clientX, angle: target };
    canvas.setPointerCapture(e.pointerId);
  };
  canvas.onpointermove = (e) => {
    if (pointer && pointer.id === e.pointerId) {
      target = pointer.angle + ((e.clientX - pointer.x) / canvas.clientWidth) * 5.5;
      request();
    }
  };
  canvas.onlostpointercapture = canvas.onpointercancel = () => {
    pointer = null;
  };
  canvas.onkeydown = (e) => {
    if (['ArrowLeft', 'ArrowRight', 'Enter', ' ', 'Home'].includes(e.key)) e.preventDefault();
    if (e.key === 'ArrowLeft' || e.key === 'ArrowRight') {
      target += e.key === 'ArrowLeft' ? -0.3 : 0.3;
      request();
    }
    if (e.key === 'Enter' || e.key === ' ') reveal.toggle();
    if (e.key === 'Home') reset();
  };
  new ResizeObserver(layout).observe(canvas);
  layout();
}
