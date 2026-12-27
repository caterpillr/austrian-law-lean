# Review FSG Paket 4 (§§ 17 bis 23, Commit 709af7203 auf fsg-4, Diff gegen cc4fe2f03)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

**Ergebnis: nicht mergen, bevor die K1 behoben sind.** K1: 4, K2: 9, K3: 6, K4: 7.

## K1: falsche Ergebnisse

### K1-1 Probezeit, obwohl § 4 nicht gilt
`AustrianLawLean/FSG/Motorrad18a.lean:109` `probezeitLaeuft` (ebenso der reguläre Zweig in `FSG/Vorgezogen19.lean:89`, wenn B ab 18 erteilt wird).
§ 4 Abs 1: „… die Personen erteilt werden, die vorher keine in- oder ausländische Lenkberechtigung für eine dieser Klassen besessen haben, unterliegen einer Probezeit von drei Jahren.“ § 18a Abs 5 Satz 1: „Beim Erwerb der Klasse A1 gelten die Bestimmungen über den Probeführerschein (§ 4) jedenfalls bis zum vollendeten 21. Lebensjahr.“
Beispiel: 30 Jahre, B seit zehn Jahren, erwirbt A1 → `true` für drei Jahre. Das Gesetz kennt hier keine Probezeit. Der Vermerk `@nicht-modelliert p18a/abs5/satz2` verweist auf `Probezeit4.unterliegtProbezeit`, aufgerufen wird die Funktion nicht.
Vorschlag: Eingabe `vorherSchonEine`; den regulären Zweig nur über `Probezeit4.unterliegtProbezeit`; Grenztest mit Vorbesitz.

### K1-2 Baum: „Nein“ für Moped ohne Wohnsitz mit 15 bis 17
`FSG/DiagrammAuslandsfuehrerschein.lean:87, 111` (`fragStaat` → `staatOderAlter`: „Nein. Dafür braucht es ein Abkommen und das Alter.“), Bild `site/dot/fsg-ausland.dot`.
§ 23 Abs 5 Schlussteil Satz 2: „Das Lenken von Motorfahrrädern und vierrädrigen Leichtkraftfahrzeugen durch Personen ohne Wohnsitz im Bundesgebiet (§ 5 Abs. 1 Z 1) ist nur zulässig, wenn der Lenker zumindest im Besitz der Lenkberechtigung der Klasse AM ist und das 15. Lebensjahr vollendet hat.“
Eine Person mit 15, Klasse AM aus einem Drittstaat, ohne Wohnsitz bekommt „Nein“. Das eigene Modell sagt `offen` (`mopedOhneWohnsitz`), der Text unter dem Bild ebenso („Ob das allein genügt, sagt das Gesetz nicht“). `ausland_baum_ohne_wohnsitz` deckt Mopeds nicht.
Vorschlag: eigener Zweig „Moped oder Mopedauto ohne Wohnsitz?“ mit „Nicht sicher“ ab AM und 15, oder die Alterfrage auf Fahrzeuge außer Moped beschränken.

### K1-3 Übersichten und Befunde: falsche Absage bei Ukraine (und Legitimationskarte)
`site/fristen.md:45`, `site/befunde.md` (Punkt „Nein, der Antrag …“), `site/altersgrenzen.md:139`.
Die Zeile sagt für jeden „Führerschein aus einem Nicht-EWR-Staat“: nach sechs Monaten „Sie dürfen nicht mehr fahren; Verwaltungsübertretung“. Art 3 Abs 1 VO (EU) 2022/1280: ukrainische Führerscheine werden bei vorübergehendem Schutz anerkannt, solange dieser dauert. § 23 Abs 2: Inhaber einer Legitimationskarte dürfen „während der gesamten Dauer ihres Aufenthaltes“ fahren. Das Paket rechnet beides selbst (`ukraineMitSchutz`, `darfMitLegitimationskarte`).
Vorschlag: in Zeile und Befund „ausgenommen Vertriebene aus der Ukraine mit vorübergehendem Schutz und Inhaber einer Legitimationskarte“.

### K1-4 Fristenzeile „fahren dürfen Sie weiter“ ohne Ausnahme
`site/fristen.md:48`: „Neuer Führerschein nötig; fahren dürfen Sie weiter“.
§ 17a Abs 1 Satz 2: „Sofern diese Lenkberechtigungen keinen sonstigen auf Abs. 2 oder § 8 Abs. 3 beruhenden Fristen unterliegen, erlischt durch den Ablauf dieser Frist die Berechtigung … nicht.“
Wer eine aus Gesundheitsgründen befristete Berechtigung hat, liest eine Entwarnung. Auch „in Österreich“ fehlt. Befund, Frage und Modell haben die Ausnahme.
Vorschlag: „In Österreich dürfen Sie weiterfahren, wenn keine andere Befristung (etwa aus Gesundheitsgründen) abgelaufen ist.“ „Neuer Führerschein nötig“ ist keine Anordnung des § 17a; eher „Das Dokument ist abgelaufen“.

## K2: unehrliche Typen, Umkehrschlüsse, Widersprüche

### K2-1 Moped: praktische Schulung am Übungsplatz darf ganz fehlen
`FSG/Moped18.lean:88` `ausbildungGenuegt`: `platz = 0, verkehr = 8` → `true`, damit `darfErteilt = .ja`.
§ 18 Abs 1 Z 4 verlangt „sechs Unterrichtseinheiten praktische Schulung am Übungsplatz“; Schlussteil Satz 6: „kann zugunsten der in Z 5 genannten Schulung verkürzt werden, sofern … nicht weniger als acht“. Verkürzen ist nicht Entfallen (vgl. Abs 3 Satz 3).
Vorschlag: `0 < platz` oder bei `platz = 0` `offen`, mit Grenztest.

### K2-2 `einspurigBerechtigt`: „ja“ aus einer notwendigen Bedingung
`Moped18.lean:124`. § 18 Abs 3 Satz 5: „Für den Erwerb der Berechtigung zum Lenken eines einspurigen Kraftfahrzeuges ist jedenfalls eine Schulung nach Abs. 1 Z 5 zu absolvieren.“ `einspurigBerechtigt true 2 = true` ohne jede weitere Voraussetzung.
Vorschlag: `einspurigSchulungFehlt`, oder bei erfüllter Bedingung `offen`.

### K2-3 `vorbesitzErfuellt .BE [] = true`
`FSG/Lastwagen20.lean:56` (`| _ => true`). § 3 Abs 1a Satz 2: „Eine Lenkberechtigung für die Klassen BE, C1E, CE, D1E und/oder DE darf nur erteilt werden, wenn der Führerscheinwerber bereits im Besitz der Klassen B, C1, C, D1 und/oder D ist.“
Vorschlag: `.BE => besitz.contains .B`; für Klassen außerhalb des § 20 `none`.

### K2-4 Modulkopf Moped gibt § 41 Abs 13 falsch wieder
`Moped18.lean` Kopf: „Personen, die davor den Antrag gestellt haben, sind nicht erfasst (§ 41 Abs 13).“
§ 41 Abs 13: „Für Personen, die vor dem 1. März 2017 die Erteilung der Lenkberechtigung für die Klasse AM beantragt haben, gilt § 18 Abs. 1 dritter Satz nicht.“ Ausgenommen ist nur ein Satz. Außerdem beachtet `darfErteilt` (Zeile 115) den Antragstag dafür gar nicht.
Vorschlag: Kopf berichtigen.

### K2-5 Baum: „Nicht sicher“, wo Modell und VwGH „nein“ sagen
`DiagrammAuslandsfuehrerschein.lean:94, 112` (`spaeterErworben`). VwGH 2013/02/0010 (ECLI:AT:VWGH:2013:2013020010.X02): Erwerb mehr als sechs Monate nach Begründung des Wohnsitzes findet in § 23 Abs 1 „keine Deckung“. `erwerbPasst` gibt dort `.nein`; der Baum unterscheidet den Fall nicht.
Vorschlag: zweite Frage „Erst mehr als sechs Monate danach erworben?“ → „Nein“.

### K2-6 Frage Fahrprüfung: abgelaufener Führerschein fehlt
`Fragen/FuehrerscheinAusland.lean:29`: „Für Führerscheine etwa aus der Schweiz oder dem Vereinigten Königreich entfällt sie in allen Klassen.“
§ 23 Abs 3a Satz 1: Bei abgelaufener Frist „hat der Antragsteller eine praktische Fahrprüfung abzulegen, es sei denn, der Antragsteller kann nachweisen, dass die Lenkberechtigung trotz Ablauf der Frist im Führerschein nach wie vor gültig ist.“
Vorschlag: „Ist die Frist im Führerschein abgelaufen, brauchen Sie die Prüfung, außer Sie weisen die Gültigkeit nach.“ (Die Antwort hat dann fünf Sätze, wenn die USA/Kanada-Sätze zusammengezogen werden.)

### K2-7 Befunde-Satz kehrt die Bedingung um
`site/befunde.md`, zweiter neuer Punkt: „außer es läuft eine andere Befristung“. Laufende Befristungen schaden nicht, nur abgelaufene.
Vorschlag: „außer eine andere Befristung ist abgelaufen“.

### K2-8 `nachFristUebertretung` entscheidet ohne Voraussetzungen
`FSG/AuslaendischerFuehrerschein23.lean:138`: `false` bis zum letzten Tag auch ohne Abkommen, ohne gültige Berechtigung, unter 18 oder bei spätem Erwerb; `false` liest sich als „keine Übertretung“. § 23 Abs 1 Satz 4 betrifft nur das Lenken „nach Verstreichen der genannten Fristen“.
Vorschlag: Name `nachFristablauf…` und Doc-Text „`false` sagt nicht, dass das Lenken erlaubt ist“, oder dreiwertig.

### K2-9 Vorgezogene A2-Prüfung: `true` allein aus dem Alter
`FSG/Motorrad18a.lean` `a2PruefungVorgezogen`: § 18a Abs 4 Satz 2 „darf erst mit Vollendung des 18. Lebensjahres abgelegt werden“ ist nur eine Untergrenze; die Funktion gibt „ja“, ohne Ausbildung und vorgezogene B. Ebenso `Vorgezogen19.ausbildungDarfBeginnen` (Z 59): § 19 Abs 1 „frühestens“, ohne Bewilligung und Zustimmung `.ja`.
Vorschlag: Namen `…AlterErreicht`, Doc-Text entsprechend.

## K3: fehlende Prüfung

* **K3-1 § 19 Abs 2 Satz 1 (Verweis auf § 122 KFG) nicht modelliert** (`Vorgezogen19.lean:31`). Der Verweis hat eigene Rechtsfolgen: Begleiter mit Lenkberechtigung „seit mindestens sieben Jahren“, Fahrpraxis in den letzten drei Jahren, „besonderes Naheverhältnis“, keine Bestrafung nach § 7 Abs 3 und nicht zwei Vormerkungen (§ 122 Abs 2 Z 2); Bewerber verkehrszuverlässig und gesund; 0,1 Promille bei Bewerber **und Begleiter** (Abs 6). Die Begründung „Verweis auf § 122 KFG“ trägt nicht. Modellieren oder als offenes Paket führen.
* **K3-2 Antworten ohne Stichtag:** `Moped18.einwilligungNoetig`, `gutachtenNoetig`, `verletztAlkoholGrenze`; `Motorrad18a.gutachtenNoetig`, `a2PruefungVorgezogen`, `probezeitLaeuft`, `code111Angerechnet`; `Vorgezogen19.probezeitLaeuft`; `Heer22.erloschen`, `heerKlasseDAlter`, `probezeitNachUmschreibung`; alle Funktionen in `Registerloeschung17` (der Kopf sagt „vor dem 1. September 2026 nicht beurteilt“, § 43 Abs 36 ändert § 17 Abs 2); `nachweisGenuegt` und `folgeFehlenderNachweis` (§ 23 Abs 6 gilt in dieser Fassung erst seit 1. September 2026, § 43 Abs 36). `Umschreibung23.zuErteilen` kann vor dem 1. September 2023 `.nein` geben (`und offen nein`). Vorschlag: `Stichtag.seit` bzw. im Kopf begrenzen.
* **K3-3 § 30 nicht berücksichtigt:** § 30 Abs 2 Satz 6 und 8 (Entziehung eines im Ausland erworbenen Führerscheins bei Wohnsitz in Österreich bzw. während einer österreichischen Entziehung). Weder Modul noch Baum nennen es; im Baum fragt nur „nicht entzogen“. Mindestens unter „Nicht modelliert“ und im Text unter dem Bild.
* **K3-4 Fehlende Grenzfälle am freien Tag / Monatsende** für § 23 (Begründung 31. 8. + 6 Monate) und § 17 (29. 2.). Die Rechnung `plusMonate` klemmt richtig; der Test fehlt.
* **K3-5 `ausland_jedes_blatt`** (`DiagrammAuslandsfuehrerschein.lean:150`): Docstring „EWR ab 17 mit B stimmt mit § 1 Abs 4 überein“ und „fünf Jahre … beendet“. Bewiesen sind nur zwei Funktionswerte neben dem Baum; der EWR-Zweig ist mit `Geltung1`/`Lastwagen20` nicht verbunden. Satz ergänzen oder Docstring zurücknehmen.
* **K3-6 Rechtsprechung:** VwGH Ra 2025/11/0188 (15. 9. 2026, `…RA2025110188.L07`: die Umschreibung lässt die ausländische Berechtigung im Ausstellungsstaat unberührt; eine österreichische Entziehung bringt sie nicht zum Erlöschen) steht in der Trefferliste zu § 23 und fehlt im Kopf.

## K4: Text

* **K4-1** Baum, Wurzel (`…Diagramm…:82`): „gültig (nicht abgelaufen, nicht entzogen)“ → „Nein“. Ein abgelaufener Führerschein kann eine gültige Berechtigung belegen (§ 23 Abs 3a, § 17a Abs 1). Besser „Ist Ihre Lenkberechtigung gültig?“ mit Hinweis unter dem Bild.
* **K4-2** Baum, Legitimationskarte: „gültige“ und „vom Außenministerium“ fehlen (§ 23 Abs 2).
* **K4-3** `frage_fuenfzehn_jahre`: „in Österreich“ fehlt; „Ob ein anderer Staat … ist hier nicht geprüft“ ist Werkstattsprache → „Im Ausland verlassen Sie sich nicht darauf.“
* **K4-4** `frage_heer` (Zeile 61): § 22 Abs 7 Satz 2 bringt neben der Probezeit auch „die zweite Ausbildungsphase“ (§§ 4a bis 4c).
* **K4-5** `site/befunde.md`: „auf eigenen Antrag“ → „auf Ihren Antrag“.
* **K4-6** Satzname `frage_fuenfzehn_jahre` gibt es schon in `Fragen/Pickerl.lean:84` (`doppelte-saetze.py`).
* **K4-7** `Gueltigkeit17a.lenkenNachFuehrerscheinAblauf` (Zeile 99): Doc-Text ohne den Vorbehalt Entziehung/Lenkverbot.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| mindestalterJahre, letzterTag | 23/1 S 1, 2 | stimmt |
| verlaengerungZuGewaehren, …ZuWiderrufen | 23/1 S 2, 3 | stimmt |
| erwerbPasst, darfMitWohnsitz | 23/1 S 1 | stimmt (Lesart genannt) |
| nachFristUebertretung | 23/1 S 4 | K2-8 |
| darfMitLegitimationskarte | 23/2 | stimmt |
| darfOhneWohnsitz, mopedOhneWohnsitz | 23/5 | stimmt |
| ukraineMitSchutz | VO 2022/1280 Art 3 | stimmt nach dem im Kopf zitierten Wortlaut (CELLAR nicht nachgelesen) |
| nachweisGenuegt, folgeFehlenderNachweis | 23/6 | stimmt, Stichtag K3-2 |
| gleichartig, Staatenlisten | 23/3 Z 5, FSG-DV 9/1 | stimmt, alle 14 + 11 Staaten und Klassen |
| alterErreicht | 23/3 (auch Vorfassung „18“) | stimmt |
| ziffer1, befaehigung, zuErteilen | 23/3, 3a | stimmt |
| behoerdeNachWahl, bestaetigung… | 23/3b, 3c | stimmt |
| fuehrerscheinEnde, endeNachNeuerKlasse, berechtigungEndeCD | 17a/1–3 (auch Vorfassungen 2015, 8/2026) | stimmt |
| lenkenNachFuehrerscheinAblauf, umtauschBis | 17a/1, 41a/2 | stimmt, K4-7 |
| Registerloeschung17 (alle) | 17 | stimmt, Stichtag K3-2 |
| ausbildungGenuegt | 18/1 Z 2–6 | **K2-1** |
| tagZulaessig, kursDarfBeginnen, einwilligungNoetig, gutachtenNoetig, darfErteilt | 18/1 | stimmt |
| einspurigBerechtigt | 18/3 S 5 | **K2-2** |
| zahlencodeNoetig, platzschulungJeKategorie | 18/3 | stimmt |
| verletztAlkoholGrenze | 18/5 | stimmt |
| vonA1ZuA2, vonA2ZuA, direktA, vonA1ZuA | 18a/1–3 | stimmt |
| gutachtenNoetig (Motorrad) | 18a/1–3 | stimmt; „nur dann … wenn“ wird als „genau dann“ gelesen, als Lesart nennen |
| a2AusbildungVorgezogen, code111Angerechnet | 18a/4, 6 | stimmt |
| a2PruefungVorgezogen | 18a/4 S 2 | K2-9 |
| probezeitLaeuft (18a, 19) | 18a/5, 19/2 S 6, 4/1 | **K1-1** |
| ausbildungDarfBeginnen | 19/1 | K2-9 |
| zustimmungNoetig, pruefungZugelassen | 19/2 S 2, 19/3 | stimmt |
| vorbesitzErfuellt | 20/1, 3/1a | **K2-3** |
| ersteHilfeNoetig | 20/3 S 1, 3/1 Z 5 | stimmt |
| endeAuslandsberechtigung | 20/5 (auch Vorfassung) | stimmt |
| anderesFahrzeug, heerKlasseDAlter, antragRechtzeitig, probezeitNachUmschreibung, erloschen | 22 | stimmt |

## Übrige Fragen

* **Baum:** Außer K1-2, K2-5, K4-1, K4-2 sind die Pfade (EWR, Alter, C/D fünf Jahre, Ukraine, Karte, Frist, Einreise) in Ordnung. Sätze zum Baum gibt es für Drittstaat mit und ohne Wohnsitz. `site/diagramme.md`, `site/build.py`: passt, keine Gruppe verloren.
* **§ 17a:** 15 Jahre, fünf Jahre, Vorfassung mit zwei Jahren ab 60, § 41 Abs 16 und Umtausch bis 19. Jänner 2033 stimmen.
* **Übersichten:** Zeilen zu 12 Monaten, C/D, Heer und die vier Altersgrenzen sind gedeckt; keine Doppelzeile gefunden.
* **Fristen:** Zeitablauf ohne Verschiebung bei § 23 und § 17a; Heer als Handlungsfrist `offen` bis zum verschobenen Ende. Keine Beanstandung.
* **stand/:** nichts verloren (entfernte Zeilen nur wegen Listenkommas); alle neu genannten NOR-Nummern vorhanden. `@key` steht an rechnenden Funktionen; Ausnahme im Ergebnis: K2-1.
* **Werkzeuge:** `stellen.py --bericht` 187 Stellen, 0 ungenannt; `--streng` über die neuen Module 51/51 Absätze, 216/216 Sätze, 0 Fehler; `hinweise.py` 0 Fehler; `zitate.py` (ohne `--offline`) für die neun Rechenmodule OK; `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests` ohne neue Verstöße; `doppelte-saetze.py` ein Treffer (K4-6). `.lake` nicht angelegt, nichts geändert.
* **Zitierte Rechtssätze:** im Text gelesen VwGH 2013/02/0010 X02, Ra 2025/11/0129 L06, 2009/11/0272 X02: gedeckt.
* **CORRECTIONS.md:** kein veröffentlichtes Ergebnis geändert.

## Nicht geprüft

* VwGH 2013/02/0010 X01, Ra 2025/11/0129 L01, Ra 2015/11/0019 L03, Ra 2016/11/0117 L02 und die drei LVwG-Entscheidungen (Vorarlberg, Wien, Tirol): nicht im Volltext gelesen, Abrufgrenze erreicht (12 Anfragen an die Judikatur, davon 7 ohne Inhalt wegen Weiterleitung). Vor dem Merge nachholen.
* Keine eigene Rechtsprechungssuche zu § 18, § 19, § 20; die „0 Treffer“-Vermerke nicht nachgesucht; EuGH nicht abgefragt.
* VO (EU) 2022/1280 in CELLAR; Vertragsparteien der vier Abkommen; bilaterale Verträge.
* Kein Build, keine Mutation, kein Gate; die Sätze wurden nicht kompiliert.

## Erledigung

Alle 26 Befunde wurden am Normtext geprüft (RIS, 27. Dezember 2026); keiner wurde als unbegründet verworfen. Abweichungen vom Vorschlag stehen beim Befund.

| Befund | Erledigung |
|---|---|
| K1-1 | `probezeitLaeuft` in `FSG/Motorrad18a` und `FSG/Vorgezogen19` hat die Eingabe `vorherSchonEine` und rechnet die reguläre Probezeit nur über `Probezeit4.unterliegtProbezeit`. Mit Vorbesitz unter 21 `offen` (der Wortlaut ‚jedenfalls bis zum vollendeten 21. Lebensjahr‘ sagt nicht, ob § 4 Abs 1 dann trotzdem gilt), sonst nein. Beispiel: B seit zehn Jahren, mit 30 A1 ergibt nein (`fsg_probezeit_a1_vorbesitz`). |
| K1-2 | Eigener Zweig im Baum für Moped und Mopedauto ohne Wohnsitz; mit AM und 15 ‚Nicht sicher‘, sonst ‚Nein‘ (`ausland_baum_moped`). Vorher bekam eine 15-Jährige mit AM ohne Wohnsitz ‚Nein‘. |
| K1-3 | Fristenzeilen (mit und ohne Wohnsitz), Befund und Altersgrenzen-Zeile nennen Ukraine mit vorübergehendem Schutz und Legitimationskarte. VO (EU) 2022/1280 in CELLAR gelesen; der Schutz ist nach dem Durchführungsbeschluss (EU) 2025/1460 bis 4. März 2027 verlängert, die Verordnung gilt also. |
| K1-4 | Fristenzeile: ‚Der Führerschein ist abgelaufen; in Österreich dürfen Sie weiterfahren, außer eine andere Befristung ist abgelaufen‘. Beispiel: eine aus Gesundheitsgründen befristete, abgelaufene Berechtigung gibt `lenkenNachFuehrerscheinAblauf true = nichtGeklaert`. |
| K2-1 | Ohne Einheit am Übungsplatz genügt die Ausbildung nicht (`ausbildungGenuegt` mit Platz 0 und Verkehr 8 ist `false`, mit Platz 1 und Verkehr 7 `true`). |
| K2-2 | Umbenannt zu `einspurigSchulungFehlt`: `true` heißt Hindernis, `false` sagt nichts über die Berechtigung. |
| K2-3 | `vorbesitzErfuellt` gibt `Option Bool`: BE nur mit B (`BE` ohne Besitz ist `some false`), die übrigen Anhängerklassen geprüft, andere Klassen `none`. § 3 Abs 1a im Kopf zitiert. |
| K2-4 | Kopf berichtigt: § 41 Abs 13 nimmt nur den dritten Satz des § 18 Abs 1 aus. |
| K2-5 | Zweite Frage ‚Erst mehr als 6 Monate danach erworben?‘ führt zu ‚Nein‘; Beispiel `ausland_jedes_blatt` (`zuSpaet`), Modell `erwerbPasst` gibt dort `nein`. |
| K2-6 | Frage zur Fahrprüfung nennt den abgelaufenen Führerschein; Beispiel im Satz mit `befaehigung`. |
| K2-7 | Befunde-Seite: ‚außer eine andere Befristung ist abgelaufen‘; Fristen-Seite, Frage und Modell gleichlautend. |
| K2-8 | Umbenannt zu `fristVerstrichen`, Doc-Text: `false` sagt nicht, dass das Lenken erlaubt ist. |
| K2-9 | Umbenannt zu `a2PruefungVorgezogenAlterErreicht` und `ausbildungAlterErreicht`, Doc-Text nennt die nicht geprüften Voraussetzungen. |
| K3-1 | `@nicht-modelliert` begründet: Bewilligung nach § 122 KFG, dort unter anderem Begleiter seit sieben Jahren und 0,1 Promille auch für den Begleiter; das KFG wird eigens formalisiert. |
| K3-2 | Stichtag (`FSG/Stichtag`) bei allen aufgezählten Funktionen mit Datumseingabe; `zuErteilen` vor dem 1. September 2023 `offen`. Ohne Datumseingabe (`erloschen`, Löschfristen, die beiden Nachweisfunktionen) steht ein Satz im Kopf; keine neue Eingabe. |
| K3-3 | § 30 im Kopf von `FSG/AuslaendischerFuehrerschein23`, im Baum unter ‚Nicht modelliert‘ und im Text unter dem Bild; gerechnet wird er in Paket 5. |
| K3-4 | Grenzfälle: Begründung am 31. August (`fsg_sechs_monate_monatsende`), 29. Februar in §§ 17 und 17a. |
| K3-5 | Satz `ausland_baum_ewr` verbindet den EWR-Zweig mit § 1 Abs 4 und § 20 Abs 5; der Docstring von `ausland_jedes_blatt` behauptet nur noch die Stichproben. |
| K3-6 | VwGH Ra 2025/11/0188 in den Köpfen von `FSG/AuslaendischerFuehrerschein23` und `FSG/Umschreibung23`. |
| K4-1 | Wurzelfrage ‚Ist Ihre Lenkberechtigung gültig?‘, Hinweis unter dem Bild. |
| K4-2 | ‚Gültige Legitimationskarte vom Außenministerium‘. |
| K4-3 | ‚In Österreich‘; ‚Im Ausland verlassen Sie sich nicht darauf.‘ |
| K4-4 | Zweite Ausbildungsphase ergänzt. |
| K4-5 | ‚auf Ihren Antrag‘. |
| K4-6 | Satz heißt `frage_abgelaufener_fuehrerschein`. |
| K4-7 | Doc-Text von `lenkenNachFuehrerscheinAblauf` mit Vorbehalt Entziehung, Lenkverbot, Abnahme. |
| Nachtrag | `FSG/Duplikat15` nennt § 17a nicht mehr ‚ein späteres Paket‘. |

**Nicht geprüfte Entscheidungen, jetzt einzeln gelesen:** VwGH 2013/02/0010 X01, Ra 2025/11/0129 L01, Ra 2015/11/0019 L03 und Ra 2016/11/0117 L02 sowie die LVwG Vorarlberg, Wien und Tirol tragen die Aussagen im Kopf. Bei Ra 2016/11/0117 ist ergänzt, dass es um eine Entziehung unter der Grenze des § 28 Abs 1 Z 1 geht.

**Geänderte Signaturen** (auch für FSG Paket 5): `Motorrad18a.probezeitLaeuft` und `Vorgezogen19.probezeitLaeuft` mit `vorherSchonEine`, Ergebnis `Wertung`; `Motorrad18a.code111Angerechnet`, `Moped18.einwilligungNoetig`, `Moped18.gutachtenNoetig`, `Moped18.verletztAlkoholGrenze`, `Heer22.heerKlasseDAlter`, `Heer22.probezeitNachUmschreibung`: Ergebnis `Wertung` statt `Bool`; `Lastwagen20.vorbesitzErfuellt`: `Option Bool`. Umbenannt: `nachFristUebertretung` zu `fristVerstrichen`, `a2PruefungVorgezogen` zu `a2PruefungVorgezogenAlterErreicht` (jetzt `Wertung`), `Vorgezogen19.ausbildungDarfBeginnen` zu `ausbildungAlterErreicht`, `Moped18.einspurigBerechtigt` zu `einspurigSchulungFehlt`, Satz `frage_fuenfzehn_jahre` zu `frage_abgelaufener_fuehrerschein`.

**Offen:** X01 sagt auch, dass es bei einer Übertretung nach § 37 Abs 1 nicht auf die Gültigkeit der ausländischen Berechtigung ankommt; das Modell verlangt für die Erlaubnis weiter eine gültige Berechtigung (§ 1 Abs 3), das war kein Befund. Kein Gate, kein Vollbau, keine Linkprüfung der API.

**Mutation** (`tools/mutiere.py`, `-j 1`, nur die neuen oder geänderten Definitionen in sieben Modulen): 175 Mutanten, 161 gültig, 14 ungültig; im ersten Lauf 154 getötet, 7 überlebt. Sechs zeigten fehlende Grenzfälle (Erwerbstag selbst bei Vorbesitz, B-Erwerb knapp vor 18, Alter 16 und 20 in `darfErteilt`); sie sind ergänzt, der Nachlauf über `probezeitLaeuft` und `darfErteilt` lässt keinen Mutanten überleben. Einer ist gleichwertig: In `ausbildungAlterErreicht` ändert der Lehrlingsschalter bei B mit L17 nichts. Der Entscheidungsbaum wurde nicht mutiert.
