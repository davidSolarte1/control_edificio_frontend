import { EstadoServicio } from '@/modules/sistema/EstadoServicio'

// Placeholder del paso 1: el router, el layout y el sistema de diseño llegan en el paso 4.
export function App() {
  return (
    <main style={{ fontFamily: 'system-ui', padding: 24 }}>
      <h1>Portón de Oriente</h1>
      <EstadoServicio />
    </main>
  )
}
