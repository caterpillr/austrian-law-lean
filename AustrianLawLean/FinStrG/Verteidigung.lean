import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Behoerden
import AustrianLawLean.StPO.Verteidiger

/-!
# Verteidiger und Verfahrenshilfe (§§ 77, 78 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 77 `NOR40273571`, § 78 `NOR40185970`.

* **§ 77 Abs 1:** Beschuldigte können „in jeder Lage des Verfahrens den Beistand eines Verteidigers in Anspruch“ nehmen oder darauf verzichten: „Die Erklärung ist für das weitere Verfahren nicht bindend. Im Falle des Verzichts ist der Beschuldigte auf die Folgen dieses Verzichts und die jederzeitige Möglichkeit, diesen zu widerrufen, hinzuweisen.“
* **§ 77 Abs 1:** „Als Verteidiger sind die in § 48 Abs. 1 Z 5 StPO genannten Personen sowie Steuerberater zugelassen.“ „Nicht zugelassen sind Personen, gegen die ein Verfahren wegen Beteiligung an demselben Finanzvergehen oder wegen Begünstigung hinsichtlich dieses Finanzvergehens anhängig ist.“ „Widersprechen Erklärungen des Beschuldigten jenen des Verteidigers, so gelten die Erklärungen des Beschuldigten“.
* **§ 77 Abs 3:** Obliegt die Entscheidung „gemäß § 58 Abs. 2 einem Spruchsenat“, ist dem Beschuldigten auf Antrag ein Verteidiger beizugeben, dessen Kosten er nicht trägt, wenn er sie ohne Beeinträchtigung des notwendigen Unterhalts nicht aufbringen kann und „wenn und soweit dies im Interesse der Rechtspflege, vor allem im Interesse einer zweckentsprechenden Verteidigung, erforderlich ist“; „jedenfalls erforderlich, wenn der Beschuldigte schutzbedürftig (§ 61 Abs. 2 Z 2 StPO) ist“ (seit 2026).
* **§ 77 Abs 3a:** Bei Entscheidungen über Verwahrung oder Untersuchungshaft genügen Bedürftigkeit und Antrag.
* **§ 77 Abs 6:** Beantragt der Beschuldigte den Verteidiger in offener Frist, „so beginnt diese Frist mit der Zustellung der Mitteilung, wen die Kammer als Verteidiger bestellt hat, oder des Bescheides, mit dem der Antrag abgewiesen wurde, von neuem zu laufen“.
* **§ 78 Abs 1:** „In der mündlichen Verhandlung sind Personen, die als Zeugen für diese Verhandlung geladen sind, als Verteidiger nicht zugelassen.“
* **§ 78 Abs 2:** Von Beweisaufnahmen, „die eine spätere Wiederholung nicht zulassen“, darf der Verteidiger nicht ausgeschlossen werden, von anderen nur, „wenn besondere Umstände befürchten lassen, daß durch die Beteiligung die weitere Untersuchung erschwert werden könnte“.
* **§ 78 Abs 3:** „Der verhaftete Beschuldigte kann sich mit seinem Verteidiger verständigen, ohne dabei überwacht zu werden.“

Früher: § 77 `NOR40088717` (seit 2008), `NOR40185969` (seit 2. August 2016: Verzicht, Ausschluss Verstrickter), `NOR40205281` (seit 15. August 2018: nur noch Steuerberater), `NOR40216021` (seit 23. Juli 2019: Abs 3a), `NOR40261205` (seit 18. April 2024: Hinweis beim Verzicht). § 78 `NOR12043109` (bis 2007: bei Verdunkelungsgefahr immer eine Amtsperson dabei), `NOR40088718` (bis 1. August 2016: Überwachung „längstens jedoch für die Dauer von zwei Wochen ab der Festnahme“).

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 77 (VwGH 46, zwanzig gelesen; Justiz 0, VfGH 4), § 78 (VwGH 3). Volltext: »FinStrG UND Verfahrenshilfe UND § 77 Abs. 3« (VwGH 7), »FinStrG UND § 78 UND Zeuge UND Verteidiger« (VwGH 2). Das Bundesfinanzgericht ist nicht durchsucht.

* **VfGH G161/94** (ECLI:AT:VFGH:1994:G161.1994): Bis 27. Dezember 1994 gab es den Verteidiger nur, wenn der Spruchsenat schon wegen des Betrags oder Rückfalls zuständig war. Die Beschränkung widersprach Art 6 Abs 3 lit c EMRK; seither zählt auch der Senat auf Antrag.
* **VwGH 2008/16/0070:** Für das Interesse der Rechtspflege zählen neben der Höhe der angedrohten Strafe die »Schwierigkeit der Sach- und Rechtslage sowie die Komplexität der Materie«.
* **VwGH 2011/16/0230:** Der beigegebene Verteidiger steht bei Zustellungen »einem bevollmächtigten Vertreter gleich«.
* **VwGH 99/14/0110:** Die Unvereinbarkeit von Zeuge und Verteidiger »hat auch für die Berufungsverhandlung Bestand«.

**Materialien** (Auslegungshilfe, keine Rechtsprechung): ErläutRV 310 BlgNR XXVIII. GP, Zu Z 22, 23, 25 und 33: Bei schutzbedürftigen Personen solle ‚das Interesse der Rechtspflege nicht geprüft werden müssen‘. AB 644 BlgNR XXVI. GP, Zu Z 16 (§ 77 Abs. 3a): Bei Haftentscheidungen solle die Prüfung des Interesses der Rechtspflege entfallen und die Zuständigkeit des Spruchsenates ‚nicht ausschlaggebend sein‘. AB 2482 BlgNR XXVII. GP, Zu Art. 3: Der Hinweis beim Verzicht geht auf ein Vertragsverletzungsverfahren zur Richtlinie 2013/48/EU zurück.

## Befunde

* **Der Antrag auf den Spruchsenat öffnet die Verfahrenshilfe** (`senatsantrag_oeffnet_verfahrenshilfe`): Wer mittellos ist und wegen eines kleinen Betrags verfolgt wird, bekommt vor der Behörde ohne Senat keinen Verteidiger; verlangt er rechtzeitig den Senat, kann er ihn bekommen. Für Jugendliche gilt § 180 Abs 2 (nicht modelliert).
* **Gespräche mit dem Verteidiger werden seit 2. August 2016 nie überwacht** (`heute_nie_ueberwacht`), auch nicht bei Verdunkelungsgefahr.
* **Mit 15. August 2018 fiel die Verteidigung durch andere Wirtschaftstreuhänder als Steuerberater weg** (`finstrg_verteidiger_beispiele`).

## Zeitlicher Bereich

* `berufZugelassen` und `verteidigerInVerhandlung` gelten für Tage ab 1. Jänner 1986. Die übrigen Funktionen mit Tag nennen ihren Beginn selbst (`none` davor). Funktionen ohne Tag geben die heutige Fassung wieder.

## Nicht modelliert

* Rechtsmittel: Gegen den Ausschluss eines Verteidigers als Zeuge ist nach § 78 Abs 1 die Beschwerde möglich (§ 152), gegen den Ausschluss von einer Beweisaufnahme nach Abs 2 ein abgesondertes Rechtsmittel.
* Wann zu entscheiden ist: über den Antrag unverzüglich, die Beigebung in den Fällen des § 77 Abs 3 und 3a vor der Vernehmung.

* Jugendliche: Ihnen ist nach § 180 Abs 2 unter eigenen Voraussetzungen auch ohne Antrag ein Verteidiger beizugeben. `verteidigerBeizugeben` antwortet nur nach § 77.
* Welche Folge ein mangelhafter Verzicht hat; Bevollmächtigte der Nebenbeteiligten; Gesellschaften als Verteidiger; Kosten und Bestellung durch die Kammer (Abs 4); gemeinsamer Verteidiger (Abs 5); Widerruf (Abs 7). Verfahrenshilfe vor 2008 ist nicht geprüft (`none`).
* Ob vor 2. August 2016 ein selbst verstrickter Verteidiger abzulehnen war: `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77, 78 FinStrG (Zulassung als Verteidiger, Verzicht, Verfahrenshilfe, Fristneubeginn, Gespräche in Haft), VfGH G161/94, VwGH 2008/16/0070 | `finstrg_verteidiger_beispiele`, `finstrg_verfahrenshilfe_beispiele`, `senatsantrag_oeffnet_verfahrenshilfe`, `heute_nie_ueberwacht`

namespace AustrianLawLean.FinStrG.Verteidigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Wer darf verteidigen? (§ 77 Abs 1, § 78 Abs 1) -/

/-- Beruf der Person, die verteidigen soll. -/
inductive Beruf where
  /-- Rechtsanwalt oder eine andere Person nach § 48 Abs 1 Z 5 StPO. -/
  | verteidigerNachStPO
  | steuerberater
  /-- Wirtschaftstreuhänder, der nicht Steuerberater ist (nur bis 14. August 2018 zugelassen). -/
  | andererWirtschaftstreuhaender
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer als Verteidiger auftreten will. -/
structure Verteidigerwahl where
  beruf : Beruf
  /-- Gegen die Person ist ein Verfahren wegen Beteiligung an demselben Finanzvergehen oder wegen Begünstigung dazu anhängig. -/
  selbstVerdaechtig : Bool
  /-- Sie ist als Zeuge für diese mündliche Verhandlung geladen (§ 78 Abs 1). -/
  alsZeugeGeladen : Bool
  deriving DecidableEq, Repr

/-- § 77 Abs 1: Ist der Beruf am Tag `tag` zugelassen? Die Verweise auf die StPO haben gewechselt (bis 2007 Verteidigerliste); Rechtsanwälte waren immer erfasst. -/
def berufZugelassen (tag : Datum) : Beruf → Bool
  | .verteidigerNachStPO | .steuerberater => true
  | .andererWirtschaftstreuhaender => !seit .milderung2018 tag
  | .andere => false

/-- §§ 77 Abs 1, 78 Abs 1: Darf die Person in der mündlichen Verhandlung verteidigen? Der Ausschluss wegen eigener Verstrickung steht seit 2. August 2016 im Gesetz; davor `offen`, wenn sie vorliegt. -/
def verteidigerInVerhandlung (tag : Datum) (v : Verteidigerwahl) : Wertung :=
  if !berufZugelassen tag v.beruf || v.alsZeugeGeladen then .nein
  else if v.selbstVerdaechtig then (if seit .laenderbericht2016 tag then .nein else .offen)
  else .ja

/-- Beispiele und Grenztage: Anwältin und Steuerberater ja, der Buchhalter oder ein Bekannter nein, auch die eigene Steuerberaterin nicht, wenn gegen sie wegen derselben Sache ermittelt wird oder sie als Zeugin geladen ist. -/
theorem finstrg_verteidiger_beispiele :
    verteidigerInVerhandlung ⟨2026, 3, 2⟩ ⟨.verteidigerNachStPO, false, false⟩ = .ja ∧ verteidigerInVerhandlung ⟨2026, 3, 2⟩ ⟨.steuerberater, false, false⟩ = .ja ∧ verteidigerInVerhandlung ⟨2026, 3, 2⟩ ⟨.andere, false, false⟩ = .nein ∧
    verteidigerInVerhandlung ⟨2026, 3, 2⟩ ⟨.steuerberater, true, false⟩ = .nein ∧ verteidigerInVerhandlung ⟨2026, 3, 2⟩ ⟨.steuerberater, false, true⟩ = .nein ∧
    verteidigerInVerhandlung ⟨2018, 8, 14⟩ ⟨.andererWirtschaftstreuhaender, false, false⟩ = .ja ∧ verteidigerInVerhandlung ⟨2018, 8, 15⟩ ⟨.andererWirtschaftstreuhaender, false, false⟩ = .nein ∧
    verteidigerInVerhandlung ⟨2016, 8, 1⟩ ⟨.steuerberater, true, false⟩ = .offen ∧ verteidigerInVerhandlung ⟨2016, 8, 2⟩ ⟨.steuerberater, true, false⟩ = .nein := by
  decide +kernel

/-- § 78 Abs 1 Satz 2: Darf die Behörde den Verteidiger im Untersuchungsverfahren als (möglichen) Zeugen ausschließen? `zeuge`: Er wurde als Zeuge vernommen, ist geladen oder seine Vernehmung ist beantragt; `geboten`: Die Ermittlung des Sachverhaltes gebietet es. „kann“: Auch dann muss sie nicht. -/
def ausschlussAlsZeugeErlaubt (zeuge : Bool) (geboten : Wertung) : Wertung := Wertung.und (Wertung.ofBool zeuge) geboten

/-- § 78 Abs 2: Darf die Behörde den Verteidiger von einer Beweisaufnahme im Untersuchungsverfahren ausschließen? Nie, wenn sie sich nicht wiederholen lässt; sonst nur, wenn besondere Umstände eine Erschwerung befürchten lassen. -/
def ausschlussVonBeweisaufnahmeErlaubt (wiederholbar : Bool) (erschwerung : Wertung) : Wertung := Wertung.und (Wertung.ofBool wiederholbar) erschwerung

/-- Beispiele zum Ausschluss. -/
theorem finstrg_ausschluss_beispiele :
    ausschlussAlsZeugeErlaubt true .ja = .ja ∧ ausschlussAlsZeugeErlaubt true .nein = .nein ∧ ausschlussAlsZeugeErlaubt false .ja = .nein ∧ ausschlussAlsZeugeErlaubt true .offen = .offen ∧
    ausschlussVonBeweisaufnahmeErlaubt false .ja = .nein ∧ ausschlussVonBeweisaufnahmeErlaubt true .ja = .ja ∧ ausschlussVonBeweisaufnahmeErlaubt true .nein = .nein ∧ ausschlussVonBeweisaufnahmeErlaubt true .offen = .offen := by
  decide

/-! ## Verzicht auf den Verteidiger (§ 77 Abs 1) -/

/-- Wie der Beschuldigte auf einen Verteidiger verzichtet hat. -/
structure Verzicht where
  /-- Er hat es ausdrücklich erklärt. -/
  ausdruecklich : Bool
  /-- Er ist auf die Folgen und darauf hingewiesen worden, dass er jederzeit widerrufen kann. -/
  hingewiesen : Bool
  /-- Die Erklärung steht in der Niederschrift über die Vernehmung. -/
  inNiederschrift : Bool
  deriving DecidableEq, Repr

/-- § 77 Abs 1: Entspricht der Verzicht dem Gesetz? Ausdrücklich und in der Niederschrift seit 2. August 2016, mit Hinweis seit 18. April 2024. `none` davor (kein geregelter Verzicht). Welche Folge ein Mangel hat, sagt § 77 nicht. -/
def verzichtOrdnungsgemaess (tag : Datum) (v : Verzicht) : Option Bool :=
  if !seit .laenderbericht2016 tag then none
  else some (v.ausdruecklich && v.inNiederschrift && (v.hingewiesen || !seit .verteidiger2024 tag))

/-- Beispiele und Grenztage zum Verzicht. -/
theorem finstrg_verzicht_beispiele :
    verzichtOrdnungsgemaess ⟨2026, 3, 2⟩ ⟨true, true, true⟩ = some true ∧ verzichtOrdnungsgemaess ⟨2026, 3, 2⟩ ⟨true, false, true⟩ = some false ∧ verzichtOrdnungsgemaess ⟨2026, 3, 2⟩ ⟨false, true, true⟩ = some false ∧ verzichtOrdnungsgemaess ⟨2026, 3, 2⟩ ⟨true, true, false⟩ = some false ∧
    verzichtOrdnungsgemaess ⟨2024, 4, 17⟩ ⟨true, false, true⟩ = some true ∧ verzichtOrdnungsgemaess ⟨2024, 4, 18⟩ ⟨true, false, true⟩ = some false ∧ verzichtOrdnungsgemaess ⟨2016, 8, 1⟩ ⟨true, true, true⟩ = none ∧ verzichtOrdnungsgemaess ⟨2016, 8, 2⟩ ⟨true, false, true⟩ = some true := by
  decide +kernel

/-- § 77 Abs 1 letzter Satz: Widersprechen sich Beschuldigter und Verteidiger, gilt der Beschuldigte; dieselbe Regel wie § 57 Abs 2 StPO. Beim Nebenbeteiligten und seinem Bevollmächtigten ebenso. -/
def massgeblicheErklaerung {α : Type} (beschuldigter verteidiger : Option α) : Option α := StPO.Verteidiger.massgeblicheErklaerung beschuldigter verteidiger

/-- Beispiel: Der Beschuldigte gesteht, der Verteidiger bestreitet: Es gilt das Geständnis. Schweigt der Beschuldigte dazu, gilt der Verteidiger. -/
theorem finstrg_erklaerung_beispiele :
    massgeblicheErklaerung (some true) (some false) = some true ∧ massgeblicheErklaerung none (some false) = some false ∧ massgeblicheErklaerung (none : Option Bool) none = none := by
  decide

/-! ## Verfahrenshilfe (§ 77 Abs 3 und 3a) -/

/-- Umstände, von denen ein Verteidiger auf Kosten der Kammer abhängt. -/
structure Hilfelage where
  /-- Wer nach § 58 Abs 2 zu entscheiden hat (`Zustaendigkeit.organ`). -/
  organ : Zustaendigkeit.Organ
  /-- Es wird über Festnahme und Verwahrung (§ 85) oder „über die Verhängung der Untersuchungshaft nach § 86“ entschieden. -/
  haftentscheidung : Bool
  /-- Der Beschuldigte hat den Verteidiger beantragt. -/
  antrag : Bool
  /-- Er kann die Kosten nicht tragen, ohne den notwendigen Unterhalt für sich und seine Familie zu beeinträchtigen. -/
  beduerftig : Wertung
  /-- Der Verteidiger ist im Interesse der Rechtspflege erforderlich. -/
  interesseRechtspflege : Wertung
  /-- Er ist schutzbedürftig nach § 61 Abs 2 Z 2 StPO (`StPO.Verteidiger.schutzbeduerftigNachZ2`). -/
  schutzbeduerftig : Wertung
  deriving DecidableEq, Repr

/-- Die drei Voraussetzungen des Abs 3 ohne Antrag und Bedürftigkeit: Spruchsenat und Erforderlichkeit. Bei Schutzbedürftigen ist sie seit 2026 „jedenfalls“ gegeben. -/
def hilfeNachAbs3 (tag : Datum) (l : Hilfelage) : Wertung :=
  Wertung.und (Wertung.ofBool (Behoerden.istSpruchsenat l.organ))
    (Wertung.oder l.interesseRechtspflege (Wertung.und (Wertung.ofBool (seit .zuschlag2026 tag)) l.schutzbeduerftig))

/-- § 77 Abs 3a (seit 23. Juli 2019): Bei Haftentscheidungen kommt es weder auf den Spruchsenat noch auf das Interesse der Rechtspflege an. -/
def hilfeNachAbs3a (tag : Datum) (l : Hilfelage) : Bool := seit .umsatzsteuerbetrug2019 tag && l.haftentscheidung

/-- § 77 Abs 3 und 3a: Muss die Finanzstrafbehörde einen Verteidiger beigeben, dessen Kosten der Beschuldigte nicht trägt? `none` vor 2008 (ältere Fassungen nicht einzeln geprüft). -/
def verteidigerBeizugeben (tag : Datum) (l : Hilfelage) : Option Wertung :=
  if !seit .auslieferung2008 tag then none
  else some (Wertung.und (Wertung.und (Wertung.ofBool l.antrag) l.beduerftig) (Wertung.oder (hilfeNachAbs3 tag l) (Wertung.ofBool (hilfeNachAbs3a tag l))))

/-- Musterfall: mittellos, Antrag gestellt, der Spruchsenat entscheidet wegen des Betrags, die Sache ist schwierig. -/
def musterHilfe : Hilfelage := ⟨.spruchsenatWertbetrag, false, true, .ja, .ja, .nein⟩

/-- **Satz:** Ohne Antrag gibt es nie einen Verteidiger auf Kosten der Kammer. -/
theorem ohne_antrag_kein_verteidiger (tag : Datum) (l : Hilfelage) (h : l.antrag = false) (hs : seit .auslieferung2008 tag = true) : verteidigerBeizugeben tag l = some .nein := by
  cases hb : l.beduerftig <;> simp [verteidigerBeizugeben, h, hs, hb, Wertung.ofBool, Wertung.und] <;> cases Wertung.oder (hilfeNachAbs3 tag l) (Wertung.ofBool (hilfeNachAbs3a tag l)) <;> rfl

/-- Beispiele und Grenztage: Vor der Finanzstrafbehörde ohne Senat gibt es keine Hilfe, außer bei einer Haftentscheidung. -/
theorem finstrg_verfahrenshilfe_beispiele :
    verteidigerBeizugeben ⟨2026, 3, 2⟩ musterHilfe = some .ja ∧ verteidigerBeizugeben ⟨2026, 3, 2⟩ { musterHilfe with organ := .spruchsenatAufAntrag } = some .ja ∧ verteidigerBeizugeben ⟨2026, 3, 2⟩ { musterHilfe with organ := .finanzstrafbehoerde } = some .nein ∧
    verteidigerBeizugeben ⟨2026, 3, 2⟩ { musterHilfe with beduerftig := .nein } = some .nein ∧ verteidigerBeizugeben ⟨2026, 3, 2⟩ { musterHilfe with interesseRechtspflege := .nein } = some .nein ∧ verteidigerBeizugeben ⟨2026, 3, 2⟩ { musterHilfe with interesseRechtspflege := .offen } = some .offen ∧
    verteidigerBeizugeben ⟨2026, 3, 2⟩ { musterHilfe with interesseRechtspflege := .nein, schutzbeduerftig := .ja } = some .ja ∧ verteidigerBeizugeben ⟨2025, 12, 31⟩ { musterHilfe with interesseRechtspflege := .nein, schutzbeduerftig := .ja } = some .nein ∧
    verteidigerBeizugeben ⟨2026, 1, 1⟩ { musterHilfe with interesseRechtspflege := .nein, schutzbeduerftig := .ja } = some .ja ∧
    verteidigerBeizugeben ⟨2026, 3, 2⟩ { musterHilfe with organ := .finanzstrafbehoerde, haftentscheidung := true, interesseRechtspflege := .nein } = some .ja ∧ verteidigerBeizugeben ⟨2019, 7, 22⟩ { musterHilfe with organ := .finanzstrafbehoerde, haftentscheidung := true } = some .nein ∧
    verteidigerBeizugeben ⟨2019, 7, 23⟩ { musterHilfe with organ := .finanzstrafbehoerde, haftentscheidung := true } = some .ja ∧ verteidigerBeizugeben ⟨2007, 12, 31⟩ musterHilfe = none ∧ verteidigerBeizugeben ⟨2008, 1, 1⟩ musterHilfe = some .ja := by
  decide +kernel

/-- **Befund:** Vor der Finanzstrafbehörde ohne Senat gibt es außerhalb von Haftentscheidungen keinen Verteidiger auf Kosten der Kammer; sobald der Senat auf Antrag zuständig ist, öffnet sich dieser Weg (§§ 58 Abs 2 lit b, 77 Abs 3). -/
theorem senatsantrag_oeffnet_verfahrenshilfe (tag : Datum) (l : Hilfelage) (hs : seit .auslieferung2008 tag = true) (hh : l.haftentscheidung = false) (ha : l.antrag = true) (hb : l.beduerftig = .ja) (hi : l.interesseRechtspflege = .ja) :
    verteidigerBeizugeben tag { l with organ := .finanzstrafbehoerde } = some .nein ∧ verteidigerBeizugeben tag { l with organ := .spruchsenatAufAntrag } = some .ja := by
  constructor <;> simp [verteidigerBeizugeben, hilfeNachAbs3, hilfeNachAbs3a, Behoerden.istSpruchsenat, hs, hh, ha, hb, hi, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- § 77 Abs 6: Wann endet eine laufende Frist (etwa für die Beschwerde), wenn ein Verteidiger beantragt wird? `beginn`: Tag, an dem die Frist begonnen hat; `antrag`: Tag des Antrags; `zustellung`: Tag, an dem die Mitteilung über den bestellten Verteidiger oder der abweisende Bescheid
    zugestellt wird, `none`, solange das aussteht. Ein Antrag nach Ablauf der Frist ändert nichts. Ergebnis `none`: Die Frist hat noch nicht neu begonnen. -/
def fristEndeMitAntrag (k : AVG.Fristen.Kalender) (f : BAO.Fristen.Frist) (beginn antrag : Datum) (zustellung : Option Datum) : Option Datum :=
  if antrag.toTag ≤ BAO.Fristen.fristEnde k f beginn then zustellung.map fun z => Datum.ofTag (BAO.Fristen.fristEnde k f z)
  else some (Datum.ofTag (BAO.Fristen.fristEnde k f beginn))

/-- Beispiel: Ein Monat ab 2. März 2026 endet am 2. April. Antrag am 2. April, Bestellung zugestellt am 20. April: neues Ende 20. Mai. Antrag am 3. April: zu spät. -/
theorem finstrg_fristneubeginn_beispiele :
    fristEndeMitAntrag AVG.Fristen.kalender2026 (.monate 1) ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (some ⟨2026, 4, 20⟩) = some ⟨2026, 5, 20⟩ ∧ fristEndeMitAntrag AVG.Fristen.kalender2026 (.monate 1) ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ none = none ∧
    fristEndeMitAntrag AVG.Fristen.kalender2026 (.monate 1) ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ (some ⟨2026, 4, 20⟩) = some ⟨2026, 4, 2⟩ := by
  decide +kernel

/-! ## Gespräche in Haft (§ 78 Abs 3) -/

/-- § 78 Abs 3: Dürfen Gespräche des verhafteten Beschuldigten mit dem Verteidiger überwacht werden? `verdunkelung`: Er ist auch oder nur wegen Verdunkelungsgefahr in Haft; `untersuchungLaeuft`: Das Untersuchungsverfahren ist nicht abgeschlossen; `besondereUmstaende`: Besondere, schwer wiegende Umstände
    lassen eine Beeinträchtigung von Beweismitteln befürchten; `tageSeitFestnahme`: höchstens zwei Wochen. Bis Ende 2007 musste bei Verdunkelungsgefahr immer eine Amtsperson dabei sein; seit 2. August 2016 ist jede Überwachung unzulässig. `none` vor 1986. -/
def ueberwachungErlaubt (tag : Datum) (verdunkelung untersuchungLaeuft : Bool) (besondereUmstaende : Wertung) (tageSeitFestnahme : Nat) : Option Wertung :=
  if Datum.lt tag ⟨1986, 1, 1⟩ then none
  else if seit .laenderbericht2016 tag then some .nein
  else
    let grund : Bool := verdunkelung && untersuchungLaeuft
    if seit .auslieferung2008 tag then some (Wertung.und (Wertung.ofBool (grund && decide (tageSeitFestnahme ≤ 14))) besondereUmstaende)
    else some (Wertung.ofBool grund)

/-- **Satz (seit 2. August 2016):** Gespräche mit dem Verteidiger werden nie überwacht, gleich aus welchem Grund die Haft verhängt ist. -/
theorem heute_nie_ueberwacht (tag : Datum) (h : seit .laenderbericht2016 tag = true) (h' : Datum.lt tag ⟨1986, 1, 1⟩ = false) (v u : Bool) (b : Wertung) (n : Nat) : ueberwachungErlaubt tag v u b n = some .nein := by
  simp [ueberwachungErlaubt, h, h']

/-- Beispiele und Grenztage zur Überwachung. -/
theorem finstrg_ueberwachung_beispiele :
    ueberwachungErlaubt ⟨2026, 3, 2⟩ true true .ja 1 = some .nein ∧ ueberwachungErlaubt ⟨2016, 8, 1⟩ true true .ja 14 = some .ja ∧ ueberwachungErlaubt ⟨2016, 8, 2⟩ true true .ja 14 = some .nein ∧ ueberwachungErlaubt ⟨2016, 8, 1⟩ true true .ja 15 = some .nein ∧
    ueberwachungErlaubt ⟨2016, 8, 1⟩ true true .nein 1 = some .nein ∧ ueberwachungErlaubt ⟨2016, 8, 1⟩ false true .ja 1 = some .nein ∧ ueberwachungErlaubt ⟨2016, 8, 1⟩ true false .ja 1 = some .nein ∧
    ueberwachungErlaubt ⟨2007, 12, 31⟩ true true .nein 100 = some .ja ∧ ueberwachungErlaubt ⟨2008, 1, 1⟩ true true .nein 1 = some .nein ∧ ueberwachungErlaubt ⟨2007, 12, 31⟩ false true .nein 1 = some .nein ∧ ueberwachungErlaubt ⟨2007, 12, 31⟩ true false .nein 1 = some .nein ∧
    ueberwachungErlaubt ⟨1985, 12, 31⟩ true true .nein 1 = none ∧ ueberwachungErlaubt ⟨1986, 1, 1⟩ true true .nein 1 = some .ja := by
  decide +kernel

end AustrianLawLean.FinStrG.Verteidigung
