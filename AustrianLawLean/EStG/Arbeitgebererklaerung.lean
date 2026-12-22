import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.EStG.Anwendungsbeginn

/-!
# Mitteilungen und Erklärungen gegenüber dem Arbeitgeber (§§ 128, 129 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): § 128 (`NOR40263385`), § 129 (`NOR40279896`).

§ 128 verlangt vom Arbeitnehmer bei Antritt des Dienstverhältnisses Name, Sozialversicherungsnummer und Wohnsitz (ersatzweise das Geburtsdatum). § 129 regelt die Erklärung des
Arbeitnehmers (Pensionisten) gegenüber dem Arbeitgeber (der pensionsauszahlenden Stelle) für den Familienbonus Plus, den Alleinverdiener-, Alleinerzieher- und erhöhten
Pensionistenabsetzbetrag: die Angaben je Begünstigung, die Meldung von Änderungen innerhalb eines Monats, die Beschränkung auf einen Arbeitgeber und die zeitlichen Sperren beim
Familienbonus Plus. Die Beträge und Aufteilungen des Familienbonus Plus selbst rechnet `Absetzbetraege` (hier wiederverwendet: `Absetzbetraege.Aufteilung`); dieses Modul rechnet nur die
Verfahrensregeln des Arbeitgebers.

Zitate:
* **§ 128 EStG 1988:**
  * § 128 Satz 1: „Bei Antritt des Dienstverhältnisses hat der Arbeitnehmer dem Arbeitgeber unter Verwendung eines amtlichen Vordruckes und unter Vorlage einer amtlichen Urkunde, die geeignet ist, seine Identität nachzuweisen, folgende Daten bekanntzugeben:“
  * § 128 Strich 1: „Name,“
  * § 128 Strich 2: „Sozialversicherungsnummer,“
  * § 128 Strich 3: „Wohnsitz.“
  * § 128 Schlussteil: „Wurde für den Arbeitnehmer eine Sozialversicherungsnummer nicht vergeben, ist das Geburtsdatum anzuführen.“
* **§ 129 EStG 1988:**
  * § 129 Abs 1: „Für die Inanspruchnahme eines Familienbonus Plus, des Alleinverdiener-, Alleinerzieher-, oder des erhöhten Pensionistenabsetzbetrages hat der Arbeitnehmer (Pensionist) dem Arbeitgeber (der pensionsauszahlenden Stelle) auf einem amtlichen Formular eine Erklärung über das Vorliegen der Voraussetzungen gemäß § 33 Abs. 3a, § 33 Abs. 4 Z 1 oder Z 2 oder § 33 Abs. 6 Z 1 abzugeben oder elektronisch zu übermitteln.“
  * § 129 Abs 2 Satz 1: „In dieser Erklärung ist anzugeben:“
  * § 129 Abs 2 Z 1 Satz 1: „Für die Inanspruchnahme des Alleinverdienerabsetzbetrages:“
  * § 129 Abs 2 Z 1 Strich 1: „Name und Sozialversicherungsnummer des (Ehe-)Partners (§ 106 Abs. 3)“
  * § 129 Abs 2 Z 1 Strich 2: „Name und Sozialversicherungsnummer von Kindern (§ 106 Abs. 1)“
  * § 129 Abs 2 Z 2 Satz 1: „Für die Inanspruchnahme des Alleinerzieherabsetzbetrages:“
  * § 129 Abs 2 Z 2 Strich 1: „Name und Sozialversicherungsnummer von Kindern (§ 106 Abs. 1)“
  * § 129 Abs 2 Z 3 Satz 1: „Für die Inanspruchnahme des erhöhten Pensionistenabsetzbetrages:“
  * § 129 Abs 2 Z 3 Strich 1: „Name und Sozialversicherungsnummer des (Ehe-)Partners (§ 106 Abs. 3)“
  * § 129 Abs 2 Z 4 Satz 1: „Für die Inanspruchnahme eines Familienbonus Plus:“
  * § 129 Abs 2 Z 4 Strich 1: „Name, Sozialversicherungsnummer und Geburtsdatum des Kindes, für das ein Familienbonus Plus berücksichtigt werden soll,“
  * § 129 Abs 2 Z 4 Strich 2: „ob der Arbeitnehmer der Familienbeihilfenberechtigte oder dessen (Ehe-)Partner (§ 33 Abs. 3a) ist“
  * § 129 Abs 2 Z 4 Strich 3: „ob der Arbeitnehmer den gesetzlichen Unterhalt für ein nicht haushaltszugehöriges Kind leistet,“
  * § 129 Abs 2 Z 4 Strich 4: „ob der Familienbonus Plus zur Gänze, zur Hälfte, zu 75% oder zu 25% berücksichtigt werden soll.“
  * § 129 Abs 2 Z 4 Schlussteil: „Weiters ist dem Arbeitgeber (der pensionsauszahlenden Stelle) für die Inanspruchnahme eines Familienbonus Plus ein Nachweis über den Familienbeihilfenanspruch oder über die Unterhaltsleistung vorzulegen oder elektronisch zu übermitteln.“
  * § 129 Abs 3: „Der Arbeitgeber hat die Erklärung des Arbeitnehmers (Pensionisten) zum Lohnkonto (§ 76) zu nehmen.“
  * § 129 Abs 4 Satz 1: „Änderungen der Verhältnisse muss der Arbeitnehmer (Pensionist) dem Arbeitgeber (der pensionsauszahlenden Stelle) innerhalb eines Monats melden.“
  * § 129 Abs 4 Satz 2: „Ab dem Zeitpunkt der Meldung über die Änderung der Verhältnisse hat der Arbeitgeber (die pensionsauszahlende Stelle) den Familienbonus Plus und die Absetzbeträge, beginnend mit dem von der Änderung betroffenen Monat, nicht mehr oder in geänderter Höhe zu berücksichtigen.“
  * § 129 Abs 5: „Die Erklärung für die Inanspruchnahme des Alleinverdienerabsetzbetrages, des Alleinerzieherabsetzbetrages oder des erhöhten Pensionistenabsetzbetrages darf bei Vorliegen mehrerer Arbeitgeber (pensionsauszahlenden Stellen) gleichzeitig nur einem Arbeitgeber (einer pensionsauszahlenden Stelle) vorgelegt oder elektronisch übermittelt werden.“
  * § 129 Abs 6 Satz 1: „Weiters ist beim Familienbonus Plus Folgendes zu berücksichtigen:“
  * § 129 Abs 6 Z 1: „Die Erklärung für die Inanspruchnahme eines Familienbonus Plus darf von jedem Anspruchsberechtigten für ein Kind nur einem Arbeitgeber (einer pensionsauszahlenden Stelle) vorgelegt oder elektronisch übermittelt werden.“
  * § 129 Abs 6 Z 2: „Der Arbeitgeber darf einen Familienbonus Plus nicht für Zeiträume berücksichtigen, für die für das Kind kein Anspruch auf Familienbeihilfe besteht.“
  * § 129 Abs 6 Z 3: „Bei gleichbleibenden Verhältnissen entfaltet eine Erklärung über eine Änderung der Höhe des zu berücksichtigenden Familienbonus Plus erst ab Beginn des folgenden Kalenderjahres Wirkung.“
  * § 129 Abs 6 Z 4 Satz 1: „Der Arbeitgeber darf einen Familienbonus Plus nur bis zu dem Monat berücksichtigen, in dem das Kind das 18. Lebensjahr vollendet.“
  * § 129 Abs 6 Z 4 Satz 2: „Nach Ablauf dieses Monats darf ein Familienbonus Plus nur berücksichtigt werden, wenn dem Arbeitgeber neuerlich eine Erklärung gemäß Abs. 2 Z 4 mit den dort vorgesehenen Nachweisen vorgelegt oder elektronisch übermittelt wird.“
  * § 129 Abs 6 Z 5 Satz 1: „Wird der Familienbonus Plus für ein Kind zur Gänze berücksichtigt, darf der Arbeitgeber diesen nur bis zu dem Monat berücksichtigen, in dem die Voraussetzungen gemäß § 33 Abs. 3a Z 2 lit. a oder Z 3 lit. a vorliegen.“
  * § 129 Abs 6 Z 5 Satz 2: „Nach Ablauf dieses Monats ist dem Arbeitgeber neuerlich eine Erklärung gemäß Abs. 2 Z 4 mit den dort vorgesehenen Nachweisen vorzulegen oder elektronisch zu übermitteln.“
  * § 129 Abs 7: „Eine Haftung des Arbeitgebers nach § 82 besteht nur insoweit, als die Lohnsteuer nach Maßgabe der Verhältnisse, wie sie dem Arbeitgeber aufgrund der, nicht offensichtlich unrichtigen Erklärung gemäß Abs 2 des Arbeitnehmers, beim Steuerabzug bekannt waren, unrichtig berechnet wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `EStG §128`, `EStG §129`, mit Text, erste 10 Treffer): jeweils 0 Treffer. 0 Treffer heißt nur, dass unter dieser Norm im RIS (Justiz) nichts
verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft. VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **Meldung und Änderungsmonat (§ 129 Abs 4 Satz 2):** „Ab dem Zeitpunkt der Meldung über die Änderung … hat der Arbeitgeber … beginnend mit dem von der Änderung betroffenen Monat“ den Familienbonus Plus
  und die Absetzbeträge nicht mehr oder in geänderter Höhe zu berücksichtigen. Das kann rückwirkend ab dem Änderungsmonat (Lesart A, `ersterMonatNachAenderung`) oder erst ab dem Monat der Meldung (Lesart B,
  `ersterMonatNachMeldung`) gelten; beide gehen auseinander, wenn die Meldung in einem späteren Monat als die Änderung erfolgt (`lesarten_aenderung`).
* **Wann das 18. Lebensjahr „vollendet“ wird (§ 129 Abs 6 Z 4):** Die Vollendung am Geburtstag und mit Ablauf des Vortags (so VwGH 95/08/0240, siehe das Modul `Lebensalter`) liegen bei einem Geburtstag am Monatsersten in
  verschiedenen Monaten (`monat18_lesarten`). Das Modell rechnet mit dem Monat des Geburtstags (`monatDes18Geburtstags`).
* **Frist „innerhalb eines Monats“ (§ 129 Abs 4 Satz 1):** Das Modell rechnet mit dem gleichen Tag des Folgemonats (bei kürzerem Monat dessen letzter Tag).
* **Zahlen im Text:** Die Anführung „zu 75 % oder zu 25 %“ in Abs 2 Z 4 steht zusammen mit „zur Gänze, zur Hälfte“; ob alle vier Anteile in jedem Jahr zulässig sind, regelt § 33 Abs 3a, nicht § 129
  (`Absetzbetraege.aufteilungZulaessig2026` und `Absetzbetraege.aufteilungZulaessig2027` sind dort).

## Befunde

* **Angaben nach § 128 (`pflichtangaben128`):** Mit Sozialversicherungsnummer sind es Name, Sozialversicherungsnummer und Wohnsitz; ohne sie treten Name, Wohnsitz und Geburtsdatum an ihre Stelle.
* **Angaben nach § 129 Abs 2 (`erklaerungsangaben`):** Der Familienbonus Plus braucht die meisten Angaben, der erhöhte Pensionistenabsetzbetrag die wenigsten (`angabenzahl`).
* **Eine Erklärung, ein Arbeitgeber (`absetzbetragErklaerungZulaessig`, `familienbonusVorlagenZulaessig`):** Bei den Absetzbeträgen (Abs 5) darf sie gleichzeitig nur einem Arbeitgeber vorgelegt werden; beim Familienbonus Plus (Abs 6 Z 1) von jedem Anspruchsberechtigten für ein Kind nur einem, also je Paar aus Anspruchsberechtigtem und Kind.
* **Form (`erklaerungsform`):** Amtliches Formular oder elektronische Übermittlung (Abs 1).
* **Meldefrist (`meldungRechtzeitig`):** Der gleiche Tag des Folgemonats ist noch rechtzeitig, der folgende Tag nicht.
* **Sperren beim Familienbonus Plus (`fbpSperre`):** Ohne Familienbeihilfenanspruch gesperrt (Z 2); nach dem Monat des 18. Geburtstags nur mit neuer Erklärung (Z 4); bei Berücksichtigung „zur Gänze“ nach dem Monat, in dem die Voraussetzungen nach § 33 Abs 3a
  Z 2 lit a oder Z 3 lit a vorliegen, nur mit neuer Erklärung (Z 5; Lesart: Satz 2 ordnet nur die neuerliche Vorlage an; das Modell liest das als Sperre, bis sie erfolgt ist, weil die Vorlage sonst ohne Wirkung bliebe). Der Monat selbst ist noch nicht gesperrt (`fbp_sperre_grenzen`).
* **Änderung der Höhe (`aenderungWirksamAb`):** Bei gleichbleibenden Verhältnissen wirkt die Erklärung erst ab dem 1. Jänner des Folgejahres.
* **Haftung (`haftungBeschraenkt`, `haftungsobergrenzeCent`):** Die Beschränkung nach Abs 7 greift nur bei nicht offensichtlich unrichtiger Erklärung; die Obergrenze ist der aus den bekannten Verhältnissen zu wenig berechnete Betrag.
* **Nicht-Leerheit:** `beispiel_pflichtangaben`, `beispiel_haftung` und `beispiel_fbp` rechnen Fälle durch.

**Annahmen:** Wer Anspruchsberechtigter, Familienbeihilfenberechtigter oder haushaltszugehörig ist, sind Tatsachen (Pflichtfelder). Ob eine Erklärung „offensichtlich unrichtig“ ist (Abs 7) und eine Urkunde „geeignet“ (§ 128) ist, sind Wertungen als Eingaben
ohne Voreinstellung. Der Monat ist als Paar (Jahr, Monat) geführt.

## Mutationstest

Lauf mit `tools/mutiere.py` am 15. Dezember 2026: 84 Mutanten, 82 gültig, 81 getötet, 1 überlebt, 2 ungültig (Fehler in einer Definition).

* **Überlebender, `formErfuellt` (andere Reihenfolge der Argumente in `Wertung.und`):** `Wertung.und` ist assoziativ und kommutativ; der Mutant ist gleichwertig.
* **Sätze ohne brechenden Mutanten, `lesarten_aenderung` und `haftung_beschraenkt_grenzen`:** Beide hängen an Definitionen aus einer Zeile (`ersterMonatNachAenderung`, `ersterMonatNachMeldung`, `haftungBeschraenkt`); von Hand geprüft: `+ 1` im Monat bricht `lesarten_aenderung`, das Weglassen von `Wertung.nicht` bricht `haftung_beschraenkt_grenzen`.
* **Definitionen ohne gültigen Mutanten (`angabenzahl`, `ersterMonatNachAenderung`, `ersterMonatNachMeldung`, `haftungBeschraenkt`):** Einzeiler ohne Zweige; von Hand mutiert (`+ 1` bei `angabenzahl`, `+ 1` im Monat, ohne `Wertung.nicht`): jeweils gebrochen (von `angabenzahlen`, `lesarten_aenderung`, `haftung_beschraenkt_grenzen`).

## Nicht modelliert

* @nicht-modelliert p129/abs3: Die Pflicht des Arbeitgebers, die Erklärung zum Lohnkonto (§ 76) zu nehmen, hat keine Frist und keine Voraussetzung; sie knüpft an das Lohnkonto an, dessen Führung nicht Gegenstand dieses Pakets ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 128, 129 EStG 1988 (Mitteilung und Erklärung gegenüber dem Arbeitgeber) | `erklaerungsangaben_genau`, `familienbonus_vorlagen_grenzen`, `fbp_sperre_grenzen`

namespace AustrianLawLean.EStG.Arbeitgebererklaerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EStG.Absetzbetraege (Aufteilung)

/-- Einzelne Angaben, die der Arbeitnehmer dem Arbeitgeber macht (§§ 128, 129). -/
inductive Angabe where
  /-- Name des Arbeitnehmers. -/
  | name
  /-- Sozialversicherungsnummer des Arbeitnehmers. -/
  | sozialversicherungsnummer
  /-- Wohnsitz des Arbeitnehmers. -/
  | wohnsitz
  /-- Geburtsdatum des Arbeitnehmers (wenn keine Sozialversicherungsnummer vergeben ist). -/
  | geburtsdatum
  /-- Name des (Ehe-)Partners (§ 106 Abs 3). -/
  | partnerName
  /-- Sozialversicherungsnummer des (Ehe-)Partners. -/
  | partnerSozialversicherungsnummer
  /-- Name des Kindes (§ 106 Abs 1). -/
  | kindName
  /-- Sozialversicherungsnummer des Kindes. -/
  | kindSozialversicherungsnummer
  /-- Geburtsdatum des Kindes. -/
  | kindGeburtsdatum
  /-- Ob der Arbeitnehmer der Familienbeihilfenberechtigte oder dessen (Ehe-)Partner ist. -/
  | familienbeihilfeberechtigter
  /-- Ob der Arbeitnehmer den gesetzlichen Unterhalt für ein nicht haushaltszugehöriges Kind leistet. -/
  | unterhaltFuerNichtHaushaltszugehoerigesKind
  /-- Ob der Familienbonus Plus zur Gänze, zur Hälfte, zu 75 % oder zu 25 % berücksichtigt werden soll. -/
  | aufteilung
  /-- Nachweis über den Familienbeihilfenanspruch oder die Unterhaltsleistung (Schlussteil Z 4). -/
  | nachweisFamilienbeihilfeOderUnterhalt
  deriving DecidableEq, Repr

/-- § 128 Satz 1 und Schlussteil sowie Striche 1 bis 3: Bei Antritt des Dienstverhältnisses hat der Arbeitnehmer dem Arbeitgeber Name, Sozialversicherungsnummer und Wohnsitz bekanntzugeben;
    wurde keine Sozialversicherungsnummer vergeben, ist das Geburtsdatum anzuführen.
    @key p128/t1/satz1
    @key p128/strich1
    @key p128/strich2
    @key p128/strich3
    @key p128/s1 -/
def pflichtangaben128 (sozialversicherungsnummerVergeben : Bool) : List Angabe :=
  if sozialversicherungsnummerVergeben then [.name, .sozialversicherungsnummer, .wohnsitz] else [.name, .wohnsitz, .geburtsdatum]

/-- Form der Mitteilung nach § 128 Satz 1: unter Verwendung eines amtlichen Vordruckes und unter Vorlage einer amtlichen Urkunde, die geeignet ist, die Identität nachzuweisen. `ja`: erfüllt;
    `nein`: nicht erfüllt; `offen`: Eignung der Urkunde nicht entschieden. Der Text nennt keine Rechtsfolge bei einer Abweichung; das Ergebnis sagt nur, ob die Form erfüllt ist.
    @key p128/t1/satz1 -/
def formErfuellt (amtlicherVordruck urkundeVorgelegt : Bool) (urkundeGeeignet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool amtlicherVordruck) (Wertung.und (Wertung.ofBool urkundeVorgelegt) urkundeGeeignet)

/-- Beispiel zu § 128: ohne Vordruck nicht erfüllt, auch wenn die Eignung der Urkunde offen ist (feststehend schlägt offen); mit allem „ja“ erfüllt; sonst offen. -/
theorem beispiel_pflichtangaben :
    pflichtangaben128 true = [.name, .sozialversicherungsnummer, .wohnsitz] ∧ pflichtangaben128 false = [.name, .wohnsitz, .geburtsdatum] ∧
    formErfuellt false true .offen = .nein ∧ formErfuellt true true .ja = .ja ∧ formErfuellt true true .offen = .offen ∧ formErfuellt true false .ja = .nein ∧
    formErfuellt false true .ja = .nein ∧ formErfuellt true false .nein = .nein ∧ formErfuellt false false .ja = .nein := by decide

/-- Die Begünstigungen, für die eine Erklärung nach § 129 Abs 1 abzugeben ist (Voraussetzungen: § 33 Abs 3a, § 33 Abs 4 Z 1 und Z 2, § 33 Abs 6 Z 1). -/
inductive Beguenstigung where
  /-- Familienbonus Plus (§ 33 Abs 3a). -/
  | familienbonusPlus
  /-- Alleinverdienerabsetzbetrag (§ 33 Abs 4 Z 1). -/
  | alleinverdiener
  /-- Alleinerzieherabsetzbetrag (§ 33 Abs 4 Z 2). -/
  | alleinerzieher
  /-- Erhöhter Pensionistenabsetzbetrag (§ 33 Abs 6 Z 1). -/
  | erhoehterPensionist
  deriving DecidableEq, Repr

/-- § 129 Abs 1 und Abs 2: In der Erklärung ist anzugeben, je nach Begünstigung: beim Alleinverdienerabsetzbetrag Name und Sozialversicherungsnummer des (Ehe-)Partners und der Kinder (Z 1), beim
    Alleinerzieherabsetzbetrag Name und Sozialversicherungsnummer der Kinder (Z 2), beim erhöhten Pensionistenabsetzbetrag Name und Sozialversicherungsnummer des (Ehe-)Partners (Z 3), beim Familienbonus
    Plus Name, Sozialversicherungsnummer und Geburtsdatum des Kindes, ob der Arbeitnehmer Familienbeihilfenberechtigter oder dessen Partner ist, ob er den gesetzlichen Unterhalt für ein nicht haushaltszugehöriges
    Kind leistet, und der Anteil, dazu der Nachweis (Z 4 mit Schlussteil).
    @key p129/abs2/satz1
    @key p129/abs2/z1
    @key p129/abs2/z2
    @key p129/abs2/z3
    @key p129/abs2/z4 -/
def erklaerungsangaben : Beguenstigung → List Angabe
  | .alleinverdiener => [.partnerName, .partnerSozialversicherungsnummer, .kindName, .kindSozialversicherungsnummer]
  | .alleinerzieher => [.kindName, .kindSozialversicherungsnummer]
  | .erhoehterPensionist => [.partnerName, .partnerSozialversicherungsnummer]
  | .familienbonusPlus =>
      [.kindName, .kindSozialversicherungsnummer, .kindGeburtsdatum, .familienbeihilfeberechtigter, .unterhaltFuerNichtHaushaltszugehoerigesKind,
       .aufteilung, .nachweisFamilienbeihilfeOderUnterhalt]

/-- Die genauen Angabelisten je Begünstigung (Abs 2 Z 1 bis Z 4). -/
theorem erklaerungsangaben_genau :
    erklaerungsangaben .alleinverdiener = [.partnerName, .partnerSozialversicherungsnummer, .kindName, .kindSozialversicherungsnummer] ∧
    erklaerungsangaben .alleinerzieher = [.kindName, .kindSozialversicherungsnummer] ∧
    erklaerungsangaben .erhoehterPensionist = [.partnerName, .partnerSozialversicherungsnummer] ∧
    erklaerungsangaben .familienbonusPlus = [.kindName, .kindSozialversicherungsnummer, .kindGeburtsdatum, .familienbeihilfeberechtigter,
      .unterhaltFuerNichtHaushaltszugehoerigesKind, .aufteilung, .nachweisFamilienbeihilfeOderUnterhalt] := by decide

/-- Zahl der Angaben je Begünstigung. -/
def angabenzahl (b : Beguenstigung) : Nat := (erklaerungsangaben b).length

/-- Befund zu Abs 2: Der Familienbonus Plus verlangt sieben Angaben, der Alleinverdienerabsetzbetrag vier, der Alleinerzieher- und der erhöhte Pensionistenabsetzbetrag je zwei. -/
theorem angabenzahlen :
    angabenzahl .familienbonusPlus = 7 ∧ angabenzahl .alleinverdiener = 4 ∧ angabenzahl .alleinerzieher = 2 ∧ angabenzahl .erhoehterPensionist = 2 := by decide

/-- Strich 4 der Z 4: Der Familienbonus Plus soll zur Gänze, zur Hälfte, zu 75 % oder zu 25 % berücksichtigt werden: Diese vier Anteile nennt der Text, „kein Anteil“ nicht. Welche Anteile in welchem Jahr
    zulässig sind, regelt § 33 Abs 3a.
    @key p129/abs2/z4/strich4 -/
def aufteilungInErklaerung : Aufteilung → Bool
  | .ganz | .halb | .dreiViertel | .einViertel => true
  | .null => false

/-- Befund zu Strich 4: Alle vier genannten Anteile ja, „null“ nein. -/
theorem aufteilung_in_erklaerung :
    aufteilungInErklaerung .ganz = true ∧ aufteilungInErklaerung .halb = true ∧ aufteilungInErklaerung .dreiViertel = true ∧
    aufteilungInErklaerung .einViertel = true ∧ aufteilungInErklaerung .null = false := by decide

/-- Abs 5: Die Erklärung für die Inanspruchnahme des Alleinverdienerabsetzbetrages, des Alleinerzieherabsetzbetrages oder des erhöhten Pensionistenabsetzbetrages darf bei mehreren Arbeitgebern
    (pensionsauszahlenden Stellen) gleichzeitig nur einem vorgelegt werden: Zulässig sind null oder ein Arbeitgeber.
    @key p129/abs5 -/
def absetzbetragErklaerungZulaessig (anzahlArbeitgeber : Nat) : Bool := anzahlArbeitgeber ≤ 1

/-- Grenzfälle zu Abs 5: null und einer zulässig, zwei nicht. -/
theorem absetzbetrag_erklaerung_grenzen :
    absetzbetragErklaerungZulaessig 0 = true ∧ absetzbetragErklaerungZulaessig 1 = true ∧ absetzbetragErklaerungZulaessig 2 = false := by decide

/-- Eine Vorlage der Erklärung für den Familienbonus Plus: Wer sie für welches Kind bei welchem Arbeitgeber (welcher pensionsauszahlenden Stelle) vorlegt (Kennzahlen als Tatsachen). -/
structure Vorlage where
  /-- Der Anspruchsberechtigte, der die Erklärung vorlegt. -/
  anspruchsberechtigter : Nat
  /-- Das Kind, für das der Familienbonus Plus beansprucht wird. -/
  kind : Nat
  /-- Der Arbeitgeber (die pensionsauszahlende Stelle), dem sie vorgelegt wird. -/
  arbeitgeber : Nat
  deriving DecidableEq, Repr

/-- Abs 6 Z 1: Die Erklärung für den Familienbonus Plus darf von jedem Anspruchsberechtigten für ein Kind nur einem Arbeitgeber vorgelegt werden: Für jedes Paar aus
    Anspruchsberechtigtem und Kind kommt höchstens ein Arbeitgeber vor. Verschiedene Anspruchsberechtigte desselben Kindes und verschiedene Kinder desselben Anspruchsberechtigten
    sind davon unabhängig.
    @key p129/abs6/satz1
    @key p129/abs6/z1 -/
def familienbonusVorlagenZulaessig (l : List Vorlage) : Bool :=
  l.all fun v => (l.filter fun w => w.anspruchsberechtigter == v.anspruchsberechtigter && w.kind == v.kind).all fun w => w.arbeitgeber == v.arbeitgeber

/-- Grenzfälle zu Z 1: Derselbe Anspruchsberechtigte für dasselbe Kind bei zwei Arbeitgebern ist unzulässig, bei demselben Arbeitgeber (zweimal) zulässig; zwei Anspruchsberechtigte
    desselben Kindes bei verschiedenen Arbeitgebern und ein Anspruchsberechtigter mit zwei Kindern bei verschiedenen Arbeitgebern sind zulässig. -/
theorem familienbonus_vorlagen_grenzen :
    familienbonusVorlagenZulaessig [] = true ∧ familienbonusVorlagenZulaessig [⟨1, 1, 1⟩] = true ∧
    familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨1, 1, 2⟩] = false ∧ familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨1, 1, 1⟩] = true ∧
    familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨2, 1, 2⟩] = true ∧ familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨1, 2, 2⟩] = true ∧
    familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨2, 1, 2⟩, ⟨2, 1, 3⟩] = false ∧ familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨1, 2, 2⟩, ⟨1, 1, 3⟩] = false := by decide

/-- Abs 1: Die Erklärung ist auf einem amtlichen Formular abzugeben oder elektronisch zu übermitteln. Ob die Form eingehalten ist (der Text nennt keine Rechtsfolge einer Abweichung).
    Die Voraussetzungen, über die sie Auskunft gibt, sind § 33 Abs 3a, Abs 4 Z 1 oder Z 2 und Abs 6 Z 1 (`erklaerungsangaben`).
    @key p129/abs1 -/
def erklaerungsform (amtlichesFormular elektronischUebermittelt : Bool) : Bool := amtlichesFormular || elektronischUebermittelt

/-- Grenzfälle zur Form: Formular oder elektronisch genügt, keines von beiden nicht. -/
theorem erklaerungsform_grenzen :
    erklaerungsform true false = true ∧ erklaerungsform false true = true ∧ erklaerungsform true true = true ∧ erklaerungsform false false = false := by decide

/-- § 129 Abs 4 Satz 1: Änderungen der Verhältnisse muss der Arbeitnehmer (Pensionist) innerhalb eines Monats melden (Annahme: bis zum gleichen Tag des Folgemonats).
    @key p129/abs4/satz1 -/
def meldungRechtzeitig (aenderung meldung : Datum) : Bool := Anwendungsbeginn.monatsfristEingehalten aenderung meldung

/-- Dieselbe Monatsfrist wie in § 127 Abs 3 Satz 2 (gleiche Rechnung, hier nur für Abs 4 Satz 1 genannt). -/
theorem meldungRechtzeitig_wie_127 (a m : Datum) : meldungRechtzeitig a m = Anwendungsbeginn.monatsfristEingehalten a m := rfl

/-- Grenzfälle der Meldefrist: Der gleiche Tag des Folgemonats ist noch rechtzeitig, der nächste nicht; bei kürzerem Folgemonat ist dessen letzter Tag die Grenze (31. 1. bis 28. 2.). -/
theorem meldefrist_grenzen :
    meldungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 15⟩ = true ∧ meldungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 16⟩ = false ∧
    meldungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = true ∧ meldungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = false := by decide

/-- § 129 Abs 4 Satz 2, Lesart A: Der Arbeitgeber berücksichtigt den Familienbonus Plus und die Absetzbeträge nicht mehr oder in geänderter Höhe, beginnend mit dem von der Änderung betroffenen Monat. Ergebnis:
    (Jahr, Monat) des ersten betroffenen Monats.
    @key p129/abs4/satz2 -/
def ersterMonatNachAenderung (aenderung : Datum) : Nat × Nat := (aenderung.jahr, aenderung.monat)

/-- Lesart B: erst ab dem Monat der Meldung. -/
def ersterMonatNachMeldung (meldung : Datum) : Nat × Nat := (meldung.jahr, meldung.monat)

/-- Die Lesarten gehen auseinander, wenn die Meldung in einem späteren Monat als die Änderung erfolgt; im selben Monat stimmen sie überein. -/
theorem lesarten_aenderung :
    ersterMonatNachAenderung ⟨2026, 3, 15⟩ = (2026, 3) ∧ ersterMonatNachMeldung ⟨2026, 4, 10⟩ = (2026, 4) ∧
    ersterMonatNachAenderung ⟨2026, 3, 15⟩ = ersterMonatNachMeldung ⟨2026, 3, 20⟩ := by decide

/-- Der Monat (Jahr, Monat) des 18. Geburtstags eines Kindes (Vollendung am Geburtstag). -/
def monatDes18Geburtstags (geburt : Datum) : Nat × Nat :=
  let g := Datum.geburtstag geburt 18
  (g.jahr, g.monat)

/-- Die Lesart „mit Ablauf des Vortags“ (Lebensjahr vollendet am Tag vor dem Geburtstag): Monat dieses Vortags. -/
def monatDes18GeburtstagsVortag (geburt : Datum) : Nat × Nat :=
  let g := Datum.vortag (Datum.geburtstag geburt 18)
  (g.jahr, g.monat)

/-- Die Lesarten gehen nur auseinander, wenn der 18. Geburtstag auf den Monatsersten fällt (der Vortag liegt dann im Vormonat). -/
theorem monat18_lesarten :
    monatDes18Geburtstags ⟨2010, 5, 20⟩ = (2028, 5) ∧ monatDes18GeburtstagsVortag ⟨2010, 5, 20⟩ = (2028, 5) ∧
    monatDes18Geburtstags ⟨2010, 5, 1⟩ = (2028, 5) ∧ monatDes18GeburtstagsVortag ⟨2010, 5, 1⟩ = (2028, 4) := by decide +kernel

/-- Ist der Monat `a` nach dem Monat `b` (Paare aus Jahr und Monat)? -/
def monatNach (a b : Nat × Nat) : Bool := b.1 < a.1 || (b.1 == a.1 && b.2 < a.2)

/-- Ergebnis der Sperren nach § 129 Abs 6. -/
inductive Sperre where
  /-- Die Sperren nach Abs 6 stehen der Berücksichtigung in diesem Monat entgegen. -/
  | gesperrt
  /-- Abs 6 steht nicht entgegen (die übrigen Voraussetzungen sind damit nicht geprüft). -/
  | nichtGesperrt
  deriving DecidableEq, Repr

/-- § 129 Abs 6 Z 2, 4 und 5: Der Arbeitgeber darf den Familienbonus Plus nicht für Zeiträume berücksichtigen, für die kein Anspruch auf Familienbeihilfe besteht (Z 2); nur bis zu dem Monat, in dem das Kind das 18. Lebensjahr
    vollendet (Z 4 Satz 1), danach nur mit neuer Erklärung samt Nachweisen (Z 4 Satz 2); bei Berücksichtigung zur Gänze nur bis zu dem Monat, in dem die Voraussetzungen nach § 33 Abs 3a Z 2 lit a oder Z 3 lit a vorliegen
    (`voraussetzungsMonat`), danach wieder nur mit neuer Erklärung (Z 5; Lesart: Satz 2 ordnet nur die neuerliche Vorlage an, das Modell liest ihn als Sperre bis dahin).
    @key p129/abs6/z2
    @key p129/abs6/z4/satz1
    @key p129/abs6/z4/satz2
    @key p129/abs6/z5/satz1
    @key p129/abs6/z5/satz2 -/
def fbpSperre (monat : Nat × Nat) (geburt : Datum) (anspruchFamilienbeihilfe : Bool) (neueErklaerungNach18 : Bool) (aufteilung : Aufteilung)
    (voraussetzungsMonat : Option (Nat × Nat)) (neueErklaerungNachZ5 : Bool) : Sperre :=
  if !anspruchFamilienbeihilfe then .gesperrt
  else if monatNach monat (monatDes18Geburtstags geburt) && !neueErklaerungNach18 then .gesperrt
  else match aufteilung, voraussetzungsMonat with
    | .ganz, some vm => if monatNach monat vm && !neueErklaerungNachZ5 then .gesperrt else .nichtGesperrt
    | _, _ => .nichtGesperrt

/-- Grenzfälle der Sperren: Kein Familienbeihilfenanspruch sperrt; der Monat des 18. Geburtstags ist noch nicht gesperrt, der Folgemonat nur ohne neue Erklärung; bei „zur Gänze“ gilt dasselbe für den Monat der
    Voraussetzungen nach Z 5; bei anderem Anteil als „zur Gänze“ greift Z 5 nicht. -/
theorem fbp_sperre_grenzen :
    fbpSperre (2026, 5) ⟨2010, 5, 20⟩ false false .ganz none false = .gesperrt ∧
    fbpSperre (2028, 5) ⟨2010, 5, 20⟩ true false .halb none false = .nichtGesperrt ∧
    fbpSperre (2028, 6) ⟨2010, 5, 20⟩ true false .halb none false = .gesperrt ∧
    fbpSperre (2028, 6) ⟨2010, 5, 20⟩ true true .halb none false = .nichtGesperrt ∧
    fbpSperre (2026, 8) ⟨2010, 5, 20⟩ true false .ganz (some (2026, 8)) false = .nichtGesperrt ∧
    fbpSperre (2026, 9) ⟨2010, 5, 20⟩ true false .ganz (some (2026, 8)) false = .gesperrt ∧
    fbpSperre (2026, 9) ⟨2010, 5, 20⟩ true false .ganz (some (2026, 8)) true = .nichtGesperrt ∧
    fbpSperre (2026, 9) ⟨2010, 5, 20⟩ true false .halb (some (2026, 8)) false = .nichtGesperrt ∧
    fbpSperre (2028, 5) ⟨2010, 5, 1⟩ true false .halb none false = .nichtGesperrt ∧
    fbpSperre (2028, 6) ⟨2010, 5, 1⟩ true false .halb none false = .gesperrt := by decide +kernel

/-- Nicht-Leerheit zu Abs 6: Ein 2026 berücksichtigter Familienbonus Plus für ein Kind, geboren am 20. 5. 2010, läuft ohne Sperre bis Mai 2028. -/
theorem beispiel_fbp : fbpSperre (2027, 12) ⟨2010, 5, 20⟩ true false .ganz none false = .nichtGesperrt := by decide +kernel

/-- § 129 Abs 6 Z 3: Bei gleichbleibenden Verhältnissen entfaltet eine Erklärung über eine Änderung der Höhe des Familienbonus Plus erst ab Beginn des folgenden Kalenderjahres Wirkung: der erste Tag der Wirkung.
    @key p129/abs6/z3 -/
def aenderungWirksamAb (erklaerung : Datum) : Datum := ⟨erklaerung.jahr + 1, 1, 1⟩

/-- Grenzfall: Eine Erklärung am 31. Dezember wirkt ab dem 1. Jänner des nächsten Jahres, eine am 1. Jänner erst ab dem 1. Jänner des folgenden Jahres. -/
theorem aenderung_wirksam_grenzen :
    aenderungWirksamAb ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧ aenderungWirksamAb ⟨2026, 1, 1⟩ = ⟨2027, 1, 1⟩ := by decide

/-- § 129 Abs 7: Die Haftung des Arbeitgebers nach § 82 besteht nur insoweit, als die Lohnsteuer nach den Verhältnissen, wie sie dem Arbeitgeber aufgrund der nicht offensichtlich unrichtigen Erklärung beim Steuerabzug
    bekannt waren, unrichtig berechnet wurde. `ja`: Die Beschränkung greift, weil die Erklärung nicht offensichtlich unrichtig ist; `nein`: Die Beschränkung greift nicht, weil die Erklärung offensichtlich unrichtig ist (das ist der Umkehrschluss des Textes; er sagt dafür nur, dass die Haftung auf den Fall der nicht offensichtlich unrichtigen Erklärung beschränkt wird, nicht, was bei offensichtlicher Unrichtigkeit gilt); `offen`: nicht entschieden.
    @key p129/abs7 -/
def haftungBeschraenkt (erklaerungOffensichtlichUnrichtig : Wertung) : Wertung := Wertung.nicht erklaerungOffensichtlichUnrichtig

/-- Die Obergrenze der Haftung bei beschränkter Haftung: der Betrag, um den die Lohnsteuer nach den bekannten Verhältnissen zu niedrig einbehalten wurde (Cent; nie negativ). -/
def haftungsobergrenzeCent (richtigNachBekanntenVerhaeltnissenCent einbehaltenCent : Nat) : Nat := richtigNachBekanntenVerhaeltnissenCent - einbehaltenCent

/-- Befund zu Abs 7: Eine nicht offensichtlich unrichtige Erklärung beschränkt, eine offensichtlich unrichtige nicht, offen bleibt offen; die Beschränkung ist monoton. -/
theorem haftung_beschraenkt_grenzen :
    haftungBeschraenkt .nein = .ja ∧ haftungBeschraenkt .ja = .nein ∧ haftungBeschraenkt .offen = .offen ∧
    ∀ a b : Wertung, Wertung.Verfeinert a b → Wertung.Verfeinert (haftungBeschraenkt a) (haftungBeschraenkt b) := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  intro a b h
  exact Wertung.nicht_mono h

/-- Nicht-Leerheit zu Abs 7: Richtig wären 50 000 Cent, einbehalten wurden 42 000: Obergrenze 8 000; wurde mehr einbehalten, ist sie 0. -/
theorem beispiel_haftung : haftungsobergrenzeCent 50000 42000 = 8000 ∧ haftungsobergrenzeCent 50000 60000 = 0 := by decide

end AustrianLawLean.EStG.Arbeitgebererklaerung
