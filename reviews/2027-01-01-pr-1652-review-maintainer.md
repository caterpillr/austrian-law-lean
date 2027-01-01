# Review PR #1652 (Rechtsstand 1. Jänner 2027; inoffiziell, keine Rechtsauskunft)

| Klasse | Zahl | vor dem Merge zu beheben |
|---|---|---|
| K1 falsches Rechtsergebnis | 1 | 1 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 4 | 4 |
| K3 fehlende Prüfung oder Frist | 7 | K3-1 bis K3-5 |
| K4 Text | 6 | K4-1, K4-2 |

## K1

**K1-1** `site/beitraege/befunde/APneu.md:132`: „Niederösterreich: Teilung ohne Genehmigung nur in drei Fällen.“
§ 3 Abs 2 NÖ WWSG: „Keine Genehmigung ist … erforderlich, wenn 1. … nicht als Bauflächen ersichtlich gemacht sind, 2. … weder 2000 m² noch ein Fünftel … übersteigt **und** 3. keine Nutzungsrechte mitübertragen werden.“
Es sind drei Voraussetzungen zugleich, nicht drei Fälle. Die Überschrift lässt glauben, eine genüge.
Vorschlag: „Keine Genehmigung nur, wenn drei Voraussetzungen zugleich vorliegen.“

## K2

**K2-1** `BgldForstAusfG/Waldteilung.lean:120` und `Fragen/WaldWeideBgldKrnt.lean:21` (Antwort „Nein“).
§ 15 Abs 2 ForstG: „Vom Teilungsverbot nach Abs. 1 ausgenommen sind Teilungen, auf die die Voraussetzungen des § 15 des Liegenschaftsteilungsgesetzes … zutreffen.“ Abs 3 kennt zudem Ausnahmen „in besonders begründeten Fällen“; Abs 4 ermächtigt die Länder nur zu Mindestausmaß und Ausnahmevoraussetzungen.
Das Modul führt das unter „Nicht modelliert“ als nicht geprüft und sagt trotzdem `nichtGestattet`. Das Kärntner Modul hat die Ausnahme (`ausnahmeLiegTeilG`).
Vorschlag: Eingabe wie in Kärnten; in der Frage „keine Teilung nach § 15 Liegenschaftsteilungsgesetz“ voraussetzen oder nennen.

**K2-2** `OoeBMBezG/Pension.lean` (`lebensmonat`) und `Fragen/BezuegeBuergermeisterLaender.lean:76–77`: „im September 2004 oder früher, gilt 722“.
§ 15 Abs 4 nennt als ersten Zeitraum nur „September 2004 722“. Für frühere Monate nennt er nichts (dann Abs 1 oder früheres Recht). `find?` mit `≤` gibt für jeden früheren Monat 722.
Vorschlag: vor 9/2004 `none`; „oder früher“ streichen.

**K2-3** `Fragen/WaldWeideNoeKrnt.lean`, `frage_elementarholz_jahresende`: „Ja, bis zum 31. Dezember 2027“. Der Schaden ist aus Juni 2026 und nicht gemeldet; die Antwort sagt selbst, die Folge der versäumten Vier-Wochen-Meldung (§ 37 Abs 1) sei offen. Dann ist auch das „Ja“ offen.
Vorschlag: „Das ist offen. Die Meldefrist ist abgelaufen … Erheben Sie den Anspruch jedenfalls sofort, spätestens bis 31. Dezember 2027.“

**K2-4** `APneu.md:130`: „die Bezugsfortzahlung dauert drei bis sechs Monate (§ 17 Abs 3)“.
§ 17 Abs 3: „auf die Dauer von **höchstens** 3 Monaten … höchstens jedoch auf die Dauer von sechs Monaten.“ Der Punkt war im mitgelieferten Review für das Modul behoben, im Befund steht er noch.

## K3

**K3-1** NÖ Bezugsfortzahlung: Die Antragsfrist fehlt. LVwG-AV-104/001-2021 (nachgelesen): Antrag „innerhalb der gesetzlich vorgesehenen Frist von drei Monaten“, Verfallsfrist. Die Länge steht nur in den Gründen (so im Modulkopf richtig ausgewiesen). Die Frage nennt nur „rechtzeitigen Antrag“, auf „Fristen“ steht nichts.
Vorschlag: in Frage und Übersicht „nach dem LVwG drei Monate ab Ende der Funktion; verfällt“.

**K3-2** Salzburg MBG, Verjährung: § 176 Abs 1 (drei Jahre), Abs 4 Z 2 (schriftliche Geltendmachung unterbricht bei Vertragsbediensteten), **Abs 5**: Klage binnen drei Monaten nach endgültiger Ablehnung bzw. nach zwölf Monaten ohne Entscheidung, sonst „gilt die Unterbrechung … als nicht eingetreten“. Betrifft Abfertigung, Kinderzulage, Fahrtkosten. `Abfertigung.lean` nennt § 176 ohne Grund nur unter „Nicht modelliert“; in keiner Frage.
Vorschlag: Funktion oder wenigstens ein Satz in den Fragen zur Abfertigung.

**K3-3** OÖ Bürgermeister: § 15 Abs 2 (Antrag später als sechs Monate: Anspruch erst ab dem folgenden Monatsersten) und § 17 Abs 4 (ebenso für Hinterbliebene) sind nicht modelliert; der Grund „Eingaben des Aufrufers“ trägt nicht. Über § 19 gilt ferner § 40 Pensionsgesetz 1965 (in der Fassung des Oö. LBPG, dort nicht geprüft): Verjährung in drei Jahren. Kommt in Modul und Fragen nicht vor.

**K3-4** Fristen ohne tragfähigen Grund nicht gerechnet: `KrntLFG/Teilung.lean:162` § 2 Abs 5 K-LFG („eigenes Paket“; die Genehmigung tritt nach drei Jahren ohne Durchführung außer Kraft); `TirBKHGVG/Organe.lean:86,88` § 5 Abs 9 (Anfechtung binnen zwei Wochen) und Abs 11 (Neuwahl binnen vier Wochen), Grund nur „Frist nicht gerechnet“. Vorschlag: mit `Grundlagen.Fristende` rechnen.

**K3-5** `site/beitraege/fristen/NOeWWSG.md` und `frage_elementarholz_meldung`: Es fehlt die Warnung, vor der Meldung nichts abzutragen oder wiederherzustellen. § 38 Abs 1 Z 1: Anspruch erlischt, wenn das Objekt „vor der Anzeige … auch nur teilweise abgetragen oder wiederhergestellt worden ist“. § 37 Abs 4 (keine Veränderung bis zum Ende der Erhebung, sonst Beweislast) steht unter `p37/abs2-13` mit einem Grund, der ihn nicht deckt.

**K3-6** `NOeLGBezG/{Bezug,Pension}` und `OoeBMBezG/{Bezug,Pension}` haben kein `@key`/`@nicht-modelliert`; ihre 18 Bestimmungen zählt `stellen.py` daher nicht. Hinweis beim Nachtragen: Gesetzesnummer 20000052 trägt auch ein Wiener Gesetz (`stand/Wr-GarageG-2008-20000052.json`).

**K3-7** Unmögliche Eingaben:
- `frage_sbg_abfertigung_hoehe` und `frage_sbg_sterbekosten` (`Fragen/SbgMBGAbfertigung.lean:30,35`): Beginn vor 2003 und nur 12 Jahre Dienst kann im Jahr 2027 nicht enden bzw. eintreten. Vorschlag: 25 Jahre, zwölffach.
- `Waldteilung.pruefen true []` ergibt `gestattet`; `KrntLFG.Teilung.teilung … true []` ergibt `nichtVerboten`.
- `meldungRechtzeitig` mit Meldung vor dem Ereignis ergibt `ja`.

## K4

**K4-1** `APneu.md:131` (Tirol) spricht über das Modell: „ein Gleichstand ist ein eigener Ausgang“, „gibt nur einen Betrag, wenn sie ohne Rest aufgeht“. Neu fassen (Rechtslage) oder streichen. „§ 13“ braucht den Gesetzesnamen.

**K4-2** `frage_ablosung_zustimmung` (`WaldWeideNoeKrnt.lean:31`): „Muss ich zustimmen? Ja“ klingt nach Pflicht. Vorschlag: „Nein, Sie müssen nicht. Ohne Ihre Zustimmung ist diese Ablösung aber nicht möglich.“

**K4-3** Sätze über Modell oder Prüfung in Antworten: `frage_bgld_auflassung_strafe` („der Satz zeigt nur den Strafrahmen“), `frage_strafe_niederoesterreich` („ist hier nicht geprüft“; VStG § 31 nennen oder weglassen).

**K4-4** `KontRegDV/Datenuebermittlung.lean:63,151`: „§ 40 Abs 5 BWG nicht gelesen“. § 40 BWG gibt es in der heutigen Fassung nicht mehr (Abfrage ohne Treffer; in der Fassung 1. 12. 2016 vorhanden, NOR40156151, Abs 5 zu Wertpapierkonten von vor August 1996). So benennen.

**K4-5** `frage_sbg_jubilaeum`: „zum gleich lautenden Bundesrecht“. § 20c GehG ist ein anderes Gesetz mit ähnlichem „kann“; so sagt es auch der Modulkopf.

**K4-6** Tiroler Fragen zwei bis vier nennen den Gemeindeverband eines Bezirkskrankenhauses nicht; „In Tirol: für die Wahl … reichen zwei Unterschriften“ ist kein Satz. `frage_bgld_anmeldung_spaet` ohne nächsten Schritt (Beginn verschieben).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `tarif`, `hoehe`, `weitereMonatsbezuege`, `sterbekostenbeitrag`, `empfaenger` | §§ 201 Abs 2, 202 Abs 8, 9, 13 | stimmt |
| `anlassErfuellt`, `altersgrundErfuellt`, `anspruch`, `gehtVor`, `zurechnung` | § 202 Abs 1–6, 11, 13; § 24 | stimmt (Lesarten ausgewiesen) |
| `beamtenAnlassErfuellt`, `beamtenAnspruch`, `vielfachesBeamte`, `beamtenHoehe`, `rueckerstattung`, `rueckforderungOffen` | §§ 200, 201, 202 Abs 14 | stimmt |
| `kinderzulage*`, `ausgeschlossen`, `vorrang`, `meldungKinderzulage`, `kinderzulageAbBeamte` | §§ 177a, 169 Abs 4, 171 Abs 4 | stimmt |
| `zuschussProzent`, `zuschussMonat`, `jobticketAnteil`, `wirksamAb` | § 191 | stimmt |
| `jubilaeum`, `hinzurechenbar`, `termin` | § 192 | stimmt |
| NÖ `bezugProzent`, `sonderzahlungQuartal`, `nachVerhinderung`, `karenzBezugCent`, `fortzahlung*` | §§ 5, 6, 15, 17, 19 | stimmt; Frist K3-1 |
| NÖ `beitragSatz`, `anrechnungsbetrag` | §§ 10, 11, 22 | stimmt |
| OÖ `amtsbezugProzent`, `antragsBezugCent`, `funktionsdauerReicht`, `laufendeProzent`, `einmaligeEntschaedigung`, `kuerzungHundertstel`, Versorgung, Beiträge | §§ 2, 4, 6, 12–15, 17, 29 | stimmt |
| OÖ `lebensmonat` | § 15 Abs 4 | Abweichung K2-2 |
| Bgld `pruefen`, `ausnahmeZuBewilligen` | §§ 1, 2 | Landestext stimmt; Bundesausnahme K2-1 |
| Bgld `antragsberechtigung`, `stellungnahmeRechtzeitig`, Windschutz, Strafe | §§ 3, 5, 9, 10, 23 | stimmt |
| NÖ `genehmigung`, Ablösung, `preisantragZulaessig`, Elementarholz, Strafe | §§ 3, 9, 19, 22, 26, 37, 38, 50 | stimmt; K3-5 |
| Kärnten Teilung, Ausnahme, Wildbach, Strafe | §§ 1, 2, 4, 15 | stimmt (Breite unter 40 m offen gelassen) |
| `eigentuemerMeldung`, `treugeberMeldung`, `folgeuebermittlung*`, `beendigungGemeldet`, `eigeneAbfrage`, `information` | §§ 2, 3, 4 KontReg-DV | stimmt |
| Tirol Beschlüsse, Wahlen, Beiträge | §§ 3–7, 10, 11, 18 BKH-GVG | stimmt (Stichprobe am Text §§ 3–6) |
| `zeitlichePflichtBgld`, `mitteilungRechtzeitigBgld`, `vollstaendigkeitBgld`, `loeschungNachAbwicklungBgld` | §§ 2, 9, 10, 12, 14 Bgld FTG | stimmt; § 9 Abs 3 trifft die „leistungsdefinierenden Stellen“, nicht „das Land“ |
| `loeschungFoerderverfahren` | § 12 Abs 4 Tir AN-FöG | stimmt |

## Rechtsprechung (nachgelesen)
- LVwG-AV-104/001-2021: trägt Verfallsfrist und drei Monate.
- KLVwG-1788/2/2021: nennt 40 m und 1 ha nebeneinander; Darstellung im PR trägt.
- VwGH 2010/12/0118: Zitat zu § 20c GehG trägt.
- Die drei VwGH-Rechtssätze von 1981/82 zum K-LFG, VwGH Ro 2020/10/0008 und KLVwG-110-111/4/2023 nicht geprüft.

## Werkzeuge
- `stellen.py` und `stellen.py --streng` (geänderte Module): 0 Fehler, nachdem fehlende Dokumente in den Zwischenspeicher geholt waren.
- `hinweise.py` 0. `kernlogik.py` 0 harte Verstöße; keine `Bool`-Voreinstellung in neuen Dateien.
- Doppelte Satznamen: keine, auch nicht unter den Kurznamen der neuen Sätze.
- `zitate.py --offline`: die gemeldeten Stellen in den neuen Modulen sind Gesetzestitel.
- `vorpruefung.py`: fünf Hinweise „keine Übersichtsseite“, siehe unten.

## stand/
Nur Zugänge; in der MBG-Datei nichts entfernt. 20000052 doppelt vergeben (NÖ, Wien), getrennte Dateien. Die Dokumentnummern von NÖ LBG und Oö. BMBezG passen zur Gesetzesliste Fassung 1. 1. 2027.

## Stichprobe „behoben“
Bezüge 1 (§ 1 Geltungsbereich), 11 (Stichtag mit Monat), Konten 1 (`information`), Holzpreis (Änderung der Verhältnisse nötig), Bgld „§ 2 Abs 2“: umgesetzt. Bezüge 4 (Höchstdauer): im Modul umgesetzt, im Befund nicht (K2-4).

## Übersichtsseite: höchstens drei Zeilen
1. Fristen, Stadt Salzburg: mit Abfertigung kündigen „spätestens zwei Monate vor Ablauf einer Karenz“ (§ 202 Abs 3 Z 5 MBG; Dienstbeginn vor 2003).
2. Fristen, Burgenland: nach einer Fällung in der Windschutzanlage im folgenden Kalenderjahr wiederbewalden (§ 10; Geldstrafe bis 2 200 €).
3. Fristen, Kärnten: genehmigte Waldteilung binnen drei Jahren grundbücherlich durchführen (§ 2 Abs 5 K-LFG).

## Fehlende Ausnahmen in anderen Normen
ForstG § 15 (K2-1), Salzburg § 176 (K3-2), Pensionsgesetz 1965 über § 19 Oö. BMBezG (K3-3). Für die übrigen Gesetze ist in diesem Review nichts aufgefallen; Verordnungen wurden nicht systematisch gesucht.

## Fragen: zu viele
Streichen: `frage_konto_november` (Bankpflicht); `frage_bgld_mitteilung_vierzehn_tage`, `…_vollstaendigkeit_2026`, `…_rechnungshof_rechtstraeger_beginn` (Behördenpflichten); `frage_tir_loeschung_altfall`; `frage_ooe_pensionsalter`, `frage_ooe_kuerzung` (bis 1952 Geborene), `frage_ooe_amtsbezug` (nur Altfälle nach § 1); `frage_noe_bezug_stufe` (bloße Tabelle); von den vier Tiroler Fragen höchstens zwei.
Behalten: Salzburg (Abfertigung bei Kind, Kinderzulage, Fahrtkosten, Jubiläum), Elementarholz, Waldteilung, Wildbach, Anderkonten, FinanzOnline, Löschfristen.

## Nicht geprüft
Nichts gebaut, kein Gate, keine Mutation. §§ 219, 221, 223 MBG und die früheren Fassungen; §§ 1–4 NÖ LBG, §§ 7–13 TirBKHGVG am Wortlaut nur teilweise; die als „keine Frist“ begründeten Bestimmungen der beiden Fördergesetze nur am Grund, nicht jede am Text; Webseite nicht gebaut.
