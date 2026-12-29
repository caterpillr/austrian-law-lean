# Review: ZPO, JN, EO Anti-SLAPP-Novelle (Commit 601e8c8f8)

**K1: 0 · K2: 4 · K3: 1 · K4: 6**

Kein Fund ergibt eine falsche Frist oder einen falschen Betrag im Kern. Vor dem Merge sollten K2-1, K2-2, K2-4, K4-1 und K4-3 behoben werden (jeweils klein). Inoffiziell, keine Rechtsauskunft.

## K2 (unehrlicher Typ, Umkehrschluss)

**K2-1 `ZPO/AntiSlapp.lean:186` `beiziehung73c`: `ausgeschlossen`, wo § 73c schweigt.**
§ 73c Abs 1: „Stellt der Beklagte einen Antrag …, so kann er … beiziehen“ (kein „nur“). Ohne Antrag, bei früherer Klage und bei `aufgabe = nein` folgt daraus kein Verbot. § 174 Abs 1 ZPO: „Wird die Öffentlichkeit ausgeschlossen, so kann jede Partei verlangen, dass außer ihrem Bevollmächtigten drei Personen ihres Vertrauens die Anwesenheit bei der Verhandlung gestattet werde.“ Eine öffentliche Verhandlung steht ohnehin offen.
Vorschlag: in allen drei Fällen `nichtGeregelt`; Sätze `unterstuetzung_beispiele` und Docstring anpassen.

**K2-2 `ZPO/AntiSlappUrteil.lean:193, 169, 173`: `besteht` aus einer nur notwendigen Bedingung.**
`veroeffentlichungsPflichtMedium true false = .besteht`: Danach müsste ein Medienunternehmer jedes rechtskräftige Urteil veröffentlichen. § 422 Abs 4: „Die Veröffentlichung auf Grund eines rechtskräftigen Urteils … ist vom Medienunternehmer ohne unnötigen Aufschub vorzunehmen.“ Gemeint ist die Veröffentlichung, zu der der Titel nach Abs 1 befugt.
`kostenfestsetzungPflicht true` und `vorauszahlungAuftragbar true` ergeben `besteht` ohne zugesprochene Befugnis.
Vorschlag: Eingabe `befugnisZugesprochen` ergänzen; ohne sie `nichtGeregelt`.

**K2-3 `ZPO/AntiSlappUrteil.lean:124` `entschaedigung408a`: Voraussetzungen des § 408 fehlen.**
§ 408a: „… einen Entschädigungsbetrag nach § 408 auch in Verfahren über Klagen auf Ersatz … bestimmen.“ § 408 Abs 1 verlangt: „auf Antrag der siegenden Partei“. Die Funktion gibt ohne Antrag und ohne Obsiegen `besteht`.
Vorschlag: `antragDerSiegenden`, `antragstellerObsiegt` wie in `entschaedigung408`.

**K2-4 `Fragen/AntiSlapp.lean:27` (alte Klage): „nur“.**
„Eine Entschädigung können Sie dann nur verlangen, wenn die Gegenseite offenbar mutwillig prozessiert hat (§ 408 ZPO).“ Die Funktion sagt das nur für § 408; andere Ansprüche (etwa Schadenersatz nach ABGB) sind nicht geprüft. Außerdem fehlen „wenn Sie gewinnen“, „auf Antrag“, „das Gericht kann“.
Vorschlag: „Nach § 408 ZPO kann Ihnen das Gericht dann auf Antrag eine Entschädigung nur bei offenbar mutwilliger Prozessführung zusprechen, wenn Sie gewinnen. Andere Ansprüche sind hier nicht geprüft.“

## K3 (fehlende Prüfung)

**K3-1 `JN/WahlgerichtsstandNetzUndReise.lean:145` `drittstaatsGerichtsstand`.**
§ 92b: „… aufgrund eines missbräuchlichen Verfahrens gegen öffentliche Beteiligung vor dem Gericht eines Drittstaats …“. Eingabe ist nur `verfahrenMissbraeuchlich`; „Drittstaat“ und „gegen öffentliche Beteiligung“ stecken unbenannt darin (nur im Docstring). Mit `ja` für ein österreichisches oder EU-Verfahren kommt `gerichte` heraus.
Vorschlag: eigene Eingaben, oder die Wertung umbenennen und vollständig beschreiben.

## K4 (Text)

**K4-1 `Fragen/AntiSlapp.lean:19` (frühe Abwehr), für Laien.**
(a) „Eine Einrichtung, die solche Beklagten unterstützt, darf Ihnen jemanden zur Seite stellen“ dreht § 73c um: Das Recht hat der Beklagte („so kann er … beiziehen“), und nur mit einem der Anträge.
(b) Bei der Sicherheit fehlt die Voraussetzung „hinreichende Anhaltspunkte“.
(c) Es fehlt der Hinweis, dass die Anträge in die Klagebeantwortung gehören (§ 239 Abs 3) und deren Frist läuft. Wer auf „früh wehren“ vertraut und sie versäumt, riskiert ein Versäumungsurteil.
Vorschlag: „Sie dürfen dann eine Person aus einer solchen Einrichtung beiziehen. Stellen Sie die Anträge in der Klagebeantwortung und halten Sie deren Frist ein.“

**K4-2 `Fragen/AntiSlapp.lean:44` (Veröffentlichung).**
„Ja, wenn Sie das beantragen“: Veröffentlichen dürfen Sie erst, wenn das Gericht die Befugnis zuspricht (§ 422 Abs 1), und nur innerhalb der bestimmten Frist. „Eine solche Klage“ ist ohne die vorige Frage unklar; abgewiesen allein genügt nicht.
Vorschlag: „Ja, wenn die Klage offensichtlich unbegründet oder missbräuchlich war und das Gericht Ihnen auf Antrag die Befugnis zuspricht.“

**K4-3 `JN/WahlgerichtsstandNetzUndReise.lean`: Umnummerierung doppelt ersetzt, jetzt falsche Rechtsgeschichte.**
Der Gesellschaftsgerichtsstand hieß früher § 92b (1983 bis April 2022), dann § 92c, jetzt § 92d.
- Z. 126 f.: „heutigen § 92d, damals als § 92c“ → „damals als § 92b“ (Art XVII § 2 Abs 1 Z 12).
- Z. 181: „die Regel gleicht dem alten § 92c“ → „§ 92b“.
- Einordnungen zu RS0046436 (Z. 38) und RS0046399: „Zum damaligen § 92c“ → „§ 92b“. Die zitierten Sätze selbst sagen „§ 92 b JN“.

**K4-4 Abfrageprotokolle umgeschrieben.**
`JN/WahlgerichtsstandNetzUndReise.lean:33` („§ 92c (6 Treffer), § 92d (0)“) und `ZPO/Urteilsberichtigung419.lean:34` („§ 420 (46 Treffer), § 421 (3 Treffer)“): Abgefragt wurde am 18. und 23. Dezember unter den alten Nummern (§§ 92b, 92c; §§ 423, 424).
Vorschlag: alte Nummern stehen lassen, „(heute § …)“ ergänzen.

**K4-5 `ZPO/AntiSlappUrteil.lean:177` `vorauszahlungsfristEnde`.**
Parameter `auftrag`, „nach dem Auftrag“. § 124: Eine richterliche Frist beginnt, wenn nichts anderes bestimmt ist, „mit Zustellung des die Frist anordnenden Beschlusses“ (oder mit der Verkündung). Wer ab dem Beschlussdatum rechnet, bekommt ein zu frühes Ende.
Vorschlag: Parameter `zustellung`, Docstring anpassen.

**K4-6 `site/beitraege/befunde/ZPO-ASRUN.md`.**
„Die Strafe … ist fest und gibt es nach dem Wortlaut nur mit Urteil“ ist kein Satz. Vorschlag: „… ist fest; nach dem Wortlaut gibt es sie nur mit Urteil.“ Beim ersten Punkt „in der Klagebeantwortung“ ergänzen.

## Schwerpunkte, ohne Fund

- **Zeit:** 23. 12. ausschließlich, 24. 12. ja; § 636 Abs 8 Satz 1 und 2 richtig getrennt (§§ 420, 421, 430, 485 für alle Verfahren); JN § 123 Abs 5 und EO § 507 Abs 1 richtig (Z 4 nach Erlassung des Titels). § 408 rechnet für Altklagen die alte Fassung. Folgefunktionen ohne Tag (Form, Frist, Hemmung, Vollzug, Unterstützungsfolgen, § 262 Abs 2) hängen an den datierten Funktionen.
- **§ 485:** Der nicht durchführbare Änderungsbefehl ist als Novellenfund mit zwei Lesarten ehrlich behandelt. Offen bleibt laut Bericht die Frage Issue und Seite unter `site/fehler/`.
- **Fremdverweise:** In den anderen zwischengespeicherten Gesamtfassungen fand eine Mustersuche keine Verweise auf ZPO §§ 423/424 oder JN §§ 92b/92c. AußStrG § 41 verweist ohne Nummern. Alte Nummern in Rechtssatz-Zitaten sind richtig stehen geblieben.
- **`DiagrammVerweise`:** Aussage `(… ).Nodup` unverändert, nur der Beweis ist anders.
- **Fristen-Zeile:** 4 Wochen, § 126 Abs 2; § 222 greift für diesen Antrag nicht.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `inKraftASRUN`, `neuesRecht` | ZPO § 636 Abs 8 | stimmt |
| `strategischeKlage`, `oeffentlicheBeteiligung`, `offensichtlichUnbegruendet`, `missbraeuchlich` | Art 4 § 1 | stimmt (zwei Lesarten) |
| `sicherheitsleistung62a`, `eile62a` | § 62a | stimmt |
| `beiziehung73c` | § 73c Abs 1 | K2-1 |
| `stellungAlsVertrauensperson`, `begleitungErlaubt`, `verstaendigungPflicht`, `kostenersatzUnterstuetzung` | § 73c Abs 2, 3 | stimmt |
| `fruehabweisung` | § 239 Abs 3 Z 1a | stimmt (Stattgabe stützt sich auf ErläutRV) |
| `anhoerungDesKlaegers`, `eile262`, `abgesondertesRechtsmittel262` | § 262 | stimmt |
| `entschaedigung408`, `vertretungskostenAnteil` | § 408 Abs 1, 1a | stimmt |
| `entschaedigung408a` | § 408a | K2-3 |
| `veroeffentlichungsbefugnis`, `…antragEnde`, `…Rechtzeitig`, `formEntscheidung422` | § 422 Abs 1, 2 | stimmt |
| `kostenfestsetzungPflicht`, `vorauszahlungAuftragbar`, `veroeffentlichungsPflichtMedium` | § 422 Abs 3, 4 | K2-2 |
| `vorauszahlungsfristEnde` | § 422 Abs 3, § 124 | K4-5 |
| `fristGehemmt422`, `mehrbetrag` | § 422 Abs 3 | stimmt |
| `geldstrafePflicht`, `geldstrafeHoehe423`, Zufluss, Vollzug | § 423 | stimmt (kein Höchstbetrag, § 220 nur Abs 2 und 4) |
| `dientDerBeantwortung` | § 239 Abs 3 | stimmt |
| `drittstaatsGerichtsstand` | JN § 92b | K3-1 |
| `abs4Gesperrt` | JN § 104 Abs 4 | stimmt |
| `z4_408`, `versagung408` | EO § 408, § 507 | stimmt |
| `prozent480`, `anteil480`, `daneben480` | EO § 480 | stimmt |
| `aussetzungNachASRUN` | § 485 | stimmt (Lesarten) |

## Werkzeuge

`stellen.py`: 0 Fehler, 218 Warnungen. `zitate.py --offline`: 4 nicht gefunden (Aenderungen, Kuechenkauf, Verfahrensgang; laut Bericht des Pakets schon vorher), 21 Dokumente ohne Zwischenspeicher. `hinweise.py` (neue Module): 0. `kernlogik.py`: 0 harte Verstöße. `vorpruefung.py`: 21 Hinweise, keiner als eigener Fund. Doppelte Satznamen nur über Namensräume hinweg.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate. `.svg`, `stand/`, `site/gesetze/*.json` und `site/module.md` nicht inhaltlich geprüft. ErläutRV und Richtlinie nicht gelesen (Aussagen darüber ungeprüft). Keine Rechtsprechungssuche.
