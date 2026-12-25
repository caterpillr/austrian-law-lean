import AustrianLawLean.HBeG.Betreuung

/-!
# Gewerbeordnung: Verschwiegenheit in der Personenbetreuung (§ 160 Abs 1 GewO)

Wer selbständig betreut oder Betreuung vermittelt, erfährt viel Privates. § 160 verpflichtet diese Gewerbetreibenden und ihre
Arbeitnehmer zur Verschwiegenheit; die betreute Person oder ihre gesetzliche Vertretung kann davon entbinden. Die Pflichten des
Abs 2 (Handlungsleitlinien, Haushaltsbuch) rechnet das Modul zur 24-Stunden-Betreuung.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 160
(`NOR40172630`), seit 10. Juli 2015. Vor diesem Tag gibt das Modul keine Antwort.

Zitate:
* **§ 160 Abs 1 Satz 1 GewO:** „Die in den §§ 159 und 161 genannten Gewerbetreibenden sind zur Verschwiegenheit über alle ihnen in Ausübung ihres Gewerbes anvertrauten oder bekannt gewordenen Angelegenheiten verpflichtet.“
* **§ 160 Abs 1 Satz 2 GewO:** „Diese Verschwiegenheitspflicht besteht nicht, wenn und insoweit die betreuungsbedürftige Person oder deren gesetzlicher Vertreter ausdrücklich von dieser Pflicht entbindet.“
* **§ 160 Abs 1 Satz 4 GewO:** „Die vorstehend angeführten Bestimmungen gelten sinngemäß auch für die Arbeitnehmer der Gewerbetreibenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS, abgefragt am 25. Dezember 2026: ‚GewO 1994 § 160‘ 0 Treffer (Justiz und VwGH). Entscheidungstexte nicht durchsucht, VfGH
nicht abgefragt.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtssätze vorliegen.

**Wortlautfragen:**

* **Wer kann entbinden, wenn die Person entscheidungsfähig ist?** Satz 2 nennt die betreuungsbedürftige Person ‚oder‘ deren
  gesetzlichen Vertreter, ohne eine Rangfolge; das Modul lässt beide genügen.

## Befunde

* **Die Entbindung wirkt nur ‚insoweit‘ (`entbindung_nur_insoweit`).** Für eine Angelegenheit, die sie nicht umfasst, bleibt die
  Pflicht.

## Annahmen

* Ob eine Angelegenheit in Ausübung des Gewerbes anvertraut oder bekannt wurde und wie weit die Entbindung reicht, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p160/abs1/satz3: Die Befreiung von Zeugnis, Vorlage und Auskunft in Verfahren richtet sich nach den bezüglichen Vorschriften.
* @nicht-modelliert 10007517/p160/abs2/satz1: Die Pflichten aus Z 1 und 2 rechnet `AustrianLawLean.HBeG.Betreuung.pflichtenErfuellt`.
* @nicht-modelliert 10007517/p160/abs2/z1: ebenso (Handlungsleitlinien).
* @nicht-modelliert 10007517/p160/abs2/z2: ebenso (Haushaltsbuch, zwei Jahre).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 160 Abs 1 GewO | `entbindung_nur_insoweit`, `arbeitnehmer_ebenso`

namespace AustrianLawLean.GewO.Verschwiegenheit160

open AustrianLawLean.Grundlagen (Datum)

/-- Fassungsbeginn. -/
def ab : Datum := ⟨2015, 7, 10⟩

/-- Wer handelt. -/
inductive Person where
  /-- Gewerbetreibender nach § 159 oder § 161. -/
  | gewerbetreibender
  /-- Arbeitnehmer eines solchen Gewerbetreibenden. -/
  | arbeitnehmer
  /-- Jede andere Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis: Pflicht, keine Pflicht kraft Entbindung oder von § 160 nicht geregelt. -/
inductive Pflicht where
  | verschwiegen
  | entbunden
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 160 Abs 1 Satz 1, 2 und 4: die Verschwiegenheit über eine Angelegenheit; `entbindungUmfasstSie` sagt, ob die ausdrückliche
    Entbindung durch die betreute Person oder ihre gesetzliche Vertretung diese Angelegenheit umfasst; `none` vor dem 10. Juli 2015.
    @key p160/abs1/satz1, p160/abs1/satz2, p160/abs1/satz4 -/
def verschwiegenheit (tag : Datum) (wer : Person) (inAusuebungBekannt entbindungUmfasstSie : Bool) : Option Pflicht :=
  if tag.toTag < ab.toTag then none
  else some (if wer = .sonstige || !inAusuebungBekannt then .nichtGeregelt
    else if entbindungUmfasstSie then .entbunden else .verschwiegen)

/-- **Befund (Entbindung):** Nur soweit die Entbindung reicht; vor dem Fassungsbeginn keine Antwort. -/
theorem entbindung_nur_insoweit :
    verschwiegenheit ⟨2026, 12, 25⟩ .gewerbetreibender true false = some .verschwiegen ∧
    verschwiegenheit ⟨2026, 12, 25⟩ .gewerbetreibender true true = some .entbunden ∧
    verschwiegenheit ⟨2026, 12, 25⟩ .gewerbetreibender false false = some .nichtGeregelt ∧
    verschwiegenheit ⟨2015, 7, 9⟩ .gewerbetreibender true false = none ∧
    verschwiegenheit ⟨2015, 7, 10⟩ .gewerbetreibender true false = some .verschwiegen := by
  decide

/-- **Befund (Arbeitnehmer):** Dieselbe Pflicht wie für den Gewerbetreibenden; für andere regelt § 160 nichts. -/
theorem arbeitnehmer_ebenso :
    (∀ a b : Bool, verschwiegenheit ⟨2026, 12, 25⟩ .arbeitnehmer a b =
      verschwiegenheit ⟨2026, 12, 25⟩ .gewerbetreibender a b) ∧
    verschwiegenheit ⟨2026, 12, 25⟩ .sonstige true false = some .nichtGeregelt := by
  refine ⟨?_, by decide⟩
  intro a b
  cases a <;> cases b <;> decide

end AustrianLawLean.GewO.Verschwiegenheit160
