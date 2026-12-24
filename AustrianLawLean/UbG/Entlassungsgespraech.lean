import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Entlassung
import AustrianLawLean.UbG.Geltung

/-!
# Verhältnismäßigkeit der Fortsetzung, Entlassungsgespräch und Verständigungen (§§ 32a, 32b UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 32a (`NOR40245869`),
§ 32b (`NOR40245886`).

Zitate:
* **§ 32a UbG:**
  * § 32a Satz 1: „Bei der Prüfung, ob die Unterbringung fortzusetzen oder aufzuheben ist, ist abzuwägen, ob die Dauer und Intensität der Freiheitsbeschränkung im Verhältnis zur erforderlichen Gefahrenabwehr angemessen sind.“
  * § 32a Satz 2: „Dabei ist zu berücksichtigen, ob durch eine zeitlich begrenzte Fortführung der Unterbringung, insbesondere durch einen zu erwartenden und nur im Rahmen der Unterbringung erreichbaren Behandlungsfortschritt, die Wahrscheinlichkeit wesentlich verringert werden kann, dass der Patient in absehbarer Zeit nach der Aufhebung der Unterbringung neuerlich in seiner Freiheit beschränkt werden muss.“
* **§ 32b UbG:**
  * § 32b Abs 1 Satz 1: „Der Abteilungsleiter hat bis zur Aufhebung der Unterbringung mit dem Patienten ein Gespräch darüber zu führen, welche Behandlungen und Maßnahmen seine Situation während der Unterbringung verbessert haben, wie er sich seinen Alltag nach der Entlassung aus der psychiatrischen Abteilung vorstellt und auf welche Art und Weise in einer neuerlichen Gefährdungssituation vorgegangen werden soll.“
  * § 32b Abs 1 Satz 2: „Dem Patienten ist die Möglichkeit anzubieten, das Gespräch in Anwesenheit einer von ihm benannten Person durchzuführen.“
  * § 32b Abs 2 Satz 1: „Auf Verlangen des Patienten ist von diesem und dem Abteilungsleiter für den Fall einer erneuten stationären Behandlung in der konkreten psychiatrischen Abteilung ein Behandlungsplan festzulegen; dieser kann etwa Absprachen zu Medikamenten und deren Verabreichung, Hinweise, wie Beschränkungen in Krisensituationen vermieden werden können, Angaben zur ambulanten Behandlung sowie Kontaktwünsche enthalten.“
  * § 32b Abs 2 Satz 2: „Der Behandlungsplan ist in der Krankengeschichte zu dokumentieren und dem Patienten in Kopie auszufolgen.“
  * § 32b Abs 3: „Der Abteilungsleiter hat sich nachweislich um eine angemessene soziale und psychiatrische Betreuung des Patienten zu bemühen, soweit er eine solche nach dessen Entlassung für erforderlich hält.“
  * § 32b Abs 4 Satz 1: „Der Abteilungsleiter hat von der Aufhebung der Unterbringung unverzüglich das Gericht, den Vertreter und die Vertrauensperson des Patienten zu verständigen.“
  * § 32b Abs 4 Satz 2: „Im Fall eines Erwachsenenvertreters ist dieser unabhängig von seinem Wirkungsbereich zu verständigen, es sei denn die betroffene Person ist schon umfassend betreut.“
  * § 32b Abs 4 Satz 3: „Wenn der Patient nach entsprechender Belehrung nicht widerspricht, hat der Abteilungsleiter auch einen Angehörigen, der mit ihm im gemeinsamen Haushalt lebt oder für ihn sorgt, oder die Einrichtung, die ihn umfassend betreut, zu verständigen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH) zu §§ 32a und 32b: 0 Treffer (auch die Volltextsuche nach „§ 32a UbG“: 0); VwGH zu § 32a: 0;
VfGH: 0. Nicht abgefragt: LVwG.

## Befunde

* **Die Abwägung ist nicht neu** (`ubgEntlassungsgespraech_abwaegung_seit_2010`): § 32a gilt mit demselben Inhalt seit 1. Juli 2010; die Novelle 2022
  hat nur „Kranke“ durch „Patient“ ersetzt. Vor diesem Tag gibt das Modell keine Antwort.
* **Ein Behandlungsplan nur auf Wunsch** (`ubgEntlassungsgespraech_plan_nur_auf_verlangen`).

**Annahmen:**

* **Die Abwägung** (§ 32a Satz 1) ist eine Wertung: Es gibt keine gesetzliche Schwelle; der Behandlungsfortschritt (Satz 2) ist ein Umstand,
  den die Wertung berücksichtigt. Ob er die Wahrscheinlichkeit wesentlich verringert, wird nicht gerechnet.
* **Abwägung nur, wenn § 3 noch vorliegt:** Fehlen die Voraussetzungen, ist schon nach § 32 Abs 2 aufzuheben
  (`UbG.Entlassung.aufhebungNachAbs2`).
* **§ 32b Abs 4 Satz 2:** Gelesen als ‚auch außerhalb seines Wirkungsbereichs, außer die Person ist schon umfassend betreut‘; ist sie es, wird
  der Erwachsenenvertreter nur verständigt, wenn er nach allgemeiner Regel (Satz 1, „Vertreter“) zuständig ist, also sein Wirkungsbereich die
  Sache erfasst. Ob Wirkungsbereich und Betreuung vorliegen, ist Eingabe.
* **§ 32b** ist neu seit 1. Juli 2023 (§ 42 Abs 5 Z 2). **Minderjährige:** § 40f Abs 2 verlangt bei der Betreuung zusätzlich die Anhörung des
  Kinder- und Jugendhilfeträgers; die Antworten hier ändert das nicht.

## Nicht modelliert

* @nicht-modelliert p32a/t1/satz2: Umstand, der in die Wertung des Satzes 1 eingeht; keine eigene Folge.
* @nicht-modelliert p32b/abs1/satz1: Inhalt des Gesprächs (verbessernde Maßnahmen, Alltag, Vorgehen bei neuer Gefährdung) ist Gesprächsstoff;
  gerechnet wird nur, ob es zu führen ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32a, 32b UbG (Abwägung, Entlassungsgespräch, Behandlungsplan, Verständigung) | `ubgEntlassungsgespraech_ohne_voraussetzungen`, `ubgEntlassungsgespraech_abwaegung_offen`, `ubgEntlassungsgespraech_abwaegung_seit_2010`, `ubgEntlassungsgespraech_plan_nur_auf_verlangen`, `ubgEntlassungsgespraech_beispiele`

namespace AustrianLawLean.UbG.Entlassungsgespraech

open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.UbG.Voraussetzungen (Sachverhalt)
open AustrianLawLean.UbG.Entlassung (Aufhebung aufhebungNachAbs2)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ob die Unterbringung nach § 32a fortzusetzen ist. -/
inductive Fortsetzung where
  /-- Die Voraussetzungen des § 3 fehlen: Es gibt nichts abzuwägen, aufzuheben ist nach § 32 Abs 2. -/
  | aufheben
  /-- Dauer und Intensität stehen im Verhältnis zur erforderlichen Gefahrenabwehr. -/
  | angemessen
  /-- Sie stehen nicht im Verhältnis. -/
  | unangemessen
  /-- Die Abwägung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 32a Satz 1 UbG, nach § 32 Abs 2, für eine Prüfung am Tag `pruefung`. Seit 1. Juli 2010 (§ 42 Abs 3) mit demselben Inhalt in Kraft, davor
    keine Antwort (`none`).

    @key 10002936/p32a/t1/satz1 -/
def abwaegung (pruefung : Datum) (s : Sachverhalt) (angemessen : Wertung) : Option Fortsetzung :=
  if Datum.lt ⟨2010, 6, 30⟩ pruefung = true then
    some (if aufhebungNachAbs2 s = .mussAufheben then .aufheben
    else match angemessen with
      | .ja => .angemessen
      | .nein => .unangemessen
      | .offen => .offen)
  else none

/-- § 32b Abs 1: Das Gespräch und das Angebot der Begleitung. -/
structure Gespraech where
  /-- Bis zur Aufhebung ist das Gespräch zu führen. -/
  fuehren : Bool
  /-- Die Anwesenheit einer benannten Person ist anzubieten. -/
  begleitungAnbieten : Bool
  deriving DecidableEq, Repr

/-- § 32b Abs 1 UbG.

    @key 10002936/p32b/abs1/satz2 -/
def gespraech (l : Lage) (untergebracht : Bool) : Zeitlich Gespraech :=
  anwenden .ereignis l ⟨untergebracht, untergebracht⟩

/-- § 32b Abs 2: Der Behandlungsplan. -/
structure Plan where
  /-- Festzulegen von Patient und Abteilungsleiter. -/
  festlegen : Bool
  /-- In der Krankengeschichte zu dokumentieren. -/
  dokumentieren : Bool
  /-- In Kopie auszufolgen. -/
  kopie : Bool
  deriving DecidableEq, Repr

/-- § 32b Abs 2 UbG: nur auf Verlangen.

    @key 10002936/p32b/abs2/satz1
    @key 10002936/p32b/abs2/satz2 -/
def behandlungsplan (l : Lage) (verlangt : Bool) : Zeitlich Plan :=
  anwenden .ereignis l ⟨verlangt, verlangt, verlangt⟩

/-- § 32b Abs 3: Ob die Bemühung um Betreuung erfüllt ist. -/
inductive Bemuehung where
  /-- Der Abteilungsleiter hält Betreuung nicht für erforderlich: nach Abs 3 nichts geboten. -/
  | nichtGeboten
  /-- Nachweislich bemüht. -/
  | erfuellt
  /-- Nicht erfüllt. -/
  | nichtErfuellt
  deriving DecidableEq, Repr

/-- § 32b Abs 3 UbG: Die nachweisliche Bemühung, soweit der Abteilungsleiter Betreuung für erforderlich hält.

    @key 10002936/p32b/abs3 -/
def betreuungBemuehen (l : Lage) (haeltFuerErforderlich bemueht nachgewiesen : Bool) : Zeitlich Bemuehung :=
  anwenden .ereignis l (if haeltFuerErforderlich = false then .nichtGeboten
    else if bemueht = true ∧ nachgewiesen = true then .erfuellt else .nichtErfuellt)

/-- Die Verständigungen bei der Aufhebung. -/
structure Verstaendigung where
  /-- Gericht. -/
  gericht : Bool
  /-- Vertreter. -/
  vertreter : Bool
  /-- Vertrauensperson. -/
  vertrauensperson : Bool
  /-- Erwachsenenvertreter. -/
  erwachsenenvertreter : Bool
  /-- Angehöriger oder umfassend betreuende Einrichtung. -/
  angehoerigerOderEinrichtung : Bool
  deriving DecidableEq, Repr

/-- Wen es bei der Aufhebung gibt und was gilt. -/
structure Aufhebungslage where
  /-- Die Unterbringung wird aufgehoben. -/
  aufgehoben : Bool
  /-- Es gibt einen Vertreter. -/
  vertreter : Bool
  /-- Es gibt eine Vertrauensperson. -/
  vertrauensperson : Bool
  /-- Es gibt einen Erwachsenenvertreter. -/
  erwachsenenvertreter : Bool
  /-- Dessen Wirkungsbereich erfasst die Sache. -/
  wirkungsbereichErfasst : Bool
  /-- Die Person ist schon umfassend betreut. -/
  umfassendBetreut : Bool
  /-- Es gibt einen Angehörigen (Haushalt oder Sorge) oder eine Einrichtung. -/
  angehoerigerOderEinrichtung : Bool
  /-- Die Person wurde belehrt. -/
  belehrt : Bool
  /-- Sie widerspricht. -/
  widersprochen : Bool
  deriving DecidableEq, Repr

/-- § 32b Abs 4 UbG: unverzüglich.

    @key 10002936/p32b/abs4/satz1
    @key 10002936/p32b/abs4/satz2
    @key 10002936/p32b/abs4/satz3 -/
def verstaendigung (l : Lage) (a : Aufhebungslage) : Zeitlich Verstaendigung :=
  anwenden .ereignis l
    (if a.aufgehoben = true then
      ⟨true, a.vertreter, a.vertrauensperson,
        a.erwachsenenvertreter && (!a.umfassendBetreut || a.wirkungsbereichErfasst),
        a.angehoerigerOderEinrichtung && a.belehrt && !a.widersprochen⟩
    else ⟨false, false, false, false, false⟩)

/-- § 32 Abs 2 vor § 32a: Fehlt § 3, hilft keine Abwägung. -/
theorem ubgEntlassungsgespraech_ohne_voraussetzungen (w : Wertung) :
    abwaegung ⟨2024, 3, 4⟩ ⟨false, true, false⟩ w = some .aufheben := by
  cases w <;> decide

/-- § 32a Satz 1: Eine offene Abwägung bleibt offen. -/
theorem ubgEntlassungsgespraech_abwaegung_offen :
    abwaegung ⟨2024, 3, 4⟩ Voraussetzungen.voll .offen = some .offen ∧
    abwaegung ⟨2024, 3, 4⟩ Voraussetzungen.voll .ja = some .angemessen ∧
    abwaegung ⟨2024, 3, 4⟩ Voraussetzungen.voll .nein = some .unangemessen := by
  decide

/-- § 42 Abs 3: § 32a gilt seit 1. Juli 2010, auch vor der Novelle 2022. -/
theorem ubgEntlassungsgespraech_abwaegung_seit_2010 :
    abwaegung ⟨2010, 6, 30⟩ Voraussetzungen.voll .ja = none ∧
    abwaegung ⟨2010, 7, 1⟩ Voraussetzungen.voll .ja = some .angemessen ∧
    abwaegung ⟨2023, 6, 30⟩ Voraussetzungen.voll .nein = some .unangemessen := by
  decide

/-- § 32b Abs 2: Ohne Verlangen kein Behandlungsplan. -/
theorem ubgEntlassungsgespraech_plan_nur_auf_verlangen :
    behandlungsplan Geltung.neu false = .geprueft ⟨false, false, false⟩ ∧
    behandlungsplan Geltung.neu true = .geprueft ⟨true, true, true⟩ := by
  decide

/-- § 32b Abs 4: Erwachsenenvertreter außerhalb des Wirkungsbereichs; Widerspruch gegen die Verständigung des Angehörigen. -/
theorem ubgEntlassungsgespraech_beispiele :
    verstaendigung Geltung.neu ⟨true, false, true, true, false, false, true, true, false⟩ = .geprueft ⟨true, false, true, true, true⟩ ∧
    verstaendigung Geltung.neu ⟨true, false, true, true, false, true, true, true, true⟩ = .geprueft ⟨true, false, true, false, false⟩ ∧
    verstaendigung Geltung.neu ⟨true, true, false, true, true, true, true, false, false⟩ = .geprueft ⟨true, true, false, true, false⟩ ∧
    verstaendigung Geltung.neu ⟨false, true, true, true, true, false, true, true, false⟩ = .geprueft ⟨false, false, false, false, false⟩ ∧
    gespraech Geltung.neu true = .geprueft ⟨true, true⟩ ∧ betreuungBemuehen Geltung.neu false false false = .geprueft .nichtGeboten ∧
    betreuungBemuehen Geltung.neu true true true = .geprueft .erfuellt ∧ betreuungBemuehen Geltung.neu true true false = .geprueft .nichtErfuellt ∧
    betreuungBemuehen Geltung.neu true false true = .geprueft .nichtErfuellt := by
  decide

end AustrianLawLean.UbG.Entlassungsgespraech
