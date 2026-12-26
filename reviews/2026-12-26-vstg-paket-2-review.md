# Review VStG Paket 2 (§§ 44a bis 70), Branch `vstg-2`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Unabhängiger zweiter Leser. Nur gelesen, nichts gebaut. Stand der Abfragen: 26. 12. 2026. Befunde laufend ergänzt.

## K1: falsches Rechtsergebnis

### K1-1 Recht auf Raten: Uneinbringlichkeit fehlt
`AustrianLawLean/VStG/GeldstrafenKosten54b.lean` `zahlungserleichterungGeschuldet`; `AustrianLawLean/Fragen/Verwaltungsstrafverfahren.lean` `frage_vstg_raten`.
Das Modell sagt `ja` bei Antrag und wirtschaftlicher Unzumutbarkeit; die Antwort sagt „Ja … Dann muss die Behörde Aufschub oder Teilzahlung bewilligen“.
VwGH Ro 2019/04/0228 (5. 6. 2020), `ECLI:AT:VWGH:2020:RO2019040228.J03`: »Eine beantragte Zahlungserleichterung setzt zunächst die Einbringlichkeit der verhängten Geldstrafen voraus.«
VwGH 88/03/0255, X02: »Besteht die Annahme, dass die verhängten Geldstrafen uneinbringlich sind, zu Recht, dann ist es nicht rechtswidrig, dem Antrag auf Aufschub und Teilzahlung nicht stattzugeben«; ebenso 91/03/0121, 91/19/0132.
Gerade wer nichts hat, bekommt also keine Raten, sondern die Ersatzfreiheitsstrafe (§ 54b Abs 2). Falsche Entwarnung.
Vorschlag: Eingabe ‚uneinbringlich‘ (Wertung), bei `ja` kein Anspruch; Antwort: „Ja, wenn Sie die Strafe nur nicht sofort, aber in Teilen oder später zahlen können …“; Rechtssätze in den Kopf.

### K1-2 Frühjahr 2020: VwGH hat die Jahresfrist als Verjährungsfrist entschieden
`VStG/AbaenderungVonAmtsWegen52.lean` (Annahmen ‚ist nicht entschieden‘, `wiederaufnahmeZeitgerecht`, Beispiele mit `.offen`); `VStG/Verjaehrung.lean` (neuer Punkt unter ‚Nicht modelliert‘).
VwGH 22. 4. 2021, Ra 2021/06/0030 (`ECLI:AT:VWGH:2021:RA2021060030.L00`, Entscheidungstext gelesen, Rz 8): § 2 Abs 1 Z 3 COVID-19-VwBG gilt für die einjährige Frist des § 31 Abs 1 VStG; nach dem 30. April 2020 läuft der bis 21. März nicht verbrauchte Rest weiter.
a) Der Vermerk ‚nicht entschieden‘ ist falsch, `offen` müsste `ja` sein.
b) `Verjaehrung.lean` rechnet die Zeit weiterhin mit und gibt für diese Fälle ein zu frühes Ende, also „verjährt“, wo nicht verjährt ist (bestand schon vor diesem Paket; der neue Vermerk benennt es, statt es zu rechnen).
Vorschlag: die 40 Tage in `verfolgungsfristEnde` (und Abs 2, 3, soweit Verjährungsfrist) rechnen; CORRECTIONS-Zeile; oder mindestens `offen`/eigener Ausgang und Issue.

### K1-3 `wiederaufnahmeZeitgerecht` sagt `nein`, wo die eigene Lesart die Frist noch offen lässt
Die Funktion nimmt das schon nach § 33 Abs 2 AVG verschobene Ende plus 40 Tage. Das Ende nach Hemmung (Ende + 40) wird selbst nicht mehr verschoben.
Beispiel: Tat abgeschlossen 20. 4. 2019, Ende 20. 4. 2020; plus 40 Tage = Samstag 30. 5. 2020, danach Pfingsten, Ende also Dienstag 2. 6. 2020. `wiederaufnahmeZeitgerecht … (tagNr 2020 6 2)` ergibt `.nein` (tag > ende + 40). Von Hand gerechnet, nicht ausgeführt.
Vorschlag: erst die Tage zurechnen, dann verschieben; Grenztest mit diesem Fall.

### K1-4 Zwingender Haftaufschub ohne die Sperre des § 54a Abs 4
`VStG/VollzugFreiheitsstrafen53.lean` `zwingenderAufschub`; `site/befunde.md` (‚Zwingender Haftaufschub‘).
§ 54a Abs 4: „Liegen die Voraussetzungen des § 53b Abs. 2 zweiter Satz vor, darf der Aufschub oder die Unterbrechung des Strafvollzuges nicht bewilligt werden oder ist dessen bzw. deren Bewilligung von Amts wegen zu widerrufen.“
Abs 4 steht nach Abs 3 und unterscheidet nicht. `zwingenderAufschub 42 false = true` auch bei Fluchtsorge; der Befund sagt ‚muss … Aufschub bekommen‘ ohne Ausnahme. Die Frage nennt die Fluchtausnahme beim Ermessensaufschub und dann das unbedingte Muss.
Vorschlag: `fluchtsorge : Wertung` als Eingabe (oder, falls Abs 4 nur Abs 1 und 2 meinen soll, `offen` und als Lesart benennen); Befund ergänzen.

### K1-5 Verfahrenskosten: gilt nicht für Strafverfügung
`Fragen/Verwaltungsstrafverfahren.lean` `frage_vstg_verfahrenskosten`; `kostenbeitragCent`.
§ 64 Abs 1: „In jedem Straferkenntnis ist auszusprechen, daß der Bestrafte einen Beitrag zu den Kosten des Strafverfahrens zu leisten hat.“
Die Frage nennt nur ‚eine Geldstrafe von 50 Euro‘. Bei Strafverfügung, Anonym- und Organstrafverfügung (der Regelfall bei 50 Euro) gibt es keinen Kostenbeitrag. Falscher Alarm. Auch die 20 % im Beschwerdeverfahren (`VwGVG/Kosten`) fehlen: gleicher Fall, unvollständige Antwort.
Vorschlag: Frage auf ‚Straferkenntnis‘ stellen, Antwort: „Bei einer Strafverfügung kommt kein solcher Beitrag dazu. …“; in der Funktion die Erledigungsart als Eingabe.

### K1-6 Jugendliche: „Nein“ ist zu weit
`frage_vstg_jugendliche`, Docstring `ersatzfreiheitsstrafeImRahmen`.
§ 58 Abs 2 verbietet, eine Freiheitsstrafe zu verhängen; § 54 Abs 1 verbietet den Vollzug nur ‚an Jugendlichen unter 16 Jahren‘ (Alter beim Vollzug). Die Frage lautet „Kann es dafür eingesperrt werden?“. Ob mit der Geldstrafe eine Ersatzfreiheitsstrafe (§ 16) festgesetzt wird, die ab 16 vollzogen werden kann, und dass eine Festnahme (§ 35) möglich bleibt, sagt die Antwort nicht. Ob § 58 Abs 2 Satz 1 auch die Ersatzfreiheitsstrafe meint, wurde in der Rechtsprechung nicht gefunden (nur VwGH zu § 58 laut Modulkopf); Satz 2 unterscheidet beide ausdrücklich.
Vorschlag: „Nein, eine Freiheitsstrafe darf nicht verhängt werden.“ Frage auf die Strafe stellen statt auf ‚eingesperrt‘; Ersatzfreiheitsstrafe und Festnahme offen nennen. (Einstufung als falsche Entwarnung: K1/K2.)

Nachtrag zu K1-4: Die Vorfassung des § 54a (NOR40132471, Stand 31. 12. 2018) hatte in Abs 3 selbst die Fluchtausnahme („Besteht jedoch begründete Sorge …, so ist der Antrag … abzuweisen“). BGBl I 57/2018 hat sie in den allgemeinen Abs 4 verlegt; § 54a Abs 3 und 4 gelten beide in neuer Fassung seit 1. 1. 2019. Damit ist Abs 4 auf Abs 3 anzuwenden.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 `naechsterSchritt` kennt die bewilligte Zahlungserleichterung nicht
`VStG/GeldstrafenKosten54b.lean`. § 54b Abs 3 Satz 1: „… zu bewilligen, wodurch die Strafvollstreckung aufgeschoben wird.“ Nach bewilligten Raten sagt die Funktion trotzdem `mahnbar`, `vollstrecken` oder `sofortVollstreckenOhneMahnung`. Die Frage davor verspricht Raten. Vorschlag: Eingabe ‚bewilligt, kein Terminsverlust‘.

### K2-2 Frühjahr 2020: feste Ergebnisse, die das Paket selbst als unbeurteilt bezeichnet
a) `GeldstrafenKosten54b.lean`, Annahmen: ‚Zahlungsfristen mit Berührung von 22. März bis 30. April 2020 sind nicht gerechnet.‘ `zahlungsfristEnde` und `naechsterSchritt` rechnen sie aber ohne jede Weiche (zwei Wochen, `vollstrecken`).
b) `VStG/Strafverfahren.lean`, ‚Nicht modelliert‘: vor dem 22. März ausgefertigte Anonymverfügungen und Organstrafverfügungen ‚nicht beurteilt‘. `anonymStatus k (tagNr 2020 3 1) (some (tagNr 2020 4 15))` gibt trotzdem `gegenstandslos`.
Vorschlag: eigener Ausgang/`Option`, oder § 1 COVID-19-VwBG beurteilen und rechnen.

### K2-3 `stvgAnwendbar` ohne die Voraussetzung ‚Gefangenenhaus oder Strafvollzugsanstalt‘
`VollzugFreiheitsstrafen53.lean`. § 53d Abs 1: „… auf den Vollzug von Freiheitsstrafen in gerichtlichen Gefangenenhäusern oder Strafvollzugsanstalten …“. Die Funktion hat keine Eingabe dafür; `stvgAnwendbar 31 1 .nein = .ja` gilt damit auch für den Haftraum der Behörde. Vorschlag: Eingabe ergänzen, sonst `none`.

### K2-4 `einzustellen` = `ja` (‚Pflicht‘) und `ermahnungErlaubt` = `ja` im selben Fall
`SpruchEinstellung44a.lean`, Docstring ‚`ja` ist eine Pflicht (‚hat‘)‘. § 45 Abs 1 Schlussteil: „Anstatt die Einstellung zu verfügen, kann die Behörde … im Fall der Z 4 … eine Ermahnung erteilen“. Im reinen Z-4-Fall ist die Einstellung also nicht geschuldet. Der Satz `ermahnung_nur_bei_festgestellter_tat` beweist beides zugleich. Vorschlag: Ergebnis ‚einstellen oder ermahnen‘ bzw. Docstring ändern.

### K2-5 `anspruchAufAufhebung : Bool := false` ist eine Konstante
`AbaenderungVonAmtsWegen52.lean`; `kein_anspruch_auf_aufhebung` ist `rfl` und steht dennoch als Schlüsselsatz in Modultabelle, `site/befunde.md` und `frage_vstg_aufhebung`. AGENTS.md: eine Konstante ist kein Modell; `rfl`-Sätze sind keine Schlüsselsätze. Vorschlag: Funktion mit Eingaben (Voraussetzungen erfüllt oder nicht) und Satz `∀ …, anspruch … = false`, oder streichen und nur im Kopf zitieren.

### K2-6 Umkehrschlüsse und `ja` aus bloß notwendiger Bedingung
- `verwendbar false v = .ja` (`TilgungAnsprueche55`): § 55 Abs 2 sagt nur etwas über getilgte Strafen.
- `beschwerdeGegenEinstellung false true = false`: § 56 Abs 3 gibt dem Privatankläger ein Recht, sagt nichts über andere (Amtsparteien haben teils ein Beschwerderecht; § 45 Abs 2 Satz 1 rechnet mit ‚einer Partei‘).
- `freiheitsstrafeZulaessig .ab16 ≤14 .ja = some .ja` und die Antwort ‚Ab 16 sind … möglich‘: § 11 VStG („nur verhängt werden, wenn dies notwendig ist …“) und die Strafdrohung der Verwaltungsvorschrift fehlen. Name ‚zulässig‘ sagt mehr als geprüft.

## K3: fehlende Prüfung

### K3-1 `site/module.md` ist veraltet, Gate schlägt fehl
`python3 tools/module_erzeugen.py --pruefen`: Exit 1. Die Zeile zu `VStG/GeldstrafenKosten54b.lean` nennt `zahlungsfrist_beispiele`, der Satz heißt nach der Umbenennung `zahlungsfrist54b_beispiele`. Vorschlag: `python3 tools/module_erzeugen.py`.

### K3-2 Rechtsprechung fehlt
- VwGH 2005/02/0203 (14. 7. 2006), X02: ‚Straferkenntnis‘ in § 55 Abs 1 meint auch die Strafverfügung. Das Modul sagt, die Strafverfügung sei nicht beurteilt. (Zur Vorfassung ergangen, siehe K3-3.)
- Zu § 54b Abs 3 die Linie zur Uneinbringlichkeit, siehe K1-1.
- Zu § 31 Abs 1 und COVID-19-VwBG Ra 2021/06/0030, siehe K1-2.

### K3-3 Übergang § 55
Vorfassung NOR12063161: „… gilt nach Ablauf von fünf Jahren nach Fällung des Straferkenntnisses als getilgt.“ Seit BGBl I 33/2013 (§ 69 Abs 19 Z 2) ab Rechtskraft. `getilgt` rechnet für jedes Datum ab Rechtskraft, und der Kopf nennt keinen Stichtag (`VStG/TilgungAnsprueche55.lean`). Vorschlag: Stichtag nennen, davor `none`.

### K3-4 `@nicht-modelliert`-Gründe, die nicht tragen
`p64/abs6` (‚eigene Rechnung fehlt‘ ist kein Grund), `p64/abs5` (§ 14 wird dort nirgends für Kosten gerechnet), `p53c/abs3/satz2` und `satz5`, `p62`, `p64/abs4` (‚Wertung ist die ganze Regel‘: nach AGENTS.md mit Eingabe modellierbar).

### K3-5 Unmögliche Eingaben
`ersatzAnteil` mit `offen > geldGesamt` (mehr als die ganze Ersatzstrafe) oder `geldGesamt = 0` (0); `rechtswegOffenCent` mit Zuerkanntem über dem Anspruch.

### K3-6 Tragende Entscheidung zur Fundstelle im Spruch fehlt
`SpruchEinstellung44a.lean`. VwGH (verstärkter Senat) 27. 6. 2022, Ra 2021/03/0328: Die Fundstelle der letzten Novelle muss im Spruch nicht jedenfalls stehen; maßgeblich sind Verteidigungsrechte und Doppelbestrafung (so wiedergegeben in Ra 2022/02/0041, L03, und Ra 2022/11/0069, L01/L03; die Entscheidung selbst nicht gelesen). Vorschlag: in den Kopf zu § 44a Z 2 und 3.

### K3-7 `@key` an halb gerechneten Stellen
`p64/abs3/satz1` an `barauslagenErsatz` (die Festsetzung im Erkenntnis oder durch besonderen Bescheid fehlt); `p54b/abs2/satz1` an `ersatzAnteil` (Voraussetzung ‚uneinbringlich‘ ist keine Eingabe, die Pflicht zum Vollzug nicht gerechnet).

## K4: Text

- **K4-1** `site/befunde.md`: ‚Ein Antrag auf Aufhebung hat keinen Anspruch.‘ Ein Antrag hat keinen Anspruch; gemeint: „Auf die Aufhebung besteht kein Anspruch.“
- **K4-2** Fragen zu Zahlungsfrist, Verfahrenskosten und Tilgung beginnen nicht mit Ja, Nein oder Offen (CONTRIBUTING.md, „Fragen beginnen mit Ja, Nein oder Offen“).
- **K4-3** `frage_vstg_raten`: gefragt ist nach Raten, geschuldet ist „Aufschub oder Teilzahlung“; die Behörde kann also auch nur aufschieben. „Nicht unbedingt auf Raten: …“ oder die Frage auf ‚Zahlungserleichterung‘ stellen.
- **K4-4** `SpruchEinstellung44a.lean`, Zeile zu Ra 2025/01/0061: Die Grenze von 7 500 Euro stammt laut Rechtssatz aus den Materialien (RV 193 BlgNR 26. GP) und steht gerade nicht im Wortlaut des § 36a; das sagt die Zeile nicht.
- **K4-5** `Verjaehrung.lean`, neuer Punkt: ‚rechnet dieses Modul ohne diese Zeit nicht‘ ist unverständlich (rechnet es die Zeit mit oder nicht?). Siehe K1-2.

## Antworten auf die Fragen des Auftrags

- **0. `stand/`:** keine Norm und keine Datei verloren; jede in den geänderten Modulen genannte Dokumentnummer steht in `stand/`. `@key`: Ausnahmen in K3-7 und K2-5.
- **1. Zahlen:** 10 %, 10 Euro, 100 Euro je Tag, 5 Euro, 7 500 Euro, zwei Wochen, sechs Monate, sechs Wochen (42 Tage), fünf Jahre, 16 Jahre stimmen mit dem Text.
- **2. Frühjahr 2020:** § 2 Abs 2 COVID-19-VwBG (NOR40222503) in der Fassung BGBl I 24/2020 gilt nach § 9 Abs 3 rückwirkend ab 22. 3. 2020 (nach dem gespeicherten Gesamttext). Sechs bzw. vier Wochen stimmen; Z 2 betrifft die Organstrafverfügung mit Beleg, das entspricht § 50 Abs 6 Satz 4. `Alltagsfristen/Uebersicht` passt mit der neuen Voraussetzung; `site/fristen*.md` nennt die heutigen Fristen. CORRECTIONS-Zeile richtig. Offen: K2-2 b.
- **3.** § 45: Einstellen ist Pflicht außer im Z-4-Fall (K2-4); Ermahnung ist nach Ra 2015/02/0167 Ermessen; kumulative Merkmale richtig. § 52a: von Amts wegen, kein Anspruch: richtig.
- **4.** Raten K1-1, Vollstreckung trotz Bewilligung K2-1, anteilige Ersatzstrafe richtig (Rundung offen), § 54 Jugendliche und Mutterschaft an den Grenztagen richtig, § 54a K1-4, § 64 K1-5; Beschwerdeverfahren in `VwGVG/Kosten` widerspricht nicht (20 %, Ersatzfreiheitsstrafe beidseits nicht gerechnet).
- **5.** Tilgung auf den Tag richtig (heutige Fassung, je Strafe einzeln); Übergang K3-3. `verwendbar` deckt Ra 2022/12/0030; Umkehrschluss K2-6.
- **6.** Keine Doppelung mit Paket 1 gefunden (Suche nach den Paragraphen und Begriffen).
- **7. Fristen:** Zahlungsfrist 1. 6. 2026 bis 15. 6. 2026 richtig; § 52: 4. 12. 2026 bis 6. 12. 2027 richtig; COVID K1-2, K1-3, K2-2.
- **8. Rechtsprechung:** Die zitierten Rechtssätze zu §§ 44a, 45, 46, 52, 52a, 54, 54a, 55, 58, 64 wurden nachgelesen (Rechtssatztexte): Zitate und Kennungen passen, Anmerkungen in K4-4. „Nichts gefunden“ zu §§ 59 bis 62 war nicht behauptet (‚nicht abgefragt‘), es gibt aber Treffer: VwGH 98/02/0015 (X01), 94/18/0185 bzw. 95/21/1231 (X01), 87/02/0150 (X01) zu § 60 VStG: Der gesetzliche Vertreter handelt im eigenen Namen, auch nach einem Rechtsmittelverzicht des Jugendlichen; zugestellt werden muss an den Jugendlichen selbst. Das gehört in den Kopf von `Jugendliche58` (K3).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `spruchPflichtteile`, `spruchVollstaendig` | § 44a | stimmt |
| `konkretisierungGenuegt`, `dauerdeliktZeitraumAngegeben` | VwGH zu § 44a | stimmt |
| `verfahrenshilfeBelehrungNoetig` | § 44b | stimmt |
| `z1`, `z2`, `z4`, `einzustellen` | § 45 Abs 1 | stimmt; Pflichtcharakter bei Z 4 siehe K2-4 |
| `ermahnungErlaubt` | § 45 Abs 1 Schlussteil | stimmt (Lesart benannt) |
| `aktenvermerkGenuegt`, `einstellungMitzuteilen` | § 45 Abs 2 | stimmt |
| `zustellpflicht`, `uebersetzung`, `ausfertigungPflichtteile`, `disziplinarvorgesetztenVerstaendigen` | § 46 | stimmt |
| `strafverfuegungPflichtangaben` | § 48 | stimmt |
| `wiederaufnahmeZeitgerecht` | § 52 | Abweichung K1-2, K1-3 |
| `aufhebungErlaubt`, `aufhebungBefugt`, `gutmachung`, `moeglichesMittel` | § 52a | stimmt |
| `anspruchAufAufhebung` | § 52a Abs 1 Satz 2 | Konstante, K2-5 |
| `vollzugsort`, `gefangenenhausMussVollziehen`, `gefangenenhausAuchSonstZulaessig`, `anstaltZulaessig` | § 53 | stimmt |
| `anordnendeStelle`, `antrittSchritt`, `zuwarten` | §§ 53a, 53b | stimmt |
| `selbstverkoestigungErlaubt`, `trennungZwingend`, `briefueberwachung`, `besuchErlaubt` | § 53c | stimmt |
| `stvgAusgenommen`, `stvgAnwendbar` | § 53d Abs 1 | Abweichung K2-3 |
| `hausgeld`, `verguenstigungBleibt`, `jugendTrennung`, `jggVollzugsrechtGilt` | §§ 53d, 53e | stimmt |
| `vollzugUnzulaessig`, `mutterschaft`, `dienstAussetzung` | § 54 | stimmt |
| `aufschubErlaubt`, `bewilligungWiderrufen`, `verbuessteTage`, `mindestAufschubBis` | § 54a | stimmt |
| `zwingenderAufschub` | § 54a Abs 3, 4 | Abweichung K1-4 |
| `beitragFuerHafttag`, `beitragDurchBescheid`, `beitragsBescheidVom`, `eintreibungNach`, `beitragsempfaenger` | § 54d | stimmt |
| `zahlungsfristEnde` | § 54b Abs 1 | stimmt; Frühjahr 2020 K2-2 a |
| `naechsterSchritt` | § 54b Abs 1 | Abweichung K2-1 |
| `mahnfristHoechstensZweiWochen`, `mahnkostenCent`, `rueckstandsausweisVollstaendig` | § 54b Abs 1 bis 1b | stimmt |
| `ersatzAnteil` | § 54b Abs 2 | stimmt; K3-5, K3-7 |
| `zahlungserleichterungGeschuldet` | § 54b Abs 3 | Abweichung K1-1 (Rechtsprechung) |
| `terminsverlust` | § 54b Abs 3 Satz 2 | stimmt |
| `kostenbeitragCent` | § 64 Abs 1, 2 | Voraussetzung Straferkenntnis fehlt, K1-5 |
| `barauslagenErsatz` | § 64 Abs 3 | stimmt, K3-7 |
| `kostenfolge`, `rueckerstattungCent` | § 66 | stimmt |
| `getilgt`, `verwendbar` | § 55 | stimmt heute; K2-6, K3-3 |
| `zurueckgetreten`, `beschwerdeGegenEinstellung`, `rechtswegOffenCent` | §§ 56, 57 | stimmt; K2-6, K3-5 |
| `stufe`, `freiheitsstrafeZulaessig`, `ersatzfreiheitsstrafeImRahmen` | § 58 Abs 2 | stimmt; K2-6 |
| `vertreterBenachrichtigen`, `beiziehungBeiVernehmung`, `vertrauenspersonenErlaubt`, `belehrungsZeitpunkt`, `vertreterDarf` | §§ 59, 60 | stimmt |
| `verteidigerBestellbar`, `alsVerteidigerGeeignet` | § 61 | stimmt |

## Prüfläufe

- `tools/module_erzeugen.py --pruefen` und `verify/check_sources.sh --ohne-tests`: **FEHLER** (nur K3-1).
- `doppelte-saetze.py`: keine Ausgabe. `tools/stellen.py --streng`: 0 Fehler, 2 Warnungen. `tools/hinweise.py`: nichts zu den geänderten Dateien. `verify/kernlogik.py`: 0 harte Verstöße.
- `tools/zitate.py --offline` (geänderte Dateien): 6 nicht gefundene Zitate, alle in `VStG/Verjaehrung.lean` an Zeilen, die dieses Paket nicht geschrieben hat. `verify/zitate_gate.py`: Fehlzitate unter dem Bestand.

## Nicht geprüft

- Kein Bau, keine Mutation, keine Beispiele ausgeführt; alle Grenzfälle von Hand.
- `site/build.py` nicht ausgeführt (nur der Diff gelesen: eine Gruppe ergänzt, keine entfernt).
- OLG, LVwG-Volltexte, Materialien; VfGH nur die drei zitierten Entscheidungen. Fristbeginn nach Zurückziehen des Einspruchs (§ 49): eine VwGH-Suche in Entscheidungstexten ohne Treffer, offen.
- Ra 2021/03/0328 selbst nicht gelesen; RS0038706 nicht gelesen.

## Erledigung

Alle Befunde am Normtext geprüft; keiner wurde zurückgewiesen.

| Befund | Erledigung |
| --- | --- |
| K1-1 | `zahlungserleichterungGeschuldet` hat die Uneinbringlichkeit als `Wertung`; Ro 2019/04/0228 und 88/03/0255 im Kopf. |
| K1-2 | `VStG/Verjaehrung` rechnet die Zeit vom 22. März bis 30. April 2020 in den Fristen des § 31 Abs 1 bis 3 nicht ein (`covidTage`); CORRECTIONS-Zeile, Praxisfall nachgeführt. |
| K1-3 | `wiederaufnahmeZeitgerecht` nimmt das Ende aus `verfolgungsfristEnde` (erst zurechnen, dann verschieben); Grenze 2./3. Juni 2020. |
| K1-4 | `zwingenderAufschub` hat die Fluchtsorge als Eingabe. |
| K1-5 | `kostenbeitragCent` nimmt die Verfahrensart; Frage auf das Straferkenntnis gestellt, mit den 20 % der Beschwerde. |
| K1-6 | Frage auf die Strafe gestellt; Ersatzfreiheitsstrafe unter 16 bleibt offen (keine Entscheidung gefunden), Festnahme genannt. |
| K2-1 | Eingabe ‚bewilligt, kein Terminsverlust‘ mit Ausgang `aufgeschoben`. |
| K2-2 | Zahlungsfristen mit Berührung des Frühjahrs 2020: `none` bzw. `offen`, wo § 1 COVID-19-VwBG entscheidet (auch `VStG/Strafverfahren`). |
| K2-3 | `stvgAnwendbar` verlangt Gefangenenhaus oder Anstalt, sonst `none`. |
| K2-4 | `einzustellen` heißt `einstellungsgrund`; `einstellungGeschuldet` mit `ermahnung_statt_einstellung`. |
| K2-5 | `anspruchAufAufhebung` und sein Satz gestrichen; § 52a Abs 1 Satz 2 `@nicht-modelliert`. |
| K2-6 | `verwendbar` und `beschwerdeGegenEinstellung` geben außerhalb ihres Wortlauts `none`; `freiheitsstrafeZulaessig` verlangt Strafdrohung und § 11 VStG als Eingaben (§ 11 ist in Paket 1 nicht gerechnet). |
| K3-1 | `site/module.md` neu erzeugt. |
| K3-2 | VwGH 2005/02/0203 aufgenommen; die übrigen Entscheidungen bei K1-1 und K1-2. |
| K3-3 | `getilgt` gibt `Option Bool`: `none` vor dem 1. März 2013 und bei älterer Rechtskraft innerhalb der fünf Jahre. |
| K3-4 | Gerechnet: `kostenEintreibbarCent`, `schriftstueckZurueckhalten`, `sacheAusfolgen`, `pflegschaftsMitteilung`; § 64 Abs 4 und 6 mit neuem Grund nicht modelliert. |
| K3-5 | `ersatzAnteil` und `rechtswegOffenCent` geben bei unmöglichen Eingaben `none`. |
| K3-6 | Ra 2021/03/0328 gelesen und im Kopf von `SpruchEinstellung44a`. |
| K3-7 | `festsetzung` und `ersatzVollzugGeschuldet` ergänzt, Schlüssel umgehängt. |
| § 60 | Drei Rechtssätze im Kopf von `Jugendliche58`. |
| K4-1 bis K4-3 | Befunde und Fragen neu formuliert. |
| K4-4 | Die Herkunft der 7 500 Euro aus den Materialien steht dabei. |
| K4-5 | Der Punkt ist mit K1-2 entfallen. |

### Mutation

Geänderte und neue Definitionen, `tools/mutiere.py -j 1`: 250 gültige Mutanten, 236 getötet, 14 überlebt. Fünf
vertauschen Glieder von `Wertung.und`/`Wertung.oder`; neun verschieben in der Bedingung ‚die Frist reicht bis in die
Sperrzeit‘ die Grenze um Tage, auf die kein Fristende fällt (21. und 22. März 2020 sind Samstag und Sonntag).
`kostenEintreibbarCent` hat keinen gültigen Mutanten (Weitergabe an `TatStrafe2.eintreibbarCent`, mit Beispielen).

### Offen

* Ob § 1 COVID-19-VwBG die Zahlungsfristen unterbrach, ist nicht entschieden.
* Zitate in `VStG/Verjaehrung`: Von den sechs offline nicht gefundenen sind vier gegen den RIS-Text geprüft und stimmen.
  Nicht nachgeprüft sind der Wortlaut aus `JWR_2021020198_20220127L06` und der Vermerk ‚GRS wie …‘ (Grenze für Abrufe
  von Entscheidungen erreicht); der Offline-Lauf meldet weiter sechs.
* Kein Gate, kein Vollbau, kein Webseitenbau.
