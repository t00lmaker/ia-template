import { Link } from 'react-router-dom'

export default function Home() {
  return (
    <section className="flex flex-col items-center gap-6 text-center">
      <h1 className="text-4xl font-bold tracking-tight sm:text-5xl">
        Saiba o valor real do seu carro
      </h1>
      <p className="max-w-xl text-lg text-zinc-600 dark:text-zinc-400">
        Avaliação rápida e baseada em dados de mercado. Comece informando os
        dados do veículo.
      </p>
      <Link
        to="/sobre"
        className="rounded-md bg-violet-600 px-5 py-3 font-medium text-white transition-colors hover:bg-violet-700"
      >
        Começar avaliação
      </Link>
    </section>
  )
}
