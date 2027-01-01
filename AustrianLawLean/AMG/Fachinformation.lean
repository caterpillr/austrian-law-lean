import AustrianLawLean.AMG.Begriff

/-!
# Fachinformation: für welche Mittel, für wen, was darf wegfallen (§ 15 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 15 (`NOR40256805`).

* **Wann:** Über Arzneispezialitäten, die der Zulassung (§ 7) oder der Registrierung (§ 12) unterliegen, ist den Fachleuten eine Fachinformation in deutscher Sprache zugänglich zu machen, „sofern es sich nicht um Arzneispezialitäten gemäß § 9c handelt“ (§ 15 Abs 1).
* **Traditionell pflanzlich:** Die pharmakologischen Eigenschaften (Abs 2 Z 5) fallen weg (Abs 3).
* **Generika:** Was sich auf noch patentgeschützte Anwendungsgebiete oder Dosierungen bezieht, darf nicht enthalten sein (Abs 4).
* **Seit wann:** § 15 Abs 1 und Abs 3 bis 6 sowie Abs 2 Z 14 in dieser Fassung seit 1. Jänner 2024.

## Rechtsprechung

Gesucht über die Norm `AMG §15` bei OGH und VwGH (1. Jänner 2027): beim OGH keine Treffer; die drei Treffer des VwGH betreffen frühere Fassungen und sind nicht übernommen.

## Nicht modelliert

* @nicht-modelliert p15/abs2/satz1: Einleitung der Aufzählung der Mindestangaben.
* @nicht-modelliert p15/abs2/z1-4: Inhalt der Angaben (Name, Zusammensetzung, Darreichungsform, klinische Angaben); Fachinhalt.
* @nicht-modelliert p15/abs2/z6-10: Pharmazeutische Angaben, Inhaber, Nummer und Daten; Inhalt.
* @nicht-modelliert p15/abs2/z14: Hinweis auf die Meldung von Nebenwirkungen; bestimmter Text an alle Fachleute.
* @nicht-modelliert p15/abs5: Veröffentlichung durch die Apothekerkammer unter Mitwirkung der Ärztekammer mit Datum.
* @nicht-modelliert p15/abs6: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 AMG: Pflicht zur Fachinformation, Empfänger, Angaben nach Art des Mittels, patentgeschützte Teile | `amg_fachinformation_beispiele`, `amg_traditionell_ohne_pharmakologie`

namespace AustrianLawLean.AMG.Fachinformation

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Wem die Fachinformation zugänglich zu machen ist. -/
inductive Empfaenger where
  | arzt
  | zahnarzt
  | dentist
  | hebamme
  | apotheker
  /-- Gewerbetreibende nach § 59 Abs 3. -/
  | gewerbetreibenderNachP59Abs3
  /-- Patientinnen, Patienten und andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Ist die Fachinformation diesem Empfänger zugänglich zu machen? `unterliegtZulassung`: Zulassung nach § 7; `unterliegtRegistrierung12`: Registrierung nach § 12; `nachP9c`: Arzneispezialität nach § 9c. Für andere Mittel und andere Empfänger sagt Abs 1 nichts.
    * @key p15/abs1 -/
def zugaenglichZuMachen (unterliegtZulassung unterliegtRegistrierung12 nachP9c : Bool) (e : Empfaenger) : Wertung :=
  if e == .andere then .offen
  else if nachP9c then .nein
  else if unterliegtZulassung || unterliegtRegistrierung12 then .ja
  else .offen

/-- § 15 Abs 2 Z 5 und 11 bis 13, Abs 3: Ist die Angabe mit dieser Ziffer aufzunehmen? `traditionell` entfällt Z 5; Z 11 und 12 nur für radioaktive Spezialitäten; Z 13 nur, wenn das Mittel auf der Liste zusätzlicher Überwachung steht. Alle übrigen Ziffern 1 bis 14 sind immer aufzunehmen.
    * @key p15/abs2/z5/satz1
    * @key p15/abs2/z5/lita
    * @key p15/abs2/z5/litb
    * @key p15/abs2/z5/litc
    * @key p15/abs2/z11
    * @key p15/abs2/z12
    * @key p15/abs2/z13
    * @key p15/abs3 -/
def angabeVerlangt (ziffer : Nat) (traditionell radioaktiv aufUeberwachungsliste : Bool) : Bool :=
  decide (1 ≤ ziffer && ziffer ≤ 14) &&
  (if ziffer == 5 then !traditionell
   else if ziffer == 11 || ziffer == 12 then radioaktiv
   else if ziffer == 13 then aufUeberwachungsliste
   else true)

/-- § 15 Abs 4: Darf ein Teil der Fachinformation des Referenzarzneimittels in die eines Generikums nach § 10 übernommen werden? Nein, wenn er sich auf einen Gegenstand eines Patents bezieht, der beim Inverkehrbringen noch unter Patentrecht fiel; sonst sagt Abs 4 nichts dagegen.
    * @key p15/abs4 -/
def teilUebernehmbar (zulassungNachP10 bezugAufPatentgegenstand beimInverkehrbringenNochGeschuetzt : Bool) : Wertung :=
  if zulassungNachP10 && bezugAufPatentgegenstand && beimInverkehrbringenNochGeschuetzt then .nein else .offen

/-- Pflicht zur Fachinformation. -/
theorem amg_fachinformation_beispiele :
    zugaenglichZuMachen true false false .arzt = .ja ∧ zugaenglichZuMachen false true false .hebamme = .ja ∧ zugaenglichZuMachen true false false .zahnarzt = .ja ∧
    zugaenglichZuMachen true false false .dentist = .ja ∧ zugaenglichZuMachen true false false .apotheker = .ja ∧ zugaenglichZuMachen true false false .gewerbetreibenderNachP59Abs3 = .ja ∧
    zugaenglichZuMachen true false false .andere = .offen ∧ zugaenglichZuMachen true false true .arzt = .nein ∧ zugaenglichZuMachen false false false .arzt = .offen ∧
    teilUebernehmbar true true true = .nein ∧ teilUebernehmbar false true true = .offen ∧ teilUebernehmbar true false true = .offen ∧ teilUebernehmbar true true false = .offen := by
  decide

/-- **Traditionell ohne Pharmakologie:** Die pharmakologischen Eigenschaften entfallen nur bei traditionellen pflanzlichen Spezialitäten. -/
theorem amg_traditionell_ohne_pharmakologie :
    angabeVerlangt 5 true false false = false ∧ angabeVerlangt 5 false false false = true ∧ angabeVerlangt 4 true false false = true ∧
    angabeVerlangt 11 false true false = true ∧ angabeVerlangt 11 false false false = false ∧ angabeVerlangt 12 false true false = true ∧ angabeVerlangt 12 false false false = false ∧
    angabeVerlangt 13 false false true = true ∧ angabeVerlangt 13 false false false = false ∧ angabeVerlangt 14 false false false = true ∧
    angabeVerlangt 0 false true true = false ∧ angabeVerlangt 15 false true true = false ∧ angabeVerlangt 1 true false false = true := by
  decide

end AustrianLawLean.AMG.Fachinformation
