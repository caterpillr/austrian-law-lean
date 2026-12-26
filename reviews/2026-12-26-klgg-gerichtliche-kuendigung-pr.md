# Review: KlGG, gerichtliche Kündigung, Klauseln, Verlängerung, Dienstpacht, Jahresfrist, § 11a (Stand des Beitrags)

Inoffiziell, keine Rechtsauskunft.

Stand 26. 12. 2026. Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus
Gesetzestext, Fragen und Signaturen, dann Vergleich mit den Modulen. Die Funde aus `2026-12-25-klgg-gerichtliche-kuendigung.md`
sind behoben und werden nicht wiederholt.
Klassen: 1 falsches Ergebnis; 2 über die Quelle hinaus oder fehlende Voraussetzung; 3 Lesart nicht ausgewiesen; 4 Prosa, Pflege.

## Klasse 1
Kein Fund.

## Klasse 2
**F1. `KlGG.Aufkuendigung.generalpachtKuendigungW`: „wirksam“ ohne Hinweis auf § 7 Abs 5 und Abs 1 Satz 2.** Bei lit d gibt
die Funktion mit `grundVorliegt = .ja` `.ja`, auch wenn nach § 7 Abs 5 Satz 1 die Kündigung aufzuheben ist: „Wenn der
Generalpächter, dem nur aus dem Grunde des § 6 Abs. 2 lit. d gekündigt wurde … den geschuldeten Betrag entrichtet, ist die
Kündigung aufzuheben“. Gerechnet ist das in `Kuendigung.aufhebungNachAbs5Abs6`. Der Docstring der Unterpacht nennt die Aufhebung
als Teil von `wichtigerGrund`, der Docstring der Generalpacht schweigt. Ebenso fehlt, dass der Grund in der Kündigung angeführt
sein muss (§ 7 Abs 1 Satz 2, `beachtlicheGruende`). Kleinste Behebung: im Docstring ergänzen „`grundVorliegt` meint einen in der
Kündigung angeführten (§ 7 Abs 1 Satz 2) und nachgewiesenen Grund; die Aufhebung nach § 7 Abs 5
(`Kuendigung.aufhebungNachAbs5Abs6`) ist nicht geprüft“, und Satz 2 auch für die Unterpacht nennen.

## Klasse 3
Kein Fund.

## Klasse 4
* **F2. Befund 3 und `besuch_nur_b_und_c`:** „Besuch zählt nur bei lit b und c“ sagt mehr als das Modell: Bei lit a, d und e ist
  das Ergebnis `offen`, nicht `nein`. Behebung: „Zugerechnet wird Besuch nur bei lit b und c; sonst `offen`“.
* **F3. Tabellenzeile im Kopf:** `brief_kuendigt_nicht`, `nur_angefuehrte` und `besuch_nur_b_und_c` entfalten nur die
  Definition (ebenso `dienstpacht_nie_nein`), sind aber nicht als „ausgewiesen“ gekennzeichnet; drei davon stehen als
  Schlüsselsätze in der Zeile `-- Modultabelle:`. Behebung: in den Docstrings kennzeichnen, in der Zeile Sätze wie
  `teil_lesarten` und `zug_um_zug_lesarten` nennen.
* **F4. `verhaltenZurechenbar`:** Kein Beispiel und kein Satz erreicht die Zweige `eigenes = true` und „weder eigenes noch
  Besuchsverhalten“. Behebung: `verhaltenZurechenbar .a true false .nein = .ja` und `.b false false .ja = .nein` als Satz.
* **F5. `unterpachtKuendigungW`, `generalpachtKuendigungW`, `kuendigung_beispiele`:** `.nein` bei verspäteter und gerügter
  Zustellung heißt nur „nicht zum genannten Termin“; nach § 563 Abs 2 Satz 2 ZPO wirkt die Aufkündigung für den ersten späteren
  Termin. Behebung: ein Halbsatz im Docstring.
* **F6. `frage_besuch`:** Die Antwort „Ja, wenn …“ lässt § 12 Abs 4 weg: „wenn seither mehr als ein halbes Jahr verstrichen
  ist“, kann das Verhalten nicht herangezogen werden. Behebung: Halbsatz ergänzen.
* **F7. Kopf, „Geltungsbeginn“:** Die Liste der mit dem Stand 1975 verglichenen Stellen nennt § 12 Abs 3 nicht, obwohl
  `verhaltenZurechenbar` ohne Stichtag rechnet. Nachgelesen (Stichtag 1. 1. 1975): § 12 Abs 3 lautet gleich. Behebung:
  „§ 12 Abs 3 und 5“.

## Ohne Fund
* Fragen Brief, Klausel, Verlängerung, Jahresfrist und 1999 stimmen mit den eigenen Antworten.
* `generalpachtKlauselNichtig`, `teilweiseWirksamMoeglich`, `zugUmZugImUrteil`, `generalpachtVerlaengert` (§ 569 ZPO,
  `NOR12020715`, nachgelesen), `beiDienstpachtAngeordnet`, `bebauungInnerhalbEinesJahresW`, `abrechnungNachPar11a`.
* Die geprüften »…«-Zitate zu RS0097141, RS0063736, RS0063738, RS0063718, RS0063694 und 6 Ob 58/67 stehen in den gespeicherten
  Auszügen. `tools/zitate.py` für `KlGG/Aufkuendigung.lean`: OK.
* Prüfblatt: §§ 21, 22 und 23 im RIS nachgelesen, „no effect“ trägt. Abfrage „KlGG §17“ (Justiz) wiederholt: 0 Treffer.
* Lean-Build und Mutationstest nicht ausgeführt.

## Erledigung

| Fund | Behandlung |
|---|---|
| F1 | Docstrings beider Kündigungsfunktionen: angeführter und nachgewiesener Grund; § 7 Abs 5 als nicht geprüft genannt. |
| F2 | Befund auf »zugerechnet« geschärft. |
| F3 | Vier entfaltende Sätze als ausgewiesen markiert; Modultabelle nennt `teil_lesarten` und `zug_um_zug_lesarten`. |
| F4 | Beispiel zu den beiden fehlenden Zweigen von `verhaltenZurechenbar`. |
| F5 | Docstring: `nein` nur für den genannten Termin. |
| F6 | Halbjahresgrenze (§ 12 Abs 4) in der Antwort. |
| F7 | § 12 Abs 3 in der Liste der verglichenen Stellen. |
