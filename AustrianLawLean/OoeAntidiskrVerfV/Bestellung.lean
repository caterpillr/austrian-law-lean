import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Verordnung über das Verfahren der Bestellung der Leiterin oder des Leiters der Antidiskriminierungsstelle: Ausschreibung, Bewerbungsfrist, Stellungnahme

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20000367). Quellen (RIS, Landesnormen, CC BY 4.0): § 1 (LOO40009233, seit
28. 11. 2008; davor die Fassung von 2005), § 4 (LOO40009235, seit 28. 11. 2008; davor zwei Fassungen von 2005), §§ 2, 3, 5 und 6 ohne
Fassungsgrenze im Modell.

## Geltungsbeginn

Die Fassung der §§ 1 und 4 gilt seit dem 28. 11. 2008 (LGBl. Nr. 109/2008). Für einen Vorgang davor gibt die Funktion `none`
zurück (`gilt`): die Fassung von 2005 ist nicht modelliert. Die §§ 2, 3, 5 und 6 haben im Modell keine Fassungsgrenze, weil
ihr Text ohne Zeitangabe ist; § 2 enthält nur Voraussetzungen, die hier nicht gerechnet werden.

## Lesarten und Annahmen

* **Ausschreibung zum Ende der Funktionsdauer (§ 1 Abs 1 Satz 2).** Das Fenster ‚innerhalb von drei Monaten vor deren Ablauf‘ ist
  als Lesart gerechnet: die Ausschreibung liegt am Tag `aus` im Fenster, wenn `aus` nicht nach dem Ablauf liegt und der Ablauf
  nicht nach den drei Monaten ab `aus` liegt (`Datum.plusMonate`, Klemmregel: am Monatsende). Sagt der Text zum Anfangstag
  des Fensters nichts Weiteres, ist das die Annahme.
* **Ereignis-Ausschreibung (§ 1 Abs 1 Satz 3).** ‚innerhalb von vier Wochen nach‘ rechnet ab dem Tag nach dem Ereignis: das Ende
  ist der 28. Tag nach dem Ereignis (Annahme: der Tag des Ereignisses zählt nicht). Der Text nennt keine Folge einer verspäteten
  Ausschreibung; die Frist ist eine Ordnungsvorschrift und kein Ausschlussgrund.
* **Bewerbungsfrist (§ 1 Abs 3).** ‚mindestens drei Wochen ab dem Tag der Verlautbarung‘: ob der Tag der Verlautbarung mitzählt,
  sagt der Wortlaut nicht. Zählt er mit, ist das Ende am 20. Tag nach der Verlautbarung genug; zählt er nicht, erst am 21. Tag.
  Dazwischen liegt eine offene Lesart (`bewerbungsfristWertung`).
* **Stellungnahme (§ 4 Abs 1 Satz 2).** Geschuldet ist eine angemessene Frist, die acht Wochen nicht überschreiten darf. Was angemessen
  ist, ist eine Eingabe (Voreinstellung offen); nach acht Wochen ist die Antwort `nein`. Ob ein freier Tag das Ende verschiebt, ist
  offen (`rechtzeitigMitOderOhneVerschiebung`).
* **Funktionsende.** `funktionsende` ist der Jahrestag des Beginns sechs Jahre später; ob der letzte Amtstag der Tag davor ist, sagt der
  Text nicht.

## Befunde

* **Die Funktionsdauer ist sechs Jahre; die Ausschreibung kann vor dem Ende beginnen.** Nach § 1 Abs 1 Satz 1 sind sechs Jahre
  ab Beginn auszuschreiben; das Fenster reicht bis drei Monate vor dem Ablauf. Eine Ausschreibung drei Monate und einen Tag vor dem
  Ablauf liegt außerhalb des Fensters (`regulaerImFenster`, Grenzfall im Beispiel).
* **Die Bewerbungsfrist kann bei der gesetzlichen Mindestfrist ein Tag knapp sein.** Die Verlautbarung in der Amtlichen Linzer Zeitung
  ist der maßgebliche Tag (§ 1 Abs 2 und 3); das Modell kennt nur den Tag der Verlautbarung, nicht den Tag des Erscheinens.

## Rechtsprechung

Keine Rechtsprechung zu dieser Verordnung abgefragt.

## Nicht modelliert

* Die Zusammensetzung der Begutachtungskommission und die Stimmrechte (§ 4 Abs 2 und 3): kein Rechenwert.
* Die persönlichen und fachlichen Voraussetzungen (§ 2): Wertungen über Eignung, nicht im Modell.
* Die Form der Bewerbungsgesuche (§ 3) und die Rückgabe der Unterlagen (§ 5 Abs 2): ohne Frist, ohne Rechtsfolge zu rechnen.
* Die Vertraulichkeit der Bewerbungen (§ 4 Abs 4) und die fehlende Parteistellung (§ 5 Abs 1).
* Das Inkrafttreten (§ 6): der Tag der Kundmachung, nicht im Modell gerechnet.
-/

-- Modultabelle: § 1 Abs 1 bis 3, § 4 Abs 1 der Verordnung (Oö. Antidiskriminierungsstelle) | `regulaerImFenster`, `ausschreibungEnde`, `bewerbungsfristWertung`, `stellungnahmeRechtzeitig`

namespace AustrianLawLean.OoeAntidiskrVerfV

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Der Tag, an dem die Fassung der §§ 1 und 4 in Kraft getreten ist (LGBl. Nr. 109/2008). -/
def fassungAb : Datum := ⟨2008, 11, 28⟩

/-- Gilt die Fassung für den Vorgang am Tag `d`? Davor ist die Fassung von 2005 nicht modelliert. -/
def gilt (d : Datum) : Bool := Datum.le fassungAb d

/-- Ende der Funktionsdauer nach § 1 Abs 1 Satz 1: sechs Jahre ab dem Beginn der Funktion. -/
def funktionsende (beginn : Datum) : Datum := beginn.plusJahre 6

/-- Die Ausschreibung zum Ende der Funktionsdauer liegt am Tag `aus` im Fenster des § 1 Abs 1 Satz 2 (innerhalb von drei Monaten vor
dem Ablauf `ablauf`): `aus` liegt nicht nach dem Ablauf, und der Ablauf liegt nicht nach den drei Monaten ab `aus` (Lesart). -/
def regulaerImFenster (aus ablauf : Datum) : Bool :=
  Datum.le aus ablauf && Datum.le ablauf (aus.plusMonate 3)

/-- Spätester Tag der Ausschreibung nach Enthebung oder vorzeitigem Ausscheiden (§ 1 Abs 1 Satz 3): der 28. Tag nach dem Ereignis.
Ordnungsvorschrift, die Folge nennt der Text nicht. -/
def ausschreibungEnde (ereignis : Datum) : Datum := ereignis.plusTage 28

/-- Das Ende der Ausschreibung nach Enthebung oder Ausscheiden, wenn der Vorgang am Tag `stichtag` liegt; vor 28. 11. 2008 nicht gerechnet. -/
def ausschreibungEndeAb (stichtag ereignis : Datum) : Option Datum :=
  if gilt stichtag then some (ausschreibungEnde ereignis) else none

/-- Bewerbungsfrist nach § 1 Abs 3 (mindestens drei Wochen ab der Verlautbarung): `ja` ab dem 21. Tag nach der Verlautbarung, `offen` am
20. Tag (Lesart, ob der Tag der Verlautbarung mitzählt), sonst `nein`. -/
def bewerbungsfristWertung (verlautbarung ende : Datum) : Wertung :=
  if Datum.le (verlautbarung.plusTage 21) ende then .ja
  else if Datum.le (verlautbarung.plusTage 20) ende then .offen
  else .nein

/-- Die Stellungnahme nach § 4 Abs 1 Satz 2: rechtzeitig, wenn der Tag `tag` in der angemessenen Frist liegt (`angemessen`) und die acht
Wochen (56 Tage) ab `uebermittlung` nicht überschritten sind. -/
def stellungnahmeRechtzeitig (uebermittlung tag : Datum) (angemessen : Wertung := .offen) : Wertung :=
  Wertung.und angemessen (rechtzeitigMitOderOhneVerschiebung (uebermittlung.plusTage 56) tag)

/-! ## Beispiele und Grenzfälle -/

/-- Ablauf 1. 10. 2033 (Beginn 1. 10. 2027): das Fenster beginnt am 1. 7. 2033. -/
example : regulaerImFenster ⟨2033, 7, 1⟩ ⟨2033, 10, 1⟩ = true := by decide

/-- Eine Ausschreibung am 30. 6. 2033 liegt davor. -/
example : regulaerImFenster ⟨2033, 6, 30⟩ ⟨2033, 10, 1⟩ = false := by decide

/-- Ausschreibung nach dem Ablauf: nicht im Fenster. -/
example : regulaerImFenster ⟨2033, 10, 2⟩ ⟨2033, 10, 1⟩ = false := by decide

/-- Ereignis am 15. 3. 2030: die Ausschreibung ist spätestens am 12. 4. 2030 (28 Tage später). -/
example : ausschreibungEnde ⟨2030, 3, 15⟩ = ⟨2030, 4, 12⟩ := by decide +kernel

/-- Verlautbarung am 10. 5. 2030: Bewerbungsende am 31. 5. 2030 ist ‚ja‘ (21 Tage), am 30. 5. 2030 ‚offen‘ (20 Tage). -/
example : bewerbungsfristWertung ⟨2030, 5, 10⟩ ⟨2030, 5, 31⟩ = .ja := by decide
example : bewerbungsfristWertung ⟨2030, 5, 10⟩ ⟨2030, 5, 30⟩ = .offen := by decide
example : bewerbungsfristWertung ⟨2030, 5, 10⟩ ⟨2030, 5, 29⟩ = .nein := by decide

/-- Die Fassung gilt seit 28. 11. 2008; davor gilt sie nicht. -/
example : gilt ⟨2008, 11, 28⟩ = true := by decide
example : gilt ⟨2008, 11, 27⟩ = false := by decide

/-- Übermittlung am 1. 3. 2030: acht Wochen enden am 26. 4. 2030. Am 20. 4. ist offen, ob die Frist noch angemessen ist; am 1. 6. ist sie
jedenfalls überschritten. -/
example : stellungnahmeRechtzeitig ⟨2030, 3, 1⟩ ⟨2030, 4, 20⟩ = .offen := by decide +kernel
example : stellungnahmeRechtzeitig ⟨2030, 3, 1⟩ ⟨2030, 4, 20⟩ .ja = .ja := by decide +kernel
example : stellungnahmeRechtzeitig ⟨2030, 3, 1⟩ ⟨2030, 6, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.OoeAntidiskrVerfV
