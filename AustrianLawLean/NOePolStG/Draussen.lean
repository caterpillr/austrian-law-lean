import AustrianLawLean.Draussen.Begriffe

/-!
# NÖ Polizeistrafgesetz: Lärm, Betteln, Campieren außerhalb von Campingplätzen

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer `20000518`, Stand 25. Dezember 2026: § 1 (`LNO40003470`), § 1a (`LNO40077401`), § 10 (`LNO40069543`); § 21 Abs 2 NÖ Raumordnungsgesetz 2014 (`LNO40012631`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1a Abs 1 Z 1:** „in aufdringlicher oder aggressiver Weise – darunter wird jede Aktivität, die über das bloße kein Hindernis bildende Sitzen oder Stehen hinausgeht, beispielsweise durch Anfassen, unaufgefordertes Begleiten oder Beschimpfen, verstanden – bettelt, oder“
* **§ 10 Abs 2 Z 5:** „bei Zustimmung des über die Grundfläche Verfügungsberechtigten und wenn die Voraussetzungen des § 21 Abs. 2 NÖ Raumordnungsgesetz 2014, LGBl. Nr. 3/2015 , nicht erfüllt sind.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Ohne Verordnung der Gemeinde verbietet § 10 nichts (`noe_campieren_nur_verordnung`); § 6 Z 3 des
  Naturschutzgesetzes gilt daneben. Mit Erlaubnis greift die Verordnung nur beim touristischen Lager über eine Woche und mehr
  als zehn Personen (`noe_erlaubnis`).
* **Befund:** Bloßes Sitzen oder Stehen ohne Gewerbsmäßigkeit, Gruppe, Kind und Verordnung ist keine Übertretung
  (`noe_stilles_betteln`).

## Nicht modelliert

* Die Voraussetzungen des § 21 Abs 2 NÖ ROG (Campingplatz: touristisch, mehr als eine Woche, mehr als zehn Personen) sind eine
  Eingabe `grosslager`.
* Die übrigen Ausnahmen des § 10 Abs 2, Strafen, Verfahren. Verordnungen im Einzelnen. Im Text des § 1 kommt keine Lärmverordnung der Gemeinde vor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: NÖ PolStG: Lärm (§ 1), Betteln (§ 1a), Campieren (§ 10) | `noe_stilles_betteln`, `noe_campieren_nur_verordnung`

set_option autoImplicit false

namespace AustrianLawLean.NOePolStG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 1 lit a: ungebührlicherweise störender Lärm.

@key 20000518/p1

@nicht-modelliert 20000518/p10/abs2: weitere Ausnahmen vom Verordnungsverbot, nicht modelliert
@nicht-modelliert 20000518/p1a/abs2: Strafen, Verfall und Behörden: nicht Gegenstand der Übersicht
@nicht-modelliert 20000518/p1a/abs4: Strafen, Verfall und Behörden: nicht Gegenstand der Übersicht
@nicht-modelliert 20000518/p1a/abs5: Strafen, Verfall und Behörden: nicht Gegenstand der Übersicht
@nicht-modelliert 20000518/p1a/abs6: Strafen, Verfall und Behörden: nicht Gegenstand der Übersicht
@nicht-modelliert 20000518/p1a/abs7: Strafen, Verfall und Behörden: nicht Gegenstand der Übersicht -/
def laerm (stoerend ungebuehrlich : Wertung) : Wertung := und stoerend ungebuehrlich

/-- § 1a Abs 1: aufdringlich oder aggressiv; gewerbsmäßig oder Gruppe; unmündige Person; Verordnung.

@key 20000518/p1a/abs1
@key 20000518/p1a/abs3 -/
def bettelVerboten (f : BettelFall) : Wertung :=
  ofBool (f.aufdringlich || f.gewerbsmaessig || f.gruppe || f.kind || f.entgegenVerordnung)

/-- Stilles Betteln ohne die Merkmale ist keine Übertretung. -/
theorem noe_stilles_betteln : bettelVerboten BettelFall.grundfall = .nein := rfl

/-- **Satz:** Gewerbsmäßig oder entgegen einer Verordnung ist auch stilles Betteln verboten. -/
theorem noe_stilles_gewerbsmaessig :
    bettelVerboten { BettelFall.grundfall with gewerbsmaessig := true } = .ja ∧
    bettelVerboten { BettelFall.grundfall with entgegenVerordnung := true } = .ja := by
  decide

/-- § 10 Abs 1 und Abs 2 Z 5: Verbot nur durch Verordnung; bei Zustimmung der verfügungsberechtigten Person gilt sie nicht,
außer die Voraussetzungen des § 21 Abs 2 NÖ ROG (`grosslager`) sind erfüllt.

@key 20000518/p10/abs1
@key 20000518/p10/abs2/z5 -/
def campierVerbot (o : Ort) : Wertung :=
  und o.gemeindeVerbot (if o.zustimmung then o.grosslager else .ja)

/-- **Satz:** Mit Erlaubnis gilt ein Verbot der Gemeinde nur beim großen Lager. -/
theorem noe_erlaubnis (o : Ort) (h : o.zustimmung = true) (v : o.gemeindeVerbot = .ja) : campierVerbot o = o.grosslager := by
  cases hg : o.grosslager <;> simp [campierVerbot, h, v, hg, und]

/-- § 10 Abs 1 nennt das Abstellen von Kraftfahrzeugen nur zusammen mit Zelt, Wohnwagen, Wohnmobil oder Mobilheim. -/
def autoSchlafen : AutoRegel := .nichtGenannt

/-- Im Gesetz steht keine Lärmverordnung der Gemeinde. -/
def gemeindeDarfLaermBeschraenken : Bool := false

/-- Ohne Verordnung kein Verbot nach § 10. -/
theorem noe_campieren_nur_verordnung (o : Ort) (h : o.gemeindeVerbot = .nein) : campierVerbot o = .nein := by
  simp [campierVerbot, h, und]

/-- Die Gemeinde kann an bestimmten Orten auch stilles Betteln untersagen (§ 1a Abs 3). -/
def gemeindeDarfBettelnBeschraenken : Bool := true

end AustrianLawLean.NOePolStG.Draussen
