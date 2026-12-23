import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Oberösterreich: regelmäßige Überprüfung von Aufzügen (§ 8 Oö. Aufzugsgesetz 1998, §§ 6 und 10 Oö. Aufzugsverordnung 2010)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oberösterreichisches Landesrecht, Fassung vom 23. Dezember 2026, CC BY 4.0. „Oö. Aufzugsgesetz 1998“
(Gesetzesnummer 10000612), § 8 (`LOO12009080`, gültig ab 1. Jänner 1999) und § 6 (`LOO12009078`). „Oö. Aufzugsverordnung 2010“
(Gesetzesnummer 20000603), § 6 (`LOO40010366`, ab 27. März 2010), § 10 (`LOO40017823`, ab 1. Juli 2017) und § 13
(`LOO40010373`).

Zitate (wörtlich):
* **§ 8 Abs 1** (Gesetz, Sätze 3 und 4): „Die Zeitabstände zwischen den einzelnen Überprüfungen und deren Umfang kann die
  Landesregierung unter Berücksichtigung der technischen Anforderungen gemäß § 3 durch Verordnung näher regeln. Die Behörde kann
  im Einzelfall Überprüfungen in kürzeren Zeiträumen anordnen, wenn dies aus Sicherheitsgründen erforderlich ist.“
* **§ 6 Abs 1** (Verordnung): „Sofern die Behörde nicht kürzere Zeitabstände zwischen den regelmäßigen Überprüfungen (§ 8 des Oö.
  Aufzugsgesetzes 1998) angeordnet hat, sind 1. Kleingüteraufzüge zumindest einmal alle drei Jahre, 2. Güteraufzüge zumindest
  einmal alle zwei Jahre, 3. alle übrigen Aufzüge zumindest einmal jährlich, in Einfamilienhäusern zumindest einmal alle zwei
  Jahre, von einer Aufzugsprüferin oder einem Aufzugsprüfer zu überprüfen. Die genannten Fristen dürfen höchstens um drei Monate
  überschritten werden, wobei jedoch der Stichtag für die regelmäßige Überprüfung, der sich nach der Abnahmeprüfung richtet,
  unberührt bleibt. In begründeten Fällen kann in Absprache mit der Aufzugsprüferin oder dem Aufzugsprüfer der Stichtag innerhalb
  der vorgesehenen Frist um höchstens sechs Monate vorverlegt werden; dies ist im Aufzugsbuch einzutragen.“
* **§ 6 Abs 2** (Verordnung): „Aufzüge im Sinn des § 6 des Oö. Aufzugsgesetzes 1998 bedürfen keiner regelmäßigen Überprüfung gemäß
  § 8 dieses Landesgesetzes.“ Das sind nach § 6 des Gesetzes „handbetriebener Aufzüge zur Güterbeförderung mit höchstens 20 kg
  Tragkraft“.
* **§ 10 Abs 2** (Verordnung): „Fahrtreppen und Fahrsteige sind, sofern die Behörde nicht kürzere Zeitabstände zwischen den
  regelmäßigen Überprüfungen angeordnet hat, von einer Aufzugsprüferin oder einem Aufzugsprüfer zumindest einmal jährlich zu
  überprüfen.“

## Annahmen und Lesarten

1. **Stichtag als Eingabe.** Er richtet sich nach der Abnahmeprüfung; eine Vorverlegung nach § 6 Abs 1 letzter Satz steht im
   Aufzugsbuch und ist in der Eingabe schon enthalten. Folgestichtage werden vom ersten aus gerechnet
   (`Grundlagen.Pruefabstand.naechsterStichtag`, Lesart).
2. **Kürzere Anordnung.** Eine Anordnung der Behörde ist Eingabe (`anordnungMonate`) und gilt nur, wenn sie kürzer ist als der
   Abstand der Verordnung. Ob die Überschreitung um drei Monate auch für den angeordneten Abstand gilt, ist offen: „Die genannten
   Fristen“ sind die der Verordnung. In diesem Fall ist eine Überprüfung nach dem Stichtag und bis zum Ende der drei Monate
   `offen`.
3. **Ende an einem freien Tag.** Ob das Ende auf einen freien Tag rückt, ordnet der Text nicht an: offen. Art 5 EuFrÜb und
   VwGH 96/08/0261, 95/18/0786 legen eine Verlängerung nahe, betreffen aber andere Fristen (**Analogie**, siehe
   `Grundlagen/Pruefabstand`); darauf stützt das Modell keine Antwort.
4. **Anlagengruppe.** Welche Gruppe zutrifft (Kleingüteraufzug: Güteraufzug bis 300 kg, für Personen nicht betretbar, § 1 Z 4 VO)
   und ob das Haus ein Einfamilienhaus ist, sind Tatfragen und Eingaben. Die Ausnahme für das Einfamilienhaus steht in Z 3
   (‚alle übrigen Aufzüge‘) und wirkt nur dort.
5. **Anwendungsbereich.** Die Anlage fällt unter § 1 des Gesetzes (nicht unter die Ausnahmen des § 1 Abs 2). Für Fahrtreppen und
   Fahrsteige gilt das Gesetz sinngemäß (§ 17), die Verordnung regelt sie in § 10.

## Geltungsbeginn

Die Abstände stehen in der Verordnung. Sie gilt seit dem 27. März 2010 (§ 13 Abs 1: mit Ablauf des Tages der Kundmachung); davor
ist das Ergebnis „offen“. Die Oö. Aufzugsverordnung 1999 (LGBl. Nr. 16/1999, Gesetzesnummer 10000641, außer Kraft seit
27. März 2010) nannte in § 5 andere Abstände und keine Überschreitung; sie ist nicht modelliert. § 10 steht seit 1. Juli 2017 in
der gelesenen Fassung; die Fassung davor (ab 2010) hatte in Abs 2 denselben Wortlaut.

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“ bzw. Gesetzesname): keine Entscheidung zu den Zeitabständen
gelesen. Ob es eine gibt, ist damit nicht gesagt.

## Befunde

Das Gesetz nennt selbst keinen Abstand; die Verordnung nennt ein, zwei und drei Jahre. Ohne kürzere Anordnung ist eine
Überprüfung zum Stichtag und bis drei Monate danach rechtzeitig.

## Nicht modelliert

* Eine Fristenhemmung oder Fristverlängerung im Frühjahr 2020 (COVID-19): nicht geprüft; für Fristen in dieser Zeit ist „nein“ nur
  ohne sie gemeint.
* Die Vorverlegung des Stichtags als eigene Rechnung (§ 6 Abs 1 letzter Satz).
* Die erste Überprüfung von Anlagen, die erst durch die Novelle 2009 Aufzüge wurden (§ 11 Abs 3 VO).
* § 8 Abs 2 bis 4 des Gesetzes (Anzeige, Befund, Mängelfrist), § 9 (außerordentliche Überprüfung), § 5 Abs 1.
* Die sicherheitstechnische Prüfung (§ 6a VO), Betriebskontrolle (§§ 9, 10 Abs 3 VO), die Sperre (§ 10 Abs 4 des Gesetzes).
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 6, 10 Oö. Aufzugsverordnung 2010, § 8 Oö. Aufzugsgesetz 1998 (Abstände, Anordnung, Toleranz) | `intervall`, `rechtzeitig`, `anordnung_nur_strenger`

namespace AustrianLawLean.OoeAufzG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand

/-- Beginn der Aufzugsverordnung 2010 (§ 13 Abs 1). -/
def fassungAb : Datum := ⟨2010, 3, 27⟩

/-- Anlagengruppen der §§ 6 und 10 der Verordnung. -/
inductive Anlage where
  | kleinGueter
  | gueter
  /-- ‚alle übrigen Aufzüge‘ (§ 6 Abs 1 Z 3). -/
  | uebrige
  | fahrtreppeOderFahrsteig
  /-- Handbetriebener Güteraufzug mit höchstens 20 kg Tragkraft (§ 6 Abs 2 VO, § 6 Gesetz). -/
  | handbetriebenBis20kg
  deriving DecidableEq, Repr

/-- Abstand der Verordnung in Monaten; `none`: keine regelmäßige Überprüfung. -/
def verordnungsIntervall (anlage : Anlage) (einfamilienhaus : Bool) : Option Nat :=
  match anlage with
  | .kleinGueter => some 36
  | .gueter => some 24
  | .uebrige => some (if einfamilienhaus then 24 else 12)
  | .fahrtreppeOderFahrsteig => some 12
  | .handbetriebenBis20kg => none

/-- Der maßgebliche Abstand bei einem Stichtag ab `fassungAb`: der der Verordnung oder der kürzere angeordnete (§ 8 Abs 1 letzter
    Satz). `none` davor und ohne regelmäßige Überprüfung. -/
def intervall (stichtag : Datum) (anlage : Anlage) (einfamilienhaus : Bool) (anordnungMonate : Option Nat) : Option Nat :=
  if stichtag.lt fassungAb then none
  else (verordnungsIntervall anlage einfamilienhaus).map fun v => (anordnungMonate.map (min v)).getD v

/-- Verkürzt die Anordnung den Abstand der Verordnung? -/
def anordnungKuerzer (anlage : Anlage) (einfamilienhaus : Bool) (anordnungMonate : Option Nat) : Bool :=
  match verordnungsIntervall anlage einfamilienhaus, anordnungMonate with
  | some v, some a => decide (a < v)
  | _, _ => false

/-- Ist eine Überprüfung am Tag `tag` zum fälligen Stichtag rechtzeitig? Ohne regelmäßige Überprüfung ist nie etwas versäumt
    („ja“). Bei kürzerer Anordnung bleibt offen, ob die drei Monate gelten (Lesart 2). -/
def rechtzeitig (anlage : Anlage) (einfamilienhaus : Bool) (anordnungMonate : Option Nat) (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else if anlage == .handbetriebenBis20kg then .ja
  else match rechtzeitigZumStichtag stichtag tag with
    | .nein => .nein
    | w => if anordnungKuerzer anlage einfamilienhaus anordnungMonate && decide (stichtag.toTag < tag.toTag) then .offen else w

/-! ## Sätze und Beispiele -/

/-- Eine Anordnung verlängert den Abstand der Verordnung nie. -/
theorem anordnung_nur_strenger (s : Datum) (anlage : Anlage) (e : Bool) (a : Option Nat) (m v : Nat)
    (h : intervall s anlage e a = some m) (hv : verordnungsIntervall anlage e = some v) : m ≤ v := by
  unfold intervall at h
  split at h
  · cases h
  · rw [hv] at h
    cases a with
    | none => simp at h; omega
    | some a => simp at h; omega

example : (12 : Nat) ≤ 12 :=
  anordnung_nur_strenger ⟨2026, 1, 15⟩ .uebrige false (some 24) 12 12 (by decide) (by decide)

/-- Je Gruppe der Verordnung. -/
example : intervall ⟨2026, 1, 15⟩ .kleinGueter false none = some 36 := by decide
example : intervall ⟨2026, 1, 15⟩ .gueter false none = some 24 := by decide
example : intervall ⟨2026, 1, 15⟩ .uebrige false none = some 12 := by decide
example : intervall ⟨2026, 1, 15⟩ .uebrige true none = some 24 := by decide
example : intervall ⟨2026, 1, 15⟩ .kleinGueter true none = some 36 := by decide
example : intervall ⟨2026, 1, 15⟩ .gueter true none = some 24 := by decide
example : intervall ⟨2026, 1, 15⟩ .fahrtreppeOderFahrsteig false none = some 12 := by decide
example : intervall ⟨2026, 1, 15⟩ .handbetriebenBis20kg false none = none := by decide

/-- Eine kürzere Anordnung gilt, eine längere nicht. -/
example : intervall ⟨2026, 1, 15⟩ .uebrige false (some 6) = some 6 := by decide
example : intervall ⟨2026, 1, 15⟩ .uebrige false (some 24) = some 12 := by decide

/-- Beginn der Verordnung. -/
example : intervall fassungAb .gueter false none = some 24 := by decide
example : intervall ⟨2010, 3, 26⟩ .gueter false none = none := by decide
example : rechtzeitig .uebrige false none fassungAb fassungAb = .ja := by decide +kernel
example : rechtzeitig .uebrige false none ⟨2010, 3, 26⟩ ⟨2010, 3, 26⟩ = .offen := by decide +kernel

/-- Ohne Anordnung: bis drei Monate nach dem Stichtag (15. April 2027, Donnerstag) rechtzeitig, dann nicht. -/
example : rechtzeitig .uebrige false none ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .ja := by decide +kernel
example : rechtzeitig .uebrige false none ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .nein := by decide +kernel

/-- Kürzere Anordnung: am Stichtag rechtzeitig, am Tag danach offen, nach den drei Monaten zu spät. -/
example : rechtzeitig .uebrige false (some 6) ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = .ja := by decide +kernel
example : rechtzeitig .uebrige false (some 6) ⟨2027, 1, 15⟩ ⟨2027, 1, 16⟩ = .offen := by decide +kernel
example : rechtzeitig .uebrige false (some 6) ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .nein := by decide +kernel

/-- Eine Anordnung, die nicht kürzer ist, ändert nichts. -/
example : rechtzeitig .uebrige false (some 12) ⟨2027, 1, 15⟩ ⟨2027, 1, 16⟩ = .ja := by decide +kernel

/-- Handbetrieben bis 20 kg: keine Überprüfung vorgeschrieben, also nichts versäumt. -/
example : rechtzeitig .handbetriebenBis20kg false none ⟨2027, 1, 15⟩ ⟨2030, 1, 15⟩ = .ja := by decide +kernel

/-! ### Grenztage: Monatsende, 29. Februar, 24. Dezember -/

/-- Stichtag 31. August 2026: Ende 30. November 2026 (Montag). -/
example : rechtzeitig .uebrige false none ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = .ja := by decide +kernel
example : rechtzeitig .uebrige false none ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = .nein := by decide +kernel

/-- Vom 29. Februar 2028: nach einem Jahr der 28. Februar 2029, nach vier Jahren wieder ein 29. Februar. -/
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 1 = ⟨2029, 2, 28⟩ := by decide
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 4 = ⟨2032, 2, 29⟩ := by decide

/-- Ende am 24. Dezember 2026 (Donnerstag): an dem Tag rechtzeitig; bis zum Montag, 28. Dezember, offen; danach zu spät. -/
example : rechtzeitig .uebrige false none ⟨2026, 9, 24⟩ ⟨2026, 12, 24⟩ = .ja := by decide +kernel
example : rechtzeitig .uebrige false none ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = .offen := by decide +kernel
example : rechtzeitig .uebrige false none ⟨2026, 9, 24⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Erster Tag, als festes Datum: 27. März 2010. -/
example : intervall ⟨2010, 3, 27⟩ .gueter false none = some 24 := by decide

end AustrianLawLean.OoeAufzG.Pruefung
