# Seite „Statistik“ (29. Dezember 2026)

Die Tabelle „In Zahlen“ von der Seite „Was Lean beweist“ steht jetzt auf einer eigenen Seite im Menü „Projekt“ (`site/statistik.md`),
mit weiteren Zahlen aus `tools/statistik.py`.

- **Gezählt** wird im Text ohne Kommentare: Deklarationen nach Art, Art des Beweises, Sätze mit und ohne Variablen, `@key`,
  `@nicht-modelliert`, Definitionen mit Ergebnis `Wertung`, zitierte Rechtssätze und Entscheidungen, Umfang je Sprache, Verlauf je Woche.
- **Schätzung:** Die Art des Beweises und die Einteilung in allgemeine und bestimmte Fälle lesen nur den Text, Lean läuft dafür nicht. Je
  zwölf zufällige Sätze beider Gruppen angesehen, alle richtig zugeordnet.
- **Startseite:** dieselbe Zählung wie die Statistik. Sie zeigt drei Sätze weniger als vorher, weil drei Kommentarzeilen, die mit
  „theorem“ beginnen, nicht mehr mitzählen. Das Paper zählt weiter für sich.
- **Berichtigt:** „Was Lean beweist“ sagte, ein Satz gelte immer für alle denkbaren Fälle. Das trifft auf rund ein Drittel zu; die übrigen
  Sätze halten bestimmte Fälle fest. Der Text sagt das jetzt.
- **Tests:** `verify/test_statistik.py`, eingetragen in `verify/check_sources.sh`.

Nicht im Browser angesehen.

## Gate

Volles Gate am 29. Dezember 2026 auf `54ec5758c` (gemeinsam mit PR #1548): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
