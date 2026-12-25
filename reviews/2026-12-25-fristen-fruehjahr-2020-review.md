# Review: Gerichtsfristen im Frühjahr 2020 (Commit 2a766276f)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Gelesen und nachgerechnet, nichts gebaut und nichts mutiert. Urteil: **nach kleinem Fix**.

## Befunde

1. **Klasse 1, § 85 Abs 2 ZPO (`p85/abs2/satz1`), `ZPO/SchriftsatzVerbesserung.lean:528` (`neueFristEnde`):** Die vom Gericht gesetzte Verbesserungsfrist rechnet ohne Unterbrechung (Zustellung 16. 3. 2020, 14 Tage: 30. 3. statt 15. 5.). Richtig wäre `letzterTag`, wie bei `rueckgabefristEnde` im selben Modul.
2. **Klasse 1, § 82 Abs 1 ZPO (`p82/abs1/satz1`, `satz2`), `ZPO/SchriftsatzVerbesserung.lean:233` und `:238` (`uebersendungsfristEnde`, `einsichtsfristEnde`):** Beide rechnen ohne Unterbrechung, `einsichtRechtzeitig` im selben Modul rechnet seit diesem Commit über `VerfahrenshilfeFristlauf.rechtzeitig` mit Neubeginn. Benachrichtigung 23. 3. 2020: `einsichtsfristEnde` sagt 26. 3., `einsichtRechtzeitig` ist noch am 4. 5. wahr. Beide Fristende-Funktionen gehören auf `letzterTag`.
3. **Klasse 1, § 98 ZPO (`p98/abs1/satz1`), `ZPO/Zustellungsbevollmaechtigter.lean:315` (`befolgungsfristEnde`):** Derselbe Widerspruch: Auftrag zugestellt am 16. 3. 2020, 14 Tage: `befolgungsfristEnde` sagt 30. 3., `fristgerechtBefolgt` ist noch am 14. 4. wahr (Ende 15. 5.). Das Modul steht weder im Commit noch in der Tabelle des Paketberichts.
4. **Klasse 1, § 357 Abs 1 ZPO, `ZPO/Gutachtenserstattung357.lean` (`mitteilungsfristEnde`):** Die 14-Tage-Frist der sachverständigen Person bleibt ohne Unterbrechung. § 1 Abs 1 erfasst „alle verfahrensrechtlichen Fristen“ und beschränkt nicht auf Parteien; der Paketbericht sagt selbst, sie sei wohl erfasst. Richtig wäre der Neubeginn (oder `offen` mit Begründung).
5. **Klasse 2, § 74 Abs 1 AußStrG, `AussStrG/Abaenderungsantrag.lean:233` (`fristende74`):** Der Abänderungsantrag wird ohne Vorbehalt unter § 1 gestellt. Er ist das Gegenstück der Wiederaufnahms- und Nichtigkeitsklage, die das Paket wegen § 2 („eine Klage oder ein Antrag zu erheben“) nicht ändert. Ich habe dazu keine Entscheidung gefunden. Vorschlag: zwischen dem Ende nach § 2 (ursprüngliches Ende, Zeit vom 22. 3. bis 30. 4. nicht eingerechnet) und dem Ende nach § 1 `offen`.
6. **Klasse 2, § 418 Abs 2 EO, `EO/Versagung418.lean:139` (`fristEnde418`, `rechtzeitig418`):** Der Modultext nennt die Einordnung eine Annahme, das Ergebnis ist trotzdem bestimmt (`ausgeschlossen` erst nach dem Ende nach § 1). „Die Einstellung nach Abs. 1 kann nur innerhalb von acht Wochen … beantragt werden“ kann auch unter § 2 fallen. Vorschlag wie in Befund 5: bis zum Ende nach § 2 nicht geregelt, dazwischen `offen`, nach dem Ende nach § 1 `ausgeschlossen`. § 1 halte ich für die näherliegende Lesart (Antrag in einem laufenden Verfahren).
7. **Klasse 3, Grenztests:** Ohne Beispiel für 2020 sind unter anderem `rekursfristAnerkennung`, `eigenfrist114`, `eigenfrist131c` (nur die gemeinsame Monatsrechnung), `fristende74`, `fristEnde68`, `VerfahrenshilfeFristlauf.rechtzeitig`, `rekursfristEnde65`, `rechtzeitigNachFrist` mit Verfahrenshilfeantrag und der Zweig mit Hemmung in `notfristEnde`. Ein Satz, der in den Modulen der Befunde 2 und 3 Fristende und Rechtzeitigkeit verbindet, hätte den Widerspruch gefunden.
8. **Klasse 4, nicht geänderte Module:** `Gutachtenserstattung357` (Kopf), `Erbantrittsverfahren`, `VorbereitendeTagsatzung257`, `Besitzstoerung454`, `Bestandverfahren568` und `Wiederaufnahmsklage532` sagen nirgends, dass das Frühjahr 2020 nicht gerechnet ist. Bei den Klagefristen ist die Antwort für 2020 ‚verspätet‘ zu früh (§ 2). Je ein Satz im Kopf genügt.
9. **Klasse 4, veraltete Kopftexte:** `ZPO/Wechselmandat555` (‚die 14-Tage-Frist rechnet über `Fristkalender` und `tagesfristEnde`‘) gilt nur noch für die Zahlungsfrist. `EO/Anpassung404` (Kopf, ‚Der Widerspruch rechnet wie in `Unterlassung355.widerspruchRechtzeitig358`‘) nennt den Neubeginn nicht; der Docstring tut es. `AussStrG/Abaenderungsantrag` (Annahmen, ‚Die vier Wochen rechnet … `wochenfrist23`‘) ebenso.
10. **Klasse 4, `CORRECTIONS.md`:** Die drei neuen Einträge sind Aufzählungspunkte unter dem Ende der Tabelle, ohne Datum und ohne Quelle oder Commit. Sie gehören als Zeilen an den Anfang der Tabelle. ‚Nicht geändert: Klage- und Leistungsfristen, Gerichtsfristen‘ ist nach Befund 1 bis 4 unvollständig.
11. **Klasse 4, `Grundlagen/GerichtsfristFruehjahr2020.lean` (Kopf):** Es fehlt ein Abschnitt mit **Befund**.
12. **Klasse 4, @key:** `AussStrG.Rekurs.rekursRechtzeitig46`, `EO.Anpassung404.mitFrist404`, `saeumig405` und `EO.Rekurs65.rekursfristEnde65` rechnen den Neubeginn ohne `@key 20011087/p1/abs1`. Umgekehrt habe ich keinen Schlüssel ohne Rechnung gefunden.

Zahl je Klasse: Klasse 1: 4, Klasse 2: 2, Klasse 3: 1, Klasse 4: 5.

## Zusatzfragen

**1. Norm.** Stammfassung (`NOR40221457`): „Sie beginnen mit 1. Mai 2020 neu zu laufen.“ Fassung ab 5. 4. 2020 (`NOR40222702`), unverändert auch in der Fassung vom 31. 12. 2020: mit den Sätzen zu § 125 ZPO. §§ 2, 8, 9, 12 gelesen; eine §-15-Bestimmung hat die Fassung vom 1. 5. 2020 nicht (§§ 0 bis 12). § 12 Abs 1: Inkrafttreten mit Ablauf des Kundmachungstags, also 22. 3. Eine Verordnung nach § 8, die die Unterbrechung verlängert, habe ich nicht gefunden: Eine Suche im BGBl II nach dem Gesetzestitel zeigt für April 2020 nur Änderungen der Straf- und Strafvollzugsverordnungen; die 2. und 3. COVID-19-Ziviljustiz-Verordnung stammen von Oktober 2020 und März 2021 (nur dem Titel nach gesehen).

‚Noch nicht abgelaufen‘: Ende am Freitag, 20. 3., ist abgelaufen. Rechnerisches Ende am Samstag, 21. 3., oder Sonntag, 22. 3., rückt nach § 126 Abs 2 ZPO auf Montag, 23. 3.; der letzte Tag der Frist liegt dann nach dem Inkrafttreten. Der Baustein ist damit vom Text gedeckt. Eine Entscheidung genau zu diesem Fall habe ich nicht gefunden; die Lesart ist im Kopf ausgewiesen.

Von Hand ab 1. 5. 2020 (Freitag): 3 Tage → 4. 5.; 14 Tage → 15. 5.; 4 Wochen → 29. 5.; 6 Wochen → 12. 6.; 8 Wochen → 26. 6.; 1 Monat → 1. 6. ist Pfingstmontag, also 2. 6.; 2 Monate → 1. 7. Stimmt mit dem Code. Der Staatsfeiertag als Beginntag ist ohne Einfluss.

**2. Verfahrensrechtliche Frist.**

| Fall | Einordnung | Vorschlag |
|---|---|---|
| Mahneinspruch § 248 | § 1 (Handlung im anhängigen Verfahren; OGH 1 Ob 188/22m wendet § 1 auf den Einspruch gegen den Europäischen Zahlungsbefehl an) | so lassen |
| Einwendungen Wechselmandat, Aufkündigung | § 1; keine Entscheidung gefunden | so lassen |
| Wiedereinsetzungsantrag | § 1; keine Entscheidung gefunden | so lassen |
| Wiederaufnahmsklage | § 2 (Klage), nicht geändert | Kopfsatz (Befund 8) |
| § 74 AußStrG | unsicher | `offen` (Befund 5) |
| §§ 404, 405 EO | § 1 (Handlung im Verfahren; § 405 ist eine gerichtlich aufgetragene Erklärung, keine Anrufung des Gerichts, § 2 trägt die Überschrift ‚Anrufung des Gerichts‘) | so lassen |
| § 418 EO | eher § 1, unsicher | `offen` (Befund 6) |
| §§ 107a, 131c AußStrG (Rekurs) | § 1; die Antragsfristen des § 107a sind § 2 | so lassen |
| Kostenantrag § 484 | § 1 | so lassen |
| Räumungsfrist, § 575 ZPO | Leistungsfrist beziehungsweise Exekutionsantrag (§ 2) | so lassen; Rekurs läuft über die Notfristen |
| Besitzstörungsklage | § 2; OGH 10 ObS 141/20p nennt sie mit den Materialien | so lassen |

**3. Absolute Fristen und Kombinationen.** Kein doppeltes Verschieben gefunden: Der Neubeginn ruft die Rechnung genau einmal mit dem 1. 5. auf; Anschlussfristen (Verfahrenshilfe, `fristEnde68`, Aufnahme nach Unterbrechung) prüfen jede Stufe für sich, ein Ereignis nach dem 30. 4. bleibt unberührt. Die Hemmung nach § 222 wird nach dem Neubeginn neu gerechnet; kurze Fristen ab 1. 5. erreichen den Sommer nicht. Die Zehnjahresfrist des § 74 Abs 5 bleibt. Folgen aus dem Fristende gehen mit: `EO/Exekutionstitel1` Z 2 bis 4 nutzt die umgestellten Funktionen, bei Z 2 jetzt richtig die Einwendungs- statt der Zahlungsfrist.

**4. Vollständigkeit.** In den Gesetzen des Pakets fehlen die Funktionen der Befunde 1 bis 4. Kandidaten für ein Folgepaket (kein Mangel dieses Pakets, Einordnung nicht geprüft): `GBG.Rekursverfahren.rekursfristEnde123`, `rekursRechtzeitig123` (§ 123 GBG); `MRG.Verfahren.rechtsmittelfristEnde` (§ 37 Abs 3 MRG); `IO.Bekanntmachung.rekursRechtzeitig`, `aeusserungRechtzeitig` sowie weitere IO-Module mit `tagesfristEnde` (dort zuerst § 7 1. COVID-19-JuBG lesen); `LiegTeilG.Aufforderung.einspruchRechtzeitig`; `NO.Standesverfahren.einspruchRechtzeitig166`; `AktG.Ueberpruefung225c` (eher § 2). Die übrigen Treffer in UGB und GmbHG sehen nach materiellen Fristen oder § 2 aus.

**5. Nicht geänderte.** `mitteilungsfristEnde`: Begründung trägt nicht (Befund 4). `fristEnde158`: als offen ausgewiesen; die Anmeldung auf ein Edikt liegt nahe bei § 2, eine Änderung schlage ich nicht vor. `VorbereitendeTagsatzung257` (Rückwärtsfrist): § 1 Abs 1 sagt nicht, wie eine solche Frist neu läuft, nicht umzusetzen ist vertretbar. Klagefristen: § 2 ist richtig. In keinem Kopf steht, dass 2020 nicht gerechnet ist (Befund 8).

**6. Sätze und Diagramme.** `einspruchsfrist54c_wie_126` und `rekursfrist89_wie_65`: Voraussetzung ‚Zustellung nach dem 30. 4. 2020‘ steht im Docstring; die Fassung gilt ohnehin für spätere Anträge. `rekursfrist89_wie_65` trägt im Namen keine Einschränkung, das ist mit dem Docstring vertretbar. Die Sätze in `DiagrammAblauf`, `DiagrammWiedereinsetzung` und `AussStrG.Fristen.keine_hemmung` sagen, was bewiesen ist. In `Fragen/` und `Faelle/` habe ich keine Antwort mit einer Zustellung aus dem Frühjahr 2020 gefunden, die sich geändert hätte (Suche nach Daten aus 2020).

**7. `CORRECTIONS.md`.** Rechtlich und rechnerisch stimmen die Beispiele; Form und Vollständigkeit siehe Befund 10.

**8. Rechtsprechung** (im Volltext gelesen):

| Entscheidung | Ergebnis |
|---|---|
| OGH 10 ObS 45/20w, 26. 5. 2020 | stimmt, Zitat wörtlich; 4 Wochen ab 1. 5. = 29. 5. Das Dokument nennt als Neubeginn den 2. 5. (RIS-Text, weicht vom Gesetz ab). Zur selben Zahl gibt es eine zweite Entscheidung vom 28. 7. 2020; im Bericht das Datum mitnennen. |
| OGH 8 Ob 74/20w, 28. 9. 2020 | stimmt; Zustellung 10. 3., 14 Tage: 24. 3. war offen, neu 15. 5. |
| OGH 10 ObS 141/20p, 24. 11. 2020 | stimmt; 8. 4. ursprünglich, mit 40 Tagen Hemmung 18. 5. |
| OGH 1 Ob 188/22m, 22. 11. 2022 | stimmt (nach EuGH C-18/21). Im Text ‚22. 3. 2010‘ (RIS-Schreibfehler). |
| OGH 9 Ob 34/20w, 29. 7. 2020 | stimmt; Verbesserungsfrist am 2. 3. abgelaufen. |
| OGH 18 OCg 5/20i, 17. 2. 2021 | stimmt; nennt Unterbrechung und Hemmung. |

Daneben gelesen: OGH 1 Ob 203/20i, 27. 11. 2020 (Vorlage an den EuGH zum selben Einspruch). Sechs Volltextsuchen zu den Zweifelsfällen (Wiedereinsetzung, Zahlungsbefehl, Aufkündigung, Abänderungsantrag und Wiederaufnahme, Besitzstörung, materiellrechtliche Antragsfrist) ergaben darüber hinaus nichts Einschlägiges für Zivilsachen. Die Trefferzahlen der Tabelle im Paketbericht habe ich nicht wiederholt.

**9. Kopftexte.** Keine lokalen Pfade im neuen Baustein. Die Annahme ‚kein Ausspruch nach § 1 Abs 2‘ steht im Kopf des Bausteins und in den geprüften Docstrings an den rechnenden Funktionen. Befunde 9 und 11.

**10. Rechenprobe von Hand.**

| Modul | Beispiel | Ergebnis |
|---|---|---|
| Baustein, Berufung461, Rekurs § 46, Wechselmandat555 | Zustellung 6. 3. / 7. 3., 14 Tage | 20. 3. (abgelaufen) / Sa 21. 3. → Mo 23. 3. offen → 15. 5. |
| Mahnverfahren245 | 22. 2. und 3. 5., 4 Wochen | 29. 5.; 31. 5. Pfingstsonntag, 1. 6. Pfingstmontag → 2. 6. |
| SchutzentscheidungenAusland | 2. 3., 1 Monat | 2. 4. → neu 1. 6. → 2. 6. |
| Anpassung404 | 22. 2., 28 Tage | Sa 21. 3. → 23. 3. offen → 29. 5. |
| Vollstreckbarerklaerungsrekurs411 | 2. 3., 8 Wochen | 27. 4. → 26. 6. |
| Versagung418 | 24. 1. / 27. 1., 56 Tage | 20. 3. / 23. 3. → 26. 6. |
| Fristberechnung125 | 1. 3., 4 Wochen | So 29. 3. → 30. 3. → 29. 5. |

Für die übrigen Module habe ich nur die Umstellung im Code gelesen (gleiche Länge wie vorher, Hülle `letzterTag`).

**11. Annahmen und nicht modellierte Stellen.** § 1 Abs 2 und 3 als Einzelfallentscheidung nicht zu modellieren trägt. Freiheitsentzug: `tagesfrist23` bleibt ohne Neubeginn, und kein Modul zu UbG oder HeimAufG ruft eine umgestellte Funktion (Suche über die Aufrufer); trägt. Feste Kalendertage nicht zu rechnen trägt. § 8 siehe Frage 1; der Paketbericht kann ‚nicht abgefragt‘ ersetzen.

**12. Ergebnistypen.** Leistungsfrist `zahlungsfristEnde556` richtig unberührt. Keine neuen Bool-Voreinstellungen. Sätze ohne eigenen Rechtsgehalt nur als Hilfslemmas (`le_beginnNach`, `letzterTag_nie_frueher`). Unsichere Einordnung ohne `offen`: Befunde 5 und 6. `_verlaengerungGewaehrt` und ähnliche Parameter sind älter und belegt.

**13. @key.** Befund 12.

## Wortvergleich

Verglichen ist die Änderung (§ 1 Abs 1) an jeder Funktion. Die Fristlängen und übrigen Voraussetzungen sind gegenüber dem Stand davor unverändert; den Wortlaut der einzelnen Paragraphen dazu habe ich nicht erneut gelesen.

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `inKraft`, `unterbrochenBis`, `neuerBeginn` | § 12 Abs 1, § 1 Abs 1 | stimmt |
| `unterbrochen`, `beginnNach`, `letzterTag`, `KartG.beginntNeu` | § 1 Abs 1 Satz 1 bis 4 | stimmt (Lesart freier Endtag) |
| `notfristEnde`, `notfristEndeImVerfahren`, `notfristEndeTag` | §§ 222, 126 ZPO, § 1 | stimmt |
| `einwendungsfristEnde562`, `erklaerungsfristEnde`, `anmeldefristEnde`, `mitteilungsfristEnde` (473a), `kostenantragFristEnde`, `neuerlicheEinbringungFristEnde`, `namhaftmachungsfristEnde` | § 1 Abs 1 | stimmt |
| `mitwirkungsfristEnde`, `einwendungsfristEnde` und `ergaenzungsfristEnde` (48 ff.), `einspruchFristEnde`, `gerichtlicheFristEnde` | § 1 Abs 1 | stimmt |
| `rueckgabefristEnde` | § 83 Abs 2 ZPO | stimmt (vereinbarte Frist fester Tag, nicht gerechnet) |
| `neueFristEnde`, `uebersendungsfristEnde`, `einsichtsfristEnde` | §§ 82, 85 ZPO | Abweichung (Befunde 1, 2) |
| `befolgungsfristEnde` | § 98 ZPO | Abweichung (Befund 3) |
| `mitteilungsfristEnde` (357) | § 357 ZPO | Abweichung (Befund 4) |
| `fristEnde60`, `fristendeNachAufnahme`, `ergaenzungsfristEnde` (419), `rekursbeantwortungEnde`, `rechtzeitig` (Fristlauf), `fristEnde68`, `wiedereinsetzungsfristEnde`, `widerspruchsfristEnde`, `rekursfristEnde538`, `kostenfeststellungFristEnde`, `einwendungsfristEnde556` | § 1 Abs 1 | stimmt |
| `zahlungsfristEnde556` | § 556 ZPO, § 1 letzter Satz | stimmt (Leistungsfrist) |
| `rekursfristEnde46`, `beantwortungsfristEnde48`, `zulassungsfristEnde63`, `revisionsrekursfristEnde65`, `beantwortungsfristEnde68`, `ergaenzungsfrist41`, `rekursfristEnde107a`, `rekursfristAnerkennung`, `eigenfrist131c`, `eigenfrist114` | § 1 Abs 1 | stimmt |
| `fristende74` | § 74 Abs 1 AußStrG | unsicher (Befund 5) |
| `mitFrist404`, `fristEnde405`, `saeumig405`, `fristEnde411`, `rekursfristEnde65` | § 1 Abs 1 | stimmt |
| `fristEnde418` | § 418 Abs 2 EO | unsicher (Befund 6) |

## Werkzeuge

* `stellen --streng` (geänderte Module): 563/563 Absätze, 1000/1000 Sätze; 0 Fehler, 0 Warnungen.
* `hinweise --nur-fehler`: 0 Fehler, 0 Hinweise (Rechtssatz-Zitate 997 geprüft, 2 nicht prüfbar).
* `zitate_gate`: läuft durch; 1501 Fehlzitate gegen Bestand 1581, 252 Dateien ohne Text offline übersprungen.
* `kernlogik`: 0 harte Verstöße, 7 Warnungen, Bestände unverändert.
* `doppelte-saetze`: keine Meldung. `spannung-namen`: Namenshinweise in mehreren Modulen an Spannungen, die dieser Commit nicht berührt. Neue Spannungen gibt es nicht, eine ‚Art‘ war nicht zu prüfen.
* `mutiere`: nicht gelaufen (Vorgabe); die Zahlen des Paketberichts sind nicht nachgeprüft.

## Satz für Satz

Geprüft: § 1 Abs 1 bis 3, §§ 2, 8, 12 1. COVID-19-JuBG (Abs 1: in Ordnung; Abs 2 und 3: begründet nicht modelliert). Die Paragraphen der Fachgesetze nur soweit in Befunden und Wortvergleich genannt.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Build, Gate und Beweise; Mutationszahlen; Trefferzahlen und die Durchsicht der 97 Entscheidungen im Paketbericht; Wortlaut der Fristparagraphen über die Änderung hinaus; die Kandidaten für das Folgepaket; § 7 1. COVID-19-JuBG.

## Erledigung

Stand 25. Dezember 2026. Alle zwölf Befunde am Normtext nachgeprüft; alle tragen (§ 2 1. COVID-19-JuBG im RIS gelesen, `NOR40221458`).

| Befund | Erledigung |
|---|---|
| 1 | `neueFristEnde` rechnet über `letzterTag`; Satz `ueberreichtAm_neueFrist_iff`. |
| 2 | `uebersendungsfristEnde`, `einsichtsfristEnde` ebenso; Satz `einsichtRechtzeitig_iff_fristende`. |
| 3 | `befolgungsfristEnde` ebenso; Satz `fristgerechtBefolgt_iff_fristende`. |
| 4 | `mitteilungsfristEnde` ebenso; Satz `unmoeglichkeitMitgeteilt_iff_fristende`. |
| 5 | Neu `fristende74Gehemmt` (§ 2 über `AHG.Haftung.covidTage`) und `rechtzeitig74`: bis zum früheren Ende `besteht`, dazwischen `offen`, danach `ausgeschlossen`. `fristende74` nennt das spätere Ende (§ 1). |
| 6 | Neu `fristEnde418Gehemmt`; `rechtzeitig418` und damit `antrag418` sagen dazwischen `offen`. |
| 7 | Beispiele für 2020 zu allen genannten Funktionen, meist mit dem Tag danach. |
| 8 | Kopfsatz in fünf Modulen; `Gutachtenserstattung357` ist jetzt gerechnet. Klagefristen nur ausgewiesen, nicht gerechnet. |
| 9 | Kopftexte in `Wechselmandat555`, `Anpassung404`, `Abaenderungsantrag` berichtigt. |
| 10 | `CORRECTIONS.md`: Tabellenzeilen mit Datum und Quelle anstelle der drei Aufzählungspunkte. |
| 11 | Abschnitt „Befunde“ im Kopf des Bausteins. |
| 12 | `@key 20011087/p1/abs1` an den vier Funktionen. |

Dazu (Zusatzfrage 4): `GBG.Rekursverfahren.rekursfristEnde123` (§ 123 GBG) und `MRG.Verfahren.rechtsmittelfristEnde` (§ 37 Abs 3 MRG) rechnen den Neubeginn. `klagerecht63MitZustellung` bleibt bei der Frist ohne Neubeginn, weil Anmerkungsgesuch und Klage unter § 2 fallen können.

Eigene Suche nach halb umgestellten Paaren: `EO.Verfuegungsrekurs402.rekursfristEnde402` und `EO.Pfandrecht88.rekursfristEnde89` standen ohne Neubeginn neben einer Rechtzeitigkeit mit Neubeginn; beide umgestellt. Verbindende Sätze auch zu `rechtzeitigNachFrist`, `einwendungenRechtzeitig556`, § 402 und § 411 EO.

**Mutation** (`-j 1`, nur geänderte und neue Definitionen): 75 Mutanten in neun Dateien, 54 gültig, 47 getötet im Endstand, 7 überlebt (alle gleichwertig: Karfreitag-Schalter bei `zpo126`, Jahresgrenze 2000 in `rekursfristEnde123`), 21 ungültig. `befolgungsfristEnde` und `neueFristEnde` hatten keinen gültigen Werkzeug-Mutanten; je ein Handmutant ohne Neubeginn bricht den Bau.

**Geprüft:** die geänderten Module samt direkten Aufrufern mit `--wfail`; Quellenprüfung, Zitat-, Stellen-, Hinweis-, Kernlogik- und Hash-Gate, `test_ris.py`, `test_gesetze.py`. Kein Gesamtbau, kein Gate, keine Schnappschuss-Prüfung (sie verlangt den Gesamtbau).

**Offen:** IO, `LiegTeilG`, `NO`, `AktG` (Folgearbeit); Klagefristen nach § 2 nicht gerechnet; die Einordnung bei § 74 AußStrG und § 418 EO bleibt unentschieden.
