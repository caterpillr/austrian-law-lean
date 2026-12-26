/** Anker einer Bestimmung auf der Seite ihres Gesetzes: „§ 1319a“ → „p-1319a“, „Art. 1 § 5“ → „art-1-p-5“. */
export const stelleAnker = (nr: string): string =>
  nr.toLowerCase().replace(/§/g, 'p ').normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '');

/** Anker für die Zeilen einer Seite: Steht eine Bestimmung in mehreren Fassungen da, bekommt nur die erste Zeile den Anker. */
export const ankerVergeber = () => {
  const da = new Set<string>();
  return (nr: string): string | undefined => {
    const a = stelleAnker(nr);
    return da.has(a) ? undefined : (da.add(a), a);
  };
};
