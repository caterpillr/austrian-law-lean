import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Gleichbehandlungsgesetz 2021: Entgelttransparenz (§ 8c): Auskunft, Berichtspflicht, Entgeltgefälle, Abhilfe und gemeinsame Entgeltbewertung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001159). Quellen (RIS, Landesnormen, CC BY 4.0): § 8c (LOO40027062, seit
7. 6. 2026), § 2 Abs 8 bis 13 (LOO40027071, seit 19. 6. 2026; Begriffe, die § 8c verwendet). Umsetzung der Richtlinie (EU) 2023/970.

## Geltungsbeginn

§ 8c gilt seit dem 7. 6. 2026 (`gilt`). Für einen Vorgang davor ist das Modell nicht zu verwenden; die Berichtspflicht nach
§ 8c Abs 4 beginnt mit den Fristen ab 7. 6. 2027.

## Lesarten und Annahmen

* **Größe der Dienstgeberin oder des Dienstgebers.** Die Schwelle von 50 Bediensteten des § 8c Abs 1 (Informationen zur Entgeltentwicklung)
  ist nicht gerechnet; die Schwellen des Abs 4 (100, 150 und 250)
  zählen die Bediensteten. Ob die Zahl am Stichtag oder im Jahresdurchschnitt zählt, sagt der Wortlaut nicht; die Funktionen
  nehmen die Zahl als Eingabe (Lesart).
* **Entgeltgefälle.** § 2 Abs 9 misst es als Prozentsatz des durchschnittlichen Entgelts männlicher Bediensteter. Das Modell
  nimmt es in Hundertstel-Prozent als Zahl; der Abs 5 nennt 5 Prozent.
* **Die Korrekturfrist von sechs Monaten** (Abs 5) läuft ab der Berichterstattung über das Entgelt; die Berichterstattung ist
  die Eingabe.

## Befunde

* **Die Berichtspflicht hängt an der Zahl der Bediensteten, nicht an der Größe der Dienststelle.** Bei 250 und mehr Bediensteten
  jährlich, bei 150 bis 249 alle drei Jahre, jeweils ab dem 7. 6. 2027; bei 100 bis 149 erst ab dem 7. 6. 2031 und dann alle drei Jahre.
  Unter 100 Bediensteten entsteht keine Pflicht nach Abs 4 (`berichtFuer`).
* **Abhilfe ohne Schwelle, gemeinsame Entgeltbewertung erst ab 5 Prozent.** Bei nicht gerechtfertigten Unterschieden ist innerhalb
  angemessener Frist Abhilfe zu schaffen (§ 8c Abs 4 letzter Satz, `abhilfePflicht`); der Satz steht in Abs 4, dessen Berichtspflicht
  bei 100 Bediensteten beginnt, daher bleibt die Pflicht darunter offen (Lesart). Die gemeinsame Entgeltbewertung nach Abs 5 setzt
  eine Berichterstattung über das Entgelt, mindestens 5 Prozent in einer Gruppe und keine Korrektur binnen sechs Monaten voraus
  (`bewertungPflicht`).
* **Die Auskunft ist für Bedienstete binnen zwei Monaten zu erteilen.** Das ist die Höchstfrist des Abs 2, nicht eine Ausschlussfrist
  für die Bedienstete (`auskunftFrist`).

## Rechtsprechung

Abgefragt am 31. 12. 2026 im RIS: Justiz und Landesverwaltungsgerichte mit dem Titel des Gesetzes als Wortfolge, keine Treffer. Andere Schreibweisen und Abkürzungen,
Verwaltungsgerichtshof und Verfassungsgerichtshof sind nicht abgefragt. Zu den Lesarten dieses Moduls steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Die Berichtsinhalte nach Abs 4 Z 1 bis 7 (einzelne Kennzahlen): sie sind Berechnungen aus den Entgeltdaten, hier nicht gerechnet.
* Die gemeinsame Entgeltbewertung mit der beruflichen Interessenvertretung nach Abs 5 (Art und Umfang der Maßnahmen): Wertungen.
* Die Verpflichtung zur Information der Bediensteten nach Abs 1 und 3, die Barrierefreiheit und das Verbot, das Entgelt offenzulegen (§ 8c Abs 3): kein Rechenwert.
* Die Begriffsbestimmungen in § 2 Abs 12 und 13 (Entgeltquartile, gleichwertige Arbeit): als Eingaben, nicht gerechnet.
* Die Fristen des § 19 für die Ansprüche nach § 8c Abs 6: siehe `OoeGlBG/Fristen.lean`.

-/

-- Modultabelle: § 8c Abs 2, 4 bis 5 Oö. Gleichbehandlungsgesetz 2021 | `berichtFuer`, `bewertungPflicht`, `auskunftFrist`, `korrekturFrist`

namespace AustrianLawLean.OoeGlBG.Entgelttransparenz

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung des § 8c (7. 6. 2026). -/
def fassungAb : Datum := ⟨2026, 6, 7⟩

/-- Gilt § 8c für den Vorgang am Tag `d`? Davor nicht. -/
def gilt (d : Datum) : Bool := Datum.le fassungAb d

/-- Der Turnus des Berichts nach § 8c Abs 4: jährlich (250 und mehr) oder alle drei Jahre. -/
inductive Turnus where
  /-- Jedes Jahr. -/
  | jaehrlich
  /-- Alle drei Jahre. -/
  | alleDreiJahre
  deriving DecidableEq, Repr

/-- Die erste Berichtsfrist und der Turnus nach § 8c Abs 4, abhängig von der Zahl der Bediensteten `n` (Lesart: Stichtag). Der
Text nennt für 250 und mehr und für 150 bis 249 den 7. 6. 2027, für 100 bis 149 den 7. 6. 2031; unter 100 keine Pflicht. -/
def berichtFuer (n : Nat) : Option (Datum × Turnus) :=
  if 250 ≤ n then some (⟨2027, 6, 7⟩, .jaehrlich)
  else if 150 ≤ n then some (⟨2027, 6, 7⟩, .alleDreiJahre)
  else if 100 ≤ n then some (⟨2031, 6, 7⟩, .alleDreiJahre)
  else none

/-- Die Berichtsfrist für einen Vorgang am Tag `stichtag`; vor dem 7. 6. 2026 nicht gerechnet (`none`). -/
def berichtFuerAb (stichtag : Datum) (n : Nat) : Option (Datum × Turnus) :=
  if gilt stichtag then berichtFuer n else none

/-- Die Auskunft nach § 8c Abs 2 ist längstens innerhalb von zwei Monaten ab Antragstellung zu erteilen (Höchstfrist; ob ein freier Tag sie
verschiebt, ist im Wortlaut nicht geregelt und hier nicht gerechnet). Das Ende ist der Tag mit derselben Zahl zwei Monate später. -/
def auskunftFrist (antrag : Datum) : Datum := antrag.plusMonate 2

/-- Die Schwelle von 5 Prozent in Hundertstel-Prozent: ab 500 erfüllt das Gefälle die Voraussetzung des § 8c Abs 5. -/
def schwelleHundertstel : Nat := 500

/-- Die Abhilfepflicht nach § 8c Abs 4 letzter Satz: besteht ein Unterschied (`unterschied`), der nicht durch objektive,
geschlechtsneutrale Kriterien gerechtfertigt ist, ohne Schwelle für die Höhe. Unter 100 Bediensteten bleibt sie `offen`
(Lesart: der Satz steht in Abs 4, dessen Berichtspflicht dort beginnt), sofern sie nicht schon aus den Tatsachen entfällt. -/
def abhilfePflicht (bedienstete : Nat) (unterschied gerechtfertigt : Wertung) : Wertung :=
  match Wertung.und unterschied (Wertung.nicht gerechtfertigt) with
  | .nein => .nein
  | k => if bedienstete < 100 then .offen else k

/-- Die Pflicht zur gemeinsamen Entgeltbewertung nach § 8c Abs 5: nur wenn sich das Gefälle aus der Berichterstattung über das
Entgelt ergibt (`berichtErstattet`), dazu ein Gefälle ab 5 Prozent (`gefaelle` in Hundertstel-Prozent), das nicht durch objektive,
geschlechtsneutrale Kriterien gerechtfertigt ist (`gerechtfertigt`), und das nicht innerhalb von sechs Monaten ab der
Berichterstattung korrigiert wird (`korrigiert`). Liegt das Gefälle unter der Schwelle, ist die Pflicht sicher nicht gegeben (`nein`). -/
def bewertungPflicht (berichtErstattet : Bool) (gefaelle : Nat) (gerechtfertigt korrigiert : Wertung) : Wertung :=
  if !berichtErstattet || gefaelle < schwelleHundertstel then .nein
  else Wertung.und (Wertung.nicht gerechtfertigt) (Wertung.nicht korrigiert)

/-- Die Frist für die Korrektur: sechs Monate ab der Berichterstattung über das Entgelt (§ 8c Abs 5). -/
def korrekturFrist (berichterstattung : Datum) : Datum := berichterstattung.plusMonate 6

/-! ## Beispiele und Grenzfälle -/

/-- Grenzfälle der Berichtspflicht: 250 Bedienstete jährlich ab 7. 6. 2027, 249 alle drei Jahre ab 7. 6. 2027, 149 erst ab 7. 6. 2031,
99 keine Pflicht. -/
example : berichtFuer 250 = some (⟨2027, 6, 7⟩, .jaehrlich) := by decide +kernel
example : berichtFuer 249 = some (⟨2027, 6, 7⟩, .alleDreiJahre) := by decide +kernel
example : berichtFuer 149 = some (⟨2031, 6, 7⟩, .alleDreiJahre) := by decide +kernel
example : berichtFuer 99 = none := by decide +kernel

/-- Die Schwelle: 4,99 Prozent sind unter der Schwelle (`nein`), 5,00 Prozent ohne Rechtfertigung und ohne Korrektur (`ja`). -/
example : bewertungPflicht true 499 .nein .nein = .nein := rfl
example : bewertungPflicht false 500 .nein .nein = .nein := rfl
example : bewertungPflicht true 500 .nein .nein = .ja := rfl
example : abhilfePflicht 100 .ja .nein = .ja := rfl
example : abhilfePflicht 99 .ja .nein = .offen := rfl
example : abhilfePflicht 100 .nein .nein = .nein := rfl
example : abhilfePflicht 100 .ja .ja = .nein := rfl
example : abhilfePflicht 50 .nein .offen = .nein := rfl
example : abhilfePflicht 100 .offen .nein = .offen := rfl

/-- Eine Rechtfertigung oder eine Korrektur innerhalb der Frist nimmt die Pflicht zur gemeinsamen Bewertung weg, auch bei 5 Prozent. -/
example : bewertungPflicht true 500 .ja .nein = .nein := rfl
example : bewertungPflicht true 500 .nein .ja = .nein := rfl

/-- Offene Rechtfertigung: ohne Korrektur bleibt es `offen`, nicht `ja`. -/
example : bewertungPflicht true 500 .offen .nein = .offen := rfl

/-- Auskunft am 31. 1. 2027: die Höchstfrist endet am 31. 3. 2027 (zwei Monate, Tag 31 bleibt erhalten). -/
example : auskunftFrist ⟨2027, 1, 31⟩ = ⟨2027, 3, 31⟩ := by decide +kernel

/-- Korrekturfrist: Bericht am 15. 8. 2027, Ende 15. 2. 2028. -/
example : korrekturFrist ⟨2027, 8, 15⟩ = ⟨2028, 2, 15⟩ := by decide +kernel

/-- Vor dem 7. 6. 2026 gilt § 8c nicht. -/
example : gilt ⟨2026, 6, 6⟩ = false := by decide +kernel
example : gilt ⟨2026, 6, 7⟩ = true := by decide +kernel

end AustrianLawLean.OoeGlBG.Entgelttransparenz
