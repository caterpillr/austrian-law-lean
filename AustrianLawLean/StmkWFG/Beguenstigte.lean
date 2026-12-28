import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: nahestehende und begünstigte Personen, Jungfamilie (§ 2 Z 9, 12, 13)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer `20000948`), abgefragt am 28. Dezember 2026. § 2 in der
Fassung ab 1. September 2025 (`LST40034350`), § 35 (`LST40032910`). Die Fassung davor (`LST40032909`, mit Stand 31. August 2025 gelesen) unterscheidet sich im Text
nur durch die frühere Z 15 über die männliche Form. Z 12 lautet in der Fassung mit Stand 1. Juni 2015 (`LST40018079`) gleich.

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 2 Z 9 lit g** (`LST40034350`): „Pflegekinder gelten dann als nahestehende Personen, wenn ein längerer, etwa zwei Jahre dauernder
  Aufenthalt am Pflegeplatz bereits vorliegt und eine Bestätigung der Bezirksverwaltungsbehörde beigebracht wird, daß es sich voraussichtlich
  um einen Dauerpflegeplatz handelt“
* **§ 2 Z 12 lit b:** „deren jährliches Einkommen (Familieneinkommen) 30.000 Euro bei Förderungen gemäß § 21 34.000 Euro nicht überschreitet.
  Diese Beträge erhöhen sich für die zweite im Haushalt lebende nahestehende Person um 50 %, für jede weitere derartige Person um 4.000 Euro.
  Bei Überschreitung der Beträge für Eigenheime und Förderungen gemäß § 21 um jeweils 800 Euro verringert sich die Förderungshöhe um jeweils
  20 Prozentpunkte.“
* **§ 2 Z 12 lit d:** „Ausnahmen sind mit Zustimmung des Landes nur dann zulässig, wenn sie die bisherige Wohnung aus beruflichen Gründen für
  sich selbst dringend benötigt oder wenn Verwandte in gerader Linie diese Wohnung zur Befriedigung ihres dringenden Wohnbedürfnisses
  regelmäßig verwenden“
* **§ 2 Z 13 lit a:** „ein Ehepaar mit oder ohne Kinder oder eine eingetragene Partnerschaft, wenn beide Ehegatten oder beide eingetragene
  Partnerinnen bzw. Partner das 40. Lebensjahr noch nicht vollendet haben und ein Ehegatte bzw. eine Ehegattin oder eine eingetragene
  Partnerin bzw. ein eingetragener Partner das 35. Lebensjahr noch nicht vollendet hat“

* **§ 1 der Einkommensgrenzenanpassungsverordnung LGBl. Nr. 92/2023** (`LST40031274`, Auszug): „Die in § 2 Z 12 Steiermärkisches
  Wohnbauförderungsgesetz 1993 festgesetzten Beträge werden wie folgt angepasst“; § 2 (`LST40031275`): Inkrafttreten mit 30. September 2023.
* **§ 1 Abs 2** (`LST40032908`): „Auf die Gewährung einer Förderung besteht kein Rechtsanspruch. Mit der Erteilung der Förderungszusicherung
  erwirbt der Förderungswerber einen im ordentlichen Rechtsweg durchsetzbaren Rechtsanspruch auf Förderung in der zugesicherten Höhe und
  Art.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Beträge

§ 2 Z 12 lit b nennt die Beträge des Gesetzestexts (`betraegeGesetzestext`); die Landesregierung passt sie durch Verordnung an. Gelesen sind
(`betraege`, Beträge in Euro: Grundbetrag / bei § 21 / je weitere Person / Stufe):

| ab | LGBl. | Gesetzesnummer, §§ 1 und 2 | Beträge |
|---|---|---|---|
| 22. Juli 2008 | Nr. 75/2008 | 20000373, `LST40006375`, `LST40006376` | 34.000 / 38.600 / 4.500 / 900 |
| 8. Oktober 2019 | Nr. 76/2019 | 20001491, `LST40024800`, `LST40024801` | 40.800 / 46.300 / 5.400 / 1.080 |
| 30. September 2023 | Nr. 92/2023 | 20001767, `LST40031274`, `LST40031275` | 49.600 / 56.300 / 6.570 / 1.310 |

Vor dem 22. Juli 2008 (auch die frühere Anpassung LGBl. Nr. 20/1995) sind die Beträge nicht gelesen: `none`. Spätere Verordnungen als LGBl.
Nr. 92/2023 sind bis zum 28. Dezember 2026 nicht gefunden. Ob der Tag des Ansuchens oder der Zusicherung über die anzuwendenden Beträge
entscheidet, sagen Gesetz und Verordnungen nicht; `stichtag` ist der Tag, den der Aufrufer für maßgeblich hält (**offene Lesart**).

Auf eine Förderung besteht kein Rechtsanspruch (§ 1 Abs 2); erfüllte Grenzen heißen nur, dass das Einkommen nicht entgegensteht.

## Geltungsbeginn

Die Funktionen zu Z 12 antworten ab dem 1. Jänner 2002 (§ 56 Abs 14: Änderung der Z 12 lit b durch LGBl. Nr. 53/2001; `hoeheProzent` mit den
verordneten Beträgen erst ab dem 22. Juli 2008), § 35 Abs 2 ab dem 8. Oktober 2004 (seither unveränderter Wortlaut, RIS, Fassung zum 24. Juli
2024 gelesen), Z 9 lit g ab dem
31. Dezember 2014 (§ 56 Abs 28), Z 13 ab dem 25. Juli 2024 (§ 56 Abs 41, LGBl. Nr. 80/2024), davor `none`. § 55 Abs 4 wendet § 2 Z 12
sinngemäß auch auf Förderungen nach den früheren Wohnbauförderungsgesetzen an.

## Rechtsprechung

Keine Rechtssätze gefunden. Abgefragt (28. 12. 2026): `ris.py judikatur "Stmk WFG 1993 §2"` bei `Justiz` und `Vwgh` (je 0 Treffer).

## Befunde

* **Die Einkommensgrenzen stehen nicht im Gesetzestext** (`betraege`): Sie sind durch Verordnung angepasst, ab 30. September 2023 auf 49.600
  Euro für eine Person.
* **Die Erhöhung für „die zweite im Haushalt lebende nahestehende Person“ hat zwei Lesarten** (`lesarten_unterscheiden_stmk_wfg`): Gemeint sein kann die
  zweite nahestehende Person oder die zweite Person im Haushalt, also die erste nahestehende. Bei genau einer nahestehenden Person liegen die
  Grenzen um die Hälfte des Grundbetrags auseinander; das Modell antwortet dazwischen mit `offen`.
* **Ab fünf vollen Stufen über der Grenze bleibt keine Förderung** (`ab_fuenf_stufen_keine_foerderung`): fünf Stufen zu je 20 Prozentpunkten;
  seit 30. September 2023 sind das 6.550 Euro.
* **Ob eine angefangene Stufe schon zählt, ist offen** (`angefangene_stufe_offen`): Der Text sagt „um jeweils“.

## Nicht modelliert

* § 2 Z 1 bis 8, 11 und 14 (Begriffe Wohnung, Eigenheim, Nutzfläche, Familieneinkommen): Die Module nehmen sie als Eingabe.
* § 2 Z 10 (Einkommensbegriff): Das Einkommen ist eine Zahl in Cent; was dazuzählt und was außer Ansatz bleibt, entscheidet der Aufrufer.
* § 35 Abs 1 (V. Hauptstück): Bei der Förderung der Hausstandsgründung sind Familien mit drei oder mehr Kindern, Familien mit einem
  behinderten Kind und Schwerbehinderte (mindestens 80 %) unter 40 den Jungfamilien gleichgestellt; `jungfamilie` prüft nur § 2 Z 13.
* Die Durchführungsverordnung; die Verordnungen zu den Einkommensgrenzen vor dem 22. Juli 2008.
* @nicht-modelliert 20000948/p35/abs1: wer für die Hausstandsgründung gefördert werden kann; gerechnet ist nur die Jahresfrist des Abs 2.
* @nicht-modelliert 20000948/p2/t1: Einleitungssatz.
* @nicht-modelliert 20000948/p2/z1: Begriff Wohnung (Nutzfläche); Eingabe.
* @nicht-modelliert 20000948/p2/z2: entfallen.
* @nicht-modelliert 20000948/p2/z3: geförderte Wohnung; Eingabe.
* @nicht-modelliert 20000948/p2/z4: Begriff Eigenheim; Eingabe.
* @nicht-modelliert 20000948/p2/z5: Begriff Wohnheim; Eingabe.
* @nicht-modelliert 20000948/p2/z6: normale Ausstattung; technische Anforderung.
* @nicht-modelliert 20000948/p2/z7: Berechnung der Nutzfläche; die Fläche ist Eingabe.
* @nicht-modelliert 20000948/p2/z8: Baukostenanteil nach dem Berechnungsschlüssel, der nicht hier steht.
* @nicht-modelliert 20000948/p2/z9/satz1: Aufzählung der Angehörigen; die Zahl der nahestehenden Personen ist Eingabe.
* @nicht-modelliert 20000948/p2/z9/lita: Aufzählung der Angehörigen; die Zahl der nahestehenden Personen ist Eingabe.
* @nicht-modelliert 20000948/p2/z9/litb: Aufzählung der Angehörigen; die Zahl der nahestehenden Personen ist Eingabe.
* @nicht-modelliert 20000948/p2/z9/litc: Aufzählung der Angehörigen; die Zahl der nahestehenden Personen ist Eingabe.
* @nicht-modelliert 20000948/p2/z9/litd: Aufzählung der Angehörigen; die Zahl der nahestehenden Personen ist Eingabe.
* @nicht-modelliert 20000948/p2/z9/lite: Aufzählung der Angehörigen; die Zahl der nahestehenden Personen ist Eingabe.
* @nicht-modelliert 20000948/p2/z9/litf: Aufzählung der Angehörigen; die Zahl der nahestehenden Personen ist Eingabe.
* @nicht-modelliert 20000948/p2/z10: Einkommensbegriff; das Einkommen ist Eingabe in Cent.
* @nicht-modelliert 20000948/p2/z11: Familieneinkommen als Summe; Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Z 9, 12, 13 und § 35 Abs 2 Stmk WFG 1993 samt Einkommensgrenzen der Verordnungen | `lesarten_unterscheiden_stmk_wfg`, `ab_fuenf_stufen_keine_foerderung`, `angefangene_stufe_offen`

namespace AustrianLawLean.StmkWFG.Beguenstigte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen

/-- Beginn der Änderung des § 2 Z 12 lit b (§ 56 Abs 14). -/
def fassungZ12 : Datum := ⟨2002, 1, 1⟩
/-- Beginn der Änderung des § 2 Z 9 lit g (§ 56 Abs 28). -/
def fassungZ9g : Datum := ⟨2014, 12, 31⟩
/-- Beginn der Änderung des § 2 Z 13 (§ 56 Abs 41). -/
def fassungZ13 : Datum := ⟨2024, 7, 25⟩
/-- § 35 Abs 2 unverändert seit der Novelle LGBl. Nr. 57/2004. -/
def fassung35 : Datum := ⟨2004, 10, 8⟩

/-! ## Pflegekinder (§ 2 Z 9 lit g) -/

/-- § 2 Z 9 lit g: Gilt ein Pflegekind als nahestehende Person? `laengererAufenthalt` ist die Wertung ‚ein längerer, etwa zwei Jahre
    dauernder Aufenthalt am Pflegeplatz liegt bereits vor‘; `bestaetigung` die Bestätigung der Bezirksverwaltungsbehörde. `none` vor dem
    31. Dezember 2014.
    @key p2/z9/litg -/
def pflegekindNahestehend (stichtag : Datum) (laengererAufenthalt : Wertung) (bestaetigung : Bool) : Option Wertung :=
  if Datum.lt stichtag fassungZ9g then none
  else some (if bestaetigung then laengererAufenthalt else .nein)

/-! ## Einkommensgrenze der begünstigten Person (§ 2 Z 12 lit b) -/

/-- Die Beträge des § 2 Z 12 lit b in Cent. Sie können verändert werden; deshalb ohne Voreinstellung. -/
structure Betraege where
  /-- Grundbetrag ohne Förderung nach § 21. -/
  grund : Nat
  /-- Grundbetrag bei Förderungen nach § 21. -/
  grundErsterwerb : Nat
  /-- Zuschlag für jede weitere nahestehende Person. -/
  jeWeitere : Nat
  /-- Stufe der Kürzung („um jeweils“) in Cent. -/
  stufe : Nat
  deriving DecidableEq, Repr

/-- Die im Gesetzestext genannten Beträge (30.000, 34.000, 4.000 und 800 Euro). -/
def betraegeGesetzestext : Betraege := ⟨3000000, 3400000, 400000, 80000⟩

/-- Die am `stichtag` durch Verordnung angepassten Beträge (LGBl. Nr. 75/2008, 76/2019, 92/2023), siehe Kopf; `none` vor dem 22. Juli 2008. -/
def betraege (stichtag : Datum) : Option Betraege :=
  if Datum.lt stichtag ⟨2008, 7, 22⟩ then none
  else if Datum.lt stichtag ⟨2019, 10, 8⟩ then some ⟨3400000, 3860000, 450000, 90000⟩
  else if Datum.lt stichtag ⟨2023, 9, 30⟩ then some ⟨4080000, 4630000, 540000, 108000⟩
  else some ⟨4960000, 5630000, 657000, 131000⟩

/-- Wer mit „die zweite im Haushalt lebende nahestehende Person“ gemeint ist. -/
inductive Lesart where
  /-- Die zweite nahestehende Person: Die Erhöhung um 50 % setzt zwei nahestehende Personen voraus. -/
  | zweiteNahestehende
  /-- Die zweite Person im Haushalt: Schon die erste nahestehende Person erhöht um 50 %. -/
  | zweitePersonImHaushalt
  deriving DecidableEq, Repr

/-- § 2 Z 12 lit b: Einkommensgrenze in Cent bei `n` im Haushalt lebenden nahestehenden Personen. -/
def grenzeCent (b : Betraege) (ersterwerb : Bool) (n : Nat) : Lesart → Nat
  | l =>
    let g := if ersterwerb then b.grundErsterwerb else b.grund
    let schwelle := match l with
      | .zweiteNahestehende => 2
      | .zweitePersonImHaushalt => 1
    if n < schwelle then g else g + g / 2 + (n - schwelle) * b.jeWeitere

/-- Verbleibende Förderungshöhe in Prozent nach `stufen` Kürzungsstufen. -/
def restProzent (stufen : Nat) : Nat := 100 - 20 * stufen

/-- § 2 Z 12 lit b Satz 3: Förderungshöhe in Prozent bei Eigenheimen und Förderungen nach § 21, als Spanne `(mindestens, höchstens)`.
    Die Spanne entsteht, weil offen ist, ob eine angefangene Stufe (`stufe` Cent) schon zählt. -/
def hoehenSpanne (stufe einkommenCent grenze : Nat) : Nat × Nat :=
  let ueber := einkommenCent - grenze
  (restProzent ((ueber + stufe - 1) / stufe), restProzent (ueber / stufe))

/-- Für welches Vorhaben die Grenze gilt. -/
inductive Foerderfall where
  /-- Errichtung eines Eigenheimes: Überschreitung kürzt die Förderungshöhe. -/
  | eigenheim
  /-- Förderung nach § 21 (Ersterwerb): höhere Grenze, Überschreitung kürzt. -/
  | ersterwerb
  /-- Alle anderen Förderungen: Die Grenze darf nicht überschritten werden. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 2 Z 12 lit b nach einer Lesart: Spanne der Förderungshöhe in Prozent; bei sonstigen Förderungen 100 oder 0. -/
def hoeheNachLesart (b : Betraege) (f : Foerderfall) (einkommenCent n : Nat) (l : Lesart) : Nat × Nat :=
  let grenze := grenzeCent b (f == .ersterwerb) n l
  match f with
  | .sonstige => if einkommenCent ≤ grenze then (100, 100) else (0, 0)
  | _ => hoehenSpanne b.stufe einkommenCent grenze

/-- § 2 Z 12 lit b mit den am `stichtag` verordneten Beträgen über beide Lesarten: kleinster und größter Prozentsatz. `none` vor dem
    22. Juli 2008.
    @key p2/z12 -/
def hoeheProzent (stichtag : Datum) (f : Foerderfall) (einkommenCent n : Nat) : Option (Nat × Nat) :=
  (betraege stichtag).map fun b =>
    let a := hoeheNachLesart b f einkommenCent n .zweiteNahestehende
    let c := hoeheNachLesart b f einkommenCent n .zweitePersonImHaushalt
    (min a.1 c.1, max a.2 c.2)

/-! ## Hausstandsgründung (§ 35 Abs 2) -/

/-- § 35 Abs 2: Liegt der Erwerb der ersten gemeinsamen Wohnung am Tag des Ansuchens nicht länger als ein Jahr zurück? Ob der Tag des
    Ansuchens zählt, sagt der Text nicht (**Lesart**). Nach Ablauf eines Jahres rettet nur ein besonders begründeter Härtefall (`haertefall`);
    ob er vorliegt, ist eine Wertung, und die zu fördernden Aufwendungen dürfen auch dann nicht länger als ein Jahr zurückliegen. Am freien
    Tag nach dem Jahresende ist offen. „Kann gewährt werden“: ein `ja` betrifft nur diese Frist. `none` vor dem 8. Oktober 2004 und für ein
    Ansuchen vor dem Erwerb.
    @key p35/abs2 -/
def hausstandErwerbRechtzeitig (erwerb ansuchen : Datum) (haertefall : Wertung) : Option Wertung :=
  if Datum.lt ansuchen fassung35 || Datum.lt ansuchen erwerb then none
  else some (Wertung.oder (Fristende.rechtzeitigAvgOderArt5 (erwerb.plusJahre 1) ansuchen) (Wertung.und haertefall .offen))

/-- Ist das Einkommen nach § 2 Z 12 lit b unschädlich? `ja`: volle Höhe nach beiden Lesarten; `nein`: keine Förderung nach beiden;
    `offen` sonst, auch bei gekürzter Höhe: Lit b sagt nur, dass sich die Förderungshöhe verringert, nicht, ob die Person dann noch
    als begünstigt gilt. -/
def einkommenUnschaedlich : Nat × Nat → Wertung
  | (mindestens, hoechstens) => if mindestens = 100 then .ja else if hoechstens = 0 then .nein else .offen

/-- § 2 Z 12: die vier Merkmale der begünstigten Person. `einkommen` ist das Ergebnis aus lit b; `verpflichtetZurNutzung` (lit c) und
    `verpflichtetZurAufgabe` (lit d, Aufgabe binnen sechs Monaten nach Bezug) sind die Erklärungen. Ohne die Verpflichtung zur Aufgabe
    kommt es auf die Ausnahme nach lit d Satz 2 an (`ausnahme`, das Ergebnis von `altwohnungBehalten`). `none` vor dem 1. Jänner 2002.
    Wer keine bisherige Wohnung hat, muss nichts aufgeben: Die Eingabe zur Aufgabe ist dann `true`.
    @key p2/z12 -/
def beguenstigt (stichtag : Datum) (volljaehrig : Bool) (einkommen : Wertung) (verpflichtetZurNutzung verpflichtetZurAufgabe : Bool)
    (ausnahme : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassungZ12 then none
  else some (Wertung.und (if volljaehrig && verpflichtetZurNutzung then einkommen else .nein)
    (if verpflichtetZurAufgabe then .ja else ausnahme))

/-- § 2 Z 12 lit d Satz 2: Darf die bisherige Wohnung behalten werden? „Nur dann zulässig, wenn“ nennt notwendige Bedingungen: Fehlen sie,
    `nein`; sind sie erfüllt, sagt der Text nicht, dass die Ausnahme zu bewilligen ist (`offen`). `none` vor dem 1. Jänner 2002.
    @key p2/z12 -/
def altwohnungBehalten (stichtag : Datum) (zustimmungDesLandes beruflichDringendBenoetigt verwandteGeraderLinieNutzen : Bool) :
    Option Wertung :=
  if Datum.lt stichtag fassungZ12 then none
  else some (if zustimmungDesLandes && (beruflichDringendBenoetigt || verwandteGeraderLinieNutzen) then .offen else .nein)

/-! ## Jungfamilie (§ 2 Z 13) -/

/-- § 2 Z 13: Wer als Jungfamilie in Betracht kommt. `kind`: ein haushaltszugehöriges eigenes oder adoptiertes Kind, für das
    Familienbeihilfe bezogen wird. -/
inductive Haushalt where
  /-- lit a: Ehepaar oder eingetragene Partnerschaft, mit oder ohne Kinder. -/
  | paar (geburtA geburtB : Datum)
  /-- lit b: Lebensgefährten. -/
  | lebensgefaehrten (geburtA geburtB : Datum) (kind : Bool)
  /-- lit c: Alleinstehende. -/
  | alleinstehend (geburt : Datum) (kind : Bool)
  deriving DecidableEq, Repr

/-- Hat die Person am Stichtag das `n`-te Lebensjahr noch nicht vollendet? Lesart: Es ist mit dem Beginn des `n`-ten Geburtstags
    vollendet. -/
def unter (n : Nat) (geburt stichtag : Datum) : Bool :=
  !Datum.vollendetAmAnfang geburt stichtag n

/-- Beide unter 40, eine Person unter 35. -/
def paarJung (a b stichtag : Datum) : Bool :=
  unter 40 a stichtag && unter 40 b stichtag && (unter 35 a stichtag || unter 35 b stichtag)

/-- § 2 Z 13: Jungfamilie am Stichtag (ohne die Gleichstellung nach § 35 Abs 1). `none` vor dem 25. Juli 2024.
    @key p2/z13 -/
def jungfamilie (stichtag : Datum) (h : Haushalt) : Option Bool :=
  if Datum.lt stichtag fassungZ13 then none
  else some (match h with
    | .paar a b => paarJung a b stichtag
    | .lebensgefaehrten a b kind => kind && paarJung a b stichtag
    | .alleinstehend g kind => kind && unter 40 g stichtag)

/-! ## Sätze -/

/-- Die beiden Lesarten geben bei genau einer nahestehenden Person verschiedene Grenzen. -/
theorem lesarten_unterscheiden_stmk_wfg :
    grenzeCent betraegeGesetzestext false 1 .zweiteNahestehende = 3000000
      ∧ grenzeCent betraegeGesetzestext false 1 .zweitePersonImHaushalt = 4500000 := by decide

/-- Ohne nahestehende Person stimmen die Lesarten überein, für alle Beträge. -/
theorem lesarten_gleich_ohne_angehoerige (b : Betraege) (e : Bool) :
    grenzeCent b e 0 .zweiteNahestehende = grenzeCent b e 0 .zweitePersonImHaushalt := rfl

/-- Die Lesart „zweite Person im Haushalt“ gibt nie eine niedrigere Grenze, wenn der Zuschlag je weiterer Person höchstens die Hälfte
    des Grundbetrags ist (wie bei den Beträgen des Gesetzestexts). -/
theorem zweite_person_nie_niedriger (b : Betraege) (e : Bool) (n : Nat)
    (h : b.jeWeitere ≤ (if e then b.grundErsterwerb else b.grund) / 2) :
    grenzeCent b e n .zweiteNahestehende ≤ grenzeCent b e n .zweitePersonImHaushalt := by
  cases e <;> simp only [grenzeCent] at h ⊢ <;> match n with
  | 0 => simp
  | 1 => simp
  | k + 2 =>
    simp only [Bool.false_eq_true, ite_false, ite_true] at h ⊢
    have h1 : ¬ k + 2 < 2 := by omega
    have h2 : ¬ k + 2 < 1 := by omega
    simp only [h1, h2, ite_false]
    have h3 : k + 2 - 1 = (k + 2 - 2) + 1 := by omega
    rw [h3, Nat.add_mul]
    omega

/-- Ab fünf vollen Stufen über der Grenze bleibt von der Förderungshöhe nichts, für jede Stufe, Grenze und jedes Einkommen. -/
theorem ab_fuenf_stufen_keine_foerderung (s e g : Nat) (hs : 0 < s) (h : g + 5 * s ≤ e) : hoehenSpanne s e g = (0, 0) := by
  have h1 : 5 ≤ (e - g) / s := (Nat.le_div_iff_mul_le hs).mpr (by omega)
  have h2 : 5 ≤ (e - g + s - 1) / s := (Nat.le_div_iff_mul_le hs).mpr (by omega)
  simp only [hoehenSpanne, restProzent, Prod.mk.injEq]
  omega

example : hoehenSpanne 80000 3400000 3000000 = (0, 0) := ab_fuenf_stufen_keine_foerderung _ _ _ (by decide) (by decide)

/-- Bis zur Grenze volle Höhe, für jede Stufe und Grenze. -/
theorem bis_zur_grenze_voll (s e g : Nat) (hs : 0 < s) (h : e ≤ g) : hoehenSpanne s e g = (100, 100) := by
  have h0 : e - g = 0 := by omega
  have h1 : (s - 1) / s = 0 := Nat.div_eq_of_lt (by omega)
  simp [hoehenSpanne, restProzent, h0, h1]

example : hoehenSpanne 80000 3000000 3000000 = (100, 100) := bis_zur_grenze_voll _ _ _ (by decide) (by decide)

/-- Seit 30. September 2023 (Grenze 49.600, Stufe 1.310 Euro): ein Cent darüber 80 oder 100 Prozent, genau 1.310 Euro darüber 80 Prozent. -/
theorem angefangene_stufe_offen :
    hoehenSpanne 131000 4960001 4960000 = (80, 100) ∧ hoehenSpanne 131000 5091000 4960000 = (80, 80)
      ∧ hoehenSpanne 131000 5091001 4960000 = (60, 80) := by decide

/-- Ein höheres Einkommen erhöht weder die untere noch die obere Förderungshöhe. -/
theorem hoehe_faellt (s e e' g : Nat) (h : e ≤ e') :
    (hoehenSpanne s e' g).1 ≤ (hoehenSpanne s e g).1 ∧ (hoehenSpanne s e' g).2 ≤ (hoehenSpanne s e g).2 := by
  have h1 : (e - g + s - 1) / s ≤ (e' - g + s - 1) / s := Nat.div_le_div_right (by omega)
  have h2 : (e - g) / s ≤ (e' - g) / s := Nat.div_le_div_right (by omega)
  simp only [hoehenSpanne, restProzent]
  omega

example : (hoehenSpanne 80000 3200000 3000000).1 ≤ (hoehenSpanne 80000 3100000 3000000).1 :=
  (hoehe_faellt 80000 3100000 3200000 3000000 (by decide)).1

/-! ## Beispiele -/

example : hoeheProzent ⟨2026, 3, 1⟩ .eigenheim 4960000 0 = some (100, 100) := by decide
example : hoeheProzent ⟨2026, 3, 1⟩ .sonstige 4960001 0 = some (0, 0) := by decide
example : hoeheProzent ⟨2026, 3, 1⟩ .sonstige 6000000 1 = some (0, 100) := by decide
example : hoeheProzent ⟨2026, 3, 1⟩ .ersterwerb 5630000 0 = some (100, 100) := by decide
example : hoeheProzent ⟨2008, 7, 21⟩ .eigenheim 3000000 0 = none := by decide

/-- Der Unterschied zu den Beträgen des Gesetzestexts: 40.000 Euro allein sind 2026 voll unschädlich, nach dem Gesetzestext allein wäre
    nichts mehr zu fördern. -/
example : hoeheProzent ⟨2026, 3, 1⟩ .eigenheim 4000000 0 = some (100, 100) ∧
    hoeheNachLesart betraegeGesetzestext .eigenheim 4000000 0 .zweiteNahestehende = (0, 0) := by decide

/-- Stichtage an den Grenzen der Verordnungen. -/
example : betraege ⟨2019, 10, 7⟩ = some ⟨3400000, 3860000, 450000, 90000⟩ ∧
    betraege ⟨2019, 10, 8⟩ = some ⟨4080000, 4630000, 540000, 108000⟩ ∧
    betraege ⟨2023, 9, 29⟩ = some ⟨4080000, 4630000, 540000, 108000⟩ ∧
    betraege ⟨2023, 9, 30⟩ = some ⟨4960000, 5630000, 657000, 131000⟩ := by decide

/-- § 35 Abs 2: Erwerb am 4. März 2030: am 4. März 2031 rechtzeitig, danach nur im Härtefall (offen). -/
example : hausstandErwerbRechtzeitig ⟨2030, 3, 4⟩ ⟨2031, 3, 4⟩ .nein = some .ja ∧
    hausstandErwerbRechtzeitig ⟨2030, 3, 4⟩ ⟨2031, 3, 5⟩ .nein = some .nein ∧
    hausstandErwerbRechtzeitig ⟨2030, 3, 4⟩ ⟨2031, 3, 5⟩ .ja = some .offen ∧
    hausstandErwerbRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 3⟩ .ja = none := by decide +kernel
example : grenzeCent betraegeGesetzestext false 3 .zweiteNahestehende = 4900000 := by decide
example : einkommenUnschaedlich (100, 100) = .ja := by decide
example : einkommenUnschaedlich (0, 0) = .nein := by decide
example : einkommenUnschaedlich (0, 100) = .offen := by decide
example : einkommenUnschaedlich (80, 80) = .offen := by decide
example : beguenstigt ⟨2026, 3, 1⟩ true .ja true true .nein = some .ja := by decide
example : beguenstigt ⟨2026, 3, 1⟩ false .ja true true .nein = some .nein := by decide
example : beguenstigt ⟨2026, 3, 1⟩ true .ja false true .nein = some .nein := by decide
example : beguenstigt ⟨2026, 3, 1⟩ true .ja true false .nein = some .nein := by decide
example : beguenstigt ⟨2001, 12, 31⟩ true .ja true true .nein = none := by decide
example : beguenstigt ⟨2026, 3, 1⟩ true .ja true false .offen = some .offen := by decide
example : altwohnungBehalten ⟨2026, 3, 1⟩ false true true = some .nein := by decide
example : altwohnungBehalten ⟨2026, 3, 1⟩ true false false = some .nein := by decide
example : altwohnungBehalten ⟨2026, 3, 1⟩ true true false = some .offen := by decide
example : altwohnungBehalten ⟨2026, 3, 1⟩ true false true = some .offen := by decide
example : pflegekindNahestehend ⟨2026, 3, 1⟩ .ja true = some .ja := by decide
example : pflegekindNahestehend ⟨2026, 3, 1⟩ .ja false = some .nein := by decide
example : pflegekindNahestehend ⟨2014, 12, 30⟩ .ja true = none := by decide
example : jungfamilie ⟨2026, 6, 1⟩ (.paar ⟨1986, 6, 2⟩ ⟨1991, 6, 2⟩) = some true := by decide +kernel
example : jungfamilie ⟨2026, 6, 2⟩ (.paar ⟨1986, 6, 2⟩ ⟨1991, 6, 2⟩) = some false := by decide +kernel
example : jungfamilie ⟨2026, 6, 2⟩ (.paar ⟨1987, 1, 1⟩ ⟨1991, 6, 2⟩) = some false := by decide +kernel
example : jungfamilie ⟨2026, 6, 1⟩ (.lebensgefaehrten ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ false) = some false := by decide +kernel
example : jungfamilie ⟨2026, 6, 1⟩ (.lebensgefaehrten ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ true) = some true := by decide +kernel
example : jungfamilie ⟨2026, 6, 1⟩ (.alleinstehend ⟨1986, 6, 2⟩ true) = some true := by decide +kernel
example : jungfamilie ⟨2026, 6, 2⟩ (.alleinstehend ⟨1986, 6, 2⟩ true) = some false := by decide +kernel
example : jungfamilie ⟨2026, 6, 1⟩ (.alleinstehend ⟨2000, 1, 1⟩ false) = some false := by decide +kernel
example : jungfamilie ⟨2024, 7, 24⟩ (.alleinstehend ⟨2000, 1, 1⟩ true) = none := by decide +kernel

/-- Beträge ab 22. Juli 2008; genau an der Grenze ungekürzt. -/
example : betraege ⟨2008, 7, 21⟩ = none ∧
    (betraege ⟨2008, 7, 22⟩).isSome = true ∧
    hoeheProzent ⟨2026, 3, 1⟩ .sonstige 4960000 0 = some (100, 100) ∧
    hoeheProzent ⟨2026, 3, 1⟩ .sonstige 4960001 0 = some (0, 0) := by decide +kernel

end AustrianLawLean.StmkWFG.Beguenstigte
