# Review PR #1577 (inoffiziell, keine Rechtsauskunft)

**Funde: K1: 0 · K2: 3 · K3: 6 · K4: 6.** Vor dem Merge zu beheben: K2.1 bis K2.3 und K3.1 bis K3.3.

Kein falsches Ergebnis in den verglichenen Tabellen und Zahlen (§§ 16 bis 18a, 22a, 34 WHLKG; 20/30 und 100/110 Jahre; Stiftungsfristen; 218 €, 10 000 €, 1,6 Mio €, 40 %). Stichprobe mit `--datum 2027-07-01` (acht Paragraphen): jeweils dieselbe Dokumentnummer, keine neue Fassung.

## K2

### K2.1 Landesarchive: „Nein“, obwohl Zugang auf Antrag möglich ist
`AustrianLawLean/Fragen/Landesarchive.lean:25, 36, 45, 55, 73, 82, 91`. Die Fragen lauten „Dürfen Sie … einsehen?“, die Antworten „Nein“. Der Vorbehalt steht nur im Modulkopf.
- § 12 Abs 4 K-LAG: „Vor Ablauf der Schutzfrist nach Abs. 1 und 3 kann der Zugang zu Archivalien im Einzelfall auf Antrag gewährt werden …“ (Abs 6 lit a: Zustimmung, nach dem Tod die der Angehörigen).
- § 10 Abs 3 Wiener Archivgesetz: „Schutzfristen können zum Zweck der wissenschaftlichen Forschung oder aus besonders berücksichtigungswürdigen persönlichen Gründen eines Betroffenen über Antrag vom Magistrat mit Bescheid verkürzt werden …“

Vorschlag: in jeder Antwort „Ohne besonderen Zugang nein“ und den nächsten Schritt nennen (Antrag; für NÖ und Oö. die einschlägige Bestimmung nachlesen, hier nicht geprüft).

### K2.2 KuKuFG Kärnten: 1 % auch für Tiefbauten gleichgestellter Träger
`AustrianLawLean/KKFG/Foerderung.lean:150`: Bei `traeger = .gleichgestellt` und `hochbau = false` kommt `.mindestens`. § 4 Abs 2 Satz 1 und 3 sprechen von „Hochbauvorhaben“, Satz 7 sagt für Tiefbauten nur „ist anzustreben“; Abs 5: „Abs. 2 gilt auch für Bauvorhaben, die öffentlichen Zwecken dienen, von …“. Ob Abs 5 die Pflicht auf Tiefbauten ausdehnt, ist offen.
Vorschlag: für gleichgestellte Träger ohne Hochbau `offen` (eigener Ausgang) oder `.nichtAnwendbar` als benannte Lesart mit Satz.

### K2.3 `zusageMoeglich` sagt `ja` ohne die Antragsfrist
`AustrianLawLean/KKFG/Foerderung.lean:190`. § 14 Abs 3: „Der Antrag gemäß Abs. 1 ist spätestens drei Monate vor der beabsichtigten Einfuhr des Kulturgutes zu stellen.“ Ein verspäteter Antrag ergibt trotzdem `ja` („die Landesregierung darf zusagen“).
Vorschlag: `antragRechtzeitig` einbeziehen (oder umbenennen auf „Voraussetzungen des Abs 1“ und im Docstring Abs 3 nennen).

## K3

### K3.1 Sechs neue Module ohne ein einziges `@key`/`@nicht-modelliert`
`KLAG/Schutzfrist.lean`, `NOeAG/Schutzfrist.lean`, `OOeAG/Schutzfrist.lean`, `WrAG/Schutzfrist.lean`, `KtnSFG/Fristen.lean`, `WrSFG/Fristen.lean`. Deshalb prüft `stellen.py` sie gar nicht (PAKET.md § 2). Bei 20000162 und 20000164 auf Schlüssel mit eindeutiger Zuordnung zum Land achten.

### K3.2 `stellen.py --streng`: Stellen ohne Zuordnung in neuen Modulen
- `WHLKG/Betreiber.lean`: § 12 Abs 1 Satz 1 und Z 1 bis 5 (nur im Kopf genannt).
- `WHLKG/Effizienz.lean`: § 14a Abs 3 Satz 2 bis 4. Satz 4 hat eine eigene Rechtsfolge („so ist von einer technischen und wirtschaftlichen Realisierbarkeit auszugehen und der Einbau … bescheidmäßig vorzuschreiben“) und ist modellierbar.

(Weitere Meldungen zu `WHLKG/Maengel.lean` betreffen ein vorhandenes Modul, die zu § 5 Abs 7 Satz 5 KuKuFöG einen Anmerkungstext.)

### K3.3 `stellen.py` (ohne `--streng`) meldet Fehler im neuen AkkG-Modul
`AkkG/Akkreditierungsgesetz2012.lean:95-97`: „kein Text für § 17 im Zwischenspeicher“ (§ 17 fehlt auch in „Fassung:“ und `stand/`). Dokument holen und unter „ergänzend gelesen“ eintragen oder die Tags anpassen. Der fünfte Fehler (EStG) stammt nicht aus diesem PR.

### K3.4 Umschichtung ohne ihre Bedingung
`KKFG/Foerderung.lean:151`: `mehrereVorhaben` allein ergibt `.umschichtbar`. § 4 Abs 2 Satz 4 verlangt zusätzlich, dass „einzelne Hochbauvorhaben im kulturellen Sinn höher zu bewerten sind“ und trotzdem für alle ein angemessener Teil verwendet wird. Ohne diesen Grund gilt je Vorhaben 1 %. Auch die Antwort in `Fragen/Kultur.lean` nennt die Bedingung nicht.

### K3.5 Frühjahr 2020: `offen` ohne Ende, an anderer Stelle gar nicht
- `KtnSFG/Fristen.lean:110`, `WrSFG/Fristen.lean:121`, `AkkG…:130`, `StmkKuKuFG…:136`: Auch eine Jahre spätere Handlung ist `offen`. Selbst bei Hemmung oder Neubeginn gibt es einen spätesten Tag; danach `nein`.
- `AkkG…:139` `nachfristEnde` (vier Wochen, § 9 Abs 4) berücksichtigt 2020 nicht, die Achtwochenfrist daneben schon.

### K3.6 Funktionsträger-Unterlagen: modellierbare Frist als `nichtGeregelt`
`NOeAG…:102`, `OOeAG…:104`, `WrAG…:98`. Etwa § 12 Abs 4 NÖ AG: „eine Schutzfrist von 30 Jahren ab dem Ausscheiden des jeweiligen Funktionsträgers“. `nichtGeregelt` heißt laut Typ „vor der Fassung oder Eingabe reicht nicht“. Rechnen oder mit Grund als nicht modelliert taggen.
Nebenbei: `Mittelgross.grenze` mit `nurHolz` und `stroh` zugleich (widersprüchlich) ergibt `keine` statt einer Ablehnung der Eingabe.

## K4
1. `site/beitraege/befunde/APneu.md`: „Die Frist der Begutachtung …“ nennt weder das Gesetz (AkkG 2012) noch § 9 Abs 2. „an einem Tag nicht eindeutig“ ist zu eng: die beiden Zählweisen liegen immer einen Tag auseinander, nur das Wochenende gleicht es manchmal aus. „Stiftungsfristen in zwei Ländern“ sagt nicht, welche Handlung fristgebunden ist, und behauptet keine Auffälligkeit im Gesetz. Fehler im Gesetzestext behauptet keiner der vier Punkte; ein Feld „Art“ ist nur bei Spannungen vorgesehen, die neuen Module führen keine.
2. `BeschG/Beschussgesetz.lean:48`: gesucht wurde nach der Norm „BeschG“ („keine Treffer“). Die RIS-Abkürzung ist „BeschußG“; damit gibt es den Rechtssatz zu VwGH Ra 2025/03/0036, 18. 11. 2025 (ECLI …L04), den der Kopf schon erwähnt. Suchangabe berichtigen. Die Aussage zum Inhalt stimmt.
3. `Fragen/MesswesenTechnikRest.lean:35`: nennt nur § 15 (Aussetzung auf Antrag); die Aussetzung von Amts wegen steht in § 16 Abs 1.
4. Ebenda `:26`: Die Antwort zur Mängelfrist nennt weder die Nachfrist (§ 9 Abs 4: „binnen 4 weiterer Wochen“) noch die Folge ohne Nachweise (§ 9 Abs 3).
5. `WHLKG/Mittelgross.lean:336`: Der Docstring von `grenze` sollte sagen, dass die Befreiung des Abs 4 (`befreit`) nicht berücksichtigt ist.
6. `Fragen/Landesarchive.lean:25`: „einsehen lassen“ → „einsehen“.

## Stichprobe behobener Funde (im Code vorhanden)
Todesfall offen bei laufender Frist → `laeuft`; Wien Schutzwürdigkeit offen → `laeuft`; NÖ sonstige Daten → allgemeine Frist; § 16 Abs 2 nur nicht standardisiert und erst-/umfassende Prüfung; § 20a Abs 7 mit `kommtNach`; § 21 Abs 1 in der Messfrage; Stmk `offen` nur bis zum nächsten Werktag; Jahrestag der Rahmenzielvereinbarung offen. Alle acht: ja. `stand/`: nur Zugänge.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `Mittelgross.z1`, `z2`, `z3`, `z4`, `z5`, `z5Isoliert` | § 18a Abs 2 Z 1 bis 5 samt Fußnoten | stimmt (Zahlen, Leistungsgrenzen, Stichtage); Rangfragen als `offen` |
| `Mittelgross.grenze`, `beginnBestehend` | Abs 2, 5; 1 bis unter 50 MW; 2025/2030 | stimmt; Hinweis K4.5 |
| `mischEingehalten`, `befreit`, `staubTrotzBefreiung`, `z5Motorstunden` | Abs 3, 4; Z 5 Fn (3) | stimmt |
| `Grenzwerte.klein`, `kleinBiogenErst`, `gross`, `bhkwTabelle`, `bhkwAusgenommen`, `halbstundenEingehalten` | §§ 16, 17, 18, 22 Abs 3 | stimmt |
| `datenblattNoetig`, `anzeigeBestandRechtzeitig`, `stilllegungsMeldung`, `vernichtbar`, `aussetzung`, `abhilfe`, `messabstand`, `ersteMessungBis`, `reihenEingehalten` | §§ 12, 20a, 22a | stimmt |
| `regelungWirtschaftlich`, `regelungPflicht`, `anzeigeRechtzeitig`, `automatisierungWirtschaftlich`, `ausruestung` | §§ 14a, 14b | stimmt (< 10 % / 30 %, > 70 / 290 kW, 2027/2029) |
| `strafrahmen`, `anStelle`, `genannt` | § 34 | stimmt (21 000 €, sechs Wochen; Z 1, 2, 3, 5) |
| `KLAG/NOeAG/OOeAG/WrAG.lage` | § 12, § 12, § 5, § 10 | Zahlen und Beginn stimmen; K3.6 |
| `KtnSFG.rechtzeitig` | §§ 6, 9, 10, 14, 15 K-SFG | stimmt (6 M, 3 M, 2 W, 8 W) |
| `WrSFG.rechtzeitig`, `abschlussRechtzeitig`, `aufforderungHoechstfrist`, `abschlusspruefungPflicht` | §§ 7, 8, 11, 12, 13, 14, 23, 29, 30 | stimmt |
| AkkG `korrekturfristEnde`, `jahresberichtEnde`, `sechsMonateEnde`, `entzugVerfuegt`, `verwaltungsuebertretung`, `strafobergrenzeCent` | §§ 9, 12, 13 bis 16, 18 | stimmt |
| NormG `laenderbeitragCent`, `anteiligCent`, Überweisungsfristen, `einstimmigkeitSatzung`, `inKraftsetzung` | §§ 4, 15, 19 | stimmt |
| BeschG `erprobungspflicht`, `beschussZeichenMoeglich`, `erneuterEndbeschuss`, `verwaltungsuebertretung`, `geldstrafeMaxEuro` | §§ 1, 5, 7, 8, 18 | stimmt |
| `kunstAmBau`, `jeFachbereich`, `zusageMoeglich`, `antragRechtzeitig`, `dauerInnerhalbEinesJahres` | §§ 4, 8, 14, 17 K-KulturFG | K2.2, K2.3, K3.4; sonst stimmt |
| Stmk `entscheidungsfrist`, `mitteilungInFrist`, `kuratoriumslage`, `expertenFrist` | §§ 5 Abs 7, 6 | stimmt |
| K-LMG `entlehnungLage`, `genehmigungErwerb`, `monatsgrenze`, Jahresfristen | §§ 5a, 8, 13, 26, 29, 30, 35 | stimmt |

## Übersichtsseiten: fünf Vorschläge
1. Fristen: Nicht-Wohngebäude in Wien über 70 kW, Automatisierung und Beleuchtung bis 31. 12. 2029 (über 290 kW Beleuchtung bis 31. 12. 2027), § 14b Abs 1, 1a WHLKG.
2. Beträge: Verwaltungsstrafe nach dem WHLKG bis 21 000 €, § 34 Abs 2.
3. Aufbewahrung: Wiener Heizanlagen, Prüfberichte im Aufstellungsraum, § 20 Abs 2; Brennstoffbelege bis zur nächsten Überprüfung, § 20 Abs 3.
4. Meldepflichten: mittelgroße Anlage wird nicht mehr betrieben, binnen eines Monats, § 12 Abs 5 WHLKG.
5. Meldepflichten: Kärntner Stiftungen, weitere Bestellung oder Abberufung von Organen binnen zwei Wochen, § 10 Abs 4 K-SFG.

Vorhandene Zeile zur Anzeige beim Heizungstausch: den Beleg bei Nichteinbau (§ 14a Abs 3 Satz 2) und die Strafdrohung ergänzen.

## Werkzeuge
`vorpruefung.py`: 13 Hinweise (vor allem fehlende Übersichtslinks, oben aufgegriffen). `hinweise.py`: 0. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: keine Namen aus diesem PR gesehen (letzte Ausgabezeilen). `zitate.py --offline`: 7 Zitate nicht gefunden in `KLMG` (1), `KtnSFG` (3), `NOeAG` (1), `Grenzwerte` (2), dazu 11 Dokumente ohne Text; nicht geklärt.

## Nicht geprüft
Nichts gebaut, keine Mutation, kein Gate. Sätze und Beispiele nur stichprobenweise. §§ 13 bis 16 K-KulturFG über die genannten hinaus, § 6 WrLSFG-Übergangsrecht, Anlagen und Übergangsbestimmungen (Art V LGBl 25/2026), die sieben offline nicht gefundenen Zitate, die Judikaturangaben außer AkkG, BeschG und dem Stiftungstreffer, das Bild in § 18a Fn (4)/(6).
