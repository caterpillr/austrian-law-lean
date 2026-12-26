import AustrianLawLean.Draussen.Begriffe

/-!
# Salzburger Landessicherheitsgesetz: Lärm und Betteln

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000632`, Stand 25. Dezember 2026: § 28 (`LSB40010784`), § 29 (`LSB40027217`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 28:** „Wer ungebührlicherweise störenden Lärm erregt, begeht eine Verwaltungsübertretung“
* **§ 29 Abs 1 Z 1:** „in aufdringlicher oder aggressiver Weise, wie durch Anfassen, unaufgefordertes Begleiten oder Beschimpfen, bettelt;“

## Rechtsprechung

* VfGH 30. 6. 2012, G155/10 (ECLI:AT:VFGH:2012:G155.2010): Das ausnahmslose Bettelverbot, das auch stilles Betteln erfasste, wurde aufgehoben; zur früheren Fassung.

## Befunde

* `sbg_gewerbsmaessig_nicht_genannt`: Gewerbsmäßiges Betteln nennt § 29 nicht.

## Nicht modelliert

* Voraussetzungen der Verordnung nach § 29 Abs 2, höhere Strafen nach § 28 Satz 2, Verfahren. Eine Lärmverordnung der Gemeinde kommt in den §§ 28, 29 nicht vor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Lärm (§ 28) und Betteln (§ 29) im S.LSG | `sbg_stilles_betteln`, `sbg_gewerbsmaessig_nicht_genannt`

set_option autoImplicit false

namespace AustrianLawLean.SbgLSG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 28: ungebührlicherweise störender Lärm.

@key 20000632/p28

@nicht-modelliert 20000632/p29/abs3: Voraussetzungen der Verordnung und Strafen, nicht modelliert
@nicht-modelliert 20000632/p29/abs4: Voraussetzungen der Verordnung und Strafen, nicht modelliert
@nicht-modelliert 20000632/p29/abs5: Voraussetzungen der Verordnung und Strafen, nicht modelliert -/
def laerm (stoerend ungebuehrlich : Wertung) : Wertung := und stoerend ungebuehrlich

/-- § 29 Abs 1: aufdringlich oder aggressiv; unter Mitwirkung einer unmündigen Person oder mit Tier; entgegen Verordnung. Das Veranlassen und
Organisieren (Z 3) ist nicht gerechnet: Die Teilnahme an einer organisierten Gruppe (`gruppe`) nennt § 29 nicht.

@key 20000632/p29/abs1
@key 20000632/p29/abs2 -/
def bettelVerboten (f : BettelFall) : Wertung :=
  ofBool (f.aufdringlich || f.kind || f.tier || f.entgegenVerordnung)

/-- Stilles Betteln ist nicht verboten. -/
theorem sbg_stilles_betteln : bettelVerboten BettelFall.grundfall = .nein := rfl

/-- **Satz:** Entgegen einer Verordnung ist auch stilles Betteln verboten. -/
theorem sbg_entgegen_verordnung : bettelVerboten { BettelFall.grundfall with entgegenVerordnung := true } = .ja := rfl

/-- Gewerbsmäßigkeit allein reicht nicht. -/
theorem sbg_gewerbsmaessig_nicht_genannt : bettelVerboten { BettelFall.grundfall with gewerbsmaessig := true } = .nein := rfl

def gemeindeDarfBettelnBeschraenken : Bool := true
/-- Eine Lärmverordnung der Gemeinde kommt in den §§ 28, 29 nicht vor. -/
def gemeindeDarfLaermBeschraenken : Bool := false

end AustrianLawLean.SbgLSG.Draussen
