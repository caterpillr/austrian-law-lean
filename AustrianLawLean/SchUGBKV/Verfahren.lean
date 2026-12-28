import AustrianLawLean.Grundlagen.Fristende

/-!
# SchUG-BKV: Entscheidungen, Widerspruch und Entscheidungsfristen (§§ 61 bis 63)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 28. Dezember 2026 (Abruf über die Webseite des RIS), CC BY 4.0.
SchUG-BKV, Gesetzesnummer `10010057`. Dokumentnummern: § 61 `NOR40264644` (ab 23. Juli 2024), § 62 `NOR40150790` (1. Jänner 2014
bis 31. August 2027), § 63 `NOR40150791` (ab 1. Jänner 2014).

Zitate (wörtlich):
* **§ 61 Abs 3:** „Sofern einem Antrag nicht vollinhaltlich stattgegeben wird, kann innerhalb der Widerspruchsfrist (§ 62 Abs. 1)
  eine schriftliche Ausfertigung der Entscheidung verlangt werden.“
* **§ 62 Abs 1:** „Der Widerspruch ist schriftlich (in jeder technisch möglichen Form, nicht jedoch mit E Mail) innerhalb von fünf
  Tagen bei der Schule, im Falle der Externistenprüfungen bei der Prüfungskommission, einzubringen.“
* **§ 62 Abs 2:** „Die Frist für die Einbringung des Widerspruchs beginnt im Falle der mündlichen Verkündung der Entscheidung mit
  dieser, im Falle der schriftlichen Ausfertigung der Entscheidung jedoch mit der Zustellung.“
* **§ 63 Abs 3:** „spätestens, soweit im Abs. 4 nicht anderes bestimmt ist, drei Monate nach deren Einbringung die Entscheidung zu
  erlassen.“
* **§ 63 Abs 4:** „innerhalb von drei Wochen nach deren Einlangen bei der Schule die Entscheidung zu erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 im RIS: ‚SchUG-BKV Widerspruch‘ (VwGH, 1 Treffer, nicht zu diesen Fragen), ‚SchUG-BKV‘ (BVwG, 32).

* BVwG 13. 8. 2025, W129 2317269-1, ECLI:AT:BVWG:2025:W129.2317269.1.00: Ein per E-Mail eingebrachter Widerspruch ist unzulässig
  eingebracht; die Zurückweisung wurde bestätigt. Die Rechtzeitigkeit war dort nicht tragend.

## Befunde

* **Fünf Tage, die am Sonntag enden (`widerspruch_sonntag`):** Bei Zustellung am 1. Juli 2025 ist der 6. Juli ein Sonntag. Am
  Montag, dem 7. Juli, gibt das Modell `offen`: § 61 Abs 1 schließt für Entscheidungen der Schulorgane das AVG aus, und ob das
  Ende sich verschiebt, sagt der Text nicht.
* **Die E-Mail wahrt die Frist nie (`email_nie`):** an keinem Tag.

**Annahmen (Lesarten):** (1) Der Tag der Verkündung oder Zustellung wird nicht mitgezählt. (2) Die Verschiebung eines Endes auf
einem freien Tag ist offen: bis zum rechnerischen Tag `ja`, nach dem nächsten Werktag (Regel und Kalender sind Eingaben) `nein`.
(3) Entscheidungsfristen des § 63 Abs 3 und 4 sind ohne Verschiebung gerechnet; das Ende am selben Tag der Folgemonate ist
rechtzeitig.

## Geltungsbeginn

§ 62 Abs 1 und 2 in der gelesenen Fassung seit 1. Jänner 2014, ab 1. September 2027 neue Fassung (`NOR40282020`, nicht gelesen):
`widerspruchStichtag` gibt außerhalb `none`.

## Nicht modelliert

* Ermittlungsverfahren und Inhalt der Ausfertigung (§ 61 Abs 2 und 4), Zustellung elektronisch (§ 61a).
* Vorlage durch den Schulleiter und Überprüfung des Kolloquiums (§ 62 Abs 3), Außerkrafttreten der Entscheidung (Abs 4).
* @nicht-modelliert 10010057/p62/abs3: Überprüfung der Kolloquiumsbeurteilung und neuerliches Kolloquium, Verfahren der Behörde.
* @nicht-modelliert 10010057/p62/abs4: Außerkrafttreten mit dem Einbringen, ohne eigene Voraussetzung; Bescheidpflicht.

## Keine Lücke behauptet

Die Fassungen vor den genannten Tagen sind nicht geprüft.
-/

-- Modultabelle: §§ 61 Abs 3, 62 Abs 1 und 2, 63 Abs 1 bis 5 SchUG-BKV | `widerspruch_sonntag`, `email_nie`

namespace AustrianLawLean.SchUGBKV.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Wie der Widerspruch eingebracht wird. -/
inductive Form where
  | schriftlich
  | email
  | muendlich
  deriving DecidableEq, Repr

/-- @key 10010057/p62/abs1/satz2, 10010057/p62/abs2
    Das Ende der Widerspruchsfrist: fünf Tage nach Verkündung oder Zustellung (`beginn`); fällt das rechnerische Ende nach der
    Regel `r` auf einen freien Tag, ist der letzte Tag offen zwischen diesem und dem nächsten Werktag. -/
def widerspruchsEnde (r : Regel) (k : Fristkalender) (beginn : Datum) : Ende :=
  let t := Datum.toTag beginn + 5
  Ende.aus t (r.verschiebe k true t)

/-- @key 10010057/p62/abs1
    Wahrt der Widerspruch die Frist und Form? Schriftlich, nicht per E-Mail, innerhalb der Frist. -/
def widerspruchGewahrt (r : Regel) (k : Fristkalender) (beginn eingebracht : Datum) (f : Form) : Wertung :=
  if f = .schriftlich then (widerspruchsEnde r k beginn).rechtzeitig (Datum.toTag eingebracht) else .nein

/-- Für jede Regel, jeden Kalender und jeden Tag: Eine E-Mail wahrt die Frist nicht. -/
theorem email_nie (r : Regel) (k : Fristkalender) (b e : Datum) : widerspruchGewahrt r k b e .email = .nein := by
  simp [widerspruchGewahrt]

/-- Zustellung Dienstag, 1. Juli 2025: Am 6. (Sonntag) rechtzeitig, am 7. offen, am 8. verspätet (Kalender ohne Feiertage). -/
theorem widerspruch_sonntag :
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 6⟩ .schriftlich = .ja ∧
      widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 7⟩ .schriftlich = .offen ∧
      widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 8⟩ .schriftlich = .nein := by
  decide +kernel

/-- Endet die Frist an einem Werktag, steht das Ende fest. -/
example : widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 7⟩ ⟨2025, 7, 12⟩ .schriftlich = .ja ∧
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 7⟩ ⟨2025, 7, 13⟩ .schriftlich = .offen ∧
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 3⟩ ⟨2025, 7, 8⟩ .schriftlich = .ja ∧
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 3⟩ ⟨2025, 7, 9⟩ .schriftlich = .nein := by
  decide +kernel

def widerspruchStichtag (r : Regel) (k : Fristkalender) (beginn eingebracht : Datum) (f : Form) : Option Wertung :=
  if Datum.le ⟨2014, 1, 1⟩ beginn && Datum.lt beginn ⟨2027, 9, 1⟩ then some (widerspruchGewahrt r k beginn eingebracht f) else none

example : widerspruchStichtag .art5 { freieTage := [], keineFeiertage := [] } ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ .schriftlich = none ∧
    widerspruchStichtag .art5 { freieTage := [], keineFeiertage := [] } ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ .schriftlich = none := by
  decide +kernel

/-- @key 10010057/p63/abs3, 10010057/p63/abs4
    Letzter Tag für die Entscheidung der Schulbehörde: drei Monate nach Einbringung; in den Fällen des § 62 Abs 3 (Widerspruch
    gegen die Beendigung nach einem Kolloquium) drei Wochen nach Einlangen bei der Schule. `eingang` ist der jeweils genannte Tag. -/
def behoerdenfristEnde (kolloquiumsfall : Bool) (eingang : Datum) : Datum :=
  if kolloquiumsfall then Datum.plusTage eingang 21 else Datum.plusMonate eingang 3

/-- @key 10010057/p63/abs1/satz1, 10010057/p63/abs2
    § 63 Abs 1 und 2: zwei Wochen für die Entscheidung der Schulorgane, gehemmt für die Dauer von Schulferien. `ferientage` ist
    die Zahl der Ferientage, um die der Ablauf gehemmt wird (Eingabe). Ohne Verschiebung gerechnet. -/
def organfristEnde (eingang : Datum) (ferientage : Nat) : Datum := Datum.plusTage eingang (14 + ferientage)

/-- @key 10010057/p63/abs1/satz2-4
    § 63 Abs 1: Die Zuständigkeit geht auf die Schulbehörde über, wenn die Frist abgelaufen ist, der Antrag schriftlich (bei der
    Behörde) gestellt ist und die Verzögerung ausschließlich auf Verschulden des Organes beruht (Wertung). -/
def zustaendigkeitUebergang (fristAbgelaufen schriftlicherAntrag : Bool) (nurVerschuldenDesOrgans : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (fristAbgelaufen && schriftlicherAntrag)) nurVerschuldenDesOrgans

/-- @key 10010057/p63/abs5
    § 63 Abs 5: drei Monate ab Beschwerdevorlage für das Verwaltungsgericht. -/
def gerichtsfristEnde (vorlage : Datum) : Datum := Datum.plusMonate vorlage 3

example : organfristEnde ⟨2026, 7, 1⟩ 0 = ⟨2026, 7, 15⟩ ∧ organfristEnde ⟨2026, 7, 1⟩ 60 = ⟨2026, 9, 13⟩ ∧
    zustaendigkeitUebergang true true .ja = .ja ∧ zustaendigkeitUebergang true false .ja = .nein ∧
    zustaendigkeitUebergang false true .ja = .nein ∧ zustaendigkeitUebergang true true .offen = .offen ∧
    gerichtsfristEnde ⟨2026, 7, 1⟩ = ⟨2026, 10, 1⟩ := by decide +kernel

def organfristStichtag (eingang : Datum) (ferientage : Nat) : Option Datum :=
  if Datum.le ⟨2014, 1, 1⟩ eingang then some (organfristEnde eingang ferientage) else none

def gerichtsfristStichtag (vorlage : Datum) : Option Datum :=
  if Datum.le ⟨2014, 1, 1⟩ vorlage then some (gerichtsfristEnde vorlage) else none

def zustaendigkeitStichtag (antrag : Datum) (abgelaufen schriftlich : Bool) (v : Wertung) : Option Wertung :=
  if Datum.le ⟨2014, 1, 1⟩ antrag then some (zustaendigkeitUebergang abgelaufen schriftlich v) else none

example : organfristStichtag ⟨2013, 12, 31⟩ 0 = none ∧ organfristStichtag ⟨2014, 1, 1⟩ 0 = some ⟨2014, 1, 15⟩ ∧
    gerichtsfristStichtag ⟨2013, 12, 31⟩ = none ∧ zustaendigkeitStichtag ⟨2013, 12, 31⟩ true true .ja = none ∧
    zustaendigkeitStichtag ⟨2014, 1, 1⟩ true true .ja = some .ja := by decide +kernel

/-- Wie `behoerdenfristEnde` für Einbringungen ab dem 1. Jänner 2014; davor `none`. -/
def behoerdenfristStichtag (kolloquiumsfall : Bool) (eingang : Datum) : Option Datum :=
  if Datum.le ⟨2014, 1, 1⟩ eingang then some (behoerdenfristEnde kolloquiumsfall eingang) else none

example : behoerdenfristStichtag true ⟨2013, 12, 31⟩ = none ∧ behoerdenfristStichtag true ⟨2014, 1, 1⟩ = some ⟨2014, 1, 22⟩ := by
  decide +kernel

example : behoerdenfristEnde true ⟨2026, 7, 1⟩ = ⟨2026, 7, 22⟩ ∧ behoerdenfristEnde false ⟨2026, 7, 1⟩ = ⟨2026, 10, 1⟩ := by
  decide +kernel

end AustrianLawLean.SchUGBKV.Verfahren
