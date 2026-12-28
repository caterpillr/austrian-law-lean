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
nach der alten Rechtslage weiter. `darfGebildetWerden` und `obmannGewaehlt` hängen nicht an Abs 2. Die Funktionen mit Stichtag beginnen einheitlich am
9. 6. 2015 (Fassung des § 15), auch für §§ 16 bis 18. Die Vorfassung des § 15 (`LNO40007545`, gelesen zum 1. 5. 2015) hat in Abs 2 und 4 Z 5 dieselben Regeln;
geändert ist der Verweis auf das Raumordnungsgesetz.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 15 Abs 2:** Die Ausnahme für die 2002 übertragenen Straßen nimmt nur die Pflicht zum Grunderwerb; wer dann zahlt, sagt Abs 1 (der
  Straßenerhalter), soweit nichts anderes gilt: weder eine Vereinbarung noch der Rechtstitel eines Dritten (`grunderwerb` fragt diese
  Ausnahmen des Abs 1 nicht ab, siehe `allgemeineBaulast`). Abs 4 gilt nur ‚im Ortsbereich‘ und nennt die Umfahrung nicht; bei einer
  Umfahrung bleibt es daher beim Straßenerhalter.
* **§ 16 Abs 2:** ‚erhebliche Steigerung‘ ist eine Wertung; die bloße Benützung der besonderen Art genügt nicht.
* **§ 17 Abs 5:** Ob ‚einfache Mehrheit der abgegebenen gültigen Stimmen‘ mehr als die Hälfte oder bloß mehr als jeder andere Kandidat heißt,
  sagt das Gesetz nicht. Wer mehr als die Hälfte hat, ist gewählt; wer nicht mehr Stimmen hat als jemand anderer, ist nicht gewählt; dazwischen
  `offen`.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). Norm ‚NÖ StraßenG 1999‘ §§ 5, 16 (VwGH) sowie §§ 6, 15, 17, 18 (auch ‚StraßenG NÖ 1999‘): 0 Treffer; Wortsuche ‚Straßengesetz Niederösterreich Sondernutzung Hauszufahrt‘ (VwGH, Justiz): 0. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* § 15 Abs 4 bei `grunderwerb`: Für die in Abs 4 genannten Teile an den übertragenen Straßen sagt das Modell beim Grunderwerb `none`, weil die
  Ausnahmen der Z 1 und 2 nicht geprüft werden.
* § 15 Abs 4 Z 5 Grundregel: Im Ortsbereich trägt die Gemeinde an den übertragenen Straßen Bau- und Erhaltungskosten der Über- und Unterführungen
  für Fußgänger und Radfahrer; keine Funktion rechnet das.
* @nicht-modelliert 20000791/p15/abs3: Mehrkosten und Winterdienst der Gemeinde im Ortsbereich (Einzelfallzuordnung, dazu Schneeabfuhr)
* § 15 Abs 4 Z 1 bis 4: Kostenteile an den 2002 übertragenen Straßen; der Klammersatz zu Gehsteigen auf Kunstbauten ‚bis zu einer Breite von je 1,50 m‘ ist sprachlich nicht eindeutig
* @nicht-modelliert 20000791/p16/abs3: Maßstab der Höhe (Art und Umfang, höhere Kosten), ohne Satz
* @nicht-modelliert 20000791/p16/abs4: Festsetzung durch die Behörde auf Antrag, Mitwirkungspflicht
* @nicht-modelliert 20000791/p17/abs2-4: Verfahren und Aufteilungsschlüssel (Berücksichtigungsgründe ohne Gewichtung)
* @nicht-modelliert 20000791/p17/abs6: Neufestsetzung bei wesentlicher Änderung nach Verhandlung
* @nicht-modelliert 20000791/p15/abs1/s1/satz2: Pflicht des Straßenerhalters bei geänderten Grundstücksgrenzen, Verfahren.
* @nicht-modelliert 20000791/p15/abs4/satz1: Kostentragung der Gemeinde im Ortsbereich an übertragenen Straßen; wegen der Ausnahmen nicht gerechnet, `grunderwerb` gibt dafür `none`.
* @nicht-modelliert 20000791/p15/abs4/z1-4: Teile der Straße, für die Abs 4 die Gemeinde zahlen lässt; Eingabe `teilNachAbs4` von `grunderwerb`, Zuordnung nicht geprüft.
* @nicht-modelliert 20000791/p17/abs5/satz1: Vertretung der Beitragsgemeinschaft durch den Obmann.
-/

-- Modultabelle: §§ 15 bis 17 NÖ Straßengesetz 1999 (Grunderwerb in Ortsbereichen, Mehrkosten durch Unternehmen, Beitragsgemeinschaft) | `bestand_braucht_steigerung`, `gleichstand_waehlt_nicht`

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
  /-- Eine Sonderbestimmung, eine Vereinbarung oder ein Rechtstitel eines Dritten geht vor. -/
  | andereRegelung
  /-- Das Land (§ 15 Abs 4 Z 5). -/
  | land
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1 Satz 1**: die allgemeine Baulast (Bau mit Grunderwerb, Erhaltung mit Winterdienst, Verwaltung), soweit nicht das Gesetz anderes
    bestimmt, nichts anderes vereinbart ist und kein Dritter kraft Rechtstitels zahlen muss.
    @key 20000791/p15/abs1/satz1
    @key 20000791/p15/abs1/strich1
    @key 20000791/p15/abs1/strich2
    @key 20000791/p15/abs1/strich3
    @key 20000791/p15/abs1/s1/satz1 -/
def allgemeineBaulast (sonderbestimmung vereinbarungOderDrittertitel : Bool) : Traeger :=
  if sonderbestimmung || vereinbarungOderDrittertitel then .andereRegelung else .strassenerhalter

/-- **§ 15 Abs 2 Satz 1 und 2**: Wer den Grunderwerb zahlt, wenn eine Landesstraße im Ortsbereich (`imOrtsbereich`) oder als Umfahrung
    dieses Gebiets (`umfahrung`) errichtet wird. Für die nach dem Bundesstraßen-Übertragungsgesetz 2002 übertragenen Straßen gilt Satz 1
    nicht. `teilNachAbs4`: Der Grund wird für einen in Abs 4 genannten Teil (etwa Gehsteig, Parkplatz, Abstellstreifen) gebraucht; bei
    übertragenen Straßen trägt dann nur im Ortsbereich die Gemeinde die Baukosten samt Grunderwerb (Abs 1), mit Ausnahmen in Z 1 und 2, die
    das Modell nicht prüft: `none`. Eine Vereinbarung oder der Titel eines Dritten (Abs 1) ist nicht Eingabe.
    @key 20000791/p15/abs2/satz1
    @key 20000791/p15/abs2/satz2 -/
def grunderwerb (imOrtsbereich umfahrung uebertragen2002 teilNachAbs4 : Bool) : Option Traeger :=
  if uebertragen2002 && teilNachAbs4 && imOrtsbereich then none
  else some (if (imOrtsbereich || umfahrung) && !uebertragen2002 then .gemeinde else .strassenerhalter)

/-- **Die Gemeinde zahlt den Grund genau bei Ortsbereich oder Umfahrung ohne Übertragung 2002.** -/
theorem ortsbereich_grunderwerb_gdw (a u b c : Bool) : grunderwerb a u b c = some .gemeinde ↔ (a = true ∨ u = true) ∧ b = false := by
  cases a <;> cases u <;> cases b <;> cases c <;> decide

/-- Befund: Bei einer übertragenen Straße mit einem Teil nach Abs 4 sagt das Modell nur im Ortsbereich nichts; auf der Umfahrung zahlt der
    Straßenerhalter. -/
theorem umfahrung_uebertragen_erhalter :
    grunderwerb false true true true = some .strassenerhalter ∧ grunderwerb true false true true = none := by decide

/-- **§ 15 Abs 4 Z 5**: höchster freiwilliger Beitrag des Landes zum Bau einer Über- oder Unterführung für Fußgänger und Radfahrer im Ortsbereich
    in Cent, abgerundet. Abs 4 gilt nur für die 2002 übertragenen Straßen; sonst `none`.
    @key 20000791/p15/abs4/z5 -/
def landesbeitragHoechstensCent (uebertragen2002 : Bool) (einfacheBaukostenCent : Nat) : Option Nat :=
  if uebertragen2002 then some (einfacheBaukostenCent / 2) else none

/-- **§ 15 Abs 4 Z 5**: Wer zahlt die Baumaßnahmen, wenn eine bestehende Über- oder Unterführung im Ortsbereich einer übertragenen Straße durch
    Baumaßnahmen an Landesstraßen erweitert oder wiederhergestellt werden muss? Das Land; `none` für andere Straßen.
    @key 20000791/p15/abs4/z5 -/
def wiederherstellungTraeger (uebertragen2002 : Bool) : Option Traeger := if uebertragen2002 then some .land else none

/-- **Nie mehr als die Hälfte.** -/
theorem beitrag_hoechstens_haelfte_noe (u : Bool) (k b : Nat) (h : landesbeitragHoechstensCent u k = some b) : 2 * b ≤ k := by
  cases u <;> simp [landesbeitragHoechstensCent] at h
  omega

example : allgemeineBaulast false false = .strassenerhalter ∧ allgemeineBaulast false true = .andereRegelung
    ∧ allgemeineBaulast true false = .andereRegelung
    ∧ grunderwerb true false false false = some .gemeinde ∧ grunderwerb false true false false = some .gemeinde
    ∧ grunderwerb true false true false = some .strassenerhalter ∧ grunderwerb false false false false = some .strassenerhalter
    ∧ landesbeitragHoechstensCent true 3000001 = some 1500000 ∧ landesbeitragHoechstensCent false 3000001 = none
    ∧ wiederherstellungTraeger true = some .land ∧ wiederherstellungTraeger false = none := by decide
example : grunderwerb false true false false = some .gemeinde := (ortsbereich_grunderwerb_gdw _ _ _ _).2 ⟨.inr rfl, rfl⟩
example : 2 * 3 ≤ 7 := beitrag_hoechstens_haelfte_noe true 7 3 (by decide)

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

/-- **§ 17 Abs 5**: Ist wer `stimmen` erhielt zum Obmann gewählt? `hoechsteAndere` ist die höchste Stimmenzahl einer anderen Person. `ja` bei
    mehr als der Hälfte der gültigen Stimmen, `nein`, wenn jemand anderer mindestens ebenso viele hat, sonst `offen` (relative Mehrheit, Lesart
    offen). `none`, wenn die Zahlen nicht möglich sind.
    @key 20000791/p17/abs5/satz2
    @key 20000791/p17/abs5/satz3 -/
def obmannGewaehlt (stimmen hoechsteAndere gueltig : Nat) : Option Wertung :=
  if gueltig < stimmen + hoechsteAndere then none
  else some (if gueltig < 2 * stimmen then ja else if stimmen ≤ hoechsteAndere then nein else offen)

/-- **Stimmengleichheit wählt niemanden.** -/
theorem gleichstand_waehlt_nicht (s : Nat) : obmannGewaehlt s s (2 * s) = some nein := by
  have h : ¬ 2 * s < s + s := by omega
  have h2 : ¬ 2 * s < 2 * s := Nat.lt_irrefl _
  simp [obmannGewaehlt, h, h2]

example : darfGebildetWerden true ja false = ja ∧ darfGebildetWerden true ja true = nein ∧ darfGebildetWerden false ja false = nein
    ∧ darfGebildetWerden true offen false = offen ∧ obmannGewaehlt 6 5 11 = some ja ∧ obmannGewaehlt 5 4 11 = some offen
    ∧ obmannGewaehlt 5 5 10 = some nein ∧ obmannGewaehlt 4 6 11 = some nein ∧ obmannGewaehlt 12 0 10 = none := by decide
example : obmannGewaehlt 5 5 (2 * 5) = some nein := gleichstand_waehlt_nicht 5

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2015, 6, 9⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts_noe_kosten {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 15 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def grunderwerbAm (stichtag : Datum) (imOrtsbereich umfahrung uebertragen2002 teilNachAbs4 : Bool) : Option (Traeger) :=
  (amStichtag stichtag (grunderwerb imOrtsbereich umfahrung uebertragen2002 teilNachAbs4)).join

/-- **§ 15 Abs 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def allgemeineBaulastAm (stichtag : Datum) (sonderbestimmung vereinbarungOderDrittertitel : Bool) : Option (Traeger) :=
  amStichtag stichtag (allgemeineBaulast sonderbestimmung vereinbarungOderDrittertitel)

/-- **§ 15 Abs 4 Z 5**. Mit Stichtag; `none` vor dem Geltungsbeginn und für nicht übertragene Straßen. -/
def landesbeitragAm (stichtag : Datum) (uebertragen2002 : Bool) (einfacheBaukostenCent : Nat) : Option (Nat) :=
  (amStichtag stichtag (landesbeitragHoechstensCent uebertragen2002 einfacheBaukostenCent)).join

/-- **§ 16 Abs 1 und 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def unternehmenTraegtMehrkostenAm (stichtag : Datum) (durchDasUnternehmen : Wertung) (fall : Fall) : Option (Wertung) := amStichtag stichtag (unternehmenTraegtMehrkosten durchDasUnternehmen fall)

/-- **§ 17 Abs 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def darfGebildetWerdenAm (stichtag : Datum) (oeffentlich : Bool) (ueberwiegendBestimmbar : Wertung) (entsprichtAllenBewohnern : Bool) : Option (Wertung) := amStichtag stichtag (darfGebildetWerden oeffentlich ueberwiegendBestimmbar entsprichtAllenBewohnern)

example : grunderwerbAm ⟨2015, 6, 8⟩ true false false false = none ∧ grunderwerbAm ⟨2015, 6, 9⟩ true false false false = some (Traeger.gemeinde) := by decide
example : grunderwerbAm ⟨2015, 6, 9⟩ false true false false = some Traeger.gemeinde ∧
    grunderwerbAm ⟨2015, 6, 9⟩ true false true false = some Traeger.strassenerhalter ∧
    grunderwerbAm ⟨2015, 6, 9⟩ true false true true = none ∧
    grunderwerbAm ⟨2015, 6, 9⟩ false false false false = some Traeger.strassenerhalter := by decide
example : allgemeineBaulastAm ⟨2015, 6, 8⟩ false false = none ∧ allgemeineBaulastAm ⟨2015, 6, 9⟩ false false = some (Traeger.strassenerhalter) := by decide
example : landesbeitragAm ⟨2015, 6, 8⟩ true 10 = none ∧ landesbeitragAm ⟨2015, 6, 9⟩ true 10 = some (5) := by decide
example : unternehmenTraegtMehrkostenAm ⟨2015, 6, 8⟩ .ja (.bauOderAusbau .ja) = none ∧ unternehmenTraegtMehrkostenAm ⟨2015, 6, 9⟩ .ja (.bauOderAusbau .ja) = some (Wertung.ja) := by decide
example : darfGebildetWerdenAm ⟨2015, 6, 8⟩ true .ja false = none ∧ darfGebildetWerdenAm ⟨2015, 6, 9⟩ true .ja false = some (Wertung.ja) := by decide

end AustrianLawLean.NOeStrG.Kosten
