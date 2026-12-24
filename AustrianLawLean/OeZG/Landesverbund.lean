import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.OeZG.Offenhaltezeiten

/-!
# Öffnungszeiten: Landesverordnung und Bundesrecht zusammen (§§ 3 bis 6 ÖZG)

Keine Rechtsauskunft. Siehe README.

Dieses Modul rechnet keine eigenen Zeiten. Es verbindet das Ergebnis einer Landesverordnung mit dem Ergebnis von
`OeZG.Offenhaltezeiten` (Zitate und Stand dort): Erlaubt die Verordnung oder das Öffnungszeitengesetz 2003 (ÖZG) eine
Zeit, ist sie erlaubt. Verbietet sie das ÖZG und erlaubt sie keine Verordnung, ist sie verboten. § 5 Abs 1 ÖZG: „An
Samstagen nach 18 Uhr, an Sonntagen, an Feiertagen und an Montagen bis 6 Uhr dürfen die Verkaufsstellen nur für
Verkaufstätigkeiten offen gehalten werden, für die durch Verordnungen gemäß Abs. 2 bis 4 bestimmte Offenhaltezeiten
festgelegt wurden.“ (`NOR40090394`, CC BY 4.0).

## Annahmen

* Die Verkaufsstelle fällt unter das ÖZG (§ 1) und unter keine Ausnahme des § 2 (Automat, Gastgewerbe, Tankstelle,
  Marktverkehr) und, soweit ein Landesmodul nichts anderes einträgt, nicht unter § 7 (Bahnhof, Flughafen, Theater,
  Messe).
* Die Wochenhöchstzeit (72 Stunden und die Zahlen der Verordnungen) ist nicht geprüft: Ein `ja` sagt nur, dass die
  Uhrzeit an diesem Tag zulässig ist.
* Das Bundesrecht ist erst ab dem 1. Jänner 2008 gerechnet (§ 12 Abs 4 ÖZG); für frühere Tage gibt es keine Antwort.

## Rechtsprechung

Zum Zusammenwirken siehe die Landesmodule.

## Nicht modelliert

Verordnungen nach §§ 4a und 5 ÖZG außerhalb der in den Landesmodulen genannten.
-/

-- Modultabelle: §§ 3 bis 6 ÖZG: Landesverordnung und Bundesrecht zusammen | `verbinde_nein_gdw`, `verbinde_ja_bei_verordnung`

namespace AustrianLawLean.OeZG.Landesverbund

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Offenhaltezeiten (Ware darfOffenHalten keine mode)

/-- Die Antwort des ÖZG ohne Verordnung für eine Verkaufsstelle mit dieser Ware zum Zeitpunkt `t`. `none`: vor dem
    1. Jänner 2008 (nicht gerechnet). -/
def bundesAntwort (ware : Ware) (tag : Datum) (t : Uhrzeit) : Option Bool :=
  if Datum.le ⟨2008, 1, 1⟩ tag then darfOffenHalten keine { mode with ware := ware } tag t.minute t.minute else none

/-- Die Verbindung: `verordnung` ist das Ergebnis der Landesverordnung (`ja` oder `offen`), `vielleichtErlaubt` sagt,
    dass eine Verordnung die Zeit nach einer anderen Lesart oder in einem nicht gerechneten Teil erlauben kann. -/
def verbinde (verordnung : Wertung) (vielleichtErlaubt : Bool) (bund : Option Bool) : Wertung :=
  if verordnung == .ja then .ja
  else match bund with
    | some true => .ja
    | some false => if vielleichtErlaubt then .offen else .nein
    | none => .offen

/-- Erlaubt die Verordnung, ist die Antwort `ja`. -/
theorem verbinde_ja_bei_verordnung (v : Bool) (bund : Option Bool) : verbinde .ja v bund = .ja := rfl

/-- `nein` gibt es genau dann, wenn die Verordnung nicht erlaubt, das Bundesrecht verbietet und keine Verordnung die
    Zeit nach anderer Lesart erlauben kann. -/
theorem verbinde_nein_gdw (w : Wertung) (v : Bool) (bund : Option Bool) :
    verbinde w v bund = .nein ↔ w ≠ .ja ∧ bund = some false ∧ v = false := by
  cases w <;> cases v <;> rcases bund with _ | (_ | _) <;> decide

/-- Beispiel: Montag, 21. Dezember 2026, 22.00 Uhr ist nach dem ÖZG verboten, 20.00 Uhr erlaubt. -/
example : bundesAntwort .allgemein ⟨2026, 12, 21⟩ (Uhrzeit.um 22 0) = some false := by decide +kernel

example : bundesAntwort .allgemein ⟨2026, 12, 21⟩ (Uhrzeit.um 20 0) = some true := by decide +kernel

/-- Beispiel: vor 2008 keine Antwort. -/
example : bundesAntwort .allgemein ⟨2007, 12, 31⟩ (Uhrzeit.um 10 0) = none := by decide +kernel

/-- Beispiele: der erste Tag mit Antwort und der Tag danach (1. Jänner 2008 ist Feiertag). -/
example : bundesAntwort .allgemein ⟨2008, 1, 1⟩ (Uhrzeit.um 10 0) = some false := by decide +kernel

example : bundesAntwort .allgemein ⟨2008, 1, 2⟩ (Uhrzeit.um 10 0) = some true := by decide +kernel

/-- Beispiele: verbietet das Bundesrecht, aber eine andere Lesart erlaubt, bleibt es offen; ohne Antwort des
    Bundesmoduls auch. -/
example : verbinde .offen true (some false) = .offen := rfl

example : verbinde .offen false none = .offen := rfl

end AustrianLawLean.OeZG.Landesverbund
