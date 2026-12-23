import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Arbeitsverguetung

/-!
# Strafvollzug: Anspruch auf Arbeitsvergütung, außerordentliche Vergütung und Geldbelohnung (§§ 51, 53, 55 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 51 (`NOR12028210`), § 53 (`NOR12037101`), § 55 (`NOR12037104`).
**Ab wann:** §§ 51 seit 1970, §§ 53 und 55 seit 1. Jänner 1994. Die Beträge nach den Sätzen des § 52 rechnen ab 1. Juli 2026 (`StVG.Arbeitsverguetung`, dort zum Verhältnis zur Verordnung).

Zitate:
* **§ 51 StVG:**
  * § 51 Abs 1: „Der Ertrag der Arbeit fließt dem Bund zu.“
  * § 51 Abs 2: „Strafgefangene, die eine befriedigende Arbeitsleistung erbringen, haben für die von ihnen geleistete Arbeit eine Arbeitsvergütung zu erhalten.“
  * § 51 Abs 3: „Bei unbefriedigender Arbeitsleistung eines Strafgefangenen, die auf Bosheit, Mutwillen oder Trägheit zurückzuführen ist, ist die Arbeitsvergütung nach vorangegangener Ermahnung in einem der Leistungsminderung entsprechenden Ausmaß zu kürzen oder zu entziehen.“
* **§ 53 StVG:**
  * § 53 Abs 1 Satz 1: „Erbringt ein Strafgefangener bei der Arbeit besondere Leistungen, so ist ihm eine außerordentliche Arbeitsvergütung bis zum Höchstmaß des nach Abzug des Vollzugskostenbeitrages (§ 32 Abs. 2 erster Fall und Abs. 3) sowie des auf ihn entfallenden Anteils am Arbeitslosenversicherungsbeitrag verbleibenden Teils einer Monatsvergütung der höchsten Vergütungsstufe zu gewähren.“
  * § 53 Abs 1 Satz 2: „Der Gesamtbetrag der einem Strafgefangenen gewährten außerordentlichen Arbeitsvergütungen darf innerhalb eines Kalenderjahres das Doppelte dieses Höchstmaßes nicht übersteigen.“
  * § 53 Abs 1 Satz 3: „Erstreckt sich die Strafzeit nur über einen Teil des Kalenderjahres, so verringert sich der zulässige Gesamtbetrag entsprechend.“
  * § 53 Abs 2 Satz 1: „Strafgefangene dürfen Geldzuwendungen von privaten Auftraggebern im Ausmaß des Abs. 1 als weitere außerordentliche Arbeitsvergütung annehmen (§ 54 Abs. 1).“
  * § 53 Abs 2 Satz 2: „Eine Anrechnung solcher Zuwendungen auf die an die Anstalt zu zahlende Vergütung ist unzulässig.“
* **§ 55 StVG:**
  * § 55: „Einem Strafgefangenen, der sich durch besonderen persönlichen Einsatz auszeichnet oder Anregungen gibt, die sich in den Arbeitsbetrieben nutzbringend verwerten lassen, kann eine Geldbelohnung bis zum Doppelten der höchsten außerordentlichen Arbeitsvergütung (§ 53) als Hausgeld (§ 54) gutgeschrieben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen: Justiz § 51 2, § 53 2, § 55 1; VwGH § 51 2, § 53 1; VfGH § 51 2, § 53 1, § 55 1.

* **§§ 51 bis 55, OGH RS0033652:** Für eine angemessene Vergütung der Arbeit im Vollzug ist der Rechtsweg auch bei Bereicherung unzulässig.
* **§ 51, VwGH 2007/18/0409:** Arbeit als Strafgefangener ist keine Beschäftigung auf dem Arbeitsmarkt eines Mitgliedstaates (Fremdenrecht, Assoziationsrecht; keine Aussage zur Vergütung).
* **§ 51, VfGH G261/2017 (2018):** Antrag auf Aufhebung der Steuerfreiheit der Arbeitseinkünfte (§ 3 Abs 1 Z 31 EStG 1988) abgewiesen; hier nicht einschlägig.
* **§ 53, OGH RS0112952:** »Ein Strafgefangener hat auf der Rechtsgrundlage des besonderen öffentlich-rechtlichen Gewaltverhältnisses zwischen ihm und dem Bund keine Sonderzahlungsansprüche«.
* **§ 53 Abs 1, VwGH 99/20/0247:** Voraussetzung sind besondere Leistungen, nicht der Grund der Kostzubuße (§ 38 Abs 2).

## Spannungen

**Wortlautfragen:**
* § 51 Abs 2 und 3: Für eine unbefriedigende Leistung ohne Bosheit, Mutwillen oder Trägheit sagt das Gesetz nichts.
* § 53 Abs 1: ‚Monatsvergütung‘ ohne Stundenzahl; ‚entsprechend‘ bei Teiljahren ohne Rechenweise; die Rundung des Kostenbeitrags.
* § 53 Abs 2 Satz 1: ob private Zuwendungen auf die Jahresgrenze angerechnet werden, ist offen.

## Befunde

* **Kürzung nur nach Ermahnung (`stvgKuerzungNurNachErmahnung`).**
* **Höchstmaß bei 160 Stunden 467,20 Euro ohne Versicherungsanteil (`stvgHoechstmassBeispiele`).**

**Annahmen:** Die Arbeitsstunden des Monats und der Versicherungsanteil sind Eingaben. Die ‚höchste außerordentliche Arbeitsvergütung‘ in § 55 ist als Höchstmaß nach § 53 Abs 1 Satz 1 gelesen. Die Kürzung selbst (‚entsprechendes Ausmaß‘) wird nicht gerechnet.

## Nicht modelliert

* Die Gutschrift der außerordentlichen Vergütung als Hausgeld (§ 54 Abs 1 Satz 2; `StVG.Arbeitsverguetung`).
* Die Zulässigkeit der Geldzuwendungen nach § 54 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 53, 55 StVG (Anspruch und Kürzung, außerordentliche Vergütung mit Höchstmaß, Geldbelohnung), OGH RS0033652, RS0112952 | `stvgKuerzungNurNachErmahnung`, `stvgHoechstmassBeispiele`, `stvgJahresgrenzeUndBelohnung`

namespace AustrianLawLean.StVG.ArbeitsverguetungAnspruch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Arbeitsverguetung (verguetungCent kostenbeitragCent)

/-- Ältester gelesener Stand der Beträge. -/
def standBetraege : Datum := ⟨2026, 7, 1⟩

/-! ## § 51: Anspruch und Kürzung -/

/-- § 51 Abs 2: Wer eine befriedigende Arbeitsleistung erbringt, hat für die geleistete Arbeit eine Vergütung zu erhalten. Bei unbefriedigender Leistung sagt der Satz nichts; dann `kuerzungOderEntzug`.
@key p51/abs2
@nicht-modelliert p51/abs1: Zuweisung des Ertrags an den Bund -/
def verguetungAnspruch (arbeitGeleistet : Bool) (befriedigend : Wertung) : Folge :=
  if !arbeitGeleistet then .ausgeschlossen
  else match befriedigend with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- § 51 Abs 3: Bei unbefriedigender Leistung aus Bosheit, Mutwillen oder Trägheit ist die Vergütung nach vorangegangener Ermahnung zu kürzen oder zu entziehen, im Ausmaß der Leistungsminderung.
@key p51/abs3 -/
def kuerzungOderEntzug (befriedigend aufBosheitMutwillenOderTraegheit : Wertung) (vorherErmahnt : Bool) : Folge :=
  Folge.wenn (Wertung.und (Wertung.und (Wertung.nicht befriedigend) aufBosheitMutwillenOderTraegheit) (Wertung.ofBool vorherErmahnt))

/-! ## § 53: außerordentliche Vergütung -/

/-- Untere und obere Grenze eines Betrags in Cent, wo die Rundung offen ist. -/
structure Spanne where
  unten : Nat
  oben : Nat
  deriving DecidableEq, Repr

/-- § 53 Abs 1 Satz 1: Höchstmaß: was von einer Monatsvergütung der höchsten Stufe nach Abzug des Vollzugskostenbeitrags (§ 32 Abs 2 erster Fall und Abs 3) und des Anteils am Arbeitslosenversicherungsbeitrag bleibt.
Die Arbeitsstunden des Monats sind Eingabe (der Wortlaut nennt keine Zahl). Der Kostenbeitrag wird einmal ab- und einmal aufgerundet. Ab 1. Juli 2026.
@key p53/abs1/satz1 -/
def hoechstmass (tag : Datum) (arbeitsstundenImMonat alvAnteilCent : Nat) : Option Spanne :=
  if !seit standBetraege tag then none
  else
    let brutto := verguetungCent .vorarbeiter (arbeitsstundenImMonat * 60)
    let abgerundet := kostenbeitragCent brutto
    let aufgerundet := (brutto * 75 + 99) / 100
    some { unten := brutto - aufgerundet - alvAnteilCent, oben := brutto - abgerundet - alvAnteilCent }

/-- Ist ein Betrag bis zu einer Spanne zulässig? Ja bis zur unteren, nein über der oberen Grenze, dazwischen offen. -/
def bisZurSpanne (betragCent : Nat) (s : Spanne) : Wertung :=
  if betragCent ≤ s.unten then .ja else if s.oben < betragCent then .nein else .offen

/-- § 53 Abs 1 Sätze 2 und 3: Jahresgrenze: das Doppelte des Höchstmaßes, bei einer Strafzeit nur über einen Teil des Jahres entsprechend verringert. ‚Entsprechend‘ wird nach Tagen und nach Monaten gerechnet;
die Spanne reicht vom kleineren zum größeren Ergebnis.
@key p53/abs1/satz2
@key p53/abs1/satz3 -/
def jahresgrenze (h : Spanne) (strafTageImJahr jahresTage strafMonateImJahr : Nat) : Spanne :=
  let t := 2 * h.unten * strafTageImJahr / jahresTage
  let m := 2 * h.unten * strafMonateImJahr / 12
  let t' := (2 * h.oben * strafTageImJahr + jahresTage - 1) / jahresTage
  let m' := (2 * h.oben * strafMonateImJahr + 11) / 12
  { unten := min t m, oben := max t' m' }

/-- § 53 Abs 1: Ist eine außerordentliche Vergütung zulässig? Besondere Leistungen sind Voraussetzung (VwGH 99/20/0247), die einzelne bis zum Höchstmaß, die Summe im Kalenderjahr bis zur Jahresgrenze. -/
def ausserordentlicheZulaessig (besondereLeistungen : Wertung) (betragCent bisherImJahrCent : Nat) (h jahr : Spanne) : Wertung :=
  Wertung.und besondereLeistungen (Wertung.und (bisZurSpanne betragCent h) (bisZurSpanne (bisherImJahrCent + betragCent) jahr))

/-- § 53 Abs 2 Satz 1: Zuwendungen privater Auftraggeber dürfen im Ausmaß des Abs 1 als weitere außerordentliche Vergütung angenommen werden; ob sie auf die Grenze der Anstaltsvergütung anzurechnen ist, ist offen
(daher hier nur die Grenze je Zuwendung).
@key p53/abs2/satz1
@nicht-modelliert p53/abs2/satz2: Anrechnungsverbot ohne Voraussetzung -/
def zuwendungPrivaterAnnehmbar (vonPrivatemAuftraggeber : Bool) (betragCent : Nat) (h : Spanne) : Wertung :=
  if vonPrivatemAuftraggeber then bisZurSpanne betragCent h else .nein

/-! ## § 55: Geldbelohnung -/

/-- § 55: Geldbelohnung bis zum Doppelten der höchsten außerordentlichen Arbeitsvergütung (Lesart: das Doppelte des Höchstmaßes nach § 53 Abs 1 Satz 1), als Hausgeld. -/
def geldbelohnungGrenze (h : Spanne) : Spanne := { unten := 2 * h.unten, oben := 2 * h.oben }

/-- § 55: Voraussetzung: besonderer persönlicher Einsatz oder in den Arbeitsbetrieben nutzbringend verwertbare Anregungen; die Gewährung ist Ermessen.
@key p55/t1 -/
def geldbelohnungMoeglich (besondererEinsatz nutzbringendeAnregung : Wertung) : Folge :=
  Folge.nurWenn (Wertung.oder besondererEinsatz nutzbringendeAnregung)

/-! ## Sätze -/

/-- § 51: Ermahnung zuerst, und nur aus Bosheit, Mutwillen oder Trägheit. -/
theorem stvgKuerzungNurNachErmahnung :
    kuerzungOderEntzug .nein .ja true = .besteht ∧ kuerzungOderEntzug .nein .ja false = .ausgeschlossen
      ∧ kuerzungOderEntzug .nein .nein true = .ausgeschlossen ∧ kuerzungOderEntzug .ja .ja true = .ausgeschlossen
      ∧ verguetungAnspruch true .ja = .besteht ∧ verguetungAnspruch true .nein = .nichtGeregelt ∧ verguetungAnspruch false .ja = .ausgeschlossen
      ∧ verguetungAnspruch true .offen = .offen := by decide

/-- § 53: Höchstmaß bei 160 Stunden: brutto 186 880 Cent, nach 75 vH Kostenbeitrag 46 720 Cent. -/
theorem stvgHoechstmassBeispiele :
    hoechstmass ⟨2026, 11, 1⟩ 160 0 = some { unten := 46720, oben := 46720 }
      ∧ hoechstmass ⟨2026, 11, 1⟩ 1 0 = some { unten := 292, oben := 292 }
      ∧ hoechstmass ⟨2026, 11, 1⟩ 160 1000 = some { unten := 45720, oben := 45720 }
      ∧ hoechstmass ⟨2026, 6, 30⟩ 160 0 = none
      ∧ bisZurSpanne 100 { unten := 100, oben := 101 } = .ja ∧ bisZurSpanne 101 { unten := 100, oben := 101 } = .offen
      ∧ bisZurSpanne 102 { unten := 100, oben := 101 } = .nein := by decide

/-- § 53 und § 55: Jahresgrenze beidseitig, anteilig nach Tagen und Monaten; Belohnung das Doppelte. -/
theorem stvgJahresgrenzeUndBelohnung :
    jahresgrenze { unten := 1000, oben := 1000 } 365 365 12 = { unten := 2000, oben := 2000 }
      ∧ jahresgrenze { unten := 1000, oben := 1000 } 183 365 6 = { unten := 1000, oben := 1003 }
      ∧ ausserordentlicheZulaessig .ja 1000 1000 { unten := 1000, oben := 1000 } { unten := 2000, oben := 2000 } = .ja
      ∧ ausserordentlicheZulaessig .ja 1001 0 { unten := 1000, oben := 1000 } { unten := 2000, oben := 2000 } = .nein
      ∧ ausserordentlicheZulaessig .ja 1000 1001 { unten := 1000, oben := 1000 } { unten := 2000, oben := 2000 } = .nein
      ∧ ausserordentlicheZulaessig .nein 1 0 { unten := 1000, oben := 1000 } { unten := 2000, oben := 2000 } = .nein
      ∧ zuwendungPrivaterAnnehmbar true 1000 { unten := 1000, oben := 1000 } = .ja ∧ zuwendungPrivaterAnnehmbar false 1 { unten := 1000, oben := 1000 } = .nein
      ∧ geldbelohnungGrenze { unten := 100, oben := 101 } = { unten := 200, oben := 202 }
      ∧ geldbelohnungMoeglich .ja .nein = .nichtAusgeschlossen ∧ geldbelohnungMoeglich .nein .ja = .nichtAusgeschlossen
      ∧ geldbelohnungMoeglich .nein .nein = .ausgeschlossen := by decide

/-- Grenztag 1. Juli 2026 und die Rundung der Jahresgrenze: nach Tagen und nach Monaten, unten abgerundet, oben aufgerundet. -/
theorem stvgJahresgrenzeRundung :
    (hoechstmass ⟨2026, 7, 1⟩ 1 0).isSome = true ∧ hoechstmass ⟨2026, 6, 30⟩ 1 0 = none
      ∧ jahresgrenze ⟨1001, 1009⟩ 10 365 12 = ⟨54, 2018⟩
      ∧ jahresgrenze ⟨1001, 1009⟩ 1 365 1 = ⟨5, 169⟩
      ∧ jahresgrenze ⟨1001, 1009⟩ 1 365 3 = ⟨5, 505⟩
      ∧ jahresgrenze ⟨1001, 1009⟩ 87 365 0 = ⟨0, 482⟩ := by
  decide

end AustrianLawLean.StVG.ArbeitsverguetungAnspruch
