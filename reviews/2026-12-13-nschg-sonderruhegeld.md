Prüfer: Gemini 4 Neon (medium) über Antigravity (Gemini 4 Neon).

# Semantische Prüfung: Nachtschwerarbeitsgesetz (NSchG)

Geprüfte Dateien:
* `AustrianLawLean/NSchG/Begriffe.lean` (Art. VII NSchG)
* `AustrianLawLean/NSchG/Monat.lean` (Art. VIII, XI, XIII Abs. 12 NSchG)
* `AustrianLawLean/NSchG/Sonderruhegeld.lean` (Art. X, XII Abs. 3 NSchG)
* `AustrianLawLean/Fragen/Nachtschwerarbeit.lean`
* `AustrianLawLean/Faelle/Nachtschwerarbeit.lean`

Geprüfte Quellen im Verzeichnis `sources/`: `NOR40144613.txt` (Art. VII NSchG), `NOR40144606.txt` (Art. VIII NSchG), `NOR12099779.txt` (Art. X NSchG), `NOR40144608.txt` (Art. XI NSchG), `NOR40151927.txt` (Art. XII NSchG), `NOR40269809.txt` (Art. XIII NSchG), `NOR40269755.txt` (§ 33 ASVG).

---

## Überblick zu den Prüfpunkten

1. **Zahlen und Grenzen:** Alle numerischen Grenzen und Vergleichsoperatoren (6 Stunden = 360 Min. inkl., 22–6 Uhr als `[22:00, 06:00)`, `< -21` °C streng, `85 < dB` streng, 240/120 Min. inkl., 2000 kcal inkl., 6/12/18/36 Arbeitstage inkl., 2 vH, 110 vH, 5 Prozentpunkte inkl. in beide Richtungen, Sperrjahre 1997–2011 / 2017 / 2020–2025, Alter 57/52 inkl., `360 ≤ 2 * b` bzw. `240 ≤ b` inkl., Einkommen `≤ grenzeCent` inkl.) stimmen mit den zitierten Normtexten überein und sind überwiegend beidseitig durch Beispiele abgesichert.
2. **„Lesart“-Stellen:** Z 4 („überschritten“), Z 6 („regelmäßig“ für beide Alternativen), Art. XI Abs. 6 („bzw.“ als Alternativen sowie der 0-Tage-Monat bei 12 Tagen im Vormonat) sind ehrlich als Lesarten gekennzeichnet. Bei Z 3 (Kühlräume, Lesarten A/B) fehlt jedoch in beiden Varianten die gesetzliche Rückbindung des „ständigen Wechsels“ an „solchen Kühlräumen“ (Temperatur unter –21 °C) — siehe Klasse 1.
3. **Art. VIII Abs. 2 lit. b NSchG und § 33 Abs. 1 ASVG (`meldefrist`):** Der Befund stimmt gegen die zitierten Normtexte (`NOR40144606.txt` und `NOR40269755.txt`): § 33 Abs. 1 ASVG in der Fassung vom 1. Jänner 2026 kennt keine Dreitagesfrist (Anmeldung „vor Arbeitsantritt“, Abmeldung „binnen sieben Tagen nach dem Ende der Pflichtversicherung“). Der Ergebnistyp `Meldefrist.nichtBestimmbar` und die ausgewiesene Definition `meldefrist` sind ehrlich und erfinden keine Frist.
4. **Ergebnistypen, Defaults, Rundung:** Dreiwertige `Wertung` in `Begriffe.lean` mit ehrlicher Voreinstellung `.offen` für alle elf Belastungen; feststehende Mängel schlagen offene Wertungen (`nachtarbeit`, `nachtschwerarbeit`, `feuerwehrNachtschwerarbeit`). In `Monat.lean` und `Sonderruhegeld.lean` tragen `Tage` und `Lage` keine stillen Defaults; Beträge (`beitragHundertstelCent`, `ersatzHundertstelCent`) werden exakt in Hundertstelcent gerechnet, sodass keine erfundene Rundung entsteht.
5. **Rechtsprechungszitate:** Eine wörtliche Gegenprüfung der zitierten Rechtssätze (VwGH Ra 2019/11/0191, OGH RS0125486, OGH RS0051351, VwGH 2011/11/0196, OGH RS0153231, OGH RS0115904) war **nicht möglich**, da in `sources/` keine gespeicherten RIS-Rechtssätze (`.html.txt`) vorliegen, sondern nur die sieben Gesetzestexte (`NOR*.txt`). Soweit die Zitate im Kopf der Module wiedergegeben sind, bleibt ihre Verwendung im Modell jedoch sauber innerhalb des jeweils zitierten Wortlauts (einschließlich ausdrücklicher Abgrenzungen, etwa dass RS0115904 nichts zu den Altersgrenzen 57/52 des NSchG sagt und RS0153231 nur das Analogieverbot für die SchwerarbeitsV betrifft).
6. **Fragen, Fall und Fachbegriffe:** Die gesetzliche Terminologie („Arbeitnehmer“ in Art. VII, „Dienstgeber“/„Dienstnehmer“ in Art. VIII und XI, „Versicherte/r“ in Art. X, „Leistungssachen“/„Verwaltungssachen“ in Art. XII) wird sauber eingehalten. Einzelne Widersprüche zwischen Sachverhalt/Frage und Lean-Satz sind unten als Funde ausgewiesen.

---

## Klasse 1 — Fehler im Modell

### 1.1 `AustrianLawLean/NSchG/Begriffe.lean` (`kuehlraumA`, Z. 206; `kuehlraumB`, Z. 210; `kuehlraum_a_nicht_b`, Z. 219) und Folgefehler in `AustrianLawLean/Fragen/Nachtschwerarbeit.lean` (`frage_kuehlraum_grenze`, Z. 29–30)
* **Normtext (Art. VII Abs. 2 Z 3 NSchG, `NOR40144613.txt`):** „bei überwiegendem Aufenthalt in begehbaren Kühlräumen, wenn die Raumtemperatur niedriger als –21 Grad Celsius ist, oder wenn der Arbeitsablauf einen ständigen Wechsel zwischen **solchen Kühlräumen** und sonstigen Arbeitsräumen erfordert“.
* **Fehler im Modell:** Das Wort „solchen“ bezieht sich auf begehbare Kühlräume mit einer Raumtemperatur unter –21 °C (so auch der im Dateikopf zitierte OGH RS0125486: „zwischen Tiefkühlräumen und sonstigen Arbeitsräumen“). Sowohl `kuehlraumA` (`(ueberwiegend && temperatur) || wechsel`) als auch `kuehlraumB` (`ueberwiegend && (temperatur || wechsel)`) lassen `wechsel = true` aber auch dann genügen, wenn `temperatur = false` ist.
* **Gegenbeispiel:** `kuehlraumA false false true = true` (in `kuehlraum_a_nicht_b`, Z. 219, sogar ausdrücklich als Beispiel bewiesen) und `kuehlraumB true false true = true` bejahen Z 3 selbst bei einer Kühlraumtemperatur von –21 °C oder +4 °C.
* **Folgefehler in der Frage:** In `AustrianLawLean/Fragen/Nachtschwerarbeit.lean` (`frage_kuehlraum_grenze`, Z. 29–30) wird bei einer ausdrücklich mit **–21 °C** angegebenen Temperatur geantwortet: „Ein ‚ständiger Wechsel‘ zwischen Kühlraum und Arbeitsräumen wäre eine zweite Möglichkeit (Lesart A des Modells).“ Bei –21 °C greift diese zweite Alternative nach dem Gesetzestext („solchen Kühlräumen“) nicht.
* *(Hinweis zur Modellierung: Mit der korrekten Bindung `temperatur && (ueberwiegend || wechsel)` für Lesart A wird zudem sichtbar, dass eine Lesart B mit `ueberwiegend && temperatur` als Konjunktion zu `wechsel` leerliefe, weil der erste Fall allein schon genügt.)*

---

## Klasse 2 — Prosa sagt anderes als Satz

### 2.1 `AustrianLawLean/NSchG/Begriffe.lean` (`Belastungen`, Z. 251–252 i. V. m. `schwereArbeitZ10`, Z. 245)
* **Behauptung in der Prosa:** „Die Zahlenwerte der Z 3, 4, 6 und 10 rechnen `kuehlraumA`, `laermZ4`, `atemschutzZ6` und `schwereArbeitZ10` aus; der Aufrufer übernimmt das Ergebnis mit `Wertung.ofBool`.“
* **Tatsächliche Aussage im Code:** `schwereArbeitZ10 (kcal : Nat) := 2000 ≤ kcal` prüft ausschließlich die schwere körperliche Arbeit (Satz 2 der Z 10), nicht aber die in Art. VII Abs. 2 Z 10 Satz 1 kumulativ geforderte „gleichzeitige besonders belastende Hitzeexposition“ (mit um 10 vH abgesenktem Grenzwert nach Z 2). Eine direkte Übernahme von `Wertung.ofBool (schwereArbeitZ10 kcal)` in `Belastungen.z10SchwereArbeit` unterschlägt diese Voraussetzung.

### 2.2 `AustrianLawLean/NSchG/Begriffe.lean` (`nachtschwerarbeit_belastung_ja`, Z. 294–297)
* **Behauptung in der Prosa:** „Ist die Nachtarbeit entschieden `ja` und **eine Belastung** `ja`, ist die Nachtschwerarbeit `ja`.“
* **Tatsächliche Aussage im Satz:** Der Satz nimmt `(h : b.z6Atemschutz = .ja)` an und beweist die Aussage daher nur für Z 6 (Atemschutz), nicht für eine beliebige der elf Belastungen.

### 2.3 `AustrianLawLean/NSchG/Monat.lean` (`## Befunde`, Z. 62–64)
* **Behauptung in der Prosa:** „36 Tage in sechs Monaten genügen nur bei Durchrechnung von mehr als drei Monaten **und nur, wenn weder die Zwölf-Tage- noch die Achtzehn-Tage-Regel greift** (`nsm_sechs_monate_braucht_durchrechnung`).“
* **Tatsächliche Aussage im Code:** In `nachtschwerarbeitsmonat` (Z. 136–137) stehen alle Regeln in einer Disjunktion (`||`). Greift zusätzlich die Zwölf- oder Achtzehn-Tage-Regel, bleibt das Ergebnis `true` (Gegenbeispiel: `nachtschwerarbeitsmonat true true false ⟨5, 7, 6, 6, 6, 6⟩ = true`). Nur im konkreten Beispiel `nsm_sechs_monate_braucht_durchrechnung` greifen die beiden anderen Regeln nicht.

### 2.4 `AustrianLawLean/NSchG/Sonderruhegeld.lean` (`## Befunde`, Z. 47–49 zu `anspruch_monoton`)
* **Behauptung in der Prosa:** „Für jede Lage gilt: Hat jemand Anspruch, so hat auch jeder, der älter ist, mindestens so viele Beitragsmonate hat und höchstens so viel verdient (bei gleicher Erwerbstätigkeit), Anspruch.“
* **Tatsächliche Aussage im Satz:** `anspruch_monoton` (Z. 196–199) verlangt zusätzlich gleiches Geschlecht (`hg : l'.geschlecht = l.geschlecht`) und gleiche Einkommensgrenze (`hgr : l'.grenzeCent = l.grenzeCent`). Gegenbeispiele gegen die verkürzte Befund-Aussage: Eine 52-jährige Frau hat Anspruch, ein 53-jähriger Mann mit sonst gleichen Daten nicht; ein Erwerbstätiger mit `einkommenCent = 50000` hat bei `grenzeCent = 55110` Anspruch, bei `grenzeCent = 40000` nicht.

### 2.5 `AustrianLawLean/NSchG/Sonderruhegeld.lean` (`## Befunde`, Z. 55–56 und `maengel_alle_drei`, Z. 185–191)
* **Behauptung in der Prosa:** `## Befunde` (Z. 56) sagt „jeder fehlende Punkt (Alter, Wartezeit, Erwerbstätigkeit) kommt **einzeln** heraus (`maengel_alle_drei`)“; der Docstring-Titel (Z. 185) lautet „jeder Mangel einzeln und alle drei“.
* **Tatsächliche Aussage im Satz:** `maengel_alle_drei` beweist nur `maengel beispielMann = []` und den Fall mit allen drei Mängeln zugleich (`[Mangel.alter, Mangel.wartezeit, Mangel.erwerbstaetigkeit]`), aber keinen Fall mit einem einzelnen Mangel.

### 2.6 `AustrianLawLean/Fragen/Nachtschwerarbeit.lean` (`frage_nachtschwerarbeitsmonat`, Z. 39–47)
* **Behauptung in der Prosa:** Für 5 Tage im laufenden Monat und 6 Tage im Vormonat lautet die Antwort „Nein, mit 6 und 5: elf Tage genügen nicht, und die Achtzehn-Tage-Regel braucht drei Monate. Annahme: pflichtversichert, kein Durchrechnungszeitraum über drei Monate, kein Ausfall nur wegen des Monatsrandes.“
* **Tatsächliche Aussage im Satz:** Der Satz setzt stillschweigend `t2 = 0` (`⟨5, 6, 0, 0, 0, 0⟩`), nennt diese Annahme aber nicht in der Antwort. Bei z. B. 7 Nachtschwerarbeitstagen im vorvorangegangenen Kalendermonat (`⟨5, 6, 7, 0, 0, 0⟩`) wäre der Monat nach der Achtzehn-Tage-Regel sehr wohl ein Nachtschwerarbeitsmonat.

### 2.7 `AustrianLawLean/Faelle/Nachtschwerarbeit.lean` (`## Sachverhalt`, Z. 15–17 vs. `## Was der Fall zeigt`, Z. 34–35 und `fall_sonderruhegeld`, Z. 90–95)
* **Behauptung im Sachverhalt:** „Mit 52 Jahren und 200 Beitragsmonaten mit Nachtschwerarbeits-Beitrag in den letzten 360 Kalendermonaten, die sie nach einem Wechsel in eine Tätigkeit ohne Nachtarbeit nicht mehr ausübt, fragt sie nach dem Sonderruhegeld.“ (Abgesehen von dem schiefen Bezug des Relativsatzes auf „Beitragsmonaten“ ist eine Erwerbstätigkeit nach dem Wechsel in eine Tätigkeit ohne Nachtarbeit nicht beendet.)
* **Tatsächliche Aussage in Auswertung und Satz:** `## Was der Fall zeigt` (Z. 35) unterstellt „ohne Erwerbstätigkeit“ und `fall_sonderruhegeld` (Z. 92) setzt `erwerbstaetig := false`. Nach Art. X Abs. 1 Z 2 NSchG schließt jedoch jede Erwerbstätigkeit über der Einkommensgrenze — auch eine Tätigkeit ohne Nachtarbeit — den Anspruch aus.

---

## Klasse 3 — Fehlende Beweise/Beispiele

### 3.1 `AustrianLawLean/NSchG/Begriffe.lean` (`atemschutz_grenzen`, Z. 239–241)
* `atemschutzZ6` kennzeichnet ausdrücklich als Lesart, dass `regelmaessig` auch für Tauchgeräte gilt (Z. 232–233). `atemschutz_grenzen` prüft `regelmaessig = false` aber nur für Atemschutzgeräte (`atemschutzZ6 false 240 0 = false`).
* **Vorschlag:** Ergänzung um `atemschutzZ6 false 0 120 = false`.

### 3.2 `AustrianLawLean/NSchG/Begriffe.lean` (`feuerwehr_grenzen`, Z. 336–339)
* Der Docstring von `feuerwehrNachtschwerarbeit` (Z. 328–329) betont: „Feststehende Mängel (zu wenig Minuten, kein Schichtdienst) schlagen die offene Haupttätigkeit.“ Dazu fehlt ein Beispiel oder Satz (anders als bei `nachtschwerarbeit_ohne_nachtarbeit_nein`).
* **Vorschlag:** Ergänzung um `feuerwehrNachtschwerarbeit 359 true .offen = .nein` und `feuerwehrNachtschwerarbeit 360 false .offen = .nein` (oder einen allgemeinen Satz für `w : Wertung`).

---

## Klasse 4 — Prosa

### 4.1 `AustrianLawLean/NSchG/Begriffe.lean` (`nachtarbeit_bereitschaft`, Z. 192–196)
* Der Docstring spricht von einer Nachtschicht mit „sechs Nachtstunden“, der Satz prüft jedoch `nachtarbeit (22 * 60) 480 ...`, also **acht** Nachtstunden (480 Minuten).

### 4.2 `AustrianLawLean/NSchG/Sonderruhegeld.lean` (`## Nicht modelliert`, Z. 73–74)
* Die Prosa nennt „Abs 4 […] und **Abs 5 bis 6**“. Art. X NSchG (`NOR12099779.txt`) hat keinen Abs. 5 und keinen Abs. 6; gemeint sind **Abs. 4 Z 5 und Z 6**.

### 4.3 `AustrianLawLean/NSchG/Monat.lean` (`## Befunde`, Z. 77–78) und `AustrianLawLean/Faelle/Nachtschwerarbeit.lean` (Z. 32–33, 42–46)
* In `Monat.lean` (Z. 77–78) ist die Formulierung „wurde nicht gefunden (nicht gesucht, siehe ‚Nicht modelliert‘)“ zur Frage nach Verordnungen gemäß Art. XI Abs. 5 in sich unstimmig (was nicht gesucht wurde, sollte nur als „nicht geprüft/nicht gesucht“ bezeichnet werden). In `Faelle/Nachtschwerarbeit.lean` fehlt zudem der Hinweis, dass `satzGesetz = 2` im Jahr 2026 (geboren 1974, Alter 52 Jahre — ein nach Art. XIII Abs. 12 freies Jahr) nur unter der ungeprüften Annahme gilt, dass keine Verordnung nach Art. XI Abs. 5 den Satz geändert hat.

### 4.4 `AustrianLawLean/NSchG/Monat.lean` (`## Befunde`, Z. 85–86)
* Die Aussage „und auch in den Fassungen vom 1. Juni 2013 und 1. Jänner 2018 steht dort keine Frist von drei Tagen“ (zu § 33 Abs. 1 ASVG) ist durch die hinterlegten Quellen nicht belegt: In `sources/` liegt ausschließlich die Fassung vom 1. Jänner 2026 (`NOR40269755.txt`).

---

Funde: Klasse 1: 1, Klasse 2: 7, Klasse 3: 2, Klasse 4: 4

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 (Z 3, „solchen Kühlräumen“) | Berechtigt als Lesart: `kuehlraumA`/`kuehlraumB` durch zwei Lesarten ersetzt, `kuehlraumEng` (Temperatur und (überwiegender Aufenthalt oder Wechsel)) und `kuehlraumWeit` ((überwiegender Aufenthalt und Temperatur) oder Wechsel); `kuehlraum_eng_impliziert_weit`, `kuehlraum_weit_nicht_eng`; Spannung und Befund in `Begriffe.lean` umgeschrieben; `Fragen/Nachtschwerarbeit.lean` (`frage_kuehlraum_grenze`) und `Faelle/Nachtschwerarbeit.lean` nachgezogen. Der Wortlaut entscheidet die beiden Lesarten nicht, das Modell auch nicht; die ehemalige Lesart B (Wechsel nur bei überwiegendem Aufenthalt) entfällt. |
| 2.1 (Z 10) | Docstrings von `schwereArbeitZ10` und `Belastungen`: der Wert prüft nur Satz 2 (Schwere der Arbeit); die Hitzeexposition (Satz 1) bringt der Aufrufer mit `Wertung.und`. |
| 2.2 | `nachtschwerarbeit_belastung_ja` umbenannt in `nachtschwerarbeit_atemschutz_ja`, Docstring sagt Z 6. |
| 2.3 | Befund in `Monat.lean` umformuliert (36-Tage-Regel als eigene Regel nur bei Durchrechnung; das Beispiel zeigt den Fall, in dem die anderen nicht greifen). |
| 2.4 | Befund in `Sonderruhegeld.lean`: gleiches Geschlecht und gleiche Grenze genannt. |
| 2.5 | Neuer Satz `maengel_einzeln` (jeder Mangel einzeln); Befund nennt beide Sätze. |
| 2.6 | Annahmen in `frage_nachtschwerarbeitsmonat` genannt (keine Tage in den zwei Monaten davor, mit Gegenbeispiel). |
| 2.7 | Sachverhalt des Falls: Beschäftigung beendet, am Stichtag keine Erwerbstätigkeit. |
| 3.1, 3.2 | Beispiele ergänzt (`atemschutzZ6 false 0 120`, Feuerwehr mit offener Haupttätigkeit und feststehendem Mangel); Befund zu `feuerwehr_grenzen`. |
| 4.1 | „sechs“ zu „acht Nachtstunden“. |
| 4.2 | „Abs 4 Z 1 bis 6 (Abs 2 aufgehoben)“. |
| 4.3 | „nicht gesucht“; Fall nennt die Annahme zum Satz von 2 vH. |
| 4.4 | Berechtigt: Fassungen vom 1. 6. 2013 (`NOR40088141`) und 1. 1. 2018 (`NOR40181329`) mit Dokumentnummern genannt und in `stand.json` als historisch eingetragen; gelesen mit `ris.py --datum` am 13. 12. 2026. |

Zu Punkt 5 des Berichts (Rechtssatztexte nicht im Verzeichnis): Die Zitate wurden vom Autor im Wortlaut gegen die Texte aus `ris.py judikatur ... --text` gelesen; das Prüfwerkzeug sah sie nicht.
