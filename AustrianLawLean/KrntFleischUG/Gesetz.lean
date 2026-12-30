import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Fleischuntersuchungsgebührengesetz 2015: Übermittlung, Abrechnung, Vorschuss, Fälligkeit und Strafrahmen (§§ 8, 11, 12, 14, 16)

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000272`, abgefragt am 30. Dezember 2026 (Stichtag 31. Dezember 2026).
Fassung: § 8 (`LKT40012626`), ab 1. Dezember 2018, Gesetzesnummer 20000272.
Fassung: § 11 (`LKT40010363`), § 12 (`LKT40010364`), § 14 (`LKT40010366`), § 16 (`LKT40010368`), je ab 1. November 2015, Gesetzesnummer 20000272.
Die Fassung ab 1. November 2015 gilt, soweit nicht anders angegeben (§ 16 Abs 1). § 8 gilt in dieser Fassung erst ab 1. Dezember 2018; die Fassung
davor (1. November 2015 bis 30. November 2018) ist nicht gesichtet, daher gibt `uebermittlungRechtzeitig` vor diesem Tag `offen` (nicht „ja“ oder „nein“).

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 8 Abs 2 Kärntner Fleischuntersuchungsgebührengesetz 2015:** „Die Aufzeichnungen gemäß Abs. 1 sind der Abgabenbehörde bis zum 15. des auf die jeweilige Untersuchung, Kontrolle oder Überprüfung folgenden Monats zu übermitteln.“
* **§ 8 Abs 3:** „Für nach dem im Abs. 2 genannten Zeitpunkt übermittelte Aufzeichnungen hat die Abrechnung und Überweisung aus den Mitteln der Ausgleichskasse nicht stattzufinden. In berücksichtigungswürdigen Fällen hat die Landesregierung diese Frist auf Antrag bis zu sechs Monate zu verlängern.“
* **§ 11 Abs 1:** „Ist der Gebührenschuldner gemäß § 6 Abs. 1 bei Betrieben gemäß § 64 Abs. 4 des Lebensmittelsicherheits- und Verbraucherschutzgesetzes mit der Entrichtung der Fleisch-untersuchungsgebühren für mehr als drei Monate im Rückstand, hat der Landeshauptmann die Durchführung einer weiteren Schlachttier- und Fleischuntersuchung von der Entrichtung eines Vorschusses in der Höhe der voraussichtlich zu entrichtenden Fleischuntersuchungsgebühren abhängig zu machen.“
* **§ 12 Abs 1 Satz 2:** „Diese Mitteilung gilt als Abgabenerklärung des Gebührenschuldners, wenn dieser nicht innerhalb von zwei Wochen nach der Zustellung der Mitteilung bei der Abgabenbehörde die Erlassung eines Abgabenbescheides beantragt.“
* **§ 12 Abs 2:** „Die Fleischuntersuchungsgebühren werden einen Monat nach Zustellung einer Mitteilung nach Abs. 1, wird ein Antrag auf Erlassung eines Abgabenbescheides gestellt, einen Monat nach der Zustellung des Bescheides, fällig (§ 210 der Bundesabgabenordnung).“
* **§ 14 Abs 1:** „Wer Fleischuntersuchungsgebühren hinterzieht oder verkürzt, begeht, sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2.500 Euro zu bestrafen.“
* **§ 16 Abs 3:** „§ 8 Abs. 3 und § 14 Abs. 1 dieses Gesetzes sind auf Sachverhalte anzuwenden, die nach dem Inkrafttreten dieses Gesetzes (Abs. 1) verwirklicht werden.“

## Rechtsprechung

Keine Entscheidung zu diesem Gesetz gefunden: Titelabfrage im RIS-Index vom 30. Dezember 2026 (VwGH, LVwG, VfGH), ohne Norm-Abfrage.

## Geltungsbeginn

Das Gesetz gilt seit dem 1. November 2015 (`gesetzGilt`); § 14 Abs 1 und § 8 Abs 3 nur für Taten und Sachverhalte nach diesem Tag
(§ 16 Abs 3). Für davor gibt `strafrahmen` `nichtDiesesGesetz`; für § 8 gibt `uebermittlungRechtzeitig` vor dem 1. Dezember 2018 `offen`,
weil die frühere Fassung fehlt.

## Befunde

* **Die Übermittlungsfrist endet am 15. des Folgemonats (`uebermittlungRechtzeitig`), ohne Verschiebung gerechnet.** Fällt dieser
  Tag auf ein Wochenende oder einen Feiertag, sagt der Text nichts zur Verschiebung: Dann ist eine spätere Übermittlung `offen`, nicht `nein`.
* **Eine späte Übermittlung nimmt die Abrechnung nicht sofort (`abrechnungAusKasse`).** Nur eine Verlängerung auf Antrag (bis zu sechs
  Monate; der Text sagt „hat … zu verlängern“ für berücksichtigungswürdige Fälle, das Urteil darüber ist eine Eingabe) öffnet sie nachträglich.
* **Der Vorschuss hängt an mehr als drei Monaten Rückstand und an einem Betrieb nach § 64 Abs 4 LMSVG (`vorschussVerlangt`).**
  Lesart: Der Rückstand beginnt mit der Fälligkeit (§ 12 Abs 2); Teilzahlungen sind nicht gerechnet.
* **Eine späte Übermittlung ist `offen` und nicht `nein`:** Feiertage am 15. (Karfreitag, Ostermontag) sind nicht gerechnet.
* **Die Mitteilung gilt nur dann als Abgabenerklärung, wenn bis zum Ende der zwei Wochen kein Antrag gestellt wurde (`istErklaerung`).** Die drei Wochen
  sind eine Vorsicht, keine Norm.
* **Die Strafe ist eine Obergrenze: bis zu 2.500 Euro, keine Ersatzfreiheitsstrafe (§ 14 Abs 3).** Der Versuch ist strafbar (§ 14 Abs 2).

**Annahmen (Lesarten):** (1) Die Abgabenbehörde ist die Landesregierung (§ 10). (2) Die Verschiebung von Fristen (BAO oder AVG) ist
hier nicht gerechnet. (3) Das Datum der Zustellung ist ein Tag, der Kalender zählt wie in `Datum`.

## Nicht modelliert

§ 1 (Gebührenpflicht), § 2 (Verwendung), § 3 (Gegenstand der Gebühren), § 4 (Höhe nach Verordnung, Indexanpassung nach Abs 3), § 5 (Zuschläge),
§ 6 (Gebührenschuldner; Abs 3 zur Überprüfung des Befundes), § 7 (Vergütungen der Aufsichtsorgane), § 9 (Ausgleichskasse), § 13 (Abrechnung
bis zum 15. des Folgemonats: wie § 8 Abs 2, ohne Verschiebung gerechnet) und § 15 (Verweisungen, die Fassung von LMSVG und BAO).

-/

-- Modultabelle: §§ 8, 11, 12, 14 und 16 Kärntner Fleischuntersuchungsgebührengesetz 2015 | `uebermittlungRechtzeitig`, `abrechnungAusKasse`, `vorschussVerlangt`, `istErklaerung`, `strafrahmen`

namespace AustrianLawLean.KrntFleischUG.Gesetz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Gesetz gilt seit dem 1. November 2015 (§ 16 Abs 1, Datum laut RIS). -/
def gesetzGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2015, 11, 1⟩ stichtag

/-- Die Fassung des § 8 gilt seit dem 1. Dezember 2018. -/
def fassung8Gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2018, 12, 1⟩ stichtag

/-- Der 15. des Monats, der auf den Tag der Untersuchung folgt (§ 8 Abs 2). -/
def uebermittlungsTag (untersuchung : Datum) : Datum :=
  let folge := Datum.plusMonate untersuchung 1
  ⟨folge.jahr, folge.monat, 15⟩

/-- Ist die Übermittlung der Aufzeichnungen rechtzeitig (§ 8 Abs 2)? `ja`, wenn sie bis zum 15. des Folgemonats kommt; sonst `offen`,
weil eine Verschiebung des Endes nicht gerechnet ist (Befunde). -/
def uebermittlungRechtzeitig (untersuchung uebermittelt : Datum) : Wertung :=
  if fassung8Gilt untersuchung = false then .offen
  else if Datum.le uebermittelt (uebermittlungsTag untersuchung) then .ja
  -- Frist, die in die Zeit vom 22. März bis 30. April 2020 fällt: Hemmung nicht gerechnet (COVID-19-Gesetze)
  else if Datum.le ⟨2020, 3, 22⟩ (uebermittlungsTag untersuchung) && Datum.le untersuchung ⟨2020, 4, 30⟩ then .offen
  else .offen

/-- Abrechnung und Überweisung aus der Ausgleichskasse (§ 8 Abs 3): nur bei rechtzeitiger Übermittlung oder bei einer
auf Antrag verlängerten Frist. -/
def abrechnungAusKasse (rechtzeitig verlaengert : Wertung) : Wertung :=
  match rechtzeitig, verlaengert with
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Vorschuss nach § 11 Abs 1: nur bei Betrieben nach § 64 Abs 4 LMSVG und mehr als drei Monaten Rückstand seit der Fälligkeit. -/
def vorschussVerlangt (betrieb64 : Bool) (faellig heute : Datum) : Wertung :=
  if betrieb64 = false then .nein
  else if Datum.lt (Datum.plusMonate faellig 3) heute then .ja
  else .nein

/-- Die Mitteilung gilt als Abgabenerklärung (§ 12 Abs 1 Satz 2), wenn bis zum Ende von zwei Wochen nach der Zustellung kein Antrag
auf einen Bescheid gestellt ist. `antragGestellt` meint: ein Antrag ist bis zum Tag `heute` gestellt (sein Datum ist nicht modelliert).
Ohne Antrag ist es `ja` erst nach 21 Tagen (drei Wochen, damit eine Verschiebung wegen Wochenende oder Feiertag am Ende
nicht übersehen wird, Lesart), davor `offen`. -/
def istErklaerung (zustellung heute : Datum) (antragGestellt : Bool) : Wertung :=
  if antragGestellt then .nein
  else if Datum.lt (Datum.plusTage zustellung 21) heute then .ja
  else .offen

/-- Zahlung rechtzeitig nach § 12 Abs 2 (Fälligkeit einen Monat nach der Zustellung des Bescheides). `ja`, wenn bis dahin bezahlt;
sonst `offen`, weil die Verschiebung nach § 210 BAO nicht gerechnet ist. -/
def zahlungRechtzeitig (zustellung zahlung : Datum) : Wertung :=
  if Datum.le zahlung (Datum.plusMonate zustellung 1) then .ja else .offen

/-- Ergebnis des Strafrahmens nach § 14 Abs 1. `hoechstens` gilt nur, sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen
mit strengerer Strafe bedroht ist (Subsidiarität, Text des Absatzes; nicht geprüft). -/
inductive Strafe where
  /-- Geldstrafe bis zu diesem Betrag in Cent. -/
  | hoechstens (cent : Nat)
  /-- Das Gesetz ist auf die Tat nicht anwendbar (§ 16 Abs 3). -/
  | nichtDiesesGesetz
  deriving DecidableEq, Repr

/-- Der Strafrahmen für Hinterziehung oder Verkürzung der Gebühren. Es gibt keine Ersatzfreiheitsstrafe (§ 14 Abs 3). -/
def strafrahmen (tat : Datum) : Strafe :=
  if gesetzGilt tat then .hoechstens 250000 else .nichtDiesesGesetz

/-! ### Beispiele und Sätze -/

/-- Eine Untersuchung am 10. März 2026 muss bis zum 15. April 2026 übermittelt sein: am 15. April ist es noch rechtzeitig. -/
example : uebermittlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 15⟩ = .ja := by decide

/-- Am 16. April ist es nicht mehr rechtzeitig, aber auch nicht sicher verspätet: die Verschiebung ist offen. -/
example : uebermittlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 16⟩ = .offen := by decide

/-- Die Frist im Dezember läuft bis zum 15. Jänner des Folgejahres. -/
example : uebermittlungsTag ⟨2026, 12, 3⟩ = ⟨2027, 1, 15⟩ := by decide

/-- Ein Vorschuss ist bei einem Betrieb nach § 64 Abs 4 LMSVG mit vier Monaten Rückstand verlangt. -/
example : vorschussVerlangt true ⟨2026, 1, 5⟩ ⟨2026, 5, 6⟩ = .ja := by decide

/-- Bei drei Monaten Rückstand, aber nicht mehr, ist der Vorschuss nicht verlangt. -/
example : vorschussVerlangt true ⟨2026, 1, 5⟩ ⟨2026, 4, 5⟩ = .nein := by decide

/-- Ein Betrieb außerhalb von § 64 Abs 4 LMSVG braucht keinen Vorschuss. -/
example : vorschussVerlangt false ⟨2026, 1, 5⟩ ⟨2026, 9, 1⟩ = .nein := by decide

/-- Eine späte Übermittlung ist mit einer verlängerten Frist abrechenbar. -/
example : abrechnungAusKasse .nein .ja = .ja := by decide

/-- Ohne Verlängerung und ohne rechtzeitige Übermittlung unterbleibt die Abrechnung. -/
example : abrechnungAusKasse .nein .nein = .nein := by decide

/-- Vor dem 1. November 2015 gilt dieses Gesetz nicht: der Strafrahmen ist dort nicht dieses Gesetz. -/
example : strafrahmen ⟨2015, 10, 31⟩ = .nichtDiesesGesetz := by decide

/-- Nach dem Inkrafttreten: bis zu 2.500 Euro. -/
example : strafrahmen ⟨2026, 1, 1⟩ = .hoechstens 250000 := by decide

/-- Nach drei Wochen ohne Antrag gilt die Mitteilung als Erklärung. -/
example : istErklaerung ⟨2026, 3, 1⟩ ⟨2026, 3, 23⟩ false = .ja := by decide

/-- Vor Ablauf der drei Wochen ist es offen, auch wenn die zwei Wochen um sind. -/
example : istErklaerung ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ false = .offen := by decide

/-- Ein gestellter Antrag verhindert die Erklärung. -/
example : istErklaerung ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ true = .nein := by decide

/-- Zahlung am Tag der Fälligkeit (einen Monat nach der Zustellung) ist rechtzeitig. -/
example : zahlungRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 2, 10⟩ = .ja := by decide

/-- Eine Zahlung am Tag nach der Fälligkeit ist nicht sicher verspätet: `offen`. -/
example : zahlungRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 2, 11⟩ = .offen := by decide

end AustrianLawLean.KrntFleischUG.Gesetz
