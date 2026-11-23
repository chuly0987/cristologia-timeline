import { Component, OnInit, inject } from '@angular/core';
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

  eventos: EventoCristologico[] = [];
  opcionesFiltro: OpcionesFiltro = { etapas: [], regiones: [], personajes: [] };
  eventoSeleccionado: EventoCristologico | null = null;
  cargando = true;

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
      next: (data) => (this.opcionesFiltro = data),
      error: (err) => console.error('Error cargando filtros:', err)
    });
  }

  cargarEventos(): void {
    this.cargando = true;
    this.cristologiaService.getEventos({
      etapa: this.filtroEtapa,
      region: this.filtroRegion,
      personaje: this.filtroPersonaje,
      busqueda: this.filtroBusqueda
    }).subscribe({
      next: (data) => {
        this.eventos = data;
        this.cargando = false;
      },
      error: (err) => {
        console.error('Error cargando eventos:', err);
        this.cargando = false;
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
}