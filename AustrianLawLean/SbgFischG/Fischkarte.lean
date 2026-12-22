import AustrianLawLean.Fischerei.Altersgrenze
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Salzburger Fischereigesetz 2002: Fischen mit und ohne Karte, Jahresfischerkarte

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 17. Dezember 2026, § 2 (`LSB40023711`), § 15 (`LSB40023721`), § 16 (`LSB40023722`), § 21 (`LSB40023725`), § 43 (`LSB40023738`); Gesetzesnummer
20000203, ‚Gesetz vom 3. Juli 2002 über die Regelung der Fischerei im Land Salzburg (Fischereigesetz 2002)‘,
LGBl Nr 81/2002.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 15 Abs 1:** „Soweit Abs. 3 nicht anderes bestimmt, dürfen nur Fischereiausübungsberechtigte (§ 2 Z 6) fischen.“
* **§ 15 Abs 3 Z 1:** „Fischen ohne gültige Fischerkarte ist gestattet: 1. Minderjährigen bis zum vollendeten
  15. Lebensjahr, die sich in Begleitung eines entscheidungsfähigen volljährigen Fischereiausübungsberechtigten
  befinden;“
* **§ 16 Abs 3 lit a bis d:** „Eine Jahresfischerkarte darf nur für Personen ausgestellt werden, die a) das 12.
  Lebensjahr vollendet haben, b) die fischereifachliche Eignung besitzen, c) nach ihrem bisherigen Verhalten eine
  ordnungsgemäße Ausübung des Fischfanges gewährleisten und d) die Fischereiumlage (§ 43 Abs 2 Z 1) an den
  Landesfischereiverband nachweislich eingezahlt haben.“
* **§ 2 Z 6:** „Fischereiausübungsberechtigter: eine natürliche Person, die im Besitz einer gültigen Fischerkarte und
  der privatrechtlichen Erlaubnis des Bewirtschafters zum Fischen ist;“
* **§ 21 Abs 1:** Der Landesfischereiverband kann Schonzeiten und Mindestlängen durch Verordnung festsetzen (für Arten mit
  Europaschutzgebieten oder nach Anhang V der FFH-Richtlinie muss er es); das Verbot in § 21 Abs 3 („Während der Schonzeit dürfen die geschonten
  Wassertierarten nicht gefangen werden.“) steht im Gesetz. Die Schonzeiten selbst sind hier nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH oder eines Landesverwaltungsgerichts zu den modellierten Bestimmungen des Fischereigesetzes 2002 gefunden (RIS-Abfragen am 17. 12. 2026: Volltext „Fischerkarte“, ‚Fischereiberechtigter‘, ‚Schonzeit‘).

## Befunde

* **Kinder bis 15 fischen begleitet ohne Karte (`fischenSbg_begleitet`):** Bis zum vollendeten 15. Lebensjahr ist das
  Fischen ohne Fischerkarte gestattet, wenn ein entscheidungsfähiger volljähriger Fischereiausübungsberechtigter begleitet
  (§ 15 Abs 3 Z 1). Das Modell nimmt `begleitet` als Tatsache und unterstellt damit, dass die Begleitperson entscheidungsfähig,
  volljährig und Fischereiausübungsberechtigter ist; „entscheidungsfähig“ ist eine Wertung, die das Modell nicht trennt. Das Ergebnis hängt
  nicht davon ab, ob das Kind selbst Fischereiausübungsberechtigter ist. Ob es daneben die Erlaubnis des Bewirtschafters braucht (§ 15 Abs 2), prüft das Modell
  nicht.
* **Ab 15 kein Begleitfall (`fischenSbg_ab_fuenfzehn`, `fischenSbg_ab_fuenfzehn_ohne_berechtigung`):** Ab dem
  15. Geburtstag gibt es im Modell keinen Begleitfall; ohne Berechtigung nach § 2 Z 6 trägt dann kein modellierter Grund das
  Fischen (`keinModellierterGrund`). Die Ausnahmen Z 2 (Behinderung) und Z 3 (Unterricht) sind nicht modelliert; beide
  verlangen einen anwesenden entscheidungsfähigen volljährigen Fischereiausübungsberechtigten.
* **Jahresfischerkarte erst ab 12 (`jahresKarteVoraussetzungen_unter_zwoelf`):** Unter 12 liegen die Voraussetzungen des
  § 16 Abs 3 nicht vor, auch wenn die Wertung nach lit c offen ist. Ab 12, mit Eignung und Umlage, entscheidet allein die
  Wertung nach lit c (`jahresKarteVoraussetzungen_ab_zwoelf`). Die Gastfischerkarte ist nicht modelliert.
* **Fischereiausübungsberechtigter (§ 2 Z 6):** Das Gesetz verlangt Karte *und* privatrechtliche Erlaubnis des
  Bewirtschafters. Das Modell übernimmt diese Berechtigung als Tatsache (`berechtigt`).

**Lesart („vollendet“):** „bis zum vollendeten 15. Lebensjahr“ (§ 15 Abs 3 Z 1) wird als `alter < 15` gelesen (ein Fünfzehnjähriger ist
nicht mehr erfasst: `fischenSbg 15 true false = .keinModellierterGrund`); „das 12. Lebensjahr vollendet haben“ (§ 16 Abs 3
lit a) als `12 ≤ alter`. Das Gesetz sagt nicht, ob der Tag der Vollendung noch erfasst ist, und die Rechtsprechung ist dazu gespalten:
Das Repo folgt der Konvention aus `Grundlagen/Lebensalter.lean` (das Alter gilt am Geburtstag schon, `Datum.vollendetAmAnfang`; eine
Höchstgrenze endet am Geburtstag; VwGH 95/08/0240), während VwGH 84/03/0354 einen an die Vollendung anknüpfenden Rechtsverlust erst mit dem Ende des
Geburtstags eintreten lässt (Spannung `vwgh_84_03_0354_ne_95_08_0240`; zum Salzburger Fischereigesetz gibt es keine Entscheidung). Mit
`alter` gleich `Datum.lebensalter geb stichtag` (`fischenSbgAm`) endet Z 1 am 15. Geburtstag; nach der Ablaufregel wäre das 15. Lebensjahr
an diesem Tag noch nicht vollendet (`fischenSbgAm_geburtstag` zeigt den Unterschied am Beispiel). Die andere Lesart ist im Modell
nicht ausdrückbar.

## Nicht modelliert

* § 15 Abs 2 (Erlaubnis des Bewirtschafters), Abs 3 Z 2 (Behinderung) und Z 3 (Ausbildung), Abs 4 (Mitführen), Abs 5
  (Elektrobefischung); § 16 Abs 1 Z 2 und 3, Abs 4 und 5 (Gastfischerkarten, ab 12); § 17 bis § 20 (Eignung, Prüfung,
  Verlängerung, Entziehung); § 21 (Schonzeiten und Mindestlängen, Verordnung).
-/

-- Modultabelle: Fischereigesetz 2002 §§ 15, 16 (Fischen, Jahresfischerkarte) | `fischenSbg`, `jahresKarteVoraussetzungen`

namespace AustrianLawLean.SbgFischG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Fischen nach § 15 Abs 1 und Abs 3 Z 1 (die Ausnahmen Abs 3 Z 2 und Z 3 und Abs 5 sind nicht modelliert). -/
inductive Fischen where
  /-- § 15 Abs 3 Z 1: ohne Fischerkarte gestattet (begleitet, bis zum vollendeten 15. Lebensjahr). Abs 3 befreit nach seinem
  Wortlaut von der Fischerkarte; ob daneben die privatrechtliche Erlaubnis des Bewirtschafters nötig ist (§ 15 Abs 2 lässt sie
  „abgesehen von Abs. 3“ auch an Personen ohne Fischerkarte zu), prüft das Modell nicht. -/
  | begleitet
  /-- § 15 Abs 1: Fischereiausübungsberechtigter (§ 2 Z 6: Fischerkarte und Erlaubnis des Bewirtschafters). -/
  | berechtigt
  /-- Weder Abs 1 noch Abs 3 Z 1 trifft zu. Ob Abs 3 Z 2 (Behinderung), Z 3 (Unterricht) oder Abs 5 (Elektrobefischung)
  greift, prüft das Modell nicht; greifen auch sie nicht, ist das Fischen nach Abs 1 nicht erlaubt. -/
  | keinModellierterGrund
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und Abs 3 Z 1. `begleitet` (Tatsache, unterstellt die Wertung „entscheidungsfähig“): ein entscheidungsfähiger
volljähriger Fischereiausübungsberechtigter begleitet; `berechtigt` (Tatsache): Fischereiausübungsberechtigter nach § 2 Z 6 (Fischerkarte
und Erlaubnis des Bewirtschafters). Alter in vollendeten Jahren nach der Konvention des Repos (`Datum.lebensalter`); „bis zum vollendeten
15. Lebensjahr“ ist als `alter < 15` gelesen (Lesart, siehe Dateikopf und `fischenSbgAm_geburtstag`). -/
def fischenSbg (alter : Nat) (begleitet berechtigt : Bool) : Fischen :=
  if alter < 15 && begleitet then .begleitet
  else if berechtigt then .berechtigt
  else .keinModellierterGrund

/-- § 15 Abs 3 Z 1: unter 15 mit Begleitung ist das Fischen ohne Fischerkarte gestattet (ausgewiesen: entfaltet die Definition). -/
theorem fischenSbg_begleitet (alter : Nat) (berechtigt : Bool) (h : alter < 15) :
    fischenSbg alter true berechtigt = .begleitet := by
  simp [fischenSbg, h]

/-- § 15: ab 15 gibt es im Modell keinen Begleitfall (Lesart der Obergrenze, siehe Dateikopf; ausgewiesen: entfaltet die Definition). -/
theorem fischenSbg_ab_fuenfzehn (alter : Nat) (berechtigt : Bool) (h : 15 ≤ alter) :
    fischenSbg alter true berechtigt ≠ .begleitet := by
  have h3 : ¬ alter < 15 := by omega
  cases berechtigt <;> simp [fischenSbg, h3]

/-- § 15 Abs 1: ab 15 ohne Berechtigung trägt kein modellierter Grund das Fischen (Z 2 und Z 3 nicht geprüft; ausgewiesen: entfaltet die
Definition). -/
theorem fischenSbg_ab_fuenfzehn_ohne_berechtigung (alter : Nat) (h : 15 ≤ alter) :
    fischenSbg alter false false = .keinModellierterGrund := by
  have h3 : ¬ alter < 15 := by omega
  simp [fischenSbg, h3]

example : fischenSbg 13 true false = .begleitet := by decide
example : fischenSbg 14 true false = .begleitet := by decide
example : fischenSbg 15 true false = .keinModellierterGrund := by decide
example : fischenSbg 16 false true = .berechtigt := by decide
example : fischenSbg 16 false false = .keinModellierterGrund := by decide
example : fischenSbg 13 false false = .keinModellierterGrund := by decide

open AustrianLawLean.Grundlagen in
/-- § 15 Abs 3 Z 1 mit Geburtsdatum und Stichtag: Das Alter ist `Datum.lebensalter` (Konvention des Repos, `Grundlagen/Lebensalter.lean`:
das Lebensjahr gilt mit dem Anfang des Geburtstags als vollendet). „Bis zum vollendeten 15. Lebensjahr“ endet damit am 15. Geburtstag; die
Spannung VwGH 84/03/0354 gegen VwGH 95/08/0240 ist nicht entschieden (siehe Dateikopf). -/
def fischenSbgAm (geb stichtag : Datum) (begleitet berechtigt : Bool) : Fischen :=
  fischenSbg (Datum.lebensalter geb stichtag) begleitet berechtigt

open AustrianLawLean.Grundlagen in
/-- Die Obergrenze von Z 1 folgt der Konvention: Ist das 15. Lebensjahr nach `Datum.vollendetAmAnfang` vollendet (für gültige Daten mit Geburt vor
oder am Stichtag), gibt es keinen Begleitfall mehr (ausgewiesen: entfaltet die Definition und die Konvention). -/
theorem fischenSbgAm_ab_fuenfzehn (geb stichtag : Datum) (berechtigt : Bool) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h : Datum.vollendetAmAnfang geb stichtag 15 = true) :
    fischenSbgAm geb stichtag true berechtigt ≠ .begleitet :=
  fischenSbg_ab_fuenfzehn _ _ ((Datum.lebensalter_charakterisierung geb stichtag 15 hg hle).mp h)

open AustrianLawLean.Grundlagen in
/-- Ist das 15. Lebensjahr nach `Datum.vollendetAmAnfang` noch nicht vollendet, gilt Z 1 mit Begleitung (ausgewiesen: entfaltet die Definition und die
Konvention). -/
theorem fischenSbgAm_unter_fuenfzehn (geb stichtag : Datum) (berechtigt : Bool) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h : Datum.vollendetAmAnfang geb stichtag 15 = false) :
    fischenSbgAm geb stichtag true berechtigt = .begleitet := by
  have h2 : ¬ 15 ≤ Datum.lebensalter geb stichtag := fun h' =>
    absurd ((Datum.lebensalter_charakterisierung geb stichtag 15 hg hle).mpr h') (by simp [h])
  exact fischenSbg_begleitet _ _ (by omega)

open AustrianLawLean.Grundlagen in
/-- Der Unterschied der Lesarten am Beispiel (15. Geburtstag am 15. Mai 2026, mit Begleitung, ohne Berechtigung): Nach der Konvention
(`Datum.vollendetAmAnfang`) greift Z 1 an diesem Tag nicht mehr; nach der Ablaufregel (`Datum.vollendetNachAblauf`, VwGH 84/03/0354) wäre das
15. Lebensjahr an diesem Tag noch nicht vollendet, und Z 1 würde noch gelten. Das Modell rechnet nur die erste Lesart; die zweite ist nur
als Unterschied der beiden Vollendungsregeln gezeigt, nicht als Ergebnis der Prüfung. -/
theorem fischenSbgAm_geburtstag :
    fischenSbgAm ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ true false = .keinModellierterGrund ∧
    fischenSbgAm ⟨2011, 5, 16⟩ ⟨2026, 5, 15⟩ true false = .begleitet ∧
    Datum.vollendetAmAnfang ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ 15 = true ∧
    Datum.vollendetNachAblauf ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ 15 = false := by
  decide

/-- § 16 Abs 3 lit a bis d (notwendige Bedingungen, „darf nur … ausgestellt werden“): Liegen die Voraussetzungen vor?
`ja` heißt nur, dass lit a bis d erfüllt sind, nicht, dass die Karte ausgestellt wird (Zuständigkeit, Antrag und Nachweis der
Eignung nach § 17 sind nicht geprüft). `geeignet` (lit b, fischereifachliche Eignung) und `umlage` (lit d) sind Tatsachen;
`verhalten` (lit c: „nach ihrem bisherigen Verhalten eine ordnungsgemäße Ausübung des Fischfanges gewährleisten“) ist eine
Wertung. Feststehend schlägt offen: Fehlt lit a, b oder d, ist das Ergebnis `nein`, auch wenn lit c offen ist. -/
def jahresKarteVoraussetzungen (alter : Nat) (geeignet : Bool) (verhalten : Wertung) (umlage : Bool) : Wertung :=
  und (ofBool (decide (12 ≤ alter) && geeignet && umlage)) verhalten

/-- § 16 Abs 3 lit a: unter 12 liegen die Voraussetzungen nicht vor, gleich wie lit c bewertet ist (ausgewiesen: entfaltet die Definition). -/
theorem jahresKarteVoraussetzungen_unter_zwoelf (alter : Nat) (g u : Bool) (v : Wertung) (h : alter < 12) :
    jahresKarteVoraussetzungen alter g v u = nein := by
  have h3 : ¬ 12 ≤ alter := by omega
  cases v <;> simp [jahresKarteVoraussetzungen, h3, ofBool, und]

/-- § 16 Abs 3: ab 12, mit Eignung und Umlage, entscheidet allein die Wertung nach lit c (ausgewiesen: entfaltet die Definition). -/
theorem jahresKarteVoraussetzungen_ab_zwoelf (alter : Nat) (v : Wertung) (h : 12 ≤ alter) :
    jahresKarteVoraussetzungen alter true v true = v := by
  cases v <;> simp [jahresKarteVoraussetzungen, h, ofBool, und]

/-- § 16 Abs 3 lit d: fehlt die Umlage, liegen die Voraussetzungen nicht vor, gleich wie lit c bewertet ist (ausgewiesen: entfaltet die
Definition). -/
theorem jahresKarteVoraussetzungen_ohne_umlage (alter : Nat) (g : Bool) (v : Wertung) :
    jahresKarteVoraussetzungen alter g v false = nein := by
  cases g <;> cases v <;> simp [jahresKarteVoraussetzungen, ofBool, und]

example : jahresKarteVoraussetzungen 11 true ja true = nein := by decide
example : jahresKarteVoraussetzungen 12 true ja true = ja := by decide
example : jahresKarteVoraussetzungen 12 true offen true = offen := by decide
example : jahresKarteVoraussetzungen 12 true nein true = nein := by decide
example : jahresKarteVoraussetzungen 12 false offen true = nein := by decide
example : jahresKarteVoraussetzungen 12 true ja false = nein := by decide

/-! ## Dieselbe Obergrenze mit offenem Geburtstag -/

open AustrianLawLean.Grundlagen AustrianLawLean.Fischerei

/-- § 15 Abs 3 Z 1 mit Geburtsdatum und Stichtag, ohne die Vollendungsregel festzulegen: Trägt die Begleitausnahme („bis zum
vollendeten 15. Lebensjahr“)? `begleitet` wie bei `fischenSbg`. -/
def begleitAusnahmeW (geb stichtag : Datum) (begleitet : Bool) : Wertung :=
  und (unterBisVollendet geb stichtag 15) (ofBool begleitet)

/-- Offen ist die Ausnahme nur am 15. Geburtstag und nur, wenn die Person begleitet wird. -/
theorem begleitAusnahmeW_offen_gdw (geb stichtag : Datum) (begleitet : Bool) :
    begleitAusnahmeW geb stichtag begleitet = offen ↔ begleitet = true ∧ stichtag = Datum.geburtstag geb 15 := by
  rw [← unterBisVollendet_offen_gdw]
  unfold begleitAusnahmeW
  cases begleitet <;> cases unterBisVollendet geb stichtag 15 <;> simp [und, ofBool]

example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 14⟩ true = ja := by decide
example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ true = offen := by decide
example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 16⟩ true = nein := by decide
example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ false = nein := by decide

end AustrianLawLean.SbgFischG
