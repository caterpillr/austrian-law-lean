import AustrianLawLean.ASVG.Zusatzbeitrag51d
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# GSVG: Besondere Beitragsgrundlagen und Zusatzbeitrag (§§ 26 Abs 1 und 2, 26a, 27c, 27e)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 26 (`NOR40071077`), § 26a
(`NOR40182368`), § 27c (`NOR40210879`), § 27e (`NOR40182369`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht. Beträge
2027: Kundmachung BGBl. II Nr. 386/2026. § 26 Abs 3 bis 7 (Mehrfachversicherung) steht in `GSVG.Mehrfachversicherung`.

Zitate:
* **§ 26 Abs 1 GSVG** (`NOR40071077`): „durch ein Elementarereignis wie Hochwasser, Erdrutsch, Vermurung oder Lawinen oder auf
  Grund von Maßnahmen der Gebietskörperschaften auf dem Gebiete des Bauwesens“, „oder auf Grund von Maßnahmen nach dem
  Epidemiegesetz 1950“, „so ist über Antrag dieser Durchschnitt der Ermittlung der Beitragsgrundlage in der Pensionsversicherung
  zugrunde zu legen.“ Abs 2: „binnen einem Jahr ab dem Zeitpunkt des Eintrittes der Fälligkeit der Beiträge für den ersten
  Kalendermonat jenes Zeitraumes“.
* **§ 26a GSVG** (`NOR40182368`): „Beitragsgrundlage für die nach § 3 Abs. 3 Z 3 Pflichtversicherten ist das Übergangsgeld.“
  Für die Ausbildungsdienst Leistenden „133 % des Monatsgeldes“, für Z 3a „das Dreißigfache des täglichen Wochengeldes nach
  § 102a Abs. 5.“
* **§ 27c Abs 1 Satz 1 GSVG** (`NOR40210879`): „Für Angehörige (§ 83) ist ein Zusatzbeitrag im Ausmaß von 3,4% der für den
  Versicherten (die Versicherte) heranzuziehenden Beitragsgrundlage (Pension) zu leisten“. Abs 4 Satz 2: „Eine besondere soziale
  Schutzbedürftigkeit liegt jedenfalls dann vor, wenn das Nettoeinkommen im Sinne des § 149 des (der) Versicherten den Richtsatz
  nach § 150 Abs. 1 lit. a sublit. aa nicht übersteigt.“
* **§ 27e GSVG** (`NOR40182369`): „mit 22,8% der Beitragsgrundlage (§ 26a) zu bemessen“; für Z 4 und 5 „zu 75% aus Mitteln des
  Familienlastenausgleichsfonds und zu 25% aus Mitteln des Bundes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: `GSVG § 27c`, VwGH, null Treffer. §§ 26 Abs 1 und 2, 26a und 27e nicht ausgewertet.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. **Wortlautfrage:** § 27c Abs 1 Satz 1 verweist für die Ermittlung der
Beitragsgrundlage auf § 21 AlVG (Bemessung des Arbeitslosengeldes); für Selbständige ist nicht erkennbar, wie das passt. Die
Grundlage ist hier Eingabe.

## Befunde

* **Zusatzbeitrag für mitversicherte Angehörige (`zusatz_beispiele`):** 3,4 Prozent der Beitragsgrundlage; keiner für Kinder,
  Enkel und Pflegende, für Personen, die Kinder erziehen oder mindestens vier Jahre erzogen haben, und ab Pflegegeldstufe 3.
* **Besondere Schutzbedürftigkeit unter dem Richtsatz (`zusatz_richtsatz`):** bis zum Richtsatz (2026: 2 064,12 Euro, 2027:
  2 132,24 Euro netto) muss der Träger absehen oder herabsetzen; darüber entscheiden die Richtlinien.
* **Teilversicherte (`teil_beispiele`):** 22,8 Prozent der besonderen Grundlage, getragen vom Bund oder aus den Mitteln, die
  § 27e nennt.

**Annahmen:** (1) Beträge in Cent. (2) Ob ein Ereignis ein Elementarereignis ist, das § 26 nur mit Beispielen umschreibt, ist
eine Wertung. (3) Ob die Jahresfrist nach § 26 Abs 2 an einem freien Tag rückt, ist offen.

## Nicht modelliert

* Die Anpassung des Festbetrags nach § 26a Satz 4 (Aufwertungszahl und § 51): es stehen die kundgemachten Jahreswerte 2017 bis
  2027.

@nicht-modelliert p26a/t1/satz5: Anmerkung des RIS mit den Jahreswerten, in `festbetrag` übernommen
@nicht-modelliert p27c/abs1/satz2: Der Zusatzbeitrag entfällt allein auf die versicherte Person, sie zahlt ihn; der Schuldner wirkt in Abs 2
@nicht-modelliert p27c/abs2/satz1: Verweis auf alle Vorschriften für Krankenversicherungsbeiträge, hier nicht einzeln
@nicht-modelliert p27c/abs2/satz2: Die versicherte Person schuldet selbst und zahlt auf eigene Gefahr; Zahlungsweg
@nicht-modelliert p27c/abs2/satz3: Auf Antrag Einbehalt von der Pension; Zahlungsweg ohne Änderung des Betrags
@nicht-modelliert p27c/abs3/satz1: Einleitung der Z 1 bis 3, gerechnet in `befreit`
@nicht-modelliert p27c/abs3/z3/satz2: RIS-Anmerkung, Z 4 aufgehoben
@nicht-modelliert p27e/t1/satz2: Einleitung der Z 1 bis 2, gerechnet in `traeger`

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py` (31. 12. 2026); `festbetraege` hält die Jahreswerte. Verblieben ist die Wertung zur Meldung des Karfreitags `.ja` statt `.offen` (beide ergeben dieselben Ergebnisse, nur `.nein` weicht ab) in `antragRechtzeitig`.
`befreit` hat keinen gültigen Mutanten.

-/

-- Modultabelle: §§ 26, 26a, 27c, 27e GSVG, BGBl. II Nr. 386/2026 | `zusatz_beispiele`, `zusatz_richtsatz`, `teil_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.BeitraegeBesondere

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 26 Abs 1 und 2: Minderung durch Elementarereignis -/

/-- Ursache des Entfalls oder der Minderung der Einkünfte. `elementarereignis`: die Wertung, ob es eines „wie“ die genannten ist. -/
inductive Ursache where
  | elementarereignis (w : Wertung)
  | bauMassnahme
  | epidemiegesetz
  | tierseuchengesetz
  | sonstige
  deriving DecidableEq, Repr

/-- § 26 Abs 1: Wird statt der tatsächlichen Einkünfte der Durchschnitt der letzten drei Jahre vor der ersten Minderung in der
    Pensionsversicherung herangezogen? Nur auf rechtzeitigen Antrag (`antragRechtzeitig`, Abs 2), nur wenn die Einkünfte unter diesen
    Durchschnitt gesunken sind.
    @key p26/abs1 -/
def durchschnittStattEinkuenfte (u : Ursache) (unterDurchschnitt antrag : Bool) (rechtzeitig : Wertung) : Wertung :=
  if !(unterDurchschnitt && antrag) then .nein
  else Wertung.und rechtzeitig (match u with
    | .elementarereignis w => w
    | .bauMassnahme => .ja
    | .epidemiegesetz => .ja
    | .tierseuchengesetz => .ja
    | .sonstige => .nein)

/-- § 26 Abs 2: Antrag binnen einem Jahr ab Fälligkeit der Beiträge für den ersten betroffenen Kalendermonat.
    @key p26/abs2 -/
def antragRechtzeitig (ersteFaelligkeit antragstag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (ersteFaelligkeit.plusJahre 1) antragstag

/-! ## § 26a: Beitragsgrundlage der Teilversicherten -/

/-- Die Gruppen der Teilversicherten nach § 3 Abs 3, für die § 26a eine eigene Grundlage nennt. -/
inductive Teilart where
  /-- Z 1 lit a, Z 2 und Z 4: fester Betrag. -/
  | festbetrag
  /-- Z 3: Übergangsgeld in Cent. -/
  | uebergangsgeld (cent : Nat)
  /-- Z 1 lit b, Ausbildungsdienst: Monatsgeld samt Zulagen und Vergütungen in Cent. -/
  | ausbildungsdienst (cent : Nat)
  /-- Z 3a, Wochengeld: tägliches Wochengeld nach § 102a Abs 5 in Cent. -/
  | wochengeld (tag : Nat)
  /-- Z 5: Familienzeitbonus in Cent. -/
  | familienzeit (cent : Nat)
  deriving DecidableEq, Repr

/-- § 26a Satz 1 und 4 mit Anm. 1: der kundgemachte feste Betrag des Jahres in Cent, sonst `none`. 2027: BGBl. II Nr. 386/2026. -/
def festbetrag : Nat → Option Nat
  | 2017 => some 177670 | 2018 => some 182822 | 2019 => some 186478 | 2020 => some 192259 | 2021 => some 198604
  | 2022 => some 202775 | 2023 => some 209061 | 2024 => some 216378 | 2025 => some 230010 | 2026 => some 246801
  | 2027 => some 258154 | _ => none

/-- § 26a: Grundlage in Hundertstel Cent (der Ausbildungsdienst hat 133 %); `none` für den Festbetrag ohne kundgemachtes Jahr.
    @key p26a/t1/satz1
    @key p26a/t1/satz2
    @key p26a/t1/satz3
    @key p26a/t1/satz4 -/
def teilBglMal100 (jahr : Nat) : Teilart → Option Nat
  | .festbetrag => (festbetrag jahr).map (· * 100)
  | .uebergangsgeld c => some (c * 100)
  | .ausbildungsdienst c => some (c * 133)
  | .wochengeld t => some (30 * t * 100)
  | .familienzeit c => some (c * 100)

/-! ## § 27e: Beitrag der Teilversicherten -/

/-- § 27e Satz 1: 22,8 % der Grundlage in Zehntausendstel des Betrags je Hundertstel: Cent mal 100 mal 228.
    @key p27e/t1/satz1 -/
def teilBeitrag (bglMal100 : Nat) : Nat := bglMal100 * 228

/-- Wer die Beiträge für Teilversicherte trägt. -/
inductive Traeger where
  | bund
  | landesverteidigung
  /-- 75 % Familienlastenausgleichsfonds, 25 % Bund. -/
  | flafUndBund
  deriving DecidableEq, Repr

/-- § 27e Z 1 bis 2: `zifferP3` 1 bis 5 wie in § 3 Abs 3; `ausbildung` unterscheidet Z 1 lit a und lit b, `z3a` Z 3a (als `3`).
    @key p27e/z1
    @key p27e/z1a
    @key p27e/z2 -/
def traeger (zifferP3 : Nat) (ausbildung : Bool) : Option Traeger :=
  match zifferP3 with
  | 1 => if ausbildung then some .landesverteidigung else some .bund
  | 2 => some .bund
  | 3 => some .bund
  | 4 => some .flafUndBund
  | 5 => some .flafUndBund
  | _ => none

/-! ## § 27c: Zusatzbeitrag für Angehörige -/

/-- Folge des § 27c. -/
inductive Folge where
  | keiner
  /-- Der Träger hat abzusehen oder herabzusetzen. -/
  | erlassenOderHerabgesetzt
  /-- Über dem Richtsatz: Schutzbedürftigkeit nach den Richtlinien möglich. -/
  | offenNachRichtlinien
  deriving DecidableEq, Repr

/-- § 27c Abs 3: kein Zusatzbeitrag für die genannten Angehörigen (§ 83 Abs 2 Z 2 bis 6, Abs 4 und 8a), Kindererziehende (auch mit
    mindestens vier Jahren) und ab Pflegegeldstufe 3 (`ASVG.Zusatzbeitrag51d.befreit`, gleicher Aufbau).
    @key p27c/abs3/z1
    @key p27c/abs3/z2
    @key p27c/abs3/z3/satz1 -/
def befreit (l : ASVG.Zusatzbeitrag51d.Lage) : Bool := ASVG.Zusatzbeitrag51d.befreit l

/-- § 27c Abs 4: Richtsatz nach § 150 Abs 1 lit a sublit aa je Jahr in Cent (BGBl. II Nr. 386/2026 für 2027). -/
def richtsatz : Nat → Option Nat
  | 2026 => some 206412
  | 2027 => some 213224
  | _ => none

/-- § 27c Abs 1, 3 und 4: Folge im Jahr; `none`, wenn für das Jahr kein Richtsatz vorliegt und es darauf ankommt. Das
    Nettoeinkommen ist das der versicherten Person (§ 149).
    @key p27c/abs4/satz1
    @key p27c/abs4/satz2 -/
def folge (jahr : Nat) (l : ASVG.Zusatzbeitrag51d.Lage) : Option Folge :=
  if befreit l then some .keiner
  else (richtsatz jahr).map fun r => if l.nettoCent ≤ r then .erlassenOderHerabgesetzt else .offenNachRichtlinien

/-- § 27c Abs 1 Satz 1: 3,4 % der Beitragsgrundlage (Pension) in Tausendstel Cent; eine Rundung nennt der Text nicht.
    @key p27c/abs1/satz1 -/
def zusatzMal1000 (bgl : Nat) : Nat := bgl * 34

/-- Befund: 3,4 Prozent; keiner für die befreiten Angehörigen. -/
theorem zusatz_beispiele :
    zusatzMal1000 300000 = 10200000 ∧ befreit ⟨true, false, 0, 0, 0⟩ = true ∧ befreit ⟨false, true, 0, 0, 0⟩ = true ∧
    befreit ⟨false, false, 4, 0, 0⟩ = true ∧ befreit ⟨false, false, 3, 2, 0⟩ = false ∧ befreit ⟨false, false, 0, 3, 0⟩ = true := by
  decide

/-- Befund: Unter dem Richtsatz ist abzusehen oder herabzusetzen, darüber entscheiden die Richtlinien. -/
theorem zusatz_richtsatz :
    folge 2026 ⟨false, false, 0, 0, 206412⟩ = some .erlassenOderHerabgesetzt ∧
    folge 2026 ⟨false, false, 0, 0, 206413⟩ = some .offenNachRichtlinien ∧
    folge 2027 ⟨false, false, 0, 0, 213224⟩ = some .erlassenOderHerabgesetzt ∧
    folge 2027 ⟨false, false, 0, 0, 213225⟩ = some .offenNachRichtlinien ∧
    folge 2025 ⟨false, false, 0, 0, 0⟩ = none ∧ folge 2025 ⟨true, false, 0, 0, 0⟩ = some .keiner := by
  decide

/-- Befund: Die Beitragsgrundlage nach § 26a und die 22,8 % der Teilversicherten. -/
theorem teil_beispiele :
    teilBglMal100 2026 .festbetrag = some 24680100 ∧ teilBglMal100 2027 .festbetrag = some 25815400 ∧
    teilBglMal100 2016 .festbetrag = none ∧ teilBglMal100 2028 .festbetrag = none ∧
    teilBglMal100 2026 (.uebergangsgeld 100000) = some 10000000 ∧ teilBglMal100 2026 (.ausbildungsdienst 100000) = some 13300000 ∧
    teilBglMal100 2027 (.wochengeld 7463) = some 22389000 ∧ teilBglMal100 2026 (.familienzeit 5000) = some 500000 ∧
    teilBeitrag 24680100 = 5627062800 := by
  decide

example : durchschnittStattEinkuenfte (.elementarereignis .ja) true true .ja = .ja ∧
    durchschnittStattEinkuenfte (.elementarereignis .offen) true true .ja = .offen ∧
    durchschnittStattEinkuenfte .bauMassnahme true true .ja = .ja ∧ durchschnittStattEinkuenfte .epidemiegesetz true true .ja = .ja ∧
    durchschnittStattEinkuenfte .tierseuchengesetz true true .ja = .ja ∧ durchschnittStattEinkuenfte .sonstige true true .ja = .nein ∧
    durchschnittStattEinkuenfte .bauMassnahme false true .ja = .nein ∧ durchschnittStattEinkuenfte .bauMassnahme true false .ja = .nein ∧
    durchschnittStattEinkuenfte .bauMassnahme true true .nein = .nein ∧
    durchschnittStattEinkuenfte .bauMassnahme true true .offen = .offen := by
  decide

example : antragRechtzeitig ⟨2027, 2, 26⟩ ⟨2028, 2, 26⟩ = .ja ∧ antragRechtzeitig ⟨2027, 2, 26⟩ ⟨2028, 2, 29⟩ = .nein := by
  decide +kernel

example : traeger 1 false = some .bund ∧ traeger 1 true = some .landesverteidigung ∧ traeger 2 false = some .bund ∧
    traeger 3 false = some .bund ∧ traeger 4 false = some .flafUndBund ∧ traeger 5 false = some .flafUndBund ∧
    traeger 6 false = none := by decide

/-- Die Jahreswerte nach § 26a in Cent; davor und danach kein Wert. -/
theorem festbetraege :
    [2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026, 2027, 2028].map festbetrag =
      [none, some 177670, some 182822, some 186478, some 192259, some 198604, some 202775, some 209061, some 216378,
       some 230010, some 246801, some 258154, none] := by decide

end AustrianLawLean.GSVG.BeitraegeBesondere
