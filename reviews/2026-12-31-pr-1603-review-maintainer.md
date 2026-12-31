# Review PR 1603 (Stand 31. Dezember 2026)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut, keine Mutation, kein Gate.

**Funde:** K1: 1 · K2: 1 · K3: 6 · K4: 5. **Vor dem Merge:** K1-1, K2-1, K3-1, K3-2, K3-3 (sofern nur als „nicht modelliert“ mit Grund und Satz in der Frage: genügt).

## K1 (falsches Rechtsergebnis)

### K1-1 Photovoltaik in Kärnten ab 2027 ist nicht offen: das EABG löst die Frage
Stellen: `KBO/Querschnitt.lean` (`verfahrenAm`, Kopf, `pv_ab_2027`), `Bauordnung/DiagrammKaernten.lean` (`pv_offen27`), `site/bauen-kaernten-diagramm.md` (Absatz „Solaranlagen“), `site/dot/bau-ktn-pv.*`, `Fragen/Bauen.lean` (`photovoltaik_kaernten_2027`), `Aenderungen.lean` (`test_kbo_photovoltaik_2027`), `Bauordnung.lean`.

EABG § 13 Abs 4 (BGBl. I Nr. 47/2026, `NOR40278871`, ab 1. 1. 2027): „Anlagen, die in Anhang 1 Spalte 3 angeführt sind sowie die Änderungen dieser Anlagen unterliegen keiner Genehmigungs- oder Anzeigepflicht. Dies gilt auch dann, wenn die mitanzuwendenden bundes- oder landesrechtlichen Verwaltungsvorschriften eine Genehmigungs-, Anzeige- oder Meldepflicht vorsehen.“

Anhang 1 (`NOR40278923`), Spalte 3 „Freistellung“ (Spaltenlage im HTML der Tabelle geprüft):
* **Z 7 lit c:** „Solarenergieanlagen auf oder an einem Gebäude oder auf oder an einer baulichen Anlage, es sei denn der Hauptzweck … dient der Erzeugung von Strom oder Wärme aus der Solarenergieanlage oder das Gebäude oder die bauliche Anlage wurden gemäß den §§ 2, 2a oder 3 … DMSG … unter Schutz gestellt oder die Projektfläche ist größer als 100 m² und befindet sich innerhalb oder unterhalb einer gemäß § 87 … LFG … verordneten Sicherheitszone“.
* **Z 9 lit b:** Freiflächenanlagen „auf einer Projektfläche (auch auf Parkplätzen) von höchstens 5 000 m²“, außer Schutzgebiet A bis C, Sicherheitszone über 100 m² oder Grünland.
* **Z 16 lit c:** Batteriespeicher bis 20 kWh in Gebäuden (außer Hauptzweck Speicherung). Der Hinweis zu Stromspeichern im Modulkopf ist damit ebenso beantwortbar.
* **Z 12 lit a** (Spalte 2, Anzeige): Anlagen auf Gebäuden, die nicht unter Z 7 lit c fallen (Denkmal, Sicherheitszone), sofern Hauptzweck nicht die Stromerzeugung ist: **Anzeige** nach dem EABG, keine Mitteilung nach der Bauordnung.
* Vorbehalt § 13 Abs 1: bei „wesentlichen Auswirkungen“ (§ 5 Z 9) ordentliches Verfahren.

Folge: Die übliche Dachanlage am Einfamilienhaus braucht ab 2027 weder Genehmigung noch Anzeige noch Mitteilung, auch nicht in Schutzzone oder Ortsbildgebiet (das ist in Z 7 lit c keine Ausnahme). Der PR sagt „offen, erst das Bauamt fragen“ und „Ob die Meldung auch nach der Bauordnung reicht, ist offen“.

Vorschlag: `verfahrenAm` ab 2027 für Photovoltaik nach § 13 Abs 4 und Anhang 1 (Eingaben: auf Gebäude oder Freifläche, Denkmal, Sicherheitszone und Fläche, Hauptzweck, Grünland/Bauland, Projektfläche; wesentliche Auswirkungen als Wertung). Bild, Frage, Seitentext und Befund mitziehen. Wird es nicht mehr modelliert, wenigstens den Text ändern: „Ab 2027 ist eine Anlage auf dem Hausdach nach dem EABG meist frei; Ausnahmen: Denkmalschutz, große Anlage in einer Flugplatz-Sicherheitszone, Gebäude vor allem zur Stromerzeugung.“

Nebenbefund (schon auf main, nicht Teil des PR): Das EABG ist Bundesrecht. Die PV-Antworten für die anderen acht Länder ohne Datum (`Bauordnung.verfahren`, Bilder) sind ab morgen ebenso zu prüfen.

## K2

### K2-1 Oö. LRGV § 14 Abs 2 übersehen; „kann mehr sein; das ist offen“ trägt nicht
`OoeRGV/Reisegebuehr.lean` Kopf (Lesart „§ 14 Abs 1 (Kalendertage)“), `Fragen/OoeRGV.lean` `frage_26_stunden`, Befund in `site/beitraege/befunde/APneu.md`.
§ 14 Abs 2: „Das Ausmaß der anfallenden Tagesgebühr wird einheitlich nach der Gesamtdauer der Dienstreise festgestellt.“ Die Kalendertage in Abs 1 betreffen die Abrechnung; das Ausmaß folgt der Gesamtdauer. Das Beispiel „26 Stunden ab 10 Uhr: 24 Zwölftel“ widerspricht Abs 2. Das Modellergebnis (12 Zwölftel) ist damit gestützt. Vorschlag: Abs 2 zitieren und zuordnen, die Sätze „Zählt man nach Kalendertagen … offen“ und die Abweichung im Kopf streichen.

## K3

### K3-1 Tirol GKUFG: Verfallsfristen ohne tragfähigen Grund nicht modelliert
`TirGemKUFG/Versehrtenrente.lean` („§ 13 und § 24 (Fristen für Ansprüche): nicht modelliert.“, kein Grund). § 24 Abs 4: „… bei sonstigem Verlust innerhalb von zwei Jahren nach dem Tod des Schwerversehrten geltend zu machen“ (gemeint ist die Witwenbeihilfe, siehe Verweisfehler). § 24 Abs 5: zwei Jahre für den Bestattungskostenbeitrag, Abs 6 Nachsicht. Fristen sind modellierbar. Mindestens Zeile auf der Fristenseite und Hinweis bei der Witwenbeihilfe.

### K3-2 Eltern- und Geschwisterrente nur auf Antrag
`Fragen/TirGemKUFG.lean` `frage_eltern_rest`: „Ja, zusammen 10 v. H.“ § 49 letzter Satz: „§ 47 Abs. 2 gilt sinngemäß“ = „nur auf Antrag“; rückwirkend ab dem Monatsersten nach dem Tod nur bei Antrag „binnen drei Monaten“. Wer später kommt, verliert Monate. Vorschlag: Satz in die Antwort; Fristenzeile (gilt auch für die frühere Ehegattin oder den früheren Ehegatten).

### K3-3 Burgenland Wählerevidenz: Frist der Gegenseite fehlt, Beschwerdefrist ohne Frage
§ 7 Abs 1: Die Beschwerdegegnerin kann „innerhalb von zwei Wochen“ nach der Verständigung Einsicht und Stellung nehmen. Weder modelliert noch unter „Nicht modelliert“. Die alltagsnächste Frist (Beschwerde, zwei Wochen ab Zustellung, bei der Gemeindewahlbehörde) hat keine Frage.

### K3-4 Stmk. Bedienstetenschutz: Durchführungsverordnungen nicht genannt
Verordnung für Dienststellen des Landes (LGBl. Nr. 35/2004, zuletzt 14/2026, Gesetzesnummer 20000225) und für Gemeinden (20000227). § 11: Bestellung der Sicherheitsvertrauenspersonen „binnen acht Wochen“, § 12: Nachbesetzung ebenso; § 17 übernimmt die AStV (Zahlen für Toiletten, Waschräume), § 22 die Bildschirmarbeitsverordnung, § 25 die VGÜ 2025 (die „Abstände“ nach § 43 Abs 2). Die Module sagen nur „Verordnung, nicht modelliert“. Vorschlag: Verordnungen mit Nummer in „Nicht modelliert“, die Acht-Wochen-Frist aufnehmen.

### K3-5 Tirol Gemeinde-Grundausbildungsverordnung nicht gelesen
LGBl. Nr. 79/2018, Gesetzesnummer 20000727. §§ 10, 19, 28: Wiederholung einer Teilprüfung „frühestens nach vier Wochen“, Zulassung im Dienstweg zu beantragen. `TirGVBG/Grundausbildung.lean` prüft eine abstrakte „Verordnungsregel“, obwohl die Verordnung vorliegt. Vorschlag: nennen, Wartefrist in die Antwort zu `frage_tirgvbgdienst_vierter_antritt` oder unter „Nicht modelliert“.

### K3-6 Übersichtsseiten: fehlende Zeilen (höchstens fünf)
1. Gentechnik Kärnten/Burgenland: Anzeige bzw. Antrag drei Monate vor der Nutzung (§ 4).
2. Gentechnik: Entschädigung binnen zwei Monaten ab Kenntnis (§ 12 Abs 3 K-GtVG, § 11 Abs 3 Bgld. GtVG).
3. Burgenland Wählerevidenz: Beschwerde zwei Wochen (§ 7 Abs 1).
4. Tirol GKUFG: zwei Jahre nach dem Tod (§ 24 Abs 4, 5); drei Monate Antrag (§ 47 Abs 2, § 49).
5. Stmk BSG: Einwände gegen eine Sicherheitsvertrauensperson binnen vier Wochen (§ 9 Abs 1).

## K4

* `site/…/APneu.md` (NÖ): „(im Modell, Lesart: …)“ gehört nicht in einen Befund; „bei Lesart ‚Höchstbetrag je Abgabe‘“ am Text formulieren.
* `Fragen/GentechnikVorsorge.lean`, Frage 1: Die Übertretung (§ 14 Abs 1 lit b) trifft, wer so nutzt, ohne drei Monate vorher angezeigt zu haben. Nützlicher: „Verschieben Sie den Beginn auf frühestens 16. April.“
* `Fragen/OoeRGV.lean`, Zuteilung Tag 31: Beträge ohne Vorbehalt freier Unterkunft oder Verpflegung (§ 1 Abs 4 Z 4) und näheren Zuteilungsorts (§ 19 Abs 6).
* `OoeRGV`-Kopf „Verordnungen nach § 45 sind nicht gesucht“ kann geschlossen werden: LGBl. Nr. 15/2025 (Tages- und Nächtigungsgebühr, in § 10 eingearbeitet) und 65/2025 (Kilometergeld); im Landesgesetzblatt seit 2024 keine spätere gefunden (Volltextsuche „Reisegebühren…“).
* Fragen streichen: eine der beiden Altersfragen Burgenland (1. bzw. 2. Jänner 2010, Jahr 2024); Bauschbetrag Oö. (nur für Gemeindeämter); Stmk. Notifikation „vor dem 4. Juli 2017“ (besser alle Notifikationsfragen auf zwei kürzen); Canyoning-Ausschreibung 2024 (vergangen). Alltagsnah und behalten: PV, Fischerkarte 2027, Baubewilligung und Totenbeschau NÖ, Reiserechnung, Tirol Wohnung/Sabbatical, Beschwerde Wählerkartei.

## Vier Verweisfehler: am Wortlaut geprüft

| Stelle | Ergebnis | Vorschlag Fehlerseite |
|---|---|---|
| Stmk BSG § 56 Abs 3, § 57 Abs 3 | bestätigt: § 52 hat keinen Abs 4, § 54 Abs 2 nur Z 1 bis 5. Wirkung: Nach dem Wortlaut ist das Gemeinde-Mitglied (§ 52 Abs 3 Z 2 lit a) bei den Stimmberechtigten nicht genannt | `stmk-bsg-56-57-verweise-52-54` |
| Tir G-VBG § 115 lit b | bestätigt: „nach § 158 übergeführt“; § 158 ist das Optionsrecht, die Überführung steht in § 159 (geringe Wirkung) | `tir-gvbg-115-lit-b-verweis-158` |
| Tir GKUFG § 24 Abs 4 | bestätigt, auch am Vorgängergesetz: GdKUFG 1998 § 29 Abs 4 „Ansprüche auf Leistungen nach § 56 … nach dem Tod des Schwerversehrten“, § 56 war die Witwenbeihilfe. Neu muss es § 51 heißen, steht § 46 (Witwenrente) | `tir-gkufg-24-abs-4-verweis-46` |

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `KBO.verfahrenAm` | K-BO § 7 idF LGBl 96/2026 Art III | Z 20 „Luftwärmepumpen“, § 2 Abs 4, keine Übergangsregel: stimmt; Folge falsch (K1-1) |
| `inverkehrbringenErfuellt` | K-AG § 5 Abs 2, 3; Art VII, VIII | stimmt |
| `jahresabgabeCent`, `gastabgabeCent` | K-FV 2027 §§ 1 bis 3 | stimmt (47, 9, 19 €; ab 1. 1. 2027) |
| `ansatz` 2027 | LGBl NÖ 71/2026, alle Posten, Höchstbetrag 1.462 € | stimmt |
| `frage_haus`, `frage_totenbeschau` | TP 29, TP 20 | stimmt |
| `zwoelftel`, `tagesgebuehr*` | Oö. LRGV § 14, § 1 Abs 4 | stimmt; Kopf K2-1 |
| `fristergebnis` | § 37 Abs 1, 2 | stimmt (Verschiebung als offene Lesart) |
| `teilrente`, `zusatzrente`, `kinderzuschuss*` | GKUFG §§ 39 bis 42 | nach Kopfzitaten stimmig; §§ 39 bis 42 nicht neu abgerufen |
| `witwen*`, `waisenSatz`, `elternRente`, `gesamtGekuerzt`, `witwenbeihilfe` | §§ 46, 48 bis 51 | stimmt; Antrag K3-2 |
| `Verfahren.ausgang`, `hoechststrafeCent` (Ktn) | K-GtVG §§ 5, 14 | stimmt |
| `entschaedigung*` | K-GtVG § 12 Abs 3 | stimmt |
| `beschwerdeRechtzeitig`, `entscheidungRechtzeitig` | Bgld WEvG §§ 6, 7 | § 7 stimmt; Gegenseite K3-3 |
| `anspruch`, `pauschale`, `ruht`, `ansuchenBis`, `nachzahlung` | G-VBG § 135 Abs 1 bis 6 | stimmt |
| `wirksamZum`, `wohnungVoraussetzungen`, `dauerImRahmen` | § 21a | stimmt |
| `voraussetzungen`, `endetWegen`, `imGesetzlichenRahmen` | § 92a | stimmt |
| `aufteilung` (Frage) | § 103 Abs 1 bis 3 | stimmt |
| Kommission | Stmk BSG § 57 Abs 3 | stimmt |
| Versicherung, Ausschreibung | StBSpG-DVO §§ 2, 16 | stimmt |

## Sechs „behobene“ Funde, Stichprobe

Alle im Code vorhanden: Kärnten 2.1 (Kasten `pv_offen27`; sachlich nun K1-1), Wählerevidenz 3 (Beschwerdefrist rückt), Wählerevidenz 4 (§ 6 Abs 5 ab 2014), GKUFG 1 (Dauer und Versehrtengeld in der Frage), Gentechnik 1.1 (`Verfahren.spaet`), Notifikation 2 (Feld `stellungnahme`).

## stand/ und Werkzeuge

* Keine `dokumentnummer` auf eine künftige Fassung umgestellt; Änderungen ab 2027 nur als Notiz; EABG § 63 mit `gilt_ab` (neues Gesetz). Alle berührten Gesetzesdateien haben Indizes.
* `vorpruefung.py`: 11 Hinweise (Übersichtsverlinkung, doppelte Satznamen), keiner über die Funde oben hinaus.
* `stellen.py`: 222 Fehler, sämtlich „kein Text im Zwischenspeicher“; damit nicht belastbar, auch `--streng` für neue Module nicht.
* `zitate.py --offline`: 102 Dokumente nicht im Zwischenspeicher; ein nicht gefundenes Zitat in `Aenderungen.lean:480` (nicht aus diesem PR, soweit am Ort erkennbar).
* `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft

Lean-Build, Mutation, Gate; Rechtsprechungszitate (keine eigene Judikatursuche); `hinweise.py`; StBSpG-DVO und die meisten Stmk-BSG-Module nur über Fragen und Stichproben; Wortlaut Vbg. Wählerkarteigesetz (Abruf ohne Treffer), Bgld./Stmk. Notifikationsgesetz und Bgld. GtVG §§ 11, 14 (nicht bzw. nur angelesen).
