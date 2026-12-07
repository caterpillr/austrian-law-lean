import AustrianLawLean.Grundlagen.Abgabenarten

/-!
# Flugabgabe: Gegenstand, Befreiungen, Tarif in drei Fassungen und Berechnung (§§ 1 bis 5, 16 Flugabgabegesetz – FlugAbgG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Flugabgabegesetz (FlugAbgG, BGBl. I Nr. 111/2010 Art 57 = Budgetbegleitgesetz 2011, Gesetzesnummer 20007051): § 1 (`NOR40124217`), § 2 (`NOR40124218`),
§ 3 (`NOR40143659`), § 4 (`NOR40124220`), § 5 (`NOR40225646`; bis 31. August 2020 `NOR40191827`; bis 31. Dezember 2017 `NOR40143660`), § 16 (`NOR40225648`), Anlage 1 (`NOR40225649`), Anlage 2 (`NOR40193428`).
Die Aufgabenstellung sprach von einer Staffel Kurz-, Mittel- und Langstrecke; diese gab es bis 31. August 2020. Seit 1. September 2020 gilt ein Tarif von 12 Euro und 30 Euro für Flüge unter 350 km; die Anlagen 1 und 2 dienen seither nur
noch der Meldung (§ 10 Abs 3 Z 5).

Zitate:
* **§ 1 FlugAbgG:** „Der Flugabgabe unterliegt der Abflug eines Passagiers von einem inländischen Flughafen mit einem motorisierten Luftfahrzeug.“
* **§ 2 Abs 1 FlugAbgG:** „Motorisierte Luftfahrzeuge im Sinne dieses Bundesgesetzes sind Flugzeuge und Drehflügler, für die Mineralöl als Betriebsstoff eingesetzt wird.“
* **§ 2 Abs 2 FlugAbgG:** „Ein Flughafen ist ein öffentlicher Flugplatz, der für den internationalen Luftverkehr bestimmt ist und über die hiefür erforderlichen Einrichtungen verfügt (§ 64 des Luftfahrtgesetzes
  (LFG), BGBl. Nr. 253/1957).“
* **§ 2 Abs 5 FlugAbgG:** „Eine Zwischenlandung ist die Unterbrechung der Flugreise des Passagiers für weniger als 24 Stunden, wenn an die Unterbrechung ein Abflug an einen anderen Flugplatz als den Flugplätzen der
  vorangegangenen Abflüge anschließt.“
* **§ 3 FlugAbgG:** „Von der Flugabgabe ist befreit: 1. Der Abflug von Passagieren, die das zweite Lebensjahr noch nicht vollendet haben und über keinen eigenen Sitzplatz verfügen. 2. Der Abflug von Personen, die zur
  Flugbesatzung gehören oder die als Flugbesatzungsmitglieder eines anderen Fluges an ihren Einsatzort oder von ihrem Einsatzort geflogen werden. 3. Der Abflug zu Ausbildungszwecken oder zum Zweck des Absprunges
  mit einem Fallschirm. 4. Der Abflug ausschließlich zu militärischen, medizinischen oder humanitären Zwecken. 5. Der Abflug von Transit- und Transferpassagieren nach einer Zwischenlandung auf einem inländischen
  Flughafen, die zu einer planmäßigen Unterbrechung der Flugreise des Passagiers von weniger als 24 Stunden geführt hat. 6. Der Abflug nach einer nicht planmäßigen Landung. 7. Der Abflug von Luftfahrzeuge n mit einem
  höchstzulässigen Abfluggewicht bis einschließlich 2 000 Kilogramm. 8. Der Abflug von staatlichen Luftfahrzeugen im Sinne des Art. 3 des Abkommens über die internationale Zivilluftfahrt, BGBl. Nr. 97/1949.“
* **§ 4 FlugAbgG:** „Die Flugabgabe bemisst sich nach der Lage des Zielflugplatzes und der Anzahl der beförderten Passagiere.“
* **§ 5 FlugAbgG, geltende Fassung:** „(1) Die Flugabgabe beträgt 12 Euro je Passagier. (2) Abweichend von Abs. 1 beträgt die Flugabgabe 30 Euro je Passagier, wenn die Entfernung zwischen dem inländischen Flughafen, von
  dem aus der Abflug erfolgt, und dem Zielflugplatz weniger als 350 km beträgt. Die genannte Entfernung wird nach der Methode der Großkreisentfernung ermittelt. (3) Die Abgabe für Kurzstreckenflüge versteht sich
  einschließlich einer allenfalls anfallenden Umsatzsteuer.“
* **§ 5 Abs 1 FlugAbgG, Fassung bis 31. August 2020 (`NOR40191827`):** „Die Flugabgabe beträgt je Passagier für Abflüge mit einem Zielflugplatz innerhalb der Kurzstrecke gemäß Anlage 1 3,50 Euro Mittelstrecke gemäß
  Anlage 2 7,50 Euro Langstrecke 17,50 Euro.“ Abs 2 dieser Fassung: „Ein Zielflugplatz liegt innerhalb der Langstrecke, wenn er in einem Staatsgebiet oder Gebiet liegt, das weder in der Anlage 1 noch in der
  Anlage 2 angeführt ist.“
* **§ 16 Abs 7 FlugAbgG:** „§ 5 Abs. 1 und 2 und § 10 Abs. 3 Z 5, jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 96/2020, treten mit 1. September 2020 in Kraft. Sie sind auf Abflüge von Passagieren von einem
  inländischen Flughafen nach dem 31. August 2020 anzuwenden. Auf Abflüge bis zu diesem Zeitpunkt sind § 5 und § 10 Abs. 3 Z 5 Flugabgabegesetz, jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2019, weiter
  anzuwenden. Letzteres gilt zudem in Fällen, in denen einem Abflug nach dem 31. August 2020 ein Rechtsgeschäft zu Grunde liegt, das vor dem 1. September 2020 abgeschlossen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Staaten der Anlagen 1 und 2 stehen im RIS (`NOR40225649`, `NOR40193428`); das Modell nimmt die Zone als Eingabe.

## Rechtsprechung

Abfrage: `ris.py judikatur "FlugAbgG"` (Vwgh, Vfgh) ergab keine Entscheidung zum Tarif oder zu den Befreiungen. Gefestigte Rechtsprechung, aus der Zahlen für einen Praxisfall zu nehmen wären, liegt nicht vor.

## Befunde

* **Die Staffel nach Zonen ist seit 1. September 2020 abgeschafft (`betrag`):** 12 Euro je Passagier, 30 Euro bei einer Entfernung von weniger als 350 km; genau 350 km sind 12 Euro. Ein Langstreckenflug wurde dadurch
  von 17,50 Euro auf 12 Euro billiger (`neu_langstrecke_billiger`), ein Kurzstreckenflug jenseits von 350 km von 3,50 Euro auf 12 Euro teurer (`neu_kurzstrecke_teurer`).
* **Das Rechtsgeschäft vor dem 1. September 2020 hält den alten Tarif am Leben (`fassungFuer`):** Ein Flug am 1. Oktober 2020 mit einem Ticket, das am 15. August 2020 gekauft wurde, zahlt noch nach der Staffel; mit einem
  Ticket vom 1. September 2020 den neuen Tarif (§ 16 Abs 7 letzter Satz).
* **Was keine Abgabe auslöst (`abgabepflichtig`, `personBefreit`):** Nach § 3 sind Abflüge mit kleinen Luftfahrzeugen (bis einschließlich 2 000 kg), staatlichen Luftfahrzeugen, Ausbildungs-, Fallschirm-,
  militärischen, medizinischen und humanitären Flügen sowie nach nicht planmäßiger Landung befreit; je Person Säuglinge ohne Sitzplatz, Flugbesatzung und Transitpassagiere unter 24 Stunden.
* **Der Sitzplatz entscheidet (`personBefreit`):** Ein Kind unter zwei Jahren mit eigenem Sitzplatz zahlt; ein Kind von genau 24 Monaten hat das zweite Lebensjahr vollendet und zahlt auch ohne Sitzplatz.
* **Der Betriebsstoff entscheidet über den Gegenstand (`motorisiert`):** Nach dem Wortlaut sind nur Luftfahrzeuge mit Mineralöl als Betriebsstoff motorisiert im Sinn des Gesetzes; ob ein Flug mit anderem Betriebsstoff
  (Elektroantrieb, rein synthetischer Kraftstoff) darunter fällt, ist nicht entschieden (Issue-Kandidat, siehe `paket/AP120.json`).

**Annahmen:** (1) Die Zone (Anlage 1, 2) für die Fassung bis 31. August 2020 ist Eingabe (`Zone`). (2) Die Entfernung ist die Großkreisentfernung in Metern (Eingabe; der Wortlaut sagt nichts über Rundung). (3) Daten als
`Jahr * 10000 + Monat * 100 + Tag`. (4) Für die Fassungen vor 2018 gibt es keinen Tarif im Modell (`betrag` gibt `none`). (5) „Die Abgabe für Kurzstreckenflüge“ (Abs 3) wird in der geltenden Fassung auf die Flüge von weniger als
350 km bezogen (Lesart; in der alten Fassung auf die Kurzstrecke der Anlage 1).

## Nicht modelliert

Der Betrieb des Flughafens im Einzelnen (§ 64 LFG), Zwischenlandung im Einzelnen (Eingabe: Dauer der Unterbrechung), Rundflüge (§ 2 Abs 5 letzter Satz), die Fassungen vor 2018 (7 und 15 und 35 Euro, davor andere Beträge),
die Umsatzsteuer im Einzelnen, die Pflichten der Halter (§§ 9, 10, 11, in `FlugAbgG.Schuld` teilweise), Verordnungen (§ 12) und die Evaluierung (§ 15).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FlugAbgG.Abgabe

open AustrianLawLean.Grundlagen.Abgabenarten (Typ)

/-- Ein Datum als `Jahr * 10000 + Monat * 100 + Tag` (31. August 2020 ist 20200831). -/
def datum (jahr mon tag : Nat) : Nat := jahr * 10000 + mon * 100 + tag

/-! ## Gegenstand und Befreiungen des Abflugs (§§ 1 bis 3) -/

/-- Ein Abflug mit den Merkmalen, die § 1 bis § 3 ansprechen (Eingaben). -/
structure Abflug where
  /-- Abflug von einem inländischen Flughafen (öffentlicher Flugplatz für den internationalen Luftverkehr, § 2 Abs 2). -/
  vonInlaendischemFlughafen : Bool
  /-- Flugzeug oder Drehflügler, für den Mineralöl als Betriebsstoff eingesetzt wird (§ 2 Abs 1). -/
  mineraloel : Bool
  /-- Höchstzulässiges Abfluggewicht in Kilogramm (§ 3 Z 7: bis einschließlich 2 000 kg befreit). -/
  abfluggewichtKg : Nat
  /-- Abflug zu Ausbildungszwecken oder zum Zweck des Absprunges mit einem Fallschirm (§ 3 Z 3). -/
  ausbildungOderFallschirm : Bool
  /-- Abflug ausschließlich zu militärischen, medizinischen oder humanitären Zwecken (§ 3 Z 4). -/
  ausschliesslichMilitaerMedizinHumanitaer : Bool
  /-- Abflug nach einer nicht planmäßigen Landung (§ 3 Z 6). -/
  nachNichtPlanmaessigerLandung : Bool
  /-- Staatliches Luftfahrzeug im Sinn des Art. 3 des Abkommens über die internationale Zivilluftfahrt (§ 3 Z 8). -/
  staatlich : Bool
  deriving DecidableEq, Repr

/-- § 1 und § 2 Abs 1: Der Abflug unterliegt der Abgabe dem Grunde nach, wenn er von einem inländischen Flughafen mit einem motorisierten Luftfahrzeug erfolgt. -/
def unterliegt (a : Abflug) : Bool := a.vonInlaendischemFlughafen && a.mineraloel

/-- § 3 Z 3, 4, 6, 7, 8: Der Abflug ist (für alle Passagiere) befreit. -/
def abflugBefreit (a : Abflug) : Bool :=
  a.ausbildungOderFallschirm || a.ausschliesslichMilitaerMedizinHumanitaer || a.nachNichtPlanmaessigerLandung || decide (a.abfluggewichtKg ≤ 2000) || a.staatlich

/-- Der Abflug löst Abgabe aus: Er unterliegt der Abgabe und ist nicht nach § 3 Z 3, 4, 6, 7, 8 befreit. -/
def abgabepflichtig (a : Abflug) : Bool := unterliegt a && !abflugBefreit a

/-- Ein Linienflug: von einem inländischen Flughafen, Mineralöl, 70 Tonnen, keine Befreiung. -/
def linienflug : Abflug := ⟨true, true, 70000, false, false, false, false⟩

/-- Jede Befreiung der Z 3, 4, 6, 7, 8 und jedes Merkmal des Gegenstands ändert das Ergebnis; Gewicht: 2 000 kg befreit, 2 001 kg nicht. -/
example : abgabepflichtig linienflug = true ∧ abgabepflichtig { linienflug with vonInlaendischemFlughafen := false } = false ∧
    abgabepflichtig { linienflug with mineraloel := false } = false ∧ abgabepflichtig { linienflug with ausbildungOderFallschirm := true } = false ∧
    abgabepflichtig { linienflug with ausschliesslichMilitaerMedizinHumanitaer := true } = false ∧
    abgabepflichtig { linienflug with nachNichtPlanmaessigerLandung := true } = false ∧ abgabepflichtig { linienflug with staatlich := true } = false ∧
    abgabepflichtig { linienflug with abfluggewichtKg := 2000 } = false ∧ abgabepflichtig { linienflug with abfluggewichtKg := 2001 } = true := by decide

/-- Was nicht der Abgabe unterliegt, löst keine aus (auch nicht bei fehlender Befreiung). -/
theorem nicht_unterliegend_keine_abgabe (a : Abflug) (h : unterliegt a = false) : abgabepflichtig a = false := by
  simp [abgabepflichtig, h]

/-- Eine Person an Bord. -/
structure Person where
  /-- Alter in vollendeten Monaten (§ 3 Z 1: das zweite Lebensjahr noch nicht vollendet heißt unter 24 Monaten). -/
  alterMonate : Nat
  /-- Die Person verfügt über einen eigenen Sitzplatz. -/
  eigenerSitzplatz : Bool
  /-- Zur Flugbesatzung gehörend oder als Flugbesatzungsmitglied eines anderen Fluges an den oder vom Einsatzort geflogen (§ 3 Z 2). -/
  besatzung : Bool
  /-- Transit- oder Transferpassagier nach einer Zwischenlandung auf einem inländischen Flughafen; die planmäßige Unterbrechung dauerte so viele Stunden (§ 3 Z 5), `none` für andere Passagiere. -/
  transitUnterbrechungStunden : Option Nat
  deriving DecidableEq, Repr

/-- § 3 Z 1, 2, 5: Die Person ist befreit: Kind unter zwei Jahren ohne eigenen Sitzplatz; Flugbesatzung; Transit- oder Transferpassagier nach einer Unterbrechung von weniger als 24 Stunden. -/
def personBefreit (p : Person) : Bool :=
  (decide (p.alterMonate < 24) && !p.eigenerSitzplatz) || p.besatzung ||
    (match p.transitUnterbrechungStunden with
      | some h => decide (h < 24)
      | none => false)

/-- Die Befreiungen je Person: Säugling ohne Sitzplatz befreit, mit Sitzplatz nicht; 24 Monate alt zahlt auch ohne Sitzplatz; Besatzung befreit; Transit unter 24 Stunden befreit, 24 Stunden nicht. -/
example : personBefreit ⟨10, false, false, none⟩ = true ∧ personBefreit ⟨10, true, false, none⟩ = false ∧ personBefreit ⟨24, false, false, none⟩ = false ∧
    personBefreit ⟨400, true, true, none⟩ = true ∧ personBefreit ⟨400, true, false, some 23⟩ = true ∧ personBefreit ⟨400, true, false, some 24⟩ = false ∧
    personBefreit ⟨400, true, false, none⟩ = false := by decide

/-! ## Tarif (§ 5) und Fassungen (§ 16 Abs 7) -/

/-- Die Zone des Zielflugplatzes nach den Anlagen 1 und 2 (nur für die Fassung bis 31. August 2020 maßgeblich). -/
inductive Zone where
  | kurz
  | mittel
  | lang
  deriving DecidableEq, Repr

/-- Die Fassung des Tarifs. -/
inductive Fassung where
  /-- Vor 2018: nicht modelliert. -/
  | frueher
  /-- 1. Jänner 2018 bis 31. August 2020: 3,50, 7,50 und 17,50 Euro je Zone (`NOR40191827`). -/
  | bis2020
  /-- Seit 1. September 2020: 12 Euro, 30 Euro unter 350 km (`NOR40225646`). -/
  | ab2020
  deriving DecidableEq, Repr

/-- § 16 Abs 5, 7: Welche Fassung gilt für den Abflug am `abflug` (Datum), `rechtsgeschaeft` ist das Datum des Abschlusses des zugrunde liegenden Rechtsgeschäfts (`none`, wenn keines):
    Bis 31. August 2020 und für Abflüge nach diesem Tag mit einem Rechtsgeschäft vor dem 1. September 2020 die alte Fassung (ab 1. Jänner 2018), sonst die neue. Vor 2018: `frueher`. -/
def fassungFuer (abflug : Nat) (rechtsgeschaeft : Option Nat) : Fassung :=
  if abflug < datum 2018 1 1 then .frueher
  else if abflug ≤ datum 2020 8 31 then .bis2020
  else
    match rechtsgeschaeft with
    | some r => if r < datum 2020 9 1 then .bis2020 else .ab2020
    | none => .ab2020

/-- 31. August 2020 alt; 1. September 2020 neu; Abflug am 1. Oktober 2020 mit Rechtsgeschäft vom 15. August 2020 noch alt, mit Rechtsgeschäft vom 1. September 2020 neu; ohne Rechtsgeschäft neu; 2017 früher. -/
example : fassungFuer (datum 2020 8 31) none = .bis2020 ∧ fassungFuer (datum 2020 9 1) none = .ab2020 ∧
    fassungFuer (datum 2020 10 1) (some (datum 2020 8 15)) = .bis2020 ∧ fassungFuer (datum 2020 10 1) (some (datum 2020 9 1)) = .ab2020 ∧
    fassungFuer (datum 2017 12 31) none = .frueher ∧ fassungFuer (datum 2018 1 1) none = .bis2020 := by decide

/-- 350 Kilometer in Metern. -/
def kurzstreckeMeter : Nat := 350000

/-- Der Tarif je Passagier in Cent. Fassung bis 31. August 2020: nach der Zone (350, 750, 1750); seit 1. September 2020: 3000, wenn die Entfernung weniger als 350 km beträgt, sonst 1200. Vor 2018: `none`
    (nicht modelliert). `entfernungMeter` ist die Großkreisentfernung zum Zielflugplatz. -/
def betrag (f : Fassung) (z : Zone) (entfernungMeter : Nat) : Option Nat :=
  match f with
  | .frueher => none
  | .bis2020 => some (match z with | .kurz => 350 | .mittel => 750 | .lang => 1750)
  | .ab2020 => some (if entfernungMeter < kurzstreckeMeter then 3000 else 1200)

/-- 349 999 Meter sind weniger als 350 km: 30 Euro; genau 350 km: 12 Euro. -/
example : betrag .ab2020 .lang 349999 = some 3000 ∧ betrag .ab2020 .lang 350000 = some 1200 ∧ betrag .ab2020 .kurz 1000000 = some 1200 := by decide

/-- Die alte Staffel nach Zonen: 3,50, 7,50, 17,50 Euro (Entfernung ohne Bedeutung). -/
example : betrag .bis2020 .kurz 0 = some 350 ∧ betrag .bis2020 .mittel 5000000 = some 750 ∧ betrag .bis2020 .lang 100 = some 1750 ∧ betrag .frueher .kurz 0 = none := by decide

/-- Seit 1. September 2020 ist der Tarif für jeden Flug mindestens 12 Euro, nie weniger. -/
theorem neu_mindestens_12_euro (z : Zone) (e : Nat) : ∃ b, betrag .ab2020 z e = some b ∧ 1200 ≤ b := by
  unfold betrag
  by_cases h : e < kurzstreckeMeter
  · exact ⟨3000, by simp [h], by omega⟩
  · exact ⟨1200, by simp [h], by omega⟩

/-- Ein Langstreckenflug (Entfernung ab 350 km) wurde durch die Neufassung billiger: 12 statt 17,50 Euro. -/
theorem neu_langstrecke_billiger (e : Nat) (h : kurzstreckeMeter ≤ e) : ∃ a n, betrag .bis2020 .lang e = some a ∧ betrag .ab2020 .lang e = some n ∧ n < a := by
  refine ⟨1750, 1200, rfl, ?_, by omega⟩
  simp [betrag, Nat.not_lt.mpr h]

/-- Ein Kurzstreckenflug (Zone 1) jenseits von 350 km wurde durch die Neufassung teurer: 12 statt 3,50 Euro. -/
theorem neu_kurzstrecke_teurer (e : Nat) (h : kurzstreckeMeter ≤ e) : ∃ a n, betrag .bis2020 .kurz e = some a ∧ betrag .ab2020 .kurz e = some n ∧ a < n := by
  refine ⟨350, 1200, rfl, ?_, by omega⟩
  simp [betrag, Nat.not_lt.mpr h]

/-! ## Berechnung (§ 4) -/

/-- § 4: Die Flugabgabe bemisst sich nach der Lage des Zielflugplatzes und der Anzahl der beförderten Passagiere: Tarif mal Zahl der nicht befreiten Personen, wenn der Abflug abgabepflichtig ist, sonst 0.
    `none` bei der nicht modellierten Fassung. -/
def abgabe (f : Fassung) (z : Zone) (entfernungMeter : Nat) (a : Abflug) (personen : List Person) : Option Nat :=
  match betrag f z entfernungMeter with
  | none => none
  | some b => some (if abgabepflichtig a then b * (personen.filter (fun p => !personBefreit p)).length else 0)

/-- Ein Abflug von Wien mit 100 Personen an Bord (fiktive Zahlen): 2 Säuglinge ohne Sitzplatz, 6 Besatzungsmitglieder, 4 Transitpassagiere nach 5 Stunden Unterbrechung, 88 übrige: 88 zahlen. Mit dem Tarif ab 2020 von 12 Euro (Entfernung 1 000 km)
    ergibt das 1 056 Euro; auf einer Strecke von 300 km 2 640 Euro; nach der alten Staffel (Langstrecke) 1 540 Euro. -/
def personenBeispiel : List Person :=
  List.replicate 88 ⟨400, true, false, none⟩ ++ List.replicate 2 ⟨10, false, false, none⟩ ++ List.replicate 6 ⟨400, true, true, none⟩ ++
    List.replicate 4 ⟨400, true, false, some 5⟩

example : abgabe .ab2020 .lang 1000000 linienflug personenBeispiel = some 105600 ∧ abgabe .ab2020 .lang 300000 linienflug personenBeispiel = some 264000 ∧
    abgabe .bis2020 .lang 1000000 linienflug personenBeispiel = some 154000 ∧ abgabe .ab2020 .lang 1000000 { linienflug with staatlich := true } personenBeispiel = some 0 ∧
    abgabe .frueher .lang 1000000 linienflug personenBeispiel = none := by decide

/-- Befreite Personen kosten nichts: Ist jede Person befreit, ist die Abgabe 0, welche Fassung auch gilt. -/
theorem alle_befreit_abgabe_null (f : Fassung) (z : Zone) (e : Nat) (a : Abflug) (ps : List Person) (h : ∀ p ∈ ps, personBefreit p = true) (hf : f ≠ .frueher) :
    abgabe f z e a ps = some 0 := by
  have h0 : ps.filter (fun p => !personBefreit p) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro p hp
    simp [h p hp]
  cases f
  · exact absurd rfl hf
  · simp [abgabe, betrag, h0]
  · simp [abgabe, betrag, h0]

/-- Mehr zahlende Passagiere, nie weniger Abgabe (bei gleichem Tarif): Die Abgabe wächst mit der Zahl der Personen, die nicht befreit sind. -/
theorem abgabe_monoton_passagiere (f : Fassung) (z : Zone) (e : Nat) (a : Abflug) (ps : List Person) (p : Person) :
    ∀ x y, abgabe f z e a ps = some x → abgabe f z e a (p :: ps) = some y → x ≤ y := by
  intro x y hx hy
  unfold abgabe at hx hy
  cases hb : betrag f z e with
  | none => simp [hb] at hx
  | some b =>
    simp only [hb, Option.some.injEq] at hx hy
    subst hx
    subst hy
    by_cases ha : abgabepflichtig a = true
    · simp only [ha, ite_true, List.filter_cons]
      by_cases hp : (!personBefreit p) = true
      · simp [hp, Nat.mul_add]
      · simp [hp]
    · simp [ha]

/-- Die Flugabgabe in der Ordnung der Abgaben: Steuer, vom Bund erhoben, gemeinschaftliche Bundesabgabe nach FAG 2024 § 10 Abs 1 (so führt `site/steuern.json` die Flugabgabe, Gruppe der Steuern vom Umsatz, Verkehr und Vermögen). -/
def flugabgabeTyp : Typ := ⟨.steuer, .bund, .gemeinschaftlichBund⟩

theorem flugabgabeTyp_in_gruppe : Grundlagen.Abgabenarten.Gruppe.umsatzVerkehrVermoegen.erlaubt flugabgabeTyp = true ∧
    Grundlagen.Abgabenarten.Gruppe.zoelle.erlaubt flugabgabeTyp = false := by decide

end AustrianLawLean.FlugAbgG.Abgabe
