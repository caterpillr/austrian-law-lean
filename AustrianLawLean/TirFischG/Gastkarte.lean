import AustrianLawLean.Fischerei.Altersgrenze
import AustrianLawLean.TirFischG.Versagung

/-!
# Tiroler Fischereigesetz 2020: Gastfischerkarte, Begleitfischen, Fischerprüfung, Geldstrafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 17 (`LTI40046284`), § 28 (`LTI40045334`), § 31 (`LTI40045337`),
§ 62 (`LTI40045368`), § 65 (`LTI40046291`), § 66 (`LTI40045372`); Gesetzesnummer 20000855, LGBl Nr 3/2021.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 31 Abs 2:** „Gastfischerkarten dürfen nur an Personen ausgegeben werden, die a) das 14. Lebensjahr vollendet haben und
  b) gegenüber dem Fischereiausübungsberechtigten glaubhaft machen, dass sie über eine fachliche Eignung im Sinn des § 16 Abs. 3
  verfügen.“
* **§ 31 Abs 5:** „Sie gilt für einen Zeitraum von 14 Tagen, beginnend mit dem in der Gastfischerkarte bezeichneten Tag.“
* **§ 31 Abs 6:** „Eine unlesbare oder unvollständige Gastfischerkarte ist ungültig.“
* **§ 28 Abs 2:** Personen, die „das 14. Lebensjahr noch nicht vollendet haben“ (lit a) oder wegen einer physischen oder
  psychischen Einschränkung nicht selbstständig fischen können (lit b), „dürfen den Fischfang mit schriftlicher Zustimmung des
  Fischereiausübungsberechtigten ohne die Voraussetzungen nach Abs. 1 zu erfüllen, in Begleitung einer Person ausüben, die den
  Fischfang nach Abs. 1 rechtmäßig ausübt“.
* **§ 28 Abs 3:** „Das Angeln ohne Haken und Fangvorrichtung (Teasing) gilt nicht als Ausübung des Fischfangs.“
* **§ 17 Abs 5:** „Der Vorsitzende der Prüfungskommission hat zur Fischerprüfung Personen zuzulassen, die im Jahr der Prüfung
  das 14. Lebensjahr vollenden oder vollendet haben und an einem Vorbereitungskurs des Tiroler Fischereiverbandes teilgenommen haben.“
* **§ 17 Abs 7:** „Die Fischerprüfung gilt als bestanden, wenn in allen Prüfungsgegenständen nach Abs. 9 lit. d die erforderlichen
  Kenntnisse und Fertigkeiten nachgewiesen werden.“
* **§ 17 Abs 8:** „Die Fischerprüfung darf höchstens zweimal wiederholt werden.“
* **§ 62 Abs 1 und 2:** Die Übertretungen des Abs 1 sind „mit einer Geldstrafe bis zu 5.000,- Euro“, die des Abs 2 „mit einer
  Geldstrafe bis zu 2.000,- Euro“ zu bestrafen; § 62 Abs 4: „Der Versuch ist strafbar.“

## Geltungsbeginn

Das Gesetz trat mit 1. Jänner 2021 in Kraft (§ 66 Abs 1). Die gelesenen Fassungen: §§ 28, 31, 62 seit 1. Jänner 2021, § 17 seit
25. August 2021 (die Vorfassung ist in § 17 Abs 5 gleich, abgerufen zum 24. August 2021). Die Funktionen mit Datum geben für Tage
vor dem 1. Jänner 2021 `none` bzw. `offen`. Die Übergangsregel des § 65 Abs 6 ist nicht modelliert: Ihr
zweiter Satz nennt die Tiroler Fischerkarte; ob der erste (Nachweise bis 2023) auch die Glaubhaftmachung nach § 31 Abs 2 lit b
erfasst, ist offen und in der Wertung `glaubhaft` enthalten.

## Rechtsprechung

Abfragen am 25. Dezember 2026 (Norm ‚Tir FischereiG 2020‘ §§ 17, 31, 62 bei VwGH und LVwG; Volltext ‚Gastfischerkarte‘ und
‚Fischerprüfung‘): keine Entscheidung zu den hier modellierten Regeln.

## Befunde

* **Die Gastkarte gilt genau 14 Kalendertage (`gastGueltig_gdw`, ausgewiesen):** Der bezeichnete Tag zählt mit („beginnend mit“); der
  fünfzehnte Tag ist nicht mehr gedeckt.
* **Am 14. Geburtstag offen (`begleitfischen_geburtstag`):** § 28 Abs 2 lit a verlangt „noch nicht vollendet“; ob der 14.
  Geburtstag noch darunter fällt, lassen die Vollendungsregeln auseinandergehen (`Fischerei.unterBisVollendet`).
* **Prüfung am Jahresrand (`pruefungsZulassung_neujahr`):** Für eine am 1. Jänner geborene Person ist das Jahr, in dem sie
  nach der einen Zählung das 14. Lebensjahr vollendet, nach der anderen erst das folgende; das Modell antwortet dort `offen`.
* **Drei Antritte (`antrittZulaessig_gdw`, ausgewiesen):** Die Prüfung und höchstens zwei Wiederholungen.

**Lesarten:** ‚Vollendet haben‘ (§ 31 Abs 2 lit a) gilt am Geburtstag (§ 903 Satz 1 ABGB). Zum Jahr der Vollendung in § 17 Abs 5
siehe oben.

## Nicht modelliert

* Der Geltungsbereich (§§ 1, 2 Abs 4: Angelteiche und Zuchtbetriebe sind keine Fischwässer); das Modell setzt ein Fischwasser voraus. Im Angelteich dürfen Kinder
  nach § 35 Abs 4 mit einer Begleitperson ab 14 fischen.
* § 17 Abs 1 bis 4, 6, 9 und 10 (Kurse, Entgelt, Prüfungskommission, Verordnung, Ersatz durch Berufsausbildung).
* § 28 Abs 4 (Vorweisen) und die Haftung der Begleitperson (Abs 2 letzter Satz); Fanglizenzen (§§ 29, 30).
* § 31 Abs 1, 3, 4, 7 und 8 (Formulare, Ausfolgung, Aufbewahrung zwei Jahre, Verordnung).
* Die Tatbestände des § 62 außer den in `Uebertretung` genannten, Verfall (Abs 3), die Verhängung des Verlusts der Kartenfähigkeit (Abs 5, als Tatsache `verlust`) sowie das Verwaltungsstrafrecht (VStG, etwa Verfolgungsverjährung und Strafmündigkeit).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 17, 28, 31, 62 (Gastfischerkarte, Begleitfischen, Prüfung, Strafen) | `begleitfischen_geburtstag`, `pruefungsZulassung_neujahr`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Fischerei

/-- Liegt der Tag vor dem Inkrafttreten des Gesetzes (§ 66 Abs 1: 1. Jänner 2021)? -/
def vorInkrafttreten (d : Datum) : Bool := Datum.lt d ⟨2021, 1, 1⟩

/-! ## § 31: Gastfischerkarte -/

/-- § 31 Abs 2 lit a und b, § 62 Abs 5: Darf eine Gastfischerkarte ausgegeben werden? Notwendige Bedingungen („dürfen nur …
ausgegeben werden“): `ja` heißt, lit a und b und ein Verlust der Fähigkeit stehen nicht entgegen, nicht, dass eine Karte
ausgegeben werden muss. `glaubhaft` ist die Glaubhaftmachung der fachlichen Eignung gegenüber dem
Fischereiausübungsberechtigten (Wertung), `verlust` der Ausspruch im Straferkenntnis (§ 62 Abs 5, gerechnet wie in
`litB`). -/
def gastAusgabe (geb tag : Datum) (glaubhaft : Wertung) (verlust : Option Verlust) : Wertung :=
  if vorInkrafttreten tag then offen
  else und (ofBool (Datum.vollendetAmAnfang geb tag 14)) (und glaubhaft (nicht (litB verlust tag)))

/-- § 31 Abs 2 lit a: Vor dem 14. Geburtstag steht fest, dass nicht ausgegeben werden darf, gleich wie glaubhaft die Eignung ist. -/
theorem gastAusgabe_unter_vierzehn (geb tag : Datum) (g : Wertung) (v : Option Verlust) (h0 : vorInkrafttreten tag = false)
    (h : Datum.vollendetAmAnfang geb tag 14 = false) : gastAusgabe geb tag g v = nein := by
  simp only [gastAusgabe, h0, h, Bool.false_eq_true, ↓reduceIte, ofBool]
  cases und g (nicht (litB v tag)) <;> rfl

/-- § 62 Abs 5: Steht der Verlust der Fähigkeit am Tag fest, wird keine Gastfischerkarte ausgegeben. -/
theorem gastAusgabe_verlust (geb tag : Datum) (g : Wertung) (v : Option Verlust) (h0 : vorInkrafttreten tag = false)
    (h : litB v tag = ja) : gastAusgabe geb tag g v = nein := by
  simp only [gastAusgabe, h0, h, Bool.false_eq_true, ↓reduceIte]
  cases Datum.vollendetAmAnfang geb tag 14 <;> cases g <;> rfl

/-- § 31 Abs 5: Gilt die Gastfischerkarte am Tag `tag`? `beginn` ist der in der Karte bezeichnete Tag. -/
def gastGueltig (beginn tag : Datum) (lesbarUndVollstaendig : Bool) : Option Bool :=
  if vorInkrafttreten beginn then none
  else some (lesbarUndVollstaendig && Datum.le beginn tag && Datum.lt tag (Datum.plusTage beginn 14))

/-- § 31 Abs 5 und 6: Die Karte gilt genau dann, wenn sie lesbar und vollständig ist, der Tag nicht vor dem bezeichneten Tag
liegt und vor dem Tag 14 Tage danach (ausgewiesen: entfaltet die Definition). -/
theorem gastGueltig_gdw (beginn tag : Datum) (l : Bool) (h : vorInkrafttreten beginn = false) :
    gastGueltig beginn tag l = some true ↔
      l = true ∧ Datum.le beginn tag = true ∧ Datum.lt tag (Datum.plusTage beginn 14) = true := by
  simp [gastGueltig, h, and_assoc]

/-- § 31 Abs 6: Unlesbar oder unvollständig ist die Karte an keinem Tag gültig. -/
theorem gastGueltig_unlesbar (beginn tag : Datum) (h : vorInkrafttreten beginn = false) :
    gastGueltig beginn tag false = some false := by
  simp [gastGueltig, h]

example : gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ true = some true := by decide +kernel
example : gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ true = some true := by decide +kernel
example : gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ true = some false := by decide +kernel
example : gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ true = some false := by decide +kernel
-- Über den Monats- und Jahreswechsel.
example : gastGueltig ⟨2026, 12, 25⟩ ⟨2027, 1, 7⟩ true = some true := by decide +kernel
example : gastGueltig ⟨2026, 12, 25⟩ ⟨2027, 1, 8⟩ true = some false := by decide +kernel
example : gastGueltig ⟨2020, 6, 1⟩ ⟨2020, 6, 1⟩ true = none := by decide
example : gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ true = some true :=
  (gastGueltig_gdw _ _ _ (by decide)).2 (by decide +kernel)
example : gastGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ false = some false := gastGueltig_unlesbar _ _ (by decide)
example : gastAusgabe ⟨2013, 1, 1⟩ ⟨2026, 5, 15⟩ offen none = nein := gastAusgabe_unter_vierzehn _ _ _ _ (by decide) (by decide)
example : gastAusgabe ⟨2000, 1, 1⟩ ⟨2026, 5, 15⟩ ja (some ⟨⟨2025, 1, 1⟩, none⟩) = nein := gastAusgabe_verlust _ _ _ _ (by decide) (by decide)
example : gastAusgabe ⟨2000, 1, 1⟩ ⟨2026, 5, 15⟩ ja (some ⟨⟨2025, 1, 1⟩, some ⟨2025, 12, 31⟩⟩) = ja := by decide
example : gastAusgabe ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ ja none = ja := by decide
example : gastAusgabe ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ ja none = nein := by decide
example : gastAusgabe ⟨2000, 1, 1⟩ ⟨2026, 5, 15⟩ offen none = offen := by decide
example : gastAusgabe ⟨2000, 1, 1⟩ ⟨2026, 5, 15⟩ nein none = nein := by decide

/-! ## § 28: Begleitfischen ohne eigene Karte -/

/-- § 28 Abs 2: Darf die Person ohne die Voraussetzungen des Abs 1 (Karte und Fanglizenz) fischen? `einschraenkung` ist lit b
(Wertung), `zustimmungSchriftlich` die schriftliche Zustimmung des Fischereiausübungsberechtigten, `begleiterRechtmaessig`
die Begleitung durch eine Person, die nach Abs 1 rechtmäßig fischt. `nein` heißt nur, dass die Ausnahme nicht greift. -/
def begleitfischen (geb tag : Datum) (einschraenkung : Wertung) (zustimmungSchriftlich begleiterRechtmaessig : Bool) : Wertung :=
  if vorInkrafttreten tag then offen
  else und (ofBool (zustimmungSchriftlich && begleiterRechtmaessig)) (oder (unterBisVollendet geb tag 14) einschraenkung)

/-- § 28 Abs 2: Ohne schriftliche Zustimmung oder ohne rechtmäßig fischende Begleitung greift die Ausnahme nie. -/
theorem begleitfischen_ohne_bedingung (geb tag : Datum) (e : Wertung) (z b : Bool) (h0 : vorInkrafttreten tag = false)
    (h : (z && b) = false) : begleitfischen geb tag e z b = nein := by
  simp only [begleitfischen, h0, h, Bool.false_eq_true, ↓reduceIte, ofBool]
  cases oder (unterBisVollendet geb tag 14) e <;> rfl

/-- § 28 Abs 2 lit b: Eine feststehende Einschränkung trägt die Ausnahme in jedem Alter. -/
theorem begleitfischen_einschraenkung (geb tag : Datum) (h0 : vorInkrafttreten tag = false) :
    begleitfischen geb tag ja true true = ja := by
  simp only [begleitfischen, h0, Bool.and_self, Bool.false_eq_true, ↓reduceIte, ofBool]
  cases unterBisVollendet geb tag 14 <;> rfl

/-- § 28 Abs 2 lit a am 14. Geburtstag (15. Mai 2026): ohne Einschränkung offen, am Vortag `ja`, am Tag danach `nein`. -/
theorem begleitfischen_geburtstag :
    begleitfischen ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ nein true true = ja ∧
    begleitfischen ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ nein true true = offen ∧
    begleitfischen ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ nein true true = nein := by
  decide

/-- § 28 Abs 2 und 3: Teasing (Angeln ohne Haken und Fangvorrichtung) ist kein Fischfang; wer nicht selbst
Fischereiausübungsberechtigter ist, braucht dessen schriftliche Zustimmung. -/
def teasingZulaessig (selbstAusuebungsberechtigt zustimmungSchriftlich : Bool) : Bool :=
  selbstAusuebungsberechtigt || zustimmungSchriftlich

/-- § 28 Abs 3: Ohne eigene Berechtigung entscheidet allein die schriftliche Zustimmung (ausgewiesen: entfaltet die Definition). -/
theorem teasingZulaessig_fremd (z : Bool) : teasingZulaessig false z = z := by simp [teasingZulaessig]

example : teasingZulaessig true false = true := by decide
example : teasingZulaessig false true = true := teasingZulaessig_fremd _
example : begleitfischen ⟨2020, 1, 1⟩ ⟨2026, 5, 15⟩ nein false true = nein :=
  begleitfischen_ohne_bedingung _ _ _ _ _ (by decide) (by decide)
example : begleitfischen ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ ja true true = ja := begleitfischen_einschraenkung _ _ (by decide)
example : teasingZulaessig false false = false := by decide
example : begleitfischen ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ ja true true = ja := by decide
example : begleitfischen ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ offen true true = offen := by decide
example : begleitfischen ⟨2020, 1, 1⟩ ⟨2026, 5, 15⟩ nein false true = nein := by decide
example : begleitfischen ⟨2020, 1, 1⟩ ⟨2020, 5, 15⟩ nein true true = offen := by decide

/-! ## § 17: Fischerprüfung -/

/-- § 17 Abs 5: Ist zur Prüfung des Jahres `jahr` zuzulassen? Alter: im Prüfungsjahr das 14. Lebensjahr vollenden oder vollendet
haben; dazu der Vorbereitungskurs oder die gleichwertige fischereifachliche Ausbildung an Schule oder Universität.
Für am 1. Jänner Geborene ist das Jahr davor nach der Zählung ‚Ablauf des Vortags‘ schon das Vollendungsjahr, nach der
Zählung ‚mit Ablauf des Geburtstags‘ nicht: `offen`. -/
def pruefungsZulassung (geb : Datum) (jahr : Nat) (kurs ausbildung : Bool) : Wertung :=
  if jahr < 2021 then offen
  else und (ofBool (kurs || ausbildung))
    (if geb.jahr + 14 ≤ jahr then ja
     else if jahr + 1 = geb.jahr + 14 && geb.monat == 1 && geb.tag == 1 then offen
     else nein)

/-- § 17 Abs 5: Ohne Kurs und ohne Ausbildung steht fest, dass nicht zuzulassen ist. -/
theorem pruefungsZulassung_ohne_kurs (geb : Datum) (jahr : Nat) (h : 2021 ≤ jahr) :
    pruefungsZulassung geb jahr false false = nein := by
  have h1 : ¬ jahr < 2021 := by omega
  simp only [pruefungsZulassung, h1, ↓reduceIte, Bool.or_self, ofBool]
  cases (if geb.jahr + 14 ≤ jahr then ja else if jahr + 1 = geb.jahr + 14 && geb.monat == 1 && geb.tag == 1 then offen else nein) <;> rfl

/-- § 17 Abs 5: Wer am 1. Jänner geboren ist, bekommt im Jahr vor dem 14. Geburtsjahrgang `offen`; am 2. Jänner Geborene `nein`. -/
theorem pruefungsZulassung_neujahr :
    pruefungsZulassung ⟨2013, 1, 1⟩ 2026 true false = offen ∧
    pruefungsZulassung ⟨2013, 1, 2⟩ 2026 true false = nein ∧
    pruefungsZulassung ⟨2012, 12, 31⟩ 2026 true false = ja := by
  decide

example : pruefungsZulassung ⟨2012, 12, 31⟩ 2026 false true = ja := by decide
example : pruefungsZulassung ⟨2012, 12, 31⟩ 2026 false false = nein := by decide
example : pruefungsZulassung ⟨2000, 1, 1⟩ 2020 true true = offen := by decide
example : pruefungsZulassung ⟨2000, 1, 1⟩ 2026 false false = nein := pruefungsZulassung_ohne_kurs _ _ (by decide)

/-- § 17 Abs 8: Ist der `antritt`-te Antritt (der erste ist 1) zulässig? Höchstens zwei Wiederholungen. -/
def antrittZulaessig (antritt : Nat) : Bool := decide (1 ≤ antritt ∧ antritt ≤ 3)

/-- § 17 Abs 8: zulässig sind genau der erste Antritt und zwei Wiederholungen (ausgewiesen: entfaltet die Definition). -/
theorem antrittZulaessig_gdw (n : Nat) : antrittZulaessig n = true ↔ n = 1 ∨ n = 2 ∨ n = 3 := by
  simp [antrittZulaessig]; omega

/-- § 17 Abs 7: bestanden, wenn in allen Prüfungsgegenständen die erforderlichen Kenntnisse und Fertigkeiten nachgewiesen sind.
`nachweise` hat je Prüfungsgegenstand einen Eintrag; die leere Liste ist keine Prüfung. -/
def bestanden (nachweise : List Bool) : Bool := !nachweise.isEmpty && nachweise.all id

/-- § 17 Abs 7: Ein einziger fehlender Nachweis genügt, dass die Prüfung nicht bestanden ist. -/
theorem bestanden_fehlt (ns : List Bool) (h : false ∈ ns) : bestanden ns = false := by
  have : ns.all id = false := by
    rw [List.all_eq_false]
    exact ⟨false, h, by simp⟩
  simp [bestanden, this]

example : antrittZulaessig 3 = true := by decide
example : antrittZulaessig 2 = true := (antrittZulaessig_gdw _).2 (Or.inr (Or.inl rfl))
example : bestanden [true, false] = false := bestanden_fehlt _ (by decide)
example : antrittZulaessig 4 = false := by decide
example : bestanden [true, true, true, true, true] = true := by decide
example : bestanden [true, false, true, true, true] = false := by decide
example : bestanden [] = false := by decide

/-! ## § 62: Geldstrafen -/

/-- Ausgewählte Übertretungen nach § 62 Abs 1 und 2. -/
inductive Uebertretung where
  /-- Abs 1 Z 18: Fischfang ohne gültige Karte und Fanglizenz mitzuführen. -/
  | ohneKarte
  /-- Abs 1 Z 19: als Fischereiausübungsberechtigter Personen fischen lassen, die § 28 Abs 1 oder 2 nicht erfüllen. -/
  | fischenLassen
  /-- Abs 1 Z 24: Gastfischerkarte entgegen § 31 Abs 2 ausgeben. -/
  | gastkarteAnUnberechtigte
  /-- Abs 1 Z 25: Fang in der Schonzeit oder unter dem Brittelmaß ohne sofortiges Zurücksetzen. -/
  | schonzeit
  /-- Abs 1 Z 43: Erschleichen der Karte durch unwahre Angaben oder Urkundenfälschung. -/
  | erschleichen
  /-- Abs 2 Z 7: Verpflichtung gegenüber Aufsichts- oder Sicherheitsorgan nicht erfüllen (§ 28 Abs 4). -/
  | vorweisen
  /-- Abs 2 Z 10: Kopien der Gastfischerkarten nicht aufbewahren oder vorlegen (§ 31 Abs 7). -/
  | gastkartenKopien
  deriving DecidableEq, Repr

/-- § 62 Abs 1 und 2: Höchstbetrag der Geldstrafe in Cent. Der Versuch ist strafbar (Abs 4). -/
def Uebertretung.hoechststrafeCent : Uebertretung → Nat
  | .ohneKarte | .fischenLassen | .gastkarteAnUnberechtigte | .schonzeit | .erschleichen => 500000
  | .vorweisen | .gastkartenKopien => 200000

/-- § 62: Höchststrafe am Tattag in Cent; `none` vor dem Inkrafttreten (das frühere Gesetz ist nicht gelesen). Verjährung und
Strafmündigkeit sind nicht geprüft. -/
def hoechststrafeCent (u : Uebertretung) (tattag : Datum) : Option Nat :=
  if vorInkrafttreten tattag then none else some u.hoechststrafeCent

/-- § 62: Kein Höchstbetrag übersteigt 5 000 Euro, und jeder ist 2 000 oder 5 000 Euro. -/
theorem tirfg_hoechststrafe_zwei_stufen (u : Uebertretung) :
    u.hoechststrafeCent = 200000 ∨ u.hoechststrafeCent = 500000 := by
  cases u <;> simp [Uebertretung.hoechststrafeCent]

example : hoechststrafeCent .ohneKarte ⟨2026, 6, 1⟩ = some 500000 := by decide
example : Uebertretung.hoechststrafeCent .schonzeit = 200000 ∨ Uebertretung.hoechststrafeCent .schonzeit = 500000 :=
  tirfg_hoechststrafe_zwei_stufen _
example : hoechststrafeCent .vorweisen ⟨2026, 6, 1⟩ = some 200000 := by decide
example : hoechststrafeCent .ohneKarte ⟨2020, 12, 31⟩ = none := by decide

end AustrianLawLean.TirFischG
