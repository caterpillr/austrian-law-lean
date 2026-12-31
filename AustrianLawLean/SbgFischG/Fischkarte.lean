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
  Fischen (`keinModellierterGrund`). Die Ausnahmen Z 2 (Behinderung) und Z 3 (Unterricht) rechnet diese Funktion nicht
  (`SbgFischG.ohneKarteZ2Z3`); beide
  verlangen einen anwesenden entscheidungsfähigen volljährigen Fischereiausübungsberechtigten.
* **Jahresfischerkarte erst ab 12 (`jahresKarteVoraussetzungen_unter_zwoelf`):** Unter 12 liegen die Voraussetzungen des
  § 16 Abs 3 nicht vor, auch wenn die Wertung nach lit c offen ist. Ab 12, mit Eignung und Umlage, entscheidet allein die
  Wertung nach lit c (`jahresKarteVoraussetzungen_ab_zwoelf`). Zur Gastfischerkarte siehe `SbgFischG.gastAlterErfuellt`.
* **Fischereiausübungsberechtigter (§ 2 Z 6):** Das Gesetz verlangt Karte *und* privatrechtliche Erlaubnis des
  Bewirtschafters. Das Modell übernimmt diese Berechtigung als Tatsache (`berechtigt`).

**Lesart („vollendet“):** „bis zum vollendeten 15. Lebensjahr“ (§ 15 Abs 3 Z 1) ist eine Höchstgrenze. Das Gesetz sagt nicht, ob der
Tag der Vollendung noch erfasst ist, und die Rechtsprechung ist dazu gespalten: Nach VwGH 95/08/0240 endet das Alter mit Ablauf des
Vortags (so auch die Konvention aus `Grundlagen/Lebensalter.lean`), VwGH 84/03/0354 lässt einen an die Vollendung anknüpfenden
Rechtsverlust erst mit dem Ende des Geburtstags eintreten (Spannung `vwgh_84_03_0354_ne_95_08_0240`; zum Salzburger Fischereigesetz
gibt es keine Entscheidung). `begleitAusnahmeW` (mit Geburtsdatum) gibt am 15. Geburtstag `offen`. Die Funktion `fischenSbg` mit
ganzen Jahren liest `alter < 15`; an allen anderen Tagen stimmen beide überein (`begleitAusnahmeW_eq_fischenSbg`,
`begleitAusnahmeW_geburtstag`). „das 12. Lebensjahr vollendet haben“ (§ 16 Abs 3 lit a) ist eine Untergrenze für den Erwerb
eines Rechts und gilt am Geburtstag (`12 ≤ alter`, § 903 Satz 1 ABGB).

**Stand ab 24. März 2020 (`sbgVorStand`):** Die gelesene Fassung von § 15 gilt seit diesem Tag. Davor brauchte es nach § 15 Abs 3
die Gestattung des Bewirtschafters; für frühere Tage ist `begleitAusnahmeW` `offen`, ebenso für einen Tag vor der Geburt.

## Nicht modelliert

* § 15 Abs 2 (Erlaubnis des Bewirtschafters), Abs 4 (Mitführen), Abs 5 (Elektrobefischung); § 16 Abs 4; § 21 (Schonzeiten und
  Mindestlängen, Verordnung). § 15 Abs 3 Z 2 und 3, § 16 Abs 1 und 5 und §§ 17 bis 20 stehen in `SbgFischG/Eignung.lean`.

## Fassung ab 1. Jänner 2027 (LGBl. Nr. 133/2026)

§ 15 (`LSB40032284`): Abs 1 und 3 unverändert. § 16 (`LSB40032285`): Abs 3 unverändert; die Gültigkeit bis Ende Jänner steht
in `SbgFischG/Eignung.lean`. § 21 (`LSB40032290`) verbietet in der Schonzeit die Entnahme statt des Fangs und verbietet neu
den Besitz geschonter Wassertiere (nicht gerechnet); das Zitat zu § 21 Abs 3 oben ist die Fassung bis 31. Dezember 2026.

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

/-- Liegt der Tag vor dem gelesenen Stand von § 15 (24. März 2020)? -/
def sbgVorStand (d : Datum) : Bool := Datum.lt d ⟨2020, 3, 24⟩

/-- § 15 Abs 3 Z 1 mit Geburtsdatum und Stichtag, ohne die Vollendungsregel festzulegen: Trägt die Begleitausnahme („bis zum
vollendeten 15. Lebensjahr“)? `begleitet` wie bei `fischenSbg`. `offen` vor dem 24. März 2020 und für einen Stichtag vor der
Geburt. -/
def begleitAusnahmeW (geb stichtag : Datum) (begleitet : Bool) : Wertung :=
  if sbgVorStand stichtag || Datum.lt stichtag geb then offen
  else und (unterBisVollendet geb stichtag 15) (ofBool begleitet)

/-- Im gelesenen Stand ist die Ausnahme nur am 15. Geburtstag offen und nur, wenn die Person begleitet wird. -/
theorem begleitAusnahmeW_offen_gdw (geb stichtag : Datum) (begleitet : Bool)
    (h0 : (sbgVorStand stichtag || Datum.lt stichtag geb) = false) :
    begleitAusnahmeW geb stichtag begleitet = offen ↔ begleitet = true ∧ stichtag = Datum.geburtstag geb 15 := by
  rw [← unterBisVollendet_offen_gdw]
  unfold begleitAusnahmeW
  rw [h0]
  cases begleitet <;> cases unterBisVollendet geb stichtag 15 <;> simp [und, ofBool]

/-- Außer am 15. Geburtstag stimmt die Begleitausnahme mit `fischenSbg` überein (gültige Daten, Geburt vor oder am Stichtag, im
gelesenen Stand). -/
theorem begleitAusnahmeW_eq_fischenSbg (geb stichtag : Datum) (begleitet berechtigt : Bool) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (hs : sbgVorStand stichtag = false) (h : stichtag ≠ Datum.geburtstag geb 15) :
    begleitAusnahmeW geb stichtag begleitet =
      ofBool (decide (fischenSbg (Datum.lebensalter geb stichtag) begleitet berechtigt = .begleitet)) := by
  unfold begleitAusnahmeW
  rw [hs, Datum.lt_eq_false_of_le stichtag geb hle]
  simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  cases hu : unterBisVollendet geb stichtag 15 with
  | ja =>
    have h15 := unterBisVollendet_ja_lebensalter geb stichtag 15 hg hle hu
    cases begleitet <;> cases berechtigt <;> simp [fischenSbg, h15, und, ofBool]
  | nein =>
    have h15 : ¬ Datum.lebensalter geb stichtag < 15 :=
      Nat.not_lt.mpr (unterBisVollendet_nein_lebensalter geb stichtag 15 hg hle hu)
    cases begleitet <;> cases berechtigt <;> simp [fischenSbg, h15, und, ofBool]
  | offen => exact absurd ((unterBisVollendet_offen_gdw geb stichtag 15).mp hu) h

/-- Am 15. Geburtstag gehen die Lesarten auseinander (15. Mai 2026, mit Begleitung, ohne Berechtigung): `begleitAusnahmeW` lässt
den Tag offen, `fischenSbg` mit dem Alter nach der Konvention sagt schon `keinModellierterGrund`, nach der Ablaufregel
(VwGH 84/03/0354) wäre das 15. Lebensjahr noch nicht vollendet. -/
theorem begleitAusnahmeW_geburtstag :
    begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ true = offen ∧
    fischenSbg (Datum.lebensalter ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩) true false = .keinModellierterGrund ∧
    Datum.vollendetAmAnfang ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ 15 = true ∧
    Datum.vollendetNachAblauf ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ 15 = false := by
  decide

example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 14⟩ true = ja := by decide
example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ true = offen := by decide
example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 16⟩ true = nein := by decide
example : begleitAusnahmeW ⟨2011, 5, 15⟩ ⟨2026, 5, 15⟩ false = nein := by decide
-- Stand 24. März 2020, beidseitig, und Stichtag vor der Geburt.
example : begleitAusnahmeW ⟨2010, 5, 15⟩ ⟨2020, 3, 23⟩ true = offen := by decide
example : begleitAusnahmeW ⟨2010, 5, 15⟩ ⟨2020, 3, 24⟩ true = ja := by decide
example : begleitAusnahmeW ⟨2025, 5, 15⟩ ⟨2025, 5, 14⟩ true = offen := by decide
example : begleitAusnahmeW ⟨2025, 5, 15⟩ ⟨2025, 5, 15⟩ true = ja := by decide
example : begleitAusnahmeW ⟨2012, 5, 15⟩ ⟨2026, 6, 1⟩ true =
    ofBool (decide (fischenSbg (Datum.lebensalter ⟨2012, 5, 15⟩ ⟨2026, 6, 1⟩) true false = .begleitet)) :=
  begleitAusnahmeW_eq_fischenSbg _ _ _ _ (by decide) (by decide) (by decide) (by decide)

end AustrianLawLean.SbgFischG
