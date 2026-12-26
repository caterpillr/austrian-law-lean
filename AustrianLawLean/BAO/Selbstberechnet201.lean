import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Festsetzung198

/-!
# Festsetzung selbstberechneter Abgaben, Haftungsbescheid, Wertzeichen (§§ 201 bis 203a BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 201 (`NOR40149206`), § 201a (`NOR40104668`), § 202
(`NOR40246303`), § 203 (`NOR40246304`), § 203a (`NOR40254857`), Gesetzesnummer `10003940`.

Zitate:
* **§ 201 Abs 1:** „muss nach Maßgabe des Abs. 3 auf Antrag des Abgabepflichtigen oder von Amts wegen eine erstmalige Festsetzung der
  Abgabe mit Abgabenbescheid erfolgen“.
* **§ 201 Abs 2 Z 1:** „von Amts wegen innerhalb eines Jahres ab Bekanntgabe des selbstberechneten Betrages,“
* **§ 201 Abs 3 Z 1:** „wenn der Antrag auf Festsetzung binnen einer Frist von einem Monat ab Bekanntgabe des selbst berechneten Betrages
  eingebracht ist,“
* **§ 201a:** „so ist von der Festsetzung abzusehen, wenn der Abgabepflichtige nachträglich die Selbstberechnung berichtigt.“
* **§ 202 Abs 1:** „Hiebei sind Nachforderungen mittels Haftungsbescheides (§ 224 Abs. 1) geltend zu machen.“
* **§ 203:** „Bei Abgaben, die nach den Abgabenvorschriften in Wertzeichen zu entrichten sind, ist ein Abgabenbescheid nur zu erlassen,
  wenn die Abgabe in Wertzeichen nicht vorschriftsmäßig entrichtet worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §201"` (die ersten zehn) und `"BAO §202"` (die ersten fünf) abgefragt; zu den §§ 201a, 203 und 203a nicht abgefragt. Ausgewählt:

* **VwGH Ro 2024/16/0009** (`ECLI:AT:VWGH:2025:RO2024160009.J01`): »eine Anordnung oder Gestattung der Selbstberechnung einer Abgabe durch die Abgabenvorschriften stets eine Bekanntgabe des selbst berechneten Betrages an die Abgabenbehörde voraussetzt«.
* **VwGH Ra 2024/13/0124** (`ECLI:AT:VWGH:2026:RA2024130124.L03`): »ist es ausgeschlossen, zunächst über Zulässigkeitsvoraussetzungen des § 303 BAO und erst in der Folge über einen gesonderten Sachbescheid abzusprechen.«
* **VwGH Ra 2025/13/0007** (`ECLI:AT:VWGH:2025:RA2025130007.L03`): »Eine gesonderte (und befristete) Antragstellung im Sinne des § 201 Abs. 3 Z 1 BAO ist insoweit zur Bekämpfung des Abgabenanspruchs im Rahmen des Haftungsverfahrens nicht erforderlich.«

Nicht abgefragt: VfGH. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

Keine belegte Spannung in diesem Modul.

## Befunde

* **Befund:** Wer binnen eines Monats ab Bekanntgabe die Festsetzung beantragt, hat Anspruch darauf; danach bis zu einem Jahr steht sie
  im Ermessen (`bao_selbstberechnung_fristen`).

**Annahmen:** Die Richtigkeit der Selbstberechnung und die sinngemäßen Voraussetzungen der §§ 293b, 295, 295a und 303 sind Wertungen
(Änderung und Wiederaufnahme: `BAO.Aenderung`). § 201 in der Fassung für Abgabenansprüche, die nach dem 31. Dezember 2002 entstehen
(§ 323 Abs 11). § 202 Abs 2 seit 1. Jänner 2023 (§ 323 Abs 74). § 323c unterbrach nur Fristen im Rechtsmittelverfahren.

## Nicht modelliert

* Die Selbstberechnung selbst und ihre Fälligkeit (`BAO.SelbstberechneteAbgaben`), die Zusammenfassung mehrerer Abgaben in einem
  Bescheid, die Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 201–203a BAO (Festsetzung selbstberechneter Abgaben, Wertzeichen) | `bao_selbstberechnung_fristen`, `bao_selbstberechnung_beispiele`, `bao_wertzeichen_beispiele`

namespace AustrianLawLean.BAO.Selbstberechnet201

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-- Ein Fall zur Festsetzung einer selbst zu berechnenden Abgabe. -/
structure Fall where
  /-- Tag der Bekanntgabe des selbst berechneten Betrags; `none`: keiner bekannt gegeben. -/
  bekanntgabe : Option Datum
  /-- Der Abgabepflichtige ist zur Bekanntgabe verpflichtet. -/
  verpflichtet : Bool
  /-- Die bekannt gegebene Selbstberechnung erweist sich als nicht richtig. -/
  unrichtig : Wertung
  /-- Antrag auf Festsetzung. -/
  antrag : Option Einbringung
  /-- Tag der amtswegigen Festsetzung. -/
  amtswegigAm : Option Tag
  /-- Voraussetzungen einer Wiederaufnahme bei sinngemäßer Anwendung des § 303. -/
  wiederaufnahme : Wertung
  /-- Voraussetzungen einer Abänderung nach §§ 293b oder 295a bei sinngemäßer Anwendung. -/
  abaenderung : Wertung
  /-- Voraussetzungen einer Änderung nach § 295 bei sinngemäßer Anwendung. -/
  aenderung295 : Wertung

/-- § 201 Abs 1: Gibt es überhaupt Anlass zur erstmaligen Festsetzung? Kein Betrag trotz Verpflichtung oder unrichtige Berechnung.
    @key p201/abs1 -/
def anlass (f : Fall) : Wertung :=
  match f.bekanntgabe with
  | none => Wertung.ofBool f.verpflichtet
  | some _ => f.unrichtig

/-- Antrag binnen der Frist ab Bekanntgabe. Ohne Bekanntgabe oder ohne Antrag nicht. -/
def antragBinnen (k : Kalender) (frist : Frist) (f : Fall) : Bool :=
  match f.bekanntgabe, f.antrag with
  | some d, some e => rechtzeitig (fristEnde k frist d) e false == .rechtzeitig
  | _, _ => false

/-- § 201 Abs 2 Z 1: Amtswegige Festsetzung binnen eines Jahres ab Bekanntgabe.
    @key p201/abs2/z1 -/
def amtswegigBinnenJahr (k : Kalender) (f : Fall) : Bool :=
  match f.bekanntgabe, f.amtswegigAm with
  | some d, some t => decide (t ≤ fristEnde k (.jahre 1) d)
  | _, _ => false

/-- § 201 Abs 3: Muss festgesetzt werden (bei Anlass)? Antrag binnen eines Monats ab Bekanntgabe oder Änderungsvoraussetzungen nach
    § 295.
    @key p201/abs3/satz1, p201/abs3/z1, p201/abs3/z3 -/
def muss (k : Kalender) (f : Fall) : Wertung := Wertung.oder (Wertung.ofBool (antragBinnen k (.monate 1) f)) f.aenderung295

/-- § 201 Abs 2: Darf festgesetzt werden (bei Anlass)? Binnen eines Jahres von Amts wegen oder auf Antrag, ohne bekannt gegebenen
    Betrag, bei Wiederaufnahme- oder Abänderungsvoraussetzungen.
    @key p201/abs2/satz1, p201/abs2/z2, p201/abs2/z3, p201/abs2/z5 -/
def kann (k : Kalender) (f : Fall) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (amtswegigBinnenJahr k f || antragBinnen k (.jahre 1) f || f.bekanntgabe.isNone))
    (Wertung.oder f.wiederaufnahme f.abaenderung)

/-- Ergebnis. -/
inductive Festsetzung where
  /-- Es ist festzusetzen. -/
  | muss
  /-- Es darf festgesetzt werden. -/
  | kann
  /-- Keine Festsetzung nach § 201. -/
  | nicht
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 201: Muss, kann oder darf nicht festgesetzt werden?
    @key p201/abs1, p201/abs2/satz1, p201/abs3/satz1 -/
def festsetzung (k : Kalender) (f : Fall) : Festsetzung :=
  match Wertung.und (anlass f) (muss k f), Wertung.und (anlass f) (kann k f) with
  | .ja, _ => .muss
  | .nein, .ja => .kann
  | .nein, .nein => .nicht
  | _, _ => .offen

-- @nicht-modelliert p201/abs4: mehrere Abgaben derselben Art und desselben Jahres dürfen in einem Bescheid zusammengefasst werden

/-- § 201a: Ist bei Landes- und Gemeindeabgaben von der Festsetzung abzusehen? Die Voraussetzungen liegen vor, und die Selbstberechnung
    wurde nachträglich berichtigt.
    @key p201a/t1 -/
def absehen (landesOderGemeindeabgabe voraussetzungen berichtigt : Bool) : Bool :=
  landesOderGemeindeabgabe && voraussetzungen && berichtigt

/-- § 202 Abs 1 und 2: Gelten §§ 201 und 201a für eine haftungspflichtige Person? Ihr obliegt die Selbstberechnung, und der Betrag
    wurde nicht nach § 240 Abs 3 oder 4 zurückgezahlt und wäre nicht zurückzuzahlen. Nachforderungen mittels Haftungsbescheid.
    @key p202/abs1/satz1, p202/abs1/satz2, p202/abs2 -/
def haftungsbescheidMoeglich (obliegtSelbstberechnung zurueckgezahltOderZurueckzuzahlen : Bool) : Bool :=
  obliegtSelbstberechnung && !zurueckgezahltOderZurueckzuzahlen

/-- § 203: Ist bei in Wertzeichen zu entrichtenden Abgaben ein Abgabenbescheid zu erlassen? Nur bei nicht vorschriftsmäßiger
    Entrichtung.
    @key p203/t1 -/
def wertzeichenBescheidNoetig (vorschriftsmaessigEntrichtet : Bool) : Bool := !vorschriftsmaessigEntrichtet

/-- § 203a: Darf bei nicht vorschriftsmäßig entrichteten Wertzeichen-Abgaben formlos aufgefordert werden? Wie § 198a, höchstens 300
    Euro, nur Landes- und Gemeindeabgaben. Die Folgen der Aufforderung sind gleich geregelt (`Festsetzung198.bescheidNachAufforderung`).
    @key p203a/t1/satz1, p203a/t1/satz2, p203a/z1, p203a/z2, p203a/s1/satz1, p203a/s1/satz2 -/
def wertzeichenFormlos (betrag : Nat) (landesOderGemeindeabgabe vorschriftsmaessigEntrichtet : Bool) : Bool :=
  wertzeichenBescheidNoetig vorschriftsmaessigEntrichtet && Festsetzung198.formlosZulaessig betrag landesOderGemeindeabgabe

-- @nicht-modelliert p203a/s1/satz3: der Bescheid hat den Fälligkeitstag der Aufforderung

/-- Ein Fall mit Bekanntgabe am 2. März 2026, richtig berechnet (Beispiel). -/
def musterFall : Fall := ⟨some ⟨2026, 3, 2⟩, true, .nein, none, none, .nein, .nein, .nein⟩

theorem bao_selbstberechnung_fristen :
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2026 4 2, some (tagNr 2026 4 3)⟩ } = .muss ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2026 4 3, some (tagNr 2026 4 7)⟩ } = .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2027 3 2, some (tagNr 2027 3 4)⟩ } = .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, antrag := some ⟨tagNr 2027 3 3, some (tagNr 2027 3 4)⟩ } = .nicht ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, amtswegigAm := some (tagNr 2027 3 2) } = .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, amtswegigAm := some (tagNr 2027 3 3) } = .nicht := by
  decide

theorem bao_selbstberechnung_beispiele :
    festsetzung kalender2026 musterFall = .nicht ∧ festsetzung kalender2026 { musterFall with unrichtig := .ja } = .nicht ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, aenderung295 := .ja } = .muss ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, wiederaufnahme := .ja } = .kann ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, abaenderung := .ja } = .kann ∧
    festsetzung kalender2026 { musterFall with bekanntgabe := none } = .kann ∧
    festsetzung kalender2026 { musterFall with bekanntgabe := none, verpflichtet := false } = .nicht ∧
    festsetzung kalender2026 { musterFall with unrichtig := .offen, aenderung295 := .ja } = .offen ∧
    festsetzung kalender2026 { musterFall with unrichtig := .ja, aenderung295 := .offen } = .offen ∧
    absehen true true true = true ∧ absehen false true true = false ∧ absehen true false true = false ∧
    absehen true true false = false := by
  decide

theorem bao_wertzeichen_beispiele :
    haftungsbescheidMoeglich true false = true ∧ haftungsbescheidMoeglich true true = false ∧
    haftungsbescheidMoeglich false false = false ∧ wertzeichenBescheidNoetig true = false ∧
    wertzeichenBescheidNoetig false = true ∧ wertzeichenFormlos 30000 true false = true ∧
    wertzeichenFormlos 30001 true false = false ∧ wertzeichenFormlos 30000 false false = false ∧
    wertzeichenFormlos 30000 true true = false := by
  decide

end AustrianLawLean.BAO.Selbstberechnet201
