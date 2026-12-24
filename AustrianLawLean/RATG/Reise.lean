import AustrianLawLean.RATG.Tariftabelle

/-!
# Reisekosten und Zeitversäumnis: TP 9

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, RATG (Gesetzesnummer `10002143`): Anl. 1 (`NOR40263879`).

Zitate (Anlage 1, TP 9):
* „wenn der Ort der Geschäftsvornahme vom Ort, an dem sich die Kanzlei des Rechtsanwaltes befindet, mehr als zwei Kilometer entfernt ist“
* Z 1 lit a: „einem Rechtsanwalt oder einem Rechtsanwaltsanwärter gebührt für Strecken, die er mit der Eisenbahn, mit einem Schiff oder mit einem Flugzeug zurücklegt, die Vergütung für die höchste, einem anderen Bediensteten des Rechtsanwaltes für die nächstniedrigere tatsächlich geführte Klasse;“
* Z 1 lit b: „sofern ein Massenbeförderungsmittel überhaupt oder ohne bedeutenden Zeitverlust nicht benützt werden kann, die Vergütung für ein Kraftfahrzeug (Wagen);“
* Z 1 lit c: „in allen anderen Fällen eine Wegentschädigung für jede, wenn auch nur begonnene Stunde“
* Z 2: „als Verpflegskosten, wenn die Abwesenheit vom Wohnort des Rechtsanwaltes mindestens drei Stunden dauert“
* Z 4: „als Entschädigung für Zeitversäumnis für jede, wenn auch nur begonnene Stunde, die auf dem Wege zum oder vom Ort der Geschäftsvornahme oder an diesem Ort außer der für die Vornahme des Geschäftes selbst erforderlichen Zeit zugebracht wurde“
* Anm 1: „ist der Fahrpreis für diese Massenbeförderungsmittel auch bei Vornahme von Geschäften innerhalb des Ortes, an dem sich die Kanzlei des Rechtsanwaltes befindet, ohne Rücksicht auf die Entfernung vom Ort der Geschäftsvornahme zu vergüten.“

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS Justiz) zu ‚RATG TP9‘ (2 Treffer), mit Text. VwGH und VfGH: nicht abgefragt.

* **RS0074145** (`ECLI:AT:OGH0002:1992:RS0074145`, 4Ob541/92; 1992-09-29): »Aus der Beschränkung der TP 9 auf Geschäfte in gerichtlichen Verfahren ist nicht der Schluß zu ziehen, daß der Rechtsanwalt bei Zeitversäumnissen in Zusammenhang mit anderen Geschäften für die außer der Vornahme des Geschäftes selbst erforderliche Zeit gegenüber dem eigenen Mandanten keinen Entgeltanspruch hätte; auf solche Fälle ist vielmehr TP 9 sinngemäß anzuwenden.« Gegenüber der eigenen Partei sinngemäß auch außerhalb gerichtlicher Verfahren (`reisekostenAnspruch`).
* **RRD0000025** (`ECLI:AT:LG00469:2006:RRD0000025`, 6R88/06t; 2006-05-02): »Für einen wegen einer versperrten Wohnung gescheiterten Vollzugsversuch gebühren keine Kosten nach TP 7 sondern nur nach TP 9, weil die in Aussicht genommene Amtshandlung, der Vollzug, nicht stattfand.« Gescheiterter Vollzug: nur TP 9.

## Spannungen

Keine eigene Spannung geführt; die Wertungsfragen stehen unter ‚Annahmen‘.

## Befunde

* **Befund:** Die Zweikilometergrenze ist ‚mehr als‘: genau zwei Kilometer genügen nicht (`ratgReise_voraussetzung`).

## Annahmen

* Fahrpreis, Vergütung für das Kraftfahrzeug, Verpflegs- und Übernachtungskosten sind Eingaben: Die Anlage nennt keine Beträge dafür.
* Gegenprobe zur Zeitversäumnis: OLG Wien 16R23/25g und 2R17/25x setzen je Stunde 33,90 Euro an, wie `ratgReise_stunden`.
* Ob die Übernachtung notwendig ist, ist eine `Wertung`.
* Ob ein Massenbeförderungsmittel nicht ohne bedeutenden Zeitverlust benützt werden kann, ist eine Eingabe.

## Nicht modelliert

* § 9 Abs 4 (Reisekosten eines auswärtigen Anwalts, für die Gerichtsorte), der Einheitssatz (§ 23 Abs 1, Abs 8) und die Umsatzsteuer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 TP 9 RATG (Reisekosten, Zeitversäumnis) | `ratgReise_voraussetzung`, `ratgReise_stunden`, `ratgReise_verpflegung`

namespace AustrianLawLean.RATG.Reise

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.RATG.Tariftabelle

/-- Ob TP 9 gilt: ein anderer Ort als der der Kanzlei und mehr als zwei Kilometer (in Metern); unmittelbar in gerichtlichen Verfahren,
    gegenüber der eigenen Partei sinngemäß auch sonst (RS0074145). Sonst offen.
@key 10002143/anl1/t1/satz9 -/
def reisekostenAnspruch (gerichtlichesVerfahren gegenEigenePartei andererOrt : Bool) (meter : Nat) : Wertung :=
  if !(andererOrt && decide (2000 < meter)) then .nein
  else if gerichtlichesVerfahren || gegenEigenePartei then .ja
  else .offen

/-- Die angefangenen Stunden. -/
def stunden (minuten : Nat) : Nat := (minuten + 59) / 60

/-- Die Art der Beförderung. -/
inductive Fahrt where
  /-- Massenbeförderungsmittel, mit dem tatsächlichen Fahrpreis (höchste oder nächstniedrigere Klasse). -/
  | massenbefoerderung (fahrpreis : Nat)
  /-- Kein Massenbeförderungsmittel ohne bedeutenden Zeitverlust: Vergütung für ein Kraftfahrzeug, auch das eigene (Anm 2). -/
  | kraftfahrzeug (verguetung : Nat)
  /-- In allen anderen Fällen: Wegentschädigung. -/
  | sonst (minuten : Nat)
  deriving DecidableEq, Repr

/-- Die Fahrtklasse, deren Vergütung gebührt. -/
inductive Klasse where
  | hoechste
  | naechstniedrigere
  deriving DecidableEq, Repr

/-- Eisenbahn, Schiff und Flugzeug: Rechtsanwalt und Rechtsanwaltsanwärter die höchste, ein anderer Bediensteter die
    nächstniedrigere tatsächlich geführte Klasse.
@key 10002143/anl1/z1/lita -/
def klasse (rechtsanwaltOderAnwaerter : Bool) : Klasse :=
  if rechtsanwaltOderAnwaerter then .hoechste else .naechstniedrigere

/-- TP 9 Z 1: die Reisekosten. Die Wegentschädigung beträgt je begonnene Stunde 11,90 Euro in den Zahlen des Textes.
@key 10002143/anl1/z1/litb
@key 10002143/anl1/z1/litc -/
def reisekosten (tag : Datum) : Fahrt → Option Nat
  | .massenbefoerderung p => (fassungAm tag).map fun _ => p
  | .kraftfahrzeug v => (fassungAm tag).map fun _ => v
  | .sonst m => (fassungAm tag).map fun f => betrag f 1190 * stunden m

/-- TP 9 Z 4: Zeitversäumnis je begonnene Stunde 24,10 Euro in den Zahlen des Textes; die Verordnung 2007 hat hier 4 vH.
@key 10002143/anl1/z4/satz1 -/
def zeitversaeumnis (tag : Datum) (minuten : Nat) : Option Nat :=
  (fassungAm tag).map fun f => betragZeitversaeumnis f 2410 * stunden minuten

/-- TP 9 Z 2: Verpflegskosten für jeden Tag, an dem die Abwesenheit vom Wohnort mindestens drei Stunden dauert. Je Tag: Dauer in
    Minuten und der ortsübliche Betrag für die üblicherweise in diese Zeit fallenden Hauptmahlzeiten.
@key 10002143/anl1/z2/satz1 -/
def verpflegung (tage : List (Nat × Nat)) : Nat :=
  ((tage.filter fun t => decide (180 ≤ t.1)).map (·.2)).sum

/-- TP 9 Z 3: Übernachtungskosten, wenn eine Übernachtung außerhalb des Wohnorts notwendig ist, je Nacht.
@key 10002143/anl1/z3/satz1 -/
def uebernachtung (notwendig : Wertung) (naechte ortsueblicherBetrag : Nat) : Option Nat :=
  match notwendig with
  | .ja => some (naechte * ortsueblicherBetrag)
  | .nein => some 0
  | .offen => none

/-- Anm 1: In Orten mit Straßenbahn oder Autobus wird der Fahrpreis auch bei Geschäften innerhalb des Kanzleiortes ohne
    Rücksicht auf die Entfernung vergütet. `none`: nicht nach dieser Anmerkung (dann gilt TP 9 mit seinen Voraussetzungen).
@key 10002143/anl1/z1/satz1 -/
def fahrpreisImKanzleiort (geschaeftImKanzleiort ortMitStrassenbahnOderBus : Bool) (fahrpreis : Nat) : Option Nat :=
  if geschaeftImKanzleiort && ortMitStrassenbahnOderBus then some fahrpreis else none

/-! ## Sätze -/

/-- Mehr als zwei Kilometer; genau 2 000 Meter genügen nicht. -/
theorem ratgReise_voraussetzung :
    reisekostenAnspruch true false true 2000 = .nein ∧ reisekostenAnspruch true false true 2001 = .ja ∧
      reisekostenAnspruch false true true 5000 = .ja ∧ reisekostenAnspruch false false true 5000 = .offen ∧
      reisekostenAnspruch true true false 5000 = .nein := by decide

/-- Zeitversäumnis 2026: 33,90 Euro je begonnene Stunde, 61 Minuten sind zwei Stunden. -/
theorem ratgReise_stunden :
    stunden 0 = 0 ∧ stunden 60 = 1 ∧ stunden 61 = 2 ∧ zeitversaeumnis ⟨2026, 3, 10⟩ 60 = some 3390 ∧
      zeitversaeumnis ⟨2026, 3, 10⟩ 61 = some 6780 ∧ reisekosten ⟨2026, 3, 10⟩ (.sonst 30) = some 1790 ∧
      zeitversaeumnis ⟨2016, 3, 10⟩ 60 = some 2820 := by decide +kernel

/-- Verpflegskosten je Tag ab genau drei Stunden Abwesenheit. -/
theorem ratgReise_verpflegung :
    verpflegung [(179, 2000)] = 0 ∧ verpflegung [(180, 2000)] = 2000 ∧ verpflegung [] = 0 ∧
      verpflegung [(600, 2000), (179, 1500), (200, 1500)] = 3500 ∧ uebernachtung .ja 2 9000 = some 18000 ∧
      uebernachtung .offen 1 9000 = none := by decide

/-- Die Beförderungsarten, die Klassen, die Fahrt im Kanzleiort und die Grenze der Fassung. -/
theorem ratgReise_befoerderung :
    reisekosten ⟨2026, 3, 10⟩ (.massenbefoerderung 500) = some 500 ∧ reisekosten ⟨2026, 3, 10⟩ (.kraftfahrzeug 700) = some 700 ∧
      reisekosten ⟨2026, 3, 10⟩ (.sonst 61) = some 3580 ∧ reisekosten ⟨2004, 3, 10⟩ (.sonst 61) = none ∧
      reisekosten ⟨2004, 3, 10⟩ (.kraftfahrzeug 700) = none ∧ reisekosten ⟨2004, 3, 10⟩ (.massenbefoerderung 500) = none ∧
      zeitversaeumnis ⟨2004, 3, 10⟩ 60 = none ∧ klasse true = .hoechste ∧ klasse false = .naechstniedrigere ∧
      fahrpreisImKanzleiort true true 250 = some 250 ∧ fahrpreisImKanzleiort true false 250 = none ∧
      fahrpreisImKanzleiort false true 250 = none ∧ uebernachtung .nein 2 9000 = some 0 := by decide +kernel

/-- Die Stundensätze in den Zahlen des Gesetzestextes (Leistung 2006). -/
theorem ratgReise_textzahlen :
    reisekosten ⟨2006, 1, 1⟩ (.sonst 60) = some 1190 ∧ zeitversaeumnis ⟨2006, 1, 1⟩ 60 = some 2410 := by decide +kernel

end AustrianLawLean.RATG.Reise
