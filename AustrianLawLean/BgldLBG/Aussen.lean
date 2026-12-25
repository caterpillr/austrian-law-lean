import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019: Urne außerhalb eines Friedhofs

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, Gesetzesnummer 20001189, Fassung vom 25. Dezember
2026, CC BY 4.0: § 23 (`LBG40020406`), § 24 (`LBG40020407`).

**§ 23 Abs 1:** „Die Aschenreste einer eingeäscherten Leiche sind in einer Urne zu verwahren und in einer
Urnenbestattungsanlage gemäß § 30 Abs. 4 Z 3 auf einem Friedhof beizusetzen. Bis zur Beisetzung ist die Urne in einem
geeigneten Raum eines Bestattungsunternehmens aufzubewahren. Die Beisetzung außerhalb eines Friedhofes ist zulässig, sofern
nicht privatrechtliche oder öffentlichrechtliche Interessen verletzt werden. Eine Beisetzung in burgenländischen Gewässern
ist nicht zulässig.“ Abs 2: Die Urne wird an die Friedhofsverwaltung oder ein beauftragtes Bestattungsunternehmen
ausgefolgt.

**§ 24 Abs 5:** „Vor Überführung einer Urne auf einen Friedhof ist die Friedhofsverwaltung der Beisetzungsgemeinde zu
verständigen. Im Fall einer Überführung zum Zweck einer Bestattung außerhalb eines Friedhofes ist die Bürgermeisterin oder
der Bürgermeister der Beisetzungsgemeinde zu verständigen.“

**Befund:** Bis zur Beisetzung bleibt die Urne beim Bestatter; daheim aufbewahren sieht das Gesetz nicht vor
(`urne_bis_beisetzung_beim_bestatter`).

## Rechtsprechung

Zu diesem Gesetz wurde keine Entscheidung ausgewertet; für Art und Ort ohne Landesregel siehe `Bestattung.Uebersicht`
(OGH RS0009719).

## Nicht modelliert

* Ob eine Beisetzung außerhalb eines Friedhofs eine Verwahrung in der Wohnung sein kann, ist nicht modelliert; das
  Aufbewahren vor der Beisetzung ist ausdrücklich beim Bestatter.
* Urnenbeschaffenheit, Kennzeichnung, Vermischung (§ 23 Abs 3 bis 5); Strafen (`BgldLBG.Strafen`).
* Eine Teilmenge der Asche regelt das Gesetz nicht (Negativbefund).
-/

-- Modultabelle: § 23 Burgenländisches Leichen- und Bestattungswesengesetz (Urne außerhalb des Friedhofs) | `nicht_in_gewaesser`

namespace AustrianLawLean.BgldLBG.Aussen

open AustrianLawLean.Grundlagen.Wertung Wertung

/-- § 23: Beisetzung außerhalb eines Friedhofs. `verletzt`: private oder öffentliche Interessen; `gewaesser`: ein
    burgenländisches Gewässer. -/
def beisetzungAussenW (verletzt : Wertung) (gewaesser : Bool) : Wertung :=
  if gewaesser then .nein else nicht verletzt

/-- § 23 Abs 1: Steht das Gesetz dem Aufbewahren der Urne vor der Beisetzung an diesem Ort nicht entgegen? Nur im Raum eines
    Bestattungsunternehmens. -/
def aufbewahrungStehtNichtEntgegen (imRaumDesBestatters : Bool) : Bool := imRaumDesBestatters

/-- § 24 Abs 5: Wer vor der Überführung der Urne zu verständigen ist. -/
inductive Verstaendigt where
  | friedhofsverwaltung
  | buergermeister
  deriving DecidableEq, Repr

def verstaendigt (ausserhalbFriedhof : Bool) : Verstaendigt :=
  if ausserhalbFriedhof then .buergermeister else .friedhofsverwaltung

/-- **§ 23 Abs 1:** Daheim darf die Urne vor der Beisetzung nicht stehen. -/
theorem urne_bis_beisetzung_beim_bestatter :
    aufbewahrungStehtNichtEntgegen false = false ∧ aufbewahrungStehtNichtEntgegen true = true := by decide

/-- **§ 24 Abs 5:** Außerhalb eines Friedhofs ist der Bürgermeister zu verständigen, sonst die Friedhofsverwaltung. -/
theorem wer_verstaendigt_wird :
    verstaendigt true = .buergermeister ∧ verstaendigt false = .friedhofsverwaltung := by decide

/-- **§ 23:** In burgenländischen Gewässern nie. -/
theorem nicht_in_gewaesser (v : Wertung) : beisetzungAussenW v true = .nein := rfl

/-- **§ 23:** Außerhalb eines Friedhofes zulässig, sofern keine Interessen verletzt werden. -/
theorem bgld_aussen_interessen :
    beisetzungAussenW .nein false = .ja ∧ beisetzungAussenW .ja false = .nein := by decide

end AustrianLawLean.BgldLBG.Aussen
