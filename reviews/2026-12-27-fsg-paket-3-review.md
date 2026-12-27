# Review FSG Paket 3 (§§ 15 bis 16b, Branch fsg-3 gegen Merge-Base mit main)

**Ergebnis: nicht mergen, bevor K1-1 und K1-2 behoben sind.** K1: 2, K2: 6, K3: 4, K4: 4.

## Falsche Ergebnisse und Fragen zuerst

### K1-1 Die „Lücke“ bei § 16a Abs 1 Z 5 lit f ist keine: erklärt und älter als 2026
`site/fehler/fsg-16b-16a-z5-lit-f.md` (ganze Datei); `FSG/Fuehrerscheinregister16.lean`, `## Befunde` und `fsg_z5_litf_ohne_eintragung`; Paketbericht „Befunde“.

* Erläuterungen zur RV 406 BlgNR 28. GP, „Zu den Z 19 und 21“, wörtlich: „Mit der begleitenden Novellierung zur 34. StVO-Novelle, BGBl. I Nr. 90/2023 wurde im FSG die Eintragung des Lenkverbotes gemäß § 99d Abs. 2 StVO 1960 verankert und gleichzeitig (durch Ergänzen der lit. f) auch die Eintragungen der Vormerkungen durch die Wohnsitzbehörde mitgeregelt. Hinsichtlich der Vormerkungen gibt es aber bereits eine Regelung in § 30a Abs. 1 vorletzter Satz, die als ausreichend anzusehen ist. Danach ist die Eintragung von Vormerkungen durch die das Verfahren führende Behörde (Strafbehörde) vorgesehen.“
* § 30a Abs 1 FSG: „Die Eintragung der Vormerkung ist von der das Verwaltungsstrafverfahren führenden Behörde, im Fall einer gerichtlichen Verurteilung von der Behörde des Hauptwohnsitzes vorzunehmen und gilt ab dem Zeitpunkt der Deliktsetzung.“
* § 16b Abs 2 Z 4 lautete schon vorher „lit. a bis e“ (gelesen: Fassungen zum 2. 10. 2015 und 1. 2. 2024), während § 16a lit f bereits enthielt (1. 2. 2024). „a bis g“ stand nur vom 1. 3. 2024 bis 31. 8. 2026. „Seit September 2026 niemand“ und „nicht mehr“ sind also falsch.

Vorschlag: Seite streichen; Befund und den Satz „Seit 1. September 2026 nennt § 16b keine Stelle“ aus Modulkopf, Doc-Text und Paketbericht nehmen. Falls das Feld im Modell bleibt: Die Eintragung steht der Strafbehörde nach § 30a Abs 1 zu (eigene `Stelle` oder Verweis im Doc-Text), nicht „ungeklärt“.

### K1-2 Vorläufiger Führerschein: Dauer mit Endtag verwechselt
`FSG/Duplikat15.lean` `vorlaeufigDauerZulaessig`, `fsg_vorlaeufig_dauer_grenze` samt Doc-Text.

* § 15 Abs 1 Satz 6: „Die Gültigkeitsdauer des neuen vorläufigen Führerscheines darf jedoch nicht länger als die des zuvor ausgestellten vorläufigen Führerscheines sein.“
* Das Modell verlangt `neuesEnde ≤ alte Aushändigung + 28 Tage`. Beispiel: erster vorläufiger Führerschein am 1. 6. 2026, Verlust am 5. 10. 2026. Jeder neue ist im Modell unzulässig (`false`), weil er nach dem 29. 6. 2026 endet. Das Gesetz begrenzt nur die Länge. § 13 Abs 2 Satz 1 stellt die vier Wochen ausdrücklich „unbeschadet der Bestimmung des § 15 Abs. 1“.

Vorschlag: Eingaben Ausstellungstag des neuen und sein Ende (oder die Dauer in Tagen), Vergleich mit der Dauer des früheren (höchstens vier Wochen). Satz „endet spätestens am 28. Tag nach der Aushändigung des alten“ ersetzen, Grenztest neu.

## K2

### K2-1 Zwei widersprüchliche Funktionen zur Verlustbestätigung
`FSG/Meldungen.lean`: `bestaetigungGilt` (steht schon auf main) rechnet immer 56 Tage. Verlust am 1. 8. 2026, Tag 40: `bestaetigungGilt 40 false = true`, `bestaetigungGiltAm … = .nein` (damals „nicht länger als vier Wochen“, `NOR40229706`). Außerhalb des Moduls steht die alte Funktion nur im `simp`-Aufruf von `wirkt_verlustbestaetigung` (`WaffG.…bestaetigungGilt` ist eine andere). Vorschlag: alte Funktion entfernen oder privat als Kern führen, `fsg_bestaetigung_grenzen` mit Verlusttag schreiben; Zeile in `CORRECTIONS.md`, weil die alte Antwort veröffentlicht ist.

### K2-2 Verlustbestätigung ohne Land
`site/fristen.md` (neue Zeile), `Fragen/FuehrerscheinVerloren.lean` `frage_verloren_wo`. Beide erlauben das Fahren, ohne Österreich zu nennen. § 14 Abs 3 Satz 2 nennt kein Land; die Erläuterungen (Zu Z 12) sagen nur: „bis zur Ausstellung eines Duplikatführerscheines Kraftfahrzeuge zumindest innerhalb Österreichs lenken zu dürfen.“ Ein Laie fährt sonst mit dem Zettel nach Italien. Vorschlag: „in Österreich; ob sie im Ausland genügt, sagt das Gesetz nicht, verlassen Sie sich nicht darauf“. Die Zeile zum vorläufigen Führerschein daneben nennt das Land schon.

### K2-3 „muss zur Behörde“ unterschlägt die Vertretungsbehörde
`site/befunde.md`, zweiter neuer Punkt: „Wer in einen Staat außerhalb des EWR gezogen ist, muss zur Behörde, die ihn zuletzt ausgestellt hat.“ § 15 Abs 1 Satz 4: „Der Antrag auf Ausstellung eines neuen Führerscheines darf auch in diesen Fällen bei der zuständigen österreichischen Vertretungsbehörde gestellt werden.“ Falscher Alarm: Dafür muss niemand nach Österreich. Vorschlag: „Dann stellt ihn die letzte Ausstellungsbehörde aus; den Antrag können Sie auch bei der österreichischen Vertretungsbehörde stellen.“

### K2-4 Frage zum deutschen Führerschein: falsche Entwarnung und Abweichung vom Modell
`Fragen/FuehrerscheinVerloren.lean` `frage_deutscher_fuehrerschein`.

* „Nein“: richtig für § 15 Abs 3 („kann … beantragen“), aber § 20 Abs 5 fehlt: „Die Gültigkeit einer im Ausland erteilten Lenkberechtigung für die Klasse C(C1) oder D(D1) endet im Fall einer Verlegung des Wohnsitzes (§ 5 Abs. 1 Z 1) nach Österreich zu dem im Ausstellungsstaat vorgesehenen Zeitpunkt, … spätestens fünf Jahre nach Verlegung“. Alte deutsche Führerscheine enthalten oft C1.
* „darf ablehnen“: Das Gesetz sagt „allenfalls die Ausstellung zu verweigern“, und das Modell gibt bei Gründen `verweigern = .ja`.
* „fragt dann im Ausstellungsstaat an“: auch im Herkunftsstaat.
* Der Satz belegt das „Nein“ nicht (nur `umtauschBeantragbar`).

Vorschlag: „Nein, § 15 verlangt das nicht. Für Lkw- und Busklassen kann Ihre Berechtigung aber nach spätestens fünf Jahren in Österreich enden. Die Behörde fragt im Ausstellungs- und im Herkunftsstaat an und verweigert allenfalls.“

### K2-5 Einsicht ohne Zweckbindung als unbedingtes „ja“
`FSG/Fuehrerscheinregister16.lean` `zugriff`, `rechte`.

* Behörden: `.ja` für jedes Feld jeder Person. § 16 Abs 2 Satz 1: „Im Rahmen des Führerscheinregisters dürfen von den Behörden die in § 16a genannten personenbezogenen Daten … verarbeitet werden“; § 16a Abs 1 Satz 1: „Zum Zwecke der Erteilung oder Ausdehnung der Lenkberechtigung oder zur Durchführung sonstiger behördlicher Verfahren“. Der Schluss „Verarbeiten umfasst Einsehen“ trägt, „auch ohne Verfahren“ nicht.
* Bundesministerium: `.ja` für Z 1 und Z 11. § 16b Abs 4a: „Das Bundesministerium für Innovation, Mobilität und Infrastruktur ist zwecks Qualitätssicherung der Fahrprüfung berechtigt, in die in § 16a Abs. 1 Z 1 und 11 genannten Daten Einsicht zu nehmen“. Der Zweck fehlt (beim Landeshauptmann steht wenigstens `eingeschraenkt`).

Vorschlag: beim Ministerium `eingeschraenkt := true`; bei Behörden eine Eingabe „im behördlichen Verfahren“ (`Wertung`) oder `.eingeschraenkt`, und den Zweck im Doc-Text nennen.

### K2-6 Verein: Klasse-AM-Grenze auch auf Eintragungen, wo der Text sie nicht setzt
`zugriff`: Die Prüfung `fuerKlasseAM` gilt ohne Rücksicht auf `art`. „soweit es für die Erteilung der Lenkberechtigung für die Klasse AM erforderlich ist“ steht in § 16b Abs 1a Satz 1 (Einsicht); beim Eintragen nur in Z 2 („soweit es die Lenkberechtigung für die Klasse AM betrifft“). `zugriff .verein .eintragung "1" "a" .nein` ergibt `.nichtEingeraeumt`. Vorschlag: bei Eintragung Z 1 und Z 3 nicht an die Eingabe binden, oder die Lesart im Kopf nennen und `.offen` geben.

## K3

* **K3-1 Antworten vor der gelesenen Fassung.** `kontaktdatenZulaessig` hat keinen Stichtag, lit o gilt erst seit 1. 9. 2026 (§ 43 Abs 36). `speicherungZulaessig` (§ 15a Abs 4) antwortet ohne den Tag des § 43 Abs 29 (`vomMitfuehrenBefreit` hat ihn). `bestaetigungGiltAm` sagt `.ja` auch für Verluste vor Beginn der genannten Vorfassung `NOR40229706`. Vorschlag: `Stichtag.seit` wie bei `zugriff`, sonst im Kopf begrenzen.
* **K3-2 Randtag Protokoll.** `protokollNochZuSpeichern` ist am dritten Jahrestag schon `false` (`Datum.lt`), `mopedausweisAufbewahren` und `speicherungZulaessig` rechnen den Jahrestag noch mit (`le`). § 16b Abs 7 Satz 2: „Diese Protokolldaten sind zu speichern und drei Jahre nach der Entstehung dieser Daten zu löschen.“ Vorschlag: `le`, oder die Lesart mit Gegenlesart nennen.
* **K3-3 `zahlencodeAbruf`** gibt im erlaubten Fall `.offen`. § 16b Abs 1 Satz 2: „Sofern die Lenkberechtigung aufgrund des ärztlichen Gutachtens durch Zahlencodes einzuschränken ist, dürfen diese Zahlencodes ausschließlich für die Erstellung des vorläufigen Führerscheines in nicht verbalisierter Form abgerufen werden.“ Vorschlag: die Voraussetzung als Eingabe, dann `.ja`.
* **K3-4 `@nicht-modelliert 10012723/p16/abs3/satz1, z1, z2`:** Übermittlungspflicht mit zwei benennbaren Voraussetzungen („soweit diese sie … benötigen“, „sofern sich eine solche Verpflichtung … ergibt“); mit Eingaben modellierbar.

## K4

* **K4-1** `site/befunde.md`, erster neuer Punkt: Satz ohne Verb („Ohne Scheckkarte dabei dürfen Sie nur auf Fahrten in Österreich und nur, wenn …“). „fahren“ fehlt.
* **K4-2** `frage_verloren_wo`: „Nach einem Wegzug in einen Nicht-EWR-Staat gilt das nicht so.“ ist unverständlich (was gilt nicht?) und klingt, als gälten auch die acht Wochen nicht. Auch der nötige Antrag fehlt. Vorschlag: „Wohnen Sie außerhalb des EWR, stellt ihn nur die letzte Ausstellungsbehörde aus.“
* **K4-3** `vorlaeufigerAuszustellen`: Name sagt Pflicht, Doc-Text „Darf“; § 15 Abs 2 sagt „ist auszustellen“ (neuer oder vorläufiger), Abs 1 Satz 5 „darf“ (ohne Antrag). Doc-Text klarstellen.
* **K4-4** Paketbericht „Materialien nicht gelesen“ und die Angabe dazu auf der Fehlerseite: mit K1-1 berichtigen.

## Fragen einzeln

* **0 / @key:** `stand/` nur Ergänzungen, keine Zeile entfernt; alle in den vier Modulköpfen genannten Dokumentnummern stehen darin. `@key` an rechnenden Funktionen: ja, außer dass Satz 6 falsch gerechnet ist (K1-2). Kein zweites Modell neben den älteren FSG-Modulen: `abhandenGlaubhaft` ruft `Fuehrerschein13` auf; Namensänderung rechnet schon `Fuehrerschein13.herstellungAufAntrag`.
* **1 Verlust:** Anzeige bei Behörde oder nächster Sicherheitsdienststelle, unverzüglich. Stichtag nach Verlusttag: vertretbar; § 43 Abs 36 setzt nur das Inkrafttreten, § 41 regelt dazu nichts, `.offen` für Alt-Verluste ist ehrlich. Randtage nachgerechnet: 4. 8. + 28 = 1. 9. `.ja`; 3. 8. + 29 = 1. 9. `.offen`; 2. 8. + 29 = 31. 8. `.nein`; 56 `.ja`, 57 `.nein`. Ausland und alte Funktion: K2-2, K2-1.
* **2 § 15:** Behörde, Vertretungsbehörde und EWR-`offen` stimmen (Satz 2 erfasst nur Aufenthalt ohne Wohnsitz, Satz 3 und 4 nur Nicht-EWR). Muss-Fälle: Verlust und Ungültigkeit; Name und Wohnsitz über § 13 Abs 5; Ablauf § 17a nicht Teil. Vorläufiger: nur Österreich (§ 13 Abs 2), keine Höchstzahl im gelesenen Text, Dauer K1-2. Abs 4 stimmt. Umtausch K2-4.
* **3 § 15a:** Inland, Geräteproblem, sonstige Störung `offen`, Feldlisten und drei Monate stimmen. Keine Antwort erlaubt Fahren ohne Karte ohne Inlands- und Gerätebedingung (Grammatik K4-1).
* **4 §§ 16 bis 16b:** alle Zeilen der Tabelle gegen Abs 1 bis 5 verglichen (mehr als 30 Zellen): Felder stimmen, „jedoch nicht“ und „soweit“ sind als `eingeschraenkt` geführt; Ausnahmen K2-5, K2-6. Löschfristen: Mopedausweis stimmt, Protokoll K3-2; die Fristen bei Tod und Erlöschen stehen in § 17 (nicht Teil). Eine Auskunft für Betroffene außer § 15a Abs 2 kennen §§ 16 bis 16b nicht.
* **5 Fehlerseite:** streichen (K1-1).
* **6 Übersichten:** Fristenzeile K2-2; Befunde K2-3, K4-1. Alltagstauglich, aber außerhalb des Umfangs: Umschreibung vor dem 19. Jänner 2013 ausgestellter Führerscheine bis 19. Jänner 2033 (§ 41a Abs 2); Namensänderung (§ 13 Abs 5).
* **7 Abdeckung:** `stellen.py --bericht` 46 Stellen, 0 ungenannt; `--streng` 45/45 Absätze, 268/268 Sätze, 0 Fehler. `doppelte-saetze.py`: keine Treffer. `@nicht-modelliert` einzeln gelesen: bis auf K3-4 begründet.
* **8 / D Antworten:** `frage_handy_italien` und `frage_akku_leer` in Ordnung; `frage_verloren_wo` K2-2, K4-2; `frage_deutscher_fuehrerschein` K2-4 (nennt zudem „§ 15 Abs 3“ statt Alltagssprache). Keine lokalen Pfade, keine Privatpersonen. `site/build.py` nur um einen Eintrag ergänzt. Alle in den neuen Modultabellen genannten Sätze gibt es (nicht jeder Satz steht dort).
* **Fristen allgemein:** Zeitablauf ohne Verschiebung (`Frei.keine`) passt für die Bestätigung.
* **Umkehrschluss:** `darfAusstellen .wohnsitzNichtEwr .beliebige = .nein` ist vom Wortlaut gedeckt („ist … von der letzten Ausstellungsbehörde auszustellen“). Bei den Bool-Funktionen ist nur K1-2 falsch.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| darfAusstellen | 15/1 S 1, 3 | stimmt |
| antragBeiVertretung | 15/1 S 2, 4 | stimmt |
| abhandenGlaubhaft | 15/2 Z 1, 14/3 S 3 | stimmt |
| neuAuszustellen | 15/2, 15/1 S 1 | stimmt |
| vorlaeufigerAuszustellen | 15/1 S 5 | stimmt, Name/Doc K4-3 |
| vorlaeufigDauerZulaessig | 15/1 S 6 | **Abweichung K1-2** |
| umtauschBeantragbar, verfahren, verweigern | 15/3 S 1, 4, 3 | stimmt |
| fristweg, endeNach15Jahren | 15/3 S 2 | stimmt |
| durchNeuenUngueltig, altesDokumentBehandlung | 15/4 | stimmt |
| vomMitfuehrenBefreit | 15a/1 | stimmt |
| eigeneEinsicht, anDritte | 15a/2, 3 | stimmt |
| speicherungZulaessig | 15a/4 S 1 | stimmt, Stichtag K3-1 |
| applikationKennzeichnungVollstaendig | 15a/4 S 2 | stimmt |
| felder | 16a/1 | stimmt (Kurztexte stichprobenweise) |
| rechte, zugriff | 16b/1–5, 16/2 | **Abweichung K2-5, K2-6** |
| zahlencodeAbruf | 16b/1 S 2 | Abweichung K3-3 |
| rolle | 16/1 | stimmt |
| dritteVerarbeitbar, verarbeitungZulaessig | 16/2 S 4, 16b/6 | stimmt |
| auslandssucheEingabeVollstaendig, suchkriterienGenuegen | 16/3a, 16b/6 | stimmt |
| wohnsitzbehoerdeZuVerstaendigen | 16/5 | stimmt |
| kontaktdatenZulaessig | 16a/1 Z 1 lit o | Wortlaut stimmt, Stichtag K3-1 |
| mopedausweisAufbewahren | 16a/2 | stimmt |
| protokollNochZuSpeichern | 16b/7 | Randtag K3-2 |
| bestaetigungGiltAm / bestaetigungGilt | 14/3 S 2 | stimmt / Abweichung K2-1 |

## Rechtsprechung und Zitate

`zitate.py` ohne `--offline` für die drei neuen Module, `Meldungen` und die Fehlerseite: OK. `hinweise.py` 0 Fehler; `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests` durchgelaufen (nur Bestandsmeldungen).

Gelesen und gedeckt: LVwG NÖ AV-276 (beide Rechtssätze), AV-212 (Rechtssatz 1), S-49 (Rechtssatz 1), VwGH 2001/03/0420 und 2001/11/0026, VGW-131/036/14330/2025, LVwG Steiermark 42.11-4245/2024 (ordentliche Revision zugelassen), LVwG Kärnten KLVwG-1036/5/2019, LVwG Tirol 2021/20/2711-1. Eigene Suche: VwGH § 14 mit „Verlustanzeige“ in den Entscheidungstexten 0; VfGH „Führerscheingesetz Duplikat“ 0; LVwG Volltext „vorläufiger Führerschein Gültigkeitsdauer § 15“ 7 Treffer (nur die Trefferliste gesehen). Abrufe: 6 Suchabfragen und rund 17 Einzeldokumente; mit den Einzeldokumenten ist die Grenze von 12 überschritten.

## Nicht geprüft

* „(ebenso …AV.724.001.2020)“: die Wortfolge steht nicht im Volltext, der Rechtssatz ließ sich nicht laden. Vor dem Merge an `LVWGR_NI_20201015_LVwG_AV_724_001_2020_01` prüfen.
* RS0112902 nur über `zitate.py` und Trefferliste; RS0093468 (zweiter OGH-Treffer, ebenfalls mit § 15 Abs 3 FSG in den Normen) nicht gelesen. Die Angabe „einer betrifft das FSG“ deshalb prüfen.
* OLG, OGH-Entscheidungstexte, VwGH 2004/11/0139 (im Modul als nicht ausgewertet bezeichnet).
* Kurztexte der Feldertabelle nicht Feld für Feld. § 15 Abs 3 bei Klasse F: § 17a Abs 1 nennt F nicht, `fristweg false` gibt 15 Jahre.
* Kein Build, keine Mutation, kein Gate; die Sätze wurden nicht kompiliert.

## Erledigung

Alle 16 Befunde am Normtext nachgeprüft (§§ 14 [auch Vorfassung], 16, 16b [auch zum 1. Februar 2024], 20, 30a FSG); keiner wurde verworfen.

| Befund | Erledigung | Beispiel |
|---|---|---|
| K1-1 | Fehlerseite gelöscht, Befund, Satz `fsg_z5_litf_ohne_eintragung` und Angaben im Paketbericht entfernt. § 30a Abs 1 (Eintragung der Vormerkung durch die Strafbehörde) steht im Modulkopf unter „Annahmen“; § 30a ist kein `@key`, die Antwort für die Eintragung von Z 5 lit f durch Behörden bleibt `offen`. | § 16b Abs 2 Z 4 nannte schon zum 1. Februar 2024 nur lit a bis e. |
| K1-2 | `vorlaeufigDauerZulaessig` vergleicht Dauern in Tagen, höchstens 28. | Erster am 1. 6. ausgehändigt, Verlust am 5. 10.: ein neuer mit 28 Tagen ist zulässig (früher `false`), 29 Tage nicht. |
| K2-1 | `bestaetigungGilt` entfernt; Aufrufer und `fsg_bestaetigung_grenzen` rechnen mit Verlusttag; Zeile in `CORRECTIONS.md`. | Verlust am 1. 8. 2026, Tag 40: früher `true`, jetzt `nein`. |
| K2-2 | Fristenzeile, Antwort und Satz im Übersichtsmodul nennen Österreich und die offene Frage zum Ausland. | Wer mit der Bestätigung nach Italien fährt, wird nicht mehr in Sicherheit gewiegt. |
| K2-3 | Vertretungsbehörde im Punkt genannt. | Wegzug in die Schweiz: Antrag auch bei der Vertretungsbehörde. |
| K2-4 | Frage neu (Umtausch und Lkw-/Busklassen), Antwort mit § 20 Abs 5 nach dem Wortlaut, „verweigert allenfalls“, beide Staaten. Kein eigenes Modell zu § 20. | Alter deutscher Führerschein mit C1: Ende spätestens fünf Jahre nach dem Zuzug. |
| K2-5 | Behörden: Einsicht `eingeschraenkt` (Zweck im Doc-Text); Bundesministerium Z 1 und Z 11 `eingeschraenkt`. Keine neue Eingabe. | `zugriff .wohnsitzbehoerde .einsicht "1" "a"`: früher `ja`, jetzt `eingeschraenkt`. |
| K2-6 | `fuerKlasseAM` bindet beim Verein die Einsicht und das Eintragen der Z 2, nicht Z 1 und Z 3 (§ 16b Abs 1a). | `zugriff .verein .eintragung "1" "a" .nein`: früher nicht eingeräumt, jetzt `ja`. |
| K3-1 | Stichtage: `kontaktdatenZulaessig` 1. 9. 2026 (neue Eingabe `tag`), `speicherungZulaessig` 18. 10. 2022 (Tag der Speicherung), `bestaetigungGiltAm` 1. 1. 2021 (Verlusttag; die Vorfassung `NOR40229706` gilt laut RIS seit diesem Tag). | |
| K3-2 | `protokollNochZuSpeichern` rechnet den Jahrestag mit; Gegenlesart im Kopf. | Entstanden 15. 6. 2023: am 15. 6. 2026 noch zu speichern. |
| K3-3 | `zahlencodeAbruf` hat die Voraussetzung als Eingabe und kann `ja`. | |
| K3-4 | Neu `uebermittlungsPflicht` (§ 16 Abs 3, seit 1. 9. 2026), drei `@nicht-modelliert` entfallen. | |
| K4-1 | Satz mit Verb, in kurze Sätze geteilt. | |
| K4-2 | „Wohnen Sie außerhalb des EWR, stellt ihn nur die letzte Ausstellungsbehörde aus.“ | |
| K4-3 | Doc-Text von `vorlaeufigerAuszustellen` trennt Abs 2 („ist auszustellen“) und Abs 1 Satz 5 („darf“ ohne Antrag); Name unverändert. | |
| K4-4 | Paketbericht berichtigt. | |

**Zitat LVwG-AV-724/001-2020:** Rechtssatz 1 geladen. Er sagt dasselbe wie LVwG-AV-212/001-2020 (Zuständigkeit unabhängig vom Wohnsitz nur in den Fällen des Abs 2) und verweist darauf. Das „ebenso“ trägt und bleibt.

**Geänderte Signaturen:** `Meldungen.bestaetigungGilt` entfällt; `Duplikat15.vorlaeufigDauerZulaessig (alteDauerTage neueDauerTage : Nat)`; `Fuehrerscheinregister16.zahlencodeAbruf` mit `durchCodesEinzuschraenken : Wertung`; `kontaktdatenZulaessig` mit `tag`, Ergebnis `Wertung`; neu `Empfaenger` und `uebermittlungsPflicht`. Umbenannt wurde nichts; neu ist der Satz `fsg_uebermittlung`.

**Prüfungen:** `lake build --wfail` der geänderten Module und ihrer Aufrufer (892 Jobs) fehlerfrei; kein Gate, kein Vollbau. `module_erzeugen.py --pruefen`, `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng` (30/30 Absätze, 217/217 Sätze), `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_uebersicht_fristen.py`, `doppelte-saetze.py` und `mehrdeutig.py` durchgelaufen.

**Offen:** Die Erläuterungen RV 406 BlgNR 28. GP wurden bei der Erledigung nicht selbst gelesen (K1-1 stützt sich auf § 30a Abs 1 und die alte Fassung). Ob RS0093468 das FSG betrifft, ist weiter nicht geprüft.

**Mutation** (`-j 1`, nur geänderte Definitionen): `bestaetigungGiltAm` 30/30 getötet, `vorlaeufigDauerZulaessig` 5/5, `speicherungZulaessig` 13/13; im Register `zugriff`, `zahlencodeAbruf`, `uebermittlungsPflicht`, `kontaktdatenZulaessig`, `protokollNochZuSpeichern` 61/61 gültige (2 ungültig), `rechte` 233/234. Der eine Überlebende ersetzt bei der verfahrensführenden Behörde die Buchstabenliste der Z 2 durch die der Z 3: Sie wächst nur um l, m, n, die es bei Z 2 nicht gibt (gleichwertig).
