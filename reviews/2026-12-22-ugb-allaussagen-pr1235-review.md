# Review PR #1235: UGB-Allaussagen (§§ 106–124, 206–264) und Korrektur § 121

Stand: `pr-1235` @ cfbb8ac5, 22. 12. 2026. Nur gelesen; im Worktree nichts geändert.

**Ergebnis:** K1: 0, K2: 5, K3: 1, K4: 8. Die Korrektur an § 121 ist richtig. Die neuen Sätze sind wahr; keine verdrehte Richtung, keine unerfüllbare Hypothese gefunden. Vor dem Merge sollten mindestens Nr. 1 (Text der Webseite) und die K4-Funde in der Prosa behoben werden. Nr. 2 bis 5 lagen schon vorher in den Ausgangsmodulen.

## 1. Korrektur `verteilung` / `abredeErfasst` (§ 121)

Richtig.
- § 121 Abs 1 Satz 1: „Sofern alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet sind, wird der Gewinn und Verlust eines Geschäftsjahres den Gesellschaftern im Verhältnis ihrer Kapitalanteile zugewiesen (§ 109 Abs. 1).“
- Satz 2: „Enthält der Gesellschaftsvertrag eine abweichende Bestimmung nur über den Anteil am Gewinn oder über den Anteil am Verlust, so gilt sie im Zweifel für Gewinn und Verlust.“
- Abs 2: „Sind die Gesellschafter nicht in gleichem Ausmaß zur Mitwirkung verpflichtet, so ist dies bei der Zuweisung des Gewinns angemessen zu berücksichtigen.“

Die Zweifelsregel wirkt weiter. `offen` entsteht nur, wenn feststeht, dass die Abrede nicht für das verteilte Ergebnis gewollt ist. Beim Gewinn legt Abs 2 nichts Berechenbares fest; zum Verlust schweigt der Text (ein Gegenschluss auf Kapitalanteile wäre eine offene Lesart). Bei Gewichtssumme null gibt es kein Verhältnis, `offen` ist vertretbar. Die Zeile in `CORRECTIONS.md` trifft zu. Der einzige rechnende Aufrufer (`Gewinnausschuettung.restNachParagraph121`, § 167) baut und enthält keine veraltete Aussage; `Fragen/OGGewinn`, `site/module.md` und `site/build.py` ebenso.

## Befunde

### K2

**1. Webseite: hundertprozentige Töchter schließen die Angabe angeblich insgesamt aus.** `site/befunde.md:533` (neu)
„hundertprozentige Töchter schließen die Angabe über nahe stehende Geschäfte bei mittelgroßen und großen Gesellschaften aus“.
§ 238 Abs 1 Z 12 Satz 3: „Geschäfte zwischen verbundenen Unternehmen sind ausgenommen, wenn die an den Geschäften beteiligten Tochterunternehmen unmittelbar oder mittelbar in hundertprozentigem Anteilsbesitz ihres Mutterunternehmens stehen“.
Ausgenommen sind nur diese Geschäfte, nicht die Angabe einer Gesellschaft, die solche Töchter hat. Modul und Docstring meinen es richtig (Eingabe je Fall der Ausnahme), der Seitentext nicht.
Vorschlag: „Geschäfte zwischen verbundenen Unternehmen, an denen nur hundertprozentige Töchter beteiligt sind, sind von der Angabe ausgenommen …“.

**2. § 112 Abs 2: „ausdrückliche“ Einwilligung.** `UGB/OGGesellschafterpflichten.lean:277`, `:305` (Bestand; der PR hat es nur in den neuen Dateien behoben). Siehe Punkt 4a.

**3. § 124: sicheres `ja` ohne Zustimmung des Beitretenden.** `UGB/OGGewinnVertretung.lean:306` (Bestand). Siehe Punkt 4b.

**4. § 240 Satz 2 als `nichtGeregelt`.** `UGB/AnhangAngaben.lean:279` (Bestand). Siehe Punkt 4c.

**5. Gewichte null: Betrag verschwindet still.** `UGB/OGGewinnVertretung.lean:219` (`arbeitsgesellschafterZuweisung`), `UGB/OGAnmeldungBeteiligung.lean:335` (`nachschussVerteilung`) (Bestand)
`arbeitsgesellschafterZuweisung 1000 (some 200) [0,0]` gibt `some (200, [0,0])`; 800 sind niemandem zugewiesen. Das ist dieselbe Fehlerart, die der PR in `verteilung` behebt.
§ 121 Abs 3 Satz 2: „Der diesen Betrag übersteigende Teil des Jahresgewinns wird sodann den Gesellschaftern im Verhältnis ihrer Beteiligung zugewiesen.“
Vorschlag: bei Summe null und Rest > 0 `none`; bei `nachschussVerteilung` analog. Kann ein eigenes Issue sein.

### K3

**6. Zwei überlebende Mutanten ohne Erklärung.** `UGB/KonzernabschlussPflichtAllaussagen.lean:234` (`schwellenLe`)
`≤` → `<` bei Bilanzsumme und bei Umsatz überlebt. AGENTS verlangt: erklären oder töten. Die Definition steht in Hypothesen; mit den konkreten Schwellen (24<30, 20<24) bleiben die Sätze wahr.
Vorschlag: `example : schwellenLe bruttoBis2023 bruttoBis2023` oder Erklärung im Kopf.

### K4

**7. Unmögliches Zahlenbeispiel.** `Fragen/Konzernabschluss.lean:23ff` (`frage_schwellen_alt_neu`), `UGB/KonzernabschlussPflichtAllaussagen.lean:316-317`
Netto 90 Mio. € Bilanzsumme und Umsatz bei 999 Arbeitnehmern, brutto 28/55 Mio. bei 100 („die Nettozahlen liegen weit darüber“). Die Konzernwerte nach Konsolidierung liegen nicht über den Summen. Außerdem spricht die Frage von „einem Mutterunternehmen mit Bilanzsumme 28 Millionen“; § 246 Abs 1 Z 1 lit a meint die Summe aus Mutter- und einzubeziehenden Tochterunternehmen.
Vorschlag: netto 27/54 Mio., 100 Arbeitnehmer (bis 2023 weiter nicht befreit, ab 2024 über brutto befreit); „Summe der Bilanzsummen …“.

**8. Webseite § 207/§ 208.** `site/befunde.md:532`
a) „ist genau einer von beiden“: `abschreibungswert_eq_kosten_oder_vergleichswert` ist ein einschließendes Oder. Vorschlag: „ist einer von beiden“.
b) „beim Geschäftswert … keine Zuschreibung“: § 208 Abs 2: „Abs. 1 gilt nicht bei Abschreibungen des Geschäfts(Firmen)werts.“ Vorschlag: „keine Zuschreibungspflicht“.

**9. Webseite §§ 114–118.** `site/befunde.md:530`
„ein ‚ja‘ gibt es dort nicht ohne weiteres“ ist unklar und für Befugnis (gewöhnlich) und Entzug falsch, dort gibt es `ja`. „auch bei Gefahr im Verzug“ sollte als Lesart bezeichnet werden (der Kopf, Zeile 24, nennt den Umkehrschluss unbelegt). Vorschlag: die Fälle einzeln nennen oder den Halbsatz streichen.

**10. `handlung_gesamt_gdw`: „genau dann zulässig“.** `UGB/OGGeschaeftsfuehrungAllaussagen.lean:156-157`
§ 115 Abs 2: „so bedarf es für jedes Geschäft der Zustimmung aller geschäftsführenden Gesellschafter, es sei denn, daß Gefahr im Verzug ist.“ Das ist eine notwendige Bedingung, und § 116 ist nicht geprüft. Vorschlag: „steht § 115 genau dann nicht entgegen“ wie bei `handlung_einzel_gdw`.

**11. Falscher Beleg in der Frage.** `Fragen/OGGesellschafterpflichtenAllaussagen.lean:37`
„die Teilnahme dagegen als eingewilligt anzusehen (`einwilligung_fiktion_nur_teilnahme`)“. Dieser Satz handelt von den Fällen ohne Fiktion. Vorschlag: `einwilligung_teilnahme`.

**12. Unbewiesene Sätze in der Prosa.**
`Fragen/AnhangAngabenAllaussagen.lean:34` „Eine Höchstgrenze der Abweichung gibt es nicht.“ (kein Satz dazu);
`UGB/AnhangAngabenAllaussagen.lean:144` „was nach dem sechsten Jahr kommt, geht in keine Lesart ein“ (der Kopf, Zeile 28, sagt selbst, das sei nicht bewiesen).

**13. Zwei zu weite Sätze in Dateiköpfen.**
`UGB/AnteilmaessigeKonsolidierungAssoziierteAllaussagen.lean:10`: Gegenlesart „dann ist der Rest der Unterschiedsbetrag abzüglich der Summe aller Mehrwerte“ gilt nur, solange die Deckelung „höchstens bis zum Mehrwert/Restbetrag“ nicht greift (etwa u = 100, Posten 200 und −50).
`UGB/OGGewinnVertretungAllaussagen.lean:29`: „nicht immer den Betrag (`anteilsbetraege_summe_le` ist eine Ungleichung)“: eine Ungleichung belegt kein „nicht immer“; das tut ein Beispiel.

**14. Bloße Entfaltungen nicht ausgewiesen, teils als Schlüsselsätze.**
- Anhang: `pflicht_klein_ag_gdw` und `nahestehende_tochter_ausgeschlossen` (beide Modultabelle), `pflicht_aktien_gdw`, `anzugebendeMitglieder_mem`
- Umlauf: `abschreibungswert_eq_kosten_oder_vergleichswert`, `vertriebskosten_ja_gdw` (Modultabelle)
- Konzern: `voraussetzungenAbs2_nein_gdw` (Modultabelle), `_ja_gdw`, `beherrschung_ja_gdw`, `_nein_gdw`
- OG Gewinn: `verteilung_offen_gdw`, `entnahme_ja_gdw` (Modultabelle), `gewichte_*`, `arbeitsgesellschafter_none_gdw`, `auszahlbar_beschluss`
- OG Pflichten: `einwilligung_geschaeftszweig`, `_teilnahme`, `_fiktion_nur_teilnahme`, `pflichten_*_gdw`, `gleichbehandlung_*_gdw`, `eintrittsfolge_injektiv`
- OG Geschäftsführung: `handlung_*_gdw`, `befugt_*_gdw`, `entzug_*_gdw` (`handlung_einzel_gdw`, `befugt_nein_gdw` in der Modultabelle); `kontrollrechte_unabhaengig` ist als ausgewiesen markiert und steht trotzdem unter Befunde (Kopf Zeile 37)

Mehrere Dateiköpfe sagen, solche Sätze seien gekennzeichnet. Vorschlag: kennzeichnen und in Modultabelle und Befunden durch inhaltliche Sätze ersetzen.

## Punkt 4: die drei offenen Fragen

**a) § 112 Abs 2, „ausdrückliche“ Einwilligung: streichen.**
Abs 2: „Ein Gesellschafter darf ohne Einwilligung der anderen Gesellschafter weder im Geschäftszweig der Gesellschaft Geschäfte machen noch an einer anderen gleichartigen Gesellschaft als unbeschränkt haftender Gesellschafter teilnehmen.“ Abs 1 erwähnt keine Einwilligung. „Ausdrücklich“ steht nur in Abs 3 („nicht ausdrücklich bedungen“), und dort ist es richtig. Eine schlüssige Einwilligung ist also nicht ausgeschlossen. Zu ändern sind Docstring (`:277`) und Kommentar (`:305`); die Rechnung (`erteiltVonAllen : Bool`) und die Aufrufer (`einwilligungErteilt`, `wettbewerbsverbot`, Allaussagen, Fragen) bleiben gleich.

**b) `verfuegungUeberAnteilZulaessig`: im Fall Vertragsklausel, Dritter, ohne dessen Zustimmung `.offen` statt `.ja`.**
§ 124 Abs 1: „Soweit im Gesellschaftsvertrag nichts anderes bestimmt ist, kann ein Gesellschafter nicht ohne Zustimmung aller Gesellschafter über seinen Gesellschaftsanteil verfügen.“ RS0061550: „… unübertragbar, wohl aber auf Grund des Gesellschaftsvertrages oder mit Zustimmung aller Gesellschafter und des Beitretenden.“
Die Klausel ersetzt die Zustimmung der Mitgesellschafter; dass sie auch die des Erwerbers ersetzt, sagt weder § 124 noch der Rechtssatz. Ob „und des Beitretenden“ auch den Vertragsweg erfasst, lässt der Satz offen, deshalb `.offen`. Der Hinweis im Docstring genügt nicht, weil das Ergebnis trotzdem feststehend `ja` ist.
Aufrufer: Beispiel `UGB/OGGewinnVertretung.lean:316`, `UGB/OGGewinnVertretungAllaussagen.lean:367` (beide behaupten `.ja`), `verfuegung_ja_nur_mit_vertrag` (bleibt wahr), `Fragen/OGGewinn`.
Nebenbei (Bestand, nicht gewertet): `some false` bei Zustimmung aller gibt `.nein`, obwohl alle zusammen den Vertrag ändern könnten.

**c) `umsatzAufgliederungErforderlich`, § 240 Satz 2: weder `nichtGeregelt` noch `Wertung.nein`, sondern `.ausgeschlossen`.**
„Die Umsatzerlöse brauchen jedoch nicht aufgegliedert zu werden, soweit die Aufgliederung … geeignet ist, dem Unternehmen einen erheblichen Nachteil zuzufügen“.
Der Text schweigt hier nicht, er befreit ausdrücklich. Der Typ sagt es selbst: `ausgeschlossen` = „Das Gesetz schließt die Pflicht ausdrücklich aus“; `nichtGeregelt` = „die Stelle sagt dazu nichts“. Dieselbe Funktionsfamilie nutzt das schon (`nahestehendeAngabe … true`).
Vorschlag: nicht groß → `nichtGeregelt`; groß und Nachteil `.ja` → `.ausgeschlossen`; sonst `wennDann (und v (nicht n))`.
Aufrufer: Beispiele `UGB/AnhangAngaben.lean:360ff` (`.gross .ja .ja`), `UGB/AnhangAngabenAllaussagen.lean` (`umsatz_nein_entscheidet` in zwei Sätze teilen, `example` mit `.gross .offen .ja`, Befund im Kopf). Kein Aufrufer rechnet mit dem Ergebnis weiter.

## Modul × Ergebnis

| Modul (samt Fragen) | Ergebnis |
|---|---|
| `OGGewinnVertretung` (Korrektur) | richtig; Nr. 3 und 5 im Bestand |
| `OGAnmeldungBeteiligungAllaussagen` | ohne Befund (Nr. 5 betrifft das Ausgangsmodul) |
| `OGGesellschafterpflichtenAllaussagen` | Nr. 2, 11, 14 |
| `OGGeschaeftsfuehrungAllaussagen` | Nr. 9, 10, 14 |
| `OGGewinnVertretungAllaussagen` | Nr. 13, 14 |
| `UmlaufvermoegenWertansaetzeAllaussagen` | Nr. 8, 14 |
| `AnhangAngabenAllaussagen` | Nr. 1, 4, 12, 14 |
| `KonzernabschlussPflichtAllaussagen` | Nr. 6, 7, 14 |
| `AnteilmaessigeKonsolidierungAssoziierteAllaussagen` | Nr. 13; Vorzeichen-Lesart jetzt benannt, Zahlen der Fragen stimmen |

Am Text geprüft: §§ 244–246 (90 %, 10 %/1 400 000, 5 %/700 000, „oder“ als benannte Lesart, zwei Stichtage, Schwellen samt Anm. 1–4), §§ 262–264, §§ 206–209, §§ 238–242. Die Lesart „oder“ (jede Größe genügt) und das Vorzeichen in § 264 Abs 2 sind benannt.

## Prüfläufe

- `lake build --wfail` der geänderten Module und Fragen: erfolgreich (94 Jobs).
- Mutation `verteilung`, `abredeErfasst`: 21 Mutanten, 20 gültig, 20 getötet. `gesamtWert`/`gesamtMenge`: 1 getötet (`gesamtMenge` ohne gültigen Mutanten). `summePositive`/`summeNegative`: 4 getötet. `schwellenLe`: 1 getötet, 2 überlebt (Nr. 6). Die übrigen neuen Module haben keine eigenen Definitionen. Mutationsverzeichnis gelöscht.
- `stellen.py` (geänderte Dateien): 27/27 Absätze, 32/32 Sätze, 0 Fehler.
- `zitate.py --offline`: kein Treffer in den geänderten Dateien (die Meldungen im Gesamtbestand betreffen andere; viele Dokumente ohne Cache, dort ist nichts geprüft).
- `hinweise.py`: zwei Umkehrschluss-Hinweise (`Fragen/OGGewinn.lean:36`, als Lesart benannt; `pflichten_nein_gdw`, Fehlalarm).
- `verify/kernlogik.py`: Exit 0, Bestände unverändert.
- `stand/UGB-10001702.json`: keine Einträge entfernt; die „gelöschten“ Zeilen sind nur das neue Komma vor der zusätzlichen Datei.

## Nicht geprüft

- Gate, Vollbau, Negativkontrollen, Webseitenbau.
- Keine RIS-Abrufe; Rechtsprechung nur, soweit in den Modulköpfen zitiert.- Die mitgelieferten Reviews und ihre Erledigungstabellen nur stichprobenweise.
- Doppelungen mit bestehenden Sätzen nur stichprobenweise (Namen und Monotoniesätze; keine gefunden).

## Behebung

Alle Befunde am Normtext geprüft (`tools/saetze.py UGB …`, offline) und behoben.

1. Seitentext: ausgenommen sind nur die Geschäfte, an denen nur hundertprozentige Töchter beteiligt sind.
2. § 112 Abs 2: „ausdrücklich“ in Docstring und Kommentar gestrichen; Rechnung unverändert.
3. § 124: Vertragsklausel, Dritter ohne dessen Zustimmung ergibt `offen` (neu `verfuegung_dritter_ohne_zustimmung_nie_ja`); `CORRECTIONS.md`. `some false` bei Zustimmung aller bleibt `nein`: eine Vertragsänderung durch alle ist nicht eindeutig aus § 124 ablesbar, im Modulkopf als Annahme benannt.
4. § 240 Satz 2: feststehender Nachteil bei großen Gesellschaften ergibt `ausgeschlossen`; Satz in `umsatz_unterschied_nein_entscheidet` und `umsatz_nachteil_ausgeschlossen` geteilt; `CORRECTIONS.md`.
5. Gewichtssumme null mit Betrag: `arbeitsgesellschafterZuweisung` gibt für den Rest, `nachschussVerteilung` insgesamt `offen`; `CORRECTIONS.md`.
6. `example : schwellenLe bruttoBis2023 bruttoBis2023`; beide Mutanten getötet.
7. Zahlen: Summen 28/55, konsolidiert 27/54 Millionen Euro, 100 Arbeitnehmer; „Summen“ statt Mutterunternehmen allein.
8. „ist einer von beiden“, „keine Zuschreibungspflicht“.
9. Halbsatz zu §§ 114–118 durch die einzelnen Fälle ersetzt, Umkehrschluss als Lesart bezeichnet.
10. „steht § 115 genau dann nicht entgegen“; § 116 nicht geprüft.
11. Beleg `einwilligung_teilnahme`.
12. Beide unbewiesenen Sätze gestrichen.
13. Gegenlesart zum Vorzeichen auf den Fall ohne Deckelung eingeschränkt; „nicht immer den Betrag“ mit dem Beispiel 99 von 100 belegt.
14. Entfaltungen als ausgewiesen gekennzeichnet; Modultabellen und Befunde nennen inhaltliche Sätze, `site/module.md` neu erzeugt.

Prüfläufe: `lake build --wfail` der geänderten Module und ihrer Aufrufer, `zitate --offline`, `hinweise` (ein Hinweis, der bekannte Fehlalarm `pflichten_nein_gdw`), `verify/kernlogik.py`, `stellen --streng`, `module_erzeugen --pruefen`. Kein Gate, kein Vollbau.

## Gate

22. 12. 2026, Stand 9266c9bd: alle 18 Prüfungen grün, Negativkontrollen 31 von 31 abgelehnt.
