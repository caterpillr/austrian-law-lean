# Review: Tiroler Bergsportführergesetz, Ausbildung, Verleihung, Verband, Aufsicht, Aufsichtsorgane

Unabhängige Gegenprüfung. Zuerst wurden aus dem Gesetzestext (RIS-Gesamtfassung vom 29. 12. 2026) eigene Antworten und Grenzfälle
gebildet, dann das Modell gelesen. Zusätzlich gelesen: Stellen der Tiroler Bergsportführerverordnung (10000275, §§ 1, 4, 9, 24a, 24l,
25, 26) und die zwischengespeicherten Volltexte des LVwG Tirol. Kein `lake`, kein RIS-Abruf; Lean-Aussagen sind gelesen, nicht gebaut.

Geprüft: `TirBSFG/{Ausbildung,Verleihung,Verband,Aufsicht,Aufsichtsorgane}.lean`, `Fragen/BergsportTirolAusbildung.lean`.

Die Termine für 2026 (Einberufung 15./16. 6., Verständigung 8./9. 6., sechs Wochen bis 13. 7., Wahlanfechtung 15. 6., auch bei Wahl
am Samstag, 30. 5., zwei Monate bis Samstag, 1. 8.) stimmen mit der eigenen Rechnung überein. Die Wortlautzitate in „…“ stehen im
Gesetzestext; nur die Lesartwörter „eines … eines … eines“ und „nur … wenn“ sind keine wörtlichen Zitate.

## Klasse 1: falsches Ergebnis

### 1.1 Anwärterprüfung: ersetzende und anerkannte Prüfungen führen zu „abgelehnt“

`Ausbildung.lehrgang`, Feld `Bewerber.anwaerterpruefung`, `anwaerterpruefung_nur_fuer_sportkletterlehrer`,
`Fragen.BergsportTirolAusbildung.frage_kletterlehrer_ohne_anwaerter`.

§ 25f Abs 5 lässt die Sportkletterlehreranwärterprüfung durch Verordnung ersetzen, Abs 6 (mit § 11 Abs 7) lässt andere Prüfungen
anerkennen. § 26 Abs 7 und 8 der Verordnung: Die Berg- und Schiführerprüfung und die Abschlussprüfung Instruktor Sportklettern
ersetzen die Anwärterprüfung „zur Gänze“. Gegenbeispiel: Ein Berg- und Schiführer ohne eigene Anwärterprüfung darf in den Lehrgang;
das Modell lehnt ab, und die Frage antwortet ohne Vorbehalt „Nein“.

Vorschlag: Feld als „abgelegt, ersetzt (§ 25f Abs 5) oder anerkannt (§ 25f Abs 6)“ fassen (besser als `Wertung` mit Beispiel),
Frage auf „weder abgelegt noch durch eine andere Prüfung ersetzt“ umstellen, § 26 der Verordnung im Kopf nennen.

### 1.2 Freiwillige Mitglieder als Rechnungsprüfer wählbar

`Verband.rechnungsprueferWaehlbar`. § 26 Abs 7: Freiwillige Mitglieder und Ehrenmitglieder sind bei der Wahl der Organe weder
wahlberechtigt noch wählbar; Rechnungsprüfer sind Organe (§ 28). Die Funktion nimmt nur `mitglied : Bool`; ein freiwilliges Mitglied
außerhalb des Ausschusses ergibt `true`.

Vorschlag: Parameter `art : Option Art` und `stimmberechtigt` verlangen, Satz für `.freiwillig`.

## Klasse 2: fehlende Voraussetzung, Prosa gegen Satz

### 2.1 Umlaufbeschluss ohne Dringlichkeit

`Verband.umlaufAngenommen` trägt `@key …/p30/abs6/satz1`. Satz 1 erlaubt den Umlauf nur „In dringenden Fällen“; dafür gibt es weder
Eingabe noch Annahme. Ein nicht dringlicher Umlauf liefert `some true`. Vorschlag: Eingabe `dringend : Wertung`, Ergebnis nicht
„angenommen“, wenn sie fehlt. Offen und unerwähnt ist auch, ob das Quorum des Abs 5 im Umlauf gilt.

### 2.2 Spät aufgehobener Beschluss

`Aufsicht.beschlussWirksam`, `aufgehoben_nie`. `aufgehoben = true` ergibt immer `.nein`. § 36 Abs 5: Ohne Aufhebung innerhalb der
sechs Wochen wird der Beschluss mit Ablauf der Frist wirksam. Einlangen 1. 6. 2026, Aufhebung erst im September: Das Modell sagt
„nie wirksam“. Vorschlag: `aufgehobenAm : Option Datum` und nur eine fristgerechte Aufhebung zählen (spätere: nicht `.nein`).

### 2.3 Verlängerung der Ausbildungsfrist kumulierbar

`Ausbildung.verlaengerung alt neu`. Verlängert werden darf die durch Verordnung festgelegte Frist um höchstens ein Jahr. Mit „altem
Ende“ als Eingabe geht nach einer Verlängerung um ein Jahr eine zweite durch. Außerdem ergibt `neu` vor `alt` die Wertung
`begruendet`. Vorschlag: Parameter als Ende der Verordnungsfrist benennen und so dokumentieren, `neu ≤ alt` abfangen.

### 2.4 Rechtsprechung zum Versicherungsschutz verallgemeinert

`Verband.versicherungsschutz`, `genannt_versichert`. LVwG-2023/29/0988-7 stützt das Ergebnis ausdrücklich „aufgrund des vorliegenden
Versicherungsvertrages“ (Gruppenversicherung des Verbandes bei einem bestimmten Versicherer). Die Funktion gibt für jedes genannte
Mitglied ohne Zeit- und Vertragsbezug `.ja`. Zudem steht `@key …/p26/abs6/satz1` (Beitragspflicht) an einer Definition, die diesen
Satz nicht umsetzt. Vorschlag: Eingabe „Vertrag wie im entschiedenen Fall“ (sonst `.offen`), `@key` entfernen und den Satz als
nicht modelliert führen.

### 2.5 Frage zum Bergwanderführer: „Ja“ gilt nicht trotz aller Ausnahmen

`Fragen.BergsportTirolAusbildung.frage_bergwander_alte_pruefung`. „In Tirol vor mehr als vier Jahren bestanden“ umfasst die Prüfung
nach § 18 des Tiroler Bergführergesetzes; dort schließt § 38 Abs 3 ohne Winterfortbildung aus. Die Antwort beginnt trotzdem mit „Ja“,
und der Satz beweist den Fall `altePruefung = false`, während sein Name „alte Prüfung“ sagt. Vorschlag: Frage auf „die
Bergwanderführerprüfung nach diesem Gesetz“ einschränken, Satz umbenennen.

## Klasse 3: kleinere Fehler

1. `Aufsichtsorgane.erloschen` hat kein `@key …/p25n/abs1`, und Abs 1 steht auch nicht unter `@nicht-modelliert`; der Absatz ist
   ohne Zuordnung. Vorschlag: `@key …/abs1/satz1`, `lita` bis `litc`.
2. `@key` breiter als die Definition: `Verband.ersatzVollstaendig` (`abs1/satz4`, Vertretung im Verhinderungsfall),
   `Verband.praesidentWaehlbar` (`abs1/satz4`, Vertretung durch den Vizepräsidenten), `Verband.geschaeftsfuehrend` (`abs1/satz1`,
   fünf Jahre werden nicht gerechnet), `Ausbildung.lehrgang` (§ 25g Abs 4 Satz 5, sinngemäße Geltung von § 25e Abs 5 bis 7; Satz 4
   der §§ 10 und 23, Kommission). Vorschlag: Bereiche kürzen oder die Sätze als nicht modelliert führen.
3. `Aufsicht.lean` (Kopf, „Geltungsbeginn“) nennt `einberufungVerlangtRechtzeitig`, `Verband.einberufungsPflicht` nennt
   `Aufsicht.einberufungRechtzeitig`. Beide Namen gibt es nicht; der Namenscheck der Webseite wird daran scheitern. Richtig:
   `einberufungVerlangtMitglieder`.
4. `Ausbildung.praktikum` (§ 10): § 4 Abs 3 der Verordnung verlangt für das sechswöchige Praktikum die unmittelbare Leitung und
   Aufsicht eines Berg- und Schiführers; `⟨42, 0, 0, 0, true, false⟩` gilt als erfüllt. „Während der Zeit der Ausbildung“ ist weder
   Eingabe noch Annahme (§§ 10, 23, 25g). Vorschlag: als Annahme nennen oder Eingaben ergänzen.
5. `Ausbildung`, Annahme 3: Nach § 1 Abs 2 und 4 der Verordnung ist die Eignungsprüfung „bestanden“ oder „nicht bestanden“, und erst
   die bestandene berechtigt zur Teilnahme. `.offen` bei erfolgloser Prüfung ist schwächer als das Recht. Vorschlag: Verordnung
   lesen und entscheiden oder den Grund im Kopf nennen.
6. Mitgliedschaft und Disziplin: `Verband.ordentlichAlsAnwaerter` kennt den Ausschluss (§ 35 Abs 6 lit c) nicht. Vorschlag: Eingabe
   oder unter „Nicht modelliert“.
7. Unmögliche Eingaben: `Aufsicht.antragRechtzeitig` und `amtswegigNochZeitlich` geben `.ja` für Tage vor der Wahl,
   `einberufungVerlangtLandesregierung` für eine Einberufung vor dem Verlangen. Vorschlag: abfangen.
8. `Verband`, Annahme 5: „keine Handlung an ihrem Ende“ trifft nicht zu, bis zum Ablauf der Woche kann der Verzicht noch
   zurückgenommen werden. Ob das Ende an einem freien Tag rückt, ist nach den Projektregeln eher offen zu führen oder die Lesart
   entsprechend zu begründen.

## Klasse 4: Prosa

1. `Befugnis.lean`, „Nicht modelliert“: Die §§ 10, 11, 18 bis 21, 23, 24, 25b, 25e bis 34 und 36 stehen noch als nicht modelliert.
2. `Verleihung.alte_bergwanderpruefung_ohne_winter`: Eine Prüfung von 2015 kann nicht nach dem 1998 außer Kraft getretenen
   Bergführergesetz abgelegt sein. Eigenes Muster mit früherem Datum verwenden.
3. `Verband.umlauf_schweigen_lehnt_ab` und `frage_umlauf_schweigen`: 17 Befragte, obwohl der Antrag „allen übrigen Mitgliedern“
   zugeht (bei 17 Mitgliedern höchstens 16).
4. `Verleihung.unter_achtzehn`: Die Volljährigkeit folgt für den Bergwanderführer aus § 16 Abs 1 lit a, nicht aus § 4.
5. `Aufsichtsorgane.Widerrufslage.wiederholtVerletzt`: „nicht oder nicht ordnungsgemäß“ verkürzt zu „nicht ordnungsgemäß“.
6. `Aufsicht.einberufungVerlangtMitglieder`: Die Klammer „(`nein` heißt hier nicht ‚verspätet‘: `none`)“ ist unverständlich.
7. Den neuen Modulen fehlt `## Befunde`. `ersatzvornahme_gdw` entfaltet nur die Definition und sollte nicht Schlüsselsatz der
   Modultabelle sein.
8. `Verleihung`, Rechtsprechung: Bei LVwG-2021/47/0691-13 fehlt der Ausgang (Beschwerde abgewiesen).

## Prüfblatt

Die Verordnung 10000275 fehlt unter den mitgeprüften Vorschriften; sie ändert das Ergebnis 1.1 und berührt 3.4 und 3.5. Ihr § 25
Abs 4 erwähnt außerdem eine Fortbildung nach Art II Abs 4 des Gesetzes (idF LGBl 71/2014) für Bergwanderführer; diese
Übergangsbestimmung steht nicht in der Gesamtfassung und wurde nicht gelesen.

Nachgelesen und als „keine Wirkung“ bestätigt: §§ 6, 34, 36a. Wiederholte Rechtsprechungsprüfung: LVwG-2023/29/0988-7 (siehe 2.4);
die Entscheidungen 2024/29/1973-9 und 2025/41/0722-2 zeigen, dass nicht zahlende Mitglieder aus der Versicherung gestrichen werden
können, was zur Fassung „genannt“ passt, aber den Vertragsbezug nicht ersetzt.

Keine Rechtsauskunft. Siehe README.

## Erledigung

Jeder Fund wurde gegen den Gesetzestext (für 1.1, 3.4, 3.5 auch gegen die Verordnung 10000275) geprüft.

| Fund | Was getan wurde |
| --- | --- |
| 1.1 | Feld `anwaerterpruefung` unterscheidet abgelegt, ersetzt, anerkannt, keiner; Satz `anwaerterpruefung_ersetzt_oder_anerkannt`; Frage eingeschränkt; Verordnung im Kopf genannt. |
| 1.2 | `rechnungsprueferWaehlbar` nimmt die Art der Mitgliedschaft und verlangt ein ordentliches Mitglied. |
| 2.1 | Eingabe `dringend : Wertung`; das Quorum im Umlauf ist als offen im Kopf genannt. |
| 2.2 | `beschlussWirksam` nimmt den Tag der Aufhebung; spätere Aufhebung ergibt ab diesem Tag `offen`. |
| 2.3 | Parameter ist das Ende der Verordnungsfrist; ein nicht späteres neues Ende ist `nein`. |
| 2.4 | Zweite Eingabe zum Vertrag; `@key` entfernt. |
| 2.5 | Frage auf die Prüfung nach dem Tiroler Bergsportführergesetz eingeschränkt, Satz umbenannt. |
| 3.1 | `@key p25n/abs1` an `erloschen`. |
| 3.2 | Schlüssel gekürzt, übrige Sätze als nicht modelliert geführt; `amtsdauerEnde` rechnet die fünf Jahre. |
| 3.3 | Namen berichtigt. |
| 3.4 | Aufsicht im Praktikum auch beim Berg- und Schiführer verlangt (§ 4 Abs 3 der Verordnung); Zeit der Ausbildung im Docstring. |
| 3.5 | `offen` bleibt; Grund im Kopf (für Schluchtenführer und Sportkletterlehrer ist die Verordnung dazu nicht gelesen). |
| 3.6 | Ausschluss nach § 35 Abs 6 lit c unter „Nicht modelliert“. |
| 3.7 | Tage vor dem Ereignis ergeben `offen` (`vor_dem_ereignis_offen`). |
| 3.8 | Fällt der siebte Tag auf einen freien Tag, gibt es kein Datum, außer ein genannter Zeitpunkt liegt nach dem spätesten Ende. |
| 4.1 | „Nicht modelliert“ in `Befugnis.lean` neu geschrieben. |
| 4.2 | Beispiel mit Prüfung von 1995. |
| 4.3 | 16 Befragte; Frage nennt den Landesausschuss. |
| 4.4 | Docstring nennt § 16 Abs 1 lit a. |
| 4.5 | „nicht oder nicht ordnungsgemäß“. |
| 4.6 | Docstring neu gefasst. |
| 4.7 | `## Befunde` ergänzt; `ersatzvornahme_gdw` nicht mehr Schlüsselsatz. |
| 4.8 | Ausgang der Beschwerde ergänzt. |

Zum Prüfblatt: Die Verordnung 10000275 ist dort jetzt genannt. Art II Abs 4 LGBl. Nr. 71/2014 (erwähnt in § 25 Abs 4 der
Verordnung) wurde nicht gelesen.
