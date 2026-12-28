import AustrianLawLean.Grundlagen.Fristende

/-!
# SchUG-BKV: Entscheidungen, Widerspruch und Entscheidungsfristen (§§ 61 bis 63)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 28. Dezember 2026 (Abruf über die Webseite des RIS), CC BY 4.0.
SchUG-BKV, Gesetzesnummer `10010057`. Dokumentnummern: § 61 (`NOR40264644`) (ab 23. Juli 2024), § 62 (`NOR40150790`) (1. Jänner 2014
bis 31. August 2027), § 63 (`NOR40150791`) (ab 1. Jänner 2014).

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
  eingebracht; die Zurückweisung wurde bestätigt. Die Entscheidung stützt sich auf § 71 SchUG und § 13 AVG, nicht auf § 62 SchUG-BKV
  (**Analogie**; der Wortlaut beider Bestimmungen schließt die E-Mail aus). Die Rechtzeitigkeit war dort nicht tragend.

## Befunde

* **Fünf Tage, die am Sonntag enden (`widerspruch_sonntag`):** Bei Zustellung am 1. Juli 2025 ist der 6. Juli ein Sonntag; der
  Widerspruch am Montag, dem 7. Juli, ist nach Art 5 EuFrÜb rechtzeitig, am 8. Juli verspätet.
* **Die E-Mail wahrt die Frist nie (`email_nie`):** an keinem Tag.

**Annahmen (Lesarten):** (1) Der Tag der Verkündung oder Zustellung wird nicht mitgezählt. (2) Das Ende der Widerspruchsfrist (und damit der
Frist für das Verlangen nach § 61 Abs 3) rückt nach Art 5 EuFrÜb vom freien Tag auf den nächsten Werktag (Regel und Kalender sind
Eingaben).
(3) Bei den Entscheidungsfristen des § 63 Abs 3 bis 5 rückt ein freies Ende nach §§ 32, 33 Abs 2 AVG: § 61 Abs 1 schließt
das AVG nur für die Schulorgane aus, die Schulbehörde ist Verwaltungsbehörde (Art I Abs 2 Z 1 EGVG; dessen Abs 3 Z 6 nimmt nur
die Durchführung von Prüfungen aus, nicht die Entscheidung darüber), und für das Verwaltungsgericht gilt das AVG nach § 17 VwGVG.
Wo Art 5 EuFrÜb anders rechnet, bleibt es offen. Bei der Frist der Schulorgane (Abs 1) ist die Verschiebung offen.
(4) Ein Widerspruch an die falsche Stelle: innerhalb der Frist `offen` (der Text nennt nur die richtige).

## Geltungsbeginn

§ 62 Abs 1 und 2 seit 1. Jänner 2014 (`widerspruchStichtag` gibt davor `none`). Am 1. September 2027 ändert sich nach § 69 Abs 25
Z 3 nur § 62 Abs 3; der daran hängende Kolloquiumsfall der Behördenfrist gibt ab dann `none`.

## Nicht modelliert

* @nicht-modelliert 10010057/p61/abs1: Ausschluss des AVG für Entscheidungen der Schulorgane.
* @nicht-modelliert 10010057/p61/abs2: Ermittlungsverfahren.
* @nicht-modelliert 10010057/p61/abs3/satz1: Mündlich oder schriftlich, beides zulässig.
* Zustellung elektronisch (§ 61a).
* Vorlage durch den Schulleiter und Überprüfung des Kolloquiums (§ 62 Abs 3), Außerkrafttreten der Entscheidung (Abs 4).
* @nicht-modelliert 10010057/p62/abs3: Überprüfung der Kolloquiumsbeurteilung und neuerliches Kolloquium, Verfahren der Behörde.
* @nicht-modelliert 10010057/p62/abs4: Außerkrafttreten mit dem Einbringen, ohne eigene Voraussetzung; Bescheidpflicht.

## Keine Lücke behauptet

Die Fassungen vor den genannten Tagen sind nicht geprüft.
-/

-- Modultabelle: §§ 61 Abs 3 und 4, 62 Abs 1 und 2, 63 Abs 1 bis 5 SchUG-BKV | `widerspruch_sonntag`, `email_nie`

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
    Das Ende der Widerspruchsfrist: fünf Tage nach Verkündung oder Zustellung (`beginn`); fällt das rechnerische Ende auf einen
    freien Tag, rückt es nach der Regel `r` (für die gesetzliche Frist Art 5 EuFrÜb, das nach Art 1 auch im Verwaltungsrecht gilt,
    wie `SchUG.Widerspruch.fristende`). Wird nach mündlicher Verkündung eine Ausfertigung verlangt (§ 61 Abs 3), beginnt die Frist
    mit deren Zustellung (§ 62 Abs 2); `beginn` ist dann dieser Tag. -/
def widerspruchsEnde (r : Regel) (k : Fristkalender) (beginn : Datum) : Ende :=
  r.ende k (Datum.toTag beginn + 5)

/-- @key 10010057/p62/abs1
    Wahrt der Widerspruch die Frist und Form? Schriftlich, nicht per E-Mail, innerhalb der Frist, bei der Schule bzw. bei
    Externistenprüfungen bei der Prüfungskommission (`richtigeStelle`). -/
def widerspruchGewahrt (r : Regel) (k : Fristkalender) (beginn eingebracht : Datum) (f : Form) (richtigeStelle : Bool) :
    Wertung :=
  if f = .schriftlich then
    let z := (widerspruchsEnde r k beginn).rechtzeitig (Datum.toTag eingebracht)
    if richtigeStelle then z else Wertung.und .offen z
  else .nein

/-- Für jede Regel, jeden Kalender, jeden Tag und jede Stelle: Eine E-Mail wahrt die Frist nicht. -/
theorem email_nie (r : Regel) (k : Fristkalender) (b e : Datum) (s : Bool) : widerspruchGewahrt r k b e .email s = .nein := by
  simp [widerspruchGewahrt]

/-- Zustellung Dienstag, 1. Juli 2025: Am 6. (Sonntag) und 7. rechtzeitig, am 8. verspätet (Kalender ohne Feiertage). -/
theorem widerspruch_sonntag :
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 6⟩ .schriftlich true = .ja ∧
      widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 7⟩ .schriftlich true = .ja ∧
      widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 8⟩ .schriftlich true = .nein := by
  decide +kernel

/-- Endet die Frist an einem Werktag, steht das Ende fest; bei der falschen Stelle bleibt es offen. -/
example : widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 7⟩ ⟨2025, 7, 12⟩ .schriftlich true = .ja ∧
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 7⟩ ⟨2025, 7, 13⟩ .schriftlich true = .ja ∧
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 3⟩ ⟨2025, 7, 8⟩ .schriftlich true = .ja ∧
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 3⟩ ⟨2025, 7, 9⟩ .schriftlich true = .nein ∧
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 3⟩ ⟨2025, 7, 8⟩ .schriftlich false = .offen := by
  decide +kernel

def widerspruchStichtag (r : Regel) (k : Fristkalender) (beginn eingebracht : Datum) (f : Form) (s : Bool) : Option Wertung :=
  if Datum.le ⟨2014, 1, 1⟩ beginn then some (widerspruchGewahrt r k beginn eingebracht f s) else none

example : widerspruchStichtag .art5 { freieTage := [], keineFeiertage := [] } ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ .schriftlich true =
    none := by decide +kernel

/-! ## Schriftliche Ausfertigung (§ 61 Abs 3 und 4) -/

/-- @key 10010057/p61/abs3/satz2
    § 61 Abs 3: Wird einem Antrag nicht vollinhaltlich stattgegeben, kann innerhalb der Widerspruchsfrist eine schriftliche
    Ausfertigung verlangt werden. Bei voller Stattgabe sagt der Text dazu nichts (`offen`). -/
def ausfertigungVerlangbar (r : Regel) (k : Fristkalender) (beginn verlangt : Datum) (nichtVollStattgegeben : Bool) : Wertung :=
  if nichtVollStattgegeben then (widerspruchsEnde r k beginn).rechtzeitig (Datum.toTag verlangt) else .offen

/-- @key 10010057/p61/abs4
    § 61 Abs 4: Pflichtinhalte der schriftlichen Ausfertigung. Begründung (Z 3) und Widerspruchsbelehrung (Z 6) nur, wenn dem
    Standpunkt bzw. Ansuchen nicht vollinhaltlich entsprochen wird (hier eine Eingabe für beides). -/
def ausfertigungVollstaendig (schule inhalt datum unterschrift begruendung belehrung nichtVollStattgegeben : Bool) : Bool :=
  schule && inhalt && datum && unterschrift && (!nichtVollStattgegeben || (begruendung && belehrung))

example : ausfertigungVerlangbar .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 7⟩ ⟨2025, 7, 12⟩ true = .ja ∧
    ausfertigungVerlangbar .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 7⟩ ⟨2025, 7, 15⟩ true = .nein ∧
    ausfertigungVerlangbar .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 7⟩ ⟨2025, 7, 12⟩ false = .offen ∧
    ausfertigungVollstaendig true true true true false false false = true ∧
    ausfertigungVollstaendig true true true true true false true = false := by decide +kernel

def ausfertigungStichtag (r : Regel) (k : Fristkalender) (beginn verlangt : Datum) (n : Bool) : Option Wertung :=
  if Datum.le ⟨2024, 7, 23⟩ beginn then some (ausfertigungVerlangbar r k beginn verlangt n) else none

/-- @key 10010057/p63/abs1/satz1, 10010057/p63/abs2
    § 63 Abs 1 und 2: zwei Wochen für die Entscheidung der Schulorgane, gehemmt für die Dauer von Schulferien. `ferientage` ist
    die Zahl der Ferientage, um die der Ablauf gehemmt wird (Eingabe). Die Verschiebung eines Endes auf einem freien Tag ist
    offen. -/
def organfristEnde (r : Regel) (k : Fristkalender) (eingang : Datum) (ferientage : Nat) : Ende :=
  let t := Datum.toTag eingang + 14 + ferientage
  Ende.aus t (r.verschiebe k true t)

/-- @key 10010057/p63/abs1/satz2-4
    § 63 Abs 1: Die Zuständigkeit geht auf die Schulbehörde über, wenn die Frist abgelaufen ist, der Antrag schriftlich (bei der
    Behörde) gestellt ist und die Verzögerung ausschließlich auf Verschulden des Organes beruht (Wertung). -/
def zustaendigkeitUebergang (fristAbgelaufen schriftlicherAntrag : Bool) (nurVerschuldenDesOrgans : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (fristAbgelaufen && schriftlicherAntrag)) nurVerschuldenDesOrgans

/-- @key 10010057/p63/abs3, 10010057/p63/abs4
    Ende der Entscheidungsfrist der Schulbehörde: drei Monate nach Einbringung; in den Fällen des § 62 Abs 3 drei Wochen nach
    Einlangen bei der Schule. `eingang` ist der jeweils genannte Tag. § 61 Abs 1 schließt das AVG nur für die Schulorgane aus:
    ein freies Ende rückt nach § 33 Abs 2 AVG (Lesart 3). -/
def behoerdenfristEnde (kolloquiumsfall : Bool) (eingang : Datum) : Ende :=
  endeAvgOderArt5 (if kolloquiumsfall then Datum.plusTage eingang 21 else Datum.plusMonate eingang 3)

/-- @key 10010057/p63/abs5
    § 63 Abs 5: drei Monate ab Beschwerdevorlage für das Verwaltungsgericht; das AVG gilt dort nach § 17 VwGVG. -/
def gerichtsfristEnde (vorlage : Datum) : Ende :=
  endeAvgOderArt5 (Datum.plusMonate vorlage 3)

/-- 60 Ferientage schieben das Ende vom 15. Juli auf Sonntag, den 13. September 2026. -/
example : (organfristEnde .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 7, 1⟩ 0).rechtzeitig
      (Datum.toTag ⟨2026, 7, 15⟩) = .ja ∧
    (organfristEnde .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 7, 1⟩ 60).rechtzeitig
      (Datum.toTag ⟨2026, 9, 14⟩) = .offen ∧
    (behoerdenfristEnde true ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 23⟩) = .nein ∧
    (behoerdenfristEnde false ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 10, 1⟩) = .ja ∧
    (behoerdenfristEnde false ⟨2026, 7, 4⟩).rechtzeitig (Datum.toTag ⟨2026, 10, 5⟩) = .ja ∧
    (behoerdenfristEnde false ⟨2026, 7, 4⟩).rechtzeitig (Datum.toTag ⟨2026, 10, 6⟩) = .nein ∧
    (gerichtsfristEnde ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 10, 2⟩) = .nein ∧
    zustaendigkeitUebergang true true .ja = .ja ∧ zustaendigkeitUebergang true false .ja = .nein ∧
    zustaendigkeitUebergang false true .ja = .nein ∧ zustaendigkeitUebergang true true .offen = .offen := by decide +kernel

def organfristStichtag (r : Regel) (k : Fristkalender) (eingang : Datum) (ferientage : Nat) : Option Ende :=
  if Datum.le ⟨2014, 1, 1⟩ eingang then some (organfristEnde r k eingang ferientage) else none

def behoerdenfristStichtag (kolloquiumsfall : Bool) (eingang : Datum) : Option Ende :=
  if Datum.le ⟨2014, 1, 1⟩ eingang && (!kolloquiumsfall || Datum.lt eingang ⟨2027, 9, 1⟩) then
    some (behoerdenfristEnde kolloquiumsfall eingang)
  else none

def gerichtsfristStichtag (vorlage : Datum) : Option Ende :=
  if Datum.le ⟨2014, 1, 1⟩ vorlage then some (gerichtsfristEnde vorlage) else none

def zustaendigkeitStichtag (antrag : Datum) (abgelaufen schriftlich : Bool) (v : Wertung) : Option Wertung :=
  if Datum.le ⟨2014, 1, 1⟩ antrag then some (zustaendigkeitUebergang abgelaufen schriftlich v) else none

example : (organfristStichtag .art5 { freieTage := [], keineFeiertage := [] } ⟨2013, 12, 31⟩ 0).isNone = true ∧
    (behoerdenfristStichtag true ⟨2027, 9, 1⟩).isNone = true ∧
    (behoerdenfristStichtag false ⟨2027, 9, 1⟩).isSome = true ∧
    (gerichtsfristStichtag ⟨2013, 12, 31⟩).isNone = true ∧
    zustaendigkeitStichtag ⟨2013, 12, 31⟩ true true .ja = none ∧ zustaendigkeitStichtag ⟨2014, 1, 1⟩ true true .ja = some .ja := by
  decide +kernel

/-- Grenzen der Entscheidungsfristen und ihrer Stichtage: drei Wochen ab 1. Juli 2026 bis 22. Juli, drei Monate bis 1. Oktober;
    Antrag und Vorlage ab 1. Jänner 2014, der Kolloquiumsfall nur bis 31. August 2027. -/
example :
    (behoerdenfristEnde true ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 22⟩) = .ja ∧
    (gerichtsfristEnde ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 10, 1⟩) = .ja ∧
    (behoerdenfristStichtag true ⟨2026, 7, 1⟩).map (·.rechtzeitig (Datum.toTag ⟨2026, 7, 23⟩)) = some .nein ∧
    (behoerdenfristStichtag false ⟨2026, 7, 1⟩).map (·.rechtzeitig (Datum.toTag ⟨2026, 7, 23⟩)) = some .ja ∧
    (behoerdenfristStichtag false ⟨2014, 1, 1⟩).isSome = true ∧
    (behoerdenfristStichtag false ⟨2013, 12, 31⟩).isNone = true ∧
    (behoerdenfristStichtag true ⟨2027, 8, 31⟩).isSome = true ∧
    (gerichtsfristStichtag ⟨2014, 1, 1⟩).isSome = true ∧
    (gerichtsfristStichtag ⟨2026, 7, 1⟩).map (·.rechtzeitig (Datum.toTag ⟨2026, 10, 2⟩)) = some .nein := by
  decide +kernel

end AustrianLawLean.SchUGBKV.Verfahren
