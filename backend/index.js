const express = require('express');
const cors = require('cors');
const pool = require('./db');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middlewares
app.use(cors());
app.use(express.json());

// Ruta de prueba rápida
app.get('/', (req, res) => {
  res.json({ mensaje: 'API de Cronología Cristológica funcionando correctamente 🚀' });
});

// 1. Obtener todos los eventos con sus ubicaciones, pasajes de los 4 evangelios y testigos (con filtros opcionales)
app.get('/api/eventos', async (req, res) => {
  try {
    const { etapa, region, personaje, busqueda } = req.query;

    let query = `
      SELECT 
        e.id,
        e.orden_cronologico,
        e.titulo,
        e.etapa_ministerio,
        e.fecha_aproximada,
        e.tipo_evento,
        e.resumen_cristologico,
        u.nombre_lugar,
        u.region,
        u.latitud,
        u.longitud,
        COALESCE(
          (SELECT json_agg(json_build_object(
            'evangelista', pb.evangelista,
            'cita', pb.cita,
            'texto_resumen', pb.texto_resumen
          ) ORDER BY CASE pb.evangelista 
            WHEN 'Mateo' THEN 1 
            WHEN 'Marcos' THEN 2 
            WHEN 'Lucas' THEN 3 
            WHEN 'Juan' THEN 4 
          END)
          FROM pasajes_biblicos pb WHERE pb.evento_id = e.id), '[]'
        ) AS pasajes,
        COALESCE(
          (SELECT json_agg(json_build_object(
            'id', p.id,
            'nombre', p.nombre,
            'rol', p.rol_o_grupo,
            'participacion', ep.tipo_participacion
          ))
          FROM evento_personaje ep
          JOIN personajes p ON ep.personaje_id = p.id
          WHERE ep.evento_id = e.id), '[]'
        ) AS testigos
      FROM eventos e
      LEFT JOIN ubicaciones u ON e.ubicacion_id = u.id
      WHERE 1=1
    `;

    const params = [];

    if (etapa) {
      params.push(etapa);
      query += ` AND e.etapa_ministerio = $${params.length}`;
    }

    if (region) {
      params.push(region);
      query += ` AND u.region = $${params.length}`;
    }

    if (personaje) {
      params.push(personaje);
      query += ` AND EXISTS (
        SELECT 1 FROM evento_personaje ep2 
        JOIN personajes p2 ON ep2.personaje_id = p2.id 
        WHERE ep2.evento_id = e.id AND p2.nombre = $${params.length}
      )`;
    }

    if (busqueda) {
      params.push(`%${busqueda}%`);
      query += ` AND (e.titulo ILIKE $${params.length} OR e.resumen_cristologico ILIKE $${params.length})`;
    }

    query += ` ORDER BY e.orden_cronologico ASC;`;

    const result = await pool.query(query, params);
    res.json(result.rows);
  } catch (error) {
    console.error('Error al obtener eventos:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
});

// 2. Obtener listas únicas para llenar los selectores de filtros en Angular
app.get('/api/filtros', async (req, res) => {
  try {
    const etapas = await pool.query('SELECT DISTINCT etapa_ministerio FROM eventos ORDER BY etapa_ministerio');
    const regiones = await pool.query('SELECT DISTINCT region FROM ubicaciones ORDER BY region');
    const personajes = await pool.query('SELECT DISTINCT nombre FROM personajes ORDER BY nombre');

    res.json({
      etapas: etapas.rows.map(r => r.etapa_ministerio),
      regiones: regiones.rows.map(r => r.region),
      personajes: personajes.rows.map(r => r.nombre)
    });
  } catch (error) {
    console.error('Error al obtener filtros:', error);
    res.status(500).json({ error: 'Error al cargar opciones de filtro' });
  }
});

app.listen(PORT, () => {
  console.log(`🚀 Servidor Backend corriendo en http://localhost:${PORT}`);
});