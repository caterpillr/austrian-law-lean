import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wehrpflicht, Präsenzdienstarten und Grundwehrdienst (§§ 10, 19, 20 WG 2001)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. WG 2001 § 10 (`NOR40218180`),
§ 19 (`NOR40155280`), § 20 (`NOR40218184`). Die Fassungen ab 1. Jänner 2027 (BGBl. I Nr. 127/2026) sind am 30. Dezember 2026 gelesen: § 10
(`NOR40282376`), § 19 (`NOR40282377`), § 20 (`NOR40282378`). § 20 bleibt bei sechs Monaten und dem ersten Antritt vor dem 35. Geburtstag,
ist neu in Abs 1 bis 4 gegliedert und begrenzt andere Dienstleistungen (Abs 4); wer vor 2027 erstmals „Tauglich“ war, behält § 20 in der
alten Fassung (§ 61 Abs 38). Den Zeitsoldaten danach regelt `WG.Grundwehrdienst`.

Zitate:
* **§ 10 Abs 1 WG 2001:** „Alle österreichischen Staatsbürger männlichen Geschlechtes, die das 17.
  Lebensjahr vollendet und das 50. Lebensjahr noch nicht vollendet haben, sind wehrpflichtig. Für
  Offiziere, Unteroffiziere sowie Spezialkräfte für eine in der Einsatzorganisation in Betracht
  kommende Funktion, insbesondere auf den Gebieten der Technik, des Sanitätswesens, des
  Seelsorgedienstes und der Fremdsprachen, endet die Wehrpflicht mit Ablauf des Monats, in dem sie das
  65. Lebensjahr vollenden.“
* **§ 10 Abs 3 WG 2001:** „Für Personen nach Abs. 1 und 2 kann der Bundesminister für
  Landesverteidigung das Ende der Wehrpflicht aus wichtigen militärischen Interessen und mit
  Zustimmung des Betroffenen durch Bescheid aufschieben. Ein solcher Aufschub darf jeweils für ein Jahr
  und insgesamt höchstens für fünf hinterei-nander folgende Jahre ausgesprochen werden.“
* **§ 19 Abs 1 WG 2001:** „Der Präsenzdienst ist zu leisten als 1. Grundwehrdienst oder 2.
  Milizübungen oder 3. freiwillige Waffenübungen und Funktionsdienste oder 4. Wehrdienst als
  Zeitsoldat oder 5. Präsenzdienst auf Grund einer Verfügung nach § 23a Abs. 1 im Falle eines
  Einsatzes nach § 2 Abs. 1 lit. a bis c (Einsatzpräsenzdienst) oder 6. Präsenzdienst im Falle eines
  vorläufigen Aufschubes der Entlassung nach § 23a Abs. 2 (Aufschubpräsenzdienst) oder 7.
  außerordentliche Übungen oder 8. Präsenzdienst im Auslandseinsatz (Auslandseinsatzpräsenzdienst).“
* **§ 20 WG 2001:** „Zur Leistung des Grundwehrdienstes sind alle Wehrpflichtigen verpflichtet. Der
  Zeitpunkt, an dem dieser Präsenzdienst erstmalig anzutreten ist, hat vor Vollendung des 35.
  Lebensjahres des Wehrpflichtigen zu liegen. Die Wehrpflichtigen sind, sofern militärische Rücksichten
  nicht entgegenstehen, nach Möglichkeit zum Grundwehrdienst innerhalb von sechs Monaten nach ihrer
  jeweiligen Heranziehbarkeit zu diesem Präsenzdienst einzuberufen. Der Grundwehrdienst dauert sechs
  Monate. Die Dauer von Wehrdienstleistungen in einem Dienstverhältnis nach § 1 Abs. 3 Z 2 und einem
  Auslandseinsatzpräsenzdienst nach § 19 Abs. 1 Z 8 sind auf die Dauer des Grundwehrdienstes
  anzurechnen.“

* **§ 10 Abs 1 letzter Satz WG 2001 ab 1. Jänner 2027:** „Für Chargen und Wehrpflichtige ohne Chargengrad kann der Bundesminister für
  Landesverteidigung das Ende der Wehrpflicht mit Zustimmung des Betroffenen durch Bescheid bis zum Ablauf des Monats, in dem sie das
  65. Lebensjahr vollenden, aufschieben.“
* **§ 20 Abs 4 Satz 2 WG 2001 ab 1. Jänner 2027:** „Die regelmäßige Heranziehung zu anderen Dienstleistungen im Bundesheer darf, sofern dem
  zwingende militärische Erfordernisse nicht entgegenstehen, maximal 30 vH der Wehrpflichtigen eines Kalenderjahres, die den Grundwehrdienst
  vollständig leisten, betreffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WehrG 2001 §20"` (14 Treffer) und `"WehrG 2001 §10"` (2 Treffer) beim VwGH.
* **VwGH 2010/11/0198** (Rechtssatz, `ECLI:AT:VWGH:2010:2010110198.X01`; Normen WehrG 2001 §10 Abs 1, §20): Der Wehrpflichtige »hätte […] die Möglichkeit gehabt, geltend zu machen, dass die Einberufung für
  einen nach der Vollendung seines 35. Lebensjahres festgelegten Einrückungstermin unrechtmäßig sei«,
  im Rahmen einer Beschwerde gegen den Einberufungsbefehl (zu `antrittZulaessig`).
* **VwGH 2008/03/0028** (Rechtssatz, `ECLI:AT:VWGH:2010:2008030028.X01`): Die Zivildienstpflicht »tritt
  damit an die Stelle der Wehrpflicht, welche gemäß § 10 Abs 1 WehrG 2001 – von bestimmten Ausnahmen
  abgesehen – mit Vollendung des 50. Lebensjahres endet« (siehe `ZDG.Zivildiensterklaerung`).
* Die übrigen Rechtssätze zu § 20 betreffen Einberufung, Befreiung und Aufschub, nicht die Dauer.

## Befunde

* **Wehrpflicht ist Männersache und Staatsbürgersache (`wehrpflichtig_nur_maennliche_staatsbuerger`).**
  Wer nicht männlich oder nicht österreichischer Staatsbürger ist, ist nach § 10 Abs 1 nie
  wehrpflichtig; unter 17 Jahren auch nie (`unter_17_nie_wehrpflichtig`). Genau am 17. Geburtstag
  beginnt sie im Modell (`mit_17_wehrpflichtig`; Annahme: „vollendet“ zählt wie nach § 903 Satz 1
  ABGB ab Beginn des Geburtstags, siehe `Grundlagen.Lebensalter`).
* **Wer mit 50 noch wehrpflichtig ist, ist es als Offizier, Unteroffizier oder Spezialkraft erst
  recht (`funktion_verlaengert`).** Die längere Pflicht bis zum Monatsende nach dem 65. Geburtstag
  ersetzt die Grenze von 50.
* **Der Grundwehrdienst kürzt sich nur durch Anrechnung (`rest_nie_mehr_als_sechs`,
  `rest_monoton`).** Die angerechnete Dauer verkürzt die sechs Monate, verlängert sie nie.

**Annahmen:** (1) „Dauer“ in ganzen Monaten, Anrechnung in ganzen Monaten. (2) Die Grenze von 65
Jahren gilt für Personen, die der Aufrufer als Offizier, Unteroffizier oder Spezialkraft kennzeichnet;
welche Funktion „in Betracht kommt“, entscheidet das Heer (Parameter).

## Nicht modelliert

* § 10 Abs 2 WG 2001 (Ende der Wehrpflicht bei Dienstverhältnis zum Bundesheer), die Wehrpflicht von
  Frauen (freiwilliger Dienst nach § 37 ff), Staatsbürgerschaftswechsel im Lauf der Zeit.
* Heranziehbarkeit (Voraussetzung für die Sollfrist von sechs Monaten, § 20 Satz 3) ist Parameter;
  die Rechtsfolge einer Fristüberschreitung ist im Gesetz nicht geregelt („nach Möglichkeit“).
* Die übrigen Präsenzdienstarten sind nur aufgezählt (Milizübungen, Einsatzpräsenzdienst,
  Auslandseinsatzpräsenzdienst, § 19 Abs 1), nicht berechnet; ebenso § 19 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 19, 20 WG 2001, VwGH 2010/11/0198 | `wehrpflichtig_nur_maennliche_staatsbuerger`, `funktion_verlaengert`, `rest_monoton`

namespace AustrianLawLean.WG.Wehrpflicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open Grundlagen
open Grundlagen.Datum

/-- Was § 10 WG 2001 über eine Person wissen muss. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- § 10 Abs 1 Satz 1: österreichischer Staatsbürger. -/
  oesterreicher : Bool
  /-- § 10 Abs 1 Satz 1: männlichen Geschlechtes. -/
  maennlich : Bool
  /-- § 10 Abs 1 Satz 2: Offizier, Unteroffizier oder Spezialkraft für eine Funktion der
      Einsatzorganisation (Beurteilung durch das Heer). -/
  funktion : Bool := false
  /-- § 10 Abs 3: Jahre, um die das Ende der Wehrpflicht bescheidmäßig aufgeschoben wurde (höchstens
      fünf wirken). -/
  aufschubJahre : Nat := 0
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 2: Der Aufschub wirkt höchstens fünf Jahre. -/
def wirksamerAufschub (p : Person) : Nat := min p.aufschubJahre 5

/-- Monatsnummer (Jahr mal 12 plus Monat), zum Vergleich ganzer Monate. -/
def monatsNr (d : Datum) : Nat := d.jahr * 12 + d.monat

/-- § 10 Abs 1 Satz 1 und 2 und Abs 3: Ist das Ende der Wehrpflicht am `stichtag` erreicht? Normalfall:
    das 50. Lebensjahr (plus aufgeschobene Jahre) ist vollendet. Offiziere, Unteroffiziere und
    Spezialkräfte: der Monat, in dem sie das 65. Lebensjahr (plus aufgeschobene Jahre) vollenden, ist
    abgelaufen. -/
def endeErreicht (p : Person) (stichtag : Datum) : Bool :=
  if p.funktion then
    monatsNr (geburtstag p.geburt (65 + wirksamerAufschub p)) < monatsNr stichtag
  else
    vollendetAmAnfang p.geburt stichtag (50 + wirksamerAufschub p)

/-- § 10 Abs 1: Wehrpflichtig ist, wer österreichischer Staatsbürger männlichen Geschlechtes ist, das
    17. Lebensjahr vollendet hat und dessen Wehrpflicht noch nicht geendet hat. -/
def wehrpflichtig (p : Person) (stichtag : Datum) : Bool :=
  p.oesterreicher && p.maennlich && vollendetAmAnfang p.geburt stichtag 17 && !endeErreicht p stichtag

/-- § 10 Abs 1 letzter Satz (ab 1. Jänner 2027): Kann der Bundesminister das Ende der Wehrpflicht eines Chargen oder Wehrpflichtigen ohne
    Chargengrad bis zum 65. Lebensjahr aufschieben? Nur mit Zustimmung; es bleibt Ermessen (`offen`). Vorher `none`. -/
def chargenAufschubMoeglich (stichtag : Datum) (zustimmung : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2027, 1, 1⟩ then none else some (if zustimmung then .offen else .nein)

/-- § 20 Abs 4 Satz 2 (ab 1. Jänner 2027): Ist der Anteil der regelmäßig zu anderen Dienstleistungen Herangezogenen (höchstens 30 vH der
    Wehrpflichtigen eines Jahres, die den Grundwehrdienst vollständig leisten) eingehalten? Darüber nur, wenn zwingende militärische
    Erfordernisse entgegenstehen. Vorher `none`. -/
def andereDiensteAnteilZulaessig (stichtag : Datum) (herangezogen leistende : Nat) (zwingend : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2027, 1, 1⟩ then none
  else some (if herangezogen * 100 ≤ 30 * leistende then .ja else zwingend)

example :
    chargenAufschubMoeglich ⟨2027, 1, 1⟩ true = some .offen ∧ chargenAufschubMoeglich ⟨2027, 1, 1⟩ false = some .nein ∧
    chargenAufschubMoeglich ⟨2026, 12, 31⟩ true = none ∧ andereDiensteAnteilZulaessig ⟨2027, 1, 1⟩ 30 100 .nein = some .ja ∧
    andereDiensteAnteilZulaessig ⟨2027, 1, 1⟩ 31 100 .nein = some .nein ∧ andereDiensteAnteilZulaessig ⟨2027, 1, 1⟩ 31 100 .offen = some .offen ∧
    andereDiensteAnteilZulaessig ⟨2026, 12, 31⟩ 31 100 .nein = none := by decide

/-- § 19 Abs 1 WG 2001: die Arten des Präsenzdienstes. -/
inductive Praesenzdienstart where
  /-- Z 1: Grundwehrdienst (§ 20). -/
  | grundwehrdienst
  /-- Z 2: Milizübungen. -/
  | milizuebungen
  /-- Z 3: freiwillige Waffenübungen und Funktionsdienste. -/
  | freiwilligeWaffenuebungen
  /-- Z 4: Wehrdienst als Zeitsoldat (§ 23). -/
  | zeitsoldat
  /-- Z 5: Einsatzpräsenzdienst (§ 23a Abs 1). -/
  | einsatzpraesenzdienst
  /-- Z 6: Aufschubpräsenzdienst (§ 23a Abs 2). -/
  | aufschubpraesenzdienst
  /-- Z 7: außerordentliche Übungen. -/
  | ausserordentlicheUebungen
  /-- Z 8: Auslandseinsatzpräsenzdienst. -/
  | auslandseinsatzpraesenzdienst
  deriving DecidableEq, Repr

/-- § 20 Satz 4: Der Grundwehrdienst dauert sechs Monate. -/
def grundwehrdienstMonate : Nat := 6

/-- § 20 Satz 5: Anzurechnende Wehrdienstleistungen (Dienstverhältnis nach § 1 Abs 3 Z 2,
    Auslandseinsatzpräsenzdienst) verkürzen den noch zu leistenden Grundwehrdienst; er wird nie
    negativ. -/
def restMonate (angerechnet : Nat) : Nat := grundwehrdienstMonate - angerechnet

/-- § 20 Satz 2: Der erste Antritt liegt vor Vollendung des 35. Lebensjahres (Annahme: Vollendung ab
    Beginn des Geburtstags, § 903 ABGB). -/
def antrittZulaessig (geburt antritt : Datum) : Bool :=
  !vollendetAmAnfang geburt antritt 35

/-- § 20 Satz 3 (Sollvorschrift): spätester Einberufungstermin „nach Möglichkeit“: sechs Monate nach
    der Heranziehbarkeit. -/
def sollEinberufenBis (heranziehbar : Datum) : Datum := Datum.plusMonate heranziehbar 6

/-- Beispiele: Ein Österreicher, geboren am 10. 3. 2008, ist am 10. 3. 2025 wehrpflichtig, am Tag davor
    nicht; eine Österreicherin und ein Ausländer nie; mit 50 endet die Pflicht, als Offizier erst mit
    Ablauf des Monats nach dem 65. Geburtstag. -/
example :
    wehrpflichtig { geburt := ⟨2008, 3, 10⟩, oesterreicher := true, maennlich := true } ⟨2025, 3, 10⟩ = true ∧
    wehrpflichtig { geburt := ⟨2008, 3, 10⟩, oesterreicher := true, maennlich := true } ⟨2025, 3, 9⟩ = false ∧
    wehrpflichtig { geburt := ⟨2008, 3, 10⟩, oesterreicher := true, maennlich := false } ⟨2030, 1, 1⟩ = false ∧
    wehrpflichtig { geburt := ⟨2008, 3, 10⟩, oesterreicher := false, maennlich := true } ⟨2030, 1, 1⟩ = false ∧
    wehrpflichtig { geburt := ⟨1980, 6, 15⟩, oesterreicher := true, maennlich := true } ⟨2030, 6, 14⟩ = true ∧
    wehrpflichtig { geburt := ⟨1980, 6, 15⟩, oesterreicher := true, maennlich := true } ⟨2030, 6, 15⟩ = false ∧
    wehrpflichtig { geburt := ⟨1980, 6, 15⟩, oesterreicher := true, maennlich := true, funktion := true }
      ⟨2045, 6, 30⟩ = true ∧
    wehrpflichtig { geburt := ⟨1980, 6, 15⟩, oesterreicher := true, maennlich := true, funktion := true }
      ⟨2045, 7, 1⟩ = false := by
  decide

/-- Aufschub des Endes (§ 10 Abs 3): zwei Jahre Aufschub verlängern, mehr als fünf Jahre wirken nicht. -/
example :
    wehrpflichtig { geburt := ⟨1980, 6, 15⟩, oesterreicher := true, maennlich := true, aufschubJahre := 2 }
      ⟨2031, 1, 1⟩ = true ∧
    wirksamerAufschub { geburt := ⟨1980, 6, 15⟩, oesterreicher := true, maennlich := true, aufschubJahre := 9 }
      = 5 := by
  decide

/-- Befund: Nur männliche österreichische Staatsbürger sind wehrpflichtig (§ 10 Abs 1 Satz 1). -/
theorem wehrpflichtig_nur_maennliche_staatsbuerger (p : Person) (s : Datum)
    (h : wehrpflichtig p s = true) : p.oesterreicher = true ∧ p.maennlich = true := by
  simp only [wehrpflichtig, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2⟩

/-- Befund: Vor dem 17. Geburtstag ist niemand wehrpflichtig. -/
theorem unter_17_nie_wehrpflichtig (p : Person) (s : Datum)
    (h : vollendetAmAnfang p.geburt s 17 = false) : wehrpflichtig p s = false := by
  simp [wehrpflichtig, h]

/-- Befund: Am 17. Geburtstag selbst beginnt die Wehrpflicht (Annahme: Vollendung ab Beginn des
    Geburtstags), sofern die übrigen Voraussetzungen vorliegen. -/
theorem mit_17_wehrpflichtig :
    wehrpflichtig { geburt := ⟨2008, 2, 29⟩, oesterreicher := true, maennlich := true } ⟨2025, 2, 28⟩ = true
    ∧ wehrpflichtig { geburt := ⟨2008, 2, 29⟩, oesterreicher := true, maennlich := true }
        ⟨2025, 2, 27⟩ = false := by
  decide

/-- Befund: Wer ohne Funktion und ohne Aufschub mit der Grenze von 50 Jahren noch wehrpflichtig ist,
    ist es mit Funktion erst recht (die Grenze von 65 Jahren, auf den Monat genau, liegt später).
    Voraussetzung: der Stichtag ist ein Datum mit Monat höchstens 12. -/
theorem funktion_verlaengert (p : Person) (s : Datum) (hf : p.funktion = false)
    (hu : p.aufschubJahre = 0) (hm : s.monat ≤ 12) (h : wehrpflichtig p s = true) :
    wehrpflichtig { p with funktion := true } s = true := by
  have h1 : p.oesterreicher = true ∧ p.maennlich = true ∧ vollendetAmAnfang p.geburt s 17 = true ∧
      vollendetAmAnfang p.geburt s 50 = false := by
    simpa [wehrpflichtig, endeErreicht, wirksamerAufschub, hf, hu, and_assoc] using h
  obtain ⟨ho, hma, h17, h50⟩ := h1
  have h50' : s.jahr ≤ p.geburt.jahr + 50 := by
    rcases Nat.lt_or_ge (p.geburt.jahr + 50) s.jahr with hc | hc
    · have h' : vollendetAmAnfang p.geburt s 50 = true := by
        simp [vollendetAmAnfang, geburtstag, le]
        exact Or.inl (decide_eq_true hc)
      rw [h'] at h50
      exact absurd h50 (by decide)
    · omega
  simp only [wehrpflichtig, endeErreicht, wirksamerAufschub, hu, ho, hma, h17, ite_true,
    Bool.and_true, Bool.true_and, Bool.not_eq_true']
  simp [monatsNr, geburtstag]
  omega

/-- Befund: Der Grundwehrdienst dauert nie mehr als sechs Monate. -/
theorem rest_nie_mehr_als_sechs (a : Nat) : restMonate a ≤ 6 := by
  simp [restMonate, grundwehrdienstMonate]

/-- Befund: Je mehr angerechnet wird, desto kürzer der Rest (nie länger). -/
theorem rest_monoton (a b : Nat) (h : a ≤ b) : restMonate b ≤ restMonate a := by
  simp only [restMonate, grundwehrdienstMonate]
  omega

/-- Beispiele: Ohne Anrechnung sechs Monate, mit vier Monaten Auslandseinsatzpräsenzdienst noch zwei,
    mit sieben nichts mehr; der Antritt muss vor dem 35. Geburtstag liegen. -/
example :
    restMonate 0 = 6 ∧ restMonate 4 = 2 ∧ restMonate 7 = 0 ∧
    antrittZulaessig ⟨2000, 5, 1⟩ ⟨2035, 4, 30⟩ = true ∧
    antrittZulaessig ⟨2000, 5, 1⟩ ⟨2035, 5, 1⟩ = false ∧
    sollEinberufenBis ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ := by
  decide

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : andereDiensteAnteilZulaessig ⟨2027, 1, 1⟩ 301 1000 .nein = some .nein := by decide

end AustrianLawLean.WG.Wehrpflicht
