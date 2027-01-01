# Review PR #1634 (Rechtsstand 1. Jänner 2027)

Nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

**Zahl:** K1: 1 · K2: 6 · K3: 5 · K4: 7

**Vor dem Merge:** K1-1, K2-1 bis K2-6, K3-1 und der Merge-Konflikt in `site/beitraege/befunde/APneu.md` (`git merge-tree` gegen main).

## K1: falsches Rechtsergebnis

**K1-1. Oö. Sammlung: „mehr als 2 200 Euro? Nein“ ist eine falsche Entwarnung.**
`AustrianLawLean/Fragen/PrivatzimmerKleingarten2.lean:41` (`frage_strafe_oe`).
§ 6 Abs 3: „Der gesammelte Geldbetrag kann für verfallen erklärt werden, wenn dieser in einem angemessenen Verhältnis zur Schuld steht.“ Zur Geldstrafe kann also der Verfall des gesammelten Geldes kommen (und der Kostenbeitrag nach § 64 VStG).
Vorschlag: „Ja, möglich. Die Geldstrafe geht in Oberösterreich bis 2 200 Euro; zusätzlich kann das gesammelte Geld für verfallen erklärt werden (§ 6).“ Den Verfall als Funktion mit Wertung modellieren. Der Grund „Wertung ohne Maßstab“ trifft nicht zu, der Maßstab steht im Satz.

## K2

**K2-1. Tirol, elf Betten: „Darf ich das? Nein.“** `Fragen/PrivatzimmerKleingarten2.lean:70`, Befund `mehr_als_zehn_betten_nein`.
§ 1 Abs 1: Das Gesetz gilt für die Vermietung „als häusliche Nebenbeschäftigung im Sinn des § 2 Abs. 1 Z 9 der Gewerbeordnung 1994“. Über zehn Betten ist es keine Privatzimmervermietung nach diesem Gesetz; mit Gewerbeberechtigung kann die Beherbergung zulässig sein (GewO § 111, im Repo `GewO/Gastgewerbe111.lean`: Z 4 nur bis zehn Betten frei).
Vorschlag: „Nicht als Privatzimmervermietung. Mit mehr als zehn Betten brauchen Sie in Tirol in der Regel eine Gewerbeberechtigung.“ Dazu in beiden Antworten die Anzeige beim Bürgermeister vor Beginn nennen (§ 4 Abs 1). `stehtNichtEntgegen` braucht § 1 (häusliche Nebenbeschäftigung; Gast „zum Zweck der Erholung vorübergehend“) als Eingabe, sonst antwortet es auch außerhalb des Gesetzes.

**K2-2. Tiroler Baulärm: „nur mit Ausnahme“ ohne Anwendungsbereich und Abschlussarbeiten.** `TirBLV/Bauzeiten.lean:205/225`, Fragen Sonntag und Samstag 22 Uhr.
§ 2 Abs 2: „Bauarbeiten sind Arbeitsvorgänge im Rahmen der Ausführung von Bauvorhaben nach dem 6. bis 8. Abschnitt der Tiroler Bauordnung 2011 …“. Das ist weder Eingabe noch unter „Nicht modelliert“. Für Arbeiten außerhalb solcher Bauvorhaben sagt die Verordnung nichts, die Funktion gibt trotzdem `nurAusnahme`.
§ 3 Abs 4: Abschlussarbeiten „dürfen jedenfalls beendet werden, sofern diese Arbeiten rechtzeitig begonnen wurden.“ Nicht gerechnet, das Ergebnis bleibt aber bestimmt.
Vorschlag: beides als Eingabe (außerhalb: `none`; Abs 4: zulässig bzw. `offen`). In den Fragen „auf einer Baustelle für ein baurechtliches Vorhaben“ ergänzen.

**K2-3. Befund Burgenland lässt die Voraussetzung weg.** `site/beitraege/befunde/APneu.md:113`.
„wie nahe Bäume, Weinstöcke und Zäune an fremde Grundstücke dürfen (Apfel … 4 m)“. § 1 Abs 1 gilt nur, wenn das Nachbargrundstück „der landwirtschaftlichen Nutzung gewidmet ist“; § 5 Abs 1 nur in Grünflächen neben solchem Grund. Wer im Wohngebiet liest, glaubt an 4 m.
Vorschlag, Burgenland und Kärnten getrennt: „**Burgenland: Neben Äckern gelten feste Abstände.** Grenzt Ihr Grund an landwirtschaftlich genutztes Land, braucht etwa ein Apfelbaum auf stark wachsender Unterlage 4 m …“. Weinstöcke gelten ohne diese Bedingung. Kärnten: „hat … vorzuschreiben“ statt „kann“ (§ 6), Naturverjüngung mit fünf Zehnteln Überschirmung ergänzen.

**K2-4. Salzburger Kleingarten: „ja“ aus „nur zulässig“.** `SbgKGV/Bauten.lean:105`, `frage_gewaechshaus_salzburg` (`…:59`).
§ 1: „… sind nur zulässig:“. Das ist notwendig, nicht hinreichend (PAKET 3). `zulaessig` gibt `true`, die Frage antwortet „Ja“.
Vorschlag: `kleingartenVOStehtNichtEntgegen` bzw. `Wertung`; Antwort: „Diese Verordnung verbietet es nicht, wenn …; ob Sie nach Baupolizeigesetz eine Bewilligung oder Anzeige brauchen und was Ihr Pachtvertrag sagt, ist hier nicht geprüft.“

**K2-5. Widerspruch zum vorhandenen Sammlungsbaustein.** `Grundlagen/Sammlungsrecht.lean:102`.
`netzaufrufBewilligungsfrei .oberoesterreich => none` („`none` für Länder ohne Modul“), jetzt gibt es das Modul. Oö. § 1 Abs 1 verlangt „die persönliche Aufforderung … im Umhergehen von Haus zu Haus … oder an allgemein zugänglichen Orten von Person zu Person“. Ein Aufruf auf Webseite oder Spendenportal fällt nach dem Wortlaut nicht darunter.
Vorschlag: `.oberoesterreich => some .ja` (oder `.offen` mit Begründung), § 1 Abs 1 modellieren, Satz `sammlung_netzaufruf_je_land` und Docstrings anpassen, `Erteilungsausgang` mitverwenden. Eine Frage zum Online-Spendenaufruf wäre die nützlichste des Gesetzes.

**K2-6. Oö. Frage „ohne Bewilligung“ lässt die Zweckbindung weg.** `Fragen/PrivatzimmerKleingarten2.lean:25`.
§ 1 Abs 2 Z 2 bis 5: Parteien, Kirchen, Rettung und Feuerwehr sind nur „zur Erfüllung ihrer … Aufgaben“ ausgenommen. Die Antwort klingt, als dürften sie immer.
Vorschlag: „… oder Feuerwehren, diese vier aber nur für ihre eigenen Aufgaben“.

## K3: fehlende Prüfung

**K3-1. Keines der neun neuen Module hat `@key` oder `@nicht-modelliert`** (PAKET 2). Neuere Module auf main (etwa `KrntSeveso`, `SbgLVBG`, `TirBQAnpV`) sind getaggt. `stellen.py --streng` meldet für die neun „keine Module mit Stellen-Tags“, sie sind also ungeprüft. Die Begründung (Gesetzesnummer 10000221 doppelt) steht nur in Bgld und K-KFSchG. Für SperrGG und TrAufG (Bundesrecht, eindeutig) und die übrigen gibt es keinen Grund. Gegen den Nummernkonflikt hilft eine Anpassung von `stellen.py` (Land), nicht der Verzicht.

**K3-2. Strafmündigkeit fehlt.** `SperrG/Sperrgebiet.lean:280` (`uebertretung`), ebenso Bgld § 7, K-KFSchG § 10, Oö § 6: `ja` auch für ein Kind unter 14 (§ 4 Abs 1 VStG). Alter als Eingabe oder ausgewiesene Annahme.

**K3-3. Gründe für Nicht-Modelliertes tragen nicht.** K-KFSchG § 6 („hat … vorzuschreiben“, Pflicht mit klarem Tatbestand) und § 10 Abs 3 (keine Ersatzfreiheitsstrafe); Oö § 1 Abs 1 (Begriff) und § 6 Abs 3; Tir PVG § 1 und § 8 Abs 1 (nicht anzeigen ist der Haupttatbestand, die Frage antwortet dazu nur mit dem Strafbetrag); Tir BLV § 3 Abs 4; TrAufG § 1 Abs 2 (steht unter „Modelliert“ als „nicht modelliert“).

**K3-4. Fehlende Bezüge** (je eine Zeile in „Nicht modelliert“ oder Annahmen):
* Bgld: §§ 364 Abs 3, 421, 422 ABGB (Überhang, Entzug von Licht) gelten neben dem Gesetz; in keinem der Texte genannt (`ABGB/Nachbarrecht.lean`).
* Tir PVG: Freizeitwohnsitz nach dem Tiroler ROG (§§ 13, 13a; die zitierte Ra 2023/06/0095 nennt sie), Gästeverzeichnis nach dem MeldeG, Aufenthaltsabgabe, VO (EU) 2024/1028 (ob Tirol eine Registrierung vorsieht: nicht geprüft).
* Tir BLV: Gemeindeverordnungen und Tir. Landes-Polizeigesetz daneben; § 33 Abs 2 TBO **2011** ist ein veralteter Verweis (heutige Stelle nicht geprüft).
* SperrGG: Das Fotografierverbot knüpft an das Objekt an, gilt also auch von außen und mit Drohne (Luftfahrtrecht daneben). Zutrittsrechte aus anderem Recht (etwa Volksanwaltschaft) sind nicht geprüft, das Modell sagt für sie „verboten“.

**K3-5. Unmögliche Eingaben im Baulärm:** `wochentag ≥ 7` zählt als Werktag, `stunde ≥ 24` liefert je nach Tag `nurAusnahme`, Nacht oder `offen`. Typ einschränken oder `offen`.

## K4: Text

1. `APneu.md:114` „… sind als Rechenregeln formalisiert“ spricht über das Modell. Nur das Ergebnis nennen („Für eine Straße darf die Gemeinde in Kärnten höchstens 20 % verlangen …“).
2. `TirPVG/Vermietung.lean:42`: Ra 2025/06/0157 ist laut Normenliste eine Salzburger ROG-Sache (Zurechnungssatz zu Ra 2024/06/0127), nicht eine Anwendung des Tiroler lit a. „Die beiden Entscheidungen … wenden den heutigen Wortlaut an“ berichtigen.
3. Auffälligkeiten im RIS-Text: Tir BLV § 3 Abs 2 lit b „15.00 bis Uhr bis 19.00 Uhr“; K-GTG § 1 Abs 2 lit a „Enteigungsverfahrens“, § 3a „Rückübereigung“; Bgld § 7 „zu betrafen“. Nach PDF-Prüfung in `site/ris-abweichungen` bzw. `site/fehler`.
4. `KrntKFSchG/Genehmigung.lean:156`: Im Fall des § 2 Abs 4 wird der 30-m-Streifen ab der Grenze der Kulturfläche gemessen (Straße zählt mit), nicht ab einer „gemeinsamen Grenze“. „Forstsamenplantagen“ (lit b) hat keinen Konstruktor und keinen Hinweis.
5. `site/beitraege/fristen/KrntGTG.md`: „sie erlischt auch ohne die Bescheinigung“ ist bestimmter als das Modell (`offen`, keine Frist). Vorschlag: „auch wenn keine Bescheinigung … erteilt wird; einen Zeitpunkt nennt das Gesetz dafür nicht“.
6. Tir BLV: Der 16. 12. 2016 gibt weiter `offen`, obwohl das mitgelieferte Review ihn als ersten Geltungstag ansieht und „behoben“ vermerkt ist.
7. `frage_ktn_christbaum`: nächsten Schritt nennen (Antrag bei der Bezirksverwaltungsbehörde, § 4 Abs 1).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| Tir PVG `stehtNichtEntgegen` | §§ 2, 3, 5 | Zahlen, ≤ 10, und-Verknüpfung stimmen; § 1 fehlt (K2-1) |
| `hoechststrafeEuro` (Tir) | § 8 Abs 1 | 600 Euro stimmt; ältere Fassungen nicht nachgelesen |
| `loeschung_spaetestens` | § 7 Abs 4 | stimmt |
| `zeilen`, `zelle` | § 3 Abs 1 lit a–c | alle Zellen und Grenzen stimmen |
| `werktagSpalte`, `samstagSpalte`, `ruhetag` | § 2 Abs 9, § 3 Abs 2, 3 | stimmen; Abs 4 fehlt (K2-2) |
| `mitKeinePersonen` | § 5 | stimmt |
| Bgld `abstandFrei/Cm`, `fahrwegAbstand` | § 1 | alle Werte stimmen; Sämlingsbirne und Spalier als Lesart ausgewiesen |
| `weinAbstandReicht`, `mitAusnahme`, `zaun`, `zaunFahrweg` | §§ 2, 3, 5 | stimmen |
| `ausgenommen`, `kenntnisInFrist`, `auftrag`, Strafrahmen | §§ 6–8 | stimmen |
| K-KFSchG `genehmigungspflicht`, `kulturumwandlung`, `rechtzeitig` | §§ 2–4 | stimmen bis auf K4-4 |
| `genehmigung`, `zulaessigerStreifenM`, `zulaessigNach7`, Strafrahmen | §§ 5, 7, 10 | stimmen |
| K-GTG `unterliegtGesetz`, `erloschenW`, `einverleibungW` | §§ 1, 4 | stimmen |
| `z1`–`z5`, `versagung` | § 2 | stimmen (lit a–c als Alternativen ausgewiesen) |
| `imRahmen`, `lageGrenze`, `abs2W` | § 3 | 20 %, Achse, Hälfte, ganze Breite stimmen |
| `rueckuebereignungW` | § 3a Abs 1 | 5 + höchstens 5 + 5 Jahre stimmen |
| Oö `ausgenommen`, `ausschluss`, `bewilligungAusgang` | §§ 1, 2 | stimmen |
| Oö `hoechststrafeEuro` | § 6 Abs 2 | Betrag stimmt; Abs 3 fehlt (K1-1) |
| Sbg `verbotGreift` | § 2 Abs 1 | 14 m², 10 m², 10 m², Geschoß, Heizung stimmen |
| SperrGG `erklaerungZulaessig`, `zeitraumZulaessig`, `z2GiltAm`, `anschlagLaeuft` | §§ 1, 2 | stimmen |
| `verbotAuswerten` | §§ 3, 4 | Organlisten stimmen; abschließende Lesart vom Wortlaut getragen |
| `strafart`, `uebertretung`, `versuchStrafbar`, Verfall, `bescheidZustaendig` | §§ 5, 6a | stimmen (Alter: K3-2) |
| TrAufG `istTruppe`, `gestattenErgebnis`, `ausgeschlossen`, Kfz | §§ 1–3 | stimmen |

## Stichprobe mitgelieferte Reviews
Im Code vorhanden: Subsidiarität nach § 22 VStG; Ruhetag Samstagabend und Montagfrüh; `versuchStrafbar` hängt am Verbot; `mitAusnahme` bei offenem Grund; `erloeschenGrundbuchW` bei späterer Durchführung; `gemeinsamerHausstand`. Teilweise: 16. 12. 2016 (K4-6).
`stand/`: nur neun neue Dateien, keine fremde geändert oder gelöscht. Nummerngleichheit (10000221, 10000102, 20000657) führt zu keinem Dateikonflikt.

## Übersichtsseiten (höchstens fünf)
1. Fristen, Burgenland: Behörde ordnet die Entfernung eines zu nahen Baums oder Zauns nur an, wenn sie binnen einem Jahr ab Pflanzung oder Errichtung davon erfährt (§ 8 Abs 2). Das deckt auch den Hinweis von `vorpruefung.py` zu `kenntnisInFrist`.
2. Fristen, Kärnten: Genehmigung **vor** Christbaumkultur oder Aufforstung (§ 4 Abs 2); amtswegige Vorschreibung nur binnen zehn Jahren (§ 7). Deckt den Hinweis zu `rechtzeitig`.
3. Meldepflichten, Tirol: Privatzimmervermietung vor Beginn dem Bürgermeister schriftlich anzeigen, bei wesentlicher Änderung neu (§ 4 Abs 1, 4).
4. Lärmseite (`site/laerm.md`), Tirol: Baustellenzeiten, Samstag ab 22 Uhr wie Sonntag (§ 3 Baulärmverordnung). Die Seite nennt Baulärm für Tirol bisher nicht.
5. Meldepflichten oder Vereinsseite, Oberösterreich: Haus- oder Straßensammlung vorher bewilligen lassen (§ 2 Abs 1).

Beträge, Altersgrenzen, Aufbewahrung: keine Zeile nötig (Strafen zählen nicht).

## Fragen
Nicht zu viele, aber einige ohne Alltagsnutzen. Weg: `frage_sperrg_rechnungshof_fotografieren`, `frage_trauf_kriegsmaterial`, `frage_trauf_waffengesetz`, `gtg_frage_enteignung_ohne_genehmigung`. Zusammenlegen: Sonntag und Samstag 22 Uhr. Neu formulieren: `frage_anzeige_tirol` („Muss ich Privatzimmer anmelden?“ statt „mehr als 300 Euro“). Neu: Online-Spendenaufruf in Oberösterreich; Fotografieren eines Sperrgebiets von außen oder mit Drohne; Jahresfrist beim Nachbarbaum im Burgenland.

## Werkzeuge
`stellen.py`: 0 Fehler, 223 Warnungen (ohne die neuen Module, K3-1). `hinweise.py`: 0. `zitate.py --offline`: OK, aber 56 Dokumente ohne Text, dort ungeprüft. `kernlogik.py`: 0 harte Verstöße. `vorpruefung.py`: 2 Hinweise (Übersicht, siehe oben). `doppelte-saetze.py`: nichts gemeldet.

## Nicht geprüft
* Kein Bau, kein Gate, keine Mutation.
* Rechtsprechung nur zum Teil: Rechtssätze zu Ra 2023/06/0095 und Ra 2025/06/0157 wörtlich gelesen (passen zum Zitat). Bei Bgld 93/07/0128 (X02, X04, X05) und LVwG Kärnten KLVwG-1111-1112/4/2014 nur Existenz und Normenliste. Ungelesen: 90/18/0183, 2003/07/0120, 2005/07/0114, 2002/07/0164, 2002/07/0129, KLVwG-1335/8/2021, 97/06/0078. Das Limit von acht Abrufen wurde leicht überschritten (etwa elf).
* Prüfsummen in `stand/`, ältere Fassungen, TBO-Ausnahmebewilligung, Luftfahrtrecht, Wortlaut GewO § 2 Abs 1 Z 9.
