// 3D library map (browser version of the Godot project in "library-map try lang").
// Shelf boxes, cameras, markers, paths and the book lists are copied from the Godot scene (map_data.js, books_data.js).
import * as THREE from "three";
import { GLTFLoader } from "three/addons/loaders/GLTFLoader.js";

const D = window.MAP_DATA, B = window.BOOKS_DATA;
const $ = id => document.getElementById(id);
const canvas = $("c");

function fail(msg) {
  $("loadTitle").textContent = "Cannot load the 3D map";
  $("loadMsg").textContent = msg;
  $("loadBar").style.width = "0";
}

// ---------- three.js basics ----------
const renderer = new THREE.WebGLRenderer({ canvas, antialias: true });
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();
scene.background = new THREE.Color(0xa9abaf);                       // same sky colour as Godot
scene.add(new THREE.HemisphereLight(0xffffff, 0xb4b4b8, 1.9));      // ambient light
const omni = new THREE.PointLight(0xfff5d5, 9, 12.19, 1.1);          // OmniLight3D from the scene
omni.position.set(-1, 3.885206, -3.768411);
scene.add(omni);

const camera = new THREE.PerspectiveCamera(75, 1, 0.05, 4000);

function m4(a) { const m = new THREE.Matrix4(); m.set(...a); return m; }   // row-major, same as map_data.js

function resize() {
  const w = canvas.clientWidth || window.innerWidth, h = canvas.clientHeight || window.innerHeight;
  $("ui").style.transform = "scale(" + Math.min(w / 1152, h / 648) + ")";
  renderer.setSize(w, h, false);
  camera.aspect = w / h;
  camera.updateProjectionMatrix();
}
window.addEventListener("resize", resize);
resize();

// ---------- cameras (position + rotation, like the Camera3D nodes) ----------
const cams = {};
for (const [name, a] of Object.entries(D.cams)) {
  const p = new THREE.Vector3(), q = new THREE.Quaternion(), s = new THREE.Vector3();
  m4(a).decompose(p, q, s);
  cams[name] = { pos: p, quat: q };
}
let currentCam = "default_camera";
let isMoving = false;

function animateCamera(next) {
  if (next === currentCam || isMoving) return;
  isMoving = true;
  const target = cams[next].pos.clone();
  cams[next].pos.copy(cams[currentCam].pos);
  currentCam = next;
  const start = cams[next].pos.clone(), t0 = performance.now(), dur = 1000;
  (function step(now) {
    let t = Math.min((now - t0) / dur, 1);
    const e = t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2;   // cubic in-out
    cams[next].pos.lerpVectors(start, target, e);
    if (t < 1) requestAnimationFrame(step); else isMoving = false;
  })(t0);
}

// ---------- models ----------
const loader = new GLTFLoader();
loader.load("LIBRARY.glb",
  gltf => {
    const root = gltf.scene;
    root.applyMatrix4(m4(D.library_offset));
    scene.add(root);
    $("loading").hidden = true;
  },
  e => {
    if (e.lengthComputable) {
      const pct = Math.round(e.loaded / e.total * 100);
      $("loadBar").style.width = pct + "%";
      $("loadMsg").textContent = pct + "%";
    }
  },
  err => { console.error(err); fail("LIBRARY.glb did not load. Open this page through http://localhost/ (not by double-clicking the file)."); });

// arrow that runs along the track
const arrow = new THREE.Group();
arrow.visible = false;
scene.add(arrow);
let arrowModel = null;
loader.load("arrow.glb", g => { arrowModel = g.scene; arrowModel.matrixAutoUpdate = false; arrowModel.matrix.copy(m4(D.arrow_local)); arrow.add(arrowModel); });

// ---------- shelves (clickable boxes), hover markers, highlights ----------
const planeGeo = new THREE.PlaneGeometry(1, 1);
function sprite(spec, color) {
  const mesh = new THREE.Mesh(planeGeo, new THREE.MeshBasicMaterial({ color: color, side: THREE.DoubleSide }));
  mesh.matrixAutoUpdate = false;
  mesh.matrix.copy(m4(spec.m)).multiply(new THREE.Matrix4().makeScale(spec.w, spec.h, 1));
  mesh.visible = false;
  scene.add(mesh);
  return mesh;
}

const areas = {};   // name -> { shapes:[{inv, half}], markers:[mesh] }
for (const [name, a] of Object.entries(D.areas)) {
  areas[name] = {
    shapes: a.shapes.map(s => ({ inv: m4(s.m).invert(), half: new THREE.Vector3(...s.size).multiplyScalar(0.5) })),
    markers: a.markers.map(mk => sprite(mk, 0xff1a0a))
  };
}
const highlights = {};
for (const [name, h] of Object.entries(D.highlights)) highlights[name] = sprite(h, 0xffff00);

// ---------- track paths ----------
const paths = {};
for (const [name, pts] of Object.entries(D.paths)) {
  const cp = new THREE.CurvePath();
  for (let i = 0; i < pts.length - 1; i++) {
    const a = new THREE.Vector3(...pts[i].pos), b = new THREE.Vector3(...pts[i + 1].pos);
    cp.add(new THREE.CubicBezierCurve3(a, a.clone().add(new THREE.Vector3(...pts[i].out)), b.clone().add(new THREE.Vector3(...pts[i + 1].in)), b));
  }
  paths[name] = { curve: cp, length: cp.getLength(), progress: 0, visible: false };
}
const PATH_SPEED = 6;   // same as path_to_section_1.gd: progress += 6 * delta

function setPath(n, v) { paths["Path_To_Section_" + n].visible = v; }
function setHl(n, v) { if (highlights[n]) highlights[n].visible = v; }
function hideExtraPaths() { for (let i = 2; i <= 6; i++) setPath(i, false); }
function hideExtraHighlights() { ["sec3_highlight", "sec4_highlight", "sec5_highlight", "sec5b_highlight", "sec6_highlight"].forEach(n => setHl(n, false)); }

// ---------- raycast against the shelf boxes ----------
const raycaster = new THREE.Raycaster();
const ndc = new THREE.Vector2();
function pick(ev) {
  const r = canvas.getBoundingClientRect();
  ndc.set(((ev.clientX - r.left) / r.width) * 2 - 1, -((ev.clientY - r.top) / r.height) * 2 + 1);
  raycaster.setFromCamera(ndc, camera);
  const o = raycaster.ray.origin, d = raycaster.ray.direction;
  let best = null, bestT = Infinity;
  for (const [name, a] of Object.entries(areas)) {
    for (const s of a.shapes) {
      const lo = o.clone().applyMatrix4(s.inv);
      const ld = o.clone().add(d).applyMatrix4(s.inv).sub(lo);
      let t0 = 0, t1 = Infinity, hit = true;
      for (const ax of ["x", "y", "z"]) {
        if (Math.abs(ld[ax]) < 1e-9) { if (Math.abs(lo[ax]) > s.half[ax]) { hit = false; break; } continue; }
        let a1 = (-s.half[ax] - lo[ax]) / ld[ax], a2 = (s.half[ax] - lo[ax]) / ld[ax];
        if (a1 > a2) [a1, a2] = [a2, a1];
        t0 = Math.max(t0, a1); t1 = Math.min(t1, a2);
        if (t0 > t1) { hit = false; break; }
      }
      if (hit && t0 < bestT) { bestT = t0; best = name; }
    }
  }
  return best === "table_collisions" ? null : best;   // tables only block the click
}

// ---------- books / genre panel ----------
let currentlyClicked = "";
let clickedSection = 0;

function esc(s) { const d = document.createElement("div"); d.textContent = s; return d.innerHTML; }

function selectedStyle() { $("bgSelected").hidden = false; $("bgGenre").hidden = true; }

function showGenre() {
  const key = currentlyClicked === "MISC2" ? "MISC" : currentlyClicked;
  const g = B.genres[key];
  $("genre").textContent = key;
  // same text format as the Godot label: title / author / year, blank line between books
  $("booksLabel").textContent = g.books.map(b => b.title + "\n" + b.author + "\n" + b.year).join("\n \n");
  selectedStyle();
}

function sectionCam(n) { return n === 1 ? "section1_cam" : n === 2 ? "section2_cam" : "section_" + n + "_cam"; }

function goTo(key, section) {
  currentlyClicked = key;
  clickedSection = section;
  animateCamera(sectionCam(section));
  showGenre();
}

// ---------- mouse ----------
let hovered = null;
function setHover(name) {
  if (name === hovered) return;
  if (hovered && areas[hovered]) areas[hovered].markers.forEach(m => m.visible = false);
  hovered = name;
  if (hovered && areas[hovered]) areas[hovered].markers.forEach(m => m.visible = true);
  canvas.style.cursor = hovered ? "pointer" : "default";
}
canvas.addEventListener("pointermove", e => setHover(pick(e)));
canvas.addEventListener("pointerleave", () => setHover(null));
canvas.addEventListener("pointerdown", e => {
  canvas.focus();
  const name = pick(e);
  if (name && B.areaClick[name]) goTo(B.areaClick[name].key, B.areaClick[name].section);
});

// ---------- buttons ----------
function booksPanel(show) {
  $("btnHide").hidden = !show;
  $("booksLabel").hidden = !show;
  $("sprBooks").hidden = !show;
  $("btnShow").hidden = show;
}
$("btnShow").addEventListener("click", () => booksPanel(true));
$("btnHide").addEventListener("click", () => booksPanel(false));

function backToOverview() {
  animateCamera("default_camera");
  setHl("sec1_highlight", false);
  setHl("sec2_highlight", false);
  hideExtraHighlights();
  hideExtraPaths();
  setPath(1, false);
}

function track() {
  if (currentlyClicked === "") { setPath(1, false); hideExtraPaths(); return; }
  animateCamera("top_down_camera");
  hideExtraHighlights();
  hideExtraPaths();
  if (clickedSection >= 3) {
    setPath(1, false); setHl("sec1_highlight", false); setHl("sec2_highlight", false);
    setHl("sec3_highlight", clickedSection === 3);
    setHl("sec4_highlight", clickedSection === 4);
    setHl("sec5_highlight", clickedSection === 5);
    setHl("sec5b_highlight", clickedSection === 5);
    setHl("sec6_highlight", clickedSection === 6);
    for (let i = 3; i <= 6; i++) setPath(i, clickedSection === i);
    return;
  }
  if (currentlyClicked === "MISC") {
    setPath(1, false); setPath(2, true); setHl("sec1_highlight", false); setHl("sec2_highlight", true);
  } else {
    setPath(1, true); setHl("sec1_highlight", true); setHl("sec2_highlight", false);
  }
}
$("btnTrack").addEventListener("click", track);

// ---------- search ----------
function search(text) {
  const q = text.trim().toLowerCase();
  if (q === "") return;
  for (const key of Object.keys(B.genres)) {
    if (key.toLowerCase() === q) { goTo(key, B.genres[key].section); return; }
  }
  for (const [key, g] of Object.entries(B.genres)) {
    for (const b of g.books) {
      if ((b.title + "\n" + b.author + "\n" + b.year).toLowerCase().includes(q)) { goTo(key, g.section); return; }
    }
  }
  $("genre").textContent = "NOT FOUND";
  $("booksLabel").textContent = "No results for " + text;
  selectedStyle();
}
$("search").addEventListener("keydown", e => { e.stopPropagation(); if (e.key === "Enter") search(e.target.value); });

// ---------- keyboard ----------
const keys = new Set();
window.addEventListener("keydown", e => {
  if (e.target === $("search")) return;
  const k = e.key.toLowerCase();
  if (k === "a" || k === "d") keys.add(k);
  if (k === "w") animateCamera("top_down_camera");
  if (k === "s") animateCamera("default_camera");
  if (k === "4" || k === "r") backToOverview();
});
window.addEventListener("keyup", e => keys.delete(e.key.toLowerCase()));
window.addEventListener("blur", () => keys.clear());

// ---------- loop ----------
const yAxis = new THREE.Vector3(0, 1, 0);
const clock = new THREE.Clock();
const up = new THREE.Vector3(0, 1, 0);
const zero = new THREE.Vector3();
const lm = new THREE.Matrix4();

renderer.setAnimationLoop(() => {
  const dt = Math.min(clock.getDelta(), 0.1);

  // A / D turn the default and top-down cameras 1 degree per frame (at 60 fps)
  const turn = (keys.has("a") ? 1 : 0) - (keys.has("d") ? 1 : 0);
  if (turn) {
    const q = new THREE.Quaternion().setFromAxisAngle(yAxis, THREE.MathUtils.degToRad(turn * 60 * dt));
    for (const n of ["default_camera", "top_down_camera"]) cams[n].quat.premultiply(q);
  }

  // arrow along the visible path
  let shown = false;
  for (const p of Object.values(paths)) {
    p.progress = (p.progress + PATH_SPEED * dt) % p.length;
    if (p.visible && !shown && arrowModel) {
      const u = p.progress / p.length;
      const pos = p.curve.getPointAt(u), tan = p.curve.getTangentAt(u);
      lm.lookAt(zero, tan, up);                    // -Z points along the path
      arrow.position.copy(pos);
      arrow.quaternion.setFromRotationMatrix(lm);
      shown = true;
    }
  }
  arrow.visible = shown;

  camera.position.copy(cams[currentCam].pos);
  camera.quaternion.copy(cams[currentCam].quat);
  renderer.render(scene, camera);
});
