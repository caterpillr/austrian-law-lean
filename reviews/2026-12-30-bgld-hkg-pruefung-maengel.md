# Review: Bgld. HKG, Überprüfung, Mängelbehebung und Strafen (30. 12. 2026)

Gegenstand: `AustrianLawLean/BgldHKG/Ueberpruefung.lean`, `Maengel.lean`, `Strafen.lean` und `AustrianLawLean/Fragen/HeizungBurgenland.lean` gegen die Gesamtfassung (Gesetzesnummer 20001217) und die Fassungen vor dem 29. September 2021.

Vorgehen: Zuerst wurden aus Gesetzestext und Signaturen ohne Blick in die Umsetzung eigene Antworten und Grenztage bestimmt, dann verglichen. Die Gegenbeispiele zu F1, F2, F4, F5, F7 und F8 sind mit `#eval` nachgerechnet. Die Zitate „…“ in den drei Modulköpfen stehen im Text (eines nur in der früheren Fassung, dort so bezeichnet). Die Abfrage »Burgenland Feuerungsanlage Mangel nicht saniert Rauchfangkehrer Geldstrafe« (LVwG, Entscheidungstexte) wurde wiederholt: 0 Treffer, wie angegeben. Build und Gate wurden nicht geprüft.

## Funde

Klassen: 1 falsches Ergebnis, 2 irreführend, 3 kleiner, 4 Prosa.

| Nr. | Klasse | Stelle | Fund | Vorschlag |
|---|---|---|---|---|
| F1 | 1 | `Ueberpruefung.einfachImFenster`, `umfassendImFenster` | Der Stichtag wird nur am `zeitpunkt` geprüft, nicht am `tag`. `einfachImFenster ⟨2021,11,15⟩ ⟨2021,8,20⟩ = .ja`: Am 20. August 2021 galt ein Monat davor und drei danach (`LBG40023129`), der Tag lag außerhalb. Der Kopf sagt, für Sachverhalte vor dem 29. September 2021 komme `offen`. | `tag` vor dem Stichtag: `.offen`; Grenzsatz. |
| F2 | 2 | Köpfe aller drei Module („geben die Funktionen `offen` oder `none`“); `hoechstfrist`, `benuetzungsverbot`, `ueberwachungsstelle`, `nachfristZulaessig`, `erstUmfassend`, `grundLiegtVor`, `klimaPflichtig` u. a. | Diese Funktionen haben kein Datum und antworten für jeden Sachverhalt mit dem neuen Recht. Vor dem 29. September 2021 gab es weder Abs 5a noch die Heizsaison-Regel (Fristen 2 bzw. 5 Jahre), trotzdem liefert `hoechstfrist` drei Jahre und `benuetzungsverbot` `.aufgeschoben`. | Satz auf die Funktionen mit Datum einschränken und die übrigen als „nur geltende Fassung“ nennen. |
| F3 | 2 | `Fragen…erneuern` | „Ja … kann die Behörde im Bescheid bis zu drei Jahre setzen“ verschweigt die Voraussetzung: Zunächst gelten höchstens acht Wochen (§ 32 Abs 1), deren Versäumen Z 27 nennt. Den Bescheid nach Abs 5a gibt es erst nach Verständigung der Behörde (zwölf Wochen, kein Konsens oder Verweigerung). Wer die Antwort liest, kann glauben, drei Jahre Zeit zu haben. | Die acht Wochen und den Weg zum Bescheid in die Antwort aufnehmen. |
| F4 | 2 | `Ueberpruefung.einfachIntervall`, `Anlage` | Einzelraumheizgeräte sind nur erstmalig zu überprüfen (§ 26 Abs 1 und 3), `einfachIntervall .feuerung 8000` gibt `some 2`. Unter „Nicht modelliert“ steht nur „§ 26 … außer der Vierwochenfrist“, nicht, dass der Abstand für Öfen nicht gilt. | Ausdrücklich im Docstring und im Kopf sagen oder einen eigenen Konstruktor vorsehen. |
| F5 | 3 | `Maengel.benuetzungsverbot` | `benuetzungsverbot false false true .nein = .keines`: Bei Gefahr im Verzug kann die Behörde nach § 32 Abs 8 Z 2 ohne Fristablauf ein Verbot aussprechen. `.keines` heißt nur „nicht nach Abs 6“, Abs 8 steht als nicht modelliert im Kopf. Außerdem gibt `behoben = true` nach abgelaufener Frist `.keines`, obwohl Abs 6 auf die Beseitigung „innerhalb der festgesetzten Frist“ abstellt; ebenso `bescheidFaellig` mit `behoben` (Abs 5a „binnen einer Frist“). | Bei Gefahr ohne Fristablauf `.offen`; `behoben` als „innerhalb der Frist behoben“ festlegen. |
| F6 | 3 | `Maengel.bescheidFaellig` | (a) Die Brennstoffwärmeleistung fehlt: Ab 100 kW weicht Abs 5b von Abs 1 und 5a ab; ob dann die Zwölfwochenregel gilt, bleibt ungenannt, die Funktion sagt sicher `.ja`. (b) `mittelgrossAndererMangel : Bool := false` ist eine stille Tatsachen-Voreinstellung (AGENTS.md). | Leistung als Eingabe oder die Lesart nennen; Voreinstellung streichen. |
| F7 | 3 | `Maengel.hoechstfrist`, `.sonstiger` | `⟨.sonstiger, 20000, …, .nein, .ja, 0, 0, .nein⟩` gibt `.dreiJahre`: Lit a gilt als erfüllt, weil keine Überschreitung vorliegt. Lit a setzt nach ihrem Wortlaut Überschreitungen voraus; die Lesart ist offen. | `.offen` oder Lesart benennen. |
| F8 | 3 | `Strafen.mangelUebertretung` | `mangelUebertretung none (some ⟨2029,1,1⟩) … = .nein`: Ohne gesetzte Frist gilt auch eine Jahre später erfolgte Sanierung als sicher straffrei, obwohl Abs 1 selbst „längstens acht Wochen“ bestimmt. Ob das die „festgesetzte“ Frist ist, sagt der Text nicht. | `.offen`. |
| F9 | 3 | `Ueberpruefung`/`Strafen` zur 12-kW-Schwelle | § 2 Abs 1 Z 6 nennt als Regelungsgegenstand „Überprüfungen von Klimaanlagen mit einer Nennleistung von mehr als 12 kW“, § 35 Abs 1 „ab 12 kW“. Für eine Klimaanlage mit genau 12 kW ist schon die Pflicht zweifelhaft; `klimaPflichtig 12000 = true` und der Befund nennen § 2 nicht. | Als Wortlautfrage in den Kopf von `Strafen`. |
| F10 | 2 | `Fragen…spaete_meldung` | „Neue Heizung … Droht eine Strafe? Ja.“ § 23 Abs 2 und Z 19 erfassen nur Feuerungsanlagen, Blockheizkraftwerke und wesentliche Teile davon, etwa keine Wärmepumpe. | Frage auf einen neuen Heizkessel stellen. |
| F11 | 4 | `Strafen.strafrahmenCent` | Docstring „`versuch` ändert daran nichts“, im Zweig `.nein` entscheidet aber gerade `versuch`. `none` steht zudem für „keine Strafe“ und „unbekannt“. Ein Versuch bei den modellierten Unterlassungen ist kaum denkbar, das Modell prüft ihn nicht. | Docstring berichtigen. |
| F12 | 4 | `Maengel.lean`, „Geltungsbeginn“ | „Abs 2 bis 5 lauteten anders“: § 32 Abs 2 war in `LBG40020921` wortgleich. Nicht erwähnt ist, dass Abs 6 die Heizsaison-Regel nicht enthielt. | „Abs 3 bis 6 lauteten anders“. |
| F13 | 4 | `erstPrueferStehtNichtImWeg` | „§ 25 Abs 4 Satz 2 und 3“: Umgesetzt sind Satz 1 (Prüfberechtigte) und Satz 2 (Überwachungsstelle). | „Satz 1 und 2“. |
| F14 | 4 | `Maengel.lean`, „Reichweite“; `nachfrist_verkuerzt`; Befund in `Ueberpruefung.lean` | Die sinngemäße Geltung steht in § 47 Abs 2, nicht „Abs 1 bis 3“. „Ein Monat Nachfrist“ sind vier Wochen. „Vier statt drei Jahre“ belegt mit `LBG40020916`; unmittelbar davor galt `LBG40023129`. | Angleichen. |

## Die drei Befunde gegen den Text

* **12 kW:** § 35 Abs 1 „ab 12 kW“, § 51 Abs 1 Z 30 „mehr als 12 kW“: trifft zu (Ergänzung F9).
* **Verweise in Z 20:** § 25 Abs 5 ist die Energieberatung, die Veranlassung steht in Abs 4; § 26 hat keinen Abs 5; § 27 Abs 4 betrifft die Beurteilung der Grenzwerte: trifft zu. `.offen` für die umfassende Überprüfung bis 400 kW ist vertretbar.
* **Fenster in § 28 Abs 1:** Wortlaut gestört wie zitiert; die Einteilung in `ja`, `offen`, `nein` ist vertretbar.

## Grenztage aus Schritt 1 (ohne Kenntnis der Umsetzung)

| Regel | letzter Tag | Tag danach | freier Tag, Monatsende | vor dem 29. 9. 2021 | Modell |
|---|---|---|---|---|---|
| Sanierung § 32 Abs 1, Feststellung 4. 1. 2027 | 1. 3. 2027 | 2. 3. zu spät | Verschiebung offen | altes Recht | gleich |
| Behördenfrist Abs 5a, Einlangen 4. 1. 2027 | 29. 3. (Ostermontag) | 30. 3. offen, 31. 3. fällig | wie links | gab es nicht | gleich |
| dieselbe mit 28 Tagen Nachfrist | 1. 3. | 2. 3. | | | gleich |
| Meldung und Erstprüfung, Inbetriebnahme 8. 3. 2027 | 5. 4. | 6. 4. | 4. 4. 2027: 2. 5. Sonntag, 3. 5. offen | offen | gleich |
| Fenster § 27, Zeitpunkt 15. 6. 2027 | 15. 3. bis 15. 7. | 14. 3. und 16. 7. außerhalb | Monatsletzte: beide Zählweisen | 1 bzw. 3 Jahre alte Fenster, maßgeblich auch für den Prüftag | F1 |
| Fenster § 28, Zeitpunkt 15. 6. 2027 | sicher 15. 5. bis 15. 7. | vor 15. 3. und nach 15. 9. nein | wie oben | alt | F1 |
| Behebungsfrist § 51 Z 27, Frist 1. 3. 2027 | 1. 3. | 2. 3. | offen | altes Recht | gleich; ohne Frist F8 |

Ebenfalls gleich: Gas unter 26 kW vier Jahre, ab 26 kW zwei, ab 50 kW ein Jahr; 1 MW und 20 MW drei Jahre; 250 Stunden ausgenommen, 251 nicht; außerordentliche Überprüfung 56 Tage; Nachfrist 28 Tage.

## Prüfblatt

Nachgelesen: §§ 1–4, 29, 33–34, 54.

* §§ 29 und 54: „keine Folge“ trifft zu.
* §§ 1–4: nicht ganz folgenlos (§ 2 Abs 1 Z 6, F9); § 2 Abs 2 und 3 sind im Kopf von `Maengel` als Annahme genannt.
* §§ 33–34: für die modellierten Regeln folgenlos. Nebenbei: § 33 Abs 3 Z 3 sagt „weniger als 250 Stunden“, § 25 Abs 2 Z 1 „nicht mehr als 250“.
* Überholt oder unzutreffend: „Alle Funktionen geben vor dem 29.9.2021 offen oder none“ (F2); „Einzelraumheizgeräte … im Modul genannt“ (F4); § 47 „nicht modelliert“ (`Maengel` bildet die angemessene Frist inzwischen ab).

## Erledigung

| Nr. | Was geschah |
|---|---|
| F1 | Behoben: beide Fensterfunktionen geben auch bei einem Tag vor dem 29. September 2021 `.offen`; Grenzbeispiele. |
| F2 | Behoben: `erstUmfassend`, `ueberwachungsstelle`, `benuetzungsverbot` und `hoechstfrist` haben ein Datum; die Köpfe nennen die Funktionen ohne Datum. |
| F3 | Behoben: Die Antwort zu `erneuern` nennt zuerst die acht Wochen und den Bescheid. |
| F4 | Behoben: eigener Konstruktor für Einzelraumheizgeräte, Ergebnistyp `Abstand` mit „keine wiederkehrende Prüfung“. |
| F5 | Behoben: Gefahr in Verzug vor Fristablauf ist `.offen`; der Parameter heißt `rechtzeitigBehoben`. |
| F6 | Behoben: Mangelart, Leistung und BHKW sind Eingaben ohne Voreinstellung; ab 100 kW bei Grenzwertüberschreitungen `.offen`. |
| F7 | Behoben: sonstiger Mangel ohne besondere Gründe ist `.offen`. |
| F8 | Behoben: ohne gesetzte Frist `.offen`. |
| F9 | Behoben: § 2 Abs 1 Z 6 steht beim Befund zu den 12 kW. |
| F10 | Behoben: Die Frage nennt einen Gaskessel. |
| F11 | Behoben: Parameter `versuchLiegtVor`, Docstring berichtigt. |
| F12 | Behoben, mit „Abs 3 bis 5 lauteten anders“; Abs 6 ist eigens genannt. |
| F13 | Behoben: „Satz 1 und 2“. |
| F14 | Behoben: § 47 Abs 2, „Vier Wochen“, `LBG40023129` als unmittelbare Vorfassung. |

Der Hinweis zu § 33 Abs 3 Z 3 („weniger als 250 Stunden“) steht bei den Wortlautfragen in `Ueberpruefung.lean`.
