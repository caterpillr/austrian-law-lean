# Review BMSVG Paket 2 (§§ 25 bis 44), Zweig `bmsvg-2`

Stand 27. Dezember 2026. Nur gelesen; kein Build, keine Mutation, kein Gate. Zeilennummern beziehen sich auf den Zweig.
Pfade der Module unter `AustrianLawLean/BMSVG/`.

Zahl je Klasse: **K1: 3, K2: 7, K3: 6, K4: 6.**

## K1: falsches Rechtsergebnis

### K1-1 `leistungAmStichtag` zählt die zwölf Monate ab dem falschen Tag
`Kontonachricht25.lean:273`. Feld `monateOhneBeitrag`, Doc: „ohne Beiträge durch zwölf Monate nach Ende des Arbeitsverhältnisses“.
§ 25 Abs 6: „für einen ununterbrochenen Zeitraum von mindestens zwölf Monaten **ab dem Bilanzstichtag, zu dem die letzte Kontonachricht erstellt wurde**, keine Beiträge geleistet“.
Beispiel: viele Monate seit dem Ende, aber erst sieben seit dem Stichtag der letzten Nachricht. Nach Doc eingegeben liefert die Funktion `nichts`, nach dem Gesetz bleibt es bei der jährlichen Nachricht.
Vorschlag: Feld und Doc auf „Monate ohne Beitrag seit dem Stichtag der letzten Kontonachricht“ umstellen, Grenzfall 11/12 ergänzen. Die Funktion hat auch kein Datum.

### K1-2 `nachrichtRechtzeitig` wendet den 31. Juli auf alle Jahre an
`Kontonachricht25.lean:147`. Kein Fassungsdatum.
§ 25 Abs 2 in der Fassung bis Ende 2018 (`NOR40094108`): „binnen drei Monaten, nachdem die Lohnzetteldaten der BV-Kasse zur Verfügung gestellt wurden (§ 27 Abs. 5), schriftlich“.
Beispiel: `nachrichtRechtzeitig argKalender 2010 ⟨2011, 8, 15⟩ = .nein`, obwohl die Frist damals vom Eintreffen der Daten abhing.
Vorschlag: vor dem Geschäftsjahr, ab dem § 73 Abs 26/32 die neue Fassung anordnet, `offen`; die Vorfassung in `stand/` aufnehmen.

### K1-3 `htmZulaessig` lässt Voraussetzungen weg und ersetzt die feste Laufzeit
`Veranlagung28.lean:671` (Beispielsatz ab Zeile 911).
§ 31 Abs 1 Z 3a: „direkt oder über Spezialfonds …, bei denen die BV-Kasse einziger Anteilinhaber ist, veranlagte a) Schuldverschreibungen des Bundes, … und die Veranlagung … mit einem Risikogewicht von höchstens 20 vH zu versehen wäre, b) … Risikogewicht von höchstens 20 vH …, c) investment grade corporate bonds, mit einer festen Laufzeit, wenn …“; ferner „ist anhand eines vorsichtigen Liquiditätsplans die Fähigkeit als Daueranlage darzulegen“ und „Die Möglichkeit einer Fälligkeitsverschiebung nach § 22 … PfandBG … steht dem Vorliegen einer festen Laufzeit nicht entgegen.“
Die Funktion prüft weder Veranlagungsweg noch Risikogewicht (lit a, b) noch Liquiditätsplan und sagt trotzdem ja. Außerdem gilt `htmZulaessig .staatlich false true true true false = true`: eine Staatsanleihe **ohne** feste Laufzeit wird über die PfandBG-Regel zulässig; der Beispielsatz hält das fest.
Vorschlag: fehlende Voraussetzungen als Eingaben (oder Ergebnis höchstens `offen`); die PfandBG-Regel nur als „verschiebbare Fälligkeit schadet der festen Laufzeit nicht“, nicht für staatliche Papiere als Ersatz.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 `gesamtZufuehrungCent` deckt § 30 Abs 9 nicht ab
`Veranlagung28.lean:631`.
§ 30 Abs 9: „Sofern die BV-Kasse die Wahlrechte gemäß Abs. 7 und 8 in Anspruch nimmt, ist die Rücklage gemäß § 20 Abs. 2 solange zu dotieren, bis 2 vH der Gesamtsumme der Abfertigungsanwartschaften erreicht sind.“
`gesamtZufuehrungCent 100000 1500 = 0`; bei beiden Wahlrechten ist das falsch. Die Doc sagt „eines Wahlrechts“, der Name verspricht aber die Gesamtzuführung, und die 200 Basispunkte aus `zielRuecklageBp` (Zeile 639) verwendet nichts.
Vorschlag: Wahlrechte als Eingaben und das Ziel verwenden; sonst umbenennen und im Kopf sagen, dass Abs 9 nicht gerechnet ist.

### K2-2 `haftungCent` begrenzt den Fehlbetrag statt der Haftungsgrundlage
`Kontonachricht25.lean:246`. `min fehlbetrag ueberwiesen`, `haftungCent ⟨2026,6,30⟩ 200 300 = some 200`.
§ 25 Abs 5: die Kasse haftet „im Ausmaß der gemäß § 27 Abs. 8 vom jeweils zuständigen Sozialversicherungsträger überwiesenen Beiträge“. OGH 8ObA96/21g (22. 2. 2022, Zurückweisungsbeschluss) [15]–[16]: § 27 Abs 8 ist eine Vorleistungspflicht des Trägers, keine Haftung der Kasse.
Besteht der Fehlbetrag aus **nicht** überwiesenen Beiträgen, haftet die Kasse dafür gar nicht; die Funktion nennt trotzdem 200.
Vorschlag: den auf überwiesene Beiträge entfallenden Teil des Fehlbetrags als Eingabe, oder die Zahl ausdrücklich nur als Obergrenze führen.

### K2-3 Antwort zu den Kosten liest sich als 0,8 Prozent der Erträge
`Fragen/Vorsorgekasse.lean:47`: „höchstens 0,8 Prozent im Jahr aus den Erträgen“.
§ 26 Abs 3 Z 2: „von den Veranlagungserträgen eine Vergütung … einzubehalten, die … 0,8 vH pro Geschäftsjahr **des veranlagten Abfertigungsvermögens** nicht übersteigen darf“.
Laien verstehen 0,8 Prozent vom Ertrag, also viel weniger (falsche Entwarnung).
Vorschlag: „höchstens 0,8 Prozent Ihres veranlagten Guthabens pro Jahr, bezahlt aus den Erträgen“.

### K2-4 Funktionen ohne Datum, entgegen der Zusage im Kopf
* `kontoWegErfuellt` (`Kontonachricht25.lean:233`) und `auszahlungsInfo` (`:212`) antworten für jede Zeit. Bis Ende 2018 verlangte § 25 Abs 3 „eine schriftliche Information mit den Angaben gemäß Abs. 2 Z 1 bis 5“ (Z 5 damals die insgesamt erworbene Anwartschaft, nicht der Zinsertrag); Abs 4 sah die schriftliche Information als Regel.
* `sicherungWirksam` (`KassenInsolvenz34.lean:153`): `some false` auch für Tage vor 2003.
* `KassenInsolvenz34.lean:69–70`: „Funktionen, die davon betroffen sind, geben ab 2028 keine Antwort.“ Das stimmt nur für `sicherungWirksam`; `kurssicherungZulaessig` (§ 35 Abs 2 wird neu), `insolvenzFolge`, `beitrittsvertraegeEnden`, `uebertragungPflicht` u. a. haben kein Datum.

Vorschlag: Datumsparameter mit `none`/`offen` außerhalb der gelesenen Fassung, oder den Kopfsatz berichtigen.

### K2-5 `nein`, wo der Text schweigt
* `antragNichtAblehnbar` (`KassenZuweisung27a.lean:163`): bei spätem Antrag `nein`, liest sich als „ablehnbar“. § 27a Abs 4 sagt nur, dass ein rechtzeitig beantragter Beitritt nicht abgelehnt werden darf. Vorschlag: `offen`.
* `zaehltAlsEuro` (`Veranlagung28.lean:612`): `nein` für alle Arten außer Z 3/4 (auch Guthaben in Euro) und für ungesicherte. § 30 Abs 5 gibt nur ein Zuordnungsrecht. Vorschlag: Name und Doc auf „Zuordnung nach Abs 5 möglich“ einschränken oder `offen`.

### K2-6 `ja` aus nur notwendigen Bedingungen
* `bestimmungenWirksam` (`Veranlagung28.lean:400`): § 29 Abs 1: „nach Zustimmung des Aufsichtsrates der BV-Kasse der Depotbank zur Zustimmung vorzulegen“, „bedürfen der Bewilligung der FMA“. Dass sie damit wirksam sind, sagt der Absatz nicht.
* `vorzeitigVerfuegen` (`:687`): § 31 Abs 1 Z 3a: „darf vor Endfälligkeit nur bei Vorliegen besonderer Umstände“ (und mit Bewilligung) verfügt werden.

Vorschlag: bei erfüllten Bedingungen `offen`, sonst `nein`.

### K2-7 Vorläufige Verwaltung ohne Anlass
`KassenInsolvenz34.lean:278`: `vorlaeufigeVerwaltungAnzuordnen false = .ja`.
§ 41 Abs 5: „Die FMA hat bis zur Durchführung der Übertragung … dessen provisorische Verwaltung durch eine andere BV-Kasse nach Einholung deren Zustimmung anzuordnen.“ Ohne Anlass nach Abs 1 gibt es keine Übertragung und keine Anordnung; auch die Zustimmung fehlt als Eingabe.
Vorschlag: Anlass und Zustimmung als Eingaben.

## K3: fehlende Prüfung

* **K3-1 Laufendes Schlichtungsverfahren.** `KassenZuweisung27a.lean:137`: `verfahren` verlangt Antrag **und** Ende. § 27a Abs 2: „Wird binnen dieser Frist bei der Schlichtungsstelle ein Antrag über die Auswahl der BV-Kasse eingebracht, wird der Ablauf dieser Frist gehemmt.“ Ein laufendes Verfahren lässt sich nicht eingeben; mit `none` kommt nach drei Monaten `nein` und über `zuzuweisen` ein `ja`. Vorschlag: den Typ `Schlichtung` wie bei `einleiten` verwenden.
* **K3-2 Unmögliche Eingaben entschieden.** `einleiten` (`:112`) nimmt einen Vertragstag nach `heute` an; `teilnehmerzahlReicht` (`:151`) antwortet `false`, wenn mehr Kassen gemeldet als konzessioniert sind. Vorschlag: `offen`/`none`.
* **K3-3 `aufloesbarCent`** (`Veranlagung28.lean:647`): § 30 Abs 10 gilt „Sofern die BV-Kasse die Wahlrechte gemäß Abs. 7 und 8 nicht mehr in Anspruch nimmt“. Keine Eingabe dafür. Vorschlag: ergänzen.
* **K3-4 `@key` und `@nicht-modelliert`.** `p27/abs1/satz2` steht an `pensionskassenHinweisPflicht`, das nur Satz 3 rechnet; `p26/abs6/satz2` an `kostenanteilCent` ohne die Frist „binnen einem Monat“; `p30/abs2/z6` an `zulaessigeAnlage` ohne die Bedingungen an Immobilienfonds; `p29/abs1/satz1` ohne den Inhalt von Satz 1. `p30/abs3/z8/lita/satz4` (mehrheitlich beteiligte Emittenten) ist als nicht modelliert geführt, obwohl die Schwelle rechenbar ist. Vorschlag: Tags an rechnende Stellen oder als nicht modelliert mit Grund.
* **K3-5 `stand/` unvollständig.** Zitiert, aber nicht in `stand/BMSVG-20002088.json`: `NOR40280901` (`Kassenkosten26.lean:34`), `NOR40094111` (`KassenZuweisung27a.lean:35`), `NOR40166935` (`KassenInsolvenz34.lean:61`).
* **K3-6 IESG fehlt.** OGH 8ObS1/18g (26. 2. 2019): der Träger überweist unabhängig von der Zahlung des Arbeitgebers; § 13d IESG sichert offene Beiträge der letzten zwei Jahre, auch ohne Meldung (mit Verweis auf 8ObS5/09g, 8ObS8/16h). Weder Modulköpfe noch Frage nennen das; die Frage sagt nur „Was nicht gemeldet wurde, deckt diese Regel nicht“. Vorschlag: im Kopf führen und in der Antwort auf den Insolvenz-Entgelt-Fonds hinweisen.

## K4: Text

* **K4-1** `site/befunde.md:90`: „**Nein, die Strafdrohung nennt nicht jede Anlagegrenze.**“ antwortet auf keine Frage (derselbe Punkt wie im Review zu Paket 1). „Nein, “ streichen.
* **K4-2** `Fragen/Vorsorgekasse.lean:32`: „Nicht unbedingt“ statt eines klaren Ja/Nein; Übertragung (schon mit dem Antrag) und „Mit der Konkurseröffnung enden die Verträge, und ein Kurator …“ stehen wie zwei Folgen hintereinander, obwohl nach der Übertragung die neue Kasse in die Verträge eingetreten ist (§ 41 Abs 4). Vorschlag: „Nein, nicht automatisch.“, dann „Wird rechtzeitig übertragen … Sonst …“.
* **K4-3** `Fragen/Vorsorgekasse.lean`: keine Antwort nennt Österreich; „Sondermasse“ und „Sechsmonatsfrist“ (ab wann?) sind für Laien unerklärt.
* **K4-4** `Veranlagung28.lean:654`, Doc: „soweit Z 3a nichts anderes bestimmt“; das Gesetz sagt „soweit in Z 3 nichts anderes bestimmt ist“.
* **K4-5** `KassenInsolvenz34.lean:84–85`: „Ob bis dahin etwas anderes gilt, ist hier nicht geprüft.“ Es gilt etwas anderes: nach § 6 Abs 1 (`NOR40252952`) und § 12 Abs 2 (`NOR40269681`) WZEVI-Gesetz sind solche Verlautbarungen seit 1. Juli 2023 auf EVI zu veröffentlichen.
* **K4-6** `site/fehler/bmsvg-27a-abs-4-verweis.md:4`: „Verweis ins Leere“; den zweiten Satz gibt es, er ist nur der falsche. Besser „Verweis auf das falsche Ziel“.

## Fragen des Auftrags

* **§ 27 Abs 8:** gilt für gemeldete Beitragsgrundlagen, Beitragszeiträume ab 2019 (§ 73 Abs 26). Die Antwort „Nein, soweit …“ trägt das; keine falsche Absage gefunden. RS0134053 ist im Modul wörtlich richtig. Zur Haftung K2-2, zum IESG K3-6.
* **§ 26:** Die Fassungen ab 2004, ab Juni 2008 und ab Juni 2018 stimmen bei Spanne, 1,5 vH/500 Euro, 1/0,8 vH, Abs 4 und 0,3 vH überein; die datierten Antworten sind daher nicht falsch, obwohl der Autor die Zwischenfassungen nicht gelesen hat. BGBl. I Nr. 119/2024 änderte § 26 nicht. 2028: 2,5 vH und 0,6 vH am BGBl. I Nr. 88/2026 bestätigt.
* **§ 30 Abs 3 und 8:** alle Zahlen in `grundSatzBp` und die Streuungsgrenzen gegen den Text geprüft, stimmen; die Erhöhung um 50 vH nur bei Z 7 bis 7b.
* **§ 43, § 44:** Die Zinsfunktion gibt beide Tageszählungen aus; § 44 Z 5 nennt nur § 30 Abs 2, richtig wiedergegeben.
* **Fundseiten:** beide in der Sache bestätigt (§ 27a Abs 4 „nach dem zweiten Satz“ seit BGBl. I Nr. 36/2005; § 10 Abs 3 nennt den durch BGBl. I Nr. 118/2016 ab 2017 aufgehobenen Abs 7). `issue: keines` hat Vorbilder im Bestand, daher kein Befund.
* **Fristen-Seite** (`site/fristen.md:209`): Frist, offener Beginn und Folge passen zu § 27a Abs 1 bis 3.

## Wortvergleich

„stimmt“ = Parameter, und/oder, Ausnahmen, Folge und Stelle passen zum Text.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `nachrichtRechtzeitig` | 25/2 | Abweichung K1-2 |
| `pflichtinhalt` | 25/2 Z 1–6 | stimmt (ab 1. 10. 2024) |
| `verfuegungsInfoRechtzeitig`, `verfuegungsInfoInhalt` | 25/3 | stimmt |
| `auszahlungsInfo` | 25/3 S 3 | Inhalt stimmt; Datum K2-4 |
| `kontoWegErfuellt` | 25/4 | Datum K2-4 |
| `abs3ElektronischZulaessig` | 25/4 | stimmt |
| `haftungCent` | 25/5 | Abweichung K2-2 |
| `leistungAmStichtag` | 25/6 | Abweichung K1-1; 30 Euro und dritter Stichtag stimmen |
| `ertraegeNachAusfallCent` | 25/7 | stimmt |
| `versicherungsvertragGenuegt` | 27/1 S 1 | stimmt |
| `pensionskassenHinweisPflicht` | 27/1 S 3 | stimmt; Tag K3-4 |
| `datenAnVersichererErlaubt` | 27/2 S 1 | stimmt im Ergebnis (fehlende Form `nein`, fehlende Erforderlichkeit `offen`: uneinheitlich) |
| `versichererInfoRechtzeitig` | 27/2 S 2 | stimmt |
| `abfuhrTag`, `abfuhrCent` | 27/8 | stimmt |
| `zuweisungGenuegt`, `sonderzuweisungAm` | 33/1 | stimmt (Tod als Wortlautfrage offen) |
| `anteilCent` | 33/2 S 1 | stimmt |
| `genauereZuweisungZulaessig` | 33/2 S 2 | stimmt |
| `spanneBp`, `satzZulaessig`, `satzEinheitlich`, `abzugSpanneCent` | 26/1 | stimmt |
| `altKostenHoechstensCent` | 26/2 | stimmt |
| `barauslagenVerrechenbar` | 26/3 Z 1 | stimmt |
| `vermoegenSatzBp`, `vermoegenHoechstensCent`, `ausErtraegenCent`, `forderungCent` | 26/3 Z 2 | stimmt (Antworttext K2-3) |
| `verwaltungskostenBeimAuszahlenZulaessig`, `ueberwiesenCent` | 26/4 | stimmt |
| `traegerVerguetungHoechstensCent` | 26/5 | stimmt |
| `investitionskostenVerrechenbar` | 26/6 S 1 | stimmt |
| `kostenanteilCent` | 26/6 S 2 | Frist fehlt, K3-4 |
| `einleiten` | 27a/1 | Lesarten stimmen; K3-2 |
| `aufforderungsFristEnde`, `aufforderungRechtzeitig` | 27a/1–2 | K3-1 |
| `zuzuweisen` | 27a/3 | stimmt |
| `teilnehmerzahlReicht` | 27a/4 | K3-2 |
| `meldungRechtzeitig` | 27a/4 | stimmt |
| `antragNichtAblehnbar` | 27a/4 | K2-5 |
| `reihtVor`, `kasseImSchritt`, `zugewieseneKasse` | 27a/5 | stimmt |
| `vertragBesteht`, `anbotKostenZulaessig` | 27a/6 | stimmt |
| `naechsterStichtag`, `kuendigungWirksam` | 27a/8 | stimmt |
| `eignungVermutet`, `unterlagenEntbehrlich`, `ersatzRechtzeitig`, `leitlinienAktuell`, `berichtsPflicht` | 26a | stimmt |
| `verordnungsZahlZulaessig` | 28/2 | stimmt |
| `bestimmungenWirksam` | 29/1 | K2-6 |
| `bewilligungPflicht`, `fehlendeAngaben`, `zuweisungsbedingungenAufzunehmen` | 29 | stimmt |
| `zulaessigeAnlage` | 30/2 | grob; K3-4 |
| `istZ3` | 30/2 Z 3 | stimmt |
| `grundSatzBp`, `erhoehbar`, `satzBp`, `innerhalb`, `grenzeEingehalten` | 30/3, 7, 8 | stimmt |
| `streuung`, `streuungWertpapiere`, `streuungGedeckte`, `gleicherAussteller` | 30/3 Z 8 | stimmt |
| `marktErfuellt`, `fondsSitzZulaessig` | 30/3 Z 2, 4 | stimmt |
| `rueckveranlagungZulaessig` | 30/4 | stimmt |
| `zaehltAlsEuro` | 30/5 | K2-5 |
| `ueberschreitungZulaessig` | 30/6 | stimmt |
| `zusatzZufuehrungCent` | 30/7, 8 | stimmt |
| `gesamtZufuehrungCent` | 30/7–9 | K2-1 |
| `zielRuecklageBp` | 30/9 | stimmt |
| `aufloesbarCent` | 30/10 | K3-3 |
| `forderungsAnsatzCent` | 31/1 Z 1 | Doc K4-4 |
| `htmZulaessig` | 31/1 Z 3a | Abweichung K1-3 |
| `widmungImRahmen`, `widmungAufzuheben` | 31/1 Z 3a | stimmt |
| `vorzeitigVerfuegen` | 31/1 Z 3a | K2-6 |
| `risikoZuBeruecksichtigen` | 31/2 | stimmt |
| `quartalsausweisRechtzeitig` | 39/1 | stimmt |
| `abschlussstichtag`, `bisJahresmitte`, `vorlageFmaRechtzeitig`, `veroeffentlichungRechtzeitig`, `vermerkPflicht` | 40 | stimmt |
| `funktionsperiodeZulaessig` | 42 | stimmt (Untergrenze 1 Jahr gesetzt, nicht aus dem Text) |
| `zinsenCent`, `zinsenTraegtVermoegenZulaessig`, `meldepflichtig` | 43 | stimmt |
| `strafdrohung` | 44 | stimmt |
| `depotbankGeeignet`, `depotbankBewilligung`, `widerspruchPflicht`, `depotbankHandelnDarf`, `depotbankHaftet` | 32 | stimmt |
| `zugriff` | 34 | stimmt |
| `sicherungWirksam` | 35/1 | Datum K2-4 |
| `kurssicherungZulaessig`, `aufrechnungWirksam` | 35/2, 3 | stimmt (ohne Datum, K2-4) |
| `insolvenzFolge`, `beitrittsvertraegeEnden` | 36 | stimmt (ohne Datum, K2-4) |
| `geltendMachen`, `anhoerenPflicht`, `giltAlsAngemeldet`, `einsichtPflicht` | 37 | stimmt |
| `verteilungCent`, `ausfallCent` | 38/2, 3 | anteilige Kürzung ist eine Lesart, im Kopf genannt |
| `uebertragungPflicht`, `zuruecklegungWirksam`, `einbeziehungZulaessig` | 41/1, 2, 4 | stimmt |
| `vorlaeufigeVerwaltungAnzuordnen` | 41/5 | K2-7 |

Die Tabelle im Autorenbericht nennt nur die tragenden Wörter; bei `leistungAmStichtag` fehlt „ab dem Bilanzstichtag“, bei `htmZulaessig` fehlen Veranlagungsweg, Risikogewicht und Liquiditätsplan.

## Rechtsprechung

* 8ObA96/21g im Volltext gelesen (OGH, Beschluss vom 22. 2. 2022): K2-2.
* 8ObS1/18g im Volltext gelesen (OGH, 26. 2. 2019): K3-6.
* RS0120791 (7Ob54/06a, 2006): Inhalt und GZ stimmen; betrifft Kostenersatz nach § 27 BMVG, im Modul richtig als nicht gerechnet geführt.
* RS0125125 (Normen u. a. § 6 Abs 3 BMSVG und § 13d Abs 1 IESG) nur in der Trefferliste gesehen.
* „Nichts gefunden“ stichprobenweise: VwGH-Suchen zu Krankenversicherungsträger/Beiträgen und Schlichtungsstelle/Zuweisung ebenfalls 0. Beim VfGH bringt die Textsuche `BMSVG Vorsorgekasse` 16 Treffer (die Modulköpfe nennen 0 für die Normsuche); E 2880/2022 auszugsweise angesehen, dort geht es um §§ 18, 19 BMSVG. Die übrigen sind ungelesen.

## `stand/` und Werkzeuge

* `stand/BMSVG-20002088.json`: nur Zugänge (27 → 50 Dokumente), nichts geändert oder entfernt; Lücken K3-5.
* `stellen.py --streng`: 0 Fehler, 18 Warnungen (nicht einzeln auf BMSVG gefiltert). `hinweise.py --nur-fehler`: 0.
* `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße, 12 Warnungen. `zitate_gate.py`: kein neuer Fehler angezeigt (1500, Bestand 1581).
* `zitate.py --offline` (geänderte Dateien): OK, zwei Dokumente ohne Text übersprungen. `doppelte-saetze.py`: keine Treffer zum Paket.

## Nicht geprüft

* Kein Build: Beispielsätze und eigene Grenzfälle sind von Hand gerechnet. `site/build.py` nicht ausgeführt.
* Keine dokumentierte Stichprobe von 25 `@nicht-modelliert`-Zeilen; nur der unter K3-4 genannte Fall ist festgehalten.
* COVID-Fristunterbrechung 2020 und Randtage der neuen Fristen nicht gesondert durchgespielt.
* BV-Beiträge nach dem BUAG (auch dessen Verweis auf § 27a), BWG-Verfahren, FMA-Praxis, Materialien.
* Verhältnis von § 38 zur Kapitalgarantie des § 24 nicht durchgerechnet.
* 11Rs102/24k und 3Ob188/15s nicht gelesen.

## Erledigung

Jeder Befund wurde am Normtext nachgelesen (§§ 25, 27, 27a, 29, 30, 31, 32, 35 bis 38, 41, 73 BMSVG, je nach Befund
in mehreren Fassungen; § 82 BWG; §§ 6 und 12 WZEVI-Gesetz; OGH 8ObA96/21g und 8ObS1/18g im Volltext). Alle tragen.

| Befund | Erledigung |
|---|---|
| K1-1 | `Konto.monateOhneBeitragSeitStichtag` zählt ab dem Stichtag der letzten Nachricht; neu `Konto.stichtag`, vor 2008 `none` (§ 25 Abs 6 gibt es seit 1. Jänner 2008). Beispiel und Grenzfall 11/12: `bmsvg_ruhend_ab_stichtag`, `bmsvg_ruhend_drei_faelle`. |
| K1-2 | `nachrichtRechtzeitig` rechnet ab dem Geschäftsjahr 2019, davor `offen`; `nachrichtRechtzeitig argKalender 2010 ⟨2011, 8, 15⟩` ist `offen` statt `nein`. Die Vorfassung steht in `stand/`. |
| K1-3 | Neue Eingaben Veranlagungsweg, Risikogewicht (lit a, b), Laufzeit (fest, fest mit Verschiebung nach PfandBG, ohne) und Liquiditätsplan (`HtmFall`). Der falsche Beispielsatz ist durch das Gegenteil ersetzt: `bmsvg_htm_feste_laufzeit_noetig`. |
| K2-1 | `gesamtZufuehrungCent` hat beide Wahlrechte als Eingaben und verwendet `zielRuecklageBp`; bei nur einem Wahlrecht `none`. Beispiel: mit beiden Wahlrechten sind es bei 1 000 Euro Anwartschaften und 15 Euro Rücklage 1 Euro statt 0. Lesart „je Wahlrecht zusätzlich“ im Kopf. |
| K2-2 | `haftungCent` nimmt den Teil des Fehlbetrags aus überwiesenen Beiträgen; 200 Cent Fehlbetrag ohne überwiesenen Anteil geben `some 0`. 8ObA96/21g mit ECLI im Kopf. |
| K2-3 | Antwort: „höchstens 0,8 Prozent Ihres veranlagten Guthabens pro Jahr, bezahlt aus den Erträgen“. |
| K2-4 | Datum bei `kontoWegErfuellt`, `abs3ElektronischZulaessig` und `auszahlungsInfo` (ab 1. Oktober 2024), `sicherungWirksam` (2003 bis 2027) und `kurssicherungZulaessig` (2003 bis 2027). Für `insolvenzFolge`, `beitrittsvertraegeEnden`, `uebertragungPflicht` ändert die Neufassung 2028 das Ergebnis nicht; sie bekamen kein Datum. Der falsche Satz im Kopf ist berichtigt. |
| K2-5 | `antragNichtAblehnbar` bei spätem Antrag `offen` (16. November: früher `nein`). `zaehltAlsEuro` heißt `zuordnungNachAbs5Moeglich` (`Bool`: gibt der Absatz die Möglichkeit). |
| K2-6 | `bestimmungenWirksam` und `vorzeitigVerfuegen`: erfüllte Bedingungen `offen`, sonst `nein`. |
| K2-7 | `vorlaeufigeVerwaltungAnzuordnen` mit Anlass und Zustimmung: ohne Anlass `nein`, ohne Zustimmung `offen`. |
| K3-1 | `aufforderungRechtzeitig` nimmt `Schlichtung`; läuft das Verfahren, nach dem ungehemmten Ende `offen`, und `zuzuweisen` bleibt `offen` (`bmsvg_laufende_schlichtung_hemmt`). `aufforderungsFristEnde` unverändert. |
| K3-2 | `einleiten` prüft die Tage (`tageMoeglich`), `teilnehmerzahlReicht` gibt `Option Bool`. |
| K3-3 | `aufloesbarCent` mit der Eingabe, ob die Wahlrechte nicht mehr genutzt werden; sonst `none`. |
| K3-4 | `p27/abs1/satz2`, `p29/abs1/satz1`, `p30/abs2/z6` als nicht modelliert mit Grund; `p30/abs3/z8/lita/satz4` rechnet `staatUndBeteiligterZusammenzurechnen`; Monatsfrist `kostenersatzRechtzeitig`. Stichprobe weiterer Tags gegen den Satztext: `p26/abs3/z2/satz2`, `p27a/abs4/satz2`, `p30/abs6`, `p31/abs2/satz1`, `p32/abs2/satz5`, `p33/abs2/satz2`, `p37/abs1/satz4`, `p38/abs3`, `p41/abs2`, `p43/abs2`; ohne Befund (bei `p33/abs2/satz2` ist das `nein` ohne Bestimmungen eine Lesart). |
| K3-5 | `stand/`: Vorfassungen und die Fassung ab 2028 bei BMSVG §§ 25 bis 27a, § 82 BWG neu, WZEVI §§ 6 und 12 um das Modul ergänzt. |
| K3-6 | 8ObS1/18g im Kopf; die Antwort nennt den Insolvenz-Entgelt-Fonds (letzte zwei Jahre). `site/befunde.md` ebenso. |
| K4-1 | „Nein, “ gestrichen. |
| K4-2, K4-3 | Antworten neu, klare Antwort zuerst, mit Österreich, ohne „Sondermasse“ und „Sechsmonatsfrist“. |
| K4-4 | Doc-Satz nach dem Wortlaut („soweit in Z 3 nichts anderes bestimmt ist“). |
| K4-5 | Kopf: seit 1. Juli 2023 ist auf EVI zu veröffentlichen (§ 6 Abs 1, § 12 Abs 2 WZEVI-Gesetz). |
| K4-6 | Art der Fundseite: „Verweis auf das falsche Ziel“. In `site/befunde.md` stand der Ausdruck nicht. |

Geänderte Signaturen (noch nicht auf `main`, daher keine Zeile in `CORRECTIONS.md`): `auszahlungsInfo`, `kontoWegErfuellt`,
`abs3ElektronischZulaessig`, `haftungCent` (Bedeutung des dritten Werts), `Konto`, `gesamtZufuehrungCent`,
`aufloesbarCent`, `htmZulaessig`, `zuordnungNachAbs5Moeglich` (früher `zaehltAlsEuro`), `aufforderungRechtzeitig`,
`teilnehmerzahlReicht`, `kurssicherungZulaessig`, `vorlaeufigeVerwaltungAnzuordnen`. Neu: `kostenersatzRechtzeitig`,
`inAufforderungsfrist`, `tageMoeglich`, `staatUndBeteiligterZusammenzurechnen`, `zufuehrungBisCent`, `festeLaufzeit`.
Die Fristen-Seite blieb unverändert (keine Frist für Leserinnen und Leser neu oder geändert).

**Mutation** (nur geänderte und neue Definitionen, `-j 1`): siehe Paketbericht. **Offen:** die Neufassungen ab 2028 (§§ 27b,
27c, 28 bis 32, 33a, 35 bis 45a) sind nicht modelliert; die Bedingungen an Immobilienfonds (§ 30 Abs 2 Z 6) werden nicht
geprüft; ob die zusätzliche Zuführung bei beiden Wahlrechten doppelt anfällt, ist eine Lesart. Ohne Gate und Vollbau.
