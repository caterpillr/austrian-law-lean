import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Kinderbildungs- und -betreuungsgesetz: Kindergartenjahr, Ferien und Elternpflichten (§§ 15, 16a)

Wortlaut aus dem RIS (Gesetzesnummer 20000229), CC BY 4.0. § 15 Dokumentnummer LKT40017876, § 16a Dokumentnummer
LKT40017857, beide seit 1. September 2023.

§ 15 Abs 1: „Das Kindergartenjahr beginnt mit 1. September eines Jahres und endet spätestens mit Ablauf des 31. August des
Folgejahres.“

§ 15 Abs 2: „Während des Kindergartenjahres haben die Kinder mindestens fünf Wochen, davon durchgehend zumindest zwei Wochen,
außerhalb der Einrichtung zu verbringen (Ferien). Diese Zeiten sind zwischen der Trägerin und den Erziehungsberechtigten zu
vereinbaren. In begründeten Ausnahmefällen kann die Ferienzeit mit Einverständnis der Trägerin und nur im notwendigen Ausmaß
verkürzt werden.“

§ 16a Abs 2: „Die Leiterin einer Kinderbildungs- und -betreuungseinrichtung ist verpflichtet, die Erziehungsberechtigten - nach
Tunlichkeit getrennt nach Gruppen - mindestens zweimal jährlich zu einem Elternabend gemeinsam mit dem pädagogischen Personal
einzuladen. Die Einladung hat zwei Wochen vorher durch Anschlag in der Kinderbildungs- und -betreuungseinrichtung an einer für
die Erziehungsberechtigten zugänglichen, gut sichtbaren Stelle oder durch schriftliche Verständigung der
Erziehungsberechtigten zu erfolgen.“

§ 16a Abs 3: „Zum individuellen Austausch über die Entwicklung und die Bedürfnisse eines Kindes kann die gruppenführende
Pädagogin ein Entwicklungsgespräch mit den Erziehungsberechtigten durchführen. Für jene Kinder, die einen Kindergarten im
Rahmen des verpflichtenden Kindergartenjahres gemäß § 20a besuchen, ist verpflichtend einmal jährlich ein Entwicklungsgespräch
durchzuführen.“

§ 16a Abs 4: „Die Erziehungsberechtigten haben a) die im Rahmen der Kinderbildungs- und -betreuungsordnung festgelegten
Pflichten einzuhalten; b) die Leiterin der Kinderbildungs- und -betreuungseinrichtung unverzüglich über meldepflichtige
Krankheiten des Kindes oder der mit dem Kind im gemeinsamen Haushalt lebenden Personen zu informieren.“

§ 16a Abs 5: „Die Erziehungsberechtigten dürfen - soweit sie dazu bereit sind - bei Veranstaltungen außerhalb der
Kinderbildungs- und -betreuungseinrichtung und der dazu gehörigen Liegenschaften als Aufsichtsperson eingesetzt werden. Der
Aufsichtsperson ist nachweislich eine schriftliche Information über ihre Aufsichtspflicht und über die allfälligen Folgen
ihrer Verletzung zur Kenntnis zu bringen.“

## Befunde

* **Ferienregel auch bei Tagesmüttern und Tagesvätern.** § 49 wendet § 15 Abs 2 auf sie sinngemäß an;
  § 49 nennt § 16a nicht. Für Bildung und Betreuung in Kleingruppen erklärt § 51c unter anderem § 15 Abs 2 und § 16a für sinngemäß
  anwendbar.
* **Fünf Wochen allein genügen nicht.** Fünf einzelne Ferienwochen ohne zwei zusammenhängende erfüllen Abs 2 nicht
  (`ohne_zwei_wochen_nicht`).
* **Meldepflichtige Krankheiten auch von Mitbewohnern.** § 16a Abs 4 lit b erfasst auch Krankheiten von Personen, die mit dem
  Kind im gemeinsamen Haushalt leben (`haushalt_ebenso`).

## Geltungsbeginn

§§ 15 und 16a in den genannten Fassungen gelten seit 1. September 2023. Die Vorfassung des § 15 (LKT40011274, 1. Jänner 2017
bis 31. August 2023) regelte statt der Ferien die Betreuung in den Hauptferien auf Bedarfsmeldung. Art II Abs 4 LGBl. Nr. 13/2023: Für am 1. September 2023
genehmigte Kinderkrippen gelten bis 31. August 2024 die bisherigen Bestimmungen (Eingabe `krippeAlt`). Die Funktionen mit Datum
geben für frühere Tage `offen` oder `none`; die Funktionen ohne Datum und ohne `krippeAlt` setzen die geltende Fassung und keine
solche Krippe voraus.

## Lesart

* **Wochen:** 7 Kalendertage; fünf Wochen sind 35, zwei Wochen 14 Tage. Ein Ferienblock ist eine Zahl zusammenhängender
  Kalendertage außerhalb der Einrichtung.
* **Verkürzung:** Ob die Ausnahme auch den zusammenhängenden Zweiwochenblock erfasst („die Ferienzeit“), sagt der Text nicht
  deutlich: ohne den Block ist eine gedeckte Verkürzung `offen`. Ihre drei
  Voraussetzungen (begründeter Ausnahmefall, Einverständnis der Trägerin, nur notwendiges Ausmaß) müssen alle vorliegen.
* **Zwei Wochen vorher** (§ 16a Abs 2): Der 14. Tag vor dem Termin ist der letzte; fällt er auf einen freien Tag, ist die
  Zeit zwischen dem vorangehenden Werktag und ihm `offen`.
* **„unverzüglich“** ist eine Wertung.

## Rechtsprechung

RIS-Suche nach dem Gesetzestitel bei VwGH, LVwG und VfGH (29. 12. 2026): keine Rechtssätze.
Ebenso ohne Treffer: die Abfragen nach den Normkürzeln ‚K-KBBG‘ und ‚K-KBG‘ bei VwGH, LVwG und VfGH (29. 12. 2026).

## Nicht modelliert

* Ob die Einrichtung in den Anwendungsbereich fällt (§ 1 Abs 3: etwa Praxiskindergärten, ganztägige Schulen, bloß stundenweise
  Betreuung): Die Funktionen setzen eine Einrichtung nach § 1 voraus.
* Die Vereinbarung der Ferienzeiten selbst (Abs 2 Satz 2). Eine eigene Strafe nennt § 57 dafür nicht; ob lit a (Betrieb, der
  diesem Gesetz widerspricht) einen Verstoß gegen §§ 15 oder 16a erfasst, ist offen und nicht modelliert.
* § 16a Abs 1 (Förderung der Zusammenarbeit) und Abs 2 „nach Tunlichkeit getrennt nach Gruppen“.
* Welche Krankheiten meldepflichtig sind (Epidemiegesetz): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16a K-KBBG (Kärnten): Kindergartenjahr, Ferien, Elternabend, Entwicklungsgespräch, Pflichten der Eltern | `ferienErfuellt`, `einladungRechtzeitig`, `entwicklungsgespraechPflicht`

namespace AustrianLawLean.KKBBG.Jahr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Erster Tag der Fassungen LKT40017876 und LKT40017857. -/
def modellBeginn : Datum := ⟨2023, 9, 1⟩

/-! ## § 15: Jahr und Ferien -/

/-- § 15 Abs 1: erster Tag des Kindergartenjahres, das im Kalenderjahr `jahr` beginnt. -/
def jahresbeginn (jahr : Nat) : Datum := ⟨jahr, 9, 1⟩

/-- § 15 Abs 1: spätester letzter Tag dieses Kindergartenjahres. -/
def jahresendeSpaetestens (jahr : Nat) : Datum := ⟨jahr + 1, 8, 31⟩

/-- § 15 Abs 1: Liegt der Tag im Kindergartenjahr, das in `jahr` beginnt, spätestens am letzten möglichen Tag? -/
def moeglichImJahr (jahr : Nat) (tag : Datum) : Bool :=
  Datum.le (jahresbeginn jahr) tag && Datum.le tag (jahresendeSpaetestens jahr)

/-- Voraussetzungen einer Verkürzung nach § 15 Abs 2 Satz 3. -/
structure Verkuerzung where
  begruendet : Wertung := .offen
  einverstaendnisTraegerin : Bool
  nurNotwendigesAusmass : Wertung := .offen

/-- § 15 Abs 2 Satz 3: Ist die Verkürzung gedeckt? -/
def Verkuerzung.gedeckt (v : Verkuerzung) : Wertung :=
  v.begruendet.und ((Wertung.ofBool v.einverstaendnisTraegerin).und v.nurNotwendigesAusmass)

/-- § 15 Abs 2 Satz 1: Summe der Kalendertage außerhalb der Einrichtung. -/
def summe (bloecke : List Nat) : Nat := bloecke.foldl (· + ·) 0

/-- § 15 Abs 2 Satz 1: Gibt es einen zusammenhängenden Block von mindestens zwei Wochen? -/
def hatZweiWochen (bloecke : List Nat) : Bool := bloecke.any (fun t => decide (14 ≤ t))

/-- Art II Abs 4 LGBl. Nr. 13/2023: Für am 1. September 2023 genehmigte Kinderkrippen gelten bis 31. August 2024 die
bisherigen Bestimmungen. -/
def altbestandKrippe (kinderkrippeAltbestand : Bool) (tag : Datum) : Bool :=
  kinderkrippeAltbestand && Datum.lt tag ⟨2024, 9, 1⟩

/-- § 15 Abs 2: Sind die Ferien erfüllt (mindestens fünf Wochen, davon durchgehend zwei)? Wird die Grundregel verfehlt, zählt
nur die Verkürzung nach Satz 3 (`none`: keine geltend gemacht). -/
def ferienErfuellt (stichtag : Datum) (krippeAlt : Bool) (bloecke : List Nat) (v : Option Verkuerzung) : Wertung :=
  if Datum.lt stichtag modellBeginn || altbestandKrippe krippeAlt stichtag then .offen
  else if decide (35 ≤ summe bloecke) && hatZweiWochen bloecke then .ja
  else match v with
    | none => .nein
    | some v => if hatZweiWochen bloecke then v.gedeckt else v.gedeckt.und .offen

/-! ## § 16a: Eltern -/

/-- § 16a Abs 2: Mindestzahl der Elternabende je Jahr. -/
def elternabendeJeJahr : Nat := 2

/-- § 16a Abs 2: Wurde die Mindestzahl eingehalten? -/
def genugElternabende (anzahl : Nat) : Bool := decide (elternabendeJeJahr ≤ anzahl)

/-- § 16a Abs 2 Satz 2: Ist die Einladung am Tag `einladung` für den Abend am `termin` rechtzeitig und in einer der genannten
Formen (Anschlag oder schriftlich)? -/
def einladungRechtzeitig (einladung termin : Datum) (krippeAlt anschlag schriftlich : Bool) : Wertung :=
  if Datum.lt einladung modellBeginn || termin.jahr < 2000 || altbestandKrippe krippeAlt einladung then .offen
  else if !(anschlag || schriftlich) then .nein
  else
    let spaetestens := Datum.toTag termin - 14
    (Ende.aus (vorangehenderWerktag argKalender spaetestens) spaetestens).rechtzeitig (Datum.toTag einladung)

/-- § 16a Abs 3 Satz 2: Ist das Entwicklungsgespräch verpflichtend? Sonst „kann“ die Pädagogin eines führen. -/
def entwicklungsgespraechPflicht (kindergarten pflichtjahr : Bool) : Bool := kindergarten && pflichtjahr

/-- § 16a Abs 4 lit b: Ist zu informieren? Eine meldepflichtige Krankheit beim Kind oder bei einer Person im gemeinsamen
Haushalt. -/
def krankheitsmeldungPflicht (kindKrank haushaltKrank : Bool) : Bool := kindKrank || haushaltKrank

/-- § 16a Abs 5 Satz 1: Dürfen Eltern als Aufsichtsperson eingesetzt werden? Nur wer bereit ist. Der Satz erfasst nur
Veranstaltungen außerhalb der Einrichtung und ihrer Liegenschaften; sonst sagt er nichts (`offen`). -/
def elternAufsichtZulaessig (bereit veranstaltungAusserhalb : Bool) : Wertung :=
  if !bereit then .nein else if veranstaltungAusserhalb then .ja else .offen

/-- § 16a Abs 5 Satz 2: Ist der Aufsichtsperson die schriftliche Information nachweislich zur Kenntnis gebracht? -/
def informationspflichtErfuellt (schriftlich nachweislich : Bool) : Bool := schriftlich && nachweislich

/-! ## Sätze -/

/-- Ohne einen zusammenhängenden Zweiwochenblock und ohne Ausnahme sind die Ferien nicht erfüllt, wie viele Tage es auch sind. -/
theorem ohne_zwei_wochen_nicht (t : Datum) (bloecke : List Nat) (ht : Datum.lt t modellBeginn = false)
    (h : hatZweiWochen bloecke = false) : ferienErfuellt t false bloecke none = .nein := by
  simp [ferienErfuellt, altbestandKrippe, ht, h]

/-- Eine Krankheit einer Person im Haushalt löst die Meldepflicht auch aus, wenn das Kind selbst gesund ist. -/
theorem haushalt_ebenso (k : Bool) : krankheitsmeldungPflicht k true = true := by
  cases k <;> rfl

/-! ## Beispiele -/

example : moeglichImJahr 2026 ⟨2027, 8, 31⟩ = true ∧ moeglichImJahr 2026 ⟨2027, 9, 1⟩ = false ∧
    moeglichImJahr 2026 ⟨2026, 8, 31⟩ = false := by decide
example : ferienErfuellt ⟨2026, 9, 1⟩ false [14, 21] none = .ja ∧ ferienErfuellt ⟨2026, 9, 1⟩ false [14, 20] none = .nein ∧
    ferienErfuellt ⟨2023, 8, 31⟩ false [14, 21] none = .offen ∧ ferienErfuellt ⟨2024, 8, 31⟩ true [14, 21] none = .offen ∧
    ferienErfuellt ⟨2024, 9, 1⟩ true [14, 21] none = .ja := by decide
example : ferienErfuellt ⟨2026, 9, 1⟩ false [7, 7, 7, 7, 7] none = .nein :=
  ohne_zwei_wochen_nicht _ _ (by decide) (by decide)
-- Verkürzung mit zusammenhängendem Zweiwochenblock: gedeckt. Ohne den Block `offen` (zwei Lesarten).
example : ferienErfuellt ⟨2026, 9, 1⟩ false [21] (some ⟨.ja, true, .ja⟩) = .ja ∧
    ferienErfuellt ⟨2026, 9, 1⟩ false [21] (some ⟨.ja, false, .ja⟩) = .nein ∧
    ferienErfuellt ⟨2026, 9, 1⟩ false [21] (some ⟨.ja, true, .offen⟩) = .offen ∧
    ferienErfuellt ⟨2026, 9, 1⟩ false [7, 7] (some ⟨.ja, true, .ja⟩) = .offen := by decide
example : genugElternabende 2 = true ∧ genugElternabende 1 = false := by decide
-- Elternabend am Donnerstag, 22. 10. 2026: spätester Tag 8. 10. (Donnerstag).
example : einladungRechtzeitig ⟨2026, 10, 8⟩ ⟨2026, 10, 22⟩ false true false = .ja ∧
    einladungRechtzeitig ⟨2026, 10, 9⟩ ⟨2026, 10, 22⟩ false true false = .nein ∧
    einladungRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 22⟩ false false false = .nein := by decide
-- Termin am Sonntag, 25. 10. 2026: der 14. Tag davor ist Sonntag, 11. 10.; Samstag, 10. 10., ja, Sonntag offen.
example : einladungRechtzeitig ⟨2026, 10, 10⟩ ⟨2026, 10, 25⟩ false false true = .ja ∧
    einladungRechtzeitig ⟨2026, 10, 11⟩ ⟨2026, 10, 25⟩ false false true = .offen ∧
    einladungRechtzeitig ⟨2026, 10, 12⟩ ⟨2026, 10, 25⟩ false false true = .nein := by decide
example : entwicklungsgespraechPflicht true true = true ∧ entwicklungsgespraechPflicht true false = false := by decide
example : krankheitsmeldungPflicht false true = true ∧ krankheitsmeldungPflicht false false = false := by decide
example : elternAufsichtZulaessig true true = .ja ∧ elternAufsichtZulaessig true false = .offen ∧
    elternAufsichtZulaessig false true = .nein := by decide
example : informationspflichtErfuellt true true = true ∧ informationspflichtErfuellt true false = false := by decide
example : einladungRechtzeitig ⟨2020, 1, 1⟩ ⟨2020, 3, 1⟩ false false false = .offen := by decide

end AustrianLawLean.KKBBG.Jahr
