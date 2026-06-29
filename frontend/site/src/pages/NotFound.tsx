import { Link } from 'react-router-dom'

export default function NotFound() {
  return (
    <section className="flex flex-col items-center gap-4 py-24 text-center">
      <h1 className="text-6xl font-bold text-violet-600">404</h1>
      <p className="text-zinc-600 dark:text-zinc-400">Página não encontrada.</p>
      <Link to="/" className="font-medium text-violet-600 hover:underline">
        Voltar ao início
      </Link>
    </section>
  )
}
