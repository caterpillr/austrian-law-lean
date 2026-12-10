# Aktualisierungen nach dem RIS-Abgleich vom 10. Dezember 2026 (BGBl. I Nr. 103 bis 108/2026, ABGB § 184)

Quelle A (Aktualisierungs-Arbeitspaket): NoVAG (BGBl. I Nr. 104/2026), SchUG (BGBl. I Nr. 105/2026), ABGB § 184, dazu die weiteren Kundmachungen der Liste. Jeder Wortlaut wurde aus dem RIS geholt: die Kundmachungen als BGBl-Text (`https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_I_<Nr>/BGBLA_2026_I_<Nr>.html`), die konsolidierten Fassungen mit `tools/ris.py "<Gesetz>" § <Nr> --datum <Tag>` (alt: 10. 12. 2026, neu: Tag nach dem Inkrafttreten) und Wort für Wort verglichen (Differenz der Wortfolgen, nicht nach Augenmaß). Keine Commits, kein Push, keine gh-Aktionen.

## Ergebnis auf einen Blick

| Punkt | Stand vor der Arbeit | Ergebnis |
|---|---|---|
| NoVAG, BGBl. I Nr. 104/2026 (ab 1. 1. 2027) | schon eingepflegt (Fassung mit Stichtag `vorgangJahr`, Änderungstest 14, `stand.json` mit `bekannt`) | gegen den BGBl-Wortlaut geprüft: vollständig und richtig, **keine Änderung nötig** |
| SchUG, BGBl. I Nr. 105/2026 | Köpfe nannten die neuen Fassungen, aber ohne Modell; zwei Angaben ungenau (§ 45 „Abs 6“, § 71 „erster Instanz“ allein) | **§ 45 Abs 5 als Fassung ab 1. 9. 2027 eingepflegt**, Änderungstest 19; Köpfe berichtigt; § 82 in `stand.json` |
| HG 2005 und SchUG für Berufstätige (Art 2 und 3 der Novelle) | nicht modelliert | keine Änderung (grep) |
| ABGB § 184 | `ris.py stand` meldet „neue geltende Fassung NOR40146796“ | **kein Altverweis, keine Textänderung**: dieselbe Paragraphennummer mit neuem Gegenstand; `bekannt` und Notiz in `stand.json` |
| BGBl. I Nr. 108, 107, 106 | nicht modelliert | berühren nichts Modelliertes (grep) |
| BGBl. I Nr. 103 (Parteiengesetz) | **modelliert** (`PartG/*`), schon im Kopf von `PartG/Spenden.lean` berücksichtigt | betrifft ein modelliertes Gesetz, aber nur § 2 Z 5b lit j (nicht modelliert); `stand.json`-Notiz ergänzt |

## 1. NoVAG: BGBl. I Nr. 104/2026 (Kundmachung 2. 12. 2026)

**Inhalt der Novelle** (BGBl-Text gelesen, ELI `https://www.ris.bka.gv.at/eli/bgbl/I/2026/104/20261202`), drei Novellierungsanordnungen:

1. § 3 Abs 2: (a) in Z 2 (Menschen mit Behinderung) entfallen lit a, b und der Schlussteil; (b) Z 3 neu: Einsatzfahrzeuge „zur vorwiegenden Verwendung (mehr als 80%)“ einer Gebietskörperschaft (öffentlicher Sicherheitsdienst, Amt für Betrugsbekämpfung, **Zollamt Österreich neu**, Justizwache, Bundesheer) **oder einer Feuerwehr**, „sofern die Zulassung für die jeweilige Organisation bescheinigt wird“; (c) neue Z 4: das Verfahren (Bescheinigung binnen zwei Wochen bei Z 2, binnen **drei Monaten** bei Z 3; Übergang der Steuerschuld; Sperre in der Genehmigungsdatenbank; Verordnungsermächtigung), im Wesentlichen die frühere lit a und b der Z 2, jetzt für Z 2 und Z 3.
2. § 3 Abs 3: die bisherige Z 7 („Einsatzfahrzeuge der Feuerwehren“) entfällt, Z 8 wird Z 7.
3. § 15 Abs 30: „§ 3 Abs. 2 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2026 tritt mit 1. Jänner 2027 in Kraft.“ (`NOR40281986`.)

**Ab wann:** 1. Jänner 2027, keine Übergangsbestimmung (nicht „anzuwenden auf Vorgänge nach“). Neue Fassung: `NOR40281985` (RIS, Fassung ab 1. 1. 2027); bisherige: `NOR40273766`. Die Differenz der konsolidierten Fassungen (10. 12. 2026 gegen 1. 1. 2027) zeigt genau diese Änderungen und keine weiteren (§ 3 Abs 1, Abs 2 Z 1, Z 2 Satz 1, Abs 4 wörtlich gleich).

**Befund: schon eingepflegt, vollständig.** Die Fassung mit Stichtag steht in `NoVAG/Abgabe.lean` (`Sachverhalt.vorgangJahr`, `feuerwehrBefreit` ab 2027, `feuerwehrVerguetung` bis 2026, `Befreiungsgrund.einsatzfahrzeugFeuerwehr`, zwei Sätze `feuerwehr_ab_2027_nie_im_wege_der_verguetung` und `feuerwehr_vor_2027_nie_direkt_befreit`), der Änderungstest 14 steht in `Aenderungen.lean`, `stand.json` hat § 3 (`bekannt`: `NOR40281985`) und § 15 (`NOR40281986`), `Faelle/Autokauf.lean` nennt die Novelle (Benziner und E-Auto unberührt). Ich habe jede Aussage der Köpfe und Docstrings gegen den BGBl-Text gelesen: Wortlaut des Zitats (Z 3, Z 4 lit a und b, § 15 Abs 30) stimmt; die Fristen (zwei Wochen, drei Monate) stimmen; „Abs 3 hat nur noch sieben Ziffern“ stimmt. `tools/zitate.py` meldet für `NoVAG/Abgabe.lean` nur die drei Rechtssatz-Zitate (VwGH, bekannte Grenze des Werkzeugs: es prüft nur Normtexte).

**Nicht Teil des Modells (bleibt so, steht schon in „Nicht modelliert“):** die Gebietskörperschaften der Z 3 (auch das neu aufgenommene Zollamt Österreich), das Verfahren der neuen Z 4 (nur „rechtzeitig bescheinigt“), die Befreiung bei Lieferung zu Finanzierungszwecken (jetzt auch für „die jeweilige Organisation“), `Tarif.lean` ist von der Novelle nicht berührt (§ 2 und § 6 unverändert).

**Geändert:** nichts. (Der Stichtag der Fassung ist das Jahr des Vorgangs, siehe Annahme im Kopf; dass § 15 Abs 30 keine Übergangsbestimmung enthält, ist dort schon als Annahme genannt.)

## 2. SchUG: BGBl. I Nr. 105/2026 (Kundmachung 2. 12. 2026)

**Inhalt** (BGBl-Text gelesen; Art 1 SchUG, Art 2 SchUG für Berufstätige, Kollegs und Vorbereitungslehrgänge (SchUG-BKV), Art 3 Hochschulgesetz 2005), Inkrafttreten in Art 1 Z 22 (`§ 82 Abs 31`, `NOR40282004`):

* **Mit Ablauf des 2. 12. 2026 (also ab 3. 12. 2026) in Kraft:** § 23 Abs 1a, § 34 Abs 5 („bis einschließlich des Schuljahres 2028/29“ entfällt), § 77a Abs 2 und 4, § 82b Abs 3, § 82g; und mit dem Haupttermin 2027 anzuwenden: § 35 Abs 2 Z 1 lit d und e und Abs 3, § 36 Abs 4, § 38 Abs 2, § 42 Abs 4 (Übergang § 82b Abs 3: die alte Fassung gilt für abschließende Prüfungen bis zum Haupttermin 2027 und für Wiederholungen weiter).
* **Ab 1. 9. 2027:** § 18 Abs 1 und 4 (zulässige Hilfsmittel bekanntgeben; mitgeführte, nicht zugelassene Hilfsmittel beenden die Leistungsfeststellung), § 20 Abs 2 (bei lehrgangsmäßigen Berufsschulen eine Woche statt zwei Wochen), § 23b Abs 7, § 37 Abs 1, § 38 Abs 6, § 40 Abs 1, **§ 45 Abs 5**, § 70a Abs 1 bis 3, **§ 71 Abs 7a**.
* HG 2005 (Art 3): § 8 Abs 1, § 38c, § 42a Abs 5, § 52f, § 56, § 59, § 61, § 62, § 64 Abs 2a: alle mit Ablauf des Tages der Kundmachung. SchUG-BKV (Art 2): Entsprechendes für Studierende. **Beides ist nicht modelliert** (`grep` in `stand.json` und `AustrianLawLean/` nach „Hochschulgesetz“, „HG 2005“, „Berufstätige“ nur Treffer im SchOG zu Schulen für Berufstätige, nicht zum SchUG-BKV); keine Änderung, kein neuer Eintrag.

**Welche modellierten Paragraphen berührt die Novelle?** Modelliert sind §§ 18, 19, 20, 22, 23, 25, 27, 45, 70, 71 (Dokumentnummern in `stand.json`). Differenz der konsolidierten Fassungen (10. 12. 2026 gegen 1. 9. 2027), je Paragraph:

| § | Änderung | zitiert/modelliert im Modell | Folge |
|---|---|---|---|
| 18 | Abs 1 und 4 ergänzt | Abs 2 (Noten) | nicht berührt; Köpfe und `stand.json`-Notiz präzisiert |
| 19, 22, 25, 27, 70 | in keiner Novellierungsanordnung genannt | | nicht berührt |
| 20 | Abs 2 (Berufsschule eine Woche) | Abs 6 (Konferenz, Bekanntgabe) | nicht berührt |
| 23 | Abs 1a Satz 2: „zwei Pflichtgegenständen“ statt „einem Pflichtgegenstand“ (seit 3. 12. 2026) | Abs 1, Abs 1a Satz 1, Abs 1d | nicht berührt; Abs 1a Satz 2 (Wiederholungsprüfung in der letzten Stufe von Schulen mit abschließender Prüfung) steht jetzt ausdrücklich in „Nicht modelliert“ |
| **45** | **Abs 5 Satz 1: freiwilliges 10. oder 11. Schuljahr an einer allgemeinbildenden Pflichtschule dazu; Mitteilung „unter Angabe einer Rechtfertigung“** | Abs 5 (Abmeldung kraft Gesetzes) | **eingepflegt, siehe unten** |
| 71 | Abs 7a: „erster Instanz“ (zweimal) und „wegen vorgetäuschter Leistungen“ entfallen | Abs 1, 2a, 3, 4, 6, 9 (Abs 7a „im Einzelnen“ nicht modelliert) | nicht berührt; Kopf berichtigt (der alte Kopf nannte nur „erster Instanz“) |

**Eingepflegt: § 45 Abs 5 SchUG ab 1. 9. 2027** (`NOR40245011` gegen `NOR40282000`; Übergang: keine Bestimmung außer dem Inkrafttreten in § 82 Abs 31 Z 3).

* `SchUG/Fernbleiben.lean`: `Fassung` (`bis2027`, `ab2027`), `fassungAm` (Stichtag 1. 9. 2027), `schulformErfasst`, `mitteilungEingetroffen`, `abgemeldetFassung`, `abgemeldetAm`; `abgemeldet` rechnet unverändert die geltende Fassung (Aufrufer und Beispiele bleiben gültig), `Fehlzeit.mitteilungMitRechtfertigung` neu (Standard `false`; nur für `Fassung.ab2027` relevant). Neue Sätze: `schulpflichtige_nie_abgemeldet_fassung` (Abs 6 gilt in jeder Fassung), `ab2027_mitteilung_nur_mit_rechtfertigung`, **`ab2027_nie_milder`** (wer nach der geltenden Fassung als abgemeldet gilt, gilt es auch nach der neuen; Umkehrung gilt nicht), die bestehenden Sätze `schulpflichtige_nie_abgemeldet` und `mitteilung_verhindert_abmeldung` sind neu bewiesen; Beispielsatz `abgemeldet_ab2027_beispiele` erreicht beide Fassungen und alle Ausgänge (Mitteilung ohne und mit Rechtfertigung, freiwilliges Schuljahr, Grenze fünf Schultage, Schulpflichtige). Im Kopf: wörtliches Zitat der neuen Fassung und des § 82 Abs 31 Z 3, Befund, zwei neue Annahmen (maßgeblicher Tag; „unter Angabe einer Rechtfertigung“ heißt „nennt eine Rechtfertigung“).
* `Aenderungen.lean`: Änderungstest 19 `test_schug_45_abmeldung_2027` mit Abschnittskopf (beide Fassungen wörtlich, Inkrafttreten): 31. 8. gegen 1. 9. 2027, Mitteilung mit und ohne Rechtfertigung, freiwilliges Schuljahr, Grenzfall fünf Schultage, Schulpflichtiger; Import `SchUG.Fernbleiben` und Eintrag in der Liste der Fassungen.
* `stand.json`: `SchUG § 45` (Dateien um `Aenderungen.lean`, Notiz), neuer Eintrag `SchUG § 82` (`NOR40282004`, nur Abs 31), Notizen zu §§ 18, 20, 23, 71 (`bekannt` für 18, 20, 45, 71 bestand schon).
* Köpfe: `Fernbleiben.lean` (der alte Kopf sagte „in Abs 6 kommt das freiwillige zehnte oder elfte Schuljahr dazu“; richtig ist Abs 5 Satz 1, Abs 6 ist unverändert), `Aufsteigen.lean`, `Widerspruch.lean` (Fassungsdatum 10. 12. 2026, Aussage, was geändert und was gleich ist).

**Annahme dort, wo der Leser liest:** Für die Fassung ist der Tag maßgeblich, an dem die Wochenfrist für die Mitteilung abläuft (`abgemeldetAm`); das Gesetz sagt das nicht und enthält keine Übergangsbestimmung. Ein Fernbleiben, das vor dem 1. 9. 2027 begann, kann nach der neuen Fassung beurteilt werden (Issue-Kandidat unten).

## 3. ABGB § 184 (NOR12017905)

`tools/ris.py stand` meldete „neue geltende Fassung NOR40146796 ab 2013-02-01“. Geprüft:

* Zitiert ist § 184 ABGB nur in `ABGB/AdoptionEnde.lean` (Normgeschichte zu § 200 Abs 1 Z 3, Issue #92) in der **Fassung vom 1. 1. 2012** (Widerruf und Aufhebung der Annahme an Kindes Statt). Sie gilt seit dem KindNamRÄG 2013 (BGBl. I Nr. 15/2013) nicht mehr: `ris.py … § 184 --datum 2013-01-31` liefert `NOR12017905` (Widerruf und Aufhebung), `--datum 2026-12-10` liefert `NOR40146796` (**„Pflegeeltern“**, ein ganz anderer Gegenstand, in Kraft seit 1. 2. 2013).
* Also **weder ein Alt-Verweis, dessen Dokumentnummer veraltet wäre, noch eine Textänderung**: Die Paragraphennummer wurde mit neuem Inhalt wiederverwendet. Das Zitat in `AdoptionEnde.lean` nennt die Fassung 2012 ausdrücklich als historisch und stimmt (`zitate.py` findet den Wortlaut).
* Warum das Werkzeug meldet: `stand.json` führte den Eintrag schon mit `ausser_kraft: 2013-01-31`; `ris.py stand` wertet das nur aus, wenn **keine** Fassung mehr gefunden wird (`f_ is None`). Hier gibt es eine Fassung mit anderem Inhalt, also die Meldung. Behoben durch `bekannt: [NOR40146796]` und eine Notiz im Eintrag (so stehen es auch SchUG und NoVAG). Der Verweis „Pflegeeltern §§ 184, 185“ in `ABGB/Obsorge.lean` („nicht modelliert“) meint die heutige Norm und stimmt.

## 4. Die weiteren Kundmachungen der Liste

Suche (`grep -rniE`) in `stand.json`, `AustrianLawLean/`, `site/*.md`, `site/*.json`, `PLAN.md` nach KommAustria, Qualitäts-Journalismus, Zeitungszustellung, ZZFG, Medienkooperation:

* **BGBl. I Nr. 108/2026** (Zeitungszustellungs-Förderungsgesetz sowie Änderung KommAustria-Gesetz und Medienkooperations- und -förderungs-Transparenzgesetz), **Nr. 107/2026** (KommAustria-Gesetz), **Nr. 106/2026** (Qualitäts-Journalismus-Förderungs-Gesetz): **kein Treffer**, keines dieser Gesetze ist modelliert. Keine Änderung, keine `stand.json`-Notiz nötig.
* **BGBl. I Nr. 103/2026 (Parteiengesetz 2012) berührt ein modelliertes Gesetz.** Die Bundeskanzler-Kundmachung vom 10. 11. 2026 macht das Erkenntnis des VfGH vom 6. 10. 2026 (G 136/2025-26, G 27/2026-17) kund: § 2 Z 5b lit j und zwei Wort- und Zeichenfolgen in § 16 (zweiter) Abs 12 PartG werden als verfassungswidrig aufgehoben (Z 1), frühere Bestimmungen treten nicht wieder in Kraft (Z 2), „die aufgehobenen Bestimmungen sind nicht mehr anzuwenden“ (Z 3). Das ist schon in `PartG/Spenden.lean` („Nicht modelliert“) vermerkt, mit dem Hinweis, dass der RIS-Text vom 7. 12. 2026 lit j noch enthält; das Modell nimmt `Spende` als echte Spende und berührt lit j nicht. § 16 Abs 12 (Inkrafttreten Budgetbegleitgesetz 2025) wird im Modell nur in `PartG/Meldung.lean` für die Zeit vor dem 1. 7. 2025 genannt, ohne die aufgehobene Wortfolge. Ergänzt: Notiz in `stand.json` (PartG § 2), damit die Spur auch dort steht.

## 5. `ris.py stand` (einmal in dieser Sitzung)

Voller Lauf (`python3 tools/ris.py stand`, 2141 RIS-Abfragen, vor meinen `stand.json`-Änderungen): **30 offen**. Ich habe die Ausgabe mit `| tail -60` mitgeschnitten, deshalb ist nur das Ende der Rechtsprechungsliste erhalten und die Liste der 30 Meldungen **nicht vollständig gesehen**. Sichtbar offen war nur: `ABGB §6 (Vwgh)`: zwei Rechtssätze zu VwGH Ra 2026/01/0124 vom 5. 11. 2026 (`ECLI:AT:VWGH:2026:RA2026010124.L04` und `.L05`), nicht Teil dieses Auftrags. Einer der 30 Punkte war ABGB § 184 (Abschnitt 3). Die übrigen sind für den Hauptagenten neu zu lesen (ein zweiter voller Lauf in dieser Sitzung wurde der Sparsamkeit wegen unterlassen).

Gezielter Lauf nach meinen Änderungen (`ris.py stand --datei <gekürzte Kopie von stand.json>` mit nur SchUG, NoVAG 1991, ABGB § 184 und PartG § 2, 10 Abfragen): **0 offen**, alle 20 Normen `ok` (darunter der neue Eintrag SchUG § 82 und ABGB § 184). Das beweist nur, dass die von mir bearbeiteten Normen vollständig erfasst sind; „0 offen“ für das ganze Projekt melden erst der volle Lauf des Hauptagenten und die Erledigung der Rechtsprechungs-Meldungen.

## Gate

* `BEGRENZT_MAX=5G tools/begrenzt.sh lake build AustrianLawLean --wfail`: 2465 Jobs, ohne Warnung, auch `Aenderungen`, alle Faelle und Fragen.
* `verify/check_sources.sh`: OK. `lake env lean verify/Axioms.lean`: OK (163 840 Deklarationen, nur propext, Classical.choice, Quot.sound). `verify/check_links.sh`: OK (alle Namen in Code-Schrift lösen auf; die neuen Namen sind echte Deklarationen). `python3 verify/test_ris.py`: 6 Tests OK.
* Kein `sorry`, kein neues Axiom, kein `native_decide`, nichts in `paket/`, keine Namen in Code-Schrift, die die API nicht kennt.
* `tools/zitate.py` auf die geänderten Module: nur die bekannten Fehlalarme (Rechtssatz- und Entscheidungszitate, wie in `AGENTS.md` notiert); alle Normzitate, auch die neuen der Fassung ab 2027, stimmen.

## Geänderte Dateien

* `AustrianLawLean/SchUG/Fernbleiben.lean`: Fassung ab 1. 9. 2027 (siehe oben).
* `AustrianLawLean/SchUG/Aufsteigen.lean`, `AustrianLawLean/SchUG/Widerspruch.lean`: nur Köpfe (Datum der Fassung, was sich ändert, was gleich bleibt; § 23 Abs 1a Satz 2 in „Nicht modelliert“).
* `AustrianLawLean/Aenderungen.lean`: Import, Liste der Fassungen, Änderungstest 19.
* `stand.json`: SchUG §§ 18, 20, 23, 45, 71 (Notizen), neu SchUG § 82, ABGB § 184 (`bekannt`, Notiz), PartG § 2 (Notiz). **Das Feld `stand` (2026-12-09) ist nicht vorgerückt**: Das ist Sache des Hauptagenten nach dem Lauf von `ris.py stand --speichern`.
* `reviews/2026-12-10-ris-aktualisierung.md`: dieser Bericht.

## Offen

* **`site/befunde.md`, `PLAN.md`**: nicht angefasst (Aktualisierung, kein neues Paket). Der neue Befund `ab2027_nie_milder` könnte auf die Startseite, wenn der Hauptagent das will.
* **Werkzeug:** `ris.py stand` wertet `ausser_kraft` nur aus, wenn gar keine Fassung mehr da ist (Fall ABGB § 184: Nummer wiederverwendet). Möglich: eine Fassung mit `ab` nach `ausser_kraft` als „neue Norm unter derselben Nummer“ melden statt als neue Fassung. Kleine Änderung in `tools/ris.py` (Zeile 374 ff.) mit Test in `verify/test_ris.py`; ich habe sie nicht gemacht (nicht Teil des Auftrags).
* **Weitere Änderungen der Novelle, die nicht modelliert sind, aber im Modell nahe liegen:** § 18 Abs 1 und 4 (zulässige Hilfsmittel, Abbruch bei mitgeführten Hilfsmitteln; ab 1. 9. 2027), § 20 Abs 2, § 23 Abs 1a Satz 2, § 71 Abs 7a, die Prüfungsregeln der §§ 34 bis 42 und 82b. Nichts davon ändert eine Aussage der bestehenden Sätze.

## Issue-Kandidaten

### SchUG § 45 Abs 5 ab 1. 9. 2027: Welcher Tag entscheidet für die Fassung, wenn das Fernbleiben davor begann?
BGBl. I Nr. 105/2026 setzt § 45 Abs 5 mit 1. 9. 2027 in Kraft (§ 82 Abs 31 Z 3) und enthält keine Übergangsbestimmung. Maßgeblich kann der Beginn des Fernbleibens, der Tag der Aufforderung, der Ablauf der Wochenfrist für die Mitteilung oder der Eintritt der Rechtsfolge („gilt … als abgemeldet“) sein. Beispiel: Fernbleiben ab 20. 8. 2027, Aufforderung am 27. 8., Mitteilung ohne Rechtfertigung am 30. 8.: Abmeldung nach alter Fassung nicht, nach neuer ja. Das Modell (`SchUG.Fernbleiben.abgemeldetAm`) rechnet mit dem Tag, an dem die Frist abläuft (Annahme 3 im Kopf). Gesucht: Erläuterungen zur Regierungsvorlage 650 der Beilagen XXVIII. GP, Erlässe des Bildungsministeriums, Rechtsprechung des VwGH zum Übergang bei § 45 Abs 5.

### SchUG § 45 Abs 5 ab 1. 9. 2027: Was heißt „Mitteilung unter Angabe einer Rechtfertigung“?
Die neue Fassung verlangt eine Mitteilung „unter Angabe einer Rechtfertigung für das Fernbleiben“. Genügt jede genannte Rechtfertigung oder muss sie im Sinn von Abs 3 stichhaltig sein? Beispiel: Die Mitteilung nennt „Krankheit“ ohne Beleg. Das Modell nimmt an, dass die bloße Angabe genügt (`Fehlzeit.mitteilungMitRechtfertigung`); ob die Rechtfertigung hält, entscheidet Abs 3 (`gerechtfertigt`). Fundstelle, die hilft: Materialien zu BGBl. I Nr. 105/2026 (RV 650 d. B.), Rechtsprechung zu § 45 Abs 3 und 5 SchUG.

### SchUG § 45 Abs 5 und § 32 Abs 2a und 2b: Schulpflicht im freiwilligen zehnten oder elften Schuljahr
Die neue Fassung erfasst „ein freiwilliges zehntes oder elftes Schuljahr an einer allgemeinbildenden Pflichtschule gemäß § 32 Abs. 2a und 2b“. Das Modell setzt voraus, dass diese Schüler nicht der Schulpflicht unterliegen (Abs 6 gilt für sie nicht) und führt sie als Eingabe `freiwilligesSchuljahr`. Stimmt das für alle Fälle des § 32 Abs 2a und 2b (etwa wenn die Schulpflicht nach § 7 SchPflG verlängert ist, Polytechnische Schule)? § 32 Abs 2a und 2b SchUG und das SchPflG wurden dafür nicht gelesen. Gesucht: Wortlaut § 32 Abs 2a und 2b, § 7 SchPflG, Erläuterungen.

### Werkzeug: `ris.py stand` und wiederverwendete Paragraphennummern (ABGB § 184)
`ris.py stand` meldet für Normen mit `ausser_kraft`, deren Nummer später neu belegt wurde, „neue geltende Fassung“ (ABGB § 184: Widerruf der Annahme an Kindes Statt bis 31. 1. 2013, danach Pflegeeltern). Soll `stand` eine Fassung, die erst nach `ausser_kraft` beginnt, als „anderer Gegenstand unter derselben Nummer“ melden oder wegen `ausser_kraft` unterdrücken? Heute hilft nur `bekannt` im Eintrag. Entscheidung des Maintainers; Änderung in `tools/ris.py`, Test in `verify/test_ris.py`.
