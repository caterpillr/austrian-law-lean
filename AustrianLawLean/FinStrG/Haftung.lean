import AustrianLawLean.FinStrG.Geltung

/-!
# Haftung für fremde Geldstrafen und Wertersätze (§ 28, § 30 Abs 2 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 28 `NOR40072321`, § 30 `NOR12043061`.

* **§ 28 Abs 2:** Hat ein gesetzlicher oder bestellter Vertreter „im Rahmen seiner Tätigkeit für den Vertretenen ein Finanzvergehen begangen, so haftet der Vertretene für die über den Vertreter verhängte Geldstrafe und den ihm auferlegten Wertersatz nur dann, wenn ihn ein Verschulden im Sinne des Abs. 4 trifft“.
* **§ 28 Abs 3:** „Dienstgeber haften für Geldstrafen und Wertersätze, die einem ihrer Dienstnehmer wegen eines Finanzvergehens auferlegt werden, wenn der Dienstnehmer das Vergehen im Rahmen seiner dienstlichen Obliegenheiten begangen hat und den Dienstgeber hieran ein Verschulden (Abs. 4) trifft.“
* **§ 28 Abs 4:** Verschulden liegt vor, wenn der Vertretene oder Dienstgeber „a) sich bei der Auswahl oder Beaufsichtigung des Vertreters oder Dienstnehmers auffallender Sorglosigkeit schuldig machte, b) vom Finanzvergehen des Vertreters oder Dienstnehmers wußte und es nicht verhinderte, obwohl ihm die Verhinderung zuzumuten war, oder c) vom Finanzvergehen, dessen Verhinderung ihm zuzumuten gewesen wäre, aus auffallender Sorglosigkeit nicht wußte“.
* **§ 28 Abs 5:** Bei juristischen Personen genügt das Verschulden „auch nur einer Person […], die einem mit der Geschäftsführung oder mit der Überwachung der Geschäftsführung betrauten Organ angehört; bei Personenvereinigungen genügt das Verschulden eines Mitglieds der Vereinigung, das durch Gesetz oder Vertrag zur Führung der Geschäfte berufen ist“; ebenso einer Person, der „für den Gesamtbetrieb oder für das betreffende Sachgebiet die Verantwortung übertragen ist“.
* **§ 28 Abs 6:** „Die Personenvereinigung haftet gemäß Abs. 2 und 3 mit ihrem Vermögen. Soweit Wertersätze in diesem Vermögen nicht Deckung finden, haftet darüber hinaus jedes Mitglied der Personenvereinigung mit seinem privaten Vermögen für den Teil des Wertersatzes, der seiner Beteiligung an der Personenvereinigung anteilsmäßig entspricht.“
* **§ 28 Abs 7:** Die Haftung „darf nur in Anspruch genommen werden, wenn die Geldstrafen oder Wertersätze aus dem beweglichen Vermögen des Bestraften nicht eingebracht werden können. Der Einbringungsversuch kann unterbleiben, wenn Einbringungsmaßnahmen offenkundig aussichtlos sind.“
* **§ 28 Abs 9:** Die Haftung „darf nur in Anspruch genommen werden, wenn keine Verbandsgeldbuße nach § 28a zu verhängen ist“. Seit 31. Dezember 2005.
* **§ 28 Abs 1 bis 30. Dezember 2005 (`NOR12051328`):** Juristische Personen haften für Strafen über Mitglieder ihrer Organe „zur ungeteilten Hand mit dem Bestraften, wenn dieser das Vergehen in Ausübung seiner Organfunktion […] begangen hat“, ohne eigenes Verschulden. Für Taten bis zu diesem Tag gilt das weiter (§ 265 Abs 1h, `Geltung.fortgeltung`).
* **§ 30 Abs 2:** „Eine Haftung nach § 28 tritt dann nicht ein, wenn die Straftat spätestens zu dem Zeitpunkt, bis zu dem auch noch eine Selbstanzeige mit strafbefreiender Wirkung möglich wäre (§ 29), vom Vertretenen oder Dienstgeber bei der zuständigen Behörde (§ 29 Abs. 1) angezeigt wird. Bei Personenvereinigungen genügt es, wenn diese Anzeige von einem Mitglied der Personenvereinigung erstattet wird.“

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 28 (Justiz 19, VwGH 14 Treffer), § 30 (VwGH 4); in Entscheidungstexten der Justiz ‚§ 28 Abs 6 FinStrG‘ (1). Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH RS0086144:** Die Haftung ist keine Strafe, sondern eine »strafrechtliche (kriminelle) Bürgschaft«. **OGH RS0086184:** Die Haftung nach Abs 2 und 3 ist »bloße Ausfallshaftung«; nur die alte nach Abs 1 traf zur ungeteilten Hand (**RS0086186**).
* **OGH RS0086223:** Es genügt, wenn die Person des Abs 5 letzter Satz das Vergehen selbst verübt hat.
* **OGH RS0086226:** Mitglieder einer Personenvereinigung haften nicht für Geldstrafen. **OGH 12 Os 50/95:** Ihre Haftung erfasst nur Wertersätze und diese nur, soweit sie nicht im Vermögen der Vereinigung Deckung finden; jedes Mitglied haftet für seinen Anteil an diesem ungedeckten Teil (`mitgliedAnteil`).
* **VwGH Ra 2020/16/0136:** Für Taten ab 1. Jänner 2006 ist an die Stelle der Haftung nach Abs 1 die Verantwortlichkeit des Verbands getreten.

## Befunde

* **Vor 2006 haftete die Gesellschaft ohne Verschulden, heute nicht** (`haftung_abs1_grenztage`); dafür gibt es die Verbandsgeldbuße, und die schließt die Haftung aus (`haftung_p28_faelle`).

## Nicht modelliert

* Rechtsnachfolge in die Haftung (Abs 8, seit 31. Dezember 1991), das Verfahren gegen Haftungsbeteiligte, der Vollzug der Ersatzfreiheitsstrafe nach erfolgloser Einbringung beim Haftenden (Abs 7 Satz 3). Ob eine Verbandsgeldbuße zu verhängen ist, sagt `Verband.folge`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28, § 30 Abs 2 FinStrG (Haftung des Vertretenen und des Dienstgebers für Geldstrafe und Wertersatz, Mitglieder von Personenvereinigungen), OGH RS0086184, RS0086144, RS0086226, 12 Os 50/95, VwGH Ra 2020/16/0136 | `verschulden_faelle`, `haftung_p28_faelle`, `haftung_abs1_grenztage`, `mitglied_beispiel`

namespace AustrianLawLean.FinStrG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit fortgeltung)

/-! ## Verschulden (§ 28 Abs 4 und 5) -/

/-- Umstände zum Verschulden des Vertretenen oder Dienstgebers. -/
structure Verschulden where
  /-- lit a: auffallende Sorglosigkeit bei Auswahl oder Beaufsichtigung. -/
  auswahlAufsicht : Wertung
  /-- Er wusste vom Finanzvergehen. -/
  wusste : Bool
  /-- lit c: Er wusste es aus auffallender Sorglosigkeit nicht. -/
  sorglosUnwissend : Wertung
  /-- lit b und c: Die Verhinderung war ihm zuzumuten. -/
  zumutbar : Wertung
  deriving DecidableEq, Repr

/-- Musterfall: sorgfältig ausgewählt und beaufsichtigt, ahnungslos. -/
def musterSorgfaeltig : Verschulden := ⟨.nein, false, .nein, .ja⟩

/-- § 28 Abs 4: Liegt ein Verschulden vor? (lit b: gewusst und nicht verhindert; dass das Vergehen begangen wurde, zeigt, dass er es nicht verhindert hat.) -/
def verschulden (v : Verschulden) : Wertung := Wertung.oder v.auswahlAufsicht (Wertung.und v.zumutbar (if v.wusste then .ja else v.sorglosUnwissend))

/-- Jeder Buchstabe des Abs 4 für sich; Wissen ohne zumutbare Verhinderung genügt nicht. -/
theorem verschulden_faelle :
    verschulden musterSorgfaeltig = .nein ∧ verschulden { musterSorgfaeltig with auswahlAufsicht := .ja } = .ja ∧ verschulden { musterSorgfaeltig with wusste := true } = .ja ∧
    verschulden { musterSorgfaeltig with wusste := true, zumutbar := .nein } = .nein ∧ verschulden { musterSorgfaeltig with sorglosUnwissend := .ja } = .ja ∧
    verschulden { musterSorgfaeltig with sorglosUnwissend := .ja, zumutbar := .nein } = .nein ∧ verschulden { musterSorgfaeltig with sorglosUnwissend := .offen } = .offen := by
  decide

/-- Stellung einer Person im Rechtsgebilde (§ 28 Abs 5). -/
inductive Stellung where
  /-- Mitglied eines Organs, das die Geschäfte führt oder die Geschäftsführung überwacht. -/
  | geschaeftsfuehrungOderAufsicht
  /-- Zur Geschäftsführung berufenes Mitglied einer Personenvereinigung. -/
  | geschaeftsfuehrendesMitglied
  /-- Verantwortlich für den Gesamtbetrieb oder das betreffende Sachgebiet. -/
  | verantwortlichFuerBereich
  | sonstige
  deriving DecidableEq, Repr

/-- § 28 Abs 5: Begründet das Verschulden dieser Person die Haftung? Bei juristischen Personen und abgabepflichtigen Vermögensmassen das von Organmitgliedern, bei Personenvereinigungen das geschäftsführender Mitglieder, stets das von Bereichsverantwortlichen. -/
def verschuldenZaehlt (personenvereinigung : Bool) : Stellung → Bool
  | .geschaeftsfuehrungOderAufsicht => !personenvereinigung
  | .geschaeftsfuehrendesMitglied => personenvereinigung
  | .verantwortlichFuerBereich => true
  | .sonstige => false

/-- Alle Stellungen in beiden Rechtsgebilden. -/
theorem stellung_faelle :
    verschuldenZaehlt false .geschaeftsfuehrungOderAufsicht = true ∧ verschuldenZaehlt true .geschaeftsfuehrungOderAufsicht = false ∧ verschuldenZaehlt true .geschaeftsfuehrendesMitglied = true ∧
    verschuldenZaehlt false .geschaeftsfuehrendesMitglied = false ∧ verschuldenZaehlt false .verantwortlichFuerBereich = true ∧ verschuldenZaehlt true .verantwortlichFuerBereich = true ∧ verschuldenZaehlt false .sonstige = false := by
  decide

/-! ## Haftung und Inanspruchnahme (§ 28 Abs 2, 3, 7, 9, § 30 Abs 2) -/

/-- § 28 Abs 2 und 3 mit § 30 Abs 2: Haftet der Vertretene oder Dienstgeber? `imRahmen`: Tat im Rahmen der Vertretung oder der dienstlichen Obliegenheiten; `rechtzeitigAngezeigt`: von ihm angezeigt, solange eine Selbstanzeige noch strafbefreiend gewesen wäre. -/
def haftet (imRahmen : Wertung) (v : Verschulden) (rechtzeitigAngezeigt : Wertung) : Wertung := Wertung.und imRahmen (Wertung.und (verschulden v) (Wertung.nicht rechtzeitigAngezeigt))

/-- § 28 Abs 7 und 9: Darf die Haftung in Anspruch genommen werden? Erst wenn beim Bestraften nichts zu holen ist und keine Verbandsgeldbuße zu verhängen ist (Abs 9 seit 31. Dezember 2005). -/
def inAnspruchZuNehmen (recht : Datum) (haftung : Wertung) (uneinbringlich offenkundigAussichtslos : Bool) (verbandsgeldbusse : Wertung) : Wertung :=
  if uneinbringlich || offenkundigAussichtslos then Wertung.und haftung (if seit .verbaende2005 recht then Wertung.nicht verbandsgeldbusse else .ja) else .nein

/-- Haftung: Tat außerhalb des Dienstes, kein Verschulden, rechtzeitige Anzeige; Inanspruchnahme: Ausfallshaftung und Vorrang der Verbandsgeldbuße. -/
theorem haftung_p28_faelle :
    haftet .ja { musterSorgfaeltig with auswahlAufsicht := .ja } .nein = .ja ∧ haftet .nein { musterSorgfaeltig with auswahlAufsicht := .ja } .nein = .nein ∧ haftet .ja musterSorgfaeltig .nein = .nein ∧ haftet .ja { musterSorgfaeltig with wusste := true } .ja = .nein ∧
    inAnspruchZuNehmen ⟨2024, 3, 1⟩ .ja true false .nein = .ja ∧ inAnspruchZuNehmen ⟨2024, 3, 1⟩ .ja false true .nein = .ja ∧ inAnspruchZuNehmen ⟨2024, 3, 1⟩ .ja false false .nein = .nein ∧ inAnspruchZuNehmen ⟨2024, 3, 1⟩ .nein true false .nein = .nein ∧
    inAnspruchZuNehmen ⟨2005, 12, 31⟩ .ja true false .ja = .nein ∧ inAnspruchZuNehmen ⟨2005, 12, 30⟩ .ja true false .ja = .ja := by
  decide +kernel

/-- § 28 Abs 1 alt mit § 265 Abs 1h: Haftet die juristische Person ohne eigenes Verschulden zur ungeteilten Hand für die Strafe eines Organmitglieds? Nur für Taten bis 30. Dezember 2005; für Taten vor 1976 `offen`. -/
def haftetNachAbs1 (tat : Datum) (inAusuebungDerOrganfunktion rechtzeitigAngezeigt : Wertung) : Wertung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ then .offen else if fortgeltung .p28Abs1 tat then Wertung.und inAusuebungDerOrganfunktion (Wertung.nicht rechtzeitigAngezeigt) else .nein

/-- Grenztage der alten Haftung. -/
theorem haftung_abs1_grenztage :
    haftetNachAbs1 ⟨2005, 12, 30⟩ .ja .nein = .ja ∧ haftetNachAbs1 ⟨2005, 12, 31⟩ .ja .nein = .nein ∧ haftetNachAbs1 ⟨2005, 12, 30⟩ .nein .nein = .nein ∧ haftetNachAbs1 ⟨2005, 12, 30⟩ .ja .ja = .nein ∧
    haftetNachAbs1 ⟨1976, 1, 1⟩ .ja .nein = .ja ∧ haftetNachAbs1 ⟨1975, 12, 31⟩ .ja .nein = .offen := by
  decide +kernel

/-! ## Mitglieder von Personenvereinigungen (§ 28 Abs 6) -/

/-- § 28 Abs 6 Satz 2: Wertersatz in Cent, für den ein Mitglied mit seinem privaten Vermögen haftet: der Anteil seiner Beteiligung (`anteil` von `nenner`) an dem Teil, den das Vermögen der Vereinigung nicht deckt (OGH 12 Os 50/95), abgerundet. Für Geldstrafen haftet es nie. `none`, wenn die Beteiligung kein Bruchteil bis zum Ganzen ist. -/
def mitgliedAnteil (wertersatzCent gedecktCent anteil nenner : Nat) : Option Nat := if nenner = 0 ∨ nenner < anteil then none else some ((wertersatzCent - gedecktCent) * anteil / nenner)

/-- Wertersatz 9 000, Beteiligung ein Drittel: ohne Deckung 3 000; sind 3 000 gedeckt, 2 000; ist alles gedeckt, nichts. Bei zwei Dritteln 4 000. -/
theorem mitglied_beispiel :
    mitgliedAnteil 9000 0 1 3 = some 3000 ∧ mitgliedAnteil 9000 3000 1 3 = some 2000 ∧ mitgliedAnteil 9000 9000 1 3 = some 0 ∧ mitgliedAnteil 9000 9500 1 3 = some 0 ∧ mitgliedAnteil 9000 3000 2 3 = some 4000 ∧
    mitgliedAnteil 9000 0 3 3 = some 9000 ∧ mitgliedAnteil 9000 0 4 3 = none ∧ mitgliedAnteil 9000 0 0 0 = none := by
  decide

end AustrianLawLean.FinStrG.Haftung
