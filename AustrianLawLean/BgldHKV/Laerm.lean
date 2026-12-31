import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Lärmwerte für Wärmepumpen und Klimaanlagen (§ 24c Bgld. Heizungs- und Klimaanlagenverordnung 2019)

§ 24c Abs 1 bis 5 der Verordnung, dazu § 35a Abs 6 des Burgenländischen Heizungs- und Klimaanlagengesetzes für die Toleranz.

Fassung: RIS, Gesamtfassung am 31. Dezember 2026 (Gesetzesnummer `20001228`): § 24c (`LBG40024057`).

§ 24c gilt seit 13. Oktober 2021, eingefügt durch LGBl. Nr. 73/2021.

Zitate (wörtlich, gekürzt mit […]):
* **§ 24c Abs 1** (`LBG40024057`): „Heizungsanlagen (insbesondere Wärmepumpen) und Klimaanlagen sind so zu errichten und zu betreiben, dass eine unzumutbare Lärmbelästigung der Nachbarn vermieden wird. Eine unzumutbare Lärmbelästigung liegt insbesondere dann nicht vor, wenn der A-bewertete Schalldruckpegel der durch diese bewirkten Dauergeräusche an der Grundstücksgrenze im Freien zu Nachbargrundstücken, die keine Verkehrsflächen gemäß § 39 Bgld. RPG 2019 , folgende dB-Werte in der jeweiligen Betriebsart nicht übersteigen:“. Die Tabelle: Tag 6:00 bis 19:00 Uhr, Abend 19:00 bis 22:00 Uhr, Nacht 22:00 bis 6:00 Uhr; Bauland-Wohngebiet 40, 35, 30 dB; Bauland gemischtes Baugebiet oder Baugebiete für Erholungs- und Tourismuseinrichtungen 45, 40, 35 dB; Bauland-Dorfgebiet oder Grünland-Kellerzone 50, 45, 40 dB. „Gegenüber Sondergebieten nach § 33 Abs. 3 Z 8 Bgld. RPG 2019, sind die dB-Werte für jene Art der Widmung als Bauland heranzuziehen, die dem im Sondergebiet festgelegten Verwendungszweck am nächsten kommt.“
* **§ 24c Abs 2** (`LBG40024057`): „Die im Abs. 1 festgelegten Grenzwerte dürfen überschritten werden, wenn der nach dem Stand der Technik an der Grundstücksgrenze ermittelte Basispegel um nicht mehr als 3 dB angehoben wird.“
* **§ 24c Abs 3** (`LBG40024057`): „Der C-bewertete Schalldruckpegel darf die Grenzwerte nach den Abs. 1 und 2 um höchstens 20 dB übersteigen.“
* **§ 24c Abs 5** (`LBG40024057`): „hat die Messung des A-bewerteten Schalldruckpegels bei Nennlast der Anlage zu erfolgen, bei Wärmepumpen hingegen unter typischen Betriebsbedingungen, möglichst nahe an der Nennlast.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 31. Dezember 2026 abgefragt (Volltext): Verwaltungsgerichtshof mit den Suchworten ‚Wärmepumpe
Heizungsanlagenverordnung Burgenland Lärm‘ (0 Treffer); Landesverwaltungsgerichte mit den Suchworten ‚Wärmepumpe
Schalldruckpegel Burgenland‘: die gezeigten Burgenland-Treffer führen das Baugesetz an, nicht diese Verordnung. Dieses
Modul trifft keine Rechtsprechungsaussage.

## Spannungen

* **‚Insbesondere‘.** **Art:** Ergänzung. **Wortlaut:** Die Werte beschreiben, wann eine unzumutbare Lärmbelästigung
  insbesondere nicht vorliegt. **Rechtsprechung:** keine gefunden. **Modell:** Eingehalten genügt; wer die Werte
  überschreitet, ist damit noch nicht unzumutbar laut (offen).
* **Zehn Prozent von Dezibel.** **Art:** Ergänzung. **Wortlaut:** § 35a Abs 6 des Gesetzes spricht von Überschreitung um
  nicht mehr als 10 Prozent, sagt aber nicht, wovon bei einem logarithmischen Maß. **Rechtsprechung:** keine gefunden.
  **Modell:** Bis 0,4 dB ist jede Lesart erfüllt, über einem Zehntel des dB-Werts keine; dazwischen offen.
* **C-Bewertung nach Abs 2.** **Art:** Ergänzung. **Wortlaut:** Abs 3 knüpft an die Grenzwerte nach Abs 1 und 2 an; wird
  Abs 2 genutzt, nennt die Verordnung keine Zahl. **Rechtsprechung:** keine gefunden. **Modell:** dann offen.

## Annahmen

* Die Messwerte sind die der Dauergeräusche an der Grundstücksgrenze im Freien, in Zehntel-dB.
* Zu den Uhrzeiten: 6 Uhr zählt zum Tag, 19 Uhr zum Abend, 22 Uhr zur Nacht.

## Befunde

* **Nachts im Wohngebiet 30 dB.** Zwischen 22 und 6 Uhr liegt der Wert im Bauland-Wohngebiet bei 30 dB, im Dorfgebiet bei
  40 dB (`nacht_wohngebiet`).
* **Überschreiten allein genügt nicht.** Die Verordnung sagt nur, wann es jedenfalls nicht unzumutbar ist; das Ergebnis ist
  nie ein festes Ja zur Unzumutbarkeit (`nie_unzumutbar_allein`).

## Nicht modelliert

* § 24c Abs 4: Berücksichtigung des Stands der Technik bei der Bewertung der Einhaltung.
* Wie der Basispegel ermittelt wird, wann ein Geräusch dauerhaft ist, und welches Sondergebiet welcher Widmung nahe kommt.
* Die Toleranz des § 35a Abs 6 setzt neben der Grenze den Nachweis voraus; das Zusammenspiel rechnet `AustrianLawLean.BgldHKG.Laerm`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 24c Bgld. Heizungs- und Klimaanlagenverordnung 2019 (Lärmwerte für Wärmepumpen und Klimaanlagen) | `nacht_wohngebiet`, `uhrzeiten_grenzen`, `nie_unzumutbar_allein`, `toleranz_grenzen`

namespace AustrianLawLean.BgldHKV.Laerm

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag des § 24c (LGBl. Nr. 73/2021). -/
def inkraft : Datum := ⟨2021, 10, 13⟩

/-- Die drei Widmungsgruppen der Tabelle des § 24c Abs 1. -/
inductive Bauland where
  | wohngebiet
  | gemischtOderTourismus
  | dorfOderKellerzone
  deriving DecidableEq, Repr

/-- Widmung des Nachbargrundstücks. Ein Sondergebiet nimmt die Baulandart, die seinem Zweck am nächsten kommt; Verkehrsflächen
und andere Widmungen nennt die Tabelle nicht. -/
inductive Nachbar where
  | bauland (art : Bauland)
  | sondergebiet (amNaechsten : Bauland)
  | verkehrsflaeche
  | andere
  deriving DecidableEq, Repr

/-- Die drei Betriebszeiten der Tabelle. -/
inductive Zeitraum where
  | tag
  | abend
  | nacht
  deriving DecidableEq, Repr

/-- Zeitraum zur Uhrzeit in Minuten seit Mitternacht (0 bis 1439): Tag von 6 bis 19 Uhr, Abend von 19 bis 22 Uhr, Nacht sonst.
`none` für eine unmögliche Uhrzeit. -/
def zeitraum (minute : Nat) : Option Zeitraum :=
  if 1440 ≤ minute then none
  else if 360 ≤ minute ∧ minute < 1140 then some .tag
  else if 1140 ≤ minute ∧ minute < 1320 then some .abend
  else some .nacht

/-- Die Werte der Tabelle des § 24c Abs 1 in Zehntel-dB. -/
def tabelleZehntel : Bauland → Zeitraum → Nat
  | .wohngebiet, .tag => 400
  | .wohngebiet, .abend => 350
  | .wohngebiet, .nacht => 300
  | .gemischtOderTourismus, .tag => 450
  | .gemischtOderTourismus, .abend => 400
  | .gemischtOderTourismus, .nacht => 350
  | .dorfOderKellerzone, .tag => 500
  | .dorfOderKellerzone, .abend => 450
  | .dorfOderKellerzone, .nacht => 400

/-- § 24c Abs 1: Grenzwert in Zehntel-dB zum Nachbargrundstück und zur Uhrzeit; `none`, wo die Tabelle nichts nennt (Verkehrsfläche,
andere Widmung, unmögliche Uhrzeit).
@key 20001228/p24c/abs1/satz2
@key 20001228/p24c/abs1/satz3
@key 20001228/p24c/abs1/satz4 -/
def grenzwertZehntel (n : Nachbar) (minute : Nat) : Option Nat :=
  (zeitraum minute).bind fun z =>
    match n with
    | .bauland a => some (tabelleZehntel a z)
    | .sondergebiet a => some (tabelleZehntel a z)
    | .verkehrsflaeche => none
    | .andere => none

/-- Gemessene Werte: A-bewerteter Pegel, Anhebung des Basispegels durch die Anlage und C-bewerteter Pegel, je in Zehntel-dB.
`none`: nicht ermittelt. -/
structure Messung where
  aZehntel : Nat
  basispegelAnhebungZehntel : Option Nat
  cZehntel : Option Nat
  deriving DecidableEq, Repr

/-- § 24c Abs 2: Überschreiten der Werte ist zulässig, wenn der Basispegel um nicht mehr als 3 dB angehoben wird. Ohne
Ermittlung offen.
@key 20001228/p24c/abs2 -/
def basispegelZulaessig (m : Messung) : Wertung :=
  match m.basispegelAnhebungZehntel with
  | none => .offen
  | some a => Wertung.ofBool (decide (a ≤ 30))

/-- § 24c Abs 1 und 2: A-bewerteter Pegel im Rahmen. -/
def aEingehalten (grenze : Nat) (m : Messung) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (m.aZehntel ≤ grenze))) (basispegelZulaessig m)

/-- § 24c Abs 3: Der C-bewertete Pegel darf die Grenzwerte nach Abs 1 und 2 um höchstens 20 dB übersteigen. Ohne C-Messung
offen; liegt der A-Pegel über der Tabelle und ist Abs 2 erfüllt oder ungeklärt, nennt die Verordnung dafür keine Zahl (offen).
@key 20001228/p24c/abs3 -/
def cEingehalten (grenze : Nat) (m : Messung) : Wertung :=
  match m.cZehntel with
  | none => .offen
  | some c =>
    if c ≤ grenze + 200 then .ja
    else if m.aZehntel ≤ grenze then .nein
    else if basispegelZulaessig m = .nein then .nein
    else .offen

/-- § 24c Abs 1 bis 3: Sind die Werte der Verordnung eingehalten? `none` vor dem 13. Oktober 2021 und wo die Tabelle nichts nennt. -/
def anforderungenEingehalten (tag : Datum) (n : Nachbar) (minute : Nat) (m : Messung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else (grenzwertZehntel n minute).map fun g => Wertung.und (aEingehalten g m) (cEingehalten g m)

/-- § 24c Abs 1: Liegt eine unzumutbare Lärmbelästigung vor? Sind die Werte eingehalten, nein; sonst offen, weil die Werte
nur sagen, wann sie insbesondere nicht vorliegt.
@key 20001228/p24c/abs1/satz1 -/
def unzumutbar (tag : Datum) (n : Nachbar) (minute : Nat) (m : Messung) : Option Wertung :=
  (anforderungenEingehalten tag n minute m).map fun e => if e = .ja then .nein else .offen

/-- § 35a Abs 6 Satz 1 und 2 des Gesetzes: Liegt die Überschreitung bei höchstens 10 Prozent der Lärmanforderung? Ohne
Vorgabe, wovon die Prozente zu rechnen sind: bis 0,4 dB ja, über einem Zehntel des dB-Werts nein, dazwischen offen.
@key 20001217/p35a@LBG40023976/abs6/satz1 -/
def toleranzGesetz (grenze gemessen : Nat) : Wertung :=
  if gemessen ≤ grenze + 4 then .ja
  else if grenze + grenze / 10 < gemessen then .nein
  else .offen

/-- Art der Messung nach § 24c Abs 5. -/
inductive Messlast where
  | nennlast
  | typischNahNennlast
  deriving DecidableEq, Repr

/-- § 24c Abs 5: bei Nennlast, bei Wärmepumpen unter typischen Betriebsbedingungen möglichst nahe an der Nennlast.
@key 20001228/p24c/abs5
@nicht-modelliert 20001228/p24c/abs4: Berücksichtigung des Stands der Technik bei der Bewertung, ohne eigene Schwelle. -/
def messlast (waermepumpe : Bool) : Messlast :=
  if waermepumpe then .typischNahNennlast else .nennlast

/-- Nachts, 23 Uhr: 30 dB im Wohngebiet, 40 dB im Dorfgebiet. -/
theorem nacht_wohngebiet :
    grenzwertZehntel (.bauland .wohngebiet) 1380 = some 300 ∧
    grenzwertZehntel (.bauland .dorfOderKellerzone) 1380 = some 400 := by decide

/-- Die Uhrzeitgrenzen beidseitig. -/
theorem uhrzeiten_grenzen :
    zeitraum 359 = some .nacht ∧ zeitraum 360 = some .tag ∧ zeitraum 1139 = some .tag ∧ zeitraum 1140 = some .abend ∧
    zeitraum 1319 = some .abend ∧ zeitraum 1320 = some .nacht ∧ zeitraum 1439 = some .nacht ∧ zeitraum 1440 = none := by decide

/-- Die Unzumutbarkeit steht aus den Werten allein nie fest. -/
theorem nie_unzumutbar_allein (tag : Datum) (n : Nachbar) (minute : Nat) (m : Messung) :
    unzumutbar tag n minute m ≠ some .ja := by
  unfold unzumutbar
  cases anforderungenEingehalten tag n minute m with
  | none => simp
  | some e => cases e <;> simp

/-- Bei 30 dB: bis 30,4 dB ja, ab 30,5 dB offen, bis 33,0 dB offen, ab 33,1 dB nein. -/
theorem toleranz_grenzen :
    toleranzGesetz 300 304 = .ja ∧ toleranzGesetz 300 305 = .offen ∧ toleranzGesetz 300 330 = .offen ∧
    toleranzGesetz 300 331 = .nein := by decide

example : tabelleZehntel .wohngebiet .tag = 400 ∧ tabelleZehntel .wohngebiet .abend = 350 := by decide
example : tabelleZehntel .gemischtOderTourismus .tag = 450 ∧ tabelleZehntel .gemischtOderTourismus .abend = 400 ∧
    tabelleZehntel .gemischtOderTourismus .nacht = 350 := by decide
example : tabelleZehntel .dorfOderKellerzone .tag = 500 ∧ tabelleZehntel .dorfOderKellerzone .abend = 450 := by decide
example : grenzwertZehntel (.sondergebiet .gemischtOderTourismus) 720 = some 450 := by decide
example : grenzwertZehntel .verkehrsflaeche 720 = none := by decide
example : grenzwertZehntel .andere 720 = none := by decide
example : grenzwertZehntel (.bauland .wohngebiet) 1440 = none := by decide
example : basispegelZulaessig ⟨350, some 30, none⟩ = .ja ∧ basispegelZulaessig ⟨350, some 31, none⟩ = .nein ∧
    basispegelZulaessig ⟨350, none, none⟩ = .offen := by decide
example : unzumutbar ⟨2027, 1, 15⟩ (.bauland .wohngebiet) 1380 ⟨300, none, some 500⟩ = some .nein := by decide
example : unzumutbar ⟨2027, 1, 15⟩ (.bauland .wohngebiet) 1380 ⟨301, none, some 500⟩ = some .offen := by decide
example : anforderungenEingehalten ⟨2027, 1, 15⟩ (.bauland .wohngebiet) 1380 ⟨301, some 31, some 500⟩ = some .nein := by decide
example : anforderungenEingehalten ⟨2027, 1, 15⟩ (.bauland .wohngebiet) 1380 ⟨300, some 31, some 500⟩ = some .ja := by decide
example : anforderungenEingehalten ⟨2027, 1, 15⟩ (.bauland .wohngebiet) 1380 ⟨300, some 31, some 501⟩ = some .nein := by decide
example : cEingehalten 300 ⟨310, some 30, some 501⟩ = .offen ∧ cEingehalten 300 ⟨310, some 30, some 500⟩ = .ja := by decide
example : cEingehalten 300 ⟨310, some 31, some 501⟩ = .nein ∧ cEingehalten 300 ⟨310, none, some 501⟩ = .offen
    ∧ cEingehalten 300 ⟨300, none, none⟩ = .offen := by decide
/-- A-Pegel genau am Tabellenwert, C-Pegel zu hoch: nicht eingehalten, auch ohne Angabe zum Basispegel. -/
example : cEingehalten 300 ⟨300, none, some 501⟩ = .nein := by decide
example : aEingehalten 300 ⟨310, some 30, none⟩ = .ja ∧ aEingehalten 300 ⟨310, none, none⟩ = .offen := by decide
example : anforderungenEingehalten ⟨2021, 10, 12⟩ (.bauland .wohngebiet) 1380 ⟨200, none, some 300⟩ = none := by decide
example : anforderungenEingehalten ⟨2021, 10, 13⟩ (.bauland .wohngebiet) 1380 ⟨200, none, some 300⟩ = some .ja := by decide
example : messlast true = .typischNahNennlast ∧ messlast false = .nennlast := by decide

end AustrianLawLean.BgldHKV.Laerm
