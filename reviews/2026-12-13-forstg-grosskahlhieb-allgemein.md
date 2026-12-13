# Semantische Prüfung: `ForstG.WiederbewaldungAllaussagen` und neue Fragen in `Fragen.WasserWald`

Geprüft wurden nach `SKILL.md` (Prüfachse 1: Rechtstext ↔ Lean-Modell; Prüfachse 2: Prosa ↔ Lean-Satz):
* `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean`
* `AustrianLawLean/Fragen/WasserWald.lean` (die drei neuen Fragen `frage_schmaler_streifen`, `frage_drei_hektar`, `frage_hoechstfrist_notlage`, Z. 64–87)

Quellen: § 13 ForstG (`NOR40029310`) und § 82 ForstG (`NOR12132213`).

## Geprüfte Punkte ohne Befund (Zusammenfassung)

* **Ungleichungsrichtungen und Grenzen:** Alle Ungleichungen und inklusiven/exklusiven Schwellen in `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` sind korrekt ausgerichtet:
  * § 13 Abs 2 ForstG: `m ≤ b + 5 + v` (`rechtzeitig_gdw`) und `b + 6 + v ≤ m` (`verspaetet_gdw`).
  * § 82 Abs 2 lit a ForstG („bis zu 50 Meter“, „über eine Länge von 600 Metern hinausgeht“): `b ≤ 50` inklusiv, `600 < l` exklusiv (`grosskahlhieb_schmal`).
  * § 82 Abs 2 lit b ForstG („über 50 Meter“, „ein Ausmaß von 2 ha überschreitet“): `50 < b` exklusiv, `20000 < b * l` exklusiv (`grosskahlhieb_breit`).
  * Monotoniesätze (`rechtzeitig_beginn_mono`, `pflichtig_mono`, `gesichert_mono`, `grosskahlhieb_breite_mono`, `grosskahlhieb_anrechnung_mono`) und Schranken (`grosskahlhieb_kleine_flaeche`, `kein_grosskahlhieb_flaeche_max`) sind in Richtung und Arithmetik korrekt.
* **Zitate und Kennzeichnung von Anwendung/Lesart:** Die Gesetzeszitate zu § 13 Abs 2 und § 82 Abs 2 ForstG im Dateikopf stimmen wörtlich mit den RIS-Quellen überein. Die Kennzeichnung von `Rechteck (Anwendung)` und `Anrechnung (Lesart)` in `## Modellannahmen` sowie bei `grosskahlhieb_breite_mono` und `grosskahlhieb_anrechnung_mono` ist zutreffend (mit der Ausnahme in Fund 3.1).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` — `## Befunde` (Z. 32), `schaden_spaetestens_jahr_plus_10` (Z. 73–78) und `example` (Z. 80–83)
* **Klasse:** 2
* **Behauptung in Prosa:**
  * `## Befunde` (Z. 32): *„Höchstens sieben bzw. zehn Jahre nach dem Entstehungsjahr (`notlage_spaetestens_jahr_plus_7`, `schaden_spaetestens_jahr_plus_10`): Mit zulässiger Verlängerung endet die Frist spätestens im Jahr Y + 7 (Notlage, Abs 5) bzw. Y + 10 (großflächiger Schaden, Abs 6); beide Grenzen werden erreicht.“*
  * `example` (Z. 80): *„Kahlfläche 2026, Notlage: 2033 rechtzeitig, 2034 nicht; großflächiger Schaden: 2036 rechtzeitig, 2037 nicht.“*
  * `schaden_spaetestens_jahr_plus_10` (Z. 73): nennt `b` nicht als Jahr der Beendigung der Schadholzaufarbeitung, während `rechtzeitig_gdw` (Z. 50) `b` als „Entstehungsjahr `b`“ einführt.
* **Rechtstext und Lean-Code:** Nach § 13 Abs 6 Satz 1 ForstG (`NOR40029310`) beginnt die Wiederbewaldungsfrist bei einer großflächigen Schadenssituation **nicht** im Entstehungsjahr der Kahlfläche, sondern **„mit Beendigung der Schadholzaufarbeitung“**. Erst diese Frist darf um höchstens fünf Jahre verlängert werden. Im Lean-Satz `schaden_spaetestens_jahr_plus_10` steht `b` daher bei Abs 6 für das Jahr der Beendigung der Schadholzaufarbeitung, nicht für das Entstehungsjahr. Das Modul selbst weist im direkt folgenden `example` (Z. 85–87) auf diesen späteren Fristbeginn hin.
* **Gegenbeispiel:** Entsteht die Kahlfläche durch einen Sturm im Jahr `2026` (`Entstehungsjahr = 2026`) und endet die Schadholzaufarbeitung im Jahr `2027` (`b = 2027`), so gilt mit zulässiger Höchstverlängerung `v = 5` im Modell `rechtzeitig 2027 5 2037 = true` — also **11 Jahre** nach dem Entstehungsjahr (`2037`), im direkten Widerspruch zu „spätestens im Jahr Y + 10“ (Z. 32) und „Kahlfläche 2026 … großflächiger Schaden: … 2037 nicht“ (Z. 80).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` — `## Befunde` (Z. 34) zu `laenge_ueber_600` (Z. 124–131)
* **Klasse:** 3
* **Behauptung in Prosa:** `## Befunde` (Z. 33–34) stellt unmittelbar nach „(Wortlaut, nicht Lesart: lit a stellt auf die Länge ab)“ ohne Einschränkung fest: *„Jede Länge über 600 m ist bei jeder Breite ein Großkahlhieb (`laenge_ueber_600`).“*
* **Tatsächliche Aussage im Lean-Code:** `laenge_ueber_600` beweist `600 < l → istGrosskahlhieb b l (b * l) = true`, gilt also nur für **Rechtecke** (`f = b * l`, d. h. als *Anwendung* auf Rechtecke) und enthält zudem den trivialen Randfall `b = 0` (Fläche 0 m²). Im Docstring von `laenge_ueber_600` (Z. 124) sind beide Einschränkungen („Rechteck“, „Bei Breite 0 …“) ausgewiesen, in `## Befunde` (Z. 34) fehlen sie jedoch.
* **Gegenbeispiel:** Für eine nicht-rechteckige Kahlfläche mit Breite `b = 51`, Länge `l = 601` und Fläche `f = 15000` (z. B. L- oder T-förmig) gilt `istGrosskahlhieb 51 601 15000 = false`, weil bei `b > 50` nach § 82 Abs 2 lit b ForstG die Fläche von 2 ha (20 000 m²) nicht überschritten wird.

### 3.2 `AustrianLawLean/Fragen/WasserWald.lean` — `frage_hoechstfrist_notlage` (Z. 81–87)
* **Klasse:** 3
* **Behauptung in Prosa:** Die Frage fragt allgemein *„Wie spät kann ich dann, vom Jahr des Entstehens der Kahlfläche aus, spätestens pflanzen?“* und antwortet allgemein *„Im Jahr des Entstehens plus 7: fünf Jahre Grundfrist und höchstens zwei Jahre Verlängerung wegen Notlage (§ 13 Abs 2 und 5 ForstG, `notlage_spaetestens_jahr_plus_7`); ob die Verlängerung zu bewilligen ist, ist hier angenommen.“* Ein konkretes Jahr (2026) wird im Docstring nicht genannt.
* **Tatsächliche Aussage im Lean-Code:** `rechtzeitig 2026 2 2033 = true ∧ rechtzeitig 2026 2 2034 = false := by decide`.
* **Warum nicht mitbewiesen / unvollständige Annahmen:**
  1. Der Satz prüft nur ein einzelnes Entstehungsjahr (`2026`) statt einer Allaussage über beliebige Entstehungsjahre (obwohl `notlage_spaetestens_jahr_plus_7` zitiert wird, wird es nicht verwendet).
  2. Der Wert `2` ist fest eingesetzt; der Satz beweist nicht, dass 2 Jahre das Höchstmaß für `.notlage` sind (`verlaengerungZulaessig .notlage 2 = true ∧ verlaengerungZulaessig .notlage 3 = false`).
  3. Wichtige gesetzliche Tatbestandsmerkmale und Modellannahmen fehlen: § 13 Abs 5 Satz 2 ForstG schließt Wälder nach §§ 21, 25 Abs 1 und 27 Abs 1 (insbesondere Schutz- und Bannwälder) ausdrücklich aus; zudem verlangt § 13 Abs 5 eine vorübergehende Notlage durch eine Katastrophensituation in einem *land- und forstwirtschaftlichen* Betrieb (die Frage spricht nur von „Betrieb“), und die Kalenderjahres-Annahme des Modells (wie in `frage_wiederbewaldung_2032`) wird nicht genannt.

### 3.3 `AustrianLawLean/Fragen/WasserWald.lean` — `frage_drei_hektar` (Z. 73–79)
* **Klasse:** 3
* **Behauptung in Prosa:** *„Ein Kahlhieb im Hochwald ist 50 Meter breit und 600 Meter lang (3 ha). Ist er verboten? **Antwort:** Nein, kein Großkahlhieb: bei einer Breite bis zu 50 Metern schadet erst eine Länge über 600 Metern (§ 82 Abs 2 lit a ForstG). Wäre er 51 Meter breit und 393 Meter lang (rund 2 ha), wäre es einer, denn über 50 Metern Breite zählt die Fläche über 2 ha (lit b). Andere Kahlhiebverbote (Abs 1 lit a) sind hier nicht geprüft.“*
* **Tatsächliche Aussage im Lean-Code:** `kahlhieb true 50 600 30000 false = .keinGrosskahlhieb ∧ kahlhieb true 51 393 (51 * 393) false = .verboten`.
* **Warum unvollständig / fehlende Annahmen:**
  1. Die Antwort nennt die **Rechteckannahme** (`30000 = 50 * 600` und `51 * 393`) nicht (anders als `frage_schmaler_streifen`).
  2. Für den zweiten Teil (`.verboten`) fehlt die Annahme, dass **keine Ausnahmebewilligung nach § 82 Abs 3 ForstG** vorliegt (im Code fest auf `false` gesetzt).
  3. Für den ersten Teil („Nein, kein Großkahlhieb“) fehlt die Annahme, dass **keine angrenzenden Kahlflächen oder noch nicht gesicherten Verjüngungen** (§ 82 Abs 2 Satz 2 ForstG) anzurechnen sind — schon 1 m angrenzende Kahlfläche in Längsrichtung würde 50 m × 600 m über 600 m hinausführen und zum Großkahlhieb machen.
  4. Die Angabe *„(rund 2 ha)“* für 51 m × 393 m (`20 043 m²`) ist an einer strikten Schwelle („überschreitet 2 ha“) irreführend: Genau 2 ha (`20 000 m²`) oder 51 m × 392 m (`19 992 m²`, ebenfalls „rund 2 ha“) wären *kein* Großkahlhieb; maßgeblich ist, dass die Fläche **knapp über 2 ha (20 043 m²)** liegt.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` — `pflichtig_gdw` (Z. 91–95), `grosskahlhieb_schmal` (Z. 113–116), `grosskahlhieb_breit` (Z. 118–122), `kahlhieb_verboten_gdw` (Z. 189–193)
* **Klasse:** 4
* **Befund:** Nach `SKILL.md` (Prüfachse 1, Punkt 6) müssen Sätze, die nur eine Definition entfalten, im Docstring ausgewiesen sein. Während `rechtzeitig_gdw` (Z. 50–51) dies vorbildlich ausweist („Anwendung der Definition `fristEndeJahr` …, ausgewiesen“), entfalten auch `pflichtig_gdw`, `grosskahlhieb_schmal`, `grosskahlhieb_breit` und `kahlhieb_verboten_gdw` lediglich die zugrunde liegenden Definitionen (`waldzustand`/`wiederbewaldungspflichtig`, `istGrosskahlhieb`, `kahlhieb`), ohne dass dies in ihren Docstrings vermerkt ist.

### 4.2 `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` — `example` (Z. 85–87)
* **Klasse:** 4
* **Behauptung in Prosa:** Das Beispiel zu § 13 Abs 6 ForstG (`rechtzeitig 2027 0 2032 = true ∧ rechtzeitig 2026 0 2032 = false`) wird als *„(Anwendung von `rechtzeitig_beginn_mono`)“* bezeichnet.
* **Tatsächliche Aussage im Lean-Code:** `rechtzeitig_beginn_mono` beweist `b ≤ b' → rechtzeitig b v m = true → rechtzeitig b' v m = true` (ein späterer Beginn verschlechtert nie). Im Beispiel ist die Prämisse `rechtzeitig 2026 0 2032 = true` jedoch falsch; das Beispiel zeigt gerade eine echte Verbesserung durch den späteren Beginn, die aus `rechtzeitig_beginn_mono` nicht folgt (der Beweis nutzt auch nur `by decide`).

### 4.3 `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` — `## Befunde` (Z. 33) zu `grosskahlhieb_kleine_flaeche` (Z. 133–139)
* **Klasse:** 4
* **Behauptung in Prosa:** `## Befunde` (Z. 33) ordnet die Existenzaussage *„Ein Großkahlhieb kann winzig sein … Für Rechtecke ist ein Streifen von 1 m mal 601 m (601 m²) ein Großkahlhieb“* dem Satz `grosskahlhieb_kleine_flaeche` zu.
* **Tatsächliche Aussage im Lean-Code:** `grosskahlhieb_kleine_flaeche` beweist nur die notwendige Bedingung (`b * l ≤ 20000 → istGrosskahlhieb b l (b * l) = true → b ≤ 50 ∧ 601 ≤ l`), nicht die Existenz eines kleinen Großkahlhiebs; das Beispiel 1 m × 601 m steht erst im unbenannten `example` (Z. 157–160).

### 4.4 `AustrianLawLean/Fragen/WasserWald.lean` — `frage_schmaler_streifen` (Z. 64–71)
* **Klasse:** 4
* **Befund:** Der Docstring (Z. 66–67) verweist für die Aussage *„bei einer Breite bis zu 50 Metern kommt es nur auf die Länge an; über 600 Metern liegt ein Großkahlhieb vor (§ 82 Abs 2 lit a ForstG), die Fläche spielt dort keine Rolle“* auf `laenge_ueber_600`. Genauer passt `grosskahlhieb_schmal` (Z. 113–116), das genau lit a (`b ≤ 50 ↔ 600 < l`) formalisiert, während `laenge_ueber_600` für alle Breiten (also auch lit b über die Fläche) gilt. Zudem ist `open … AustrianLawLean.ForstG.WiederbewaldungAllaussagen` (Z. 64, ebenso Z. 81) im Beweis (`by decide`) ungenutzt.

### 4.5 `AustrianLawLean/ForstG/WiederbewaldungAllaussagen.lean` — `example` (Z. 156–160)
* **Klasse:** 4
* **Befund:** Die 2-ha-Schwelle (§ 82 Abs 2 lit b ForstG, `20 000 m²`) wird im Beispielblock mit `51 * 392 = 19 992` (`false`) und `51 * 393 = 20 043` (`true`) illustriert, sodass der exakte Grenzwert `20 000 m²` (letzter noch zulässiger Wert) im Beispiel nicht direkt auftritt. Vorschlag für beidseitige Absicherung direkt an der Grenze: `istGrosskahlhieb 100 200 (100 * 200) = false` (`20 000 m²`) und `istGrosskahlhieb 100 200 20001 = true` bzw. als Rechteck `istGrosskahlhieb 100 201 (100 * 201) = true`.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Befund und Docstring sprechen vom „Beginnjahr“ (bei Abs 6: Jahr der Beendigung der Schadholzaufarbeitung); `example` nennt „Beginnjahr 2026“. |
| 3.1 | Befund nennt „für Rechtecke“ und die Grenze bei unregelmäßigen Flächen. |
| 3.2 | `frage_hoechstfrist_notlage`: Annahmen genannt (Kalenderjahre, land- und forstwirtschaftlicher Betrieb, Bewilligung, Abs 5 Satz 2), Höchstmaß 2 Jahre mitbewiesen. |
| 3.3 | `frage_drei_hektar`: Rechteck, Abs 2 Satz 2, Abs 3 als Annahmen; „20 043 m²“ statt „rund 2 ha“. |
| 4.1 | Docstrings von `pflichtig_gdw`, `grosskahlhieb_schmal`, `grosskahlhieb_breit`, `kahlhieb_verboten_gdw` als Definitionssätze ausgewiesen. |
| 4.2 | Beispiel nicht mehr als Anwendung von `rechtzeitig_beginn_mono` bezeichnet. |
| 4.3 | Befund verweist auf die `example`s für den 601-m²-Streifen. |
| 4.4 | Frage verweist auf `grosskahlhieb_schmal`; ungenutztes `open` entfernt. |
| 4.5 | Grenzwert 20 000 m² (100 m mal 200 m) und 20 100 m² ins `example` aufgenommen. |
