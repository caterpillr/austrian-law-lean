# Review: Katastrophenhilfe NÖ, Wien, Steiermark (29. 12. 2026)

Gegenprüfung: zuerst blind nur am Gesetzestext, dann gegen `NOeKHG`, `WrKHG`, `StmkKSG` und `Fragen/KatastrophenhilfeLaender.lean`. Ohne lake und Gate.
Klassen: 1 falsches Ergebnis, 2 fehlende Bedingung, 3 Wortlaut oder Beweis behauptet mehr, 4 Stil.

## Befunde

| Stelle | Kl. | Befund | Gesetzestext |
| --- | --- | --- | --- |
| `NOeKHG/Entschaedigung.lean:116` `gerichtsweg` (Satz `noekhg_gerichtsweg_grenze`) | 1 | `Datum.le` gibt `ja` schon am gleichnamigen Tag, an dem das Jahr noch läuft; richtig erst am Folgetag. Zudem ist der 1. 6. 2019 ein Samstag (rückte die Frist, dann erst ab 4. 6.). | § 21 Abs 2: „innerhalb eines Jahres ab Geltendmachung eine gütliche Einigung anzustreben. Wird keine Einigung erzielt, so kann …“ |
| `WrKHG/Entschaedigung.lean:105` `gerichtsweg` (`wrkhg_gerichtsweg_grenze`) | 1 | Anmeldung 1. 3. 2021: am 1. 9. 2021 kann noch fristgerecht eine Vereinbarung zustande kommen; `ja` erst ab 2. 9. Freier letzter Tag wird nicht behandelt. | § 22 Abs 2: „binnen sechs Monaten ab Anmeldung einer Forderung keine Vereinbarung … erzielt wird“ |
| `StmkKSG/Entschaedigung.lean:78` `gerichtsweg` (`stmkksg_gerichtsweg_grenze`) | 1 | Ebenso: am 1. 12. 2010 läuft die Frist noch; `ja` erst ab 2. 12. | § 15 Abs 2: „innerhalb von sechs Monaten ab Anmeldung keine Übereinkunft erzielt wird“ |
| `Fragen/…:47` `frage_wien_gericht`, `:63` `frage_stmk_gericht` | 1 | Antworten „Ab dem 1. September 2021“ bzw. „Ab dem 1. Dezember 2010“ um einen Tag zu früh. | wie oben |
| `StmkKSG/Entschaedigung.lean:78` `gerichtsweg` | 2 | Fragt nicht, ob rechtzeitig angemeldet wurde: `ja` auch für einen verfallenen Anspruch (auch Antwort in `frage_stmk_gericht`). | § 15 Abs 2: „bei sonstigem Verlust binnen sechs Monaten“; „können solche Ansprüche … geltend gemacht werden“ |
| `NOeKHG/Entschaedigung.lean:147` `landSchadenersatz` | 2 | `ja` („Land zahlt“) allein aus „nicht anderweitig abgegolten“; keine Eingabe für: in der Katastrophenhilfe tätig, bei Durchführung der Verpflichtung, Schaden an Leben oder Gesundheit. | § 20 Abs 3: „eine in der Katastrophenhilfe tätige Person bei Durchführung ihrer … Verpflichtung an ihrem Leben oder an ihrer Gesundheit Schaden“ |
| `WrKHG/Entschaedigung.lean:87` `entschaedigung .massnahmeSchaden` | 2 | Nachweisbarkeit des Schadens fehlt (weder Eingabe noch „Nicht modelliert“). | § 18: „Der nachweisbare Schaden ist gemäß § 22 zu ersetzen.“ |
| `NOeKHG/Entschaedigung.lean:53` (Kopf) | 3 | „Für Maßnahmen, Auslöser und Umstände davor antwortet das Modell `offen`“ gilt nur für `anspruchNoe` und `geltendmachungRechtzeitig`; `anspruch`, `kostenersatz`, `landSchadenersatz`, `gerichtsweg` prüfen kein Datum (`Fragen` nutzt `anspruch`). | — |
| `WrKHG/Entschaedigung.lean:50` (Kopf) | 3 | „Für Vorfälle davor … `offen`“ gilt nur für `schadenFristEingehalten`, nicht für `entschaedigung`, `gerichtsweg`, `kostenersatz`. | — |
| `StmkKSG/Entschaedigung.lean:32` (Kopf), auch `Fragen/…:54` | 3 | „beginnt mit der Kenntnis vom Anspruch, nicht mit dem Schaden“ steht nicht im Gesetz; Gegenstand der Kenntnis ist offen (als Lesart nennen). | § 15 Abs 2: „binnen sechs Monaten ab Kenntnis“ |
| `StmkKSG/Strafen.lean:8` (Kopf) | 3 | `LST40004954` gilt laut RIS-Liste ab 1. April 2006, nicht ab 6. April (auch § 21 Abs 3: 1. April 2006). | § 21 Abs 3: „das ist der 1. April 2006“ |
| `WrKHG/Entschaedigung.lean:124` `schadenFristEingehalten` | 4 | Name sagt „Frist eingehalten“, liefert aber auch bei versäumter Frist mit Nachweis `ja` (eher `anspruchGeltendZuMachen`). | § 23 Abs 2 Satz 2 |
| `geltendmachungRechtzeitig`, `anmeldung`, `schadenFristEingehalten` | 4 | Ungesagt, ob der Eingabetag Einlangen oder Postaufgabe ist (AVG § 33 Abs 3, dessen Abs 2 der Kopf heranzieht). | — |
| `Fragen/…:29` | 4 | Frage „Bis wann“, Antwort beginnt mit „Ja“. | — |

## Vorschlag zur Behebung der Klasse 1

`Datum.le x tag` durch `Datum.lt x tag` ersetzen (Fristende nach der im Projekt üblichen Verschiebungsregel, am freien Tag `offen` oder gerückt), Grenzsätze
und die beiden Antworten um einen Tag nachziehen; in NÖ ein Grenzbeispiel an einem Werktag wählen.

## Gegengeprüft, ohne Befund

* NÖ § 21 Abs 1 (Verpflichtete nach §§ 16, 17; „ausschließlich oder überwiegend“), Abs 2 Satz 1 (ein Jahr, 1. 3. 2029 Donnerstag, 5. 5. 2029 Samstag → 7. 5.), § 20 Abs 4 (ohne „mutwillig“, richtig).
* NÖ § 22: beide Tatbestände, Betreiber nur bei Z 1, bis 3.600 Euro, Ersatzfreiheitsstrafe als nicht gerechnet genannt.
* Wien § 21 Abs 2, § 22 Abs 1 (Ausschluss nur für § 18, „insoweit“), § 23 Abs 2 (Beginn Schadenseintritt, 5. 11. 2021 Freitag), § 25 (10.000 / 20.000 Euro, Fassungsdaten).
* Steiermark § 15 Abs 1 und Anmeldefrist (1. 12. 2010 Mittwoch), § 18 (3.634 / 36.336 Euro, offene Erschwernis → `none`, fünf Ziffern).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Klasse 1: `gerichtsweg` gibt am Jahrestag (bzw. Endtag der sechs Monate) `ja`, obwohl die Frist noch läuft | Behoben in NOeKHG, WrKHG, StmkKSG: `Datum.lt` statt `Datum.le`; am Endtag `offen`; Theoreme und Fragen angepasst (Wien/Steiermark ab dem Folgetag). |
| Klasse 2: Stmk `gerichtsweg` ohne Verlust-Bedingung | Behoben: Parameter `rechtzeitig` (Wertung); verspätete Anmeldung `nein`. |
| Klasse 2: NÖ `landSchadenersatz` ohne die übrigen Voraussetzungen | In den Kopf geschrieben: nur Nachrang modelliert, `ja` heißt „Nachrang steht nicht entgegen“. Die übrigen Voraussetzungen bleiben nicht modelliert. |
| Klasse 2: Wien § 18 „nachweisbar“ | In „Befunde“ und „Nicht modelliert“ aufgenommen (Eingabe, nicht geprüft). |
| Klasse 3: Datumsprüfung in Kopf-Befunden zu allgemein | Kopf beschreibt jetzt genau, welche Funktion das Datum prüft (NÖ: `anspruchNoe`, `geltendmachungRechtzeitig`; Wien: `schadenFristEingehalten`). |
| Klasse 3: Stmk „ab Kenntnis“ als „Kenntnis vom Anspruch“ | Als Lesart gekennzeichnet, Gesetzeswortlaut „ab Kenntnis“ zitiert. |
| Klasse 3: Stmk Fassungsdatum 6. April 2006 | Korrigiert auf 1. April 2006 (RIS-Liste). |
| Klasse 4: `schadenFristEingehalten` mit Nachweis nach verpasster Frist | Gewollt (§ 23 Abs 2 Satz 2); Doku unverändert. |
| Klasse 4: Eingang oder Absendung | Offen; Eingabe ist der Tag des Einlangens (Lesart, im Kopf benannt, Stmk-Anmeldung ebenso). |
| Klasse 4: NÖ-Frage „Bis wann“ beginnt mit „Ja“ | Gewollt: Antwort beginnt mit Ja, Frist nennt den Tag. |

## Nachtrag vor der Einreichung (Durchsicht aller Paragraphen)

| Fund | Erledigung |
|---|---|
| NÖ § 10 Abs 2: Entschädigung auch für die Duldung von Signalanlagen | Docstring von `anspruch` und Befund erfassen den Fall |
| NÖ § 17 Abs 5: kostenlose Überlassung | Docstring von `anspruch` und Befund nennen die Ausnahme |
| Kopf der NÖ-Strafen nennt „interne Notfallpläne“ | berichtigt |
| Wien: VfGH nicht abgefragt | aus den Köpfen gestrichen |
| Wien `gerichtsweg` ohne Verschiebung am freien Tag | als Lesart benannt |
