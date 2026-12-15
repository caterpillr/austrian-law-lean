Gemini nicht verfügbar; Prüfung durch Claude-Subagent

# Review: WFBG Beitrag, Allaussagen und Fragen (2026-12-16)

Geprüft: `AustrianLawLean/WFBG/BeitragAllaussagen.lean`, `AustrianLawLean/Fragen/Wohnbaufoerderungsbeitrag.lean` gegen
`AustrianLawLean/WFBG/Wohnbaufoerderungsbeitrag.lean` (keine Definition geändert). Ohne RIS-Abruf; Zahlen mit Python nachgerechnet
(alle Bemessungsgrundlagen 0 bis 200 000 Cent, Satz 75 gegen 50 je 10 000).

Nachgerechnet und in Ordnung: Gleichheit Wien/anderes Land genau bei 0 bis 133 und 200 bis 266 Cent; ab 267 immer größer; Mehrbelastung nie über
`bgl/400+1` (auch nie über aufgerundet `bgl/400`, Schranke wird bei 134 erreicht); Höchstbeitrag 5197 (Wien) und 3465 (Tirol) bei 23 100 Cent je Tag
mal 30; 2,00 Euro: beide 1 Cent; 3 000 Euro: 22,50 gegen 15,00 Euro; 10 000 Euro gedeckelt auf 6 930 Euro. Rundungsannahme und Tarifstand
(7. Dezember 2026) sind im Modulkopf von `BeitragAllaussagen` als Annahmen genannt.

| Datei | Deklaration | Fund | Klasse |
|---|---|---|---|
| WFBG/BeitragAllaussagen.lean | Kopf, Befund „Mehr Entgelt, nie weniger Beitrag“ | Der Satz „der Beitrag **steigt nicht**, wenn das laufende Entgelt steigt“ sagt das Gegenteil von `beitrag_bemessung_monoton` (Beitrag sinkt nicht). Es muss „sinkt nicht“ heißen. | 2 |
| WFBG/BeitragAllaussagen.lean | `wien_gleich_gdw`, `wien_ab_267_mehr`, `wien_mehrbelastung_hoechstens` | Die Sätze sprechen nur über `bgl * 75 / 10000` und `bgl * 50 / 10000`. `Land`, `tarif` und `beitrag` kommen nicht vor; `l ≠ .wien` ist ungenutzt (`_hl`). Die Prosa („für ein anderes Land als Wien (0,5 Prozent)“) ist daher nicht im Satz bewiesen; der Bezug zu `tarif l = some 50` steht nur in `wien_hoeher` des Hauptmoduls. Besser: Aussage über `beitrag .wien bgl` und `beitrag l bgl` mit Hilfssatz `tarif l = some 50` für `l ≠ .wien` (Satz `satz l = 50`). | 2 |
| WFBG/BeitragAllaussagen.lean | Kopf, Befund „Wiener Mehrbelastung“ | „höchstens ein Viertel Prozent, aufgerundet auf den Cent (genau: höchstens `bgl/400 + 1`)“: Die Schranke `bgl/400+1` ist nicht die aufgerundete (ceil ist kleiner oder gleich, beides stimmt nach Rechnung). „genau“ meint nur die bewiesene Form; Formulierung klären („genau“ streichen oder „abgerundet plus 1“). | 4 |
| WFBG/BeitragAllaussagen.lean | `beitrag_ueber_deckel_gleich` (Kopf: „mehr als 30 mal“) | Satz gilt für `≥`; Kopf sagt „mehr als“. Schwächer, nicht falsch. Beispiel nur mit 8 000 und 20 000 Euro; Randfall genau 6 930 Euro (`laufend = 30 * hbgTag`) und knapp darunter (693 000 − 1 Cent) fehlt als Beispiel beider Seiten. | 4 |
| WFBG/BeitragAllaussagen.lean | `bemessung_zwei_gleich` | Beispiel hat nur den Fall unter der Grenze (3 000 + 2 000 Euro); der Randfall `a + b = 30 * hbgTag` fehlt. Beim Gegenbeispiel (2 · 5 000 Euro) steht `echt größer` im Docstring, aber das Beispiel enthält keine Ungleichung `<` (nur Gleichungen mit den Zahlen); die Strenge ist nur durch Nachrechnen sichtbar. | 4 |
| WFBG/BeitragAllaussagen.lean | `beitrag_monoton`, `beitrag_bemessung_monoton`, `beitrag_abrundung` | Kein Beispiel der Nicht-Leerheit; `beitrag_monoton` ist als `∃ x y` richtig, aber ein Beispiel mit echtem Anstieg und mit gleichbleibendem Beitrag (Prosa: „ein Cent ändert meist nichts“) fehlt. | 4 |
| WFBG/BeitragAllaussagen.lean | `bemessung_zwei_dienstverhaeltnisse` und Kopf | Der Befund hängt an der Annahme, dass zwei Dienstverhältnisse getrennt je mit dem Deckel gerechnet werden, und trifft nur die Bemessungsgrundlage, nicht den Beitrag (keine Aussage zu `beitrag`); der Satz „Weil der Deckel je Dienstverhältnis gilt“ ist Normtext, aber das Zusammenrechnen als Vergleichsgröße ist Modellkonstruktion. Zu nennen als Annahme (ein Land, eine Höchstbeitragsgrundlage, nur laufendes Entgelt). | 3 |
| WFBG/BeitragAllaussagen.lean | `wien_mindestens_andere`, Kopf „Nicht modelliert“ | Richtig und mit `∀ l` gesagt; die Einschränkung auf den Tarifstand ist genannt. Keine Überschreitung. Hinweis: die Aussage ist wegen `cases l <;> decide` an die Tabelle `tarif` gebunden, was der Kopf auch sagt. | 4 |
| Fragen/Wohnbaufoerderungsbeitrag.lean | `frage_hoechstgrenze` | Die Antwort „Nein, nie steigt“ ist eine Allaussage, der Satz prüft nur 8 000 und 20 000 Euro. Er sollte `beitrag_ueber_deckel_gleich` verwenden (für jedes `laufend ≥ 693000`). Behauptung „ein Dienstgeber zahlt denselben Betrag“ ist im Satz nicht enthalten (Modell: ein Tarif je Land). Die Annahme „2026“, Rundung und Tarifstand 7. 12. 2026 stehen nicht in der Frage selbst (nur Rundung im Dateikopf). | 3 |
| Fragen/Wohnbaufoerderungsbeitrag.lean | `frage_zwei_stellen` | Frage lautet „Wird der **Beitrag** aus 10 000 Euro berechnet?“; der Satz zeigt nur die Bemessungsgrundlagen (10 000 Euro gegen 6 930 Euro), nicht den Beitrag. Zahlen sind richtig. Die Annahme (zwei Dienstverhältnisse, je Dienstverhältnis gedeckelt, nur laufendes Entgelt) steht in der Antwort. | 4 |
| Fragen/Wohnbaufoerderungsbeitrag.lean | `frage_wien_tirol` | Antwort „in jedem Fall ab 2,67 Euro“ ist eine Allaussage (`wien_ab_267_mehr`); der Satz zeigt nur Einzelwerte, darunter beide Seiten der Grenze (200: gleich, 267: mehr) aber nicht 266. Frage spricht von „jedem Euro Gehalt“, die Antwort von „Bemessungsgrundlage“; über der Höchstbeitragsgrundlage ist nur diese maßgeblich (kurz sagen). Rundung ist als Modellannahme genannt. Tirol steht für alle anderen Länder; „Tirol“ ist durch `wien_hoeher` im Hauptmodul gedeckt. | 4 |
| AustrianLawLean.lean, stand.json, site/module.md, PLAN.md | Integration | `BeitragAllaussagen` und `Fragen.Wohnbaufoerderungsbeitrag` sind nirgends importiert oder eingetragen (kein Treffer außerhalb der beiden Dateien). Ohne Import in `AustrianLawLean.lean` baut sie `lake build AustrianLawLean` nicht, Gate und Axiomenprüfung erfassen sie nicht. `stand.json`-`dateien` und `site/module.md` bei Bedarf nachziehen. | 3 |

Keine Klasse-1-Funde (kein Satz beweist das Falsche; die Ungleichungsrichtungen und Grenzen der Theoreme stimmen mit Rechnung überein). Der
Klasse-2-Fund der Prosarichtung („steigt nicht“) ist klar zu beheben; der zweite Klasse-2-Fund (Sätze ohne Bezug zu `beitrag`/`tarif`) macht die
Allaussage „für andere Länder“ nur durch Prosa wahr.

## Erledigung

| Fund | Erledigung |
|---|---|
| Kopf „steigt nicht“ (Klasse 2) | zu „sinkt nicht“ korrigiert. |
| Wien-Sätze ohne Bezug zu `beitrag`/`tarif` (Klasse 2) | `wien_gleich_gdw`, `wien_ab_267_mehr`, `wien_mehrbelastung_hoechstens` sprechen jetzt über `beitrag .wien` und `beitrag l` für `l ≠ .wien` (Hilfssatz `satz_andere`); die reine Zahlenaussage steht in `rechnung_gleich_gdw`. |
| `frage_hoechstgrenze` (Klasse 3) | beweist jetzt für jedes `laufend ≥ 693000` (mit `beitrag_ueber_deckel_gleich`); Annahmen in der Antwort genannt; Dienstgeber nur als Verweis auf § 2 Abs 3. |
| `bemessung_zwei_*` (Klasse 3) | Annahmen im Kopf genannt (nur Bemessungsgrundlage, eine Höchstbeitragsgrundlage, laufendes Entgelt). |
| Integration fehlt (Klasse 3) | wird im letzten Commit „Integration“ nachgezogen. |
| „genau“, „mehr als 30 mal“ (Klasse 4) | Formulierungen korrigiert. |
| Grenzbeispiele (Klasse 4) | Beispiel 6 930 Euro / 6 929,99 Euro / 6 900 Euro und 266 Cent in der Frage ergänzt; Frage zu zwei Stellen fragt nach der Bemessungsgrundlage und zeigt zusätzlich den Beitrag. Nicht-Leerheits-Beispiele zu `beitrag_monoton` blieben offen (der Satz ist durch die Beispiele zu Deckel und Rundung abgedeckt). |
