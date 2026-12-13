# Semantische Gegenprüfung: Paket Privatschulgesetz (PrivSchG)

Geprüfte Dateien:
- `AustrianLawLean/PrivSchG/Schulerhalter.lean`
- `AustrianLawLean/PrivSchG/Errichtung.lean`
- `AustrianLawLean/PrivSchG/Oeffentlichkeitsrecht.lean`
- `AustrianLawLean/PrivSchG/Novelle2027.lean`
- `AustrianLawLean/Fragen/Privatschule.lean`
- `AustrianLawLean/Faelle/Privatschulgruendung.lean`
- Begleitänderungen in `site/befunde.md`, `site/module.md` und `stand.json`

Abgleich gegen die gespeicherten RIS-Normtexte (`sources/NOR*.txt`, Stichtag 13. 12. 2026 bzw. 1. 1. 2027 für die Novelle BGBl. I Nr. 31/2026).

---

## Überblick zu den Prüfpunkten 1–6

1. **Zahlen und Grenzen:** Alle modellierten Zahlen und Grenzen (drei Monate, zwei Monate, sechs Monate, 2 180 Euro = 218 000 Cent, vier Wochen = 28 Tage, Sprachniveau C 1, 1. 9. 2027 inkl./exkl., zehn Jahre und drei Prüfungen, übliche Klassenschülerzahl, Schuljahresende, 1. 1. 2027) sind im Lean-Code korrekt als `≤` bzw. `<` übersetzt und beidseitig durch Grenzsätze abgesichert. Ausnahme: Die in `Errichtung.lean` zitierte Einmonatsfrist des § 5 Abs 6 ist gar nicht modelliert (Fund 8), und in `Fragen/Privatschule.lean` ist die Richtung der Dreimonatsfrist in der Antwort verdreht (Fund 1).
2. **Lesarten:** Die Vorwärtsrechnung in `Errichtung.anzeigeRechtzeitig` ist sauber als Lesart (1) gekennzeichnet, allerdings ist die Rückwärtsrechnung bei „vor der beabsichtigten Eröffnung“ näherliegend (Fund 11). Bei `Schulerhalter.sprachpflichtEntfaellt` führt die Modellierung von „nicht auf … oder nicht auf …“ zu einem sachlichen Fehler bei Regelschulen (Fund 5). Bei `lehrpersonGeeignet` ist die Nichtübernahme der Schulausnahme systematisch durch § 5 Abs 5 lit b Z 2 sogar gestützt, aber `personNachAuslBV` und die Schulvoraussetzung der Nachsicht fehlen (Fund 6). Die `none`-Lücke in `Schulerhalter.berechtigung` überdeckt feststehendes `.nein` (Fund 2). Zu § 7 Abs 2 Satz 2 („kann sie eröffnet werden“) besteht ein ungelöster Widerspruch zwischen `Errichtung.lean` und `frage_behoerde_schweigt` (Fund 4).
3. **Ehrliche Ergebnistypen:** Grundsätzlich sauber über `Wertung` (Kleene-Logik) und `Option Wertung` gelöst; Ausnahmen sind `Schulerhalter.berechtigung` (`none` schlägt `.nein`, Fund 2) und `Errichtung.lage` (Eröffnung vor Anzeige ergibt `.fristLaeuft`, Fund 3). Bei `erfuelltLitAEroeffnung` ist `false` für `.fristLaeuft` wegen des strafrechtlichen Wortlauts des § 24 Abs 1 lit a und der ausdrücklichen Erklärung vertretbar.
4. **Befunde/Fragen ↔ Beweise:** Überwiegend konsistent; Abweichungen betreffen Funde 1, 4, 9, 11, 12 und 13.
5. **Wortlaute, Dokumentnummern und Fassungsdaten:** Sämtliche zitierten Gesetzestexte, Dokumentnummern (`NOR12118583`, `NOR12118585`, `NOR40277607`, `NOR12118588`, `NOR12118589`, `NOR12118592`, `NOR40273748`, `NOR12118594`, `NOR40197041`, `NOR12118596`, `NOR12118597`, `NOR12118598`, `NOR12118599`, `NOR40212210`, `NOR40277605`, `NOR40277606`, `NOR40277608`, `NOR40277609`, `NOR40277613`, `NOR40277614`, `NOR40277616`, `NOR40277618`, `NOR40277620`, `NOR40277621`, `NOR40277622`) und Geltungsdaten stimmen wörtlich mit den gespeicherten RIS-Texten überein.
6. **Inkrafttreten der Novelle BGBl. I Nr. 31/2026 (1. 1. 2027):** In allen vier Moduldateien (`Schulerhalter.lean`, `Errichtung.lean`, `Oeffentlichkeitsrecht.lean`, `Novelle2027.lean`) und in `site/befunde.md` klar gekennzeichnet (inkl. der Ausnahme § 27b Abs 7 seit 20. 5. 2026). In `Faelle/Privatschulgruendung.lean` und `Fragen/Privatschule.lean` steht „ab 1. Jänner 2027“, aber kein ausdrücklicher Hinweis, dass die Novelle am 13. 12. 2026 noch nicht in Kraft ist (siehe Fund 12).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

### Fund 1: Verdrehte Fristrichtung („spätestens“ statt „frühestens“) in `frage_anzeige_drei_monate`
- **Datei:** `AustrianLawLean/Fragen/Privatschule.lean`, Z. 47–54
- **Deklaration:** `frage_anzeige_drei_monate`
- **Klasse:** 1
- **Behauptung im Docstring (Z. 49–51):** „Nach § 7 Abs 1 PrivSchG (bis 31. 12. 2026) ist sie ‚mindestens drei Monate vor der beabsichtigten Eröffnung‘ einzubringen, hier also **spätestens** für eine Eröffnung am 15. Juni 2026 (Lesart: Monatsfrist vorwärts von der Anzeige).“
- **Tatsächliche Aussage im Lean-Code:** `anzeigeRechtzeitig` prüft `Datum.le (anzeige.plusMonate 3) beabsichtigteEroeffnung`. Bei Anzeige am 15. 3. 2026 darf die Eröffnung **frühestens** am 15. 6. 2026 stattfinden, nicht *spätestens*. „Spätestens“ dreht die Ungleichung genau um (vgl. dagegen korrekt in Z. 74: „frühestens am 1. September 2027“).
- **Gegenbeispiel:** Eine Eröffnung am 14. 9. 2026 liegt nach dem 15. 6. 2026 und ist rechtzeitig (`anzeigeRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 9, 14⟩ = true`), während der 14. 6. 2026 vor dem 15. 6. 2026 liegt und verspätet ist (`false`).

---

## Klasse 2 — Direkte sachliche Widersprüche

### Fund 2: `none` schlägt feststehendes `.nein` und vermengt Handlungsfähigkeit mit Staatsbürgerschaft in `Schulerhalter.berechtigung`
- **Datei:** `AustrianLawLean/PrivSchG/Schulerhalter.lean`, Z. 70–73, 84–90, 131–134, 156–157, 173–178, 233–238
- **Deklarationen:** `Schulerhalter.geregelt`, `berechtigung`, `inlaendische_jp_ohne_lit_a_organe_ungeregelt`
- **Klasse:** 2
- **Behauptung / Modell:** `berechtigung` prüft zuerst `if s.geregelt then ... else none`, wobei `geregelt` für jede inländische juristische Person mit `handlungsfaehigOderOrganeLitA = false` auf `false` geht.
- **Tatsächliche Wirkung / Widerspruch:**
  1. **Feststehendes wird von `none` überdeckt:** Selbst wenn `verlaesslich = .nein` oder `keineNachteile = .nein` feststeht, liefert `berechtigung` bei `handlungsfaehigOderOrganeLitA = false` weiterhin `none` statt `some .nein`, obwohl nach keiner Lesart des § 4 Abs 1 oder Abs 2 eine Berechtigung bestehen kann, wenn die Organe nicht sittlich verlässlich sind oder nachteilige Auswirkungen zu erwarten sind.
  2. **Vermengung zweier Merkmale:** `handlungsfaehigOderOrganeLitA` fasst Staatsbürgerschaft und volle Handlungsfähigkeit der Organe in einem `Bool` zusammen. Fehlt einem Organ die volle Handlungsfähigkeit, ist das nach § 4 Abs 1 lit c ein klarer Ausschlussgrund (`some .nein`, wie bei `.staatsbuerger`), keine Wortlautlücke. Auch bei fehlender Staatsbürgerschaft eines Organs ist die näherliegende Wortlautlesart des § 4 Abs 1 lit c schlicht `some .nein` (nicht berechtigt nach Abs 1; Abs 2 erfasst nur ausländische juristische Personen).
  3. **Kennzeichnung:** Die `none`-Lesart fehlt im Abschnitt `**Lesarten:**` (Z. 84–90) und steht nur in Klammern im Befund (Z. 73).
- **Gegenbeispiel:** `berechtigung (Schulerhalter.mk' .inlaendischeJP false false true false .nein .nein) = none` statt `some .nein`.

### Fund 3: Eröffnung vor Einbringung der Anzeige wird in `Errichtung.lage` als `.fristLaeuft` und straflos ausgegeben
- **Datei:** `AustrianLawLean/PrivSchG/Errichtung.lean`, Z. 135–151
- **Deklarationen:** `lage`, `erfuelltLitAEroeffnung`
- **Klasse:** 2
- **Behauptung / Modell:** `lage (some a) none stichtag` gibt `.fristLaeuft` zurück, sobald `Datum.le stichtag (untersagungsfristEnde a)` gilt; `erfuelltLitAEroeffnung` gibt dafür `false` zurück.
- **Tatsächliche Wirkung / Widerspruch:** Es fehlt die Prüfung `Datum.le a stichtag`. Wird die Schule eröffnet, *bevor* die Anzeige eingebracht wurde (`stichtag < a`), klassifiziert `lage` den Fall als `.fristLaeuft` statt `.ohneAnzeige`, und `erfuelltLitAEroeffnung` verneint § 24 Abs 1 lit a („ohne Anzeige … eröffnet“), obwohl am Eröffnungstag keine Anzeige vorlag.
- **Gegenbeispiel:** `lage (some ⟨2026, 3, 15⟩) none ⟨2026, 3, 1⟩ = .fristLaeuft` und `erfuelltLitAEroeffnung (lage (some ⟨2026, 3, 15⟩) none ⟨2026, 3, 1⟩) = false`.

### Fund 4: Ungeklärter Widerspruch zwischen Dreimonatsfrist (§ 7 Abs 1) und „kann sie eröffnet werden“ (§ 7 Abs 2 Satz 2)
- **Dateien:** `AustrianLawLean/PrivSchG/Errichtung.lean`, Z. 104–106, 135–145, 164–166; `AustrianLawLean/Fragen/Privatschule.lean`, Z. 57–66; `AustrianLawLean/Faelle/Privatschulgruendung.lean`, Z. 34–35, 82–88
- **Deklarationen:** `fruehesteEroeffnung`, `lage`, `untersagung_vor_fruehester_eroeffnung`, `frage_behoerde_schweigt`, `fall_anzeige`
- **Klasse:** 2
- **Behauptung im Docstring:** `Errichtung.lean` bezeichnet `anzeige + 3 Monate` als den Tag, „ab dem die Eröffnung nach § 7 Abs 1 … liegen darf“ (Z. 104) bzw. „ab dem § 7 Abs 1 die Eröffnung zulässt“ (Z. 165). Zugleich beantwortet `Fragen/Privatschule.lean` (`frage_behoerde_schweigt`, Z. 57–61) die Frage „Darf der Schulerhalter am 16. Mai 2026 eröffnen?“ (bei Anzeige am 15. März 2026) uneingeschränkt mit **„Ja“**, und `Faelle/Privatschulgruendung.lean` (Z. 35) sagt „am 16. Mai ist die Eröffnung möglich“.
- **Tatsächliche Wirkung / Widerspruch:** Zwischen Ablauf der zwei Monate (16. 5. 2026) und Ablauf der drei Monate (15. 6. 2026) besteht eine Spannung zwischen § 7 Abs 1 und § 7 Abs 2 Satz 2. `lage` gibt in diesem Zeitraum `.eroeffnungMoeglich` aus, ohne dies als Lesart zu kennzeichnen oder auf § 7 Abs 1 hinzuweisen — was direkt den eigenen Aussagen in `Errichtung.lean` Z. 104 und 165 widerspricht.
- **Gegenbeispiel:** Für Anzeige `⟨2026, 3, 15⟩` und Eröffnung `⟨2026, 5, 16⟩` gilt zugleich `anzeigeRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 16⟩ = false` und `lage (some ⟨2026, 3, 15⟩) none ⟨2026, 5, 16⟩ = .eroeffnungMoeglich` (mit Antwort „Ja“ in `frage_behoerde_schweigt`).

### Fund 5: Statutschul-Ausnahme in `Schulerhalter.sprachpflichtEntfaellt` schlägt fälschlich auf Regelschulen durch
- **Datei:** `AustrianLawLean/PrivSchG/Schulerhalter.lean`, Z. 84–86, 305–317, 351–356
- **Deklarationen:** `Schule`, `sprachpflichtEntfaellt`
- **Klasse:** 2
- **Behauptung / Modell:** `sprachpflichtEntfaellt` prüft `p.personNachAuslBV || !sch.gesetzlicheSchulartbezeichnung || !sch.schulpflichtErfuellbar || !sch.zielZeugnis || !sch.zielBerechtigungen`.
- **Tatsächliche Wirkung / Widerspruch:**
  1. Nach § 5 Abs 1 Satz 3 gelten die beiden letzten Ausnahmen („nach dem … Organisationsstatut nicht auf … abzielen“) nur für Statutschulen. Bei diesen ist aber `gesetzlicheSchulartbezeichnung = false`, sodass `!sch.gesetzlicheSchulartbezeichnung` ohnehin `true` ist und die beiden Felder dort nie wirken. Bei Schulen *mit* gesetzlich geregelter Schulartbezeichnung (z. B. einer privaten Volksschule oder Mittelschule, die naturgemäß keine Reife-, Diplom- oder Abschlussprüfung anbietet) führt ein wahrheitsgemäßes `zielBerechtigungen = false` hingegen dazu, dass `sprachpflichtEntfaellt` fälschlich `true` liefert; dies wird nur über eine sachlich unnatürliche Eingabekonvention im Docstring von `Schule` (Z. 311, 314–315: „bei Schulen mit gesetzlich geregelter Schulartbezeichnung: `true`“) verdeckt.
  2. Auch inhaltlich ist bei Lesart (1) die Gegenlesart „weder … noch“ (`!zielZeugnis && !zielBerechtigungen`) deutlich näherliegend als `!zielZeugnis || !zielBerechtigungen`, weil eine Schule, die auf ein Zeugnis über eine Schulstufe abzielt, nicht allein mangels Matura/Abschlussprüfung von Deutsch C 1 befreit sein soll.
- **Gegenbeispiel:** Private Volksschule (`⟨true, true, true, false⟩`): `sprachpflichtEntfaellt musterPerson ⟨true, true, true, false⟩ = true`, sodass ein Leiter mit Niveau B 2 an einer privaten Volksschule fälschlich als geeignet gewertet wird.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### Fund 6: `lehrpersonGeeignet` übergeht `personNachAuslBV` und prüft bei `nachsichtSprache` die Schulart nicht
- **Datei:** `AustrianLawLean/PrivSchG/Schulerhalter.lean`, Z. 86–90, 364–368
- **Deklaration:** `lehrpersonGeeignet`
- **Klasse:** 3
- **Sachverhalt:** Die Nichtübernahme der *Schulausnahme* des § 5 Abs 1 Satz 3 auf Lehrpersonen (Lesart (2)) ist systematisch sogar durch § 5 Abs 5 lit b Z 2 gestützt (dort wird für genau diese Schulen eine *Nachsicht* vorgesehen). Jedoch:
  1. **Übersehene Ausnahme `personNachAuslBV`:** § 5 Abs 4 lit a verweist auf Abs 1 lit d (samt der AuslBVO-Ausnahme in Satz 3), und Abs 5 lit b sieht für Personen nach § 1 Z 2 AuslBVO keine Nachsicht vor. `lehrpersonGeeignet` ignoriert `p.personNachAuslBV` kommentarlos; Lesart (2) erwähnt nur die Schulausnahme.
  2. **Fehlende Voraussetzung der Nachsicht (§ 5 Abs 5 lit b):** Nach § 5 Abs 5 lit b kann Nachsicht vom Sprachnachweis nur für Lehrpersonen an Schulen mit Unterrichtssprache „Englisch“ (Z 1) oder an Schulen nach Z 2 (ohne Schulartbezeichnung usw.) erteilt werden. Da `lehrpersonGeeignet` keinen `Schule`-Parameter hat, genügt `nachsichtSprache = true` an jeder Schule.
- **Gegenbeispiel:** `lehrpersonGeeignet { musterPerson with niveau := .b2, personNachAuslBV := true } = .nein`.

### Fund 7: `Novelle2027.fassungAntrag` übersieht die Übergangsausnahme des § 27b Abs 6
- **Datei:** `AustrianLawLean/PrivSchG/Novelle2027.lean`, Z. 210–225
- **Deklarationen:** `fassungAntrag`, `fassung_antrag_grenze`
- **Klasse:** 3
- **Behauptung im Docstring (Z. 210–212, 216):** „Anträge ab dem 1. 1. 2027 unterliegen der neuen Fassung … Antrag am 1. 1. 2027 für 2026/27: neu.“
- **Tatsächliche Rechtslage / Widerspruch:** Nach § 27b Abs 6 (unmittelbar darunter in `altesRechtBisSchuljahresende` modelliert) gelten für Privatschulen, die zumindest im Schuljahr 2026/27 geführt wurden und um das Öffentlichkeitsrecht angesucht haben, bis zum Ende des Schuljahres 2026/27 noch die Bestimmungen der **alten** Fassung. Diese Ausnahme wird in `fassungAntrag` weder berücksichtigt noch im Docstring ausgenommen.
- **Gegenbeispiel:** Antrag auf Öffentlichkeitsrecht am 1. 1. 2027 für das Schuljahr 2026/27 einer 2026/27 geführten Privatschule: `fassungAntrag ⟨2027, 1, 1⟩ 2026 = .neu`, aber `altesRechtBisSchuljahresende true ⟨2027, 1, 1⟩ ⟨2027, 8, 31⟩ = true`.

### Fund 8: § 5 Abs 6 (Einmonatsfrist) wird im Titel, Zitat und Abschnittstitel genannt, aber nicht modelliert
- **Dateien:** `AustrianLawLean/PrivSchG/Errichtung.lean`, Z. 5, 8, 23–24, 239; `site/module.md` (Eintrag zu `PrivSchG/Errichtung.lean`)
- **Deklaration:** Abschnitt `Pflicht zur Untersagung (§ 7 Abs 2, § 5 Abs 6)` / `untersagungsPflicht` (Z. 239–245)
- **Klasse:** 3
- **Sachverhalt:** § 5 Abs 6 PrivSchG („welche die Verwendung des Leiters oder Lehrers innerhalb eines Monats ab dem Einlangen der Anzeige zu untersagen hat“) wird im Dateititel, in der Fassungsangabe, in den Zitaten und in der Abschnittsüberschrift Z. 239 als Bestandteil der Datei aufgeführt. Im gesamten Lean-Code gibt es jedoch weder eine Definition noch einen Grenzsatz für die Einmonatsfrist des § 5 Abs 6 (`untersagungsPflicht` bildet nur § 7 Abs 2 Satz 1 ab), und sie fehlt auch unter `## Nicht modelliert`.

### Fund 9: Docstring von `rechtzeitige_anzeige_keine_laufende_frist` deckt verspätete Untersagung nicht ab
- **Datei:** `AustrianLawLean/PrivSchG/Errichtung.lean`, Z. 174–179
- **Deklaration:** `rechtzeitige_anzeige_keine_laufende_frist`
- **Klasse:** 3
- **Behauptung im Docstring (Z. 174–176):** „Ist die Anzeige nach Abs 1 rechtzeitig und wurde nicht **(rechtzeitig)** untersagt, ist die Lage am beabsichtigten Eröffnungstag `eroeffnungMoeglich`.“
- **Tatsächliche Aussage im Lean-Code:** Das Theorem beweist nur `lage (some a) none b = .eroeffnungMoeglich` (gar keine Untersagung), nicht `lage (some a) (some u) b = .eroeffnungMoeglich` für eine verspätete Untersagung (`untersagungRechtzeitig a u = false`).

---

## Klasse 4 — Kleinere Unschärfen

### Fund 10: Zitierter § 4 Abs 2 Satz 3 (Kulturabkommen) fehlt unter `## Nicht modelliert`
- **Datei:** `AustrianLawLean/PrivSchG/Schulerhalter.lean`, Z. 30, 92–99, 248–254
- **Deklaration:** `zustellungsbevollmaechtigter_noetig` und Abschnitt `## Nicht modelliert`
- **Klasse:** 4
- **Sachverhalt:** § 4 Abs 2 Satz 3 („Durch Staatsverträge (Kulturabkommen) begründete Rechte werden hiedurch nicht berührt.“) wird im Dateikopf zitiert (Z. 30), aber nicht modelliert und in `## Nicht modelliert` (Z. 98 nennt nur Staatsverträge nach § 2a) nicht ausgewiesen.

### Fund 11: `frist_klemmregel` in `## Befunde` ohne Hinweis auf Lesart (1) (Vorwärts- statt Rückwärtsrechnung)
- **Datei:** `AustrianLawLean/PrivSchG/Errichtung.lean`, Z. 60–62, 77–79, 209–213
- **Deklaration:** `frist_klemmregel`, `anzeigeRechtzeitig`
- **Klasse:** 4
- **Sachverhalt:** Lesart (1) (Vorwärtsrechnung ab Anzeige statt Rückwärtsrechnung ab Eröffnungstag) ist im Abschnitt `**Lesarten:**` (Z. 77–79) ehrlich deklariert, aber bei „mindestens drei Monate *vor* der beabsichtigten Eröffnung“ ist die Rückwärtsrechnung die näherliegende Wortlautlesart (z. B. bei Eröffnung am 30. 11. 2026 wäre rückwärts der 30. 8. 2026 die Grenze, sodass eine Anzeige am 31. 8. 2026 verspätet wäre; ebenso bei Eröffnung am 28. 2. 2027 wären der 29. und 30. 11. 2026 rückwärts verspätet, vorwärts wegen Klemmregel noch rechtzeitig). Der Befundpunkt `frist_klemmregel` (Z. 60–62) stellt das Ergebnis (30. 11. 2026) jedoch ohne Hinweis darauf dar, dass diese Klemmregel erst durch Lesart (1) entsteht.

### Fund 12: Mehrere kleinere Unschärfen in `Faelle/Privatschulgruendung.lean` (falscher Lesarten-Verweis, Datum 15. Juni, Normliste, Inkrafttreten)
- **Datei:** `AustrianLawLean/Faelle/Privatschulgruendung.lean`, Z. 31–35, 41–44
- **Deklarationen:** `## Was der Fall zeigt` (`fall_leiterin`, `fall_anzeige`) und `## Verwendete Normen`
- **Klasse:** 4
- **Sachverhalt:**
  1. Z. 32 verweist für den Entfall der Sprachpflicht an `statutSchule` auf „Lesart (1) der Datei `Schulerhalter.lean`“. `statutSchule` ist jedoch `⟨false, true, true, true⟩` (`zielZeugnis = true`, `zielBerechtigungen = true`); der Entfall folgt allein aus `gesetzlicheSchulartbezeichnung = false`, nicht aus Lesart (1).
  2. Z. 34 schreibt „Die Anzeige vom 15. März 2026 liegt vor der Drei-Monats-Grenze (15. Juni) für eine Eröffnung am 14. September 2026“. Drei Monate vor dem 14. September 2026 ist der 14. Juni (nicht der 15. Juni); der 15. Juni ist `fruehesteEroeffnung ⟨2026, 3, 15⟩`.
  3. Z. 43–44 (`## Verwendete Normen`) nennt §§ 8, 16 (alt und neu) und § 29 Abs 16, die im Fall nicht verwendet werden; außerdem fehlt bei `BGBl. I Nr. 31/2026` dort (wie auch in `Fragen/Privatschule.lean` Z. 71–75) der ausdrückliche Hinweis „am 13. 12. 2026 noch nicht in Kraft“ (es steht nur „ab 1. Jänner 2027“).

### Fund 13: Dreimonats-Vergleich in `frage_anzeige_sechs_monate` nicht im Theorem mitbewiesen
- **Datei:** `AustrianLawLean/Fragen/Privatschule.lean`, Z. 71–78
- **Deklaration:** `frage_anzeige_sechs_monate`
- **Klasse:** 4
- **Sachverhalt:** Die Antwort (Z. 75) ergänzt „Nach der bis 31. 12. 2026 geltenden Frist von drei Monaten wäre die Anzeige rechtzeitig gewesen.“ Das zugehörige Theorem `frage_anzeige_sechs_monate` beweist jedoch nur `anzeigeRechtzeitigNeu` für den 1. 7. (`false`) und den 1. 9. (`true`), nicht `Errichtung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = true` (dieser Vergleich steht nur in `Novelle2027.neu_strenger_echt`).

---

Funde: Klasse 1: 1, Klasse 2: 4, Klasse 3: 4, Klasse 4: 4

---

## Erledigung

| Fund | Klasse | Erledigung |
|---|---|---|
| 1 | 1 | Richtig, Docstring von `frage_anzeige_drei_monate` in `Fragen/Privatschule.lean` verdreht „spätestens“; jetzt „nur für eine beabsichtigte Eröffnung frühestens am 15. Juni 2026“. |
| 2 | 2 | Teilweise übernommen: Ist in der Lücke (inländische juristische Person, Organe erfüllen lit a nicht alle) die Verlässlichkeit oder das Fehlen nachteiliger Auswirkungen feststehend verneint, liefert `Schulerhalter.berechtigung` jetzt `some .nein` (Feststehendes schlägt die Lücke; `luecke_nein_schlaegt`, `berechtigung_monoton` neu bewiesen). Die Lesart steht jetzt in der Liste der Lesarten (4) im Kopf. Dass fehlende Staatsbürgerschaft eines Organs „nein“ statt „ungeregelt“ ergibt, ist die näherliegende Lesart, aber nicht belegt; das Modell bleibt bei `none` und nennt die Gegenlesart in Lesart (4). Die zwei Merkmale in einem Feld bleiben (Feldname nennt beides). |
| 3 | 2 | Richtig, `Errichtung.lage` prüft jetzt, ob der Stichtag vor der Anzeige liegt (`ohneAnzeige`); `eroeffnung_vor_anzeige` mit Grenze am Tag der Anzeige. `rechtzeitige_anzeige_keine_laufende_frist` neu bewiesen. |
| 4 | 2 | Richtig als Unklarheit: Docstrings von `fruehesteEroeffnung` und `untersagung_vor_fruehester_eroeffnung` sagen jetzt „frühestes beabsichtigtes Eröffnungsdatum, für das die Anzeige rechtzeitig ist“; Lesart (4) in `Errichtung.lean` nennt die Spannung zwischen § 7 Abs 1 und Abs 2 Satz 2 ausdrücklich; Antwort von `frage_behoerde_schweigt` und Text des Falls tragen denselben Vorbehalt. |
| 5 | 2 | Richtig, die Eingabekonvention war unnatürlich. `Schule` hat die Felder `zielZeugnis` und `zielBerechtigungen` nicht mehr; die dritte Alternative des § 5 Abs 1 Satz 3 ist nicht eigens modelliert, weil Schulen mit Organisationsstatut im Modell keine gesetzlich geregelte Schulartbezeichnung führen (Lesart (1) neu gefasst; „nicht … oder nicht“ wirkt sich dann nicht aus). Eine private Volksschule ohne Matura verliert so die Sprachpflicht nicht mehr. |
| 6 | 3 | Richtig: `lehrpersonGeeignet` hat den Parameter `Schule`; die Nachsicht wirkt nur an Schulen nach § 5 Abs 5 lit b (`nachsichtMoeglich`, neues Feld `unterrichtsspracheEnglisch`); die Ausnahme für `personNachAuslBV` wird bei Lehrpersonen ausdrücklich nicht übernommen (Lesart (2); `lehrperson_ausnahme_nicht_uebertragen` mit vier Fällen). |
| 7 | 3 | Richtig: `fassungAntrag` hat den Parameter `unterAbs6`; Abs 7 gilt für Anträge vor dem 1. 1. 2027, Abs 6 geht danach vor (Lesart (6)); `fassung_antrag_grenze` erweitert. |
| 8 | 3 | Richtig: `verwendungUntersagungRechtzeitig` und `verwendung_untersagung_grenze` (Einmonatsfrist des § 5 Abs 6 mit Klemmregel) ergänzt; die Gründe der Untersagung bleiben unter „Nicht modelliert“. |
| 9 | 3 | Richtig, Docstring auf „nicht untersagt“ verkürzt mit Verweis auf `verspaetete_untersagung_wirkt_nicht`. |
| 10 | 4 | Richtig: § 4 Abs 2 Satz 3 steht jetzt unter „Nicht modelliert“. |
| 11 | 4 | Richtig als Hinweis: Befund `frist_klemmregel` nennt jetzt Lesart (1) und die Rückwärtsrechnung (30. August gegen 31. August) ausdrücklich; die Vorwärtsrechnung bleibt als Lesart, ob rückwärts näherliegt, ist nicht entschieden. |
| 12 | 4 | Richtig: Text des Falls (Lesart-Verweis, 15. Juni/14. September, Normliste, „noch nicht in Kraft“) und der Frage zur Novelle korrigiert. |
| 13 | 4 | Richtig: `frage_anzeige_sechs_monate` beweist jetzt auch die alte Frist (`Errichtung.anzeigeRechtzeitig` mit `true`). |
