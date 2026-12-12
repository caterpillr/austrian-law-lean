# Semantisches Review vom 12. Dezember 2026: PartG, Nachfrist des Rechenschaftsberichts für jedes Berichtsjahr

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

* `AustrianLawLean/PartG/Meldung.lean`, nicht committete Änderungen: neue Sätze `nachfrist_geschlossen`, `nachfrist_vor_veroeffentlichung_allgemein`,
  `le_nachfrist_mono`, `nicht_verspaetet_mono`, `verspaetet_gdw`, `nachfrist_allgemein_beispiele`, `nachfrist_monoton_beispiel`; geänderter Docstring von
  `nachfrist_vor_veroeffentlichung`; neuer Text im zweiten Punkt von `## Befunde`.

## Prüfumfang

* Kein RIS-Abruf (Auftrag). Abgleich nur gegen die im Dateikopf zitierten Wortlaute: § 5 Abs 7 Satz 3 PartG („bis zum 30. September des folgenden Jahres …
  um eine Nachfrist von bis zu drei Monaten verlängert“) und § 10 Abs 3 Satz 1 PartG („am 1. Jänner des auf das Berichtsjahr zweitfolgenden Jahres“).
* Lean: `lake build AustrianLawLean.PartG.Meldung --wfail` grün. `Classical.not_not` in `verspaetet_gdw` bringt nur `Classical.choice`/`propext`, die
  `verify/Axioms.lean` erlaubt. Keine neuen `structure`-Felder, also kein Bezug zum Kernlogik-Gate.
* Gelesen: `Datum.le`, `Datum.lt`, `Datum.plusMonate`, `Datum.tageImMonat` in `AustrianLawLean/Grundlagen/Datum.lean`.
* Handrechnung: `plusMonate ⟨j+1, 9, 30⟩ k` für k = 0 bis 3 gibt Monat `(8 + k) % 12 + 1 = 9 + k`, Jahr `j + 1 + (8 + k) / 12 = j + 1`, Tag
  `min 30 (tageImMonat …)` = 30 (September und November 30, Oktober und Dezember 31 Tage). Das ist genau `nachfrist_geschlossen`.

## Gesamturteil

Die Sätze beweisen, was ihre Docstrings sagen. Die Quantoren stimmen: `nachfrist_geschlossen`, `nachfrist_vor_veroeffentlichung_allgemein`, `nicht_verspaetet_mono`
und `verspaetet_gdw` gelten für beliebige `j m : Nat` bzw. für einen beliebigen Eingang `e : Datum`, auch ungültige Daten. Keine Ungleichung ist verdreht.
`nachfrist_vor_veroeffentlichung_allgemein` ist streng (`lt`: 30. Dezember vor dem 1. Jänner), `nicht_verspaetet_mono` hat die richtige Richtung
(`m ≤ m'`, „nicht verspätet“ bleibt erhalten), und `verspaetet_gdw` ist eine echte Äquivalenz mit `Ende.lt e` („Ende liegt vor dem Eingang“, gleichbedeutend mit
„Eingang nach dem Ende“, weil `Datum.le`/`Datum.lt` lexikographisch total sind). Der Satz `nachfrist_monoton_beispiel` zeigt, dass die Annahmen von
`nicht_verspaetet_mono` (mit `m < m'`) und beide Richtungen von `verspaetet_gdw` erfüllbar sind. Der Deckel bei drei Monaten ist an der Definition
(`rechenschaftsberichtFristMitNachfrist`), im Satz (`nachfrist_vor_veroeffentlichung_allgemein`: „Folge des Modells, das die Nachfrist bei drei Monaten deckelt“) und im
Befund („Nach dem Modell (Deckel bei drei Monaten …)“) als Modell gekennzeichnet. Das stimmt mit „bis zu drei Monaten“ überein, denn eine längere Verlängerung sieht der
Wortlaut nicht vor. Die Funde betreffen eine im Befund nicht genannte Annahme und Prosa.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 4.**

## Klasse 3: Überzogene Behauptungen

**1. „Das Ende der Nachfrist ist für jedes Jahr der 30. Tag des Monats 9 bis 12“ gilt nur für Nachfristen in ganzen Monaten. Der Befund nennt diese Annahme nicht.**
(`AustrianLawLean/PartG/Meldung.lean`, `## Befunde`, zweiter Punkt; `nachfrist_geschlossen`, `nachfrist_vor_veroeffentlichung_allgemein`; Eingabe `gewaehrteMonate : Nat`)

§ 5 Abs 7 Satz 3 erlaubt eine Nachfrist „von bis zu drei Monaten“. Der Rechnungshof kann also zum Beispiel sechs Wochen gewähren (Ende 11. November) oder bis
15. November verlängern. Das Modell kennt nur ganze Monate (`gewaehrteMonate : Nat`). Deshalb ist „der 30. Tag des Monats 9 bis 12“ eine Aussage über das Modell und nicht über das
Gesetz. Der Befund sagt „Nach dem Modell“ und nennt nur den Deckel, nicht die Einschränkung auf ganze Monate. Auch der Docstring von
`nachfrist_vor_veroeffentlichung_allgemein` sagt „für … jede gewährte Nachfrist“. Das Ergebnis „vor der Veröffentlichung“ trägt auch für jede kürzere Nachfrist, die nicht
in ganzen Monaten bemessen ist, weil jede solche Nachfrist spätestens am Ende der dreimonatigen endet. Bewiesen ist aber nur der Fall ganzer Monate.
Unter `## Nicht modelliert` steht nur „die Verlängerung … kommt als Eingabe (`gewaehrteMonate`, `gewaehrteTage`)“.
Vorschlag: Im Befund „Nach dem Modell (Nachfrist in ganzen Monaten, Deckel bei drei Monaten …)“ schreiben. Im Docstring „jede gewährte Zahl von Monaten“ statt
„jede gewährte Nachfrist“ schreiben. Unter `## Nicht modelliert` einen Halbsatz ergänzen: Nachfristen, die nicht in ganzen Monaten bemessen sind (Wochen, festes Datum), werden nicht abgebildet.

## Klasse 4: Kleinere Unschärfen

**2. Der Docstring von `nachfrist_allgemein_beispiele` nennt andere Monatszahlen als der Satz.**
(`AustrianLawLean/PartG/Meldung.lean`, `nachfrist_allgemein_beispiele`)

Der Docstring sagt „jeweils mit drei und mit sieben gewährten Monaten (gedeckelt auf drei)“. Der Satz verwendet für 2026 die Werte 0 und 7 und für 2100 die Werte 2 und 3.
Vorschlag: „2026 ohne Nachfrist und mit sieben gewährten Monaten (gedeckelt auf drei), 2100 mit zwei und mit drei Monaten“, oder die Werte im Satz an den Text anpassen.

**3. Der Satz in `nachfrist_vor_veroeffentlichung_allgemein` ist missverständlich.**
(`AustrianLawLean/PartG/Meldung.lean`, `nachfrist_vor_veroeffentlichung_allgemein`)

„Der Rechnungshof kann den Bericht also nie so lange nachsehen, dass er erst nach der Veröffentlichung … eintrifft“: „Nachsehen“ erinnert an Nachsicht, also
an den Verzicht auf eine Rechtsfolge. Die Formulierung „dass er erst nach der Veröffentlichung eintrifft“ kann man so lesen, als könne der Bericht gar nicht nach der
Veröffentlichung eintreffen. Ein verspäteter Bericht kann das aber (`termin_beispiele`: Eingang am 15. Jänner 2028). Bewiesen ist nur, dass das Ende der Frist vor der Veröffentlichung liegt.
Vorschlag: „Der Rechnungshof kann die Frist also nie so weit verlängern, dass sie erst nach der Veröffentlichung … endet.“

**4. Der Befund zu `nicht_verspaetet_mono` lässt sich als stärkere Aussage lesen.**
(`AustrianLawLean/PartG/Meldung.lean`, `## Befunde`, zweiter Punkt)

„Mehr gewährte Monate machen eine Übermittlung nie verspätet“ kann man als „mit mehr Monaten ist keine Übermittlung verspätet“ lesen. Der Satz sagt nur, dass eine
Übermittlung, die mit `m` Monaten nicht verspätet ist, auch mit `m' ≥ m` Monaten nicht verspätet ist. Ab drei Monaten wirkt eine Erhöhung wegen des Deckels gar nicht mehr.
Vorschlag: „Mehr gewährte Monate machen aus einer nicht verspäteten Übermittlung nie eine verspätete (`nicht_verspaetet_mono`)“.
Am Rand: `nachfrist_hilft_beispiel` (unverändert) ist jetzt ein Sonderfall von `nicht_verspaetet_mono`, einmal direkt und einmal in der Kontraposition. Ein Hinweis im Docstring wäre möglich, ist aber kein Fehler.

**5. Der Hilfssatz `le_nachfrist_mono` nennt `⟨j + 1, 9 + k, 30⟩` „Ende einer Nachfrist von `k` Monaten“.**
(`AustrianLawLean/PartG/Meldung.lean`, `le_nachfrist_mono`)

Das Ende einer Nachfrist ist dieses Datum nur für `k ≤ 3`. Für `k > 3` ist es kein gültiges Datum (Monat 13 oder größer), und `rechenschaftsberichtFristMitNachfrist` deckelt vorher.
`nicht_verspaetet_mono` verwendet den Hilfssatz richtig mit `min 3 m` und `min 3 m'`. Nur der Docstring identifiziert zu weit.
Vorschlag: „… einer Nachfrist von `k` Monaten (`k ≤ 3`; der Satz gilt allgemein für das Datum `⟨j + 1, 9 + k, 30⟩`)“.

## Ohne Fund geprüft

* `nachfrist_geschlossen`: Die Begründung „Oktober und Dezember 31 Tage, September und November 30“ trifft zu. `min 30 (tageImMonat (j+1) (9+k))` ist für k = 0 bis 3 immer 30,
  die Klemmregel ändert also nichts. Das Jahr bleibt `j + 1`, weil `(8 + k) / 12 = 0`.
* Grenzen: Der letzte Tag in der Nachfrist (30. Dezember bei drei Monaten) und der erste verspätete Tag (31. Dezember) folgen allgemein aus `verspaetet_gdw` mit
  `nachfrist_geschlossen`. Ein konkretes Grenzpaar als `decide`-Beispiel (`rechenschaftsberichtTermin 2026 3 ⟨2027, 12, 30⟩ = .inNachfrist` und
  `… ⟨2027, 12, 31⟩ = .verspaetet`) fehlt noch. Es wäre eine billige Ergänzung im Sinne von PAKET.md Punkt 3, ist aber durch den allgemeinen Satz gedeckt.
* Fristberechnung (30. September plus drei Monate gleich 30. Dezember, ohne Verschiebung auf Werktage): Das ist unter `## Nicht modelliert` offen ausgewiesen.
* Die Bezeichner im Befund (`nachfrist_vor_veroeffentlichung_allgemein`, `nachfrist_geschlossen`, `nicht_verspaetet_mono`, `verspaetet_gdw`) existieren und
  tragen jeweils die Aussage, neben der sie stehen.
* `site/module.md` nennt weiter nur `nachfrist_vor_veroeffentlichung`. Das ist kein Fehler; die allgemeine Fassung könnte man dort ergänzen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3) | Befund nennt „Nachfrist in ganzen Monaten“; Docstring „jede gewährte Zahl von Monaten“; `## Nicht modelliert` ergänzt um Nachfristen, die nicht in ganzen Monaten bemessen sind. |
| 2 | Docstring von `nachfrist_allgemein_beispiele` an die Werte im Satz angepasst. |
| 3 | `nachfrist_vor_veroeffentlichung_allgemein`: „die Frist nie so weit verlängern, dass sie erst nach der Veröffentlichung endet“. |
| 4 | Befund: „machen aus einer nicht verspäteten Übermittlung nie eine verspätete“. |
| 5 | Docstring von `le_nachfrist_mono` auf `k ≤ 3` eingeschränkt. |
| Anregung | Grenzpaar 30./31. Dezember 2027 als `decide`-Beispiel in `nachfrist_monoton_beispiel` ergänzt. |
