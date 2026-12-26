import AustrianLawLean.Draussen.Begriffe

/-!
# Burgenländisches Landes-Sicherheitsgesetz: Lärm und Betteln

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `20001216`, Stand 25. Dezember 2026: § 3 (`LBG40020794`), § 5 (`LBG40020796`), § 6 (`LBG40020797`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 3 Abs 1:** „Es ist verboten, in ungebührlicher Weise störenden Lärm oder belästigenden Geruch hervorzurufen.“
* **§ 5 Abs 1 Z 2:** „gewerbsmäßig oder als Beteiligter an einer organisierten Gruppe um Geld oder geldwerte Sachen zu betteln oder“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Stilles Betteln ohne die Merkmale des § 5 ist keine Übertretung (`bgld_stilles_betteln`); gewerbsmäßig ist auch
  das stille Betteln verboten, ebenso entgegen einer Verordnung (`bgld_stilles_gewerbsmaessig`).

## Nicht modelliert

* Geruch (§ 3), Verfall und Strafen, Voraussetzungen der Verordnungen nach § 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Lärm (§ 3), Betteln (§ 5) und Verordnungen (§ 6) im Bgld. LSG | `bgld_stilles_betteln`

set_option autoImplicit false

namespace AustrianLawLean.BgldLSG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 3 Abs 1: ungebührlich störender Lärm; nicht für Tätigkeiten auf Grundlage anderer Gesetze (`andererRechtsgrund`).

@key 20001216/p3/abs1

@nicht-modelliert 20001216/p3/abs2: Begriffsbestimmungen zum Lärm und Geruch, im Grundsatz nicht eigens gerechnet
@nicht-modelliert 20001216/p3/abs3: Begriffsbestimmungen zum Lärm und Geruch, im Grundsatz nicht eigens gerechnet
@nicht-modelliert 20001216/p5/abs2: Verfall, Rechtsfolge ohne Tatbestand der Übersicht
@nicht-modelliert 20001216/p6/abs1: Verordnungsermächtigung im Einzelnen; Verordnungen sind nicht modelliert
@nicht-modelliert 20001216/p6/abs3: Verordnungsermächtigung im Einzelnen; Verordnungen sind nicht modelliert
@nicht-modelliert 20001216/p6/abs4: Verordnungsermächtigung im Einzelnen; Verordnungen sind nicht modelliert
@nicht-modelliert 20001216/p6/abs5: Verordnungsermächtigung im Einzelnen; Verordnungen sind nicht modelliert -/
def laerm (stoerend ungebuehrlich : Wertung) (andererRechtsgrund : Bool) : Wertung :=
  und (ofBool (!andererRechtsgrund)) (und stoerend ungebuehrlich)

/-- § 5 Abs 1: aufdringlich oder aggressiv; gewerbsmäßig oder Gruppe; unmündige Person; Haus zu Haus, wenn erkennbar unerwünscht
(`hausZuHaus`); entgegen Verordnung.

@key 20001216/p5/abs1
@key 20001216/p6/abs2 -/
def bettelVerboten (f : BettelFall) : Wertung :=
  ofBool (f.aufdringlich || f.gewerbsmaessig || f.gruppe || f.kind || f.hausZuHaus || f.entgegenVerordnung)

theorem bgld_stilles_betteln : bettelVerboten BettelFall.grundfall = .nein := rfl

/-- **Satz:** Gewerbsmäßig oder entgegen einer Verordnung ist auch stilles Betteln verboten. -/
theorem bgld_stilles_gewerbsmaessig :
    bettelVerboten { BettelFall.grundfall with gewerbsmaessig := true } = .ja ∧
    bettelVerboten { BettelFall.grundfall with entgegenVerordnung := true } = .ja := by
  decide

/-- § 6 Abs 2 Satz 2: Die Gemeinde kann eine persönliche Anzeige vor dem Betteln verlangen. -/
def gemeindeKannAnzeigeVerlangen : Bool := true

def gemeindeDarfBettelnBeschraenken : Bool := true
/-- § 6 Abs 1 Z 2: Die Gemeinde kann Geräte zeitlich und örtlich beschränken. -/
def gemeindeDarfLaermBeschraenken : Bool := true

end AustrianLawLean.BgldLSG.Draussen
