# Review (PR): K-DRG 1994 §§ 69 bis 82 und drei Zeilen der Seite Fristen

Geprüft: `KtnDRG/Erholungsurlaub.lean`, `KtnDRG/Freistellungen.lean`, `Fragen/KtnDienstrechtUrlaub.lean`, `Alltagsfristen/KtnDRG.lean`, `site/beitraege/fristen/KtnDRG.md` gegen den Gesetzestext (Fassung 31. 12. 2026) und die zwischengespeicherten früheren Fassungen von §§ 79c und 80. Zuerst Fragen und Signaturen selbst beantwortet, dann verglichen. Alle Wortlautzitate „…“ der beiden Module stehen wörtlich im Text. Die sechs Antworten in `Fragen` stimmen im Kern. Nicht geprüft: RIS, Rechtsprechungsangaben, Gate, Build.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zum Gesetz)

1. `Freistellungen.sabbaticalAntrag` und Zeile „ein Sabbatical beantragen“ (`ktn_sabbatical_drei_monate`): Nach der Übergangsbestimmung zu § 82 (Anlage 11) genügt für Beamte, die durch Erklärung nach § 15b ausscheiden und vor dem 1. September 1965 geboren sind, der Antrag „spätestens einen Monat vor Beginn der Rahmenzeit“. `sabbaticalAntrag ⟨2027,5,3⟩ ⟨2027,7,1⟩` = `.nein`, für diese Gruppe ist der Antrag rechtzeitig. Die Zeile sagt ohne Einschränkung „Der Antrag ist zu spät“. Die Erledigung des früheren Fundes 8 hat nur Dauer, Rahmenzeit und `freistellungAb` erfasst. Vorschlag: `sabbaticalAntrag` erhält `ruhestandsUebergang` (dann `none` oder ein Monat), die Zeile nennt die Ausnahme.
2. Zeile „eine Frühkarenz („Papamonat“) melden“: § 79c Abs 4 verlangt die Meldung vier Wochen vor dem Antritt „bzw. spätestens am Tag der Annahme an Kindes Statt oder der Übernahme in unentgeltliche Pflege“. Die Zeile sagt ohne diese Ausnahme „4 Wochen“ und „Die Meldung ist zu spät“. `meldungRechtzeitig` rechnet den Fall richtig (`beiAnnahme = true`). Vorschlag: in der ersten Spalte ergänzen „(bei Adoption oder Pflegekind: spätestens am Tag der Annahme)“ und den Satz `ktn_fruehkarenz_vier_wochen` um diesen Fall erweitern (Zeilensumme neu).
3. `Erholungsurlaub.anteilig` und `@nicht-modelliert 20000360/p71/abs1/z3`: Dort steht, der verlängerte Dienstplan (§ 71 Abs 1 Z 3) sei „in der Eingabe `anteilig` enthalten“. `anteilig` gibt aber bei `voll < teil` `none` (Beispiel `anteilig 224 41 40 = none`). Ein verlängerter Dienstplan lässt sich damit nicht rechnen. Vorschlag: `teil > voll` zulassen oder Z 3 als nicht modelliert bezeichnen.
4. `Erholungsurlaub`, Kopf „Geltungsbeginn“: „COVID-19-Krise (§ 306 Abs 12)“ ist die falsche Fundstelle. § 306 hat nur einen Satz zum Vorrückungsstichtag. Die Regel ist Abs 12 der Inkrafttretens- und Übergangsbestimmungen in Anlage 11 (Artikel XXVII, LGBl Nr 29/2020 iVm 117/2020). Sie gilt zudem nur für Urlaub, der bis 31. 12. 2019 nicht verbraucht werden konnte, nicht allgemein für „ältere Urlaubsjahre“.

## Klasse 3 (überzogen oder unvollständig)

5. Zeile „Erholungsurlaub verbrauchen“: Die Verlängerungsgründe nennen dienstliche Gründe, Krankheit und Karenz, nicht das Beschäftigungsverbot (§ 74 Abs 1 Satz 2, auch Unfall und Gebrechen nach § 56 Abs 2). Bei Beschäftigungsverbot verfällt der Urlaub trotz Hinwirkens erst ein Jahr später. Beschäftigungsverbot ergänzen.
6. `theorem sabbatical_fruehestens` („frühestens ein Jahr nach Beginn“) und `wartejahre`: Für die Übergangsgruppe gelten sechs Monate. `wartejahre` hat keine Sperre und keinen Hinweis im Docstring. `freistellungAb` und `wartejahre` nehmen auch unmögliche Rahmenzeiten (1 oder 6 Jahre) an und liefern ein Datum.
7. `Erholungsurlaub`, erster Befund und `frage_ktn_krank_im_urlaub`: § 76 Abs 3 schadet nur eine „dem Erholungszweck des Urlaubes widersprechende Erwerbstätigkeit“. Befund („keine Erwerbstätigkeit“) und Antwort („keine Nebenarbeit“) lassen diese Einschränkung weg und verneinen zu viel.
8. `theorem krank_ab_viertem_tag`: Docstring „ab vier Tagen alle Dienstplanstunden“, bewiesen sind nur die Fälle 3 und 4 Tage bei erfüllten Bedingungen.
9. `Freistellungen.karenzurlaubNichtAusgeschlossen` („nichts Gesetzliches entgegen“): prüft die Höchstdauer nach § 79 Abs 1c nicht und gibt auch nach zehn Jahren `.ja`. Im Docstring nennen.
10. `antragPflegeKindRechtzeitig`: bei höchstens drei Monaten `.ja` auch für einen Antrag nach Beginn (`3 0 ⟨2027,3,10⟩ ⟨2027,3,1⟩`). Das Gesetz sagt nur, dass Abs 5 hier keine Frist setzt.
11. `karenzEnde` im Fall `pflegeBehindertesKind`: nennt nur die Altersgrenze des Beamten, nicht das Ende mit dem 40. Geburtstag des Kindes (§ 79a Abs 1 Z 1, in `anspruchKind`). Im Docstring nennen.
12. §§ 78 und 81 stehen weder im Modell noch unter „Nicht modelliert“, obwohl die Überschriften „§§ 69 bis 77“ und „§§ 79 bis 82“ den Bereich abdecken (§ 81 liegt darin). Ebenso fehlt unter „Nicht modelliert“ der Zeitraum nach § 79c Abs 1 (bis Ende des Beschäftigungsverbots der Mutter), während der Schlüssel `p79c/abs1/satz1` gesetzt ist.

## Klasse 4 (klein)

13. `verbrauchGrenzeEingehalten`: `monate` ist nicht begrenzt (`224 24 448` = `true`); `begonneneMonate` sperrt über zwölf.

## Ausgelassene Bestimmungen

§ 76 Abs 5 (Pflege während des Urlaubs), § 79 Abs 6 und § 81 Abs 1 (abändernde Anordnung): Sie ändern kein modelliertes Ergebnis, da die Funktionen die eigene Krankheit und die gesetzlichen Grenzen betreffen.

## Frühere Erledigung (`reviews/2027-01-01-krnt-dienstrecht-urlaub.md`)

Nachgelesen: Funde 1 bis 7, 9 und 11 bis 13 sind umgesetzt und tragen. Fund 8 ist nur teilweise umgesetzt (oben 1 und 6). Fund 10 ist umgesetzt, aber mit der verkürzten Bedingung (oben 7). Die Angabe zum früheren § 80 Abs 6 (auch Abs 1 lit a) stimmt mit den alten Fassungen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `sabbaticalAntrag` hat die Eingabe `einMonatUebergang` (ein Monat); Zeile, Satz und Beispiel nennen die Ausnahme. |
| 2 | Zeile „Frühkarenz“ nennt Adoption und Pflegekind; `ktn_fruehkarenz_vier_wochen` um den Fall erweitert. |
| 3 | `@nicht-modelliert p71/abs1/z3` sagt jetzt, dass die Erhöhung nicht gerechnet wird. |
| 4 | Fundstelle auf Anlage 11, Art. XXVII Abs 12 (LGBl 29/2020 iVm 117/2020) berichtigt, mit der engen Voraussetzung. |
| 5 | Zeile nennt Unfall, Gebrechen und Beschäftigungsverbot. |
| 6 | `freistellungAb` gibt für unzulässige Rahmenzeiten `none`; Docstrings nennen die Übergangsgruppe; `sabbatical_fruehestens` spricht jetzt über `freistellungAb`. |
| 7 | Befund und Frage nennen die dem Erholungszweck widersprechende Erwerbstätigkeit. |
| 8 | `krank_ab_viertem_tag` gilt für alle Dauern und Stundenzahlen. |
| 9 | Docstring nennt die nicht geprüfte Höchstdauer. |
| 10 | Ohne Frist nach Abs 5: bis zum Beginn `ja`, danach `offen`. |
| 11 | Docstring von `karenzEnde` ergänzt. |
| 12 | Unter „Nicht modelliert“ ergänzt. |
| 13 | `verbrauchGrenzeEingehalten` gibt über zwölf Monate `none`. |
