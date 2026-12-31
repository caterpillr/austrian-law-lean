# Review PR #1621: Heizungsrecht Bgld. und OÖ, Gleichbehandlung Steiermark, Jagdrechtsabgabe Sbg., Kanalgesetz Stmk., Abgabengesetz Vbg.

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

| Klasse | Zahl | Vor dem Merge |
|---|---|---|
| K1 falsches Rechtsergebnis | 1 | ja |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 0 | – |
| K3 fehlende Prüfung | 2 | Nr. 2 ja (mit K1), Nr. 3 empfohlen |
| K4 Text und Form | 8 | Nr. 4 und 5 ja |

## K1

### 1. Burgenland: Schonregel für ältere Wärmepumpen fehlt, die Antwort ist dafür falsch
`AustrianLawLean/Fragen/HeizungRegisterLaerm.lean:25` („Die lärmtechnischen Anforderungen müssen Sie trotzdem einhalten.“), `AustrianLawLean/BgldHKG/Laerm.lean:102` (`sanierungsfrist`, Struktur `Befund`), Befunde im Modulkopf ab Zeile 30.

§ 39a Abs 2 Bgld. HK-VO 2019 (Gesetzesnummer 20001228): „Bei Wärmepumpen, die bereits vor Inkrafttreten dieser Verordnung (LGBl. Nr. 73/2021) betrieben wurden, sind nur solche baulichen oder technischen Maßnahmen gemäß § 35a Abs. 3 Bgld. HKG durchzuführen, deren Kosten in einem angemessenen Verhältnis zum Alter und Zustand der Wärmepumpe stehen und darüber hinaus für die Betreiberin oder den Betreiber unter Berücksichtigung aller Umstände zumutbar sind. Eine dauerhafte Stilllegung solcher Anlagen gemäß § 35a Abs. 4 Bgld. HKG darf von der Behörde nicht vorgeschrieben werden.“

Folge: Wer eine vor Oktober 2021 betriebene Wärmepumpe hat, liest, er müsse die Anforderungen ohne Einschränkung einhalten. Die behördliche Frist nach Abs 4 umfasst im Modell auch die Stilllegung, die hier ausgeschlossen ist.

Vorschlag: § 39a Abs 2 modellieren (Eingabe „schon vor Inkrafttreten der Novelle LGBl. 73/2021 betrieben“, Zumutbarkeit und Angemessenheit als Wertung; Stilllegung ausgeschlossen). Antwort: „Heizt Ihre Pumpe schon seit vor Oktober 2021, müssen Sie nur zumutbare und im Verhältnis zu Alter und Zustand angemessene Maßnahmen setzen; die Stilllegung darf die Behörde nicht vorschreiben.“ Den genauen Tag des Inkrafttretens aus der Verordnung nehmen.

## K3

### 2. Lärmgrenzwerte und Uhrzeiten fehlen ganz
`AustrianLawLean/BgldHKG/Laerm.lean:43` erklärt die Anforderungen der Verordnung zur Eingabe. Die Verordnung nennt sie in Zahlen. § 24c Abs 1 Bgld. HK-VO 2019, an der Grundstücksgrenze im Freien zu Nachbargrundstücken (keine Verkehrsflächen), A-bewerteter Schalldruckpegel der Dauergeräusche:

| Widmung des Nachbarn | 6–19 Uhr | 19–22 Uhr | 22–6 Uhr |
|---|---|---|---|
| Bauland-Wohngebiet | 40 dB | 35 dB | 30 dB |
| gemischtes Baugebiet, Erholung und Tourismus | 45 dB | 40 dB | 35 dB |
| Dorfgebiet, Grünland-Kellerzone | 50 dB | 45 dB | 40 dB |

Der Satz lautet „Eine unzumutbare Lärmbelästigung liegt insbesondere dann nicht vor, wenn …“: Einhalten genügt, Überschreiten ist nicht schon für sich „unzumutbar“. Dazu Abs 2 (Überschreitung zulässig, wenn der Basispegel um höchstens 3 dB angehoben wird), Abs 3 (C-bewertet höchstens 20 dB darüber), Abs 5 (Messung). Die 10-%-Toleranz des § 35a Abs 6 HKG bezieht sich auf diese Werte.

Das ist die Frage, die Menschen tatsächlich stellen („Wie laut darf die Wärmepumpe des Nachbarn in der Nacht sein?“). Vorschlag: § 24c als kleines Modul, eine Frage, ein Abschnitt auf `site/laerm.md`. Kann nach dem Merge folgen, wenn Kopf und Fragen bis dahin auf § 24c verweisen; K1 nicht.

### 3. Übersichtsseiten: fünf fehlende Zeilen
`vorpruefung.py` meldet zehnmal „keine Übersichtsseite verlinkt das Modul“; ergänzt ist nur die Entgeltauskunft.
1. Fristen, Sbg.: Jagdrechtsabgabe bis 15. Juli zahlen (§ 4 Abs 4), Abgabenerklärung bis 15. Juli im ersten Jahr der Pachtperiode (§ 4 Abs 1); Beträge-Seite oder Seite Jagen: 0,64 / 0,48 / 0,32 Euro je Hektar, mindestens 162 Euro (§ 2 Abs 2).
2. Meldepflichten, OÖ: Auflassung einer erfassten Heizungsanlage: unverzüglich jemanden mit der Streichung beauftragen (§ 49a Abs 11).
3. Fristen, Bgld. und OÖ: bestehende mittelgroße Feuerungsanlage bis 31. Dezember 2028 registrieren bzw. anzeigen (§ 45 Abs 4 HKG; § 52 Abs 12 LuftEG). Trifft kleine Betriebe.
4. Lärm: Werte des § 24c samt Schonregel des § 39a Abs 2 (siehe 1 und 2).
5. Fristen, Stmk.: Zum Kanalanschluss gibt es für Eigentümer im Gesetz keine eigene Frist; § 2a Abs 1 bindet die Gemeinden. Keine Zeile; Begründung in den Bericht.

Die Burgenländische Klimaanlagen-Erstprüfung steht schon auf `site/fristen.md`.

## K4

4. `AustrianLawLean/Fragen/AbgabenKanalJagdVbg.lean:76` „ob das vorliegt, sagt das Modell nicht“: PAKET verbietet Aussagen über das Modell. Ersetzen durch „ob es vorliegt, hängt vom Einzelfall ab“. Ebenso zweimal (Fragen 1 und 2 zur Jagdrechtsabgabe) „eine Verordnung nach § 2 Abs 2 Satz 2 wurde im RIS nicht gefunden“: in der Antwort streichen oder „Die Landesregierung kann die Beträge durch Verordnung anpassen.“
5. `python3 tools/stellen.py --streng` auf die neuen Module: 3 Fehler, 705 von 708 Sätzen zugeordnet. Ohne Zuordnung ist je ein Anmerkungssatz „Anm.: in der Fassung LGBl. Nr. 70/2026“: `p13/abs4/satz4` (`StmkLGlBG/Foerderung.lean`), `p39/abs7/satz4` (`Organe.lean`), `p51/abs5/satz3` (`Berichte.lean`). PAKET verlangt 0 Fehler. Als `@nicht-modelliert` mit Grund „Fundstellenvermerk“ eintragen.
6. Fragen ohne Alltagsnutzen, Vorschlag streichen: Teillastnachweis vor dem Inverkehrbringen (Herstellerfrage), Kalibrierung des Messgeräts des Prüfers, Dienststellenleitung als Kontaktperson. Dafür: Lärmwerte nachts; Schonregel Altpumpe; „Die Behörde hat eine Ausgleichs-/Sanierungsfrist gesetzt, wie lang höchstens?“ (acht Wochen); Jagdrechtsabgabe bis wann. Die übrigen Fragen sind nicht zu ähnlich.
7. `site/beitraege/fristen/StLGBG.md`: Die Zeile ist eine Frist der Gleichbehandlungsbeauftragten; PAKET § 6 sagt „keine Behördenfristen“. Als Auskunftsrecht vertretbar, dann im PR-Bericht begründen.
8. `AustrianLawLean/StmkKanalG/Anschluss.lean:57`: `ausnahme` ist einmal „Wertung, ob die Baubehörde eine Ausnahme erteilt“, die Entscheidung VwGH 2007/17/0142 verlangt laut Kopf einen Bescheid. Im Docstring von `anschlussPflicht` sagen: „erteilte Ausnahme (Bescheid)“, nicht bloß vorliegende Voraussetzungen.
9. `VbgAbgG/Strafen.lean` und Vorarlberg-Fragen: § 3 Abgabengesetz („Dieses Gesetz gilt nicht, wenn sich aus den Abgabenvorschriften etwas anderes ergibt.“) ist weder Eingabe noch in den Antworten genannt. Ein Halbsatz genügt: „soweit das Abgabengesetz selbst nichts anderes vorsieht“.
10. Oö. LuftEG § 47: echter Wertungswiderspruch im Gesetz, Kandidat für `site/fehler/` (nach Prüfung des LGBl.). Abs 2 Z 5 (bis 3.000 Euro) betrifft nur Eintragungen nach § 18a oder § 52 Abs 11/12, die alle Anlagen ab 1 MW voraussetzen; Abs 3 Z 4 hebt jede Übertretung nach Abs 2 bei solchen Anlagen auf 10.000 Euro. Damit laufen der Rahmen der Z 5 und die Wiederholungsregel des Abs 3 Z 1 leer. `Register.hoechststrafeCent` gibt dafür richtig `none`. Die Seite braucht alle Pflichtfelder (titel, bestimmung, art, issue, modul, kurz).
11. § 45 Abs 1 Bgld. HKG („bestehenden“): Die Lücke ist in Kopf und Befund sauber benannt, eine Gegenlesart auch. Für eine Fehlerseite reicht das noch nicht; erst Materialien zur Novelle und die Richtlinie (EU) 2015/2193 gegenlesen.

## Zu den übrigen Schwerpunkten
* **Stmk. Kanalgesetz:** §§ 2a Abs 1 und 4 stimmen am Wortlaut (100 m einschließlich, Bauland-Satz, Kostendeckel, Abs 3, 5, 5a). Die Kanalabgaben nach dem Kanalabgabengesetz 1955 stehen in `GemeindeAbg/Kanal`, kein Widerspruch gesehen; die Anschlusszwang-Module anderer Länder (NÖ WLAG u. a.) betreffen anderes Recht.
* **Sbg. Jagdrechtsabgabe:** § 2 Abs 2 Satz 2 und 3 ermächtigt zur Valorisierung ab 10 % Indexänderung. Gegengesucht im RIS (Landesgesetzblatt, Suchwort „Jagdrechtsabgabe“: authentisch ab 2014 keine Treffer, davor vier Treffer, alles Gesetze). Keine Verordnung gefunden; der Kopf des Moduls sagt das richtig. Die offene Lesart „Eigenjagd in der Stadt“ ist vorsichtig; nach dem Satzbau liegt näher, dass 0,32 Euro nur Gemeinschaftsjagden meint.
* **Vbg.:** Strafrahmen, Freiheitsstrafe, 600 Euro stimmen. Zu Selbstanzeige und Verjährung enthält das Gesetz nach der Volltextsuche nichts.
* **StLGBG:** Staffel der Gemeindeberichte entspricht §§ 51a, 57b Abs 2 und der Richtlinie (EU) 2023/970; zwei Monate Auskunft stimmt. Die Antragsfrist an die Kommission (§ 40 Abs 6) ist schon auf main und auf der Fristen-Seite. **§§ 28 bis 33:** §§ 29 ff sind das Diskriminierungsverbot gegenüber der Allgemeinheit (Land, Gemeinden als Leistende) mit Ersatzanspruch und betreffen weit mehr Menschen als der Dienstrechtsteil. Als eigenes Paket nachholen; kein Merge-Hindernis.
* **Oö. Heizungsanlagen- und Brennstoffverordnung 2022:** Volltextsuche nach Gasanlage, § 38, § 49a, Wärmepumpe ohne Treffer; keine Abweichung zu den neuen Modulen gefunden (§§ 20, 21 nur angelesen).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `pflichtRoh`, `anschlussPflicht`, `regenwasserPflicht`, `kostenLaengeCm` | § 4 Abs 1–3, 5, 5a Stmk. KanalG | stimmt |
| `entsorgungsfristEW` | § 2a Abs 1 lit a, b | stimmt |
| `ueberpruefungNoetig`, `abzusehen`, `voraussetzungAbs4`, `fristZulaessig` | § 35a Abs 1, 4, 6 Bgld. HKG | stimmt |
| `sanierungsfrist` | § 35a Abs 4 HKG, § 39a Abs 2 HK-VO | Abweichung (K1) |
| `benuetzungsverbot` | § 35a Abs 5 | stimmt (Lesart Heizsaison schon im mitgelieferten Review) |
| `neueRechtzeitig`, `aenderungRechtzeitig`, `bestehendeRechtzeitig`, `kombinationKw`, `mittelgross` | §§ 3, 44, 45 | stimmt |
| `teillastNoetig`, `teillastPunktZulaessig`, `noxGrenzwert`, `pruefgas` | § 8 | stimmt |
| `ohneNummerGesperrt`, `grundkenntnisseRechtzeitig`, `kalibrierungAktuell`, `erfahrungGenuegt`, `bescheidRechtzeitig` | §§ 37, 42 | stimmt |
| `registrierungspflichtig`, `einstellungRechtzeitig`, `kombinationLeistung`, `altanlageWeiterbetrieb`, `altanlageRegistrierungRechtzeitig` | §§ 18a, 52 Abs 12 Oö. | stimmt |
| `hoechststrafeCent` (Register, Datenbank) | § 47 Abs 2 Z 5, 28, 32; Abs 3 Z 1, 4 | stimmt (siehe 10) |
| `ausgenommen`, `erfassungspflichtig`, `eintragungRechtzeitig` | § 49a Abs 2, 8, 9, 11 | stimmt |
| `ueberSchwelle`, `anzeigepflichtig`, `ueberpruefungsAbstand` | § 38 Abs 2, 2a, 3 | stimmt |
| `satzCent`, `betragBei`, `zahlungRechtzeitig` | §§ 2, 4 Sbg. | stimmt |
| `hinterziehungRahmen`, `fahrlaessigRahmen`, `ordnungswidrigkeitRahmen` | §§ 10–12 Vbg. | stimmt |
| `feststehendeMaengel`, `kundmachung`, `vorrang`, `ausbildungsVorrang` | §§ 7, 13, 14 StLGBG | stimmt |
| `berichtPflicht`, `klarstellungRechtzeitig`, `entgeltAuskunftRechtzeitig`, `benachrichtigungRechtzeitig` | §§ 40 Abs 7, 44 Abs 1 Z 15, 51a, 57b | stimmt |

## Werkzeuge und Stichproben
* `vorpruefung.py`: 10 Hinweise (neun Übersichtsseiten, ein doppelter Satzname `bgld_grund_und_geltend`/`ooe_beispiel` in einer nur am Kopf geänderten Datei).
* `stellen.py --streng`: siehe 5. `hinweise.py`: 0 Fehler, 1 Hinweis (`Gemeinschaftsjagdgebiet` in Code-Schrift in `SbgJagdrAbgG/Abgabe.lean:51` ist kein Name).
* `zitate.py --offline`: 3 Zitate nicht gefunden in `LandesAbg/JagdFischerei.lean` (unveränderte Zeilen), 43 Dokumente ohne Zwischenspeicher.
* `kernlogik.py`: 0 harte Verstöße. `test_uebersicht_beitraege.py`: OK.
* Behobene Funde, Stichprobe: Heizung 1, 2, 3, 4 (Pufferbauart, Kombination, `bundesrechtlich`, `unnoetig`) und Abgaben 1, 4 (Regenwasser-Ausnahme, § 108 Abs 3 BAO) stehen im Code.
* `stand/`: Gesetzesnummern 20000208 (auch TVG, K-BiWG) und 20001217 (auch S-KBBG) sind je Land mehrfach vergeben; die Dateien sind getrennt, kein Verlust gesehen.

## Nicht geprüft
Lean-Bau, Mutation, Gate. Rechtsprechung (keine eigene Abfrage; die VwGH-Angaben zum Kanalgesetz nicht am Dokument geprüft). §§ 37, 39, 43, 47, 50 StLGBG (`Organe.lean`) nicht Wort für Wort. §§ 39a Abs 4 (Kosten der außerordentlichen Überprüfung) und 40 Abs 2 HK-VO nur angelesen. Kundgemachte Fassungen ab 2027 über die RIS-Fassung vom 31. 12. 2026 hinaus nicht gesucht. EABG und Bundes-GEG nicht gelesen.
