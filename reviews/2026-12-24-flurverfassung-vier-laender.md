# Review: Flurverfassung (Kärnten, Oö., Burgenland, Vorarlberg), 24. Dezember 2026
Klassen: 1 falsche Aussage, 2 fehlende Regel/Lesart, 3 zu weit formuliert, 4 Stil. Pfade unter `AustrianLawLean/`. Keine Rechtsauskunft.

## F1 (1) OoeFLG/Verfahren.lean:63-65: „Anders als in Kärnten“ bei der Wahl
Modell: In Oö. entscheide eine Stichwahl, „nicht das Los oder der Obmann“, anders als in Kärnten. K-FLG § 11 Abs 2 lit d (LKT12000559): „Bei Stimmengleichheit sind Stichwahlen durchzuführen; ergeben auch diese keine Mehrheit, so entscheidet das Los.“ Oö. § 8 Abs 5 lit c (LOO12001975): „Ergibt auch die Stichwahl keinen Ausschlag, so entscheidet das Los“. Beide regeln dasselbe.

## F2 (1) BgldFLG/Verfahren.lean:73-74, Flurverfassung/Zustimmung.lean:13, site/befunde.md:626: „Köpfe statt Parteien“
Modell: Ein Miteigentümer mit drei Köpfen zähle im Bgld. als drei, in Oö. als eine Partei. § 26 Abs 1 lit e (LBG40015841): „mindestens zwei Drittel der nach Köpfen gerechneten Parteien“. Gezählt werden Parteien, je nach Kopf. Eine Vervielfachung steht nirgends; der behauptete Unterschied zu Oö. ist nicht belegt.

## F3 (1) OoeFLG/Verfahren.lean:23-24, Flurverfassung/Umlage.lean:12,45: Oö. § 16 Abs 2 als Kostenumlage
§ 16 Abs 2 (LOO12001983) regelt nur Land: „Der Grund für gemeinsame Anlagen ist von den Parteien im Verhältnis der Werte ihrer Grundabfindungen aufzubringen“. Die Kosten regelt § 17 Abs 1 (LOO12001984), nicht modelliert und nicht genannt: „nach Maßgabe des Wertes ihrer Grundabfindungen und des sonstigen Vorteiles“. `umlageCent` (nur Wert) rechnet diese Regel nicht. Ebenso Vbg § 15 Abs 2 (LVB40007694, VbgFLG/Verfahren.lean:24): Grundaufbringung nach „Abfindungsansprüche“, keine Kostenumlage; Umlage.lean nennt Vbg und Bgld nicht.

## F4 (1) site/befunde.md:626: „Die Umlage nach dem Wert ist überall gleich“
Bgld § 41 Abs 1 (LBG12001440): Kosten „im Verhältnis der Vorteile“; § 104 Abs 1 (LBG40009673): „bei Regelungsverfahren nach der Größe der Anteils-, Nutzungs- oder Bezugsrechte“; Oö. § 17 Abs 1: Wert und Vorteil; Vbg § 104 Abs 2 (LVB40007749, Verfahrenskosten): „nach der Beteiligung und nach dem Verhältnis des erzielten oder erwarteten Vorteiles“.

## F5 (1) VbgFLG/Verfahren.lean:90,123: Frist am 43. Tag „nicht mehr“
§ 16b Abs 2 (LVB40045093): „innerhalb von sechs Wochen ab Zustellung“. Das Modell rechnet `tage ≤ 42` und gibt ab Tag 43 `false`/`.nein`, ohne Kalender. Fällt Tag 42 auf Samstag, Sonn- oder Feiertag, kann die Frist nach § 33 Abs 2 AVG später enden (ob das AVG gilt, ist nicht geprüft). AGENTS.md: „Fristen nie von Hand rechnen“. Ab Tag 43 `offen` oder Fristende-Baustein.

## F6 (2) VbgFLG/Verfahren.lean:85: Ausscheidung fehlt
§ 40 Abs 3 (LVB40007708): Die Drittel gelten „im Falle der beantragten Auflösung“; „Im Falle der beantragten Ausscheidung einzelner Mitglieder der Agrargemeinschaft genügt der Antrag der die Ausscheidung begehrenden Mitglieder.“ `einzelteilungZustimmung 1 6 false = false` sagt ohne Parameter „nein“; „Nicht modelliert“ nennt den Fall nicht.

## F7 (2) BgldFLG/Verfahren.lean:107-116: Ausnahme unter 15 Mitgliedern fehlt
§ 50 Abs 4 (LBG40024525): „Von der Wahl des Ausschusses kann abgesehen werden, wenn die Agrargemeinschaft weniger als 15 Mitglieder umfaßt; in diesem Fall nimmt der Obmann auch die Aufgabe des Ausschusses wahr.“ Modell: `some 5` auch für 10 Mitglieder. Zeile 83 nennt „§ 50 Abs 3 bis 7“, § 50 hat nur vier Absätze; die Neuwahl steht in Abs 2.

## F8 (2) KtnFLG/Verfahren.lean:64,71-84: § 22 Abs 1 und § 31 fehlen
§ 22 Abs 1 (LKT12000570): Kosten der gemeinsamen Maßnahmen „je nach dem Wert ihrer Grundabfindungen und den anderen Vorteilen“. Das ist die besondere Regel neben § 115 Abs 2 (Kosten nach § 114 und AgrVG); genannt ist nur § 22 Abs 2. § 115 Abs 2 steht zudem unter „wenn nicht anderes vereinbart worden ist“, die Funktion hat dafür keine Eingabe. § 31 Abs 1 Z 5 (LKT40009035, Zwei-Drittel-Quorum) ist weder modelliert noch als nicht modelliert genannt.

## F9 (2) Flurverfassung/UVP.lean:60-66: Vbg-Änderungen und Erweiterungen
Vbg § 16a Abs 2 letzter Satz (LVB40045101): UVP „auch bei Änderungen oder Erweiterungen eines solchen bereits erlassenen, durchgeführten oder in der Durchführungsphase befindlichen Plans“. Weder modelliert noch als nicht modelliert genannt. Kein Modul wendet den Baustein für Vbg oder Bgld mit Datum an, obwohl beide Köpfe die Schwellen dort verorten.

## F10 (3) Fragen/Flurverfassung.lean:54-55: „Genügt … allein für die vorläufige Übernahme?“ – „Ja“
Berechnet ist nur das Quorum lit d. § 22 Abs 1 lit a bis c (LVB40007761) verlangt zusätzlich Erforderlichkeit, rechtskräftigen Besitzstandsausweis/Bewertungsplan und Bewirtschaftbarkeit. Frage auf das Zustimmungserfordernis einschränken.

## F11 (3) Fragen/Flurverfassung.lean:47-49: Teilung mit vier von sechs Anteilen
§ 62 Abs 1 (LBG12001456) gilt nur für „§ 60 lit. a und c“; Sonderteilung (Abs 2) läuft anders. § 61 Abs 1 (LBG12001455): „Eine Teilung ist nur zulässig, wenn“. Frage und Antwort nennen beides nicht.

## F12 (3) BgldFLG/Verfahren.lean:39,110: „die Stufen gelten ab dem 2. März 2022“
2. März 2022 ist das RIS-„ab“ der Fassung des ganzen § 50. § 109 Abs 5 (LBG40024526): „§ 50 Abs. 2 … in der Fassung des Gesetzes LGBl. Nr. 83/2020 treten mit 1. Jänner 2021 in Kraft“. `none` ist vorsichtig, die Begründung zu eng.

## F13 (3) OoeFLG/Verfahren.lean:51: „unterscheidet sich um ein Mitglied“
Gilt nur bei gerader Zahl; bei neun Mitgliedern verlangen beide fünf.

## F14 (3) Flurverfassung/UVP.lean:10-12: kein wörtliches Zitat für Kärnten
„Beide Gesetze: … 30 Hektar … 20 Hektar“. K-FLG § 20a Abs 2 (LKT40009031) schreibt „30 ha“ und „20 ha“. Zeile 12: Bgld Z 4 (Strukturelemente) fehlt neben Z 3.

## F15 (4) Stichstimme ohne Stimme (KtnFLG:108, OoeFLG, BgldFLG)
`vorstandBeschlossen 0 0 true = true`, obwohl die Obmannstimme in `ja` mitzählen soll (unmögliche Eingabe). Hat der Obmann nicht gestimmt, sagt `false` „nein“, wo der Text schweigt (Kärnten, Oö.). BgldFLG:50 „Das Modell zählt [Enthaltungen] in `nein`“: tatsächlich muss das der Aufrufer tun.

## Geprüft und richtig
Quoren Ktn § 11 (Drittel, Hälfte), Oö. § 9 Abs 3, Bgld § 9 Abs 4; Schweigen als Zustimmung (Oö., Bgld); 2/3 nach Fläche; 2/3 und 1/4 der Anteile (§ 62, § 81); Stufen 5/7/9/11; UVP-Schwellen 30 ha/20 ha und 42 Tage Auflage (Ktn). Datumsfunktionen geben am Vortag `offen`/`none`; „ab“-Daten (§§ 11, 20a, 20b, 115; Oö. 9, 22; Bgld 9, 26, 50, 62, 81; Vbg 15, 16b, 22, 40) stimmen mit dem lokalen RIS-Zwischenspeicher überein. Die „…“-Zitate finden sich im Normtext (Ausnahme F14). Rechtsprechungsabfragen nicht nachgeprüft.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Wahl in Oberösterreich und Kärnten gleich dargestellt (Stichwahl, dann Los). |
| F2 | Behaupteter Unterschied Köpfe/Parteien aus Befunden und Köpfen gestrichen. |
| F3, F4 | Umlage-Baustein nur für Kärnten § 115 Abs 2 und den Grund nach Oö. § 16 Abs 2; Befund eingeschränkt. |
| F5 | Frist nach § 16b Abs 2 Vbg. über `Grundlagen/Fristende`; das Ende ist nach § 33 Abs 2 AVG verschoben (anwendbar nach § 1 Agrarverfahrensgesetz; berichtigt nach dem Review zum PR). |
| F6 bis F9 | Unter „Nicht modelliert“ ergänzt. |
| F10, F11 | Fragen auf das Quorum eingeschränkt. |
| F12 | Fassung des § 50 Abs 2 ab 1. Jänner 2021 (§ 109 Abs 5). |
| F13, F14 | Text berichtigt. |
| F15 | Stichstimme gibt ohne abgegebene Stimme oder ohne bekannte Stimme des Obmannes `none`. |

## Zweiter Durchgang: Lektüre je Gesetz

Je Gesetz las ein eigener Agent den Gesetzestext gegen das Modell, mit eigenen Antworten vor dem Lesen des Modells. Kein
berechnetes Quorum war falsch. Gefunden und behoben: falsche Satzangabe zu § 20b Abs 4 K-FLG; unzutreffende Aussage zum
Quorum des § 31 K-FLG; § 41 Abs 1 Bgld. FLG als allgemeine Kostenregel dargestellt (er gilt für die Waldzusammenlegung);
widersprüchliche Angaben zu den gelesenen Übergangsbestimmungen; Umlage-Baustein fälschlich für Burgenland und Vorarlberg
genannt; unmögliche Eingaben (null Parteien, mehr Zustimmende als Beteiligte) erfüllen kein Quorum mehr; fehlende Lesarten
(Enthaltungen, Miteigentum, gemischte Grundstücke) und fehlende Einträge unter „Nicht modelliert“.

## Dritter Durchgang: Sätze und Prosa

Ein weiterer Agent prüfte nur die Sätze und die Prosa. Gefunden und behoben: zu weite Aussagen zur offenen UVP-Wertung,
falsche Funktionsnamen in den Köpfen der Bausteine, Befunde über ein beliebiges Datum mit Beweis nur für 2014
(`ausFassung_vor`, `ausFassung_am` jetzt allgemein), Befunde aus Einzelbeispielen ohne „zum Beispiel“, ein Befund ohne Satz
(Stimmenthaltung), unvollständige Fragen und doppelte Satznamen.

## Nachtrag: frühere Fassungen und Rechtsprechung (24. Dezember 2026)

Geändert sind nur Prosa in den vier Dateiköpfen und zwei Doc-Kommentare (Vergleich mit den auf der RIS-Webseite gespeicherten
früheren Fassungen, weitere Suche nach Entscheidungen). Ein frischer KI-Agent hat die neuen Sätze gegen die gespeicherten Seiten
geprüft. Funde: falscher Zeitraum und falsche Entscheidungsart bei den LVwG-Burgenland-Texten; ein veralteter Satz unter „Nicht
modelliert“ (Kärnten); zwei Doc-Kommentare mit überholter Begründung; ein zu allgemeiner Satz (Oberösterreich).

### Erledigung

Alle behoben. Kein Ergebnis einer Funktion ist geändert.

## Nachprüfung der späten Korrekturen (24. Dezember 2026)

Ein frischer KI-Agent hat die nach dem dritten Durchgang geänderten Definitionen, Sätze, Fragen und die Angaben zur Suche beim
Verwaltungsgerichtshof gegen die Gesetzestexte und die RIS-Seiten geprüft. Keine Funde der Klassen 1 und 2.

| Fund (Klasse) | Erledigung |
|---|---|
| `antragInFristAm`: maßgeblicher Tag des Antrags nicht genannt (3) | im Docstring genannt |
| `antragInFristAm`: Antrag vor der Zustellung ergibt `ja` (3) | im Docstring als Lesart ausgewiesen |
| `UVP.lean`: Befund zu `uvp_offen` allgemeiner als der Satz (3) | auf das Beispiel eingeschränkt |
| `VbgFLG/Verfahren.lean`: Satzbau am Quorum, Aufzählung der freien Tage (4) | berichtigt |
| `UVP.lean`: „nicht angeschlossen“ missverständlich (4) | berichtigt |
| `ausschussBeschlossen`: „der Text schweigt“ (4) | berichtigt |
| `OoeFLG/Verfahren.lean`: „die drei ältesten“ (4) | berichtigt |
| Frage zum Burgenland mit Stichtag 1. Jänner 2027 (4) | belassen: die Fassung vom 24. Dezember 2026 gilt an diesem Tag nach dem Modell fort |

## Schlussprüfung (24. Dezember 2026)

Ein weiterer KI-Agent hat die Definitionen, Sätze und Köpfe noch einmal gegen die Gesetzestexte gelesen. Kein Quorum, keine
Schwelle und keine Frist war falsch; die Funktionen sind unverändert.

| Fund (Klasse) | Erledigung |
|---|---|
| Kärnten: § 11 Abs 2 lit c (Miteigentümer haben gemeinsam eine Stimme) nicht genannt (2) | als Lesart und unter „Nicht modelliert“ ergänzt |
| Kärnten, Oberösterreich: Enthaltungen als Lesart ohne Satz, der den Unterschied zeigt (2) | `enthaltung_unterschied_ktn`, `enthaltung_unterschied_ooe` |
| Oberösterreich: § 107 Abs 3 bis 7 nur überflogen (2) | gelesen; die Altfälle nach Abs 3 und 4 sind als nicht modelliert genannt |
| Burgenland: § 50 Abs 4 zu streng wiedergegeben („kein Ausschuss“ statt „kann abgesehen werden“) (3) | berichtigt |
| Burgenland: § 17 Abs 2 nicht genannt; Umlage-Baustein und Befund ungenau dazu, wo Wert und wo Vorteil zählt (3) | berichtigt |
| Vorarlberg: Doc-Kommentar nennt einen Parameter, den es nicht gibt (4) | berichtigt |
