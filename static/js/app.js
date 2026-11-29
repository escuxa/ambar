/* ═══════════════════════════════════════════
   AMBAR ITT – app.js v8.1
   - Horario se recarga forzado al inscribir paquete
   - Calificaciones muestran 0 como "0 – NC"
   - Sin boton de paquete aleatorio en UI
   ═══════════════════════════════════════════ */

const DIAS  = ['Lunes','Martes','Miercoles','Jueves','Viernes'];
const HORAS = ['07:00','08:00','09:00','10:00','11:00','12:00',
               '13:00','14:00','15:00','16:00','17:00','18:00','19:00','20:00'];
const COLORES = {};
let colorIdx = 0;

function getColor(clave) {
  if (!(clave in COLORES)) COLORES[clave] = colorIdx++ % 8;
  return COLORES[clave];
}

function normalizarHora(valor) {
  const texto = String(valor == null ? '' : valor).trim();
  const m = texto.match(/^(\d{1,2}):(\d{2})/);
  return m ? `${m[1].padStart(2, '0')}:${m[2]}` : texto;
}

function normalizarDia(valor) {
  const texto = String(valor == null ? '' : valor)
    .normalize('NFD').replace(/[\u0300-\u036f]/g, '').trim().toLowerCase();
  return { lunes: 'Lunes', martes: 'Martes', miercoles: 'Miercoles',
           jueves: 'Jueves', viernes: 'Viernes' }[texto] || String(valor || '').trim();
}

// ─── Estado de secciones ─────────────────────────────────────
// false = nunca cargado o marcado para recargar
const loaded = {
  inicio: false, horario: false, kardex: false,
  carga: false, calificaciones: false
};

// ─── Navegacion ──────────────────────────────────────────────
const navItems  = document.querySelectorAll('.nav-item[data-seccion]');
const secciones = document.querySelectorAll('.seccion');

navItems.forEach(item => {
  item.addEventListener('click', () => {
    const sec = item.dataset.seccion;
    navItems.forEach(n => n.classList.remove('active'));
    secciones.forEach(s => s.classList.remove('active'));
    item.classList.add('active');
    document.getElementById(`sec-${sec}`)?.classList.add('active');
    cargarSeccion(sec);
    if (window.innerWidth < 768) sidebar.classList.remove('open');
  });
});

document.getElementById('nav-logout').addEventListener('click', async () => {
  if (!confirm('¿Deseas cerrar sesion?')) return;
  await fetch('/api/logout', { method: 'POST' });
  window.location.href = '/login';
});

const sidebar     = document.getElementById('sidebar');
const mainContent = document.getElementById('main');
document.getElementById('menu-toggle').addEventListener('click', () => {
  if (window.innerWidth < 768) {
    sidebar.classList.toggle('open');
  } else {
    sidebar.classList.toggle('collapsed');
    mainContent.classList.toggle('expanded');
  }
});

// Tabs carga
document.querySelectorAll('.tab').forEach(tab => {
  tab.addEventListener('click', () => {
    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
    document.querySelectorAll('.tab-content').forEach(tc => tc.classList.remove('active'));
    tab.classList.add('active');
    document.getElementById(`tab-${tab.dataset.tab}`)?.classList.add('active');
    if (tab.dataset.tab === 'manual') cargarManual();
  });
});

// ─── Carga de secciones ──────────────────────────────────────
async function cargarSeccion(sec) {
  if (loaded[sec]) return;
  loaded[sec] = true;
  if (sec === 'inicio')         await cargarInicio();
  if (sec === 'calificaciones') await cargarCalificaciones();
  if (sec === 'horario')        await cargarHorario();
  if (sec === 'kardex')         await cargarKardex();
  if (sec === 'carga')          await cargarPaquetes();
}

// ─── Forzar recarga de una seccion ───────────────────────────
function recargarSeccion(sec) {
  loaded[sec] = false;
  const el = document.getElementById(`sec-${sec}`);
  if (el && el.classList.contains('active')) {
    cargarSeccion(sec);
  }
}

// Navegar a una seccion (equivale a click en el nav)
function navegarA(sec) {
  navItems.forEach(n => n.classList.remove('active'));
  secciones.forEach(s => s.classList.remove('active'));
  const navItem = document.querySelector(`.nav-item[data-seccion="${sec}"]`);
  const secEl   = document.getElementById(`sec-${sec}`);
  if (navItem) navItem.classList.add('active');
  if (secEl)   secEl.classList.add('active');
  cargarSeccion(sec);
}

// ─── INICIO ──────────────────────────────────────────────────
async function cargarInicio() {
  try {
    const res  = await fetch('/api/perfil');
    const data = await res.json();
    if (!res.ok) throw new Error(data.error);
    document.getElementById('p-nombre').textContent    = data.nombre;
    document.getElementById('p-email').textContent     = data.email || '–';
    document.getElementById('p-carrera').textContent   = data.carrera.includes('SISTEMAS') ? 'ING. SIST. COMP.' : data.carrera;
    document.getElementById('p-semestre').textContent  = data.semestre;
    document.getElementById('p-psr').textContent       = data.prom_sin_rep.toFixed(2);
    document.getElementById('p-pcr').textContent       = data.prom_con_rep.toFixed(2);
    document.getElementById('p-pus').textContent       = data.prom_ult_sem.toFixed(2);
    document.getElementById('p-estatus').textContent   = data.estatus;
    document.getElementById('p-cred-acum').textContent  = data.creditos_acum;
    document.getElementById('p-cred-total').textContent = data.creditos_total;
    document.getElementById('p-pct').textContent       = data.porcentaje + '%';
    document.getElementById('progress-bar').style.width = data.porcentaje + '%';
    document.getElementById('foto-inicial').textContent = data.nombre.charAt(0);
    document.getElementById('top-avatar').textContent   = data.nombre.charAt(0);
    document.getElementById('top-carrera').textContent  = data.carrera;
  } catch(e) { console.error('Error perfil:', e); }
}

// ─── HORARIO ─────────────────────────────────────────────────
async function cargarHorario() {
  const wrap = document.getElementById('horario-wrap');
  wrap.innerHTML = '<p class="loading-msg">Cargando horario...</p>';
  try {
    const res  = await fetch('/api/horario');
    const data = await res.json();
    if (!res.ok) throw new Error(data.error);

    if (!data.length) {
      wrap.innerHTML = `<div class="card"><p class="empty-msg">
        No tienes materias inscritas aún.<br>
        Ve a <b>Carga de Materias</b> y selecciona un paquete.
      </p></div>`;
      return;
    }

    const filas = data.map(d => ({
      ...d,
      dia: normalizarDia(d.dia),
      inicio: normalizarHora(d.inicio),
      fin: normalizarHora(d.fin),
    }));
    const horasUsadas = new Set(filas.map(d => d.inicio).filter(Boolean));
    const horasFiltradas = [
      ...HORAS.filter(h => horasUsadas.has(h)),
      ...[...horasUsadas].filter(h => !HORAS.includes(h)).sort(),
    ];

    if (!horasFiltradas.length || !filas.some(d => DIAS.includes(d.dia))) {
      console.error('Horario sin horas/dias reconocidos:', data);
      wrap.innerHTML = `<div class="card"><p class="empty-msg">
        Hay ${data.length} registro(s), pero las horas o dias no se pudieron ubicar.<br>
        Revisa la consola del navegador.
      </p></div>`;
      return;
    }

    let html = '<div style="overflow-x:auto"><table class="horario-table"><thead><tr>';
    html += '<th>Hora</th>';
    DIAS.forEach(d => html += `<th>${d}</th>`);
    html += '</tr></thead><tbody>';

    horasFiltradas.forEach(hora => {
      html += `<tr><td class="hora-col">${hora}</td>`;
      DIAS.forEach(dia => {
        const clases = filas.filter(d => d.dia === dia && d.inicio === hora);
        if (!clases.length) { html += '<td></td>'; return; }
        html += '<td>';
        clases.forEach(c => {
          const ci = getColor(c.clave);
          html += `<div class="horario-cell color-${ci}">
            <div class="cell-nombre">${c.materia}</div>
            <div class="cell-aula">Aula: ${c.aula || '–'}</div>
            ${c.docente ? `<div class="cell-paquete">${c.docente.split(' ').slice(-2).join(' ')}</div>` : ''}
            <div class="cell-hora">${c.inicio}–${c.fin}</div>
          </div>`;
        });
        html += '</td>';
      });
      html += '</tr>';
    });
    html += '</tbody></table></div>';
    wrap.innerHTML = html;
  } catch(e) {
    wrap.innerHTML = `<p class="loading-msg" style="color:red">Error: ${e.message}</p>`;
  }
}

// ─── KARDEX ──────────────────────────────────────────────────
async function cargarKardex() {
  const wrap = document.getElementById('kardex-wrap');
  try {
    const res  = await fetch('/api/kardex');
    const data = await res.json();
    if (!res.ok) throw new Error(data.error);
    if (!data.length) { wrap.innerHTML = '<p class="loading-msg">Sin datos.</p>'; return; }

    // Agrupar por semestre, priorizar estatus mas reciente por materia
    const materiasUnicas = {};
    data.forEach(m => {
      const key = m.clave;
      if (!materiasUnicas[key]) {
        materiasUnicas[key] = m;
      } else {
        // Si tiene APROBADA en algun registro, mostrar ese
        if (m.estatus === 'APROBADA') materiasUnicas[key] = m;
        // Si el nuevo tiene calificacion y el actual no, actualizar
        else if (m.calificacion !== null && materiasUnicas[key].calificacion === null) materiasUnicas[key] = m;
      }
    });

    const porSemestre = {};
    Object.values(materiasUnicas).forEach(m => {
      const s = m.semestre || 0;
      if (!porSemestre[s]) porSemestre[s] = [];
      porSemestre[s].push(m);
    });

    let html = '';
    Object.keys(porSemestre).sort((a,b) => a-b).forEach(sem => {
      html += `<div class="kardex-semestre">
        <div class="kardex-sem-titulo">Semestre ${sem}</div>
        <div class="kardex-grid">`;
      porSemestre[sem].forEach(m => {
        const cls   = estatusClass(m.estatus);
        const calif = m.calificacion !== null ? m.calificacion.toFixed(0) : '–';
        html += `<div class="kardex-card ${cls}${m.optativa ? ' optativa' : ''}">
          <div class="kc-clave">${m.clave}</div>
          <div class="kc-nombre">${m.nombre}</div>
          <div class="kc-calif">Calificación: ${calif}</div>
          <div class="kc-creditos">Créditos: ${m.creditos}</div>
        </div>`;
      });
      html += '</div></div>';
    });
    wrap.innerHTML = html;
  } catch(e) {
    wrap.innerHTML = `<p class="loading-msg" style="color:red">Error: ${e.message}</p>`;
  }
}

function estatusClass(e) {
  return {'APROBADA':'aprobada','REPROBADA':'reprobada','CURSANDO':'cursando',
          'POR_CURSAR':'porcursar','INVALIDA':'invalida'}[e] || 'porcursar';
}

// ─── PAQUETES ─────────────────────────────────────────────────
// Sin boton de paquete aleatorio en la UI
async function cargarPaquetes() {
  const wrap = document.getElementById('paquetes-wrap');
  try {
    const res  = await fetch('/api/paquetes');
    const data = await res.json();
    if (!res.ok) throw new Error(data.error);
    if (!data.length) {
      wrap.innerHTML = '<p class="loading-msg">Sin paquetes disponibles.</p>';
      return;
    }

    let html = '';
    data.forEach(p => {
      const totalCred = p.materias.reduce((s, m) => s + m.creditos, 0);
      html += `<div class="paquete-card">
        <div class="paquete-header">
          <div>
            <div class="paquete-clave">Paquete ${p.clave}</div>
            <div class="paquete-desc">${p.descripcion || ''} · ${totalCred} créditos</div>
          </div>
          <button class="btn-inscribir" onclick="inscribirPaquete(${p.id},'${p.clave}')">
            Inscribir este paquete
          </button>
        </div>
        <div class="paquete-materias-grid">`;

      p.materias.forEach(m => {
        // Agrupar dias por hora para mostrar compacto
        const diasMap = {};
        (m.horarios || []).forEach(h => {
          const k = `${h.inicio}-${h.fin}`;
          if (!diasMap[k]) diasMap[k] = { inicio: h.inicio, fin: h.fin, aula: h.aula, dias: [] };
          diasMap[k].dias.push(h.dia.substring(0,3));
        });
        const horarioTexto = Object.values(diasMap).map(d =>
          `${d.dias.join('/')} ${d.inicio}–${d.fin} (${d.aula || '–'})`
        ).join(' | ');

        html += `<div class="pm-item">
          <div class="pm-nombre">${m.nombre}</div>
          <div class="pm-cred">${m.creditos} créditos</div>
          ${horarioTexto ? `<div class="pm-horario">📅 ${horarioTexto}</div>` : ''}
          ${m.docente ? `<div class="pm-docente">👤 ${m.docente}</div>` : ''}
        </div>`;
      });

      html += '</div></div>';
    });

    wrap.innerHTML = html;
  } catch(e) {
    wrap.innerHTML = `<p class="loading-msg" style="color:red">Error: ${e.message}</p>`;
  }
}

// ─── Inscribir paquete ────────────────────────────────────────
async function inscribirPaquete(id_paquete, clave) {
  if (!confirm(`¿Inscribir el Paquete ${clave}? Esto reemplazará tu carga actual del semestre.`)) return;
  const msgEl = document.getElementById('carga-msg');
  try {
    const res  = await fetch('/api/inscribir-paquete', {
      method: 'POST', headers: {'Content-Type':'application/json'},
      body: JSON.stringify({ id_paquete }),
    });
    const data = await res.json();
    msgEl.style.display = 'block';
    if (res.ok) {
      msgEl.className = 'carga-msg ok';
      msgEl.textContent = '✓ ' + data.mensaje;
      // Resetear cache de horario y calificaciones
      loaded['horario'] = false;
      loaded['calificaciones'] = false;
      // Navegar automáticamente al horario después de 1.2s
      setTimeout(() => { recargarSeccion('horario'); navegarA('horario'); }, 1200);
    } else {
      msgEl.className = 'carga-msg error';
      msgEl.textContent = '✗ ' + (data.error || 'Error al inscribir');
    }
  } catch(e) {
    msgEl.style.display = 'block';
    msgEl.className = 'carga-msg error';
    msgEl.textContent = '✗ Error de conexion.';
  }
}

// ─── CALIFICACIONES ───────────────────────────────────────────
// calificacion=0 se muestra como "0 – NC"
// calificacion=null se muestra como "Pendiente"
async function cargarCalificaciones() {
  const wrap = document.getElementById('calif-wrap');
  wrap.innerHTML = '<p class="loading-msg">Cargando calificaciones...</p>';
  try {
    const res  = await fetch('/api/calificaciones');
    const data = await res.json();
    if (!res.ok) throw new Error(data.error);

    if (!data.length) {
      wrap.innerHTML = `<div class="card"><p class="empty-msg">
        No tienes materias inscritas en el semestre actual.<br>
        Ve a <b>Carga de Materias</b> y selecciona un paquete.
      </p></div>`;
      return;
    }

    let html = '';
    data.forEach(mat => {
      // Promedio: solo unidades con calificacion > 0
      const califsConNota = mat.unidades.filter(u => u.calificacion !== null && u.calificacion > 0);
      const promedio = califsConNota.length
        ? (califsConNota.reduce((s, u) => s + u.calificacion, 0) / califsConNota.length).toFixed(1)
        : null;

      // Estado: si todas tienen cal=0 es recien inscrito
      const todasEnCero = mat.unidades.every(u => u.calificacion === 0);
      const algunaCalif = mat.unidades.some(u => u.calificacion !== null && u.calificacion > 0);
      const estadoClass = todasEnCero ? 'estado-pendiente'
                        : algunaCalif ? 'estado-parcial' : 'estado-pendiente';
      const estadoTexto = todasEnCero ? 'Sin calificaciones' : algunaCalif ? 'En curso' : 'Sin calificaciones';

      html += `
      <div class="calif-card">
        <div class="calif-card-header">
          <div class="calif-header-left">
            <span class="calif-clave">${mat.clave}</span>
            <div class="calif-nombre">${mat.nombre}</div>
            <div class="calif-meta">${mat.creditos} créditos · ${mat.unidades.length} unidades</div>
          </div>
          <div class="calif-header-right">
            <span class="estado-badge ${estadoClass}">${estadoTexto}</span>
            <div class="calif-promedio">
              <span class="prom-label">Promedio</span>
              <span class="prom-val ${promedio !== null ? colorPromedio(parseFloat(promedio)) : 'prom-nd'}">
                ${promedio !== null ? promedio : '–'}
              </span>
            </div>
          </div>
        </div>
        <div class="unidades-grid">
          ${mat.unidades.map(u => {
            const cal = u.calificacion;
            // 0 = NC (recien inscrito), null = pendiente, >0 = calificacion real
            const esNC      = cal === 0;
            const esPend    = cal === null;
            const aprobada  = !esNC && !esPend && cal >= 70;
            const reprobada = !esNC && !esPend && cal < 70;

            const cls  = esNC ? 'unidad-nc'
                        : esPend ? 'unidad-pendiente'
                        : aprobada ? 'unidad-aprobada' : 'unidad-reprobada';
            const icon = esNC ? '📋' : esPend ? '⏳' : aprobada ? '✓' : '✗';
            const valorTexto = esNC ? '0 – NC' : esPend ? 'Pendiente' : cal.toFixed(0);
            const barWidth   = esNC ? 0 : esPend ? 0 : cal;

            return `<div class="unidad-item ${cls}">
              <div class="unidad-num">Unidad ${u.numero}</div>
              <div class="unidad-nombre">${u.nombre}</div>
              <div class="unidad-cal">
                <span class="unidad-icon">${icon}</span>
                <span class="unidad-valor">${valorTexto}</span>
              </div>
              <div class="unidad-barra-wrap">
                <div class="unidad-barra" style="width:${barWidth}%"></div>
              </div>
            </div>`;
          }).join('')}
        </div>
      </div>`;
    });

    wrap.innerHTML = html;
  } catch(e) {
    wrap.innerHTML = `<p class="loading-msg" style="color:red">Error: ${e.message}</p>`;
  }
}

function colorPromedio(p) {
  if (p >= 90) return 'prom-excelente';
  if (p >= 80) return 'prom-bueno';
  if (p >= 70) return 'prom-regular';
  return 'prom-bajo';
}

// ═══════════════════════════════════════════════════════════════
// CARGA MANUAL
// ═══════════════════════════════════════════════════════════════
let materiasDisponibles = [];
let seleccion = {};
let loadedManual = false;

async function cargarManual() {
  if (loadedManual) { renderManual(); actualizarResumen(); return; }
  const wrap = document.getElementById('manual-wrap');
  wrap.innerHTML = '<p class="loading-msg">Cargando materias disponibles...</p>';
  try {
    const res  = await fetch('/api/materias-disponibles');
    const data = await res.json();
    if (!res.ok) throw new Error(data.error);
    materiasDisponibles = data;
    loadedManual = true;
    seleccion = {};
    data.forEach(mat => {
      const gi = mat.grupos.find(g => g.inscrito);
      if (gi) seleccion[mat.id_materia] = { ...gi };
    });
    renderManual();
    actualizarResumen();
  } catch(e) {
    wrap.innerHTML = `<p class="loading-msg" style="color:red">Error: ${e.message}</p>`;
  }
}

function renderManual() {
  const wrap = document.getElementById('manual-wrap');
  if (!materiasDisponibles.length) {
    wrap.innerHTML = '<p class="loading-msg">No hay materias disponibles.</p>';
    return;
  }
  let html = '';
  materiasDisponibles.forEach(mat => {
    const seleccionado = seleccion[mat.id_materia];
    html += `
    <div class="materia-bloque${seleccionado ? ' tiene-inscrito' : ''}" id="bloque-${mat.id_materia}">
      <div class="materia-bloque-header" onclick="toggleBloque(${mat.id_materia})">
        <div>
          <div class="materia-bloque-nombre">
            ${mat.nombre}
            ${seleccionado ? '<span class="badge-inscrito">✓ Seleccionada</span>' : ''}
          </div>
          <div class="materia-bloque-meta">
            ${mat.clave} · ${mat.creditos} créditos · ${mat.grupos.length} grupo${mat.grupos.length>1?'s':''} disponible${mat.grupos.length>1?'s':''}
          </div>
        </div>
        <span class="materia-toggle">▼</span>
      </div>
      <div class="materia-bloque-body">
        ${renderGrupos(mat)}
      </div>
    </div>`;
  });
  wrap.innerHTML = html;
}

function renderGrupos(mat) {
  if (!mat.grupos.length) return '<p class="empty-msg">Sin grupos disponibles.</p>';
  const sel = seleccion[mat.id_materia];
  const gruposAgrupados = {};
  mat.grupos.forEach(g => {
    if (!gruposAgrupados[g.id_grupo]) gruposAgrupados[g.id_grupo] = { ...g, dias: [...g.dias] };
  });
  let html = '';
  Object.values(gruposAgrupados).forEach(g => {
    const isSelected = sel && sel.id_grupo === g.id_grupo;
    const diasStr    = g.dias.map(d => d.substring(0,3)).join(', ');
    html += `
    <div class="grupo-item${isSelected ? ' grupo-selected' : ''}">
      <div class="grupo-info">
        <div class="grupo-maestro">${g.maestro}</div>
        <div class="grupo-horario">📅 ${diasStr} · ${g.hora_inicio}–${g.hora_fin} · Aula ${g.aula || '–'}</div>
      </div>
      <button class="btn-grupo${isSelected ? ' btn-grupo-sel' : ''}"
              onclick="seleccionarGrupo(${mat.id_materia}, ${g.id_grupo})">
        ${isSelected ? '✓ Seleccionado' : 'Seleccionar'}
      </button>
    </div>`;
  });
  return html;
}

function toggleBloque(id_materia) {
  document.getElementById(`bloque-${id_materia}`)?.classList.toggle('abierto');
}

function seleccionarGrupo(id_materia, id_grupo) {
  const mat   = materiasDisponibles.find(m => m.id_materia === id_materia);
  const grupo = mat?.grupos.find(g => g.id_grupo === id_grupo);
  if (!mat || !grupo) return;

  const choque = detectarChoque(id_materia, grupo);
  if (choque) {
    mostrarMsgManual('error', `✗ Choque de horario con ${choque}`);
    return;
  }

  if (seleccion[id_materia]?.id_grupo === id_grupo) {
    delete seleccion[id_materia];
  } else {
    seleccion[id_materia] = { ...grupo };
  }

  materiasDisponibles.forEach(m => actualizarBloqueUI(m));
  actualizarResumen();
}

function detectarChoque(id_materia_nueva, grupoNuevo) {
  for (const [mid, gSel] of Object.entries(seleccion)) {
    if (parseInt(mid) === id_materia_nueva) continue;
    for (const diaNuevo of grupoNuevo.dias) {
      if (gSel.dias.includes(diaNuevo)) {
        if (!(grupoNuevo.hora_fin <= gSel.hora_inicio || grupoNuevo.hora_inicio >= gSel.hora_fin)) {
          const m = materiasDisponibles.find(m => m.id_materia === parseInt(mid));
          return m ? m.nombre : 'otra materia';
        }
      }
    }
  }
  return null;
}

function actualizarBloqueUI(mat) {
  const bloque = document.getElementById(`bloque-${mat.id_materia}`);
  if (!bloque) return;
  const sel = seleccion[mat.id_materia];
  if (sel) {
    bloque.classList.add('tiene-inscrito');
    bloque.querySelector('.materia-bloque-nombre').innerHTML =
      `${mat.nombre} <span class="badge-inscrito">✓ Seleccionada</span>`;
  } else {
    bloque.classList.remove('tiene-inscrito');
    bloque.querySelector('.materia-bloque-nombre').textContent = mat.nombre;
  }
  bloque.querySelector('.materia-bloque-body').innerHTML = renderGrupos(mat);
}

function actualizarResumen() {
  const resumenEl = document.getElementById('manual-resumen');
  const listaEl   = document.getElementById('resumen-lista');
  const credsEl   = document.getElementById('resumen-creds');
  const btnCargar = document.getElementById('btn-cargar-materias');

  const items = Object.entries(seleccion).map(([mid, g]) => ({
    mat: materiasDisponibles.find(m => m.id_materia === parseInt(mid)), grupo: g,
  })).filter(i => i.mat);

  if (!items.length) {
    resumenEl.style.display = 'none';
    btnCargar.style.display = 'none';
    return;
  }

  resumenEl.style.display = 'block';
  btnCargar.style.display = 'block';
  credsEl.textContent = `${items.reduce((s,i) => s + i.mat.creditos, 0)} créditos`;

  listaEl.innerHTML = items.map(({ mat, grupo }) => `
    <div class="resumen-item">
      <div>
        <div class="resumen-materia">${mat.nombre}</div>
        <div class="resumen-detalle">
          ${grupo.maestro} &nbsp;·&nbsp;
          ${grupo.dias.map(d=>d.substring(0,3)).join(', ')} &nbsp;·&nbsp;
          ${grupo.hora_inicio}–${grupo.hora_fin} &nbsp;·&nbsp; Aula ${grupo.aula||'–'}
        </div>
      </div>
      <button class="btn-quitar" onclick="quitarSeleccion(${mat.id_materia})">✕</button>
    </div>
  `).join('');
}

function quitarSeleccion(id_materia) {
  delete seleccion[id_materia];
  const mat = materiasDisponibles.find(m => m.id_materia === id_materia);
  if (mat) actualizarBloqueUI(mat);
  actualizarResumen();
}

document.getElementById('btn-cargar-materias').addEventListener('click', async () => {
  const items = Object.entries(seleccion);
  if (!items.length) return;
  if (!confirm(`¿Confirmas cargar ${items.length} materia${items.length>1?'s':''}?`)) return;

  const btnCargar = document.getElementById('btn-cargar-materias');
  btnCargar.disabled = true;
  btnCargar.textContent = 'Cargando...';

  try {
    const grupos = items.map(([,g]) => g.id_grupo);
    const res    = await fetch('/api/cargar-materias', {
      method: 'POST', headers: {'Content-Type':'application/json'},
      body: JSON.stringify({ grupos }),
    });
    const data = await res.json();
    if (res.ok) {
      mostrarMsgManual('ok', `✓ ${data.mensaje}`);
      materiasDisponibles.forEach(mat => {
        const sel = seleccion[mat.id_materia];
        mat.grupos.forEach(g => { g.inscrito = sel ? g.id_grupo === sel.id_grupo : false; });
      });
      recargarSeccion('horario');
      recargarSeccion('calificaciones');
    } else {
      mostrarMsgManual('error', `✗ ${data.error}`);
    }
  } catch(e) {
    mostrarMsgManual('error', '✗ Error de conexion.');
  } finally {
    btnCargar.disabled = false;
    btnCargar.textContent = '📤 Cargar Materias';
  }
});

function mostrarMsgManual(tipo, texto) {
  const el = document.getElementById('manual-msg');
  el.style.display = 'block';
  el.className = `carga-msg ${tipo}`;
  el.textContent = texto;
  if (tipo === 'ok') setTimeout(() => { el.style.display = 'none'; }, 4500);
  el.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
}

// ─── Agregar clase para unidades NC ──────────────────────────
const styleNC = document.createElement('style');
styleNC.textContent = `
  .unidad-nc { background: #f9fafb; border-top: 3px solid #9ca3af; }
  .unidad-nc .unidad-icon  { color: #9ca3af; }
  .unidad-nc .unidad-valor { color: #9ca3af; font-size:13px; font-weight:500; }
  .unidad-nc .unidad-barra { background: #e5e7eb; }
`;
document.head.appendChild(styleNC);

// ─── Inicializar ──────────────────────────────────────────────
// Detectar seccion inicial del servidor
const secInicial = document.body.dataset.seccion || 'inicio';
const navInicial = document.querySelector(`.nav-item[data-seccion="${secInicial}"]`);
if (navInicial) {
  navItems.forEach(n => n.classList.remove('active'));
  secciones.forEach(s => s.classList.remove('active'));
  navInicial.classList.add('active');
  document.getElementById(`sec-${secInicial}`)?.classList.add('active');
  cargarSeccion(secInicial);
}
