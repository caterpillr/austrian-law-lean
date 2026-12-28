/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Dichtheitsprüfung von Fängen und Anzeige des Rauchfangkehrers

Fassung: RIS, Gesamtfassung am 28. Dezember 2026 (Gesetzesnummer 20000208). Dokumentnummern in Klammern.
§ 32 wird nach der Dokumentnummer `LOO40015433` (seit 1. August 2014 laut Verzeichnis) zitiert, § 36 nach `LOO40004209` (seit 1. Jänner 2003). Frühere Fassungen dieser beiden Paragraphen sind nicht gegen den Wortlaut geprüft.

Zitate (wörtlich, gekürzt mit […]):
* **§ 32 Abs 3** (`LOO40015433`): „Benützte Fänge, die 1. im Überdruckbereich betrieben werden, sind alle fünf Jahre, 2. im Unterdruckbereich betrieben werden, sind alle zehn Jahre vom Rauchfangkehrer oder der Rauchfangkehrerin auf Dichtheit zu überprüfen.“
* **§ 36 Abs 1** (`LOO40004209`, Satz 2): „Die verfügungsberechtigte Person hat jede erstmalige Beauftragung und jeden Wechsel des Rauchfangkehrers oder der Rauchfangkehrerin unverzüglich der Behörde bekannt zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 32 Abs 3 und § 36 Abs 1 sind nach der Gesamtfassung vom 28. Dezember 2026 modelliert. Ältere Fassungen sind nicht gegen den Wortlaut geprüft; deshalb liefert `dichtheitFrist` mit `vorStichtag = true` `offen` (Satz `vorStichtag_offen`).

## Rechtsprechung

Am 28. Dezember 2026 abgefragt: `ris.py judikatur "Oö. Luftreinhalte- und Energietechnikgesetz 2002" --gericht Vwgh --text` (0 Treffer, nur Rechtssätze) und mit den Suchworten ‚Rauchfangkehrer Fang Reinigung‘ in den Entscheidungstexten des Vwgh (zwei Treffer: VwGH 2011/05/0137 betrifft die Kehrordnung der Stadt Wien, KehrV Wr 1985; keine Oö-Norm). Keine Entscheidung zu § 32 Abs 3 oder § 36 Abs 1. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Dichtheit: zwei Fristen nach dem Betriebsdruck.** Ein Fang im Unterdruck wird nur halb so oft auf Dichtheit geprüft wie einer im Überdruck (ausgewiesen, `unterdruck_laenger`). Der Text ordnet jeden benützten Fang einem der beiden Bereiche zu; ein Fang, der nicht eindeutig in einem der beiden Bereiche betrieben wird, ist nicht geregelt und wird hier nicht modelliert.
* **Anzeige nur bei Beauftragung oder Wechsel.** Die Meldung an die Behörde ist für die erste Beauftragung und jeden Wechsel fällig, sonst nicht (ausgewiesen, `anzeige_nur_bei_beauftragung`). Das Wort „unverzüglich“ ist ohne Frist im Text; es wird nicht als Tagesfrist gerechnet.

## Nicht modelliert

* § 32 Abs 1 (erstmalige Überprüfung vor Inbetriebnahme), Abs 2 (Überprüfung und Reinigung in der Heizperiode vom 1. Oktober bis 31. Mai nach Anlage 6 und ohne Bindung an die Heizperiode nach Anlage 7). Die Anlagen 6 und 7 stehen nicht im Gesamtfassungstext, den dieses Modul gelesen hat; die Reinigungsintervalle sind deshalb nicht modelliert.
* § 32 Abs 2a (Verbindungsstücke mindestens einmal jährlich; Verbindungsstücke bei Pelletfeuerungen bis 20 kW bei jeder Überprüfung), Abs 4 (behördliche Erhöhung oder Verminderung der Anzahl von Überprüfungen durch Bescheid nach Gutachten).
* § 33 bis § 35 (Durchführung, Ausbrennen, Pflichten der Rauchfangkehrer, Terminplan mit Schwankungsbreite von zwei Stunden), § 37 (Selbstüberprüfung als Bewilligung nach Abs 2, Widerruf nach Abs 3, eine Ermessensentscheidung).
* § 36 Abs 2 bis 4 (Terminplan, Auskunftspflicht, Verwahrung der Verbrennungsrückstände).
* Der Zeitpunkt des Eintritts der Pflicht zur Meldung, und ob „unverzüglich“ im Einzelfall eingehalten ist (Wertung, nicht gerechnet).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 32 Abs 3, 36 Abs 1 Oö. LuftEG 2002 | `vorStichtag_offen`

namespace AustrianLawLean.OoeLuftEG.Kehrpflicht

/-- Betriebsbereich eines benützten Fangs nach § 32 Abs 3 Z 1 und Z 2. -/
inductive Druckbereich where
  | ueberdruck
  | unterdruck
  deriving DecidableEq, Repr

/-- § 32 Abs 3: Dichtheitsprüfung durch den Rauchfangkehrer, im Überdruckbereich alle fünf, im Unterdruckbereich alle zehn Jahre. Annahme: der Fang ist „benützt“ (Abs 3 setzt das voraus); die Behörde kann die Zahl nach Abs 4 ändern, das ist nicht modelliert. -/
def dichtheitJahre : Druckbereich → Nat
  | .ueberdruck => 5
  | .unterdruck => 10

/-- Ausgewiesen: entfaltet nur die Definition. Der Unterdruckbereich hat die längere Frist (zehn statt fünf Jahre). -/
theorem unterdruck_laenger : dichtheitJahre .unterdruck > dichtheitJahre .ueberdruck := by
  decide

/-- Ergebnis der Dichtheitsprüfung: eine Frist in Jahren oder „offen“ für Sachverhalte vor dem Stichtag (Fassung nicht geprüft). -/
inductive Frist where
  | jahre (n : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 32 Abs 3 mit Stichtag: `vorStichtag` sagt, ob der Sachverhalt vor dem Stichtag der geprüften Fassung liegt (vor dem 1. August 2014, dem Datum der Dokumentnummer `LOO40015433`, nicht geprüft). -/
def dichtheitFrist (vorStichtag : Bool) (d : Druckbereich) : Frist :=
  if vorStichtag then .offen else .jahre (dichtheitJahre d)

/-- Stichtag: vor dem Stichtag offen, danach die Fristen des § 32 Abs 3. -/
theorem vorStichtag_offen :
    dichtheitFrist true .unterdruck = .offen ∧
    dichtheitFrist false .unterdruck = .jahre 10 := by
  decide

/-- § 36 Abs 1 Satz 2: Anzeige an die Behörde bei erstmaliger Beauftragung oder bei jedem Wechsel des Rauchfangkehrers. Die Eingaben sind Tatsachen. -/
def anzeigePflicht (erstmalig wechsel : Bool) : Bool :=
  erstmalig || wechsel

/-- Ausgewiesen: entfaltet nur die Definition. Die Anzeige ist nur bei erstmaliger Beauftragung oder einem Wechsel fällig; ohne beides fällt keine an. -/
theorem anzeige_nur_bei_beauftragung :
    anzeigePflicht false false = false ∧
    anzeigePflicht true false = true ∧
    anzeigePflicht false true = true := by
  decide

/-- Nicht-Leerheit: beide Dichtheitsfristen kommen vor. -/
example : dichtheitJahre .ueberdruck = 5 := by decide
example : dichtheitJahre .unterdruck = 10 := by decide

end AustrianLawLean.OoeLuftEG.Kehrpflicht
