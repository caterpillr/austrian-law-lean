import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Notare: Wahl der Kammermitglieder (§§ 131, 131a NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 131 (`NOR40244404`) und § 131a (`NOR40244411`), beide seit 1. Juli 2022.
Die Funktionen antworten ab 1. Juli 2022; davor `none`.

Zitate:
* **§ 131 NO:**
  * § 131 Abs 1 Satz 1: „In jeder Gruppe sind die von ihr zu entsendenden Kammermitglieder gemeinsam zu wählen.“
  * § 131 Abs 1 Satz 2: „Gewählt ist, wer mehr als die Hälfte der Stimmen erhalten hat, sofern dadurch nicht mehr Personen gewählt würden, als zu wählen sind.“
  * § 131 Abs 1 Satz 3: „Andernfalls gelten nur jene als gewählt, welche die meisten Stimmen erhalten haben.“
  * § 131 Abs 1 Satz 4: „Besteht jedoch bei einem mit niedrigster Stimmenzahl erreichten Mandat Stimmengleichheit, so gelangen diese Personen in eine engere Wahl.“
  * § 131 Abs 1 Satz 5: „Bei Zählung der Stimmen sind ungültige Stimmzettel nicht mitzuzählen.“
  * § 131 Abs 2 Satz 1: „Die Stimmabgabe kann auch durch Einsendung von Stimmzetteln an die Kammer (Briefwahl) erfolgen.“
  * § 131 Abs 2 Satz 2: „Beabsichtigt ein Stimmberechtigter, sein Wahlrecht im Weg der Briefwahl auszuüben, so hat er die Kammer bis spätestens drei Wochen vor dem Tag der Wahl zu informieren.“
  * § 131 Abs 2 Satz 3: „Diesfalls gilt für die Stimmabgabe § 131a, wobei die im Weg der Briefwahl abgegebenen Stimmen gemeinsam mit den am Wahltag persönlich abgegebenen Stimmen auszuzählen sind.“
  * § 131 Abs 3: „Wird bei dem ersten Wahlgange die Mehrheit über die Hälfte nicht erzielt, so gelangen die Personen, die die meisten Stimmen erhalten haben, in die engere Wahl.“
  * § 131 Abs 4 Satz 1: „In die engere Wahl sind doppelt so viele Personen zu bringen, als zu wählen sind.“
  * § 131 Abs 4 Satz 2: „Haben mehrere Personen die gleiche Stimmenzahl erhalten und sind sie nicht alle in die engere Wahl zu bringen, so entscheidet das Los, wer von ihnen in die engere Wahl kommt.“
  * § 131 Abs 5 Satz 1: „Jede Stimme, die bei dieser Wahl auf eine nicht in die engere Wahl gebrachte Person fällt, ist ungültig.“
  * § 131 Abs 5 Satz 2: „Ergibt sich bei der engeren Wahl Stimmengleichheit, so entscheidet das Los.“
  * § 131 Abs 6: „Ist die Wahl für eine neuerrichtete Kammer vorzunehmen, so hat der Präsident des Gerichtshofes erster Instanz am Sitz der Kammer die Wahl auszuschreiben und zu leiten.“
* **§ 131a NO:**
  * § 131a Abs 1 Satz 1: „Auf Anordnung des Präsidenten oder des Vorsitzenden können nach diesem Bundesgesetz vorgesehene Wahlen im Fall außergewöhnlicher Verhältnisse im Weg der ausschließlichen Briefwahl stattfinden.“
  * § 131a Abs 1 Satz 2: „In diesem Fall hat die Kammer den Stimmberechtigten spätestens zehn Tage vor dem Wahltag die Stimmzettel, ein verschließbares Wahlkuvert sowie ein mit der Anschrift der Kammer als Empfänger und dem Namen des Stimmberechtigten als Absender bedrucktes und verschließbares Rückkuvert zu übermitteln.“
  * § 131a Abs 1 Satz 3: „Auf der Rückseite des Rückkuverts ist folgender Satz anzubringen: … Mit meiner Unterschrift erkläre ich, dass ich den/die einliegenden Stimmzettel persönlich, unbeobachtet und unbeeinflusst ausgefüllt habe. … .“
  * § 131a Abs 2 Satz 1: „Zur Ausübung seines Wahlrechts hat der Stimmberechtigte den oder die von ihm ausgefüllten Stimmzettel in das Wahlkuvert zu legen, dieses zu verschließen und in das Rückkuvert zu legen.“
  * § 131a Abs 2 Satz 2: „Sodann hat er auf dem Rückkuvert durch Unterschrift zu erklären, dass er den oder die Stimmzettel persönlich, unbeobachtet und unbeeinflusst ausgefüllt hat.“
  * § 131a Abs 2 Satz 3: „Das Rückkuvert ist zu verschließen und so rechtzeitig zu übermitteln, dass es spätestens einen Tag vor dem Wahltag bei der Kammer einlangt.“
  * § 131a Abs 3: „Die bei der Kammer rechtzeitig eingelangten Rückkuverts sind zu sammeln sowie ungeöffnet und unter Verschluss bis zur Beendigung der Wahlvorgänge aufzubewahren.“
  * § 131a Abs 4 Satz 1: „Im Rahmen der Auszählung der Stimmen ist auf den rechtzeitig eingelangten Rückkuverts zu überprüfen, ob der darauf angeführte Absender die Erklärung nach Abs. 2 abgegeben hat.“
  * § 131a Abs 4 Satz 2: „Ist dies nicht der Fall, so ist die Stimmabgabe nichtig.“
  * § 131a Abs 4 Satz 3: „Die Stimmabgabe ist auch dann nichtig, wenn ein anderes als das von der Kammer ausgesandte Wahlkuvert verwendet wird, wenn sich auf diesem Vermerke, Zeichen oder ähnliches finden oder wenn sich der Stimmzettel nicht im Wahlkuvert, sondern direkt im Rückkuvert befindet.“
  * § 131a Abs 4 Satz 4: „Im Übrigen gilt § 131.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §131`, `§131a` (Justiz, nur Rechtssätze): je 0 Treffer. VfGH WI-3/78 (Wahlanfechtung Notariatskollegium) nur als Treffer gesehen, frühere Fassung, nicht gelesen.

## Befunde

* Gewählt ist, wer mehr als die Hälfte der gültigen Stimmen hat und in die Zahl der Mandate passt; Gleichstand am letzten Mandat führt zur engeren Wahl, dort entscheidet bei Gleichstand das Los (`mehrheit_131`, `engereWahl_131`).
* Wer per Brief wählt, muss das bis drei Wochen vor der Wahl melden; der Rückbrief muss spätestens einen Tag vor der Wahl da sein (`briefwahlfristen_131a`).

## Annahmen

* Die Fristen sind rückwärts gerechnet; fällt der Grenztag auf einen freien Tag, ist zwischen dem vorangehenden Werktag und dem verschobenen späteren Ende `offen`.
* ‚Stimmen‘ sind die gültigen Stimmzettel.
* Die engere Wahl, wenn schon Mandate vergeben sind, ist nicht geregelt (`engereWahlGroesse131`).

## Nicht modelliert

* @nicht-modelliert 10001677/p131/abs1/satz1: Die Mitglieder einer Gruppe werden gemeinsam gewählt.
* @nicht-modelliert 10001677/p131/abs6: Ausschreibung und Leitung der Wahl für eine neu errichtete Kammer.
* @nicht-modelliert 10001677/p131a/abs1/satz3: Wortlaut der Erklärung auf dem Rückkuvert.
* @nicht-modelliert 10001677/p131a/abs4/satz4: Verweis, im Übrigen gilt § 131.
* @nicht-modelliert 10001677/p131a/abs3: Aufbewahrung der Rückkuverts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 131, 131a NO (absolute Mehrheit, engere Wahl, Los, Briefwahl mit Fristen, nichtige Stimmabgabe) | `mehrheit_131`, `briefwahlfristen_131a`, `nichtig_131a`

namespace AustrianLawLean.NO.Kammerwahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab wann die Funktionen antworten. -/
def abWahl (stichtag : Datum) : Bool := Datum.le ⟨2022, 7, 1⟩ stichtag

/-- Das Ergebnis für eine Person. -/
inductive Wahlergebnis131 where
  | gewaehlt
  | engereWahl
  | nichtGewaehlt
  deriving DecidableEq, Repr

/-- Eine Person im ersten Wahlgang: eigene Stimmen, gültige Stimmzettel, Personen mit Mehrheit und mehr Stimmen, weitere mit Mehrheit und gleich vielen. -/
structure Stimmen131 where
  eigene : Nat
  gueltige : Nat
  mehr : Nat
  gleiche : Nat
  sitze : Nat

/-- § 131 Abs 1 und 3 NO: erster Wahlgang. Mehrheit über die Hälfte nötig; wer mit Mehrheit nicht mehr in die Mandate passt, ist nicht gewählt; Gleichstand am
    letzten Mandat führt zur engeren Wahl; ohne Mehrheit kommt man nach Abs 3 und 4 allenfalls in die engere Wahl.
    @key 10001677/p131/abs1/satz2
    @key 10001677/p131/abs1/satz3
    @key 10001677/p131/abs1/satz4
    @key 10001677/p131/abs3 -/
def erstwahl131 (stichtag : Datum) (s : Stimmen131) : Option Wahlergebnis131 :=
  if !abWahl stichtag then none
  else some (
    if 2 * s.eigene ≤ s.gueltige then .engereWahl
    else if s.mehr + s.gleiche < s.sitze then .gewaehlt
    else if s.sitze ≤ s.mehr then .nichtGewaehlt
    else .engereWahl)

/-- § 131 Abs 1 Satz 5 NO: Zählt der Stimmzettel mit?
    @key 10001677/p131/abs1/satz5 -/
def stimmzettelZaehlt131 (stichtag : Datum) (ungueltig : Bool) : Option Bool :=
  if !abWahl stichtag then none else some (!ungueltig)

/-- § 131 Abs 4 Satz 1 NO: Wie viele kommen in die engere Wahl? Doppelt so viele, als zu wählen sind; sind schon Mandate vergeben, ist es nicht geregelt.
    @key 10001677/p131/abs4/satz1 -/
def engereWahlGroesse131 (stichtag : Datum) (sitze gewaehlt : Nat) : Option (Option Nat) :=
  if !abWahl stichtag then none else some (if gewaehlt = 0 then some (2 * sitze) else none)

/-- Der Weg in die engere Wahl. -/
inductive Zulassung131 where
  | ja
  | nein
  | losEntscheidet
  deriving DecidableEq, Repr

/-- § 131 Abs 4 Satz 2 NO: Kommt die Person in die engere Wahl? `mehr` und `gleiche` zählen die anderen mit mehr bzw. gleich vielen Stimmen.
    @key 10001677/p131/abs4/satz2 -/
def inEngereWahl131 (stichtag : Datum) (mehr gleiche plaetze : Nat) : Option Zulassung131 :=
  if !abWahl stichtag then none
  else some (if mehr + gleiche < plaetze then .ja else if plaetze ≤ mehr then .nein else .losEntscheidet)

/-- Die Wirkung einer Stimme in der engeren Wahl. -/
inductive Wirkung131 where
  | ungueltig
  | losBeiGleichstand
  | zaehlt
  deriving DecidableEq, Repr

/-- § 131 Abs 5 NO: Die Stimme für eine nicht in die engere Wahl gebrachte Person ist ungültig; bei Gleichstand entscheidet das Los.
    @key 10001677/p131/abs5/satz1
    @key 10001677/p131/abs5/satz2 -/
def engereWahlStimme131 (stichtag : Datum) (personInEngererWahl gleichstand : Bool) : Option Wirkung131 :=
  if !abWahl stichtag then none
  else some (if !personInEngererWahl then .ungueltig else if gleichstand then .losBeiGleichstand else .zaehlt)

/-- Rückwärtsfrist: Geschah etwas spätestens `tage` Tage vor dem Wahltag? Am freien Grenztag ist die Spanne zwischen vorangehendem Werktag und verschobenem Ende offen. -/
def rueckwaertsFrist (k : Fristende.Fristkalender) (wahltag : Datum) (tage : Nat) (tag : Datum) : Wertung :=
  let g := wahltag.toTag - tage
  let t := tag.toTag
  if t ≤ Fristende.vorangehenderWerktag k g then .ja
  else if t ≤ (Fristende.Regel.zivilrecht.ende k g).spaet then .offen
  else .nein

/-- § 131 Abs 2 NO: Briefwahl möglich und rechtzeitig angekündigt (bis drei Wochen vor der Wahl)?
    @key 10001677/p131/abs2/satz1
    @key 10001677/p131/abs2/satz2
    @key 10001677/p131/abs2/satz3 -/
def briefwahlAngekuendigt131 (k : Fristende.Fristkalender) (stichtag wahltag information : Datum) : Option Wertung :=
  if !abWahl stichtag then none else some (rueckwaertsFrist k wahltag 21 information)

/-- § 131a Abs 1 Satz 1 NO: Ausschließliche Briefwahl: auf Anordnung des Präsidenten oder Vorsitzenden und bei außergewöhnlichen Verhältnissen.
    @key 10001677/p131a/abs1/satz1 -/
def ausschliesslichBriefwahl131a (stichtag : Datum) (angeordnet : Bool) (aussergewoehnlich : Wertung) : Option Wertung :=
  if !abWahl stichtag then none else some (if angeordnet then aussergewoehnlich else .nein)

/-- § 131a Abs 1 Satz 2 NO: Hat die Kammer die Unterlagen rechtzeitig (zehn Tage) geschickt?
    @key 10001677/p131a/abs1/satz2 -/
def unterlagenRechtzeitig131a (k : Fristende.Fristkalender) (stichtag wahltag versendet : Datum) : Option Wertung :=
  if !abWahl stichtag then none else some (rueckwaertsFrist k wahltag 10 versendet)

/-- § 131a Abs 2 NO: Ist der Rückbrief rechtzeitig (spätestens am Vortag) eingelangt?
    @key 10001677/p131a/abs2/satz1
    @key 10001677/p131a/abs2/satz2
    @key 10001677/p131a/abs2/satz3 -/
def rueckbriefRechtzeitig131a (k : Fristende.Fristkalender) (stichtag wahltag eingelangt : Datum) : Option Wertung :=
  if !abWahl stichtag then none else some (rueckwaertsFrist k wahltag 1 eingelangt)

/-- Der eingelangte Rückbrief. -/
structure Rueckbrief131a where
  erklaerungUnterschrieben : Bool
  amtlichesWahlkuvert : Bool
  kuvertOhneZeichen : Bool
  zettelImWahlkuvert : Bool

/-- § 131a Abs 4 NO: Ist die Stimmabgabe nichtig?
    @key 10001677/p131a/abs4/satz1
    @key 10001677/p131a/abs4/satz2
    @key 10001677/p131a/abs4/satz3 -/
def stimmabgabeNichtig131a (stichtag : Datum) (r : Rueckbrief131a) : Option Bool :=
  if !abWahl stichtag then none
  else some (!(r.erklaerungUnterschrieben && r.amtlichesWahlkuvert && r.kuvertOhneZeichen && r.zettelImWahlkuvert))

/-- Mehrheit über die Hälfte; Gleichstand am letzten Mandat führt in die engere Wahl. -/
theorem mehrheit_131 :
    erstwahl131 ⟨2026, 1, 1⟩ ⟨11, 20, 0, 0, 3⟩ = some .gewaehlt ∧ erstwahl131 ⟨2026, 1, 1⟩ ⟨10, 20, 0, 0, 3⟩ = some .engereWahl ∧
    erstwahl131 ⟨2026, 1, 1⟩ ⟨15, 20, 2, 0, 3⟩ = some .gewaehlt ∧ erstwahl131 ⟨2026, 1, 1⟩ ⟨15, 20, 3, 0, 3⟩ = some .nichtGewaehlt ∧
    erstwahl131 ⟨2026, 1, 1⟩ ⟨15, 20, 2, 1, 3⟩ = some .engereWahl ∧ erstwahl131 ⟨2026, 1, 1⟩ ⟨15, 20, 1, 1, 3⟩ = some .gewaehlt ∧
    stimmzettelZaehlt131 ⟨2026, 1, 1⟩ true = some false ∧ stimmzettelZaehlt131 ⟨2026, 1, 1⟩ false = some true ∧
    erstwahl131 ⟨2022, 6, 30⟩ ⟨11, 20, 0, 0, 3⟩ = none := by
  decide

/-- Doppelt so viele in die engere Wahl; am Rand entscheidet das Los. -/
theorem engereWahl_131 :
    engereWahlGroesse131 ⟨2026, 1, 1⟩ 3 0 = some (some 6) ∧ engereWahlGroesse131 ⟨2026, 1, 1⟩ 3 1 = some none ∧
    inEngereWahl131 ⟨2026, 1, 1⟩ 4 0 6 = some .ja ∧ inEngereWahl131 ⟨2026, 1, 1⟩ 6 0 6 = some .nein ∧
    inEngereWahl131 ⟨2026, 1, 1⟩ 4 2 6 = some .losEntscheidet ∧ inEngereWahl131 ⟨2026, 1, 1⟩ 4 1 6 = some .ja ∧
    engereWahlStimme131 ⟨2026, 1, 1⟩ false true = some .ungueltig ∧ engereWahlStimme131 ⟨2026, 1, 1⟩ true false = some .zaehlt ∧
    engereWahlStimme131 ⟨2026, 1, 1⟩ true true = some .losBeiGleichstand := by
  decide

/-- Die Briefwahlfristen am Wahltag Freitag, 27. März 2026: Meldung bis 6. März, Versand bis 17. März, Rückbrief bis 26. März. -/
theorem briefwahlfristen_131a :
    briefwahlAngekuendigt131 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 27⟩ ⟨2026, 3, 6⟩ = some .ja ∧
    briefwahlAngekuendigt131 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 27⟩ ⟨2026, 3, 7⟩ = some .nein ∧
    unterlagenRechtzeitig131a Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 27⟩ ⟨2026, 3, 17⟩ = some .ja ∧
    unterlagenRechtzeitig131a Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 27⟩ ⟨2026, 3, 18⟩ = some .nein ∧
    rueckbriefRechtzeitig131a Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 27⟩ ⟨2026, 3, 26⟩ = some .ja ∧
    rueckbriefRechtzeitig131a Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 27⟩ ⟨2026, 3, 27⟩ = some .nein ∧
    briefwahlAngekuendigt131 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 3, 6⟩ = some .ja ∧
    briefwahlAngekuendigt131 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 3, 8⟩ = some .offen ∧
    briefwahlAngekuendigt131 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 3, 10⟩ = some .nein := by
  decide

/-- Nichtig ohne Unterschrift, mit fremdem oder gezeichnetem Kuvert oder mit Zettel direkt im Rückbrief. -/
theorem nichtig_131a :
    stimmabgabeNichtig131a ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ = some false ∧ stimmabgabeNichtig131a ⟨2026, 1, 1⟩ ⟨false, true, true, true⟩ = some true ∧
    stimmabgabeNichtig131a ⟨2026, 1, 1⟩ ⟨true, false, true, true⟩ = some true ∧ stimmabgabeNichtig131a ⟨2026, 1, 1⟩ ⟨true, true, false, true⟩ = some true ∧
    stimmabgabeNichtig131a ⟨2026, 1, 1⟩ ⟨true, true, true, false⟩ = some true ∧
    ausschliesslichBriefwahl131a ⟨2026, 1, 1⟩ true .ja = some .ja ∧ ausschliesslichBriefwahl131a ⟨2026, 1, 1⟩ true .nein = some .nein ∧
    ausschliesslichBriefwahl131a ⟨2026, 1, 1⟩ false .ja = some .nein := by
  decide

/-- Die Stichtage und der letzte offene Tag der Rückwärtsfrist. -/
theorem stichtage_wahl :
    abWahl ⟨2022, 7, 1⟩ = true ∧ abWahl ⟨2022, 6, 30⟩ = false ∧ stimmzettelZaehlt131 ⟨2022, 6, 30⟩ true = none ∧
    stimmabgabeNichtig131a ⟨2022, 6, 30⟩ ⟨true, true, true, true⟩ = none ∧
    briefwahlAngekuendigt131 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 3, 9⟩ = some .offen := by
  decide

end AustrianLawLean.NO.Kammerwahl
