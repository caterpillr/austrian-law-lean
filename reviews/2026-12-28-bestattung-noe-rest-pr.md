# Review vor dem PR: NÖ Bestattungsgesetz 2007, Rest (28. Dezember 2026)

Unabhängige Gegenprüfung nach `semantische-pruefung`. Umfang: `NOeBestG/Totenbeschau.lean`, `Ueberfuehrung.lean`,
`Anlagen.lean`, `Grabstellen.lean`, `Gebuehren.lean`, `Fragen/BestattungNoeRest.lean`, Kopfänderungen in `Grab.lean` und
`Bestimmung.lean`. Zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit dem Modell; die früheren Reviews erst
danach gelesen. Ohne `lake`. Gegen die zwischengespeicherten Fassungen (heute, 1. 3. 2015, 1. 6. 2019) und die gespeicherten
Entscheidungen; zusätzlich eine Abfrage von § 211 BAO.

Klasse 1: falsches Ergebnis oder falsche Behauptung. Klasse 2: zu sicher oder fehlende Bedingung. Klasse 3: Text und
Genauigkeit. Klasse 4: Stil. Klasse 1: keine Funde.

| Nr | Kl. | Datei, Deklaration | Befund | Vorschlag |
|---|---|---|---|---|
| 1 | 2 | `Gebuehren.verlaengerungRechtzeitig`, Satz `schuld_faelle` | Zahlung am Donnerstag, 2. 1. 2031, bei Ende 2030 ergibt `.nein`. Die Gebühr ist eine Gemeindeabgabe; nach § 211 Abs 2 BAO (`NOR40274683`) bleibt bei Überweisung die Verspätung „ohne Rechtsfolgen“, wenn die Gutschrift „innerhalb von drei Tagen nach Ablauf der zur Entrichtung einer Abgabe zustehenden Frist“ erfolgt (freie Tage zählen nicht). Außerdem nimmt die Funktion die Verschiebung nach § 33 Abs 2 AVG, obwohl der Kopf von `Grab.lean` für diese Gebühren § 108 Abs 3 BAO nennt (am 31. Dezember gleiches Ergebnis). | Nach Fristende bis zum dritten Werktag `offen` (oder Eingabe Überweisung bzw. Barzahlung); `rechtzeitigMitOderOhneVerschiebungBao`. `Grab.verlaengert` (Bestand) bei Gelegenheit ebenso prüfen. |
| 2 | 2 | `Anlagen.bewilligungZuErteilen`, `Fragen.frage_befristete_pacht` (zweite Konjunktion) | „Ist die Bewilligung zu erteilen?“ ergibt `.ja` für Friedhof, Naturbestattungsanlage und Krematorium ohne Rücksicht darauf, wer beantragt. § 20 Abs 2 („können errichtet und betrieben werden von“ Gemeinden, Verbänden, anerkannten Kirchen) und § 20a Abs 2 schließen Private aus; `betreiberZulaessig` steht getrennt daneben. Gegenbeispiel: Privatperson mit Eigentum will eine Naturbestattungsanlage, Ergebnis `.ja`. | `Betreiber` als Eingabe (`betreiberZulaessig = some false` führt zu `.nein`), oder Docstring und Kopf: nur die Voraussetzungen des § 21 Abs 2 und 4, der Betreiberkreis ist vorausgesetzt. |
| 3 | 2 | `Gebuehren.rueckerstattungAnspruch`, `Fragen.frage_rueckerstattung` | Das Benützungsrecht erlischt nach § 29 Abs 1 Z 2 nur „durch schriftlichen Verzicht“. Die Schriftform fehlt als Eingabe, in der Frage und in der Antwort: Ein mündlicher Verzicht ergibt `some true` bzw. „Ja“. | Eingabe `schriftlich` (§ 29 Abs 1 Z 2); Frage „Sie verzichten schriftlich …“. |
| 4 | 2 | `Grabstellen.belegung`, `Belegung.zulaessig` | § 31 Abs 2 sagt „nur bis zur Höchstbelagszahl zulässig“: eine notwendige Bedingung. `belegt < hoechst` ergibt trotzdem „zulässig“, ohne Anspruch oder Gestattung (§ 27 Abs 3, bei mehreren Berechtigten Zustimmung aller) und ohne Anzeige (§ 31 Abs 1). | Konstruktor und Docstring auf den Höchstbelag beschränken (`hoechstbelagNichtEntgegen`) und § 27 Abs 3 als Annahme nennen. |
| 5 | 3 | `Fragen.frage_garten_erdgrab` | „einen Angehörigen darin beisetzen“: Für die Urne ist die Antwort „Nein … nur … Gruft“ falsch; sie darf mit Bewilligung der Gemeinde außerhalb eines Friedhofs beigesetzt werden (§ 17 Abs 2). Belegt ist nur der Fall der Leiche (§ 15). | „… und die Leiche eines Angehörigen darin beisetzen?“; Hinweis auf § 17 Abs 2 für die Urne. |
| 6 | 3 | `Fragen.frage_obduktion_muendlich` | „Schriftlich können es die nahen Angehörigen stellen, wenn das Kind der nächste vorhandene ist.“ Der Satz ergibt keinen Sinn. | „Schriftlich kann das Kind es stellen, wenn kein vorrangiger Angehöriger vorhanden ist; sonst ist das offen.“ |
| 7 | 3 | `Totenbeschau.darfBeschauen`, Kopf „Lesarten“ | Dass die Fortbildung nach § 4 Abs 4 Satz 2 auch die Berufung nach Abs 3 ersetzt, ist eine Lesart. Ebenso vertretbar: „überdies“ erweitert nur die Qualifikation nach Satz 1 (Abs 5 und 6 sprechen von bestellten bzw. beauftragten Ärzten). Unter „Lesarten“ fehlt sie. | Als Lesart mit Gegenlesart nennen oder den Fall ohne Bestellung `offen` lassen. |
| 8 | 3 | `Grabstellen.denkmalEigentum`, Parameter `uebertragen` | Ohne Zeitpunkt: Eine Übertragung nach Ablauf der Kundmachungsfrist ergäbe `.neueBerechtigtePerson`, obwohl das Eigentum nach § 29 Abs 4 schon auf die Gemeinde übergegangen ist. | Docstring: „innerhalb der Frist des Abs 3 nachweislich übertragen“. |
| 9 | 3 | `Anlagen`, Kopf „Rechtsprechung“ und „Geltungsbeginn“ | (a) Der Satz zum befristeten Recht in LVwG-AV-1194/001-2020 steht in der Begründung einer Entscheidung, die eine Zurückweisung nach § 13 Abs 3 AVG wegen eines unklaren Verbesserungsauftrags behoben hat; das sagt der Kopf nicht. (b) Die alten Rechte nach § 44 Abs 1 werden nur für `bewilligungZuErteilen` erwähnt, `betreiberZulaessig` kann für einen solchen Altbetreiber `some false` geben, ohne darauf hinzuweisen. | (a) „in der Begründung der Behebung eines Zurückweisungsbescheids“. (b) `betreiberZulaessig` mitnennen. |
| 10 | 4 | `Fragen.frage_eigenleistung` | „Für die Gebühr gibt es laut Landesverwaltungsgericht keine Grundlage dafür“ ist verrutscht. | „Nein. Für eine Minderung der Gebühr gibt es laut Landesverwaltungsgericht keine Rechtsgrundlage; …“ |
| 11 | 4 | Kopf `Gebuehren` | Das Zitat-Referat zu § 38 Abs 1 lässt bei der Verlängerung „sofern eine anschließende Verlängerung … erfolgt“ weg (steht nur am Konstruktor `endeBenuetzungsdauer`). „Einäscherungs- und Enterdigungsgebühr außer der Art“ ist unverständlich. | Bedingung ergänzen; „außer als Gebührenart“. |
| 12 | 4 | `Totenbeschau.niederschriftAn`, Kopf; `Ueberfuehrung.privatUntersagen`; Kopf `Grab` | `niederschriftAn` gibt für die „anordnende Behörde“ den Wert `anordnendeKoerperschaft` zurück; § 10 Abs 5 fehlt unter „Nicht modelliert“. Docstring `privatUntersagen` sagt „`true`: zu untersagen“, der Typ ist `Wertung`. `Grab.lean` führt § 19 Abs 7 als nicht modelliert, `nurBestattungsunternehmen` setzt ihn um (Bestand). | Docstrings anpassen. |

## Geprüft ohne Befund

* Grenzen: acht Grabstellen (§ 21 Abs 4), Verlängerungsgebühr gleich Grabstellengebühr, doppeltes Jahreserfordernis,
  „spätestens am Tag der Überführung“, vier Wochen (30./31. 3. 2026), vier Monate (2./3. 7. 2026), Wochenende und Feiertag
  (15./17./18. 8. 2026), Monatserster nach dem Anschlag, Rundung in `pauschaleEuro`.
* § 2, § 3, § 6 Abs 3 bis 6, § 7 Abs 3, § 9, § 13, § 17 Abs 4, § 18 Abs 1 bis 3, §§ 22, 22a, 23 bis 26.
* Die Antworten zu Krankenhaus, Hausaufbahrung, Überführung, Urne, Sperre, Grabstein und Verlängerungsgebühr nennen
  (in Frage oder Antwort) Niederösterreich und sagen nicht mehr als die Sätze (beim Grabstein ohne Übertragung an eine neue
  berechtigte Person).
* Rechtsprechung: VwGH Ro 2023/11/0017 Rz 29, 39, 48, 49; LVwG-AV-169/001-2022, AV-1073/001-2018.

## Prüfblatt

* Stichprobe „keine Wirkung“: § 1 (Abs 2 und 3), § 14 (Einsargung: Gebot ohne Rechenregel, Strafe in `Strafen`), § 41.
  Kein Ergebnis berührt.
* Wiederholte Abfrage: Volltext "NÖ Bestattungsgesetz", Vfgh: 0 Treffer, wie im Prüfblatt.
* Die frühere Notiz zu § 42 Abs 4 („LGBl. Nr. 104/2024“ gegenüber 104/2025 im Kopf des Gesetzes) ist weiter nicht
  weiterverfolgt (AGENTS.md 8a); nicht Teil des Modells.

## Erledigung

| Nr | Was geschah |
|---|---|
| 1 | Behoben: `verlaengerungRechtzeitig` rechnet mit § 108 Abs 3 BAO; bis zum Ende der Dreitagesfrist des § 211 Abs 2 BAO (`nachfristEnde`) ist das Ergebnis `offen`, Beispiele in `schuld_faelle`. `Grab.verlaengert` (Bestand) bleibt unverändert. |
| 2 | Behoben im Text: Der Betreiberkreis ist als Voraussetzung von `bewilligungZuErteilen` und in `frage_befristete_pacht` genannt; `betreiberZulaessig` prüft ihn getrennt. |
| 3 | Behoben: Eingabe `schriftlich` in `rueckerstattungAnspruch`, Frage mit schriftlichem Verzicht. |
| 4 | Behoben: Konstruktor `hoechstbelagNichtEntgegen`, § 27 Abs 3 und § 31 Abs 1 als nicht geprüft genannt. |
| 5, 6, 8 bis 12 | Texte wie vorgeschlagen angepasst. |
| 7 | Als Lesart mit Gegenlesart in den Kopf von `Totenbeschau` aufgenommen. |
