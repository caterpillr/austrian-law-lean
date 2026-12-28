import AustrianLawLean.KFG.Beladung

/-!
# Anhänger ziehen (§ 104 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 104 (`NOR40251914`).

* **Zulassung:** Ein Anhänger am Auto muss in der Regel zugelassen sein. Am Moped nicht.
* **Leichter Anhänger ohne Bremse:** Er darf nach seiner Zulassung höchstens 750 kg wiegen, und das Auto muss schwer genug sein. Sein Eigengewicht plus 75 kg muss mehr als das Doppelte des Anhängers samt Ladung ausmachen.
* **Moped:** Der Anhänger darf samt Ladung höchstens 50 kg wiegen, 80 cm breit sein und braucht eine feststellbare Bremse und Rückstrahler.
* **Motorrad:** nur einachsige Anhänger, die nicht breiter sind als das Motorrad. Für Anhänger ohne Bremse gilt dieselbe Gewichtsregel wie beim Auto.
* **Schlitten:** nur, wenn eine geschlossene Schneedecke auf der Straße liegt.
* **Seit wann:** Die Fassung gilt seit 21. April 2023. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §104` 34 Treffer, die 20 neuesten gelesen. OGH 1, betrifft die Höhe von Fahrzeugen.

* **VwGH Ra 2020/02/0298, 29. 3. 2021** (`ECLI:AT:VWGH:2021:RA2020020298.L07`): Wer ohne Bewilligung einen zu schweren Zug fährt oder fahren lässt, verstößt gegen § 104 Abs 9 und gegen die Gewichtsgrenze. Wer eine Bewilligung hat, aber eine Auflage nicht einhält, verstößt nur gegen § 104 Abs 2 lit f mit Abs 9 (`.L06`).
* **VwGH 2013/02/0265, 10. 10. 2014** (`ECLI:AT:VWGH:2014:2013020265.X01`): Der Lenker muss vor der Fahrt prüfen, ob alle Bedingungen der Bewilligung erfüllt sind.
* **VwGH 85/18/0068, 8. 7. 1988** (`ECLI:AT:VWGH:1988:1985180068.X02`): Die Gewichte von Auto und Anhänger werden getrennt geprüft (`KFG.Beladung`).

## Zweifel

* **Verweis in Abs 2 lit f:** Das Gesetz verweist auf Abs 9 »vierter Satz«. Zählt man die Sätze des Abs 9 von vorne, ist das der Satz über die Auflagen. Das RIS merkt trotzdem an: »richtig: zweiter Satz«. Das Modell meint jede Auflage einer Bewilligung nach Abs 9.
* **Mopedanhänger ohne Bremse:** Die Gewichtsregel für Anhänger ohne Bremse gilt auch am Moped sinngemäß (Abs 5 Satz 1). Am zweirädrigen Moped braucht der Anhänger eine feststellbare Bremse. Ob diese genügt, damit die Regel nicht mehr gilt, sagt das Gesetz nicht. Das Modell rechnet sie beim Moped nicht.
* **Nächste Bahnverbindung:** Ob der Transport mit der Bahn nur mit »unvertretbar hohem Aufwand« möglich ist, bleibt eine Wertung und ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10011384/p104/abs2/litg: aufgehoben.
* @nicht-modelliert 10011384/p104/abs3: Bremser auf dem Anhänger.
* @nicht-modelliert 10011384/p104/abs4: Befreiung von der Pflicht, einen Bremser mitzuführen.
* @nicht-modelliert 10011384/p104/abs7/satz1: Bedingungen der Verordnung für nicht zugelassene Anhänger. Ob sie erfüllt sind, ist Eingabe.
* @nicht-modelliert 10011384/p104/abs9/s1/satz3: sinngemäße Anwendung der §§ 36, 39 und 40.
* @nicht-modelliert 10011384/p104/abs8: Verordnung über Bremsen, Breite und Gewicht.
* Personen auf dem Anhänger oder dem Schlitten (`KFG.Mitfahren.anhaengerMitPersonen`), Rodeln auf der Straße (§ 87 Abs 1 StVO), Tempo beim Ziehen nicht zugelassener Anhänger (§ 58 KDV).
* Welche Anhänger man mit welchem Führerschein ziehen darf: `FSG.Anhaenger2`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 104 KFG: welche Anhänger man ziehen darf, leichter Anhänger ohne Bremse, Anhänger am Moped und Motorrad, Schlitten, Bewilligung bei Überlänge und Übergewicht | `anhaenger_ohne_bremse_gewicht`, `moped_anhaenger`, `anhaenger_bewilligung_ein_jahr`

namespace AustrianLawLean.KFG.Anhaenger

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Womit gezogen wird. -/
inductive Zugfahrzeug where
  /-- Pkw oder ein anderer Kraftwagen, der kein Lastwagen ist. -/
  | pkw
  | lastwagen
  | zugmaschine
  | motorrad
  | moped
  /-- Sattelkraftfahrzeug oder Gelenkkraftfahrzeug. -/
  | sattelOderGelenk
  deriving DecidableEq, Repr

/-- Ob der Anhänger rechtlich auf die Straße darf. -/
inductive Zulassung where
  | zugelassen
  /-- Bewilligte Probe- oder Überstellungsfahrt. -/
  | probeOderUeberstellung
  /-- Ausländischer Anhänger mit dem Kennzeichen des inländischen Zugfahrzeugs (§ 83). -/
  | auslaendischMitKennzeichen
  /-- Nicht zugelassen. `verordnungErfuellt`: Die Bedingungen der Verordnung sind erfüllt. `bewilligt`: Der Landeshauptmann hat es bewilligt. -/
  | nicht (verordnungErfuellt bewilligt : Bool)
  deriving DecidableEq, Repr

/-- § 104 Abs 1, Abs 5 Satz 3, Abs 7: Darf dieses Fahrzeug diesen Anhänger überhaupt ziehen? `besetzterBus`: Es ist ein Omnibusanhänger mit Fahrgästen.
    * @key 10011384/p104/abs1/satz1
    * @key 10011384/p104/abs1/lita
    * @key 10011384/p104/abs1/litb
    * @key 10011384/p104/abs1/litc
    * @key 10011384/p104/abs1/s1/satz1
    * @key 10011384/p104/abs1/s1/satz2
    * @key 10011384/p104/abs5/satz3
    * @key 10011384/p104/abs7/satz2 -/
def ziehenErlaubt (z : Zugfahrzeug) (a : Zulassung) (besetzterBus : Bool) : Bool :=
  z != .sattelOderGelenk && !(besetzterBus && (z == .lastwagen || z == .zugmaschine)) && match a with
    | .nicht verordnungErfuellt bewilligt => z == .moped || verordnungErfuellt || bewilligt
    | _ => true

/-- § 104 Abs 2 lit c: Leichter Anhänger ohne Bremse. Alle Gewichte in Kilogramm. `hoechstes`: höchstes zulässiges Gesamtgewicht des Anhängers; leicht ist er nur bis 750 kg (§ 2 KFG). `gesamt`: sein tatsächliches Gewicht samt Ladung.
    * @key 10011384/p104/abs2/litc -/
def ohneBremseErlaubt (eigengewichtAuto hoechstes gesamt : Nat) : Bool := decide (hoechstes ≤ 750) && decide (gesamt ≤ hoechstes) && decide (2 * gesamt < eigengewichtAuto + 75)

/-- § 104 Abs 2 lit d: Landwirtschaftlicher Anhänger ohne Bremse. `hoechstes`: sein höchstes zulässiges Gesamtgewicht. `bis25`: Er darf höchstens 25 km/h fahren.
    * @key 10011384/p104/abs2/litd -/
def landwirtschaftOhneBremse (eigengewichtZug hoechstes : Nat) (bis25 : Bool) : Bool := bis25 && decide (hoechstes ≤ 1500) && decide (hoechstes ≤ eigengewichtZug)

/-- § 104 Abs 2 lit a und b: Ist der Anhänger richtig angehängt? `vorrichtung`: mit der vorgesehenen Vorrichtung verbunden. `langgutNurLadung`: Langgutfuhre, die nur durch das Ladegut verbunden ist. `spurtreu`: Der Anhänger läuft fast in der Spur des Zugfahrzeugs oder wird unabhängig davon gelenkt. `deichselFaelltKaum`: Löst sich die Deichsel, fällt sie nur wenig ab. `haeltVonSelbst`: Löst sich der Anhänger, bremst er von selbst. `landwirtschaft25`: landwirtschaftlicher Anhänger bis 25 km/h.
    * @key 10011384/p104/abs2/satz1
    * @key 10011384/p104/abs2/lita/satz1
    * @key 10011384/p104/abs2/lita/satz2
    * @key 10011384/p104/abs2/litb -/
def richtigAngehaengt (vorrichtung langgutNurLadung spurtreu deichselFaelltKaum haeltVonSelbst landwirtschaft25 : Bool) : Bool :=
  (vorrichtung || langgutNurLadung) && spurtreu && (deichselFaelltKaum || haeltVonSelbst || landwirtschaft25)

/-- § 104 Abs 2 lit e: Braucht der Anhänger vorne eigene Begrenzungsleuchten? Breiten in Zentimetern. `ueberstand`: So weit ragt er seitlich über die Leuchten des Zugfahrzeugs hinaus.
    * @key 10011384/p104/abs2/lite/satz1
    * @key 10011384/p104/abs2/lite/satz2 -/
def begrenzungsleuchtenNoetig (breiteZug breiteAnhaenger ueberstand : Nat) (landwirtschaft25 : Bool) : Bool :=
  decide (breiteZug < breiteAnhaenger) && !(landwirtschaft25 && decide (ueberstand ≤ 40))

/-- Ein Anhänger hinter einem Motorrad. Gewichte in Kilogramm. -/
structure MotorradAnhaenger where
  einachsig : Bool
  /-- Mit der vorgesehenen Vorrichtung sicher verbunden. -/
  sicherVerbunden : Bool
  /-- Er läuft fast in der Spur des Motorrads. -/
  spurtreu : Bool
  breiteCm : Nat
  hatBremse : Bool
  /-- Höchstes zulässiges Gesamtgewicht. -/
  hoechstes : Nat
  /-- Gewicht samt Ladung. -/
  gesamt : Nat
  deriving DecidableEq, Repr

/-- § 104 Abs 5 Satz 1 und 2 mit Abs 2 lit a und c: Darf ein Motorrad mit dieser Breite in Zentimetern und diesem Eigengewicht den Anhänger ziehen? Die Zulassung ist hier nicht geprüft.
    * @key 10011384/p104/abs5/satz1
    * @key 10011384/p104/abs5/satz2 -/
def motorradAnhaenger (breiteMotorrad eigengewicht : Nat) (a : MotorradAnhaenger) : Bool :=
  a.einachsig && a.sicherVerbunden && a.spurtreu && decide (a.breiteCm ≤ breiteMotorrad) && (a.hatBremse || ohneBremseErlaubt eigengewicht a.hoechstes a.gesamt)

/-- Ein Anhänger hinter einem Moped. -/
structure MopedAnhaenger where
  einachsig : Bool
  gelenkigUndSicher : Bool
  /-- Zwei Rückstrahler vorne, zwei hinten, ganz außen. -/
  rueckstrahler : Bool
  /-- Verdeckt er das Rücklicht des Mopeds? -/
  verdecktRuecklicht : Bool
  eigenesRuecklicht : Bool
  /-- Gewicht samt Ladung in Kilogramm. -/
  gewicht : Nat
  breiteCm : Nat
  feststellbareBremse : Bool
  /-- Die Behörde hat höheres Gewicht oder größere Breite bewilligt. -/
  bewilligt : Bool
  deriving DecidableEq, Repr

/-- § 104 Abs 5 lit a bis f: Darf das Moped den Anhänger ziehen? `mehrspurig`: Moped mit drei oder vier Rädern.
    * @key 10011384/p104/abs5/satz4
    * @key 10011384/p104/abs5/lita
    * @key 10011384/p104/abs5/litb
    * @key 10011384/p104/abs5/litc
    * @key 10011384/p104/abs5/litd/satz1
    * @key 10011384/p104/abs5/litd/satz2
    * @key 10011384/p104/abs5/lite
    * @key 10011384/p104/abs5/litf -/
def mopedAnhaengerErlaubt (mehrspurig : Bool) (a : MopedAnhaenger) : Bool :=
  a.einachsig && a.gelenkigUndSicher && a.rueckstrahler && (!a.verdecktRuecklicht || a.eigenesRuecklicht) &&
  (a.bewilligt || decide (a.gewicht ≤ if mehrspurig then 100 else 50)) &&
  (mehrspurig || ((a.bewilligt || decide (a.breiteCm ≤ 80)) && a.feststellbareBremse))

/-- Wie viel Schnee oder Eis auf der Straße liegt. -/
inductive Schnee where
  | keiner
  /-- Nur stellenweise, mit längeren freien Stücken. -/
  | stellenweise
  /-- Zusammenhängend oder kaum unterbrochen. -/
  | geschlossen
  deriving DecidableEq, Repr

/-- § 104 Abs 6: Lässt der Zustand der Straße einen Anhängeschlitten zu? Andere Bedingungen, etwa die Zulassung, sind hier nicht geprüft.
    * @key 10011384/p104/abs6 -/
def schlittenZiehen (s : Schnee) : Bool := s == .geschlossen

/-- § 104 Abs 9: Darf der Landeshauptmann einen zu langen oder zu schweren Zug bewilligen? `unteilbarOderBesonders`: unteilbares Gut oder andere besondere Umstände. `luftlinieKm`: Entfernung zwischen Be- und Entladestelle. `bahnZumutbar`: Der größte Teil ginge ohne unvertretbaren Aufwand mit Bahn oder Schiff.
    * @key 10011384/p104/abs9/satz1
    * @key 10011384/p104/abs9/satz2
    * @key 10011384/p104/abs9/z1
    * @key 10011384/p104/abs9/z2 -/
def bewilligungMoeglich (erprobung : Bool) (unteilbarOderBesonders bahnZumutbar : Wertung) (luftlinieKm : Nat) : Wertung :=
  if erprobung then .ja else Wertung.und unteilbarOderBesonders (Wertung.oder (Wertung.ofBool (decide (luftlinieKm ≤ 65))) (Wertung.nicht bahnZumutbar))

/-- § 104 Abs 7 Satz 3, Abs 9: Ist der Bewilligungsbescheid vollständig? Eine Höchstgeschwindigkeit muss immer darin stehen. `auflagenNoetig`: Sicherheit oder Umweltschutz verlangen Auflagen.
    * @key 10011384/p104/abs7/satz3
    * @key 10011384/p104/abs9/s1/satz1
    * @key 10011384/p104/abs9/s1/satz2 -/
def bescheidVollstaendig (hoechstgeschwindigkeit auflagenNoetig auflagen : Bool) : Bool := hoechstgeschwindigkeit && (!auflagenNoetig || auflagen)

/-- § 104 Abs 9 Satz 2: Darf die Bewilligung so lange gelten? Höchstens ein Jahr, gerechnet wie bei § 101 Abs 5. -/
def dauerErlaubt (von bis : Datum) : Option Wertung := Beladung.hoechstensEinJahr von bis

/-- § 104 Abs 9 letzter Satz: Bis wann muss die Behörde spätestens entscheiden?
    * @key 10011384/p104/abs9/s1/satz4 -/
def entscheidungBis (eingelangt : Datum) : Datum := eingelangt.plusMonate 3

/-- § 104 Abs 2 lit f, Abs 9: Darf der zu lange oder zu schwere Zug fahren? Nur mit Bewilligung, und nur, wenn die Auflagen erfüllt sind.
    * @key 10011384/p104/abs2/litf -/
def uebergrosserZugErlaubt (bewilligt auflagenErfuellt : Bool) : Bool := bewilligt && auflagenErfuellt

/-! ### Sätze -/

/-- **Zulassung:** Hinter dem Auto muss der Anhänger zugelassen sein oder eine Ausnahme haben, hinter dem Moped nicht. -/
theorem anhaenger_zulassung_noetig :
    ziehenErlaubt .pkw .zugelassen false = true ∧ ziehenErlaubt .pkw (.nicht false false) false = false ∧ ziehenErlaubt .pkw (.nicht true false) false = true ∧ ziehenErlaubt .pkw (.nicht false true) false = true ∧ ziehenErlaubt .moped (.nicht false false) false = true ∧
    ziehenErlaubt .pkw .probeOderUeberstellung false = true ∧ ziehenErlaubt .pkw .auslaendischMitKennzeichen false = true ∧ ziehenErlaubt .sattelOderGelenk .zugelassen false = false ∧ ziehenErlaubt .lastwagen .zugelassen true = false ∧ ziehenErlaubt .zugmaschine .zugelassen true = false ∧ ziehenErlaubt .lastwagen .zugelassen false = true ∧ ziehenErlaubt .pkw .zugelassen true = true := by decide

/-- **Leichter Anhänger ohne Bremse:** Ein Auto mit 1.200 kg Eigengewicht darf 637 kg ziehen, 638 kg nicht. Für 750 kg braucht es mehr als 1.425 kg. Ein Anhänger, der nach seiner Zulassung mehr als 750 kg wiegen darf, braucht immer eine Bremse, auch wenn er leer ist. -/
theorem anhaenger_ohne_bremse_gewicht :
    ohneBremseErlaubt 1200 750 637 = true ∧ ohneBremseErlaubt 1200 750 638 = false ∧ ohneBremseErlaubt 1425 750 750 = false ∧ ohneBremseErlaubt 1426 750 750 = true ∧ ohneBremseErlaubt 2000 750 750 = true ∧ ohneBremseErlaubt 2000 751 400 = false ∧ ohneBremseErlaubt 2000 750 751 = false := by decide

/-- **Traktoranhänger ohne Bremse:** höchstens 1.500 kg, nicht schwerer als der Traktor und nur bis 25 km/h. -/
theorem traktoranhaenger_ohne_bremse :
    landwirtschaftOhneBremse 1500 1500 true = true ∧ landwirtschaftOhneBremse 3000 1501 true = false ∧ landwirtschaftOhneBremse 1499 1500 true = false ∧ landwirtschaftOhneBremse 3000 1500 false = false := by decide

/-- **Anhängen und Leuchten:** Beispiele. -/
theorem anhaenger_anhaengen :
    richtigAngehaengt true false true true false false = true ∧ richtigAngehaengt true false false true false false = false ∧ richtigAngehaengt false false true true true true = false ∧ richtigAngehaengt false true true true false false = true ∧ richtigAngehaengt true false true false false false = false ∧ richtigAngehaengt true false true false true false = true ∧ richtigAngehaengt true false true false false true = true ∧
    begrenzungsleuchtenNoetig 180 200 10 false = true ∧ begrenzungsleuchtenNoetig 180 180 0 false = false ∧ begrenzungsleuchtenNoetig 180 250 40 true = false ∧ begrenzungsleuchtenNoetig 180 250 41 true = true := by decide

/-- Erlaubter Anhänger ohne Bremse an einem 90 cm breiten Motorrad mit 250 kg Eigengewicht. -/
def motorradBeispiel : MotorradAnhaenger := ⟨true, true, true, 90, false, 200, 162⟩

/-- **Motorradanhänger:** eine Achse, sicher verbunden, in der Spur und nicht breiter als das Motorrad. Ohne Bremse darf er hinter einem Motorrad mit 250 kg höchstens 162 kg wiegen. -/
theorem motorrad_anhaenger :
    motorradAnhaenger 90 250 motorradBeispiel = true ∧ motorradAnhaenger 90 250 { motorradBeispiel with breiteCm := 91 } = false ∧ motorradAnhaenger 90 250 { motorradBeispiel with einachsig := false } = false ∧ motorradAnhaenger 90 250 { motorradBeispiel with sicherVerbunden := false } = false ∧
    motorradAnhaenger 90 250 { motorradBeispiel with spurtreu := false } = false ∧ motorradAnhaenger 90 250 { motorradBeispiel with gesamt := 163 } = false ∧ motorradAnhaenger 90 250 { motorradBeispiel with gesamt := 163, hatBremse := true } = true := by decide

/-- Erlaubter Anhänger am zweirädrigen Moped. -/
def mopedBeispiel : MopedAnhaenger := ⟨true, true, true, false, false, 50, 80, true, false⟩

/-- **Moped:** 50 kg und 80 cm sind die Grenze, mit drei oder vier Rädern 100 kg. Mehr geht nur mit Bewilligung. -/
theorem moped_anhaenger :
    mopedAnhaengerErlaubt false mopedBeispiel = true ∧ mopedAnhaengerErlaubt false { mopedBeispiel with gewicht := 51 } = false ∧ mopedAnhaengerErlaubt true { mopedBeispiel with gewicht := 100 } = true ∧ mopedAnhaengerErlaubt true { mopedBeispiel with gewicht := 101 } = false ∧ mopedAnhaengerErlaubt false { mopedBeispiel with gewicht := 80, breiteCm := 90, bewilligt := true } = true ∧
    mopedAnhaengerErlaubt false { mopedBeispiel with breiteCm := 81 } = false ∧ mopedAnhaengerErlaubt true { mopedBeispiel with breiteCm := 120, feststellbareBremse := false } = true ∧ mopedAnhaengerErlaubt false { mopedBeispiel with feststellbareBremse := false } = false ∧ mopedAnhaengerErlaubt false { mopedBeispiel with feststellbareBremse := false, bewilligt := true } = false ∧
    mopedAnhaengerErlaubt false { mopedBeispiel with verdecktRuecklicht := true } = false ∧ mopedAnhaengerErlaubt false { mopedBeispiel with verdecktRuecklicht := true, eigenesRuecklicht := true } = true ∧ mopedAnhaengerErlaubt false { mopedBeispiel with rueckstrahler := false } = false ∧ mopedAnhaengerErlaubt false { mopedBeispiel with gelenkigUndSicher := false } = false ∧ mopedAnhaengerErlaubt false { mopedBeispiel with einachsig := false } = false := by decide

/-- **Schlitten:** nur bei geschlossener Schneedecke. -/
theorem schlitten_nur_bei_schnee : schlittenZiehen .geschlossen = true ∧ schlittenZiehen .stellenweise = false ∧ schlittenZiehen .keiner = false := by decide

/-- **Zu lang oder zu schwer:** Eine Bewilligung gibt es für unteilbare Güter, wenn Bahn oder Schiff nicht gehen oder die Strecke höchstens 65 km Luftlinie misst. -/
theorem anhaenger_bewilligung_voraussetzungen :
    bewilligungMoeglich true .nein .ja 500 = .ja ∧ bewilligungMoeglich false .ja .ja 65 = .ja ∧ bewilligungMoeglich false .ja .ja 66 = .nein ∧ bewilligungMoeglich false .ja .nein 66 = .ja ∧ bewilligungMoeglich false .nein .nein 10 = .nein ∧ bewilligungMoeglich false .ja .offen 66 = .offen ∧
    bescheidVollstaendig true false false = true ∧ bescheidVollstaendig false false false = false ∧ bescheidVollstaendig true true false = false ∧ bescheidVollstaendig true true true = true ∧ uebergrosserZugErlaubt true true = true ∧ uebergrosserZugErlaubt true false = false ∧ uebergrosserZugErlaubt false true = false := by decide

/-- **Ein Jahr, drei Monate:** So lange gilt die Bewilligung höchstens, und so lange darf die Behörde höchstens brauchen. Der gleichnamige Tag im nächsten Jahr ist offen. -/
theorem anhaenger_bewilligung_ein_jahr :
    dauerErlaubt ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = some .ja ∧ dauerErlaubt ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some .offen ∧ dauerErlaubt ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = some .nein ∧ dauerErlaubt ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = none ∧ entscheidungBis ⟨2027, 1, 15⟩ = ⟨2027, 4, 15⟩ := by decide +kernel

end AustrianLawLean.KFG.Anhaenger
