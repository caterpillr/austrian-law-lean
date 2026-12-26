import AustrianLawLean.LandesVergabe.Gebuehren
import AustrianLawLean.SbgVergKG.Nachpruefung

/-!
# Salzburger Vergabekontrollgesetz 2018: Pauschalgebühr, Gebührenersatz, Mutwillensstrafe (§§ 10, 11, 19, 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001173, Gesamtfassung vom 25. Dezember 2026. Dokumentnummern: § 10
`LSB40021350`, § 11 `LSB40021351`, § 19 `LSB40021359`, § 22 `LSB40021362`.

**§ 10 S.VKG 2018** (Auszug): „Für Anträge gemäß den §§ 12 Abs 1, 20 Abs 1 und 23 Abs 1 und 2 hat der Antragsteller bzw die
Antragstellerin nach Maßgabe der folgenden Bestimmungen jeweils eine Pauschalgebühr zu entrichten“. Z 3: „Für Anträge gemäß
§ 20 Abs 1 ist eine Gebühr in der Höhe von 50 % der festgesetzten Gebühr zu entrichten.“ Z 4: weitere Anträge „lediglich eine
Gebühr in der Höhe von 80 % der festgesetzten Gebühr“. Z 6: bei Zurückziehung vor der Kundmachung der Verhandlung oder, ohne
Verhandlung, vor der Entscheidung „lediglich eine Gebühr in der Höhe von 50 % der für den jeweiligen Antrag festgesetzten oder
gemäß Z 4 reduzierten Gebühr“, nach der Kundmachung, aber vor der Verhandlung „80 %“.

**§ 11 Abs 1 S.VKG 2018** (Auszug): „wenn auch nur teilweise obsiegende Beschwerdeführer bzw Beschwerdeführerin hat Anspruch
auf Ersatz“.

**§ 19 und § 22 Abs 4 S.VKG 2018**: Höchstgrenze „ein Prozent des geschätzten Auftragswertes, bei
Konzessionsvergabeverfahren höchstens 40.000 Euro, ansonsten höchstens jedoch 20.000 Euro“.

## Geltungsbeginn

Das Gesetz gilt seit dem Tag nach seiner Kundmachung (§ 30 Abs 1; `SbgVergKG.Nachpruefung.inkraft`, 28. August 2018). Für früher
eingeleitete Vergabeverfahren kein Ergebnis. Das ist eine vorsichtige Lesart: § 30 Abs 2 regelt nur anhängige Verfahren und bei
beendeten Vergabeverfahren die Feststellung.

## Lesarten

* Die festgesetzten Gebührensätze sind ganze Euro; das Gesetz sieht keine Rundung vor. Die Funktion `gebuehrCent` rechnet mit
  ganzen Prozenten in Cent (ein Prozent eines Euro ist ein Cent), das ist ohne Rundung genau.
* Für den zurückgezogenen Antrag auf einstweilige Verfügung gelten 50 % bzw. 80 % der nach Z 3 halbierten Gebühr, auch wenn
  Z 6 nur die nach Z 4 reduzierte Gebühr nennt.
* Die Zurückziehung nach der Verhandlung ermäßigt nicht (Z 6 nennt sie nicht).
* Für das Feststellungsverfahren nennt das Gesetz keine Höchstgrenze der Mutwillensstrafe: ‚nicht geregelt‘.

* Für das Feststellungsverfahren dürfte über die Verweisung auf das AVG die Höchstgrenze des § 35 AVG selbst gelten; das ist nicht
  modelliert.

## Rechtsprechung

VwGH Ro 2021/04/0036, 28. März 2023 (ECLI:AT:VWGH:2023:RO2021040036.J07): Die Zurückziehung nach einer Klaglosstellung lässt
den Ersatzanspruch bestehen, Anspruchsgrundlage ist die Klaglosstellung. ECLI:AT:VWGH:2023:RO2021040036.J01: Für den Ersatz der
Gebühr der einstweiligen Verfügung ist bei Klaglosstellung hypothetisch zu prüfen, wie über den Antrag zu entscheiden gewesen
wäre. ECLI:AT:VWGH:2023:RO2021040036.J02 und `.J05`: Ursächlichkeit und Notwendigkeit (`LandesVergabe.Gebuehren`).
Abgefragt am 26. Dezember 2026 (VwGH und Lvwg, Normtreffer ‚LVergKG Slbg 2018 §10‘ und ‚§11‘).

EuGH 14. Juli 2022, C-274/21 und C-275/21 (EPIC Financial Consulting), Spruchpunkt 6: Art. 47 der Charta steht einer Regelung
entgegen, nach der bei einem Verfahren ohne vorherige Bekanntmachung »Pauschalgebühren in nicht absehbarer Höhe zu entrichten«
sind. Spruchpunkt 5 betrifft Ermittlungen zur Gebühr vor der Entscheidung über den Eilantrag. Die Salzburger Vergabekontrollgebühren-Verordnung 2018 (§ 1) staffelt nach Art des
Verfahrens und des Auftrags; eine
Ersatzregel wie § 340 Abs 6 BVergG 2018 für unbekannte Angaben haben wir darin nicht gefunden. Ob die Höhe bei einem Verfahren
ohne Bekanntmachung vorhersehbar ist, ist damit zweifelhaft; entschieden haben wir das nicht.

## Befunde

* **Drei Stufen (`sbg_zurueckziehen_stufen`):** Zurückgezogen wird vor der Kundmachung der Verhandlung nur die Hälfte, danach
  bis zur Verhandlung 80 %, später die ganze Gebühr. In Kärnten gilt dafür bis zur Verhandlung einheitlich 75 %.

## Nicht modelliert

* Die Folge einer nicht entrichteten Gebühr für den Antrag (Zulässigkeit, Verbesserungsauftrag).
* Eine bewilligte Verfahrenshilfe (für Feststellungsanträge; § 8a VwGVG): ob sie von der Pauschalgebühr befreit, ist nicht modelliert;
  alle Beträge gelten ohne Verfahrenshilfe.
* Die Höhe der Gebührensätze (Verordnung), die Entrichtungsart (Z 2), Z 5 entspricht `KtnVergRSG.Gebuehren.satzFuerAntrag` (Los
  unter dem Schwellenwert).
* § 11 Abs 3 (Entscheidung binnen drei Wochen; ohne Rechtsfolge), § 35 AVG und die Bemessung nach § 19 VStG.
-/

-- Modultabelle: §§ 10, 11, 19, 22 Abs 4 S.VKG 2018: Pauschalgebühr mit Ermäßigungen, Ersatz, Mutwillensstrafe | `sbg_zurueckziehen_stufen`

namespace AustrianLawLean.SbgVergKG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Gebuehren
open AustrianLawLean.LandesVergabe.Nachpruefung (abInkraft)

/-- § 10 Einleitungssatz. `none`: § 10 nennt den Antrag nicht. -/
def gebuehrenpflichtig : Antragsart → Option Bool
  | .nachpruefung => some true
  | .einstweiligeVerfuegung => some true
  | .feststellung => some true
  | _ => none

/-- Wann ein Antrag zurückgezogen wird (§ 10 Z 6). -/
inductive Rueckzug where
  /-- gar nicht oder erst nach der Verhandlung bzw. nach der Entscheidung -/
  | keiner
  /-- vor der Kundmachung der Anberaumung einer mündlichen Verhandlung (§ 15 Abs 5), oder ohne Verhandlung vor der Entscheidung -/
  | vorKundmachung
  /-- nach der Kundmachung, aber vor der mündlichen Verhandlung -/
  | nachKundmachung
  deriving DecidableEq, Repr

/-- § 10 Z 6: der Prozentsatz nach der Zurückziehung. -/
def rueckzugProzent : Rueckzug → Nat
  | .keiner => 100
  | .vorKundmachung => 50
  | .nachKundmachung => 80

/-- § 10 Z 3, 4 und 6: die Gebühr in Cent bei einem festgesetzten Satz von `satz` Euro. `weiterer`: schon ein Antrag nach § 12
Abs 1 oder § 23 Abs 1 oder 2 desselben Antragstellers zum selben Vergabeverfahren. -/
def gebuehrCent (eingeleitet : Datum) (art : Antragsart) (weiterer : Bool) (rueckzug : Rueckzug) (satz : Nat) : Option Nat :=
  let grund : Option Nat :=
    match art with
    | .einstweiligeVerfuegung => some 50
    | .nachpruefung | .feststellung => some (if weiterer then 80 else 100)
    | _ => none
  grund.bind fun p =>
    abInkraft Nachpruefung.inkraft eingeleitet (satz * (p * rueckzugProzent rueckzug / 100))

/-- Z 6 letzter Satz: „Bereits entrichtete Mehrbeträge sind rückzuerstatten.“ -/
def mehrbetrag (entrichtetCent geschuldetCent : Nat) : Nat := entrichtetCent - geschuldetCent

/-- § 11 Abs 1: Ersatz für den Nachprüfungs- oder Feststellungsantrag, nach VwGH Ro 2021/04/0036. -/
def ersatz (eingeleitet : Datum) (e : Erfolg) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (ersatzHauptVwgh e)

/-- § 11 Abs 2: Ersatz für den Antrag auf einstweilige Verfügung. -/
def ersatzEV (eingeleitet : Datum) (l : EvLage) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (evErsatz true true l)

/-- § 19 und § 22 Abs 4: die Höchstgrenze der Mutwillensstrafe in Cent. -/
def mutwillenHoechst (eingeleitet : Datum) (art : Antragsart) (konzession : Bool) (auftragswertCent : Nat) : Option Nat :=
  match art with
  | .nachpruefung | .einstweiligeVerfuegung =>
    abInkraft Nachpruefung.inkraft eingeleitet
      (mutwillenHoechstCent auftragswertCent (if konzession then 4000000 else 2000000))
  | _ => none

/-- Bei einem Satz von 3.000 Euro: volle Gebühr, Hälfte vor der Kundmachung, 80 % danach; beim weiteren Antrag 80 % davon;
bei der einstweiligen Verfügung die Hälfte davon. -/
theorem sbg_zurueckziehen_stufen :
    gebuehrCent ⟨2026, 1, 5⟩ .nachpruefung false .keiner 3000 = some 300000 ∧
    gebuehrCent ⟨2026, 1, 5⟩ .nachpruefung false .vorKundmachung 3000 = some 150000 ∧
    gebuehrCent ⟨2026, 1, 5⟩ .nachpruefung false .nachKundmachung 3000 = some 240000 ∧
    gebuehrCent ⟨2026, 1, 5⟩ .nachpruefung true .nachKundmachung 3000 = some 192000 ∧
    gebuehrCent ⟨2026, 1, 5⟩ .einstweiligeVerfuegung false .vorKundmachung 3000 = some 75000 ∧
    gebuehrCent ⟨2026, 1, 5⟩ .einstweiligeVerfuegung true .keiner 3000 = some 150000 := by decide +kernel

/-- Die Ermäßigungen lassen sich ohne Rundung rechnen: Jeder mögliche Prozentsatz ist ganzzahlig. -/
theorem prozente_ganz (p : Nat) (h : p = 100 ∨ p = 80 ∨ p = 50) (r : Rueckzug) : p * rueckzugProzent r % 100 = 0 := by
  rcases h with h | h | h <;> subst h <;> cases r <;> rfl

/-- Gegenlesart zu Z 6 beim Eilantrag: 80 % des vollen Satzes wären mehr, als der Antrag überhaupt gekostet hat. -/
example : 3000 * rueckzugProzent .nachKundmachung > 3000 * 50 ∧
    gebuehrCent ⟨2026, 1, 5⟩ .einstweiligeVerfuegung false .nachKundmachung 3000 = some 120000 := by decide +kernel

/-- Die Mutwillensstrafe: 20.000 Euro, bei Konzessionen 40.000 Euro; Feststellung nicht geregelt; am Tag vor dem Geltungsbeginn
kein Ergebnis. -/
example :
    mutwillenHoechst ⟨2026, 1, 5⟩ .nachpruefung false 1000000000 = some 2000000 ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ .einstweiligeVerfuegung true 1000000000 = some 4000000 ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ .nachpruefung true 100000000 = some 1000000 ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ .feststellung true 100000000 = none ∧
    gebuehrCent ⟨2018, 8, 27⟩ .nachpruefung false .keiner 100 = none ∧
    gebuehrCent ⟨2018, 8, 28⟩ .nachpruefung false .keiner 100 = some 10000 ∧
    ersatz ⟨2026, 1, 5⟩ ⟨false, true, .ja, .nein⟩ = some .nein ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨.stattgegeben, false, .stattgegeben, .offen, .offen, .offen, .offen⟩ = some .ja ∧
    mehrbetrag 300000 150000 = 150000 ∧ gebuehrenpflichtig .verfahrenshilfe = none := by decide +kernel

end AustrianLawLean.SbgVergKG.Gebuehren
