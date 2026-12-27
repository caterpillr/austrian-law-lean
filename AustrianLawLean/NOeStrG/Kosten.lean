import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Straßengesetz 1999: Straßenbaulast, Mehrkosten durch Unternehmen, Beitragsgemeinschaft (§§ 15 bis 17)

Fassung: RIS, Landesrecht Niederösterreich, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000791.
Geltende Dokumente: § 15 `LNO40014579` (seit 9. 6. 2015), § 16 `LNO40007546` (seit 1. 1. 2015), § 17 `LNO40082858` (seit 1. 1. 2026).
Zitate (RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000791):
* **§ 15 Abs 2 Satz 1 und 2:** „Wird eine Landesstraße oder ein Landesstraßenteil innerhalb des Ortsbereiches nach § 1 Abs. 1 Z 12 des NÖ Raumordnungsgesetzes 2014, LGBl. Nr. 3/2015, oder als Umfahrung dieses Gebietes errichtet, hat die Gemeinde die Kosten des Erwerbs des für den Bau notwendigen Grundes zu tragen. Dies gilt nicht für Straßen, die durch Art. 5 des Bundesgesetzes über die Auflassung und Übertragung von Bundesstraßen, BGBl. I Nr. 50/2002, in das Eigentum des Landes übertragen wurden.“
* **§ 15 Abs 4 Z 5:** „das Land kann für den Bau einer solchen Über- oder Unterführung nach Maßgabe der für den Durchzugsverkehr erzielbaren Vorteile bzw. allfällig ersparter sonstiger Aufwendungen einen Beitrag bis höchstens 50 % der Baukosten einer einfachen Bauführung leisten“
* **§ 16 Abs 1:** „Ein Unternehmen hat die Mehrkosten zu tragen, wenn eine Straße wegen der besonderen Art oder des besonderen Umfanges der Benützung, die durch dieses Unternehmen verursacht wird, in einer kostspieligeren Weise gebaut oder ausgebaut werden muß, als dies mit Rücksicht auf den allgemeinen Straßenverkehr erforderlich wäre.“
* **§ 16 Abs 2:** „Wird eine bestehende Straße auch nur zeitweise im Sinne des Abs. 1 benützt und tritt dadurch eine erhebliche Steigerung der Erhaltungskosten ein, hat das Unternehmen diese Mehrkosten zu tragen.“
* **§ 17 Abs 1:** „Dient eine öffentliche Straße überwiegend einem bestimmbaren Personenkreis von Benützern (Interessenten), der nicht der Gesamtheit der Gemeindebewohner entspricht, darf für den Bau und die Erhaltung (einschließlich Winterdienst) dieser Straße eine Beitragsgemeinschaft gebildet werden.“
* **§ 17 Abs 5:** „Der Obmann wird von den Mitgliedern der Beitragsgemeinschaft aus dem Kreis der Mitglieder mit einfacher Mehrheit der abgegebenen gültigen Stimmen gewählt. Jedes Mitglied hat eine Stimme.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 17 gilt in dieser Fassung seit 1. 1. 2026 (LGBl. Nr. 104/2025 änderte nur Abs 2); § 27 Abs 3 führt die am Jahresbeginn anhängigen Verfahren
nach der alten Rechtslage weiter. `darfGebildetWerden` und `obmannGewaehlt` hängen nicht an Abs 2. §§ 15 und 16 werden in der Fassung am
Stichtag ohne Stichtagseingabe wiedergegeben. Die Vorfassung des § 15 (`LNO40007545`, gelesen zum 1. 5. 2015) hat in Abs 2 und 4 Z 5 dieselben Regeln;
geändert ist der Verweis auf das Raumordnungsgesetz.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 15 Abs 2:** Die Ausnahme für die 2002 übertragenen Straßen nimmt nur die Pflicht zum Grunderwerb; wer dann zahlt, sagt Abs 1 (der
  Straßenerhalter), soweit nichts anderes gilt.
* **§ 16 Abs 2:** ‚erhebliche Steigerung‘ ist eine Wertung; die bloße Benützung der besonderen Art genügt nicht.
* **§ 17 Abs 5:** Ob ‚einfache Mehrheit der abgegebenen gültigen Stimmen‘ mehr als die Hälfte oder bloß mehr als jeder andere Kandidat heißt,
  sagt das Gesetz nicht. Das Modell verlangt mehr als die Hälfte (Lesart); Stimmengleichheit ist danach keine Wahl.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). Norm ‚NÖ StraßenG 1999‘ §§ 5, 16 (VwGH) sowie §§ 6, 15, 17, 18 (auch ‚StraßenG NÖ 1999‘): 0 Treffer; Wortsuche ‚Straßengesetz Niederösterreich Sondernutzung Hauszufahrt‘ (VwGH, Justiz): 0. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 20000791/p15/abs3: Mehrkosten und Winterdienst der Gemeinde im Ortsbereich (Einzelfallzuordnung, dazu Schneeabfuhr)
* § 15 Abs 4 Z 1 bis 4: Kostenteile an den 2002 übertragenen Straßen; der Klammersatz zu Gehsteigen auf Kunstbauten ‚bis zu einer Breite von je 1,50 m‘ ist sprachlich nicht eindeutig
* @nicht-modelliert 20000791/p16/abs3: Maßstab der Höhe (Art und Umfang, höhere Kosten), ohne Satz
* @nicht-modelliert 20000791/p16/abs4: Festsetzung durch die Behörde auf Antrag, Mitwirkungspflicht
* @nicht-modelliert 20000791/p17/abs2-4: Verfahren und Aufteilungsschlüssel (Berücksichtigungsgründe ohne Gewichtung)
* @nicht-modelliert 20000791/p17/abs6: Neufestsetzung bei wesentlicher Änderung nach Verhandlung
-/

-- Modultabelle: §§ 15 bis 17 NÖ Straßengesetz 1999 (Grunderwerb in Ortsbereichen, Mehrkosten durch Unternehmen, Beitragsgemeinschaft) | `ortsbereich_grunderwerb_gdw`, `gleichstand_waehlt_nicht`

namespace AustrianLawLean.NOeStrG.Kosten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 15: Straßenbaulast -/

/-- Wer die Kosten trägt. -/
inductive Traeger where
  /-- Der Straßenerhalter. -/
  | strassenerhalter
  /-- Die Gemeinde. -/
  | gemeinde
  /-- Eine Vereinbarung oder ein Rechtstitel eines Dritten geht vor. -/
  | andereRegelung
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1 Satz 1**: die allgemeine Baulast (Bau mit Grunderwerb, Erhaltung mit Winterdienst, Verwaltung).
    @key 20000791/p15/abs1/satz1 -/
def allgemeineBaulast (vereinbarungOderDrittertitel : Bool) : Traeger :=
  if vereinbarungOderDrittertitel then .andereRegelung else .strassenerhalter

/-- **§ 15 Abs 2 Satz 1 und 2**: Wer den Grunderwerb zahlt, wenn eine Landesstraße im Ortsbereich oder als Umfahrung errichtet wird. Für die
    nach dem Bundesstraßen-Übertragungsgesetz 2002 übertragenen Straßen gilt Satz 1 nicht.
    @key 20000791/p15/abs2/satz1
    @key 20000791/p15/abs2/satz2 -/
def grunderwerb (imOrtsbereichOderUmfahrung uebertragen2002 : Bool) : Traeger :=
  if imOrtsbereichOderUmfahrung && !uebertragen2002 then .gemeinde else .strassenerhalter

/-- **Die Gemeinde zahlt den Grund genau bei Ortsbereich oder Umfahrung ohne Übertragung 2002.** -/
theorem ortsbereich_grunderwerb_gdw (a b : Bool) : grunderwerb a b = .gemeinde ↔ a = true ∧ b = false := by
  cases a <;> cases b <;> decide

/-- **§ 15 Abs 4 Z 5**: höchster Beitrag des Landes zum Bau einer Fußgänger- oder Radfahrerunterführung an den übertragenen Straßen in Cent,
    abgerundet; bei Erweiterung oder Wiederherstellung durch Baumaßnahmen an Landesstraßen trägt das Land die Kosten.
    @key 20000791/p15/abs4/z5 -/
def landesbeitragHoechstensCent (wiederherstellung : Bool) (einfacheBaukostenCent : Nat) : Nat :=
  if wiederherstellung then einfacheBaukostenCent else einfacheBaukostenCent / 2

/-- **Beim Neubau nie mehr als die Hälfte.** -/
theorem beitrag_hoechstens_haelfte (k : Nat) : 2 * landesbeitragHoechstensCent false k ≤ k := by
  simp only [landesbeitragHoechstensCent, Bool.false_eq_true, ite_false]
  omega

example : allgemeineBaulast false = .strassenerhalter ∧ allgemeineBaulast true = .andereRegelung
    ∧ grunderwerb true false = .gemeinde ∧ grunderwerb true true = .strassenerhalter ∧ grunderwerb false false = .strassenerhalter
    ∧ landesbeitragHoechstensCent false 3000001 = 1500000 ∧ landesbeitragHoechstensCent true 3000001 = 3000001 := by decide
example : grunderwerb true false = .gemeinde := (ortsbereich_grunderwerb_gdw _ _).2 ⟨rfl, rfl⟩
example : 2 * landesbeitragHoechstensCent false 7 ≤ 7 := beitrag_hoechstens_haelfte 7

/-! ## § 16: Mehrkosten durch Unternehmen -/

/-- Neu- oder Ausbau (Abs 1) oder die Benützung einer bestehenden Straße (Abs 2). -/
inductive Fall where
  /-- Die Straße muss wegen des Unternehmens kostspieliger gebaut oder ausgebaut werden. -/
  | bauOderAusbau (kostspieliger : Wertung)
  /-- Eine bestehende Straße wird so benützt und die Erhaltungskosten steigen erheblich. -/
  | bestehend (besondereBenuetzung erheblicheSteigerung : Wertung)
  deriving DecidableEq, Repr

/-- **§ 16 Abs 1 und 2**: Muss das Unternehmen die Mehrkosten tragen?
    @key 20000791/p16/abs1
    @key 20000791/p16/abs2 -/
def unternehmenTraegtMehrkosten (durchDasUnternehmen : Wertung) : Fall → Wertung
  | .bauOderAusbau k => Wertung.und durchDasUnternehmen k
  | .bestehend b s => Wertung.und durchDasUnternehmen (Wertung.und b s)

/-- **Beim Bestand genügt die Benützung allein nie: die Erhaltungskosten müssen erheblich steigen.** -/
theorem bestand_braucht_steigerung (d b : Wertung) : unternehmenTraegtMehrkosten d (.bestehend b nein) = nein := by
  cases d <;> cases b <;> decide

example : unternehmenTraegtMehrkosten ja (.bauOderAusbau ja) = ja ∧ unternehmenTraegtMehrkosten ja (.bauOderAusbau offen) = offen
    ∧ unternehmenTraegtMehrkosten nein (.bauOderAusbau ja) = nein ∧ unternehmenTraegtMehrkosten ja (.bestehend ja ja) = ja
    ∧ unternehmenTraegtMehrkosten ja (.bestehend ja nein) = nein := by decide

/-! ## § 17: Beitragsgemeinschaft -/

/-- **§ 17 Abs 1**: Darf eine Beitragsgemeinschaft gebildet werden? Die Straße muss öffentlich sein, überwiegend einem bestimmbaren
    Personenkreis dienen, und dieser darf nicht der Gesamtheit der Gemeindebewohner entsprechen.
    @key 20000791/p17/abs1 -/
def darfGebildetWerden (oeffentlich : Bool) (ueberwiegendBestimmbar : Wertung) (entsprichtAllenBewohnern : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (oeffentlich && !entsprichtAllenBewohnern)) ueberwiegendBestimmbar

/-- **§ 17 Abs 5**: Ist `stimmen` die Wahl zum Obmann? Mehr als die Hälfte der abgegebenen gültigen Stimmen (Lesart der einfachen Mehrheit);
    `none`, wenn die Zahlen nicht möglich sind.
    @key 20000791/p17/abs5/satz2
    @key 20000791/p17/abs5/satz3 -/
def obmannGewaehlt (stimmen gueltig : Nat) : Option Bool :=
  if gueltig < stimmen then none else some (decide (gueltig < 2 * stimmen))

/-- **Stimmengleichheit wählt niemanden.** -/
theorem gleichstand_waehlt_nicht (s : Nat) : obmannGewaehlt s (2 * s) = some false := by
  have h : ¬ 2 * s < s := by omega
  have h2 : ¬ 2 * s < 2 * s := Nat.lt_irrefl _
  simp [obmannGewaehlt, h, h2]

example : darfGebildetWerden true ja false = ja ∧ darfGebildetWerden true ja true = nein ∧ darfGebildetWerden false ja false = nein
    ∧ darfGebildetWerden true offen false = offen ∧ obmannGewaehlt 6 11 = some true ∧ obmannGewaehlt 5 11 = some false
    ∧ obmannGewaehlt 5 10 = some false ∧ obmannGewaehlt 12 10 = none := by decide
example : obmannGewaehlt 5 (2 * 5) = some false := gleichstand_waehlt_nicht 5

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2015, 6, 9⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 15 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def grunderwerbAm (stichtag : Datum) (imOrtsbereichOderUmfahrung uebertragen2002 : Bool) : Option (Traeger) := amStichtag stichtag (grunderwerb imOrtsbereichOderUmfahrung uebertragen2002)

/-- **§ 15 Abs 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def allgemeineBaulastAm (stichtag : Datum) (vereinbarungOderDrittertitel : Bool) : Option (Traeger) := amStichtag stichtag (allgemeineBaulast vereinbarungOderDrittertitel)

/-- **§ 15 Abs 4 Z 5**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def landesbeitragAm (stichtag : Datum) (wiederherstellung : Bool) (einfacheBaukostenCent : Nat) : Option (Nat) := amStichtag stichtag (landesbeitragHoechstensCent wiederherstellung einfacheBaukostenCent)

/-- **§ 16 Abs 1 und 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def unternehmenTraegtMehrkostenAm (stichtag : Datum) (durchDasUnternehmen : Wertung) (fall : Fall) : Option (Wertung) := amStichtag stichtag (unternehmenTraegtMehrkosten durchDasUnternehmen fall)

/-- **§ 17 Abs 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def darfGebildetWerdenAm (stichtag : Datum) (oeffentlich : Bool) (ueberwiegendBestimmbar : Wertung) (entsprichtAllenBewohnern : Bool) : Option (Wertung) := amStichtag stichtag (darfGebildetWerden oeffentlich ueberwiegendBestimmbar entsprichtAllenBewohnern)

example : grunderwerbAm ⟨2015, 6, 8⟩ true false = none ∧ grunderwerbAm ⟨2015, 6, 9⟩ true false = some (Traeger.gemeinde) := by decide
example : allgemeineBaulastAm ⟨2015, 6, 8⟩ false = none ∧ allgemeineBaulastAm ⟨2015, 6, 9⟩ false = some (Traeger.strassenerhalter) := by decide
example : landesbeitragAm ⟨2015, 6, 8⟩ false 10 = none ∧ landesbeitragAm ⟨2015, 6, 9⟩ false 10 = some (5) := by decide
example : unternehmenTraegtMehrkostenAm ⟨2015, 6, 8⟩ .ja (.bauOderAusbau .ja) = none ∧ unternehmenTraegtMehrkostenAm ⟨2015, 6, 9⟩ .ja (.bauOderAusbau .ja) = some (Wertung.ja) := by decide
example : darfGebildetWerdenAm ⟨2015, 6, 8⟩ true .ja false = none ∧ darfGebildetWerdenAm ⟨2015, 6, 9⟩ true .ja false = some (Wertung.ja) := by decide

end AustrianLawLean.NOeStrG.Kosten
