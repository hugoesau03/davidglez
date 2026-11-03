const TRAZOS = [
  { d: "M0 215C80 165 150 120 225 75 265 50 300 25 335 0", grueso: true },
  { d: "M0 290C100 225 190 165 280 110 330 78 375 40 415 0", grueso: false },
  {
    d: "M1200 395C1120 450 1040 495 965 530 925 550 890 575 865 600",
    grueso: true,
  },
  {
    d: "M1200 320C1100 395 1000 455 905 500 860 525 815 560 785 600",
    grueso: false,
  },
];

/** Cintas doradas de las esquinas, como en la app; se dibujan al cargar. */
export function Cintas() {
  return (
    <svg
      aria-hidden="true"
      className="pointer-events-none absolute inset-0 h-full w-full motion-safe:animate-flotar"
      viewBox="0 0 1200 600"
      preserveAspectRatio="xMidYMid slice"
      fill="none"
    >
      {TRAZOS.map((t, i) => (
        <path
          key={t.d}
          d={t.d}
          pathLength={1}
          stroke="var(--acento)"
          strokeWidth={t.grueso ? 5 : 2}
          strokeOpacity={t.grueso ? 1 : 0.3}
          strokeDasharray={1}
          style={{ animationDelay: `${i * 150}ms` }}
          className="motion-safe:animate-dibujar"
        />
      ))}
    </svg>
  );
}
