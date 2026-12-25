import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Sofort ins Register, ohne Sachbearbeiter (§§ 342 bis 344a GewO 1994)

Manche Anträge erledigt das Gewerberegister (‚GISA‘) selbst: Wer sich elektronisch ausweist und alles, was verlangt wird, automatisch prüfbar ist, kann sofort eingetragen werden. Sonst prüft ein Mensch.
Ob Straftaten aus dem Ausland einer Berechtigung entgegenstehen, darf der Antragsteller statt mit einem Strafregisterauszug an Eides statt erklären (‚eidesstattliche Erklärung‘). War sie falsch, stellt die Behörde das mit Bescheid fest.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 342 (`NOR40263430`), § 343 (`NOR40263418`) seit 1. Jänner 2026 (§ 382 Abs 115),
§ 344 (`NOR40263431`) und § 344a (`NOR40263432`) seit 23. Juli 2024. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 342 GewO 1994:**
  * § 342 Abs 1 Satz 1: „Anbringen, deren Erledigung im GISA von der Behörde einzutragen ist, können durch unmittelbare elektronische Eintragung in das GISA erledigt werden, wenn“
  * § 342 Abs 1 Z 1: „das Anbringen elektronisch im Wege des GISA eingebracht worden ist,“
  * § 342 Abs 1 Z 2: „das Anbringen elektronisch mittels der Funktion E-ID (§ 4 des Bundesgesetzes über Regelungen zur Erleichterung des elektronischen Verkehrs mit öffentlichen Stellen (E-Government-Gesetz – E-GovG) oder einem anderen in Abs. 2 genannten elektronischen Authentizitätsnachweis des Einschreiters versehen ist,“
  * § 342 Abs 1 Z 3: „der Einschreiter Inhaber der Rechte ist oder Inhaber der Rechte sein will, auf welche sich das Anbringen bezieht,“
  * § 342 Abs 1 Z 4: „alle gesetzlichen Voraussetzungen für die Begründung oder Beendigung des mit dem Anbringen begehrten Rechts automatisiert durch das GISA validiert werden können.“
  * § 342 Abs 2: „Als elektronisch authentifiziert im Sinne des Abs. 1 Z 2 gelten auch Anbringen, die mit elektronischer Signatur des Unternehmensserviceportals oder der Landeskammern der gewerblichen Wirtschaft versehen sind.“
* **§ 343 GewO 1994:**
  * § 343 Abs 1: „Die Erledigung von Anbringen durch Eintragung in das GISA in Verfahren, die gemäß § 342 Abs. 1 geführt wurden, gilt als durch den Leiter der jeweils zuständigen Behörde genehmigt.“
  * § 343 Abs 2: „In Fällen, in denen ein Anbringen durch unmittelbare elektronische Eintragung mangels Erfüllung der Voraussetzungen gemäß § 342 Abs. 1 nicht erledigt werden kann, hat die jeweils zuständige Behörde das Anbringen nach Prüfung durch eine natürliche Person zu erledigen.“
  * § 343 Abs 3: „Der Auftragsverarbeiter gemäß § 365 Abs. 3 hat den Einschreiter nach Abschluss der Eingabe des elektronisch im Wege des GISA eingebrachten Anbringens in technisch geeigneter Weise unter Angabe der jeweils zuständigen Behörde zu informieren, ob die Erledigung durch unmittelbare elektronische Eintragung in das GISA erfolgt ist oder ob eine Prüfung gemäß Abs. 2 erforderlich ist.“
* **§ 344 GewO 1994:**
  * § 344 Abs 1: „Bei der Prüfung der gesetzlichen Voraussetzungen gemäß § 340 Abs. 1 erster Satz und § 345 Abs. 3 ist zum Nachweis des Nichtvorliegens von im Ausland entstandenen Ausschlussgründen gemäß § 13 ausreichend, wenn der Einschreiter im Anbringen eidesstattlich erklärt, dass für ihn und für alle natürlichen Personen, denen ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, kein Gewerbeausschließungsgrund im Sinne des § 13 vorliegt.“
  * § 344 Abs 2: „Bei der Erledigung von Anbringen anderer Rechtsträger als natürlicher Personen ist betreffend die Prüfung des Nichtvorliegens von Ausschlussgründen gemäß § 13 von natürlichen Personen, denen ein maßgebender Einfluss auf den Betrieb der Geschäfte eines anderen Rechtsträgers als einer natürlichen Person zusteht oder zugestanden ist, die Überprüfung jener natürlicher Personen, die sich unmittelbar aus dem den Einschreiter betreffenden Bestand des Firmenbuchs oder des Zentralen Vereinsregisters ergeben, ausreichend, wenn der Einschreiter im Anbringen eidesstattlich erklärt, dass für ihn und für alle natürlichen Personen, denen ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, kein Gewerbeausschließungsgrund im Sinne des § 13 vorliegt.“
  * § 344 Abs 3: „Bei der Erledigung von Anbringen natürlicher Personen ist betreffend die Prüfung des Nichtvorliegens von Ausschlussgründen gemäß § 13 Abs. 5 die Überprüfung jener anderen Rechtsträger als natürlicher Personen, zu denen der Einschreiter unmittelbar als Person im betreffenden Bestand des Firmenbuchs oder des Zentralen Vereinsregisters eingetragen ist, ausreichend, wenn der Einschreiter im Anbringen eidesstattlich erklärt, dass für ihn kein Gewerbeausschließungsgrund im Sinne des § 13 Abs. 5 vorliegt.“
* **§ 344a GewO 1994:**
  * § 344a Abs 1: „Sofern die Gewerbeberechtigung nach dem gemäß § 87 Abs. 9 im GISA gesetzten Vermerk endet, ehe das Gewerbeentziehungsverfahren gemäß § 87 Abs. 1 Z 3a oder ein Widerrufsverfahren gemäß § 91 Abs. 1 oder das Entfernungsverfahren gemäß § 91 Abs. 2 abgeschlossen worden ist, hat die Behörde das betreffende Verfahren als Feststellungsverfahren fortzuführen und anstelle der Gewerbeentziehung, des Widerrufs oder der Entfernung mit Bescheid festzustellen, dass der Gewerbeinhaber, der gewerberechtliche Geschäftsführer oder eine natürliche Person, der ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, eine wahrheitswidrige Eidesstattliche Erklärung im Sinne des § 344 abgegeben hat.“
  * § 344a Abs 2: „Im Fall der Endigung der Gewerbeberechtigung aus dem Grund des Todes der natürlichen Person ist das Fortführungsverfahren gemäß Abs. 1 nicht zu führen.“
  * § 344a Abs 3: „Wenn die jeweils zuständige Behörde ein Anbringen gemäß § 343 Abs. 2 nach Prüfung durch eine natürliche Person zu erledigen hat und der jeweils zuständigen Behörde in diesem Verfahren zur Kenntnis kommt, dass der Gewerbeinhaber, der gewerberechtliche Geschäftsführer oder eine natürliche Person, der ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, eine wahrheitswidrige Eidesstattliche Erklärung im Sinne des § 344 abgegeben hat, hat die jeweils zuständige Behörde dies gleichzeitig mit der Erledigung mit Bescheid festzustellen.“
  * § 344a Abs 4: „Im Fall einer Aufforderung zur Entfernung einer natürlichen Person, der ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, gemäß § 91 Abs. 2 aus dem Grund des § 87 Abs. 1 Z 3a hat die Behörde gleichzeitig mit der Aufforderung mit Bescheid festzustellen, dass die natürliche Person, der ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, eine wahrheitswidrige Eidesstattliche Erklärung im Sinne des § 344 abgegeben hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Paragrafen wurde keine Rechtsprechung abgefragt.

## Spannungen

Keine belegte.

## Befunde

* **Endet die Berechtigung mitten in einem der drei Entziehungs-, Widerrufs- oder Entfernungsverfahren, läuft es als Feststellung weiter** (`wegfall_faelle`).

## Annahmen

* Zu den elektronischen Authentizitätsnachweisen nach Abs 1 Z 2 zählen die E-ID und nach Abs 2 die Signatur des Unternehmensserviceportals oder einer Landeskammer; andere Nachweise zählen nicht.
* Die vier Voraussetzungen des § 342 Abs 1 müssen zusammen vorliegen (§ 343 Abs 2 setzt das voraus).
* Die eidesstattliche Erklärung ersetzt nach § 344 Abs 1 nur den Nachweis für im Ausland entstandene Gründe; für inländische Gründe sagt die Stelle nichts.
* Ob eine Erklärung wahrheitswidrig war, stellt die Behörde fest; das Modul rechnet nur, ob das Verfahren weiterläuft und wann der Bescheid zu ergehen hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 342 bis 344a GewO 1994 | `fehlendeVoraussetzungen`, `erledigungsweg`, `verfahrenNachEndigung`

namespace AustrianLawLean.GewO.Gisa342

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 342 und 343. -/
def fassung342 : Datum := ⟨2026, 1, 1⟩
/-- Beginn der gelesenen Fassung der §§ 344 und 344a. -/
def fassung344 : Datum := ⟨2024, 7, 23⟩

/-! ## §§ 342, 343: Direkte Eintragung -/

/-- Wie sich der Einschreiter elektronisch ausweist. -/
inductive Nachweis where
  | eId
  /-- Elektronische Signatur des Unternehmensserviceportals. -/
  | signaturUsp
  /-- Elektronische Signatur einer Landeskammer der gewerblichen Wirtschaft. -/
  | signaturLandeskammer
  | anderer
  | keiner
  deriving DecidableEq, Repr

/-- Gilt das Anbringen als elektronisch authentifiziert?
    @key 10007517/p342/abs2 -/
def authentifiziert : Nachweis → Bool
  | .eId | .signaturUsp | .signaturLandeskammer => true
  | .anderer | .keiner => false

/-- Die Tatsachen zu einem Anbringen, dessen Erledigung ins GISA einzutragen ist. -/
structure Anbringen where
  elektronischImWegDesGisa : Bool
  nachweis : Nachweis
  /-- Der Einschreiter ist Inhaber der betroffenen Rechte oder will es werden. -/
  istOderWillRechtsinhaber : Bool
  /-- Alle Voraussetzungen kann das GISA automatisiert prüfen. -/
  automatisiertValidierbar : Bool

/-- Was für die unmittelbare Eintragung fehlt. -/
inductive Fehlt where
  | einbringungImWegDesGisa | authentizitaetsnachweis | rechtsinhaberschaft | automatisierteValidierbarkeit
  deriving DecidableEq, Repr

/-- Die fehlenden Voraussetzungen; leer heißt, das Anbringen kann unmittelbar ins GISA eingetragen werden.
    @key 10007517/p342/abs1/satz1
    @key 10007517/p342/abs1/z1
    @key 10007517/p342/abs1/z2
    @key 10007517/p342/abs1/z3
    @key 10007517/p342/abs1/z4 -/
def fehlendeVoraussetzungen (tag : Datum) (a : Anbringen) : Option (List Fehlt) :=
  seit fassung342 tag <|
    (if a.elektronischImWegDesGisa then [] else [.einbringungImWegDesGisa]) ++
    (if authentifiziert a.nachweis then [] else [.authentizitaetsnachweis]) ++
    (if a.istOderWillRechtsinhaber then [] else [.rechtsinhaberschaft]) ++
    (if a.automatisiertValidierbar then [] else [.automatisierteValidierbarkeit])

/-- Wie das Anbringen erledigt wird. -/
inductive Erledigungsweg where
  /-- Unmittelbare elektronische Eintragung. -/
  | unmittelbar
  /-- Nach Prüfung durch eine natürliche Person. -/
  | pruefungDurchMensch
  deriving DecidableEq, Repr

/-- @key 10007517/p343/abs2 -/
def erledigungsweg (tag : Datum) (a : Anbringen) : Option Erledigungsweg :=
  (fehlendeVoraussetzungen tag a).map fun f => if f.isEmpty then .unmittelbar else .pruefungDurchMensch

/-- Gilt die Eintragung als vom Leiter der zuständigen Behörde genehmigt? Bei unmittelbarer Eintragung.
    @key 10007517/p343/abs1 -/
def giltAlsGenehmigt (tag : Datum) (a : Anbringen) : Option (Aussage Bool) :=
  (erledigungsweg tag a).map fun w => if w == .unmittelbar then .gilt true else .nichtGeregelt

/-- Die Information an den Einschreiter: die zuständige Behörde und, ob unmittelbar eingetragen wurde oder ein Mensch prüfen muss. -/
structure Mitteilung (β : Type) where
  zustaendigeBehoerde : β
  weg : Erledigungsweg
  deriving DecidableEq, Repr

/-- Was nach Abschluss der Eingabe eines im Weg des GISA eingebrachten Anbringens mitzuteilen ist. Für andere Anbringen regelt der Absatz nichts.
    @key 10007517/p343/abs3 -/
def mitteilung {β : Type} (tag : Datum) (a : Anbringen) (zustaendigeBehoerde : β) : Option (Aussage (Mitteilung β)) :=
  (erledigungsweg tag a).map fun w => if a.elektronischImWegDesGisa then .gilt ⟨zustaendigeBehoerde, w⟩ else .nichtGeregelt

/-! ## § 344: Eidesstattliche Erklärung -/

/-- Wessen Voraussetzungen geprüft werden. -/
inductive Pruefung where
  /-- Gewerbeanmeldung (§ 340 Abs 1 Satz 1). -/
  | anmeldung
  /-- Anzeige nach § 345 Abs 3. -/
  | anzeige345
  | andere
  deriving DecidableEq, Repr

/-- Reicht die Erklärung an Eides statt, dass weder der Einschreiter noch die Personen mit maßgebendem Einfluss ausgeschlossen sind, als Nachweis für im Ausland entstandene Ausschlussgründe?
    @key 10007517/p344/abs1 -/
def erklaerungGenuegtFuerAuslandsgruende (tag : Datum) (p : Pruefung) (imAuslandEntstanden erklaert : Bool) : Option (Aussage Bool) :=
  seit fassung344 tag <| if p != .andere && imAuslandEntstanden then .gilt erklaert else .nichtGeregelt

/-- Reicht bei anderen Rechtsträgern als natürlichen Personen die Prüfung der unmittelbar aus Firmenbuch oder Vereinsregister ersichtlichen Einflusspersonen?
    @key 10007517/p344/abs2 -/
def registerpruefungEinflusspersonenGenuegt (tag : Datum) (einschreiterNatuerlichePerson erklaertKeinGrund : Bool) : Option (Aussage Bool) :=
  seit fassung344 tag <| if einschreiterNatuerlichePerson then .nichtGeregelt else .gilt erklaertKeinGrund

/-- Reicht bei natürlichen Personen für § 13 Abs 5 die Prüfung der Rechtsträger, bei denen sie unmittelbar im Firmenbuch oder Vereinsregister steht?
    @key 10007517/p344/abs3 -/
def registerpruefungRechtstraegerGenuegt (tag : Datum) (einschreiterNatuerlichePerson erklaertKeinGrundNach13Abs5 : Bool) : Option (Aussage Bool) :=
  seit fassung344 tag <| if einschreiterNatuerlichePerson then .gilt erklaertKeinGrundNach13Abs5 else .nichtGeregelt

/-! ## § 344a: Wenn die Berechtigung vor dem Verfahrensende wegfällt -/

/-- Wodurch die Berechtigung endet. -/
inductive Endigung where
  | todDerNatuerlichenPerson | andere
  deriving DecidableEq, Repr

/-- Was mit dem Verfahren geschieht. -/
inductive Fortgang where
  /-- Fortführung als Feststellungsverfahren; statt Entziehung, Widerruf oder Entfernung wird festgestellt, dass die Erklärung wahrheitswidrig war. -/
  | feststellungsverfahren
  | nichtFortfuehren
  deriving DecidableEq, Repr

/-- Welches Verfahren noch läuft. -/
inductive Verfahren where
  /-- Gewerbeentziehung nach § 87 Abs 1 Z 3a. -/
  | entziehung87Abs1Z3a
  /-- Widerruf nach § 91 Abs 1. -/
  | widerruf91Abs1
  /-- Entfernung einer Person nach § 91 Abs 2. -/
  | entfernung91Abs2
  | anderes
  deriving DecidableEq, Repr

/-- Endet die Berechtigung nach dem Vermerk im GISA (§ 87 Abs 9), bevor eines der drei Verfahren abgeschlossen ist, läuft es als Feststellungsverfahren weiter, außer bei Tod der natürlichen Person.
    Für andere Verfahren regelt die Stelle nichts.
    @key 10007517/p344a/abs1
    @key 10007517/p344a/abs2 -/
def verfahrenNachEndigung (tag : Datum) (v : Verfahren) (endetNachDemVermerk abgeschlossen : Bool) (e : Endigung) : Option (Aussage Fortgang) :=
  seit fassung344 tag <|
    if v != .anderes && endetNachDemVermerk && !abgeschlossen then
      .gilt (if e == .todDerNatuerlichenPerson then .nichtFortfuehren else .feststellungsverfahren)
    else .nichtGeregelt

/-- Stellt die Behörde die falsche Erklärung gleichzeitig mit der Erledigung mit Bescheid fest? Wenn sie nach Prüfung durch einen Menschen erledigt und dabei davon erfährt.
    @key 10007517/p344a/abs3 -/
def feststellungMitErledigung (tag : Datum) (a : Anbringen) (wahrheitswidrigBekannt : Bool) : Option (Aussage Bool) :=
  match erledigungsweg tag a, seit fassung344 tag wahrheitswidrigBekannt with
  | some w, some bekannt => some (if w == .pruefungDurchMensch && bekannt then .gilt true else .nichtGeregelt)
  | _, _ => none

/-- Stellt die Behörde die falsche Erklärung gleichzeitig mit der Aufforderung zur Entfernung nach § 91 Abs 2 fest? Wenn die Aufforderung auf § 87 Abs 1 Z 3a beruht.
    @key 10007517/p344a/abs4 -/
def feststellungMitAufforderung (tag : Datum) (aufforderungNach91Abs2 grundZ3a : Bool) : Option (Aussage Bool) :=
  seit fassung344 tag <| if aufforderungNach91Abs2 && grundZ3a then .gilt true else .nichtGeregelt

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩
private def alles : Anbringen := { elektronischImWegDesGisa := true, nachweis := .eId, istOderWillRechtsinhaber := true, automatisiertValidierbar := true }

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem register_vor_fassung_ohne_antwort :
    fehlendeVoraussetzungen ⟨2025, 12, 31⟩ alles = none ∧ erledigungsweg ⟨2025, 12, 31⟩ alles = none ∧
    feststellungMitAufforderung ⟨2024, 7, 22⟩ true true = none := by decide

/-- **Satz (unmittelbare Eintragung):** Alle vier Voraussetzungen führen zur unmittelbaren Eintragung, jede fehlende zur Prüfung durch einen Menschen. -/
theorem eintragung_faelle :
    fehlendeVoraussetzungen heute alles = some [] ∧ erledigungsweg heute alles = some .unmittelbar ∧
    giltAlsGenehmigt heute alles = some (.gilt true) ∧ mitteilung heute alles "BH Liezen" = some (.gilt ⟨"BH Liezen", .unmittelbar⟩) ∧
    mitteilung heute { alles with nachweis := .keiner } "BH Liezen" = some (.gilt ⟨"BH Liezen", .pruefungDurchMensch⟩) ∧
    mitteilung heute { alles with elektronischImWegDesGisa := false } "BH Liezen" = some .nichtGeregelt ∧
    erledigungsweg heute { alles with elektronischImWegDesGisa := false } = some .pruefungDurchMensch ∧
    erledigungsweg heute { alles with nachweis := .anderer } = some .pruefungDurchMensch ∧
    erledigungsweg heute { alles with nachweis := .signaturLandeskammer } = some .unmittelbar ∧
    erledigungsweg heute { alles with nachweis := .signaturUsp } = some .unmittelbar ∧
    fehlendeVoraussetzungen heute { alles with istOderWillRechtsinhaber := false } = some [.rechtsinhaberschaft] ∧
    fehlendeVoraussetzungen heute { alles with automatisiertValidierbar := false } = some [.automatisierteValidierbarkeit] ∧
    giltAlsGenehmigt heute { alles with nachweis := .keiner } = some .nichtGeregelt := by decide

/-- **Satz (eidesstattliche Erklärung):** Nur für Auslandsgründe bei Anmeldung und Anzeige; Registerprüfung je nach Person. -/
theorem erklaerung_faelle :
    erklaerungGenuegtFuerAuslandsgruende heute .anmeldung true true = some (.gilt true) ∧
    erklaerungGenuegtFuerAuslandsgruende heute .anzeige345 true false = some (.gilt false) ∧
    erklaerungGenuegtFuerAuslandsgruende heute .anmeldung false true = some .nichtGeregelt ∧
    erklaerungGenuegtFuerAuslandsgruende heute .andere true true = some .nichtGeregelt ∧
    registerpruefungEinflusspersonenGenuegt heute false true = some (.gilt true) ∧
    registerpruefungEinflusspersonenGenuegt heute true true = some .nichtGeregelt ∧
    registerpruefungRechtstraegerGenuegt heute true true = some (.gilt true) ∧
    registerpruefungRechtstraegerGenuegt heute false true = some .nichtGeregelt := by decide

/-- **Satz (§ 344a):** Weiterführen, bei Tod nicht; Feststellung mit Erledigung oder Aufforderung. -/
theorem wegfall_faelle :
    verfahrenNachEndigung heute .entziehung87Abs1Z3a true false .andere = some (.gilt .feststellungsverfahren) ∧
    verfahrenNachEndigung heute .entziehung87Abs1Z3a true false .todDerNatuerlichenPerson = some (.gilt .nichtFortfuehren) ∧
    verfahrenNachEndigung heute .entziehung87Abs1Z3a true true .andere = some .nichtGeregelt ∧
    verfahrenNachEndigung heute .entziehung87Abs1Z3a false false .andere = some .nichtGeregelt ∧
    verfahrenNachEndigung heute .widerruf91Abs1 true false .andere = some (.gilt .feststellungsverfahren) ∧
    verfahrenNachEndigung heute .entfernung91Abs2 true false .andere = some (.gilt .feststellungsverfahren) ∧
    verfahrenNachEndigung heute .anderes true false .andere = some .nichtGeregelt ∧
    feststellungMitErledigung heute { alles with nachweis := .keiner } true = some (.gilt true) ∧
    feststellungMitErledigung heute alles true = some .nichtGeregelt ∧
    feststellungMitAufforderung heute true true = some (.gilt true) ∧ feststellungMitAufforderung heute true false = some .nichtGeregelt := by decide


/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem register_beginn_je_funktion :
    (∀ (a : Anbringen), (fehlendeVoraussetzungen ⟨2026, 1, 1⟩ a).isSome = true ∧ fehlendeVoraussetzungen ⟨2025, 12, 31⟩ a = none) ∧
    (∀ (p : Pruefung) (imAuslandEntstanden erklaert : Bool), (erklaerungGenuegtFuerAuslandsgruende ⟨2024, 7, 23⟩ p imAuslandEntstanden erklaert).isSome = true ∧ erklaerungGenuegtFuerAuslandsgruende ⟨2024, 7, 22⟩ p imAuslandEntstanden erklaert = none) ∧
    (∀ (einschreiterNatuerlichePerson erklaertKeinGrund : Bool), (registerpruefungEinflusspersonenGenuegt ⟨2024, 7, 23⟩ einschreiterNatuerlichePerson erklaertKeinGrund).isSome = true ∧ registerpruefungEinflusspersonenGenuegt ⟨2024, 7, 22⟩ einschreiterNatuerlichePerson erklaertKeinGrund = none) ∧
    (∀ (einschreiterNatuerlichePerson erklaertKeinGrundNach13Abs5 : Bool), (registerpruefungRechtstraegerGenuegt ⟨2024, 7, 23⟩ einschreiterNatuerlichePerson erklaertKeinGrundNach13Abs5).isSome = true ∧ registerpruefungRechtstraegerGenuegt ⟨2024, 7, 22⟩ einschreiterNatuerlichePerson erklaertKeinGrundNach13Abs5 = none) ∧
    (∀ (v : Verfahren) (endetNachDemVermerk abgeschlossen : Bool) (e : Endigung), (verfahrenNachEndigung ⟨2024, 7, 23⟩ v endetNachDemVermerk abgeschlossen e).isSome = true ∧ verfahrenNachEndigung ⟨2024, 7, 22⟩ v endetNachDemVermerk abgeschlossen e = none) ∧
    (∀ (aufforderungNach91Abs2 grundZ3a : Bool), (feststellungMitAufforderung ⟨2024, 7, 23⟩ aufforderungNach91Abs2 grundZ3a).isSome = true ∧ feststellungMitAufforderung ⟨2024, 7, 22⟩ aufforderungNach91Abs2 grundZ3a = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Gisa342
