# Review PR #1602 (Jahreswechsel 2027 und fünf Gesetzespakete), Stand 31. Dezember 2026

**K1: 0 · K2: 2 · K3: 5 · K4: 5**

Vor dem Merge beheben: **K3-1 bis K3-4, K2-1, K2-2**. K3-5 und K4 können nachkommen.

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

## Antworten auf die Schwerpunkte

* **Bgld. Grundversorgung:** Der neue Text (LGBl. 104/2026) regelt Anspruch, Taschengeld, Kürzung usw. ab 2027, und `Grundversorgung2027` rechnet das. Dass die alten Funktionen in `Gesetz` ab 2027 `offen` geben, ist richtig: Sie sind abgelöst. Weiter gilt die alte Fassung nur nach § 22 Abs 3 (Leistungen vor 2027). Es fehlt die Verordnung zu den Beträgen (K3-1).
* **Stmk. § 24 Abs 9, § 30b:** Wortlaut mit LGBl. 126/2026 verglichen (Art 3 Z 1 und 2, § 43 Abs 25), stimmt. Der konsolidierte Text von § 30b zeigt noch „Z 1 und 2“.
* **Oö. Tourismus:** Höchstbemessungsgrundlage und alle 28 Mindestbeiträge stimmen mit LGBl. 100/2026. Ortstaxe Aspach und Schwanenstadt stimmt mit LGBl. 119/2026 (Betrag und Zeitraum).
* **Tiroler Patientenentschädigungsfonds:** 30. September steht in Art 7 des LGBl. 107/2026, Inkrafttreten 1. 1. 2027, ohne Übergang. Berichte bis 2025 nach der alten Frist, Bericht über 2026 nach der neuen: als Lesart ausgewiesen, vertretbar.
* **Sbg. Fischerei und § 37 LTWO:** §§ 8, 16, 19, 24 Abs 6 und 57 Abs 17 mit LGBl. 133/2026 verglichen, § 37 mit LGBl. 142/2026; stimmt bis auf K2-2.
* **Bgld. §§ 22j, 22k:** Der unveränderte Bestand ist über `vorhaben` ausgenommen. Es fehlt die erste Standortverordnung (K3-3).
* **stand/:** Stichprobe Bgld. LBetreuG: geltende Nummer als `dokumentnummer`, neue unter `bekannt`; in Ordnung.
* **Verweisfehler:** am Wortlaut bestätigt. § 8 Abs 1 Z 6 nennt „gemäß Abs. 6“ (Abs 6 regelt die Verhältnismäßigkeit); § 12 Abs 1 nennt „§§ 10 und 11“, einen § 10 ohne Buchstaben gibt es nicht. § 24 Abs 6 Sbg.: Die Fassung vom 31. 12. 2026 (`LSB40023727`) hat den letzten Satz, `LSB40032293` hat ihn nicht; LGBl. 133/2026 Z 14.3 fasst ihn neu und streicht ihn nicht.

## K2

**K2-1 `AustrianLawLean/BgldLBetrG/Grundversorgung2027.lean:150`, `schutzbeduerftig` und Kopf „Geltungsbeginn“.** Der Kopf sagt: „Die Funktionen mit Stichtag […] antworten vor dem 1. Jänner 2027 `offen` bzw. `none`“. `schutzbeduerftig` hat einen Stichtag und prüft ihn nicht: `schutzbeduerftig ⟨2026,6,1⟩ .antragOffen = ja`. `alterBescheidAufrecht` hat ebenfalls einen Tag, steht im Kopf aber unter „Ohne Stichtag“.
Vorschlag: `if vorher tag then offen` ergänzen; den Satz im Kopf berichtigen.

**K2-2 `AustrianLawLean/SbgFischG/Pacht.lean:377`, `bestellungRechtzeitig` (auch `Fragen/SalzburgNovellen2027.lean`, `frage_bewirtschafter`).** § 8 Abs 2: „binnen vier Wochen ab Eintritt der Erforderlichkeit zum Bewirtschafter zu bestellen.“ Die Bestellung ist eine Handlung des Berechtigten, keine Eingabe an eine Behörde. Das Modell verschiebt das Ende trotzdem fest (AVG oder EuFrÜb) und gibt für den Tag nach dem rechnerischen Ende `ja`: `bestellungRechtzeitig ⟨2027,3,1⟩ ⟨2027,3,30⟩ = ja`, obwohl vier Wochen am 29. März (Ostermontag) enden.
Vorschlag: `rechtzeitigMitOderOhneVerschiebung` (dazwischen `offen`); dasselbe für `anzeigeRechtzeitig` prüfen.

## K3

**K3-1 Burgenland: Grundversorgungs-Verordnung fehlt.** LGBl. Nr. 93/2023 (Gesetzesnummer 20001441, im RIS auch in der Fassung vom 1. 1. 2027):
* § 1 Z 1 lit b: Taschengeld „pro Person und Monat 40,00 Euro“; dazu die Höchstsätze für Unterkunft, Verpflegung, Miete, Bekleidung (150 Euro) und Schulbedarf (200 Euro).
* § 2 Abs 1: Freibetrag bei Erwerbseinkommen „110,00 Euro“, für jedes weitere Familienmitglied im Haushalt „80,00 Euro“; Abs 2: für Vertriebene Kürzung um 65 % des übersteigenden Einkommens.

Weder Modul noch Fragen nennen sie; `Grundversorgung2027` führt „§ 12 Abs 3 (Freibetrag)“ nur als nicht modelliert. Sie stützt sich auf § 9 Abs 2 und 3 des LBetreuG (heute § 12 Abs 2 und 3); ob sie ab 2027 ohne Weiteres weitergilt, steht nicht ausdrücklich im neuen Gesetz.
Vorschlag: Verordnung zitieren, Freibetrag und Taschengeld rechnen (mit diesem Vorbehalt), eine Frage zum Freibetrag.

**K3-2 Tirol: Reisegebührenverordnung fehlt.** LGBl. Nr. 3/2012 (Gesetzesnummer 20000503):
* § 2 (`LTI40050716`): „Die Tagesgebühr beträgt 36,50 Euro.“ Nächtigungsgebühr „bei Reisen innerhalb Tirols 37,70 Euro und bei Reisen in andere Länder 50,30 Euro“.
* § 1 (`LTI40053175`): Kilometergeld 0,25 / 0,50 / 0,15 Euro.

Modul, `Fragen/TirolRGV.lean` und der Befund sagen nur, die Höhe stehe in einer Verordnung und sei nicht berechnet. Damit fehlt Betroffenen die wichtigste Zahl.
Vorschlag: Beträge mit Fassungstag aufnehmen (Geltungsbeginn je Betrag an den Kundmachungen prüfen, die § 0 nennt), in Fragen und Befund nennen, `stand/` ergänzen.

**K3-3 Burgenland: Rechenzentrum-Standortverordnung Nickelsdorf fehlt.** LGBl. Nr. 99/2026 vom 23. Dezember 2026 legt den ersten Standort fest (rund 38,75 ha, KG Nickelsdorf) „für eine maßgebliche elektrische Bezugsleistung von insgesamt höchstens 500 MW“, mit Auflagen (Bebauungsdichte 60 %, Höhe 25 m, geschlossene Kühlkreisläufe, Frischwasser für Kühlung höchstens 14 040 m³ im Jahr). Wer die Frage „Brauche ich einen festgelegten Standort?“ liest, muss wissen, dass es jetzt einen gibt.
Vorschlag: im Kopf von `BgldRPG/Rechenzentren.lean` und in `frage_standort` nennen; die Auflagen wenigstens unter „Nicht modelliert“.

**K3-4 Fehlerseiten fehlen (AGENTS.md 8a, PAKET.md).**
* `site/fehler/bgld-gvg-8-abs-1-z-6-verweis-abs-6.md` und `site/fehler/bgld-gvg-12-abs-1-verweis-10.md`, je mit Issue.
* `site/ris-abweichungen/` für § 24 Abs 6 Sbg. Fischereigesetz: Der konsolidierte Text ab 2027 lässt den Satz aus, den LGBl. 133/2026 Z 14.3 neu fasst („spätestens am selben Tag der Notabfischung zu informieren“).

**K3-5 Fristenübersicht: Tiroler Reiserechnung fehlt.** § 16 Abs 1: „bis zum Ende des dritten Kalendermonats […], der der Beendigung der Dienstreise oder der Übersiedlung folgt“, Satz 3: sonst erlischt der Anspruch. Das passt in die vorhandene Tabelle (Anlass „Reisegebühren als Tiroler Landesbedienstete abrechnen“, Dauer „bis Ende des 3. Folgemonats“, Ab wann „Ende der Dienstreise“, Versäumt „Anspruch erlischt“).

## K4

1. `Grundversorgung2027.lean:89`, „Nicht modelliert“: § 4 Abs 7 (Haftungserklärung) fehlt in der Liste.
2. `Fragen/EhrungenStmk.lean`: Die Einladungsfrage rechnet mit einem Ehrungstermin am 26. Februar 2026, der vorbei ist. Vorschlag: Termin 2027.
3. `Fragen/TirolRGV.lean`, Reiserechnung: „Ist der 30. Juni 2027 ein Werktag (das ist ein Mittwoch)“ ist für Laien verwirrend. Vorschlag: „Bis Mittwoch, 30. Juni 2027. Im Juli ist es zu spät.“
4. `site/steuern.json`, Oö. Tourismusbeitrag: „Stand RIS 7. 12. 2026“, zitiert aber die Kundmachung vom 15. 12. 2026.
5. `StmkEhrenzG/Ehrenzeichen.lean:56`, `StmkSportEhrenzV/Auszeichnungen.lean:50`, `VlbgLSG/Landessymbole.lean:55`: Titel stehen in „…“, das für Normwortlaut reserviert ist (`zitate.py`). Vorschlag: ‚…‘.

## Fragen

Zu viele für das, was Menschen im Alltag fragen.
* Kürzen: `Finanzgebarung` (neun Fragen an Gemeindekassen; zwei bis drei reichen), `Wahlkammern` (Rechenbeispiel mit drei Sitzen und Losfall), `SalzburgNovellen2027` (Widerruf der bedingten Nachsicht), `RechenzentrenBgld` (Aufteilen).
* Nützlich: Krankenstand Stmk., Grundversorgung Meldung und Antrag, Fischerkarte, Reiserechnung, Oö. Mindestbeitrag.
* Ergänzen: Freibetrag Grundversorgung Bgld.; „Darf ich morgen mit der Salzburger Jahresfischerkarte 2026 fischen?“ (im Modell `offen`, das ist die dringendste Frage zum 1. 1.); Höhe der Tiroler Tagesgebühr.

## Übersichtsseiten: fehlende Zeilen

1. Fristen: Tiroler Reiserechnung (§ 16 Abs 1 TRGV).
2. Beträge: Tiroler Tages- und Nächtigungsgebühr (§ 2 Reisegebührenverordnung).
3. Beträge: Freibetrag bei Erwerbseinkommen in der Bgld. Grundversorgung (§ 2 Grundversorgungs-Verordnung).
4. Beträge: Oö. Mindestbeitrag zum Tourismus 2027 (LGBl. 100/2026).

## Stichprobe behobener Funde (Bgld-Review)

Im Code vorhanden: K1-1 (`zuUnrechtBezogen`), K1-2 (`erforderlich`), K2-1 (`Leistung`), K2-2 (`vorhaben`), K2-3 (10 MW in der Antwort), K2-4 (Zuweisung), K2-6 (`gerichtlich`), K3-1 (`quartierZweimalAbgelehnt`), K3-2 (Meldepflicht-Zeile).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| Bgld `schutzbeduerftig` | § 3 Abs 1 Z 4 lit a bis j | stimmt; Stichtag fehlt (K2-1) |
| Bgld `anspruch`, `schuldFrei` | §§ 3, 4 | stimmt (Ruhen als `nein` für den Zeitpunkt, ausgewiesen) |
| Bgld `taschengeld`, `erwachsenenQuartier` | § 6 Abs 1 Z 3, § 10b Abs 3 | stimmt |
| Bgld `mitteilungRechtzeitig` | § 5 Abs 1 Z 2 | stimmt |
| Bgld `grundLiegtVor`, `kuerzungZulaessig`, `einstellungPflicht` | § 8 Abs 1, 6, 7 | stimmt |
| Bgld `rueckerstattungPflicht`, `einbehaltHoechstens` | § 7 Abs 4, 5 | stimmt |
| Bgld `rueckwirkendAusgeschlossen`, `bescheidPflicht`, `rechtsvertretung` | §§ 15 Abs 4, 16, 17 | stimmt |
| Bgld `strafbar`, `anwendbaresRecht`, `alterBescheidAufrecht` | §§ 18, 22 | stimmt |
| Stmk `endeAbs9Neu`, `fortsetzungAbs9`, `grundTraegt` | § 24 Abs 9, § 30b | stimmt |
| Oö `ooeMindest2027`, `ooeBeitragJahr` | LGBl. 100/2026 | stimmt |
| Tirol `berichtRechtzeitig` | § 14 Abs 5 neu | stimmt |
| Sbg `jahreskarteGueltig`, `januarNachlauf` | §§ 16, 19 | stimmt |
| Sbg `verstaendigungRechtzeitig2027`, `spaetestensAmTagSelbst` | § 14 Abs 1, § 24 Abs 6 | stimmt (Lesarten ausgewiesen) |
| Sbg `bestellungRechtzeitig` | § 8 Abs 2 | Abweichung (K2-2) |
| Sbg `ausschlussNachWiderrufEingetreten` | § 37 Abs 2 | stimmt (Grenze sechs Monate als Lesart) |
| TRGV `tagesgebuehrDrittel`, `nachtigungsgebuehrEntfaellt`, `fruehstuecksAbzug`, `naechtigungsErsatzGrenze`, `fristergebnis`, `zuteilungsFrist` | §§ 8, 16 | stimmt |
| NÖ `wahlzahl`, `mandate`, `sperrklausel`, `landesMandate` | §§ 67, 74 | stimmt, Gleichstand `none` |
| Stmk Ehrenzeichen `widerruf`, `widerrufAusFreiheit`, `geldstrafeZulaessigAm` | §§ 4a, 4d | stimmt (Subsidiarität als nicht geprüft ausgewiesen) |
| Oö `fuehrungVerboten`, `verleihungMoeglich`, `erlischt`, `widerrufPflicht`, `geldstrafeZulaessig` | §§ 7 bis 9, 13 | stimmt |
| Vbg `derivatSteht`, `veranlagungSteht`, Währung und Zweck | §§ 4 bis 6 SpekVG | stimmt |

## Werkzeuge

* `stellen.py`: zuerst 159 Fehler, alle „kein Text im Zwischenspeicher“; nach Abruf der 41 Dokumente 0 Fehler, 218 Warnungen.
* `stellen.py --streng` über die geänderten Dateien: 2 Meldungen, keine aus dem PR (`TirPatEG` § 9 Abs 3 Satz 1 ist auch auf main nicht zugeordnet; Stmk § 4d „Satz 3“ ist die RIS-Anmerkung).
* `hinweise.py`: 0 Fehler, 3 Namenshinweise. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: keine Meldung.
* `zitate.py --offline`: 11 nicht gefunden (Kundmachungen ohne konsolidierten Text, Titel, K4-5); 57 Dokumente ohne Text, diese Dateien sind nicht geprüft.

## Nicht geprüft

* Wortvergleich für K-SpvG samt Verordnung, Oö. FGSVG und Bundesschatz-Verordnung, Kärntner und Vorarlberger Landessymbole, Steirische Sportehrenzeichen-Verordnung, TRGV §§ 3, 12, 13, 14, Stmk § 4b, die Fragen zu K-SpvG und K-LSG.
* Rechtsprechung: keine eigene Suche; der PR führt in den neuen Modulen im Wesentlichen nur Negativbefunde an.
* Verordnungen nur über die RIS-Titel- und Stichwortsuche; Vorarlberger Auszeichnungsverordnung nicht gelesen.
* Die nicht zitierten Teile der Novellen (Landtagswahlordnung außer § 37, Tiroler Sammelnovelle außer Art 7, 9, 10).
