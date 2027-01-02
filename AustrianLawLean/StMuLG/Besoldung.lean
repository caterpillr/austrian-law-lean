import AustrianLawLean.StMuLG.Dienstrecht

/-!
# Steiermark: Steiermärkisches Musiklehrergesetz (20000210): Zulagen der Leiter und Übergang

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer `20000210`, geltende Fassung am 2. Jänner 2027. § 7 in der Fassung `LST40003179` (seit 1. 1. 2002;
die Fassung vom 1. 1. 1991 bis 31. 12. 2001 ist nicht gelesen); § 10 Abs 3 in der Fassung `LST40003182`
(seit 16. 5. 1998; davor nicht gelesen). Die Beträge (Bildungszulage) stehen im Gesetz als Eurobeträge; ob sie
seither angepasst wurden, ist nicht geprüft (offen).

Zitate aus dem abgerufenen Gesetzestext (`fleet/state/topics/lehrer-diensthoheit-2/Stmk-20000210.txt`); § 7 und § 10 stehen dort
in der Fassung vom 2. 1. 2027.

## Inhalt

* § 7 Abs 2: Leiterdienstzulage, gestaffelt nach der Gesamtwochenstundenzahl der Musikschule. Die Staffel ist als Promille
  (208, 415, 623) abgebildet, nicht als Betrag: der Gehaltsbetrag (Dienstklasse V, Gehaltsstufe 2) ist eine Eingabe,
  und der Text nennt keine Rundung.
* § 10 Abs 3: Übergang für Leiter, die bei Inkrafttreten (1. 9. 1991) im Dienst einer Gemeinde standen. Ab 151
  Gesamtwochenstunden eine pauschale Zulage anstelle der Leiterdienstzulage.
* § 7 Abs 1: Bildungszulage von 7,27 Euro monatlich, als Cent-Betrag.

## Befund zu § 10 Abs 3

Der Text nennt die Stufe „von 351 bis 450 Stunden 20,8 %“ und daneben „ab 450 Stunden 25,9 %“. Bei genau 450 Stunden passen
beide Stufen. Das Modell gibt dort `.doppelt` aus und rechnet nicht weiter. Das ist ein mutmaßlicher Fehler im geltenden
Text (Zahlen, die sich überlappen), kein Auslegungsproblem; Kandidat für `site/fehler/` (AGENTS 8a), nach Prüfung der älteren Fassung.

## Nicht modelliert

* § 7 Abs 1, erster Spiegelstrich (Mehrleistungszulage): verweist auf die Mehrleistungszulage der Landesbediensteten; nicht gelesen.
* § 7 Abs 1, zweiter Spiegelstrich (Haushaltszulage nach § 4 des Gehaltsgesetzes 1956): Verweis, nicht gelesen.
* Verordnung 20001287 (Festsetzung der Dienstzulage für Lehrende in Ausbildungsklassen am Johann-Joseph-Fux-Konservatorium): anderer Dienstgeber, nicht gelesen; keine Wirkung auf die Musikschulen der Gemeinden (§ 1).
* § 7 Abs 3 (Biennien-Vorrücken bei künstlerischem Magisterium): Ermessen („kann“), nicht als Rechnung gefasst.
* § 7 Abs 4 (Verordnungsermächtigung für Gehaltsansätze): keine Rechtsfolge im Einzelfall.
-/

namespace StMuLG

/-- § 7 Abs 1 (Bildungszulage): 7,27 Euro monatlich, in Cent. Wertangabe im Gesetz; ob der Betrag angepasst wurde, ist offen. -/
def bildungszulageCentMonat : Nat := 727

/-- § 7 Abs 2: Die Leiterdienstzulage in Promille des Gehalts eines Bediensteten der Dienstklasse V, Gehaltsstufe 2:
    bis 200 Gesamtwochenstunden 20,8 % (208), von 201 bis 300 41,5 % (415), ab 301 62,3 % (623). Der Unterricht des
    Leiters zählt nicht mit. Die Zahl ist die Gesamtwochenstundenzahl der Musikschule, in ganzen Stunden. -/
def leiterdienstzulagePromille (gesamtWochenstunden : Nat) : Nat :=
  if gesamtWochenstunden ≤ 200 then 208
  else if gesamtWochenstunden ≤ 300 then 415
  else 623

/-- Ergebnis des Übergangs nach § 10 Abs 3. -/
inductive Uebergang where
  /-- Die Pauschale in Promille (104, 156, 208 oder 259). -/
  | promille (n : Nat)
  /-- Unter 151 Gesamtwochenstunden gilt § 10 Abs 3 nicht (die Regel des § 7 Abs 2 gilt). -/
  | nichtEinschlaegig
  /-- Der Stand vor dem 16. 5. 1998 ist nicht gelesen. -/
  | nichtGelesen
  /-- Bei genau 450 Stunden passen zwei Stufen des Textes (351 bis 450 und ab 450): nicht entscheidbar aus dem Wortlaut. -/
  | doppelt
  deriving DecidableEq, Repr

/-- § 10 Abs 3 (Übergang, Leiter im Dienst am 1. 9. 1991; „unbeschadet ihrer bisherigen Leiterzulage“): ab 151 Gesamtwochenstunden:
    Dass die Person bei Inkrafttreten im Dienst stand, ist hier eine Annahme und keine Eingabe; die Funktion gilt nur für solche Leiter.
    Unter 151 Stunden sagt der Text nicht ausdrücklich, dass § 7 Abs 2 gilt: `nichtEinschlaegig` ist eine Lesart.
    151 bis 250 10,4 % (104), 251 bis 350 15,6 % (156), 351 bis 450 20,8 % (208), ab 450 25,9 % (259).
    Die Pauschale ersetzt die Leiterdienstzulage nach § 7 Abs 2 („Anstelle einer Leiterdienstzulage …“). -/
def uebergangsPauschale (gesamtWochenstunden : Nat) : Uebergang :=
  if gesamtWochenstunden ≤ 150 then .nichtEinschlaegig
  else if gesamtWochenstunden ≤ 250 then .promille 104
  else if gesamtWochenstunden ≤ 350 then .promille 156
  else if gesamtWochenstunden < 450 then .promille 208
  else if gesamtWochenstunden = 450 then .doppelt
  else .promille 259

/-! ### Sätze -/

/-- Die Leiterdienstzulage sinkt nie, wenn die Gesamtwochenstundenzahl steigt (Stufen: 208, 415, 623). -/
theorem leiterdienstzulage_sinkt_nie (a b : Nat) (h : a ≤ b) :
    leiterdienstzulagePromille a ≤ leiterdienstzulagePromille b := by
  unfold leiterdienstzulagePromille
  split <;> (repeat' split) <;> omega

/-- Beispiel an den Grenzen der Pauschale; bei 450 passen zwei Stufen. -/
example : uebergangsPauschale 151 = .promille 104 ∧ uebergangsPauschale 250 = .promille 104 ∧
    uebergangsPauschale 251 = .promille 156 ∧ uebergangsPauschale 350 = .promille 156 ∧
    uebergangsPauschale 351 = .promille 208 ∧ uebergangsPauschale 449 = .promille 208 := by decide

/-- Beispiel: Bei genau 450 Stunden gibt das Modell `doppelt` aus, nicht 208 oder 259. -/
example : uebergangsPauschale 450 = .doppelt := by decide

/-- Beispiel: Ab 451 Stunden gilt der höchste Satz. -/
example : uebergangsPauschale 451 = .promille 259 := by decide

/-- Beispiel: Unter 151 Stunden greift der Übergang nicht, daher `nichtEinschlaegig` und nicht „0 Prozent“. -/
example : uebergangsPauschale 150 = .nichtEinschlaegig := by decide

/-- Beispiel: Die Leiterdienstzulage an der Grenze 200 (208) und 201 (415), 300 (415) und 301 (623). -/
example : leiterdienstzulagePromille 200 = 208 ∧ leiterdienstzulagePromille 201 = 415 ∧
    leiterdienstzulagePromille 300 = 415 ∧ leiterdienstzulagePromille 301 = 623 := by decide

/-- Beispiel: Die Bildungszulage ist 7,27 Euro monatlich, also 727 Cent. -/
example : bildungszulageCentMonat = 727 := by decide

/-- § 7 Abs 2 in der Fassung ab 1. 1. 2002 (`LST40003179`). Vor diesem Stichtag (`nachStichtag2002` false) ist die Fassung
    bis 31. 12. 2001 nicht gelesen: `none`. -/
def leiterdienstzulagePromilleStichtag (nachStichtag2002 : Bool) (gesamtWochenstunden : Nat) : Option Nat :=
  if nachStichtag2002 then some (leiterdienstzulagePromille gesamtWochenstunden) else none

/-- § 10 Abs 3 in der Fassung ab 16. 5. 1998 (`LST40003182`). Vor diesem Tag (`nachStichtag1998` false) ist die Fassung
    bis 15. 5. 1998 nicht gelesen: `nichtGelesen`. -/
def uebergangsPauschaleStichtag (nachStichtag1998 : Bool) (gesamtWochenstunden : Nat) : Uebergang :=
  if nachStichtag1998 then uebergangsPauschale gesamtWochenstunden else .nichtGelesen

example : uebergangsPauschaleStichtag false 300 = .nichtGelesen ∧ uebergangsPauschaleStichtag true 300 = .promille 156 := by decide

example : leiterdienstzulagePromilleStichtag true 201 = some 415 ∧ leiterdienstzulagePromilleStichtag false 201 = none := by decide

end StMuLG
