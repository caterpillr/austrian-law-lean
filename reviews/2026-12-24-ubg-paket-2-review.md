# Review UbG Paket 2 (§§ 37 bis 47), Stand b9e4be114

Urteil: **nach kleinem Fix**.

## Befunde

1. **Klasse 1, § 37 (`p37/t1/satz1`), `AustrianLawLean/UbG/GefahrImVerzug.lean:159-166`.** `gegenWeigerung` verneint bei der missbräuchlichen Weigerung des Vertreters den Eilfall, wenn nur starke Schmerzen drohen (Satz `ubgGefahr_missbrauch_nur_leben_oder_gesundheit`), und `.vertreter` ergibt ausnahmslos `.nein`. Das stammt aus § 283 Abs 3 ABGB alt: OGH 7 Ob 168/18h wendet ausdrücklich die Rechtslage vor dem 2. ErwSchG an, und auch der dort zitierte § 37 UbG alt nennt keine Schmerzen. Geltend sagt § 254 Abs 3 ABGB, die Genehmigung oder Ersetzung durch das Gericht sei nicht erforderlich, wenn die Verzögerung „eine Gefährdung des Lebens, die Gefahr einer schweren Schädigung der Gesundheit oder starke Schmerzen“ brächte; auf § 254 Abs 3 verweisen auch die ErläutRV zu § 37. Richtig: alle drei Gefahren; als Merkmal ‚Ablehnung entspricht nicht dem Willen des Patienten‘ (§ 254 Abs 2) statt ‚missbräuchlich‘, oder mindestens `.offen`. Die Annahme ‚§ 254 Abs 2 und 3 ABGB, nicht neu geprüft‘ reicht nicht.
2. **Klasse 2, § 37 (`p37/t1/satz1`), `GefahrImVerzug.lean:86`.** Die ErläutRV 1527 BlgNR 27. GP sagen zu § 37, die Bestimmung wolle „nicht bloß vor starken körperlichen Schmerzen, sondern auch vor schwerem seelischen Leid bewahren“ (Materialienzitat). Modul, Eingabe `starkeSchmerzen` und `frage_notfall_behandlung` verschweigen das, obwohl der Modulkopf dieselbe Stelle der Materialien wiedergibt. Richtig: im Feld-Text, im Modulkopf und in der Frage nennen.
3. **Klasse 1, § 40d Abs 4, `AustrianLawLean/Fragen/Unterbringung.lean` (`frage_kind_behandlung`).** Der Text sagt den Eltern ‚Kann es das nicht, entscheiden Sie (Abs 2)‘. Es fehlt Abs 4: Stimmen sie nicht zu und gefährden dadurch das Wohl, entscheidet das Gericht und kann die Behandlung trotz fehlender Zustimmung für zulässig erklären (`gerichtAbs4`, `ersetzt` rechnen es). Richtig: ein Satz dazu; der Satz im Beweis um `gerichtAbs4` ergänzen.
4. **Klasse 2, § 40g Abs 1 (`p40g/abs1`), `MinderjaehrigeDaten.lean` `schuleErörtern`.** Die Zustimmung des Erziehungsberechtigten genügt auch, wenn der entscheidungsfähige Minderjährige nicht einwilligt; das ist eine Lesart zu Lasten des Kindes und wird als sicher ausgegeben. Gegenlesart: ‚soweit entscheidungsfähig‘ kommt es auf die eigene Einwilligung an; dafür spricht, dass die ErläutRV den Gleichklang mit § 39c Abs 3 betonen (dort zählt bei Entscheidungsfähigen nur die eigene Einwilligung). Die ErläutRV wiederholen sonst nur das ‚oder‘ und entscheiden nicht. Richtig: Spannung führen; bei Entscheidungsfähigkeit ohne eigene Einwilligung `.offen`. Kein Satz prüft diesen Fall.
5. **Klasse 2, § 40e Abs 1, `MinderjaehrigeBehandlung.lean` `nach40e`, `bewegungsbeschraenkung`.** Bei Beschränkung auf einen Raum gibt es stets `wieErwachsene`. OGH 7 Ob 124/26z reduziert aber daneben den Unterbringungsbegriff teleologisch: »alterstypische Bewegungsbeschränkungen auch in psychiatrischen Abteilungen keine Unterbringung darstellen«, soweit durch Pflege und Erziehung gedeckt, und prüft das bei der Raumbeschränkung gesondert (nach § 40e Abs 1). Der Modulkopf zitiert das, die Rechnung berücksichtigt es nicht. Richtig: Merkmal ‚durch Pflege und Erziehung gedeckt‘ oder `.offen` und Hinweis im Doc-Text; der Satz zu § 40e selbst (`ubgMj_raum_nie_typisch`) bleibt richtig.
6. **Klasse 2, § 40c Abs 1 (`p40c/abs1`), `Minderjaehrige.lean` `zweitesZeugnisFacharzt`.** § 40c steht unter der Überschrift „Unterbringung ohne Verlangen“, und § 10 Abs 3 gehört in denselben Abschnitt; die Funktion hat keine Aufnahmeart und antwortet auch für eine Unterbringung auf Verlangen mit `true`. Richtig: Parameter `art` (wie `Aufnahmeart` in den Nachbarmodulen) oder Voraussetzung im Doc-Text.
7. **Klasse 1 (ohne praktische Bedeutung), § 44 Abs 1, `Loeschung.lean` `vernichtenPflicht`.** Aufschub gibt nur ein Verfahren, das „zu diesem Zeitpunkt“ (1. Juli 2000) anhängig war; die Funktion lässt jedes heute anhängige Verfahren aufschieben (`vernichtenPflicht ⟨2024,1,1⟩ .ja = .nein`). Richtig: Parameter ‚war am 1. Juli 2000 anhängig und läuft noch‘.
8. **Klasse 2, § 40e Abs 2 (`p40e/abs2`), `mitteilungBisStunde`.** Gerechnet sind nur die 72 Stunden; die Dokumentation in der Krankengeschichte „unter Angabe des Grundes“ fehlt und steht auch nicht unter ‚Nicht modelliert‘.
9. **Klasse 3, § 38 Abs 1 Satz 1, `Ueberpruefung.lean:95-99`.** `tagsatzung` trägt `@key …/p38/abs1/satz1`, rechnet aber weder ‚Tagsatzung an Ort und Stelle‘ noch ‚persönlicher Eindruck‘ noch die erfassten Entscheidungen. Richtig: Felder ergänzen oder Schlüssel unter `@nicht-modelliert` begründen.
10. **Klasse 3, § 40b Abs 2 Satz 2, `beruecksichtigteAntraege`.** Die Funktion hängt nur ihre zwei Eingaben aneinander; der Satz prüft nichts, was falsch sein könnte. Richtig: etwa als `Bool` ‚ist zu berücksichtigen‘ je Antragsteller, unabhängig von Übereinstimmung, mit Verfahrensalter, oder `@nicht-modelliert`.
11. **Klasse 3, § 39a Abs 2 Satz 2, `pflichten39a`.** Bei `uebernimmt = .offen` kommt die Liste ohne `loeschen` wie eine abschließende Antwort. Richtig: Löschpflicht als `Wertung` (wie in § 39d) oder `none`.
12. **Klasse 4, § 42 Abs 3 Satz 3, `Geltung.lean` (`@nicht-modelliert`).** Die Begründung ‚rechnet UbG.Aufnahme‘ stimmt nicht: `UbG.Aufnahme` prüft kein Datum 2010; den Stichtag für § 17 rechnet `UbG.Verfahren`.
13. **Klasse 4, `frage_notfall_behandlung`.** Die Frage ‚Darf man mich im Notfall ohne meine Einwilligung behandeln?‘ nennt die Unterbringung nicht; § 37 UbG gilt nur dort. Richtig: ‚Ich bin in der Psychiatrie untergebracht. …‘.
14. **Klasse 4, §§ 40b, 40c, `UbG/Aufnahme.lean`, `UbG/Kontrolle.lean`.** Die Ergebnisse bleiben rechnerisch richtig, aber ohne Hinweis: beim zweiten Zeugnis eines Minderjährigen Facharzt für Kinder- und Jugendpsychiatrie (§ 40c Abs 1), beim Rekurs ‚Patient‘ selbständiges Handeln nur für Mündige (§ 40b Abs 1; für Unmündige nicht gesagt). Richtig: Querverweis wie in den anderen Modulen.
15. **Klasse 4, § 38 Abs 3, `Ueberpruefung.lean`.** Aufschiebende Wirkung hat nur der Rekurs gegen einen Beschluss „nach § 36a“; bei Minderjährigen ist § 36a Abs 1 nach den ErläutRV durch § 40d Abs 3 verdrängt. Ob der Rekurs dann aufschiebt, ist eine offene Wortlautfrage und nicht genannt. Außerdem sagt ‚Nicht modelliert‘, vor dem 14. Juli 2023 habe bei Abs 1 und 3 der Verweis auf § 25 Abs 3 gefehlt; bei Abs 3 lautete der Unterschied „§ 36 Abs. 2 und 3“ statt „§ 36a“.
16. **Klasse 4, `GefahrImVerzug.lean`, Spannungen und Rechtsprechung.** Bei der Patientenverfügung fehlt § 253 Abs 4 ABGB (verbindliche Ablehnung: Behandlung „muss … unterbleiben“), die naheliegendste Stelle für die eine Lesart; `.offen` bleibt vertretbar. ‚§ 37 (alte Fassung, gleich im Kern)‘ verschweigt, dass es die Fassung vor dem 2. ErwSchG ohne starke Schmerzen war.
17. **Klasse 4, `Ueberpruefung.lean`, `Minderjaehrige.lean`.** Bei den alten Rechtssätzen (RS0127244, RS0125865, RS0125866, RS0128806) steht nur, dass sie älter sind, nicht ob sie weiter gelten. Der Befund ‚Das zweite Zeugnis verlangt bei Minderjährigen auch der Minderjährige oder der Vertreter‘ klingt nach einer Erweiterung; neu ist nur die Fachrichtung.

## Zusatzfragen

1. **Übergang.** § 42 Abs 5 und 6 gelesen; die Fassungsliste aller §§ 36 bis 47 am RIS abgefragt. Zuordnung zu Z 2, Z 3, Z 4 und Abs 6 stimmt je Bestimmung, Grenztage 30. 6./1. 7. und 13./14. 7. 2023 richtig. Wortvergleich alt gegen neu nachgeholt: § 38 (neu in Abs 1 der Satz zu § 25 Abs 3, in Abs 3 „§ 36a“ statt „§ 36 Abs. 2 und 3“), § 39c (nur „§ 32b Abs. 3“ statt „Abs. 1“), § 40d (Abs 3 Belehrung, „unverzüglich“ entfallen; Abs 4 „außerdem“), § 40f (Abs 1 „erforderliche“, letzter Satz entfallen). Das Modell passt dazu (bis auf Befund 15). Die vier `historisch`-Einträge (NOR40245876 → § 38, NOR40245889 → § 39c, NOR40245897 → § 40d, NOR40245899 → § 40f) sind richtig zugeordnet.
2. **§§ 37, 37a.** Drei Gefahren, Verzögerung, sechs entbehrliche Schritte, Abteilungsleiter, nachträgliche Verständigung jedes Vertreters: stimmt. Verhältnis zu `UbG.Behandlung` widerspruchsfrei (dort `.paragraf37`, die Weigerung rechnet das neue Modul). Weigerung: Befunde 1, 16. § 37a stimmt, auch mit § 32 Abs 3 Z 2 und 3; der Parameter `art` ist dort ohne Wirkung; die Grenze 24/25 Stunden ist nur in `Entlassung` getestet.
3. **§§ 38, 38a.** Wer, Fristbeginn, Rekursfristen, 14 gegen sieben Tage, ein Monat: stimmt. Drei Jahre mit Verschiebung an freien Tagen und Sieben-Tage-Frist ab Verlangen sind als Lesarten ausgewiesen. VwGH zu § 38 liefert unter der Norm einen Rechtssatz (93/11/0035, nur Trefferangaben, ohne Text; nicht gelesen), VfGH und LVwG keinen.
4. **§§ 39 bis 39f, 44.** Empfänger, Zwecke, Datenarten, ‚darf‘ gegen ‚hat‘, „nur“, Löschbeginn: stimmt bis auf Befunde 7 und 11. § 39c Abs 2: „allenfalls“ steht nur beim zweiten Zeugnis, ‚soweit vorhanden‘ bei Bescheinigung und Bericht ist eine unschädliche Ergänzung. `entwarnung` setzt eine frühere Verständigung voraus; das folgt aus „nicht mehr“ und den ErläutRV.
5. **§§ 40 bis 40g.** Befunde 3 bis 6, 8, 10, 14. Altersgrenzen und Vermutung stimmen; § 40d Abs 3/4 neben § 36a entspricht den ErläutRV (dort auch: § 36a Abs 2 wird nicht derogiert). `UbG.Aufnahme` und `UbG.Kontrolle` liefern für Minderjährige keine falschen Rechtsfolgen.
6. **Fehlerseite.** Der Verweis ist ein Fehler: § 32b Abs 1 ist das Gespräch, die Bemühung steht in Abs 3, und BGBl. I Nr. 77/2023 hat in Z 7 nur § 39c Abs 3 berichtigt. Gegenlesart: Die ErläutRV zu § 40f nennen für die Entlassung selbst ‚§ 32b Abs. 1‘, man könnte also das Gespräch als Anlass lesen; schon die Regierungsvorlage hatte aber die Bemühung in Abs 3, und § 10 Abs 5 steht als Parallele daneben. Ein Halbsatz dazu wäre gut. Seite kurz und verständlich.
7. **§§ 43, 46, 40h, 41, 47 und nicht Modelliertes.** § 43 und § 46 stimmen. Begründungen zu § 38a Abs 2, § 39e, § 40c Abs 2 und 3, § 40g Abs 2, §§ 40h, 41, 47 tragen; bei § 42 siehe Befund 12. Reine Durchreichung: Befund 10.
8. **Fragen.** Befunde 2, 3, 13. Die Frage zur nachträglichen Prüfung stimmt Satz für Satz; der geänderte Satz in `frage_medikamente_nehmen` ist in Ordnung.
9. **Rechtsprechung.** 18 Abrufe. OGH 7 Ob 2/24f ganz gelesen: Heilstättenschule ohne Anbindung liegt außerhalb des UbG; § 32 Abs 3 (bis 24 Stunden außerhalb) betrifft nur Untergebrachte. Das ändert kein Ergebnis, gehört aber zum Anwendungsbereich neben 7 Ob 124/26z. OGH 7 Ob 124/26z ändert etwas: Befund 5. OGH 7 Ob 168/18h: Befund 1. Volltextsuche „§ 37 UbG“ 84 Treffer, davon nur die ersten 20 in der Liste gesehen; OGH 7 Ob 156/26f (nur Kopf und Anfang) ist eine Heimaufenthaltssache.
10. **Zu sichere Antworten.** Befunde 1, 4, 5, 6, 11.
11. **@key.** Nicht oder nur teilweise gerechnet: Befunde 8, 9, 10.
12. **Einordnung der Rechtssätze.**

| Nummer | passt |
|---|---|
| OGH 7 Ob 168/18h (Zitat) | Wortlaut ja; Übertragung auf heute nicht (Befund 1) |
| RS0132534 | ja, alte Fassung ausgewiesen; Übertragung wie oben |
| RS0127244 | ja (erster Satz) |
| RS0125865, RS0125866 | ja |
| RS0128806 | ja |
| RS0134505 | ja |
| RS0130203 | ja, knapp |
| RS0110008 | ja |
| OGH 7 Ob 124/26z | ja; in der Rechnung nur halb (Befund 5) |
| VwGH 97/11/0105 | ja |
| VwGH 2010/11/0161 | ja |

13. **Widersprüche.** Zu § 254 ABGB (Befund 1); sonst keine zu `UbG.Behandlung`, `Entlassung`, HeimAufG, § 173 ABGB. Veröffentlichte Ergebnisse älterer Module sind nicht geändert (Diff geprüft: nur Kommentare, in `Geltung` neue Definitionen).
14. **Werkzeuge** siehe unten. Spannungen tragen gültige ‚Art‘; die Modulköpfe haben Befunde.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `gefahrImVerzug` | § 37 S 1 | stimmt (Befund 2) |
| `entfaellt`, `nachtraeglich` | § 37 S 1, 3 | stimmt |
| `gegenWeigerung` | § 37 S 1 | Abweichung (1) |
| `ausserhalbBehandlung` | § 37a | stimmt |
| `tagsatzung` | § 38 Abs 1 | unvollständig (9) |
| `ausfertigungBis` | § 38 Abs 2 S 1 | stimmt als Lesart |
| `aufschiebend` | § 38 Abs 3 | stimmt (15) |
| `nachpruefung`, `ladung38a`, `rekurs38a` | § 38a | stimmt |
| `einsicht` | § 39 | stimmt |
| `uebermittlung39a` | §§ 39a Abs 1, 39c Abs 1 | stimmt |
| `pflichten39a`, `einrichtungPflichten` (Daten) | §§ 39a Abs 2, 39c Abs 3 S 3 | Abweichung bei offen (11) |
| `organeDuerfen`, `organeHabenZuUebermitteln`, `weiterverarbeitung` | § 39b Abs 1, 2 | stimmt |
| `mitteilung`, `verwendung` | § 39b Abs 3 bis 5 | stimmt |
| `anlagen`, `auskunft39c`, `nichtaufnahme` | § 39c Abs 2 bis 5 | stimmt |
| `aufhebung`, `entwarnung` | § 39d | stimmt |
| `amtshilfeAuskunft`, `behoerdeVerstaendigen`, `anMinister` | § 39e | stimmt |
| `speicherung`, `loeschung`, `betreuungLoeschen` | § 39f | stimmt |
| `vernichtenPflicht` | § 44 Abs 1 | Abweichung (7) |
| `evidenzenUeberfaellig` | § 44 Abs 2 | stimmt |
| `arztAnhoerung`, `abklaerungPflichten` | § 40a | stimmt |
| `handeltSelbstaendig` | § 40b Abs 1 | stimmt |
| `beruecksichtigteAntraege` | § 40b Abs 2 | leer (10) |
| `zweitesZeugnisFacharzt` | § 40c Abs 1 | fehlende Voraussetzung (6) |
| `mindestzahlSachverstaendigeMj` | § 40c Abs 4 | stimmt |
| `zustimmung40d`, `gerichtAbs3`, `gerichtAbs4`, `ersetzt` | § 40d, § 36a Abs 2 | stimmt |
| `nach40e`, `bewegungsbeschraenkung`, `kontakteMj`, `sonstigesRechtMj` | § 40e Abs 1 | Wortlaut stimmt; Rechtsprechung (5) |
| `mitteilungBisStunde` | § 40e Abs 2 | unvollständig (8) |
| `auskunft40f`, `jugendhilfeAnhoeren` | § 40f | stimmt |
| `schuleErörtern` | § 40g Abs 1 | zu sicher (4) |
| `einrichtungPflichten` (Minderjährige) | § 40g Abs 2 S 1 | stimmt |
| `vorsteherMussBestellen`, `gerichtMussBestellen`, `ansprueche`, `entscheider`, `auszahlungsTag` | § 43 | stimmt |
| `unberuehrt` | § 46 | stimmt |
| `datenRegime`, `inKraft2023` | § 42 Abs 5 Z 4, Abs 6 | stimmt |

## Werkzeuge

* stellen `--streng`: 70/70 Absätze, 128/128 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* hinweise: 0 Fehler, 0 Hinweise; 6 Rechtssatz-Zitate geprüft, 1 nicht prüfbar.
* zitate_gate: 1528 Fehlzitate im Gesamtbestand bei Bestand 1581 (nicht gestiegen).
* kernlogik: 0 harte Verstöße, 2 Warnungen in Modulen außerhalb des Pakets.
* doppelte Sätze, Spannungsnamen: keine Ausgabe.
* mutiere: nicht erneut gelaufen, kein Bericht übergeben; die Zahlen des Paketberichts (384/351/33) sind ungeprüft.

## Satz für Satz

§ 37 (1, 2, 16) · § 37a in Ordnung · § 38 (9, 15) · § 38a in Ordnung (17) · § 39 in Ordnung · § 39a (11) · § 39b in Ordnung · §§ 39c, 39d in Ordnung · §§ 39e, 39f in Ordnung · § 40 in Ordnung · §§ 40a in Ordnung · § 40b (10, 14) · § 40c (6, 14) · § 40d (3) · § 40e (5, 8) · § 40f in Ordnung · § 40g (4) · §§ 40h, 41 in Ordnung · § 42 (12) · § 43 in Ordnung · § 44 (7) · §§ 46, 47 in Ordnung

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Lean-Bau: Beweise und `decide`-Sätze nur gelesen. Keine Mutation, kein Gate, kein Linkcheck. ErläutRV nur in den Abschnitten zu §§ 37 bis 40g. § 43 in der Fassung vor dem 1. Juli 2023. Rechtsprechung nur im oben genannten Umfang.

RIS-Schreibfehler (nur genannt): § 39c Abs 2 Z 4 „ein maschinschriftliche Ausfertigung“; § 38a Abs 3 „Kontakte zur Außenwelt mit der Außenwelt“; § 40 ohne Schlusspunkt.

## Zahl je Klasse

Klasse 1: 3 · Klasse 2: 5 · Klasse 3: 3 · Klasse 4: 6

| Nr | Klasse | Kurz |
|---|---|---|
| 1 | 1 | Weigerung des Vertreters: alte Rechtslage, starke Schmerzen fehlen |
| 2 | 2 | schweres seelisches Leid (ErläutRV) fehlt |
| 3 | 1 | Frage zum Kind: § 40d Abs 4 fehlt |
| 4 | 2 | § 40g: eigene Einwilligung des Entscheidungsfähigen übergangen |
| 5 | 2 | § 40e: teleologische Reduktion nach 7 Ob 124/26z nicht gerechnet |
| 6 | 2 | § 40c Abs 1 ohne Aufnahmeart |
| 7 | 1 | § 44: falscher Zeitpunkt des anhängigen Verfahrens |
| 8 | 2 | § 40e Abs 2: Dokumentation fehlt |
| 9 | 3 | @key § 38 Abs 1 S 1 nicht gerechnet |
| 10 | 3 | `beruecksichtigteAntraege` reicht nur durch |
| 11 | 3 | Löschpflicht bei offener Übernahme |
| 12 | 4 | falsche Begründung zu § 42 Abs 3 S 3 |
| 13 | 4 | Notfall-Frage ohne ‚untergebracht‘ |
| 14 | 4 | Querverweise in Aufnahme und Kontrolle |
| 15 | 4 | § 38 Abs 3 bei Minderjährigen; alter Wortlaut |
| 16 | 4 | § 253 Abs 4 ABGB, ‚alte Fassung‘ ungenau |
| 17 | 4 | Geltung alter Rechtssätze, Befund zu § 40c |

## Erledigung

Alle 17 Befunde am Normtext geprüft (RIS, ErläutRV 1527 BlgNR 27. GP, OGH 7 Ob 124/26z im Volltext); alle tragen. main war eingemischt; die UbG-Module bauen damit.

| Nr | Erledigung |
|---|---|
| 1 | `gegenWeigerung` hat statt ‚missbräuchlich‘ die Wertung ‚entspricht nicht dem Willen‘; alle drei Gefahren; die Konstruktion `vertreterMissbraeuchlich` und der Parameter ‚Gericht zu spät‘ (nur § 283 Abs 3 ABGB alt, heute von der Verzögerung in § 37 erfasst) sind entfallen. § 36a Abs 1 Z 2 UbG und die ErläutRV dazu tragen § 254 Abs 3 ABGB im UbG ohne Zweifel: § 36a verdrängt § 254 Abs 1 und 2, die Ausnahme ist § 37. |
| 2 | Schweres seelisches Leid (ErläutRV, ‚…‘) im Feld-Text, im Modulkopf und in der Frage. |
| 3 | Frage zum Kind: Satz zu § 40d Abs 4 und § 36a Abs 2; `gerichtAbs4` und `ersetzt` im Beweis. |
| 4 | Spannung (Wortlaut) im Modulkopf; `.offen` bei Zustimmung der Eltern ohne eigene Einwilligung des entscheidungsfähigen Kindes (`ubgMjDaten_schule_nur_eltern_offen`). |
| 5 | `bewegungsbeschraenkung` hat die Wertung ‚durch Pflege und Erziehung gedeckt‘, neuer Ausgang `keineUnterbringung` (`ubgMj_pflege_und_erziehung`); der Satz zu § 40e selbst bleibt. |
| 6 | `zweitesZeugnisFacharzt` hat `art`; auf Verlangen: `none`. |
| 7 | `vernichtenPflicht`: Parameter ‚am 1. Juli 2000 anhängig und läuft noch‘; Fall ‚später begonnen‘ geprüft. |
| 8 | `pflichten40e` (statt `mitteilungBisStunde`): Dokumentation, Grund, 72 Stunden. |
| 9 | `tagsatzung` hat den Gegenstand (Unterbringung: `none`) und die Felder an Ort und Stelle und persönlicher Eindruck. |
| 10 | `beruecksichtigteAntraege` entfallen, `@nicht-modelliert` mit Begründung. |
| 11 | `pflichten39a` gibt eine Struktur; `loeschen` ist `.offen`, solange die Übernahme offen ist. |
| 12 | Begründung zu § 42 Abs 3 Satz 3 berichtigt. |
| 13 | Notfall-Frage beginnt mit der Unterbringung. |
| 14 | Querverweise in `Aufnahme` und `Kontrolle` (nur Kommentare). |
| 15 | Offene Wortlautfrage zu § 38 Abs 3 in `Ueberpruefung` und `MinderjaehrigeBehandlung`; alter Wortlaut berichtigt. |
| 16 | § 253 Abs 4 ABGB in der Spannung; Rechtslage vor dem 2. ErwSchG (ohne starke Schmerzen) bezeichnet. |
| 17 | Alte Rechtssätze: tragender Wortlaut verglichen (§§ 38, 38a, Stand 2013); Befund zum zweiten Zeugnis neu gefasst. |

Fehlerseite § 40f: Halbsatz zur Gegenlesart. Veröffentlichte Ergebnisse älterer Module sind nicht geändert (nur Kommentare), daher keine Zeile in CORRECTIONS.md.

**Mutation** (geänderte Definitionen, `-j 1`): `gegenWeigerung` 6 gültig, 1 überlebt; `zweitesZeugnisFacharzt` 10, 0; `schuleErörtern` 13, 3; `bewegungsbeschraenkung` 6, 1 (nach einer Vereinfachung neu gelaufen), `pflichten40e` ohne Überlebende;
`vernichtenPflicht` 4, 0; `pflichten39a` und `einrichtungPflichten` 9, 1; `tagsatzung` 9, 0. Die Überlebenden sind gleichwertig (Operanden von `Wertung.und`/`oder` vertauscht; Z 2 statt Z 3 gibt dieselben Pflichten).

**Offen:** `zitate_gate.py` meldet ein Zitat in `AustrianLawLean/RATG/Tarif.lean` (nicht Teil dieses Pakets, hier unverändert gegenüber main). Kein Gate, kein Vollbau, kein Linkcheck.

## Gate

Volles Gate am 24. Dezember 2026 auf `d1da4866c`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
