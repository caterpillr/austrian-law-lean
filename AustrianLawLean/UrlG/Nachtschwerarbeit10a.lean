import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrlG.Ersatzleistung

/-!
# Zusatzurlaub bei Nachtschwerarbeit (§ 10a UrlG)

Wer im Arbeitsjahr mindestens 50-mal in der Nacht schwer gearbeitet hat, bekommt zwei Werktage zusätzlich, nach fünf Jahren
vier und nach fünfzehn Jahren sechs. Dazu die Ausnahme ab 40 Nächten, ein weiterer Tag für weitere 50 Nächte, die Zahlung am
Ende des Arbeitsverhältnisses und das Weiterbehalten nach Unfall oder Berufskrankheit.

**Befund:** Ein nicht volles Jahr bei einem früheren Arbeitgeber zählt voll, wenn die Voraussetzungen erfüllt waren; ist das
nicht bekannt, bleibt die Stufe offen (`nichtvolle_jahre_zaehlen`).

**Befund:** Wurde der Zusatzurlaub nur in einem früheren Jahr erworben, ist der weitere Tag offen (`weiterer_tag_offen`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, UrlG (Gesetzesnummer `10008376`): § 10a (`NOR40144615`),
§ 10 (`NOR40247600`).

Zitate:
* **§ 10a Abs 1 UrlG:** „Der Anspruch auf Zusatzurlaub erhöht sich auf vier Werktage, wenn sie fünf Jahre, und auf sechs
  Werktage, wenn sie 15 Jahre solche Arbeiten geleistet haben.“
* **§ 10a Abs 1a UrlG:** „wenn er in diesem und im unmittelbar vorangegangenen Urlaubsjahr insgesamt mindestens 100mal
  Nachtschwerarbeit geleistet hat.“
* **§ 10a Abs 1c UrlG:** „Drei Jahre nach Ablauf des Urlaubsjahres, in dem Nachtschwerarbeit geleistet wurde, ist diese
  Nachtschwerarbeit bei der Berechnung eines Zusatzurlaubs nach Abs. 1b nicht mehr heranzuziehen.“
* **§ 10a Abs 7 UrlG:** „Die Entschädigung gebührt nicht, wenn der Arbeitnehmer ohne wichtigen Grund vorzeitig austritt.“
* **§ 10a Abs 8 UrlG:** „Dem Arbeitnehmer gebührt eine Abfindung in der Höhe des halben Urlaubsentgelts, wenn er im
  Arbeitsjahr mindestens 25mal Nachtschwerarbeit geleistet hat und das Arbeitsverhältnis durch Kündigung seitens des
  Arbeitgebers, einvernehmliche Lösung oder durch den Tod des Arbeitnehmers endet, sofern die Voraussetzung des § 2 Abs. 2
  erfüllt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, OGH, Rechtssätze zu § 10a (2 Treffer):

* OGH **RS0118762** (`ECLI:AT:OGH0002:2004:RS0118762`): »Anspruch auf Zusatzurlaub nach § 10a UrlG haben jene Arbeitnehmer,
  die unter das UrlG fallen, bei Vorliegen der im NSchG legaldefinierten Nachtschwerarbeitskriterien, ohne dass die
  betreffenden Arbeitnehmer von der Geltung des NSchG erfasst sein müssen. Die in § 15 Abs 2 PTSG zweiter Satz geregelte
  Ausnahme von der Anwendung des NSchG hindert daher die Anwendung des § 10a UrlG auf Arbeitnehmer der ausgegliederten
  Unternehmen der Post nicht.«
* OGH **RS0133218** (`ECLI:AT:OGH0002:2020:RS0133218`): »Mit dem im Kollektivvertrag für Arbeiter und Arbeiterinnen in der
  Papierindustrie vom 4.12.1998 vorgesehenen Urlaubsanspruch soll auch ein allfälliger Zusatzurlaub nach § 10a UrlG abgedeckt
  sein.«

## Annahmen

* Ob eine Arbeit Nachtschwerarbeit ist (Nachtschwerarbeitsgesetz, Verordnung oder Kollektivvertrag) und wie oft sie geleistet
  wurde, sind Eingaben.
* Abs 6 Satz 2 mit Abs 5: Ein nicht volles Arbeitsjahr aus einem früheren Arbeitsverhältnis (ab sechs Monaten) zählt voll,
  wenn die Voraussetzungen erfüllt waren (Eingabe `restjahrErfuellt`). Wie angefangene Jahre aus verschiedenen
  Arbeitsverhältnissen zusammenzurechnen sind, sagt der Text nicht: Ohne erfüllte Voraussetzungen zählt die Summe der Monate in
  vollen Jahren.
* Abs 1b: Der Text verlangt Nachtschwerarbeit „zusätzlich zu“ solcher, die zu einem Zusatzurlaub geführt hat, nennt aber kein
  Urlaubsjahr. Besteht der Grundanspruch im selben Jahr, ist der Tag geschuldet; nur in früheren Jahren: offen.
* Abs 1c Satz 3: „Drei Jahre nach Ablauf“ wird so gelesen, dass Arbeit aus dem Urlaubsjahr j bis zum Ende des Urlaubsjahres
  j+3 zählt.
* Abs 8: Ist der Anspruch auf Zusatzurlaub schon entstanden, gilt Abs 7; ob daneben die Abfindung zusteht, ist offen.
* Abs 8: Das halbe Urlaubsentgelt ist ein Bruch; wie auf Cent gerundet wird, sagt das Gesetz nicht.

## Nicht modelliert

Ob ein Kollektivvertrag den Zusatzurlaub schon abdeckt (RS0133218), ist nicht gerechnet. Ob bei unberechtigtem Austritt wegen
des Unionsrechts doch eine Entschädigung zusteht, ist nicht entschieden.

* @nicht-modelliert 10008376/p10a/abs9/satz2: kein Rechtssatz, die Überschrift „Pfändungsschutz“ des folgenden Paragrafen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 10a UrlG, OGH RS0118762, RS0133218 | `nichtvolle_jahre_zaehlen`, `ab_vierzig_braucht_hundert`, `abfindung_nur_in_drei_faellen`

namespace AustrianLawLean.UrlG.Nachtschwerarbeit10a

open Grundlagen.Wertung
open UrlG.Ersatzleistung (Beendigung)

/-- § 10a Abs 1 Satz 2: Werktage Zusatzurlaub nach den Jahren mit solcher Arbeit.
@key 10008376/p10a/abs1/satz2 -/
def stufe (jahre : Nat) : Nat := if 15 ≤ jahre then 6 else if 5 ≤ jahre then 4 else 2

/-- Eine Zeit mit solcher Arbeit bei einem früheren Arbeitgeber im Inland. -/
structure Fremdzeit where
  monate : Nat
  /-- Waren auch im nicht vollen Arbeitsjahr die Voraussetzungen der Abs 1 und 5 erfüllt? -/
  restjahrErfuellt : Wertung
  deriving DecidableEq, Repr

/-- Die Jahre einer Zeit ab sechs Monaten: volle Jahre, dazu eines für ein angefangenes, wenn `zaehltRest`. -/
def fremdJahre (z : Fremdzeit) (zaehltRest : Bool) : Nat :=
  if 6 ≤ z.monate then z.monate / 12 + (if z.monate % 12 != 0 && zaehltRest then 1 else 0) else 0

/-- Die anrechenbaren fremden Jahre, höchstens fünf. `rest` sagt, welche angefangenen Jahre mitzählen. -/
def fremdSumme (zeiten : List Fremdzeit) (rest : Wertung → Bool) : Nat :=
  min (max (((zeiten.filter (fun z => 6 ≤ z.monate)).map (·.monate)).foldl (· + ·) 0 / 12)
    ((zeiten.map (fun z => fremdJahre z (rest z.restjahrErfuellt))).foldl (· + ·) 0)) 5

/-- § 10a Abs 3, 5 und 6: Jahre mit solcher Arbeit. `eigeneJahre` sind Arbeitsjahre beim selben Arbeitgeber, in denen die
Voraussetzungen erfüllt waren (auch nicht volle, Abs 6 Satz 2). Zeiten bei anderen Arbeitgebern zählen ab sechs Monaten je
Zeit, zusammen höchstens fünf Jahre; ein angefangenes Jahr, das die Voraussetzungen erfüllt, voll. `none`: Von einer offenen
Voraussetzung hängt die Zahl ab.
@key 10008376/p10a/abs3, 10008376/p10a/abs5, 10008376/p10a/abs6/satz1, 10008376/p10a/abs6/satz2 -/
def jahreMitNachtschwerarbeit (eigeneJahre : Nat) (fremde : List Fremdzeit) : Option Nat :=
  let unten := fremdSumme fremde (fun w => w == .ja)
  let oben := fremdSumme fremde (fun w => w != .nein)
  if unten = oben then some (eigeneJahre + unten) else none

/-- § 10a Abs 1, 1a: Entsteht der Zusatzurlaub? `n` Nächte in diesem Jahr, `vorjahr` im unmittelbar vorangegangenen. Ab 50
Nächten ja; ab 40, wenn beide Jahre zusammen mindestens 100 haben.
@key 10008376/p10a/abs1/satz1, 10008376/p10a/abs1a -/
def anspruchEntsteht (n vorjahr : Nat) : Bool := decide (50 ≤ n) || (decide (40 ≤ n) && decide (100 ≤ n + vorjahr))

/-- Zusatzurlaub in Werktagen. -/
def zusatzurlaubWerktage (n vorjahr jahre : Nat) : Nat := if anspruchEntsteht n vorjahr then stufe jahre else 0

/-- § 10a Abs 1b, 1c: Ein weiterer Tag, wenn zusätzlich zu der schon für einen Zusatzurlaub verwendeten Nachtschwerarbeit noch
mindestens 50-mal dazukommt. Die Liste nennt je Urlaubsjahr die noch nicht verwendeten Nächte (nur einmal, Satz 2); Nächte aus
künftigen Jahren und solche, deren Urlaubsjahr mehr als drei Jahre zurückliegt, zählen nicht (Satz 3). Höchstens ein Tag je
Jahr (Satz 1). `grundImJahr`: Zusatzurlaub nach Abs 1 oder 1a in diesem Urlaubsjahr; `grundFrueher`: nur in einem früheren.
`none`: Ob das genügt, sagt der Text nicht.
@key 10008376/p10a/abs1b, 10008376/p10a/abs1c/satz1, 10008376/p10a/abs1c/satz2, 10008376/p10a/abs1c/satz3 -/
def weitererTag (grundImJahr grundFrueher : Bool) (urlaubsjahr : Nat) (unverbraucht : List (Nat × Nat)) : Option Nat :=
  if decide (50 ≤ ((unverbraucht.filter (fun p => decide (p.1 ≤ urlaubsjahr) && decide (urlaubsjahr ≤ p.1 + 3))).map (·.2)).foldl
      (· + ·) 0) then
    if grundImJahr then some 1 else if grundFrueher then none else some 0
  else some 0

/-- § 10a Abs 2: Schließt Abs 2 eine Bestimmung für den Zusatzurlaub aus? `some false` bei § 3 Abs 2 bis 4 und den §§ 9, 10
und 14; sonst `none`, da Abs 2 dazu nichts sagt. `abs` ist bei § 3 der Absatz, bei §§ 9, 10 und 14 ohne Bedeutung.
@key 10008376/p10a/abs2 -/
def giltFuerZusatzurlaub (paragraf abs : Nat) : Option Bool :=
  if (paragraf == 3 && decide (2 ≤ abs) && decide (abs ≤ 4)) || paragraf == 9 || paragraf == 10 || paragraf == 14 then some false
  else none

/-- § 10a Abs 4: Nächte aus dem unmittelbar vorangegangenen Arbeitsverhältnis beim selben Arbeitgeber zählen mit, wenn sie
nicht abgefunden sind, die Unterbrechung eine nach § 3 Abs 1 ist und § 2 Abs 2 erfüllt ist.
@key 10008376/p10a/abs4 -/
def angerechneteNaechte (vorher : Nat) (abgefunden unterbrechungNachPara3 paragraf2Abs2 : Bool) : Nat :=
  if !abgefunden && unterbrechungNachPara3 && paragraf2Abs2 then vorher else 0

/-- § 10a Abs 7: Entschädigung in Höhe des noch ausstehenden Urlaubsentgelts, wenn das Verhältnis nach Entstehen und vor
Verbrauch endet; nicht bei Austritt ohne wichtigen Grund.
@key 10008376/p10a/abs7/satz1, 10008376/p10a/abs7/satz2, 10008376/p10/abs6 -/
def entschaedigungCent (entstanden : Bool) (ende : Beendigung) (ausstehendCent : Nat) : Nat :=
  if entstanden && ende != .unberechtigterAustritt then ausstehendCent else 0

/-- § 10a Abs 8: Abfindung, halbes Urlaubsentgelt als Bruch (Zähler, 2). Nur bei Kündigung durch den Arbeitgeber,
einvernehmlicher Lösung oder Tod, mindestens 25 Nächten im Arbeitsjahr und erfüllter Voraussetzung des § 2 Abs 2. `none`: Ob
neben dem schon entstandenen Anspruch eine Abfindung zusteht, ist offen.
@key 10008376/p10a/abs8 -/
def abfindung (entstanden : Bool) (naechte : Nat) (paragraf2Abs2 : Bool) (ende : Beendigung) (entgeltCent : Nat) :
    Option (Nat × Nat) :=
  if 25 ≤ naechte && paragraf2Abs2 &&
      (ende = .kuendigungArbeitgeber || ende = .einvernehmlich || ende = .tod) then
    if entstanden then none else some (entgeltCent, 2)
  else some (0, 2)

/-- § 10a Abs 9 Satz 1: Wer in 20 Arbeitsjahren Anspruch hatte und wegen Berufskrankheit oder Arbeitsunfall keine
Nachtschwerarbeit mehr leisten kann, behält den zuletzt zustehenden Zusatzurlaub; sonst `none` (die Regel gibt nichts).
@key 10008376/p10a/abs9/satz1 -/
def weiterbehalten (jahreMitAnspruch : Nat) (berufskrankheitOderUnfall : Bool) (zuletztWerktage : Nat) : Option Nat :=
  if 20 ≤ jahreMitAnspruch && berufskrankheitOderUnfall then some zuletztWerktage else none

/-! ### Sätze -/

/-- Stufen: unter 5 Jahren 2, ab 5 Jahren 4, ab 15 Jahren 6 Werktage. -/
theorem nacht_stufen : stufe 4 = 2 ∧ stufe 5 = 4 ∧ stufe 14 = 4 ∧ stufe 15 = 6 := by decide

/-- Zwischen 40 und 49 Nächten zählt nur, wer in zwei Jahren mindestens 100 hat. Mit 40 Nächten braucht es 60 im Vorjahr, mit 49
braucht es 51; unter 40 hilft auch ein starkes Vorjahr nicht. -/
theorem ab_vierzig_braucht_hundert :
    anspruchEntsteht 40 60 = true ∧ anspruchEntsteht 40 59 = false ∧ anspruchEntsteht 49 51 = true ∧
    anspruchEntsteht 49 50 = false ∧ anspruchEntsteht 39 200 = false ∧ anspruchEntsteht 50 0 = true := by decide

/-- Mehr Nächte nehmen nie einen Anspruch weg. -/
theorem mehr_naechte_nie_weniger (a b v j : Nat) (h : a ≤ b) :
    zusatzurlaubWerktage a v j ≤ zusatzurlaubWerktage b v j := by
  unfold zusatzurlaubWerktage
  split
  · rename_i ha
    have hb : anspruchEntsteht b v = true := by
      simp only [anspruchEntsteht, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at ha ⊢
      omega
    rw [ite_eq_left hb]
    exact Nat.le_refl _
  · exact Nat.zero_le _

/-- Die Nächte aus 2026 zählen noch im Urlaubsjahr 2029, nicht mehr 2030; Nächte aus künftigen Jahren zählen nicht. -/
theorem verfall_nach_drei_jahren :
    weitererTag true false 2029 [(2026, 50)] = some 1 ∧ weitererTag true false 2030 [(2026, 50)] = some 0 ∧
    weitererTag true false 2026 [(2030, 50)] = some 0 ∧ weitererTag true false 2026 [(2026, 50)] = some 1 := by decide

/-- Nie mehr als ein Tag; ohne jeden Zusatzurlaub kein Tag. -/
theorem weiterer_tag_hoechstens_einer (g f : Bool) (j : Nat) (l : List (Nat × Nat)) :
    (∀ n, weitererTag g f j l = some n → n ≤ 1) ∧ weitererTag false false j l = some 0 := by
  unfold weitererTag
  constructor
  · intro n h
    repeat' split at h
    all_goals (simp only [Option.some.injEq, reduceCtorEq] at h; try omega)
  · split <;> simp

/-- Nur ein früherer Zusatzurlaub: offen, sobald die 50 Nächte erreicht sind; darunter kein Tag. -/
theorem weiterer_tag_offen :
    weitererTag false true 2027 [(2026, 50)] = none ∧ weitererTag false true 2027 [(2026, 49)] = some 0 := by decide

/-- Die Abfindung gibt es nur bei Kündigung durch den Arbeitgeber, einvernehmlicher Lösung oder Tod. Beim eigenen Ausscheiden
und bei Zeitablauf nicht. -/
theorem abfindung_nur_in_drei_faellen :
    abfindung false 25 true .kuendigungArbeitgeber 1001 = some (1001, 2) ∧
    abfindung false 25 true .einvernehmlich 1001 = some (1001, 2) ∧
    abfindung false 25 true .tod 1001 = some (1001, 2) ∧
    abfindung false 25 true .kuendigungArbeitnehmer 1001 = some (0, 2) ∧
    abfindung false 25 true .zeitablauf 1001 = some (0, 2) ∧
    abfindung false 24 true .tod 1001 = some (0, 2) ∧
    abfindung true 50 true .tod 1001 = none := by decide

/-- Bei Austritt ohne wichtigen Grund gibt es keine Entschädigung, bei eigener Kündigung schon. -/
theorem nacht_entschaedigung_beispiele :
    entschaedigungCent true .unberechtigterAustritt 500 = 0 ∧ entschaedigungCent true .kuendigungArbeitnehmer 500 = 500 ∧
    entschaedigungCent false .kuendigungArbeitnehmer 500 = 0 := by decide

/-- Fremde Zeiten unter sechs Monaten zählen nicht, mehr als fünf Jahre auch nicht. -/
theorem fremdzeiten_begrenzt :
    jahreMitNachtschwerarbeit 0 [⟨5, .ja⟩, ⟨5, .ja⟩, ⟨5, .ja⟩] = some 0 ∧
    jahreMitNachtschwerarbeit 0 [⟨120, .nein⟩] = some 5 ∧ jahreMitNachtschwerarbeit 10 [⟨60, .nein⟩] = some 15 ∧
    jahreMitNachtschwerarbeit 0 [⟨54, .ja⟩, ⟨7, .ja⟩] = some 5 := by decide

/-- Vier eigene Jahre und elf fremde Monate mit erfüllten Voraussetzungen ergeben fünf Jahre und damit 4 statt 2 Werktage; sind
die Voraussetzungen nicht erfüllt, bleiben es vier Jahre; unbekannt: offen. -/
theorem nichtvolle_jahre_zaehlen :
    jahreMitNachtschwerarbeit 4 [⟨11, .ja⟩] = some 5 ∧ stufe 5 = 4 ∧
    jahreMitNachtschwerarbeit 4 [⟨11, .nein⟩] = some 4 ∧ stufe 4 = 2 ∧
    jahreMitNachtschwerarbeit 4 [⟨11, .offen⟩] = none ∧ jahreMitNachtschwerarbeit 4 [⟨12, .offen⟩] = some 5 := by decide

/-- Zwei Zeiten von je sechs Monaten: zusammen ein volles Jahr; erfüllen beide die Voraussetzungen, zwei. Ein offener Rest, der
nichts ändert (schon fünf Jahre), bleibt ohne Folge. -/
theorem jahre_aus_zwei_zeiten :
    jahreMitNachtschwerarbeit 4 [⟨6, .nein⟩, ⟨6, .nein⟩] = some 5 ∧
    jahreMitNachtschwerarbeit 4 [⟨6, .ja⟩, ⟨6, .ja⟩] = some 6 ∧ jahreMitNachtschwerarbeit 12 [] = some 12 ∧
    jahreMitNachtschwerarbeit 0 [⟨66, .offen⟩] = some 5 := by decide

/-- Ausgeschlossen sind genau § 3 Abs 2 bis 4 und die §§ 9, 10 und 14; über alles andere sagt Abs 2 nichts. -/
theorem zusatzurlaub_ausschluesse :
    [(2, 3), (3, 1), (3, 2), (3, 4), (3, 5), (8, 2), (9, 1), (10, 1), (11, 2), (14, 1), (15, 1), (99, 1)].map
      (fun p => giltFuerZusatzurlaub p.1 p.2) =
    [none, none, some false, some false, none, none, some false, some false, none, some false, none, none] := by decide

/-- Frühere Nächte zählen nur, wenn alle drei Voraussetzungen vorliegen; Weiterbehalten erst nach 20 Jahren mit Anspruch. -/
theorem anrechnung_und_weiterbehalten :
    angerechneteNaechte 30 false true true = 30 ∧ angerechneteNaechte 30 true true true = 0 ∧
    angerechneteNaechte 30 false false true = 0 ∧ angerechneteNaechte 30 false true false = 0 ∧
    weiterbehalten 20 true 6 = some 6 ∧ weiterbehalten 19 true 6 = none ∧ weiterbehalten 20 false 6 = none := by decide

/-- Zwei volle Jahre sind zwei Jahre, mit oder ohne angefangenes. -/
theorem fremdjahre_volle : fremdJahre ⟨24, .nein⟩ false = 2 ∧ fremdJahre ⟨25, .ja⟩ true = 3 := by decide

end AustrianLawLean.UrlG.Nachtschwerarbeit10a
