import AustrianLawLean.Draussen.Begriffe

/-!
# Tiroler Campinggesetz 2001: Kampieren außerhalb von Campingplätzen

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `20000099`, Stand 25. Dezember 2026: § 1 (`LTI40039509`), § 2 (`LTI40051519`), § 3 (`LTI40036898`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 3 Abs 1:** „Das Kampieren außerhalb von Campingplätzen ist verboten, ausgenommen auf Grundflächen, für die eine Verordnung nach Abs. 6 erlassen worden ist.“
* **§ 2 lit a:** „„Kampieren“ das Nächtigen von Personen in mobilen Unterkünften, wie Zelten, Wohnwägen, Kraftfahrzeugen, Wohnmobilen, Mobilheimen und dergleichen, im Rahmen des Tourismus; jedenfalls nicht als Kampieren gilt ein Aufenthalt, insoweit dieser lediglich der Wiederherstellung der Fahrtüchtigkeit dient;“

## Rechtsprechung

* LVwG Tirol 22. 12. 2025, LVwG-2025/15/3075-1 (ECLI:AT:LVWGTI:2025:LVwG.2025.15.3075.1): Ein Parkplatz wird nicht schon dadurch
  zum Campingplatz, dass ein Schild das Übernachten zur Wiederherstellung der Fahrtüchtigkeit erlaubt.

## Befunde

* `tirol_zustimmung_egal`: Auch mit Zustimmung der Person, der der Grund gehört, ist Kampieren verboten.

## Nicht modelliert

* Kurze anlassbedingte Ausnahmen des § 1 Abs 2 (öffentliche Körperschaften, Kirchen, Schulen und Jugendbetreuung; Biwakieren im hochalpinen Gelände), Entfernungsauftrag, Strafen.
* Ausruhen zur Wiederherstellung der Fahrtüchtigkeit ist kein Kampieren (nicht Teil der Funktion).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kampieren außerhalb von Campingplätzen verboten (§ 3 TirCampG) | `tirol_zustimmung_egal`, `tirol_gemeindeflaeche`

set_option autoImplicit false

namespace AustrianLawLean.TirCampG.Ausserhalb

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 3 Abs 1 mit § 2 lit a: Nächtigen in Zelt, Wohnmobil oder Kraftfahrzeug im Rahmen des Tourismus (`tourismus`) ist außerhalb von
Campingplätzen verboten, außer die Gemeinde hat für den Grund eine Verordnung nach Abs 6 erlassen (`gemeindeErlaubt`).

@key 20000099/p3/abs1

@nicht-modelliert 20000099/p3/abs2: Entfernungsauftrag, Ausnahmeverordnung und Vollstreckung, nicht modelliert
@nicht-modelliert 20000099/p3/abs3: Entfernungsauftrag, Ausnahmeverordnung und Vollstreckung, nicht modelliert
@nicht-modelliert 20000099/p3/abs4: Entfernungsauftrag, Ausnahmeverordnung und Vollstreckung, nicht modelliert
@nicht-modelliert 20000099/p3/abs5: Entfernungsauftrag, Ausnahmeverordnung und Vollstreckung, nicht modelliert
@nicht-modelliert 20000099/p3/abs6: Entfernungsauftrag, Ausnahmeverordnung und Vollstreckung, nicht modelliert -/
def verboten (_u : Unterkunft) (o : Ort) : Wertung := und (ofBool o.tourismus) (nicht o.gemeindeErlaubt)

/-- Zustimmung ändert nichts. -/
theorem tirol_zustimmung_egal (u : Unterkunft) (o : Ort) (z : Bool) :
    verboten u { o with zustimmung := z } = verboten u o := rfl

/-- Auf einer Fläche mit Gemeindeverordnung ist es nicht nach § 3 verboten. -/
theorem tirol_gemeindeflaeche (u : Unterkunft) (o : Ort) (h : o.gemeindeErlaubt = .ja) : verboten u o = .nein := by
  cases hh : o.tourismus <;> simp [verboten, h, hh, und, nicht, ofBool]

/-- **Satz:** Ist offen, ob die Gemeinde die Fläche freigegeben hat, ist beim Nächtigen im Rahmen des Tourismus auch das Ergebnis
offen. -/
theorem tirol_gemeindeflaeche_offen :
    verboten .zelt ⟨true, false, false, .nein, .offen, true, false, .nein⟩ = .offen := by
  decide

/-- § 2 lit a: Als Kampieren gilt auch das Nächtigen in Kraftfahrzeugen; ein Aufenthalt nur zur Wiederherstellung der
Fahrtüchtigkeit nicht. -/
def autoSchlafen : AutoRegel := .erfasst

end AustrianLawLean.TirCampG.Ausserhalb
