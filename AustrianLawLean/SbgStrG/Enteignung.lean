import AustrianLawLean.NOeStrG.Enteignung

/-!
# Salzburger Landesstraßengesetz 1972: Entschädigung, Rückübereignung und Vorarbeiten (§§ 13, 15, 15a, 16)

Fassung: RIS, Landesrecht Salzburg, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000206. § 13 `LSB12002275`, § 15
`LSB40004253` (gültig ab 18. 10. 2002), § 15a `LSB40002895` (ab 1. 10. 2001), § 16 `LSB12002278`, § 47 `LSB40032332` (Abs 3 gleich geblieben).
Zitate (RIS):
* **§ 13 Abs 1:** „Ist dieser Grundstückrest nicht mehr zweckmäßig nutzbar, so ist auf Verlangen des Eigentümers das ganze Grundstück einzulösen.“
* **§ 15 Abs 1 lit c:** „jeder der beiden Teile kann, wenn er sich durch die Entscheidung über die Festsetzung der Entschädigungssumme benachteiligt hält, innerhalb von drei Monaten nach Zustellung des Enteignungsbescheides die Festsetzung des Betrages der Entschädigung bei jenem Bezirksgericht begehren“. „Der Antrag auf gerichtliche Entscheidung kann nur mit Zustimmung des Antragsgegners zurückgezogen werden.“
* **§ 15 Abs 1 lit d:** „der Vollzug eines rechtskräftigen Enteignungsbescheides kann jedoch nicht gehindert werden, sobald die im Enteignungsbescheid ermittelte Entschädigung gerichtlich erlegt ist;“
* **§ 15a Abs 1:** „nach Ablauf von drei Jahren ab Rechtskraft des Enteignungsbescheides bei der Landesregierung beantragen“; „er erlischt, wenn der Enteignete dieses Recht nicht innerhalb eines Jahres ab nachweislicher Aufforderung durch den Enteigner bei der Landesregierung geltend macht, spätestens jedoch zehn Jahre nach Rechtskraft des Enteignungsbescheides.“ „Eine Fristsetzung ist jedoch in jedem Fall unzulässig, wenn den Enteigner an der bislang nicht entsprechenden Verwendung ein Verschulden trifft.“
* **§ 15a Abs 2:** „Werterhöhungen nur soweit zu berücksichtigen, als sie durch einen Aufwand des aus der Enteignung Berechtigten zulässigerweise herbeigeführt worden sind“
* **§ 15a Abs 3:** „Beantragen sie innerhalb von drei Monaten die Wiederherstellung ihrer Rechte, sind ihnen diese“ zuzuerkennen.
* **§ 16 Abs 2:** „Vor der Bezirksverwaltungsbehörde kann ein Ersatzanspruch nur innerhalb von sechs Monaten vom Tag, an dem der Geschädigte vom Schaden Kenntnis erlangt hat, geltend gemacht werden.“ „Beiden Teilen steht es frei, innerhalb sechs Monaten nach Zustellung des Bescheides die gerichtliche Entscheidung über die Höhe der Entschädigung zu begehren.“
* **§ 47 Abs 3:** „Die im § 15a Abs. 1 enthaltenen Fristen beginnen für Enteignungen, die vor dem im Abs. 2 genannten Zeitpunkt durchgeführt worden sind, mit diesem Zeitpunkt zu laufen.“

Die Zeitrechnung teilt das Modul mit `NOeStrG.Enteignung`. Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

* VwGH 6. 10. 2011, 2010/06/0236 (ECLI:AT:VWGH:2011:2010060236.X02): Die Enteignungsbestimmungen sind im Zweifel nach den
  verfassungsrechtlichen Grundsätzen auszulegen (Bedarf, Eignung, Erforderlichkeit).
* VwGH 15. 4. 2010, 2009/06/0227 (ECLI:AT:VWGH:2010:2009060227.X02): Der Enteigner erwirbt grundsätzlich lastenfrei, soweit Rechte nicht aufrechterhalten oder übernommen werden; nach § 15a Abs 3 erlöschen die
  Rechte dinglich und obligatorisch Berechtigter.
* RIS-Normsuche vom 24. 12. 2026: VwGH `LStG Slbg 1972 §15a` 3 Treffer, `§13` 12 Treffer (keiner zu den gerechneten Fristen);
  `§16` 0 Treffer; OGH je 0.

## Lesarten

* Wie in `NOeStrG.Enteignung` (drei Jahre, Fristende an freien Tagen, zu frühe Aufforderung). COVID-19: Für die Anrufung des Gerichts
  (§ 15 Abs 1 lit c, § 16 Abs 2 Satz 4) rechnet das Modell § 2 1. COVID-19-JuBG (`NOR40221458`; der Antrag an das Gericht ist in lit c ‚Antrag‘
  genannt), für die Anträge bei der Landesregierung (§ 15a Abs 1) und bei der Bezirksverwaltungsbehörde (§ 16 Abs 2 Satz 2) § 2 Abs 1 Z 1
  COVID-19-VwBG (`NOR40222503`). Die Wiederherstellung nach § 15a Abs 3 bleibt `offen`. Die Ausführungsfrist wird nicht an die
  zehn Jahre angehängt, weil § 15a das nicht sagt.
* § 15a Abs 3: Die drei Monate rechnet das Modell ab der Verständigung; der Text nennt den Beginn nicht.

## Geltungsbeginn

§ 15a ab 1. 10. 2001 (§ 47 Abs 2), § 15 ab 18. 10. 2002. §§ 13 und 16 laut RIS seit 12. 12. 1972, ein früherer Stand ist nicht gelesen. Die
Funktionen sagen vor diesen Tagen `none`; die beiden Fristen des § 16 Abs 2 auch für Kenntnis oder Zustellung vor dem 1. 1. 2000
(Grenze der Fristrechnung, keine Rechtsgrenze).

## Befunde

* **Für vor dem 1. 10. 2001 durchgeführte Enteignungen laufen die Fristen erst ab diesem Tag: Zum Beispiel ist ein Anspruch aus 1990 im Jahr 2012 erloschen (`alt_erloschen_2011`).**
* **Aufwand, der nicht zulässig war, erhöht den Rückersatz nicht (`unzulaessiger_aufwand_zaehlt_nicht`).**

## Nicht modelliert

* § 13 Abs 2: wer Enteigneter ist
* § 14: Antragsunterlagen
* § 15 Abs 1: außer lit c und d (Verfahren nach dem EisbEG, Zuständigkeit, Zustimmung zur Rücknahme)
* § 15a Abs 2: Ratenzahlung bei unbilligen Härten
* § 15a Abs 4: Verfahren der Rückersatzfestsetzung beim Bezirksgericht
* § 15a Abs 5: Veräußerungsverbot, Nichtigkeit und Haftung
* § 16 Abs 1: Bewilligung der Vorarbeiten und Sicherstellung (Ermessen)
-/

-- Modultabelle: §§ 13, 15, 15a, 16 Salzburger Landesstraßengesetz 1972 (gerichtliche Entschädigung, Rückübereignung, Vorarbeiten) | `alt_erloschen_2011`, `unzulaessiger_aufwand_zaehlt_nicht`

namespace AustrianLawLean.SbgStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.KtnStrG.Enteignung (rueckerstattungCent)
open AustrianLawLean.NOeStrG.Enteignung (Ergebnis Stand stand entscheidung fristWahrt fristWahrtOffen beispielKalender)

/-- Inkrafttreten des § 15a (§ 47 Abs 2). -/
def giltAb : Datum := ⟨2001, 10, 1⟩

/-- **§ 47 Abs 3**: Beginn der Fristen des § 15a: für vor dem 1. 10. 2001 durchgeführte Enteignungen dieser Tag, sonst die Rechtskraft. -/
def fristBeginn (rechtskraft durchgefuehrt : Datum) : Datum :=
  if durchgefuehrt.lt giltAb then giltAb else rechtskraft

/-- **§ 15a Abs 1**: Antrag auf Rückübereignung am `tag`. `durchgefuehrt` der Tag, an dem die Enteignung durchgeführt wurde; `ausfuehrung = none` heißt, dass keine Ausführungsfrist bestimmt
    und keine zu bestimmen ist. `none`
    vor dem 1. 10. 2001. -/
def rueckuebereignung (k : Fristkalender) (nichtVerwendet : Wertung) (rechtskraft durchgefuehrt : Datum) (aufforderung : Option Datum)
    (ausfuehrung : Option Wertung) (tag : Datum) : Option Ergebnis :=
  if tag.lt giltAb then none
  else
    let b := fristBeginn rechtskraft durchgefuehrt
    some (entscheidung nichtVerwendet (stand k b (b.plusJahre 3) (some (b.plusJahre 10)) aufforderung tag) ausfuehrung)

/-- **§ 15a Abs 1 letzter Satz**: Die Ausführungsfrist ist zu bestimmen, wenn die Verwendung unmittelbar bevorsteht oder aus nicht zu
    vertretenden Gründen vorläufig unmöglich ist, aber in absehbarer Zeit erfolgt; bei Verschulden nie. -/
def ausfuehrungsfristZuBestimmen (verschulden bevorstehend unmoeglichOhneVertreten absehbar : Wertung) : Wertung :=
  verschulden.nicht.und (bevorstehend.oder (unmoeglichOhneVertreten.und absehbar))

/-- **§ 15a Abs 2**: Rückersatz in Cent. Eine Werterhöhung zählt nur, soweit ihr Aufwand zulässig war; `none`, wenn das offen ist oder
    die Obergrenze für die weiteren Beträge offen ist. -/
def rueckersatzCent (entschaedigung minderung erhoehungAufwand : Nat) (zulaessig : Wertung) (weitere : Nat) : Option Nat :=
  match zulaessig with
  | .ja => rueckerstattungCent entschaedigung minderung erhoehungAufwand weitere
  | .nein => rueckerstattungCent entschaedigung minderung 0 weitere
  | .offen =>
    if rueckerstattungCent entschaedigung minderung erhoehungAufwand weitere = rueckerstattungCent entschaedigung minderung 0 weitere
    then rueckerstattungCent entschaedigung minderung 0 weitere else none

/-- **§ 15a Abs 3**: Wiederherstellung der Rechte Nebenberechtigter binnen drei Monaten ab Verständigung (Lesart).
    Die Frist läuft in einem anhängigen Verfahren; § 1 Abs 1 COVID-19-VwBG (`NOR40222502`) unterbricht solche Fristen bis 30. 4. 2020 und
    lässt sie neu laufen (ob er diese Frist erfasst, entscheidet das Modell nicht: `offen` bis 3. 8. 2020). -/
def wiederherstellungRechtzeitig (k : Fristkalender) (verstaendigung tag : Datum) : Option Wertung :=
  if verstaendigung.lt giltAb then none else
    let w := fristWahrtOffen k verstaendigung (verstaendigung.plusMonate 3) tag
    some (if w == .nein && verstaendigung.le ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (verstaendigung.plusMonate 3)
        && tag.le ⟨2020, 8, 3⟩ then .offen else w)

/-- **§ 15 Abs 1 lit c**: Gerichtliche Festsetzung binnen drei Monaten nach Zustellung. `none` vor dem 18. 10. 2002. -/
def gerichtRechtzeitig (k : Fristkalender) (zustellung tag : Datum) : Option Wertung :=
  if zustellung.lt ⟨2002, 10, 18⟩ then none else some (fristWahrt k zustellung (zustellung.plusMonate 3) tag)

/-- **§ 15 Abs 1 lit d**: Nur der gerichtliche Erlag der Entschädigung sperrt das Hindern des Vollzugs; eine bloße Sicherheit nennt der
    Text nicht (anders als § 30 Abs 4 Bgld. StrG). -/
def vollzugNichtHinderbar (rechtskraeftig betragErlegt : Bool) : Bool := rechtskraeftig && betragErlegt

/-- **§ 16 Abs 2 Satz 2**: Ersatzanspruch für Vorarbeiten binnen sechs Monaten ab Kenntnis vom Schaden. `none` bei Kenntnis vor dem 1. 1. 2000: Die Fristrechnung des Moduls zählt erst ab 2000. -/
def vorarbeitenAnspruchRechtzeitig (k : Fristkalender) (kenntnis tag : Datum) : Option Wertung :=
  if kenntnis.jahr < 2000 then none else some (fristWahrt k kenntnis (kenntnis.plusMonate 6) tag)

/-- **§ 16 Abs 2 Satz 4**: Gerichtliche Entscheidung binnen sechs Monaten nach Zustellung des Bescheides. `none` bei Zustellung vor dem 1. 1. 2000 (wie oben). -/
def vorarbeitenGerichtRechtzeitig (k : Fristkalender) (zustellung tag : Datum) : Option Wertung :=
  if zustellung.jahr < 2000 then none else some (fristWahrt k zustellung (zustellung.plusMonate 6) tag)

/-- **§ 13 Abs 1**: Ganzes Grundstück auf Verlangen, wenn der Rest nicht mehr zweckmäßig nutzbar ist. -/
def restEinzuloesen (verlangt : Bool) (nichtMehrNutzbar : Wertung) : Wertung :=
  AustrianLawLean.NOeStrG.Enteignung.restEinzuloesen verlangt nichtMehrNutzbar

/-- **Unzulässiger Aufwand ändert den Rückersatz nicht** (ausgewiesen: folgt aus der Definition). -/
theorem unzulaessiger_aufwand_zaehlt_nicht (e m h w : Nat) :
    rueckersatzCent e m h .nein w = rueckerstattungCent e m 0 w := rfl

/-- **Für vor dem 1. 10. 2001 durchgeführte Enteignungen zählt die Rechtskraft nicht.** -/
theorem alt_beginn (rk rk' d : Datum) (h : d.lt giltAb = true) : fristBeginn rk d = fristBeginn rk' d := by
  simp [fristBeginn, h]

/-- Ein Antrag 2012 zu einer 1990 durchgeführten Enteignung ist erloschen. -/
theorem alt_erloschen_2011 :
    rueckuebereignung beispielKalender .ja ⟨1990, 5, 2⟩ ⟨1991, 1, 1⟩ none none ⟨2012, 1, 9⟩ = some .erloschen := by decide

-- Alte Enteignung: am 1. 10. 2004 noch zu früh, ab 2. 10. 2004 möglich.
example : rueckuebereignung beispielKalender .ja ⟨1990, 5, 2⟩ ⟨1991, 1, 1⟩ none none ⟨2004, 10, 1⟩ = some .zuFrueh ∧
    rueckuebereignung beispielKalender .ja ⟨1990, 5, 2⟩ ⟨1991, 1, 1⟩ none none ⟨2004, 10, 4⟩ = some .stattzugeben ∧
    rueckuebereignung beispielKalender .ja ⟨1990, 5, 2⟩ ⟨1991, 1, 1⟩ none none ⟨2001, 9, 30⟩ = none := by decide
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ none none ⟨2024, 3, 2⟩ = some .stattzugeben ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ (some ⟨2027, 5, 10⟩) none ⟨2028, 5, 11⟩ = some .erloschen := by
  decide
example : rueckersatzCent 100000 0 30000 .ja 0 = some 100000 ∧ rueckersatzCent 100000 40000 30000 .ja 0 = some 90000 ∧
    rueckersatzCent 100000 40000 30000 .nein 0 = some 60000 ∧ rueckersatzCent 100000 40000 30000 .offen 0 = none ∧
    rueckersatzCent 100000 0 30000 .offen 0 = some 100000 := by decide
example : fristBeginn ⟨2001, 5, 2⟩ ⟨2001, 9, 30⟩ = ⟨2001, 10, 1⟩ ∧ fristBeginn ⟨2001, 5, 2⟩ ⟨2001, 10, 1⟩ = ⟨2001, 5, 2⟩ := by decide
example : fristBeginn ⟨1990, 1, 1⟩ ⟨1991, 1, 1⟩ = fristBeginn ⟨1999, 1, 1⟩ ⟨1991, 1, 1⟩ := alt_beginn _ _ _ (by decide)
example : wiederherstellungRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    wiederherstellungRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    wiederherstellungRechtzeitig beispielKalender ⟨2020, 3, 2⟩ ⟨2020, 7, 31⟩ = some .offen ∧
    wiederherstellungRechtzeitig beispielKalender ⟨2020, 3, 2⟩ ⟨2020, 8, 4⟩ = some .nein := by decide
example : gerichtRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    gerichtRechtzeitig beispielKalender ⟨2002, 1, 7⟩ ⟨2002, 2, 8⟩ = none := by decide
example : vorarbeitenAnspruchRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 7, 7⟩ = some .ja ∧
    vorarbeitenAnspruchRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 7, 8⟩ = some .nein ∧
    vorarbeitenGerichtRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 7, 8⟩ = some .nein ∧
    vorarbeitenAnspruchRechtzeitig beispielKalender ⟨1999, 6, 1⟩ ⟨2000, 6, 1⟩ = none ∧
    vorarbeitenGerichtRechtzeitig beispielKalender ⟨1973, 1, 1⟩ ⟨1999, 1, 1⟩ = none := by decide
-- COVID-19: Zustellung am 7. 1. 2020, drei Monate enden am 7. 4. 2020; 40 Tage länger bis Sonntag, 17. 5., also Montag, 18. 5.
example : gerichtRechtzeitig beispielKalender ⟨2020, 1, 7⟩ ⟨2020, 5, 18⟩ = some .ja ∧
    gerichtRechtzeitig beispielKalender ⟨2020, 1, 7⟩ ⟨2020, 5, 19⟩ = some .nein ∧
    vorarbeitenAnspruchRechtzeitig beispielKalender ⟨2019, 10, 7⟩ ⟨2020, 5, 18⟩ = some .ja ∧
    vorarbeitenGerichtRechtzeitig beispielKalender ⟨2019, 10, 7⟩ ⟨2020, 5, 19⟩ = some .nein := by decide +kernel
-- § 15a Abs 3: Grenzen der offenen Zeit (Fristende ab 22. 3. 2020, Tag bis 3. 8. 2020).
example : wiederherstellungRechtzeitig beispielKalender ⟨2019, 12, 22⟩ ⟨2020, 7, 1⟩ = some .offen ∧
    wiederherstellungRechtzeitig beispielKalender ⟨2019, 12, 21⟩ ⟨2020, 7, 1⟩ = some .nein ∧
    wiederherstellungRechtzeitig beispielKalender ⟨2020, 1, 7⟩ ⟨2020, 8, 3⟩ = some .offen ∧
    wiederherstellungRechtzeitig beispielKalender ⟨2020, 4, 30⟩ ⟨2020, 8, 3⟩ = some .offen := by decide +kernel
example : vollzugNichtHinderbar true true = true ∧ vollzugNichtHinderbar true false = false := by decide
example : ausfuehrungsfristZuBestimmen .ja .ja .ja .ja = .nein ∧ ausfuehrungsfristZuBestimmen .nein .nein .ja .offen = .offen := by decide
example : restEinzuloesen true .offen = .offen := by decide

end AustrianLawLean.SbgStrG.Enteignung
