import AustrianLawLean.Draussen.Begriffe

/-!
# Tiroler Landes-Polizeigesetz: Lärm und Betteln

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `20000176`, Stand 25. Dezember 2026: § 1 (`LTI40052148`), § 2 (`LTI40020984`), § 10 (`LTI40052152`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 1:** „Es ist verboten, ungebührlicherweise störenden Lärm zu erregen.“
* **§ 10 Abs 1:** „Betteln ist, insbesondere in ausschließlich stiller und passiver Form, erlaubt“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Stilles Betteln ist ausdrücklich erlaubt (`tir_stilles_betteln`), aber nicht gewerbsmäßig, nicht mit aktiv
  mitwirkendem Kind und nicht gegen eine Verordnung (`tir_merkmale`).

## Nicht modelliert

* Die Beispiele des § 1 Abs 2, Voraussetzungen der Verordnung nach § 10 Abs 2, Strafen. Verordnungen nach § 2 (Garten- und Arbeitsgeräte u. a.) im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Lärm (§§ 1, 2) und Betteln (§ 10) im Tir. LPolG | `tir_stilles_betteln`

set_option autoImplicit false

namespace AustrianLawLean.TirLPG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 1 Abs 1: ungebührlicherweise störender Lärm.

@key 20000176/p1/abs1

@nicht-modelliert 20000176/p1/abs2: Beispiele des Verbots, nicht eigens gerechnet
@nicht-modelliert 20000176/p10/abs3: Begriff, Sammlungen, Befugnisse: nicht modelliert
@nicht-modelliert 20000176/p10/abs4: Begriff, Sammlungen, Befugnisse: nicht modelliert
@nicht-modelliert 20000176/p10/abs5: Begriff, Sammlungen, Befugnisse: nicht modelliert -/
def laerm (stoerend ungebuehrlich : Wertung) : Wertung := und stoerend ungebuehrlich

/-- § 10 Abs 1: aufdringlich oder aggressiv, gewerbsmäßig, unter aktiver Mitwirkung einer unmündigen Person (`kindAktiv`), entgegen
Verordnung.
Abs 4 des § 10 und das Veranlassen sind nicht gerechnet.

@key 20000176/p10/abs1
@key 20000176/p10/abs2 -/
def bettelVerboten (f : BettelFall) : Wertung :=
  ofBool (f.aufdringlich || f.gewerbsmaessig || f.kindAktiv || f.entgegenVerordnung)

theorem tir_stilles_betteln : bettelVerboten BettelFall.grundfall = .nein := rfl

/-- **Satz:** Gewerbsmäßig, entgegen einer Verordnung oder mit aktiv mitwirkendem Kind ist es verboten; ein bloß anwesendes Kind
reicht nicht. -/
theorem tir_merkmale :
    bettelVerboten { BettelFall.grundfall with gewerbsmaessig := true } = .ja ∧
    bettelVerboten { BettelFall.grundfall with entgegenVerordnung := true } = .ja ∧
    bettelVerboten { BettelFall.grundfall with kind := true, kindAktiv := true } = .ja ∧
    bettelVerboten { BettelFall.grundfall with kind := true } = .nein := by
  decide

def gemeindeDarfBettelnBeschraenken : Bool := true
/-- § 2: Die Gemeinde kann Geräte und Gartenarbeiten zeitlich und örtlich beschränken. -/
def gemeindeDarfLaermBeschraenken : Bool := true

end AustrianLawLean.TirLPG.Draussen
