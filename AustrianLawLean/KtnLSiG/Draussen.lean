import AustrianLawLean.Draussen.Begriffe

/-!
# Kärntner Landessicherheitsgesetz: Lärm und Betteln

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `10000064`, Stand 25. Dezember 2026: § 2 (`LKT12000493`), § 27 (`LKT40009448`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 2 Abs 1:** „Wer ungebührlicherweise störenden Lärm erregt, begeht eine Verwaltungsübertretung.“

## Rechtsprechung

* VfGH 30. 6. 2012, G118/11 (ECLI:AT:VFGH:2012:G118.2011): Der Antrag auf Aufhebung des Verbots gewerbsmäßigen Bettelns wurde
  abgewiesen, weil § 27 Abs 3 das stille Betteln ausdrücklich vom Verbot ausnimmt.

## Befunde

* **Befund:** Stilles (passives) Betteln ist auch dann keine Übertretung, wenn es gewerbsmäßig oder in einer Gruppe geschieht
  (`ktn_stilles_gewerbsmaessig`); mit Kind bleibt es verboten (`ktn_kind`).

## Nicht modelliert

* Wortlaut der Ausnahmen für Sammlungen und Brauchtum, Verordnungen nach § 2 Abs 4 im Einzelnen, Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Lärm (§ 2) und Betteln (§ 27) im K-LSiG | `ktn_stilles_gewerbsmaessig`, `ktn_kind`

set_option autoImplicit false

namespace AustrianLawLean.KtnLSiG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 2 Abs 1 bis 3: störender Lärm (Lautstärke), ungebührlich (fehlende Rücksicht).

@key 10000064/p2/abs1

@nicht-modelliert 10000064/p2/abs2: Begriffe und Verordnungsermächtigung, nicht eigens gerechnet
@nicht-modelliert 10000064/p2/abs3: Begriffe und Verordnungsermächtigung, nicht eigens gerechnet
@nicht-modelliert 10000064/p2/abs4: Begriffe und Verordnungsermächtigung, nicht eigens gerechnet
@nicht-modelliert 10000064/p2/abs5: Begriffe und Verordnungsermächtigung, nicht eigens gerechnet
@nicht-modelliert 10000064/p27/abs2: Sammlungen, Brauchtum, Strafen: nicht modelliert
@nicht-modelliert 10000064/p27/abs4: Sammlungen, Brauchtum, Strafen: nicht modelliert -/
def laerm (stoerend ungebuehrlich : Wertung) : Wertung := und stoerend ungebuehrlich

/-- § 27: aufdringlich oder aggressiv; unmündige Person; gewerbsmäßig oder organisierte Gruppe nur, wenn das Betteln nicht still
ist (Abs 3). *Lesart:* Abs 3 nimmt das stille Betteln aus; Abs 1 lit b (unmündige Person, „in welcher Form auch immer“) bleibt
daneben verboten. Eine Verordnung der Gemeinde kommt im § 27 nicht vor.

@key 10000064/p27/abs1
@key 10000064/p27/abs3 -/
def bettelVerboten (f : BettelFall) : Wertung :=
  ofBool (f.aufdringlich || f.kind || (!f.passiv && (f.gewerbsmaessig || f.gruppe)))

/-- **Satz:** Stilles gewerbsmäßiges Betteln in einer Gruppe ist keine Übertretung, laut gebetteltes gewerbsmäßiges schon. -/
theorem ktn_stilles_gewerbsmaessig :
    bettelVerboten { BettelFall.grundfall with gewerbsmaessig := true, gruppe := true } = .nein ∧
    bettelVerboten { BettelFall.grundfall with gewerbsmaessig := true, passiv := false } = .ja ∧
    bettelVerboten BettelFall.grundfall = .nein := by
  decide

/-- **Satz:** Mit unmündiger Person ist auch stilles Betteln verboten. -/
theorem ktn_kind : bettelVerboten { BettelFall.grundfall with kind := true } = .ja := by
  decide

def gemeindeDarfBettelnBeschraenken : Bool := false
/-- § 2 Abs 4: Die Gemeinde kann durch Verordnung Lärmtatbestände umschreiben. -/
def gemeindeDarfLaermBeschraenken : Bool := true

end AustrianLawLean.KtnLSiG.Draussen
