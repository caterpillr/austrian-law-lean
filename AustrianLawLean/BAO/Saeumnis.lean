import AustrianLawLean.BAO.Fristen

/-!
# Fälligkeit, Säumniszuschlag, Stundung und Raten (§§ 210, 212, 217 BAO)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BAO § 210 (`NOR40013957`), § 212
(`NOR40254851`), § 217 (`NOR40205353`).

Zitate:
* **§ 210 Abs 1 Satz 1 BAO:** „Abgaben werden unbeschadet der in Abgabenvorschriften getroffenen
  besonderen Regelungen mit Ablauf eines Monates nach Bekanntgabe (§ 97) des Abgabenbescheides fällig.“
* **§ 210 Abs 3 BAO:** „Werden Abgaben, ausgenommen Eingangs- oder Ausgangsabgaben, an einem Samstag,
  Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember fällig, so gilt als Fälligkeitstag der
  nächste Tag, der nicht einer der vorgenannten Tage ist.“
* **§ 217 Abs 1 BAO:** „Wird eine Abgabe, ausgenommen Nebengebühren (§ 3 Abs. 2 lit. d), nicht spätestens
  am Fälligkeitstag entrichtet, so sind nach Maßgabe der folgenden Bestimmungen Säumniszuschläge zu
  entrichten.“
* **§ 217 Abs 2 BAO:** „Der erste Säumniszuschlag beträgt 2% des nicht zeitgerecht entrichteten
  Abgabenbetrages.“
* **§ 217 Abs 3 BAO:** „Ein zweiter Säumniszuschlag ist für eine Abgabe zu entrichten, soweit sie nicht
  spätestens drei Monate nach dem Eintritt ihrer Vollstreckbarkeit (§ 226) entrichtet ist. Ein dritter
  Säumniszuschlag ist für eine Abgabe zu entrichten, soweit sie nicht spätestens drei Monate nach dem
  Eintritt der Verpflichtung zur Entrichtung des zweiten Säumniszuschlages entrichtet ist. Der
  Säumniszuschlag beträgt jeweils 1% des zum maßgebenden Stichtag nicht entrichteten Abgabenbetrages.“
* **§ 217 Abs 4 lit a BAO:** „Säumniszuschläge sind für Abgabenschuldigkeiten insoweit nicht zu
  entrichten, als a) ihre Einhebung gemäß § 212a ausgesetzt ist“.
* **§ 217 Abs 5 BAO:** „Die Verpflichtung zur Entrichtung eines Säumniszuschlages gemäß Abs. 2 entsteht
  nicht, soweit die Säumnis nicht mehr als fünf Tage beträgt und der Abgabepflichtige innerhalb der
  letzten sechs Monate vor dem Eintritt der Säumnis alle Abgabenschuldigkeiten, hinsichtlich derer die
  Gebarung (§ 213) mit jener der nicht zeitgerecht entrichteten Abgabenschuldigkeit zusammengefasst
  verbucht wird, zeitgerecht entrichtet hat. In den Lauf der fünftägigen Frist sind Samstage, Sonntage,
  gesetzliche Feiertage, der Karfreitag und der 24. Dezember nicht einzurechnen“.
* **§ 217 Abs 7 BAO:** „Auf Antrag des Abgabepflichtigen sind Säumniszuschläge insoweit herabzusetzen
  bzw. nicht festzusetzen, als ihn an der Säumnis kein grobes Verschulden trifft“.
* **§ 217 Abs 10 Satz 1 BAO:** „Säumniszuschläge, die den Betrag von 50 Euro nicht erreichen, sind nicht
  festzusetzen.“
* **§ 212 Abs 1 Satz 1 BAO:** „Auf Ansuchen des Abgabepflichtigen kann die Abgabenbehörde für Abgaben,
  hinsichtlich derer ihm gegenüber auf Grund eines Rückstandsausweises (§ 229) Einbringungsmaßnahmen für
  den Fall des bereits erfolgten oder späteren Eintrittes aller Voraussetzungen hiezu in Betracht
  kommen, den Zeitpunkt der Entrichtung der Abgaben hinausschieben (Stundung) oder die Entrichtung in
  Raten bewilligen, wenn die sofortige oder die sofortige volle Entrichtung der Abgaben für den
  Abgabepflichtigen mit erheblichen Härten verbunden wäre und die Einbringlichkeit der Abgaben durch den
  Aufschub nicht gefährdet wird.“
* **§ 212 Abs 1 Satz 2 BAO:** „Eine Gefährdung der Einbringlichkeit ist nicht anzunehmen, wenn der
  Abgabepflichtige glaubhaft macht, dass er durch die Gewährung der Zahlungserleichterung in die Lage
  versetzt wird, die vom Zahlungserleichterungsansuchen umfassten Abgabenschuldigkeiten innerhalb einer
  angemessenen Frist entrichten zu können.“
* **§ 212 Abs 2 BAO:** „Für Abgabenschuldigkeiten sind, a) solange auf Grund eines Ansuchens um
  Zahlungserleichterungen, über das noch nicht entschieden wurde, Einbringungsmaßnahmen weder eingeleitet
  noch fortgesetzt werden dürfen (§ 230 Abs. 3) oder b) soweit infolge einer gemäß Abs. 1 erteilten
  Bewilligung von Zahlungserleichterungen ein Zahlungsaufschub eintritt, Stundungszinsen in Höhe von
  viereinhalb Prozent über dem jeweils geltenden Basiszinssatz pro Jahr zu entrichten.“ Satz 4: „Stundungszinsen,
  die den Betrag von 50 Euro nicht erreichen, sind nicht festzusetzen.“
* **§ 212 Abs 3 Satz 1 BAO:** „Wird die Bewilligung einer Zahlungserleichterung durch Abänderung oder
  Zurücknahme des Bescheides widerrufen (§ 294), so steht dem Abgabepflichtigen für die Entrichtung des
  noch aushaftenden Abgabenbetrages eine Nachfrist von einem Monat ab Bekanntgabe des Widerrufsbescheides
  zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "BAO §217" --gericht Vwgh` (265 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "BAO §217 Abs7" --gericht Vwgh --text` (21 Treffer). Zu § 212 und § 210 wurde keine
Rechtsprechung abgefragt.
* **VwGH Ra 2025/13/0022** (ECLI:AT:VWGH:2025:RA2025130022.L01): „Grobes Verschulden fehlt, wenn überhaupt
  kein Verschulden oder nur leichte Fahrlässigkeit vorliegt“ (Abs 7; im Modell ist die Beurteilung der
  Parameter `keinGrobesVerschulden`).
* **VwGH Ra 2025/13/0016** (ECLI:AT:VWGH:2025:RA2025130016.L05): „Das Vorliegen von Verschulden an der
  Säumnis ist keine Voraussetzung für die (amtswegige) Festsetzung von Säumniszuschlägen. Verschulden ist
  lediglich für die Frage der Berechtigung eines Antrages auf Herabsetzung bzw. Nichtfestsetzung von
  Säumniszuschlägen von Relevanz“. Ebenso: „Die Erhebung einer Berufung (Beschwerde) kann damit aber nicht
  bereits für sich auch als Antrag auf Herabsetzung (bzw. Nichtfestsetzung) eines Säumniszuschlages
  gewertet werden.“ Das Modell verlangt deshalb einen `antragHerabsetzung`.

## Befunde

* **Fälligkeit ein Monat nach Bekanntgabe, auf den nächsten freien Tag verschoben
  (`faelligkeit_beispiele`, `faelligkeit_ge_28_tage`, `faelligkeit_mind_28_tage`):** Dieselbe Rechnung wie bei der Beschwerdefrist; wer
  seinen Bescheid am Donnerstag 3. Dezember 2026 erhält, zahlt bis Montag 4. Jänner 2027.
* **Nicht jede Verspätung kostet (`erster_sz_beispiele`):** Zahlung nach fünf Tagen (ohne Samstage,
  Sonntage und Feiertage) bleibt zuschlagsfrei, wenn in den letzten sechs Monaten alles pünktlich war
  (Abs 5); Zuschläge unter 50 Euro werden nicht festgesetzt (Abs 10), das ist bei einem Rückstand unter
  2 500 Euro stets der Fall (`unter_2500_euro_nie_sz`).
* **Der erste Zuschlag ist genau 2 % (`festgesetzt_ist_zwei_prozent`).** Alle drei Zuschläge zusammen
  betragen nominal höchstens 4 % des Abgabenbetrags (`sz_hoechstens_vier_prozent`, wenn der offene
  Betrag nie wächst).
* **Zahlt man rechtzeitig, gibt es nie einen Zuschlag (`rechtzeitig_nie_sz`).**
* **Stundung ist Ermessen, aber an zwei Voraussetzungen gebunden (`zahlungserleichterung_beispiele`):** Ohne
  erhebliche Härte oder bei gefährdeter Einbringlichkeit (die nicht glaubhaft entkräftet wird) gibt es
  keine Stundung; sonst entscheidet die Behörde.

**Annahmen:** Beträge in Cent, Prozentsätze ganzzahlig (abgerundet; das Gesetz nennt keine Rundung). Der
„Eintritt der Vollstreckbarkeit“ (§ 226, nicht zitiert) ist ein Parameter. Die Stichtage des zweiten und
dritten Säumniszuschlags rechnen drei bzw. sechs Monate ab der Vollstreckbarkeit (der dritte Stichtag ist
genau genommen drei Monate ab dem verschobenen zweiten Stichtag; die Vereinfachung kann um wenige Tage
abweichen). Der Basiszinssatz ist ein Parameter (kein RIS-Wert); die Beispielwerte sind erfunden. Die
Zinsrechnung mit 365 Tagen steht nicht im Wortlaut des § 212 und ist eine Vereinfachung.

## Nicht modelliert

* § 217 Abs 4 lit b bis d, Abs 6, 8, 9 und Abs 10 Satz 2 (Selbstberechnung), die Zahlungsfristen des
  § 211 (Tag der Entrichtung, Gutschrift auf dem Konto), die Nachfristen des § 210 Abs 2, 4 bis 6, die
  Aussetzung der Einhebung selbst (§ 212a), § 212 Abs 1 Satz 3 und 4 (Gesamtsumme der Gebarung, Raten),
  Abs 2 Satz 2 und 3 (Zinsen bei Herabsetzung, Terminverlust), Abs 3 Satz 2 und 3, Abs 4, Nachsicht
  (§ 236) und Verrechnung (§ 214).
* Der Wortlaut „Abgaben, hinsichtlich derer … auf Grund eines Rückstandsausweises Einbringungsmaßnahmen …
  in Betracht kommen“ (das ist der Anwendungsbereich des § 212 Abs 1), ob eine Behörde das Ermessen
  zugunsten der Partei ausübt, und die Höhe der Raten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BAO.Saeumnis

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-! ## Fälligkeit (§ 210) -/

/-- § 210 Abs 1 und 3 BAO: Fälligkeitstag eines Abgabenbescheids, der am `bekanntgabe` bekanntgegeben wurde:
    ein Monat nach der Bekanntgabe, bei einem freien Tag der nächste andere Tag. (Nicht für Eingangs- und
    Ausgangsabgaben, nicht bei besonderen Regelungen in Abgabenvorschriften.) -/
def faelligkeitstag (k : Kalender) (bekanntgabe : Datum) : Tag := fristEnde k (.monate 1) bekanntgabe

/-- Befund: Die Fälligkeit liegt mindestens 28 Tage nach der Bekanntgabe, sofern der Monat mindestens 28 Tage hat
    (Voraussetzung `h`; die Frist ist wie die Beschwerdefrist gerechnet). Für gültige Daten ab 2000 ist `h` immer
    erfüllt: `faelligkeit_mind_28_tage`. -/
theorem faelligkeit_ge_28_tage (k : Kalender) (d : Datum) (h : d.toTag + 28 ≤ (plusMonate d 1).toTag) :
    d.toTag + 28 ≤ faelligkeitstag k d := by
  have h1 : rohEnde (.monate 1) d = (plusMonate d 1).toTag := rfl
  have := fristEnde_ge_rohEnde k (.monate 1) d
  rw [h1] at this
  unfold faelligkeitstag
  exact Nat.le_trans h this

/-- Befund: Für jeden gültigen Tag der Bekanntgabe ab 2000 liegt die Fälligkeit mindestens 28 Tage danach; die
    Voraussetzung von `faelligkeit_ge_28_tage` gilt immer (`Grundlagen.Datum.monatsfrist_laenge`). -/
theorem faelligkeit_mind_28_tage (k : Kalender) (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    d.toTag + 28 ≤ faelligkeitstag k d :=
  faelligkeit_ge_28_tage k d (Grundlagen.Datum.monatsfrist_laenge d hd h2000).1

/-- Beispiele: Bescheid am Freitag 4. Dezember 2026: fällig am Montag 4. Jänner 2027; am Donnerstag
    3. Dezember 2026: der 3. Jänner ist ein Sonntag, also Montag 4. Jänner 2027; am 25. November 2026: der
    25. Dezember ist ein Feiertag, bis Montag 28. Dezember 2026. -/
theorem faelligkeit_beispiele :
    faelligkeitstag kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 1 4 ∧
    faelligkeitstag kalender2026 ⟨2026, 12, 3⟩ = tagNr 2027 1 4 ∧
    faelligkeitstag kalender2026 ⟨2026, 11, 25⟩ = tagNr 2026 12 28 := by
  decide

/-! ## Der erste Säumniszuschlag (§ 217 Abs 1, 2, 4, 5, 7, 10) -/

/-- Die Angaben zu einer nicht spätestens am Fälligkeitstag entrichteten Abgabe. -/
structure Zahlung where
  /-- Der nicht zeitgerecht entrichtete Abgabenbetrag in Cent. -/
  betragCent : Nat
  /-- Fälligkeitstag. -/
  faellig : Tag
  /-- Tag der Entrichtung. -/
  entrichtet : Tag
  /-- Abs 5: Alle Abgabenschuldigkeiten der zusammengefassten Gebarung wurden in den letzten sechs Monaten
      vor Eintritt der Säumnis zeitgerecht entrichtet. -/
  puenktlichSechsMonate : Bool := false
  /-- Abs 4 lit a: Die Einhebung ist nach § 212a ausgesetzt. -/
  ausgesetzt : Bool := false
  /-- Abs 7: Ein Antrag auf Herabsetzung bzw. Nichtfestsetzung wurde gestellt (die Beschwerde allein genügt
      nicht, VwGH Ra 2025/13/0016). -/
  antragHerabsetzung : Bool := false
  /-- Abs 7: Den Abgabepflichtigen trifft an der Säumnis kein grobes Verschulden (Beurteilung des
      Aufrufers). -/
  keinGrobesVerschulden : Bool := false
  deriving Repr

/-- Ergebnis für den ersten Säumniszuschlag. „Kein Zuschlag“ hat einen eigenen Grund. -/
inductive Sz where
  /-- Spätestens am Fälligkeitstag entrichtet: keine Säumnis (Abs 1). -/
  | keinWeilRechtzeitig
  /-- Die Einhebung ist ausgesetzt (Abs 4 lit a). -/
  | keinWegenAussetzung
  /-- Säumnis höchstens fünf Tage und zuvor sechs Monate pünktlich (Abs 5). -/
  | keinWegenFuenfTagen
  /-- Auf Antrag nicht festzusetzen, weil kein grobes Verschulden vorliegt (Abs 7). -/
  | keinAufAntrag
  /-- Der Zuschlag erreicht 50 Euro nicht (Abs 10 Satz 1). -/
  | keinWegenBagatelle
  /-- Der erste Säumniszuschlag in Cent (2 Prozent, mindestens 50 Euro). -/
  | festgesetzt (cent : Nat)
  deriving DecidableEq, Repr

/-- Die Säumnis in Tagen nach Abs 5 Satz 2: Tage nach dem Fälligkeitstag bis zur Entrichtung, ohne Samstage,
    Sonntage, gesetzliche Feiertage, Karfreitag und 24. Dezember (`AVG.Fristen.frei`). -/
def saeumnisTage (k : Kalender) (faellig entrichtet : Tag) : Nat :=
  ((List.range (entrichtet - faellig)).filter (fun i => !frei k (faellig + 1 + i))).length

/-- 2 Prozent des Betrags in Cent (Abs 2), abgerundet. -/
def zweiProzent (betragCent : Nat) : Nat := betragCent * 2 / 100

/-- § 217 Abs 1, 2, 4 lit a, 5, 7 und 10 Satz 1 BAO: der erste Säumniszuschlag. Die Reihenfolge der
    Gründe, aus denen kein Zuschlag entsteht, dient nur der Anzeige; jeder Grund für sich schließt den
    Zuschlag aus. -/
def erster (k : Kalender) (z : Zahlung) : Sz :=
  if z.entrichtet ≤ z.faellig then .keinWeilRechtzeitig
  else if z.ausgesetzt then .keinWegenAussetzung
  else if saeumnisTage k z.faellig z.entrichtet ≤ 5 && z.puenktlichSechsMonate then .keinWegenFuenfTagen
  else if z.antragHerabsetzung && z.keinGrobesVerschulden then .keinAufAntrag
  else if zweiProzent z.betragCent < 5000 then .keinWegenBagatelle
  else .festgesetzt (zweiProzent z.betragCent)

/-- Befund: Wer spätestens am Fälligkeitstag zahlt, zahlt nie einen Säumniszuschlag. -/
theorem rechtzeitig_nie_sz (k : Kalender) (z : Zahlung) (h : z.entrichtet ≤ z.faellig) :
    erster k z = .keinWeilRechtzeitig := by
  simp [erster, h]

/-- Befund: Ein festgesetzter erster Zuschlag ist genau 2 Prozent und erreicht mindestens 50 Euro. -/
theorem festgesetzt_ist_zwei_prozent (k : Kalender) (z : Zahlung) (c : Nat)
    (h : erster k z = .festgesetzt c) : c = zweiProzent z.betragCent ∧ 5000 ≤ c := by
  unfold erster at h
  split at h
  · simp at h
  split at h
  · simp at h
  split at h
  · simp at h
  split at h
  · simp at h
  split at h
  · simp at h
  · rename_i hlt
    injection h with h
    subst h
    exact ⟨rfl, by omega⟩

/-- Befund: Bei einem Rückstand unter 2 500 Euro (250 000 Cent) wird nie ein Säumniszuschlag
    festgesetzt (2 Prozent wären unter 50 Euro). -/
theorem unter_2500_euro_nie_sz (k : Kalender) (z : Zahlung) (h : z.betragCent < 250000) (c : Nat) :
    erster k z ≠ .festgesetzt c := by
  intro hc
  have := (festgesetzt_ist_zwei_prozent k z c hc).2
  have h2 := (festgesetzt_ist_zwei_prozent k z c hc).1
  unfold zweiProzent at h2
  omega

/-- Beispiele für jeden Ausgang. Fälligkeitstag Montag 4. Jänner 2027, Rückstand 6 000 Euro. Entrichtet am
    4. Jänner: kein Zuschlag. Am 8. Jänner (Werktage 5., 7., 8. Jänner, der 6. Jänner ist ein Feiertag,
    also drei Tage) und zuvor pünktlich: kein Zuschlag; sonst 120 Euro. Am 15. Jänner (acht Werktage): auch
    bei pünktlicher Vorgeschichte 120 Euro. Bei Aussetzung: keiner. Mit Antrag und ohne grobes Verschulden:
    keiner. Bei 1 000 Euro Rückstand: Zuschlag 20 Euro, nicht festgesetzt. -/
theorem erster_sz_beispiele :
    let f := tagNr 2027 1 4
    let z : Zahlung := { betragCent := 600000, faellig := f, entrichtet := f }
    erster kalender2026 z = .keinWeilRechtzeitig ∧
    saeumnisTage kalender2026 f (tagNr 2027 1 8) = 3 ∧
    saeumnisTage kalender2026 f (tagNr 2027 1 15) = 8 ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 8, puenktlichSechsMonate := true }
      = .keinWegenFuenfTagen ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 8 } = .festgesetzt 12000 ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, puenktlichSechsMonate := true }
      = .festgesetzt 12000 ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, ausgesetzt := true }
      = .keinWegenAussetzung ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, antragHerabsetzung := true,
                                 keinGrobesVerschulden := true } = .keinAufAntrag ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, antragHerabsetzung := false,
                                 keinGrobesVerschulden := true } = .festgesetzt 12000 ∧
    erster kalender2026 { z with betragCent := 100000, entrichtet := tagNr 2027 1 15 }
      = .keinWegenBagatelle := by
  decide

/-! ## Zweiter und dritter Säumniszuschlag (§ 217 Abs 3) -/

/-- § 217 Abs 3 Satz 1 BAO: Stichtag des zweiten Säumniszuschlags, drei Monate nach dem Eintritt der
    Vollstreckbarkeit (§ 226, ein Datum, das der Aufrufer liefert). -/
def stichtag2 (k : Kalender) (vollstreckbar : Datum) : Tag := fristEnde k (.monate 3) vollstreckbar

/-- § 217 Abs 3 Satz 2 BAO, vereinfacht: Stichtag des dritten Säumniszuschlags, sechs Monate nach dem
    Eintritt der Vollstreckbarkeit (siehe Annahmen). -/
def stichtag3 (k : Kalender) (vollstreckbar : Datum) : Tag := fristEnde k (.monate 6) vollstreckbar

/-- § 217 Abs 3 Satz 3 BAO: 1 Prozent des zum Stichtag nicht entrichteten Betrags (Cent, abgerundet). -/
def einProzent (offenCent : Nat) : Nat := offenCent / 100

/-- Die nominale Summe der drei Säumniszuschläge ohne Bagatellgrenze: 2 Prozent des Rückstands, 1 Prozent
    des zum zweiten Stichtag und 1 Prozent des zum dritten Stichtag offenen Betrags. -/
def szSumme (betragCent offen2 offen3 : Nat) : Nat := zweiProzent betragCent + einProzent offen2 + einProzent offen3

/-- Befund: Alle drei Säumniszuschläge zusammen betragen nominal höchstens 4 Prozent des Rückstands, wenn der
    offene Betrag nie wächst (zum zweiten Stichtag höchstens der Rückstand, zum dritten höchstens der
    zum zweiten offene). -/
theorem sz_hoechstens_vier_prozent (betrag offen2 offen3 : Nat) (h2 : offen2 ≤ betrag) (h3 : offen3 ≤ offen2) :
    szSumme betrag offen2 offen3 ≤ betrag * 4 / 100 := by
  unfold szSumme zweiProzent einProzent
  omega

/-- Beispiele: Rückstand 6 000 Euro (600 000 Cent), vollstreckbar am 4. Jänner 2027: Stichtag 4. April 2027
    (ein Sonntag, also Montag 5. April 2027); Summe 120 + 60 + 60 Euro bei unverändertem Rückstand,
    120 + 60 + 30 Euro, wenn zum dritten Stichtag nur noch 3 000 Euro offen sind. -/
theorem sz_summe_beispiele :
    szSumme 600000 600000 600000 = 24000 ∧ szSumme 600000 600000 300000 = 21000 ∧
    stichtag2 kalender2026 ⟨2027, 1, 4⟩ = tagNr 2027 4 5 := by
  decide

/-! ## Stundung und Raten (§ 212) -/

/-- Ergebnis der Prüfung der Voraussetzungen des § 212 Abs 1. -/
inductive Zahlungserleichterung where
  /-- Die Voraussetzungen liegen vor; die Behörde entscheidet nach Ermessen („kann“). -/
  | ermessen
  /-- Keine erhebliche Härte: Stundung und Raten sind nicht möglich. -/
  | keineErheblicheHaerte
  /-- Die Einbringlichkeit ist gefährdet und nicht glaubhaft entkräftet: nicht möglich. -/
  | einbringlichkeitGefaehrdet
  deriving DecidableEq, Repr

/-- § 212 Abs 1 Satz 1 und 2 BAO: Die Voraussetzungen der Stundung bzw. Ratenbewilligung. Die Gefährdung
    der Einbringlichkeit ist nach Satz 2 nicht anzunehmen, wenn der Abgabepflichtige glaubhaft macht,
    die Abgaben binnen angemessener Frist entrichten zu können. -/
def zahlungserleichterung (erheblicheHaerte gefaehrdet glaubhaftInAngemessenerFrist : Bool) :
    Zahlungserleichterung :=
  if !erheblicheHaerte then .keineErheblicheHaerte
  else if gefaehrdet && !glaubhaftInAngemessenerFrist then .einbringlichkeitGefaehrdet
  else .ermessen

/-- Befund: Ohne erhebliche Härte nie eine Zahlungserleichterung, gleich was sonst vorliegt. -/
theorem ohne_haerte_nie_erleichterung (g h : Bool) :
    zahlungserleichterung false g h = .keineErheblicheHaerte := by
  simp [zahlungserleichterung]

/-- Befund: Glaubhaft gemachte Zahlungsfähigkeit beseitigt den Gefährdungsgrund. -/
theorem glaubhaft_beseitigt_gefaehrdung (g : Bool) : zahlungserleichterung true g true = .ermessen := by
  simp [zahlungserleichterung]

/-- Beispiele (alle Ausgänge). -/
theorem zahlungserleichterung_beispiele :
    zahlungserleichterung true false false = .ermessen ∧
    zahlungserleichterung false false false = .keineErheblicheHaerte ∧
    zahlungserleichterung true true false = .einbringlichkeitGefaehrdet ∧
    zahlungserleichterung true true true = .ermessen := by
  decide

/-- § 212 Abs 2 lit b BAO: Der Stundungszinssatz in Basispunkten pro Jahr: Basiszinssatz plus 4,5 Prozent
    (450 Basispunkte). Der Basiszinssatz ist ein Parameter und kann negativ sein. -/
def stundungszinssatzBp (basiszinssatzBp : Int) : Int := basiszinssatzBp + 450

/-- Stundungszinsen in Cent für `tage` Tage (Vereinfachung: Jahr zu 365 Tagen, abgerundet). -/
def stundungszinsenCent (betragCent : Nat) (tage : Nat) (basiszinssatzBp : Int) : Int :=
  (betragCent : Int) * stundungszinssatzBp basiszinssatzBp * tage / (10000 * 365)

/-- § 212 Abs 2 Satz 4 BAO: Stundungszinsen unter 50 Euro werden nicht festgesetzt (`none`). -/
def stundungszinsenFestgesetzt (betragCent tage : Nat) (basiszinssatzBp : Int) : Option Int :=
  let z := stundungszinsenCent betragCent tage basiszinssatzBp
  if z < 5000 then none else some z

/-- § 212 Abs 3 Satz 1 BAO: Ende der Nachfrist nach dem Widerruf einer Zahlungserleichterung, ein Monat ab
    der Bekanntgabe des Widerrufsbescheids. -/
def nachfristEnde (k : Kalender) (bekanntgabe : Datum) : Tag := fristEnde k (.monate 1) bekanntgabe

/-- Befund: Je länger die Stundung, desto höher die Zinsen (bei gleichem Betrag und Satz, wenn der
    Satz nicht negativ ist). -/
theorem zinsen_monoton_in_tagen (b : Nat) (s : Int) (hs : 0 ≤ stundungszinssatzBp s) (t1 t2 : Nat)
    (h : t1 ≤ t2) : stundungszinsenCent b t1 s ≤ stundungszinsenCent b t2 s := by
  unfold stundungszinsenCent
  apply Int.ediv_le_ediv (by decide)
  have h' : (t1 : Int) ≤ t2 := by omega
  have h1 : stundungszinssatzBp s * t1 ≤ stundungszinssatzBp s * t2 :=
    Int.mul_le_mul_of_nonneg_left h' hs
  rw [Int.mul_assoc, Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_left h1 (Int.natCast_nonneg b)

/-- Beispiele (Basiszinssatz 2 Prozent = 200 Basispunkte als erfundener Beispielwert, also 6,5 Prozent):
    Stundung von 50 000 Euro über 365 Tage: 3 250 Euro Zinsen; über 10 Tage von 10 000 Euro: 17,80 Euro,
    nicht festgesetzt (unter 50 Euro). Nachfrist nach Widerruf am 4. Dezember 2026: 4. Jänner 2027. -/
theorem stundung_beispiele :
    stundungszinsenFestgesetzt 5000000 365 200 = some 325000 ∧
    stundungszinsenFestgesetzt 1000000 10 200 = none ∧
    nachfristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 1 4 := by
  decide

end AustrianLawLean.BAO.Saeumnis
