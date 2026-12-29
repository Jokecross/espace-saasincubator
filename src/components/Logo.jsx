import { MARQUE } from '../lib/marque'

/** Le logo de SaaS Incubator : l'icône de la page de vente (public/icon.svg),
 *  puis le nom en Inter.
 *  `compact` : la version de l'en-tête du téléphone, un peu plus petite. */
export default function Logo({ compact = false, className = '' }) {
  const cote = compact ? 28 : 34
  return (
    <span
      role="img"
      aria-label={MARQUE}
      className={`inline-flex flex-none select-none items-center gap-2.5 ${className}`}
    >
      <img
        src="/icon.svg"
        alt=""
        aria-hidden="true"
        width={cote}
        height={cote}
        className="flex-none"
        style={{ width: cote, height: cote, borderRadius: cote * 0.225 }}
      />
      <span
        className="font-display font-semibold leading-none text-navy"
        style={{ fontSize: compact ? 16 : 17.5, letterSpacing: '-0.025em' }}
      >
        {MARQUE}
      </span>
    </span>
  )
}
