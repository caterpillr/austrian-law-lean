import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: Begriffe mit Zahlen (§ 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Fassung am 31. Dezember 2026 (Gesetzesnummer 20000726). § 2 (`LOO40026489`, seit
28. November 2025); Vorfassung `LOO40022287` (1. September 2021 bis 27. November 2025). Die noch ältere Fassung (2013 bis 2021)
ist nicht gelesen.

Zitate (wörtlich):
* **§ 2 Z 8 lit a:** „Übermauerungen bis höchstens 1,20 m über der Rohdeckenoberkante“; **Schluss:** „ein Dachraum ist in die
  Gesamtgeschoßzahl nicht einzurechnen“.
* **§ 2 Z 14 Satz 2:** „Gebäudeabschnitte, die zueinander bis einschließlich der halben Geschoßhöhe versetzt sind, gelten als ein
  Geschoß“.
* **§ 2 Z 15:** „eine Renovierung, bei der mehr als 25 % der Oberfläche der Gebäudehülle einer Renovierung unterzogen werden, es sei
  denn die Gesamtkosten der Renovierung der Gebäudehülle und der gebäudetechnischen Systeme betragen weniger als 25 % des
  Gebäudewerts“.
* **§ 2 Z 18:** „ein Gebäude mit höchstens einem Geschoß über dem Erdboden und einer Traufenhöhe bis zu 3 m über dem
  Erdgeschoßfußboden“.
* **§ 2 Z 22 lit a:** „bis zu einer Anzahl von höchstens 30 Stellplätzen“; **lit b:** „ausschließlich an Werktagen in der Zeit von
  6:00 Uhr bis 19:00 Uhr betrieben werden, bis zu einer Anzahl von höchstens zehn Stellplätzen“.

## Geltungsbereich

Vorausgesetzt ist, dass für das Vorhaben auch die Oö. Bauordnung 1994 gilt (§ 1 Abs 3).

## Geltungsbeginn

§ 2 gilt in der geltenden Fassung seit 28. November 2025 (LGBl. Nr. 84/2025). Die Änderung, soweit sie mit der Vorfassung verglichen
wurde, betrifft Z 22: die Ausnahme für Stellplätze von Betrieben (lit b) ist neu. Die Funktionen mit Stichtag antworten vor dem
1. September 2021 mit `none`. Ob die Übergangsregel der Novelle 2025 anhängige Verfahren beim alten Recht lässt, ist nicht gelesen.

## Annahmen und Lesarten

1. Längen und Höhen in cm, Flächen in m², Beträge in ganzen Cent.
2. **Z 14.** „Geschoßhöhe“ ist eine Eingabe; die Grenze „bis einschließlich der halben Geschoßhöhe“ wird als `2 · Versatz ≤ Höhe`
   gerechnet.
3. **Z 15.** „mehr als 25 %“ ist strikt (genau 25 % ist keine größere Renovierung), „weniger als 25 %“ ebenfalls (genau 25 % Kosten
   schließen die größere Renovierung nicht aus).
4. **Z 22.** Die Aufzählung der lit a bis d sagt nur, was „nicht“ dazu zählt. Über der Zahl ist offen, ob die Einwirkung schädlich ist
   (Ergebnis `offen`, kein „ja“).
5. **Z 8 lit b.** Ob die Öffnungen Voraussetzung des Dachraums sind (ein Raum ohne Fenster wäre keiner) oder nur sagen, was er
   haben darf (Z 7 spricht vom ausgebauten und nicht ausgebauten Dachraum), lässt der Wortlaut offen: ohne Öffnungen `none`.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach ‚Bautechnikgesetz Einfriedung‘ (VwGH: 19 Treffer, die zehn jüngsten gelesen) und ‚Bautechnikgesetz‘ (LVwG
Oberösterreich: 5 Treffer, alle gelesen) gesucht. Die Normensuche zu § 2 ist **nicht** durchgeführt. LVwG-551309/7 (18. Oktober 2018) wendet
die Begriffsbestimmung ‚Gebäude‘ (§ 2 Z 12) an, die hier nicht modelliert ist. Keine Entscheidung ist im Modell verwertet.

## Befunde

* Ein Betrieb darf tagsüber an Werktagen bis zu zehn Stellplätze haben, ohne dass deren Immissionen als schädliche Umwelteinwirkung
  zählen. Diese Ausnahme gilt erst seit 28. November 2025 (`betrieb_ausnahme_neu`).

## Nicht modelliert

* Z 1 bis 6, 9 bis 13, 16, 17, 19 bis 21 und 23 bis 32 (beschreibende Begriffe ohne Zahl oder Fristen; Z 27 Traufe: Messregel).
* Der Bebauungsplan und das Mansarddach sind nur als Ausschluss der Z 8 modelliert.
* Z 22 lit c und d (Kinderlärm, Alarmierung). Z 18: ob ein angebautes Gebäude Nebengebäude oder Zubau ist; dass es überhaupt ein
  Gebäude ist, ist Voraussetzung.
* § 88 Abs 5: In Flächenwidmungs- und Bebauungsplänen, die am 1. Juli 2013 schon galten, gelten für geänderte oder beseitigte
  Begriffe die früheren Begriffsbestimmungen.

## Stellen ohne Modell

@nicht-modelliert 20000726/p2/t1: Einleitungssatz
@nicht-modelliert 20000726/p2/z1: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z2: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z3: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z4: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z5: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z6: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z7: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z9: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z10: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z11: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z12: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z13: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z16: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z17: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z17a: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z19: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z20: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z21: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z23: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z24: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z25: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z26: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z27: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z28: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z29: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/z30: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z31: Begriffsbestimmung für Vorschriften außerhalb dieses Pakets, noch nicht modelliert
@nicht-modelliert 20000726/p2/z32: Begriffsbestimmung aus Tatbestandsmerkmalen; wo ein modellierter Paragraph den Begriff braucht, ist er eine Eingabe
@nicht-modelliert 20000726/p2/s1: Fundstellen der Novellen (Anmerkung)
-/

-- Modultabelle: Oö. BauTG § 2 (Dachraum, Geschoßversatz, größere Renovierung, Nebengebäude, Stellplatz-Immissionen) | `betrieb_ausnahme_neu`, `renovierung_kostenausnahme`, `geschossversatz_genau`

namespace AustrianLawLean.OoeBauTG.Begriffe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab hier sind § 2 Z 8, 14, 15, 18 und 22 lit a in der gelesenen Fassung modelliert. -/
def fassungBeginn : Datum := ⟨2021, 9, 1⟩

/-- Die Ausnahme für Stellplätze von Betrieben (Z 22 lit b) seit dieser Fassung. -/
def beginnBetriebsausnahme : Datum := ⟨2025, 11, 28⟩

/-- Ist ein Raum über dem obersten oberirdischen Geschoß ein Dachraum (§ 2 Z 8)? `uebermauerungCm` über der Rohdeckenoberkante,
    `ueberOberstemGeschossUmschlossen`: ein von Dachschrägen und Giebelwänden umschlossener Raum über dem obersten
    oberirdischen Geschoß; `oeffnungen`: Fenster oder Türen in Giebelwänden, Gaupen oder Dachflächenfenstern. Bei Mansarddach oder abweichendem
    Bebauungsplan sagt die Ziffer nichts (`none`). Ein sonst passender Raum ohne Öffnungen ist offen (`none`, Annahme 5).
    @key 20000726/p2/z8 -/
def istDachraum (stichtag : Datum) (mansarddach bebauungsplanAbweichend ueberOberstemGeschossUmschlossen : Bool)
    (uebermauerungCm : Nat) (oeffnungen : Bool) : Option Bool :=
  if stichtag.lt fassungBeginn || mansarddach || bebauungsplanAbweichend then none
  else if !(ueberOberstemGeschossUmschlossen && decide (uebermauerungCm ≤ 120)) then some false
  else if oeffnungen then some true
  else none

/-- Zwei versetzte Gebäudeabschnitte gelten als ein Geschoß, wenn der Versatz höchstens die halbe Geschoßhöhe ist (§ 2 Z 14 Satz 2).
    @key 20000726/p2/z14 -/
def versetzteAlsEines (versatzCm geschosshoeheCm : Nat) : Bool :=
  decide (2 * versatzCm ≤ geschosshoeheCm)

/-- Größere Renovierung (§ 2 Z 15): mehr als ein Viertel der Gebäudehülle, außer die Gesamtkosten (Hülle und Technik) liegen unter
    einem Viertel des Gebäudewerts ohne Grundstück.
    @key 20000726/p2/z15 -/
def groessereRenovierung (stichtag : Datum) (renoviertQm huelleQm kostenCent gebaeudewertCent : Nat) : Option Bool :=
  if stichtag.lt fassungBeginn || huelleQm == 0 || huelleQm < renoviertQm then none
  else some (decide (huelleQm < 4 * renoviertQm) && !decide (4 * kostenCent < gebaeudewertCent))

/-- Nebengebäude (§ 2 Z 18): höchstens ein Geschoß über dem Erdboden, Traufenhöhe bis 3 m über dem Erdgeschoßfußboden,
    untergeordnete Bedeutung (Wertung), nicht zu Wohnzwecken.
    @key 20000726/p2/z18 -/
def nebengebaeude (geschosseOberirdisch traufeCm : Nat) (untergeordnet : Wertung) (wohnzwecke : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (geschosseOberirdisch ≤ 1) && decide (traufeCm ≤ 300) && !wohnzwecke)) untergeordnet

/-- Wessen Stellplätze (§ 2 Z 22 lit a und b). -/
inductive Stellplatzhalter where
  /-- Wohngebäude, Schule, Kinderbetreuungseinrichtung oder Einsatzorganisation (lit a). -/
  | wohnenSchuleKinderEinsatz
  /-- Betrieb; `nurWerktags6bis19`: ausschließlich an Werktagen von 6 bis 19 Uhr betrieben (lit b). -/
  | betrieb (nurWerktags6bis19 : Bool)
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Sind die Immissionen dieser Stellplätze schädliche Umwelteinwirkungen? `nein` heißt: die Ziffer nimmt sie aus; sonst sagt sie
    dazu nichts (`offen`). Nie `ja`.
    @key 20000726/p2/z22 -/
def schaedlicheImmissionen (stichtag : Datum) (halter : Stellplatzhalter) (anzahl : Nat) : Wertung :=
  if stichtag.lt fassungBeginn then .offen
  else match halter with
    | .wohnenSchuleKinderEinsatz => if anzahl ≤ 30 then .nein else .offen
    | .betrieb tags =>
      if tags && decide (anzahl ≤ 10) && !stichtag.lt beginnBetriebsausnahme then .nein else .offen
    | .sonstige => .offen

/-! ## Sätze und Beispiele -/

/-- Die Zählung der Stellplätze nach lit a und b schließt nur aus, nie ein. -/
theorem immissionen_nie_ja (s : Datum) (h : Stellplatzhalter) (n : Nat) : schaedlicheImmissionen s h n ≠ .ja := by
  unfold schaedlicheImmissionen
  split
  · simp
  · cases h <;> dsimp only <;> (try split) <;> simp

/-- Befund: Die Betriebsausnahme (zehn Stellplätze, werktags 6 bis 19 Uhr) gilt erst ab 28. November 2025. -/
theorem betrieb_ausnahme_neu :
    schaedlicheImmissionen ⟨2025, 11, 27⟩ (.betrieb true) 10 = .offen ∧
    schaedlicheImmissionen ⟨2025, 11, 28⟩ (.betrieb true) 10 = .nein ∧
    schaedlicheImmissionen ⟨2025, 11, 28⟩ (.betrieb true) 11 = .offen ∧
    schaedlicheImmissionen ⟨2025, 11, 28⟩ (.betrieb false) 10 = .offen := by decide

/-- Für Wohnen, Schulen, Kinderbetreuung und Einsatzorganisationen: genau bis 30 Stellplätze. -/
theorem wohnen_bis_dreissig (s : Datum) (n : Nat) (h : s.lt fassungBeginn = false) :
    schaedlicheImmissionen s .wohnenSchuleKinderEinsatz n = .nein ↔ n ≤ 30 := by
  unfold schaedlicheImmissionen
  rw [h]
  by_cases h30 : n ≤ 30 <;> simp [h30]

example : schaedlicheImmissionen ⟨2026, 1, 1⟩ .wohnenSchuleKinderEinsatz 30 = .nein ∧
    schaedlicheImmissionen ⟨2026, 1, 1⟩ .wohnenSchuleKinderEinsatz 31 = .offen ∧
    schaedlicheImmissionen ⟨2021, 8, 31⟩ .wohnenSchuleKinderEinsatz 1 = .offen ∧
    schaedlicheImmissionen ⟨2026, 1, 1⟩ .sonstige 1 = .offen := by decide

/-- Versatz bis einschließlich der halben Geschoßhöhe: ein Geschoß, ein Zentimeter mehr: zwei. -/
theorem geschossversatz_genau (h : Nat) :
    versetzteAlsEines h (2 * h) = true ∧ versetzteAlsEines (h + 1) (2 * h) = false := by
  unfold versetzteAlsEines
  constructor <;> simp <;> omega

example : versetzteAlsEines 150 300 = true ∧ versetzteAlsEines 151 300 = false := by decide

/-- Befund: Liegen die Kosten unter einem Viertel des Gebäudewerts, ist es keine größere Renovierung, auch bei ganzer Hülle. -/
theorem renovierung_kostenausnahme (s : Datum) (r H k w : Nat) (hs : s.lt fassungBeginn = false) (hH : H ≠ 0) (hr : r ≤ H)
    (hk : 4 * k < w) : groessereRenovierung s r H k w = some false := by
  unfold groessereRenovierung
  have h1 : ¬ H < r := by omega
  simp [hs, hH, h1, hk]

example : groessereRenovierung ⟨2026, 1, 1⟩ 100 100 24_999_99 100_000_00 = some false ∧
    groessereRenovierung ⟨2026, 1, 1⟩ 100 100 25_000_00 100_000_00 = some true ∧
    groessereRenovierung ⟨2026, 1, 1⟩ 25 100 90_000_00 100_000_00 = some false ∧
    groessereRenovierung ⟨2026, 1, 1⟩ 26 100 90_000_00 100_000_00 = some true ∧
    groessereRenovierung ⟨2026, 1, 1⟩ 101 100 90_000_00 100_000_00 = none ∧
    groessereRenovierung ⟨2026, 1, 1⟩ 0 0 0 1 = none ∧
    groessereRenovierung ⟨2021, 8, 31⟩ 50 100 90_000_00 100_000_00 = none := by decide

/-- Nichtleerheit der allgemeinen Sätze. -/
example : groessereRenovierung ⟨2026, 1, 1⟩ 80 100 1 100 = some false :=
  renovierung_kostenausnahme _ _ _ _ _ (by decide) (by decide) (by decide) (by decide)

example : istDachraum ⟨2026, 1, 1⟩ false false true 120 true = some true ∧
    istDachraum ⟨2026, 1, 1⟩ false false true 121 true = some false ∧
    istDachraum ⟨2026, 1, 1⟩ false false true 100 false = none ∧
    istDachraum ⟨2026, 1, 1⟩ false false false 100 true = some false ∧
    istDachraum ⟨2026, 1, 1⟩ true false true 100 true = none ∧
    istDachraum ⟨2026, 1, 1⟩ false true true 100 true = none := by decide

example : nebengebaeude 1 300 .ja false = .ja ∧ nebengebaeude 1 301 .ja false = .nein ∧
    nebengebaeude 2 250 .ja false = .nein ∧ nebengebaeude 1 250 .ja true = .nein ∧
    nebengebaeude 1 250 .offen false = .offen ∧ nebengebaeude 1 250 .nein false = .nein := by decide

end AustrianLawLean.OoeBauTG.Begriffe
