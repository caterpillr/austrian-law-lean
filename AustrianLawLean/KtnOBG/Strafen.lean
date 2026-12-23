import AustrianLawLean.Ortsbild.Verjaehrung
import AustrianLawLean.KtnOBG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Ortsbildpflegegesetz 1990 (K-OBG): Strafen und Verjährung (§ 15)

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000128, abgerufen am 16. Dezember 2026; § 15 `LKT40009806`, Anlage
(Übergangsbestimmungen) `LKT12001618`.

Zitate:
* **§ 15 Abs 1:** „Eine Verwaltungsübertretung begeht, wer a) die Bestimmungen des § 4 Abs. 1 übertritt; b) bewilligungspflichtige
  Maßnahmen gemäß § 6 Abs. 1 ohne Bewilligung oder abweichend von dieser errichtet oder ändert; c) gemäß § 6 Abs. 1 bewilligte
  Anlagen nach Ablauf der Berechtigungsdauer nicht beseitigt;“
* **§ 15 Abs 2:** „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu
  5.500 Euro zu bestrafen.“
* **§ 15 Abs 3:** „Eine Übertretung des § 14 Abs. 3 liegt nicht vor, wenn sich ein zur Auskunft Verpflichteter der Auskunft
  entschlägt, um sich nicht selbst zu beschuldigen oder nahe Angehörige der Gefahr einer Verfolgung auszusetzen.“
* **§ 15 Abs 4:** „Bildet die unzulässige Herstellung einer Anlage oder die unzulässige Durchführung einer sonstigen Maßnahme
  den Gegenstand einer Verwaltungsübertretung, so endet das strafbare Verhalten erst mit der Beseitigung der Anlage bzw. der
  Behebung der Maßnahme oder mit der Rechtskraft der nachträglich erteilten Bewilligung.“
* **Anlage, Art II Abs 4 LGBl. Nr. 11/2014:** „Auf vor dem Zeitpunkt des Inkrafttretens dieses Gesetzes verwirklichte
  Straftatbestände nach § 15 Abs. 1 lit. b für das Aufstellen von nicht ortsfesten Plakatständern bleiben die bisher geltenden
  Bestimmungen weiterhin anwendbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltungsbeginn:** wie `KtnOBG.Bewilligung.geltungsbeginn` (1. April 2014). Maßgeblich ist der Tag, an dem das Verhalten
endet, bei andauerndem Verhalten der Tag des Erkenntnisses; davor `none`.

**Lesart:** Art II Abs 4 LGBl. Nr. 11/2014 zeigt, dass das Aufstellen nicht ortsfester Plakatständer vor der Novelle unter
lit b fiel (es brauchte eine Bewilligung). Seit der Novelle steht es in lit i (Anzeige). Die Novelle gilt seit dem 1. April
2014 (Monatserster nach der Kundmachung am 11. März 2014).

## Rechtsprechung

Abgefragt am 22. 12. 2026 (`OrtsbildpflegeG Krnt 1990 §15`: `Vwgh` 1, `Lvwg` 3 Treffer).

* LVwG Kärnten 5. 1. 2016, KLVwG-2706/4/2015, ECLI:AT:LVWGKA:2016:KLVwG.2706.4.2015: Nicht fahrbereite Fahrzeuge sind auch dann
  »Abfall«, wenn sie nur mit einem objektiv unwirtschaftlichen Aufwand wieder fahrbereit gemacht – also nicht durch Behebung
  eines möglicherweise nur geringen Defekts – oder einzelne Teile davon für andere Fahrzeuge verwendet werden können; auf die subjektive Absicht des Inhabers kommt es nicht an (**Rechtsprechung**,
  `fahrzeugAbfall`).
* VwGH 20. 10. 2009, 2008/05/0078, ECLI:AT:VWGH:2009:2008050078.X01: Die Errichtung einer bewilligungspflichtigen Werbeanlage
  ohne Bewilligung ist ein Begehungsdelikt; Tatort ist der Aufstellungsort.

## Befunde

* **Das erste Ende zählt** (ausgewiesen, `spaeteres_ende_ohne_wirkung`): In Kärnten beendet die Beseitigung *oder* die Rechtskraft der
  nachträglichen Bewilligung das Verhalten; was danach noch geschieht, verschiebt den Beginn der Verjährung nicht. Salzburg
  (§ 37 Abs 3) nennt nur die Beseitigung.
* **Unzulässige Herstellung oder Durchführung verjährt ohne Beseitigung und ohne Bewilligung nicht** (ausgewiesen, `ohne_ende_nie_verjaehrt`)
  (nur diese Übertretungen, § 15 Abs 4).

## Nicht modelliert

* Der Ortsbereich (§ 3 Abs 1) ist bei allen Verstößen vorausgesetzt und wird hier nicht geprüft.
* § 15 Abs 1 lit d bis h als Tatsachen; § 14 (Zutritt, Auskunft).
* Verschulden, Bemessung, Ersatzfreiheitsstrafe (VStG). § 15 Abs 4 betrifft nur die unzulässige Herstellung oder Durchführung;
  für die übrigen Übertretungen (etwa Zuwiderhandlung gegen Auskunftspflichten) gilt das Ende des Verhaltens nach VStG, das der
  Aufrufer angibt.
* Die früheren Fassungen des § 15 (Art IV der Kundmachung LGBl. Nr. 32/1990: zwei Monate Frist für alte Verunstaltungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Kärntner Ortsbildpflegegesetz 1990 | `spaeteres_ende_ohne_wirkung`, `ohne_ende_nie_verjaehrt`, `KtnOBG.Strafen.fahrzeugAbfall`

namespace AustrianLawLean.KtnOBG.Strafen

open AustrianLawLean.Ortsbild.Verjaehrung
open AustrianLawLean.KtnOBG.Bewilligung
open AustrianLawLean.VStG.Verjaehrung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung

/-- Die neun Verstöße des § 15 Abs 1 lit a bis i. -/
inductive Verstoss where
  | verunstaltung
  | ohneBewilligung
  | nichtBeseitigtNachAblauf
  | ankuendigungNichtBeseitigt
  | geschaeftsbezeichnung
  | abweichendVonAnzeige
  | verordnung
  | auskunftZutritt
  | plakatstaender
  deriving DecidableEq, Repr

/-- § 15 Abs 2: Höchststrafe in Euro, für jeden Verstoß gleich. `none`: vor dem Geltungsbeginn. -/
def geldstrafeBis (tatTag : Datum) : Option Nat := geltend tatTag 5500

/-- § 15 Abs 1 lit b und i mit Art II Abs 4 LGBl. Nr. 11/2014: Unter welchen Buchstaben fällt das Aufstellen eines nicht
ortsfesten Plakatständers ohne Anzeige bzw. (vor der Novelle) ohne Bewilligung? `tatTag`: Tag des Aufstellens. -/
def plakatstaenderTatbestand (tatTag : Datum) : Verstoss :=
  if tatTag.toTag < geltungsbeginn.toTag then .ohneBewilligung else .plakatstaender

/-- § 15 Abs 3: Die Entschlagung der Auskunft, um sich nicht selbst zu beschuldigen oder Angehörige nicht zu gefährden, ist
keine Übertretung des § 14 Abs 3. Für andere Gründe sagt diese Bestimmung nichts: `offen`. `none`: vor dem Geltungsbeginn. -/
def auskunftVerweigertStrafbar (tatTag : Datum) (umSelbstbelastungOderAngehoerige : Bool) : Option Wertung :=
  geltend tatTag (if umSelbstbelastungOderAngehoerige then .nein else .offen)

/-- § 15 Abs 4: Der Tag, an dem das strafbare Verhalten endet: der frühere von Beseitigung (Behebung) und Rechtskraft der
nachträglichen Bewilligung; `none`: weder noch. Hilfsdefinition ohne Zeitprüfung. -/
def verhaltenEnde (beseitigtAm bewilligtRechtskraeftigAm : Option Datum) : Option Datum :=
  match beseitigtAm, bewilligtRechtskraeftigAm with
  | some a, some b => some (if a.toTag ≤ b.toTag then a else b)
  | some a, none => some a
  | none, some b => some b
  | none, none => none

/-- § 15 Abs 4 mit § 31 VStG: Verjährung bei unzulässiger Herstellung oder Durchführung. `none`: das Verhalten endete (oder,
wenn es andauert, das Erkenntnis wurde erlassen) vor dem Geltungsbeginn. -/
def pruefeVerjaehrung (kalender : Option Kalender) (beseitigtAm bewilligtAm : Option Datum) (nichtEingerechnet : Nat)
    (handlungen : List Tag) (erlassen : Tag) : Option Ergebnis :=
  let ende := verhaltenEnde beseitigtAm bewilligtAm
  if (match ende with | some e => e.toTag | none => erlassen) < geltungsbeginn.toTag then none
  else some (pruefeDauer kalender ende nichtEingerechnet handlungen erlassen)

/-- Ausgewiesen (folgt aus der Definition). **Weder beseitigt noch bewilligt:** Es gibt keine Verjährung, gleich wie viel Zeit
vergeht. -/
theorem ohne_ende_nie_verjaehrt (kal : Option Kalender) (n : Nat) (hs : List Tag) (erlassen : Tag) (a : Ausgang) :
    pruefeVerjaehrung kal none none n hs erlassen ≠ some (.geprueft a) := by
  simp only [pruefeVerjaehrung, verhaltenEnde]
  by_cases hg : erlassen < geltungsbeginn.toTag
  · simp [hg]
  · simp only [hg, ↓reduceIte]
    exact fun h => solange_dauert_nie_verjaehrt kal n hs erlassen a (Option.some.inj h)

/-- Ausgewiesen (folgt aus der Definition). **Was später kommt, ändert nichts:** Ist die Anlage beseitigt und wird sie erst am
selben Tag oder später nachträglich bewilligt (oder umgekehrt erst bewilligt, dann beseitigt), läuft die Verjährung vom
früheren Ereignis an wie ohne das spätere. -/
theorem spaeteres_ende_ohne_wirkung (a b : Datum) (hab : a.toTag ≤ b.toTag) (kal : Option Kalender) (n : Nat)
    (hs : List Tag) (erlassen : Tag) :
    pruefeVerjaehrung kal (some a) (some b) n hs erlassen = pruefeVerjaehrung kal (some a) none n hs erlassen ∧
    (b.toTag ≠ a.toTag →
      pruefeVerjaehrung kal (some b) (some a) n hs erlassen = pruefeVerjaehrung kal none (some a) n hs erlassen) := by
  constructor
  · simp [pruefeVerjaehrung, verhaltenEnde, hab] <;> rfl
  · intro hne
    have h : ¬ b.toTag ≤ a.toTag := fun h => hne (Nat.le_antisymm h hab)
    simp [pruefeVerjaehrung, verhaltenEnde, h] <;> rfl

/-- LVwG Kärnten KLVwG-2706/4/2015 ohne Zeitprüfung (Hilfsdefinition). -/
def fahrzeugInhalt (fahrbereit : Bool) (nurNochUnwirtschaftlichOderTeile : Wertung) : Wertung :=
  if !fahrbereit && decide (nurNochUnwirtschaftlichOderTeile = .ja) then .ja else .offen

/-- LVwG Kärnten KLVwG-2706/4/2015: Ist ein nicht fahrbereites Fahrzeug Abfall im Sinn des § 4 Abs 1 lit a? `fahrbereit`;
`nurNochUnwirtschaftlichOderTeile`: es kann nur noch mit objektiv unwirtschaftlichem Aufwand fahrbereit gemacht (nicht durch
Behebung eines möglicherweise nur geringen Defekts) oder in Teilen für andere Fahrzeuge verwendet werden. Die Absicht des
Inhabers ist keine Eingabe. Der Rechtssatz nennt nur diesen hinreichenden Fall: sonst, und für fahrbereite Fahrzeuge,
`offen`. `none`: vor dem Geltungsbeginn. -/
def fahrzeugAbfall (tag : Datum) (fahrbereit : Bool) (nurNochUnwirtschaftlichOderTeile : Wertung) : Option Wertung :=
  geltend tag (fahrzeugInhalt fahrbereit nurNochUnwirtschaftlichOderTeile)

/-- Ausgewiesen: Aus dem Rechtssatz folgt nie, dass ein Fahrzeug kein Abfall ist. -/
theorem fahrzeugAbfall_nie_nein (t : Datum) (f : Bool) (w : Wertung) : fahrzeugAbfall t f w ≠ some .nein := by
  have : fahrzeugInhalt f w ≠ .nein := by cases f <;> cases w <;> decide
  simp only [fahrzeugAbfall, geltend]
  split
  · simp
  · exact fun h => this (Option.some.inj h)

/-- Beispiele. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    plakatstaenderTatbestand ⟨2014, 3, 31⟩ = .ohneBewilligung ∧ plakatstaenderTatbestand ⟨2014, 4, 1⟩ = .plakatstaender ∧
    geldstrafeBis t = some 5500 ∧
    auskunftVerweigertStrafbar t true = some .nein ∧ auskunftVerweigertStrafbar t false = some .offen ∧
    fahrzeugAbfall t false .nein = some .offen ∧ fahrzeugAbfall t true .ja = some .offen ∧
    fahrzeugAbfall t false .ja = some .ja := by decide +kernel

/-- Beispiele zu § 15 Abs 4: Bewilligung rechtskräftig am 1. März 2027, nichts beseitigt: ohne Verfolgungshandlung am 1. Juni
2028 verfolgungsverjährt. Beseitigung am 1. Februar 2027 ist früher als die Bewilligung am 1. März. -/
example : pruefeVerjaehrung (some kalender2026) none (some ⟨2027, 3, 1⟩) 0 [] (tagNr 2028 6 1)
      = some (.geprueft .verfolgungsverjaehrt) ∧
    pruefeVerjaehrung (some kalender2026) none none 0 [] (tagNr 2040 1 1) = some .dauert ∧
    verhaltenEnde (some ⟨2027, 2, 1⟩) (some ⟨2027, 3, 1⟩) = some ⟨2027, 2, 1⟩ ∧
    verhaltenEnde (some ⟨2027, 4, 1⟩) (some ⟨2027, 3, 1⟩) = some ⟨2027, 3, 1⟩ := by decide +kernel

/-- Grenztage zum Geltungsbeginn. -/
theorem ktn_strafen_geltungsbeginn_grenze :
    pruefeVerjaehrung none (some ⟨2014, 3, 31⟩) none 0 [] (tagNr 2027 1 4) = none ∧
    pruefeVerjaehrung none (some ⟨2014, 4, 1⟩) none 0 [] (tagNr 2015 6 1) = some (.geprueft .verfolgungsverjaehrt) ∧
    pruefeVerjaehrung none none none 0 [] (tagNr 2014 3 31) = none ∧
    geldstrafeBis ⟨2014, 3, 31⟩ = none ∧ auskunftVerweigertStrafbar ⟨2014, 3, 31⟩ true = none ∧
    fahrzeugAbfall ⟨2014, 3, 31⟩ false .ja = none := by decide +kernel

example : pruefeVerjaehrung (some kalender2026) none none 0 [] (tagNr 2040 1 1) ≠ some (.geprueft .strafbarkeitsverjaehrt) :=
  ohne_ende_nie_verjaehrt _ _ _ _ _

example : fahrzeugAbfall ⟨2027, 1, 4⟩ false .offen ≠ some .nein := fahrzeugAbfall_nie_nein _ _ _

example : pruefeVerjaehrung (some kalender2026) (some ⟨2027, 2, 1⟩) (some ⟨2027, 3, 1⟩) 0 [] (tagNr 2028 6 1)
    = pruefeVerjaehrung (some kalender2026) (some ⟨2027, 2, 1⟩) none 0 [] (tagNr 2028 6 1) :=
  (spaeteres_ende_ohne_wirkung ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ (by decide +kernel) _ _ _ _).1

end AustrianLawLean.KtnOBG.Strafen
