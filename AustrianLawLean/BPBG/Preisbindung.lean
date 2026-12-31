import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Buchpreisbindung: Mindestpreis, Unterschreitung und Ausnahmen (BPBG 2023)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20012101`, Kurzbezeichnung BPBG,
Buchpreisbindungsgesetz 2023, in Kraft am 1. Jänner 2023 nach § 10). Dokumentnummern: § 3 `NOR40248856`, § 4 `NOR40248857`,
§ 6 `NOR40248859`, § 7 `NOR40248860`, § 8 `NOR40248861`, § 13 `NOR40248866`, je Fassung ab 1. 1. 2023 (es gibt keine
frühere Fassung dieses Gesetzes; das Vorgängergesetz BPBG 2000, BGBl. I Nr. 45/2000 in der Fassung BGBl. I Nr. 79/2014,
ist mit Ablauf des 31. Dezember 2022 außer Kraft; das Modell rechnet es nicht, siehe § 10 und ‚Nicht modelliert‘).

Zitate (wörtlich aus dem RIS-Text, Fassung 29. 12. 2026):
* **§ 7 Abs 1 BPBG** (`NOR40248860`): „Letztverkäuferinnen und Letztverkäufer dürfen bei Veräußerung von Waren im Sinne des § 2 an
  Letztverbraucherinnen und Letztverbraucher den nach § 4 festgesetzten Mindestpreis höchstens bis zu 5% unterschreiten.“
* **§ 7 Abs 3 BPBG** (Satz 1): „Die Verpflichtung nach Abs. 1 gilt nicht für Waren im Sinne des § 2, deren Mindestpreis vor mehr
  als 24 Monaten zum ersten Mal gemäß § 5 bekannt gemacht wurde und deren Lieferzeitpunkt länger als sechs Monate zurückliegt.“
* **§ 7 Abs 3 BPBG** (Satz 2): „Letztverkäuferinnen und Letztverkäufer können sich auf diese Ausnahme nur berufen, wenn sie den
  Verkauf solcher Waren ausdrücklich als „Lagerabverkauf“ ankündigen.“
* **§ 8 Abs 1 Z 1 BPBG** (`NOR40248861`): „beim Verkauf an jedermann zugängliche öffentliche Bibliotheken und Schulbibliotheken im
  Ausmaß von maximal 10%“.
* **§ 8 Abs 1 Z 2 BPBG** (Auszug): „wenn für ein Buch in der Referenzdatenbank gemäß § 5 ein Hörerscheinpreis festgelegt ist, im
  Ausmaß von maximal 20%“.

## Lesarten

* **Mindestpreis und Unterschreitung (§ 7 Abs 1):** Der Verkaufspreis `verkaufCent` darf höchstens 5 % unter dem Mindestpreis
  `mindestCent` liegen. Die Rechnung `95 · mindest ≤ 100 · verkauf` (Cent, Umsatzsteuer inklusive, § 3 Z 5) ist exakt; das Gesetz
  rundet nicht, und ein Bruchteil eines Cents wird nicht gerundet (Lesart).
* **Bekanntmachung (§ 5 Abs 1, § 7 Abs 1):** Ohne bekanntgemachten Mindestpreis fehlt der Bezugspunkt des § 7 Abs 1. Das Modell
  gibt dann `offen` (nie `erlaubt`): § 7 Abs 1 knüpft an den festgesetzten Preis, und ob die fehlende Bekanntmachung ihn unwirksam macht, sagt der Text nicht (Lesart).
* **Monate zurück (§ 7 Abs 3):** „vor mehr als 24 Monaten“ und „länger als sechs Monate zurückliegt“ zählen Kalendermonate zurück
  (`DatumZurueck.monateZurueck`). Fällt der Stichtag auf einen Tag, den der Zielmonat nicht hat (31. August minus sechs Monate),
  ist nur der Monatsletzte des Zielmonats `offen`, jeder frühere Tag `ja`, jeder spätere `nein` (Lesart: gleiche Tagzahl oder Monatsende, § 902 Abs 2 ABGB; das Gesetz sagt nichts).
* **Ausnahme und Nachweis (§ 7 Abs 3 Satz 2 und Abs 4):** Die Ausnahme berufen kann sich nur, wer die Ankündigung „Lagerabverkauf“
  gemacht hat. Das Vorliegen der Voraussetzungen muss die Letztverkäuferin oder der Letztverkäufer nachweisen (Abs 4). Die Eingabe
  `nachweis` ist `ja`, wenn der Nachweis gelingt, `nein`, wenn er scheitert, und `offen`, wenn er noch nicht geprüft ist.
* **Altes Recht (§ 13):** Ein Preis aus dem Gesetz von 2000 gilt als Mindestpreis dieses Gesetzes, aber mit einer Bekanntmachung
  nach § 5 zu einem Datum, das es nach dem Wortlaut nicht gibt. Der Beginn der 24 Monate für solche Preise ist daher eine offene
  Lesart: `offen`, wenn die Ausnahme sonst gälte.
* **Eigene Festsetzungspflicht (§ 7 Abs 3 Satz 3):** `selbstVerpflichtet` ist wahr, wenn die Letztverkäuferin oder der Letztverkäufer
  selbst Verlegerin, Verleger, Importeurin oder Importeur des Buches ist. Dann gilt die Ausnahme nicht.

* **Reichweite (§ 2, § 8):** `preisRegel` und `preisErlaubt` beantworten nur § 7 (Unterschreitung bis 5 % und Lagerabverkauf). Ein
  Verkauf an Bibliotheken, Hörer, Eigenbedarf oder als Mängelexemplar ist nach den Funktionen des § 8 zu beurteilen; `verboten` heißt
  dann nur: nicht nach § 7 zulässig. § 7 Abs 1 gilt nur für den Verkauf durch Letztverkäuferinnen und Letztverkäufer an
  Letztverbraucherinnen und Letztverbraucher: `preisErlaubt` fragt das ab (`letztverkauf`), `preisRegel` setzt es voraus. Der Anwendungsbereich des § 2 (deutschsprachige Bücher, E-Books, Musikalien) ist vorausgesetzt,
  nicht eingegeben; fremdsprachige Bücher sind nicht geregelt.

## Modell

Die Tatsachen (`lagerabverkaufAngekuendigt`, `selbstVerpflichtet`, `altesRecht`, die Daten, die Beträge) sind Pflichtfelder ohne
Voreinstellung. Die Wertung `nachweis` hat keine Voreinstellung. Feststehende Ausschlüsse gehen vor offenen Wertungen: fehlt eine
Voraussetzung der Ausnahme aus den Tatsachen, ist das Ergebnis `verboten`, auch wenn der Nachweis offen ist.

Die Ergebnisse: `erlaubt` (im Rahmen des § 7 Abs 1 oder durch die Ausnahme des Abs 3 nachgewiesen), `verboten` (weder noch),
`nichtGeregelt` (Vorgängergesetz, Schulbuchaktion), `offen` (Nachweis, altes Recht, fehlende Bekanntmachung oder Monatsende).

## Geltungsbeginn

§ 10: Das Gesetz tritt am 1. Jänner 2023 in Kraft. Die Funktion `geltungsfall` sagt für einen Verkauf vor diesem Tag `nichtGeregelt`
(das Vorgängergesetz ist nicht modelliert), für einen Verkauf am oder nach dem 1. 1. 2023 `gilt` (Lesart: es zählt der Tag des
Verkaufs, nicht der Tag der Festsetzung). Schulbuchaktion (§ 8 Abs 3): das Gesetz gilt nicht, `giltNicht`.

## Modell: Ausnahmen des § 8

* § 8 Abs 1 Z 1 (Bibliotheken, 10 %) und Z 2 (Hörerschein, 20 %, nur wenn ein Hörerscheinpreis festgelegt ist und der Hörerschein
  vorgelegt wird): Grenzen, keine festen Werte („maximal“).
* § 8 Abs 2 (freies Ermessen): ohne Grenze für Verlegerinnen und Verleger, Importeurinnen und Importeure, Buchhändlerinnen und
  Buchhändler und deren Arbeitnehmer sowie für Autorinnen und Autoren des Verlags. Für Arbeitnehmer und Autoren gilt das nur für den
  Eigenbedarf; ob „für deren Eigenbedarf“ auch die Unternehmen der Z 1 bindet, ist offen.

## Nicht modelliert

* § 4 Abs 2 und 3 (Import und Reimport; der Handelsvorteil in § 4 Abs 3 ist eine Wertungsfrage): nicht berechnet.
* § 5 Abs 1 bis 3 (Referenzdatenbank, Fristen der Bekanntmachung
  ‚rechtzeitig vor dem ersten Inverkehrbringen‘, Website des
  Fachverbands): nicht berechnet; die Eingabe `bekannt` setzt die Bekanntmachung voraus.
* § 6 (Auskunftspflicht binnen 14 Tagen, Abs 1 und 2): die Frist ist im Text genannt, aber nicht modelliert (Verschiebung unklar).
* § 7 Abs 2 (Ankündigungsverbot im Wettbewerb): ein Verbot der Ankündigung, kein Modell des Ergebnisses; nicht modelliert.
* § 8 Abs 1 Z 3 (Mängelexemplare, „handelsüblichen Ausmaß im Verhältnis zum Mangel“): Wertungsfrage, nicht berechnet.
* § 9 (lauterkeitsrechtliche Folge), § 11 (Vollziehung), § 12 (Notifikation): ohne eigene Rechnung.
* Das Vorgängergesetz BPBG 2000 vor dem 1. 1. 2023: nicht modelliert.

## Quellen

* RIS, Fassung 29. 12. 2026 (`GF_20012101`, `.ris-cache`); keine Rechtsprechung zu diesem Gesetz im RIS (Vwgh, Lvwg, Vfgh, Justiz
  durchsucht: keine Entscheidung zu „Buchpreisbindungsgesetz“ gefunden).
-/

-- Modultabelle: § 7 Abs 1 und 3, § 8 Abs 1 bis 3, § 10 und § 13 BPBG | `unterschreitung_ueber_5_verboten`, `ohne_ankuendigung_kein_lagerfall`

namespace AustrianLawLean.BPBG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ergebnis der Prüfung, ob eine Letztverkäuferin oder ein Letztverkäufer einen Preis unterschreiten darf. -/
inductive Preisergebnis where
  /-- Der Preis ist nach § 7 Abs 1 oder nach der Ausnahme des Abs 3 zulässig. -/
  | erlaubt
  /-- Der Preis ist unzulässig: weder die Unterschreitung bis 5 % noch die Ausnahme greift. -/
  | verboten
  /-- Das Gesetz regelt den Fall nicht (Vorgängergesetz, Schulbuchaktion). -/
  | nichtGeregelt
  /-- Die Antwort hängt an einer offenen Frage (Nachweis, altes Recht, Bekanntmachung, Monatsende). -/
  | offen
  deriving DecidableEq, Repr

/-- Geltung des Gesetzes für einen Verkauf (§ 10 und § 8 Abs 3). -/
inductive Geltung where
  /-- Das Gesetz gilt für den Verkauf. -/
  | gilt
  /-- Das Gesetz gilt nicht (Schulbuchaktion, § 8 Abs 3). -/
  | giltNicht
  /-- Vor dem 1. 1. 2023 gilt das Vorgängergesetz, das hier nicht modelliert ist. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 1: „höchstens bis zu 5%“ unter dem Mindestpreis. Beträge in Cent, Umsatzsteuer inklusive (§ 3 Z 5).
    `95 · mindest ≤ 100 · verkauf`: exakt, ohne Rundung (Lesart). Ein Preis über dem Mindestpreis erfüllt die Grenze auch. -/
def hoechstens5Prozent (mindestCent verkaufCent : Nat) : Bool := decide (95 * mindestCent ≤ 100 * verkaufCent)

/-- § 7 Abs 3: die Ausnahme für Lagerware. Die Eingaben sind Tatsachen (Daten, Ankündigung, Verpflichtung, altes Recht) und die
    Wertung `nachweis` (Abs 4). -/
structure Lagerfall where
  /-- Der Tag, an dem die Frage beantwortet wird (Stichtag). -/
  heute : Datum
  /-- Erste Bekanntmachung des Mindestpreises nach § 5. -/
  erstBekanntAm : Datum
  /-- Lieferzeitpunkt der Ware (Datum). -/
  lieferung : Datum
  /-- Der Verkauf ist ausdrücklich als „Lagerabverkauf“ angekündigt (§ 7 Abs 3 Satz 2). -/
  lagerabverkaufAngekuendigt : Bool
  /-- Die Letztverkäuferin oder der Letztverkäufer ist selbst zur Festsetzung verpflichtet (§ 7 Abs 3 Satz 3). -/
  selbstVerpflichtet : Bool
  /-- Der Mindestpreis stammt aus dem Gesetz von 2000 (§ 13). -/
  altesRecht : Bool
  /-- Nachweis der Voraussetzungen (§ 7 Abs 4): `ja` gelungen, `nein` gescheitert, `offen` noch nicht geprüft. -/
  nachweis : Wertung

/-- Ob der Tag `x` mehr als `n` Monate vor `heute` liegt (§ 7 Abs 3: „vor mehr als 24 Monaten“, „länger als sechs Monate“).
    Hat der Zielmonat den Tag von `heute` nicht (31. August minus sechs Monate), gilt: `x` vor dem Monatsletzten `ja`,
    am Monatsletzten `offen`, danach `nein` (Lesart). -/
def vorNMonaten (x heute : Datum) (n : Nat) : Wertung :=
  let g := AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck heute n
  if heute.tag ≤ Datum.tageImMonat g.jahr g.monat then
    (if Datum.lt x g then .ja else .nein)
  else if Datum.lt x g then .ja
  else if Datum.le x g then .offen
  else .nein

/-- Ob die Ausnahme des § 7 Abs 3 greift: die Zeitbedingungen (`vorNMonaten`) und die Ankündigung. Ein feststehender Ausschluss
    (keine Ankündigung, eigene Verpflichtung, Zeitbedingung nicht erfüllt, Nachweis gescheitert) gibt `nein`. Bei altem Recht (§ 13) `offen`. -/
def Lagerfall.ausnahme (l : Lagerfall) : Wertung :=
  let z := Wertung.und (vorNMonaten l.erstBekanntAm l.heute 24) (vorNMonaten l.lieferung l.heute 6)
  if (l.lagerabverkaufAngekuendigt && !l.selbstVerpflichtet) = false then .nein
  else if z = .nein then .nein
  else if l.nachweis = .nein then .nein
  else if l.altesRecht then .offen
  else Wertung.und z l.nachweis

/-- § 7 Abs 1 und 3 zusammen: darf der Verkaufspreis unterschritten werden? Ohne bekanntgemachten Mindestpreis: `offen`. Nur § 7; die Ausnahmen des § 8 sind gesondert zu prüfen. -/
def preisRegel (bekannt : Bool) (mindestCent verkaufCent : Nat) (l : Lagerfall) : Preisergebnis :=
  if bekannt = false then .offen
  else if hoechstens5Prozent mindestCent verkaufCent then .erlaubt
  else match l.ausnahme with
    | .ja => .erlaubt
    | .nein => .verboten
    | .offen => .offen

/-- § 8 Abs 1 Z 1: Verkauf an öffentliche und Schulbibliotheken „im Ausmaß von maximal 10%“. `false` heißt nur: nicht nach § 8 zulässig. -/
def bibliothekZulaessig (mindestCent verkaufCent : Nat) : Bool := decide (90 * mindestCent ≤ 100 * verkaufCent)

/-- § 8 Abs 1 Z 2: Hörerschein, nur wenn für das Buch ein Hörerscheinpreis festgelegt ist, „im Ausmaß von maximal 20%“, und der
    Hörerschein vorgelegt wird (Tatsache, Vorlage). `false` heißt nur: nicht nach § 8 zulässig. -/
def hoererscheinZulaessig (festgelegt vorgelegt eigenbedarf : Bool) (mindestCent verkaufCent : Nat) : Bool :=
  festgelegt && vorgelegt && eigenbedarf && decide (80 * mindestCent ≤ 100 * verkaufCent)

/-- Empfängerkreis des § 8 Abs 2 (freies Ermessen). -/
inductive Empfaenger where
  /-- Verlegerinnen und Verleger, Importeurinnen und Importeure, Buchhändlerinnen und Buchhändler (Z 1). -/
  | handel
  /-- Arbeitnehmerinnen und Arbeitnehmer dieser Unternehmen (Z 1, Eigenbedarf). -/
  | arbeitnehmer
  /-- Autorinnen und Autoren eines Verlags für Publikationen dieses Verlags (Z 2, Eigenbedarf). -/
  | autor
  /-- Alle anderen. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 8 Abs 2: ohne Grenze („nach freiem Ermessen“). Für Arbeitnehmer und Autoren nur für den Eigenbedarf. Ob „für deren Eigenbedarf“
    auch die Unternehmen der Z 1 bindet, lässt der Satzbau offen: ohne Eigenbedarf ist das Ergebnis dort `offen`. -/
def freiesErmessenZulaessig : Empfaenger → Bool → Wertung
  | .handel, true => .ja
  | .handel, false => .offen
  | .arbeitnehmer, b => Wertung.ofBool b
  | .autor, b => Wertung.ofBool b
  | .anderer, _ => .nein

/-- § 10 und § 8 Abs 3: Geltung für einen Verkauf am Tag `stichtag`. -/
def geltungsfall (stichtag : Datum) (schulbuchaktion : Bool) : Geltung :=
  if schulbuchaktion then .giltNicht
  else if Datum.lt stichtag ⟨2023, 1, 1⟩ then .nichtGeregelt
  else .gilt

/-- § 7 Abs 1 und 3 für einen Verkauf am `stichtag` (§ 10). `letztverkauf`: eine Letztverkäuferin oder ein Letztverkäufer verkauft an
    Letztverbraucher (§ 7 Abs 1). Sonst, vor dem 1. 1. 2023 und bei einer Schulbuchaktion regelt § 7 den Fall nicht: `nichtGeregelt`.
    Die Regel von 2000 ist nicht gerechnet. `stichtag` ersetzt `l.heute`. -/
def preisErlaubt (stichtag : Datum) (letztverkauf schulbuchaktion bekannt : Bool) (mindestCent verkaufCent : Nat) (l : Lagerfall) :
    Preisergebnis :=
  match geltungsfall stichtag schulbuchaktion, letztverkauf with
  | .gilt, true => preisRegel bekannt mindestCent verkaufCent { l with heute := stichtag }
  | _, _ => .nichtGeregelt

/-- Ausgewiesen (entfaltet nur die Definition): ohne Bekanntmachung des Mindestpreises ist der Fall `offen`, nie `erlaubt` (Lesart, siehe Kopf). -/
theorem ohne_bekanntmachung_offen (mindestCent verkaufCent : Nat) (l : Lagerfall) :
    preisRegel false mindestCent verkaufCent l = .offen := rfl

/-- Die Preisgrenze ist scharf: mit einem Preis, der mehr als 5 % unter dem Mindestpreis liegt, ist der Preis ohne Ausnahme
    nicht erlaubt. -/
theorem unterschreitung_ueber_5_verboten (mindestCent verkaufCent : Nat) (l : Lagerfall)
    (h : hoechstens5Prozent mindestCent verkaufCent = false) (hn : l.ausnahme = .nein) :
    preisRegel true mindestCent verkaufCent l = .verboten := by
  unfold preisRegel
  simp [h, hn]

/-- Eine Ausnahme ohne Ankündigung „Lagerabverkauf“ greift nicht, auch wenn der Nachweis gelingt (feststehender Ausschluss). -/
theorem ohne_ankuendigung_kein_lagerfall (l : Lagerfall) (h : l.lagerabverkaufAngekuendigt = false) :
    l.ausnahme = .nein := by
  simp [Lagerfall.ausnahme, h]

/-- Beispiel: Mindestpreis 100,00 Euro (10 000 Cent). Bei 95,00 Euro ist die Grenze genau erreicht (erlaubt), bei 94,99 Euro nicht. -/
example : hoechstens5Prozent 10000 9500 = true := by decide
example : hoechstens5Prozent 10000 9499 = false := by decide

/-- Beispiel: Die 24 Monate sind „mehr als 24 Monate“. Heute ist der 15. September 2026. Bekannt am 14. September 2024: mehr als
    24 Monate, Ausnahme möglich. Bekannt am 15. September 2024: genau 24 Monate, nicht mehr als 24, Ausnahme scheidet aus. -/
def beispielLager (erst lief : Datum) (ang selbst : Bool) (nachweis : Wertung) : Lagerfall :=
  { heute := ⟨2026, 9, 15⟩, erstBekanntAm := erst, lieferung := lief, lagerabverkaufAngekuendigt := ang,
    selbstVerpflichtet := selbst, altesRecht := false, nachweis := nachweis }

example : (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true false .ja).ausnahme = .ja := by decide
example : (beispielLager ⟨2024, 9, 15⟩ ⟨2026, 3, 14⟩ true false .ja).ausnahme = .nein := by decide

/-- Beispiel: Ein Verkauf vor dem 1. 1. 2023 ist nicht nach diesem Gesetz zu beurteilen, auch bei 80 Euro und gelungenem Nachweis. -/
example : preisErlaubt ⟨2022, 12, 31⟩ true false true 10000 8000 (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true false .ja) =
    .nichtGeregelt := by decide

/-- Beispiel: Sechs Monate. Lieferung am 15. März 2026 liegt genau sechs Monate zurück (nicht „länger als“), am 14. März 2026
    länger. -/
example : (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 15⟩ true false .ja).ausnahme = .nein := by decide
example : (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true false .ja).ausnahme = .ja := by decide

/-- Beispiel: Der Nachweis entscheidet, wenn alle Zeitbedingungen stimmen. -/
example : (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true false .offen).ausnahme = .offen := by decide
example : (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true false .nein).ausnahme = .nein := by decide

/-- Beispiel: Ein Letztverkäufer, der selbst zur Festsetzung verpflichtet ist, kann sich auf die Ausnahme nicht berufen. -/
example : (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true true .ja).ausnahme = .nein := by decide

/-- Beispiel: Bei altem Recht (§ 13) bleibt die Ausnahme offen. Preis 80 Euro bei 100 Euro Mindestpreis: `offen`, nicht `verboten`. -/
example : preisRegel true 10000 8000 { (beispielLager ⟨2020, 1, 1⟩ ⟨2026, 3, 14⟩ true false .ja) with altesRecht := true } = .offen := by
  decide

/-- Beispiel: Preis 80 Euro bei 100 Euro Mindestpreis, Ausnahme scheitert: `verboten`. Mit gelungenem Nachweis: `erlaubt`. -/
example : preisRegel true 10000 8000 (beispielLager ⟨2024, 9, 15⟩ ⟨2026, 3, 14⟩ true false .ja) = .verboten := by decide
example : preisRegel true 10000 8000 (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true false .ja) = .erlaubt := by decide

/-- Beispiel: Bibliothek bei 100 Euro Mindestpreis: 90 Euro (9 000 Cent) erlaubt, 89,99 Euro nicht. -/
example : bibliothekZulaessig 10000 9000 = true := by decide
example : bibliothekZulaessig 10000 8999 = false := by decide

/-- Beispiel: Hörerschein ohne festgelegten Hörerscheinpreis: nie; mit Preis und Vorlage 80 Euro bei 100 Euro: ja. -/
example : hoererscheinZulaessig false true true 10000 8000 = false := by decide
example : hoererscheinZulaessig true true true 10000 8000 = true := by decide
example : hoererscheinZulaessig true true true 10000 7999 = false := by decide
example : hoererscheinZulaessig true true false 10000 8000 = false := by decide

/-- Beispiel: Freies Ermessen; beim Unternehmen ohne Eigenbedarf offen, beim Arbeitnehmer ohne Eigenbedarf nicht. -/
example : freiesErmessenZulaessig .handel true = .ja := by decide
example : freiesErmessenZulaessig .handel false = .offen := by decide
example : freiesErmessenZulaessig .arbeitnehmer false = .nein := by decide
example : freiesErmessenZulaessig .anderer true = .nein := by decide
example : freiesErmessenZulaessig .autor false = .nein := by decide

/-- Beispiel: Vor dem 1. 1. 2023 gilt das Vorgängergesetz (nicht modelliert), am 1. 1. 2023 das Gesetz; eine Schulbuchaktion
    fällt heraus. -/
example : geltungsfall ⟨2022, 12, 31⟩ false = .nichtGeregelt := by decide
example : geltungsfall ⟨2023, 1, 1⟩ false = .gilt := by decide
example : geltungsfall ⟨2024, 6, 1⟩ true = .giltNicht := by decide

/-- Beispiel: Das Monatsende ist `offen`, nicht `nein`. Heute der 31. August 2026: Lieferung am 27. Februar 2026 ist länger her (`ja`), am
    28. Februar `offen`, am 1. März `nein`. -/
example : ({ (beispielLager ⟨2024, 8, 30⟩ ⟨2026, 2, 27⟩ true false .ja) with heute := ⟨2026, 8, 31⟩ }).ausnahme = .ja := by decide
example : ({ (beispielLager ⟨2024, 8, 30⟩ ⟨2026, 2, 28⟩ true false .ja) with heute := ⟨2026, 8, 31⟩ }).ausnahme = .offen := by decide
example : ({ (beispielLager ⟨2024, 8, 30⟩ ⟨2026, 3, 1⟩ true false .ja) with heute := ⟨2026, 8, 31⟩ }).ausnahme = .nein := by decide

end AustrianLawLean.BPBG
