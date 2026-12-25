import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Assistenzhunde und Therapiebegleithunde: Bezeichnung und Förderung (§ 39a BBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer `10008713`:
§ 39a (`NOR40263947`, seit 19. 7. 2024). Zum Vergleich gelesen: die Fassung am 18. Juli 2024 (`NOR40198310`): Dort verlangte
Abs 8 die positive Beurteilung mit demselben Gremium. Die Ausbildung des Hundes stand schon in Abs 1 (‚nach Absolvierung einer
speziellen Ausbildung‘), die des Therapiebegleithundes und seiner Halter in Abs 6a und 8a. Neu ist beim Assistenzhund die
ausdrückliche Ausbildung der Halterin oder des Halters.

Zitate:
* **§ 39a Abs 3 BBG:** „Als Assistenzhunde gelten Blindenführhunde, Servicehunde und Signalhunde nach Maßgabe der Absätze 4 bis 6
  und 7.“
* **§ 39a Abs 7 BBG:** „Hunde, die Aufgaben aus mehreren Bereichen erfüllen, werden nach der Hauptfunktion bezeichnet.“
* **§ 39a Abs 8 BBG:** „Voraussetzung für die Bezeichnung als „Assistenzhund“ und hinsichtlich der Gewährung einer finanziellen
  Unterstützung aus öffentlichen Mitteln zu dessen Anschaffung ist eine Ausbildung des Assistenzhundes und des
  Assistenzhundehalters oder der Assistenzhundehalterin, sowie die positive Beurteilung durch ein gemeinsames Gutachten von
  Sachverständigen, zu denen jedenfalls eine Person mit Behinderung gehören muss, die selber einen Hund in dem jeweiligen bzw. in
  einem ähnlichen Einsatzbereich nutzt.“
* **§ 39a Abs 8a BBG:** „Voraussetzung für die Bezeichnung als „Therapiebegleithund“ ist eine Ausbildung des
  Therapiebegleithundes und des Therapiebegleithundehalters oder der Therapiebegleithundehalterin, sowie die positive Beurteilung
  durch ein Gutachten von Sachverständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BBG §39a"` (Justiz), 0 Treffer.

## Befunde

* **Der Therapiebegleithund ist kein Assistenzhund:** Abs 3 nennt nur Blindenführ-, Service-
  und Signalhunde; die finanzielle Unterstützung des Abs 8 knüpft an die Bezeichnung als Assistenzhund.
* **Beim Assistenzhund muss im Sachverständigengremium jemand mit Behinderung sitzen, der selbst einen Hund nutzt, beim
  Therapiebegleithund nicht (`gremium_nur_beim_assistenzhund`).**

## Geltungsbeginn

§ 39a in dieser Fassung seit 19. Juli 2024 (§ 54 Abs 25 BBG); für frühere Stichtage antwortet das Modell `none`.

## Nicht modelliert

* @nicht-modelliert p39a/abs1: Begriff des Assistenzhundes (Gesundheit, Wesen, Ausbildung) als Beschreibung.
* @nicht-modelliert p39a/abs2: Zweck und Zusammenleben.
* @nicht-modelliert p39a/abs4: Aufgaben des Blindenführhundes (Beschreibung).
* @nicht-modelliert p39a/abs5: Aufgaben des Servicehundes (Beschreibung).
* @nicht-modelliert p39a/abs6: Aufgaben des Signalhundes (Beschreibung).
* @nicht-modelliert p39a/abs6a: Aufgaben des Therapiebegleithundes (Beschreibung).
* @nicht-modelliert p39a/abs7: Bei Aufgaben aus mehreren Bereichen zählt die Hauptfunktion; sie ist die Eingabe `Art`.
* @nicht-modelliert p39a/abs8/satz2: Beurteilungsgesichtspunkte.
* @nicht-modelliert p39a/abs8a/satz2: Beurteilungsgesichtspunkte.
* @nicht-modelliert p39a/abs9: Halterpflichten und vertragliche Qualitätssicherung.
* @nicht-modelliert p39a/abs10: beauftragte Institution und Richtlinien (nicht gelesen).

## Annahmen

Ob die seit 19. Juli 2024 ausdrücklich verlangte Ausbildung der Halterin oder des Halters auch für früher beurteilte
Assistenzhunde gilt, bleibt offen (`bbg_altbeurteilung_nur_halterausbildung_offen`): § 54 Abs 25 nennt keine Übergangsregel.
Alles, was schon vorher galt (positive Beurteilung, Gremium, Ausbildung des Hundes, beim Therapiebegleithund auch die der
Halter), wird auch bei früherer Beurteilung gerechnet.

Ob Hund und Halter „ausgebildet“ sind und das Gutachten „positiv“ ist, sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39a BBG: Assistenzhunde und Therapiebegleithunde | `gremium_nur_beim_assistenzhund`

namespace AustrianLawLean.BBG.Assistenzhunde

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 39a Abs 3 und 6a: die Arten. -/
inductive Art where
  /-- Blindenführhund. -/
  | blindenfuehrhund
  /-- Servicehund. -/
  | servicehund
  /-- Signalhund. -/
  | signalhund
  /-- Therapiebegleithund. -/
  | therapiebegleithund
  deriving DecidableEq, Repr

/-- § 39a Abs 3: Assistenzhunde. @key p39a/abs3 -/
def istAssistenzhund : Art → Bool
  | .therapiebegleithund => false
  | _ => true

/-- Entfaltet die Definition. (Ausgewiesen: folgt aus der Definition.) -/
theorem therapiehund_kein_assistenzhund : istAssistenzhund .therapiebegleithund = false := rfl

example : istAssistenzhund .blindenfuehrhund = true ∧ istAssistenzhund .servicehund = true ∧
    istAssistenzhund .signalhund = true := by decide

/-- Ausbildung und Gutachten. -/
structure Nachweis where
  /-- Ausbildung des Hundes. -/
  ausbildungHund : Wertung
  /-- Ausbildung der Halterin oder des Halters. -/
  ausbildungHalter : Wertung
  /-- Positive Beurteilung. -/
  positivBeurteilt : Wertung
  /-- Gemeinsames Gutachten mit einer Person mit Behinderung, die selbst einen solchen oder ähnlichen Hund nutzt. -/
  gremiumMitNutzer : Bool
  /-- Schon vor dem 19. 7. 2024 beurteilt (keine Übergangsregel gelesen). -/
  vorNovelleBeurteilt : Bool
  deriving Repr

/-- § 39a Abs 8 Satz 1 und Abs 8a Satz 1: Darf die Bezeichnung geführt werden? `none` vor dem 19. 7. 2024.
    Wurde ein Assistenzhund schon vorher beurteilt, ist nur offen, ob es auf die neu genannte Ausbildung der Halter ankommt.
    @key p39a/abs8/satz1 p39a/abs8a/satz1 -/
def bezeichnungZulaessig (stichtag : Datum) (art : Art) (n : Nachweis) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 7, 19⟩ then none
  else
    let halter := if n.vorNovelleBeurteilt && istAssistenzhund art then Wertung.oder n.ausbildungHalter .offen
      else n.ausbildungHalter
    some (Wertung.und n.ausbildungHund (Wertung.und halter (Wertung.und n.positivBeurteilt
      (Wertung.ofBool (!istAssistenzhund art || n.gremiumMitNutzer)))))

/-- § 39a Abs 8 Satz 1: Ist die Voraussetzung für die finanzielle Unterstützung zur Anschaffung eines Assistenzhundes erfüllt? Für
    den Therapiebegleithund nein, er ist kein Assistenzhund (Abs 3); über andere Förderungen sagt § 39a nichts. Die Voraussetzung ist
    kein Anspruch. `none` vor dem 19. 7. 2024. @key p39a/abs8/satz1 -/
def foerdervoraussetzung (stichtag : Datum) (art : Art) (n : Nachweis) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 7, 19⟩ then none
  else if istAssistenzhund art then bezeichnungZulaessig stichtag art n else some .nein

example : foerdervoraussetzung ⟨2024, 7, 18⟩ .therapiebegleithund ⟨.ja, .ja, .ja, true, false⟩ = none ∧
    foerdervoraussetzung ⟨2026, 1, 1⟩ .therapiebegleithund ⟨.ja, .ja, .ja, true, false⟩ = some .nein ∧
    foerdervoraussetzung ⟨2026, 1, 1⟩ .servicehund ⟨.ja, .ja, .ja, true, false⟩ = some .ja := by decide

/-- Vollständig ausgebildet und positiv beurteilt, aber ohne eine Person mit Behinderung im Gremium, nach der Novelle. -/
def muster : Nachweis := ⟨.ja, .ja, .ja, false, false⟩

/-- Früher beurteilt: Nur die Ausbildung der Halter bleibt offen; Gremium, Beurteilung und Hund zählen wie bisher. -/
theorem bbg_altbeurteilung_nur_halterausbildung_offen :
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund ⟨.ja, .nein, .ja, true, true⟩ = some .offen ∧
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund ⟨.ja, .nein, .ja, true, false⟩ = some .nein ∧
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund ⟨.ja, .ja, .ja, true, true⟩ = some .ja ∧
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund ⟨.nein, .ja, .ja, true, true⟩ = some .nein ∧
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund ⟨.ja, .nein, .nein, true, true⟩ = some .nein ∧
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund { muster with vorNovelleBeurteilt := true } = some .nein ∧
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .therapiebegleithund ⟨.ja, .nein, .ja, true, true⟩ = some .nein := by decide

theorem gremium_nur_beim_assistenzhund :
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund muster = some .nein ∧
    bezeichnungZulaessig ⟨2026, 12, 25⟩ .therapiebegleithund muster = some .ja := by decide

theorem vor_2024_unbekannt (a : Art) (n : Nachweis) : bezeichnungZulaessig ⟨2024, 7, 18⟩ a n = none := by
  have h : Datum.lt ⟨2024, 7, 18⟩ ⟨2024, 7, 19⟩ = true := by decide
  simp [bezeichnungZulaessig, h]

/-- Ohne Ausbildung des Hundes nie, auch nicht bei früherer Beurteilung. -/
theorem bbg_ohne_hundeausbildung_nie (a : Art) (h p : Wertung) (g v : Bool) :
    bezeichnungZulaessig ⟨2026, 12, 25⟩ a ⟨.nein, h, p, g, v⟩ = some .nein := by
  have hd : Datum.lt ⟨2026, 12, 25⟩ ⟨2024, 7, 19⟩ = false := by decide
  simp [bezeichnungZulaessig, hd, Wertung.und]

example : bezeichnungZulaessig ⟨2026, 12, 25⟩ .blindenfuehrhund ⟨.ja, .ja, .ja, true, false⟩ = some .ja := by decide
example : foerdervoraussetzung ⟨2026, 12, 25⟩ .therapiebegleithund muster = some .nein ∧
    foerdervoraussetzung ⟨2026, 12, 25⟩ .servicehund ⟨.ja, .ja, .offen, true, false⟩ = some .offen ∧
    foerdervoraussetzung ⟨2026, 12, 25⟩ .signalhund ⟨.ja, .ja, .nein, true, false⟩ = some .nein := by decide

end AustrianLawLean.BBG.Assistenzhunde
