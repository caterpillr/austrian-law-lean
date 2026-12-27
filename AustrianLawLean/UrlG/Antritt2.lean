import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrlG.Anspruch
import AustrianLawLean.UrlG.Ersatzleistung

/-!
# Umstellung des Urlaubsjahres, Antritt, Krankmeldung und Austritt (§§ 2 bis 6 und 10 UrlG)

Ergänzt `UrlG.Anspruch`, `UrlG.Urlaubsentgelt` und `UrlG.Ersatzleistung` um die Regeln, die dort fehlen: das Kalenderjahr als
Urlaubsjahr (§ 2 Abs 4), die Fristen vor einem Urlaubsantritt ohne Einigung (§ 4 Abs 4), die Pflichten bei Krankheit im Urlaub
(§ 5 Abs 3) und die Teilzeit beim Ende des Arbeitsverhältnisses (§ 10 Abs 4).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, UrlG (Gesetzesnummer `10008376`): § 2 (`NOR40144614`),
§ 3 (`NOR40028855`), § 4 (`NOR40137145`), § 5 (`NOR12097974`), § 6 (`NOR12097975`), § 10 (`NOR40247600`).

Zitate:
* **§ 2 Abs 4 Satz 1 UrlG:** „Durch Kollektivvertrag, Betriebsvereinbarung oder in Betrieben ohne Betriebsrat durch
  schriftliche Einzelvereinbarung kann anstelle des Arbeitsjahres das Kalenderjahr oder ein anderer Jahreszeitraum als
  Urlaubsjahr vereinbart werden.“
* **§ 2 Abs 4 Z 3 UrlG:** „Jedenfalls muß für den Umstellungszeitraum dem Arbeitnehmer ein voller Urlaubsanspruch und ein
  zusätzlicher aliquoter Anspruch für den Zeitraum vom Beginn des Arbeitsjahres bis zum Beginn des neuen Urlaubsjahres
  zustehen.“
* **§ 4 Abs 4 UrlG:** „es sei denn, der Arbeitgeber hat während eines Zeitraumes, der nicht mehr als acht und nicht weniger als
  sechs Wochen vor dem vom Arbeitnehmer vorgeschlagenen Zeitpunkt des Urlaubsantrittes liegen darf, wegen des Zeitpunktes des
  Urlaubsantrittes die Klage beim zuständigen Arbeitsgericht eingebracht.“
* **§ 5 Abs 3 UrlG:** „Der Arbeitnehmer hat dem Arbeitgeber nach dreitägiger Krankheitsdauer die Erkrankung unverzüglich
  mitzuteilen.“
* **§ 6 Abs 6 UrlG:** „Das Urlaubsentgelt ist bei Antritt des Urlaubes für die ganze Urlaubsdauer im voraus zu zahlen.“
* **§ 10 Abs 4 UrlG:** „ist der Berechnung der Ersatzleistung im Sinne des Abs. 1 jene Arbeitszeit zugrunde zu legen, die in dem
  Urlaubsjahr, in dem der Urlaubsanspruch entstanden ist, vom Arbeitnehmer überwiegend zu leisten war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, OGH, Rechtssätze zu § 3 (9 Treffer).

* OGH **RS0112693** (`ECLI:AT:OGH0002:1999:RS0112693`), zu § 3: »Die beschränkte Vordienstzeitenanrechnung nach § 3 Abs 2 Z 1
  iVm § 3 Abs 3 UrlG stellt gemäß § 12 UrlG nur den gesetzlichen Mindeststandard von Arbeitnehmeransprüchen im Sinne einer
  relativ zwingenden Norm dar, wodurch dem Arbeitnehmer günstigere Vereinbarungen keineswegs ausgeschlossen werden.«
* OGH **RS0077333** (`ECLI:AT:OGH0002:1988:RS0077333`), zu § 3 Abs 1: »Dienstzeiten bei demselben Arbeitgeber im Sinne des § 3
  Abs 1 UrlG sind alle Beschäftigungszeiten, die in einem Arbeitsverhältnis zum Inhaber des Unternehmens als Lehrling, Arbeiter
  oder Angestellter zurückgelegt wurden. Es kommt auf die Nämlichkeit des Arbeitgebers an.«
* EuGH 13. März 2019, C-437/17 (Eurothermen): Art. 45 AEUV und Art. 7 Abs 1 der Verordnung Nr. 492/2011 stehen der Begrenzung
  der Anrechnung von Zeiten bei anderen Arbeitgebern auf fünf Jahre nicht entgegen.

## Spannungen

### Vordienstzeiten im Ausland

**Art:** Wortlaut gegen Auslegung.

§ 3 Abs 2 Z 1 und Z 6 rechnen nur Zeiten „im Inland“ an. Der EuGH berichtet in C-437/17 (Rn. 16) eine ständige
Rechtsprechung, nach der Zeiten in einem anderen Mitgliedstaat gleich behandelt werden. `UrlG.Anspruch.Anrechnung` nimmt die
Zeiten als Eingabe; wer eine Zeit im Ausland einträgt, folgt dieser Rechtsprechung und nicht dem Wortlaut.

## Annahmen

* Der aliquote Anspruch im Umstellungszeitraum (Z 3) wird hier in Tagen des Kalenderjahres gerechnet. Wie zu runden ist, sagt
  das Gesetz nicht; das Ergebnis bleibt ein Bruch.
* § 2 Abs 4 Z 2: Fällt genau die Hälfte des Arbeitsjahres in jedes Jahr, ist offen, in welchem Jahr das höhere Ausmaß beginnt.

## Nicht modelliert

Die Urlaubsvereinbarung möglichst bis zum Ende des Urlaubsjahres (§ 4 Abs 1 Satz 2) ist eine Leitlinie ohne Folge. Ob die
Frist nach § 2 Abs 4 Z 1 bis 3 im Einzelvertrag auch so vereinbart wurde, ist eine Eingabe.

* @nicht-modelliert 10008376/p4/abs1/satz2: Soll-Regel für die Vereinbarung, ohne eigene Rechtsfolge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 6, 10 UrlG, C-437/17 | `umstellung_beispiel`, `klagefrist_sechs_bis_acht_wochen`

namespace AustrianLawLean.UrlG.Antritt2

open Grundlagen (Datum)
open Grundlagen.Wertung
open UrlG.Ersatzleistung (Beendigung)

/-! ### § 2: Wartezeit, Kürzung, Umstellung -/

/-- § 2 Abs 2 Satz 3: Wird der Anspruch durch eine Zeit ohne Entgelt gekürzt? Nur, wenn ein Gesetz das ausdrücklich sagt.
@key 10008376/p2/abs2/satz3 -/
def durchZeitOhneEntgeltGekuerzt (zeitOhneEntgelt ausdruecklichImGesetz : Bool) : Bool :=
  zeitOhneEntgelt && ausdruecklichImGesetz

/-- § 2 Abs 3: Dienstzeit für Wartezeit, Ausmaß und Urlaubsjahr in Monaten. Die unmittelbar vorangegangenen Arbeits- oder
Lehrverhältnisse zum selben Arbeitgeber zählen mit (`vorher`: Monate und ob unmittelbar vorangegangen).
@key 10008376/p2/abs3 -/
def dienstzeitBeimArbeitgeber (laufend : Nat) (vorher : List (Nat × Bool)) : Nat :=
  laufend + UrlG.Anspruch.summe ((vorher.filter (fun v => v.2)).map (·.1))

/-- Wie die Umstellung des Urlaubsjahres vereinbart wurde. -/
inductive Form where
  | kollektivvertrag
  | betriebsvereinbarung
  | einzelSchriftlich
  | muendlich
  deriving DecidableEq, Repr

/-- § 2 Abs 4 Satz 1: Gilt die Vereinbarung eines anderen Urlaubsjahres? Die Einzelvereinbarung nur schriftlich und nur ohne
Betriebsrat.
@key 10008376/p2/abs4/satz1, 10008376/p2/abs4/satz2 -/
def umstellungWirksam (form : Form) (betriebsrat : Bool) : Bool :=
  match form with
  | .kollektivvertrag => true
  | .betriebsvereinbarung => true
  | .einzelSchriftlich => !betriebsrat
  | .muendlich => false

/-- § 2 Abs 4 Z 1: Wer im laufenden Urlaubsjahr begonnen hat und die Wartezeit noch nicht erfüllt, bekommt ein Zwölftel des
Jahresurlaubs je begonnenem Monat (Zähler über 12); ist die Wartezeit erfüllt, den vollen Urlaub.
@key 10008376/p2/abs4/z1 -/
def neueintrittZwoelftel (jahresurlaub begonneneMonate : Nat) (wartezeitErfuellt : Bool) : Nat :=
  if wartezeitErfuellt then jahresurlaub * 12 else jahresurlaub * min begonneneMonate 12

/-- § 2 Abs 4 Z 2: In welchem Kalenderjahr gebührt das höhere Ausmaß erstmals? In dem, in das der überwiegende Teil des
Arbeitsjahres fällt, das am `beginn` beginnt. `none` bei genau zwei Hälften oder ungültigem Datum.
@key 10008376/p2/abs4/z2 -/
def jahrDesHoeherenAusmasses (beginn : Datum) : Option Nat :=
  if beginn.gueltig && decide (2000 ≤ beginn.jahr) then
    let gesamt := (beginn.plusJahre 1).toTag - beginn.toTag
    let erstes := (⟨beginn.jahr + 1, 1, 1⟩ : Datum).toTag - beginn.toTag
    if gesamt < 2 * erstes then some beginn.jahr
    else if 2 * erstes < gesamt then some (beginn.jahr + 1)
    else none
  else none

/-- § 2 Abs 4 Z 3 Satz 3: Anspruch im Umstellungszeitraum in Werktagen als Bruch: ein voller Anspruch und ein aliquoter für die
Tage vom Beginn des Arbeitsjahres bis zum Beginn des neuen Urlaubsjahres.
@key 10008376/p2/abs4/z3/satz1, 10008376/p2/abs4/z3/satz3 -/
def anspruchUmstellung (jahresurlaub tageBisNeuesJahr : Nat) : Nat × Nat :=
  (jahresurlaub * (365 + tageBisNeuesJahr), 365)

/-- § 2 Abs 4 Z 3 Satz 2: Ende des Umstellungszeitraums beim Kalenderjahr: 31. Dezember des Jahres nach dem Beginn des
Arbeitsjahres. Für einen anderen Jahreszeitraum ist das Ende eine Eingabe.
@key 10008376/p2/abs4/z3/satz2 -/
def umstellungsEnde (beginnArbeitsjahr : Datum) : Datum := ⟨beginnArbeitsjahr.jahr + 1, 12, 31⟩

/-- § 2 Abs 4 Z 3: Nur wer zu Beginn des neuen Urlaubsjahres mindestens ein Jahr beim Arbeitgeber war, wird gesondert gerechnet.
Satz 4: Der schon verbrauchte Urlaub aus dem Arbeitsjahr vor der Umstellung wird angerechnet. Ergebnis als Bruch in Werktagen;
`none`: Die Sonderrechnung nach Z 3 gilt nicht.
@key 10008376/p2/abs4/z3/satz4 -/
def restImUmstellungszeitraum (monateBeimArbeitgeber jahresurlaub tageBisNeuesJahr verbraucht : Nat) : Option (Nat × Nat) :=
  if 12 ≤ monateBeimArbeitgeber then
    let a := anspruchUmstellung jahresurlaub tageBisNeuesJahr
    some (a.1 - verbraucht * a.2, a.2)
  else none

/-! ### § 3: Anrechnung -/

/-- § 3 Abs 2 Z 2 Satz 2: Zeitpunkt des möglichen Studienabschlusses.
@key 10008376/p3/abs2/z2/satz2 -/
def moeglicherAbschluss (jahr : Nat) (endetMitSchuljahr : Bool) : Datum :=
  if endetMitSchuljahr then ⟨jahr, 6, 30⟩ else ⟨jahr, 12, 31⟩

/-- § 3 Abs 2 Z 2 Satz 3: Zählt die Zeit an einer vergleichbaren ausländischen Schule wie Schulzeit im Inland? Ja, wenn das
Zeugnis für die Zulassung zur Universität einem inländischen Reifezeugnis gleichwertig ist oder nostrifiziert werden kann.
@key 10008376/p3/abs2/z2/satz3 -/
def auslandsschuleZaehlt (vergleichbar gleichwertig nostrifizierbar : Bool) : Bool :=
  vergleichbar && (gleichwertig || nostrifizierbar)

/-- § 3 Abs 2 Z 4 Satz 2: Haftzeit zählt nicht, soweit während der Haft ein Arbeitsverhältnis aufrecht war, das schon zählt.
@key 10008376/p3/abs2/z4/satz2 -/
def haftMonateAnrechenbar (haftMonate davonMitAufrechtemVerhaeltnis : Nat) : Nat :=
  haftMonate - davonMitAufrechtemVerhaeltnis

/-- § 3 Abs 4: Zusammenfallende Zeiten zählen nur einmal. Die Zeiten sind Paare aus erstem Monat (fortlaufend gezählt) und Zahl
der Monate; das Ergebnis ist die Zahl verschiedener Monate.
@key 10008376/p3/abs4 -/
def monateOhneDoppelzaehlung (zeiten : List (Nat × Nat)) : Nat :=
  ((zeiten.flatMap (fun z => List.range' z.1 z.2)).eraseDups).length

/-! ### § 4: Antritt -/

/-- Wie es zum Urlaubsantritt kommt. -/
inductive Antritt where
  /-- Arbeitgeber und Arbeitnehmer haben den Zeitpunkt vereinbart -/
  | vereinbart
  /-- nur der Arbeitgeber hat ihn bestimmt -/
  | einseitigArbeitgeber
  /-- nur der Arbeitnehmer, ohne die Voraussetzungen des § 4 Abs 4 oder § 16 Abs 3 -/
  | einseitigArbeitnehmer
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 1: Der Zeitpunkt ist zu vereinbaren; keine Seite kann ihn allein festlegen. Die Ausnahmen für den
Arbeitnehmer stehen in § 4 Abs 4 (`antrittOhneEinigung`) und § 16 Abs 3.
@key 10008376/p4/abs1/satz1 -/
def zeitpunktBindet (a : Antritt) : Bool := a = .vereinbart

/-- § 4 Abs 4: Darf der Arbeitnehmer zum vorgeschlagenen Tag antreten? `bekannt` ist der Tag der Bekanntgabe, `antritt` der
gewünschte Antritt, `klage` der Tag, an dem der Arbeitgeber geklagt hat. Die Klage hindert, wenn sie 42 bis 56 Tage vor dem
Antritt eingebracht ist. Die übrigen Voraussetzungen rechnet `UrlG.Anspruch.selbstantrittMoeglich`.
@key 10008376/p4/abs4/satz1, 10008376/p4/abs4/satz2 -/
def antrittOhneEinigung (betriebsrat : Bool) (teilWerktage : Nat) (bekannt antritt : Datum) (keineEinigung : Bool)
    (klage : Option Datum) : Bool :=
  UrlG.Anspruch.selbstantrittMoeglich betriebsrat teilWerktage
    (if Datum.le (bekannt.plusMonate 3) antritt then 3 else 2) keineEinigung
    (match klage with
     | none => none
     | some k =>
       if 42 ≤ antritt.toTag - k.toTag && antritt.toTag - k.toTag ≤ 56 then some 7 else none)

/-! ### § 5: Krankmeldung und Nachweis -/

/-- Was der Arbeitnehmer bei Krankheit im Urlaub getan hat. -/
structure Meldung where
  /-- nach drei Tagen Krankheit unverzüglich mitgeteilt -/
  unverzueglichGemeldet : Bool
  /-- aus nicht vom Arbeitnehmer zu vertretenden Gründen nicht möglich -/
  verhindert : Bool
  /-- sofort nach Wegfall des Hindernisses nachgeholt -/
  nachgeholt : Bool
  /-- ärztliches Zeugnis oder Bestätigung der Krankenversicherung ohne schuldhafte Verzögerung bei Dienstantritt -/
  zeugnisVorgelegt : Bool
  /-- Erkrankung während eines Urlaubs im Ausland -/
  ausland : Bool
  /-- behördliche Bestätigung, dass ein zugelassener Arzt das Zeugnis ausgestellt hat -/
  behoerdlicheBestaetigung : Bool
  /-- Behandlung in einer Krankenanstalt mit vorgelegter Bestätigung dieser Anstalt -/
  anstaltBestaetigt : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 3: Sind alle Pflichten erfüllt? Das Ergebnis ist die Eingabe `meldeUndNachweisErfuellt` von
`UrlG.Anspruch.urlaubstageAngerechnet`.
@key 10008376/p5/abs3/satz1, 10008376/p5/abs3/satz2, 10008376/p5/abs3/satz3, 10008376/p5/abs3/satz4, 10008376/p5/abs3/satz5, 10008376/p5/abs3/satz6 -/
def pflichtenErfuellt (m : Meldung) : Bool :=
  (m.unverzueglichGemeldet || (m.verhindert && m.nachgeholt)) && m.zeugnisVorgelegt &&
  (!m.ausland || m.behoerdlicheBestaetigung || m.anstaltBestaetigt)

/-! ### § 6: Urlaubsentgelt -/

/-- § 6 Abs 6: Wird das Urlaubsentgelt rechtzeitig, nämlich spätestens beim Antritt, gezahlt?
@key 10008376/p6/abs6 -/
def imVorausGezahlt (gezahlt antritt : Datum) : Bool := Datum.le gezahlt antritt

/-- Wer eine abweichende Regel zum Urlaubsentgelt trifft. -/
inductive Quelle where
  | kollektivvertrag18Abs4
  | betriebsvereinbarung
  | arbeitsvertrag
  deriving DecidableEq, Repr

/-- § 6 Abs 5: Darf die Quelle die Berechnung abweichend regeln? Nur der Kollektivvertrag nach § 18 Abs 4 ArbVG. Günstigere
Regeln anderer Quellen bleiben nach § 12 unberührt und sind hier nicht gefragt.
@key 10008376/p6/abs5/satz1, 10008376/p6/abs5/satz2 -/
def abweichendeBerechnungWirksam (q : Quelle) : Bool := q = .kollektivvertrag18Abs4

/-! ### § 10 Abs 4: Teilzeit -/

/-- § 10 Abs 4: Die Arbeitszeit (Stunden je Woche), mit der die Ersatzleistung nach Abs 1 gerechnet wird, wenn das Verhältnis
während einer Teilzeit nach MSchG, VKG oder §§ 14a, 14b AVRAG endet. Bei den vier Beendigungen der Ziffern zählt die
Arbeitszeit, die im Jahr des Entstehens des Anspruchs überwiegend zu leisten war, sonst die laufende.
@key 10008376/p10/abs4/satz1, 10008376/p10/abs4/z1, 10008376/p10/abs4/z2, 10008376/p10/abs4/z3, 10008376/p10/abs4/z4, 10008376/p10/abs4/s1 -/
def arbeitszeitFuerErsatz (teilzeit : Bool) (ende : Beendigung) (laufend ueberwiegend : Nat) : Nat :=
  if teilzeit &&
      (ende = .entlassungOhneVerschulden || ende = .begruendeterAustritt || ende = .kuendigungArbeitgeber ||
        ende = .einvernehmlich) then ueberwiegend
  else laufend

/-! ### Sätze -/

/-- Umstellung am 1. Jänner 2026, Arbeitsjahr ab 1. Juli 2025 (184 Tage), 30 Werktage: Der Anspruch liegt zwischen 45 und 46
Werktagen (ein voller und ein halber Urlaub), und was schon verbraucht ist, geht ab. -/
theorem umstellung_beispiel :
    (anspruchUmstellung 30 184).1 = 30 * 549 ∧ 45 * 365 < (anspruchUmstellung 30 184).1 ∧
    (anspruchUmstellung 30 184).1 < 46 * 365 ∧
    restImUmstellungszeitraum 24 30 184 10 = some (30 * 549 - 10 * 365, 365) ∧
    restImUmstellungszeitraum 11 30 184 0 = none ∧
    umstellungsEnde ⟨2025, 7, 1⟩ = ⟨2026, 12, 31⟩ := by decide

/-- Mehr Verbrauch gibt nie mehr Rest. -/
theorem mehr_verbraucht_nie_mehr_rest (m j t a b : Nat) (h : a ≤ b) (x y : Nat × Nat)
    (hx : restImUmstellungszeitraum m j t a = some x) (hy : restImUmstellungszeitraum m j t b = some y) : y.1 ≤ x.1 := by
  unfold restImUmstellungszeitraum at hx hy
  split at hx
  · rename_i h12
    rw [ite_eq_left h12] at hy
    cases hx; cases hy
    exact Nat.sub_le_sub_left (Nat.mul_le_mul_right _ h) _
  · cases hx

/-- Höheres Ausmaß: beginnt das Arbeitsjahr am 1. März, zählt dasselbe Jahr, am 1. Oktober das folgende. -/
theorem hoeheres_ausmass_beispiele :
    jahrDesHoeherenAusmasses ⟨2026, 3, 1⟩ = some 2026 ∧ jahrDesHoeherenAusmasses ⟨2026, 10, 1⟩ = some 2027 ∧
    jahrDesHoeherenAusmasses ⟨2026, 2, 30⟩ = none := by decide +kernel

/-- Die Klage hindert nur, wenn sie 42 bis 56 Tage vor dem Antritt am 1. Juli 2026 eingebracht wird. -/
theorem klagefrist_sechs_bis_acht_wochen :
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 20⟩) = false ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 5⟩) = true ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 6, 1⟩) = true ∧
    antrittOhneEinigung true 12 ⟨2026, 4, 2⟩ ⟨2026, 7, 1⟩ true none = false := by decide +kernel

/-- Krank im Ausland: Ohne behördliche Bestätigung oder Anstaltsbestätigung ist die Pflicht nicht erfüllt. -/
theorem ausland_braucht_bestaetigung (a b c d : Bool) :
    pflichtenErfuellt ⟨a, b, c, d, true, false, false⟩ = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- Wer am dritten Tag nicht melden konnte, erfüllt die Pflicht durch sofortiges Nachholen. -/
theorem nachholen_genuegt :
    pflichtenErfuellt ⟨false, true, true, true, false, false, false⟩ = true ∧
    pflichtenErfuellt ⟨false, false, true, true, false, false, false⟩ = false ∧
    pflichtenErfuellt ⟨false, true, false, true, false, false, false⟩ = false := by decide

/-- Zwei sich überlappende Zeiten (Monate 1 bis 12 und 7 bis 18) zählen als 18 Monate. -/
theorem ueberlappung_einmal : monateOhneDoppelzaehlung [(1, 12), (7, 12)] = 18 := by decide

/-- In der Teilzeit zählt bei Kündigung durch den Arbeitgeber die frühere Arbeitszeit, bei eigener Kündigung die laufende. -/
theorem teilzeit_beendigung :
    arbeitszeitFuerErsatz true .kuendigungArbeitgeber 20 40 = 40 ∧
    arbeitszeitFuerErsatz true .kuendigungArbeitnehmer 20 40 = 20 ∧
    arbeitszeitFuerErsatz false .einvernehmlich 20 40 = 20 := by decide

/-- Allein kann keine Seite den Zeitpunkt festlegen. -/
theorem nur_vereinbarung_bindet :
    zeitpunktBindet .einseitigArbeitgeber = false ∧ zeitpunktBindet .einseitigArbeitnehmer = false ∧
    zeitpunktBindet .vereinbart = true := by decide

theorem muendlich_nie (b : Bool) : umstellungWirksam .muendlich b = false := rfl

/-- Ohne Entgelt wird nur gekürzt, wenn ein Gesetz es sagt; nur unmittelbar vorangegangene Zeiten zählen. -/
theorem wartezeit_und_kuerzung :
    durchZeitOhneEntgeltGekuerzt true true = true ∧ durchZeitOhneEntgeltGekuerzt true false = false ∧
    durchZeitOhneEntgeltGekuerzt false true = false ∧ dienstzeitBeimArbeitgeber 12 [(6, true), (24, false)] = 18 := by decide

/-- Wirksamkeit der Umstellung und Zwölftel für neu Eingetretene. -/
theorem umstellung_form_und_zwoelftel :
    umstellungWirksam .kollektivvertrag true = true ∧ umstellungWirksam .betriebsvereinbarung true = true ∧
    umstellungWirksam .einzelSchriftlich false = true ∧ umstellungWirksam .einzelSchriftlich true = false ∧
    neueintrittZwoelftel 30 3 false = 90 ∧ neueintrittZwoelftel 30 20 false = 360 ∧ neueintrittZwoelftel 30 3 true = 360 := by
  decide

/-- Grenze beim höheren Ausmaß: ab 2. Juli 2026 liegt noch die größere Hälfte im selben Jahr, ab 3. Juli im folgenden; bei 366
Tagen ab 2. Juli 2027 sind es genau zwei Hälften. -/
theorem hoeheres_ausmass_grenze :
    jahrDesHoeherenAusmasses ⟨2026, 7, 2⟩ = some 2026 ∧ jahrDesHoeherenAusmasses ⟨2026, 7, 3⟩ = some 2027 ∧
    jahrDesHoeherenAusmasses ⟨2027, 7, 2⟩ = none ∧ jahrDesHoeherenAusmasses ⟨2000, 3, 1⟩ = some 2000 ∧
    jahrDesHoeherenAusmasses ⟨1999, 3, 1⟩ = none := by decide +kernel

/-- Ein Jahr Betriebszugehörigkeit genügt; Studienabschluss, ausländische Schule und Haftzeit. -/
theorem anrechnung_nebenregeln :
    restImUmstellungszeitraum 12 30 0 0 = some (10950, 365) ∧
    moeglicherAbschluss 2026 true = ⟨2026, 6, 30⟩ ∧ moeglicherAbschluss 2026 false = ⟨2026, 12, 31⟩ ∧
    auslandsschuleZaehlt true true false = true ∧ auslandsschuleZaehlt true false true = true ∧
    auslandsschuleZaehlt true false false = false ∧ auslandsschuleZaehlt false true true = false ∧
    haftMonateAnrechenbar 24 6 = 18 := by decide

/-- Genau drei Monate vorher genügen; die Klage am 56. oder 42. Tag vor dem Antritt hindert, am 57. und 41. nicht. -/
theorem antritt_grenztage :
    antrittOhneEinigung true 12 ⟨2026, 4, 1⟩ ⟨2026, 7, 1⟩ true none = true ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 6⟩) = false ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 21⟩) = true := by decide +kernel

/-- Bestätigungen aus dem Ausland, Zahlung beim Antritt, abweichende Berechnung und Teilzeit. -/
theorem nachweis_und_entgelt :
    pflichtenErfuellt ⟨true, false, false, true, true, true, false⟩ = true ∧
    pflichtenErfuellt ⟨true, false, false, true, true, false, true⟩ = true ∧
    imVorausGezahlt ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = true ∧ imVorausGezahlt ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = true ∧
    imVorausGezahlt ⟨2026, 7, 2⟩ ⟨2026, 7, 1⟩ = false ∧
    abweichendeBerechnungWirksam .kollektivvertrag18Abs4 = true ∧ abweichendeBerechnungWirksam .betriebsvereinbarung = false ∧
    abweichendeBerechnungWirksam .arbeitsvertrag = false ∧
    arbeitszeitFuerErsatz true .entlassungOhneVerschulden 20 40 = 40 ∧
    arbeitszeitFuerErsatz true .begruendeterAustritt 20 40 = 40 ∧ arbeitszeitFuerErsatz true .einvernehmlich 20 40 = 40 := by
  decide

end AustrianLawLean.UrlG.Antritt2
