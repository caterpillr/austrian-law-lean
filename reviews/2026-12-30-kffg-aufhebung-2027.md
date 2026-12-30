# Kärntner Familienzuschuss: Aufhebung mit 1. Jänner 2027

Anlass: Bei der Durchsicht von PR #1552 fiel auf, dass LGBl. Nr. 95/2026 (Kärnten, ausgegeben am 22. Dezember 2026) nicht nur die Wohnbeihilfe
ändert, sondern in Art. I auch die §§ 1 bis 12 des K-FFG aufhebt. Unsere Seiten beschrieben den Zuschuss noch als laufend.

- **Gelesen:** Art. I und Art. III Abs 1 bis 4 im Landesgesetzblatt. Kein Teil des K-FFG aus dem Gedächtnis.
- **Geändert:** `KFFG/Familienzuschuss.lean` (`zahlbarAb2027`, `kffg_auslauf_2027`, Kopf), eine neue und drei ergänzte Fragen, je eine Zeile unter
  Altersgrenzen und Meldepflichten, ein Befund.
- **Offen:** Anträge von 2026 ohne Entscheidung bis zum Jahresende (keine Übergangsregel). Als `offen` ausgewiesen.
- **Nicht geprüft:** ob es eine Nachfolgeleistung gibt; die konsolidierte Fassung im RIS zeigte am 30. Dezember 2026 noch den alten Text.
- Kein zweites unabhängiges Review.

## Gate

Volles Gate am 30. Dezember 2026 auf `dcab5bd0b` (gemeinsam mit PR #1552, ASVG Paket 19: §§ 460 bis 489): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
