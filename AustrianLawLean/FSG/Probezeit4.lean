import AustrianLawLean.FSG.Klassen
import AustrianLawLean.StVO.Alkohol
import AustrianLawLean.StVO.Geschwindigkeit
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Probeführerschein (§ 4 FSG): Dauer, schwerer Verstoß, Nachschulung, Verlängerung

Wann läuft die Probezeit, welcher Verstoß zieht eine Nachschulung nach sich, und wie verlängert sie sich? Daneben drohen Strafe, Vormerkung und Entziehung der Lenkberechtigung; dieses Modul sagt
darüber nichts.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 4 FSG: `NOR40277333`, Gesetzesnummer `10012723`. Für Taten vor dem 1. Jänner 2020 antwortet das
Modell `offen` (frühere Stände nicht vollständig gelesen).

Außerdem zitiert, ohne den Paragraphen abzudecken: § 41 Abs 12 FSG (`NOR40277419`), § 24 Abs 3 FSG (`NOR40277349`) und § 13 Abs 1 FSG (`NOR40277339`).

Als Erteilung zählt nach § 13 Abs 1 FSG grundsätzlich der Tag der erfolgreich bestandenen praktischen Fahrprüfung (dort: die Lenkberechtigung gilt mit ihrer Absolvierung als erteilt, mit den genannten Ausnahmen).

**Befund:** Entzieht die Behörde in der Probezeit die Lenkberechtigung, ist nach § 24 Abs 3 Z 1 eine Nachschulung anzuordnen, auch ohne schweren Verstoß (`nachschulung_bei_entziehung`). Nach einem bezahlten Organmandat
ist beim Handy eine Nachschulung möglich, bei anderen schweren Verstößen ist offen, ob sie noch kommt (`nachschulung_faelle`).

§ 4 Abs 1 FSG: „Lenkberechtigungen für alle Klassen mit Ausnahme der Klassen AM und F, die Personen erteilt werden, die vorher keine in- oder ausländische Lenkberechtigung für eine dieser Klassen
besessen haben, unterliegen einer Probezeit von drei Jahren. Diese Probezeit ist in den Führerschein nicht einzutragen.“

§ 4 Abs 2 FSG: „Die Bestimmungen über den Probeführerschein gelten auch für Lenkberechtigungen von Personen, die ihren Wohnsitz (§ 5 Abs. 1 Z 1) innerhalb von drei Jahren nach Erteilung ihrer
ausländischen Lenkberechtigung nach Österreich verlegen; die Probezeit gilt für drei Jahre ab Erteilung der ausländischen Lenkberechtigung.“

§ 4 Abs 3 FSG (Auszug): „Begeht der Besitzer der Lenkberechtigung innerhalb der Probezeit einen schweren Verstoß (Abs. 6) oder verstößt er gegen die Bestimmung des Abs. 7, so ist von der Behörde
unverzüglich eine Nachschulung anzuordnen, wobei die Rechtskraft der Bestrafung wegen eines schweren Verstoßes abzuwarten ist. Im Fall eines schweren Verstoßes gemäß Abs. 6 Z 2a kann auch nach der
Ausstellung eines Organmandates eine Nachschulung angeordnet werden. […] Mit der Anordnung einer Nachschulung verlängert sich die Probezeit jeweils um ein weiteres Jahr oder es beginnt eine
neuerliche Probezeit von einem Jahr, wenn die Probezeit in der Zeit zwischen der Deliktsetzung und der Anordnung der Nachschulung abgelaufen ist“.

§ 4 Abs 5 FSG: „Begeht der Besitzer der Lenkberechtigung innerhalb der dritten Verlängerung der Probezeit einen neuerlichen Verstoß gemäß Abs. 6 oder 7, so hat die Behörde das Vorliegen der
gesundheitlichen Eignung mittels eines amtsärztlichen Gutachtens abzuklären und dafür eine verkehrspsychologische Untersuchung anzuordnen und gegebenenfalls die Lenkberechtigung zu entziehen.“

§ 4 Abs 6 FSG: die Verstöße der Z 1 (sieben Bestimmungen der StVO), Z 2 („mit technischen Hilfsmitteln festgestellte Überschreitungen einer ziffernmäßig festgesetzten erlaubten
Höchstgeschwindigkeit im Ausmaß von a) mehr als 20 km/h im Ortsgebiet oder b) mehr als 40 km/h auf Freilandstraßen“), Z 2a (§ 102 Abs 3 fünfter Satz KFG, Telefonieren ohne Freisprecheinrichtung)
und Z 3 (§§ 80, 81 oder 88 StGB, beim Lenken eines Kraftfahrzeuges begangen).

§ 4 Abs 7 FSG: „Während der Probezeit darf der Lenker ein Kraftfahrzeug nur in Betrieb nehmen und lenken, wenn der Alkoholgehalt des Blutes nicht mehr als 0,1 g/l (0,1 Promille) oder der
Alkoholgehalt der Atemluft nicht mehr als 0,05 mg/l beträgt. Er darf während der Fahrt – einschließlich der Fahrtunterbrechungen – keinen Alkohol zu sich nehmen. Verstöße gegen diese Bestimmungen
sind nur mit der Anordnung einer Nachschulung (Abs. 3) zu ahnden, sofern nicht auch ein Verstoß gegen die StVO 1960 oder § 14 Abs. 8 vorliegt.“

§ 4 Abs 8 FSG: „Die Kosten der Nachschulung sind vom Nachzuschulenden zu tragen. Kommt der Besitzer der Lenkberechtigung der Anordnung zur Nachschulung nicht innerhalb von vier Monaten nach, so
ist gemäß § 24 Abs. 3 siebenter Satz vorzugehen.“

§ 24 Abs 3 Satz 2 FSG (Auszug): „Die Behörde hat unbeschadet der Bestimmungen des Abs. 3a eine Nachschulung anzuordnen: 1. wenn die Entziehung in der Probezeit (§ 4) erfolgt“.

§ 41 Abs 12 FSG: Für Lenkberechtigungen, die vor dem 1. Juli 2017 erteilt wurden, gelten § 4 Abs 1 und 2 in der früheren Fassung: Probezeit von zwei Jahren.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH (Rechtssätze zur Norm FSG 1997 § 4, 55 Treffer am 27. Dezember 2026, gelesen, was hier zitiert ist).

* **VwGH Ra 2025/11/0198** (13. Oktober 2026, `ECLI:AT:VWGH:2026:RA2025110198.L03`): »Mit der Anordnung der Nachschulung geht nach § 4 Abs. 3 vierter Satz FSG ex lege die Verlängerung der
  Probezeit um ein Jahr oder - im Fall des zwischenzeitigen Ablaufes der Probezeit - der Beginn einer neuerlichen einjährigen Probezeit einher.« Die neue Probezeit beginnt also mit der Anordnung; das Modell nimmt ihren Tag als Eingabe.
* **VwGH Ra 2025/11/0198** (`ECLI:AT:VWGH:2026:RA2025110198.L01`): Außer bei Verstößen gegen Abs 7 und nach Z 2a ist eine Nachschulung erst nach rechtskräftiger Bestrafung anzuordnen.
* **VwGH Ra 2023/11/0032** (29. Juni 2023, `ECLI:AT:VWGH:2023:RA2023110032.L04`): Die fristgerechte Bezahlung einer Organstrafverfügung beendet das Strafverfahren; »In solchen Fällen kann es mangels Bescheidqualität der Organstrafverfügung nicht (mehr) zu einer rechtskräftigen Bestrafung des Betroffenen kommen«. Der Gesetzgeber wollte auch dafür eine Grundlage
  für die Nachschulung schaffen (§ 4 Abs 3 Satz 2, Handy); wird nicht fristgerecht bezahlt, gilt Satz 1 (Rechtskraft abwarten).
* **VwGH Ra 2023/11/0032** (`ECLI:AT:VWGH:2023:RA2023110032.L05`): »nach der Ausstellung eines Organmandats« erfasst ausschließlich die bezahlten Organstrafverfügungen. **L03**: Diese Ausnahme ist im FSG einmalig und eng zu lesen.
* Ob nach bezahltem Organmandat bei anderen schweren Verstößen als dem Handy eine Nachschulung kommt, hat die geprüfte Rechtsprechung nicht entschieden: `offen`.
* **VwGH Ra 2021/11/0001** (24. Februar 2022, `ECLI:AT:VWGH:2022:RA2021110001.L02`, `…L04`): Entziehungen in der Probezeit führen immer, auch bei kurzer Dauer, zur Anordnung einer Nachschulung.
* **VwGH Ra 2023/11/0173** (17. November 2025, `ECLI:AT:VWGH:2025:RA2023110173.L02`): Die Nachschulung ist zwingend anzuordnen, es gibt kein Ermessen, auch im Fall der Z 2a.

## Annahmen

1. Ein Jahr oder drei Jahre enden am gleichen Kalendertag (`Datum.plusJahre`, ein fehlender 29. Februar wird zum 28.). Dass die Probezeit am letzten Tag noch läuft, ist Lesart des Wortlauts.
2. Autobahnen zählen für Z 2 lit b als Freilandstraßen (wie in `StVO.Geschwindigkeit.schwererVerstossProbezeit`).
3. Die vier Monate des Abs 8 sind eine materielle Frist; ob sie an einem freien Tag rückt, ist nicht geklärt (`inFristVerschiebungOffen`).

## Nicht modelliert

* Die Tatbestände der StVO, des KFG und des StGB selbst: Das Modell nimmt als gegeben, dass der Verstoß vorliegt.
* Die vier Monate des Abs 8 gelten nicht für die bei einer Entziehung angeordnete Nachschulung; dafür gilt § 24 Abs 3 (VwGH Ra 2021/11/0001, `ECLI:AT:VWGH:2022:RA2021110001.L02`).
* Ob die nach § 24 Abs 3 Z 1 angeordnete Nachschulung die Probezeit verlängert: nicht geklärt (nicht behauptet).
* Wann die Behörde entzieht (§ 24 Abs 1, § 7): Eingabe. Das Vorgehen nach § 24 Abs 3 im Übrigen: `FSG/Massnahmen24`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4, § 41 Abs 12 FSG (Probeführerschein: Dauer, schwerer Verstoß, Nachschulung, Verlängerung) | `probezeit_dauer_grenzen`, `verstoss_grenzen`, `nachschulung_faelle`, `nachschulung_bei_entziehung`, `probezeit_verlaengerung_faelle`, `gutachten_dritte_verlaengerung`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Probezeit4

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## Dauer (Abs 1 und 2, § 41 Abs 12) -/

/-- § 41 Abs 12: Ist die Lenkberechtigung vor dem 1. Juli 2017 erteilt, gelten § 4 Abs 1 und 2 in der alten Fassung (zwei Jahre), sonst drei Jahre.
    * @key 10012723/p4/abs1/satz1
@key 10012723/p41/abs12 -/
def dauerJahre (erteilt : Datum) : Nat := if erteilt.lt ⟨2017, 7, 1⟩ then 2 else 3

/-- § 4 Abs 1: Löst die Erteilung eine Probezeit aus? Nicht bei den Klassen AM und F und nicht, wenn die Person schon vorher eine in- oder ausländische Lenkberechtigung für eine andere Klasse als
    AM und F besessen hat.
    * @key 10012723/p4/abs1/satz1 -/
def unterliegtProbezeit (klasse : Klassen.Klasse) (vorherSchonEine : Bool) : Bool :=
  klasse != .AM && klasse != .F && !vorherSchonEine

/-- § 4 Abs 2: Eine ausländische Lenkberechtigung zählt, wenn der Wohnsitz innerhalb der Probezeitdauer nach ihrer Erteilung nach Österreich verlegt wird; die Probezeit läuft ab der ausländischen
    Erteilung.
    * @key 10012723/p4/abs2 -/
def auslaendischErfasst (erteilt wohnsitzVerlegt : Datum) : Bool := wohnsitzVerlegt.le (erteilt.plusJahre (dauerJahre erteilt))

/-- Ein Zeitraum mit erstem und letztem Tag. -/
structure Zeitraum where
  von : Datum
  bis : Datum
  deriving DecidableEq, Repr

/-- Liegt `t` im Zeitraum (erster und letzter Tag eingeschlossen)? -/
def Zeitraum.enthaelt (z : Zeitraum) (t : Datum) : Bool := z.von.le t && t.le z.bis

/-- § 4 Abs 1: die ursprüngliche Probezeit ab Erteilung. -/
def probezeit (erteilt : Datum) : Zeitraum := ⟨erteilt, erteilt.plusJahre (dauerJahre erteilt)⟩

/-- § 4 Abs 1 und § 41 Abs 12 an den Grenzen: erteilt am 1. Juli 2017 läuft drei Jahre, am 30. Juni 2017 zwei; der letzte Tag zählt noch, der nächste nicht. AM, F und wer schon einen Führerschein hat: keine
    Probezeit. Die ausländische Berechtigung zählt, wenn der Zuzug am letzten Tag der drei Jahre erfolgt, nicht am Tag danach. -/
theorem probezeit_dauer_grenzen :
    probezeit ⟨2026, 3, 15⟩ = ⟨⟨2026, 3, 15⟩, ⟨2029, 3, 15⟩⟩ ∧ (probezeit ⟨2026, 3, 15⟩).enthaelt ⟨2029, 3, 15⟩ = true ∧
    (probezeit ⟨2026, 3, 15⟩).enthaelt ⟨2029, 3, 16⟩ = false ∧ dauerJahre ⟨2017, 7, 1⟩ = 3 ∧ dauerJahre ⟨2017, 6, 30⟩ = 2 ∧
    unterliegtProbezeit .B false = true ∧ unterliegtProbezeit .A1 false = true ∧ unterliegtProbezeit .AM false = false ∧
    unterliegtProbezeit .F false = false ∧ unterliegtProbezeit .B true = false ∧
    auslaendischErfasst ⟨2024, 5, 10⟩ ⟨2027, 5, 10⟩ = true ∧ auslaendischErfasst ⟨2024, 5, 10⟩ ⟨2027, 5, 11⟩ = false := by
  decide

/-! ## Verstöße (Abs 6 und 7) -/

/-- § 4 Abs 6 Z 1 lit a bis g: die sieben Übertretungen der StVO. -/
inductive StvoTat where
  | fahrerflucht
  | gegenFahrtrichtung
  | ueberholenGefaehrlich
  | ueberholverbot
  | vorrangverletzung
  | haltZeichenUeberfahren
  | falscheRichtungsfahrbahn
  deriving DecidableEq, Repr

/-- Ein Verhalten, soweit § 4 Abs 6 und 7 daran anknüpfen. -/
inductive Verstoss where
  | stvo (t : StvoTat)
  /-- Z 2: Überschreitung in km/h; `technisch`: mit technischen Hilfsmitteln festgestellt. -/
  | tempo (strasse : StVO.Geschwindigkeit.Strassenart) (ueberschreitung : Nat) (technisch : Bool)
  /-- Z 2a: Telefonieren ohne Freisprecheinrichtung (§ 102 Abs 3 fünfter Satz KFG). -/
  | handy
  /-- Z 3: §§ 80, 81 oder 88 StGB; `beimLenken`: beim Lenken eines Kraftfahrzeuges begangen. -/
  | strafbarNachStgb (beimLenken : Bool)
  /-- Abs 7 Satz 1: gemessener Alkoholgehalt beim Lenken. -/
  | alkohol (messung : StVO.Alkohol.Messung)
  /-- Abs 7 Satz 2: Alkohol während der Fahrt oder einer Fahrtunterbrechung zu sich genommen. -/
  | trinkenWaehrendFahrt
  /-- Ein anderes Verhalten, das weder Abs 6 noch Abs 7 nennt. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 4 Abs 6: Ist es ein schwerer Verstoß? Das Tempo rechnet `StVO.Geschwindigkeit.schwererVerstossProbezeit` (mehr als 20 km/h im Ortsgebiet, mehr als 40 km/h sonst, technisch gemessen).
    * @key 10012723/p4/abs6/satz1
    * @key 10012723/p4/abs6/z1/satz1
    * @key 10012723/p4/abs6/z1/lita
    * @key 10012723/p4/abs6/z1/litb
    * @key 10012723/p4/abs6/z1/litc
    * @key 10012723/p4/abs6/z1/litd
    * @key 10012723/p4/abs6/z1/lite
    * @key 10012723/p4/abs6/z1/litf
    * @key 10012723/p4/abs6/z1/litg
    * @key 10012723/p4/abs6/z2/satz1
    * @key 10012723/p4/abs6/z2/lita
    * @key 10012723/p4/abs6/z2/litb
    * @key 10012723/p4/abs6/z2a
    * @key 10012723/p4/abs6/z3 -/
def schwerVerstoss : Verstoss → Bool
  | .stvo _ => true
  | .tempo s u technisch => StVO.Geschwindigkeit.schwererVerstossProbezeit s u ⟨technisch, none, false, false⟩
  | .handy => true
  | .strafbarNachStgb beimLenken => beimLenken
  | _ => false

/-- § 4 Abs 7 Satz 1 und 2: mehr als 0,1 Promille oder mehr als 0,05 mg/l, oder Trinken während der Fahrt samt Pausen. Die Messung rechnet `StVO.Alkohol.nachschulungWegen4Abs7`.
    * @key 10012723/p4/abs7/satz1
    * @key 10012723/p4/abs7/satz2 -/
def abs7Verletzt : Verstoss → Bool
  | .alkohol m => StVO.Alkohol.nachschulungWegen4Abs7 { probezeit := true } m
  | .trinkenWaehrendFahrt => true
  | _ => false

/-- § 4 Abs 3: Löst das Verhalten dem Grunde nach eine Nachschulung aus (Abs 6 oder Abs 7)? -/
def loestNachschulungAus (v : Verstoss) : Bool := schwerVerstoss v || abs7Verletzt v

/-- Die Grenzen auf beiden Seiten: 20 km/h im Ortsgebiet nein, 21 ja; 40 km/h auf der Freilandstraße nein, 41 ja; ohne technische Messung nein. 0,1 Promille (`.blut 10`) und 0,05 mg/l
    (`.atemluft 5`) sind noch erlaubt, 0,11 Promille und 0,06 mg/l nicht. -/
theorem verstoss_grenzen :
    loestNachschulungAus (.tempo .ortsgebiet 20 true) = false ∧ loestNachschulungAus (.tempo .ortsgebiet 21 true) = true ∧
    loestNachschulungAus (.tempo .freilandstrasse 40 true) = false ∧ loestNachschulungAus (.tempo .freilandstrasse 41 true) = true ∧
    loestNachschulungAus (.tempo .autobahn 41 true) = true ∧ loestNachschulungAus (.tempo .ortsgebiet 60 false) = false ∧
    loestNachschulungAus (.alkohol (.blut 10)) = false ∧ loestNachschulungAus (.alkohol (.blut 11)) = true ∧
    loestNachschulungAus (.alkohol (.atemluft 5)) = false ∧ loestNachschulungAus (.alkohol (.atemluft 6)) = true ∧
    loestNachschulungAus .trinkenWaehrendFahrt = true ∧ loestNachschulungAus .handy = true ∧
    loestNachschulungAus (.strafbarNachStgb true) = true ∧ loestNachschulungAus (.strafbarNachStgb false) = false ∧
    loestNachschulungAus (.stvo .fahrerflucht) = true ∧ loestNachschulungAus .anderes = false := by
  decide

/-- § 4 Abs 7 Satz 3: Ein Verstoß gegen Abs 7, der nicht auch die StVO oder § 14 Abs 8 verletzt, wird nur mit der Nachschulung geahndet (Rechnung in `StVO.Alkohol.sanktion`).
    * @key 10012723/p4/abs7/satz3 -/
theorem abs7_nur_nachschulung :
    StVO.Alkohol.sanktion { probezeit := true } (.blut 20) = .nurNachschulung ∧ abs7Verletzt (.alkohol (.blut 20)) = true := by
  decide

/-! ## Nachschulung und Rechtskraft (Abs 3) -/

/-- Was die Behörde nach § 4 Abs 3 tun kann oder muss. -/
inductive Folge where
  /-- Keine Nachschulung nach § 4 (Tat nicht in der Probezeit oder kein Verstoß nach Abs 6 oder 7). -/
  | keine
  /-- Es ist die Rechtskraft der Bestrafung abzuwarten. -/
  | abwarten
  /-- Z 2a mit bezahltem Organmandat: Die Nachschulung kann schon jetzt angeordnet werden. -/
  | sofortMoeglich
  /-- Entziehung in der Probezeit: Die Nachschulung ist nach § 24 Abs 3 Z 1 anzuordnen; ob sie die Probezeit verlängert, ist nicht geklärt. -/
  | nachEntziehung
  /-- Die Nachschulung ist anzuordnen. -/
  | anzuordnen
  /-- Nicht beantwortet: Tat vor dem 1. Jänner 2020, oder ein anderer schwerer Verstoß als das Handy nach bezahltem Organmandat (keine rechtskräftige Bestrafung mehr möglich, § 4 Abs 3 Satz 2 nennt nur das Handy). -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 3 Satz 1 und 2 mit § 24 Abs 3 Z 1: Liegt die Tat innerhalb der Probezeit `z` (die Verlängerungen mitgerechnet), und ist der Verstoß nach Abs 6 oder 7 begangen, ist eine Nachschulung anzuordnen; bei schweren
    Verstößen erst nach Rechtskraft, beim Handy auch schon nach bezahltem Organmandat. `entziehungInProbezeit`: Die Behörde entzieht wegen dieses Verhaltens noch in der Probezeit die Lenkberechtigung; dann
    ist nach § 24 Abs 3 Z 1 eine Nachschulung anzuordnen, auch wenn § 4 noch nicht oder gar nicht greift.
    * @key 10012723/p4/abs3/satz1
    * @key 10012723/p4/abs3/satz2 -/
def nachschulung (z : Zeitraum) (tat : Datum) (v : Verstoss) (rechtskraeftig organmandatBezahlt entziehungInProbezeit : Bool) : Folge :=
  if tat.lt ⟨2020, 1, 1⟩ then .offen
  else if !z.enthaelt tat then .keine
  else if abs7Verletzt v then .anzuordnen
  else if schwerVerstoss v && rechtskraeftig then .anzuordnen
  else if entziehungInProbezeit then .nachEntziehung
  else if !schwerVerstoss v then .keine
  else if organmandatBezahlt then (if v == .handy then .sofortMoeglich else .offen)
  else .abwarten

/-- Die Fälle: Alkohol ohne Rechtskraft anzuordnen; Tempo erst nach Rechtskraft; Handy mit bezahltem Organmandat sofort möglich; Tempo mit bezahltem Organmandat offen; nach dem letzten Tag der Probezeit keine
    Nachschulung. -/
theorem nachschulung_faelle :
    let z := probezeit ⟨2026, 3, 15⟩
    nachschulung z ⟨2027, 6, 1⟩ (.alkohol (.blut 30)) false false false = .anzuordnen ∧
    nachschulung z ⟨2027, 6, 1⟩ (.tempo .ortsgebiet 30 true) false false false = .abwarten ∧
    nachschulung z ⟨2027, 6, 1⟩ (.tempo .ortsgebiet 30 true) true false false = .anzuordnen ∧
    nachschulung z ⟨2027, 6, 1⟩ (.tempo .ortsgebiet 30 true) false true false = .offen ∧
    nachschulung z ⟨2027, 6, 1⟩ .handy false true false = .sofortMoeglich ∧ nachschulung z ⟨2027, 6, 1⟩ .handy false false false = .abwarten ∧
    nachschulung z ⟨2029, 3, 15⟩ .handy true false false = .anzuordnen ∧ nachschulung z ⟨2029, 3, 16⟩ .handy true false false = .keine ∧
    nachschulung z ⟨2027, 6, 1⟩ .anderes true true false = .keine ∧ nachschulung z ⟨2019, 12, 31⟩ .handy true false false = .offen := by
  decide

/-- Mit Entziehung in der Probezeit: Suchtgift oder verweigerter Alkotest (im Modell `anderes`) führen trotzdem zur Nachschulung; ein schwerer Verstoß ohne Rechtskraft ebenfalls; ein rechtskräftiger
    bleibt bei § 4; nach der Probezeit nicht. -/
theorem nachschulung_bei_entziehung :
    let z := probezeit ⟨2026, 3, 15⟩
    nachschulung z ⟨2027, 6, 1⟩ .anderes false false false = .keine ∧ nachschulung z ⟨2027, 6, 1⟩ .anderes false false true = .nachEntziehung ∧
    nachschulung z ⟨2027, 6, 1⟩ (.tempo .ortsgebiet 60 true) false false true = .nachEntziehung ∧
    nachschulung z ⟨2027, 6, 1⟩ (.tempo .ortsgebiet 60 true) true false true = .anzuordnen ∧
    nachschulung z ⟨2029, 3, 16⟩ .anderes false false true = .keine := by
  decide

/-! ## Verlängerung oder neue Probezeit (Abs 3 Satz 4) -/

/-- § 4 Abs 3 Satz 4: Mit der Anordnung verlängert sich die laufende Probezeit um ein Jahr; ist sie zwischen Tat und Anordnung abgelaufen, beginnt am Tag der Anordnung eine neue von einem Jahr (VwGH Ra
    2025/11/0198). Die Funktion setzt voraus, dass die Tat in `z` lag (`nachschulung`).
    * @key 10012723/p4/abs3/satz4 -/
def nachAnordnung (z : Zeitraum) (anordnung : Datum) : Zeitraum :=
  if anordnung.le z.bis then ⟨z.von, z.bis.plusJahre 1⟩ else ⟨anordnung, anordnung.plusJahre 1⟩

/-- Am letzten Tag der Probezeit angeordnet: Verlängerung; am Tag danach: neue Probezeit ab der Anordnung. Dazwischen lag keine Probezeit (`enthaelt` ist am Tag vor der Anordnung falsch). -/
theorem probezeit_verlaengerung_faelle :
    let z := probezeit ⟨2026, 3, 15⟩
    nachAnordnung z ⟨2029, 3, 15⟩ = ⟨⟨2026, 3, 15⟩, ⟨2030, 3, 15⟩⟩ ∧
    nachAnordnung z ⟨2029, 3, 16⟩ = ⟨⟨2029, 3, 16⟩, ⟨2030, 3, 16⟩⟩ ∧
    (nachAnordnung z ⟨2029, 4, 1⟩).enthaelt ⟨2029, 3, 31⟩ = false := by
  decide

/-! ## Dritte Verlängerung (Abs 5), Frist der Nachschulung (Abs 8) -/

/-- § 4 Abs 5: Ist wegen eines Verstoßes gemäß Abs 6 oder 7 nach dieser Bestimmung ein amtsärztliches Gutachten einzuholen? `nein` heißt nur: nicht nach Abs 5; bestehen Bedenken an der gesundheitlichen
    Eignung, kann die Behörde es nach § 24 Abs 4 trotzdem verlangen („Bestehen Bedenken …“). `verlaengerungen` ist die Zahl der Verlängerungen, in deren letzter die Tat liegt. Der Text nennt nur
    die dritte; ab der vierten ist es `offen`.
    * @key 10012723/p4/abs5 -/
def gutachtenNachAbs5 (verlaengerungen : Nat) (v : Verstoss) : Wertung :=
  if !loestNachschulungAus v then .nein
  else if verlaengerungen < 3 then .nein
  else if verlaengerungen = 3 then .ja
  else .offen

/-- In der zweiten Verlängerung nein, in der dritten ja, ab der vierten offen; ohne Verstoß nach Abs 6 oder 7 nein. -/
theorem gutachten_dritte_verlaengerung :
    gutachtenNachAbs5 2 .handy = .nein ∧ gutachtenNachAbs5 3 .handy = .ja ∧ gutachtenNachAbs5 4 .handy = .offen ∧ gutachtenNachAbs5 3 .anderes = .nein := by
  decide

/-- § 4 Abs 8 Satz 2: Wurde die Nachschulung bis zum Ablauf von vier Monaten nach der Anordnung absolviert? `nein` heißt: Es ist nach § 24 Abs 3 siebenter Satz vorzugehen. Ob das Ende an einem freien
    Tag rückt, ist nicht geklärt (bis dahin `offen`).
    * @key 10012723/p4/abs8/satz2 -/
def nachschulungRechtzeitig (k : Fristkalender) (anordnung absolviert : Datum) : Wertung :=
  inFristVerschiebungOffen k (anordnung.plusMonate 4) absolviert

/-- Angeordnet am 10. März 2027: bis 10. Juli 2027 rechtzeitig (ein Samstag, daher sind die Tage danach bis zur nächsten Werktagsverschiebung offen), im August nicht mehr. -/
theorem nachschulung_vier_monate :
    nachschulungRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 7, 10⟩ = .ja ∧
    nachschulungRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 7, 12⟩ = .offen ∧
    nachschulungRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 8, 1⟩ = .nein := by
  decide

/-- Ab dem 1. Jänner 2020 antwortet das Modell; der Tag selbst zählt schon. -/
theorem nachschulung_ab_2020 :
    nachschulung (probezeit ⟨2019, 1, 1⟩) ⟨2020, 1, 1⟩ .handy true false false = .anzuordnen ∧
    nachschulung (probezeit ⟨2019, 1, 1⟩) ⟨2019, 12, 31⟩ .handy true false false = .offen := by
  decide

/-! ## Nicht gerechnet

@nicht-modelliert 10012723/p4/abs1/satz2: Die Probezeit wird nicht in den Führerschein eingetragen (Verfahren)
@nicht-modelliert 10012723/p4/abs3/satz3: Rechtsmittel gegen die Anordnung der Nachschulung haben keine aufschiebende Wirkung (Verfahrensregel)
@nicht-modelliert 10012723/p4/abs3/satz5: Ablieferung und Neuherstellung des Führerscheines (Verfahren)
@nicht-modelliert 10012723/p4/abs3/satz6: aufgehobener Absatz 4
@nicht-modelliert 10012723/p4/abs8/satz1: Die Kosten trägt der Nachzuschulende (keine Rechnung)
@nicht-modelliert 10012723/p4/abs9/satz1: Ermächtigte Einrichtungen (§ 36, `FSG/Ermaechtigungen36`)
@nicht-modelliert 10012723/p4/abs9/satz2: Verordnungsermächtigung, Liste in den Z 1 bis 5
@nicht-modelliert 10012723/p4/abs9/z1: Verordnungsermächtigung
@nicht-modelliert 10012723/p4/abs9/z2: Verordnungsermächtigung
@nicht-modelliert 10012723/p4/abs9/z3: Verordnungsermächtigung
@nicht-modelliert 10012723/p4/abs9/z4: Verordnungsermächtigung
@nicht-modelliert 10012723/p4/abs9/z5: Verordnungsermächtigung
-/

end AustrianLawLean.FSG.Probezeit4
