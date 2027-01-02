import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Berufshaftpflichtversicherung (§ 52d)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 52d (`NOR40205091`).

Zitate:
* **§ 52d Abs 1 ÄrzteG:** „Eine freiberufliche ärztliche Tätigkeit darf erst nach Abschluss und Nachweis einer
  Berufshaftpflichtversicherung bei einem zum Geschäftsbetrieb in Österreich berechtigten Versicherer aufgenommen werden.“
* **§ 52d Abs 2 ÄrzteG** (Auszug): „Die Mindestversicherungssumme hat für jeden Versicherungsfall“ […] „2 000 000 Euro zu
  betragen. Eine Haftungshöchstgrenze darf pro einjähriger Versicherungsperiode bei einer Gruppenpraxis in der Rechtsform
  einer Gesellschaft mit beschränkter Haftung das Fünffache der Mindestversicherungssumme, bei sonstiger freiberuflicher
  ärztlicher Tätigkeit das Dreifache der Mindestversicherungssumme nicht unterschreiten.“
* **§ 52d Abs 6 ÄrzteG** (Auszug): „Der geschädigte Dritte kann den ihm zustehenden Schadenersatzanspruch im Rahmen des
  betreffenden Versicherungsvertrages auch gegen den Versicherer geltend machen.“

## Rechtsprechung

Zu § 52d im RIS nichts verzeichnet („ÄrzteG 1998 §52d“ und „ÄrzteG §52d“, OGH und VwGH, Rechtssätze, 1. Jänner 2027).

## Annahmen

* Beträge in Euro als ganze Zahlen; „nicht unterschreiten“ heißt: eine niedrigere Höchstgrenze ist unzulässig.
* Die persönliche Haftung der GmbH-Gesellschafter reicht bis zum fehlenden Versicherungsschutz je Schadenfall; das
  Modell rechnet den Betrag als Differenz zur Mindestsumme.

## Nicht modelliert

Die Prämien und der Versicherungsvertrag im Übrigen.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p52d/abs2/satz3: fachspezifische Prämien`
* `@nicht-modelliert 10011138/p52d/abs4/s1/satz2: Meldepflicht der Versicherer`
* `@nicht-modelliert 10011138/p52d/abs4/s1/satz3: Auskunftspflicht der Versicherer`
* `@nicht-modelliert 10011138/p52d/abs5/satz2: Meldepflicht der Versicherer`
-/

-- Modultabelle: § 52d ÄrzteG (Berufshaftpflicht: Summe, Höchstgrenze, Aufnahme, Direktklage) | `aerzteg_haftpflicht_mindestens_zwei_millionen`, `aerzteg_haftpflicht_hoechstgrenze_dreifach_fuenffach`, `aerzteg_haftpflicht_direkt_gegen_versicherer`

namespace AustrianLawLean.AerzteG.Haftpflicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Mindestversicherungssumme je Versicherungsfall in Euro. -/
def mindestsumme : Nat := 2000000

/-- @key 10011138/p52d/abs2/satz1
    § 52d Abs 2: Mindestens 2 000 000 Euro je Versicherungsfall. -/
def summeGenuegt (jeFall : Nat) : Bool := mindestsumme ≤ jeFall

/-- @key 10011138/p52d/abs2/satz2
    § 52d Abs 2: Die Jahreshöchstgrenze unterschreitet bei einer GmbH-Gruppenpraxis das Fünffache, sonst das Dreifache der
    Mindestsumme nicht. `none` heißt: keine Höchstgrenze. -/
def hoechstgrenzeZulaessig (gmbhGruppenpraxis : Bool) (proJahr : Option Nat) : Bool :=
  match proJahr with
  | none => true
  | some h => (if gmbhGruppenpraxis then 5 else 3) * mindestsumme ≤ h

/-- @key 10011138/p52d/abs1, 10011138/p52d/abs4/satz1
    § 52d Abs 1 und 4: Freiberufliche Tätigkeit erst mit abgeschlossener und nachgewiesener Versicherung bei einem in
    Österreich zugelassenen Versicherer, und nur solange sie besteht. Für Angestellte sagt die Stelle nichts. -/
def freiberuflichErlaubt (freiberuflich abgeschlossen nachgewiesen versichererZugelassen aufrecht : Bool) : Wertung :=
  if !freiberuflich then .offen
  else if abgeschlossen && nachgewiesen && versichererZugelassen && aufrecht then .offen else .nein

/-- @key 10011138/p52d/abs3/satz1
    § 52d Abs 3 Satz 1: Bei der GmbH-Gruppenpraxis deckt die Versicherung auch Ansprüche gegen Ärzte aus ihrer
    Gesellschafterstellung. -/
def gesellschafterAnsprueche (gmbhGruppenpraxis : Bool) (gedeckt : Bool) : Bool := !gmbhGruppenpraxis || gedeckt

/-- @key 10011138/p52d/abs3/satz2
    § 52d Abs 3: Fehlt die Versicherung oder reicht sie nicht, haften bei der GmbH-Gruppenpraxis auch die Gesellschafter
    ohne Verschulden in Höhe der Lücke (hier gegen die Mindestsumme gerechnet). -/
def gesellschafterHaftungsluecke (gmbhGruppenpraxis : Bool) (versichertJeFall : Nat) : Nat :=
  if gmbhGruppenpraxis then mindestsumme - versichertJeFall else 0

/-- @key 10011138/p52d/abs4/satz2, 10011138/p52d/abs4/z1-2, 10011138/p52d/abs4/s1/satz1
    § 52d Abs 4: Nachweis bei der Eintragung und jederzeit auf Verlangen. -/
def nachweisGeschuldet (beiEintragung aufVerlangen : Bool) : Wertung :=
  if beiEintragung || aufVerlangen then .ja else .offen

/-- @key 10011138/p52d/abs5/satz1
    § 52d Abs 5: Ausschluss oder zeitliche Begrenzung der Nachhaftung und Ausschluss zurechenbarer Personen sind
    unzulässig. -/
def klauselZulaessig (begrenztNachhaftung schliesstZurechenbarePersonenAus : Bool) : Wertung :=
  if begrenztNachhaftung || schliesstZurechenbarePersonenAus then .nein else .offen

/-- @key 10011138/p52d/abs6/satz1, 10011138/p52d/abs6/satz2
    § 52d Abs 6: Der Geschädigte kann im Rahmen des Vertrags direkt gegen den Versicherer vorgehen; Versicherer und
    ersatzpflichtiger Versicherter haften zur ungeteilten Hand. -/
def direktanspruch (anspruchBesteht imVertragsrahmen : Bool) : Wertung :=
  if anspruchBesteht && imVertragsrahmen then .ja else .offen

/-- @key 10011138/p52d/abs7
    § 52d Abs 7: Auf Nachfrage Auskunft über die Versicherung, vom Versicherten und erforderlichenfalls von der
    Ärztekammer, an Patient oder Vertreter. -/
def auskunftGeschuldet (patientOderVertreter nachgefragt : Bool) : Wertung :=
  if patientOderVertreter && nachgefragt then .ja else .offen

/-! ## Befunde -/

/-- Mindestens zwei Millionen Euro je Fall. -/
theorem aerzteg_haftpflicht_mindestens_zwei_millionen :
    summeGenuegt 2000000 = true ∧ summeGenuegt 1999999 = false := by
  decide

/-- Jahreshöchstgrenze: mindestens sechs Millionen, bei der GmbH-Gruppenpraxis zehn Millionen. -/
theorem aerzteg_haftpflicht_hoechstgrenze_dreifach_fuenffach :
    hoechstgrenzeZulaessig false (some 6000000) = true ∧ hoechstgrenzeZulaessig false (some 5999999) = false ∧
    hoechstgrenzeZulaessig true (some 10000000) = true ∧ hoechstgrenzeZulaessig true (some 9999999) = false ∧
    hoechstgrenzeZulaessig true none = true := by
  decide

/-- Direktklage gegen den Versicherer im Rahmen des Vertrags. -/
theorem aerzteg_haftpflicht_direkt_gegen_versicherer :
    direktanspruch true true = .ja ∧ direktanspruch true false = .offen ∧ direktanspruch false true = .offen := by
  decide

example :
    freiberuflichErlaubt false true true true true = .offen ∧ freiberuflichErlaubt true true true true true = .offen ∧
    freiberuflichErlaubt true false true true true = .nein ∧ freiberuflichErlaubt true true false true true = .nein ∧
    freiberuflichErlaubt true true true false true = .nein ∧ freiberuflichErlaubt true true true true false = .nein ∧
    gesellschafterAnsprueche true false = false ∧ gesellschafterAnsprueche true true = true ∧
    gesellschafterAnsprueche false false = true ∧ gesellschafterHaftungsluecke true 1500000 = 500000 ∧
    gesellschafterHaftungsluecke true 2000000 = 0 ∧ gesellschafterHaftungsluecke true 3000000 = 0 ∧
    gesellschafterHaftungsluecke false 0 = 0 ∧ nachweisGeschuldet true false = .ja ∧
    nachweisGeschuldet false true = .ja ∧ nachweisGeschuldet false false = .offen ∧
    klauselZulaessig true false = .nein ∧ klauselZulaessig false true = .nein ∧ klauselZulaessig false false = .offen ∧
    auskunftGeschuldet true true = .ja ∧ auskunftGeschuldet true false = .offen ∧
    auskunftGeschuldet false true = .offen := by
  decide

end AustrianLawLean.AerzteG.Haftpflicht
