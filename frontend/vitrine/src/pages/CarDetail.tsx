import { useParams } from 'react-router-dom'

export default function CarDetail() {
  const { id } = useParams()
  return (
    <section>
      <h1 className="mb-4 text-3xl font-bold">Veículo #{id}</h1>
      <p className="text-zinc-500 dark:text-zinc-400">
        Detalhes do veículo em breve.
      </p>
    </section>
  )
}
