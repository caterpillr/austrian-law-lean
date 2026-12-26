import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Zahlungsfolgen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgabenerklärungen: wer, wie, bis wann (§§ 133 bis 137 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 133 (`NOR40246293`)
seit 20. Juli 2022, § 134 (`NOR40263545`) seit 20. Juli 2024, § 134a (`NOR40258397`) seit 1. Jänner 2024, § 135
(`NOR40043933`), § 136 (`NOR40034351`), § 137 (`NOR12056397`). Vorfassung (historisch): § 134 (`NOR40254849`).

Ab wann was gilt (§ 323 BAO): § 134a ist erstmals auf Erklärungen für Veranlagungszeiträume anzuwenden, die nach dem
31. Dezember 2022 enden (Abs 77 und 82). § 134 Abs 2 in der heutigen Fassung gilt seit dem Tag nach der Kundmachung des
BGBl. I Nr. 113/2024 (Abs 83); die Vorfassung sagte ‚nicht stattgegeben‘ statt ‚abgewiesen‘, die Nachfrist von
mindestens einer Woche gab es auch damals.

Zitate:
* **§ 133 Abs 1 Satz 1 BAO:** „Die Abgabenvorschriften bestimmen, wer zur Einreichung einer Abgabenerklärung verpflichtet ist.“
* **§ 133 Abs 1 Satz 2 BAO:** „Zur Einreichung ist ferner verpflichtet, wer hiezu von der Abgabenbehörde aufgefordert wird.“
* **§ 133 Abs 1 Satz 3 BAO:** „Die Aufforderung kann auch durch Zusendung von Vordrucken der Abgabenerklärungen erfolgen.“
* **§ 133 Abs 2 Satz 1 BAO:** „Sind amtliche Vordrucke für Abgabenerklärungen aufgelegt, so sind die Abgabenerklärungen unter Verwendung dieser Vordrucke abzugeben.“
* **§ 133 Abs 2 Satz 2 BAO:** „Soweit Abgabenerklärungen, für die die Einreichung im Wege automationsunterstützter Datenübertragung oder in jeder anderen technisch möglichen Weise zugelassen ist, in einer solchen Weise eingereicht werden, entfällt die Verpflichtung zur Verwendung der amtlichen Vordrucke.“
* **§ 133 Abs 2 Satz 3 BAO:** „Die Versicherungsnummer (§ 30c Abs. 1 Z 1 ASVG), die Firmenbuchnummer (§ 30 Firmenbuchgesetz) und die Melderegisterzahl (§ 16 Meldegesetz 1991), sofern diese bekannt ist, sind anzugeben, wenn dies für die Abgabenerklärungen vorgesehen ist.“
* **§ 134 Abs 1 Satz 1 BAO:** „Die Abgabenerklärungen für die Einkommensteuer, die Körperschaftsteuer, die Umsatzsteuer sowie für die Feststellung der Einkünfte (§ 188) sind bis zum Ende des Monates April jeden Folgejahres einzureichen.“
* **§ 134 Abs 1 Satz 2 BAO:** „Diese Abgabenerklärungen sind bis Ende des Monates Juni einzureichen, wenn die Übermittlung elektronisch erfolgt.“
* **§ 134 Abs 1 Satz 3 BAO:** „Der Bundesminister für Finanzen kann diese Fristen bei Vorliegen außergewöhnlicher Umstände, die eine längere Frist rechtfertigen, mit Verordnung erstrecken.“
* **§ 134 Abs 2 Satz 1 BAO:** „Die Abgabenbehörde kann im Einzelfall auf begründeten Antrag die in Abgabenvorschriften bestimmte Frist zur Einreichung einer Abgabenerklärung verlängern.“
* **§ 134 Abs 2 Satz 2 BAO:** „Wird ein Antrag auf Verlängerung der Frist zur Einreichung der Abgabenerklärung abgewiesen, so ist für die Einreichung der Abgabenerklärung eine Nachfrist von mindestens einer Woche zu setzen.“
* **§ 134a Abs 1 Satz 1 BAO:** „Abgabenerklärungen im Sinne des § 134 Abs. 1 sowie Jahresabgabenerklärungen für die Kraftfahrzeugsteuer, die Elektrizitätsabgabe, die Erdgasabgabe und die Kohleabgabe von Abgabepflichtigen, die einen berufsmäßigen Parteienvertreter mit aufrechter Vertretungsvollmacht mit der Einreichung von Abgabenerklärungen beauftragt haben, können im Rahmen einer automationsunterstützten Quotenregelung spätestens bis zum 31. März des auf den Veranlagungszeitraum zweitfolgenden Kalenderjahres eingereicht werden.“
* **§ 134a Abs 1 Satz 2 BAO:** „An die Stelle eines berufsmäßigen Parteienvertreters kann auch ein berechtigter Revisionsverband gemäß § 19 des Genossenschaftsrevisionsgesetzes 1997 – GenRevG 1997, BGBl. I Nr. 127/1997, treten.“
* **§ 134a Abs 1 Satz 3 BAO:** „Wird diese Frist in Anspruch genommen, sind § 134 und § 135 nicht anzuwenden.“
* **§ 134a Abs 2 BAO:** „Abs. 1 ist auf Einkommensteuererklärungen, mit denen ausschließlich Einkünfte im Sinne des § 2 Abs. 3 Z 4 EStG 1988 erklärt werden, für die die Einkommensteuer durch Abzug vom Arbeitslohn (Lohnsteuer) erhoben wurde oder zu erheben gewesen wäre, nicht anzuwenden.“
* **§ 134a Abs 3 Satz 1 BAO:** „Die Frist bis zum 31. März des auf den Veranlagungszeitraum zweitfolgenden Kalenderjahres kann vom zuständigen Finanzamt einheitlich für alle bei diesem von einem berufsmäßigen Parteienvertreter oder berechtigten Revisionsverband im Rahmen der automationsunterstützten Quotenregelung noch einzureichenden Abgabenerklärungen bis zum 30. Juni des auf den Veranlagungszeitraum zweitfolgenden Kalenderjahres verlängert werden.“
* **§ 134a Abs 3 Satz 2 BAO:** „In diesem Fall sind § 134 und § 135 nicht anzuwenden.“
* **§ 134a Abs 4 BAO:** „Der Bundesminister für Finanzen kann die in Abs. 1 und Abs. 3 genannten Fristen bei Vorliegen außergewöhnlicher Umstände, die eine längere Frist rechtfertigen, mit Verordnung erstrecken.“
* **§ 134a Abs 5 Satz 1 BAO:** „Der Bundesminister für Finanzen hat mit Verordnung festzulegen:“
* **§ 134a Abs 5 Z 1 BAO:** „wer als berufsmäßiger Parteienvertreter im Sinne des Abs. 1 gilt,“
* **§ 134a Abs 5 Z 2 BAO:** „die elektronische Anmeldung von Steuernummern zur Quotenregelung und die Abmeldung von Steuernummern von der Quotenregelung,“
* **§ 134a Abs 5 Z 3 BAO:** „die prozentuelle Einreichung der Abgabenerklärungen zu bestimmten Abgabeterminen vor Ablauf der in Abs. 1 festgelegten Frist,“
* **§ 134a Abs 5 Z 4 BAO:** „die anlassbezogene Abberufung von Abgabenerklärungen im Rahmen der Quotenregelung und“
* **§ 134a Abs 5 Z 5 BAO:** „geeignete Maßnahmen bei Nichteinhaltung der Abgabetermine im Rahmen der Quotenregelung durch den berufsmäßigen Parteienvertreter oder berechtigten Revisionsverband.“
* **§ 136 BAO:** „Wenn in Abgabenerklärungen Wertangaben zu machen sind und der angegebene Wert vom Regelfall (Nennwert, Kurswert, Anschaffungs- oder Herstellungskosten) abweicht, hat der Abgabepflichtige auf Verlangen der Abgabenbehörde die Tatsachen anzuführen, die für den in der Abgabenerklärung ausgewiesenen Wert maßgebend waren.“
* **§ 137 Satz 1 BAO:** „Abgabepflichtige, die gemäß §§ 124 oder 125 zur Führung von Büchern verpflichtet sind oder Bücher ohne gesetzliche Verpflichtung führen, haben, sofern die Abgabenvorschriften nicht anderes bestimmen, auf Verlangen eine Abschrift der Vermögensübersicht (Jahresabschluß, Bilanz) und der Gewinn- und Verlustrechnung einzureichen.“
* **§ 137 Satz 2 BAO:** „Liegen Jahresberichte (Geschäftsberichte) oder Treuhandberichte (Wirtschaftsprüfungsberichte) vor, so sind auch diese auf Verlangen einzureichen.“
* **§ 135 Satz 2 BAO:** „Dies gilt sinngemäß, wenn nach den Abgabenvorschriften die Selbstberechnung einer Abgabe einem abgabenrechtlich Haftungspflichtigen obliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026: `ris.py judikatur "BAO §134" --gericht Vwgh` (30 Treffer, die ersten zehn gelesen; die
übrigen 20 und andere Gerichte nicht gelesen).
* **VwGH 2010/17/0053** (ECLI:AT:VWGH:2010:2010170053.X03): »kann sie mit der Zulässigkeit der Einreichung der Abgabenerklärung bis zu dem von ihr vorgeschlagenen Endtermin rechnen« — wer innerhalb der offenen Frist um Verlängerung ansuchte und noch keine Erledigung hat (`Antrag134.unerledigt`).
* **VwGH 2006/15/0308** (ECLI:AT:VWGH:2007:2006150308.X02): »Die Verlängerung einer Frist setzt einen vor deren Ablauf gestellten Antrag voraus« — ein später Antrag verlängert von selbst nichts; eine dennoch bewilligte Verlängerung wirkt nach ECLI:AT:VWGH:2007:2006150308.X06 trotzdem.
* **VwGH 2006/15/0092** (ECLI:AT:VWGH:2010:2006150092.X01): »Erlaßmäßige Zufristungen führen zu keiner Änderung der gesetzlichen Erklärungsfrist« (zur Fassung 1972). Eine Verordnung nach § 134 Abs 1 Satz 3 ist im Modell Eingabe.
* **VwGH 2010/17/0053** (ECLI:AT:VWGH:2010:2010170053.X02): »besteht generell für alle Abgabenerklärungsfristen« zu § 134 Abs 2.

## Spannungen

**Wortlautfragen:**
* § 134a Abs 1 Satz 3 nimmt § 134 und § 135 aus, ‚wird diese Frist in Anspruch genommen‘. Ob das auch gilt, wenn die
  Frist der Quote versäumt wird, sagt der Satz nicht. Die Funktion für den Zuschlag gibt dann ‚offen‘.
* § 134 Abs 2 verlangt die Nachfrist, wenn der Antrag ‚abgewiesen‘ wird. Ob eine nur teilweise Bewilligung eine
  Abweisung ist, sagt der Text nicht.

## Befunde

* **Papier bis Ende April, elektronisch bis Ende Juni des Folgejahres (`bao_erklaerungsfrist_grenzfaelle`):** Fällt das
  Ende auf einen freien Tag, endet die Frist am nächsten Werktag (§ 108 Abs 3).
* **Mit Vertreter in der Quote bis 31. März des zweitfolgenden Jahres, mit Verlängerung durch das Finanzamt bis 30. Juni
  (`bao_quotenfrist_grenzfaelle`, `bao_quote_ab_2023`).**
* **Nach einer Abweisung muss eine Nachfrist von mindestens einer Woche gesetzt werden; ohne ausreichende Nachfrist gibt
  das Modell kein Fristende an (`bao_nachfrist_grenzfaelle`).**

## Annahmen

* Der Veranlagungszeitraum ist das Kalenderjahr. Freie Tage liefert der Kalender des Aufrufers.
* Die Nachfrist zählt ab Bekanntgabe der Abweisung (§ 109 BAO); von wann die Woche zu rechnen ist, sagt § 134 Abs 2 nicht.
* Die Fristen nach § 134 und § 134a sind Einreichungsfristen; die Verschiebung nach § 108 Abs 3 gilt für ihr Ende. Als Tag
  der Einreichung wird der Tag eingegeben, der zählt (bei der Post die Aufgabe, § 108 Abs 4 BAO, `BAO.Fristen`).
* Die Frühjahr-2020-Unterbrechung des § 323c Abs 1 BAO betrifft nur Fristen im Rechtsmittelverfahren, nicht die
  Fristen dieses Moduls.

## Nicht modelliert

* Welche Abgabenvorschrift eine Erklärung verlangt, Verordnungen zur Erstreckung (nur ihr neues Ende ist Eingabe), die
  Quotenverordnung (Anmeldung, Abrufe, Teilquoten) und die Vordrucke.

@nicht-modelliert p134a/abs5/satz1: Verordnungsauftrag an den Bundesminister für Finanzen.
@nicht-modelliert p134a/abs5/z1: Gegenstand der Verordnung.
@nicht-modelliert p134a/abs5/z2: Gegenstand der Verordnung.
@nicht-modelliert p134a/abs5/z3: Gegenstand der Verordnung.
@nicht-modelliert p134a/abs5/z4: Gegenstand der Verordnung.
@nicht-modelliert p134a/abs5/z5: Gegenstand der Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133 bis 137, 135 Satz 2 BAO | `bao_erklaerungsfrist_grenzfaelle`, `bao_quotenfrist_grenzfaelle`, `bao_nachfrist_grenzfaelle`, `bao_zuschlag_nach_frist`

namespace AustrianLawLean.BAO.Erklaerung133

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr verschiebe maxVerschiebung)
open AustrianLawLean.BAO.Fristen (fristEnde)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BAO.Zahlungsfolgen (Ebene Rahmen zuschlag)

/-! ## Wer muss eine Erklärung abgeben, in welcher Form (§ 133) -/

/-- § 133 Abs 1: Pflicht zur Einreichung: nach der Abgabenvorschrift, nach Aufforderung der Behörde, auch durch
    Zusendung von Vordrucken.
    @key p133/abs1/satz1
    @key p133/abs1/satz2
    @key p133/abs1/satz3 -/
def bao_erklaerungspflicht (nachAbgabenvorschrift aufgefordert vordruckZugesandt : Bool) : Bool :=
  nachAbgabenvorschrift || aufgefordert || vordruckZugesandt

theorem bao_erklaerungspflicht_quellen :
    bao_erklaerungspflicht true false false = true ∧ bao_erklaerungspflicht false true false = true ∧
    bao_erklaerungspflicht false false true = true ∧ bao_erklaerungspflicht false false false = false := by decide

/-- § 133 Abs 2 Satz 1 und 2: Ist die Form gewahrt? Sind amtliche Vordrucke aufgelegt, müssen sie verwendet werden,
    außer die Erklärung wird auf einem dafür zugelassenen elektronischen oder sonstigen Weg eingereicht.
    @key p133/abs2/satz1
    @key p133/abs2/satz2 -/
def bao_formGewahrt (vordruckAufgelegt vordruckVerwendet aufZugelassenemWegEingereicht : Bool) : Bool :=
  !vordruckAufgelegt || vordruckVerwendet || aufZugelassenemWegEingereicht

theorem bao_form_beispiele :
    bao_formGewahrt true false false = false ∧ bao_formGewahrt true true false = true ∧
    bao_formGewahrt true false true = true ∧ bao_formGewahrt false false false = true := by decide

/-- Angaben nach § 133 Abs 2 Satz 3. -/
inductive Angabe133 where
  | versicherungsnummer | firmenbuchnummer | melderegisterzahl
  deriving DecidableEq, Repr

/-- § 133 Abs 2 Satz 3: Welche Kennzahlen anzugeben sind, wenn die Erklärung sie vorsieht; die Melderegisterzahl nur,
    wenn sie bekannt ist.
    @key p133/abs2/satz3 -/
def bao_angaben133 (vorgesehen melderegisterzahlBekannt : Bool) : List Angabe133 :=
  if vorgesehen then
    [.versicherungsnummer, .firmenbuchnummer] ++ (if melderegisterzahlBekannt then [.melderegisterzahl] else [])
  else []

theorem bao_angaben133_beispiele :
    bao_angaben133 true true = [.versicherungsnummer, .firmenbuchnummer, .melderegisterzahl] ∧
    bao_angaben133 true false = [.versicherungsnummer, .firmenbuchnummer] ∧ bao_angaben133 false true = [] := by
  decide

/-! ## Die Frist (§ 134 Abs 1) -/

/-- Art der Erklärung. -/
inductive Erklaerungsart where
  | einkommensteuer | koerperschaftsteuer | umsatzsteuer | feststellung188
  /-- Jede andere Erklärung: ihre Frist steht in der jeweiligen Abgabenvorschrift. -/
  | andere
  deriving DecidableEq, Repr

/-- Spätester Tag von zwei. -/
def bao_spaeter (a b : Tag) : Tag := if a ≤ b then b else a

/-- § 134 Abs 1: letzter Tag der Einreichung für den Veranlagungszeitraum `jahr`: Ende April des Folgejahres, bei
    elektronischer Übermittlung Ende Juni, nach § 108 Abs 3 verschoben; eine Verordnung kann nur verlängern.
    `none`: Die Frist steht nicht in § 134.
    @key p134/abs1/satz1
    @key p134/abs1/satz2
    @key p134/abs1/satz3 -/
def bao_erklaerungsfrist (k : Kalender) (art : Erklaerungsart) (jahr : Nat) (elektronisch : Bool)
    (verordnungBis : Option Tag) : Option Tag :=
  if art == .andere then none else
    let regel := verschiebe k maxVerschiebung (tagNr (jahr + 1) (if elektronisch then 6 else 4) 30)
    match verordnungBis with
    | none => some regel
    | some v => some (bao_spaeter regel v)

/-- Für 2026: Papier bis Freitag 30. April 2027, elektronisch bis Mittwoch 30. Juni 2027. Für 2027 wäre der
    30. April 2028 ein Sonntag, der 1. Mai ein Feiertag, daher Dienstag 2. Mai 2028 (mit diesem freien Tag im Kalender).
    Eine Verordnung mit früherem Ende verkürzt nichts. -/
theorem bao_erklaerungsfrist_grenzfaelle :
    bao_erklaerungsfrist kalender2026 .einkommensteuer 2026 false none = some (tagNr 2027 4 30) ∧
    bao_erklaerungsfrist kalender2026 .umsatzsteuer 2026 true none = some (tagNr 2027 6 30) ∧
    bao_erklaerungsfrist { freieTage := [tagNr 2028 5 1] } .koerperschaftsteuer 2027 false none =
      some (tagNr 2028 5 2) ∧
    bao_erklaerungsfrist kalender2026 .feststellung188 2026 false (some (tagNr 2027 5 31)) = some (tagNr 2027 5 31) ∧
    bao_erklaerungsfrist kalender2026 .feststellung188 2026 false (some (tagNr 2027 4 1)) = some (tagNr 2027 4 30) ∧
    bao_erklaerungsfrist kalender2026 .andere 2026 true none = none := by decide

/-! ## Verlängerung auf Antrag, Nachfrist (§ 134 Abs 2) -/

/-- Was die Behörde mit dem begründeten Antrag auf Verlängerung getan hat. -/
inductive Antrag134 where
  /-- Kein Antrag. -/
  | keiner
  /-- Verlängert bis zu diesem Tag. -/
  | bewilligtBis (bis_ : Tag)
  /-- Nur teilweise verlängert, bis zu diesem Tag. -/
  | teilweiseBis (bis_ : Tag)
  /-- Abgewiesen, bekanntgegeben am `bekannt`; `nachfrist` ist das Ende der gesetzten Nachfrist. -/
  | abgewiesen (bekannt : Datum) (nachfrist : Option Tag)
  /-- Noch nicht erledigt: am `gestellt` beantragt, vorgeschlagenes Ende `vorgeschlagen`. -/
  | unerledigt (gestellt vorgeschlagen : Tag)
  deriving Repr

/-- § 134 Abs 2 Satz 2: Muss eine Nachfrist gesetzt werden?
    @key p134/abs2/satz2 -/
def bao_nachfristPflicht : Antrag134 → Wertung
  | .abgewiesen .. => .ja
  | .teilweiseBis .. => .offen
  | _ => .nein

/-- § 134 Abs 2: Reicht die gesetzte Nachfrist? Mindestens eine Woche ab Bekanntgabe der Abweisung.
    @key p134/abs2/satz2 -/
def bao_nachfristGenuegt (k : Kalender) (bekannt : Datum) (nachfrist : Tag) : Bool :=
  decide (fristEnde k (.wochen 1) bekannt ≤ nachfrist)

/-- § 134 Abs 2: das Fristende nach dem Antrag. `none`: Die Abweisung setzte keine oder eine zu kurze Nachfrist, dann
    sagt der Text nicht, wann die Frist endet. Ein innerhalb der offenen Frist gestellter, noch unerledigter Antrag
    trägt bis zum vorgeschlagenen Ende (VwGH 2010/17/0053); ein verspäteter Antrag trägt nichts.
    @key p134/abs2/satz1 -/
def bao_fristNachAntrag (k : Kalender) (regel : Tag) : Antrag134 → Option Tag
  | .keiner => some regel
  | .bewilligtBis b => some (bao_spaeter regel b)
  | .teilweiseBis b => some (bao_spaeter regel b)
  | .unerledigt gestellt vorgeschlagen =>
    some (if gestellt ≤ regel then bao_spaeter regel vorgeschlagen else regel)
  | .abgewiesen bekannt n =>
    match n with
    | none => none
    | some t => if bao_nachfristGenuegt k bekannt t then some (bao_spaeter regel t) else none

/-- Abweisung bekanntgegeben Montag 3. Mai 2027: Eine Woche endet Montag 10. Mai. Eine Nachfrist bis 10. Mai genügt, bis
    9. Mai nicht. Eine Bewilligung verlängert, verkürzt aber nicht. -/
theorem bao_nachfrist_grenzfaelle :
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 5, 3⟩ (some (tagNr 2027 5 10))) =
      some (tagNr 2027 5 10) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 5, 3⟩ (some (tagNr 2027 5 9))) = none ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.abgewiesen ⟨2027, 5, 3⟩ none) = none ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.bewilligtBis (tagNr 2027 6 1)) = some (tagNr 2027 6 1) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.bewilligtBis (tagNr 2027 4 1)) = some (tagNr 2027 4 30) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) (.teilweiseBis (tagNr 2027 5 15)) = some (tagNr 2027 5 15) ∧
    bao_fristNachAntrag kalender2026 (tagNr 2027 4 30) .keiner = some (tagNr 2027 4 30) ∧
    bao_nachfristPflicht (.abgewiesen ⟨2027, 5, 3⟩ none) = .ja ∧ bao_nachfristPflicht (.bewilligtBis 0) = .nein ∧
    bao_nachfristPflicht (.teilweiseBis 0) = .offen ∧ bao_nachfristPflicht .keiner = .nein ∧
    bao_nachfristPflicht (.unerledigt 0 1) = .nein := by decide

/-- Unerledigter Antrag: innerhalb der Frist (letzter Tag zählt) bis zum vorgeschlagenen Ende, einen Tag später nichts
    (VwGH 2010/17/0053 und 2006/15/0308). -/
theorem bao_unerledigt_grenzfaelle :
    bao_fristNachAntrag kalender2026 100 (.unerledigt 100 130) = some 130 ∧
    bao_fristNachAntrag kalender2026 100 (.unerledigt 101 130) = some 100 ∧
    bao_fristNachAntrag kalender2026 100 (.unerledigt 50 80) = some 100 := by decide

/-! ## Quotenregelung (§ 134a) -/

/-- Erklärungen, die in die Quote können. -/
inductive Quotenerklaerung where
  | einkommensteuer | koerperschaftsteuer | umsatzsteuer | feststellung188
  | kraftfahrzeugsteuer | elektrizitaetsabgabe | erdgasabgabe | kohleabgabe
  deriving DecidableEq, Repr

/-- Die Angaben zur Quotenregelung. -/
structure Quote where
  /-- Die Erklärung. -/
  art : Quotenerklaerung
  /-- Veranlagungsjahr. -/
  jahr : Nat
  /-- Ein berufsmäßiger Parteienvertreter oder berechtigter Revisionsverband mit aufrechter Vollmacht ist mit der
      Einreichung beauftragt. -/
  vertreterBeauftragt : Bool
  /-- Die Steuernummer ist zur Quote angemeldet. -/
  angemeldet : Bool
  /-- Die Erklärung wurde aus der Quote abberufen. -/
  abberufen : Bool
  /-- Einkommensteuererklärung, mit der ausschließlich lohnsteuerpflichtige Einkünfte aus nichtselbständiger Arbeit
      erklärt werden. -/
  nurLohnsteuereinkuenfte : Bool
  /-- Das Finanzamt hat einheitlich bis 30. Juni verlängert. -/
  verlaengert : Bool
  deriving Repr

/-- § 134a Abs 1 und 2: Steht die Quote offen? Ab Veranlagungszeiträumen, die nach dem 31. Dezember 2022 enden
    (§ 323 Abs 77 und 82); nicht für reine Lohnsteuerfälle.
    @key p134a/abs1/satz1
    @key p134a/abs1/satz2
    @key p134a/abs2 -/
def bao_quoteOffen (q : Quote) : Bool :=
  decide (2023 ≤ q.jahr) && q.vertreterBeauftragt && q.angemeldet && !q.abberufen &&
    !(q.art == .einkommensteuer && q.nurLohnsteuereinkuenfte)

/-- § 134a Abs 1 und 3, mit Verordnung nach Abs 4: letzter Tag in der Quote: 31. März, mit einheitlicher Verlängerung
    30. Juni des zweitfolgenden Jahres; eine Verordnung kann nur verlängern. `none`: keine Quote.
    @key p134a/abs1/satz1
    @key p134a/abs3/satz1
    @key p134a/abs4 -/
def bao_quotenfrist (k : Kalender) (q : Quote) (verordnungBis : Option Tag) : Option Tag :=
  if bao_quoteOffen q then
    let regel := verschiebe k maxVerschiebung
      (if q.verlaengert then tagNr (q.jahr + 2) 6 30 else tagNr (q.jahr + 2) 3 31)
    match verordnungBis with
    | none => some regel
    | some v => some (bao_spaeter regel v)
  else none

/-- Muster: Einkommensteuer 2025, vertreten, angemeldet. -/
def bao_quoteMuster : Quote :=
  { art := .einkommensteuer, jahr := 2025, vertreterBeauftragt := true, angemeldet := true, abberufen := false,
    nurLohnsteuereinkuenfte := false, verlaengert := false }

/-- Für 2025 bis Mittwoch 31. März 2027, mit Verlängerung bis Mittwoch 30. Juni 2027. -/
theorem bao_quotenfrist_grenzfaelle :
    bao_quotenfrist kalender2026 bao_quoteMuster none = some (tagNr 2027 3 31) ∧
    bao_quotenfrist kalender2026 { bao_quoteMuster with verlaengert := true } none = some (tagNr 2027 6 30) ∧
    bao_quotenfrist kalender2026 bao_quoteMuster (some (tagNr 2027 9 30)) = some (tagNr 2027 9 30) ∧
    bao_quotenfrist kalender2026 bao_quoteMuster (some (tagNr 2027 1 31)) = some (tagNr 2027 3 31) := by decide

/-- Die Quote gibt es erst ab 2023, nur mit Vertreter und Anmeldung, nicht nach Abberufung und nicht für reine
    Lohnsteuerfälle; bei anderen Steuern schadet der Lohnsteuerschalter nicht. -/
theorem bao_quote_ab_2023 :
    bao_quoteOffen { bao_quoteMuster with jahr := 2022 } = false ∧
    bao_quoteOffen { bao_quoteMuster with jahr := 2023 } = true ∧
    bao_quoteOffen { bao_quoteMuster with vertreterBeauftragt := false } = false ∧
    bao_quoteOffen { bao_quoteMuster with angemeldet := false } = false ∧
    bao_quoteOffen { bao_quoteMuster with abberufen := true } = false ∧
    bao_quoteOffen { bao_quoteMuster with nurLohnsteuereinkuenfte := true } = false ∧
    bao_quoteOffen { bao_quoteMuster with art := .umsatzsteuer, nurLohnsteuereinkuenfte := true } = true := by decide

/-! ## Verspätung und Zuschlag (§§ 134 bis 135) -/

/-- Stand der Einreichung am Stichtag. -/
inductive Einreichung where
  | rechtzeitig | fristLaeuft | verspaetet
  deriving DecidableEq, Repr

/-- § 135 Satz 1: Wurde die Frist gewahrt? -/
def bao_einreichung (ende : Tag) (eingereicht : Option Tag) (stichtag : Tag) : Einreichung :=
  match eingereicht with
  | some t => if t ≤ ende then .rechtzeitig else .verspaetet
  | none => if stichtag ≤ ende then .fristLaeuft else .verspaetet

theorem bao_einreichung_grenzfaelle :
    bao_einreichung 100 (some 100) 200 = .rechtzeitig ∧ bao_einreichung 100 (some 101) 200 = .verspaetet ∧
    bao_einreichung 100 none 100 = .fristLaeuft ∧ bao_einreichung 100 none 101 = .verspaetet := by decide

/-- § 134a Abs 1 Satz 3 und Abs 3 Satz 2: Wird die Quotenfrist in Anspruch genommen, ist § 135 nicht anzuwenden.
    Ob das auch gilt, wenn die Quotenfrist versäumt wird, sagt der Text nicht (`none`).
    @key p134a/abs1/satz3
    @key p134a/abs3/satz2 -/
def bao_zuschlagBeiQuote (inQuote : Einreichung) : Option Bool :=
  match inQuote with
  | .rechtzeitig => some false
  | .fristLaeuft => some false
  | .verspaetet => none

theorem bao_quote_ohne_zuschlag :
    bao_zuschlagBeiQuote .rechtzeitig = some false ∧ bao_zuschlagBeiQuote .fristLaeuft = some false ∧
    bao_zuschlagBeiQuote .verspaetet = none := by decide

/-- § 135 Satz 1 und 3 nach einer Frist des § 134: der Rahmen des Zuschlags aus `BAO.Zahlungsfolgen`, verspätet nach
    dem Fristende. -/
def bao_zuschlagNachFrist (ende : Tag) (eingereicht : Option Tag) (stichtag : Tag) (entschuldbar : Option Bool)
    (abgabeCent : Nat) : Rahmen :=
  zuschlag .bund (bao_einreichung ende eingereicht stichtag == .verspaetet) entschuldbar abgabeCent

/-- Ein Tag zu spät, nicht entschuldbar, 1 000 Euro Abgabe: Ermessen bis 100 Euro; am letzten Tag keiner. -/
theorem bao_zuschlag_nach_frist :
    bao_zuschlagNachFrist 100 (some 101) 200 (some false) 100000 = .ermessen 100000 ∧
    bao_zuschlagNachFrist 100 (some 100) 200 (some false) 100000 = .ausgeschlossen ∧
    bao_zuschlagNachFrist 100 (some 101) 200 (some true) 100000 = .ausgeschlossen := by decide

/-- Wer nach der Abgabenvorschrift selbst berechnet. -/
inductive Berechner where
  | abgabepflichtiger | haftungspflichtiger
  deriving DecidableEq, Repr

/-- § 135 Satz 1 Halbsatz 2 und Satz 2: Bemessung des Zuschlags: solange die Selbstberechnung ohne Festsetzung gegeben
    ist, der selbst berechnete Betrag, sonst der festgesetzte; das gilt auch, wenn ein Haftungspflichtiger selbst
    berechnet.
    @key p135/t1/satz2 -/
def bao_zuschlagsBasis (_wer : Berechner) (selbstberechnungOhneFestsetzung : Bool)
    (selbstBerechnet festgesetzt : Option Nat) : Option Nat :=
  if selbstberechnungOhneFestsetzung then selbstBerechnet else festgesetzt

/-- Für Haftungspflichtige gilt dieselbe Basis wie für Abgabepflichtige. -/
theorem bao_basis_haftungspflichtiger (s : Bool) (b f : Option Nat) :
    bao_zuschlagsBasis .haftungspflichtiger s b f = bao_zuschlagsBasis .abgabepflichtiger s b f ∧
    bao_zuschlagsBasis .haftungspflichtiger true b f = b ∧ bao_zuschlagsBasis .haftungspflichtiger false b f = f := by
  refine ⟨rfl, rfl, rfl⟩

/-! ## Wertangaben und Abschlüsse (§§ 136, 137) -/

/-- § 136: Sind die Tatsachen für den ausgewiesenen Wert anzugeben? Wertangaben, Abweichung vom Regelfall und Verlangen
    der Behörde.
    @key p136/t1 -/
def bao_wertbegruendung (wertangabeNoetig weichtVomRegelfallAb verlangt : Bool) : Bool :=
  wertangabeNoetig && weichtVomRegelfallAb && verlangt

theorem bao_wert_beispiele :
    bao_wertbegruendung true true true = true ∧ bao_wertbegruendung false true true = false ∧
    bao_wertbegruendung true false true = false ∧ bao_wertbegruendung true true false = false := by decide

/-- Unterlagen nach § 137. -/
inductive Unterlage137 where
  | vermoegensuebersicht | gewinnUndVerlustrechnung | jahresbericht | treuhandbericht
  deriving DecidableEq, Repr

/-- § 137: Was auf Verlangen einzureichen ist: Bilanz und Gewinn- und Verlustrechnung, dazu vorhandene Jahres- und
    Treuhandberichte; nur von Buchführungspflichtigen (§§ 124, 125) oder freiwillig Buchführenden und nur, wenn die
    Abgabenvorschriften nichts anderes bestimmen.
    @key p137/t1/satz1
    @key p137/t1/satz2 -/
def bao_unterlagen137 (buchfuehrungspflichtig freiwilligeBuecher anderesBestimmt verlangt jahresbericht
    treuhandbericht : Bool) : List Unterlage137 :=
  if (buchfuehrungspflichtig || freiwilligeBuecher) && !anderesBestimmt && verlangt then
    [.vermoegensuebersicht, .gewinnUndVerlustrechnung] ++ (if jahresbericht then [.jahresbericht] else []) ++
      (if treuhandbericht then [.treuhandbericht] else [])
  else []

theorem bao_unterlagen137_beispiele :
    bao_unterlagen137 true false false true false false = [.vermoegensuebersicht, .gewinnUndVerlustrechnung] ∧
    bao_unterlagen137 false true false true true true =
      [.vermoegensuebersicht, .gewinnUndVerlustrechnung, .jahresbericht, .treuhandbericht] ∧
    bao_unterlagen137 false false false true true true = [] ∧ bao_unterlagen137 true true true true true true = [] ∧
    bao_unterlagen137 true true false false true true = [] := by decide

end AustrianLawLean.BAO.Erklaerung133
