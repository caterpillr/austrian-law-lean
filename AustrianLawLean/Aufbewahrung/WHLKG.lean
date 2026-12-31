import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.WHLKG.Inverkehrbringen
import AustrianLawLean.WHLKG.Pruefberechtigte

/-!
# Aufbewahrung der Unterlagen zur Heizung in Wien für die Übersicht (§§ 10, 11d, 11f, 20, 28 WHLKG 2015)

Fassung: RIS, Landesrecht Wien, Gesetzesnummer `20000505`, § 20 (`LWI40012088`), § 10 (`LWI40010911`), § 11d (`LWI40012099`), § 11f
(`LWI40012101`), § 28 (`LWI40018234`), Stand 31. Dezember 2026.

§ 20 nennt keine Zahl von Jahren: Die Prüfberichte sind im Aufstellungsraum zu verwahren, die Belege über Brenn- und Kraftstoffe
„zumindest bis zur nächsten wiederkehrenden Überprüfung“. Auch § 10 Abs 3 („für die Dauer des Betriebs der Heizungsanlage“) und
§ 11f Abs 6 (Datenblatt, ohne Dauer) nennen keine Jahre. Die Jahreszahlen stehen in § 11d Abs 4 (Unterlagen zur
Konformitätsbewertung, zehn Jahre), § 11f Abs 2 (technische Dokumentation zur Energiekennzeichnung, fünf Jahre) und § 28 Abs 7
(Prüfberichte der Messgeräte, zumindest drei Jahre; die Frist rechnet ab dem Datum des Berichts, eine Lesart, der Absatz nennt
keinen Beginn).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Unterlagen zur Heizung in Wien (§§ 10 Abs 3, 11d Abs 4, 11f Abs 2 und 6, 20 Abs 2 und 3, 28 Abs 7 WHLKG) | `zahl_whlkg_unterlagen`, `zahl_whlkg_herstellung`

namespace AustrianLawLean.Aufbewahrung.WHLKG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.WHLKG.Inverkehrbringen AustrianLawLean.WHLKG.Pruefberechtigte

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | heizungsunterlagen
  | heizdokumentation
  | konformitaetsunterlagen
  | energiedokumentation
  | messgeraetbericht
  deriving DecidableEq, Repr

/-- Die Jahreszahl des Gesetzes; null heißt, dass es keine nennt. -/
def jahre : Zeile → Nat
  | .heizungsunterlagen => 0
  | .heizdokumentation => 0
  | .konformitaetsunterlagen => 10
  | .energiedokumentation => 5
  | .messgeraetbericht => 3

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .heizungsunterlagen => 0
  | .heizdokumentation => 0
  | .konformitaetsunterlagen => 0
  | .energiedokumentation => 0
  | .messgeraetbericht => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .heizungsunterlagen => .pflicht
  | .heizdokumentation => .pflicht
  | .konformitaetsunterlagen => .pflicht
  | .energiedokumentation => .pflicht
  | .messgeraetbericht => .pflicht

/-- Die Zeilen ohne Jahreszahl: Die Dokumentation ist für die Dauer des Betriebs aufzubewahren. -/
theorem zahl_whlkg_unterlagen :
    jahre .heizungsunterlagen = 0 ∧ monateDazu .heizungsunterlagen = 0 ∧ art .heizungsunterlagen = .pflicht ∧
      jahre .heizdokumentation = 0 ∧ monateDazu .heizdokumentation = 0 ∧ art .heizdokumentation = .pflicht ∧
      dokumentationAufbewahren .ja = .besteht ∧ dokumentationAufbewahren .nein = .endetNachDiesemAbsatz := by
  decide

/-- Die Jahreszahlen an der Grenze: zehn Jahre für die Konformitätsunterlagen, fünf für die Energiekennzeichnung, drei für die
    Prüfberichte der Messgeräte; der letzte Tag zählt noch, der nächste nicht mehr. -/
theorem zahl_whlkg_herstellung :
    bereithalten ⟨2020, 5, 10⟩ ⟨2030, 5, 10⟩ = .besteht ∧ bereithalten ⟨2020, 5, 10⟩ ⟨2030, 5, 11⟩ = .endetNachDiesemAbsatz ∧
      bereithaltenEtikett ⟨2020, 5, 10⟩ ⟨2025, 5, 10⟩ = .besteht ∧
      bereithaltenEtikett ⟨2020, 5, 10⟩ ⟨2025, 5, 11⟩ = .endetNachDiesemAbsatz ∧
      berichtAufbewahren ⟨2026, 3, 10⟩ ⟨2029, 3, 10⟩ = true ∧ berichtAufbewahren ⟨2026, 3, 10⟩ ⟨2029, 3, 11⟩ = false ∧
      jahre .konformitaetsunterlagen = 10 ∧ jahre .energiedokumentation = 5 ∧ jahre .messgeraetbericht = 3 ∧
      monateDazu .konformitaetsunterlagen = 0 ∧ monateDazu .energiedokumentation = 0 ∧ monateDazu .messgeraetbericht = 0 := by
  decide

end AustrianLawLean.Aufbewahrung.WHLKG
