import { Injectable, inject } from '@angular/core';
import { HttpClient, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface Pasaje {
  evangelista: 'Mateo' | 'Marcos' | 'Lucas' | 'Juan';
  cita: string;
  texto_resumen: string;
}

export interface Testigo {
  id: number;
  nombre: string;
  rol: string;
  participacion: string;
}

export interface EventoCristologico {
  id: number;
  orden_cronologico: number;
  titulo: string;
  etapa_ministerio: string;
  fecha_aproximada: string;
  tipo_evento: string;
  resumen_cristologico: string;
  nombre_lugar: string;
  region: string;
  latitud: string;
  longitud: string;
  pasajes: Pasaje[];
  testigos: Testigo[];
}

export interface OpcionesFiltro {
  etapas: string[];
  regiones: string[];
  personajes: string[];
}

@Injectable({
  providedIn: 'root'
})
export class CristologiaService {
  private http = inject(HttpClient);
  private apiUrl = 'https://cristologia-timeline.onrender.com/api';

  getEventos(filtros?: { etapa?: string; region?: string; personaje?: string; busqueda?: string }): Observable<EventoCristologico[]> {
    let params = new HttpParams();
    if (filtros?.etapa) params = params.set('etapa', filtros.etapa);
    if (filtros?.region) params = params.set('region', filtros.region);
    if (filtros?.personaje) params = params.set('personaje', filtros.personaje);
    if (filtros?.busqueda) params = params.set('busqueda', filtros.busqueda);

    return this.http.get<EventoCristologico[]>(`${this.apiUrl}/eventos`, { params });
  }

  getFiltros(): Observable<OpcionesFiltro> {
    return this.http.get<OpcionesFiltro>(`${this.apiUrl}/filtros`);
  }
}