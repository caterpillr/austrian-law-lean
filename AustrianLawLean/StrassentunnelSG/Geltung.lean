import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Straßentunnel-Sicherheitsgesetz: Geltungsbereich, Tunnellänge, Störung (§§ 1, 2 Z 1, 2 Z 5, 2 Z 6)

Fassung: RIS, Gesamtfassung des Straßentunnel-Sicherheitsgesetzes (Gesetzesnummer 20004722), geltende Fassung
am 29. Dezember 2026, CC BY 4.0. Dokumentnummern: § 1 `NOR40077252` (seit 9. Mai 2006, unverändert), § 2
`NOR40125575` (seit 31. Dezember 2010; die Fassung 2006 bis 2010 ist `NOR40077253`, nicht modelliert).

Zitate:
* **§ 1:** „Dieses Bundesgesetz gilt für alle Tunnel mit einer Länge von mehr als 500 m im Verlauf von Bundesstraßen A
  oder S gemäß Bundesstraßengesetz 1971, BGBl. Nr. 286, in der geltenden Fassung.“
* **§ 2 Z 1:** „Tunnellänge ist die Länge des längsten Fahrstreifens, gemessen im Bereich des völlig geschlossenen
  Tunnelabschnitts;“
* **§ 2 Z 5 (zweiter Satz):** „Ein Tunnel-Sicherheitsbeauftragter darf seine Aufgaben und Funktionen auch in mehreren
  Tunneln wahrnehmen, sofern sich diese auf dem Gebiet von höchstens drei aneinander grenzenden Bundesländern befinden.“
* **§ 2 Z 6:** „Erhebliche Störung ist ein unvorhersehbares Ereignis, das eine unmittelbare Auswirkung auf den
  Verkehrsfluss hat oder ein unverzügliches Eingreifen in den Verkehrsfluss erfordert. Jedenfalls keine
  unvorhersehbaren Ereignisse sind Sperren aufgrund von Wartungs- und Reinigungsarbeiten sowie für die Dauer von
  weniger als einer Stunde.“

Lesarten:
* **Längster Fahrstreifen (§ 2 Z 1):** Die Tunnellänge ist das Maximum über die Fahrstreifen. Eine Röhre mit 480 m
  und eine mit 520 m ergibt 520 m. Ein Tunnel ohne angegebene Länge bekommt `none`, nicht 0 m.
* **Dauer der Sperre (§ 2 Z 6):** Die Dauer ist die Dauer der Sperre, auf die sich „weniger als einer Stunde“ bezieht
  (Lesart: die Sperre, nicht die Störung insgesamt). Der Satz gilt nach dem Modell auch für einen Unfall, der eine solche
  Sperre auslöst (Lesart; der Wortlaut nennt Sperren, nicht Unfälle). Ohne Sperre greift der Ausschluss nicht.
* **Tunnel-Sicherheitsbeauftragter (§ 2 Z 5):** Die Zahl der Bundesländer ist die Zahl der Länder, auf deren Gebiet
  die Tunnel liegen. Der Satz nennt eine notwendige Bedingung („darf … sofern“); das Modell gibt nur an, ob sie erfüllt
  ist, nicht, ob die Behörde die Aufgabe anerkennt (§ 3 Abs 1).

## Geltungsbeginn

Das Modell folgt der Fassung seit 31. Dezember 2010 für § 2 (`NOR40125575`). Die Fassung 2006 bis 2010
(`NOR40077253`, RIS, Abruf am 29. Dezember 2026) unterscheidet sich in § 2 Z 6: Dort fehlt das Wort „unvorhersehbares“
und der Satz über Wartung und Sperren von weniger als einer Stunde; die Störung war „ein Ereignis, das …“. Für
Stichtage vor dem 31. Dezember 2010 liefern die Funktionen deshalb `none` (‚nicht modelliert‘). Die Begriffe
Tunnellänge (Z 1) und Tunnel-Sicherheitsbeauftragter (Z 5) stehen in beiden Fassungen gleich. § 1 ist seit dem
9. Mai 2006 unverändert (eine Fassung im RIS).

## Rechtsprechung

Wortabfrage „Straßentunnel-Sicherheitsgesetz“ (RIS-Abfrage am 30. Dezember 2026): VwGH 6 Treffer (darunter Ra
2016/06/0150, 29. Juni 2017), LVwG Burgenland 1 (E 245/10/2018.001/009, 27. September 2018), VfGH keine Trefferliste;
die Treffer erwähnen das Gesetz nur am Rand (Genehmigung des Tunnel-Vorentwurfs nach § 7 Abs 1 in einem größeren
Vorhaben) und sagen nichts zu den modellierten Paragraphen. Justiz: Abfrage vom 29. Dezember 2026 ohne Treffer. Die
frühere Angabe an dieser Stelle, auch VwGH und LVwG hätten keine Treffer, traf nicht zu.
Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* `gilt`: Ein Tunnel von genau 500 m ist nicht erfasst, einer von 501 m auf einer Bundesstraße A oder S schon
  (`gilt_500`, `gilt_501`). Auf einer Landesstraße gilt das Gesetz nicht, auch nicht bei 600 m (`gilt_landesstrasse`).
* Der längste Fahrstreifen entscheidet: Zwei Röhren mit 499 m und 500 m sind zusammen nicht erfasst (`gilt_499_500`),
  zwei mit 480 m und 520 m schon (`gilt_480_520`).
* `erheblicheStoerung`: Eine Sperre von weniger als 60 Minuten oder für Wartung und Reinigung ist keine erhebliche
  Störung, allgemein für alle Ereignisse (`kurze_sperre_nie`, `wartungssperre_nie`; Beispiele `stoerung_59`, `stoerung_wartung`);
  bei einer Wartungssperre kommt es auf die Dauer nicht an, auch wenn sie nicht angegeben ist; bei 60 Minuten
  hängt es an den Wertungen (`stoerung_60`). Ein Ereignis, das nicht unvorhersehbar ist, ist nie erhebliche Störung
  (`keine_stoerung_ohne_unvorhersehbar`).
* `mehrfachbestellungMoeglich`: Höchstens drei aneinander grenzende Länder sind die Grenze (`mehrfach_3`, `mehrfach_4`).

## Nicht modelliert

* § 2 Z 2 bis 4 (Begriffe Einsatzdienste, Behörde, Tunnel-Manager) und §§ 5, 7, 8, 11, 12 (Aufgaben des
  Sicherheitsbeauftragten, Genehmigungen, Sicherheitsdokumentation, Risikoanalysen).
* Fristen und Pflichten der §§ 3, 4, 6, 7a, 9 und 10 stehen, soweit sie etwas berechnen, in den Modulen
  `AustrianLawLean.StrassentunnelSG.Video`, `AustrianLawLean.StrassentunnelSG.Manager` und
  `AustrianLawLean.StrassentunnelSG.Aenderungen`.
* § 12a (Gebühren, Verordnungsermächtigung): nur durch eine Verordnung zu füllen.
* § 13, § 13a und § 13b (Behörden- und Gerichtszuständigkeit, aufschiebende Wirkung): Verfahrensrecht.
* § 16 (Bezugnahme auf die Richtlinie 2004/54/EG) und Anlage 1 (Sicherheitsmaßnahmen, Schwellen von 1 000 m und
  3 000 m mit einer Verkehrsmenge von 2 000 Fahrzeugen je Fahrstreifen): noch nicht formalisiert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2 Z 1, 2 Z 5, 2 Z 6 StraßentunnelSG (Geltungsbereich, Tunnellänge, erhebliche Störung) | `gilt_500`, `stoerung_60`

namespace AustrianLawLean.StrassentunnelSG.Geltung

open AustrianLawLean.Grundlagen

/-- Art der Straße, auf der der Tunnel liegt (§ 1). -/
inductive Strassenart where
  | bundesstrasseA
  | bundesstrasseS
  | andere

/-- Gilt das Gesetz für einen Stichtag: die Fassung seit 31. Dezember 2010 (siehe Geltungsbeginn). -/
def fassungModelliert (stichtag : Datum) : Bool :=
  Datum.le { jahr := 2010, monat := 12, tag := 31 } stichtag

/-- § 2 Z 1: Tunnellänge ist das Maximum der Fahrstreifenlängen. Keine Angabe ergibt `none`. -/
def tunnellaenge : List Nat → Option Nat
  | [] => none
  | x :: xs => some (xs.foldl max x)

/-- § 1 in Verbindung mit § 2 Z 1: Bundesstraße A oder S und Tunnellänge mehr als 500 m. -/
def gilt (stichtag : Datum) (s : Strassenart) (fahrstreifen : List Nat) : Option Bool :=
  if fassungModelliert stichtag then
    match s with
    | .andere => some false
    | .bundesstrasseA | .bundesstrasseS => (tunnellaenge fahrstreifen).map fun l => decide (l > 500)
  else
    none

/-- § 2 Z 5 zweiter Satz: notwendige Bedingung ‚höchstens drei aneinander grenzende Bundesländer‘ (Wortlaut oben: „Bundesländern“). -/
def mehrfachbestellungMoeglich (stichtag : Datum) (anzahlLaender : Nat) (aneinanderGrenzend : Bool) :
    Option Bool :=
  if fassungModelliert stichtag then
    if anzahlLaender == 0 then none
    else some (anzahlLaender == 1 || (aneinanderGrenzend && decide (anzahlLaender ≤ 3)))
  else
    none

/-- Ein Ereignis für § 2 Z 6 (Feldnamen Wertungen und Tatsachen wie unten). -/
structure Ereignis where
  /-- „unvorhersehbares Ereignis“: Wertung. -/
  unvorhersehbar : Wertung.Wertung
  /-- „unmittelbare Auswirkung auf den Verkehrsfluss“: Wertung. -/
  verkehrsflussAuswirkung : Wertung.Wertung
  /-- „unverzügliches Eingreifen in den Verkehrsfluss“: Wertung. -/
  eingriffNoetig : Wertung.Wertung
  /-- Sperre aufgrund von Wartungs- oder Reinigungsarbeiten: Tatsache. -/
  wartungOderReinigung : Bool
  /-- Dauer der Sperre in Minuten; `none`, wenn keine Sperre vorliegt (Tatsache). -/
  sperreMinuten : Option Nat

/-- Hilfsfunktion für Beispiele: ein Ereignis mit allen Feldern in Reihenfolge. -/
def ereignis (u v e : Wertung.Wertung) (w : Bool) (sperre : Option Nat) : Ereignis :=
  ⟨u, v, e, w, sperre⟩

/-- § 2 Z 6: erhebliche Störung. Wartung oder eine Sperre von weniger als 60 Minuten sind „jedenfalls keine
unvorhersehbaren Ereignisse“ und scheiden deshalb aus (nein, feststehend). Sonst: unvorhersehbar und
(Auswirkung oder Eingreifen). -/
def erheblicheStoerung (stichtag : Datum) (e : Ereignis) : Option Wertung.Wertung :=
  if fassungModelliert stichtag then
    some (if e.wartungOderReinigung || (match e.sperreMinuten with
        | some d => decide (d < 60)
        | none => false) then Wertung.Wertung.nein
      else Wertung.Wertung.und e.unvorhersehbar (Wertung.Wertung.oder e.verkehrsflussAuswirkung e.eingriffNoetig))
  else
    none

/-! ## Sätze und Beispiele -/

private def d : Datum := { jahr := 2026, monat := 12, tag := 29 }

/-- § 1: genau 500 m sind nicht „mehr als 500 m“. -/
theorem gilt_500 : gilt d .bundesstrasseA [500] = some false := by decide

/-- § 1: 501 m auf einer Bundesstraße A. -/
theorem gilt_501 : gilt d .bundesstrasseA [501] = some true := by decide

/-- § 1: Bundesstraße S gilt wie A. -/
theorem gilt_s : gilt d .bundesstrasseS [600] = some true := by decide

/-- § 1: Landesstraße (nicht A oder S) ist nicht erfasst, auch nicht bei 600 m. -/
theorem gilt_landesstrasse : gilt d .andere [600] = some false := by decide

/-- § 2 Z 1: die längere Röhre entscheidet, 500 m und 499 m ergeben nicht erfasst. -/
theorem gilt_499_500 : gilt d .bundesstrasseA [499, 500] = some false := by decide

/-- § 2 Z 1: 480 m und 520 m, die längere Röhre (520 m) entscheidet: erfasst. -/
theorem gilt_480_520 : gilt d .bundesstrasseA [480, 520] = some true := by decide

/-- § 2 Z 1: ohne Angabe der Länge kein Ergebnis (`none`), nicht 0 m. -/
theorem gilt_leer : gilt d .bundesstrasseA [] = none := by decide

/-- Geltungsbeginn: vor dem 31. Dezember 2010 kein Ergebnis. -/
theorem gilt_vor_2010 : gilt { jahr := 2010, monat := 12, tag := 30 } .bundesstrasseA [600] = none := by decide

/-- § 2 Z 5: drei aneinander grenzende Länder genügen, das erste ausgeschlossene Land nicht mehr. -/
theorem mehrfach_3 : mehrfachbestellungMoeglich d 3 true = some true := by decide

theorem mehrfach_4 : mehrfachbestellungMoeglich d 4 true = some false := by decide

/-- Ein einziges Land genügt ohne Nachbarschaft; ohne ein Land gibt es kein Ergebnis. -/
example : mehrfachbestellungMoeglich d 1 false = some true ∧ mehrfachbestellungMoeglich d 0 true = none := by decide

/-- § 2 Z 5: Länder, die nicht aneinander grenzen, erfüllen die Bedingung nicht. -/
theorem mehrfach_nicht_zusammen : mehrfachbestellungMoeglich d 2 false = some false := by decide

/-- § 2 Z 6: Sperre von 59 Minuten ist keine erhebliche Störung. -/
theorem stoerung_59 :
    erheblicheStoerung d (ereignis .ja .ja .nein false (some 59)) = some .nein := by
  decide

/-- § 2 Z 6: bei 60 Minuten, unvorhersehbar und mit Auswirkung: erheblich. -/
theorem stoerung_60 :
    erheblicheStoerung d (ereignis .ja .ja .nein false (some 60)) = some .ja := by
  decide

/-- § 2 Z 6: Wartung scheidet aus, auch bei langer Dauer. -/
theorem stoerung_wartung :
    erheblicheStoerung d (ereignis .ja .ja .ja true (some 300)) = some .nein := by
  decide

/-- § 2 Z 6: ohne Sperre und ohne Wartung entscheiden die Wertungen. -/
theorem stoerung_ohne_sperre :
    erheblicheStoerung d (ereignis .ja .ja .nein false none) = some .ja := by
  decide

/-- § 2 Z 6: eine Wartungssperre ohne Angabe der Dauer scheidet ebenso aus. -/
theorem stoerung_wartung_ohne_dauer :
    erheblicheStoerung d (ereignis .ja .ja .ja true none) = some .nein := by
  decide

/-- § 2 Z 6: Unvorhersehbarkeit offen, Auswirkung bejaht: offen. -/
theorem stoerung_offen :
    erheblicheStoerung d (ereignis .offen .ja .nein false (some 120)) = some .offen := by
  decide

/-- § 2 Z 6, allgemein: eine Sperre von weniger als 60 Minuten oder aufgrund von Wartung ist keine erhebliche Störung. -/
theorem kurze_sperre_nie (stichtag : Datum) (e : Ereignis) (d : Nat) (hs : e.sperreMinuten = some d) (hd : d < 60)
    (hf : fassungModelliert stichtag = true) : erheblicheStoerung stichtag e = some .nein := by
  unfold erheblicheStoerung
  simp [hf, hs, hd]

/-- § 2 Z 6: ein Ereignis, das nicht unvorhersehbar ist, ist nie erhebliche Störung, egal was sonst gilt. -/
theorem keine_stoerung_ohne_unvorhersehbar (stichtag : Datum) (e : Ereignis)
    (h : e.unvorhersehbar = .nein) (hf : fassungModelliert stichtag = true) :
    erheblicheStoerung stichtag e = some .nein := by
  unfold erheblicheStoerung
  simp only [hf, ite_true, h]
  cases e.wartungOderReinigung <;> cases e.sperreMinuten <;> simp [Wertung.Wertung.und]

/-- § 2 Z 6: Eine Sperre für Wartung oder Reinigung ist, gleich wie lang, keine erhebliche Störung. -/
theorem wartungssperre_nie (stichtag : Datum) (e : Ereignis)
    (hw : e.wartungOderReinigung = true) (hf : fassungModelliert stichtag = true) :
    erheblicheStoerung stichtag e = some .nein := by
  unfold erheblicheStoerung
  simp [hf, hw]

end AustrianLawLean.StrassentunnelSG.Geltung
