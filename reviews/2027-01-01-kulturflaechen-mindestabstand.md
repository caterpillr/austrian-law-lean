# Review 2027-01-01: Bgld. Mindestabstände und K-KFSchG (Pflanzabstand, Genehmigung, Fragen)

**Ergebnis: noch nicht abnehmen.** Drei Funde der Klasse 1, zwölf der Klasse 2, vier der Klasse 3.
Die Zahlen und Grenzen der Tabellen stimmen. Fehler liegen in der Verknüpfung der Voraussetzungen (§ 7 und § 2 K-KFSchG),
in der Behandlung von „gilt nicht“ (Bgld. § 6) und in Angaben der Modulköpfe über Modelliertes.
Geprüft nur gegen die Gesetzestexte und Rechtssätze im Themenordner; kein Lean-Bau, kein RIS-Abruf.
Kurzpfade: P = BgldMindestabstaende/Pflanzabstand.lean, G = KrntKFSchG/Genehmigung.lean, F = Fragen/FeldschutzBoden.lean.

## Klasse 1
1. **G:202-203 `zulaessigNach7`.** § 7: „… wenn seit der Aufforstung oder Anlegung von Kulturen nach § 2 Abs 2 lit b zehn Jahre verstrichen sind oder im Falle der Naturverjüngung eine Überschirmung von fünf Zehnteln der Grundfläche eingetreten ist.“
   Code: beide Bedingungen gelten für jeden Fall (`und`). Folge: Aufforstung mit 5/10 Überschirmung wird gesperrt; Naturverjüngung ohne 5/10 wird nach zehn Jahren gesperrt. Beides ist falsch. Auch Docstring G:197-198 und Befund G:60 („unabhängig von den Jahren“, `ueberschirmung_5` ohne Art).
   Fix: Art (`Umwandlung`) als Eingabe; Jahresfrist nur bei Aufforstung/lit b, Überschirmung nur bei Naturverjüngung; Sätze für beide Gegenfälle.
2. **G:154-157 `genehmigungspflicht`.** § 2 Abs 1: „… die an landwirtschaftlichen Kulturflächen anderer Eigentümer oder Nutzungsberechtigter angrenzen …“
   Code: die Voraussetzung „anderer Eigentümer oder Nutzungsberechtigter“ fehlt (keine Eingabe, keine Annahme); auch die eigene Nachbarfläche löst `ja` aus.
   Fix: Eingabe `andererEigentuemerOderNutzer : Wertung`, Gegenbeispiel `nein`.
3. **P:265-270 `verstoss` mit P:255-261 und P:185-190.** § 6 Abs 2: „Die Bestimmungen dieses Gesetzes gelten ferner nicht für Grenzbäume.“
   Code: `anwendung ja p`, `zaun nein …` und `unter nein` liefern `nichtGeregelt`, `verstoss` macht daraus `offen`; `auftrag` hält bei einem Grenzbaum also einen Auftrag für möglich-offen. Hier schweigt der Text nicht.
   Fix: ‚gilt nicht‘ (§ 6, Voraussetzung `nein`) von der Lücke (Apfel auf Sämling) trennen; für den ersten Fall `verstoss = nein`.

## Klasse 2
4. **P:236-237 `zaunFahrweg`.** § 5 Abs 2: „Umzäunungen nach Abs. 1 entlang von Fahrwegen dürfen nur in einer Entfernung von mindestens 3 m von der Fahrwegmitte errichtet werden.“
   Code verlangt `landw = ja`; am Fahrweg ist das Nachbargrundstück oft der Weg selbst, dann kommt `nichtGeregelt`. Ob „nach Abs. 1“ diese Bedingung mitnimmt, ist eine nicht ausgewiesene Lesart. Fix: als Lesart nennen, bei `landw = nein` `offen`; Befund P:51 und F:33-34 anpassen.
5. **P:56-57.** „Nach dem Jahrestag ist er nur noch `offen` …“ Falsch: `behoerdenfrist` ist danach nur bei freiem Tag oder 2020-Berührung offen; bei Jahrestag 1. 6. 2027 (Dienstag) ist der 2. 6. `nein`. Kein genannter Satz zeigt `offen`. Fix: Satz berichtigen.
6. **P:63, P:68, P:85.** (a) § 1 Abs 2 Satz 2 steht unter „Nicht modelliert“ mit „dieselben Zahlen“, ist aber modelliert und hat 1,5 m statt 1 m. (b) „§ 8 Abs 1 Nutzungsberechtigter … Eingabe“: `auftrag` hat keine solche Eingabe. (c) „Modelliert: …/p2/abs2“ (Umwandlung): es gibt keine Definition. Fix: Kopf berichtigen.
7. **G:97, G:103.** „Modelliert: …/p6“: keine Definition zur Vorschreibung (nur die Sperre nach § 7). „Modelliert: …/p10/abs3“ widerspricht G:62 „nicht gerechnet“. Fix: „Nicht modelliert“ mit Grund.
8. **P:303-305 und P:53.** Docstring „nur zulässig, wenn ein Grund … feststeht“; bewiesen ist nur `nein, nein → unzulaessig`. `ausnahme_gleich`/`ausnahme_offen` beweisen kein „nur“; § 6 nimmt zudem ganz aus. Fix: Allsatz beweisen oder Text kürzen.
9. **G:33-35, G:58-59, P:29, F:51.** § 7: „… zehn Jahre verstrichen sind …“; § 8 Abs 2: „… nicht innerhalb eines Jahres ab Beendigung … Kenntnis erhalten hat.“
   Beides wird wie eine Entscheidungsfrist gerechnet, samt Zuschlag von sechs Wochen (den nennt kein Kopf). Ob das COVID-19-VwBG diese Zeitabläufe erfasst, ist eine Lesart; F:51 sagt aber fest „verschiebt sich das Ende“. Fix: als Lesart mit Gegenlesart (rechnerischer Jahrestag) und Zuschlag ausweisen; Frage „kann sich verschieben“.
10. **F:17, F:33.** § 3 Abs 2: „Ein geringerer als der in §§ 1 und 2 Abs. 1 festgelegte Mindestpflanzabstand ist auf Antrag … zu bewilligen, wenn …“
    Beide „Nein“-Antworten nennen weder Bewilligung noch gleiche Person/Ehegatten (§ 5 Abs 1: „§ 3 ist sinngemäß anzuwenden.“) noch § 6. Fix: Annahme im Antworttext („ohne Ausnahme nach § 3“).
11. **P:241.** § 1 Abs 2: „Bei Spalieren und Spindeln hat jedoch der Mindestabstand zur Grenze von Fahrwegen 1,5 m zu betragen.“ Code wendet das nur auf Obst an; P:22 weist das nur für Abs 1 aus. Fix: Lesart auch für Abs 2 nennen.
12. **P:39-40.** „das Ergebnis ist für alle Zäune gleich“: § 5 Abs 1 regelt das Errichten, § 9 erstreckt nur „§§ 2, 3 und 8“ auf alte Weingartenkulturen, nicht § 5 auf alte Zäune. Der Rechtssatz X04 trägt nur ‚keine Ersitzung‘. Fix: Satz streichen.
13. **G:153.** Docstring: „… und das Gesetz gilt nicht (§ 3, Alm oder Wald)“; gemeint und gerechnet ist: es liegt keine Ausnahme nach § 3 vor. Fix: umformulieren.
14. **G:178-184 `genehmigung`.** § 5 Abs 1: „… ist die Genehmigung mit der Auflage zu erteilen, einen im allgemeinen fünf Meter breiten Streifen … freizuhalten.“ Code liefert bloß `ja`, gleich wie ohne Auflage; die Rechtsfolge ist unvollständig. Fix: Ergebnistyp `ohneAuflage | mitAuflage | offen`.
15. **P:170.** Z 2: „Äpfel auf stark wachsenden Unterlagen“. `apfel .samling` gilt als `nichtGeregelt`, obwohl die Zeilen nach Wuchsstärke ordnen und ein Sämling eine Wuchsstärke hat. Fix: `offen` (Wuchsstärke ist festzustellen) oder als Lesart ausweisen.

## Klasse 3
16. **F:48.** „am Jahrestag“ meint den zehnten; Daten (1. 6. 2016) nennen. F:51 „Ende Dezember 2026“: bewiesen ist der 1. 12. 2026.
17. **G:11, G:148.** „§ 2 Abs 1 bis 3“, das Dokument umfasst auch Abs 4; `kulturflaecheNach` nennt Abs 4, bildet ihn aber nicht ab (G:88 „abs1-4“).
18. **G:220.** `verwaltungsuebertretung offen …`: die Eingabe ist ‚Genehmigung fehlt‘, nicht ‚Genehmigungspflicht‘.
19. **P:219.** „Liegt der Abstand schon, gilt das ohnehin“ ist unverständlich; `bewilligt` meint: für diesen Abstand bewilligt.

## Geprüft und in Ordnung
- Bgld. § 1: alle Werte; Höhen 200/201, 300, 500/501; Grenze eingeschlossen; Lesart Birnen ausgewiesen. Q1: Nein.
- § 2: „mehr als 2 m“ streng (200/201), halbe Reihenentfernung (240: 120/119). Q2: Ja. § 5: 49/50 cm, 300 cm. Q3: Nein (siehe 10).
- § 7 Bgld. 1.090 Euro ab 2002; § 8 Abs 2 Tagesgrenzen; § 9 vor dem 9. 3. 1989.
- K-KFSchG: 30/31 m; Kurzumtrieb 30/31; Windschutz nur bei Baumreihe; § 3 Alm/Wald; Naturverjüngung 99/100 cm; Streifen 3 bis 30 m, Standard 5 m; 2.200 Euro ab 2014. Q4: Ja. Q5: Ja (siehe 9, 16).
- Zitierte Rechtsprechung (93/07/0128 X02/X04/X05, 90/18/0183, 2003/07/0120, 2005/07/0114, KLVwG-1111-1112/4/2014, 2002/07/0164 X01, 2002/07/0129 X02): Gericht, Zahl, ECLI, Inhalt passen (X04 siehe 12).
- Nicht prüfbar: 2002/07/0164 X04 (§§ 6, 7) und 99/07/0109 stehen im Index des Themenordners, ihr Wortlaut aber nicht in der Rechtssatzdatei; vor Abnahme von §§ 6/7 lesen.
- Dokumentnummern und Fassungsdaten stimmen mit dem Index des Themenordners überein.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (G, § 7 Verknüpfung) | behoben: `zulaessigNach7 (u : Umwandlung)`; Naturverjüngung nur über Überschirmung, übrige über zehn Jahre; Sätze `ueberschirmung_5`, `naturverjuengung_ohne_jahre` |
| 2 (G, anderer Eigentümer) | behoben: Eingabe `anderer`, Satz `genehmigung_nur_anderer` |
| 3 (P, Grenzbaum) | behoben: `verstossNachAusnahme` (Ausnahme ja → nein); `auftrag` nimmt die Ausnahme |
| 4 (P, Zaun Fahrweg) | Lesart, nicht geändert: „nach Abs. 1“ wird als Voraussetzung der Landwirtschaft gelesen; offen im PR |
| 5 (P, Frist Jahrestag) | behoben: Befund berichtigt |
| 6 (P, Kopf) | behoben: § 1 Abs 2, § 8 Abs 1 Nutzungsberechtigter, p2/abs2 |
| 7 (G, Kopf) | behoben: p6 und p10/abs3 als nicht modelliert |
| 8 (P, „nur zulässig“) | behoben: Docstring; Satz nur für beide Gründe nein |
| 9 (Frist 2020) | Lesart ausgewiesen (Annahmen, Befund); Gegenlesart genannt |
| 10 (Fragen § 3/§ 6) | behoben: Antworten nennen die Annahme |
| 11 (§ 1 Abs 2 Spalier) | nicht geändert: offen im PR (Lesart nur für Obst im Modell) |
| 12 (Zaun Ersitzung) | behoben: Satz gestrichen, Befund neu gefasst |
| 13 (G docstring) | behoben |
| 14 (Auflage) | behoben: `genehmigungOhneAuflage`, `genehmigungMitAuflage` |
| 15 (Apfel Sämling) | behoben: `offen` |
| 16 (Datum) | behoben: 1. Juni 2026, 1. Dezember 2026 |
| 17 (Abs 4) | behoben: Kopf nennt Abs 1 bis 4 |
| 18 (Parametername) | nicht geändert: Name `genehmigungFehlt` bleibt; offen im PR |
| 19 (Bewilligung-Satz) | behoben: Docstring |
