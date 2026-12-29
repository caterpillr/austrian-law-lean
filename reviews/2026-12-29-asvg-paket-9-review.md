# Review ASVG Paket 9 (§§ 241 bis 261c), Zweig `asvg-9`

**Befunde: K1 5 · K2 5 · K3 6 · K4 5.** Empfehlung: nicht mergen, bevor die K1-Funde behoben sind. Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis, falsche Entwarnung

### 1. Späte Ehe: Frage und Befund sagen unter 35 „unbefristet“
`Fragen/InvaliditaetWitwenpension.lean:68` (`frage_spaete_heirat`), `site/befunde.md:1395`.
Text: „Unbefristet ist sie etwa nach drei Ehejahren bei höchstens 20 Jahren Altersunterschied …“; Befund: „… braucht es … drei, fünf oder zehn Ehejahre oder ein Kind, damit die Pension unbefristet ist“.
§ 258 Abs 2 Z 1: „wenn der überlebende Ehegatte bei Eintritt des Versicherungsfalles des Todes … das 35. Lebensjahr noch nicht vollendet hat, es wäre denn, daß die Ehe mindestens zehn Jahre gedauert hat“. Z 2 (3/5/10 Jahre) gilt erst ab 35.
Beispiel: 30-jährige Witwe, Ehemann bei der Heirat in Pension, 19 Jahre Altersunterschied, 3 Ehejahre, kein Kind: `befristet` = ja, die Frage sagt unbefristet.
Vorschlag: „Sind Sie beim Tod unter 35, braucht es zehn Ehejahre. Ab 35 …“, dazu ein Beispiel im Satz.

### 2. `anteilspension` kürzt auch unter der Geringfügigkeitsgrenze
`ASVG/Invaliditaetspension254.lean:177` und `:192` (`asvg_anteilspension_deckel`).
§ 254 Abs 6: „ein Erwerbseinkommen …, das den Betrag gemäß § 5 Abs. 2 übersteigt, so wandelt sich der Anspruch … in einen Anspruch auf Anteilspension.“
`anteilspension` prüft das nicht (`istAnteilspension` ist getrennt und wird nicht verwendet). Der Satz behauptet `anteilspension 2026 400000 100 = some 39990000`: bei 1 € Erwerbseinkommen werde die Pension gekürzt. Richtig ist die volle Pension.
Vorschlag: Grenze nach § 5 Abs 2 in die Funktion (bis zur Grenze volle Pension), Beispiel mit 1 € und mit Grenze ± 1 Cent.

### 3. „Darf ich neben der Invaliditätspension arbeiten? Ja.“
`Fragen/InvaliditaetWitwenpension.lean:51`.
§ 86 Abs 3 Z 2 Satz 3: „Für den Anfall einer Pension aus den Versicherungsfällen der geminderten Arbeitsfähigkeit ist zusätzlich die Aufgabe oder Karenzierung der Tätigkeit, auf Grund welcher der (die) Versicherte als invalid … gilt, erforderlich, es sei denn, der (die) Versicherte bezieht ein Pflegegeld ab Stufe 3 …“.
Wer die bisherige Arbeit weitermacht, bekommt die Pension gar nicht. § 86 ist im Modell nicht erfasst, `anspruch` und der Modulkopf nennen die Bedingung nicht. (Bei der Weitergewährung gilt nach OGH RS0127739 stattdessen § 254 Abs 6.)
Vorschlag: Bedingung in die Antwort („Die Arbeit, wegen der Sie als invalid gelten, müssen Sie zuvor aufgeben oder karenzieren; Ausnahme Pflegegeld ab Stufe 3“), im Modul als Annahme oder Anfallsvoraussetzung.

### 4. `erlischt`: unbefristete Witwenpension erlösche bei Wiederheirat nicht
`ASVG/Witwenpension258.lean:227` (`asvg_erlischt_bei_heirat`: `erlischt false true = false`).
§ 100 Abs 1 lit b: Der Anspruch erlischt ohne weiteres Verfahren „mit der Verheiratung oder mit der Begründung einer eingetragenen Partnerschaft der renten(pensions)berechtigten Witwe …“. § 258 Abs 2 sagt das für die befristete Pension eigens, verneint es aber für die übrigen nicht (Umkehrschluss). § 265 gibt dann die Abfertigung (steht richtig auf `site/meldepflichten.md`).
Vorschlag: bei nicht befristeter Pension `offen` oder § 100 mitrechnen; auch die eingetragene Partnerschaft nennen.

### 5. Weitergewährung ohne „voraussichtlich dauerhaft“
`Fragen/InvaliditaetWitwenpension.lean:85`.
§ 258 Abs 2 Schlussteil: „in sinngemäßer Anwendung der §§ 254 Abs. 1 Z 1 und 255 Abs. 3 als invalid“. § 254 Abs 1 Z 1 verlangt „voraussichtlich dauerhaft“.
Antwort: „Ja, wenn Sie dann wie eine invalide Person nach § 255 Abs 3 ASVG anzusehen sind.“ Vorübergehende Invalidität reicht nicht.
Vorschlag: „… und das voraussichtlich dauerhaft“.

## K2: unehrlicher Typ, Umkehrschluss

1. `Invaliditaetspension254.lean:265` `zumutbar`: § 253e Abs 4 Satz 1 „nur dann zumutbar, wenn …“ ist notwendig; Satz 2 und 3 sind Verbote. Aus Berücksichtigung und zwei nicht greifenden Verboten folgt kein `ja` (PAKET § 3). Ergebnis dann `offen` oder Wertung `zumutbar` als Eingabe. Gleiches Muster bei `geeigneteMassnahme` (`:252`, „nur solche, durch die …“; die Zumutbarkeit fehlt dort).
2. `Invaliditaetspension254.lean:237` `beruflicheRehabilitation`: Bei erfüllten Voraussetzungen (Satz 1) und `monateNachAbs2 = false`, `ersatzweg = false` kommt `offen`. Satz 2 („Der Anspruch besteht auch dann …“) erweitert nur; wer etwa ohne Berufsschutz nach § 255 Abs 3 die Voraussetzungen erfüllt, braucht keine Monate. Die Monate gehören in die Bewertung der Voraussetzungen oder nur dorthin, wo Berufsschutz die Invalidität trägt.
3. `Bemessungsgrundlage242.lean:235` `beitragsgrundlageFestzustellen`: gibt nur die verneinte Eingabe zurück und trägt `@key p243/abs2` (PAKET § 3).
4. `Bemessungsgrundlage242.lean:243` `berichtigen`: „wesentlichen Irrtums“, „offenkundigen Versehens“ sind unbestimmte Begriffe und stehen als `Bool`; Wertung verwenden.
5. `Witwenpension258.lean:86` `grundanspruch`: `false` für jede nicht „verheiratete“ Person, also auch für eingetragene Partner (§ 259 wendet § 258 sinngemäß an) und Geschiedene (§ 258 Abs 4). Parameter so fassen, dass Partner mitzählen, und den Docstring auf Abs 1 begrenzen oder `offen` geben.

## K3: fehlende Prüfung, Umfang

1. `erhoehung`, `erhoehteLeistung` ohne Stichtag: Die Fassung von § 261c am 1. 6. 2023 nennt 4,2 % und höchstens 91,76 %; 5,1 % und 94,28 % stehen erst in der Fassung ab 2024 (`NOR40259024`). Für ältere Stichtage `offen`. Übergangsrecht nicht geprüft.
2. §§ 261, 261c ohne Jahrgang: APG § 1 Abs 3 wendet das APG nur auf vor 1955 Geborene nicht an (bis auf Ausnahmen). Für ab 1955 Geborene gelten Abschlag und Aufschubbonus des APG (§ 5 Abs 4: 0,425 % je Monat, höchstens 15,3 %). `erhoehung 60 0` liefert 25,5 %. Der Kopf („§ 261 ist vor allem für die älteren Jahrgänge …“) ist zu schwach; zu § 261c fehlt jeder Hinweis. Die Fragen nennen keine Pensionshöhe (geprüft).
3. § 258: Eine Datumsweiche gibt es nur für das gemeinsame Kind (20. 7. 2024). `befristet` antwortet für jedes Todesjahr; seit wann die 30-Monats-Befristung gilt, ist im Modul nicht belegt (nicht geprüft).
4. § 607 Abs 15 (Stichtage 2004 bis 2008): Die Ersatzpunkte werden gerechnet, die dort anschließende Grenze von 80 % (mit Ausnahme bei mehr als 45 Versicherungsjahren) weder gerechnet noch genannt.
5. **Umfang.** § 247 fehlt tatsächlich: Antrag auf Feststellung der Versicherungszeiten (Abs 1) und der Schwerarbeitszeiten, frühestens zehn Jahre vor dem Anfallsalter (Abs 2). Geltend, für Versicherte wichtig, nirgends mit Stellen-Tag (nur in einem Diagramm zitiert), und `berichtigen` (§ 247a) setzt ihn voraus: gehört ins Paket. § 259 (ein Satz, in `Meldepflichten` zitiert, ohne Tag) gehört ins Paket (siehe K2.5). § 253 Abs 1 liegt in `APG/Pension` ohne Tag: Tag nachtragen. Außerdem im Bericht nicht genannt: § 260 (Waisenpension) ohne Stellen-Tag, in `ASVG/Kindeseigenschaft` nur zitiert.
6. Übersichtsseiten, fehlende Zeilen:
   * Witwen-/Witwerpension binnen sechs Monaten beantragen, sonst erst ab Antrag (§ 86 Abs 3 Z 1), Fristen.
   * Pension (auch Invaliditätspension) binnen einem Monat nach Erfüllung der Voraussetzungen beantragen, sonst erst ab Stichtag (§ 86 Abs 3 Z 2), Fristen.
   * Schwerarbeitszeiten feststellen lassen, frühestens zehn Jahre vor dem Anfallsalter (§ 247 Abs 2), Altersgrenzen.

   Die ergänzten Beträge 2026/2027 stimmen (BGBl. II Nr. 386/2026 Z 47 bis 49: 1 654,39 / 2 481,69 / 3 308,79 €); sie stehen nur in `grenzen`, die Übersicht liest sie von dort, kein zweiter Wert. Die Geringfügigkeitsgrenze wird in Tests aus `Pflichtversicherung` genommen.

## K4: Text

1. `frage_ohne_beruf`: „nie einen Beruf erlernt“ → Entgelthälfte. Auch angelernte Berufe geben Berufsschutz (§ 255 Abs 1, 2); der 60er-Schutz (Abs 4) fehlt.
2. `frage_erlernter_beruf`: kein Hinweis, dass für Angestellte § 273 (Berufsunfähigkeit) gilt.
3. `frage_geschieden_witwenpension`: „Es genügt ein Urteil, ein Vergleich oder ein Vertrag …“ sagt eine hinreichende Bedingung zu; Wartezeit, Befristung nach Abs 2 und die Befristung des Unterhalts (RS0117014) bleiben unerwähnt. Besser „Als Titel zählen …“.
4. `site/altersgrenzen.md:245`: „(nicht zum Beispiel, wenn …)“ ist schwer lesbar; die Weitergewährung bei Invalidität fehlt. Vorschlag: „Ausnahmen gibt es etwa, wenn in der Ehe ein Kind geboren wurde.“
5. `site/befunde.md` (Rehabilitation): „Für Ältere gilt das Recht vom 31. Dezember 2013 weiter“ gilt nach § 669 Abs 5 nur für die dort genannten Bestimmungen („Für Ältere gelten dazu noch die alten Regeln“).

## § 253e Abs 4 (Schwerpunkt 6)
Das `ja` ist nicht gedeckt, siehe K2.1.

## Rechtsprechung
Geprüft: drei Rechtssatzsuchen (§ 255 Abs 4: 41 Treffer; § 254 Abs 6: 5; § 258 Abs 4 mit Zusatzwörtern: 0) und fünf Dokumente. Im Modul fehlen:
* OGH RS0125929: Bei parallelen Tätigkeiten ist für die „eine Tätigkeit“ die Gesamttätigkeit maßgeblich (betrifft `ausgeuebt`).
* OGH RS0100022: Verweisung im Rahmen von § 255 Abs 4 ist zumutbar, wenn die Verweisungstätigkeit schon als Teiltätigkeit ausgeübt wurde und das Umfeld ähnlich ist (zu Abs 4 Satz 2; zur Fassung BGBl. I 2000/43, Fortgeltung belegen).
* OGH RS0127739: Anfallshemmung nach § 86 Abs 3 Z 2 gilt bei Weitergewährung nicht (§ 254 Abs 6), siehe K1.3.

Die im Modul zitierten Entscheidungen wurden nicht einzeln nachgelesen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ausbildungsEnde` | § 255 Abs 2a | stimmt (Lesart benannt) |
| `gefordert` | § 255 Abs 2 S 2, 3 | stimmt; Aufrunden („zumindest in der Hälfte“) richtig, Grenze 180 richtig |
| `rahmenMonate` | § 255 Abs 2 S 4 | stimmt |
| `berufsschutz` | § 255 Abs 1, 2 | stimmt |
| `haertefall`, `geringstesProfil` | Abs 3a, 3b | stimmt (vier Voraussetzungen, 12/360/240) |
| `invalid`, `nachBeruf` | Abs 1, 3, 3a, 4, 6, 7 | stimmt |
| `taetigkeitsschutz`, `rahmen4`, `taetigkeitsMonate`, `schutzalter` | Abs 4, § 666 Abs 4 | stimmt (120 in 180, Krankengeld höchstens 24) |
| `zumutbarNachUmschulung`, `nachRehabilitation`, `schonBeiEintritt` | Abs 5 bis 7 | stimmt |
| `feststellungsantrag` | § 255a | stimmt |
| `anspruch`, `nachRehabilitation` | § 254 Abs 1, 3, 4 | stimmt; Anfall (§ 86) nicht genannt, K1.3 |
| `anrechnung`, `stufenbetrag` | § 254 Abs 7 | Stufen, 30/40/50, Grenzen stimmen |
| `anteilspension` | Abs 6, 7 | Abweichung, K1.2 |
| `neufeststellung` | Abs 8 | stimmt |
| `monateFuerRehabilitation` | § 253e Abs 1 | stimmt |
| `beruflicheRehabilitation`, `geeigneteMassnahme`, `zumutbar` | § 253e | Abweichung, K2.1, K2.2 |
| `medizinischeRehabilitation` | § 253f | stimmt im Kern (6 Monate, Bescheid, notwendig) |
| `wartezeitGilt` | § 257 | stimmt |
| `fallJung`, `fallPensionistenehe`, `fallSpaeteEhe`, `ausnahme`, `befristet` | § 258 Abs 2, 3 | stimmt |
| `befristungsende`, `weitergewaehrung` | § 258 Abs 2 | stimmt (30 Monate, drei Monate) |
| `erlischt` | Abs 2 S 2 | Abweichung beim `false`, K1.4 |
| `geschiedenAnspruch` | § 258 Abs 4 | stimmt |
| `punkteJeJahr`, `steigerungspunkte`, `zurechnungsmonate`, `verminderung`, `mitDeckel60` | § 261, § 607 Abs 15 | stimmt; K3.2, K3.4 |
| `aufschubAnspruch`, `erhoehung`, `erhoehteLeistung` | § 261c | geltende Fassung stimmt; K3.1, K3.2 |
| `alterSteigerungsbetrag` bis `besondererBetragAb` | §§ 248 bis 248c | stimmt |
| `bemessungsgrundlage`, `jahresgrundlageStichtagsjahr`, `gesamtgrundlage` | §§ 241, 242 | stimmt; `jahresgrundlageStichtagsjahr` setzt voraus, dass der Vormonat Beitragsmonat ist (nicht geprüft in der Funktion) |

## Werkzeuge
`stellen.py --streng` (fünf Module): 98/98, 269/269, 0 Fehler, 0 Warnungen. `stellen.py` gesamt: 0 Fehler (204 Warnungen). `hinweise.py`: 0 Fehler. `zitate.py --offline`: OK. `kernlogik.py`: 0 harte Verstöße. Doppelte Sätze: keine Meldung. Vorprüfung weggelassen (Auftrag).

## Nicht geprüft
Kein Bau, keine Mutation, kein Gate. §§ 243 bis 246, 249 bis 251a und die Gründe der 120 `@nicht-modelliert`-Zeilen nur überflogen oder nicht gelesen. Hashes in `stand/` nicht nachgerechnet (nur Zugänge im Diff). Tests der Übersichtsseiten nicht ausgeführt. VwGH, VfGH nicht abgefragt.
