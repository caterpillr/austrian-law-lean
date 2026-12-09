import AustrianLawLean.NISG.Einstufung
import AustrianLawLean.NISG.Registrierung

/-!
# NISG 2026: Verwaltungsstrafen, Höchstbeträge und Stellen der öffentlichen Verwaltung (§§ 44, 45, 46 NISG 2026)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Netz- und Informationssystemsicherheitsgesetz 2026 (NISG 2026, BGBl. I Nr. 94/2025,
Gesetzesnummer 20013065): § 44 (`NOR40273905`), § 45 (`NOR40273906`), § 46 (`NOR40273907`). Eine Abfrage der Paragraphenliste mit den Fassungsdaten
2. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 44 Abs 1 Satz 1 und 3 NISG 2026:** „Den Bezirksverwaltungsbehörden obliegt die Verhängung von Verwaltungsstrafen gemäß § 45. […] Die Bezirksverwaltungsbehörde hat der
  Cybersicherheitsbehörde einen jährlichen Bericht über eingeleitete Verwaltungsstrafverfahren sowie die Gründe für die Nichteinleitung oder Einstellung von Verwaltungsstrafverfahren
  nach standardisierten Vorgaben bis zum 31. März des Folgejahres zu übermitteln.“
* **§ 44 Abs 3 NISG 2026 (Einleitung):** „Die Bezirksverwaltungsbehörde kann Geldstrafen gegen eine juristische Person oder eingetragene Personengesellschaft verhängen, wenn
  Verwaltungsübertretungen gemäß § 45 Abs. 1 und 4 durch Personen begangen wurden, die entweder allein oder als Teil eines Organs der juristischen Person oder der eingetragenen
  Personengesellschaft gehandelt haben und eine Führungsposition innerhalb einer juristischen Person oder eingetragenen Personengesellschaft aufgrund 1. der Befugnis zur Vertretung […],
  2. der Befugnis, Entscheidungen im Namen […] zu treffen, oder 3. einer Kontrollbefugnis innerhalb […] innehaben.“
* **§ 44 Abs 4 NISG 2026:** „Juristische Personen oder eingetragene Personengesellschaften können wegen Verwaltungsübertretungen gemäß § 45 Abs. 1 und 4 auch verantwortlich gemacht werden,
  wenn mangelnde Überwachung oder Kontrolle durch eine in Abs. 3 genannte Person die Begehung dieser Verstöße durch eine für die juristische Person oder eingetragene Personengesellschaft
  tätige Person ermöglicht hat.“
* **§ 44 Abs 5 NISG 2026:** „Von der Bestrafung eines Verantwortlichen gemäß § 9 des Verwaltungsstrafgesetzes 1991 (VStG), BGBl. Nr. 52/1991, ist abzusehen, wenn für denselben Verstoß
  bereits eine Verwaltungsstrafe gegen die juristische Person oder eingetragene Personengesellschaft verhängt wird.“
* **§ 44 Abs 7 NISG 2026:** „Hat die Datenschutzbehörde bereits eine Geldbuße gemäß Art. 58 Abs. 2 lit. i DSGVO für einen Verstoß verhängt, darf die Bezirksverwaltungsbehörde keine
  Geldstrafe nach dem vorliegenden Bundesgesetz verhängen, wenn dem Verstoß dasselbe Verhalten zu Grunde liegt, das Gegenstand der Geldbuße nach Art. 58 Abs. 2 lit. i DSGVO war.“
* **§ 45 Abs 1 NISG 2026 (Einleitung, Z 3, Z 4, Schluss):** „Wer 1. seiner Verpflichtung, Cybersicherheitsschulungen für Leitungsorgane gemäß § 31 Abs. 2 vorzusehen, nicht nachkommt, […]
  3. Risikomanagementmaßnahmen gemäß § 32 nicht umsetzt, soweit dieser Umstand der Cybersicherheitsbehörde nicht nur aufgrund einer Selbstdeklaration gemäß § 33 Abs. 1 bekanntgeworden ist,
  4. seiner Verpflichtung zur Meldung eines erheblichen Cybersicherheitsvorfalls gemäß § 34 Abs. 1 und 2 sowie den damit zusammenhängenden Berichtspflichten nicht entspricht, […]
  begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe nach Maßgabe der Abs. 2 und 3 zu bestrafen.“
* **§ 45 Abs 2 NISG 2026:** „Wer als wesentliche Einrichtung (§ 24 Abs. 1) eine Verwaltungsübertretung gemäß Abs. 1 begeht, ist mit Geldstrafe in Höhe von bis zu 10 000 000 EUR oder bis zu 2 %
  des gesamten weltweiten im vorangegangenen Geschäftsjahr getätigten Umsatzes des Unternehmens, dem die wesentliche Einrichtung angehört, je nachdem, welcher Betrag höher ist, zu bestrafen.“
* **§ 45 Abs 3 NISG 2026:** „Wer als wichtige Einrichtung (§ 24 Abs. 2) eine Verwaltungsübertretung gemäß Abs. 1 begeht, ist mit Geldstrafe in Höhe von bis zu 7 000 000 EUR oder bis zu 1,4 %
  des gesamten weltweiten im vorangegangenen Geschäftsjahr getätigten Umsatzes des Unternehmens, dem die wichtige Einrichtung angehört, je nachdem, welcher Betrag höher ist, zu bestrafen.“
* **§ 45 Abs 4 NISG 2026 (Einleitung, Z 1, Z 2, Schluss):** „Wer 1. sich bei der Cybersicherheitsbehörde nicht fristgerecht gemäß § 29 Abs. 3 registriert oder im Zuge der Registrierung
  wissentlich falsche oder unvollständige Angaben übermittelt, 2. der Cybersicherheitsbehörde Änderungen gemäß § 29 Abs. 4 nicht im dort vorgegebenen Zeitraum bekannt gibt, […] 19. seiner
  Verpflichtung zur Verwendung spezieller IKT-Produkte, -Dienste und -Prozesse gemäß § 40 nicht nachkommt, ist mit Geldstrafe in Höhe von bis zu 50 000 EUR und im Wiederholungsfall bis zu
  100 000 EUR zu bestrafen.“
* **§ 46 Abs 2 Satz 1 NISG 2026 (Verfassungsbestimmung):** „Die Bezirksverwaltungsbehörde hat abweichend von § 45 die Nichteinhaltung der sich aus diesem Bundesgesetz ergebenden Verpflichtungen
  durch als wesentliche oder wichtige Einrichtungen geltende Behörden und sonstige Stellen der öffentlichen Verwaltung, einschließlich der Gebietskörperschaften sowie in Formen des Privatrechts
  eingerichtete Stellen der öffentlichen Verwaltung, mit Bescheid festzustellen und eine angemessene Frist zur Herstellung des rechtmäßigen Zustandes anzuordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NISG" --gericht Vwgh` und `--gericht Vfgh` (je 0 Treffer; das Gesetz gilt erst seit 1. Oktober 2026). Keine Rechtsprechung.

## Befunde

* **Bei großen Konzernen bestimmt der Umsatz den Höchstbetrag, sonst der Fixbetrag (`wesentlich_bis_500_mio_fix`, `wichtig_bis_500_mio_fix`):** Für wesentliche Einrichtungen sind 2 % des weltweiten Umsatzes höher
  als 10 Millionen Euro erst ab einem Umsatz über 500 Millionen Euro, für wichtige Einrichtungen sind 1,4 % höher als 7 Millionen Euro ebenfalls erst über 500 Millionen Euro. Das Gesetz sagt „je nachdem, welcher
  Betrag höher ist“; der Umsatz ist der des **Unternehmens, dem die Einrichtung angehört** (Konzern), nicht nur der Einrichtung.
* **Der Rahmen ist ein Höchstbetrag („bis zu“), keine Strafe (`hoechststrafe_wesentlich_800_mio`):** Die Strafe im Einzelfall bemisst sich nach § 44 Abs 6 mit den Umständen des § 39 Abs 7 (nicht modelliert).
* **Die Fälle des Abs 4 haben einen festen Rahmen unabhängig von der Einstufung und vom Umsatz (`abs4_unabhaengig_von_einstufung`, `abs4_fester_rahmen`):** 50 000 Euro, im Wiederholungsfall 100 000 Euro (`abs4_wiederholung_doppelt`).
  Ausnahmen sind nur die Stelle der öffentlichen Verwaltung (Feststellungsbescheid statt Strafe) und die DSGVO-Sperre.
  Eine nicht fristgerechte Registrierung ist nur bei Verspätung (`NISG.Registrierung.pruefeFrist`) tatbestandsmäßig (`registrierung_verspaetet_ist_tat`); Schuld (§ 5 VStG) steht auf einem anderen Blatt.
* **Stellen der öffentlichen Verwaltung werden nicht nach § 45 gestraft (`oeffentliche_verwaltung_keine_geldstrafe`):** Nach § 46 Abs 2 ergeht ein Feststellungsbescheid mit Frist; bleibt der rechtmäßige Zustand aus, wird
  die Nichteinhaltung veröffentlicht. Das Modell gibt dafür einen eigenen Ausgang (`feststellungsbescheid`), keinen Betrag.
* **Das Strafrecht der Datenschutzbehörde geht vor (`dsgvo_busse_sperrt_geldstrafe`):** Ist für dasselbe Verhalten bereits eine Geldbuße nach Art 58 Abs 2 lit i DSGVO verhängt, darf keine Geldstrafe nach dem NISG ergehen (§ 44 Abs 7).
* **Nicht erfasste Einrichtungen haben im § 45 Abs 1 keinen Rahmen (`nicht_erfasst_kein_rahmen_abs1`):** Abs 2 und 3 nennen nur wesentliche und wichtige Einrichtungen; das Modell sagt dann `keinRahmen`, nicht „null“.

**Annahmen und Lesarten (Issue-Kandidaten, keine Rechtsprechung):**
* **Rundung:** Der Prozentsatz wird in Cent auf ganze Cent abgerundet (`umsatzCent * 2 / 100`, `umsatzCent * 14 / 1000`); Strafen lauten auf ganze Cent; „bis zu“ ist dann genau die abgerundete Zahl (nachgerechnet: 500 Millionen Euro und 51 Cent Umsatz geben 10 000 000,01 Euro, bei 49 Cent 10 000 000,00 Euro).
* **Wiederholungsfall (Abs 4):** Das Gesetz definiert ihn nicht; das Modell nimmt ihn als Parameter (`wiederholung`).
* **Reihenfolge von § 44 Abs 7 und § 46 Abs 2:** Beide führen zu keiner Geldstrafe nach § 45; das Modell nennt bei einer Stelle der öffentlichen Verwaltung den Ausgang des § 46 und prüft die DSGVO-Sperre danach.
* **Z 3 des Abs 1** („nicht nur aufgrund einer Selbstdeklaration gemäß § 33 Abs. 1 bekanntgeworden ist“) ist ein Tatbestandsmerkmal: Ist der Umstand nur durch die Selbstdeklaration bekannt, ist der Tatbestand nicht erfüllt (`tatbestandNichtErfuellt`).
* **Z 6 des Abs 1** gilt nur, „sofern nicht wegen desselben zugrundeliegenden Sachverhalts eine Strafbarkeit nach den Abs. 1 oder 4 besteht“ (Subsidiarität); sie ist nicht modelliert.

## Nicht modelliert

* Verschulden und Strafbemessung (§ 5, §§ 19 f VStG, § 44 Abs 6 mit § 39 Abs 7), Verjährung, Verfahren vor der Bezirksverwaltungsbehörde, Anzeigepflicht der Cybersicherheitsbehörde (§ 44 Abs 1 Satz 2), Informationspflicht (Abs 2).
* Die Zurechnung zu juristischen Personen im Einzelnen (§ 44 Abs 3 und 4, hier nur als Frage der Strafbarkeit `juristischePersonStrafbar`), Verantwortliche nach § 9 VStG (Abs 5 nur als Ausschluss).
* Die Tatbestände des § 45 Abs 1 Z 1 bis 6 und Abs 4 Z 1 bis 19 sind als Aufzählung geführt; ihre Voraussetzungen (§§ 29 bis 40) stehen, soweit modelliert, in `NISG.Registrierung`, `NISG.Meldung` und `NISG.Aufsicht`.
* Die zweite Stufe des § 46 Abs 2 (Veröffentlichung nach Rechtskraft, Stellungnahmefrist, Ausnahmen für Sicherheit) und § 46 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NISG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.NISG.Einstufung (Einstufung euro)
open AustrianLawLean.NISG.Registrierung (Frist pruefeFrist)

/-! ## Tatbestände -/

/-- Die Tatbestände des § 45 Abs 1 (Rahmen nach Abs 2 und 3: Umsatzbezug). -/
inductive Tat1 where
  /-- Z 1: Schulungen für Leitungsorgane (§ 31 Abs 2). -/
  | z1SchulungLeitung
  /-- Z 2: Schulungen für Mitarbeiter (§ 31 Abs 2 zweiter Satz). -/
  | z2SchulungMitarbeiter
  /-- Z 3: Risikomanagementmaßnahmen nicht umgesetzt (§ 32), nicht nur durch Selbstdeklaration bekannt. -/
  | z3Risikomanagement
  /-- Z 4: Meldung eines erheblichen Cybersicherheitsvorfalls und Berichtspflichten (§ 34 Abs 1 und 2). -/
  | z4Meldung
  /-- Z 5: Unterrichtung der Empfänger der Dienste (§ 34 Abs 3). -/
  | z5Unterrichtung
  /-- Z 6: Durchsetzungsmaßnahme nach § 39 Abs 2 nicht fristgerecht befolgt. -/
  | z6Durchsetzung
  deriving DecidableEq, Repr

/-- Die Tatbestände des § 45 Abs 4 (fester Rahmen 50 000 Euro, im Wiederholungsfall 100 000 Euro). -/
inductive Tat4 where
  /-- Z 1: Registrierung nicht fristgerecht (§ 29 Abs 3) oder wissentlich falsche oder unvollständige Angaben. -/
  | z1Registrierung
  /-- Z 2: Änderungen nicht innerhalb der Frist des § 29 Abs 4 mitgeteilt. -/
  | z2Aenderung
  /-- Z 3: Datenbank nach § 30 Abs 1 nicht geführt. -/
  | z3Datenbank
  /-- Z 4: Vorgaben und Verfahren nach § 30 Abs 3 fehlen oder nicht öffentlich. -/
  | z4Vorgaben
  /-- Z 5: Domänennamen-Registrierungsdaten nicht unverzüglich veröffentlicht (§ 30 Abs 4). -/
  | z5Domaenendaten
  /-- Z 6: Zugang zu Domänennamen-Registrierungsdaten nicht gewährt oder nicht binnen 72 Stunden beantwortet (§ 30 Abs 5). -/
  | z6Zugang
  /-- Z 7: Selbstdeklaration nicht fristgerecht (§ 33 Abs 1). -/
  | z7Selbstdeklaration
  /-- Z 8: wissentlich falsche Angaben in der Selbstdeklaration. -/
  | z8FalscheSelbstdeklaration
  /-- Z 9: Prüfbericht nicht fristgerecht (§ 33 Abs 3). -/
  | z9Pruefbericht
  /-- Z 10: geplante Prüfungen nicht fristgerecht bekanntgegeben (§ 33 Abs 5). -/
  | z10Pruefplan
  /-- Z 11: Abschluss oder Rücktritt von Vereinbarungen zum Informationsaustausch nicht bekanntgegeben (§ 36 Abs 4). -/
  | z11Informationsaustausch
  /-- Z 12: Kontrolle nach § 38 Abs 1 Z 1 be- oder verhindert. -/
  | z12Kontrolle
  /-- Z 13: Sicherheitsscan nach § 38 Abs 1 Z 2 be- oder verhindert. -/
  | z13Sicherheitsscan
  /-- Z 14: Informationen nach § 38 Abs 1 Z 3 nicht bereitgestellt. -/
  | z14Information
  /-- Z 15: Zugang zu Daten nach § 38 Abs 1 Z 4 nicht gewährt. -/
  | z15Datenzugang
  /-- Z 16: Ad-hoc-Prüfung nach § 38 Abs 1 Z 5 be- oder verhindert. -/
  | z16AdHocPruefung
  /-- Z 17: Maßnahmen nach § 39 Abs 3 Z 1 lit a und b nicht fristgerecht befolgt. -/
  | z17Massnahmen
  /-- Z 18: Überwachungsbeauftragten bei der Tätigkeit behindert (§ 39 Abs 3 Z 2). -/
  | z18Ueberwachungsbeauftragter
  /-- Z 19: Pflicht zur Verwendung spezieller IKT-Produkte nach § 40 nicht erfüllt. -/
  | z19IKTProdukte
  deriving DecidableEq, Repr

/-- Eine Verwaltungsübertretung nach § 45: Abs 1 (Rahmen nach Abs 2 und 3) oder Abs 4. -/
inductive Tat where
  /-- Tat nach Abs 1. -/
  | abs1 (t : Tat1)
  /-- Tat nach Abs 4. -/
  | abs4 (t : Tat4)
  deriving DecidableEq, Repr

/-! ## Höchstbeträge (§ 45 Abs 2 bis 4) -/

/-- § 45 Abs 2 und 3: der höhere von Fixbetrag und Prozentsatz des weltweiten Jahresumsatzes (in Cent, abgerundet). Wesentlich: 10 Millionen Euro oder 2 %. Wichtig: 7 Millionen Euro oder 1,4 %.
    Nicht erfasste Einrichtungen haben in Abs 2 und 3 keinen Rahmen (`none`). -/
def rahmenAbs1 (e : Einstufung) (weltumsatzCent : Nat) : Option Nat :=
  match e with
  | .wesentlich => some (max (euro 10000000) (weltumsatzCent * 2 / 100))
  | .wichtig => some (max (euro 7000000) (weltumsatzCent * 14 / 1000))
  | .nichtErfasst => none

/-- § 45 Abs 4: 50 000 Euro, im Wiederholungsfall 100 000 Euro (in Cent), unabhängig von der Einstufung. -/
def rahmenAbs4 (wiederholung : Bool) : Nat := if wiederholung then euro 100000 else euro 50000

/-- Im Wiederholungsfall verdoppelt sich der Höchstbetrag genau (Abs 4) (ausgewiesen: entfaltet nur die Definition). -/
theorem abs4_wiederholung_doppelt : rahmenAbs4 true = 2 * rahmenAbs4 false := by
  decide

/-- Die Beträge des Abs 4 in Cent (50 000 und 100 000 Euro); die Funktion hat keinen Parameter für die Einstufung (ausgewiesen: entfaltet nur die Definition). -/
theorem abs4_unabhaengig_von_einstufung (w : Bool) : rahmenAbs4 w = if w then 10000000 else 5000000 := by
  cases w <;> decide

/-- Wesentliche Einrichtung, Konzernumsatz 800 Millionen Euro: Höchstbetrag 16 Millionen Euro (2 %). -/
theorem hoechststrafe_wesentlich_800_mio :
    rahmenAbs1 .wesentlich (euro 800000000) = some (euro 16000000) := by
  decide

/-- Wichtige Einrichtung, Konzernumsatz 1 Milliarde Euro: Höchstbetrag 14 Millionen Euro (1,4 %). -/
theorem hoechststrafe_wichtig_1_mrd :
    rahmenAbs1 .wichtig (euro 1000000000) = some (euro 14000000) := by
  decide

/-- Bis zu einem Konzernumsatz von 500 Millionen Euro gilt für wesentliche Einrichtungen der Fixbetrag von 10 Millionen Euro. -/
theorem wesentlich_bis_500_mio_fix (u : Nat) (h : u ≤ euro 500000000) :
    rahmenAbs1 .wesentlich u = some (euro 10000000) := by
  unfold rahmenAbs1 euro at *
  simp only [Option.some.injEq]
  omega

/-- Bis zu einem Konzernumsatz von 500 Millionen Euro gilt für wichtige Einrichtungen der Fixbetrag von 7 Millionen Euro. -/
theorem wichtig_bis_500_mio_fix (u : Nat) (h : u ≤ euro 500000000) :
    rahmenAbs1 .wichtig u = some (euro 7000000) := by
  unfold rahmenAbs1 euro at *
  simp only [Option.some.injEq]
  omega

/-- Ab einem Umsatz von mehr als 500 Millionen Euro bestimmt bei wesentlichen Einrichtungen der Prozentsatz (Beispiel 600 Millionen Euro: 12 Millionen Euro). -/
theorem wesentlich_ueber_500_mio_prozent :
    rahmenAbs1 .wesentlich (euro 600000000) = some (euro 12000000) := by
  decide

/-- Eine wesentliche Einrichtung hat bei gleichem Umsatz nie einen niedrigeren Höchstbetrag als eine wichtige (Hilfssatz zu Abs 2 und 3). -/
theorem wesentlich_nicht_milder (u : Nat) :
    ∃ a b, rahmenAbs1 .wesentlich u = some a ∧ rahmenAbs1 .wichtig u = some b ∧ b ≤ a := by
  refine ⟨_, _, rfl, rfl, ?_⟩
  unfold euro
  omega

/-- Nicht erfasste Einrichtungen haben im Abs 1 keinen Rahmen (ausgewiesen: entfaltet nur die Definition). -/
theorem nicht_erfasst_kein_rahmen_abs1 (u : Nat) : rahmenAbs1 .nichtErfasst u = none := rfl

/-! ## Ausgang eines Strafverfahrens -/

/-- Sachverhalt für den Strafrahmen. Es gibt keine Voreinstellung. -/
structure Sachverhalt where
  /-- Einstufung nach § 24 (wesentlich oder wichtig). -/
  einstufung : Einstufung
  /-- Behörde oder sonstige Stelle der öffentlichen Verwaltung (§ 46). -/
  oeffentlicheVerwaltung : Bool
  /-- Die Tat. -/
  tat : Tat
  /-- Weltweiter Umsatz des Unternehmens im vorangegangenen Geschäftsjahr in Cent. -/
  weltumsatzCent : Nat
  /-- Wiederholungsfall (nur für Abs 4). -/
  wiederholung : Bool
  /-- Der Umstand ist der Behörde nur aufgrund einer Selbstdeklaration bekanntgeworden (Abs 1 Z 3). -/
  nurDurchSelbstdeklaration : Bool
  /-- Die Datenschutzbehörde hat für dasselbe Verhalten bereits eine Geldbuße nach Art 58 Abs 2 lit i DSGVO verhängt (§ 44 Abs 7). -/
  dsgvoBusseFuerDasselbeVerhalten : Bool
  deriving Repr

/-- Ausgang: Höchstbetrag, oder warum es keinen Betrag nach § 45 gibt. -/
inductive Ausgang where
  /-- Geldstrafe bis zu diesem Betrag in Cent (nicht die Strafe selbst). -/
  | hoechstens (cent : Nat)
  /-- Keine Strafe nach § 45, sondern Feststellungsbescheid mit Frist (§ 46 Abs 2, öffentliche Verwaltung). -/
  | feststellungsbescheid
  /-- Keine Geldstrafe nach dem NISG, weil die Datenschutzbehörde schon eine Geldbuße verhängt hat (§ 44 Abs 7). -/
  | gesperrtDurchDsgvo
  /-- Der Tatbestand des Abs 1 Z 3 ist nicht erfüllt, weil der Umstand nur durch die Selbstdeklaration bekannt wurde. -/
  | tatbestandNichtErfuellt
  /-- Abs 2 und 3 nennen für die Einstufung keinen Rahmen. -/
  | keinRahmen
  deriving DecidableEq, Repr

/-- Höchstbetrag und Ausgang nach den §§ 44 bis 46. -/
def ausgang (s : Sachverhalt) : Ausgang :=
  if s.oeffentlicheVerwaltung && s.einstufung != .nichtErfasst then .feststellungsbescheid
  else if s.dsgvoBusseFuerDasselbeVerhalten then .gesperrtDurchDsgvo
  else match s.tat with
    | .abs1 .z3Risikomanagement =>
        if s.nurDurchSelbstdeklaration then .tatbestandNichtErfuellt
        else match rahmenAbs1 s.einstufung s.weltumsatzCent with
          | some c => .hoechstens c
          | none => .keinRahmen
    | .abs1 _ =>
        match rahmenAbs1 s.einstufung s.weltumsatzCent with
        | some c => .hoechstens c
        | none => .keinRahmen
    | .abs4 _ => .hoechstens (rahmenAbs4 s.wiederholung)

/-- Eine Stelle der öffentlichen Verwaltung, die als wesentliche oder wichtige Einrichtung gilt, wird nie nach § 45 gestraft (§ 46 Abs 2) (ausgewiesen: entfaltet nur die Definition). -/
theorem oeffentliche_verwaltung_keine_geldstrafe (s : Sachverhalt) (ho : s.oeffentlicheVerwaltung = true)
    (he : s.einstufung ≠ .nichtErfasst) : ausgang s = .feststellungsbescheid := by
  unfold ausgang
  have : (s.einstufung != .nichtErfasst) = true := by
    cases h : s.einstufung <;> simp_all
  simp [ho, this]

/-- Hat die Datenschutzbehörde schon eine Geldbuße verhängt, gibt es nach dem NISG keine Geldstrafe (§ 44 Abs 7), sofern keine öffentliche Verwaltung vorliegt (ausgewiesen: entfaltet nur die Definition). -/
theorem dsgvo_busse_sperrt_geldstrafe (s : Sachverhalt) (ho : s.oeffentlicheVerwaltung = false)
    (hd : s.dsgvoBusseFuerDasselbeVerhalten = true) : ausgang s = .gesperrtDurchDsgvo := by
  simp [ausgang, ho, hd]

/-- Eine Tat nach Abs 4 hat (ohne öffentliche Verwaltung und ohne DSGVO-Sperre) denselben festen Rahmen bei jeder Einstufung und bei jedem Umsatz (ausgewiesen: entfaltet nur die Definition). -/
theorem abs4_fester_rahmen (e : Einstufung) (t : Tat4) (u : Nat) (w : Bool) :
    ausgang ⟨e, false, .abs4 t, u, w, false, false⟩ = .hoechstens (rahmenAbs4 w) := by
  simp [ausgang]

/-- Beispiel: Wesentliche Einrichtung (Konzernumsatz 800 Millionen Euro) meldet einen erheblichen Vorfall nicht (Abs 1 Z 4): Höchstbetrag 16 Millionen Euro. -/
theorem beispiel_meldung_unterlassen :
    ausgang ⟨.wesentlich, false, .abs1 .z4Meldung, euro 800000000, false, false, false⟩ = .hoechstens (euro 16000000) := by
  decide

/-- Beispiel: Wichtige Einrichtung, Risikomanagement nur aus der Selbstdeklaration bekannt: Tatbestand nicht erfüllt. -/
theorem beispiel_selbstdeklaration_z3 :
    ausgang ⟨.wichtig, false, .abs1 .z3Risikomanagement, euro 20000000, false, true, false⟩ = .tatbestandNichtErfuellt := by
  decide

/-! ## Registrierung als Tat (Abs 4 Z 1) -/

/-- Ob die Registrierung am Tag `vorgenommen` bei Fristende `frist` tatbestandsmäßig verspätet ist (nur die objektive Seite des Abs 4 Z 1, erste Alternative). -/
def registrierungVerspaetet (frist vorgenommen : Datum) : Bool :=
  match pruefeFrist frist vorgenommen with
  | .rechtzeitig => false
  | .verspaetet _ => true

/-- Die Registrierung ist genau dann verspätet, wenn sie nach dem letzten Tag der Frist erfolgt (ausgewiesen: entfaltet nur die Definition). -/
theorem registrierung_verspaetet_ist_tat (frist vorgenommen : Datum) :
    registrierungVerspaetet frist vorgenommen = true ↔ Datum.le vorgenommen frist = false := by
  unfold registrierungVerspaetet pruefeFrist
  by_cases h : Datum.le vorgenommen frist = true <;> simp [h]

/-! ## Juristische Personen (§ 44 Abs 3 bis 5) -/

/-- § 44 Abs 3 und 4: Die juristische Person oder eingetragene Personengesellschaft kann bestraft werden, wenn die Tat durch eine Person in Führungsposition begangen wurde (Abs 3) oder
    mangelnde Überwachung durch eine solche Person sie ermöglicht hat (Abs 4). Das Gesetz sagt „kann“: Es ist eine Befugnis, keine Pflicht. -/
def juristischePersonStrafbar (fuehrungspersonHandelt mangelndeUeberwachung : Bool) : Bool :=
  fuehrungspersonHandelt || mangelndeUeberwachung

/-- § 44 Abs 5: Der Verantwortliche nach § 9 VStG wird nicht bestraft, wenn für denselben Verstoß bereits gegen die juristische Person eine Verwaltungsstrafe verhängt wird. `true` heißt
    nur: Abs 5 schließt die Bestrafung nicht aus; ob der Verantwortliche nach § 9 VStG strafbar ist, regelt dieses Modul nicht. -/
def verantwortlicherBestraft (strafeGegenJuristischePersonVerhaengt : Bool) : Bool := !strafeGegenJuristischePersonVerhaengt

/-- Ist die juristische Person bestraft, bleibt der Verantwortliche straffrei (Abs 5) (ausgewiesen: entfaltet nur die Definition). -/
theorem verantwortlicher_straffrei_wenn_juristische_person_bestraft :
    verantwortlicherBestraft true = false := rfl

/-! ## Jahresbericht (§ 44 Abs 1) -/

/-- § 44 Abs 1: Der Jahresbericht der Bezirksverwaltungsbehörde über eingeleitete Verfahren ist bis zum 31. März des Folgejahres zu übermitteln. -/
def jahresberichtBis (berichtsjahr : Nat) : Datum := ⟨berichtsjahr + 1, 3, 31⟩

/-- Beispiel: Der Bericht über das Jahr 2027 ist bis 31. März 2028 zu übermitteln (ausgewiesen: entfaltet nur die Definition). -/
theorem jahresbericht_2027 : jahresberichtBis 2027 = ⟨2028, 3, 31⟩ := rfl

end AustrianLawLean.NISG.Strafen
