import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ForstG.Waldbrandkosten

/-!
# Forstgesetz 1975: Organe und Beschlüsse der Bringungsgenossenschaft (§§ 70 Abs 5 und 70a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975, Gesetzesnummer `10010371`:
§ 70 (`NOR40152126`), § 70a (`NOR40152149`), beide seit 21. Juni 2013.

## Geltungsbeginn

Die Drei-Jahres-Abstände des § 70a Abs 2 und die Funktionsdauer sind Fristen des materiellen Rechts; die Hemmung und Unterbrechung im
Frühjahr 2020 (COVID-19-Gesetze) rechnet das Modell dafür nicht.

§ 70a gilt seit 21. Juni 2013 (BGBl. I Nr. 104/2013). Genossenschaften und Satzungen aus der Zeit davor gelten weiter (§ 184a); ob ihre
Satzung etwas anderes bestimmt, ist Eingabe. Die Beschlussfunktionen geben für Beschlüsse vor diesem Tag `none`; die übrigen rechnen die geltende Fassung.

Zitate:
* **§ 70 Abs 5 ForstG:** „Satzungsänderungen bedürfen – sofern die Satzung nicht anderes bestimmt – der Zustimmung der Mehrheit der
  Mitglieder, wobei im Eigentum dieser Mehrheit mindestens zwei Drittel der in die Genossenschaft einbezogenen Waldflächen stehen müssen.“
  „Kommt auf diesem Wege kein Beschluss zustande, so ist – sofern die Satzung nicht anderes bestimmt – die Zweidrittelmehrheit der bei der
  Mitgliederversammlung anwesenden Mitglieder sowie die Zweidrittelmehrheit von deren Stimmanteilen maßgeblich.“
* **§ 70a Abs 1 ForstG:** „Genossenschaftsorgane sind jedenfalls die Mitgliederversammlung, der Obmann und dessen Stellvertreter.“
  „Übersteigt die Mitgliederzahl zehn, ist auch ein Vorstand einzurichten, der zumindest aus dem Obmann und seinem Stellvertreter
  besteht.“
* **§ 70a Abs 2 ForstG:** „Die Mitgliederversammlung ist zumindest alle drei Jahre einzuberufen.“
* **§ 70a Abs 4 ForstG:** „genügt – vorbehaltlich anders lautender Satzungsbestimmungen – die einfache Mehrheit der gesamten
  Stimmanteile.“ „Das Ergebnis der Wahl von Organen ist der Behörde binnen vier Wochen mitzuteilen.“
* **§ 70a Abs 7 ForstG:** „Die Abstimmung im Vorstand erfolgt nach Köpfen.“ „Für einen Vorstandsbeschluss ist die einfache Mehrheit aller
  Vorstandsmitglieder erforderlich.“ „Bei Stimmengleichheit entscheidet der Obmann.“
* **§ 70a Abs 8 ForstG:** „Sofern die Satzung nicht anderes bestimmt, beträgt die Funktionsdauer der gewählten Genossenschaftsorgane sechs
  Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 auf der RIS-Webseite nach der Norm „ForstG 1975 §70a“: VwGH keine Treffer, OGH keine Treffer; § 70 Abs 5
nicht abgefragt.

## Lesarten

* „Einfache Mehrheit der gesamten Stimmanteile“: mehr als die Hälfte aller Stimmanteile der Genossenschaft, nicht nur der abgegebenen.
* Beim Vorstand verlangt der Text die einfache Mehrheit aller Mitglieder und lässt bei Stimmengleichheit den Obmann entscheiden. Bei
  Gleichstand aller Vorstandsmitglieder (etwa 2 zu 2 von 4) entscheidet der Obmann. Fehlen Stimmen und stehen die abgegebenen gleich
  (1 zu 1 von 5), ist offen, ob der Stichentscheid die fehlende Mehrheit ersetzt.
* Bei der Abs-4-Frist beginnen die vier Wochen mit dem Tag der Wahl.

## Nicht modelliert

Die Aufsicht (§ 73), Satzungsinhalt (§ 70 Abs 2 und 3), Beschluss der ersten Satzung (§ 70 Abs 1), Genehmigung durch die Behörde (§ 70 Abs 4), die
Aufgaben der Versammlung und des Obmanns (§ 70a Abs 2 und 6), die Ausnahmen der Satzung nach § 70a Abs 3, 4, 5 und 8 außer als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 70 Abs 5 und 70a ForstG (Vorstand, Mehrheiten, Satzungsänderung, Funktionsdauer) | `satzung_zweite_runde`, `forst_vorstand_gleichstand`

namespace AustrianLawLean.ForstG.Genossenschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ForstG.Waldbrandkosten (rechtzeitig)

/-- Erster Tag der geltenden Regelung der Organe. -/
def inKraft : Datum := ⟨2013, 6, 21⟩

/-! @nicht-modelliert 10010371/p70/abs1: Beschluss der ersten Satzung. -/

/-! @nicht-modelliert 10010371/p70/abs2: Pflichtinhalt der Satzung. -/

/-! @nicht-modelliert 10010371/p70/abs3: Gliederung in der Satzung. -/

/-! @nicht-modelliert 10010371/p70/abs4: Genehmigung der Satzung; die Genehmigung ist Eingabe. -/

/-! @nicht-modelliert 10010371/p70a/abs1/satz1: Aufzählung der Mindestorgane ohne eigene Rechtsfolge. -/

/-! @nicht-modelliert 10010371/p70a/abs2/satz2: Überschrift der Aufgabenliste („Ihr obliegt insbesondere“). -/

/-! @nicht-modelliert 10010371/p70a/abs2/z1: Aufgabe der Mitgliederversammlung (Satzung und Satzungsänderung); das Zustandekommen rechnet
    `satzungsaenderung`. -/

/-! @nicht-modelliert 10010371/p70a/abs2/z2: Aufgabe der Mitgliederversammlung (Maßstab und Schlüssel der Kosten), eine nicht abschließende
    Zuständigkeitsregel ohne gerechnete Folge. -/

/-! @nicht-modelliert 10010371/p70a/abs2/z3: Aufgabe der Mitgliederversammlung (Wahl des Obmanns und weiterer Mitglieder), eine
    Zuständigkeitsregel; die Mehrheit rechnet `versammlungsbeschluss`. -/

/-! @nicht-modelliert 10010371/p70a/abs2/z4: Aufgabe der Mitgliederversammlung (Gebarungsprüfung und Entlastung), eine Zuständigkeitsregel
    ohne Zahl und Frist. -/

/-! @nicht-modelliert 10010371/p70a/abs4/satz2: Verweis, dass § 70 Abs 1 und 5 unberührt bleiben; § 70 Abs 5 rechnet `satzungsaenderung`. -/

/-! @nicht-modelliert 10010371/p70a/abs6/satz1: Einleitung der Aufgabenliste des Obmanns. -/

/-! @nicht-modelliert 10010371/p70a/abs6/z1: Vorsitzführung als Zuständigkeit des Obmanns ohne gerechnete Folge. -/

/-! @nicht-modelliert 10010371/p70a/abs6/z2: Vertretung nach außen als Zuständigkeit ohne gerechnete Folge. -/

/-! @nicht-modelliert 10010371/p70a/abs6/s1: Vertretung durch den Stellvertreter bei Verhinderung; die Verhinderung ist eine Tatsache,
    Rechte und Pflichten gehen über. -/

/-! @nicht-modelliert 10010371/p70a/abs7/satz5: Zulässigkeit von Umlaufbeschlüssen, ohne Voraussetzungen und ohne gerechnete Folge. -/

/-! @nicht-modelliert 10010371/p70a/abs3: Stimmenverhältnis nach dem Kostenschlüssel. -/

/-! @nicht-modelliert 10010371/p70a/abs5: Zulässigkeit von Umlaufbeschlüssen. -/

/-- § 70a Abs 1: Ist ein Vorstand einzurichten? Erst über zehn Mitglieder.
    @key 10010371/p70a/abs1/satz2 -/
def vorstandPflicht (mitglieder : Nat) : Bool := decide (10 < mitglieder)

/-- § 70a Abs 6 Z 3 und Abs 7 Satz 1: Wer führt die Geschäfte? -/
inductive Geschaeftsfuehrung where
  | obmann | vorstand
  deriving DecidableEq, Repr

/-- § 70a Abs 6 Z 3, Abs 7 Satz 1.
    @key 10010371/p70a/abs6/z3
    @key 10010371/p70a/abs7/satz1 -/
def geschaeftsfuehrung (mitglieder : Nat) : Geschaeftsfuehrung :=
  if vorstandPflicht mitglieder then .vorstand else .obmann

/-- § 70a Abs 2 Satz 1: Ist die Versammlung am Tag `heute` nach der letzten am Tag `letzte` überfällig? Ein Ende am freien Tag rückt
    (`Waldbrandkosten.rechtzeitig`).
    @key 10010371/p70a/abs2/satz1 -/
def versammlungUeberfaellig (letzte heute : Datum) : Wertung := Wertung.nicht (rechtzeitig (Datum.plusJahre letzte 3) heute)

/-- § 70a Abs 4 Satz 1: Kommt ein Beschluss oder eine Wahl zustande, wenn die Satzung nichts anderes bestimmt? Nötig ist mehr als die
    Hälfte aller Stimmanteile. **Nicht** für Satzungsänderungen (`satzungsaenderung`, § 70 Abs 5) und die erste Satzung (Abs 1), die
    unberührt bleiben. `satzungAbweichend`: Die Satzung regelt es anders (nicht modelliert: `offen`). Mehr Ja-Anteile als Anteile
    überhaupt: `offen`. `none` vor dem 21. Juni 2013.
    @key 10010371/p70a/abs4/satz1 -/
def versammlungsbeschluss (tag : Datum) (ja gesamt : Nat) (satzungAbweichend : Wertung := .offen) : Option Wertung :=
  if Datum.lt tag inKraft then none
  else some (match satzungAbweichend with
    | .nein => if gesamt < ja then .offen else Wertung.ofBool (decide (gesamt < 2 * ja))
    | _ => .offen)

/-- § 70a Abs 7 Satz 3 und 4: Vorstandsbeschluss nach Köpfen. `gesamt`: alle Vorstandsmitglieder; `obmannJa`: Der Obmann stimmt mit Ja.
    `none`: mehr Stimmen als Mitglieder oder Beschluss vor dem 21. Juni 2013.
    @key 10010371/p70a/abs7/satz2
    @key 10010371/p70a/abs7/satz3
    @key 10010371/p70a/abs7/satz4 -/
def vorstandsbeschluss (tag : Datum) (ja nein gesamt : Nat) (obmannJa : Bool) : Option Wertung :=
  if Datum.lt tag inKraft || decide (gesamt < ja + nein) then none
  else if gesamt < 2 * ja then some .ja
  else if ja = nein ∧ 0 < ja then
    if ja + nein = gesamt then some (Wertung.ofBool obmannJa)
    else if obmannJa then some .offen else some .nein
  else some .nein

/-- § 70a Abs 4 Satz 3: Letzter Tag der Mitteilung des Wahlergebnisses (rechnerisch).
    @key 10010371/p70a/abs4/satz3 -/
def mitteilungsEnde (wahl : Datum) : Datum := Datum.plusTage wahl 28

/-- § 70a Abs 8 Satz 1: Ende der Funktionsdauer (rechnerisch). `none`, wenn nicht feststeht, dass die Satzung nichts anderes bestimmt.
    @key 10010371/p70a/abs8/satz1 -/
def funktionsdauerEnde (amtsantritt : Datum) (satzungAbweichend : Wertung := .offen) : Option Datum :=
  if satzungAbweichend = .nein then some (Datum.plusJahre amtsantritt 6) else none

/-! @nicht-modelliert 10010371/p70a/abs8/satz2: Die bisherigen Organe bleiben bis zum Amtsantritt der neu gewählten im Amt; dafür ist
    nichts zu rechnen. -/

/-! ## Satzungsänderung (§ 70 Abs 5) -/

/-- Die Zahlen der Abstimmung. `zustimmend` und `mitglieder` sind Köpfe, `flaecheZustimmendM2` und `flaecheM2` Waldflächen; die
    `anwesend…`-Felder betreffen die Mitgliederversammlung. -/
structure Abstimmung where
  mitglieder : Nat
  zustimmend : Nat
  flaecheM2 : Nat
  flaecheZustimmendM2 : Nat
  anwesend : Nat
  anwesendZustimmend : Nat
  stimmanteileAnwesend : Nat
  stimmanteileZustimmend : Nat

/-- § 70 Abs 5 Satz 1: Mehrheit aller Mitglieder, deren Waldfläche mindestens zwei Drittel ausmacht. -/
def ersterWeg (a : Abstimmung) : Bool :=
  decide (a.mitglieder < 2 * a.zustimmend ∧ 2 * a.flaecheM2 ≤ 3 * a.flaecheZustimmendM2)

/-- § 70 Abs 5 Satz 2: Zweidrittelmehrheit der Anwesenden und ihrer Stimmanteile. -/
def zweiterWeg (a : Abstimmung) : Bool :=
  decide (0 < a.anwesend ∧ 2 * a.anwesend ≤ 3 * a.anwesendZustimmend ∧
    2 * a.stimmanteileAnwesend ≤ 3 * a.stimmanteileZustimmend)

/-- § 70 Abs 5: Ist die Satzungsänderung wirksam? `satzungAbweichend` wie oben; `genehmigt`: Die Behörde hat sie nach Abs 4 genehmigt
    (Satz 3). `none`: vor dem 21. Juni 2013 oder unmögliche Zahlen (mehr Zustimmende als vorhanden).
    @key 10010371/p70/abs5 -/
def satzungsaenderung (tag : Datum) (a : Abstimmung) (genehmigt : Wertung) (satzungAbweichend : Wertung := .offen) : Option Wertung :=
  if Datum.lt tag inKraft || decide (a.mitglieder < a.zustimmend ∨ a.flaecheM2 < a.flaecheZustimmendM2 ∨ a.mitglieder < a.anwesend ∨
      a.anwesend < a.anwesendZustimmend ∨ a.stimmanteileAnwesend < a.stimmanteileZustimmend) then none
  else some (match satzungAbweichend with
    | .nein => Wertung.und (Wertung.ofBool (ersterWeg a || zweiterWeg a)) genehmigt
    | _ => Wertung.und .offen genehmigt)

/-! ## Sätze -/

/-- Ein Vorstand ist genau bei mehr als zehn Mitgliedern Pflicht: bei zehn nicht, bei elf schon. -/
theorem vorstand_ab_elf : vorstandPflicht 10 = false ∧ vorstandPflicht 11 = true := by decide

/-- Vier Vorstandsmitglieder, zwei gegen zwei: Der Obmann entscheidet. Fünf Mitglieder, ein Ja und ein Nein mit Obmann-Ja: offen. -/
theorem forst_vorstand_gleichstand :
    vorstandsbeschluss ⟨2026, 1, 1⟩ 2 2 4 true = some .ja ∧ vorstandsbeschluss ⟨2026, 1, 1⟩ 2 2 4 false = some .nein ∧
      vorstandsbeschluss ⟨2026, 1, 1⟩ 1 1 5 true = some .offen ∧ vorstandsbeschluss ⟨2026, 1, 1⟩ 3 0 5 false = some .ja ∧
      vorstandsbeschluss ⟨2026, 1, 1⟩ 2 0 5 true = some .nein := by decide +kernel

/-- Mehr Ja-Stimmen als die Hälfte aller Vorstandsmitglieder reichen immer, auch ohne Obmann. -/
theorem vorstand_absolute_mehrheit (tag : Datum) (ja nein gesamt : Nat) (o : Bool) (ht : Datum.lt tag inKraft = false)
    (h : gesamt < 2 * ja) (hg : ja + nein ≤ gesamt) : vorstandsbeschluss tag ja nein gesamt o = some .ja := by
  unfold vorstandsbeschluss
  rw [ite_eq_right (by simp [ht]; omega), ite_eq_left h]

/-- Beispiel: Die Mehrheit der Köpfe hält nur ein Drittel der Waldfläche. -/
def beispielAbstimmung : Abstimmung :=
  { mitglieder := 20, zustimmend := 11, flaecheM2 := 300000, flaecheZustimmendM2 := 100000, anwesend := 12,
    anwesendZustimmend := 8, stimmanteileAnwesend := 90, stimmanteileZustimmend := 60 }

/-- Fällt der erste Weg wegen der Waldfläche aus, kann die Änderung dennoch mit zwei Dritteln der Anwesenden zustande kommen. -/
theorem satzung_zweite_runde :
    ersterWeg beispielAbstimmung = false ∧ satzungsaenderung ⟨2026, 1, 1⟩ beispielAbstimmung .ja .nein = some .ja ∧
      satzungsaenderung ⟨2026, 1, 1⟩ beispielAbstimmung .nein .nein = some .nein := by decide +kernel

/-- Ohne Genehmigung der Behörde ist eine Satzungsänderung nie wirksam, auch nicht bei offener Satzung. -/
theorem ohne_genehmigung_nein (tag : Datum) (a : Abstimmung) (s : Wertung) (r : Wertung)
    (h : satzungsaenderung tag a .nein s = some r) : r = .nein := by
  unfold satzungsaenderung at h
  split at h
  · cases h
  · cases h
    cases s <;> simp [Wertung.und]
    cases (ersterWeg a || zweiterWeg a) <;> rfl

example : geschaeftsfuehrung 25 = .vorstand := by decide
example : versammlungUeberfaellig ⟨2023, 5, 10⟩ ⟨2026, 5, 12⟩ = .ja := by decide +kernel
example : versammlungUeberfaellig ⟨2023, 5, 10⟩ ⟨2026, 5, 11⟩ = .nein := by decide +kernel
example : versammlungsbeschluss ⟨2026, 1, 1⟩ 51 100 .nein = some .ja ∧ versammlungsbeschluss ⟨2026, 1, 1⟩ 50 100 .nein = some .nein := by
  decide +kernel
example : versammlungsbeschluss ⟨2013, 6, 20⟩ 60 100 .nein = none := by decide +kernel
example : versammlungsbeschluss ⟨2026, 1, 1⟩ 60 100 = some .offen := by decide +kernel
example : mitteilungsEnde ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ := by decide +kernel
example : funktionsdauerEnde ⟨2020, 1, 1⟩ .nein = some ⟨2026, 1, 1⟩ ∧ funktionsdauerEnde ⟨2020, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.ForstG.Genossenschaft
