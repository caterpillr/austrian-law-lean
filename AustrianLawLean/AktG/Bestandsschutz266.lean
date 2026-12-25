import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aktiengesellschaft: Bestandschutz, Verweisungen und Vollziehung (§§ 266, 268, 271 Satz 1, 273 AktG, Art. 8 AktG)

**Bestandschutz** heißt: Was bei Inkrafttreten des Gesetzes (1. Jänner 1966) erlaubt und eingetragen war, darf bleiben, auch wenn das neue Gesetz
strengere Regeln hat. Das Modul erfasst den alten Sitz, die alte Höchstzahl der Aufsichtsratsmitglieder, die Auslegung alter Verweisungen und die
Vollziehung. Jede Funktion mit Zeitbezug antwortet ab der gelesenen Fassung (1. August 2009, sonst `none`).

Fassung: RIS, geltende Fassung am 25. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 266 (`NOR40109421`), § 268 (`NOR40109422`), § 271
(`NOR40109423`), § 273 (`NOR12027518`), Art. 8 (`NOR40034187`), Art. 8 § 1 (`NOR40061661`). Frühere Fassungen: § 266 `NOR12038762`, § 268
`NOR12027513`, § 271 `NOR12027516`.

Zitate:
  * § 266: „Ein bei Inkrafttreten dieses Bundesgesetzes im Firmenbuch eingetragener Sitz einer Aktiengesellschaft kann beibehalten werden, auch wenn er den Vorschriften des § 5 nicht entspricht.“
  * § 268: „Von der Vorschrift des § 86 Abs. 1 ausgenommen sind Aktiengesellschaften, insoweit sie nach den bisherigen Bestimmungen berechtigt waren, in ihrer Satzung eine höhere Zahl der Ausichtsratsmitglieder festzusetzen.“
  * § 271 Satz 1: „Soweit in anderen bundesgesetzlichen Vorschriften auf Bestimmungen verwiesen ist, die durch dieses Bundesgesetz abgeändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“
  * § 273: „Mit der Vollziehung dieses Bundesgesetzes ist, soweit in ihm nichts anderes bestimmt ist, das Bundesminsterium für Justiz betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), Justiz: ‚AktG §266‘, ‚§268‘, ‚§271‘, ‚§273‘ und ‚Art. 8‘ kein Rechtssatz; in Entscheidungstexten ‚§ 271 AktG‘ 1
Treffer (1Ob216/75, zu einer früheren Fassung, nicht gelesen).

## Spannungen

### `vollzieher273`: Schreibweise im RIS

§ 273 schreibt im RIS ‚Bundesminsterium‘ (ohne i) und § 268 ‚Ausichtsratsmitglieder‘; zitiert ist der Text wie im RIS.

## Befunde

* **Der alte Sitz darf bleiben (`sitzBestand266_faelle`):** Wer am 1. Jänner 1966 mit diesem Sitz eingetragen war, darf ihn behalten, auch wenn er
  § 5 nicht entspricht; ein neuer Sitz braucht § 5.
* **Alte Höchstzahl (`aufsichtsratGroesse268_grenzen`):** Durfte die Satzung früher mehr als 20 Mitglieder vorsehen, darf sie das weiter, bis zur
  damals erlaubten Zahl.

**Annahmen:** (1) Ob eine frühere Vorschrift eine höhere Zahl erlaubte, ist eine Eingabe. (2) ‚Unverändert beibehalten‘ ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert art8@NOR40034187/t1: Umsetzungshinweis zur Richtlinie 2000/35/EG ohne eigene Rechtsfolge.
* @nicht-modelliert art8p1/t1: Umsetzungshinweis zu EU-Rechtsakten ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 266, 268, 271, 273, Art. 8 AktG | `sitzBestand266_faelle`, `aufsichtsratGroesse268_grenzen`, `verweis_vollziehung_faelle`

namespace AustrianLawLean.AktG.Bestandsschutz266

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Beginn der gelesenen Fassungen der §§ 266, 268 und 271 (`NOR40109421`, `NOR40109422`, `NOR40109423`). -/
def fassung266 : Datum := ⟨2009, 8, 1⟩

/-! ## § 266: der alte Sitz -/

/-- **§ 266:** Darf die Gesellschaft ihren Sitz führen? Ein Sitz, der § 5 entspricht (`entsprichtParagraf5`), ohnehin; sonst, wenn er schon beim Inkrafttreten
    des Gesetzes (1. Jänner 1966) im Firmenbuch eingetragen war und beibehalten wird. Sonst zählt § 5 allein (Wertung weitergegeben). Ab der gelesenen
    Fassung, davor `none`.
    * @key p266/t1 -/
def sitzBestand266 (tag : Datum) (entsprichtParagraf5 : Wertung) (beiInkrafttretenEingetragen unveraendertBeibehalten : Bool) : Option Wertung :=
  if Datum.lt tag fassung266 then none
  else some (Wertung.oder entsprichtParagraf5 (Wertung.ofBool (beiInkrafttretenEingetragen && unveraendertBeibehalten)))

/-! ## § 268: die alte Höchstzahl der Aufsichtsratsmitglieder -/

/-- **§ 268:** Ist die Größe des Aufsichtsrats nach § 86 Abs 1 (3 bis 20) oder nach der Ausnahme zulässig? Eine Gesellschaft, die nach den bisherigen
    Bestimmungen eine höhere Zahl in der Satzung festsetzen durfte (`fruehereHoechstzahl`, `none`: nicht), ist ‚insoweit‘ ausgenommen: bis zu dieser Zahl.
    Die Untergrenze drei bleibt. Ob die alten Bestimmungen das erlaubten, ist eine Eingabe. Ab der gelesenen Fassung, davor `none`.
    * @key p268/t1 -/
def aufsichtsratGroesse268 (tag : Datum) (anzahl : Nat) (fruehereHoechstzahl : Option Nat) : Option Bool :=
  if Datum.lt tag fassung266 then none
  else some (Grundzuege.aufsichtsratGroesseOk anzahl ||
    match fruehereHoechstzahl with
    | some h => decide (3 ≤ anzahl) && decide (anzahl ≤ h)
    | none => false)

/-! ## § 271 Satz 1 und § 273 -/

/-- **§ 271 Satz 1:** Erhält ein Verweis in einem anderen Bundesgesetz seinen Inhalt aus den entsprechenden Bestimmungen dieses Gesetzes? Wenn er auf eine
    Bestimmung verweist, die durch dieses Gesetz abgeändert oder aufgehoben wird; sonst ‚nicht geregelt‘. Ab der gelesenen Fassung, davor `none`.
    * @key p271/t1/satz1 -/
def verweisInhalt271 (tag : Datum) (inAnderemBundesgesetz zielDurchDiesesGesetzGeaendertOderAufgehoben : Bool) : Option Ausgang :=
  if Datum.lt tag fassung266 then none
  else some (if inAnderemBundesgesetz && zielDurchDiesesGesetzGeaendertOderAufgehoben then .besteht else .nichtGeregelt)

/-- Wer das Gesetz vollzieht. -/
inductive Vollzieher273 where
  /-- Das Bundesministerium für Justiz (im RIS: ‚Bundesminsterium‘). -/
  | justizministerium
  /-- Die im Gesetz sonst genannte Stelle. -/
  | andereStelle
  deriving DecidableEq, Repr

/-- **§ 273:** Mit der Vollziehung ist das Justizministerium betraut, ‚soweit‘ im Gesetz nichts anderes bestimmt ist. `anderesBestimmt`: das Gesetz
    bestimmt für die betreffende Frage eine andere Stelle.
    * @key p273/t1 -/
def vollzieher273 (anderesBestimmt : Bool) : Vollzieher273 := if anderesBestimmt then .andereStelle else .justizministerium

/-! ## Sätze -/

/-- § 266: der Bestandschutz braucht beides, Eintragung damals und unveränderten Sitz; § 5 genügt allein. -/
theorem sitzBestand266_faelle :
    sitzBestand266 ⟨2026, 1, 1⟩ .nein true true = some .ja ∧ sitzBestand266 ⟨2026, 1, 1⟩ .nein true false = some .nein ∧
    sitzBestand266 ⟨2026, 1, 1⟩ .nein false true = some .nein ∧ sitzBestand266 ⟨2026, 1, 1⟩ .offen false true = some .offen ∧
    sitzBestand266 ⟨2026, 1, 1⟩ .ja false false = some .ja ∧ sitzBestand266 ⟨2009, 7, 31⟩ .ja true true = none := by decide

/-- § 268: 20 ist die Höchstzahl, die alte Ermächtigung hebt sie genau bis zur alten Zahl; die Untergrenze bleibt. -/
theorem aufsichtsratGroesse268_grenzen :
    aufsichtsratGroesse268 ⟨2026, 1, 1⟩ 20 none = some true ∧ aufsichtsratGroesse268 ⟨2026, 1, 1⟩ 21 none = some false ∧
    aufsichtsratGroesse268 ⟨2026, 1, 1⟩ 30 (some 30) = some true ∧ aufsichtsratGroesse268 ⟨2026, 1, 1⟩ 31 (some 30) = some false ∧
    aufsichtsratGroesse268 ⟨2026, 1, 1⟩ 2 (some 30) = some false ∧ aufsichtsratGroesse268 ⟨2026, 1, 1⟩ 3 none = some true ∧
    aufsichtsratGroesse268 ⟨2009, 7, 31⟩ 5 none = none := by decide

/-- § 271 Satz 1 und § 273. -/
theorem verweis_vollziehung_faelle :
    verweisInhalt271 ⟨2026, 1, 1⟩ true true = some .besteht ∧ verweisInhalt271 ⟨2026, 1, 1⟩ false true = some .nichtGeregelt ∧
    verweisInhalt271 ⟨2026, 1, 1⟩ true false = some .nichtGeregelt ∧ verweisInhalt271 ⟨2009, 7, 31⟩ true true = none ∧
    vollzieher273 false = .justizministerium ∧ vollzieher273 true = .andereStelle := by decide

/-- Der erste Tag der gelesenen Fassung zählt schon. -/
theorem fassung266_erster_tag :
    sitzBestand266 ⟨2009, 8, 1⟩ .ja false false = some .ja ∧ aufsichtsratGroesse268 ⟨2009, 8, 1⟩ 5 none = some true ∧
    verweisInhalt271 ⟨2009, 8, 1⟩ true true = some .besteht := by decide

end AustrianLawLean.AktG.Bestandsschutz266
