# Semantisches Review: Bgld. GBezG, Nebenansprüche und Pension (30. 12. 2026)

Geprüft: `BgldGBezG/Nebenansprueche.lean`, `BgldGBezG/Pension.lean`, `Fragen/BgldGemeindebezuege.lean`, Kopf von `Bezuege.lean`,
gegen den Gesetzestext (Gesamtfassung 10000510). Kein RIS-Zugriff: Fassungsnummern, Inkrafttreten außerhalb von § 33 und Rechtsprechung sind nicht geprüft.

## Blindantworten (vor dem Code, nur aus dem Gesetz)

- Fragen: 1 200 Einwohner: 3 469 €. 500 → 501: ja (27,76 → 31,72 %). Sitzungsgeld neben Bezug: nein. Einkünfte über der Grenze: Ausübung unzulässig,
  Folge für den Zuschlag strittig. Ohne Erklärung: kein Zuschlag. Austritt 30. Juli: voller Bezug. 2½ Monate verhindert: ruht. Fortzahlung: höchstens 3 Monate.
  Jahrgang 1970: 11,08 % (mit Höchstbeitragsgrundlage; nicht bei pensionsversicherungsfreiem Dienstverhältnis). Pensionskasse: 10/11 + 1/11, kein Mehraufwand.
- § 24: ab 10. 3. ruht am 9. 5. nichts, 10. 5. je nach Zählung, ab 11. 5. ruht es. § 25b: Tag 28 rechtzeitig, Wochenendende offen.
- § 3: 1.–30. eines 31er-Monats voll; 1.–27. 2. sind 27/30. § 27 Abs 4: Monatsende; nach Ende 1 bzw. 3 Monate. § 5: 1. 3. 2026 (Sonntag) → 27. 2. oder 28. 2.
- Überraschungsfall: § 27 Abs 1, 2 und 4 gelten nach § 33 Abs 3 Z 1 schon seit 1. 7. 2012, nur Abs 3 seit 1. 1. 2013.

Zitate, Prozentsätze (§§ 9–21), die Tabelle des § 26 Abs 1a (Jahrgänge 1955–1984 einzeln, dazu ab 1985) und die Antworten der Fragen stimmen mit dem überein.

## Befunde

| Kl. | Datei, Deklaration | Was ist falsch | Was das Gesetz sagt |
|---|---|---|---|
| 1 | `Pension.lean`, `anrechnungsbetrag` | `pvFrei = .ja` gibt `some 0` vor der Datumsprüfung, auch für Dezember 2012 oder ungültige Daten; der Kopf sagt „nur ab Jänner 2013“. | § 26 Abs 2 in dieser Fassung ab 1. 1. 2013 (§ 33 Abs 3 Z 2); davor § 35 Abs 1. Zuerst Datum prüfen. |
| 1 | `Nebenansprueche.lean`, `fortzahlungCent` | Negative Jahreseinkünfte (Vermietungsverlust) erhöhen die Fortzahlung über 75 %: (34 700, −12 000) gibt 31 362,5 statt 30 362,5. | § 25c Abs 1a ordnet nur einen Abzug an. Abzug bei 0 kappen. |
| 2 | `Nebenansprueche.lean`, Kopf § 25b Abs 2 Satz 2, `zuschlag_erhoeht_gdw`, `frage_hauptberuflich_einkuenfte` | „genau dann … Einkünfte nicht übersteigen“ klingt als Gesetz; „sagt der Text nicht“ verschweigt die Gegenlesart. | Abs 2 Satz 1 gibt den Zuschlag bei Erklärung, wenn Abs 3 nicht greift; Abs 3 nennt Einkünfte nicht. `offen` ist vertretbar: Gegenlesart nennen, „im Modell“ schreiben. |
| 2 | `Pension.lean`, Kopf „Geltungsbeginn“ und Fassungszeile | „§§ 26 und 27 … seit 1. Jänner 2013 (§ 33 Abs 3 Z 2)“ stimmt für § 27 Abs 1, 2, 4 nicht; `laufendRechtzeitig`/`schlussRechtzeitig` begründen ihr `offen` bis Ende 2012 damit. | § 33 Abs 3 Z 1: § 27 Abs 1, 2 und 4 seit 1. 7. 2012; Z 2: nur § 26 Abs 1a, 2 und § 27 Abs 3 seit 2013. |
| 2 | `Fragen`, `frage_beitrag_1970` | „11,08 % des Bezuges samt Sonderzahlung“ ohne Deckel. | § 26 Abs 1 Satz 2: §§ 45, 54 ASVG (Höchstbeitragsgrundlage) gelten. |
| 3 | `Nebenansprueche.lean`, `FortzahlungLage.nach25b` | „gemäß § 25b“ = hauptberuflich ist eine Lesart, fehlt unter „Annahmen und Lesarten“. | § 25c Abs 1 sagt nur „Bürgermeister gemäß § 25b“; § 25b regelt auch Nebenberufliche. |
| 3 | `Nebenansprueche.lean`, `bezuegeRuhen`, `stellvertreterBezug` | Reisepauschalien fehlen, auch unter „Nicht modelliert“. | § 24: Bezüge und Reisepauschalien ruhen; der Stellvertreter erhält beides vom Bürgermeister. |
| 3 | `Pension.lean`, `zeitraumEnde`, `laufendRechtzeitig` | Monat 0 oder 13 wird nicht abgefangen (`⟨j, 13, 0⟩`) und liefert ein Urteil. | Unmögliche Eingaben: `offen` oder `none`. |
| 3 | `Pension.lean`, `traeger` (auch die Zahlungsfristen) | Kein Hinweis auf pensionsversicherungsfreie Organe; es kommt trotzdem ein Träger heraus. | § 26 Abs 2: § 27 ist nicht anzuwenden. Eingabe oder Annahme ergänzen. |
| 4 | `Nebenansprueche.lean`, `bezuegeRuhen` | Grenze „vor 2000 offen“ ist nicht begründet und passt nicht zu „seit 1. Juli 1998“. | § 33 Abs 1. |
| 4 | `Nebenansprueche.lean`, Kopf „Nicht modelliert“ | § 25b Abs 1 Satz 3 steht als nicht modelliert, trägt aber `@key` an `erklaerungRechtzeitig`. | Satz 3: neue Erklärung binnen vier Wochen. |
| 4 | `Nebenansprueche.lean`, `@key p5/abs1`, `p5/abs3`, `p9`–`p21` | Ganze Absätze bzw. Paragraphen beansprucht: Satz 1 von § 5 Abs 1 und 3 fehlt, ebenso die Bemessungskriterien (Arbeitsbelastung, Verdienstentgang), letztere ungenannt. | §§ 9, 14–16, 20, 21 Satz 2. |
| 4 | `Nebenansprueche.lean`, Befunde, `dreissigTage_voll` | „In einem Monat mit 31 bzw. 28 Tagen“ ist nur für Juli 2026 bzw. Februar 2027 bewiesen. | „zum Beispiel“ oder allgemeiner Satz. |
| 4 | Beide Köpfe, „Rechtsprechung“ | „keine Entscheidung zu diesen Bestimmungen … und das Review“: `Bezuege.lean` nennt nur Titel und §§ 6, 22, 25b, 26; dieses Review hat nicht gesucht. | Suche genau nennen. |
| 4 | `Fragen`, `frage_verhindert` | Die Aussage zum Stellvertreter steht in der Antwort, der Satz beweist nur das Ruhen. | § 24 Satz 2. |

## Erledigung

| Fund | Behandlung |
|---|---|
| `anrechnungsbetrag`: Datum erst nach Abs 2 geprüft | behoben, Datum zuerst, Beispiel Dezember 2012 |
| `fortzahlungCent`: negative Einkünfte erhöhen | behoben, Abzug bei null gekappt, Beispiel |
| § 25b Abs 2 Satz 2: Gegenlesart | im Kopf genannt, Satzbeschreibung auf „im Modell“ begrenzt |
| § 27 Inkrafttreten | Kopf berichtigt (Abs 1, 2, 4 seit 1. 7. 2012; zweites Halbjahr 2012 nicht modelliert) |
| Frage zum Beitrag ohne Deckel | Höchstbeitragsgrundlage genannt |
| `nach25b` als Lesart | unter Annahmen und Lesarten |
| Reisepauschalien (§ 24) | unter Nicht modelliert |
| Monat 0 oder 13 | `offen`, Beispiel |
| `traeger` ohne § 26 Abs 2 | Eingabe `pvFrei`, Ausgang `keiner`; Annahme zu den Zahlungsfristen |
| Grenze 2000 in `bezuegeRuhen` | auf 1. Juli 1998 gesetzt |
| § 25b Abs 1 Satz 3 als nicht modelliert genannt | berichtigt |
| `@key` zu weit (§§ 5, 9, 14 bis 16, 20, 21) | auf Sätze eingeschränkt, Rest als nicht modelliert |
| Befunde verallgemeinert | als Beispiele formuliert |
| Rechtsprechung: Abfrage ungenau | nach der Abfrage genau benannt |
| Frage zur Verhinderung | Satz beweist auch den Stellvertreter |

## Prüfblatt

- „Ohne Wirkung“ nachgelesen: § 23 (eigener Reisekostenanspruch; berührt nur über die Reisepauschalien den § 24), § 28 (zählt Beitragsmonate, keine Beträge), § 30 (Bescheid bei Streit): alle drei halten.
- Tabelle 1: §§ 1–35 samt 25a–25c und 30a sind erfasst, die Behandlung passt zum Text, mit den oben gemeldeten Einschränkungen (§ 26 „vor 2013 none“ gilt nicht für `anrechnungsbetrag` mit `pvFrei = .ja`).
- § 27: Die Zeile unterscheidet nicht, dass Abs 1, 2 und 4 schon seit 1. 7. 2012 gelten (§ 33 Abs 3 Z 1); „2002–2012 … binnen sechs Monaten“ ist für Abs 4 daher ungenau. Frühere Fassungen und RIS-Index: nicht prüfbar.
- Abschnitt 3: Die Rechtsprechungsabfragen konnte ich nicht wiederholen (kein RIS-Zugriff).

Erledigung zum Prüfblatt: § 27-Zeile ergänzt. Die Einschränkung zu `anrechnungsbetrag` mit `pvFrei = .ja` betraf den Stand vor der Korrektur; jetzt steht die Datumsprüfung zuerst (Beispiel Dezember 2012: `none`).
