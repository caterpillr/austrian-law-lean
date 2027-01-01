import AustrianLawLean.Grundlagen.Wertung

/-!
# Schutzausrüstung und Arbeitskleidung (§§ 69 bis 72 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 69 (`NOR40170198`), § 70 (`NOR12108967`), § 71 (`NOR12108968`), § 72 (`NOR40145557`).

Dazu aus der Verordnung Persönliche Schutzausrüstung (BGBl. II Nr. 77/2014): § 2 (`NOR40161915`), § 3 (`NOR40161916`), § 7 (`NOR40161920`), § 14 (`NOR40161927`).

* **Wer zahlt:** Helm, Sicherheitsschuhe, Schutzbrille und andere Schutzausrüstung zahlt der Arbeitgeber. Das gilt auch für Arbeitskleidung, die zum Schutz nötig ist oder durch gefährliche oder ekelerregende Stoffe schmutzig wird. Diese Kleidung muss er auch reinigen lassen.
* **Erst andere Maßnahmen:** Schutzausrüstung kommt erst, wenn Technik und Organisation nicht genügen.
* **Tragen ist Pflicht:** Beschäftigte müssen die Ausrüstung benutzen, und der Arbeitgeber darf nicht wegschauen.
* **Teilen nur ausnahmsweise:** Die Ausrüstung ist grundsätzlich für eine Person bestimmt.
* **Unterweisung:** vor der ersten Verwendung und dann mindestens einmal im Jahr. Bei regelmäßiger Verwendung kann der Betrieb bis zu drei Jahre festlegen, wenn der Schutz trotzdem wirksam ist. Nicht verlängern darf er die Unterweisung über Bergung und Rettung bei Ausrüstung gegen Absturz, Ertrinken oder Versinken.
* **Ausrüstung gegen Absturz:** mindestens einmal im Jahr üben und prüfen lassen. Die Übungen darf der Betrieb wie die Unterweisung auf bis zu drei Jahre strecken, die Prüfung nicht.
* **Seit wann:** § 69 gilt in dieser Fassung seit 1. Juni 2015, §§ 70 und 71 seit 1. Jänner 1995. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §69` bis `§72`. Einen Treffer gibt es nur beim VwGH zu § 69.

* **VwGH 9. 9. 1998, 97/04/0085:** Schutz für alle geht vor persönlicher Schutzausrüstung. § 69 Abs 2 verbietet es aber nicht, statt der Ausrüstung eine technische Lösung zu wählen. Es ging um geheizte Kabinen für Stapler.

## Zweifel

* **Gewöhnliche Arbeitskleidung und Uniform:** Dient sie nicht dem Schutz und wird sie nicht durch gefährliche oder ekelerregende Stoffe schmutzig, sagt das ASchG nichts über die Kosten. Kollektivvertrag, Arbeitsvertrag oder andere Gesetze können etwas vorsehen, das Ergebnis ist `offen`.
* **Ausrüstung ohne Kennzeichnung:** Der Arbeitgeber darf sich auf eine vorschriftsmäßige Kennzeichnung verlassen. Fehlt sie oder gibt es Hinweise auf Mängel, muss er selbst prüfen, das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p69/abs1: Begriff der persönlichen Schutzausrüstung.
* @nicht-modelliert 10008910/p69/abs4: nur für den vorgesehenen Zweck benutzen.
* @nicht-modelliert 10008910/p69/abs6: Lagerung, Reinigung, Wartung und Ersatz der Ausrüstung.
* @nicht-modelliert 10008910/p70/abs2: Bedingungen am Arbeitsplatz, die bei der Eignung zählen.
* @nicht-modelliert 10008910/p70/abs4: mehrere Ausrüstungen müssen zusammenpassen.
* @nicht-modelliert 10008910/p70/abs5: Bewertung vor der Auswahl.
* @nicht-modelliert 10008910/p70/abs6: Bewertung wiederholen und dem Arbeitsinspektorat vorlegen.
* @nicht-modelliert 10008910/p71/abs1: Arbeitskleidung muss passen und darf nicht gefährlich sein.
* @nicht-modelliert 10008910/p72: Ermächtigungen für Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 69 bis 72 ASchG: Schutzausrüstung und Arbeitskleidung, wer zahlt, tragen, teilen, unterweisen | `arbeitgeber_zahlt_schutz`, `nicht_getragen_beide_verantwortlich`, `unterweisung_jaehrlich`, `rettung_jaehrlich_unterweisen`

namespace AustrianLawLean.ASchG.Schutzausruestung

open Grundlagen.Wertung (Wertung)

/-- § 69 Abs 2: Muss der Arbeitgeber persönliche Schutzausrüstung bereitstellen? `technikGenuegt` und `organisationGenuegt`: Diese Maßnahmen vermeiden die Gefahr oder begrenzen sie ausreichend. -/
def bereitstellen (gefahr technikGenuegt organisationGenuegt : Wertung) : Wertung :=
  Wertung.und gefahr (Wertung.oder technikGenuegt organisationGenuegt).nicht

/-- Was Beschäftigte bei der Arbeit tragen. -/
inductive Ausstattung where
  /-- Helm, Sicherheitsschuhe, Schutzbrille, Gehörschutz und Ähnliches, wenn es nach § 69 Abs 2 nötig ist. -/
  | schutzausruestung
  /-- Bestimmte Kleidung, die wegen der Tätigkeit zum Schutz nötig ist. -/
  | schuetzendeKleidung
  /-- Kleidung, die durch gesundheitsgefährdende oder ekelerregende Arbeitsstoffe verunreinigt wird. -/
  | verschmutzteKleidung
  /-- Uniform oder andere Arbeitskleidung ohne Schutzzweck. -/
  | gewoehnlicheKleidung
  deriving DecidableEq, Repr

/-- § 69 Abs 2 und § 71 Abs 2: Muss der Arbeitgeber das auf seine Kosten bereitstellen?
    * @key 10008910/p69/abs2
    * @key 10008910/p71/abs2 -/
def arbeitgeberZahlt : Ausstattung → Wertung
  | .schutzausruestung | .schuetzendeKleidung | .verschmutzteKleidung => .ja
  | .gewoehnlicheKleidung => .offen

/-- Wer gegen § 69 verstößt, wenn jemand ohne nötige Schutzausrüstung arbeitet. -/
structure Verstoss where
  beschaeftigter : Bool
  arbeitgeber : Bool
  deriving DecidableEq, Repr

/-- § 69 Abs 2 und 3: Wer verletzt seine Pflicht? `geduldet`: Der Arbeitgeber lässt es zu, dass die Ausrüstung nicht getragen wird.
    * @key 10008910/p69/abs3 -/
def verstoss (bereitgestellt getragen geduldet : Bool) : Verstoss :=
  if !bereitgestellt then ⟨false, true⟩ else if getragen then ⟨false, false⟩ else ⟨true, geduldet⟩

/-- Grund, warum mehrere Personen dieselbe Ausrüstung benutzen (§ 3 Abs 3 der Verordnung). -/
inductive Teilgrund where
  /-- Der 2. Abschnitt der Verordnung sieht es für diese Ausrüstung vor. -/
  | vorgesehen
  | gefahrInVerzug
  /-- Unvorhersehbare, unaufschiebbare oder kurzfristige Arbeiten erfordern es. -/
  | dringendeArbeit
  /-- Der Betrieb will sparen oder hat zu wenig Ausrüstung. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 69 Abs 5 mit § 3 Abs 3 der Verordnung: Dürfen mehrere Personen dieselbe Schutzausrüstung benutzen? `unbedenklich`: gesundheitlich und hygienisch.
    * @key 10008910/p69/abs5 -/
def teilenErlaubt (g : Teilgrund) (unbedenklich : Bool) : Bool :=
  match g with
  | .vorgesehen | .gefahrInVerzug | .dringendeArbeit => unbedenklich
  | .keiner => false

/-- Eigenschaften einer Schutzausrüstung nach § 70 Abs 1. -/
structure Ausruestung where
  /-- Vorschriftsmäßig gekennzeichnet. -/
  gekennzeichnet : Bool
  /-- Dem Arbeitgeber ist bekannt, dass sie den Vorschriften nicht entspricht oder nicht entsprechen dürfte. -/
  andereErkenntnisse : Bool
  /-- Schützt vor der Gefahr, ohne selbst eine größere zu bringen. -/
  schuetzt : Bool
  /-- Eignet sich für die Bedingungen am Arbeitsplatz. -/
  geeignet : Bool
  /-- Ergonomisch und für die Gesundheit der Person verträglich. -/
  vertraeglich : Bool
  /-- Passt, wenn nötig nach Anpassung. -/
  passt : Bool
  deriving DecidableEq, Repr

/-- § 70 Abs 3: Darf der Arbeitgeber davon ausgehen, dass die Ausrüstung den Vorschriften entspricht?
    * @key 10008910/p70/abs3 -/
def vorschriftsmaessig (a : Ausruestung) : Wertung := if a.gekennzeichnet && !a.andereErkenntnisse then .ja else .offen

/-- § 70 Abs 1: Darf der Arbeitgeber diese Ausrüstung ausgeben?
    * @key 10008910/p70/abs1 -/
def darfAusgeben (a : Ausruestung) : Wertung :=
  Wertung.und (Wertung.ofBool (a.schuetzt && a.geeignet && a.vertraeglich && a.passt)) (vorschriftsmaessig a)

/-- § 7 Abs 1 und 7 der Verordnung: Nach wie vielen Monaten ist spätestens wieder zu unterweisen? `bergungUndRettung`: Es geht um den Inhalt nach § 14 Abs 5 Z 3, also Bergung und Rettung bei Ausrüstung gegen Absturz, Ertrinken oder Versinken. Dafür gibt es keine Verlängerung. `festgelegt`: Abstand, den der Betrieb bei der Beurteilung der Gefahren mit wirksamem Schutz festgelegt hat. Mehr als zwölf Monate gelten nur bei regelmäßiger Verwendung und höchstens bis 36. -/
def unterweisungMonate (bergungUndRettung regelmaessigVerwendet : Bool) (festgelegt : Option Nat) : Nat :=
  match festgelegt with
  | none => 12
  | some m => if m ≤ 12 then m else if regelmaessigVerwendet && !bergungUndRettung then min m 36 else 12

/-- § 14 Abs 6 mit § 7 Abs 7 der Verordnung: Nach wie vielen Monaten sind das An- und Ablegen der Ausrüstung gegen Absturz, Ertrinken oder Versinken und die Rettung spätestens wieder zu üben? Diese Übungen darf der Betrieb wie die gewöhnliche Unterweisung verlängern. -/
def uebungMonate (regelmaessigVerwendet : Bool) (festgelegt : Option Nat) : Nat := unterweisungMonate false regelmaessigVerwendet festgelegt

/-- § 14 Abs 7 Z 1 der Verordnung: Nach wie vielen Monaten ist Ausrüstung gegen Absturz spätestens wieder zu prüfen? `bedarf`: kürzerer Abstand, den Einsatz und Betrieb verlangen. -/
def absturzPruefungMonate (bedarf : Option Nat) : Nat := min 12 (bedarf.getD 12)

/-- **Ausrüstung erst als letztes Mittel:** Genügt eine Absaugung oder ein Geländer, braucht es keine persönliche Schutzausrüstung. -/
theorem erst_technik_dann_ausruestung :
    bereitstellen .ja .nein .nein = .ja ∧ bereitstellen .ja .ja .nein = .nein ∧ bereitstellen .ja .nein .ja = .nein ∧ bereitstellen .nein .nein .nein = .nein ∧ bereitstellen .ja .offen .nein = .offen := by decide

/-- **Wer zahlt:** Schutzausrüstung und nötige Schutzkleidung zahlt der Arbeitgeber. Bei einer Uniform ohne Schutzzweck sagt das Gesetz nichts. -/
theorem arbeitgeber_zahlt_schutz :
    [Ausstattung.schutzausruestung, .schuetzendeKleidung, .verschmutzteKleidung, .gewoehnlicheKleidung].map arbeitgeberZahlt = [.ja, .ja, .ja, .offen] := by decide

/-- **Helm nicht getragen:** Wer ihn nicht aufsetzt, verletzt seine Pflicht. Schaut der Chef zu, verletzt auch er seine. Gibt es keinen Helm, liegt es nur am Arbeitgeber. -/
theorem nicht_getragen_beide_verantwortlich :
    verstoss true false true = ⟨true, true⟩ ∧ verstoss true false false = ⟨true, false⟩ ∧ verstoss false false true = ⟨false, true⟩ ∧ verstoss false false false = ⟨false, true⟩ ∧ verstoss true true false = ⟨false, false⟩ := by decide

/-- **Ausrüstung teilen:** geht im Notfall oder bei dringender Arbeit, wenn es hygienisch unbedenklich ist. Sparen ist kein Grund. -/
theorem teilen_nur_ausnahmsweise :
    teilenErlaubt .gefahrInVerzug true = true ∧ teilenErlaubt .dringendeArbeit true = true ∧ teilenErlaubt .vorgesehen true = true ∧ teilenErlaubt .gefahrInVerzug false = false ∧ teilenErlaubt .dringendeArbeit false = false ∧ teilenErlaubt .keiner true = false := by decide

/-- **Muss passen:** Schuhe in der falschen Größe darf der Betrieb nicht ausgeben. Bei fehlender Kennzeichnung oder bekannten Mängeln muss er genauer prüfen. -/
theorem ausruestung_muss_passen :
    darfAusgeben ⟨true, false, true, true, true, true⟩ = .ja ∧ darfAusgeben ⟨true, false, true, true, true, false⟩ = .nein ∧ darfAusgeben ⟨true, false, false, true, true, true⟩ = .nein ∧ darfAusgeben ⟨true, false, true, false, true, true⟩ = .nein ∧
    darfAusgeben ⟨true, false, true, true, false, true⟩ = .nein ∧ darfAusgeben ⟨false, false, true, true, true, true⟩ = .offen ∧ darfAusgeben ⟨true, true, true, true, true, true⟩ = .offen := by decide

/-- **Unterweisung:** jedes Jahr. Wer die Ausrüstung regelmäßig verwendet, kann längere Abstände haben, höchstens drei Jahre. -/
theorem unterweisung_jaehrlich :
    unterweisungMonate false false none = 12 ∧ unterweisungMonate false true none = 12 ∧ unterweisungMonate false true (some 24) = 24 ∧ unterweisungMonate false true (some 48) = 36 ∧ unterweisungMonate false false (some 24) = 12 ∧ unterweisungMonate false false (some 13) = 12 ∧ unterweisungMonate false false (some 6) = 6 ∧ unterweisungMonate false true (some 12) = 12 := by decide

/-- **Arbeit in der Höhe:** Bergung und Rettung sind jedes Jahr zu unterweisen, auch wenn der Betrieb drei Jahre festgelegt hat. Die Übungen darf er bei regelmäßiger Verwendung strecken, die Prüfung der Ausrüstung nicht. -/
theorem rettung_jaehrlich_unterweisen :
    unterweisungMonate true true (some 36) = 12 ∧ unterweisungMonate true true (some 6) = 6 ∧ uebungMonate true (some 36) = 36 ∧ uebungMonate false (some 36) = 12 ∧ uebungMonate true none = 12 ∧
    absturzPruefungMonate none = 12 ∧ absturzPruefungMonate (some 6) = 6 ∧ absturzPruefungMonate (some 36) = 12 := by decide

end AustrianLawLean.ASchG.Schutzausruestung
