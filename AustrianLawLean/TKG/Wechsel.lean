import AustrianLawLean.Grundlagen.MaterielleFrist
/-!
# Telekom: Anbieterwechsel und Rufnummernmitnahme (§§ 118, 119 TKG 2021)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Telekommunikationsgesetz 2021 (TKG 2021,
Gesetzesnummer 20011678): § 118 (`NOR40238576`), § 119 (`NOR40238577`). Für beide Bestimmungen ist im
RIS (Abfrage mit `--datum 2027-12-01`) keine andere, künftige Fassung kundgemacht.

Zitate:
* **§ 118 Abs 2 Satz 2 und 3 TKG 2021:** „Sie dürfen den Anbieterwechsel weder verzögern noch
  missbrauchen und diesen nicht ohne die ausdrückliche Zustimmung des Endnutzers durchführen. Der
  Vertrag zwischen dem Endnutzer und dem bestehenden Anbieter endet automatisch nach Abschluss des
  Wechsels.“
* **§ 118 Abs 3 Satz 2 TKG 2021:** „Der Dienst darf während des Wechsels nicht länger als einen
  Arbeitstag unterbrochen werden.“
* **§ 119 Abs 1 TKG 2021:** „Anbieter öffentlicher Sprachkommunikationsdienste haben sicherzustellen,
  dass den Endnutzern mit Nummern aus dem nationalen Nummerierungsplan die Möglichkeit des Wechsels des
  Anbieters unter Beibehaltung der Nummern ohne Änderung der für den betreffenden Nummernbereich
  spezifischen Nutzungsart und bei geografisch gebundenen Nummern die Möglichkeit des Wechsels des
  Standortes innerhalb des für den Nummernbereich festgelegten geografischen Gebietes eingeräumt
  wird.“
* **§ 119 Abs 2 TKG 2021:** „Die Nummernübertragung hat unter der Leitung des aufnehmenden Anbieters nach
  Abs. 1 zu erfolgen, wobei der aufnehmende und der abgebende Anbieter nach Treu und Glauben
  zusammenzuarbeiten haben. Sie dürfen die Nummernübertragung weder verzögern noch missbrauchen und
  diese nicht ohne die ausdrückliche zumindest in elektronischer Form erteilte Zustimmung des
  Endnutzers durchführen. Der Vertrag zwischen dem Endnutzer und dem abgebenden Anbieter endet
  automatisch mit erfolgreichem Abschluss der Nummernübertragung, es sei denn, der Endnutzer verlangt
  ausdrücklich eine Fortsetzung des Vertragsverhältnisses.“
* **§ 119 Abs 3 TKG 2021** (Auszug): „[…] 1. Für Endnutzer, die eine Vereinbarung über eine
  Nummernübertragung auf einen neuen Anbieter geschlossen haben, ist die Nummer in jedem Fall innerhalb
  eines Arbeitstags nach dem Tag der mit dem Endnutzer getroffenen Vereinbarung zu aktivieren. 2. Wenn
  die Übertragung nicht erfolgreich durchgeführt werden konnte, hat der abgebende Anbieter die Nummer
  und zusammenhängenden Dienste des Endnutzers zu reaktivieren, bis die Übertragung erfolgreich ist. 3.
  Der abgebende Anbieter hat seine Dienste zu den gleichen Bedingungen bereitzustellen, bis die Dienste
  des aufnehmenden Anbieters aktiviert sind. 4. In keinem Falle darf der Dienst während der Übertragung
  von Nummern länger als einen Arbeitstag unterbrochen werden. […]“
* **§ 119 Abs 4 TKG 2021:** „Die Nummernübertragung ist auch dann durchzuführen, wenn sie innerhalb von
  einem Monat nach Vertragsende beim aufnehmenden Anbieter beantragt wurde, es sei denn, der Endnutzer
  verzichtet ausdrücklich auf dieses Recht.“
* **§ 119 Abs 5 Satz 1 TKG 2021:** „Endet das Vertragsverhältnis betreffend eine Nummer zwischen einem
  Endnutzer und einem Anbieter und stellt der Endnutzer keinen Antrag auf Übertragung der Nummer und
  gibt es keinen Antrag auf Übertragung des Anschlusses an einen anderen Endnutzer, hat der Anbieter
  die Nummer innerhalb von einem Monat nach Ablauf der Frist gemäß Abs. 4 rückzuübertragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zur Kernbestimmung § 119 TKG 2021 liefert das RIS keine Rechtsprechung: Abfragen
`ris.py judikatur "TKG 2021 §119"` beim OGH (Justiz) und beim VwGH, jeweils 0 Treffer. Zur
Vorgängerbestimmung § 23 TKG 2003 gibt es OGH RS0132940 (`ECLI:AT:OGH0002:2019:RS0132940`): »Einem
Teilnehmer wird das Nutzungsrecht an seiner Telefonnummer im Regelfall nicht direkt zugeteilt,
allerdings hat er ein vom Nutzungsrecht des Betreibers des Kommunikationsdienstes abgeleitetes Recht,
das insbesondere darin besteht, die Telefonnummer für abgehende und ankommende Verbindungen zu
verwenden und diese gemäß § 23 TKG 2003 portieren zu lassen.« Das ist Hintergrund (Analogie), im
Modell nicht verwendet.

## Befunde

* **Nie länger als ein Arbeitstag ohne Dienst (`unterbrechung_hoechstens_ein_arbeitstag`):** Beim
  Wechsel des Internetanbieters (§ 118) und bei der Rufnummernübertragung (§ 119) ist eine
  Unterbrechung von mehr als einem Arbeitstag unzulässig; die Aktivierung der Nummer hat spätestens
  einen Arbeitstag nach der Vereinbarung zu erfolgen (`aktivierung_hoechstens_ein_arbeitstag`).
* **Antragsfrist und Rückübertragung greifen ineinander (`nummer_grenztage`):** Wer binnen eines Monats nach Vertragsende die Mitnahme beantragt,
  dessen Nummer wird übertragen; wer das unterlässt, dessen Nummer ist spätestens einen Monat nach
  Ablauf dieser Frist rückzuübertragen. Fällt das Ende der Antragsfrist auf einen freien Tag, zählt der
  Monat vom verschobenen Ende an (`nummer_grenztage`).
* **Der alte Vertrag endet mit der Übertragung (`vertrag_endet_mit_uebertragung`):** Der Vertrag mit
  dem abgebenden Anbieter endet automatisch, es sei denn, der Endnutzer verlangt ausdrücklich die
  Fortsetzung. Die Mindestvertragsdauer (§ 135 TKG, Modul `TKG.Vertrag`) kommt in dieser Regel nicht
  vor; wie sich das zu einer noch laufenden Bindung verhält, sagt der Wortlaut nicht (offen).

**Annahmen:** (1) Die Unterbrechung zählt in Arbeitstagen; die Monatsfristen werden aus Daten gerechnet, ein freier
letzter Tag rückt sie (materielle Frist, `inFrist`). (2) Ein Antrag nach Ablauf der
Monatsfrist des Abs 4 gilt für Abs 5 als nicht rechtzeitig gestellt (Abs 5 sagt „keinen Antrag“;
ob ein verspäteter Antrag zählt, ist eine Lehrfrage, keine Rechtsprechung gefunden).

## Nicht modelliert

* Die Verordnung der Regulierungsbehörde (Abs 6 und 7: Einzelheiten, Entschädigung bei Verzögerung),
  Rückübertragung an die Regulierungsbehörde, Anschlussübertragung an einen anderen Endnutzer (Abs 5),
  anhängiges Verfahren nach § 117 Abs 2 Z 3 (Abs 8), Standortwechsel (Abs 1).
* Die Zusammenarbeit nach Treu und Glauben, Verzögerung oder Missbrauch (nur Fristen).
* Das Verhältnis zur Mindestvertragsdauer und zur Abschlagszahlung (§ 135 Abs 12, 13).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118, 119 TKG 2021 (Anbieterwechsel, Rufnummernmitnahme) | `unterbrechung_hoechstens_ein_arbeitstag`, `nummer_grenztage`, `verzicht_kein_anspruch`

namespace AustrianLawLean.TKG.Wechsel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist spaetestens)

/-- § 118 Abs 3 Satz 2 und § 119 Abs 3 Z 4: Der Dienst darf höchstens einen Arbeitstag unterbrochen
    sein. -/
def unterbrechungOk (arbeitstage : Nat) : Bool := decide (arbeitstage ≤ 1)

/-- § 119 Abs 3 Z 1: Die Nummer ist in jedem Fall innerhalb eines Arbeitstags nach dem Tag der
    Vereinbarung zu aktivieren. -/
def aktivierungOk (arbeitstageNachVereinbarung : Nat) : Bool :=
  decide (arbeitstageNachVereinbarung ≤ 1)

/-- § 118 Abs 2 Satz 2 und § 119 Abs 2 Satz 2: Der Wechsel bzw. die Nummernübertragung braucht die
    ausdrückliche Zustimmung des Endnutzers; nur bei der Nummernübertragung (`nummernuebertragung`, § 119)
    muss sie zumindest in elektronischer Form erteilt sein, beim Anbieterwechsel nach § 118 genügt die
    ausdrückliche Zustimmung in beliebiger Form. -/
def uebertragungZulaessig (nummernuebertragung ausdruecklicheZustimmung inElektronischerForm : Bool) :
    Bool :=
  ausdruecklicheZustimmung && (!nummernuebertragung || inElektronischerForm)

/-- § 119 Abs 2 Satz 3: Der Vertrag mit dem abgebenden Anbieter endet mit erfolgreichem Abschluss der
    Nummernübertragung automatisch, es sei denn, der Endnutzer verlangt ausdrücklich die Fortsetzung. -/
def vertragEndetMitUebertragung (erfolgreich fortsetzungVerlangt : Bool) : Bool :=
  erfolgreich && !fortsetzungVerlangt

/-- § 119 Abs 4: Die Mitnahme ist auch nach Vertragsende durchzuführen, wenn sie „innerhalb von einem Monat nach Vertragsende beim aufnehmenden
    Anbieter beantragt wurde“, außer der Endnutzer verzichtet ausdrücklich. `ende` ist der Tag des Vertragsendes, `antrag` der Tag des Antrags; das
    Ende rückt an freien Tagen (materielle Frist, `inFrist`). -/
def mitnahmeAnspruch (k : Fristkalender) (ende antrag : Datum) (verzichtet : Bool) : Wertung :=
  Wertung.und (inFrist k (ende.plusMonate 1) antrag) (Wertung.ofBool (!verzichtet))

/-- Schicksal einer Nummer nach Vertragsende. -/
inductive Nummer where
  /-- Die Nummer ist auf den neuen Anbieter zu übertragen (Abs 4). -/
  | uebertragungDurchzufuehren
  /-- Die Antragsfrist von einem Monat läuft noch, noch kein Antrag. -/
  | nochOffen
  /-- Ohne rechtzeitigen Antrag ist die Nummer rückzuübertragen, spätestens einen Monat nach Ablauf
      der Antragsfrist (Abs 5). -/
  | rueckuebertragung
  /-- Ob die Antragsfrist eingehalten ist, ist offen (Karfreitag oder Jahre vor 2000). -/
  | offen
  deriving DecidableEq, Repr

/-- § 119 Abs 4 und 5 Satz 1: Was mit der Nummer nach Vertragsende (`ende`) geschieht. `antragAm`: Tag des Übertragungsantrags (`none`: kein
    Antrag), `heute`: Tag der Prüfung. -/
def schicksal (k : Fristkalender) (ende heute : Datum) (antragAm : Option Datum) : Nummer :=
  match inFrist k (ende.plusMonate 1) (antragAm.getD heute), antragAm with
  | .ja, some _ => .uebertragungDurchzufuehren
  | .ja, none => .nochOffen
  | .nein, _ => .rueckuebertragung
  | .offen, _ => .offen

/-- Das Ende der Antragsfrist des § 119 Abs 4 nach der Verschiebung an freien Tagen: frühester und spätester Tag (verschieden nur
    bei offener Verschiebung, etwa am Karfreitag oder vor 2000). -/
def antragsfristEnde (k : Fristkalender) (ende : Datum) : Datum × Datum :=
  let a := ende.plusMonate 1
  if a.jahr < 2000 then (a, spaetestens a)
  else
    let e := Regel.zivilrecht.ende k a.toTag
    (Datum.ofTag e.frueh, Datum.ofTag e.spaet)

/-- § 119 Abs 5 Satz 1: Die Rückübertragung hat „innerhalb von einem Monat nach Ablauf der Frist gemäß Abs. 4“ zu erfolgen. Der
    Monat zählt darum vom verschobenen Ende der Antragsfrist (`antragsfristEnde`) an. Ist dieses Ende offen und hängt das Ergebnis
    davon ab, ist es `offen`. -/
def rueckuebertragungRechtzeitig (k : Fristkalender) (ende rueckuebertragung : Datum) : Wertung :=
  let frist := antragsfristEnde k ende
  let frueh := inFrist k (frist.1.plusMonate 1) rueckuebertragung
  let spaet := inFrist k (frist.2.plusMonate 1) rueckuebertragung
  if frueh = spaet then frueh else .offen

/-! ## Sätze -/

/-- Mehr als ein Arbeitstag Unterbrechung ist beim Wechsel nie zulässig. -/
theorem unterbrechung_hoechstens_ein_arbeitstag (t : Nat) :
    unterbrechungOk t = true ↔ t ≤ 1 := by
  simp [unterbrechungOk]

/-- Die Aktivierung nach mehr als einem Arbeitstag ist verspätet. -/
theorem aktivierung_hoechstens_ein_arbeitstag (t : Nat) :
    aktivierungOk t = true ↔ t ≤ 1 := by
  simp [aktivierungOk]

/-- Ohne Zustimmung oder ohne elektronische Form ist die Übertragung nie zulässig. -/
theorem keine_uebertragung_ohne_zustimmung (n b : Bool) :
    uebertragungZulaessig n false b = false := by
  simp [uebertragungZulaessig]

/-- Bei der Nummernübertragung (nicht beim Anbieterwechsel) genügt eine Zustimmung ohne elektronische
    Form nie. -/
theorem nummernuebertragung_braucht_elektronische_form (z : Bool) :
    uebertragungZulaessig true z false = false := by
  cases z <;> simp [uebertragungZulaessig]

/-- Grenztage (§ 119 Abs 4 und 5), Vertragsende am 10. März 2027: Antrag am 12. April (der 10. April ist ein Samstag) führt zur Übertragung, am
    13. April zur Rückübertragung; ohne Antrag läuft die Frist am 12. April noch, am 13. April nicht mehr. Die Rückübertragung ist bis 12. Mai
    rechtzeitig, weil der Monat ab dem verschobenen Ende (12. April) zählt. Endet die Antragsfrist am Karfreitag (Vertragsende
    26. Februar 2027), ist die Rückübertragung am 28. April `offen`. -/
theorem nummer_grenztage :
    schicksal argKalender ⟨2027, 3, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 4, 12⟩) = .uebertragungDurchzufuehren ∧
    schicksal argKalender ⟨2027, 3, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 4, 13⟩) = .rueckuebertragung ∧
    schicksal argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ none = .nochOffen ∧
    schicksal argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ none = .rueckuebertragung ∧
    rueckuebertragungRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 5, 12⟩ = .ja ∧
    rueckuebertragungRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 5, 13⟩ = .nein ∧
    rueckuebertragungRechtzeitig argKalender ⟨2027, 2, 26⟩ ⟨2027, 4, 28⟩ = .offen := by
  decide +kernel

/-- Wer verzichtet, hat keinen Anspruch auf Mitnahme (§ 119 Abs 4 letzter Halbsatz); ohne Verzicht gilt die Antragsfrist. -/
theorem verzicht_kein_anspruch :
    mitnahmeAnspruch argKalender ⟨2027, 3, 10⟩ ⟨2027, 3, 20⟩ true = .nein ∧
    mitnahmeAnspruch argKalender ⟨2027, 3, 10⟩ ⟨2027, 3, 20⟩ false = .ja ∧
    mitnahmeAnspruch argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ false = .nein := by
  decide +kernel

/-- Der Vertrag mit dem abgebenden Anbieter endet ohne Fortsetzungsverlangen mit erfolgreicher
    Übertragung, und nur dann. -/
theorem vertrag_endet_mit_uebertragung (e f : Bool) :
    vertragEndetMitUebertragung e f = true ↔ (e = true ∧ f = false) := by
  cases e <;> cases f <;> simp [vertragEndetMitUebertragung]

/-! ## Nicht-Leerheit: Beispiele -/

example : unterbrechungOk 1 = true := by decide
example : unterbrechungOk 2 = false := by decide
example : aktivierungOk 0 = true := by decide
example : aktivierungOk 3 = false := by decide
example : uebertragungZulaessig true true true = true := by decide
example : uebertragungZulaessig true true false = false := by decide
example : uebertragungZulaessig false true false = true := by decide
example : uebertragungZulaessig false false true = false := by decide
example : vertragEndetMitUebertragung true false = true := by decide
example : vertragEndetMitUebertragung true true = false := by decide
example : vertragEndetMitUebertragung false false = false := by decide

end AustrianLawLean.TKG.Wechsel
