import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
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
* **§ 12 Abs 1 Satz 3:** „Diese Mitteilung gilt als Abgabenerklärung des Gebührenschuldners, wenn dieser nicht innerhalb von zwei Wochen nach der Zustellung der Mitteilung bei der Abgabenbehörde die Erlassung eines Abgabenbescheides beantragt.“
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

* **Die Übermittlungsfrist endet am 15. des Folgemonats (`uebermittlungRechtzeitig`).** Nach diesem Tag ist die Übermittlung verspätet.
  Fällt der 15. auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist eine Übermittlung bis zum nächsten Werktag `offen`: Für die
  Pflicht des Aufsichtsorgans ordnet das Gesetz keine Verschiebung an und schließt sie auch nicht aus (Lesart).
* **Verspätete Aufzeichnungen werden nicht abgerechnet, außer die Landesregierung hat die Frist verlängert (`abrechnungAusKasse`).** Die
  Verlängerung auf Antrag reicht höchstens sechs Monate über den 15. des Folgemonats hinaus. Ist über einen Antrag noch nicht
  entschieden, ist das Ergebnis `offen`.
* **Der Vorschuss hängt an einem noch offenen Rückstand von mehr als drei Monaten und an einem Betrieb nach § 64 Abs 4 LMSVG
  (`vorschussVerlangt`).** Lesart: Der Rückstand beginnt mit der Fälligkeit (§ 12 Abs 2); Teilzahlungen sind nicht gerechnet.
* **Die Mitteilung gilt als Abgabenerklärung, wenn nicht binnen zwei Wochen ein Bescheid beantragt wird (`istErklaerung`).** Ein
  späterer Antrag ändert daran nichts. Das Ende der zwei Wochen rückt nach § 108 Abs 3 BAO auf den nächsten Werktag.
* **Bezahlt werden muss binnen eines Monats (`zahlungRechtzeitig`):** nach der Zustellung der Mitteilung, bei beantragtem Bescheid nach
  dessen Zustellung; auch dieses Ende rückt nach § 108 Abs 3 BAO.
* **Die Strafe ist eine Obergrenze: bis zu 2.500 Euro, keine Ersatzfreiheitsstrafe (§ 14 Abs 3).** Der Versuch ist strafbar (§ 14 Abs 2).

**Annahmen (Lesarten):** (1) Die Abgabenbehörde ist die Landesregierung (§ 10). (2) Auf die Fristen des § 12 ist die BAO anzuwenden
(Landesabgabe), auch § 108 Abs 3 und 4 BAO; der Tag des Antrags auf Bescheid (§ 12 Abs 1) ist der Tag der Aufgabe zur Post,
denn die Tage des Postlaufs zählen nicht in die Frist (§ 108 Abs 4 BAO). Die Frist ist verfahrensrechtlich (Antrag an die
Behörde). § 8 Abs 2 (Übermittlung) rechnet den Tag, an dem die Aufzeichnungen bei der Behörde einlangen („zu übermitteln“,
Lesart).
(3) Der Tag der Zahlung ist der Tag, an dem sie nach § 211 BAO als entrichtet gilt. (4) Fristen, die in die Zeit vom 16. März bis
30. April 2020 reichen, sind wegen der Sonderregeln dieser Zeit `offen`, soweit die normale Frist nicht eingehalten ist; ein
verlängertes Ende ist nicht gerechnet.

## Nicht modelliert

§ 1 (Gebührenpflicht), § 2 (Verwendung), § 3 (Gegenstand der Gebühren), § 4 (Höhe nach Verordnung, Indexanpassung nach Abs 3), § 5 (Zuschläge),
§ 6 (Gebührenschuldner; Abs 3 steht in `KrntFleischUG.Tarif.ueberpruefungsGebuehr`), § 7 (Vergütungen der Aufsichtsorgane), § 9
(Ausgleichskasse), § 13 (Abrechnung der Abgabenbehörde mit der Ausgleichskasse), § 15 (Verweisungen, die Fassung von LMSVG und BAO)
ferner § 8 Abs 1, § 11 Abs 2 (Frist für den Vorschuss) und Abs 3, § 12 Abs 1 Satz 1 und 2 und die Verfolgungsverjährung (§ 31 VStG). Die Beträge stehen in der Verordnung (`KrntFleischUG.Tarif`).

-/

-- Modultabelle: §§ 8, 11, 12, 14 und 16 Kärntner Fleischuntersuchungsgebührengesetz 2015 | `abrechnung_bei_rechtzeitig`, `abrechnung_ohne_antrag`, `vorschuss_nie_ohne_rueckstand`

namespace AustrianLawLean.KrntFleischUG.Gesetz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (fristendeBao108)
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

/-- Liegt die Spanne von `von` bis `bis_` zum Teil in der Zeit vom 16. März bis 30. April 2020? -/
def imFruehjahr2020 (von bis_ : Datum) : Bool :=
  Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 16⟩ bis_

/-- Ist die Übermittlung der Aufzeichnungen rechtzeitig (§ 8 Abs 2)? `uebermittelt` ist der Tag des Einlangens bei der Behörde. `ja` bis zum 15. des Folgemonats. Danach `nein`, außer der 15.
ist ein freier Tag und die Übermittlung kommt noch bis zum nächsten Werktag, oder die Frist liegt im Frühjahr 2020: dann `offen`.
`offen` auch für Untersuchungen vor dem 1. Dezember 2018 und für eine Übermittlung vor der Untersuchung. -/
def uebermittlungRechtzeitig (untersuchung uebermittelt : Datum) : Wertung :=
  if fassung8Gilt untersuchung = false || Datum.lt uebermittelt untersuchung then .offen
  else if Datum.le uebermittelt (uebermittlungsTag untersuchung) then .ja
  else if Datum.le uebermittelt (fristendeBao108 (uebermittlungsTag untersuchung)) then .offen
  else if imFruehjahr2020 untersuchung (fristendeBao108 (uebermittlungsTag untersuchung)) then .offen
  else .nein

/-- Stand eines Antrags auf Verlängerung der Übermittlungsfrist (§ 8 Abs 3 Satz 2). -/
inductive Verlaengerung where
  /-- Kein Antrag gestellt und keine Verlängerung gewährt. -/
  | keine
  /-- Ein Antrag ist gestellt und noch nicht entschieden. -/
  | beantragt
  /-- Die Landesregierung hat die Frist bis zu diesem Tag verlängert. -/
  | bewilligtBis (ende : Datum)

/-- Das spätestmögliche Ende einer verlängerten Frist: sechs Monate nach dem 15. des Folgemonats (§ 8 Abs 3 Satz 2). -/
def hoechstensBis (untersuchung : Datum) : Datum :=
  Datum.plusMonate (uebermittlungsTag untersuchung) 6

/-- Abrechnung und Überweisung aus der Ausgleichskasse (§ 8 Abs 3): bei rechtzeitiger Übermittlung `ja`; sonst nur innerhalb einer
verlängerten Frist. Liegt das bewilligte Ende an einem freien Tag, ist der nächste Werktag `offen`. Eine Verlängerung über sechs Monate hinaus deckt das Gesetz nicht: dort `offen`. -/
def abrechnungAusKasse (untersuchung uebermittelt : Datum) (v : Verlaengerung) : Wertung :=
  let r := uebermittlungRechtzeitig untersuchung uebermittelt
  if r = .ja then .ja
  else if fassung8Gilt untersuchung = false || Datum.lt uebermittelt untersuchung then .offen
  else match v with
    | .keine => r
    | .beantragt =>
        if Datum.lt (fristendeBao108 (hoechstensBis untersuchung)) uebermittelt then r else .offen
    | .bewilligtBis ende =>
        if Datum.lt ende uebermittelt then
          if Datum.le uebermittelt (fristendeBao108 ende) then .offen else r
        else if Datum.le uebermittelt (hoechstensBis untersuchung) then .ja
        else .offen

/-- Vorschuss nach § 11 Abs 1: nur bei Betrieben nach § 64 Abs 4 LMSVG, deren Gebühren noch offen sind (`nochOffen`: nicht bezahlt
und nicht gestundet, § 212 BAO), mehr als drei Monate seit der Fälligkeit. -/
def vorschussVerlangt (betrieb64 nochOffen : Bool) (faellig heute : Datum) : Wertung :=
  if betrieb64 = false || nochOffen = false then .nein
  else if gesetzGilt heute = false then .offen
  else if Datum.lt (Datum.plusMonate faellig 3) heute then .ja
  else .nein

/-- Ende der zwei Wochen nach der Zustellung der Mitteilung (§ 12 Abs 1 Satz 3), nach § 108 Abs 3 BAO verschoben. -/
def antragsFristEnde (zustellung : Datum) : Datum :=
  fristendeBao108 (Datum.plusTage zustellung 14)

/-- Die Mitteilung gilt als Abgabenerklärung (§ 12 Abs 1 Satz 3), wenn bis zum Ende der zwei Wochen kein Bescheid beantragt ist.
`antrag` ist der Tag, an dem der Antrag zur Post gegeben wird (§ 108 Abs 4 BAO), `none` heißt: bis `heute` keiner. Solange die Frist läuft und kein Antrag da ist: `offen`. -/
def istErklaerung (zustellung heute : Datum) (antrag : Option Datum) : Wertung :=
  if gesetzGilt zustellung = false then .offen
  else
    let rest : Wertung :=
      if Datum.le heute (antragsFristEnde zustellung) then .offen
      else if imFruehjahr2020 zustellung (antragsFristEnde zustellung) then .offen
      else .ja
    match antrag with
    | none => rest
    | some tag =>
        if Datum.lt tag zustellung || Datum.lt heute tag then .offen
        else if Datum.le tag (antragsFristEnde zustellung) then .nein
        else rest

/-- Letzter Tag für die Zahlung: ein Monat nach der Zustellung (§ 12 Abs 2), nach § 108 Abs 3 BAO verschoben. `zustellung` ist die
Zustellung der Mitteilung, bei beantragtem Bescheid die des Bescheides. -/
def zahlungsFristEnde (zustellung : Datum) : Datum :=
  fristendeBao108 (Datum.plusMonate zustellung 1)

/-- Zahlung rechtzeitig nach § 12 Abs 2. -/
def zahlungRechtzeitig (zustellung zahlung : Datum) : Wertung :=
  if gesetzGilt zustellung = false then .offen
  else if Datum.le zahlung (zahlungsFristEnde zustellung) then .ja
  else if imFruehjahr2020 zustellung (zahlungsFristEnde zustellung) then .offen
  else .nein

/-- Ergebnis des Strafrahmens nach § 14 Abs 1. `hoechstens` gilt nur, sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen
mit strengerer Strafe bedroht ist (Subsidiarität, Text des Absatzes; nicht geprüft). -/
inductive Strafe where
  /-- Geldstrafe bis zu diesem Betrag in Cent. -/
  | hoechstens (cent : Nat) (ersatzfreiheitsstrafe : Bool)
  /-- Das Gesetz ist auf die Tat nicht anwendbar (§ 16 Abs 3). -/
  | nichtDiesesGesetz
  deriving DecidableEq, Repr

/-- Der Strafrahmen für Hinterziehung oder Verkürzung der Gebühren. Es gibt keine Ersatzfreiheitsstrafe (§ 14 Abs 3). -/
def strafrahmen (tat : Datum) : Strafe :=
  if gesetzGilt tat then .hoechstens 250000 false else .nichtDiesesGesetz

/-! ### Beispiele und Sätze -/

/-- Eine Untersuchung am 10. März 2026 muss bis Mittwoch, 15. April 2026, übermittelt sein. -/
example : uebermittlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 15⟩ = .ja := by decide +kernel

/-- Am 16. April ist es verspätet. -/
example : uebermittlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 16⟩ = .nein := by decide +kernel

/-- Der 15. August 2026 ist ein Samstag und Feiertag: bis Montag, 17. August, ist es `offen`, am 18. August verspätet. -/
example : uebermittlungRechtzeitig ⟨2026, 7, 10⟩ ⟨2026, 8, 17⟩ = .offen
    ∧ uebermittlungRechtzeitig ⟨2026, 7, 10⟩ ⟨2026, 8, 18⟩ = .nein := by decide +kernel

/-- Vor dem 1. Dezember 2018 und für eine Übermittlung vor der Untersuchung ist das Ergebnis `offen`. -/
example : uebermittlungRechtzeitig ⟨2018, 11, 30⟩ ⟨2018, 12, 1⟩ = .offen
    ∧ uebermittlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = .offen := by decide +kernel

/-- Die Frist zur Untersuchung im März 2020 fällt in das Frühjahr 2020: eine spätere Übermittlung ist `offen`. -/
example : uebermittlungRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 20⟩ = .offen := by decide +kernel

/-- Die Frist im Dezember läuft bis zum 15. Jänner des Folgejahres, höchstens verlängert bis 15. Juli. -/
example : uebermittlungsTag ⟨2026, 12, 3⟩ = ⟨2027, 1, 15⟩ ∧ hoechstensBis ⟨2026, 12, 3⟩ = ⟨2027, 7, 15⟩ := by decide +kernel

/-- Wer rechtzeitig übermittelt, wird abgerechnet, mit und ohne Antrag. -/
theorem abrechnung_bei_rechtzeitig (u t : Datum) (v : Verlaengerung) (h : uebermittlungRechtzeitig u t = .ja) :
    abrechnungAusKasse u t v = .ja := by
  simp [abrechnungAusKasse, h]

example : abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 4, 15⟩ .keine = .ja :=
  abrechnung_bei_rechtzeitig _ _ _ (by decide +kernel)

/-- Ohne Verlängerung entscheidet allein die Übermittlung. -/
theorem abrechnung_ohne_antrag (u t : Datum) (h : fassung8Gilt u = true) (h' : Datum.lt t u = false) :
    abrechnungAusKasse u t .keine = uebermittlungRechtzeitig u t := by
  unfold abrechnungAusKasse
  by_cases r : uebermittlungRechtzeitig u t = .ja <;> simp [r, h, h']

example : abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 4, 16⟩ .keine = .nein := by
  rw [abrechnung_ohne_antrag _ _ (by decide +kernel) (by decide +kernel)]; decide +kernel

/-- Verlängert bis 30. Juni: am 30. Juni abgerechnet, am 1. Juli nicht mehr; ein offener Antrag gibt `offen`. -/
example : abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ (.bewilligtBis ⟨2026, 6, 30⟩) = .ja
    ∧ abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 7, 1⟩ (.bewilligtBis ⟨2026, 6, 30⟩) = .nein
    ∧ abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 6, 30⟩ .beantragt = .offen
    ∧ abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 11, 3⟩ .beantragt = .nein := by decide +kernel

/-- Eine Bewilligung über die sechs Monate hinaus trägt das Gesetz nicht: `offen`. -/
example : abrechnungAusKasse ⟨2026, 3, 10⟩ ⟨2026, 10, 16⟩ (.bewilligtBis ⟨2026, 12, 31⟩) = .offen := by decide +kernel

/-- Vier Monate offener Rückstand im Betrieb nach § 64 Abs 4 LMSVG: Vorschuss. -/
example : vorschussVerlangt true true ⟨2026, 1, 5⟩ ⟨2026, 5, 6⟩ = .ja := by decide +kernel

/-- Genau drei Monate sind noch nicht mehr als drei Monate, der Tag danach schon. -/
example : vorschussVerlangt true true ⟨2026, 1, 5⟩ ⟨2026, 4, 5⟩ = .nein
    ∧ vorschussVerlangt true true ⟨2026, 1, 5⟩ ⟨2026, 4, 6⟩ = .ja := by decide +kernel

/-- Ist bezahlt oder der Betrieb keiner nach § 64 Abs 4 LMSVG, gibt es keinen Vorschuss, für jedes Datum. -/
theorem vorschuss_nie_ohne_rueckstand (b : Bool) (f h : Datum) :
    vorschussVerlangt b false f h = .nein ∧ vorschussVerlangt false b f h = .nein := by
  cases b <;> simp [vorschussVerlangt]

example : vorschussVerlangt true false ⟨2026, 1, 5⟩ ⟨2026, 9, 1⟩ = .nein :=
  (vorschuss_nie_ohne_rueckstand true _ _).1

/-- Zustellung Montag, 2. März 2026: Antrag bis 16. März verhindert die Erklärung, am 17. März nicht mehr. -/
example : istErklaerung ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ (some ⟨2026, 3, 16⟩) = .nein
    ∧ istErklaerung ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ (some ⟨2026, 3, 17⟩) = .ja
    ∧ istErklaerung ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ none = .offen
    ∧ istErklaerung ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none = .ja := by decide +kernel

/-- Ende der zwei Wochen am Samstag, 21. März 2026: der Antrag am Montag, 23. März, ist noch rechtzeitig. -/
example : antragsFristEnde ⟨2026, 3, 7⟩ = ⟨2026, 3, 23⟩
    ∧ istErklaerung ⟨2026, 3, 7⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 3, 23⟩) = .nein := by decide +kernel

/-- Zustellung am 10. März 2026: der 10. April ist der letzte Zahlungstag, der 11. April zu spät. -/
example : zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .ja
    ∧ zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .nein := by decide +kernel

/-- Endet der Monat am Samstag, 10. Jänner 2026, zählt noch Montag, der 12. Jänner. -/
example : zahlungRechtzeitig ⟨2025, 12, 10⟩ ⟨2026, 1, 12⟩ = .ja
    ∧ zahlungRechtzeitig ⟨2025, 12, 10⟩ ⟨2026, 1, 13⟩ = .nein := by decide +kernel

/-- Vor dem 1. November 2015 gilt dieses Gesetz nicht: der Strafrahmen ist dort nicht dieses Gesetz. -/
example : strafrahmen ⟨2015, 10, 31⟩ = .nichtDiesesGesetz := by decide

/-- Ab dem Inkrafttreten: bis zu 2.500 Euro. -/
example : strafrahmen ⟨2015, 11, 1⟩ = .hoechstens 250000 false ∧ strafrahmen ⟨2026, 1, 1⟩ = .hoechstens 250000 false := by decide

end AustrianLawLean.KrntFleischUG.Gesetz
