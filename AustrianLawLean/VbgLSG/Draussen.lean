import AustrianLawLean.Draussen.Begriffe

/-!
# Vorarlberger Landes-Sicherheitsgesetz: Lärm und Betteln

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000251`, Stand 25. Dezember 2026: § 1 (`LVB40003448`), § 2 (`LVB40003450`), § 7 (`LVB40011023`), § 8 (`LVB40035903`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 1:** „Niemand darf ungebührlicherweise störenden Lärm erregen.“
* **§ 2 Abs 1:** „Die Gemeindevertretung kann durch Verordnung bestimmte lärmerregende Tätigkeiten zeitlich und örtlich beschränken.“
* **§ 8 Abs 1:** „Ein nicht bereits nach § 7 verbotenes Betteln ist nur mit Bewilligung der Behörde gestattet, sofern es im Umherziehen von Haus zu Haus oder von Wohnung zu Wohnung erfolgt.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* `vbg_haus_zu_haus`: Auch stilles Betteln von Haus zu Haus braucht eine Bewilligung.

## Nicht modelliert

* § 1 Abs 2: Lärm, der anderen Verwaltungsgebieten zugehört (Bau, Gewerbe, Verkehr …), als Eingabe. Voraussetzungen der Verordnung nach § 7 Abs 3, Bewilligung nach § 8 Abs 2 ff, Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Lärm (§§ 1, 2), Betteln (§ 7) und Bewilligung (§ 8) im Vbg. LSG | `vbg_stilles_betteln`, `vbg_haus_zu_haus`

set_option autoImplicit false

namespace AustrianLawLean.VbgLSG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 1 Abs 1 und 2: ungebührlich störender Lärm, soweit er nicht anderen Verwaltungsgebieten zugehört.

@key 20000251/p1/abs1
@key 20000251/p1/abs2

@nicht-modelliert 20000251/p7/t1/satz1: Einleitungssatz
@nicht-modelliert 20000251/p7/t1/satz2: Einleitungssatz
@nicht-modelliert 20000251/p8/abs2: Voraussetzungen und Verfahren der Bewilligung, nicht modelliert
@nicht-modelliert 20000251/p8/abs3: Voraussetzungen und Verfahren der Bewilligung, nicht modelliert
@nicht-modelliert 20000251/p8/abs4: Voraussetzungen und Verfahren der Bewilligung, nicht modelliert
@nicht-modelliert 20000251/p8/abs5: Voraussetzungen und Verfahren der Bewilligung, nicht modelliert
@nicht-modelliert 20000251/p8/abs6: Voraussetzungen und Verfahren der Bewilligung, nicht modelliert -/
def laerm (stoerend ungebuehrlich : Wertung) (anderesGebiet : Bool) : Wertung :=
  und (ofBool (!anderesGebiet)) (und stoerend ungebuehrlich)

/-- § 7 Abs 1 und 2: aufdringlich oder aggressiv; unmündige Person mitführen oder veranlassen; organisierte Gruppe; entgegen Verordnung.

@key 20000251/p7/abs1
@key 20000251/p7/abs2
@key 20000251/p7/abs3 -/
def bettelVerboten (f : BettelFall) : Wertung :=
  ofBool (f.aufdringlich || f.kind || f.gruppe || f.entgegenVerordnung)

theorem vbg_stilles_betteln : bettelVerboten BettelFall.grundfall = .nein := rfl

/-- § 8 Abs 1: Bewilligung für nicht verbotenes Betteln von Haus zu Haus.

@key 20000251/p8/abs1 -/
def bewilligungNoetig (f : BettelFall) : Wertung := und (nicht (bettelVerboten f)) (ofBool f.hausZuHaus)

theorem vbg_haus_zu_haus : bewilligungNoetig { BettelFall.grundfall with hausZuHaus := true } = .ja := rfl

/-- **Satz:** Aufdringliches Betteln von Haus zu Haus ist verboten; eine Bewilligung hilft nicht. -/
theorem vbg_aufdringlich_haus :
    bettelVerboten { BettelFall.grundfall with aufdringlich := true, hausZuHaus := true } = .ja ∧
    bewilligungNoetig { BettelFall.grundfall with aufdringlich := true, hausZuHaus := true } = .nein := by
  decide

def gemeindeDarfBettelnBeschraenken : Bool := true
def gemeindeDarfLaermBeschraenken : Bool := true

end AustrianLawLean.VbgLSG.Draussen
