import AustrianLawLean.LAG.Betriebsuebergang
import AustrianLawLean.ArbVG.KollektivvertragKundmachung14
import AustrianLawLean.ArbVG.SatzungMindestlohntarif18
import AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8
import AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4
import AustrianLawLean.LAG.Elternkarenz

/-!
# Landarbeitsgesetz 2021: Hinterlegung, Wirkung, Ende und Satzung des Kollektivvertrags (§§ 122 bis 128 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 122 (`NOR40232741`), § 123 (`NOR40232742`), § 124 (`NOR40232743`), § 125 (`NOR40232744`), § 126 (`NOR40232745`), § 127 (`NOR40272254`), § 128 (`NOR40232747`). Ergänzend: § 430 (`NOR40280861`).

Zitate:
* **§ 122 Abs 1 LAG** (gekürzt): „Jeder Kollektivvertrag ist binnen zwei Wochen nach seinem Abschluss […] bei der Obereinigungskommission zu hinterlegen.“
* **§ 126 Abs 1 Satz 2 LAG:** „Die Kündigung muss zu ihrer Rechtswirksamkeit gegenüber der anderen vertragschließenden Partei mittels eingeschriebenen Briefes ausgesprochen werden.“
* **§ 128 Abs 4 LAG:** „Jeder Kollektivvertrag setzt für seinen Geltungsbereich eine bestehende Satzung außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: ein Treffer zu § 127 (RS0052850, Pfändbarkeit beim Betriebsratsfonds, 1955), der den Gegenstand nicht betrifft und aus einem früheren Gesetz stammt. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt. Zu den §§ 122 bis 128 LAG wurde keine Rechtsprechung eingearbeitet. Die Rechtssätze zu den gleich gebauten Bestimmungen des ArbVG stehen in den importierten ArbVG-Modulen; sie sind Entscheidungen zum ArbVG.

## Vergleich mit dem ArbVG

| LAG | ArbVG | Ergebnis |
| --- | --- | --- |
| § 122 Abs 1, 2 | § 14 Abs 1, 3 | abweichend: binnen zwei Wochen (ArbVG unverzüglich), Obereinigungskommission, Kundmachung binnen zwei statt einer Woche |
| § 123 | § 15 | gleich: drei Tage ab Kundmachung |
| § 124 | §§ 11 bis 13 | gleich |
| § 126 Abs 1 | § 17 Abs 1 | abweichend: nur der eingeschriebene Brief ist verlangt, dann aber wirksamkeitsbedürftig |
| § 126 Abs 2, 4 | § 17 Abs 2, 4 | abweichend: Anzeige binnen einer Woche (drei Tage), Kundmachung binnen zwei Wochen (eine Woche) |
| § 126 Abs 3 | § 17 Abs 3 | gleich |
| § 127 | § 18 | abweichend: Beschluss der Obereinigungskommission „kann“ ergehen, § 18 ArbVG verpflichtet; keine Ausnahme für Vereine |
| § 128 Abs 1 bis 3 | § 19 Abs 1 | gleich (Rechtskraft zusätzlich verlangt) |
| § 128 Abs 4 | § 19 Abs 2 | abweichend: jeder Kollektivvertrag verdrängt, auch einer im Sinn des § 18 Abs 4 ArbVG (`lag_satzung_verdraengt_immer`) |

## Annahmen und Lesarten

1. **Fristen** von Tagen und Wochen zwischen Privaten: an einem freien letzten Tag ist die Verschiebung offen (`LAG.Elternkarenz.bisZum`).
2. Die Satzung ist nach § 127 Abs 1 ein Ermessensbeschluss („kann“): `ja` heißt nur, dass er zulässig ist.
3. § 124 Abs 1 Satz 2 „im letzteren Falle“ bezieht sich auf das Wirksamwerden mit der Kundmachung; ein im Vertrag geregelter Beginn geht vor (wie § 11 Abs 2 ArbVG).
4. § 430 Abs 19: Ab dem 1. Jänner 2026 bestehende Kollektivvertragsfähigkeit erstreckt sich auf freie Dienstverhältnisse nach § 3 Abs 2; Kollektivverträge selbst bleiben bis zur Änderung im alten Geltungsbereich.

## Nicht modelliert

* `@nicht-modelliert 20011524/p122/abs2/satz2: Inhalt der Kundmachung (Tag des Abschlusses), Behördenform`
* `@nicht-modelliert 20011524/p122/abs4/satz1: Rückstellung und Vorlage der Ausfertigungen, Behördenpflicht`
* `@nicht-modelliert 20011524/p122/abs4/satz2: Kataster, Behördenpflicht`
* `@nicht-modelliert 20011524/p122/abs4/satz3: Übermittlung an die Gerichtshöfe, Behördenpflicht`
* `@nicht-modelliert 20011524/p122/abs5/satz1: Abschriften an Stellen, Organisationspflicht der Hinterlegerin ohne Rechtsfolge`
* `@nicht-modelliert 20011524/p122/abs5/z1: Empfänger der Abschrift`
* `@nicht-modelliert 20011524/p122/abs5/z2: Empfänger der Abschrift`
* `@nicht-modelliert 20011524/p122/abs5/z3: Empfänger der Abschrift`
* `@nicht-modelliert 20011524/p122/abs6: Einsichtsrecht jeder Person ohne Voraussetzung`
* `@nicht-modelliert 20011524/p125/t1: Verlängerung und Abänderung folgen denselben §§ 122 bis 124`
* `@nicht-modelliert 20011524/p126/abs4/satz1: Vormerkung im Kataster, Behördenpflicht`
* `@nicht-modelliert 20011524/p126/abs4/satz3: Verweis auf § 122 Abs 4 und 5, Behördenpflicht`
* `@nicht-modelliert 20011524/p127/abs4: Kundmachung des Beschlusses, Wirkung in `lag_satzungWirktAm``
* `@nicht-modelliert 20011524/p127/abs5: Kataster, Behördenpflicht`
* `@nicht-modelliert 20011524/p127/abs6: Mitteilungen an Ministerium und Gerichtshöfe`
* `@nicht-modelliert 20011524/p127/abs7: Verfahren auf Änderung oder Aufhebung folgt Abs 1 bis 6`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 122 bis 128 LAG (Hinterlegung, Wirkung, Nachwirkung, Kündigung, Satzung) | `lag_kuendigungKv_ohne_einschreiben`, `lag_satzung_verdraengt_immer`, `lag_kv_fristen_grenzen`

namespace AustrianLawLean.LAG.KollektivvertragWirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.LAG.Elternkarenz (bisZum)
open AustrianLawLean.ArbVG.KollektivvertragKundmachung14 (Kuendigung Erloeschen Anzeigender Anzeigerolle)
open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 (Bereich Nachwirkung)

/-! ### §§ 122, 123: Hinterlegung, Kundmachung, Auflage -/

/-- § 122 Abs 1 LAG: Ist die Hinterlegung am Tag `am` binnen zwei Wochen nach Abschluss erfolgt?
    @key 20011524/p122/abs1 -/
def lag_hinterlegungRechtzeitig (abschluss am : Datum) : Wertung := Betriebsuebergang.abBis abschluss (abschluss.plusTage 14) am

/-- § 122 Abs 2 Satz 1 LAG: Kundmachung durch die Obereinigungskommission binnen zwei Wochen nach der Hinterlegung.
    @key 20011524/p122/abs2/satz1 -/
def lag_kundmachungRechtzeitig (hinterlegt am : Datum) : Wertung := Betriebsuebergang.abBis hinterlegt (hinterlegt.plusTage 14) am

/-- § 122 Abs 3 LAG: Anteil einer Seite an den Kundmachungskosten (Cent); bei ungeradem Betrag sagt der Satz nicht, wer den Cent trägt.
    @key 20011524/p122/abs3 -/
def lag_kostenAnteil (kostenCent : Nat) : Option Nat := if kostenCent % 2 = 0 then some (kostenCent / 2) else none

/-- § 123 LAG: Ist binnen drei Tagen nach der Kundmachung aufgelegt und darauf hingewiesen?
    @key 20011524/p123/t1 -/
def lag_auflageErfuellt (kundgemacht am : Datum) (inZugaenglichemRaum betriebskundmachung : Bool) : Wertung :=
  .und (.ofBool (inZugaenglichemRaum && betriebskundmachung)) (Betriebsuebergang.abBis kundgemacht (kundgemacht.plusTage 3) am)

/-! ### § 124: Rechtswirkung -/

/-- § 124 Abs 1 LAG: Wirksamkeitsbeginn: der im Vertrag bestimmte Tag, sonst der Tag nach der Kundmachung.
    @key 20011524/p124/abs1/satz1
    @key 20011524/p124/abs1/satz2 -/
def lag_wirksamAb (vereinbart : Option Datum) (kundgemacht : Datum) : Datum :=
  AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8.wirksamAb vereinbart kundgemacht

/-- § 124 Abs 2 Satz 1 LAG: unmittelbar rechtsverbindlich im Bereich, soweit nicht nur die Vertragsparteien betreffend.
    @key 20011524/p124/abs2/satz1 -/
def lag_unmittelbarVerbindlich (regeltNurParteien : Bool) (b : Bereich) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8.unmittelbarVerbindlich regeltNurParteien b

/-- § 124 Abs 2 Satz 2 LAG: Nachwirkung für die unmittelbar vorher erfassten Arbeitsverhältnisse.
    @key 20011524/p124/abs2/satz2 -/
def lag_nachwirktAm (n : Nachwirkung) (tag : Datum) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8.nachwirktAm n tag

/-- § 124 Abs 3 LAG: Außenseiter eines angehörigen Arbeitgebers.
    @key 20011524/p124/abs3 -/
def lag_aussenseiterWirkung (arbeitgeberAngehoerig : Wertung) (b : Bereich) (mitglied : Bool) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8.aussenseiterWirkung arbeitgeberAngehoerig b mitglied

/-- § 124 Abs 4 LAG: Ein späterer Kollektivvertrag hebt die Außenseiterwirkung für seinen Bereich auf.
    @key 20011524/p124/abs4 -/
def lag_durchSpaeterenAufgehoben (eingetreten : Wertung) (b : Bereich) (beginnSpaeter tag : Datum) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8.durchSpaeterenAufgehoben eingetreten b beginnSpaeter tag

/-! ### § 126: Geltungsdauer -/

/-- § 126 Abs 1 LAG: Kündigung eines Vertrags ohne Regelung der Dauer nach einem Jahr, drei Monate zum Monatsletzten; ohne eingeschriebenen Brief unwirksam.
    @key 20011524/p126/abs1/satz1
    @key 20011524/p126/abs1/satz2 -/
def lag_kuendigungKv (k : AustrianLawLean.AVG.Fristen.Kalender) (dauerGeregelt : Wertung) (beginn : Datum) (eingeschrieben : Bool) (zugang : Datum) : Kuendigung :=
  match dauerGeregelt, eingeschrieben with
  | .nein, false => .unwirksamForm
  | _, _ => AustrianLawLean.ArbVG.KollektivvertragKundmachung14.kuendigung k dauerGeregelt beginn true true zugang

/-- § 126 Abs 2 LAG: Wer das Erlöschen anzeigt: die kündigende Partei muss, die andere darf.
    @key 20011524/p126/abs2/satz2 -/
def lag_anzeigeRolle (wer : Anzeigender) : Anzeigerolle :=
  AustrianLawLean.ArbVG.KollektivvertragKundmachung14.anzeigeRolle wer

/-- § 126 Abs 2 Satz 1 LAG: Anzeige binnen einer Woche nach Ablauf der Kündigungsfrist.
    @key 20011524/p126/abs2/satz1 -/
def lag_anzeigeRechtzeitig (fristAblauf am : Datum) : Wertung := Betriebsuebergang.abBis fristAblauf (fristAblauf.plusTage 7) am

/-- § 126 Abs 3 LAG: Tag des Erlöschens bei Aberkennung (Verlautbarung) oder Vorrang (Wirksamkeit des Vertrags der Berufsvereinigung, nur für ihre Mitglieder).
    @key 20011524/p126/abs3/satz1
    @key 20011524/p126/abs3/satz2 -/
def lag_erlischtAm (e : Erloeschen) (mitglied : Bool) : Option Datum :=
  AustrianLawLean.ArbVG.KollektivvertragKundmachung14.erlischtAm e mitglied

/-- § 126 Abs 4 Satz 2 LAG: Kundmachung des Erlöschens binnen zwei Wochen nach Einlangen der Anzeige oder nach dem Tag des Abs 3.
    @key 20011524/p126/abs4/satz2 -/
def lag_erloeschenKundmachungRechtzeitig (ereignis am : Datum) : Wertung := Betriebsuebergang.abBis ereignis (ereignis.plusTage 14) am

/-! ### §§ 127, 128: Satzung -/

/-- § 127 Abs 1 Satz 1 LAG: Ist ein Satzungsbeschluss zulässig? Antrag einer kollektivvertragsfähigen Körperschaft, gehörig kundgemacht und gültig, überwiegende Bedeutung, im Wesentlichen gleichartige und noch nicht erfasste Arbeitsverhältnisse, nur Bestimmungen über das Arbeitsverhältnis. Die Kommission „kann“, muss nicht.
    @key 20011524/p127/abs1/satz1
    @key 20011524/p127/abs1/satz2 -/
def lag_satzungZulaessig (antragKoerperschaft kundgemachtGueltig nurArbeitsverhaeltnisse : Bool) (ueberwiegend gleichartig nichtErfasst : Wertung) : Wertung :=
  .und (.ofBool (antragKoerperschaft && kundgemachtGueltig && nurArbeitsverhaeltnisse)) (.und ueberwiegend (.und gleichartig nichtErfasst))

/-- § 127 Abs 1 Satz 3 und 4 LAG (ab 1. Jänner 2026): Ein Vertrag nur für Arbeitsverhältnisse wird auf freie Dienstverhältnisse nur in den Mindestentgelten und Auslagenersätzen gesatzt.
    @key 20011524/p127/abs1/satz3 -/
def lag_satzungFreieInhalt (tag : Datum) (vertragNurFuerArbeitsverhaeltnisse : Bool) (i : AustrianLawLean.ArbVG.SatzungMindestlohntarif18.Inhalt) : Wertung :=
  AustrianLawLean.ArbVG.SatzungMindestlohntarif18.abs3aSchliesstInhaltNichtAus tag vertragNurFuerArbeitsverhaeltnisse i

/-- § 127 Abs 1 Satz 4 LAG: Mindestentgelt nach den tatsächlich aufzuwendenden Stunden.
    @key 20011524/p127/abs1/satz4
    Die Mutation, die Lohn und Stunden vertauscht, bleibt ohne Wirkung: Das Produkt ist vertauschbar. -/
def lag_entgeltFreie (centJeStunde stunden : Nat) : Nat :=
  AustrianLawLean.ArbVG.SatzungMindestlohntarif18.entgeltFreie centJeStunde stunden

/-- § 127 Abs 2 LAG: Das Verfahren ist einzuleiten, wenn eine kollektivvertragsfähige Körperschaft den Antrag stellt.
    @key 20011524/p127/abs2 -/
def lag_verfahrenEinzuleiten (antrag vonKoerperschaft : Bool) : Bool := antrag && vonKoerperschaft

/-- § 127 Abs 3 LAG: Der Beschluss hat Inhalt, Geltungsumfang, Beginn und Dauer festzusetzen.
    @key 20011524/p127/abs3 -/
def lag_beschlussVollstaendig (inhalt geltungsumfang beginn dauer : Bool) : Bool :=
  AustrianLawLean.ArbVG.SatzungMindestlohntarif18.erklaerungVollstaendig inhalt geltungsumfang beginn dauer

/-- § 128 Abs 1 und 2 LAG: Wirkt die rechtskräftige und kundgemachte Satzung am Tag `tag`? Beginn ist der festgesetzte Tag, sonst der Tag nach der Kundmachung.
    @key 20011524/p128/abs1
    @key 20011524/p128/abs2 -/
def lag_satzungWirktAm (rechtskraeftig : Bool) (kundgemacht festgesetzterBeginn : Option Datum) (imGeltungsbereich : Wertung) (tag : Datum) : Wertung :=
  if rechtskraeftig then AustrianLawLean.ArbVG.SatzungMindestlohntarif18.satzungWirktAm kundgemacht festgesetzterBeginn imGeltungsbereich tag else .nein

/-- § 128 Abs 3 LAG: Sondervereinbarung neben der Satzung wie neben dem Kollektivvertrag.
    @key 20011524/p128/abs3/satz1
    @key 20011524/p128/abs3/satz2 -/
def lag_satzungSondervereinbarung (ausgeschlossen : Bool) (guenstiger geregelt : Wertung) : Wertung :=
  AustrianLawLean.ArbVG.SatzungMindestlohntarif18.satzungSondervereinbarungGueltig ausgeschlossen guenstiger geregelt

/-- § 128 Abs 4 LAG: Ein wirksamer Kollektivvertrag setzt die Satzung in seinem Bereich außer Kraft, ohne Ausnahme.
    @key 20011524/p128/abs4 -/
def lag_satzungVerdraengt (kvWirksam : Bool) (imBereichDesKv : Wertung) : Wertung := .und (.ofBool kvWirksam) imBereichDesKv

/-! ## Sätze -/

/-- Ein Vertrag, der § 18 Abs 4 ArbVG entspricht, verdrängt dort die Satzung nicht, nach § 128 Abs 4 LAG schon. -/
theorem lag_satzung_verdraengt_immer :
    AustrianLawLean.ArbVG.SatzungMindestlohntarif18.satzungVerdraengt .ja true = .nein ∧ lag_satzungVerdraengt true .ja = .ja ∧
    lag_satzungVerdraengt false .ja = .nein ∧ lag_satzungVerdraengt true .nein = .nein ∧ lag_satzungVerdraengt true .offen = .offen := by decide

/-- Ohne eingeschriebenen Brief ist die Kündigung eines Kollektivvertrags unwirksam; regelt der Vertrag die Dauer selbst, gilt nur er. -/
theorem lag_kuendigungKv_ohne_einschreiben :
    lag_kuendigungKv kalender2026 .nein ⟨2022, 1, 1⟩ false ⟨2026, 3, 10⟩ = .unwirksamForm ∧
    lag_kuendigungKv kalender2026 .ja ⟨2022, 1, 1⟩ false ⟨2026, 3, 10⟩ = .nachVertrag ∧
    lag_kuendigungKv kalender2026 .offen ⟨2022, 1, 1⟩ false ⟨2026, 3, 10⟩ = .offen ∧
    lag_kuendigungKv kalender2026 .nein ⟨2022, 1, 1⟩ true ⟨2026, 3, 10⟩ = .wirktZum ⟨2026, 6, 30⟩ ∧
    lag_kuendigungKv kalender2026 .nein ⟨2026, 1, 1⟩ true ⟨2026, 3, 10⟩ = .zuFrueh := by decide +kernel

/-- Die Fristen: zwei Wochen zur Hinterlegung und Kundmachung, drei Tage zum Auflegen, eine Woche zur Anzeige, jeweils mit dem letzten Tag und dem Tag danach. -/
theorem lag_kv_fristen_grenzen :
    lag_hinterlegungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ lag_hinterlegungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    lag_kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ lag_kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    lag_auflageErfuellt ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ true true = .ja ∧ lag_auflageErfuellt ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ true true = .nein ∧
    lag_auflageErfuellt ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ true false = .nein ∧ lag_auflageErfuellt ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ false true = .nein ∧
    lag_anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = .ja ∧ lag_anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = .nein ∧
    lag_erloeschenKundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ lag_erloeschenKundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    lag_kostenAnteil 1000 = some 500 ∧ lag_kostenAnteil 999 = none := by decide +kernel

/-- Wirkung, Verdrängung und Satzung an Beispielen; die Satzung braucht alle Voraussetzungen. -/
theorem lag_satzung_und_wirkung_beispiele :
    lag_wirksamAb none ⟨2026, 3, 2⟩ = ⟨2026, 3, 3⟩ ∧ lag_wirksamAb (some ⟨2026, 4, 1⟩) ⟨2026, 3, 2⟩ = ⟨2026, 4, 1⟩ ∧
    lag_unmittelbarVerbindlich false ⟨.ja, .ja, .ja⟩ = .ja ∧ lag_unmittelbarVerbindlich true ⟨.ja, .ja, .ja⟩ = .nein ∧
    lag_aussenseiterWirkung .ja ⟨.ja, .ja, .ja⟩ false = .ja ∧ lag_aussenseiterWirkung .nein ⟨.ja, .ja, .ja⟩ false = .nein ∧
    lag_satzungZulaessig true true true .ja .ja .ja = .ja ∧ lag_satzungZulaessig false true true .ja .ja .ja = .nein ∧
    lag_satzungZulaessig true false true .ja .ja .ja = .nein ∧ lag_satzungZulaessig true true false .ja .ja .ja = .nein ∧
    lag_satzungZulaessig true true true .ja .nein .ja = .nein ∧ lag_satzungZulaessig true true true .offen .ja .ja = .offen ∧
    lag_verfahrenEinzuleiten true true = true ∧ lag_verfahrenEinzuleiten true false = false ∧ lag_beschlussVollstaendig true true true false = false ∧
    lag_beschlussVollstaendig true true true true = true ∧
    lag_satzungWirktAm true (some ⟨2026, 3, 2⟩) none .ja ⟨2026, 3, 3⟩ = .ja ∧ lag_satzungWirktAm true (some ⟨2026, 3, 2⟩) none .ja ⟨2026, 3, 2⟩ = .nein ∧
    lag_satzungWirktAm false (some ⟨2026, 3, 2⟩) none .ja ⟨2026, 3, 3⟩ = .nein ∧
    lag_satzungSondervereinbarung false .ja .ja = .ja ∧ lag_satzungSondervereinbarung false .nein .ja = .nein ∧
    lag_entgeltFreie 1500 10 = 15000 ∧ lag_satzungFreieInhalt ⟨2026, 1, 1⟩ true .mindestentgelt = .ja ∧ lag_satzungFreieInhalt ⟨2025, 12, 31⟩ true .mindestentgelt = .offen := by decide +kernel

/-- Nachwirkung und Erlöschen: am Tag des Erlöschens wirkt der Vertrag weiter; Vorrang trifft nur Mitglieder; anzeigen muss die kündigende Partei. -/
theorem lag_nachwirkung_erloeschen_beispiele :
    lag_nachwirktAm ⟨⟨2026, 3, 1⟩, true, none, .offen, none⟩ ⟨2026, 3, 1⟩ = .ja ∧
    lag_nachwirktAm ⟨⟨2026, 3, 1⟩, false, none, .offen, none⟩ ⟨2026, 3, 1⟩ = .nein ∧
    lag_durchSpaeterenAufgehoben .ja ⟨.ja, .ja, .ja⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧
    lag_durchSpaeterenAufgehoben .ja ⟨.ja, .ja, .ja⟩ ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ = .nein ∧
    lag_erlischtAm (.vorrang ⟨2026, 4, 1⟩) true = some ⟨2026, 4, 1⟩ ∧ lag_erlischtAm (.vorrang ⟨2026, 4, 1⟩) false = none ∧
    lag_erlischtAm (.aberkennung ⟨2026, 4, 1⟩) false = some ⟨2026, 4, 1⟩ ∧
    lag_anzeigeRolle .kuendigendePartei = .verpflichtet ∧ lag_anzeigeRolle .andereVertragspartei = .berechtigt ∧ lag_anzeigeRolle .dritter = .nichtGeregelt := by decide +kernel

/-- **Vor Fristbeginn:** Wer vor dem auslösenden Ereignis handelt, darüber sagt das Gesetz nichts (`offen`). Je Frist der Tag davor, der erste, der letzte und der Tag danach. Die Kündigung vor Beginn des Vertrags ist zu früh, weil § 126 Abs 1 erst ein Jahr nach Beginn zulässt. -/
theorem lag_kv_vor_fristbeginn :
    lag_hinterlegungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧ lag_hinterlegungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
    lag_hinterlegungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ lag_hinterlegungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    lag_kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧ lag_kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
    lag_auflageErfuellt ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true true = .offen ∧ lag_auflageErfuellt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true true = .ja ∧
    lag_anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧ lag_anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
    lag_erloeschenKundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧
    lag_erloeschenKundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
    lag_kuendigungKv AustrianLawLean.AVG.Fristen.kalender2026 .nein ⟨2026, 3, 2⟩ true ⟨2026, 3, 1⟩ = .zuFrueh := by decide +kernel

/-- **Fristlänge an Werktagen:** Beginn Dienstag, 3. März 2026: Der 14. Tag (17. März, Dienstag) ist noch rechtzeitig, der 7. (10. März) ebenso; ein Tag weniger in der Frist ergäbe `nein`. -/
theorem lag_kv_fristlaengen :
    lag_hinterlegungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .ja ∧ lag_kundmachungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .ja ∧
    lag_anzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = .ja ∧ lag_erloeschenKundmachungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .ja := by
  decide +kernel

end AustrianLawLean.LAG.KollektivvertragWirkung
