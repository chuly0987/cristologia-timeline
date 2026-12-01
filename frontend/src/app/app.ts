import { Component, OnInit, inject, ChangeDetectorRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { CristologiaService, EventoCristologico, OpcionesFiltro, Pasaje } from './cristologia.service';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './app.html',
  styleUrl: './app.css'
})
export class App implements OnInit {
  private cristologiaService = inject(CristologiaService);
  private cdr = inject(ChangeDetectorRef);

  eventos: EventoCristologico[] = [];
  opcionesFiltro: OpcionesFiltro = { etapas: [], regiones: [], personajes: [] };
  eventoSeleccionado: EventoCristologico | null = null;
  cargando = true;
  errorConexion = false;

  // Filtros activos
  filtroEtapa = '';
  filtroRegion = '';
  filtroPersonaje = '';
  filtroBusqueda = '';

  readonly evangelistas: Array<'Mateo' | 'Marcos' | 'Lucas' | 'Juan'> = ['Mateo', 'Marcos', 'Lucas', 'Juan'];

  ngOnInit(): void {
    this.cargarFiltros();
    this.cargarEventos();
  }

  cargarFiltros(): void {
    this.cristologiaService.getFiltros().subscribe({
      next: (data) => {
        this.opcionesFiltro = data;
        this.cdr.detectChanges();
      },
      error: (err) => {
        console.error('Error cargando filtros:', err);
        this.cdr.detectChanges();
      }
    });
  }

  cargarEventos(): void {
    this.cargando = true;
    this.errorConexion = false;
    this.cristologiaService.getEventos({
      etapa: this.filtroEtapa,
      region: this.filtroRegion,
      personaje: this.filtroPersonaje,
      busqueda: this.filtroBusqueda
    }).subscribe({
      next: (data) => {
        this.eventos = data;
        this.cargando = false;
        this.cdr.detectChanges();
      },
      error: (err) => {
        console.error('Error cargando eventos:', err);
        this.cargando = false;
        this.errorConexion = true;
        this.cdr.detectChanges();
      }
    });
  }

  limpiarFiltros(): void {
    this.filtroEtapa = '';
    this.filtroRegion = '';
    this.filtroPersonaje = '';
    this.filtroBusqueda = '';
    this.cargarEventos();
  }

  seleccionarEvento(evento: EventoCristologico): void {
    this.eventoSeleccionado = evento;
  }

  cerrarModal(): void {
    this.eventoSeleccionado = null;
  }

  obtenerPasajePorEvangelista(evento: EventoCristologico, evangelista: string): Pasaje | undefined {
    return evento.pasajes.find(p => p.evangelista === evangelista);
  }

  obtenerClaseTipo(tipo: string): string {
    const t = (tipo || '').toLowerCase();
    if (t.includes('milagro')) return 'tipo-milagro';
    if (t.includes('enseñanza') || t.includes('sabiduría')) return 'tipo-ensenanza';
    if (t.includes('misericordia')) return 'tipo-misericordia';
    if (t.includes('pasión') || t.includes('sacrificio')) return 'tipo-pasion';
    if (t.includes('resurrección') || t.includes('glorificación') || t.includes('teofanía')) return 'tipo-gloria';
    if (t.includes('encarnación') || t.includes('profecía')) return 'tipo-encarnacion';
    return 'tipo-general';
  }

  obtenerIconoTipo(tipo: string): string {
    const t = (tipo || '').toLowerCase();
    if (t.includes('milagro')) return '✨';
    if (t.includes('enseñanza') || t.includes('sabiduría')) return '📜';
    if (t.includes('misericordia')) return '❤️';
    if (t.includes('pasión') || t.includes('sacrificio')) return '✝️';
    if (t.includes('resurrección') || t.includes('glorificación') || t.includes('teofanía')) return '🌅';
    if (t.includes('encarnación') || t.includes('profecía')) return '⭐';
    return '📖';
  }
}