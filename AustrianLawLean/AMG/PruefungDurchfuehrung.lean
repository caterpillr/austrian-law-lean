import AustrianLawLean.Grundlagen.Wertung

/-!
# Klinische Prüfungen: Prüfer, Sponsor, Kennzeichnung, nichtinterventionelle Studien (§§ 43 bis 45, 48a, 48b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 43 (`NOR40241767`), § 44 (`NOR40241768`), § 45 (`NOR40241769`), § 48a (`NOR40259208`), § 48b (`NOR40259209`).

* **Prüfer:** Ein in Österreich zur selbständigen Berufsausübung berechtigter Arzt oder Zahnarzt mit Kenntnissen der klinischen Prüfung und des Indikationsgebiets; fehlen ihm Kenntnisse der nichtklinischen Medizin, zieht er Fachkräfte mitverantwortlich bei (§ 43 Abs 1 bis 3).
* **Meldung:** Der Sponsor meldet Beginn und Ende einer Prüfung an einer Krankenanstalt dem ärztlichen Leiter, den Beginn vorher (§ 44).
* **Sprache:** Deutsch, sofern eine Abweichung nicht fachlich gerechtfertigt werden kann; weitere Sprachfassungen sind inhaltsgleich (§ 45).

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

Zu §§ 43 bis 45, 48a und 48b in der geltenden Fassung keine Treffer. Die Treffer zu § 43 betreffen die frühere Fassung (klinische Prüfung an Untergebrachten, siehe `AMG.Pruefungsteilnehmer`).

## Spannungen

Keine.

## Annahmen

* Die Anforderungen des § 43 sind nur ein Teil der Voraussetzungen einer Prüfung; `ja` heißt: § 43 steht nicht entgegen.

## Nicht modelliert

* @nicht-modelliert p43/abs4: Aufgaben des Prüfers bei der Datenverarbeitung; ohne eigene Rechtsfolge im AMG.
* @nicht-modelliert p48a/abs1: Ermächtigung zu einer Verordnung über nichtinterventionelle Studien.
* @nicht-modelliert p48a/abs2: Inspektionsrecht des Bundesamtes.
* @nicht-modelliert p48a/abs3: Ermächtigung zu einer Verordnung über Kombinationsstudien.
* @nicht-modelliert p48b/abs1: Ermächtigung zu einer Verordnung.
* @nicht-modelliert p48b/abs2: Ermächtigung zu einer Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 45 AMG: Prüfer, Meldung an die Krankenanstalt, Sprache der Prüfpräparate | `amg_pruefer_anforderungen`

namespace AustrianLawLean.AMG.PruefungDurchfuehrung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Angaben zum Prüfer. -/
structure Pruefer where
  /-- Arzt oder Zahnarzt, in Österreich zur selbständigen Berufsausübung berechtigt. -/
  berechtigt : Bool
  /-- Kenntnisse und Erfahrungen in der klinischen Prüfung (Z 1). -/
  klinischePruefung : Wertung
  /-- Kenntnisse und Erfahrungen auf dem Indikationsgebiet (Z 2). -/
  indikationsgebiet : Wertung
  /-- Kenntnisse der nichtklinischen Medizin, insbesondere Biometrie (Z 3). -/
  nichtklinisch : Wertung
  /-- Einschlägige Fachkräfte mitverantwortlich beigezogen. -/
  fachkraefteBeigezogen : Bool

/-- § 43 Abs 1 bis 3: Erfüllt die Person die Anforderungen an den Prüfer? Die Lücke bei Z 3 schließen Fachkräfte, jene bei Z 1 und 2 nicht.
    * @key p43/abs1
    * @key p43/abs2/satz1
    * @key p43/abs2/z1
    * @key p43/abs2/z2
    * @key p43/abs2/z3
    * @key p43/abs2/s1
    * @key p43/abs3/satz2 -/
def prueferGeeignet (p : Pruefer) : Wertung :=
  und (ofBool p.berechtigt) (und p.klinischePruefung (und p.indikationsgebiet (oder p.nichtklinisch (ofBool p.fachkraefteBeigezogen))))

/-- § 43 Abs 3 Satz 1: Ist der Nachweis der Eignung erbracht? Gegenüber der Ethikkommission und dem Sponsor.
    * @key p43/abs3/satz1 -/
def nachweisErbracht (anEthikkommission anSponsor : Bool) : Bool := anEthikkommission && anSponsor

/-- § 44: Hat der Sponsor seine Meldepflicht erfüllt? Nur für Prüfungen an einer Krankenanstalt; `beendet`: Die Prüfung ist bereits zu Ende.
    * @key p44/t1 -/
def meldungSponsorErfuellt (anKrankenanstalt beginnVorherGemeldet beendet endeGemeldet : Bool) : Bool :=
  !anKrankenanstalt || (beginnVorherGemeldet && (!beendet || endeGemeldet))

/-- § 45 Abs 1: Darf die Kennzeichnung eines Prüf- oder Hilfspräparats so lauten? Deutsch, oder eine fachlich gerechtfertigte Abweichung.
    * @key p45/abs1 -/
def pruefpraeparatSpracheZulaessig (deutsch : Bool) (abweichungGerechtfertigt : Wertung) : Wertung := oder (ofBool deutsch) abweichungGerechtfertigt

/-- § 45 Abs 2: Zulässig, wenn zusätzliche Sprachfassungen inhaltsgleich sind.
    * @key p45/abs2 -/
def zusatzspracheZulaessig (hatZusatzsprache inhaltsgleich : Bool) : Bool := !hatZusatzsprache || inhaltsgleich

/-- Muster eines Prüfers, der alles erfüllt. -/
def geeigneter : Pruefer := ⟨true, .ja, .ja, .ja, false⟩

/-- **Prüfer:** Nur Ärzte und Zahnärzte; die nichtklinischen Kenntnisse können Fachkräfte beisteuern, die übrigen nicht. -/
theorem amg_pruefer_anforderungen :
    prueferGeeignet geeigneter = .ja ∧ prueferGeeignet { geeigneter with berechtigt := false } = .nein ∧
    prueferGeeignet { geeigneter with klinischePruefung := .nein, fachkraefteBeigezogen := true } = .nein ∧
    prueferGeeignet { geeigneter with indikationsgebiet := .nein, fachkraefteBeigezogen := true } = .nein ∧
    prueferGeeignet { geeigneter with nichtklinisch := .nein } = .nein ∧
    prueferGeeignet { geeigneter with nichtklinisch := .nein, fachkraefteBeigezogen := true } = .ja ∧
    prueferGeeignet { geeigneter with klinischePruefung := .offen } = .offen ∧ prueferGeeignet { geeigneter with indikationsgebiet := .offen } = .offen ∧
    nachweisErbracht true true = true ∧ nachweisErbracht true false = false ∧ nachweisErbracht false true = false ∧
    meldungSponsorErfuellt false false true false = true ∧ meldungSponsorErfuellt true true false false = true ∧
    meldungSponsorErfuellt true false false false = false ∧ meldungSponsorErfuellt true true true false = false ∧ meldungSponsorErfuellt true true true true = true ∧
    pruefpraeparatSpracheZulaessig true .nein = .ja ∧ pruefpraeparatSpracheZulaessig false .ja = .ja ∧ pruefpraeparatSpracheZulaessig false .nein = .nein ∧ pruefpraeparatSpracheZulaessig false .offen = .offen ∧
    zusatzspracheZulaessig false false = true ∧ zusatzspracheZulaessig true false = false ∧ zusatzspracheZulaessig true true = true := by
  decide

end AustrianLawLean.AMG.PruefungDurchfuehrung
