import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Bienenwirtschaftsgesetz (K-BiWG): Mindestabstände der Bienenstände und Wanderbienenstände (§ 4 Abs 1 bis 3)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 24. Dezember 2026, CC BY 4.0. Kärntner Bienenwirtschaftsgesetz – K-BiWG
(Gesetzesnummer `20000208`, LGBl.Nr. 63/2007, zuletzt geändert durch LGBl.Nr. 47/2025). Dokumentnummern der zitierten
Bestimmungen (Fassung vom 24. Dezember 2026): § 4 `LKT40005217`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 4 Abs 1 lit a:** „20 m gegenüber Grundstücken, auf denen sich Krankenanstalten, Kuranstalten, Altenheime, Schulen, Kindergärten, öffentliche Spiel- und Liegewiesen oder Sport- und Spielflächen, Freibäder, Campingplätze und ähnlichen Zwecken dienende öffentliche oder gewerbliche Einrichtungen befinden“
* **§ 4 Abs 1 lit b:** „15 m gegenüber öffentlichen Verkehrsflächen“
* **§ 4 Abs 1 lit c:** „10 m gegenüber sonstigen Nachbargrundstücken, sofern die Eigentümer und die sonstigen Nutzungsberechtigten nicht einem geringeren Abstand zustimmen.“
* **§ 4 Abs 2:** „Wenn Belästigungen nicht zu befürchten sind, dürfen die Abstände gemäß a) Abs. 1 lit. a und b um jeweils 5 m und b) Abs. 1 lit. c um 6 m verringert werden, wenn innerhalb dieser Abstände ein die Flugöffnungen überragendes, mindestens 2,5 m hohes Hindernis … besteht“
* **§ 4 Abs 2 letzter Satz:** „In den Fällen des Abs. 1 lit. c darf der Abstand auch dann auf 4 m verringert werden, wenn sich die Flugöffnungen gegenüber unbebauten Grundstücken mindestens 3 m über dem Erdboden befinden.“
* **§ 4 Abs 3:** „Bei der Neuaufstellung von Wanderbienenständen ist bei einer Anzahl von a) 20 bis 50 Bienenstöcken ein Abstand von 300 m und b) über 50 Bienenstöcken ein Abstand von … Luftlinie zum nächsten besiedelten Heimbienenstand mit mehr als fünfzehn Bienenstöcken sowie gegenüber anderen Wanderbienenständen ein Abstand von 200 m zu den Flugöffnungen und 100 m nach allen übrigen Seiten einzuhalten, sofern nicht die Bienenhalter der benachbarten Bienenstände einem geringeren Abstand zustimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS: ‚Bienenwirtschaftsgesetz‘ und ‚Bienenstand‘ bei Vwgh, Lvwg und Justiz (Rechtssätze und Entscheidungstexte): keine Treffer. Vfgh nicht abgefragt. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **Die Schutzgrenze hängt von der Nachbarnutzung ab (`ktn_heim_20_15_10`):** Vor Schulen, Krankenanstalten und Sportflächen 20 m, vor öffentlichen Verkehrsflächen 15 m, sonst 10 m. Die Stufen gelten je Nachbargrundstück und sind nicht gemittelt.
* **Die Verringerung um 5 oder 6 m braucht Belästigungsfreiheit als Wertung (`ktn_reduktion_nur_bei_ja`):** Das Modell führt die Frage, ob Belästigungen zu befürchten sind, als Wertung `Wertung`. Bei `nein` bleibt es bei der vollen Grenze, bei `offen` sagt es `none`, nie den verringerten Wert.
* **Ein Stand zu sonstigen Nachbarn darf bis 4 m (`ktn_sonst_vier`):** Mit Hindernis (6 m weniger) oder mit Flugöffnungen mindestens 3 m über unbebautem Gelände. Die Zustimmung nach lit c nennt keine Zahl (`none`).
* **Wanderstände: 300 m bei 20 bis 50 Stöcken, 500 m über 50 Stöcken (`ktn_wander_300_500`).** Unter 20 Stöcken nennt Abs 3 keine Zahl (`none`). Die 300/500 m gelten zum nächsten Heimbienenstand mit mehr als 15 Stöcken; ist dieser nicht gegeben, sagt das Modell `none` (`ktn_wander_heim15`).
* **Zu anderen Wanderständen 200 m vor der Flugfront, 100 m nach allen übrigen Seiten (`ktn_wander_200_100`).**

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Die Verringerung nach Abs 2 gilt für den Fall, dass die Voraussetzungen des Hindernisses vorliegen; das Modell prüft das nicht. (3) Ob ‚Belästigungen nicht zu befürchten sind‘, ist eine Wertung, die der Aufrufer ausdrücklich mit `ja`, `nein` oder `offen` angibt (`Grundlagen.Wertung`). (4) Abs 3 zählt die Stöcke des Wanderstandes; die Zahl des Heimbienenstandes ist eine zweite Eingabe.

## Geltungsbeginn

Die Abstände gelten in der Fassung vom 24. Dezember 2026. Nach § 19 Abs 2 mussten bestehende Bienenstände innerhalb von sechs Monaten nach dem Inkrafttreten die Mindestabstände herstellen. Diese Frist ist abgelaufen; das Modell rechnet für Bestandsstände mit der jetzigen Fassung und sagt nichts über die Übergangszeit.

## Nicht modelliert

§ 1 (Geltungsbereich), § 2 (Begriffe), § 3 (Grundsätze), § 5 (Pflichten: Meldung, Kennzeichnung, Kontrolle), § 6 (Raubbienen), § 7 bis § 10 (Wanderung, Wanderbescheinigung, Ermächtigung), § 11 (Bienenrassen, Bewilligung), § 12 (Belegstellen und Schutzgebiete von 5 km), § 13 (Reinzuchtgebiete), § 14 (Sachverständige), § 15 bis § 18 (Gemeinde, Bundespolizei, Strafen, Herstellung des gesetzmäßigen Zustandes), § 19 Abs 3 bis 5 (Übergang für Rassen und Kennzeichnung). Die Strafen nach § 17 sind nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KtnBiWG.Bienenstand

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Bienenstand zum Nachbargrundstück (§ 4 Abs 1 und 2) -/

/-- Art des Nachbargrundstücks nach § 4 Abs 1: `sensibel` lit a (20 m), `strasse` lit b (15 m), `sonst` lit c (10 m). -/
inductive Art where
  | sensibel
  | strasse
  | sonst
  deriving DecidableEq

/-- § 4 Abs 1 und 2: Mindestabstand des Bienenstandes zur fremden Grenze in Metern, `none` wo das Gesetz keine feste Zahl nennt.
`hindernis`: ein mindestens 2,5 m hohes Hindernis mit Überstand nach Abs 2. `hoch3`: Flugöffnungen mindestens 3 m über unbebautem
Gelände (Abs 2 letzter Satz, nur lit c). `zustimmung`: Zustimmung nach Abs 1 lit c, dann keine feste Zahl. `belaestigung`: die
Wertung ‚Belästigungen nicht zu befürchten‘ nach Abs 2; nur bei `ja` darf verringert werden. -/
def heimMindestabstand (art : Art) (hindernis hoch3 zustimmung : Bool) (belaestigung : AustrianLawLean.Grundlagen.Wertung.Wertung) : Option Nat :=
  let basis : Nat := match art with
    | .sensibel => 20
    | .strasse => 15
    | .sonst => 10
  if art = .sonst && zustimmung then none
  else if !(hindernis || (art = .sonst && hoch3)) then some basis
  else match belaestigung with
    | .offen => none
    | .nein => some basis
    | .ja =>
      if art = .sonst then (if hindernis || hoch3 then some 4 else some basis)
      else if hindernis then some (basis - 5)
      else some basis

/-- § 4 Abs 1 lit a: Vor einer Schule sind 20 m nötig, 19 m zu wenig. -/
theorem ktn_sensibel_zwanzig :
    heimMindestabstand .sensibel false false false .nein = some 20 ∧ decide (19 < 20) = true := by
  decide

/-- § 4 Abs 1 lit b: Vor einer öffentlichen Verkehrsfläche sind 15 m nötig. -/
theorem ktn_strasse_fuenfzehn :
    heimMindestabstand .strasse false false false .nein = some 15 := by
  decide

/-- § 4 Abs 1: Ohne Hindernis und ohne Höhe gibt es nichts zu verringern; 20 m, 15 m und 10 m stehen fest, die Wertung bleibt außen vor. -/
theorem ktn_heim_20_15_10 :
    heimMindestabstand .sonst false false false .nein = some 10 ∧
    heimMindestabstand .sensibel false false false .offen = some 20 ∧
    heimMindestabstand .strasse false false false .offen = some 15 ∧
    heimMindestabstand .strasse true false false .offen = none := by
  decide

/-- § 4 Abs 2: Die Verringerung darf nur erfolgen, wenn Belästigungen nicht zu befürchten sind (Wertung `ja`); bei `nein`
bleibt der volle Abstand, bei `offen` gibt das Modell `none` aus, nie den verringerten Wert. -/
theorem ktn_reduktion_nur_bei_ja :
    heimMindestabstand .strasse true false false .nein = some 15 ∧
    heimMindestabstand .strasse true false false .ja = some 10 ∧
    heimMindestabstand .strasse true false false .offen = none := by
  decide

/-- § 4 Abs 2 letzter Satz und Zustimmung: Zu sonstigen Nachbarn sinkt der Abstand auf 4 m (Hindernis oder 3 m Höhe);
mit Zustimmung nach lit c gibt es keine feste Zahl. -/
theorem ktn_sonst_vier :
    heimMindestabstand .sonst true false false .ja = some 4 ∧
    heimMindestabstand .sonst false true false .ja = some 4 ∧
    heimMindestabstand .sonst false false false .ja = some 10 ∧
    heimMindestabstand .sonst false false true .ja = none := by
  decide

/-- Nicht-Leerheit: je ein Beispiel für 20, 15, 10, 4 und `none`. -/
example : heimMindestabstand .sensibel false false false .nein = some 20 ∧
    heimMindestabstand .strasse false false false .nein = some 15 ∧
    heimMindestabstand .sonst true false false .ja = some 4 ∧
    heimMindestabstand .sonst false false true .offen = none := by
  decide

/-! ## Wanderbienenstände (§ 4 Abs 3) -/

/-- § 4 Abs 3 erster Teil: Abstand des Wanderbienenstandes zum nächsten besiedelten Heimbienenstand mit mehr als 15 Stöcken in
Metern. `stoecke` ist die Anzahl des neuen Wanderbienenstandes. Unter 20 Stöcken nennt das Gesetz keine Zahl (`none`); ist der
Heimbienenstand nicht mehr als 15 Stöcke groß (`heimMehrAls15 = false`), gilt der Satz nicht (`none`). -/
def wanderZuHeim (stoecke : Nat) (heimMehrAls15 : Bool) : Option Nat :=
  if !heimMehrAls15 then none
  else if stoecke < 20 then none
  else if 50 < stoecke then some 500
  else some 300

/-- § 4 Abs 3 zweiter Teil: Abstand zu anderen Wanderbienenständen in Metern: 200 m zu den Flugöffnungen, 100 m nach den übrigen Seiten. -/
def wanderZuWanderFront : Nat := 200

/-- § 4 Abs 3 zweiter Teil: 100 m nach allen übrigen Seiten. -/
def wanderZuWanderSonst : Nat := 100

/-- § 4 Abs 3: 20 Stöcke und 50 Stöcke ergeben 300 m, 51 Stöcke ergeben 500 m. -/
theorem ktn_wander_300_500 :
    wanderZuHeim 20 true = some 300 ∧ wanderZuHeim 50 true = some 300 ∧ wanderZuHeim 51 true = some 500 := by
  decide

/-- § 4 Abs 3: Unter 20 Stöcken nennt das Gesetz keine Zahl; das Modell sagt `none`, nicht 0. -/
theorem ktn_wander_unter_zwanzig : wanderZuHeim 19 true = none := by
  decide

/-- § 4 Abs 3: Ist der Heimbienenstand nicht mehr als 15 Stöcke groß, nennt der Satz keine Zahl. -/
theorem ktn_wander_heim15 : wanderZuHeim 30 false = none := by
  decide

/-- § 4 Abs 3 zweiter Teil: 200 m zur Flugfront und 100 m nach den übrigen Seiten. -/
theorem ktn_wander_200_100 : wanderZuWanderFront = 200 ∧ wanderZuWanderSonst = 100 := by
  decide

/-- Nicht-Leerheit: Ein Wanderstand mit 60 Stöcken braucht 500 m zu einem Heimstand mit 16 Stöcken. -/
example : wanderZuHeim 60 true = some 500 := by decide

/-! ## Stichtag: Fassung nach Datum (§ 4 seit 1. Jänner 2008) -/

/-- Beginn der Fassung von § 4 (`LKT40005217`, RIS: ab 2008-01-01). -/
def fassungSection4 : Grundlagen.Datum := ⟨2008, 1, 1⟩

/-- § 4 Abs 1 und 2 am Stichtag: Vor dem 1. Jänner 2008 sagt das Modell `none`. -/
def heimMindestabstandAm (stichtag : Grundlagen.Datum) (art : Art) (hindernis hoch3 zustimmung : Bool)
    (belaestigung : AustrianLawLean.Grundlagen.Wertung.Wertung) : Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungSection4 then none
  else heimMindestabstand art hindernis hoch3 zustimmung belaestigung

/-- Grenztage: 31. Dezember 2007 vor der Fassung (`none`), 1. Jänner 2008 gilt 15 m vor öffentlichen Verkehrsflächen. -/
theorem ktn_stichtag_section4 :
    heimMindestabstandAm ⟨2007, 12, 31⟩ .strasse false false false .nein = none ∧
    heimMindestabstandAm ⟨2008, 1, 1⟩ .strasse false false false .nein = some 15 := by
  decide

end AustrianLawLean.KtnBiWG.Bienenstand
