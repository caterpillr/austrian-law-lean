import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019: Urne außerhalb eines Friedhofs

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, Gesetzesnummer 20001189, Fassung vom 25. Dezember
2026, CC BY 4.0: § 23 (`LBG40020406`).

**§ 23:** „Die Aschenreste einer eingeäscherten Leiche sind in einer Urne zu verwahren und in einer Urnenbestattungsanlage
gemäß § 30 Abs. 4 Z 3 auf einem Friedhof beizusetzen.“ … „Die Beisetzung außerhalb eines Friedhofes ist zulässig, sofern
nicht privatrechtliche oder öffentlichrechtliche Interessen verletzt werden. Eine Beisetzung in burgenländischen Gewässern
ist nicht zulässig.“

Ob das Verwahren zu Hause eine Beisetzung ist, sagt § 23 nicht; die Urne wird nach § 23 an die Friedhofsverwaltung oder ein
Bestattungsunternehmen ausgefolgt.
-/

-- Modultabelle: § 23 Burgenländisches Leichen- und Bestattungswesengesetz (Urne außerhalb des Friedhofs) | `nicht_in_gewaesser`

namespace AustrianLawLean.BgldLBG.Aussen

open AustrianLawLean.Grundlagen.Wertung Wertung

/-- § 23: Beisetzung außerhalb eines Friedhofs. `verletzt`: private oder öffentliche Interessen; `gewaesser`: ein
    burgenländisches Gewässer. -/
def beisetzungAussenW (verletzt : Wertung) (gewaesser : Bool) : Wertung :=
  if gewaesser then .nein else nicht verletzt

/-- **§ 23:** In burgenländischen Gewässern nie. -/
theorem nicht_in_gewaesser (v : Wertung) : beisetzungAussenW v true = .nein := rfl

/-- **§ 23:** Außerhalb eines Friedhofes zulässig, sofern keine Interessen verletzt werden. -/
theorem bgld_aussen_interessen :
    beisetzungAussenW .nein false = .ja ∧ beisetzungAussenW .ja false = .nein := by decide

end AustrianLawLean.BgldLBG.Aussen
