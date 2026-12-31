# Review: Stmk. DWG (20000057) und Bgld. ISG (20000608), Verfahren, Entgelt, Fragen StatistikDaten1 (30. 12. 2026)

Unabhängig: erst Gesetzestext und Deklarationsliste (Köpfe mitgelesen), dann Code. Kein Build, kein RIS; Werte aus den Definitionen nachgerechnet.

Step 1 answers: einig bei 2-/4-/8-Wochen-Tagen (1.12.26 → 15.12., 29.12., 26.1.27), 8+2 Wochen (9.2.27), 14-Tage-Grenze, Gewinnspanne EZB+5, 10 Jahre, 18.7.2043, 2 Jahre, 2 200 Euro; uneinig bei 3-Wochen-Mitteilung (Nr 2), Einnahmengrenze (Nr 3), „und“/„oder“ (Nr 1), Kulturbestände (Nr 4).

| Nr | Kl | Datei, Deklaration | Satz des Gesetzes | Fund → richtig wäre |
|---|---|---|---|---|
| 1 | 1 | BgldIWSG/Verfahren `bearbeitungsfristMitVerlaengerung` | § 12 Abs 6: „Bei umfangreichen **und** komplexen Anträgen“ | Docstring sagt „oder“, ein Parameter `umfangreich`: nur umfangreich ergibt 8 Wochen. → zwei Merkmale mit `und` (Stmk § 10 Abs 2 hat „oder“). |
| 2 | 1 | beide Verfahren, `verlaengerungsanzeigeRechtzeitig` bzw. Inline-`decide` | § 10 Abs 2 / § 12 Abs 6: „innerhalb von drei Wochen“ | Tag 21 wird nie verschoben: Einlangen 3.12.26, Mitteilung 25.12. (Tag 21 = 24.12., im Kalender frei) oder 6.12./28.12. (Tag 21 Sonntag) ergibt fest „verspätet“, obwohl das Gesetz zur Verschiebung schweigt. → `offen` wie bei den übrigen Enden; Beispiele anpassen. |
| 3 | 1 | beide Entgelt, `einnahmenObergrenze` | § 6 Abs 3 / § 14 Abs 6: Einnahmen dürfen Kosten „zuzüglich einer angemessenen Gewinnspanne nicht übersteigen“ | Einnahmen = Kosten (100000/100000) bei angesetzter Spanne 701 ergibt `false`, obwohl nichts überschritten ist. → Einnahmen gegen Kosten × (10000 + EZB + 500) prüfen; die angesetzte Spanne ist getrennt zu beurteilen. Beispiel und Kommentar falsch. |
| 4 | 1 | beide Entgelt, `ausnahmeAusschliesslichkeit`, `ausnahme_ohne_erforderlichkeit_*` | Stmk § 8 Abs 2: „Für die Digitalisierung von Kulturbeständen gilt Abs. 3.“; Bgld: „Dieser Absatz gilt nicht für die Digitalisierung“ | Kein Merkmal Kulturbestände: Ergebnis `nein` ohne Erforderlichkeit, obwohl Abs 3 das Recht „ungeachtet des Abs. 1“ zulässt; Satz „gibt es kein ausschließliches Recht“ zu weit. → Eingabe bzw. Annahme „keine Kulturbestände“. |
| 5 | 1 | Fragen `frage_stmk_sonntag` | § 10 Abs 1: „spätestens … innerhalb von vier Wochen“ | Antwort „offen“ zur Wahrung bis 3.1.27 ist falsch: 3.1. ist das früheste Ende, `rechtzeitig` = `ja`. Offen ist nur der 4.1. → Frage nach 4.1. oder nach dem Fristende. |
| 6 | 1 | BgldIWSG `feststellungsantragFrist` | § 20 Abs 1: „binnen weiterer zwei Wochen“ | Fällt Tag 56 auf einen Feiertag: Mitteilung 11.11.26, Tag 56 = 6.1.27, Modell fest `.am 20.1.`, 21.1. „nein“. Bei Verschiebung schon des 8-Wochen-Endes wäre es 21.1. → `offen` 20./21.1. |
| 7 | 2 | beide `bearbeitungsfristMitVerlaengerung` | § 12 Abs 6: „die im Abs. 3 genannte Frist“; § 10 Abs 2: „die Frist“ | Kein `vorrang`: Bei Frist der Zugangsregelungen werden trotzdem 4/8 Wochen geliefert. |
| 8 | 2 | BgldIWSG `bearbeitungsfrist` | § 12 Abs 2: nach Präzisierung „beginnt die Frist gemäß Abs. 3 nach Einlangen erneut zu laufen“ | Neubeginn weder im Docstring noch unter „Nicht modelliert“. |
| 9 | 2 | BgldIWSG `feststellungsantragFrist` | § 20 Abs 1: „Falls … nicht binnen acht Wochen … angeboten wird“ | Kein frühester Tag, keine Bedingung: `rechtzeitig` = `ja` schon am Tag der Mitteilung (verfrüht). |
| 10 | 2 | StmkDWG `rechtsschutzantragFrist`, BgldIWSG `rechtsschutzfrist`, `frage_bgld_rechtsschutz` | Stmk § 12 Abs 2: „Auf das Verfahren ist das [AVG] … anzuwenden“ | Stmk: Verschiebung beim Antrag `offen`, beim Bescheid fest, ohne Begründung der Lesart. Postlauf (§ 33 Abs 3 AVG) nirgends genannt; „am 16. Dezember nicht mehr rechtzeitig“ gilt höchstens für die Aufgabe an diesem Tag. → offenlegen, Bgld: AVG-Anwendung als Lesart. |
| 11 | 2 | beide `ausnahmeAusschliesslichkeit`, `frage_stmk_ausschliesslich` | „In die … Vereinbarung ist … eine Bestimmung aufzunehmen“ | Dass ohne Kündigungsklausel das Recht unzulässig ist, ist eine nicht markierte Lesart. „ist es zulässig“ übergeht Veröffentlichung (zwei Monate vorher) und Überprüfung. |
| 12 | 2 | beide `altvereinbarungAufgeloest` | „Am 17. Juli 2013 bestehende …, die nicht unter die Ausnahmen … fallen, enden mit Vertragsablauf bzw. …“ | Nur ein Tag als Eingabe: `true` auch für spätere oder ausgenommene Verträge; `false` trotz Vertragsablauf. → Merkmale oder Name/Annahme („nur Höchstendtag“). |
| 13 | 2 | StmkDWG `ueberpruefungImJahr`; BgldIWSG/Entgelt | „im elften Jahr und danach gegebenenfalls alle sieben Jahre“ | Nur Jahr 11 (18, 25 … fehlen, nicht als Lücke genannt); Bgld ohne Funktion. |
| 14 | 2 | `kulturdigitalisierungImAllgemeinen`, `befreiungHoechstensZweiJahre` | „höchstens zehn Jahre“ / „höchstens zwei Jahren“ | Ganze Jahre: 10 Jahre 6 Monate ist „mehr als zehn“, Eingabe und Rundung ungeklärt. → Monate. |
| 15 | 2 | BgldIWSG/Verfahren, Annahmen | § 9 Abs 2: „sind § 12 Abs. 3 Z 2 und 4 sowie Abs. 4 bis 6 anzuwenden“ | „§ 12 Abs 3 gilt nicht“ steht als Tatsache, obwohl Abs 6 auf die Frist des Abs 3 verweist. → Lesart. |
| 16 | 2 | beide `wochenEnde` | (Verschiebung, Lesart) | Außerhalb 2026/2027 (Geltung ab 2021/2022) liefert `kalender2026` ein festes `.am` auch an Feiertagen; nur der Kopf warnt. → `none` oder `argKalender`. |
| 17 | 2 | Fragen `frage_stmk_bearbeitungsfrist` | § 10 Abs 2: „kann die Frist um weitere vier Wochen verlängern“ | Antwort „Ja“ nennt die Verlängerung (bis 28.1.27) nicht. |
| 18 | 3 | StmkDWG/Entgelt, Kopf und Docstring | § 6 Abs 3 | Das Zitat steht in Satz 3, nicht Satz 2. |
| 19 | 3 | StmkDWG/Entgelt, Annahmen/Befunde | § 8 Abs 2 | `ausschliesslichkeitsausnahme` gibt es nicht; „ausdrücklich erforderlich“ steht nicht im Gesetz. |
| 20 | 3 | alle vier Köpfe, „Rechtsprechung“ | — | `work/statistik-daten-stmk-bgld/PRUEFBLATT.md` existiert im Baum nicht; Ergebnis der Abfrage in den Kopf schreiben. |
| 21 | 3 | StmkDWG `bearbeitungsfristMitVerlaengerung`, Docstring | „kann … verlängern“ | „Die Frist verlängert sich“ ist Bgld-Wortlaut; Stmk ist Ermessen (Mitteilung = Ausübung). |
| 22 | 3 | BgldIWSG Köpfe | — | „vor 2014 (§ 12: …, 2015 bis 16. Juli 2021)“ widerspricht sich; Satz zum Strafrahmen („gilt für keine Tat, die das Modell als begangen einstuft“) unverständlich. |
| 23 | 3 | StmkDWG Köpfe, „Nicht modelliert“ | §§ 5 Abs 2b, 6 Abs 4, 12a Abs 3 | Fehlen (Zwei-Monats-Ankündigung, gleiche Einnahmengrenze für Bibliotheken, Zweijahresbefreiung ab Durchführungsrechtsakt). |

Ohne Fund: geprüfte Gesetzeszitate (außer Satzzählung Nr 18), 14-Tage-Grenzen, Gewinnspanne, 2043-Tag, Strafrahmen; erster Tag nicht mitgezählt ist als Lesart ausgewiesen.

## Erledigung

Das Paket wurde auf das Steiermärkische Dokumenten-Weiterverwendungsgesetz (StDWG, 20000057) verkleinert. Das Burgenländische Gesetz (Bgld. ISG, 20000608) ist herausgenommen: Die 17 Funde der Klassen 1 und 2 betreffen überwiegend dieses Gesetz, und der Leitfaden verlangt bei mehr als etwa sechs solcher Funde, den schwächsten Teil wegzulassen. Die Burgenland-Dateien sind nicht im Zweig.

| Nr | Erledigung |
|---|---|
| 1 | Entfällt mit dem Herausnehmen der Verlängerung (§ 10 Abs 2 ist nicht modelliert, siehe Modul „Nicht modelliert“). |
| 2 | Entfällt: die Dreiwochen-Anzeige ist nicht modelliert; begründet im Modul. |
| 3 | Behoben: `einnahmenObergrenze` prüft nur Einnahmen gegen Kosten und Spanne; der Satz der Spanne steht getrennt in `gewinnspanneZulaessig`. Beispiel angepasst (`StmkDWG/Entgelt.lean`). |
| 4 | Behoben: `ausnahmeAusschliesslichkeit` nimmt ein Kulturbestand-Merkmal auf und gibt dann `none` (§ 8 Abs 2 letzter Satz verweist auf Abs 3). Satz `ausnahme_ohne_erforderlichkeit_stmk` gilt nur außerhalb der Kulturbestände. |
| 5 | Behoben: Frage nach dem 4. Jänner 2027 mit `offen` als Antwort; 3. Jänner ist `ja` (`StmkDWG`-Frage in `Fragen/StatistikDaten1.lean`). |
| 6 | Entfällt (Burgenland). |
| 7 | Entfällt (Verlängerung herausgenommen). |
| 8 | Entfällt (Burgenland). |
| 9 | Entfällt (Burgenland). |
| 10 | Teilweise: Annahme „Das Einlangen zählt, nicht der Postlauf“ ergänzt; die AVG-Anwendung für den Bescheid bleibt fest (§ 12 Abs 2 verweist ausdrücklich). Die Antwort „am 16. Dezember nicht mehr“ ist nun als Einlangen-Regel gekennzeichnet. |
| 11 | Behoben: Kündigungsklausel als Bedingung ist als Lesart („jedenfalls“) gekennzeichnet; Frage nennt die Bedingung. Veröffentlichung und Überprüfung nicht modelliert (Modul). |
| 12 | Behoben: Name `altvereinbarungHoechstendeUeberschritten`; die Doc-Kommentare sagen, dass nur der Höchstendtag geprüft wird. |
| 13 | Behoben: Monate statt Jahre; nur das erste Prüfjahr ist modelliert, Folgejahre stehen unter „Nicht modelliert“. |
| 14 | Behoben: Dauer in Monaten (120 Monate = zehn Jahre). |
| 15 | Entfällt (Burgenland). |
| 16 | Offen, im PR.md genannt: für Jahre außerhalb 2026/2027 liefert `kalender2026` feste Tage; Kopf nennt die Grenze. |
| 17 | Behoben: Antwort auf die Verlängerungsfrage nennt, dass die Verlängerung nicht gerechnet ist. |
| 18 | Behoben: Zitat steht in § 6 Abs 3 Satz 3 (Kopf und Doc-Kommentar). |
| 19 | Behoben: falscher Name `ausschliesslichkeitsausnahme` aus den Annahmen entfernt; „ausdrücklich erforderlich“ gestrichen. |
| 20 | Behoben: Rechtsprechung im Kopf: „nicht abgefragt“, Verweis auf die Anfrage. |
| 21 | Entfällt (Verlängerung herausgenommen). |
| 22 | Entfällt (Burgenland). |
| 23 | Behoben: §§ 5 Abs 2b, 6 Abs 4, 12a Abs 3 stehen unter „Nicht modelliert“ mit Grund. |
