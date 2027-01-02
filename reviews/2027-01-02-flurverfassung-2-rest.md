# Review: Agrargemeinschaften Steiermark und Tirol (Teilung, Bewertung, Fristen, Zahlungen, Jahresrechnung)

## Ergebnis
19 Befunde: 5 der Klasse 1, 6 der Klasse 2, 5 der Klasse 3, 3 der Klasse 4; die geprüften Rechtssätze stimmen in Geschäftszahl und Datum mit den vorliegenden Abfragen überein.

## Befunde
- Klasse 1, `StmkAgrG/Fristen.lean`, `ausgleichungsantrag`, `umlageRechtzeitigAm`: Kopf sagt, die Verschiebung am freien Tag sei offen, der Code verschiebt still (`antragsfrist`: AVG und Art 5 EuFrÜb schieben beide). Ausgewertet: Fristende Samstag, 15. Mai 2027, noch am 17. und 18. Mai `ja`; Umlage (Ende Samstag, 10. Juli 2027) am 12. Juli `ja`. § 25 Abs 1: „binnen zwei Monaten“. Zwischen rechnerischem und verschobenem Ende `offen` liefern (oder Lesart benennen) und solche Beispiele ergänzen.
- Klasse 1, `Fragen`, `frage_agr_stmk_ausgleichung`: Der 17. Mai 2027 ist Pfingstmontag, „auf den Montag verschiebt“ ist falsch; das behauptete „offen“ liefert der Code nicht und der Satz prüft es nicht. Antwort und Satz an die korrigierte Funktion anpassen.
- Klasse 1, `StmkAgrG/Bewertung.lean`, Lesarten, Befunde, Docstrings (auch `Fragen`, `frage_agr_stmk_gegenleistung`): „nur, wenn ein Rechtstitel den Jahresbetrag trägt“ ist falsch. § 21 bewertet immer „mit dem zwanzigfachen Betrag“; ohne Rechtstitel sind „die tatsächlichen Verhältnisse“ der letzten zehn Jahre zugrunde zu legen, sonst eine „andere angemessene Grundlage“. Eingabe zum festgestellten Jahresbetrag machen (gleich aus welcher Grundlage); `none` nur, wenn dieser nicht ermittelt ist.
- Klasse 1, `TirBGV/Jahresrechnung.lean`, `umfang`: Bei mehreren Gemeinden und Teilbestand fällt § 1 Abs 3 weg („nur für ihren auf Gemeindegut bestehenden Teil anzuwenden“). Abs 2 und 3 gelten nebeneinander; eigener Ausgang oder zwei Felder, Beispiel `umfang true true true` ändern.
- Klasse 1, `Fragen`, `frage_agr_tirol_veroeffentlichung`: Gefragt ist, ob die Gemeinde veröffentlichen muss, Antwort „Ja“. § 11: „Die Agrarbehörde hat die Jahresrechnung … auf der Internetseite des Landes Tirol zu veröffentlichen.“ Frage auf die Agrarbehörde umstellen oder mit „Nein“ beantworten.
- Klasse 2, `StmkAgrG/Teilung.lean`, `drittelAntrag` und `frage_agr_stmk_drittel_neun`: § 11 Abs 1 Satz 2 fehlt: Bei der Singularteilung „genügt der Antrag der ihr Ausscheiden begehrenden Mitglieder“. `@key p11/abs1` beansprucht ihn, „Zwei wollen die Spezialteilung“ wird ohne diesen Vorbehalt beantwortet. Eingabe ergänzen und in der Frage nennen.
- Klasse 2, `StmkAgrG/Fristen.lean`, `umlageRechtzeitigAm` und Befunde: § 62 Abs 3 lässt die Agrarbehörde auch entscheiden, wenn der Ausschuss erklärt, „außerstande“ zu sein; dann ist `ja` falsch, ebenso „Erst nach dem Ende der Sechsmonatsfrist“. Erklärung als Eingabe.
- Klasse 2, `StmkAgrG/Fristen.lean`, Nicht modelliert `p63/abs1`: „keine Frist“ ist falsch: „Die Vorschüsse sind unter sinngemäßer Anwendung des § 62 umzulegen.“ Die Sechsmonatsfrist erfasst also auch Vorschüsse.
- Klasse 2, `StmkAgrG/Fristen.lean`, `@key p25/abs1`: Die Voraussetzungen von Satz 1 (Verhältnisse nach § 17 Abs 5 lit a StZLG, „ein anderweitiges Übereinkommen nicht getroffen wird“) sind weder Eingabe noch als nicht modelliert ausgewiesen. Ausweisen.
- Klasse 2, `TirBGV/Zahlungen.lean`, `lastschriftErmaechtigung`: § 8 Abs 2 gilt auch für das Dauerauftragsverfahren, lit c spricht nur vom „Lastschrifteneinzugsverfahren“. Der Code verlangt c immer (bzw. nennt nur die Lastschrift). Verfahrensart als Eingabe und beim Dauerauftrag lit c als offene Lesart führen.
- Klasse 2, `TirBGV/Jahresrechnung.lean`, `vorlageGemaess`, Nicht modelliert: Das Formblatt ist nicht „keine Rechtsfolge“: Der Abschluss „hat ausschließlich unter Verwendung des Formblattes … zu erfolgen“. Auch Obmann-Abschluss (digital nur „tunlichst“) fehlt, `@key p9/abs1` beansprucht den ganzen Absatz. Funktion auf die Jahresrechnung beschränken, Rest ausweisen.
- Klasse 3, `StmkAgrG/Teilung.lean`, Lesarten und Rechtsprechung: Vom VwGH 97/07/0075 fehlt der Schluss „Kommt aber keines der … Teilungshindernisse … hervor, dann ist die Teilung zu bewilligen“ (vgl. § 33 Abs 2). Nennen und begründen, warum das Modell `offen` lässt.
- Klasse 3, `StmkAgrG/Teilung.lean` und `frage_agr_stmk_teilung_gefaehrdet`: Der LVwG-Rechtssatz zum rein privaten Interesse betrifft nur die Singularteilung; so einschränken.
- Klasse 3, `StmkAgrG/Teilung.lean`, Lesarten und `p2/abs2`, `koerperschaftPflichtAm`: VwGH 98/07/0074 ersetzt drei Eigentümer nur durch drei walzende Anteilsberechtigte, die Dreizahl bleibt („nur solche“). Und die Novelle LGBl. Nr. 78/2001 änderte laut § 69 Abs 3 in § 2 nur Abs 2; „Fassung von § 2 Abs 3“ seit 16. November 2001 und „in dieser Form“ sind überzogen.
- Klasse 3, `TirBGV/Zahlungen.lean` und `Jahresrechnung.lean`, Rechtsprechung: „Suche nach dem Titel … (Vwgh, Lvwg, Vfgh)“ ist nicht belegt: Vorhanden sind nur eine VwGH-Abfrage nach dem Titel und eine LVwG-Abfrage mit anderen Stichwörtern, keine VfGH-Abfrage.
- Klasse 3, `TirBGV/Jahresrechnung.lean` („Fristen … stehen im Gesetz nicht“) und `frage_agr_tirol_barauszahlung`: Belegt ist nur, dass die Verordnung keine Fristen nennt. In der Antwort den Weg des § 8 Abs 6 erwähnen (dort ohne Name, Betrag und Zahlungsgrund).
- Klasse 4, `Fragen`, `frage_agr_stmk_gegenleistung` und `…_ausgleichung`: Antworten beginnen nicht mit Ja, Nein oder Das ist offen.
- Klasse 4, `Bewertung.lean`, `@nicht-modelliert p21/satz2` und `satz3`: Satz 2 ist die Regel zu fehlenden Nachweisen und nicht jährlichen Leistungen (im Text so ausweisen), nicht die Zehnjahresermittlung aus Satz 1.
- Klasse 4, `Jahresrechnung.lean`, `abschlussStichtag` (unbenutzte Konstante, streichen) und `Teilung.lean`, Eintrag 2009/07/0036 („Analogie nicht berührt“ ist unverständlich; der Rechtssatz betrifft die Singularteilung). Außerdem `formGemaess`: § 7 Abs 1 Satz 2 (Nichtzutreffendes im Stempel streichen) und der volle Namenszug auf der Unterlage nach § 6 Abs 2 sind nicht ausgewiesen.

## Nicht geprüft
- Fassungsdaten und Dokumentnummern der Dateiköpfe: Die vorliegenden Gesamttexte tragen sie nicht, und es wurde nichts abgerufen.
- TFLG 1996 (§§ 33, 36a, 36c, 36j), StZLG 1982 (§ 17), AgrVG und Anlage 1 der Verordnung liegen nicht vor; ältere Fassungen ebenso wenig.
- Kein vollständiger Build und kein Prüflauf der Repository-Gates; nur die Fristfunktionen wurden mit Lean ausgewertet.

## Erledigung
| Befund | Klasse | Erledigung |
| --- | --- | --- |
| Fristen: stille Verschiebung | 1 | `fristRechtzeitig`: `ja` bis zum rechnerischen Ende, `offen` bis zum spätesten Werktag, danach `nein`; Beispiel Samstag 15. Mai 2027 (Fragen und Beispiele angepasst) |
| Frage Ausgleichung: Montag | 1 | Antwort neu gefasst (14. Mai `ja`, 18. Mai `offen`, 25. Mai `nein`); Pfingstmontag genannt |
| § 21 ohne Rechtstitel | 1 | Jahresbetrag als festgestellte Eingabe; `none` solange nicht festgestellt; Lesart und Nicht-modelliert-Zeilen neu |
| Tirol § 1 Abs 2 und 3 zusammen | 1 | neuer Ausgang `nachMassgabe36jNurTeil`, Beispiel `umfang true true true` |
| Frage Tirol Veröffentlichung | 1 | Frage an die Agrarbehörde gerichtet |
| § 11 Abs 1 Satz 2 | 2 | `ausscheidungAntrag` eingeführt, Frage ergänzt |
| § 62 Abs 3 Erklärung „außerstande“ | 2 | Eingabe `erklaert`: dann `nein`; Befund angepasst |
| § 63 Abs 1 Vorschüsse | 2 | Nicht-modelliert-Zeile korrigiert (§ 62 sinngemäß) |
| § 25 Abs 1 Voraussetzungen | 2 | im Dateikopf als nicht gebaut ausgewiesen |
| Lastschrift Dauerauftrag lit c | 2 | Verfahrensart `lastschrift` als Eingabe; Dauerauftrag ohne lit c |
| Formblatt § 9 Abs 1 | 2 | Funktion auf Satz 2 (Jahresrechnung) beschränkt; Rest ausgewiesen |
| VwGH 97/07/0075 Schluss | 3 | Rechtssatz genannt; `offen` begründet |
| LVwG privates Interesse | 3 | auf Singularteilung eingeschränkt |
| § 2 Abs 3 Fassung 2001 | 3 | Widerspruch zwischen Anmerkung und § 69 Abs 3 benannt; `offen` vor 16. November 2001 |
| Rechtsprechungssuche Tirol | 3 | Wortlaut der Abfragen genau angegeben (Vfgh nicht abgefragt) |
| Barauszahlung § 8 Abs 6 | 3 | Hinweis in der Antwort |
| Fristen Tirol „keine Fristen“ | 3 | Formulierung auf das belegte Maß begrenzt |
| Fragen ohne Ja/Nein/Das ist offen | 4 | Antworten neu begonnen |
| p21 Satz 2 und 3 | 4 | Zuordnung der Sätze korrigiert |
| `abschlussStichtag` | 4 | gestrichen |
| 2009/07/0036 „Analogie“ | 4 | Satz neu gefasst |
| Stempel § 7 Abs 1 Satz 2, Namenszug | 4 | Namenszug ist im Modell (`namenszugUndDatum`); Stempel nicht gebaut (Nicht-modelliert nicht ergänzt: offene Form, vermerkt in PR.md) |
