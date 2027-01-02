import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Solidarfonds und Qualitätssicherungsgesellschaft (§§ 118, 118a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 118 (`NOR40114453`), § 118a (`NOR40258976`).

Zitate:
* **§ 118 Abs 1** (Auszug): „… zum Zweck der finanziellen Unterstützung und Entlastung von Patienten, die durch schuldhaftes
  widerrechtliches ärztliches Handeln durch freiberuflich tätige Ärzte einschließlich Gesellschafter von Gruppenpraxen einen
  Schaden erlitten haben und für die keine Aussicht besteht, in angemessener Zeit eine anderweitige angemessene
  Entschädigung, insbesondere aus der Berufshaftpflichtversicherung des Arztes, zu erhalten, einen Solidarfonds einzurichten.“
* **§ 118 Abs 3:** Näheres hat die Österreichische Ärztekammer in der Satzung oder in einer gesonderten Verordnung zu regeln.

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze). Justiz: kein Treffer zu § 118 (beide Schreibweisen) und zur Volltextsuche
`Solidarfonds und Ärztekammer`; VwGH: kein Treffer. VfGH: vier Treffer, drei davon
nicht zum Solidarfonds (G237/2022 Disziplinarrecht; G312/96 und G38/99 alte Fassung des § 118). Gelesen (nur Rechtssatz):
* **VfGH G187/06** (2007-10-10, `ECLI:AT:VFGH:2007:G187.2006`): Die Pflicht zur Einrichtung des Solidarfonds (damals § 118
  Abs 3a) ist keine unverhältnismäßige Eigentumsbeschränkung; der Fonds ist rechtlich unselbständig. Dass er Fehler angestellter Ärzte nicht erfasst, ist nach
  dem Leitsatz sachlich gerechtfertigt.

## Spannungen

### Kein ausdrücklicher Rechtsanspruch

**Art:** Wortlaut. **Wortlaut:** § 118 Abs 1 verlangt die Einrichtung eines Fonds „zum Zweck der finanziellen Unterstützung“; ob
die Patientin eine Leistung verlangen kann, sagt das Gesetz nicht. Das Nähere regelt die Satzung oder eine Verordnung.
**Modell:** `leistung` bleibt ohne die Regeln der Satzung oder Verordnung offen.

## Annahmen

* „Schuldhaft“, „widerrechtlich“ und die Aussicht auf anderweitige angemessene Entschädigung in angemessener Zeit sind
  Wertungen.

## Nicht modelliert

* `@nicht-modelliert 10011138/p118/abs3: Regelungsauftrag an die Satzung oder Verordnung einschließlich der Leistungen für Schäden vor BGBl I Nr. 122/2006`
* `@nicht-modelliert 10011138/p118a/abs1/satz1: Errichtung der Qualitätssicherungsgesellschaft`
* `@nicht-modelliert 10011138/p118a/abs1/satz2: Vertretung in der Generalversammlung`
* `@nicht-modelliert 10011138/p118a/abs1/satz3: Organkompetenz der Generalversammlung`
* `@nicht-modelliert 10011138/p118a/abs1/satz4: Geschäftsführung`
* `@nicht-modelliert 10011138/p118a/abs1/satz5: Sitz- und Antragsrecht der Geschäftsführung`
* `@nicht-modelliert 10011138/p118a/abs3: Aufnahme der Fortbildungspflicht in die Ergebnisse der Evaluierung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118, 118a ÄrzteG (Solidarfonds, Übergang von Ersatzansprüchen), VfGH G187/06 | `aerzteg_solidarfonds_nicht_fuer_angestellte`, `aerzteg_anspruchsuebergang_hoechstens_aufwand`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Solidarfonds

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Schaden aus ärztlichem Handeln. -/
structure Schaden where
  /-- Der Arzt handelte freiberuflich (auch als Gesellschafter einer Gruppenpraxis). -/
  freiberuflich : Bool
  /-- Schuldhaft. -/
  schuldhaft : Wertung
  /-- Widerrechtlich. -/
  widerrechtlich : Wertung
  /-- Es besteht Aussicht, in angemessener Zeit eine andere angemessene Entschädigung zu erhalten. -/
  andereEntschaedigungInAussicht : Wertung
  deriving DecidableEq, Repr

/-- @key 10011138/p118/abs1
    § 118 Abs 1: Ist der Schaden vom Zweck des Solidarfonds erfasst? Nur bei freiberuflichem Handeln (auch in der
    Gruppenpraxis), Schuld, Rechtswidrigkeit und fehlender Aussicht auf angemessene andere Entschädigung. -/
def zweckErfasst (s : Schaden) : Wertung :=
  if !s.freiberuflich then .nein
  else (s.schuldhaft.und s.widerrechtlich).und s.andereEntschaedigungInAussicht.nicht

/-- Ob eine Leistung gewährt wird: erfasster Zweck und die Voraussetzungen der Satzung oder Verordnung (§ 118 Abs 3). -/
def leistung (s : Schaden) (satzungErfuellt : Wertung) : Wertung := (zweckErfasst s).und satzungErfuellt

/-- @key 10011138/p118/abs2
    § 118 Abs 2: Hat die Österreichische Ärztekammer geleistet, gehen Schadenersatzansprüche gegen Dritte bis zur Höhe ihres
    Aufwands auf sie über (Betrag in Cent). -/
def uebergegangen (leistungErbracht : Bool) (anspruchGegenDritte aufwand : Nat) : Nat :=
  if leistungErbracht then min anspruchGegenDritte aufwand else 0

/-- Alle fünf Jahre. -/
def evaluierungsIntervall : Nat := 5

/-- @key 10011138/p118a/abs2
    § 118a Abs 2: Die Gesellschaft evaluiert die niedergelassenen Ärzte samt Gruppenpraxen alle fünf Jahre; ist seit der
    letzten Evaluierung so viel Zeit vergangen, ist die nächste fällig. Das Gesetz sagt nicht, ab wann gezählt wird. -/
def evaluierungFaellig (niedergelassen : Bool) (jahreSeitLetzter : Nat) : Wertung :=
  if !niedergelassen then .offen else .ofBool (evaluierungsIntervall ≤ jahreSeitLetzter)

/-! ## Sätze und Beispiele -/

/-- Ein Fehler eines freiberuflichen Arztes ohne andere Entschädigung in Aussicht. -/
def muster : Schaden := ⟨true, .ja, .ja, .nein⟩

/-- Fehler einer Spitalsärztin im Dienstverhältnis erfasst der Solidarfonds nicht. -/
theorem aerzteg_solidarfonds_nicht_fuer_angestellte :
    zweckErfasst muster = .ja ∧ zweckErfasst { muster with freiberuflich := false } = .nein ∧
    zweckErfasst { muster with andereEntschaedigungInAussicht := .ja } = .nein := by decide

/-- Der übergegangene Anspruch ist durch den Aufwand der Kammer begrenzt. -/
theorem aerzteg_anspruchsuebergang_hoechstens_aufwand :
    uebergegangen true 50000 30000 = 30000 ∧ uebergegangen true 20000 30000 = 20000 ∧
    uebergegangen false 50000 30000 = 0 := by decide

example : zweckErfasst { muster with schuldhaft := .nein } = .nein ∧ zweckErfasst { muster with widerrechtlich := .nein } = .nein ∧
    zweckErfasst { muster with schuldhaft := .offen } = .offen ∧
    zweckErfasst { muster with andereEntschaedigungInAussicht := .offen } = .offen := by decide
example : leistung muster .offen = .offen ∧ leistung muster .ja = .ja ∧ leistung muster .nein = .nein ∧
    leistung { muster with freiberuflich := false } .offen = .nein := by decide
example : evaluierungFaellig true 5 = .ja ∧ evaluierungFaellig true 4 = .nein ∧ evaluierungFaellig false 9 = .offen := by decide

end AustrianLawLean.AerzteG.Solidarfonds
