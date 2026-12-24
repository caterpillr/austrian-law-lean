# Nachprüfung: Körpermaterial, Blut und Gewebe (BSG 1999, GSG), 24. 12. 2026

Geprüft: `AustrianLawLean/BSG/`, `AustrianLawLean/GSG/`, `AustrianLawLean/Fragen/Koerpermaterial.lean`, gegen die gespeicherten
RIS-Abrufe (Gesamtfassungen, § 55 VStG, Trefferlisten, die beiden OGH-Texte). Kein neuer Abruf, kein eigener Build.
Ablauf: zuerst eigene Antworten aus dem Gesetzestext, dann der Code; das frühere Review wurde erst nach den eigenen Funden gelesen.

Klassen: 1 = falsches Ergebnis, 2 = Widerspruch oder unehrliche Aussage, 3 = fehlende Prüfung, 4 = Text.

## Antworten aus dem Text (vor dem Code)

* § 28 Abs 1 Z 4 GSG, Strafen 2009 und 2019, Entscheidung 2020: Z 4 nennt keine Frist; § 55 VStG kann die Strafe von 2009
  ausschließen. Offen. Das Modell stimmt.
* Z 3 GSG, Z 3 und 4 BSG mit Strafen älter als fünf Jahre: Bezugspunkt der fünf Jahre (Entscheidung oder Abstand der Strafen)
  und Tilgung sind offen. Das Modell stimmt.
* 20 Euro für Vollblut zur direkten Transfusion: unzulässig, außer als Aufwandersatz bei akuter Notfallaufforderung. Stimmt.
* § 2 BSG: Abs 1 nimmt ganz aus, Abs 1a gilt nach Verordnung, Abs 3 nur „insofern“, als die Abweichung gerechtfertigt wurde.
  Siehe Fund 1.
* Randtage: Der fünfte Jahrestag zählt noch, der Tag danach nicht. Stimmt.

## Funde

### 1. Klasse 1: § 2 Abs 3 BSG nimmt nur die genehmigte Abweichung aus

`BSG/Spende.lean`, Feld `Spende.ausgenommen`, Funktion `ergebnis`, Dateikopf. Der Text sagt: Das Gesetz findet „insofern keine
Anwendung“, als die Ethikkommission „diese Abweichung“ für gerechtfertigt erachtet. Das Feld beschreibt nur „klinische Prüfung,
Voraussetzungen erfüllt“ und schaltet dann das ganze Ergebnis auf `nichtAnwendbar`.
Gegenbeispiel: Die Kommission billigt nur eine Abweichung bei der Eignungsuntersuchung; gezahlt werden 20 Euro für Vollblut zur
direkten Transfusion ohne Notfall. § 8 Abs 4 gilt weiter, nach der Feldbeschreibung liefert das Modell `nichtAnwendbar`.
Vorschlag: Feld und Kopf so fassen, dass bei Abs 3 die gebilligte Abweichung gerade § 8 Abs 4 betreffen muss.

### 2. Klasse 1: die Bezeichnung einer Zahlung entscheidet, die Voraussetzungen des § 4 Abs 7 GSG fehlen

`GSG/Spende.lean`, `Zweck`, `zahlung`, Satz `schaden_erlaubt`. `Zweck` ist laut Docstring die Tatsache, „wie sie der Vertrag
ausweist“. § 4 Abs 7 verlangt für Schadenersatz den „Eintritt eines Schadens in Folge der Entnahme“, für Verdienstentgang und
Ausgaben die Verursachung „durch die Entnahme und die damit verbundenen medizinischen Maßnahmen“. Beides ist weder Eingabe noch
genannte Annahme.
Gegenbeispiel: Der Vertrag nennt 10 000 Euro ‚Schadenersatz‘, im Voraus und ohne Schaden. `zahlung true .schaden .offen` gibt
`erlaubt`.
Vorschlag: `Zweck` als tatsächlichen Zweck definieren und Schaden sowie Verursachung als Eingaben führen (nicht festgestellt:
`offen`).

### 3. Klasse 2: Begründung zu OGH 6 Ob 230/23a ist falsch

`GSG/Spende.lean`, Abschnitt „Rechtsprechung“, und `Fragen/Koerpermaterial.lean`, `frage_stammzellen_erfasst`: Rn 32 habe den
Ausgang nicht getragen, „weil der OGH für den Herausgabeanspruch deutsches Recht für maßgeblich hielt (Rn 41)“. Deutsches Recht
gilt nur für den Herausgabeanspruch (Rn 28, 35). Erwerb und Verlust des Eigentums beurteilt der OGH nach österreichischem Recht
(Rn 26), und Rn 32 steht in genau dieser Begründung, dass der Kläger das Eigentum nicht verloren hat (Rn 29 bis 34). Das deutsche
Recht kann die Einschätzung also nicht begründen.
Vorschlag: Begründung streichen. Vertretbar ist: Die Aussage zum Anwendungsbereich ist eine Nebenbemerkung, denn nach Rn 32 trifft
das GSG keine Regelung zu den Rechtsbeziehungen des Lebendspenders; die Eigentumsfrage entscheidet der Vertrag.

### 4. Klasse 2: zwei Köpfe widersprechen sich zur VfGH-Abfrage

`GSG/Spende.lean`: „`Vfgh` wurde für dieses Gesetz nicht abgefragt.“ `GSG/Strafen.lean`: „`Vfgh`: zwei Treffer (G 8/2017,
G 49/2016)“. Die gespeicherte Trefferliste bestätigt die zweite Angabe. Vorschlag: den Satz in `Spende.lean` angleichen.

### 5. Klasse 3: `zahlung` prüft weder den Geltungsbereich noch den Empfänger

`GSG/Spende.lean`, `zahlung`, `zahlungZurZeit`. `erfasst` wird nicht verwendet, und es gibt keine Eingabe wie `ausgenommen` im BSG:
Ein Gewinn für Zellen nach § 1 Abs 3 wird als `nichtig` nach dem GSG ausgegeben. § 4 Abs 6 erfasst auch dritte Personen, Abs 7
nur die Entschädigung des Spenders. `lebend` beschreibt den Spender, nicht den Empfänger; eine als Schaden oder angemessene
Auslage bezeichnete Zahlung an eine dritte Person ergibt `erlaubt`. Der Kopf nennt die Dritten als nicht getrennt geführt, sagt
aber nicht, dass `erlaubt` nur für Zahlungen an den Spender gilt. Vorschlag: beide Annahmen am Docstring von `zahlung` nennen
oder als Eingaben führen.

### 6. Klasse 3: `abs1ZurZeit` kennt die Erhöhung nicht

`GSG/Strafen.lean`. `abs1ZurZeit` gibt für jeden Tag ab dem 29. April 2017 „den Rahmen nach § 35 Abs 1“ mit 7 270 Euro, auch wenn
Gefahr oder zwei Vorstrafen vorliegen; `abs1Eskaliert` hat dafür kein Datum. Anders als `rahmenZurZeit` im BSG gibt es keine
Funktion, die beides verbindet. Vorschlag: `gefahr` und `vorstrafenAbs1` in `abs1ZurZeit` aufnehmen und an der Zeitgrenze prüfen.

### 7. Klasse 4: `erfasst` sagt mehr, als geprüft ist

`GSG/Spende.lean`, Docstring von `erfasst`: „nur die autologe Verwendung innerhalb desselben Eingriffs fällt heraus“. § 1 Abs 3
nimmt auch Blut (Z 2) und Organe (Z 3) aus, Abs 1 Satz 2 schränkt Verarbeitung, Lagerung und Verteilung ein. Nur der Kopf nennt
das. Die Antwort zu `frage_stammzellen_erfasst` („Einlagerung“) nennt Z 2, nicht Abs 1 Satz 2. Vorschlag: „Geprüft ist nur
§ 1 Abs 3 Z 1“.

### 8. Klasse 4: § 55 VStG ist ungenau wiedergegeben

Beide `Strafen.lean` („Nicht modelliert“) und `frage_entzug_alte_strafe`: Der Text sagt, das Straferkenntnis ziehe, sofern
gesetzlich nicht anderes bestimmt ist, keinerlei Straffolgen nach sich und gelte „mit Ablauf von fünf Jahren nach Eintritt der
Rechtskraft“ als getilgt. Die Wiedergabe schreibt „fünf Jahre nach Eintritt der Rechtskraft“ und hängt den Vorbehalt an die
Tilgung. Außerdem steht „`vorstrafenAbs1` zählt nur nicht getilgte“ nur im Kopf, nicht am Parameter von `rahmenEskaliert` und
`abs1Eskaliert`; § 55 Abs 2 nennt die Strafbemessung, die Anwendung auf den Strafrahmen ist eine Lesart, nicht bloß Wortlaut.

### 9. Klasse 4: kleinere Textfehler

* `BSG/Spende.lean`, Feld `gewinnZugesagt`: Der Satz „`false` heißt auch: Ein gezahlter Betrag geht nicht über einen
  Aufwandersatz hinaus, der schon als Gewinn feststeht.“ ist unverständlich. Gemeint ist wohl: Der Betrag steht nicht als Gewinn
  fest.
* `GSG/Strafen.lean`: `rahmenAbs1` und `abs1ZurZeit` nennen „Abs 1 und 3“, der Kopf sagt, § 35 Abs 3 sei nicht als Funktion
  modelliert.
* Beide `Strafen.lean`, Feld `Strafe.datum`: offen, ob Erlassung oder Rechtskraft. Für die Abstandslesart kann das zwischen
  `offen` und `nein` entscheiden.
* `frage_entzug_summe`: „bei 7 260,01 Euro reicht es“ gilt für `ja` nur, wenn beide Strafen in den fünf Jahren vor der
  Entscheidung liegen.

## Ohne Befund

Dreiwertige Entziehung (Z 3, Z 4, Verbindung mit `oder`; die Rückschau schließt die Abstandslesart ein); Datumsfilter und
Jahrestag; `entziehungZ4` mit Tilgung; Beträge und strikte Summengrenze; die Titellisten-Daten; die Angaben zu OGH 4 Ob 183/20w;
das Zitat aus 6 Ob 230/23a Rn 32; die Angaben zu den leeren Trefferlisten und zu § 57b Arzneimittelgesetz in den VfGH-Texten.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (§ 2 Abs 3 nur ‚insofern‘) | behoben: Feld `ausgenommen` und „Nicht modelliert“ sagen, dass gerade die Abweichung von § 8 Abs 4 gebilligt sein muss. |
| 2 (Schadenersatz ohne Schaden) | als ausgewiesene Annahme behoben: `Zweck` setzt Verursachung bzw. eingetretenen Schaden voraus; sonst `sonst`. |
| 3 (6 Ob 230/23a, Rn 32) | behoben: Satz gehört zur Begründung nach österreichischem Recht (Rn 26); Kopf und Frage angepasst. |
| 4 (VfGH-Abfrage widersprüchlich) | behoben. |
| 5 (Geltungsbereich, Empfänger) | als Annahmen an `zahlung` und unter „Nicht modelliert“ ausgewiesen. |
| 6 (`abs1ZurZeit` ohne Erhöhung) | behoben: Eingaben `gefahr` und `vorstrafenAbs1`, Satz `abs1_zeitgrenze` erweitert. |
| 7 (Docstring `erfasst`) | behoben. |
| 8 (§ 55 VStG, Vorstrafen am Parameter) | behoben. |
| 9 (Kleinigkeiten) | behoben. |

## Schlussprüfung

Ein weiterer Agent hat die Definitionen Satz für Satz mit den gespeicherten Gesetzestexten und den Entscheidungstexten verglichen;
kein falsches Ergebnis. Ergänzt: ECLI der beiden OGH-Entscheidungen, Annahme zu anhängigen Verfahren (§ 29 Abs 5 BSG 1999) an
`BSG.Strafen.entziehungZurZeit`, Vorbehalt Blutbestandteile in `frage_gewinn_nichtig`, kleine Textfehler.

Mutationstest (`tools/mutiere.py`, vier Module): Ungebunden waren der 1. Jänner 2006, eine Strafe vom Entziehungstag selbst, die
Trennung der Strafen nach Abs 1 und Abs 2 und `lebend` in `zahlungZurZeit`. Neu dazu: `entzug_zeitgrenze_2006`,
`strafe_am_entziehungstag` (beide Gesetze), je ein weiterer Fall in `GSG.Strafen.entzug_ausgaenge` und `zahlung_zeitgrenze`.
Übrig bleibt je Gesetz nur die vertauschte Reihenfolge in `Wertung.oder`, die am Ergebnis nichts ändert.
