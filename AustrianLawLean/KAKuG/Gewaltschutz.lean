import AustrianLawLean.Grundlagen.Wertung

/-!
# Schutz vor Gewalt: Kinderschutz und Opferschutz im Spital (§ 8e KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 8e (`NOR40211924`).

* **Kinderschutzgruppe:** Sie soll Gewalt an Kindern und Vernachlässigung früh erkennen. Zuständig ist sie bis zum 18. Geburtstag.
* **Opferschutzgruppe:** Sie ist für Erwachsene da, die häusliche Gewalt erleben.
* **Gemeinsame Lösungen:** Ein Spital kann beides in einer Gewaltschutzgruppe verbinden. Kleine Spitäler können Gruppen gemeinsam mit anderen einrichten.
* **Vorwurf gegen Personal:** Geht es um sexuelle Übergriffe, Misshandlung oder seelische Qualen durch Personal, muss die Opferschutzgruppe eine unabhängige Person von außen beiziehen, etwa aus der Patientenanwaltschaft.
* **Grundsatzgesetz:** Der Bund verpflichtet hier die Länder, den Spitälern diese Pflichten aufzuerlegen. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 8e gilt in dieser Fassung seit 16. Jänner 2019. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §8e`. Kein Treffer.

## Zweifel

* **Vorwurf ohne Opferschutzgruppe:** Abs 8 nennt nur die Opferschutzgruppe. Ob die Pflicht auch die Kinderschutzgruppe oder eine Gewaltschutzgruppe trifft, die ihre Aufgaben übernimmt, sagt das Gesetz nicht. Das Ergebnis ist `offen`.
* **Zahl der Mitglieder:** Aus Pflege und psychologischer Betreuung verlangt das Gesetz Vertreter in der Mehrzahl, ohne Zahl. Eine einzige Person ist deshalb `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p8e/abs1/satz2: gemeinsame Kinderschutzgruppe bei geringer Größe, keine Zahl.
* @nicht-modelliert 10010285/p8e/abs3/satz2: Die Gruppe kann jemanden von der Kinder- und Jugendhilfe beiziehen, reine Möglichkeit.
* @nicht-modelliert 10010285/p8e/abs4/satz2: gemeinsame Opferschutzgruppe bei geringer Größe, keine Zahl.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8e KAKuG: Kinderschutzgruppe, Opferschutzgruppe, Gewaltschutzgruppe, Vorwürfe gegen Personal | `gruppe_nach_alter`, `welche_gruppen_genuegen`, `vorwurf_gegen_personal`

namespace AustrianLawLean.KAKuG.Gewaltschutz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Gruppe im Spital. -/
inductive Gruppe where
  | kinderschutz
  | opferschutz
  /-- Gewaltschutzgruppe, die beide Aufgaben übernimmt. -/
  | gewaltschutz
  deriving DecidableEq, Repr

/-- § 8e Abs 2, 4 und 5: Welche Gruppe ist bei häuslicher Gewalt zuständig, wenn das Spital beide hat?
    * @key 10010285/p8e/abs2
    * @key 10010285/p8e/abs5 -/
def zustaendig (alter : Nat) : Gruppe := if alter < 18 then .kinderschutz else .opferschutz

/-- **Alter:** Bis zum 18. Geburtstag ist die Kinderschutzgruppe zuständig, danach die Opferschutzgruppe. -/
theorem gruppe_nach_alter : zustaendig 17 = .kinderschutz ∧ zustaendig 18 = .opferschutz := by decide

/-- § 8e Abs 1, 4 und 7: Genügen diese Gruppen in einem Spital, für das nach Zweck und Angebot beide in Betracht kommen? `uebernimmt`: Die Kinderschutzgruppe kann auch die Aufgaben des Opferschutzes erfüllen und ist dafür besetzt. Die Besetzung selbst prüft `besetzungGenuegt`.
    * @key 10010285/p8e/abs1/satz1
    * @key 10010285/p8e/abs4/satz1
    * @key 10010285/p8e/abs7/satz1
    * @key 10010285/p8e/abs7/satz2 -/
def gruppenGenuegen (vorhanden : List Gruppe) (uebernimmt : Wertung) : Wertung :=
  if vorhanden.contains .gewaltschutz then .ja
  else und (ofBool (vorhanden.contains .kinderschutz)) (oder (ofBool (vorhanden.contains .opferschutz)) uebernimmt)

/-- **Welche Gruppen genügen:** beide, eine Gewaltschutzgruppe oder eine Kinderschutzgruppe, die den Opferschutz mitmacht. Eine Opferschutzgruppe allein genügt nicht. -/
theorem welche_gruppen_genuegen :
    gruppenGenuegen [.kinderschutz, .opferschutz] .nein = .ja ∧ gruppenGenuegen [.gewaltschutz] .nein = .ja ∧ gruppenGenuegen [.kinderschutz] .ja = .ja ∧
    gruppenGenuegen [.kinderschutz] .nein = .nein ∧ gruppenGenuegen [.opferschutz] .ja = .nein ∧ gruppenGenuegen [] .ja = .nein := by decide

/-- Mitglieder einer Gruppe. -/
structure Besetzung where
  /-- Facharzt für Kinder- und Jugendheilkunde oder für Kinderchirurgie. -/
  kinderarzt : Bool
  unfallchirurg : Bool
  frauenarzt : Bool
  /-- Zahl aller Vertreter des ärztlichen Dienstes. -/
  aerzte : Nat
  pflege : Nat
  /-- Personen aus psychologischer Betreuung oder Psychotherapie im Spital. -/
  psychologie : Nat
  deriving DecidableEq, Repr

/-- Das Gesetz verlangt mehrere Personen, nennt aber keine Zahl. -/
def mehrere : Nat → Wertung
  | 0 => .nein
  | 1 => .offen
  | _ => .ja

/-- § 8e Abs 3 und 6, Abs 7: Ist die Gruppe richtig besetzt? `unfallUndFrauen`: Das Spital bietet Unfallchirurgie sowie Frauenheilkunde und Geburtshilfe an. Eine Gewaltschutzgruppe muss die Vorgaben für beide Gruppen erfüllen.
    * @key 10010285/p8e/abs3/satz1
    * @key 10010285/p8e/abs6/satz1
    * @key 10010285/p8e/abs6/satz2 -/
def besetzungGenuegt (g : Gruppe) (unfallUndFrauen : Bool) (b : Besetzung) : Wertung :=
  let kinder := b.kinderarzt
  let opfer := decide (2 ≤ b.aerzte) && (!unfallUndFrauen || (b.unfallchirurg && b.frauenarzt))
  let aerztlich := match g with
    | .kinderschutz => kinder
    | .opferschutz => opfer
    | .gewaltschutz => kinder && opfer
  und (ofBool aerztlich) (und (mehrere b.pflege) (mehrere b.psychologie))

/-- Eine Gruppe, die für alle Aufgaben genügt. -/
def volleGruppe : Besetzung := ⟨true, true, true, 3, 2, 2⟩

/-- **Kinderschutzgruppe:** Ein Kinderarzt oder Kinderchirurg muss dabei sein, dazu Pflege und psychologische Betreuung. -/
theorem kinderschutzgruppe_besetzt :
    besetzungGenuegt .kinderschutz true ⟨true, false, false, 1, 2, 2⟩ = .ja ∧ besetzungGenuegt .kinderschutz true { volleGruppe with kinderarzt := false } = .nein ∧
    besetzungGenuegt .kinderschutz true { volleGruppe with pflege := 0 } = .nein ∧ besetzungGenuegt .kinderschutz true { volleGruppe with psychologie := 0 } = .nein ∧
    besetzungGenuegt .kinderschutz true { volleGruppe with pflege := 1 } = .offen := by decide

/-- **Opferschutzgruppe:** Sie braucht zwei Ärzte. Bietet das Spital Unfallchirurgie und Frauenheilkunde an, müssen sie aus diesen Fächern kommen. -/
theorem opferschutzgruppe_besetzt :
    besetzungGenuegt .opferschutz true ⟨false, true, true, 2, 2, 2⟩ = .ja ∧ besetzungGenuegt .opferschutz true { volleGruppe with unfallchirurg := false } = .nein ∧
    besetzungGenuegt .opferschutz true { volleGruppe with frauenarzt := false } = .nein ∧ besetzungGenuegt .opferschutz false ⟨false, false, false, 2, 2, 2⟩ = .ja ∧
    besetzungGenuegt .opferschutz false ⟨false, false, false, 1, 2, 2⟩ = .nein := by decide

/-- **Gewaltschutzgruppe:** Sie muss die Vorgaben für beide Gruppen erfüllen. -/
theorem gewaltschutzgruppe_besetzt :
    besetzungGenuegt .gewaltschutz true volleGruppe = .ja ∧ besetzungGenuegt .gewaltschutz true { volleGruppe with kinderarzt := false } = .nein ∧
    besetzungGenuegt .gewaltschutz true { volleGruppe with frauenarzt := false } = .nein := by decide

/-- Vorwurf oder Verdacht, dass jemandem im Spital etwas angetan wurde. -/
inductive Vorwurf where
  | sexuellerUebergriff
  | koerperlicheMisshandlung
  | seelischeQualen
  | anderes
  deriving DecidableEq, Repr

/-- § 8e Abs 8: Muss die Gruppe eine unabhängige Person von außen beiziehen? `durchPersonal`: Der Vorwurf oder Verdacht richtet sich gegen Personal des Spitals. Ein Verdacht genügt.
    * @key 10010285/p8e/abs8 -/
def externePerson (g : Gruppe) (durchPersonal : Bool) (v : Vorwurf) : Wertung :=
  if g = .opferschutz ∧ durchPersonal ∧ v ≠ .anderes then .ja else .offen

/-- **Vorwurf gegen Personal:** Die Opferschutzgruppe muss jemanden von außen beiziehen. Bei anderen Gruppen, anderen Vorwürfen oder anderen Tätern sagt das Gesetz dazu nichts. -/
theorem vorwurf_gegen_personal :
    [Vorwurf.sexuellerUebergriff, .koerperlicheMisshandlung, .seelischeQualen].all (fun v => externePerson .opferschutz true v == .ja && externePerson .opferschutz false v == .offen && externePerson .kinderschutz true v == .offen && externePerson .gewaltschutz true v == .offen) = true ∧
    externePerson .opferschutz true .anderes = .offen := by decide

end AustrianLawLean.KAKuG.Gewaltschutz
