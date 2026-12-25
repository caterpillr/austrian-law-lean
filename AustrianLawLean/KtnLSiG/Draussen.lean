import AustrianLawLean.Draussen.Begriffe

/-!
# Kärntner Landessicherheitsgesetz: Lärm und Betteln

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `10000064`, Stand 25. Dezember 2026: § 2 (`LKT12000493`), § 27 (`LKT40009448`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 2 Abs 1:** „Wer ungebührlicherweise störenden Lärm erregt, begeht eine Verwaltungsübertretung.“

## Rechtsprechung

* VfGH zur Aufhebung eines Bettelverbots in Kärnten nicht gegeben: Der Antrag G118/11 wurde abgewiesen.

## Befunde

* `ktn_stilles_betteln`: Stilles (passives) Betteln ist nach § 27 Abs 3 keine Übertretung.

## Nicht modelliert

* Wortlaut der Ausnahmen für Sammlungen und Brauchtum, Verordnungen nach § 2 Abs 4 im Einzelnen, Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Lärm (§ 2) und Betteln (§ 27) im K-LSiG | `ktn_stilles_betteln`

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

/-- § 27: aufdringlich oder aggressiv, gewerbsmäßig, organisierte Gruppe, unmündige Person. Eine Verordnung der Gemeinde kommt
im § 27 nicht vor.

@key 10000064/p27/abs1
@key 10000064/p27/abs3 -/
def bettelVerboten (f : BettelFall) : Wertung := ofBool (f.aufdringlich || f.gewerbsmaessig || f.gruppe || f.kind)

theorem ktn_stilles_betteln : bettelVerboten BettelFall.still = .nein := rfl

def gemeindeDarfBettelnBeschraenken : Bool := false
/-- § 2 Abs 4: Die Gemeinde kann durch Verordnung Lärmtatbestände umschreiben. -/
def gemeindeDarfLaermBeschraenken : Bool := true

end AustrianLawLean.KtnLSiG.Draussen
