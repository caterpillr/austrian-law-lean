# Review 31. 12. 2026: Sbg. Sonderbedarfe (20001295) und NÖ Wohnbeihilfenverordnung 1990 (20000784)

Umfang: `SbgSUVSB/Sonderbedarfe.lean`, `NOeWBV1990/Wohnbeihilfe.lean` und `Tabelle.lean`, `Fragen/Sozialunterstuetzung2Rest.lean`, gegen den Normtext (Stand 31. 12. 2026). Zuerst (Schritt eins) eigene Antworten zu Fragen, Stichtagen und Tabellenwerten aus Text und Signaturen, erst dann Modell und Docstrings gelesen. Tabellen: NÖ alle 616 Zellen und Spaltengrenzen sowie Salzburg alle 12 Zeilen maschinell mit dem Text verglichen, ohne Abweichung; Spannen lückenlos. Nicht gebaut.

| Befund | Datei und Deklaration | Klasse | Quelle (Paragraph, Wortlaut kurz) | Vorschlag |
|---|---|---|---|---|
| Antwort nennt für Hallein, 2 Personen, „539,50 Euro“. Richtig ist 559,00 (539,50 gilt in St. Johann und Zell am See). Der Satz prüft mit 520 nur einen Wert, der den Fehler nicht zeigt. | Fragen, `frage_sbg_haftung_hallein_zwei_personen` | 1 | Sbg § 5 Abs 4 Z 2, Tabelle, Zeile 2: 585 / 572 / 559 / 539,50 / 539,50 / 520 | Betrag berichtigen; Beispiel mit 540 oder 559/559,01 |
| `some ja` (Antwort „Ja“), obwohl weitere notwendige Bedingungen fehlen: notwendige Anmietung, Bezug der Hilfen nach SUG (§ 1 Abs 1), keine anderweitige Deckung (§ 1 Abs 2), Rechtsgeschäft nicht schon vor der Zusage. | `haftungUebernehmbar`; Frage Hallein | 1 | § 5 Abs 4: „mit der notwendigen Anmietung“; § 5 Abs 2: „vor der Leistungszusage … bereits zustande gekommen“; § 1 Abs 1: „Personen, die Hilfen … erhalten“ | Eingaben oder Wertungen ergänzen (mindestens Anmietung, Zusage); Antwort mit allen Bedingungen |
| 2. November 2026 (Montag) ergibt hart `false`, obwohl der 31. Oktober ein Samstag ist und die Verschiebung offen ist. Docstring und Kopf behaupten „als `offen`“, das Ergebnis ist `Bool`. § 903 ABGB (Träger handelt privatrechtlich, § 1 Abs 1) ist nicht erwogen. Gleiches bei der Geburtsfrist (31. 5. 2026 ist Sonntag, 1. 6. ergibt `false`). | `schulmittelAntragszeit`, `geburtAntragFrist`; „Nicht modelliert“ | 1 | § 4 Abs 2: „nur in der Zeit von 1. Juli bis 31. Oktober“; § 3: „nur im Entbindungsmonat und darauf folgenden Monat“ | Dreiwertig: am nächsten Werktag nach Wochenende `offen`; Fristbaustein mit Kalender |
| Stichtage ab 1. 1. 1990 liefern Euro-Ergebnisse. Die geladenen Dokumente gelten laut Index seit 1. 1. 2015; frühere Fassungen sind unbekannt (1990 gab es keinen Euro). „Keine frühere Fassung ausgewiesen“ trägt das nicht. | `bewilligtAm`, `tabelleAm`; Köpfe „Geltungsbeginn“ | 1 | § 6: „tritt am 1. Jänner 1990 in Kraft“; Beträge in „€“; Dokumente seit 1. 1. 2015 | Vor 1. 1. 2015 `none`; Kopf anpassen |
| Maklerprovision/Genossenschaftsanteil: `ja` ohne „angemessene“ Provision, „zwingend zu erwerbende“ Anteile und den Ausschluss nach Abs 2; `wohnraumLeistung` wirkt nicht auf Abs 4 und 5. | `provisionMoeglich`, `wohnraumLeistung` | 2 | § 5 Abs 5: „Für angemessene Maklerprovisionen und zwingend zu erwerbende Genossenschaftsanteile“; Abs 2 | Bedingungen als Eingaben; Ausschluss einbinden |
| Übersiedlung: Deckel ohne „notwendige Übersiedelung“ und „angemessen“; Ergebnis liest sich wie ein Leistungsbetrag. | `uebersiedlungBetrag` | 2 | § 5 Abs 3: „notwendige“, „soweit … angemessen“ | Bedingungen nennen oder als Höchstbetrag benennen |
| Notwendige Bedingung als hinreichend: Eingabe `ja` wird zu Ergebnis `ja`; reine Identität (ebenso `nurAnteilig`). | `beibehaltung` | 2 | § 7: „können nur dann gewährt werden, wenn“ | `nein` bei `nein`, sonst `offen` |
| § 4 Abs 2 (minderjährig, keine Berufsschule, einmal jährlich, Höchstbetrag Richtsatz Z 3) und § 3/§ 4 „obsorgeberechtigte Personen“ sind weder modelliert noch unter „Nicht modelliert“; die Modultabelle nennt Schulmittel. § 1 Abs 1 Bezugsvoraussetzung und Abs 2 Satz 1 fehlen dort ebenso. | Kopf Sonderbedarfe, „Nicht modelliert“ | 2 | § 4 Abs 2; § 3 Satz 2; § 1 Abs 1 und 2 | Modellieren oder ausdrücklich aufführen |
| Docstring sagt „§ 6 Abs 1 und 2“; Heizungsanlagen (Abs 2) kommen nicht vor, auch „`offen`, keine Regel“ gibt es dafür nicht. | `hausratLeistung`; „Nicht modelliert“ | 2 | § 6 Abs 2: „Reparaturen, Wartungen und Überprüfungen von Heizungsanlagen“ | Docstring auf Abs 1 beschränken |
| Antrag am 1. 3. vor der Geburt am 15. 3. gilt per Beispiel als rechtzeitig; das lässt der Text offen („Aus Anlass der Geburt“). | `geburtAntragFrist`, Beispiel | 2 | § 3 | Als Lesart nennen oder `offen` |
| „Geburten vor [2021] fallen unter die Mindestsicherungsverordnung“ steht nicht im Text; `geburtAntragFrist`, `schulmittelAntragszeit` u. a. antworten auch für Daten vor 2021. | Kopf „Geltungsbeginn“ Sonderbedarfe | 2 | § 8: nur Inkrafttreten und Außerkrafttreten | Satz als ungeprüft streichen; Stichtag oder Vorbehalt |
| „Steigt mit jeder Person bis ab 12“ verweist auf `ueber_zwoelf_gleich`; bewiesen sind nur Konstanz ab 12 und 1 < 2. | Befunde Sonderbedarfe; `zwei_ueber_eins` | 2 | § 5 Abs 4 Z 2 | Monotonie beweisen oder Satz kürzen |
| „Die Funktionen haben keinen Stichtag“ bzw. „geben vor 1990 `none`“: beides falsch; nur `bewilligtAm` und `tabelleAm` haben einen, die übrigen keinen. | Köpfe Wohnbeihilfe und Tabelle | 2 | § 6 | Sätze auf die zwei Funktionen beziehen |
| Zitat „Für jede weitere Person“ steht nicht im Text; die Fußnote o) gehört zur Anlage (mehr als 11 Personen), nicht zu § 3 Abs 2, und 11 Personen sind ausgewiesen. | „Nicht modelliert“ Wohnbeihilfe | 2 | Anl. 1: „o) bei jeder weiteren Person setzt …“ | „Anlage 1, Fußnote o), ab 12 Personen“ |
| „Die Minderungen sind nicht kombinierbar“ sagt mehr als der Text, der schweigt. | Annahmen Wohnbeihilfe | 2 | § 3 Abs 2; Anl. 1 Fußnote | „Kombination nicht geregelt“ |
| „Begrenzt nur das Darlehen, erhöht nichts“: bewiesen ist nur ≤ 440 €/m², nicht ≤ Darlehen. Spätere Darlehen ergeben `none`, obwohl der Text sie klar ausschließt (0). | `darlehen_begrenzt`, `darlehenAnrechenbar` | 2 | § 2 Abs 3: „dürfen nur solche Darlehen zugrunde gelegt werden, die bis …“ | Zweiten Teil beweisen; `some 0` |
| `beihilfe` kann negativ sein (Aufwand unter Zumutbarem) und heißt dennoch „Beihilfe in Cent“. | `beihilfe` | 2 | § 1 Abs 4 und 3 | Bei 0 kappen oder im Docstring sagen |
| Frage nennt weder „versorgungsberechtigtes Kind“ noch den Vorbehalt 40 % (lit c, behindertes Kind). Die 600-Euro-Antwort nennt keine Minderungsgründe und eine „Tabelle 1“, die es nicht gibt. | Fragen Jungfamilie und 600 Euro | 2 | § 3 Abs 2 lit a und c | Annahmen in die Antwort |
| `zwei_ueber_eins` heißt „Stadt gegen Umgebung“, vergleicht aber 1 und 2 Personen; „ganzzahlige Hälfte“ statt ganzer Cent; „genau dann nicht mehr“ bei Ergebnis `offen`; Befund zu 62,5 % unklar („durch 8 teilbares Vielfaches“). | `zwei_ueber_eins`, `geburtHoechstbetragJeKind`, `geburt_schwelle` | 3 | § 3; § 1 Abs 2 Z 1 | Formulierungen berichtigen |
| Kopf verweist auf ein Erzeugerskript mit internem Pfad außerhalb des Repositorys. Docstring von `Geraet` beschreibt den Ausschluss statt des Typs. | `Tabelle.lean`, Kopf; `Geraet` | 3 | – | Pfad streichen |

## Nicht geprüft

Rechtsprechung (auch die Angabe „ohne Treffer“); RIS, Dokumentnummern nur gegen den Index; frühere Fassungen `LSB40024581` und `LSB40024585` sowie NÖ vor 2015; NÖ WFG, SUG, Wohnungsförderungsverordnung; das nicht modellierte Wiener Gesetz und die übrigen Gesetze der Familie; Build, Beweise und Gate.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Hallein-Grenze 539,50 statt 559,00 | Berichtigt: `frage_sbg_haftung_hallein_zwei_personen` nennt 559 Euro (Spalte Hallein); der Satz prüft jetzt mit 520 Euro und einem Fall ohne Erfüllung der Voraussetzungen. |
| `some ja` ohne notwendige Anmietung, Hilfenbezug, Zusage | `haftungUebernehmbar` nimmt Anmietung, Hilfenbezug (§ 1 Abs 1) und Zusage (§ 5 Abs 2) als Eingaben auf; Beispiele für `nein` und `offen`. |
| Fristende am Wochenende `false` | `schulmittelAntragszeit` und `geburtAntragFrist` geben `Wertung` mit der Fristende-Logik (`rechtzeitigMitOderOhneVerschiebung`); freier Tag: `offen` bis zum nächsten Werktag. §§ 903 ABGB nicht erwogen, im Kopf genannt. |
| Euro-Beträge vor 2015 | `bewilligtAm` und `tabelleAm` geben vor 1. 1. 2015 `none`; Kopf und Prüfblatt angepasst. |
| Maklerprovision, Übersiedlung, Beibehaltung | Docstrings und „Nicht modelliert“ benennen, was nicht geprüft ist; Beibehaltung als notwendige Bedingung beschrieben. |
| § 4 Abs 2, § 6 Abs 2, § 1 Abs 1 nicht genannt | In „Nicht modelliert“ aufgeführt. |
| § 6 Abs 1 und 2 im Docstring | Auf Abs 1 und 3 beschränkt; Heizungen im „Nicht modelliert“. |
| Antrag vor Geburt rechtzeitig | Vor dem Entbindungsmonat `nein`; im Monat der Geburt und Folgemonat der Lesart nach. |
| Geburten vor 2021 | `geburtAntragFrist` gibt vor 1. 1. 2021 `none`; die Vorfassung ist im Kopf benannt. |
| „Steigt mit jeder Person“ | Befund auf bewiesene Aussagen gekürzt (`ueber_zwoelf_gleich`, `zwei_ueber_eins`). |
| Stichtag-Aussage im Wohnbeihilfe-Kopf | Kopf zeigt: nur `bewilligtAm` und `tabelleAm` haben Stichtag. |
| Fußnote o) als „für jede weitere Person“ | Zitat korrigiert; Fußnote im „Nicht modelliert“. |
| Minderungen „nicht kombinierbar“ | „Kombination nicht geregelt“. |
| Darlehen nach Benützungsbewilligung `none` | Jetzt `0` („nicht zugrunde gelegt“, § 2 Abs 3); Satz `darlehen_begrenzt` bleibt. |
| Beihilfe negativ | Docstring nennt den Fall. |
| Fragen „Tabelle 1“, Jungfamilie | Frage auf Jungfamilie mit einem Kind umgestellt; „Anlage 1“ genannt. |
| Zwei-Personen-Satz, Rundung, Schwelle | Docstrings berichtigt. |
| Erzeugerpfad im Kopf der Tabelle | Pfad gestrichen. `Geraet` beschreibt den Typ. |

Nicht erledigt, mit Begründung: Die Wiener und die übrigen Gesetze der Familie bleiben außerhalb des Pakets. Die Rechtsprechung ist weiter nicht je Bestimmung abgefragt (RIS-Auftrag steht aus).
