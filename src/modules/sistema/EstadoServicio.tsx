import { useSalud } from './useSalud'

export function EstadoServicio() {
  const estado = useSalud()

  if (estado.fase === 'cargando') return <p>Verificando servicios…</p>
  if (estado.fase === 'error') return <p>Backend: sin conexión</p>

  return (
    <ul>
      <li>Backend: {estado.salud.status}</li>
      <li>Base de datos: {estado.salud.db ? 'conectada' : 'sin conexión'}</li>
    </ul>
  )
}
