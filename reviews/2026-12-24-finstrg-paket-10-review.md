# Review PR #1322: FinStrG Paket 10 (§§ 171 bis 194e)

Zweiter Leser, Stand 24. Dezember 2026, Kopf `baeb2ff9f`. Nur gelesen; nichts gebaut, keine Mutation, kein Gate (die Beispiele und Theoreme wurden also nicht neu geprüft). Pfade relativ zu `AustrianLawLean/`.

## Ergebnis

K1: 2, K2: 5, K3: 3, K4: 10. Die zwei K1 liegen in `FinStrG/Jugendverfahren.lean` (alte Fassungen des § 182 fehlen). Vor dem Merge sollten K1 und K2 behoben sein.

## K1: falsches Rechtsergebnis

**K1-1. `beistand` gibt für 23.7.2019 bis 19.7.2022 die heutige Antwort** (`FinStrG/Jugendverfahren.lean:118`, Zeitlicher Bereich Z. 41–45)
§ 182 Abs 1 damals (`NOR40216024`): „Wird keine andere geeignete Person benannt, hat die Finanzstrafbehörde … eine solche zu bestellen, **es sei denn, es ist von Amts wegen ein Verteidiger beizugeben (§ 180 Abs. 2)**.“ Die Funktion liefert „bestellte Vertrauensperson“ auch bei beigegebenem Verteidiger; das Modul sagt, sie gelte seit 23. Juli 2019. ErläutRV 1534 XXVII. GP (zu Z 21) bestätigen die Änderung.
Vorschlag: Tag als Eingabe (vor 20.7.2022 mit der Ausnahme) oder den Bereich auf „seit 20. Juli 2022“ einschränken und für die Zeit davor `none`.

**K1-2. Pflegeperson: Die Fassung bis 2024 verlangte eine Übertragung durch das Pflegschaftsgericht** (`FinStrG/Jugendverfahren.lean:189`, Z. 206)
§ 182 Abs 5 heute: „Ist der Finanzstrafbehörde bekannt, dass die Pflege und Erziehung des jugendlichen Beschuldigten einer anderen Person als dem gesetzlichen Vertreter zukommen, …“. Bis zur Novelle BGBl I 34/2024 (§ 265 Abs 5) verlangte er, dass sie „vom Pflegschaftsgericht einer anderen Person … übertragen ist“. `darfFuerJugendlichenHandeln (.pflegeperson true) = .ja` hat keinen Tag und soll laut Modul seit 2019 gelten. Dasselbe gilt für `darfBeiwohnen`, soweit es auf Abs 5 beruht.
Vorschlag: Tag als Eingabe oder den Bereich nennen; Negativbeispiel für den Tag davor. Zu Abs 4 von 2019 bis 2022 (nennt nur „gesetzlichen Vertreters oder … Verteidigers“) einen Satz ergänzen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1. Falscher Befund zur Tilgung** (`FinStrG/Tilgung.lean:36`)
„im gerichtlichen Bereich dauert es nach § 3 TilgG mindestens fünf“. § 3 Abs 1 TilgG (`NOR40270720`): „die Tilgungsfrist 1. **drei Jahre**, wenn er wegen Jugendstraftaten nach den §§ 12 oder 13 des Jugendgerichtsgesetzes 1988 verurteilt worden ist“.
Vorschlag: „außer nach §§ 12, 13 JGG (drei Jahre) mindestens fünf“ oder den Vergleich streichen.

**K2-2. `schritt` kann die offene Einigungsfrist nicht darstellen** (`FinStrG/Strafvollzug.lean:104`, `:129`)
§ 3a Abs 2 StVG: „… so wird diese Frist gehemmt. Danach muss der Verurteilte innerhalb eines Monats ein Einvernehmen mit einer geeigneten Einrichtung erreichen und dies dem Gericht mitteilen. Wird innerhalb dieser Frist kein Einvernehmen erzielt, so läuft die Frist des § 3 Abs. 2 fort.“
`gehemmtBis` ist als „der Tag aus `leistungsstand`, bis zu dem die Frist zum Antritt dadurch hinausgeschoben ist“ beschrieben. Mit `none` wird während der Hemmung ab `antrittBis` vorgeführt. Übergibt man den Tag aus `.einvernehmenBis`, wird zu früh vorgeführt: Nach dessen Ablauf läuft erst der Rest der Antrittsfrist. Bei `.offen` aus `leistungsstand` gibt es keine passende Eingabe.
Vorschlag: `schritt` den `Leistungsstand` selbst übergeben (`einvernehmenBis` hemmt ohne Vorführung, `offen` ergibt `offen`), oder die Eingabe als „Ende der fortgesetzten Antrittsfrist“ beschreiben und den Zwischenzustand eigens führen. Grenztest ergänzen.

**K2-3. Einzelner Bestrafter ohne Geldstrafe: Barauslagen fallen weg** (`FinStrG/Kosten.lean:115–119`)
§ 185 Abs 1 lit b: „bei einer **Mehrheit von Bestraften** sind diese Barauslagen nach dem Verhältnis der verhängten Geldstrafen aufzuteilen“. Bei einem einzigen Bestraften wird nichts aufgeteilt. `anteil` liefert aber `none`, sobald `summeGeldstrafen = 0`, also auch bei nur einer Person mit reiner Freiheitsstrafe; das Beispiel `eigeneAuslagen a 0 0 = none` hält das fest.
Vorschlag: Die Zahl der Bestraften als Eingabe; bei einer Person die vollen Auslagen, `none` nur bei mehreren ohne jede Geldstrafe.

**K2-4. Abs 6 wird auf Abs 3 angewendet, die Gegenlesart fehlt bei lit a** (`FinStrG/Entschaedigung.lean:98–109`, Befund Z. 31)
§ 188 Abs 6: „Die Haftung des Bundes **kann** jedoch im Fall des Abs. 2 lit. a weder ausgeschlossen noch gemindert werden, …“. Abs 3: „Der Entschädigungsanspruch **ist ausgeschlossen**, a) wenn der Geschädigte den Verdacht … vorsätzlich herbeigeführt hat“. Nach dem Wortlaut kann Abs 6 auch nur das Ermessen nach Abs 4 und 5 („kann … ausgeschlossen werden“) sperren. Die ErläutRV 874 sind geteilt: „Die bisher bereits bestehende Möglichkeit des Haftungsausschlusses gemäß § 188 Abs. 3 lit. a bleibt unverändert bestehen“ gegenüber „In § 188 Abs. 6 soll die Nichtanwendung der Ausschluss- und Minderungsgründe der Abs. 3, 4 und 5 … geregelt werden“. Das Modul zitiert nur den zweiten Satz und kennt den Lesartenstreit nur für die Anrechnung (lit b).
Vorschlag: Bei Grundrechtsverletzung und vorsätzlich herbeigeführtem Verdacht `offen`, mit beiden Lesarten; Befund „immer ungekürzt“ und `grundrechtsverletzung_ungekuerzt` entsprechend einschränken.

**K2-5. „Nicht mehr rechtzeitig klagen“ widerspricht `verjaehrt = offen`** (`FinStrG/Entschaedigung.lean:29`; ebenso PR-Text und Bericht unter `reviews/`)
Das Modul gibt für denselben Fall `offen` (Hemmung, Lesart 2). § 190 Abs 2 erlaubt die Klage außerdem früher, wenn „innerhalb dieser Frist die Entschädigung zur Gänze oder zum Teil verweigert“ wird.
Vorschlag: „Wer erst im letzten halben Jahr auffordert und bis Jahresende keine Antwort hat, kann nach dem Wortlaut erst nach dem Ende der Verjährungsfrist klagen; ob der Anspruch dann verjährt ist, ist offen.“

## K3: fehlende Prüfung

**K3-1. Unmögliche Eingaben ohne Ablehnung** (`FinStrG/Strafvollzug.lean:195`, `:254`)
`leistungsstand` nimmt eine Erklärung vor der Aufforderung an (der Rest der Antrittsfrist ist dann länger als ein Monat). `stundenFuerOffenenTeil` liefert bei `strafeCent = 0` still 0 Stunden (Division durch 0).
Vorschlag: `none`/`offen` und je ein Beispiel.

**K3-2. Reihenfolge und Daten der Bestrafungen ungeprüft** (`FinStrG/Tilgung.lean:105–115`)
`gruppen` setzt die Ordnung nach Rechtskraft voraus; eine ungeordnete Liste verbindet falsch, ohne Meldung. Auch `erledigt` vor `rechtskraft` wird angenommen.
Vorschlag: Ordnung prüfen (`none`) oder selbst sortieren.

**K3-3. Zwei Annahmen bei der Entschädigung stehen nicht da** (`FinStrG/Entschaedigung.lean:130`, `:163`)
Bei lit c wird die Dauer der neuen Strafe abgezogen; das folgt aus „kürzere Freiheitsstrafe“, ist aber eine Lesart. Bei `pruefe` ist nicht gesagt, ob `tag` der Tag der Haft, der Einstellung oder der Entscheidung ist; das entscheidet bei Fällen um den 1. Jänner 2011 zwischen `none` und Ergebnis, eine Übergangsregel für § 188 fehlt.
Vorschlag: beides unter „Auslegung“ bzw. „Zeitlicher Bereich“ nennen.

## K4: Text

- **K4-1** `FinStrG/Strafvollzug.lean:40`: „Wer … nicht flüchten will, muss die Haft nicht antreten“. § 86 Abs 2 stellt auf objektive Gründe ab, nicht auf den Willen. Vorschlag: „Wer … nicht fluchtgefährdet ist“.
- **K4-2** `FinStrG/Strafvollzug.lean:27–29`: VwGH 2012/16/0236 (X01) gibt eine Bemerkung aus 2010/16/0279 wieder, die dort nicht tragend war; so kennzeichnen. Bei VfGH B 275/87 ergänzen, dass es ein Fall ohne Fluchtgefahr war.
- **K4-3** `FinStrG/Geldstrafenvollzug.lean:28`: Die Bedingung „solange die Geldstrafe noch nicht bezahlt ist“ steht nur in VwGH 2002/13/0044, nicht in VfGH B 714/97. Z. 29 bzw. `Strafvollzug.lean:35`: VwGH 2002/15/0014 erging zur KO (§ 58 Z 2 alt); Fassung nennen.
- **K4-4** `FinStrG/Jugendverfahren.lean:29`: „genügt es, dass Verteidiger oder Vertreter dabei ist“ ist zu glatt. Der Wortlaut heißt „keinen Verteidiger beizieht oder kein Verteidiger beizugeben ist und auch kein gesetzlicher Vertreter … anwesend ist“. Zu den Materialien (Z 22) fehlt der Satz, eine generelle Pflicht bei nicht notwendiger Verteidigung erscheine „als überschießend“. RL (EU) 2016/800 Art 9 verlangt eine Verhältnismäßigkeitsprüfung und entscheidet den Streit nicht.
- **K4-5** `FinStrG/Jugendverfahren.lean:47–49`: § 180 Abs 3 (Information des Jugendlichen) steht im Modulkopf, ist aber nicht modelliert und fehlt unter „Nicht modelliert“.
- **K4-6** `Fragen/FinanzstrafrechtVollzug.lean`, `jugendliche_vernehmung`: Bei Einspruch und Beschwerde gegen den Willen der Tochter fehlt „zu ihren Gunsten“ (§ 182 Abs 4 Satz 1: „auch gegen den Willen des Beschuldigten zu dessen Gunsten“). Zur Aufnahme fehlt, dass die Erläuterungen sie schon verlangen, wenn nur eines von beiden fehlt.
- **K4-7** dort, `haft_trotz_revision`: „außer der Gerichtshof gibt Ihrer Revision … aufschiebende Wirkung“ ist unvollständig: Bis zur Vorlage der Revision entscheidet darüber das Bundesfinanzgericht (§ 30 Abs 2 VwGG).
- **K4-8** dort, `gnadenansuchen`: „oft der bessere Weg“ ist eine Empfehlung ohne Grundlage; nüchtern als weitere Möglichkeit nennen. Den Fall „Bundesfinanzgericht hat die Beschwerde abgewiesen“ (im Modell `offen`) erwähnen.
- **K4-9** dort, `haft_entschaedigung`: Als praktischen Weg zusätzlich nennen, die Finanzprokuratur um einen Verjährungsverzicht zu ersuchen. `klageMoeglich` (`Entschaedigung.lean:195`): Beim Anerkenntnis hängt `offen` an keinem Tag, auch nicht vor dem Anerkenntnis oder bei Anerkennung erst nach sechs Monaten; im Doc-Text sagen oder die Tage wie beim Verweigern prüfen.
- **K4-10** `FinStrG/Tilgung.lean:216` (`loeschung`): Die Frage des freien Tages wird für die Höchstfrist nicht erwähnt; ein Satz genügt.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| faelligAm, wertersatzFaellig | § 171, § 185 Abs 4 | stimmt |
| zahleRang, befriedigung, wertersatzNachVerwertung | §§ 171, 172, 174 | stimmt |
| nachEinleitung, todesfolge, verbleib | §§ 172 Abs 2, 173, 174 | stimmt |
| anstaltErlaubt, antrittBis, fahndung | § 175 Abs 1, 2 | stimmt |
| schritt | § 175 Abs 2, 6; § 3a StVG | Abweichung K2-2 |
| stundenFuerOffenenTeil, nochZuVollziehen | § 179 | stimmt (Eingabe 0: K3-1) |
| leistungsstand, leistungsfolge | § 3a Abs 2, 3 StVG | stimmt (Eingabe: K3-1) |
| aufzuschieben, militaerischGesperrt, triftig, aufschubAufAntrag, laengerAlsRegel | §§ 176, 177 | kein Befund |
| aufschiebendeWirkung, sicherheitVerfaellt/Frei, widerruf | §§ 177, 178 | kein Befund |
| hervorgehobenerFall, verteidigerVonAmtsWegen | § 180 | stimmt |
| beistand | § 182 Abs 1 | heute stimmt; K1-1 |
| pflichtNachWortlaut/Materialien, dokumentation | § 182 Abs 2 | stimmt (Text K4-4) |
| darfFuerJugendlichenHandeln, darfBeiwohnen | § 182 Abs 3, 5 | heute stimmt; K1-2 |
| vertreterRechtzeitig, verzichtMitunterfertigt | § 182 Abs 4 | stimmt |
| abschriftAn, jugendstrafvollzug | §§ 183, 184 | stimmt |
| pauschale | § 185 Abs 1 lit a | stimmt nach offengelegter Lesart |
| ersatzfaehig, vomNebenbeteiligten, aufzuteilen, zuErsetzendeAuslagen, pflichtBekaempfbar, faellig, vollzugsbeitrag | § 185 | stimmt |
| anteil, eigeneAuslagen | § 185 Abs 1 lit b | Abweichung K2-3 |
| fristJahre, einzelEnde, spaetestes, laeuftNoch, getilgt | § 186 | stimmt |
| gruppen, tilgungsenden | § 186 Abs 4 | stimmt bei geordneter Liste (K3-2) |
| auskunft, loeschung | §§ 194c, 194d | stimmt |
| gnadentraeger, mittelMoeglich, gnadenantwort | § 187 | stimmt |
| geschuetzt, ausgeschlossen | § 188 Abs 3, 6 | Abweichung K2-4 |
| minderbar, pruefe | § 188 Abs 4, 5 | stimmt |
| zuEntschaedigendeTage | § 188 Abs 3 lit b, Abs 2 lit c | stimmt nach Lesart (K3-3) |
| klageMoeglich | § 190 Abs 2, § 194 | stimmt, außer Anerkenntnis (K4-9) |
| verjaehrungsende, verjaehrt, rueckforderung | §§ 191, 194 Abs 2 | stimmt |

## Antworten

1. §§ 171–174: kein Befund. Rundungsfragen und Rang stimmen mit dem Text.
2. §§ 175–179: K2-2, K3-1, K4-1, K4-2. „Ohne Fluchtgefahr wird niemand geholt, solange der Gerichtshof nicht entschieden hat“ trägt § 175 Abs 6. Ra 2025/16/0042 im Volltext gelesen; Zitate und Aussagen (Rn 19/20, 25, 32, 34) stimmen. § 176 entspricht der Logik von § 5 StVG; keine widersprüchliche zweite Antwort gefunden.
3. §§ 180–184: K1-1, K1-2, K4-4, K4-5. „insbesondere“ und die Materialienzitate stimmen.
4. § 185: Beträge und Daten stimmen auch in den Fassungen 1999 und 2002. Die gemeinsame Grenze von 500 Euro ist nach Satzbau und ErläutRV 874 (Z 50) vertretbar und offengelegt. K2-3.
5. §§ 186, 187, 194a–194e: K2-1, K3-2, K4-8, K4-10. Gnade nach BFG-Erkenntnis ist als `offen` geführt.
6. §§ 188–194: K2-4, K2-5, K3-3. § 8 Abs 2 StEG (Hemmung) stimmt. „Nicht mehr rechtzeitig“ ist zu sicher.
7. Fehlerseite § 188 Abs 3 lit b: bestätigt. § 23 in den Fassungen geprüft (Anrechnung bis 4.6.2004 in Abs 4, seit 5.6.2004 in Abs 5); Versehen, ohne praktische Folge, verständlich und kurz. Die Änderungen in `Erkenntnis.lean` und `Vollstreckungsverjaehrung.lean` sind bloßer Text.
8. Fristende an freien Tagen: `offen` ist beim zivilrechtlichen § 191 begründet. Bei Antritt und Einigungsfrist spricht über § 56 Abs 2 viel für § 108 Abs 3 BAO; `offen` ist dort vorsichtig, aber vertretbar.
9. Acht Fragen: Daten nachgerechnet (24.11. → 28.12.2026; 31.12.2026 ist Donnerstag). Befunde K4-6 bis K4-9; keine Ratschläge zum Umgehen der Verfolgung, Ton sachlich.
10. „Nicht enthalten“-Listen: K4-5. Keine Funktion gefunden, die bloß die Eingabe zurückgibt und dabei als Rechtsregel auftritt.
11. Geltung: nur Doc-Zeile, keine neue Novelle. Die Grenztage der datierten Funktionen sind beidseitig geprüft; die undatierten: K1-1, K1-2.
12. Verweise in §§ 171–194e: außer § 188 Abs 3 lit b kein weiterer falscher Verweis gefunden.
13. Umkehrschlüsse: K2-2 (Vorführung), K2-3 (`none`), K2-4 (`ungekuerzt`); sonst keiner gefunden.
14. Freier Tag: Fälligkeit verschiebt über die BAO; Antritt, Klage, Tilgung und Verjährung führen `offen` oder legen es offen; Tage vor 2000 sind bei der Tilgung behandelt. Löschung: K4-10.

A. Übergangsrecht: K1-1, K1-2, K3-3.
B. Siehe K2 und K3.
C. Rechtsprechung: Die zitierten Rechtssätze wurden gegen die abgerufenen Texte gehalten (auch RS0076122, RS0086737, RS0087340; VwGH 97/15/0042, 99/13/0046, 2010/16/0044, 95/16/0151); Abweichungen nur K4-2 und K4-3. Stichproben „nichts gefunden“ (§§ 180, 182, 188) ergaben ebenfalls keine Treffer.
D. Texte: K4-6 bis K4-9. Keine lokalen Pfade oder Namen von Privatpersonen gefunden. Keine veröffentlichten Ergebnisse geändert.
E. `stellen.py --streng` (16608/16608 Absätze, 0 Fehler, 0 Warnungen), `hinweise.py` (0/0; 32 Rechtssatz-Zitate ohne Zwischenspeicher nicht prüfbar), `zitate.py --offline` (OK; 8 Dokumente ohne gespeicherten Text), `zitate_gate.py` (keine Fehlerzeile; Fehlzitate unter dem Bestand), `kernlogik.py` (0 harte Verstöße, 2 alte Warnungen), `check_sources.sh --ohne-tests` (OK), Prüfung auf doppelte Sätze (keine Ausgabe).

## Nicht geprüft

- Bundesfinanzgericht: nicht im RIS, nicht abgefragt (steht in den Modulen).
- Kein Lean-Build, keine Mutation, kein Gate; die vom Autor genannten Mutationsergebnisse sind ungeprüft.
- BGBl I 57/2004 nicht im Original geöffnet (Fassungsgeschichte über die RIS-Fassungen).
- Der Tagessatz des Vollzugskostenbeitrags (`StVG.Arbeitsverguetung`) nicht nachgerechnet.
- Vergleich mit TilgG, JGG und dem SMG-Modul nur punktuell.
- Offline fehlende Zitattexte (8 Dokumente, 32 Rechtssatz-Zitate) nur so weit, wie oben einzeln nachgelesen.

## Erledigung

Stand: 24. Dezember 2026. Alle 20 Befunde am Normtext (RIS), an den Rechtssätzen oder an den Materialien geprüft. Alle treffen zu und sind eingearbeitet.

| Befund | Erledigung |
|---|---|
| K1-1 | `beistand` hat den Tag und `verteidigerBeizugeben` als Eingabe. Bis 19. Juli 2022 ist bei beizugebendem Verteidiger das Ergebnis `keiner`, seither `bestellte`; vor 23. Juli 2019 `none`. Beispiele an beiden Grenztagen. |
| K1-2 | `pflegepersonBerechtigt` verlangt bis 17. April 2024 die Übertragung durch das Pflegschaftsgericht. `darfFuerJugendlichenHandeln`, `darfBeiwohnen` und `vertreterRechtzeitig` haben den Tag als Eingabe; Negativbeispiel am 17. April 2024. Der Satz zu Abs 4 von 2019 bis 2022 steht unter „Zeitlicher Bereich“. |
| K2-1 | Befund berichtigt: mindestens fünf Jahre, außer bei Jugendstraftaten nach §§ 12 und 13 JGG (drei). |
| K2-2 | `schritt` bekommt statt eines Tages das Angebot (Erklärung und Einigung) und rechnet `leistungsstand` selbst. Während der Einigungsfrist `gehemmt`, danach die restliche Antrittsfrist, bei Einigung `aufgeschoben`, bei `offen` `offen`. Grenztage in `finstrg_antritt_leistung_beispiele`. |
| K2-3 | `anteil` und `eigeneAuslagen` bekommen die Geldstrafen der übrigen Bestraften als Liste. Ein einziger Bestrafter trägt alles, auch ohne Geldstrafe; `none` nur bei mehreren ohne jede Geldstrafe. |
| K2-4 | Grundrechtsverletzung und vorsätzlich herbeigeführter Verdacht: `offen`, beide Lesarten mit beiden Sätzen der Materialien im Kopf. `grundrechtsverletzung_ungekuerzt` setzt voraus, dass der Verdacht nicht vorsätzlich herbeigeführt ist. |
| K2-5 | Befund im Modul, im Bericht und im PR-Text wie vorgeschlagen formuliert, mit der früheren Klage nach einer Verweigerung. |
| K3-1 | Erklärung vor der Aufforderung oder nach dem betrachteten Tag: `offen`, mit zwei Lesarten und Beispielen; eine Einigung nach diesem Tag zählt noch nicht. `Ersatzhaft` verlangt eine Strafe über 0, die Division durch 0 ist damit ausgeschlossen. |
| K3-2 | `stimmig` prüft Reihenfolge und Erledigung; sonst ist `tilgungsenden` `none`. |
| K3-3 | Beides steht unter „Auslegung“ und „Zeitlicher Bereich“. |
| K4-1 | Wortlaut übernommen. |
| K4-2 | VwGH 2012/16/0236 als wiedergegebene Bemerkung gekennzeichnet; bei VfGH B 275/87 ergänzt, dass keine Fluchtgefahr dargetan war. |
| K4-3 | VwGH 2002/13/0044 und VfGH B 714/97 getrennt; bei VwGH 2002/15/0014 die Konkursordnung an beiden Stellen genannt. |
| K4-4 | Befund mit dem Wortlaut, Satz der Materialien und Richtlinie ergänzt; dazu, dass der Satzbau noch eine engere Lesart zulässt. |
| K4-5 | § 180 Abs 3 steht unter „Nicht modelliert“. |
| K4-6 bis K4-8 | Antworten ergänzt und die Empfehlung gestrichen; `offen` bei der Gnade nach Abweisung durch das Bundesfinanzgericht steht auch im Satz. |
| K4-9 | Verjährungsverzicht in der Antwort. `klageMoeglich` prüft beim Anerkenntnis die Tage: davor wie bei Schweigen, innerhalb der sechs Monate `offen`, später möglich. |
| K4-10 | Satz bei der Auslegung zum freien Tag. |

## Gate

Volles Gate am 24. Dezember 2026 auf `7fe8e9fd7`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
