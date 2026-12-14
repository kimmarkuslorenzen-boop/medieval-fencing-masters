import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';

const view = document.getElementById('view');
const scene = new THREE.Scene();
scene.background = new THREE.Color(0xe8eef5);
const camera = new THREE.PerspectiveCamera(42, 1, 0.1, 50);
camera.position.set(2.0, 1.3, 3.2);
const renderer = new THREE.WebGLRenderer({ 
  antialias: false,
  // Needed so the canvas can be read back as PNG (hemaPose.save()).
  preserveDrawingBuffer: true,
  powerPreference: 'high-performance',
  alpha: false 
});
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 1.5));
renderer.setSize(view.clientWidth, view.clientHeight);
view.appendChild(renderer.domElement);
const controls = new OrbitControls(camera, renderer.domElement);
controls.target.set(0, 0.95, 0);
controls.enableDamping = true;
controls.dampingFactor = 0.08;
controls.enablePan = false;

scene.add(new THREE.AmbientLight(0xffffff, 0.6));
const light = new THREE.DirectionalLight(0xffffff, 0.75);
light.position.set(2, 5, 3);
scene.add(light);
scene.add(new THREE.GridHelper(10, 20, 0xc5d0e0, 0xd8e0ea));

// Fixed-length skeleton (Y-up)
const bones = {
  // name: { parent, length, angle (local), pos computed }
};
const hierarchy = [
  { name: 'hip', parent: null, length: 0, angle: 0 },
  { name: 'waist', parent: 'hip', length: 0.16, angle: Math.PI/2 },
  { name: 'chest', parent: 'waist', length: 0.26, angle: Math.PI/2 },
  { name: 'neck', parent: 'chest', length: 0.12, angle: Math.PI/2 },
  { name: 'head', parent: 'neck', length: 0.10, angle: Math.PI/2 },
  { name: 'lShoulder', parent: 'chest', length: 0.18, angle: Math.PI },
  { name: 'lElbow', parent: 'lShoulder', length: 0.27, angle: Math.PI*0.6 },
  { name: 'lHand', parent: 'lElbow', length: 0.26, angle: Math.PI*0.5 },
  { name: 'rShoulder', parent: 'chest', length: 0.18, angle: 0 },
  { name: 'rElbow', parent: 'rShoulder', length: 0.27, angle: Math.PI*0.4 },
  { name: 'rHand', parent: 'rElbow', length: 0.26, angle: Math.PI*0.5 },
  { name: 'lHip', parent: 'hip', length: 0.10, angle: Math.PI },
  { name: 'lKnee', parent: 'lHip', length: 0.44, angle: -Math.PI/2 },
  { name: 'lFoot', parent: 'lKnee', length: 0.44, angle: -Math.PI/2 },
  { name: 'rHip', parent: 'hip', length: 0.10, angle: 0 },
  { name: 'rKnee', parent: 'rHip', length: 0.44, angle: -Math.PI/2 },
  { name: 'rFoot', parent: 'rKnee', length: 0.44, angle: -Math.PI/2 },
];

const state = {};
hierarchy.forEach(b => {
  state[b.name] = { parent: b.parent, length: b.length, angle: b.angle, pos: new THREE.Vector3() };
});
state.hip.pos.set(0, 0.90, 0);

function updatePositions() {
  function recurse(name) {
    const b = state[name];
    if (b.parent) {
      const p = state[b.parent];
      const len = b.length;
      // Use stored local direction if available, else angle
      if (b.dir) {
        b.pos.copy(p.pos).add(b.dir.clone().normalize().multiplyScalar(len));
      } else {
        const ang = b.angle;
        b.pos.x = p.pos.x + Math.cos(ang) * len;
        b.pos.y = p.pos.y + Math.sin(ang) * len;
        b.pos.z = p.pos.z;
      }
      // Extra spine pitch in Z
      if (name === 'waist' || name === 'chest' || name === 'neck' || name === 'head') {
        b.pos.z += Math.sin(spinePitch) * len * 0.6;
        b.pos.x += Math.sin(spineYaw) * len * 0.4;
      }
    }
    hierarchy.forEach(child => {
      if (child.parent === name) recurse(child.name);
    });
  }
  recurse('hip');
}

const bodyMat = new THREE.MeshStandardMaterial({ color: 0xb8d4e8, roughness: 0.4 });
const jointMats = {};
const colors = { hip:0xff88cc, chest:0xffdd44, head:0xffdd44, lHand:0xff66aa, rHand:0xff66aa, lFoot:0x55cc88, rFoot:0x55cc88 };

const volDefs = [
  ['chest','waist',0.13,0.10], ['waist','hip',0.10,0.11],
  ['lShoulder','lElbow',0.045,0.035], ['lElbow','lHand',0.035,0.028],
  ['rShoulder','rElbow',0.045,0.035], ['rElbow','rHand',0.035,0.028],
  ['lHip','lKnee',0.055,0.04], ['lKnee','lFoot',0.04,0.028],
  ['rHip','rKnee',0.055,0.04], ['rKnee','rFoot',0.04,0.028],
];
const volMeshes = volDefs.map(([a,b,r1,r2]) => {
  const m = new THREE.Mesh(new THREE.CylinderGeometry(1,1,1,12), bodyMat);
  m.userData = {a,b,r1,r2};
  scene.add(m);
  return m;
});
const headGroup = new THREE.Group();
const headMesh = new THREE.Mesh(new THREE.SphereGeometry(0.10, 18, 14), bodyMat);
headGroup.add(headMesh);
// Eyes
const eyeMat = new THREE.MeshStandardMaterial({ color: 0x222222 });
const leftEye = new THREE.Mesh(new THREE.SphereGeometry(0.018, 8, 6), eyeMat);
leftEye.position.set(-0.035, 0.02, 0.08);
const rightEye = new THREE.Mesh(new THREE.SphereGeometry(0.018, 8, 6), eyeMat);
rightEye.position.set(0.035, 0.02, 0.08);
headGroup.add(leftEye);
headGroup.add(rightEye);
// Mouth
const mouth = new THREE.Mesh(new THREE.BoxGeometry(0.04, 0.008, 0.01), eyeMat);
mouth.position.set(0, -0.03, 0.085);
headGroup.add(mouth);
// Schnurrbart – länger mit nach oben gewirbelten Spitzen
const mustacheMat = new THREE.MeshStandardMaterial({ color: 0x3a2a1a });
const mustache = new THREE.Mesh(new THREE.BoxGeometry(0.11, 0.014, 0.018), mustacheMat);
mustache.position.set(0, -0.018, 0.092);
headGroup.add(mustache);
// Linke Locke nach oben
const leftCurl = new THREE.Mesh(new THREE.TorusGeometry(0.018, 0.006, 6, 8, Math.PI), mustacheMat);
leftCurl.position.set(-0.055, -0.005, 0.09);
leftCurl.rotation.z = Math.PI * 0.6;
leftCurl.rotation.y = 0.3;
headGroup.add(leftCurl);
// Rechte Locke nach oben
const rightCurl = new THREE.Mesh(new THREE.TorusGeometry(0.018, 0.006, 6, 8, Math.PI), mustacheMat);
rightCurl.position.set(0.055, -0.005, 0.09);
rightCurl.rotation.z = -Math.PI * 0.6;
rightCurl.rotation.y = -0.3;
headGroup.add(rightCurl);
scene.add(headGroup);

// Feet with toes
const footMat = new THREE.MeshStandardMaterial({ color: 0xc9b08a });
function makeFoot(name) {
  const g = new THREE.Group();
  const sole = new THREE.Mesh(new THREE.BoxGeometry(0.06, 0.02, 0.14), footMat);
  sole.position.z = 0.04;
  g.add(sole);
  const toe = new THREE.Mesh(new THREE.SphereGeometry(0.018, 8, 6), new THREE.MeshStandardMaterial({ color: 0x88ddaa }));
  toe.position.set(0, 0.01, 0.12);
  toe.userData.name = name + 'Toe';
  g.add(toe);
  g.userData.toe = toe;
  scene.add(g);
  return g;
}
const lFootGroup = makeFoot('lFoot');
const rFootGroup = makeFoot('rFoot');
let lFootYaw = 0;
let rFootYaw = 0;

const jointSpheres = {};
Object.keys(state).forEach(name => {
  const col = colors[name] || 0xff5555;
  const s = new THREE.Mesh(new THREE.SphereGeometry(0.026,8,6), new THREE.MeshStandardMaterial({color:col}));
  s.userData.name = name;
  scene.add(s);
  jointSpheres[name] = s;
});

const sword = new THREE.Group();
const blade = new THREE.Mesh(new THREE.BoxGeometry(0.01,1,0.002), new THREE.MeshStandardMaterial({color:0xeeeeee, metalness:0.5}));
blade.position.y = 0.5;
sword.add(blade);
sword.add(new THREE.Mesh(new THREE.CylinderGeometry(0.011,0.011,0.30,8), new THREE.MeshStandardMaterial({color:0x6b4423})));
sword.add(new THREE.Mesh(new THREE.BoxGeometry(0.28,0.007,0.007), new THREE.MeshStandardMaterial({color:0xccc})));
scene.add(sword);
let swordLen = 1.2;
let swordDir = new THREE.Vector3(0, 1, 0);
let headPitch = 0.15; // nicken
let headYaw = 0;     // drehen
let spinePitch = 0;  // Oberkörper vor/zurück
let spineYaw = 0;    // Oberkörper links/rechts
const swordTip = new THREE.Mesh(
  new THREE.SphereGeometry(0.03, 8, 6),
  new THREE.MeshStandardMaterial({ color: 0x4488ff })
);
swordTip.userData.name = 'swordTip';
scene.add(swordTip);

function updateVisuals() {
  updatePositions();
  volMeshes.forEach(m => {
    const {a,b,r1,r2} = m.userData;
    const s = state[a].pos, e = state[b].pos;
    const mid = s.clone().add(e).multiplyScalar(0.5);
    const dir = e.clone().sub(s);
    const len = Math.max(dir.length(), 0.001);
    m.position.copy(mid);
    m.scale.set((r1+r2)*0.5, len, (r1+r2)*0.5);
    m.quaternion.setFromUnitVectors(new THREE.Vector3(0,1,0), dir.normalize());
  });
  headGroup.position.copy(state.head.pos);
  headGroup.rotation.set(headPitch, headYaw, 0);

  // Feet
  lFootGroup.position.copy(state.lFoot.pos);
  lFootGroup.position.y = 0.01;
  lFootGroup.rotation.y = lFootYaw;
  rFootGroup.position.copy(state.rFoot.pos);
  rFootGroup.position.y = 0.01;
  rFootGroup.rotation.y = rFootYaw;
  const show = document.getElementById('show-joints').checked;
  Object.entries(jointSpheres).forEach(([n,s]) => {
    s.position.copy(state[n].pos);
    s.visible = show;
  });

  const handSel = document.getElementById('sword-hand').value;
  sword.visible = handSel !== 'none';
  swordTip.visible = handSel !== 'none';
  if (handSel !== 'none') {
    const hand = state[handSel === 'left' ? 'lHand' : 'rHand'].pos;
    sword.position.copy(hand);
    swordLen = parseFloat(document.getElementById('sword-len').value);
    document.getElementById('len-val').textContent = swordLen.toFixed(2);
    // Orient sword along swordDir
    const dir = swordDir.clone().normalize();
    sword.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), dir);
    blade.scale.y = swordLen;
    blade.position.y = swordLen * 0.5;
    // Tip position
    swordTip.position.copy(hand).add(dir.multiplyScalar(swordLen));
  }
}

function setAngleTowards(name, target) {
  const b = state[name];
  if (!b.parent) return;
  const p = state[b.parent].pos;
  b.angle = Math.atan2(target.y - p.y, target.x - p.x);
}

function applyIK(endName, target) {
  const chains = {
    lHand: ['lShoulder','lElbow','lHand'],
    rHand: ['rShoulder','rElbow','rHand'],
    lFoot: ['lHip','lKnee','lFoot'],
    rFoot: ['rHip','rKnee','rFoot'],
  };
  const chain = chains[endName];
  if (!chain) return;
  const [root, mid, end] = chain;
  const rootPos = state[root].pos;
  const len1 = state[mid].length;
  const len2 = state[end].length;

  // Full 3D two-bone IK
  const toTarget = target.clone().sub(rootPos);
  let dist = toTarget.length();
  const maxR = len1 + len2 - 0.01;
  const minR = Math.abs(len1 - len2) + 0.01;
  dist = Math.max(minR, Math.min(dist, maxR));
  toTarget.normalize().multiplyScalar(dist);

  const dir = toTarget.clone().normalize();
  const cosA = (len1*len1 + dist*dist - len2*len2) / (2 * len1 * dist);
  const angle = Math.acos(Math.max(-1, Math.min(1, cosA)));

  // Perpendicular for knee/elbow bend (prefer outward)
  const side = endName.startsWith('l') ? -1 : 1;
  const up = new THREE.Vector3(0, 1, 0);
  const bendAxis = new THREE.Vector3().crossVectors(dir, up).normalize();
  if (bendAxis.length() < 0.1) bendAxis.set(1, 0, 0);
  const midDir = dir.clone().applyAxisAngle(bendAxis, angle * side);

  state[mid].dir = midDir;
  updatePositions();
  const midPos = state[mid].pos;
  state[end].dir = target.clone().sub(midPos).normalize();
}

function applyGravity() {
  updatePositions();
  const minY = Math.min(state.lFoot.pos.y, state.rFoot.pos.y);
  const delta = 0.0 - minY;
  if (Math.abs(delta) > 0.005) {
    state.hip.pos.y += delta;
    updatePositions();
  }
  updateVisuals();
}

// Interaction
const raycaster = new THREE.Raycaster();
const mouse = new THREE.Vector2();
let dragging = null;
const dragPlane = new THREE.Plane();

function getMouse(e) {
  const r = renderer.domElement.getBoundingClientRect();
  mouse.x = ((e.clientX - r.left)/r.width)*2 - 1;
  mouse.y = -((e.clientY - r.top)/r.height)*2 + 1;
}

// Touch: fingers are bigger than joints - pick the nearest handle on screen.
function nearestOnScreen(e, objs, maxPx) {
  const r = renderer.domElement.getBoundingClientRect();
  let best = null, bestD = maxPx;
  const v = new THREE.Vector3();
  for (const o of objs) {
    if (!o.visible) continue;
    o.getWorldPosition(v).project(camera);
    const x = (v.x + 1) / 2 * r.width + r.left;
    const y = (1 - v.y) / 2 * r.height + r.top;
    const d = Math.hypot(x - e.clientX, y - e.clientY);
    if (d < bestD) { bestD = d; best = o; }
  }
  return best;
}

let activeTouches = 0;
renderer.domElement.addEventListener('pointerdown', e => {
  if (e.pointerType === 'touch') activeTouches++;
  // A second finger means pinch-zoom/orbit, not a joint drag.
  if (activeTouches > 1) { dragging = null; controls.enabled = true; return; }
  getMouse(e);
  raycaster.setFromCamera(mouse, camera);
  const allPickables = [...Object.values(jointSpheres), swordTip, lFootGroup.userData.toe, rFootGroup.userData.toe];
  const hits = raycaster.intersectObjects(allPickables);
  if (!hits.length && e.pointerType !== 'mouse') {
    const near = nearestOnScreen(e, allPickables, 28);
    if (near) hits.push({ object: near });
  }
  if (hits.length) {
    e.stopImmediatePropagation();
    try { renderer.domElement.setPointerCapture(e.pointerId); } catch (_) {}
    dragging = hits[0].object.userData.name;
    controls.enabled = false;
    let origin;
    if (dragging === 'swordTip') origin = swordTip.position.clone();
    else if (dragging === 'lFootToe') origin = state.lFoot.pos.clone();
    else if (dragging === 'rFootToe') origin = state.rFoot.pos.clone();
    else if (state[dragging]) origin = state[dragging].pos.clone();
    else origin = new THREE.Vector3();
    dragPlane.setFromNormalAndCoplanarPoint(
      camera.getWorldDirection(new THREE.Vector3()).negate(),
      origin
    );
  }
}, { capture: true });

window.addEventListener('pointermove', e => {
  if (!dragging) return;
  getMouse(e);
  raycaster.setFromCamera(mouse, camera);
  const pt = new THREE.Vector3();
  if (raycaster.ray.intersectPlane(dragPlane, pt)) {
    if (dragging === 'lFootToe' || dragging === 'rFootToe') {
      const isLeft = dragging === 'lFootToe';
      const footPos = isLeft ? state.lFoot.pos : state.rFoot.pos;
      const dir = pt.clone().sub(footPos);
      dir.y = 0;
      if (dir.length() > 0.01) {
        const yaw = Math.atan2(dir.x, dir.z);
        if (isLeft) lFootYaw = yaw;
        else rFootYaw = yaw;
      }
    } else if (dragging === 'swordTip') {
      const handSel = document.getElementById('sword-hand').value;
      if (handSel !== 'none') {
        const hand = state[handSel === 'left' ? 'lHand' : 'rHand'].pos;
        swordDir.copy(pt).sub(hand).normalize();
      }
    } else if (dragging === 'head') {
      // Direktes Nicken und Drehen
      const neck = state.neck.pos;
      const offset = pt.clone().sub(neck);
      headPitch = Math.atan2(-offset.z, offset.y) * 0.9;
      headYaw = Math.atan2(offset.x, Math.hypot(offset.y, offset.z));
      headPitch = Math.max(-1.1, Math.min(0.8, headPitch));
    } else if (dragging === 'chest' || dragging === 'waist') {
      const hip = state.hip.pos;
      const offset = pt.clone().sub(hip);
      spinePitch = Math.atan2(offset.z, Math.abs(offset.y) + 0.15) * 1.1;
      spineYaw = Math.atan2(offset.x, Math.hypot(offset.y, Math.abs(offset.z)) + 0.15) * 0.8;
      spinePitch = Math.max(-1.0, Math.min(1.0, spinePitch));
      spineYaw = Math.max(-0.8, Math.min(0.8, spineYaw));
    } else if (dragging === 'lKnee' || dragging === 'rKnee' || dragging === 'lElbow' || dragging === 'rElbow') {
      // Continuous bend: keep lengths, allow wide angle range
      const isLeg = dragging.includes('Knee');
      const side = dragging.startsWith('l') ? 'l' : 'r';
      const parentName = isLeg ? side + 'Hip' : side + 'Shoulder';
      const endName = isLeg ? side + 'Foot' : side + 'Hand';
      const parent = state[parentName].pos;
      const end = state[endName].pos;
      const len1 = state[dragging].length;
      const len2 = state[endName].length;

      // Desired mid position from mouse, then project to valid length
      let desired = pt.clone();
      const toDesired = desired.clone().sub(parent);
      const dLen = toDesired.length();
      if (dLen > 0.01) {
        // Clamp so both segments can reach
        const maxReach = len1 + len2 - 0.02;
        const minReach = Math.abs(len1 - len2) + 0.02;
        const reach = end.distanceTo(parent);
        const clamped = Math.max(minReach, Math.min(reach, maxReach));

        // Place mid at len1 from parent toward desired, then correct end
        const midDir = toDesired.normalize();
        const midPos = parent.clone().add(midDir.multiplyScalar(len1));

        // Pull end to stay at len2 from mid while preferring original end direction
        const toEnd = end.clone().sub(midPos);
        const endDir = toEnd.length() > 0.01 ? toEnd.normalize() : midDir;
        const newEnd = midPos.clone().add(endDir.multiplyScalar(len2));

        // Only update if the chain is roughly consistent
        state[dragging].dir = midPos.clone().sub(parent).normalize();
        state[endName].dir = newEnd.clone().sub(midPos).normalize();

        // Softly move the end a little so the bend feels continuous
        const blend = 0.35;
        state[endName].pos.lerp(newEnd, blend);
      }
    } else if (dragging.endsWith('Hand') || dragging.endsWith('Foot')) {
      applyIK(dragging, pt);
    } else if (dragging === 'hip') {
      state.hip.pos.x = pt.x;
      state.hip.pos.y = pt.y;
    } else {
      setAngleTowards(dragging, pt);
    }
    applyGravity();
    updateVisuals();
  }
});

function endDrag(e) {
  if (e && e.pointerType === 'touch') activeTouches = Math.max(0, activeTouches - 1);
  dragging = null;
  controls.enabled = true;
}
window.addEventListener('pointerup', endDrag);
window.addEventListener('pointercancel', endDrag);

document.getElementById('sword-hand').addEventListener('change', updateVisuals);
document.getElementById('sword-len').addEventListener('input', updateVisuals);
document.getElementById('show-joints').addEventListener('change', updateVisuals);

function resize() {
  const w = view.clientWidth, h = view.clientHeight;
  camera.aspect = w / h;
  camera.updateProjectionMatrix();
  renderer.setSize(w, h);
}
window.addEventListener('resize', resize);
if (window.ResizeObserver) new ResizeObserver(resize).observe(view);
resize();

function animate() {
  requestAnimationFrame(animate);
  if (controls.enabled) controls.update();
  renderer.render(scene, camera);
}
updatePositions();
applyGravity();
document.getElementById('sword-hand').value = 'left';
updateVisuals();
animate();

// Presets
const PRESET_KEY = 'hema-pose-presets';
const v3 = o => new THREE.Vector3(o?.x ?? 0, o?.y ?? 0, o?.z ?? 0);
function serializePose() {
  const data = {
    hip: state.hip.pos.clone(),
    dirs: {},
    angles: {},
    headPitch, headYaw,
    spinePitch, spineYaw,
    lFootYaw, rFootYaw,
    swordDir: swordDir.clone()
  };
  Object.keys(state).forEach(k => {
    data.angles[k] = state[k].angle;
    if (state[k].dir) data.dirs[k] = state[k].dir.clone();
  });
  return data;
}
function revivePose(p) {
  const dirs = {};
  Object.keys(p.dirs || {}).forEach(k => { dirs[k] = v3(p.dirs[k]); });
  return { ...p, hip: v3(p.hip), dirs, swordDir: p.swordDir ? v3(p.swordDir) : null };
}
function applyPose(raw) {
  const p = revivePose(raw);
  state.hip.pos.copy(p.hip);
  hierarchy.forEach(b => { if (state[b.name]) delete state[b.name].dir; });
  Object.keys(p.angles || {}).forEach(k => { if (state[k]) state[k].angle = p.angles[k]; });
  Object.keys(p.dirs).forEach(k => { if (state[k]) state[k].dir = p.dirs[k].clone(); });
  headPitch = p.headPitch ?? 0.15;
  headYaw = p.headYaw ?? 0;
  spinePitch = p.spinePitch ?? 0;
  spineYaw = p.spineYaw ?? 0;
  lFootYaw = p.lFootYaw ?? 0;
  rFootYaw = p.rFootYaw ?? 0;
  if (p.swordDir) swordDir.copy(p.swordDir);
  if (p.swordHand) document.getElementById('sword-hand').value = p.swordHand;
  if (p.swordLen) document.getElementById('sword-len').value = p.swordLen;
  updatePositions();
  updateVisuals();
}
let customPresets = {};
try {
  const stored = JSON.parse(localStorage.getItem(PRESET_KEY) || '{}');
  if (stored && typeof stored === 'object') customPresets = stored;
} catch (_) { customPresets = {}; }
function storePresets() {
  try { localStorage.setItem(PRESET_KEY, JSON.stringify(customPresets)); } catch (_) {}
}
const presetsEl = document.getElementById('presets');
window.savePreset = function() {
  const name = document.getElementById('preset-name').value.trim();
  const input = document.getElementById('preset-name');
  if (!name) { input.classList.add('missing'); input.focus(); return; }
  input.classList.remove('missing');
  customPresets[name] = JSON.parse(JSON.stringify(serializePose()));
  storePresets();
  document.getElementById('preset-name').value = '';
  renderPresets();
};
function renderPresets() {
  presetsEl.innerHTML = '';
  Object.keys(customPresets).forEach(name => {
    const d = document.createElement('div');
    d.className = 'preset-item';
    const b = document.createElement('button');
    b.textContent = name;
    b.onclick = () => applyPose(customPresets[name]);
    const del = document.createElement('button');
    del.textContent = '×'; del.className = 'del';
    del.onclick = () => { delete customPresets[name]; storePresets(); renderPresets(); };
    d.appendChild(b); d.appendChild(del);
    presetsEl.appendChild(d);
  });
}
window.resetPose = function() {
  state.hip.pos.set(0, 0.90, 0);
  hierarchy.forEach(b => {
    if (state[b.name]) {
      state[b.name].angle = b.angle;
      delete state[b.name].dir;
    }
  });
  headPitch = 0.15;
  headYaw = 0;
  spinePitch = 0;
  spineYaw = 0;
  lFootYaw = 0;
  rFootYaw = 0;
  swordDir.set(0, 1, 0);
  updatePositions();
  applyGravity();
  updateVisuals();
};

renderPresets();

// ---------------------------------------------------------------- host bridge
// Flutter (Android/iOS WebView): JavaScriptChannel "PoseBridge".
// Flutter web: the page runs in an iframe, messages go via postMessage.
function toHost(msg) {
  if (window.PoseBridge && window.PoseBridge.postMessage) {
    window.PoseBridge.postMessage(JSON.stringify(msg));
  } else if (window.parent && window.parent !== window) {
    window.parent.postMessage({ source: 'hema-pose', ...msg }, '*');
  }
}
function currentPose() {
  const p = JSON.parse(JSON.stringify(serializePose()));
  p.swordHand = document.getElementById('sword-hand').value;
  p.swordLen = parseFloat(document.getElementById('sword-len').value);
  p.v = 1;
  return p;
}
window.hemaPose = {
  save() {
    controls.update();
    renderer.render(scene, camera);
    const png = renderer.domElement.toDataURL('image/png');
    toHost({ type: 'saved', png, pose: currentPose() });
  },
  load(pose) {
    try { applyPose(typeof pose === 'string' ? JSON.parse(pose) : pose); } catch (_) {}
  },
  pose: currentPose,
};
window.addEventListener('message', e => {
  const d = e.data;
  if (!d || d.target !== 'hema-pose') return;
  if (d.cmd === 'save') window.hemaPose.save();
  if (d.cmd === 'load') window.hemaPose.load(d.pose);
});
const panel = document.getElementById('sidebar');
document.getElementById('panel-toggle').addEventListener('click', () => {
  panel.classList.toggle('collapsed');
  setTimeout(resize, 220);
});
toHost({ type: 'ready' });
