# Review PR #1633 (Patienten- und Pflegeanwaltschaften, Einforstungsrechte, AZHG, Tir. LDHG 2014)

Inoffiziell, keine Rechtsauskunft. Rechtsstand 1. Jänner 2027. Nur gelesen, nichts gebaut, keine Mutation.

## Zahl je Klasse

| Klasse | Zahl |
|---|---|
| K1 (falsches Rechtsergebnis) | 0 |
| K2 (unehrlicher Typ, Umkehrschluss, Widerspruch) | 1 |
| K3 (fehlende Prüfung, fehlende Teile) | 9 |
| K4 (Text) | 7 |

**Vor dem Merge beheben:** K3-1, K3-2, K3-3, K3-4, K3-5, K2-1. Nachholbar: K3-6 bis K3-9, K4.

## K2

### K2-1: `ja` aus bloß notwendigen Bedingungen
`StmkEinfG/Verfahren.lean:96` (`neubegruendungMoeglich`), `TirWWSG/Bestand.lean:102` (`neubegruendungMoeglichTir`), `TirWWSG/Bestand.lean:89` (`aufhebungsweg`).
- Stmk § 2 Abs 2: „kann **nur** erfolgen, wenn sie mit den Rücksichten auf die Landeskultur vereinbar ist und von der Agrarbehörde genehmigt wird.“ Abs 3: „darf erst erteilt werden, wenn …“
- Tir § 2 Abs 5: „können **nur dann** neu begründet werden, wenn …“; Abs 4: „können **nur** durch eine Entscheidung der zuständigen Behörde oder durch ein von ihr genehmigtes Rechtsgeschäft **nach Maßgabe der Bestimmungen dieses Gesetzes** aufgehoben werden.“

Alle drei geben bei erfüllten Bedingungen `ja` (PAKET §3: nie `ja` aus nur notwendigen Bedingungen). Vorschlag: `offen`, Beispiele anpassen.

## K3

### K3-1: Drei neue Module ohne jeden Stellen-Schlüssel
`KrntPPAG/Anwaltschaft.lean`, `StmkPPOG/Vertretung.lean`, `WrPPAG/Anwaltschaft.lean` haben weder `@key` noch `@nicht-modelliert` (0 Treffer). PAKET §2 verlangt es je Satz. `stellen.py` meldet deshalb dort nichts. Beim Nachtragen mit Dokumentnummer schreiben (`…/p2@LST…`), weil die Gesetzesnummern doppelt vergeben sind (siehe unten).

Zusätzlich meldet `stellen.py --streng` über die Module des PR 12 Sätze ohne Zuordnung (ohne `--streng`, ganzes Repo: 0 Fehler):
- AZHG § 9 Abs 3, 5, 6 (jeweils Einleitungssatz)
- TirLDHG § 20 Abs 3 (Einleitung, lit b, c, d), § 22 Abs 4 Satz 2, § 27 Abs 1 Satz 2 und 3, § 28 Abs 3 Satz 2, § 30 Abs 1 Satz 1

### K3-2: Fristenzeile für die Steiermark fehlt (echte Frist für Berechtigte)
Für Tirol (§ 35 Tir WWSG) und Salzburg (§ 49 S.ERG 2027) gibt es die Zeile schon, für die Steiermark nicht.
- § 45 Abs 1: „… der Agrarbehörde **und** dem Verpflichteten das Elementarereignis zu melden … innerhalb vier Wochen“ (Heimgut ab Ereignis, andere Bauten ab Kenntnis); „Gleichzeitig ist die beanspruchte Holzmenge … anzugeben.“
- § 46 Abs 1: Der Anspruch erlischt, „wenn das … Objekt vor der ordnungsgemäßen Anzeige (§ 45 Abs. 1) wiederhergestellt worden ist oder … bis zum Ende des Kalenderjahres, das auf das Jahr folgt, … ein Anspruch nicht erhoben worden ist.“

Vorschlag (`site/beitraege/fristen/EinfLG-Stmk.md` samt Modul und JSON): „Steiermark: Brand- oder Elementarschaden an einem eingeforsteten Bau der Agrarbehörde und dem Verpflichteten melden, mit geschätzter Holzmenge | 4 Wochen | Ereignis (Heimgut), Kenntnis (andere Bauten) | … | Erst melden, dann wiederherstellen; Erlöschen, wenn nicht bis Ende des Folgejahres erhoben; die Folge der versäumten vier Wochen allein regelt das Gesetz nicht.“

### K3-3: An wen zu melden ist, steht in keiner Frage und nicht im Befund
`Fragen/EinforstungElementarholz.lean:30` rät „Melden Sie sofort“, ohne Empfänger. Wer nur dem Waldeigentümer oder nur der Behörde meldet und dann baut, hat womöglich keine ordnungsgemäße Anzeige (§ 46 Abs 1 lit a). Die Wirkung einer Meldung an nur eine Stelle ist offen. Vorschlag: „der Agrarbehörde und dem Verpflichteten“ in die Fragen zu §§ 45, 46 und in die Befundzeile.

### K3-4: Rückzahlung der Bereitstellungsprämien: Raten und Stundung fehlen
`Fragen/AuslandseinsatzBereitschaft.lean:22`. § 29 Abs 3 AZHG: Bei der Hereinbringung der Prämien „ist § 55 des Heeresgebührengesetzes 2001 … anzuwenden“. § 55 Abs 2: „Hiebei können Raten festgesetzt werden … auf die wirtschaftlichen Verhältnisse … Rücksicht zu nehmen.“ Abs 3 Satz 1: „Aus berücksichtigungswürdigen Gründen kann die Rückzahlung gestundet werden.“ Auch VwGH 2013/12/0072 (X06) und Ro 2020/12/0003 (J01) sagen: Der Verweis betrifft die Hereinbringung.

Die Antwort nennt nur das offene Absehen bei Härte. Das Review des Autors hatte Stundung und Abstandnahme gerügt; nachgezogen ist nur die Abstandnahme als „offen“. Die Begründung „nennt nur Übergenüsse“ gilt für Abs 3 Satz 2, nicht für die Stundung. Vorschlag: „Sie können Raten oder Stundung beantragen (beides Ermessen); ob bei Härte ganz abgesehen werden kann, ist offen.“

### K3-5: Patientenschutz: Kosten und Verjährungshemmung fehlen
- Kärnten § 8 Abs 1: „Die Inanspruchnahme der Patientenanwaltschaft und der Pflegeanwaltschaft ist **kostenlos**.“ Nicht modelliert (`KrntPPAG/Anwaltschaft.lean:61`, Grund „ohne Rechenregel“ trägt nicht), keine Frage. Das ist die nützlichste Auskunft.
- § 58a ÄrzteG (`NOR40190744`) ist weder modelliert noch auf der Fristenseite. Abs 1: Nach schriftlich erhobener Forderung hemmt die schriftliche Verhandlungsbereitschaft. Abs 2: Wird eine Patientenanwaltschaft oder ärztliche Schlichtungsstelle „schriftlich um Vermittlung ersucht“, ist die Verjährung ab Einlangen gehemmt. Abs 3: Ende mit der schriftlichen Erklärung des Scheiterns, „spätestens aber 18 Monate nach Beginn“. Vorschlag: Hinweis bei der Schadenersatz-Zeile in `site/fristen.md` und eine Frage. Wichtig: Nur das **schriftliche** Ersuchen hemmt; § 58a betrifft Ärztinnen und Ärzte, nicht jede Pflegebeschwerde.

### K3-6: Gegenbeispiele fehlen (ohne Mutationslauf, durch Lesen)
- `pflegeanwaltZustaendig`: Behinderung und Jugendwohlfahrt nie `ja`. Wer eine davon streicht, bleibt unentdeckt, obwohl der Befund beide nennt. Stichtag 1. 5. 2014 nie geprüft, 1. 9. 2025 selbst nicht.
- `WrPPAG.zustaendig`: `angelegenheit = nein` fehlt. Berichtsfrist: Stichtag fehlt.
- `StmkPPOG.strafbarkeit`: `traeger = nein` und `informationspflichtVerletzt = nein` fehlen. `abberufungWichtigerGrund`: Wegfall und Pflichtverstoß nie `ja`. Stichtage von `sprechstundeRechtzeitig` und § 4a fehlen.
- `uvpErforderlich`: `reineWeide = nein` fehlt. `neubegruendungMoeglich`: `vereinbar`, `bestimmt` nie `nein`. `rueckuebertragungVoraussetzungen`: `ohneBewilligung`, `eigentuemerAntrag` nie `nein`.
- `schadholzVorausbezug`: Schaden und Deckung nie `nein`. `abtrennungOhneGenehmigung`: `keineRechte = nein` fehlt. `organisationKannGeltendMachen`: `waehrendAuflage = nein` fehlt.

### K3-7: Tir. LDHG §§ 24 bis 26 und § 33 Abs 9
§§ 24 (Rechtsstellung), 25 (Verschwiegenheit, Befangenheit), 26 (Weisungsfreiheit) sind laut `Kommissionen.lean` „nirgends modelliert“, ohne `@nicht-modelliert`; das ist eine Lücke im Paket. § 33 Abs 9 („Im Fall der Auflösung des Dienstverhältnisses erlischt der Anspruch auf eine Naturalwohnung“) hat eine eigene Rechtsfolge; „keine Voraussetzung außer der Auflösung“ ist kein tragfähiger Grund (`Naturalwohnungen.lean:231`).

### K3-8: Strafmündigkeit bei § 67 EinfLG
`geldstrafeImRahmen` (`Verfahren.lean:255`) kann für eine Tat `ja` geben, ohne das Alter zu kennen (§ 4 VStG: unter 14 nicht strafbar). Eingabe oder ausgewiesene Annahme ergänzen.

### K3-9: Übersichtsseiten (alle 12 Hinweise der Vorprüfung sind Übersichts-Hinweise)
Vorschlag, höchstens fünf Zeilen:
1. Steiermark Elementarholz (K3-2).
2. Schadenersatz gegen Ärztinnen und Ärzte: Hemmung nach § 58a ÄrzteG (K3-5).
3. AZHG § 31a Abs 1: Leistungen binnen 3 Jahren geltend machen (Soldatinnen und Soldaten).
4. Tir. LDHG § 33 Abs 6: Naturalwohnung binnen 3 Monaten räumen (1 bis 12 Monate möglich).
5. Stmk § 6 Abs 4 Satz 4: gesperrte Holzgebühr binnen 30 Jahren ab Sperre nachbeziehen (Gegenstück zur Salzburger Zeile).

Die übrigen Treffer sind Behördenfristen. Altersgrenzen, Beträge, Aufbewahrung: kein Bedarf; der PR führt keine neuen Euro-Beträge mit Stand 2027 ein, die auf die Beträge-Seite gehören.

## K4

1. **Stellenname Steiermark:** § 1 Abs 1 richtet eine „Patientinnen-/Patienten- und Pflege**vertretung**“ ein; Ombudsfrau oder Ombudsmann leitet sie. Fragen und Befunde nennen die Stelle „Ombudsschaft“.
2. **Räumungsfrist:** `frage_tir_wohnung_verlaengern` sagt fest „höchstens bis zu einem Jahr“; das Modul hält 13 bis 15 Monate für `offen` (`Naturalwohnungen.lean:129`). Lesart in der Antwort nennen oder den Code an den Wortlaut anpassen.
3. **Befund Kärnten** (Amtsende der Pflegeanwaltschaft mit 65) nützt Betroffenen nicht. Ersatz: kostenlos; Krankenhaus zur Patientenanwaltschaft, Heim und mobile Dienste zur Pflegeanwaltschaft.
4. **Fragen streichen** (Organisation): Kärnten Alter; Stmk Sprechstunden-Ankündigung und Abberufung; Wien Verzicht und Bericht; Tir Enthaltung in der Kommission und gemeinsame Vertrauensperson. Stmk-Strafe eher streichen.
5. **Fragen ergänzen:** Was kostet die Anwaltschaft (Kärnten)? Pflege daheim durch mobilen Dienst: wer ist zuständig? Beschwerde über niedergelassene Ärzte (Kärnten: nur Kammermitglieder für Kärnten; Stmk: freiberufliche Gesundheitsberufe, ohne Tierärzte)? Kann ich aus der Auslandseinsatzbereitschaft aussteigen (VwGH 2008/11/0181: gilt als mangelnde Eignung, Rückzahlung)?
6. `frage_stellvertretung` (`Fragen/AuslandseinsatzBereitschaft.lean:52`): „vier statt sechs Werteinheiten“ gilt nicht dort, wo § 9 Abs 8 halbiert (Entsendung nach § 1 Abs 1 Z 3 und 4).
7. `KrntPPAG`: Der Gesetzestitel steht in „…“ (nur für Normwortlaut; `zitate.py` findet ihn nicht). `altePatientenanwaltschaftGiltNoch` (`WrPPAG:95`) ist nur die verneinte Eingabe.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| patientenZustaendig | Ktn § 1 Abs 1, § 2b Abs 1 Z 1 | stimmt |
| pflegeanwaltZustaendig, pflegeBeschwerdeZustaendig | Ktn § 4 Abs 2, § 6 Abs 1 Z 2 | stimmt („insbesondere“ richtig nicht als Eingabe) |
| pflegeanwaltAltersEnde | Ktn § 5 Abs 4 lit c | stimmt |
| zustaendig, verzichtImAmt, berichtRechtzeitig, altePat… | Wr Art 1 §§ 1, 2 Z 1, 4 Abs 2, 6, 9 Abs 4 | stimmt |
| geltung, aufgabeZustaendig, sprechstunde…, abberufung…, strafbarkeit | Stmk PPOG §§ 1, 2, 3 Abs 7, 4a | stimmt |
| meldungRechtzeitig, erloschen46, erhebungRechtzeitig | Stmk EinfLG §§ 45 Abs 1, 46 Abs 1 | stimmt (ein Meldedatum für zwei Empfänger, K3-3) |
| Holzmengen, Vorausbezüge, Abzug | §§ 45 Abs 5 bis 12, 11 Abs 1, 1a, 3, 17 Satz 2 | stimmt |
| abtrennung…, vereinbarungWirksam, nachbezug…, aufstellung…, antragMoeglich | §§ 4 Abs 2, 5 Abs 1, 6 Abs 4, 8 Abs 3, 13 Abs 1 und 3 | stimmt |
| verjährung, ersitzung, vereinigung, rückübertragung, UVP, Fristen, Auflage, § 67 | §§ 2, 3, 24a, 24b, 67, 68 Abs 3 | stimmt, außer K2-1 |
| TirWWSG Bestand, Teilung | §§ 2, 3 Abs 3 | stimmt, außer K2-1 |
| rueckerstattung, ausgenommen, übergenuss, weiterverpflichtung, Ende | AZHG §§ 25, 29 | stimmt (Hereinbringung: K3-4) |
| anspruchVerjaehrt, rueckforderung… | § 31a | stimmt |
| stabWE, kontingentWE, abs1WE, werteinheitenRoh, vorschuss, § 15 | AZHG §§ 9, 14, 15 | stimmt |
| Stellvertretung, Gleichbehandlung, Sicherheit, Daten, Wohnung | Tir. LDHG §§ 2, 3, 5, 20 bis 23, 27 bis 33, 36 | stimmt an den stichprobenweise verglichenen Stellen (§§ 20 Abs 9 und 10, 22, 23, 30, 33, 36 Abs 4) |

## Geprüft ohne Fund

- **Rechtsprechung:** VwGH Ro 2020/12/0003 J01 und J02 gelesen: keine Verjährung, auch keine Analogie zum bürgerlichen Recht; die Aussage stimmt. VwGH Ra 2019/07/0065 (Verzicht braucht Bewilligung) und 2013/12/0171 X02 stimmen.
- **Änderungen an vorhandenen Modulen:** `KtnStrG` und `OoeBQAG` nur Schlüssel mit Dokumentnummer; `StmkEinfG/Ablosung` nur veraltete Marken; `AZHG/Auslandszulage` und `TirLDHG/Kommissionen` nur Prosa und Marken. Kein Ergebnis geändert.
- **Gesetzesnummern doppelt:** 10000127 (Ktn PPAG, Tir NPG), 20000303 (Stmk PPOG, K-StrG), 20000307 (Wr PPAG, Stmk Sammlungsgesetz), 20000917 (EinfLG, OÖ BQAG, NÖ BuG), 20000562 (Tir LDHG, Vbg BZG). Für K-StrG durch Dokumentnummer gelöst; für die PPAG-Module erst beim Nachtragen der Schlüssel (K3-1).
- **stand/:** geändert sind nur Dateien von Gesetzen des PR; nichts Fremdes. AZHG §§ 9, 14, 25, 29, 31a: Fassung zum 1. 2. 2027 hat dieselben NOR wie `stand/`.
- **Tir. LGBl. Nr. 111/2026** ist die KA-Gebühren- und Kostenbeitragsverordnung 2027. Sie betrifft das Gesetz nicht.
- **Stichprobe behobener Funde:** AZHG-Befundzeile; `antragMoeglich` als Wertung; Schadensursache beim Schadholz; 1. Jänner nur im Jahr +65; Vorfrist 57/56 Tage; landwirtschaftliche Schulen `offen`: alle im Code. Nicht vollständig: AZHG Hereinbringung (K3-4).
- **Werkzeuge:** `stellen.py` 0 Fehler; `hinweise.py` 0 Fehler, 1 Hinweis (Wien Bericht, unbedenklich); `kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` nur Treffer außerhalb des PR.

## Nicht geprüft

- Wald- und Weideservituten-Grundsatzgesetz 1951, Regulierungsurkunden.
- Verordnungen zu den Patientengesetzen, KAKuG und Patientencharta (Kosten in der Steiermark und in Wien), Hemmungsregeln anderer Berufsgesetze (etwa Zahnärztegesetz).
- Fristen für Betroffene nach dem Bundes-Gleichbehandlungsrecht und ihr Verhältnis zur Schlichtung nach § 22 Tir. LDHG: im PR nicht behandelt, ein Verweis wäre nützlich.
- Oö. Gegenstück zum Patientenschutz: keinen Widerspruch gesucht über die Dateinamen hinaus.
- Nachgerechnete Wochentage, Zitate ohne Text im Zwischenspeicher (`zitate.py --offline`), Bau, Gate, Mutation.
