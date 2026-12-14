import { useEffect, useState } from 'react'

export type Salud = { status: 'ok' | 'degraded'; db: boolean }

type Estado =
  | { fase: 'cargando' }
  | { fase: 'listo'; salud: Salud }
  | { fase: 'error' }

/** Consulta /api/health/ una vez al montar. */
export function useSalud(): Estado {
  const [estado, setEstado] = useState<Estado>({ fase: 'cargando' })

  useEffect(() => {
    const controller = new AbortController()
    fetch('/api/health/', { signal: controller.signal })
      .then((res) => res.json() as Promise<Salud>)
      .then((salud) => setEstado({ fase: 'listo', salud }))
      .catch((err: unknown) => {
        if (!controller.signal.aborted) setEstado({ fase: 'error' })
        return err
      })
    return () => controller.abort()
  }, [])

  return estado
}
