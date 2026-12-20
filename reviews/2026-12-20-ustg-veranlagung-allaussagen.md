# Review: UStG Veranlagung, Allaussagen (20. 12. 2026)

Geprüft: `AustrianLawLean/UStG/VeranlagungAllaussagen.lean` und `AustrianLawLean/Fragen/VeranlagungAllaussagen.lean` gegen `AustrianLawLean/UStG/Veranlagung.lean` (Wortlaute §§ 20, 21 UStG 1994 im Kopf dieses Moduls) und AGENTS.md Abschnitt 3. Der Bau `lake build AustrianLawLean.UStG.VeranlagungAllaussagen` läuft durch. Das RIS wurde nicht abgefragt, weil die Wortlaute im Kopf von `Veranlagung` stehen und die Sätze nur diese Definitionen betreffen.

## Ergebnis

Klasse 1 (Modellfehler, verdrehte Richtung): 0. Klasse 2 (Prosa sagt mehr oder anderes als der Satz): 2. Klasse 3 (Lesart nicht oder falsch gekennzeichnet, Frage ohne Annahme): 2. Klasse 4 (Prosa, Namen, fehlende Gegenseite): 7.

Alle Sätze beweisen, was ihr Satztext sagt. Die Richtungen der Ungleichungen stimmen (`befreit_gdw`: `umsatz ≤ grenze + hilfs` ist mit `umsatz - hilfs ≤ grenze` äquivalent, bei `hilfs > umsatz` durch die Nat-Subtraktion mit dem Befund abgedeckt). Die Zahlen der Fragen sind nachgerechnet: 100 000 Euro = 10 000 000 Cent; 70 000 − 20 000 = 50 000 ≤ 55 000, 75 000,01 − 20 000 = 55 000,01 > 55 000; Ende Dezember 2026 gibt den 15. 2. 2027, einen Montag; Ende November gibt den 15. 1. 2027 und Ende Oktober den 15. 12. 2026.

## Klasse 2

### 2.1 Kopf Zeile 20 (Abschnitt Kleinunternehmer): „mehr Umsatz befreit nie“
`UStG/VeranlagungAllaussagen.lean`, Dateikopf, und `befreit_monoton_umsatz`. Der Satz sagt: Wer bei Umsatz `u` befreit ist, ist es auch bei jedem kleineren `u'`. Der Kopf formuliert das als „mehr Umsatz befreit nie“; das liest sich wie „mehr Umsatz führt nie zur Befreiung“, und das ist nicht der Satz (bei Umsatz 0 und 55 000 Euro ist die Befreiung gegeben). Ebenso fehlt bei `befreit_monoton_hilfsgeschaefte` im Kopf die Bedingung „bei gleichem Gesamtumsatz“ (im Docstring des Satzes steht sie). Vorschlag: „wer bei einem Umsatz befreit ist, ist es bei jedem kleineren auch; bei gleichem Gesamtumsatz auch mit mehr Hilfsgeschäften“.

### 2.2 `erstattung_le_beantragt`, `erstattung_le_sitzstaat`, `erstattung_monoton`: Höchstbetrag, nicht Erstattung
`erstattungsHoechstbetrag` ist der Höchstbetrag nach § 21 Abs 9 Satz 2 (Unternehmer im Gemeinschaftsgebiet mit teils vorsteuerabzugsausschließenden Umsätzen), „höchstens“ ist eine Grenze (AGENTS.md: „höchstens“ nie fester Wert). Docstrings („Die Erstattung ist nie größer …“, „… ergeben nie weniger Erstattung“) und der Kopf (Zeile 21: „Erstattung … sind nie größer“) sagen Erstattung. Dass ein höherer Antrag nie weniger Erstattung ergibt, ist für die tatsächliche Erstattung nicht bewiesen (weitere Voraussetzungen: `erstattungsfaehig`, Mindestbetrag, Frist, Verordnung). Vorschlag: „Höchstbetrag der Erstattung“ in Docstrings und Kopf, und die Annahme nennen (Unternehmer nach Satz 2). Der Satzname `erstattung_monoton` wird entsprechend `erstattungsHoechstbetrag_monoton`.

## Klasse 3

### 3.1 Lesart „Fälligkeit“ falsch benannt, die eigentliche Lesart fehlt in Kopf und Frage
Kopf (Abschnitt „Was bewiesen ist“, Fälligkeit) nennt als „Lesart des Moduls `Veranlagung`: der 15. des zweitfolgenden Monats“. Das ist der Wortlaut von § 21 Abs 1 Satz 1 („spätestens am 15. Tag … des auf einen Kalendermonat … zweitfolgenden Kalendermonates“), keine Lesart. Die Lesart des Moduls `Veranlagung` (dort im Abschnitt Spannungen, Wortlautfragen) ist eine andere: Für das Quartal nennt der Text keinen eigenen Fälligkeitstag, das Modell nimmt den letzten Kalendermonat des Zeitraums als Eingabe von `faelligkeitstag`. Sie steht in den neuen Dateien nur in der dritten Zeile von „Nicht modelliert“. Die Frage `frage_faelligkeit_jahreswechsel` fragt ausdrücklich nach einem Quartal („das Quartal, das Ende Dezember 2026 endet“) und beantwortet „Im Modell am 15. Februar 2027: der 15. des zweitfolgenden Kalendermonats“, ohne zu sagen, dass bei einem Quartal der Text schweigt und das Modell den Endmonat wählt. Vorschlag: Kopf: „Wortlaut: 15. des zweitfolgenden Kalendermonats; Lesart des Moduls `Veranlagung`: bei einem Quartal zählt der letzte Monat des Zeitraums, und der Tag wird nie auf einen Werktag verschoben“. Frage: diese Lesart im Antworttext nennen. Der Hinweis auf die fehlende Werktagsverschiebung ist richtig und vorsichtig formuliert (er behauptet nichts über das Recht); nur zeigt das Beispiel den Fall nicht, weil der 15. 2. 2027 ein Montag ist. Ein Beispiel mit Sonntag (`faelligkeitstag 2026 9` ist der 15. 11. 2026, ein Sonntag) würde zeigen, was das Modell offen lässt.

### 3.2 `frage_abweichendes_wirtschaftsjahr`: widersprüchliche Annahme, Schluss ist Modellfolge
Die Frage beginnt „Ich habe das Quartal, mein Veranlagungszeitraum weicht aber vom Kalenderjahr ab“. Nach § 20 Abs 1 Satz 3 Z 2 kann ein abweichendes Wirtschaftsjahr nicht wählen, wer das Kalendervierteljahr als Voranmeldungszeitraum hat (`wirtschaftsjahrWahl`); die Annahme der Frage schließt sich nach dem Modul selbst aus. Gemeint ist offenbar „Vorjahresumsatz klein, Wirtschaftsjahr als Veranlagungszeitraum“. Die Antwort „Nein … bei jedem Umsatz der Kalendermonat“ stützt sich auf § 20 Abs 1 Schlussteil Satz 3 („§ 21 Abs. 2 … keine Anwendung“); der Text sagt dort nur, dass Abs 2 nicht gilt, der Monat folgt aus der Grundregel von Abs 1 Satz 1. Die Antwort steht zwar mit „im Modell“, aber ohne diese Begründung; ebenso der Docstring von `abweichung_fuehrt_zum_monat` („§ 20 Abs 1 Schlussteil Satz 3“). Vorschlag: Frage neu fassen („Mein Vorjahresumsatz war klein, ich habe aber ein abweichendes Wirtschaftsjahr als Veranlagungszeitraum gewählt. Gilt für mich das Quartal?“), in der Antwort „Abs 2 findet keine Anwendung, damit gilt die Grundregel des Kalendermonats (Abs 1 Satz 1)“.

## Klasse 4

### 4.1 Name `kleinster_obere` und Satzbau
`gutschriftTag_kleinster_obere_schranke` ist grammatisch falsch (kleinste obere Schranke) und der Satz ist die kleinste obere Schranke der beiden Tage. Vorschlag: `gutschriftTag_kleinste_obere_schranke`. Kopf: „er ist nie früher als beide“ meint „nicht früher als jeder von beiden“; Befund (letzter Aufzählungspunkt): „nie auf einen Tag vor dem Ablauf des Voranmeldungszeitraums und nie früher als der Einreichungstag verlangt“ ist verdreht; bewiesen ist: nicht vor dem Tag nach Ablauf und nicht vor dem Einreichungstag. Außerdem gilt der Satz für alle `Datum`-Werte, auch ungültige (Voraussetzung nirgends genannt; das ist unschädlich, sollte aber im Docstring stehen).

### 4.2 `_monoton` bei Antitonie
`quartal_monoton` und `befreit_monoton_umsatz` sind Antitonie (kleinerer Umsatz erhält das Ergebnis). Das Wort „Monotonie“ im Docstring ist in beiden Fällen mit der Erklärung versehen, aber der Name sagt nicht die Richtung. Vorschlag: `quartal_antiton` bzw. `quartal_bei_kleinerem_umsatz`, `befreit_antiton_umsatz`. `faelligkeitstag_monoton` und `befreit_monoton_hilfsgeschaefte` sind echte Monotonie.

### 4.3 Zählung „vier Voraussetzungen“
Kopf: „wenn alle vier Voraussetzungen vorliegen und der Umsatz ohne Hilfsgeschäfte die Grenze nicht übersteigt“ nennt fünf Dinge. `befreit_gdw` hat vier Bedingungen: Kleinunternehmer, Veranlagungszeitraum weicht nicht ab, `umsatz ≤ grenze + hilfs`, Steuer 0. Kopf auf diese vier umstellen.

### 4.4 Satzname `erstattung_monoton` ist nicht eindeutig
`AustrianLawLean.ASVG.Kostenerstattung` hat einen Satz gleichen Namens (anderer Namensraum). AGENTS.md verlangt eindeutige Satznamen im ganzen Projekt; im Kopf ist `erstattung_monoton` ohne Modul geschrieben, der Link wäre mehrdeutig. Mit 2.2 umbenennen löst das.

### 4.5 Beispiele: Gegenseite fehlt
* Höchstbeträge (`example` am Ende des Abschnitts): zeigt nur den Fall, in dem der kleinere Wert der Sitzstaat bzw. der vorangemeldete Betrag ist (`erstattungsHoechstbetrag 100000 60000 = 60000`, `rueckwirkenderUeberschuss 80000 50000 = 50000`). Die andere Seite (beantragt kleiner als Sitzstaat, festgesetzt kleiner als vorangemeldet) und Gleichheit fehlen; das Basismodul hat sie in `erstattung_beispiele`, die Beispiele hier sollten sie selbst zeigen, sonst bleibt `erstattung_le_beantragt` ohne Beispiel, in dem der Betrag bestimmend ist.
* Gutschrift: der Randfall Einreichung genau am Tag nach Ablauf (1. 2. 2026 für Ende Jänner) fehlt; das Ergebnis ist in beiden Zweigen gleich, trennt aber die `≤` von `<`.
* Fälligkeit: Ende Oktober (nicht über den Jahreswechsel) und Ende Dezember sind gezeigt, die Gegenseite der Grenze `endMonat ≤ 10` (Ende November) steht nur in der Frage; im `example` selbst fehlt sie.

### 4.6 Fragen: Antwort nennt die Gegenseite des Beweises nicht
* `frage_quartal_grenze`: „Ja.“ ohne „im Modell“ und ohne die Annahme, dass der Vorjahresumsatz sich auf Umsätze nach § 1 Abs 1 Z 1 und 2 bezieht (Wortlaut § 21 Abs 2); die Frage sagt nur „Umsatz“. Die anderen drei Fragen sagen „im Modell“.
* `frage_hilfsgeschaefte`: Der zweite Teil des Beweises (75 000,01 Euro Gesamtumsatz mit 20 000 Euro Hilfsgeschäften ist nicht befreit) steht nicht im Antworttext. Ein Satz „bei 75 000,01 Euro wäre sie nicht befreit“ ergänzen.
* Die Kleinunternehmerfrage nennt als Annahme „keine zu entrichtende Steuer“ und „Veranlagungszeitraum nicht abweichend“ nur im zweiten Fall (Fragetext sagt es nicht). Ergänzen: „Mein Veranlagungszeitraum ist das Kalenderjahr.“

### 4.7 Befund zur Befreiung: Satzaussage `hilfs > umsatz`
Der Befund „übersteigen sie den Umsatz, ist die Befreiung nur an die übrigen Voraussetzungen geknüpft“ stimmt für das Modell (Nat-Subtraktion kappt auf 0), ist aber eine Eigenheit der Eingabe, keine Aussage des Gesetzes (Hilfsgeschäfte größer als der Gesamtumsatz sind unmöglich, wenn sie darin enthalten sind). Besser: „unmögliche Eingabe, das Modell rechnet sie wie Umsatz 0 (siehe AGENTS.md: unmögliche Eingaben abfangen)“. Das Basismodul fängt sie nicht ab; hier nur benennen.

## Geprüft ohne Fund

* `voranmeldungszeitraum_quartal_gdw`: echte Äquivalenz, Annahmen im Satz. `wahl_fuehrt_zum_monat`, `abweichung_fuehrt_zum_monat`: Allaussage über `umsatz` (und `weicht` bzw. `wahl`), Benennung stimmt.
* `faelligkeitstag_gueltig`, `faelligkeitstag_zwei_monate_spaeter`: Voraussetzung 1 ≤ m ≤ 12 steht im Satz und im Kopf; Rechnung über den Jahreswechsel stimmt (Beispiel Ende Dezember und Ende Oktober).
* `befreit_gdw`: echte Äquivalenz, Richtung `≤` stimmt mit § 21 Abs 6 Satz 1 („nicht übersteigen“) überein; Beispiel zeigt beide Seiten (75 000 und 75 000,01 Euro bei 20 000 Euro Hilfsgeschäften).
* `einfuhrumsatzsteuer_zwei_monate_vorher`: Voraussetzung (`1 ≤ j`, Monat 1 bis 12) im Satz; Beispiele über den Jahreswechsel (Jänner und Dezember).
* Rechtsprechung: „Keine eigene“ ist richtig; keine Zitate aus Rechtssätzen, keine „…“-Zitate mit Wortlaut außer dem Verweis auf Normstellen.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: „mehr Umsatz befreit nie“ im Kopf | Kopf umformuliert (ein kleinerer Umsatz befreit nie weniger); Sätze `quartal_antiton_umsatz`, `befreit_antiton_umsatz` umbenannt (Antitonie) |
| Klasse 2: Sätze über den Höchstbetrag als „Erstattung“, doppelter Name `erstattung_monoton` | umbenannt in `hoechstbetrag_le_beantragt`, `hoechstbetrag_le_sitzstaat`, `hoechstbetrag_monoton`; Docstrings sagen „Höchstbetrag“ |
| Klasse 3: Lesart letzter Monat des Quartals fehlte | im Kopf und in Frage 3 genannt |
| Klasse 3: Frage 2 mit widersprüchlicher Annahme | neu gefasst (kleiner Umsatz, abweichendes Wirtschaftsjahr); Begründung über Grundregel Abs 1 Satz 1 |
| Klasse 4: Name `gutschriftTag_kleinste_obere_schranke`, Befund zur Gutschrift, „alle vier Voraussetzungen“, Befund zu `hilfs > umsatz` | Name korrigiert, Befund neu gefasst, Aufzählung statt Zahl, Befund gestrichen |
| Klasse 4: Gegenseiten der Beispiele, „im Modell“ in Frage 1 | Beispiele zu Höchstbeträgen und Gutschrift (Grenzfall 1. 2.) ergänzt, Fragen 1 und 4 ergänzt |
