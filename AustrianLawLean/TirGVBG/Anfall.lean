import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# G-VBG 2012 Tirol: Anfall, Auszahlung, Altersteilzeit, Sabbatical, Dienstwohnung (§§ 49a, 49b, 50, 51, 52, 67)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
27. Dezember 2026. § 49a `LTI40053709` (seit 1. Jänner 2026), § 49b `LTI40041545` (seit 1. Jänner 2019), § 50 `LTI40032236`
(seit 1. Jänner 2012), § 51 `LTI40055644` (seit 1. September 2026), § 52 `LTI40051657` (seit 1. Jänner 2025), § 67 `LTI40032254`
(seit 1. Jänner 2012), § 155 `LTI40053738` (Übergang Altersteilzeit),
§ 38 `LTI40032224`.

**§ 49a G-VBG:** Abs 1 „in der Höhe von 50 v. H. des Unterschiedsbetrages“; Abs 2: übersteigt die Summe aus dem
herabgesetzten Entgelt und dem Entgeltausgleich die Höchstbeitragsgrundlage, „so ist der Entgeltausgleich so zu kürzen,
dass die Summe die Höchstbeitragsgrundlage nicht übersteigt.“ Abs 4: kein Entgeltausgleich für Zeiträume, in denen „die
Gemeinde aus Gründen, die vom Vertragsbediensteten zu vertreten sind, keinen Anspruch auf Altersteilzeitgeld hat“.
**§ 155:** Bei vor dem 1. Jänner 2026 begonnener Altersteilzeit sind die §§ 32a Abs 1 und 3 und 49a Abs 1 „in der am
31. Dezember 2025 geltenden Fassung weiter anzuwenden.“

**§ 49b G-VBG:** Abs 1 während der Rahmenzeit das Monatsentgelt einschließlich Sonderzahlungen „im Ausmaß von 80 v. H.“;
Abs 2 in der Freistellung Jubiläumszuwendung und Kinderzulage wie ohne Sabbatical, „jedoch besteht kein Anspruch auf
Nebengebühren, Vergütungen und Abgeltungen.“

**§ 50 G-VBG:** Abs 1 „beginnt mit dem Tag des Dienstantrittes.“ Abs 3 nach verschuldetem Austritt: „Für die ersten drei
Monate dieses Zeitraumes hat die Einrechnung zu unterbleiben.“ Abs 4 „entfällt auf jeden Kalendertag der verhältnismäßige
Teil des entsprechenden Monatsentgeltes.“

**§ 51 G-VBG:** Abs 1 „am 15. eines jeden Monats für den laufenden Kalendermonat, spätestens aber am Ende des
Dienstverhältnisses“; Abs 2 Sonderzahlungen am 15. März, 15. Juni, 15. September und 15. November, bei früherem Ende
„binnen einem Monat nach der Beendigung“; Abs 4 „kaufmännisch zu runden“.

**§ 52 G-VBG:** Abs 5 ist die Abwesenheit aus einem anderen Grund als Urlaub oder Dienstunfall länger als ein Monat, „so
ruht die pauschalierte Nebengebühr vom Beginn des letzten Tages dieser Frist an bis zum Ablauf des letzten Tages der
Abwesenheit vom Dienst.“ Abs 6 Neubemessung bei Erhöhung „mit dem auf die Änderung folgenden Monatsersten, in allen
anderen Fällen mit dem auf die Beschlussfassung folgenden Monatsersten“; Abs 7 bei Teilzeit keine pauschalierten
Nebengebühren nach Abs 1 lit a, c, f und g.

**§ 67 G-VBG:** Abs 5 Räumung innerhalb der ortsüblichen Frist; sie kann „bis auf einen Monat herabgesetzt werden“, eine
Verlängerung „bis auf insgesamt ein Jahr ist zulässig“.

**Geltungsbereich (§ 1 G-VBG):** vorausgesetzt, nicht geprüft. Beträge in Cent.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in den Rechtssätzen (Norm) der Justiz und des LVwG nach § 50 und nach dem Gesetz insgesamt:
keine Treffer.

## Geltungsbeginn

Funktionen mit Stichtag geben vor dem Beginn der modellierten Fassung `none` (§ 49a: Altersteilzeit ab 1. Jänner 2026;
§ 49b: 2019; § 51: 1. September 2026; § 52: 2025). § 49a alte Fassung ist nicht modelliert.

## Befunde

* **Ein Monat Abwesenheit ist ein Grenztag (`ruht_grenztag_offen`):** Ob die pauschalierte Nebengebühr am gleichbezeichneten
  Tag des Folgemonats minus eins oder erst an diesem Tag ruht, hängt an der Zählweise der Monatsfrist, die § 52 Abs 5 nicht
  nennt.
* **Die vierte Sonderzahlung kommt schon im November (`sonderzahlung_viertes_quartal`).**
* **Der Entgeltausgleich sinkt, nicht das Entgelt, wenn die Höchstbeitragsgrundlage erreicht wird
  (`ausgleich_nie_ueber_grundlage`).**

## Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)

**Sonderzahlung beim Ausscheiden:** § 38 sagt „im Monat des Ausscheidens fällig“, § 51 Abs 2 erlaubt die Auszahlung „binnen
einem Monat nach der Beendigung“ (`sonderzahlungNachEndeBis`).

## Nicht modelliert

* §§ 134 bis 136 (Überstunden, Zuschlagspauschale und Rufbereitschaft der Ärzte im 8. Abschnitt) und § 52 Abs 1 im Zuschnitt
  des § 121 lit g.

* § 49a Abs 3, § 32a (Vereinbarung der Altersteilzeit), § 155 alte Berechnung.
* § 49b Abs 3 (Neuberechnung bei vorzeitigem Ende: der Text nennt keinen Rechenweg) und Abs 4 (Abfertigung), § 92a
  (Vereinbarung des Sabbatical).
* § 51 Abs 3 (Konto), § 52 Abs 2 bis 4, 8 bis 10, § 67 Abs 1 bis 4, 6 und 7.
* @nicht-modelliert 20000488/p49a/abs1/satz2: Neubemessung bei geänderten Werten: neuer Aufruf.
* @nicht-modelliert 20000488/p49a/abs3: Zurechnung zum Monatsentgelt für andere Ansprüche.
* @nicht-modelliert 20000488/p49b/abs3: Neuberechnung bei vorzeitigem Ende: kein Rechenweg im Text.
* @nicht-modelliert 20000488/p49b/abs4: Abfertigung ohne Kürzung.
* @nicht-modelliert 20000488/p50/abs2: Änderungen wirken mit der Maßnahme: keine Rechenregel.
* @nicht-modelliert 20000488/p51/abs1/satz2: Vorzeitige Auszahlung aus organisatorischen Gründen.
* @nicht-modelliert 20000488/p51/abs3: Überweisung auf ein Konto.
* @nicht-modelliert 20000488/p52/abs1: Katalog der Nebengebühren; Anspruch nur neben dem Monatsentgelt.
* @nicht-modelliert 20000488/p52/abs2: Pauschalierung: Ermessen.
* @nicht-modelliert 20000488/p52/abs3: Bemessung des Pauschales: Festsetzung durch die Gemeinde.
* @nicht-modelliert 20000488/p52/abs4: Auszahlung mit dem Monatsentgelt.
* @nicht-modelliert 20000488/p52/abs6/satz1: Voraussetzung der Neubemessung ist eine Wertung (wesentliche Änderung).
* @nicht-modelliert 20000488/p52/abs8: Wiederantritt nach Karenz oder Dienst: Verweis auf § 50.
* @nicht-modelliert 20000488/p52/abs9: Sonstige Pauschalen bei Teilzeit: Ausmaß nicht bestimmt.
* @nicht-modelliert 20000488/p67/abs1: Dienstkleidung und Sachbehelfe.
* @nicht-modelliert 20000488/p67/abs2: Zuweisung einer Wohnung.
* @nicht-modelliert 20000488/p67/abs3: Zustimmung zu baulichen Veränderungen.
* @nicht-modelliert 20000488/p67/abs4: Entziehungsgründe; Befugnis des Dienstgebers.
* @nicht-modelliert 20000488/p67/abs6: Sinngemäße Geltung für Grundstücke und Garagen.
* @nicht-modelliert 20000488/p67/abs7: Angemessene Vergütung: Höhe nicht bestimmt.
-/

-- Modultabelle: §§ 49a, 49b, 50 bis 52, 67 G-VBG 2012 Tirol: Anfall, Auszahlung, Ruhen | `ausgleich_nie_ueber_grundlage`, `ruht_grenztag_offen`

namespace AustrianLawLean.TirGVBG.Anfall

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Entgeltausgleich bei Altersteilzeit (§ 49a) -/

/-- § 49a Abs 1, 2 und 4: der Entgeltausgleich in Cent. `ober` ist das durchschnittliche Entgelt der letzten zwölf Monate,
    `unter` das, das bei herabgesetzter Dienstzeit gebührt hätte, `herabgesetzt` das herabgesetzte Entgelt samt Zulagen und
    Nebengebühren. Bei Beginn vor 2026 gilt die frühere Fassung (§ 155): `none`.
    @key 20000488/p49a/abs1/satz1
    @key 20000488/p49a/abs2
    @key 20000488/p49a/abs4 -/
def entgeltausgleich (beginn : Datum) (keinAltersteilzeitgeldDurchVb : Bool) (ober unter herabgesetzt grundlage : Nat) :
    Option Rat :=
  if Datum.lt beginn ⟨2026, 1, 1⟩ then none
  else if keinAltersteilzeitgeldDurchVb then some 0
  else
    let halb : Rat := ((ober - unter : Nat) : Rat) / 2
    some (min halb ((grundlage - herabgesetzt : Nat) : Rat))

/-! ## Sabbatical (§ 49b) -/

/-- Phase der Rahmenzeit. -/
inductive Phase where
  | dienstleistung
  | freistellung
  deriving DecidableEq, Repr

/-- § 49b Abs 1: Monatsentgelt samt Sonderzahlungen im Ausmaß von 80 v. H.
    @key 20000488/p49b/abs1 -/
def sabbaticalEntgelt (stichtag : Datum) (cent : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2019, 1, 1⟩ then none else some ((cent : Rat) * 80 / 100)

/-- § 49b Abs 2: Nebengebühren, Vergütungen und Abgeltungen (`true`) gibt es nur in der Dienstleistungszeit; Kinderzulage und
    Jubiläumszuwendung in beiden Phasen.
    @key 20000488/p49b/abs2 -/
def nebengebuehrenImSabbatical : Phase → Bool
  | .dienstleistung => true
  | .freistellung => false

/-! ## Anfall und Einstellung (§ 50) -/

/-- § 50 Abs 1, 3 und 4: der Teil des Monatsentgelts (oder der Kinderzulage, Abs 5) für den Monat, in dem das Dienstverhältnis
    am Tag `antritt` beginnt: je Kalendertag der verhältnismäßige Teil. Dass nach den Tagen des Monats (nicht nach 30) geteilt
    wird, ist eine **Lesart**.
    @key 20000488/p50/abs1
    @key 20000488/p50/abs4
    @key 20000488/p50/abs5 -/
def ersterMonat (antritt : Datum) (betragCent : Nat) : Rat :=
  (betragCent : Rat) * (Datum.tageImMonat antritt.jahr antritt.monat - antritt.tag + 1 : Nat)
    / Datum.tageImMonat antritt.jahr antritt.monat

/-- § 50 Abs 3 und 4: der Teil für den Monat, in dem das Dienstverhältnis am Tag `ende` endet (bei Antritt am Ersten oder früher).
    @key 20000488/p50/abs3/satz1 -/
def letzterMonat (ende : Datum) (betragCent : Nat) : Rat :=
  (betragCent : Rat) * ende.tag / Datum.tageImMonat ende.jahr ende.monat

/-- § 50 Abs 3 Sätze 2 bis 4: der Anspruch für den `monat`ten Monat (ab 1) nach einem Austritt, den der Dienstgeber
    verschuldet hat, höchstens bis zum Monat `zeitraum`, in dem das Dienstverhältnis durch Zeitablauf oder Kündigung geendet
    hätte: was durch anderweitige Beschäftigung erworben wurde, wird erst ab dem vierten Monat eingerechnet.
    @key 20000488/p50/abs3/satz2
    @key 20000488/p50/abs3/satz3
    @key 20000488/p50/abs3/satz4 -/
def nachAustritt (verschuldenDienstgeber : Bool) (zeitraum monat betragCent anderweitigCent : Nat) : Nat :=
  if !verschuldenDienstgeber || decide (zeitraum < monat) then 0
  else if monat ≤ 3 then betragCent
  else betragCent - anderweitigCent

/-! ## Auszahlung (§ 51) -/

/-- § 51 Abs 1: der Zahltag des Monatsentgelts: der 15. des Monats, spätestens das Ende des Dienstverhältnisses. Vor dem
    1. September 2026, bei einem Monat außerhalb 1 bis 12 und bei einem Ende vor dem Monatsersten (für diesen Monat gebührt
    nichts): `none`.
    @key 20000488/p51/abs1/satz1 -/
def zahltag (jahr monat : Nat) (dienstende : Option Datum) : Option Datum :=
  if jahr < 2026 || (jahr == 2026 && monat < 9) || monat == 0 || decide (12 < monat) then none
  else match dienstende with
    | some e =>
      if Datum.lt e ⟨jahr, monat, 1⟩ then none
      else some (if Datum.lt e ⟨jahr, monat, 15⟩ then e else ⟨jahr, monat, 15⟩)
    | none => some ⟨jahr, monat, 15⟩

/-- § 51 Abs 2 Satz 1: der Zahltag der Sonderzahlung für das Kalendervierteljahr 1 bis 4. Vor dem 1. September 2026 oder für
    ein anderes Quartal: `none`.
    @key 20000488/p51/abs2/satz1 -/
def sonderzahlungstag (jahr quartal : Nat) : Option Datum :=
  if jahr < 2026 || (jahr == 2026 && quartal < 3) then none
  else match quartal with
    | 1 => some ⟨jahr, 3, 15⟩
    | 2 => some ⟨jahr, 6, 15⟩
    | 3 => some ⟨jahr, 9, 15⟩
    | 4 => some ⟨jahr, 11, 15⟩
    | _ => none

/-- § 51 Abs 2 Satz 2 und § 38: bis wann die Sonderzahlung bei einem Ende vor dem Ablauf des Kalendervierteljahres zu zahlen ist.
    Nach § 51 Abs 2 bis zu einem Monat nach der Beendigung (Fristende an einem freien Tag nach der Regel des Zivilrechts,
    **Lesart**), nach § 38 ist sie „im Monat des Ausscheidens fällig“. Das Verhältnis ist offen: früheste Lesart ist der
    Monatsletzte des Ausscheidens, späteste das Ende der Monatsfrist.
    @key 20000488/p51/abs2/satz2 -/
def sonderzahlungNachEndeBis (dienstende : Datum) : Ende :=
  Ende.aus (⟨dienstende.jahr, dienstende.monat, Datum.tageImMonat dienstende.jahr dienstende.monat⟩ : Datum).toTag
    (Regel.zivilrecht.ende argKalender (dienstende.plusMonate 1).toTag).spaet

/-- § 51 Abs 4: kaufmännische Rundung eines Betrages in Cent (ab einem halben Cent aufwärts).
    @key 20000488/p51/abs4 -/
def kaufmaennisch (cent : Rat) : Int := (cent + 1 / 2).floor

/-! ## Pauschalierte Nebengebühren (§ 52) -/

/-- § 52 Abs 5: ob die pauschalierte Nebengebühr am Tag `tag` ruht, wenn die Abwesenheit am `beginn` anfängt und am
    `letzter` Tag endet. `urlaubOderDienstunfall`: Urlaub mit fortlaufendem Monatsentgelt oder Dienstverhinderung wegen
    eines Dienstunfalls; dann ruht nichts (Satz 1). Die Monatsfrist endet entweder am Tag vor dem
    gleichbezeichneten Tag des Folgemonats oder an diesem; der Text sagt nicht, welches. Am Grenztag ist das Ergebnis `offen`.
    Vor dem 1. Jänner 2025: `none`. Für die Überstundenzuschlagspauschale gilt stattdessen § 135 Abs 5 (Ruhen ab dem Tag nach
    Ablauf des Monats), das ist nicht gerechnet.
    @key 20000488/p52/abs5/satz2
    @key 20000488/p52/abs5/satz1 -/
def nebengebuehrRuht (urlaubOderDienstunfall : Bool) (beginn letzter tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨2025, 1, 1⟩ then none
  else if urlaubOderDienstunfall then some .nein
  else
    let spaet := beginn.plusMonate 1
    let frueh := Datum.vortag spaet
    let lesart (fristEnde : Datum) : Bool := Datum.lt fristEnde letzter && Datum.le fristEnde tag && Datum.le tag letzter
    let a := lesart frueh
    let b := lesart spaet
    some (if a == b then Wertung.ofBool a else .offen)

/-- § 52 Abs 6: der erste Tag der neu bemessenen Nebengebühr: bei Erhöhung der erste Monatserste nach der Änderung, sonst
    der erste Monatserste nach der Beschlussfassung. Ein Monatserster als Tag des Ereignisses führt zum folgenden Monat
    (**Lesart** zu „folgenden“, anders als § 64 Abs 7, der den Monatsersten selbst nennt).
    @key 20000488/p52/abs6/satz2 -/
def neubemessungAb (erhoehung : Bool) (aenderung beschluss : Datum) : Datum :=
  let d := if erhoehung then aenderung else beschluss
  (⟨d.jahr, d.monat, 1⟩ : Datum).plusMonate 1

/-- Die Nebengebühren des § 52 Abs 1 nach Buchstaben, soweit Abs 7 sie nennt. -/
inductive Art where
  | ueberstunden
  | sonnFeiertag
  | journaldienst
  | bereitschaft
  | andere
  deriving DecidableEq, Repr

/-- § 52 Abs 7: ob eine pauschalierte Nebengebühr in einem Zeitraum herabgesetzter Wochendienstzeit oder Teilzeit zusteht.
    Der Schlussteil (laufende Pauschalen erlöschen mit der Maßnahme und leben nicht von selbst wieder auf) wird nicht gerechnet.
    @key 20000488/p52/abs7/satz1
    @key 20000488/p52/abs7/lita
    @key 20000488/p52/abs7/litb
    @nicht-modelliert 20000488/p52/abs7/s1: Erlöschen laufender Pauschalen und Wiederaufleben nach der Maßnahme. -/
def pauschaleBeiTeilzeit (teilzeit : Bool) (a : Art) : Bool :=
  !teilzeit || (a == .andere)

/-! ## Räumung einer Dienst- oder Naturalwohnung (§ 67) -/

/-- § 67 Abs 5: die zulässige Räumungsfrist in Monaten bei einer ortsüblichen Frist `ortsueblich`: verkürzbar bis auf einen
    Monat, wenn das dienstliche Interesse es erfordert; verlängerbar bis insgesamt zwölf Monate, wenn glaubhaft gemacht wird, dass
    keine andere Wohnung zu erhalten war.
    @key 20000488/p67/abs5/satz1
    @key 20000488/p67/abs5/satz2
    @key 20000488/p67/abs5/satz3 -/
def raeumungsfristZulaessig (ortsueblich monate : Nat) (dienstlichesInteresse glaubhaft : Bool) : Bool :=
  if monate < ortsueblich then dienstlichesInteresse && decide (1 ≤ monate)
  else if ortsueblich < monate then glaubhaft && decide (monate ≤ 12)
  else true

/-! ## Sätze -/

/-- § 49a Abs 2: Der Entgeltausgleich hebt herabgesetztes Entgelt nie über die Höchstbeitragsgrundlage, wenn das
    herabgesetzte Entgelt darunter liegt. -/
theorem ausgleich_nie_ueber_grundlage (b : Datum) (o u h g : Nat) (hb : Datum.lt b ⟨2026, 1, 1⟩ = false) (hg : h ≤ g) :
    ∃ x, entgeltausgleich b false o u h g = some x ∧ x ≤ ((g - h : Nat) : Rat) ∧ x + (h : Rat) ≤ (g : Rat) := by
  have hx : min (((o - u : Nat) : Rat) / 2) ((g - h : Nat) : Rat) ≤ ((g - h : Nat) : Rat) := by
    simp only [Min.min]
    split
    · assumption
    · exact Rat.le_refl
  refine ⟨_, by simp [entgeltausgleich, hb], hx, ?_⟩
  have e : ((g - h : Nat) : Rat) + (h : Rat) = (g : Rat) := by
    rw [← Rat.natCast_add, Nat.sub_add_cancel hg]
  have := (Rat.add_le_add_right (c := (h : Rat))).mpr hx
  rwa [e] at this

example : ∃ x, entgeltausgleich ⟨2026, 3, 1⟩ false 500000 300000 550000 600000 = some x ∧ x ≤ ((600000 - 550000 : Nat) : Rat) ∧
    x + (550000 : Rat) ≤ (600000 : Rat) := ausgleich_nie_ueber_grundlage _ _ _ _ _ (by decide) (by decide)

/-- § 51 Abs 2: Die Sonderzahlung für das vierte Quartal ist am 15. November fällig, also noch im Quartal. -/
theorem sonderzahlung_viertes_quartal : sonderzahlungstag 2027 4 = some ⟨2027, 11, 15⟩ := by decide

/-- § 50 Abs 3: In den ersten drei Monaten wird nichts eingerechnet, egal was anderweitig verdient wird. -/
theorem erste_drei_monate_ohne_einrechnung (z m b a : Nat) (h : m ≤ 3) (hz : m ≤ z) : nachAustritt true z m b a = b := by
  have n : ¬ z < m := by omega
  simp [nachAustritt, h, n]

example : nachAustritt true 6 3 200000 999999 = 200000 := erste_drei_monate_ohne_einrechnung _ _ _ _ (by decide) (by decide)

/-- § 52 Abs 5: am Grenztag der Monatsfrist ist offen, ob die Gebühr schon ruht. -/
theorem ruht_grenztag_offen :
    nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ ⟨2026, 4, 9⟩ = some .offen ∧
    nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ ⟨2026, 4, 10⟩ = some .ja := by decide +kernel

/-! ## Beispiele -/

example : entgeltausgleich ⟨2025, 12, 31⟩ false 500000 300000 300000 700000 = none := by decide
example : entgeltausgleich ⟨2026, 1, 1⟩ false 500000 300000 300000 700000 = some 100000 := by decide +kernel
example : entgeltausgleich ⟨2026, 1, 1⟩ true 500000 300000 300000 700000 = some 0 := by decide
example : sabbaticalEntgelt ⟨2026, 1, 1⟩ 300000 = some 240000 := by decide +kernel
example : sabbaticalEntgelt ⟨2018, 12, 31⟩ 300000 = none := by decide
example : nebengebuehrenImSabbatical .freistellung = false ∧ nebengebuehrenImSabbatical .dienstleistung = true := by decide
example : ersterMonat ⟨2027, 2, 15⟩ 280000 = 140000 := by decide +kernel
example : letzterMonat ⟨2027, 3, 31⟩ 310000 = 310000 ∧ letzterMonat ⟨2027, 3, 10⟩ 310000 = 100000 := by decide +kernel
example : nachAustritt true 6 4 200000 150000 = 50000 ∧ nachAustritt false 6 1 200000 0 = 0 ∧
    nachAustritt true 6 7 200000 0 = 0 := by decide
example : zahltag 2027 3 (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 14⟩ ∧
    zahltag 2027 3 (some ⟨2027, 3, 15⟩) = some ⟨2027, 3, 15⟩ ∧ zahltag 2027 3 none = some ⟨2027, 3, 15⟩ ∧
    zahltag 2026 8 none = none ∧ zahltag 2027 3 (some ⟨2027, 2, 28⟩) = none ∧
    zahltag 2027 3 (some ⟨2027, 3, 1⟩) = some ⟨2027, 3, 1⟩ ∧ zahltag 2027 13 none = none ∧ zahltag 2027 0 none = none := by decide
example : sonderzahlungstag 2027 1 = some ⟨2027, 3, 15⟩ ∧ sonderzahlungstag 2027 2 = some ⟨2027, 6, 15⟩ ∧
    sonderzahlungstag 2027 3 = some ⟨2027, 9, 15⟩ ∧ sonderzahlungstag 2027 5 = none ∧ sonderzahlungstag 2026 2 = none := by decide
-- 28. Februar 2027 ist ein Sonntag: die Frist endet am 1. März.
example : sonderzahlungNachEndeBis ⟨2027, 1, 31⟩ = .offen (Datum.toTag ⟨2027, 1, 31⟩) (Datum.toTag ⟨2027, 3, 1⟩) := by decide +kernel
example : kaufmaennisch (5 / 2) = 3 ∧ kaufmaennisch (249 / 100) = 2 := by decide +kernel
example : nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ = some .nein := by decide +kernel
example : nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = some .nein := by decide +kernel
example : nebengebuehrRuht true ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ ⟨2026, 4, 10⟩ = some .nein := by decide +kernel
example : nebengebuehrRuht false ⟨2024, 3, 10⟩ ⟨2024, 6, 30⟩ ⟨2024, 5, 1⟩ = none := by decide +kernel
example : neubemessungAb true ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = ⟨2027, 4, 1⟩ ∧
    neubemessungAb false ⟨2027, 3, 1⟩ ⟨2027, 5, 20⟩ = ⟨2027, 6, 1⟩ := by decide
example : pauschaleBeiTeilzeit true .ueberstunden = false ∧ pauschaleBeiTeilzeit true .andere = true ∧
    pauschaleBeiTeilzeit false .journaldienst = true := by decide
example : raeumungsfristZulaessig 3 1 true false = true ∧ raeumungsfristZulaessig 3 0 true false = false ∧
    raeumungsfristZulaessig 3 2 false true = false ∧ raeumungsfristZulaessig 3 12 false true = true ∧
    raeumungsfristZulaessig 3 13 false true = false ∧ raeumungsfristZulaessig 3 3 false false = true := by decide

-- Grenztage: September 2026, Dezember, Jänner 2025; Ende der Abwesenheit am Ende der Monatsfrist.
example : zahltag 2026 9 none = some ⟨2026, 9, 15⟩ ∧ zahltag 2027 1 none = some ⟨2027, 1, 15⟩ ∧
    zahltag 2027 12 none = some ⟨2027, 12, 15⟩ := by decide
example : nebengebuehrRuht false ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ = some .nein := by decide +kernel
example : nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 4, 9⟩ ⟨2026, 4, 9⟩ = some .nein ∧
    nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ ⟨2026, 4, 10⟩ = some .offen ∧
    nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = some .ja := by decide +kernel

example : zahltag 2025 12 none = none ∧ nebengebuehrRuht false ⟨2024, 10, 1⟩ ⟨2025, 3, 1⟩ ⟨2024, 12, 31⟩ = none := by
  decide +kernel

end AustrianLawLean.TirGVBG.Anfall
