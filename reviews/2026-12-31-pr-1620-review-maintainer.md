# Review PR #1620: Grundsteuerbefreiung (Bgld, Sbg, Vlbg), Bgld. RPG Planverfahren, Stmk. Gemeinde-Personalvertretung

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Zahl je Klasse:** K1: 0 · K2: 4 · K3: 9 · K4: 4

**Vor dem Merge zu beheben:** B1, B2, B3, B5, B7, B8. B4 entweder beheben oder die Erledigung berichtigen.

## K2

**B1. Die sechs Fragen zum Burgenland erscheinen nicht auf der Webseite.**
`AustrianLawLean/Fragen/BgldPlanverfahren.lean:16-59`. Die Docstrings haben weder „**Frage:**“ noch „**Antwort:**“. `site/build.py:1928` nimmt nur Docstrings mit „**Frage:**“. Die Seite bekommt null Fragen, obwohl die Gruppe eingetragen ist.
Vorschlag: auf die Form aus PAKET.md umstellen. Dabei: „Sie bauen in Österreich, im Burgenland“ glätten. In `grosse_flaeche_offen` sind die Aussagen zu § 44a und zum Außerkrafttreten nicht vom Satz gedeckt.

**B2. Salzburg: Bedingung des § 4 Abs 3 Z 3 fehlt, die Frage behauptet sie unbedingt.**
`SlbgBautenGrStBG/Befreiung.lean`, `Fall.baubehoerde`, `wirkt`; `Fragen/GrundsteuerBefreiung.lean`, `frage_sbg_anzeige_vor_oktober`.
Norm (LSB12013017): „bis zu diesem Zeitpunkt oder in der Folge die Übereinstimmung der baulichen Anlage mit der erteilten Bewilligung baubehördlich festgestellt wird, **soweit dies nach dem Baupolizeigesetz vorgesehen ist**.“ § 4 Abs 1 Satz 3 nennt den Fall ohne Überprüfung ausdrücklich.
Ist keine Feststellung vorgesehen, bleibt die Befreiung im Modell `offen`, oder sie wird `nein`, wenn jemand „nicht festgestellt“ eingibt. Die Antwort „Voraussetzung ist … dass … die Baubehörde die Übereinstimmung festgestellt hat“ ist zu weit.
Vorschlag: Eingabe „Feststellung vorgesehen“; Antwort und Kopf ergänzen; Sätze für beide Richtungen.

**B3. Verschlüsselter Satz ohne Rechnung: Wochenfrist des § 8 Abs 8 Satz 3 Stmk. GPVG.**
`StmkGPVG/Versammlung.lean`, `enthebungBeschlossen` trägt `@key p8/abs8/satz3`.
Norm (LST40007178): „so ist **innerhalb einer Woche** neuerlich eine Dienststellenversammlung mit diesem Tagesordnungspunkt einzuberufen“.
Gerechnet wird nur die Beschlussfähigkeit. Die Frist fehlt, auch unter „Nicht modelliert“.
Vorschlag: Fristfunktion ergänzen.

**B4. „Behoben“ trifft nicht zu (F13 der Grundsteuer-Prüfung).**
Erledigung: „Behoben: `nein` bleibt `nein`, Gate nur bei nicht entschiedenem Ergebnis“. Im Code steht in `BgldGrStBG/Befreiung.lean` (`befreitImJahr`) `if Datum.lt f.bescheidAusgestellt geltungsbeginn then .offen else r`, ebenso in `VlbgGrStBG/Befreiung.lean` mit `vollendetAm`. Auch Feststehendes wird `offen`: eine Ferienwohnung mit Vollendung 2010, oder ein Jahr weit nach Ablauf der Dauer. Salzburg ist gleich gebaut für Beendigungen vor dem 1. Juli 1998.
Nebenwirkung im Burgenland: Jeder Bescheid vor dem 19. Dezember 2024 ergibt `offen`, also fast jede heute laufende Befreiung; `altbescheid` ist über `befreitImJahr` nie erreichbar.
Vorschlag: Das Ergebnis `nein` dort durchlassen, wo es nicht von der ungelesenen Vorfassung abhängt (Ende des Zeitraums, § 1 Abs 4 nur nach Prüfung der Vorfassung), sonst die Erledigung berichtigen.

## K3

**B5. Vorarlberg: Zwei-Jahres-Frist fehlt auf der Fristenseite.** § 4 Abs 1 (LVB40004879): „wenn der Antrag auf Steuerbefreiung innerhalb von zwei Jahren ab Vollendung des Bauvorhabens gestellt wird“. Das Burgenland hat eine Zeile, Vorarlberg nicht (`vorpruefung.py` weist darauf hin). Folge: wirksam erst ab dem Jahr des Einlangens. In die Zeile gehört, dass schon Benützung oder Vermietung als Vollendung zählt (Abs 3).

**B6. Zwei Verweisfehler im Gesetzestext ohne Fehlerseite (Bgld. RPG).** Beide sind echte Fehler:
* § 44b Abs 4: „Der Abgleich der digitalen Daten nach Abs. 4“; den Abgleich regelt Abs 3.
* § 44a Abs 6: „Erinnerungen gemäß Abs. 4“ und „entsprechend Abs. 2 und 4 … aufzulegen“; Auflage und Erinnerungen stehen in Abs 3, Abs 4 schließt die Umweltprüfung aus, Abs 2 betrifft Anpassungen.

Vorschlag: `site/fehler/` mit allen Pflichtfeldern und Issue. Kein Blocker.

**B7. `stellen.py --streng` meldet einen echten Fehler.** `StmkGPVG/Mitwirkung.lean`: § 47 Abs 2 Satz 1 („Die gemeinderätliche Personalkommission besteht:“) ohne Zuordnung. Die übrigen Meldungen verschwanden, sobald die Dokumente im Zwischenspeicher lagen.

**B8. Salzburg: Anzeigepflicht bei Zweckänderung fehlt.** § 5 Abs 2 (LSB12013018): „der für die Festsetzung der Grundsteuer zuständigen Gemeinde binnen vier Wochen anzuzeigen“. Unter „Nicht modelliert“ steht sie ohne Grund, auf der Meldepflichtenseite fehlt sie. Sie trifft Private. § 2 des Aufhebungsgesetzes (LGBl. Nr. 69/2026, am authentischen Text gelesen): „… gewährte Grundsteuerbefreiungen bleiben unberührt.“ Ob §§ 5 Abs 1 bis 3 für diese weitergelten, sagt der Satz nicht ausdrücklich; das Modell wendet Entzug und Wiedergewährung nach 2026 an, ohne die Lesart zu nennen (nur der Antrag ab 2026 ist `offen`).
Vorschlag: Fristfunktion, Zeile, Lesart im Kopf.

**B9. Stmk, Anfechtung: AVG ist anzuwenden, die Wochenendverschiebung bleibt trotzdem `offen`.** § 36a (LST40020338): „Auf das Wahlprüfungsverfahren ist das Allgemeine Verwaltungsverfahrensgesetz 1991 anzuwenden.“ Das Modul nutzt das für die Postaufgabe (§ 33 Abs 3 AVG), rechnet `anfechtungBegruendet` aber mit `rechtzeitigMitOderOhneVerschiebung`. Nach § 33 Abs 2 AVG wäre der nächste Werktag sicher `ja`. Falls die Anfechtung beim Wahlausschuss noch nicht als „Wahlprüfungsverfahren“ gelesen wird, das als Lesart nennen. Zeile auf der Fristenseite mitziehen.

**B10. Steiermark: Wahlordnung nicht erfasst.** Gemeinde-Personalvertretungs-Wahlordnung 1994 (Gesetzesnummer 20000415) ist in Kraft und steht nicht in `stand/`. Stichprobe: § 9 Abs 1 (Wahlvorschläge drei Wochen vorher **bis 13 Uhr**, persönlich oder bescheinigte Post, bei Post zusätzlich Anruf), § 11 Abs 1 (Briefwahlantrag bis zum dritten Arbeitstag vor dem Wahltag). Folgepaket. Kurzfristig im Kopf von `Wahlverfahren` nennen; die Uhrzeit betrifft die vorhandene Vorschlagsfrist in `Wahl.lean`.

**B11. Steiermark, Bildungsfreistellung: sicherer Teil geht verloren.** `Freistellung.bildungsfreistellung 5 0 20 .ja .offen` ergibt `offen`, obwohl 15 Tage nach § 39 Abs 1 feststehen. Gleiches bei `ausnahmefall = .ja`: `kannAusdehnen` sagt nichts über die 15 Tage (PAKET: sichere Teile ausgeben).

**B12. Salzburg, unmögliche Eingabe.** `Entzug.wiederBeantragt jahr antrag` mit `antrag < jahr` gilt als nie entzogen und kann `ja` ergeben. Abfangen.

**B13. Zwei weitere Landesgesetze fehlen.** In Kraft sind laut RIS-Titelsuche auch Tirol (Grundsteuerbefreiungsgesetz 1987, 10000100) und Kärnten (K-GSBG, 10000059); beide sind nicht in `stand/`. Kein Blocker; Folgepaket. Die Suche war nur eine Titelsuche.

## K4

* **B14.** `Fragen/GrundsteuerBefreiung.lean`: Die Antworten beginnen mit „Ja, im Modell“ / „Nein, im Modell“ und sprechen von „Lesart“ und „das Beispiel setzt beides voraus“ (PAKET: nichts über das Modell).
* **B15.** Die beiden Salzburger Fragen behandeln Anzeigen von 2011 und nennen die Aufhebung mit 1. Jänner 2027 nicht. Sie nützen heute niemandem: streichen oder durch eine Frage zu § 2 des Aufhebungsgesetzes ersetzen.
* **B16.** Vorarlberg § 5 Abs 1, 2: „Verhältnis des … Einheitswertes des Steuergegenstandes … zum Einheitswert der nicht steuerbefreiten Teile“. Als Quotient gelesen ist es **mindestens** 100 Prozent (genau 100, wenn nichts befreit ist; bei voller Befreiung Division durch null). „Maßgebend“ schreibt aber nicht vor, dass der Quotient selbst die Kürzung ist. Also kein Kandidat für eine Fehlerseite, sondern eine unvollständige Formel. „Der Wortlaut ergibt kein Ergebnis unter 100 Prozent“ abschwächen. Burgenland rechnet bei gleichem Aufbau eine Lesart, Vorarlberg nicht; angleichen oder begründen.
* **B17.** § 38 Abs 4 Stmk: „für je angefangene weitere 3000 Bedienstete ein weiterer“ lässt bei 3 001 auch vier statt drei zu; die gewählte Lesart steht nirgends.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| Bgld `gegenstand`, `rechtzeitigBis` | §§ 1, 3 Abs 2 | stimmt (24 Monate, 6 Monate) |
| Bgld `letztesJahr`, `wirksamImJahr`, `altbescheid` | §§ 2, 7 Abs 1 | stimmt |
| Bgld `befreitImJahr` | § 5 | Entzug stimmt; Gate siehe B4 |
| Bgld `hundertsatz` | § 4 Abs 2 | ausgewiesene Lesart |
| Sbg `neubauGilt`, `nutzungGenuegt` | § 2 Abs 1 Z 1, Abs 2, 3 | stimmt (eineinhalbmal, 120 m²) |
| Sbg `anzeigeRechtzeitig`, `wirkt` | §§ 1, 4 Abs 3, 4 | Z 3 siehe B2 |
| Sbg `befreitImJahr` | § 5, LGBl. 69/2026 | B8, B12 |
| Vlbg `grenzeLitA/LitB`, `gegenstand` | § 1 Abs 1, 3, 4 | stimmt |
| Vlbg `vollendetAm`, `wirkt` | § 4 Abs 1 bis 3 | stimmt |
| Vlbg `befreitImJahr` | § 4 Abs 4 | Ende stimmt; Gate siehe B4 |
| Vlbg `rundeEW`, `rundeCent`, `ewRundung` | §§ 5 Abs 3, 8 Abs 3 | stimmt |
| Stmk `zentralausschussMitglieder` | §§ 12, 13 | stimmt |
| Stmk Sitzungen, Beschlüsse, Konstituierung | §§ 15 bis 17 | stimmt |
| Stmk `ruht…`, `erloschen`, `krankheitRuht` | § 19 | stimmt |
| Stmk `vorzeitigesEnde`, `ruecktrittBeschlossen`, `neuwahlAusschreibung` | §§ 20, 21 | stimmt |
| Stmk Versammlung | § 8 Abs 1, 3, 7, 8 | stimmt bis auf B3 |
| Stmk Umlage, Anhebung | § 45 Abs 1 | stimmt |
| Stmk Mitwirkung | § 10 Abs 2 bis 8 | stimmt |
| Stmk Kommission | §§ 47, 48, 50 | stimmt (B7) |
| Stmk Freistellung | §§ 38 Abs 4, 39 | B11, B17 |
| Stmk Wahlverfahren | §§ 27, 32, 34, 36 | B9 |
| Bgld Entwicklungskonzept | §§ 29, 30 | stimmt (8 Wochen, 15. Tag, kein Schweigen) |
| Bgld Widmungsverfahren | §§ 42, 42a, 43, 56 Abs 16 | stimmt (12 Wochen, Beginn frühestens 7. 1. 2025) |
| Bgld vereinfachtes Verfahren | §§ 44, 44a | stimmt (6 Wochen, Grenzen, Kategorien) |
| Bgld Bebauungsplan | §§ 45 Abs 6, 48, 48a, 49, 51 Abs 2 | stimmt |

Genehmigung durch Schweigen am Wortlaut: ja beim Flächenwidmungsplan (§ 42a Abs 2, 12 Wochen ab vollständiger Vorlage; vereinfacht 6) und beim Bebauungsplan (§ 48a Abs 2), nein beim Entwicklungskonzept (§ 29 Abs 11). Das Modell entspricht dem.

## Stichprobe behobener Funde

| Fund | Im Code? |
|---|---|
| Grundsteuer F1 (späte Anzeige folgt der Baubehörde) | ja |
| Grundsteuer F2 (150 m² ab sechs Personen) | ja |
| Grundsteuer F13 (`nein` bleibt `nein`) | **nein**, siehe B4 |
| Bgld RPG 1 (Entfall der Auflage nur im Fall des Satzes 1) | ja |
| StmkGPVG 1 (Karenz sechs Wochen bis drei Monate `offen`) | ja |
| StmkGPVG 4 (§ 50 Abs 2 ohne Einigung) | ja |

## Fristenzeilen und Übersichtsseiten

Die Zeilen Grundsteuer Burgenland, Flächenwidmungsplan-Erinnerungen, Wahlanfechtung und Einspruch stimmen in Beginn, Dauer und Folge. „Freie Tage: nicht sicher“ ist vorsichtig; zur Anfechtung siehe B9.

Vorschläge für fehlende Zeilen:
1. Vorarlberg, Antrag auf Grundsteuerbefreiung, 2 Jahre (§ 4 Abs 1) (B5).
2. Burgenland, Erinnerungen gegen den Bebauungsplan-Entwurf, 4 Wochen (§ 48 Abs 3, jedermann).
3. Burgenland, Erinnerungen zum Entwicklungskonzept, 8 Wochen (§ 29 Abs 4, begrenzter Personenkreis).
4. Salzburg, Meldepflicht Zweckänderung, 4 Wochen (§ 5 Abs 2) (B8).
5. Steiermark, Bildungsfreistellung ankündigen, 4 Wochen (§ 39 Abs 4).

Burgenland und Vorarlberg: Eine Pflicht Privater, den Wegfall der Voraussetzungen zu melden, steht in den gelesenen Paragraphen nicht (Burgenland § 5 Abs 1 Satz 2 verpflichtet die Landesregierung). Keine Zeile bei Beträgen nötig.

## Fragen

Nützlich: verspäteter Antrag (Bgld), 81 m² Mietwohnung und Ferienwohnung (Vlbg), Karenz und Bildungsfreistellung (Stmk), Schweigen und Einwände (Bgld RPG). Entbehrlich: die zwei Salzburger Fragen (B15), `frage_stmk_gemeinde_dienstfrei` und die Umlagefrage (reines Ablesen).

## Werkzeuge

* `stellen.py --streng` (PR-Module): B7; sonst 0 Warnungen.
* `stellen.py` (ganzes Repo): vor dem Nachladen 30 Fehler; nach dem Nachladen nicht neu gelaufen. Die CI ist maßgebend.
* `hinweise.py`: 0. `zitate.py --offline`: OK, 18 Dokumente damals ohne Text. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: keine Ausgabe.
* `stand/`: bei StmkGPVG und Bgld RPG kein Eintrag, keine Datei und kein Feld verloren. Keine Kollision: Die neuen Dateien tragen Land und Nummer.

## Nicht geprüft

* Nichts gebaut, keine Mutation, kein Gate, kein Seitenbau (B1 ist am Code von `site/build.py` gelesen).
* Rechtsprechung: keine eigene Suche, die zitierten Entscheidungen nicht nachgeschlagen.
* Frühere und ab 2027 kundgemachte Fassungen (außer LGBl. 69/2026), EABG und Energiezonen.
* § 108 Abs 3 und 4 BAO im Wortlaut; § 59 Bgld. RPG; §§ 23, 26, 28 Stmk. GPVG.
* Gesetzesseiten für die drei neuen Landesgesetze: unter `site/gesetze/` kein Eintrag gefunden; ob nötig, nicht geklärt.
* Anschluss an die Module aus PR #1616 nur über die Satznamen-Prüfung.
