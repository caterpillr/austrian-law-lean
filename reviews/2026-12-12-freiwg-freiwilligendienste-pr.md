# Semantisches Review vom 12. Dezember 2026: Freiwilligendienste (FreiwG, § 12c ZDG, § 2 Abs 1 lit l FLAG)

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitt 3). Gegenstand: die neuen Dateien
`FreiwG/Dienste.lean` (318 Zeilen), `FreiwG/Sozialjahr.lean` (422), `FreiwG/Traeger.lean` (280), `ZDG/Freiwilligendienst.lean` (372),
`FLAG/Freiwilligendienst.lean` (91), `Fragen/Freiwilligendienst.lean` (54), `Faelle/Freiwilligenjahr.lean` (106). Den früheren Bericht
`reviews/2026-12-12-freiwg-freiwilligendienste.md` habe ich nur als Hintergrund gelesen und mir die Prüfung eigenständig erarbeitet.

Geprüft im Arbeitsstand: die Dateien stimmen mit dem Branch überein, außer drei Dateien mit noch nicht committeten Änderungen
(`FreiwG/Sozialjahr.lean`, `ZDG/Freiwilligendienst.lean`, `Faelle/Freiwilligenjahr.lean`). Die Funde beziehen sich auf den Arbeitsstand;
wo eine Änderung einen älteren Befund schon behebt, steht das dabei. Nicht ausgeführt: Build, Gate, Lean-Kernel (wie vorgegeben).

Quellen: Wortlaut FreiwG (geltende Fassung 11. 12. 2026, Vorfassungen § 7, § 8, § 13), ZDG § 12c, FLAG § 2 Abs 1 lit l, die Volltexte
der BVwG-Entscheidungen zu § 12c ZDG und § 2 FreiwG (jeweils gegen den Lean-Wortlaut gelegt). Die Materialien (ErläutRV 1634 und 2085 BlgNR)
habe ich nicht selbst eingesehen; die Zitate aus den Materialien in den Modulen sind vor Übernahme an der Quelle zu prüfen. Die Materialien
zu § 12c (ErläutRV 2406, S. 14) habe ich über den Wortlaut in BVwG W213 2232298-1 geprüft.

## Gesamturteil

**Die Zitate stimmen.** Die Normtexte in den Dateiköpfen entsprechen dem RIS-Wortlaut (§ 1 Abs 2 Z 2, § 2 Abs 2, § 7, § 8 Abs 1, Abs 4 Z 6,
Abs 5, § 9 Abs 1, § 12, § 13, § 13a, § 14, § 17 Abs 2, § 21 Satz 3, § 24, § 26, § 27 Z 1, 2, 7, 8; § 12c ZDG; § 2 Abs 1 lit l FLAG). Die
Rechtsprechungszitate sind wörtlich belegt, mit einer Ausnahme (F14). Die Zahlen stimmen nach Nachrechnung: 75 % von 551,10 Euro sind 413,325 Euro,
50 % sind 275,55 Euro, 10 % sind 55,11 Euro; die Freistellung 25 · m / 12 aufgerundet ergibt 13, 15, … 25 Tage; 1 090 Euro = 109 000 Cent.
Die Grenzsätze (5/6/12/13 Monate, 2040/2041 Minuten, 36 h, 10/9 Monate, 28. und 30. Geburtstag, Jahrestag der Erwerbstätigkeit) sind
beidseitig korrekt.

Die Kernlogik hält sich an die Regeln: keine stillen `Bool := true/false`-Tatsachenvoreinstellungen, Wertungen mit `.offen`, feststehende
Ausschlüsse vor offenen Wertungen, keine Projektion einer Wertung auf `Bool` (außer `…Festgestellt`-Funktionen), Lesarten
(Jahrestag der Erwerbssperre, Freistellung als Anteilsrechnung, Zuwendung, Widerruf Z 4, Vorlage im Beschwerdeverfahren) im Dateikopf
als Lesarten markiert. **Die Hauptprobleme liegen an den Rändern des Modells**: bei der Reichweite der Tatbestände (Einsatzort) und bei
einzelnen Befunden, die eine Lesart als Ergebnis formulieren.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 (Modell bejaht, was der Wortlaut ausschließt) | 1 | offen |
| 2 (ungekennzeichnete Lesart oder Verallgemeinerung, die zählt) | 4 | offen |
| 3 (Prosa unscharf, Nicht-Modelliertes fehlt, undefinierte Namen) | 5 | offen (F8 betrifft den Arbeitsstand) |
| 4 (Prosa, Hypothesen ohne Wirkung, Wortlauttreue) | 4 | offen |

## Findings

### F1 (Klasse 1): ZDG/Freiwilligendienst.lean, `Vereinbarung.inhalt` (Z. 188–189), Feld `dienst` (Z. 173–174), `befreit` (Z. 269–270)

**Wortlaut § 12c Abs 1 Z 1 ZDG:** „... über die Teilnahme an einem durchgehend mindestens zehn Monate dauernden Freiwilligen Sozialjahr,
Freiwilligen Umweltschutzjahr oder Gedenkdienst, Friedens- oder Sozialdienst im Ausland ...“

**Modell:** `inhalt` prüft nur Träger, Dauer und Formmangel. Das Feld `dienst` wird nirgends gelesen. Eine Vereinbarung über einen
Sozialdienst im Inland (nur nach einem Notstand zulässig, § 27 Z 2 FreiwG) mit anerkanntem Träger und zehn Monaten gilt damit als
Vereinbarung nach Z 1: `Vereinbarung.wirkt` ergibt `.ja`. Gegenbeispiel: `{ musterVereinbarung with dienst := .sozialdienst }` zusammen mit
einem Einsatzort im Inland. Ebenso prüft `befreit` in Abs 2 nicht die „Art“ der Tätigkeit (`Nachweis.dienst` ist ungenutzt).
Die Lesart im Dateikopf (Z. 36–39) sagt, das Modell lese „im Ausland“ nur bei Friedens- und Sozialdienst, prüft aber keinen Einsatzort.
Der Lesart-Text und der Code widersprechen einander. Grammatisch gilt „im Ausland“ für die ganze Aufzählung.

**Vorschlag:** Ein Feld `einsatzortAusland : Bool` (Pflichtfeld) aufnehmen. `inhalt` um eine Prüfung der Art ergänzen: Sozialjahr und
Umweltschutzjahr zulässig, Gedenk-, Friedens- und Sozialdienst nur bei Auslandseinsatz; die Gedenkdienst-im-Inland-Lesart als solche
ausweisen. Beispiel und Gegenbeispiel (Sozialdienst im Inland: `nein`) als Satz. In `befreit` dieselbe Prüfung für `Nachweis`.

### F2 (Klasse 2): FLAG/Freiwilligendienst.lean, `taetigkeitLitL` (Z. 58–61), Lesart Z. 23–26, Befund Z. 36–42

**Wortlaut lit l sublit cc:** „Gedenkdienst, Friedens- und Sozialdienst im Ausland nach Abschnitt 4“.

**Modell:** `taetigkeitLitL (.dienst _) = true` nimmt jeden Dienst, also auch einen Friedens- oder Sozialdienst im Inland, ohne
Markierung. Die Lesart nennt nur den Gedenkdienst im Inland. Die Sätze `litL_weiter_als_besondere_form` und `kein_loch_bis_24` („Für ein
Kind in einem Dienst des FreiwG ...“) gelten damit auch für Inlands-Friedensdienste. Gegenbeispiel: `litL 20 (.dienst .friedensdienst)`
ist `true`, auch bei Einsatz im Inland ohne Notstand.

**Vorschlag:** Einsatzort als Eingabe übergeben oder die Erstreckung auf Friedens- und Sozialdienst im Inland als Lesart in Z. 23–26
ausdrücklich nennen. Ein Satz mit Inlands-Friedensdienst, der ohne Notstand nicht unter lit l fällt, wäre die Gegenprobe.

### F3 (Klasse 2): FreiwG/Dienste.lean, Befund „Allgemeines Engagement ist kein Freiwilligendienst“ (Z. 84–88), Docstring `besondereForm` (Z. 155–156)

**Quelle BVwG W227 2259454-1 (19. 4. 2024), wörtlich:** „Die Wortinterpretation ergibt, dass nur diejenigen freiwilligen Tätigkeiten als
Beschäftigung i.S.d. § 52b Abs. 3 Z 4 StudFG anerkannt werden, die in § 1 Abs. 2 Z 2 FreiwG taxativ aufgezählt werden.“

**Prosa:** „Gesetze, die an diese Dienste anknüpfen, erfassen ihn nicht (BVwG W227 2259454-1).“ Die Entscheidung betrifft die Anerkennung
einer Hochschülervertretungs-Tätigkeit als Beschäftigung nach § 52b StudFG. Die Verallgemeinerung auf alle Gesetze, die an die Dienste anknüpfen,
ist eine Analogie und keine Entscheidung. Auch die Aussage „Die Aufzählung ist nach BVwG W227 taxativ“ im Docstring reicht über den Fall
hinaus. Das Gericht ist außerdem ein Verwaltungsgericht (nicht als solches verschwiegen, aber nicht als Höchstgericht gekennzeichnet).

**Vorschlag:** Die Verallgemeinerung streichen oder als **Analogie** kennzeichnen; den Befund auf § 52b StudFG beschränken; im Docstring
„nach BVwG W227 2259454-1 (zu § 52b StudFG)“.

### F4 (Klasse 2): ZDG/Freiwilligendienst.lean, Befund „Die ersten zwei Monate zählen nie, jeder weitere einen Monat“ (Befunde, Abs. zu `zwei_monate_zaehlen_nie`), `anrechenbar` (Z. 302)

**Wortlaut § 12c Abs 2 Satz 2 ZDG:** „... so ist die zurückgelegte Zeit, soweit sie zwei Monate übersteigt, auf den ordentlichen Zivildienst anzurechnen.“

**Materialien (ErläutRV 2406 BlgNR 24. GP, S. 14, im Wortlaut bei BVwG W213 2232298-1):** „Soweit jedoch ein Zivildienstpflichtiger die vorzeitige
Beendigung an der Teilnahme eines Dienstes nach dem FreiwG nicht zu vertreten hat, sollen absolvierte Zeitspannen von mehr als zwei Monaten
auf die Pflicht zur Ableistung des ordentlichen Zivildienstes angerechnet werden.“

**Modell:** `anrechenbar m = m − 2` (Überschuss). Gegenbeispiel: sieben Monate, nicht zu vertreten, neun Monate Zivildienst. Der Überschuss-
Lesart gibt vier Monate (`krankheit_lesarten`), eine Schwellenlesart (ganze Zeit ab mehr als zwei Monaten) gibt zwei. Der Befund formuliert
die Überschuss-Lesart als Ergebnis des Gesetzes. Die Materialien stützen eher die Schwelle; der Wortlaut „soweit“ die Überschuss-Lesart.
Das ist eine Auslegungsfrage, die nicht entschieden ist und im Befund und in `## Spannungen` nicht vorkommt.

**Vorschlag:** Den Befund auf „nach der Überschuss-Lesart“ einschränken; einen Satz über sieben Monate mit beiden Ausgängen (vier und
zwei) aufnehmen; die Frage als Spannung (Art: Materialien) mit Wortlaut und Materialien führen. Die im Arbeitsstand angekündigte Lesart
(siehe F8) sollte dann im Code stehen.

### F5 (Klasse 2): Fragen/Freiwilligendienst.lean, `frage_freistellung_zehn_monate` (Z. 31–33)

**Antwort:** „Ja, 21 Tage: 25 Tage gebühren für zwölf Monate, bei zehn Monaten anteilig 20,83 Tage, auf ganze Tage aufgerundet ...“

**Wortlaut § 13 Abs 1 Satz 1:** „... Anspruch auf Freistellung im Ausmaß von 25 Tagen.“ Die anteilige Rechnung ist als Lesart markiert.
Nicht markiert ist die Einheit: Der Dateikopf des Sozialjahr-Moduls (Lesarten, Z. 79–80) sagt, die Materialien (ErläutRV 1634) sprächen von
„25 Arbeitstagen“, und das Modell zähle „Tage ohne Unterscheidung“. Bei Arbeitstagen wäre die Antwort eine andere Zahl. Die Antwort
„Ja, 21 Tage“ klingt wie ein Rechtsergebnis, das nur von der anteiligen Rechnung abhängt.

**Vorschlag:** In der Antwort ergänzen: „Lesart: Tage wie im Wortlaut; die Materialien sprechen von Arbeitstagen, das Modell trennt das nicht.“
Die Materialienstelle vor Übernahme an der Quelle prüfen.

### F6 (Klasse 3): FreiwG/Sozialjahr.lean, `Bewerbung.teilnahme` (Z. 213–217), `wochenzeit_grenze` (Z. 244), Abschnitt „Nicht modelliert“ (Z. 113–126)

**Wortlaut § 7 Satz 3:** „Der Teilnehmer bzw. die Teilnehmerin darf nicht mehr als 34 Wochenstunden tätig sein.“

**Modell:** `wochenzeitZulaessig` ist definiert und bewiesen, aber `Bewerbung` hat kein Stundenfeld, und `teilnahme` berücksichtigt es nicht.
Die Lesart im Dateikopf (Z. 64–65) „damit ... auf die Minute geprüft wird“ suggeriert eine Prüfung. Die Liste „Nicht modelliert“ nennt die
34 Stunden nicht. Im Fall (`Faelle/Freiwilligenjahr.lean`, Z. 24–25) steht „34 Wochenstunden sind gerade noch erlaubt“, geprüft wird das
nur durch den separaten Satz `fall_teilnahme`. Gegenbeispiel: `{ muster with ... }` mit 2041 Minuten bleibt `.ja`.

**Vorschlag:** Entweder ein Feld `wochenminuten : Nat` mit `wochenzeitZulaessig` in `teilnahme` aufnehmen (dann Beispiele mit 2040 und 2041),
oder in „Nicht modelliert“ ausdrücklich nennen, dass der Satz nicht in die Teilnahme eingeht.

### F7 (Klasse 3): ZDG/Freiwilligendienst.lean, Befund „Zehn Monate sind die Schwelle“ (Befunde, Z. 131–133)

**Prosa:** „Mit einer vor dem Zuweisungsbescheid vorgelegten Vereinbarung über neun Monate wird man zugewiesen, mit einer über zehn nicht
(bis 28), mit einem Zertifikat über zehn Monate gar nicht mehr (bis 30).“

**Wortlaut:** „durchgehend mindestens zehn Monate“. **Modell:** `10 ≤ v.durchgehendMonate` (Z. 189). Zehn Monate genügen, neun nicht. Der
Befund sagt „über zehn“, also mehr als zehn. An der Schwelle ist das falsch zu lesen. Gegenbeispiel: zehn Monate, `zehn_monate_grenze`: `.ja`.

**Vorschlag:** „mit neun Monaten wird man zugewiesen, mit mindestens zehn nicht (bis zum Tag vor dem 28. Geburtstag)“, und für das
Zertifikat ebenso „mit mindestens zehn Monaten“.

### F8 (Klasse 3, Arbeitsstand): ZDG/Freiwilligendienst.lean, Dateikopf „Lesarten“ (Z. 30–34)

Der Arbeitsstand nennt `anrechenbarSchwelle` und `anrechnung_lesarten`. Im Code gibt es nur `anrechenbar` und `restdienst`. Bei der
Dokumentationsprüfung löst der Bau Code-Namen im Text gegen die API auf; zwei unbekannte Namen würden dort gemeldet. Außerdem fehlt die
Schwellenlesart im Code, obwohl der Text sie als Lesart führt.

**Vorschlag:** Entweder die Definitionen und den Satz `anrechnung_lesarten` (sieben Monate: vier und zwei) aufnehmen oder die Namen aus dem
Dateikopf streichen und nur auf F4 verweisen.

### F9 (Klasse 3): FreiwG/Traeger.lean, Befund „Zuwendung nur bei vollem Taschengeld“ (Z. 77–79)

**Prosa:** „2026 muss er mindestens 275,55 Euro je Monat und Teilnehmendem selbst tragen (`zuwendung_grenze_2026`).“

**Modell:** `zuwendungMoeglich` misst den Eigenmittelanteil am Taschengeld (`betrag ≤ 2 · eigenmittel`). Diese Basis ist im Lesarten-Abschnitt
(Z. 53–54) als Lesart markiert, im Befund aber nicht. Der Wortlaut „Anteil von zumindest 50 %“ lässt auch den Monatsbetrag als Bezug zu.
Der Befund sollte die Basis nennen; „muss“ ist eine Pflicht, die nur unter der Lesart gilt.

**Vorschlag:** „Nach der Lesart, dass der Anteil am Taschengeld gemessen wird, muss er ... tragen.“

### F10 (Klasse 3): FreiwG/Dienste.lean, `freifahrt` (Z. 242–249), Befund „Freifahrt genau für zulässige Einsätze im Inland“ (Z. 95–98), Abschnitt „Nicht modelliert“ (Z. 100–111)

**Wortlaut § 13a Abs 1 und 3:** Ersatz „für Anspruchsberechtigten Teilnehmenden“, nur für Fahrten im öffentlichen Personenverkehr im Inland
zwischen Hauptwohnsitz und Einsatzort sowie für Fahrten im Auftrag der Einsatzstelle; „Auf die Benützung von Flugzeugen besteht kein Anspruch.“

**Modell:** Die Anspruchsberechtigung (Wer ist „anspruchsberechtigt“?) ist nicht modelliert, und die Liste „Nicht modelliert“ nennt sie nicht.
Der Befund „Freifahrt genau für zulässige Einsätze im Inland“ ist deshalb zu stark: er gilt nur für die Frage nach dem Ort. Außerdem liefert
`freifahrt` für `.sozialjahr` und `.umweltschutzjahr` auch bei `.ausland` den Wert `true` (Z. 244, Muster `_`). Die Sätze gelten nur mit der
Voraussetzung `ortZulaessig = true`. Das ist korrekt bewiesen, aber die Funktion selbst behauptet bei unzulässigem Ort etwas.

**Vorschlag:** In „Nicht modelliert“ die Anspruchsberechtigung, den Fahrtzweck und den Ausschluss von Flugzeugen nennen; für unzulässige Orte
`freifahrt` als `Option` oder mit `false` führen; den Befund auf „für die Frage des Einsatzortes“ begrenzen.

### F11 (Klasse 4): FreiwG/Dienste.lean, `ehrenamt_keine_besondere_form` (Z. 212–213)

Der Hypothesenname `_h : e.liegtVor = .ja` wird nicht benutzt; der Satz ist `rfl`. Der Befund sagt das ausdrücklich („entfaltet nur die
Definition“), also ist das ehrlich. Der Name legt aber nahe, dass der Satz etwas über Engagement aussagt, und der Beweis ist unabhängig von
`e`. **Vorschlag:** Hypothese entfernen oder den Satz als `besondereForm .sonstigesEngagement = false` ohne `e` führen.

### F12 (Klasse 4): ZDG/Freiwilligendienst.lean, `abs2_ohne_zuweisungsbescheid` (Z. 275–277)

Der Satz folgt aus dem Typ von `befreit`, das keinen Zuweisungsparameter hat. Er ist als „ausgewiesen“ gekennzeichnet, aber die zweite
Konjunktion (`befreit ... = true`) ist ein Beispiel, kein Beleg für den Befund. **Vorschlag:** Den Befund als Typhinweis im Docstring formulieren
(„`befreit` hat keinen Zeitpunkt-Parameter“), den Satz streichen oder das Beispiel ausdrücklich als Beispiel nennen.

### F13 (Klasse 4): Fragen/Freiwilligendienst.lean, `frage_gedenkdienst_freifahrt` (Z. 48–52)

**Antwort:** „... ein Gedenkdienst im Ausland hat keinen Anspruch, außer er wird nach einem Notstand im Inland fortgesetzt (§ 27 Z 2 FreiwG).“

Der Satz prüft nur `freifahrt .gedenkdienst .ausland false = false` und `.inland false = true`. Die Ausnahme nach § 27 Z 2 wird nicht geprüft.
**Vorschlag:** Ein Beispiel mit der Fortsetzung im Inland aufnehmen (der Gedenkdienst zählt dann als Inlandseinsatz), oder die Ausnahme in der
Antwort als nicht durch den Satz gedeckt kennzeichnen.

### F14 (Klasse 4, Wortlauttreue): ZDG/Freiwilligendienst.lean, Dateikopf Rechtsprechung, BVwG W221 2237641-1 (Z. 69–71)

**Prosa:** „Ein Neuerungsverbot besteht im verwaltungsgerichtlichen Verfahren nicht.“ **Quelle (BVwG W221 2237641-1, wörtlich):** „Der Nachweis
erfolgte zwar erst vor dem Bundesverwaltungsgericht, ein Neuerungsverbot besteht jedoch im verwaltungsgerichtlichen Verfahren nicht.“

Der Inhalt stimmt, die Anführungszeichen umschließen aber nicht den Wortlaut. **Vorschlag:** „ein Neuerungsverbot besteht jedoch im
verwaltungsgerichtlichen Verfahren nicht“ wörtlich übernehmen.

## Geprüft ohne Fund

* § 12c Abs 1 und 2 ZDG (Wortlaut) gegen den RIS-Text; Zitate der Rechtsprechung: BVwG W221 2237796-1 („Das Wort „Zuweisung“ ...“), W122 2229237-1
  („Da somit die Voraussetzung der Vorlage ...“), W213 2194699-1 („Ob ein freiwillig geleistetes Sozialjahr den Zivildienst ersetzt ...“),
  W213 2233107-1 („Damit ist aber die Tatbestandsvoraussetzung ...“), W208 2249200-1 („auch auf Formmängel“), W136 2237673-1, W221 2238826-1
  („vielmehr hat der Beschwerdeführer ...“; „nicht zwingend notwendig“), W208 2251847-1 („schicksalhaftes Ereignis“; nicht tragend, zurückverwiesen),
  W213 2232298-1 (Sphäre des Beschwerdeführers; Auslandsjahr), W213 2227752-1 (Solidaritätskorps „nicht mit Erasmus+ gleichzusetzen“),
  W116 2340935-1 und W213 2186152-1 (Vereinbarung nach dem Bescheid): alle Zitate in den Volltexten gefunden und sinngemäß richtig;
  Datierungen und Geschäftszahlen stimmen.
* `abschnitt4_milder`, `anerkennung_grenzen`, `widerruf_z4_grenzen`, `zuwendung_grenze_2026`, `taschengeld_grenzen_2026`, `neu_strenger_als_alt`,
  `freistellung_aufgerundet`, `verstoss14_ausgaenge`: Ungleichungsrichtungen und Grenzen geprüft, keine Umkehr.
* `erwerbssperre_lesarten`: die drei Fälle (31. 8., 1. 9., 2. 9. 2026) stimmen mit dem Modell überein, die Lesart am Jahrestag ist offen gelassen.
* Historische Fassungen § 7 (16 Jahre bei besonderer Eignung) und § 8 Abs 4 Z 6 (50 %) gegen die Vorfassungen: korrekt.
* Der Fall (`Faelle/Freiwilligenjahr.lean`): Die Zivildienst-Grenze ist im Arbeitsstand auf „Tag vor dem 28. Geburtstag (11. März 2036)“ korrigiert;
  das ist der Stand, den der Lean-Satz `fall_zivildienst` hat.

## Gesamturteil

Mergen erst nach Behebung von F1 (Klasse 1). F2 bis F5 (Klasse 2) betreffen Reichweite und Kennzeichnung von Lesarten und sind ohne
größeren Umbau behebbar. Klasse 3 und 4 sind Prosa- und Nicht-Modelliert-Punkte.

Klasse 1/2/3/4: 1/4/5/4

## Erledigung

Jeder Fund wurde vor der Änderung gegen Code und Quelle geprüft. Die Materialien (ErläutRV 1634 BlgNR 24. GP zu § 13,
ErläutRV 2085 BlgNR 27. GP zu § 7, ErläutRV 2406 BlgNR 24. GP zu § 12c ZDG) sind danach auf parlament.gv.at gelesen; alle
Zitate in den Modulen stehen dort wörtlich.

| Fund | Klasse | Erledigung |
|---|---|---|
| F1 | 1 → keine Änderung am Modell | Kein Fehler des Modells: Nach § 27 Z 1 FreiwG findet „der Friedens- und Sozialdienst an Einsatzstellen im Ausland“ statt (ebenso schon in der Fassung vom 31. 12. 2019: „ausschließlich an Einsatzstellen im Ausland“); einen Friedens- oder Sozialdienst im Inland gibt es nur als Fortsetzung eines Auslandsdienstes nach einem Notstand (§ 27 Z 2), die Vereinbarung bleibt eine über einen Auslandsdienst. Die Begründung fehlte im Kopf von `ZDG/Freiwilligendienst.lean` und steht jetzt dort; die Lesart zum Gedenkdienst im Inland bleibt gekennzeichnet. |
| F2 | 2 | Wie F1: Begründung aus § 27 Z 1 und 2 FreiwG im Kopf von `FLAG/Freiwilligendienst.lean` ergänzt. |
| F3 | 2 | Befund und Docstring von `besondereForm` auf § 52b Abs 3 Z 4 StudFG beschränkt; die Übertragung auf andere Gesetze heißt jetzt **Analogie**. |
| F4 | 2 | Die Anrechnung nur des Überschusses heißt jetzt Lesart; die Materialien (ErläutRV 2406 BlgNR 24. GP, an der Quelle gelesen) sind zitiert; neu `anrechenbarSchwelle` und `anrechnung_lesarten` (sieben Monate: vier gegen zwei Monate Restdienst, neun Monate: zwei gegen keinen). Befunde, Fall und Startseite nennen die Lesart. Keine Spannung, weil die Materialien die Frage nicht entscheiden („Zeitspannen von mehr als zwei Monaten“ trägt beide Lesarten). |
| F5 | 2 | Antwort von `frage_freistellung_zehn_monate` nennt jetzt das Materialienzitat („aliquoter Anspruch“) und den Unterschied „Tagen“ (Gesetz) und „Arbeitstagen“ (Materialien); das Modell folgt dem Gesetz. |
| F6 | 3 | Im Kopf von `FreiwG/Sozialjahr.lean`: Die 34 Stunden begrenzen den Einsatz, sie sind keine Voraussetzung der Teilnahme; `wochenzeitZulaessig` geht nicht in `Bewerbung.teilnahme` ein. |
| F7 | 3 | Befund umformuliert: „mindestens zehn Monate“, Altersgrenzen als Tag vor dem 28. bzw. 30. Geburtstag (Lesart). |
| F8 | 3 | War ein Zwischenstand während des Reviews; `anrechenbarSchwelle` und `anrechnung_lesarten` stehen jetzt im Code (F4). |
| F9 | 3 | Befund nennt die Lesart (Anteil am Taschengeld gemessen). |
| F10 | 3 | `freifahrt` ist jetzt an einem unzulässigen Ort `false`; neu `freifahrt_nur_zulaessig_inland` (die Gegenrichtung zu `freifahrt_gdw`), der Befund nennt beide. Anspruchsberechtigung, Fahrtzweck und Flugzeug-Ausschluss stehen unter „Nicht modelliert“. |
| F11 | 4 | Keine Änderung: Der Satz ist als „ausgewiesen“ gekennzeichnet, die Annahme zeigt, für welche Eingaben er gemeint ist; `ehrenamtBeispiel` erfüllt sie. |
| F12 | 4 | Docstring sagt jetzt, dass es eine Eigenschaft des Typs ist und die Konjunkte ein Beispiel sind. |
| F13 | 4 | Antwort umformuliert: Nach der Fortsetzung im Inland ist es ein Einsatz im Inland, den der zweite Teil des Satzes zeigt. |
| F14 | 4 → keine Änderung | Das Zitat steht so in BVwG W221 2237641-1 („Ein Neuerungsverbot besteht im verwaltungsgerichtlichen Verfahren nicht.“, ebenso W136 2237673-1); die Fassung mit „jedoch“ stammt aus BVwG W116 2254554-1. |
