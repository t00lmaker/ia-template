export default function Landing() {
  return (
    <>
      <section className="mx-auto flex max-w-4xl flex-col items-center gap-6 px-6 py-24 text-center">
        <h1 className="text-5xl font-bold tracking-tight sm:text-6xl">
          Descubra o valor real do seu carro
        </h1>
        <p className="max-w-xl text-lg text-zinc-600 dark:text-zinc-400">
          Avaliação precisa baseada em dados de mercado. Rápido, transparente e
          sem burocracia.
        </p>
        <div className="flex flex-wrap gap-3">
          <a
            href="#como-funciona"
            className="rounded-md bg-violet-600 px-6 py-3 font-medium text-white transition-colors hover:bg-violet-700"
          >
            Como funciona
          </a>
          <a
            href="#contato"
            className="rounded-md border border-zinc-300 px-6 py-3 font-medium text-zinc-700 transition-colors hover:bg-zinc-50 dark:border-zinc-700 dark:text-zinc-300 dark:hover:bg-zinc-900"
          >
            Fale conosco
          </a>
        </div>
      </section>

      <section
        id="como-funciona"
        className="border-t border-zinc-200 bg-zinc-50 py-20 dark:border-zinc-800 dark:bg-zinc-900"
      >
        <div className="mx-auto max-w-5xl px-6">
          <h2 className="mb-12 text-center text-3xl font-bold">
            Como funciona
          </h2>
          <div className="grid gap-8 sm:grid-cols-3">
            {[
              {
                step: '1',
                title: 'Informe o veículo',
                desc: 'Marca, modelo, ano e quilometragem.',
              },
              {
                step: '2',
                title: 'Análise de mercado',
                desc: 'Cruzamos dados de anúncios e vendas reais.',
              },
              {
                step: '3',
                title: 'Receba a avaliação',
                desc: 'Valor justo em segundos, sem complicação.',
              },
            ].map(({ step, title, desc }) => (
              <div key={step} className="flex flex-col gap-2">
                <span className="text-4xl font-bold text-violet-600">
                  {step}
                </span>
                <h3 className="text-lg font-semibold">{title}</h3>
                <p className="text-zinc-500 dark:text-zinc-400">{desc}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section id="contato" className="mx-auto max-w-xl px-6 py-20 text-center">
        <h2 className="mb-4 text-3xl font-bold">Fale conosco</h2>
        <p className="mb-8 text-zinc-500 dark:text-zinc-400">
          Em breve. Deixe seu e-mail e avisamos quando lançarmos.
        </p>
        <form className="flex flex-col gap-3 sm:flex-row">
          <input
            type="email"
            placeholder="seu@email.com"
            className="flex-1 rounded-md border border-zinc-300 px-4 py-2 text-sm outline-none focus:border-violet-500 dark:border-zinc-700 dark:bg-zinc-900"
          />
          <button
            type="submit"
            className="rounded-md bg-violet-600 px-5 py-2 text-sm font-medium text-white hover:bg-violet-700"
          >
            Avisar-me
          </button>
        </form>
      </section>
    </>
  )
}
