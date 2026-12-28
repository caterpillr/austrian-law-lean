import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Richtsätze, Sonderzahlungen und Wohnungsaufwand (§§ 12, 12a Salzburger Sozialhilfegesetz)

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (S.SHG, LGBl. Nr. 19/1975, Gesetzesnummer `10000242`).
Dokumentnummern: § 12 `LSB40012693` (ab 1. Juni 2011), § 12a `LSB12009906` (ab 1. April 1995).

Zitate (wörtlich, Auszüge):
* **§ 12 Abs 6 Sätze 1 und 3:** „Zu den monatlich wiederkehrenden Geldleistungen zur Sicherung des Lebensbedarfes ist jährlich in den
  Monaten März, Juni, September und Dezember je eine Sonderzahlung in der Höhe des halben Richtsatzes zu gewähren.“ „Die
  Sonderzahlung wird erstmals fällig, wenn die Unterstützung vor dem Sonderzahlungsstichtag durch mindestens drei Monate geleistet
  wurde.“
* **§ 12 Abs 7 Satz 1:** „die sich danach ergebenden Beträge sind je auf einen durch 50 teilbaren Centbetrag nach aufwärts zu runden.“
* **§ 12a Abs 3:** „Als erforderliche Wohnnutzfläche gelten: für Einzelpersonen 40 m2 für eine zweite und dritte Person zusätzlich je
  15 m2 für jede weitere Person zusätzlich 10 m2.“
* **§ 12a Abs 4:** „Geld- oder Sachleistungen dürfen für Unterkünfte nicht erbracht werden, die von Personen bereitgestellt werden,
  die zum Kreis der gegenüber dem Hilfesuchenden unterhaltspflichtigen Personen gehören.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 12 ist seit 1. Juni 2011 in dieser Fassung, die Beträge des Abs 1 gelten für die Jahre 2009 bis 2011 (davor und danach setzt sie
die Verordnung nach Abs 7 fest, `richtsatz` gibt `none`). § 12a gilt seit 1. April 1995 unverändert; vor diesem Tag ist
`hoechstaufwand` `none`.

## Rechtsprechung

Abgefragt am 27. 12. 2026, `judikatur "SHG Slbg 1975 §12" --gericht Vwgh` (35 Treffer) und `§12a` (7):

* **VwGH 23. 3. 2004, 2001/11/0075** (ECLI:AT:VWGH:2004:2001110075.X08): Ein Lebensgefährte in Haushaltsgemeinschaft führt zur
  Bemessung nach den Sätzen für Haupt- und Mitunterstützte nur, wenn auch der Lebensgefährte hilfebedürftig ist. `kategorie`.
* **VwGH 12. 12. 2000, 2000/11/0228** (ECLI:AT:VWGH:2000:2000110228.X01): Heizkosten werden nur über den zwei Sonderzahlungen ersetzt,
  auch wenn die Anrechnung eines 13. und 14. Monatsbezugs die Sonderzahlungen aufzehrt. Nicht gerechnet.
* **VwGH 20. 9. 2000, 97/08/0631** (ECLI:AT:VWGH:2000:1997080631.X03): Der höchstzulässige Wohnungsaufwand ist eine zwingende
  Obergrenze; darüber hinaus gibt es nur eine Hilfe als Privatrechtsträger ohne Rechtsanspruch (…X02). `wohnaufwandMitAnspruch`.

## Spannungen

### Hauptunterstützt nur, wenn die Mitunterstützten selbst hilfebedürftig sind
**Art:** Einschränkung

**Wortlaut:** § 12 Abs 2 Z 2 S.SHG: „Hauptunterstütze: Hilfesuchende mit Ehegatten oder eingetragenen Partnern, Lebensgefährten oder
sonst mit ihnen in Familiengemeinschaft lebenden unterhaltsberechtigten Angehörigen (Mitunterstützte).“ (`LSB40012693`)

**Rechtsprechung:** VwGH 2001/11/0075, 23. 3. 2004 (zur damaligen Fassung):

* ECLI:AT:VWGH:2004:2001110075.X06: »Eine aus Hauptunterstützten und Mitunterstützten zusammengesetzte Konstellation setzt daher voraus, daß auch die Angehörigen unterhaltsberechtigt und hilfebedürftig sind«
* ECLI:AT:VWGH:2004:2001110075.X08: »voraussetzt, dass auch der Lebensgefährte hilfebedürftig ist«

**Modell:** `kategorie` folgt der Rechtsprechung, `gruppenNachWortlaut` dem Text (`wortlaut_luecke_und_doppelung`).

## Befunde

* **Lücke und Doppelung in § 12 Abs 2 (`wortlaut_luecke_und_doppelung`):** Bis 31. Mai 2011 war alleinunterstützt, wer keine
  unterhaltsberechtigten Angehörigen in Familiengemeinschaft hat (`LSB40011162`). Die geltende Z 1 verlangt ‚Hilfesuchende mit
  Ehegatten oder eingetragenen Partnern‘. Danach fällt eine allein lebende Person unter keine Gruppe, und wer nur mit Ehegatten lebt,
  unter beide. Offenbar ein Redaktionsversehen bei der Einfügung der eingetragenen Partner; `kategorie` folgt dem Zweck,
  `gruppenNachWortlaut` dem Text.
* **Aufrunden (`fortschreiben_grenze`, `ungerundet_weiterrechnen`):** Die Neufestsetzung rundet auf 50 Cent auf, rechnet aber im
  Folgejahr mit dem ungerundeten Betrag weiter; mit dem gerundeten Betrag kann ein höherer Satz herauskommen.
* **Wohnfläche (`flaeche_stufen_sbgshg`):** 40, 55, 70 m² für eine, zwei, drei Personen, ab der vierten je 10 m² mehr.

## Nicht modelliert

* @nicht-modelliert p12/abs3: Unterschreitung des Richtsatzes bei Unwirtschaftlichkeit (Ermessen).
* @nicht-modelliert p12/abs4: Überschreitung bei erhöhtem Bedarf (Ermessen).
* @nicht-modelliert p12/abs5: Deckung des sonstigen Bedarfs nach den Erfordernissen des Einzelfalles.
* @nicht-modelliert p12/abs7/satz1-2: Verordnung und Rückwirkung; modelliert ist nur die Rechnung des Satzes 1 (`fortschreiben`).
* @nicht-modelliert p12/abs7/satz3: höchstens dreimonatige Rückwirkung der Verordnung.
* @nicht-modelliert p12a/abs2: die Höhe je Quadratmeter setzt die Verordnung für jeden Bezirk fest (Eingabe `jeQm`), der Deckel
  höchstens 15 vH darüber für Gemeinden steht in `gemeindeSatzZulaessig`.

§ 12 Abs 3 verweist auf die ‚Voraussetzung gemäß § 9‘; § 9 ist seit LGBl. Nr. 64/2010 entfallen (Fassung ab 1. September 2010), der Verweis geht ins
Leere. Die Regel ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 12a S.SHG (Richtsätze, Sonderzahlungen, Fortschreibung, Wohnnutzfläche, Höchstaufwand) | `wortlaut_luecke_und_doppelung`, `ungerundet_weiterrechnen`, `flaeche_stufen_sbgshg`

namespace AustrianLawLean.SbgSHG.Richtsatz

open AustrianLawLean.Grundlagen (Datum)

/-- Gruppen des § 12 Abs 1: Alleinunterstützte, Hauptunterstützte, Mitunterstützte mit und ohne Familienbeihilfe. -/
inductive Gruppe where
  /-- Alleinunterstützte. -/
  | allein
  /-- Hauptunterstützte. -/
  | haupt
  /-- Mitunterstützte ohne Anspruch auf Familienbeihilfe. -/
  | mitOhneFamilienbeihilfe
  /-- Mitunterstützte mit Anspruch auf Familienbeihilfe. -/
  | mitMitFamilienbeihilfe
  deriving DecidableEq, Repr

/-- Die Gruppen, unter die die hilfesuchende Person nach dem Wortlaut des § 12 Abs 2 Z 1 und 2 fällt (Z 1 verlangt ‚Ehegatten oder
    eingetragene Partner‘ und keine unterhaltsberechtigten Angehörigen; Z 2 nennt Partner, Lebensgefährten oder Angehörige in
    Familiengemeinschaft). `partner`: Ehegatte oder eingetragener Partner; `gefaehrte`: Lebensgefährte; `angehoerige`: unterhaltsberechtigte
    Angehörige in Familiengemeinschaft.
    @key 10000242/p12/abs2 -/
def gruppenNachWortlaut (partner gefaehrte angehoerige : Bool) : List Gruppe :=
  (if partner && !angehoerige then [.allein] else []) ++ (if partner || gefaehrte || angehoerige then [.haupt] else [])

/-- Lesart nach der Rechtsprechung: Hauptunterstützt ist, wer mit einem selbst hilfebedürftigen Ehegatten, eingetragenen Partner,
    Lebensgefährten oder unterhaltsberechtigten Angehörigen lebt (VwGH 2001/11/0075, zur früheren Fassung), sonst alleinunterstützt.
    Nicht gerechnet: ist nur eine andere Person der Hausgemeinschaft hilfebedürftig, so ist der Anspruch bei dieser zu prüfen. -/
def kategorie (partner partnerHilfsbeduerftig gefaehrte gefaehrteHilfsbeduerftig angehoerige angehoerigeHilfsbeduerftig : Bool) :
    Gruppe :=
  if (partner && partnerHilfsbeduerftig) || (gefaehrte && gefaehrteHilfsbeduerftig) || (angehoerige && angehoerigeHilfsbeduerftig)
  then .haupt else .allein

/-- Nach dem Wortlaut fällt, wer allein lebt, unter keine Gruppe, und wer nur mit Ehegatten lebt, unter beide. Beim nicht
    hilfebedürftigen Partner, Lebensgefährten oder Angehörigen geht der Wortlaut anders aus als VwGH 2001/11/0075. -/
theorem wortlaut_luecke_und_doppelung :
    gruppenNachWortlaut false false false = [] ∧ kategorie false false false false false false = .allein ∧
    gruppenNachWortlaut true false false = [.allein, .haupt] ∧
    kategorie true false false false false false = .allein ∧ kategorie true true false false false false = .haupt ∧
    gruppenNachWortlaut false true false = [.haupt] ∧ kategorie false false true false false false = .allein ∧
    kategorie false false true true false false = .haupt ∧
    gruppenNachWortlaut false false true = [.haupt] ∧ kategorie false false false false true false = .allein ∧
    kategorie false false false false true true = .haupt := by decide

/-- § 12 Abs 1 Satz 2: Richtsätze in Cent für die Jahre 2009 bis 2011; sonst `none` (Verordnung nach Abs 7).
    @key 10000242/p12/abs1 -/
def richtsatz (jahr : Nat) (g : Gruppe) : Option Nat :=
  if 2009 ≤ jahr ∧ jahr ≤ 2011 then
    some (match g with
      | .allein => 46450
      | .haupt => 41850
      | .mitOhneFamilienbeihilfe => 26800
      | .mitMitFamilienbeihilfe => 15550)
  else none

/-- Die vier Sätze 2010, und kein Satz außerhalb der Jahre. -/
theorem richtsatz_werte :
    richtsatz 2010 .allein = some 46450 ∧ richtsatz 2009 .haupt = some 41850 ∧
    richtsatz 2011 .mitOhneFamilienbeihilfe = some 26800 ∧ richtsatz 2010 .mitMitFamilienbeihilfe = some 15550 ∧
    richtsatz 2008 .allein = none ∧ richtsatz 2012 .allein = none := by decide

/-- Monate der Sonderzahlung. -/
def sonderzahlungsMonat (m : Nat) : Bool := m == 3 || m == 6 || m == 9 || m == 12

/-- § 12 Abs 6: Sonderzahlung in Cent im Monat `monat`: halber Richtsatz, nur bei monatlich wiederkehrender Hilfe
    (`monatlich`), die vor dem Stichtag mindestens drei Monate geleistet wurde (`monateVorher`, volle Monate); ein von anderer Seite
    bezogener 13. oder 14. Monatsbezug (`anzurechnen`) wird abgezogen (Lesart: nicht unter null).
    @key 10000242/p12/abs6 -/
def sonderzahlung (monatlich : Bool) (monat richtsatzCent monateVorher anzurechnen : Nat) : Nat :=
  if monatlich && sonderzahlungsMonat monat && decide (3 ≤ monateVorher) then richtsatzCent / 2 - anzurechnen else 0

/-- Grenzen: drei Monate reichen, zwei nicht; April ist kein Sonderzahlungsmonat; ohne laufende Hilfe nichts; angerechnet wird bis
    null. -/
theorem sonderzahlung_grenzen :
    sonderzahlung true 3 46450 3 0 = 23225 ∧ sonderzahlung true 3 46450 2 0 = 0 ∧ sonderzahlung true 4 46450 12 0 = 0 ∧
    sonderzahlung false 3 46450 12 0 = 0 ∧ sonderzahlung true 6 46450 12 10000 = 13225 ∧ sonderzahlung true 9 46450 12 30000 = 0 ∧
    sonderzahlung true 12 41850 3 0 = 20925 := by decide

/-- § 12 Abs 7 Satz 1: Neuer Satz aus dem ungerundeten Vorjahresbetrag (Cent, als Bruch) und dem Anpassungsfaktor. Zurück kommen
    der ungerundete Betrag (für das nächste Jahr) und der auf 50 Cent aufgerundete Satz.
    @key 10000242/p12/abs7/satz1 -/
def fortschreiben (ungerundet faktor : Rat) : Rat × Int :=
  let neu := ungerundet * faktor
  (neu, (neu / 50).ceil * 50)

/-- Aufrunden: glatte Beträge bleiben, jeder Cent darüber hebt auf die nächste 50-Cent-Stufe. -/
theorem fortschreiben_grenze :
    (fortschreiben 46450 1).2 = 46450 ∧ (fortschreiben 46451 1).2 = 46500 ∧ (fortschreiben 46499 1).2 = 46500 ∧
    (fortschreiben 46500 1).2 = 46500 := by decide +kernel

/-- Wird mit dem ungerundeten Betrag weitergerechnet (wie es der Text verlangt), kommt ein niedrigerer Satz heraus als mit dem
    gerundeten: Basis 100,00 Euro, zweimal mit dem Faktor 1,002. -/
theorem ungerundet_weiterrechnen :
    (fortschreiben (fortschreiben 10000 (501 / 500)).1 (501 / 500)).2 = 10050 ∧
    (fortschreiben ((fortschreiben 10000 (501 / 500)).2 : Rat) (501 / 500)).2 = 10100 := by decide +kernel

/-- § 12a Abs 3 Satz 1: erforderliche Wohnnutzfläche in Quadratmetern; `none` für null Personen.
    @key 10000242/p12a/abs3 -/
def flaeche : Nat → Option Nat
  | 0 => none
  | 1 => some 40
  | 2 => some 55
  | 3 => some 70
  | n + 4 => some (80 + 10 * n)

/-- Die Stufen: 40, 55, 70, 80, 90. -/
theorem flaeche_stufen_sbgshg :
    flaeche 0 = none ∧ flaeche 1 = some 40 ∧ flaeche 2 = some 55 ∧ flaeche 3 = some 70 ∧ flaeche 4 = some 80 ∧
    flaeche 5 = some 90 := by decide

/-- Fassungsbeginn des § 12a. -/
def abApril1995 : Datum := ⟨1995, 4, 1⟩

/-- § 12a Abs 1 und 2: Höchstbetrag in Cent je Monat: höchstzulässiger Aufwand je m² (`jeQm`, Cent, aus der Verordnung) mal
    erforderliche Fläche. `altfall` sind die Fälle des Art II Abs 4 LGBl. Nr. 28/1995 (Unterkunftsgeldleistung oder bewohnte Unterkunft
    am 1. Jänner 1995): für sie gilt bis 31. Dezember 1996 das alte Recht (`none`).
    @key 10000242/p12a/abs1 -/
def hoechstaufwand (stichtag : Datum) (altfall : Bool) (jeQm personen : Nat) : Option Nat :=
  if stichtag.lt abApril1995 || (altfall && stichtag.lt ⟨1997, 1, 1⟩) then none else (flaeche personen).map (· * jeQm)

/-- Bei gleichem Quadratmetersatz steigt der Höchstbetrag mit jeder weiteren Person um mindestens das Zehnfache des Satzes. -/
theorem hoechstaufwand_je_person (s : Datum) (alt : Bool) (q n a b : Nat) (ha : hoechstaufwand s alt q (n + 1) = some a)
    (hb : hoechstaufwand s alt q (n + 2) = some b) : a + 10 * q ≤ b := by
  unfold hoechstaufwand at ha hb
  split at ha
  · cases ha
  rename_i hs
  rw [ite_eq_right hs] at hb
  have key : ∀ x y : Nat, flaeche (n + 1) = some x → flaeche (n + 2) = some y → x + 10 ≤ y := by
    intro x y hx hy
    match n, hx, hy with
    | 0, hx, hy => simp [flaeche] at hx hy; omega
    | 1, hx, hy => simp [flaeche] at hx hy; omega
    | 2, hx, hy => simp [flaeche] at hx hy; omega
    | m + 3, hx, hy => simp only [flaeche, Option.some.injEq] at hx hy; omega
  cases h1 : flaeche (n + 1) with
  | none => rw [h1] at ha; cases ha
  | some x =>
    cases h2 : flaeche (n + 2) with
    | none => rw [h2] at hb; cases hb
    | some y =>
      simp only [h1, h2, Option.map_some, Option.some.injEq] at ha hb
      have := Nat.mul_le_mul_right q (key x y h1 h2)
      rw [Nat.add_mul] at this
      omega

/-- Zahlenbeispiel: 8 Euro je m², zwei Personen: 440 Euro; drei Personen: 560 Euro. -/
example : hoechstaufwand ⟨2026, 1, 1⟩ false 800 2 = some 44000 ∧ hoechstaufwand ⟨2026, 1, 1⟩ false 800 3 = some 56000 ∧
    hoechstaufwand ⟨1995, 3, 31⟩ false 800 2 = none ∧ hoechstaufwand ⟨1995, 4, 1⟩ false 800 0 = none ∧
    hoechstaufwand ⟨1996, 12, 31⟩ true 800 2 = none ∧ hoechstaufwand ⟨1997, 1, 1⟩ true 800 2 = some 44000 := by decide

/-- Der Satz am Beispiel. -/
example : 44000 + 10 * 800 ≤ 56000 :=
  hoechstaufwand_je_person ⟨2026, 1, 1⟩ false 800 1 44000 56000 (by decide) (by decide)

/-- § 12a Abs 2 letzter Satz: Ein Gemeindesatz darf höchstens 15 vH über dem Bezirkssatz liegen (in Cent je m²).
    @key 10000242/p12a/abs2 -/
def gemeindeSatzZulaessig (bezirk gemeinde : Nat) : Bool := decide (100 * gemeinde ≤ 115 * bezirk)

/-- Genau 15 vH sind zulässig, ein Cent mehr nicht. -/
theorem gemeinde_deckel : gemeindeSatzZulaessig 1000 1150 = true ∧ gemeindeSatzZulaessig 1000 1151 = false := by decide

/-- § 12a Abs 4 und 5: Wie viel des tatsächlichen Wohnungsaufwandes ist mit Rechtsanspruch zu decken? Nichts, wenn der Vermieter
    unterhaltspflichtig ist; sonst höchstens `hoechst` (VwGH 97/08/0631). Mehr kann nur als Privatrechtsträger ohne Anspruch gewährt
    werden (Abs 5).
    @key 10000242/p12a/abs4
    @key 10000242/p12a/abs5 -/
def wohnaufwandMitAnspruch (vermieterUnterhaltspflichtig : Bool) (aufwand hoechst : Nat) : Nat :=
  if vermieterUnterhaltspflichtig then 0 else min aufwand hoechst

/-- Der Anspruch übersteigt weder den Aufwand noch den Höchstbetrag. -/
theorem anspruch_gedeckelt (v : Bool) (a h : Nat) : wohnaufwandMitAnspruch v a h ≤ a ∧ wohnaufwandMitAnspruch v a h ≤ h := by
  unfold wohnaufwandMitAnspruch
  split
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Beide Seiten des Höchstbetrags und der Ausschluss. -/
example : wohnaufwandMitAnspruch false 50000 44000 = 44000 ∧ wohnaufwandMitAnspruch false 40000 44000 = 40000 ∧
    wohnaufwandMitAnspruch true 40000 44000 = 0 := by decide

end AustrianLawLean.SbgSHG.Richtsatz
