const API_BASE = window.location.origin.includes("8000")
  ? window.location.origin
  : "http://localhost:8000";

const statusEl = document.getElementById("api-status");
const formEl = document.getElementById("cita-form");
const listaEl = document.getElementById("citas-lista");
const citas = [];

async function checkHealth() {
  try {
    const res = await fetch(`${API_BASE}/health`);
    if (!res.ok) throw new Error("Estado no disponible");
    statusEl.textContent = "API conectada";
  } catch {
    statusEl.textContent = "API sin conexión (modo local)";
  }
}

function renderCitas() {
  listaEl.innerHTML = "";
  if (citas.length === 0) {
    listaEl.innerHTML = "<li>No hay citas registradas todavía.</li>";
    return;
  }
  for (const item of citas) {
    const li = document.createElement("li");
    li.textContent = `${item.fecha} — ${item.paciente} (${item.especialidad})`;
    listaEl.appendChild(li);
  }
}

formEl.addEventListener("submit", (event) => {
  event.preventDefault();
  const paciente = document.getElementById("paciente").value.trim();
  const especialidad = document.getElementById("especialidad").value.trim();
  const fecha = document.getElementById("fecha").value;
  if (!paciente || !especialidad || !fecha) return;
  citas.push({ paciente, especialidad, fecha });
  renderCitas();
  formEl.reset();
});

checkHealth();
renderCitas();