import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Nostrifizierung und Sonderbestimmungen Katholische Theologie (§§ 90, 93, 93a UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026. § 90
(`NOR40196491`), § 93 (`NOR40196495`), § 93a (`NOR40196496`).

Zitate:
* **§ 90 Abs 1 Satz 1 UG:** „Die Antragstellung betreffend die Anerkennung eines ausländischen Studienabschlusses als
  Abschluss eines inländischen ordentlichen Studiums (Nostrifizierung) setzt den Nachweis voraus, dass die
  Nostrifizierung zwingend für die Berufsausübung oder die Fortsetzung der Ausbildung der Antragstellerin oder des
  Antragstellers in Österreich erforderlich ist.“
* **§ 90 Abs 2 Satz 2 UG:** „Es ist unzulässig, denselben Nostrifizierungsantrag gleichzeitig oder nach der
  Zurückziehung an einer anderen Universität oder Pädagogischen Hochschule einzubringen.“
* **§ 90 Abs 3 Satz 4 UG:** „Über Anträge auf Nostrifizierung ist abweichend von § 73 AVG spätestens drei Monate nach
  Einlangen der vollständigen Unterlagen bescheidmäßig zu entscheiden.“
* **§ 90 Abs 6 UG:** „Die Taxe für die Nostrifizierung eines ausländischen Studienabschlusses beträgt 150 Euro. Die Taxe
  ist im Voraus zu entrichten. Sie verfällt, wenn der Antrag auf Nostrifizierung abgewiesen oder zurückgezogen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Die studienrechtlichen Bestimmungen in der Fassung BGBl. I Nr. 93/2021 gelten ab dem Studienjahr 2022/23 (§ 143
Abs 76). Die Funktionen meinen die heutige Fassung.

## Rechtsprechung

* VwGH 16. Juni 2026, Ro 2025/10/0032 (ECLI:AT:VWGH:2026:RO2025100032.J00, Rechtssatz J02): § 90 Abs 2 UG schließt
  »ein weiteres Nostrifizierungsverfahren an einer anderen Universität« aus, auch nach rechtskräftiger Abweisung an der
  ersten Universität, obwohl Satz 2 nur die Gleichzeitigkeit und die Zurückziehung nennt. Über den Fall der
  Zurückweisung hat der Gerichtshof nicht entschieden (Rz 17 der Entscheidung); er bleibt hier offen. Entschieden ist
  das zum UG; § 6 Abs 7 FHG hat insoweit denselben Wortlaut (dort „bei anderen Kollegien“), dazu ist es nicht
  entschieden: `UG` sperrt nach Abweisung, `FHG.Grade.antragZulaessig` nimmt die Abweisung nicht als Eingabe.

## Befunde

* **Antrag nur bei zwingendem Bedarf (`antrag_nur_bei_zwingendem_bedarf`):** Ohne den Nachweis ist er nicht zulässig.
* **Taxe 150 Euro, bei Abweisung oder Zurückziehung weg (`taxe_verfaellt_tabelle`).**
* **Nur an einer Universität (`nur_an_einer_universitaet`):** Wer anderswo anhängig, zurückgezogen oder abgewiesen
  hat, kann denselben Antrag nicht an einer weiteren Universität einbringen (Abweisung nach VwGH Ro 2025/10/0032). Die
  neuerliche Einbringung an derselben Universität erfasst das nicht.

## Annahmen

* Ob die Nostrifizierung für Beruf oder Ausbildung zwingend ist und ob die Gleichwertigkeit gegeben ist, sind Wertungen.
  Die Nostrifizierung selbst ist nach EU-Recht nicht immer der richtige Weg (Berufsanerkennung); das prüft das Modell
  nicht.
* `antragZulaessig` sagt `ja`, wenn die im Gesetz genannten Voraussetzungen vorliegen; die Satzung und eine schon
  entschiedene Sache an derselben Universität sind nicht erfasst.

## Nicht modelliert

* @nicht-modelliert 20002128/p90/abs1/satz2: Regelungsauftrag an die Satzung.
* @nicht-modelliert 20002128/p90/abs3/satz1: Form durch Bescheid und zuständiges Organ.
* @nicht-modelliert 20002128/p90/abs3/satz2: Inhalt des Bescheids.
* @nicht-modelliert 20002128/p90/abs3/satz3: Vermerk auf der Urkunde.
* @nicht-modelliert 20002128/p93a/abs1/satz1: Einrichtung des gemeinsamen Medizinstudiums Linz und Graz, Organisation.
* @nicht-modelliert 20002128/p93a/abs1/satz2: Regelungsauftrag an die Vereinbarung.
* @nicht-modelliert 20002128/p93a/abs1/satz3: Sinngemäße Anwendung von § 54e, Organisation.
* @nicht-modelliert 20002128/p93a/abs2: Ausnahme von § 124 Abs 5 für das Diplomstudium Humanmedizin in Graz, betrifft
  nur die Einrichtung der Studien.
* @nicht-modelliert 20002128/p93/abs1/z2/litb/satz2: Anhörung der Lehranstalt vor der Bevollmächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 90, 93, 93a UG | `antrag_nur_bei_zwingendem_bedarf`, `taxe_verfaellt_tabelle`, `nur_an_einer_universitaet`

namespace AustrianLawLean.UG.Nostrifizierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Antrag (§ 90 Abs 1 und 2) -/

/-- Stand des Antrags an einer anderen Universität oder Pädagogischen Hochschule. -/
inductive Anderswo where
  | keiner
  | anhaengig
  | zurueckgezogen
  /-- Rechtskräftig abgewiesen (VwGH Ro 2025/10/0032). -/
  | abgewiesen
  /-- Zurückgewiesen; vom VwGH nicht entschieden. -/
  | zurueckgewiesen
  deriving DecidableEq, Repr

/-- § 90 Abs 1 Satz 1 und Abs 2: Zulässigkeit des Antrags. `studiumEingerichtet`: das entsprechende Studium ist an der
    Universität oder Pädagogischen Hochschule eingerichtet. `anderswo` meint denselben Nostrifizierungsantrag (ein
    Antrag für ein anderes inländisches Studium zählt nicht). Die Satzung (Satz 2 des Abs 1) wird nicht geprüft.
    * @key 20002128/p90/abs1/satz1
    * @key 20002128/p90/abs2/satz1
    * @key 20002128/p90/abs2/satz2 -/
def antragZulaessig (zwingendErforderlich : Wertung) (studiumEingerichtet : Bool) (anderswo : Anderswo) : Wertung :=
  if !studiumEingerichtet then .nein
  else match anderswo with
    | .keiner => zwingendErforderlich
    | .zurueckgewiesen => if zwingendErforderlich = .nein then .nein else .offen
    | _ => .nein

/-! ## Entscheidung und Widerruf (§ 90 Abs 3 bis 5) -/

/-- § 90 Abs 3 Satz 4: Ist die Frist von drei Monaten ab Einlangen der vollständigen Unterlagen abgelaufen? Bis zum
    Monatstag `nein`, an einem freien Ende danach `offen` (ob § 33 Abs 2 AVG verschiebt), dann `ja`. Vor dem Einlangen
    `offen`.
    * @key 20002128/p90/abs3/satz4 -/
def entscheidungsfristAbgelaufen (einlangenVollstaendig tag : Datum) : Wertung :=
  if Datum.lt tag einlangenVollstaendig then .offen
  else Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (einlangenVollstaendig.plusMonate 3) tag)

/-- Ausgang der Prüfung der Gleichwertigkeit. -/
inductive Gleichwertigkeit where
  /-- Volle Gleichwertigkeit: die Nostrifizierung ist auszusprechen. -/
  | voll
  /-- § 90 Abs 4: grundsätzlich gleichwertig, nur einzelne Ergänzungen fehlen: Prüfungen oder Arbeit auftragen und als
      außerordentliche Studierende zulassen. -/
  | ergaenzungen
  /-- Nicht geregelt: keine grundsätzliche Gleichwertigkeit oder mehr als einzelne Ergänzungen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 90 Abs 4: welcher Weg, wenn die Gleichwertigkeit geprüft ist. `fehlendeErgaenzungen` sind nur einzelne
    (`einzelne`) oder mehr.
    * @key 20002128/p90/abs4/satz1
    * @key 20002128/p90/abs4/satz2 -/
def gleichwertigkeitsweg (voll grundsaetzlich einzelne : Bool) : Gleichwertigkeit :=
  if voll then .voll else if grundsaetzlich && einzelne then .ergaenzungen else .nichtGeregelt

/-- § 90 Abs 5: Widerruf, wenn die Nostrifizierung erschlichen wurde, „insbesondere“ durch gefälschte Zeugnisse. Andere
    Arten des Erschleichens bleiben nach dem Wortlaut offen.
    * @key 20002128/p90/abs5 -/
def widerrufPflicht (durchGefaelschteZeugnisse : Wertung) : Wertung :=
  if durchGefaelschteZeugnisse = .ja then .ja else .offen

/-! ## Taxe (§ 90 Abs 6) -/

/-- § 90 Abs 6 Satz 1: 150 Euro in Cent.
    * @key 20002128/p90/abs6/satz1 -/
def taxeCent : Nat := 15000

/-- § 90 Abs 6 Satz 2: Die Taxe ist im Voraus zu entrichten.
    * @key 20002128/p90/abs6/satz2 -/
def vorauszahlungErbracht (gezahltCent : Nat) : Bool := decide (taxeCent ≤ gezahltCent)

/-- Ende des Verfahrens. -/
inductive Ende where
  | stattgegeben
  | abgewiesen
  | zurueckgezogen
  /-- Zurückweisung; Satz 3 nennt sie nicht. -/
  | zurueckgewiesen
  deriving DecidableEq, Repr

/-- § 90 Abs 6 Satz 3: Die Taxe verfällt bei Abweisung und Zurückziehung; zu Stattgebung und Zurückweisung sagt Satz 3
    nichts (`offen`).
    * @key 20002128/p90/abs6/satz3 -/
def taxeVerfaellt : Ende → Wertung
  | .abgewiesen => .ja
  | .zurueckgezogen => .ja
  | .stattgegeben => .offen
  | .zurueckgewiesen => .offen

/-! ## Kirchliche theologische Lehranstalten (§ 93) -/

/-- Wer die Prüfung an der kirchlichen Lehranstalt abgenommen hat. -/
structure Pruefer where
  /-- Z 1: von der Lehranstalt namhaft gemacht. -/
  namhaftGemacht : Bool
  /-- Z 1 lit a: Lehrbefugnis für das betreffende Fach. -/
  lehrbefugnisFuerFach : Bool
  /-- Z 1 lit b: zur Abnahme der Ergänzungsprüfungen bevollmächtigt (für jeweils drei Jahre). -/
  bevollmaechtigtErgaenzung : Bool
  /-- Z 2 lit a: für ein Fach der Katholischen Theologie hiezu bestellte Universitätsprofessorin oder -professor. -/
  professorKatholischeTheologie : Bool
  /-- Z 2 lit b: sonst von einer Organisationseinheit für Katholische Theologie hiezu bevollmächtigt. -/
  sonstBevollmaechtigt : Bool
  deriving DecidableEq, Repr

/-- § 93 Abs 1 Z 1 bei Übertritt an eine theologische Organisationseinheit: Als Ergänzungsprüfung anzuerkennen, wenn die
    von der Lehranstalt namhaft gemachte Person die Lehrbefugnis für das Fach hat oder bevollmächtigt ist. Fehlt eine
    Voraussetzung, sagt Z 1 nichts (`offen`).
    * @key 20002128/p93/abs1/satz1
    * @key 20002128/p93/abs1/z1/satz1
    * @key 20002128/p93/abs1/z1/lita
    * @key 20002128/p93/abs1/z1/litb -/
def alsErgaenzungspruefung (uebertrittTheologie : Bool) (p : Pruefer) : Wertung :=
  if uebertrittTheologie && p.namhaftGemacht && (p.lehrbefugnisFuerFach || p.bevollmaechtigtErgaenzung) then .ja
  else .offen

/-- § 93 Abs 1 Z 2 bei Übertritt: Anzuerkennen, wenn die Prüfung vor einer Professorin, einem Professor oder einer
    bevollmächtigten Person abgelegt wurde; sonst sagt Z 2 nichts (`offen`).
    * @key 20002128/p93/abs1/z2/satz1
    * @key 20002128/p93/abs1/z2/lita
    * @key 20002128/p93/abs1/z2/litb/satz1 -/
def anzuerkennen (uebertrittTheologie : Bool) (p : Pruefer) : Wertung :=
  if uebertrittTheologie && (p.professorKatholischeTheologie || p.sonstBevollmaechtigt) then .ja else .offen

/-- § 93 Abs 1 Z 3 und Abs 2: Absolventinnen und Absolventen der Lehranstalt ist der Grad zu verleihen, wenn die
    Prüfungen anerkannt sind und die Arbeit von einer Professorin oder einem Professor positiv beurteilt oder von einer
    habilitierten Person an der Lehranstalt betreut und positiv beurteilt wurde. Eine Zulassung zum Studium ist nicht
    erforderlich. Fehlt eine Voraussetzung, sagt Z 3 nichts (`offen`).
    * @key 20002128/p93/abs1/z3
    * @key 20002128/p93/abs2 -/
def gradVerleihung (absolventLehranstalt pruefungenAnerkannt arbeitVonProfessorPositiv betreutVonHabilitiertemPositiv :
    Bool) : Wertung :=
  if absolventLehranstalt && pruefungenAnerkannt && (arbeitVonProfessorPositiv || betreutVonHabilitiertemPositiv) then .ja
  else .offen

/-! ## Sätze und Beispiele -/

/-- Befund: Ohne zwingenden Bedarf ist der Antrag nicht zulässig. -/
theorem antrag_nur_bei_zwingendem_bedarf (s : Bool) (a : Anderswo) : antragZulaessig .nein s a = .nein := by
  cases s <;> cases a <;> decide

/-- Befund: Wer anderswo anhängig, zurückgezogen oder abgewiesen hat, kann denselben Antrag nicht an einer weiteren
    Universität einbringen. -/
theorem nur_an_einer_universitaet (w : Wertung) (s : Bool) :
    antragZulaessig w s .anhaengig = .nein ∧ antragZulaessig w s .zurueckgezogen = .nein ∧
    antragZulaessig w s .abgewiesen = .nein := by
  cases w <;> cases s <;> decide

/-- Befund: Die Taxe und ihr Verfall. -/
theorem taxe_verfaellt_tabelle :
    taxeCent = 15000 ∧ taxeVerfaellt .abgewiesen = .ja ∧ taxeVerfaellt .zurueckgezogen = .ja ∧
    taxeVerfaellt .stattgegeben = .offen ∧ taxeVerfaellt .zurueckgewiesen = .offen := by
  decide

/-- Beispiele zum Antrag, zur Frist, zu Gleichwertigkeit, Widerruf und Vorauszahlung. -/
example :
    antragZulaessig .ja true .keiner = .ja ∧ antragZulaessig .offen true .keiner = .offen ∧
    antragZulaessig .ja false .keiner = .nein ∧ antragZulaessig .ja true .zurueckgewiesen = .offen ∧
    antragZulaessig .nein true .zurueckgewiesen = .nein ∧ gleichwertigkeitsweg true false false = .voll ∧
    gleichwertigkeitsweg false true true = .ergaenzungen ∧ gleichwertigkeitsweg false true false = .nichtGeregelt ∧
    gleichwertigkeitsweg false false true = .nichtGeregelt ∧ widerrufPflicht .ja = .ja ∧ widerrufPflicht .nein = .offen ∧
    widerrufPflicht .offen = .offen ∧ vorauszahlungErbracht 15000 = true ∧ vorauszahlungErbracht 14999 = false := by
  decide

/-- Beispiele zur Entscheidungsfrist: drei Monate ab den vollständigen Unterlagen. -/
example :
    entscheidungsfristAbgelaufen ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .nein ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = .offen ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 13⟩ ⟨2027, 4, 13⟩ = .nein ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 3⟩ ⟨2027, 4, 3⟩ = .nein ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 3⟩ ⟨2027, 4, 5⟩ = .offen ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 3⟩ ⟨2027, 4, 6⟩ = .ja := by
  decide +kernel

/-- Beispiele zu den theologischen Lehranstalten. -/
example :
    alsErgaenzungspruefung true ⟨true, true, false, false, false⟩ = .ja ∧
    alsErgaenzungspruefung true ⟨true, false, true, false, false⟩ = .ja ∧
    alsErgaenzungspruefung true ⟨false, true, true, false, false⟩ = .offen ∧
    alsErgaenzungspruefung true ⟨true, false, false, true, true⟩ = .offen ∧
    alsErgaenzungspruefung false ⟨true, true, true, true, true⟩ = .offen ∧
    anzuerkennen true ⟨false, false, false, true, false⟩ = .ja ∧ anzuerkennen true ⟨false, false, false, false, true⟩ = .ja ∧
    anzuerkennen true ⟨true, true, true, false, false⟩ = .offen ∧ anzuerkennen false ⟨true, true, true, true, true⟩ = .offen ∧
    gradVerleihung true true true false = .ja ∧ gradVerleihung true true false true = .ja ∧
    gradVerleihung true true false false = .offen ∧ gradVerleihung true false true true = .offen ∧
    gradVerleihung false true true true = .offen := by
  decide

/-- Randbeispiel: am Tag des Einlangens ist die Frist nicht abgelaufen. -/
example : entscheidungsfristAbgelaufen ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = .nein := by
  decide +kernel

end AustrianLawLean.UG.Nostrifizierung
