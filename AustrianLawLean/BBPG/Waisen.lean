import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.BBPG.Hinterbliebene

/-!
# Bundesbahn-Pensionsgesetz (BB-PG): Waisenversorgung

Gesetzesnummer `20001457`, Fassung vom 27. Dezember 2026, RIS, CC BY 4.0. Dokumentnummern (NOR): § 16 `NOR40235236`
(ab 2021-07-01), § 17 `NOR40229515` (ab 2020-12-24), § 66 `NOR40239109`, § 70 `NOR40058627`,
§ 18 `NOR40160121`, § 20 `NOR40020590`.

## Zitate

* **§ 16 Abs 13 BB-PG:** „Die Bestimmungen der §§ 13 Abs. 5 und 18 Abs. 2 zweiter und dritter Satz sind sinngemäß anzuwenden.“
* **§ 18 Abs 2 BB-PG:** „Er fällt, wenn der Antrag binnen sechs Monaten nach dem Tod des Beamten gestellt wird, mit dem auf den Sterbetag folgenden Monatsersten an.“
* **§ 20 Abs 1 BB-PG:** „Der Anspruch der Hinterbliebenen auf Versorgungsgenuss erlischt durch a) Verzicht, b) Ablösung.“
* **§ 16 Abs 1 BB-PG:** „Dem Kind eines verstorbenen Beamten, das das 18. Lebensjahr noch nicht vollendet hat, gebührt ein monatlicher Waisenversorgungsgenuss, wenn der Beamte am Sterbetag Anspruch auf Ruhegenuss gehabt hat oder im Fall der mit Ablauf dieses Tages erfolgten Versetzung in den Ruhestand gehabt hätte. Ein Stiefkind hat nur dann Anspruch auf Waisenversorgungsgenuss, wenn es am Sterbetag des Beamten bei der Bemessung der Kinderzulage zu berücksichtigen gewesen ist.“
* **§ 16 Abs 2 BB-PG:** „Dem Kind eines verstorbenen Beamten, das das 18., aber noch nicht das 27. Lebensjahr vollendet hat, gebührt auf Antrag ein monatlicher Waisenversorgungsgenuss, solange es sich in einer Schul- oder Berufsausbildung befindet, die seine Arbeitskraft überwiegend beansprucht.“
* **§ 16 Abs 3 BB-PG:** „Das Studium wird ernsthaft und zielstrebig betrieben, wenn das Kind die vorgesehene Studienzeit pro Studienabschnitt um nicht mehr als ein Semester oder die vorgesehene Ausbildungszeit um nicht mehr als ein Ausbildungsjahr überschreitet. Wird ein Studienabschnitt in der vorgesehenen Studienzeit absolviert, kann einem weiteren Studienabschnitt ein Semester zugerechnet werden.“
* **§ 16 Abs 4 BB-PG:** „Anspruch ab dem zweiten Studienjahr besteht nur dann, wenn für das vorhergehende Studienjahr die Ablegung einer Teilprüfung einer Diplomprüfung oder eines Rigorosums oder von Prüfungen aus Pflicht- und Wahlfächern des betriebenen Studiums im Gesamtumfang von acht Semesterwochenstunden oder im Ausmaß von 16 ECTS-Punkten nachgewiesen wird.“
* **§ 16 Abs 5 BB-PG:** „Eine Studienbehinderung von jeweils drei Monaten bewirkt dabei eine Verlängerung des Nachweiszeitraumes um ein Semester.“
* **§ 16 Abs 8 BB-PG:** „so gelten die Voraussetzungen des Abs. 2 als erfüllt.“
* **§ 16 Abs 8a BB-PG:** „längstens bis zur Vollendung des 27. Lebensjahres.“
* **§ 16 Abs 9 BB-PG:** „Dem Kind eines verstorbenen Beamten, das das 18. Lebensjahr vollendet hat, gebührt auf Antrag ein monatlicher Waisenversorgungsgenuss, wenn es seit der Vollendung des 18. Lebensjahres oder seit dem Ablauf des im Abs. 2 genannten Zeitraumes infolge Krankheit oder Behinderung erwerbsunfähig ist.“
* **§ 16 Abs 10 BB-PG:** „Der Anspruch auf Waisenversorgungsgenuss nach den Abs. 2 und 9 ruht, wenn das Kind a) Einkünfte bezieht, die zur Bestreitung seines angemessenen Lebensunterhaltes ausreichen,“
* **§ 17 Abs 1 BB-PG:** „Der Waisenversorgungsgenuss beträgt a) für jede Halbwaise 9,96 vH, b) für jede Vollwaise 24,9 vH der sich gemäß § 4 ergebenden Ruhegenussberechnungsgrundlage des Beamten.“
* **§ 17 Abs 3 BB-PG:** „Ein Stiefkind ist Vollwaise, wenn beide Elternteile aus der das Stiefverhältnis begründenden Ehe oder eingetragenen Partnerschaft gestorben sind; es ist Halbwaise, wenn nur einer dieser Elternteile gestorben ist.“
* **§ 17 Abs 4 BB-PG:** „so ist auf den monatlichen Waisenversorgungsbezug ein Zwölftel des Betrages anzurechnen, der sich bei Annahme eines jährlichen Ertrages von 4 vH des Abfindungskapitals ergeben würde.“
* **§ 70 Abs 3 BB-PG:** „Der Waisenversorgungsbezug beträgt für die Halbwaise 24% und für die Vollwaise 36% der Gesamtpension nach § 66 Abs. 5,“

## Geltungsbeginn

`anspruch`, `beginn`, `genuss` und `genussParallel` rechnen Tage ab dem 1. Oktober 2021 (`fassungAb`) und geben davor `offen` bzw. `none`: Der rückwirkende Anspruch des § 16
Abs 8b Satz 1 (COVID-19) lief am 30. September 2021 aus. Die übrigen Funktionen sind Bausteine ohne Tag. § 17 in der Fassung von 2020 (`NOR40020688`) hatte dieselben Sätze.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BB-PG §16"` und `§17` (Justiz, Vwgh und Vfgh): keine Rechtssätze.

## Befunde

* **Bei Parallelrechnung gilt ein anderer Satz** (`parallel_doppelt`): Ist die Gesamtpension 83 % der
  Ruhegenussberechnungsgrundlage, erhält eine Halbwaise nach § 70 Abs 3 genau doppelt so viel wie nach § 17 Abs 1 aus
  derselben Berechnungsgrundlage. Der Vergleich nimmt diese Höhe der Gesamtpension an; ihre wirkliche Höhe hängt vom
  Einzelfall ab.

**Lesart:** Die Erfordernisse des § 16 Abs 1 (Anspruch des Beamten auf Ruhegenuss, Stiefkind mit Kinderzulage) gelten auch für die
Ansprüche nach Abs 2, 8a und 9. § 18 Abs 2 Satz 2 und 3 ist nach Abs 13 auch auf Kinder unter 18 angewendet (`beginn`), obwohl für
sie Abs 1 keinen Antrag verlangt.

## Nicht modelliert

* § 16 Abs 6 (Hemmung durch Mutterschutz und Kinderbetreuung), Abs 7 (Vorbereitungszeit), Abs 11 und 12 (Einkünfte), Abs 13
  (§ 13 Abs 5 und § 18 Abs 2 Satz 2 und 3 gerechnet), Abs 14.
* § 31 (Ruhen der Geldleistungen während einer Strafhaft von mehr als einem Monat).
* § 17 Abs 1 letzter Satz (§ 10 Abs 2 bis 4 sinngemäß: 75 % nach Verurteilung), Abs 2 (Wahlkinder, die nur der Beamte
  angenommen hat).
* Ob die Einkünfte zum Lebensunterhalt ausreichen und ob die Ausbildung die Arbeitskraft überwiegend beansprucht: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 70 Abs 3 BB-PG | `parallel_doppelt`, `anrechnung_nie_unter_null`

namespace AustrianLawLean.BBPG.Waisen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm)

/-- Erster Tag, den dieses Modul beantwortet. -/
def fassungAb : Datum := ⟨2021, 10, 1⟩

/-- Sachverhalt für § 16. -/
structure Kind where
  geburt : Datum
  /-- Der Beamte hatte am Sterbetag Anspruch auf Ruhegenuss oder hätte ihn gehabt. -/
  ruhegenussAnspruch : Bool
  stiefkind : Bool
  /-- Am Sterbetag bei der Bemessung der Kinderzulage zu berücksichtigen. -/
  kinderzulage : Bool
  antrag : Bool
  /-- Schul- oder Berufsausbildung, die die Arbeitskraft überwiegend beansprucht (bei Studium samt Abs 3 bis 5). -/
  ausbildung : Wertung
  /-- Anspruch auf Familienbeihilfe nach Abs 8. -/
  familienbeihilfe : Bool
  /-- Freiwilliges Sozial- oder Umweltschutzjahr, Gedenk-, Friedens- oder Sozialdienst im Ausland (Abs 8a). -/
  freiwilligendienst : Bool
  /-- Erwerbsunfähig seit dem 18. Lebensjahr oder dem Ende der Ausbildungszeit (Abs 9). -/
  erwerbsunfaehig : Wertung
  /-- Tag der Rechtskraft einer Verurteilung nach § 13 Abs 5 (nach § 16 Abs 13 sinngemäß: Tod des Beamten vorsätzlich
  herbeigeführt), falls es eine gibt. -/
  toetungsurteil : Option Datum
  /-- Tag, an dem der Anspruch nach § 20 Abs 1 erloschen ist (Verzicht, Ablösung). -/
  erloschenAm : Option Datum

/-- § 16 Abs 1 bis 9: Anspruch auf Waisenversorgungsgenuss am Tag `tag` (ohne Ruhen). Ab dem 18. Geburtstag nur auf
Antrag; Ausbildung, Familienbeihilfe und Freiwilligendienst reichen nur bis zum 27. Geburtstag, Erwerbsunfähigkeit
ohne Altersgrenze. Mit § 16 Abs 13 in Verbindung mit § 13 Abs 5 kein Anspruch ab Rechtskraft des Urteils. `tag` liegt nach
dem Sterbetag (Voraussetzung). Ab dem Erlöschen nach § 20 Abs 1 kein Anspruch. -/
def anspruch (k : Kind) (tag : Datum) : Wertung :=
  if lt tag fassungAb then .offen
  else
    und (ofBool (k.ruhegenussAnspruch && (!k.stiefkind || k.kinderzulage)
        && !(match k.toetungsurteil with | some r => le r tag | none => false)
        && !(match k.erloschenAm with | some r => le r tag | none => false)))
      (if vollendetAmAnfang k.geburt tag 18 = false then .ja
       else und (ofBool k.antrag)
        (oder k.erwerbsunfaehig
          (if vollendetAmAnfang k.geburt tag 27 then .nein
           else oder (ofBool (k.familienbeihilfe || k.freiwilligendienst)) k.ausbildung)))

/-- § 16 Abs 13 mit § 18 Abs 2 Satz 2 und 3: Tag, ab dem die Waisenversorgung gebührt: ab dem Monatsersten nach dem Sterbetag,
wenn der Antrag binnen sechs Monaten kommt, sonst erst ab dem Antrag (`Hinterbliebene.beginn18`). `none` wie dort und für
Sterbetage vor `fassungAb`. -/
def beginn (sterbetag antragstag : Datum) : Option Datum :=
  if lt sterbetag fassungAb then none else Hinterbliebene.beginn18 sterbetag antragstag

/-- Grenze der sechs Monate: Tod am 10. März 2026, Antrag am 10. oder 11. September. -/
theorem waisen_beginn_grenze :
    beginn ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = some ⟨2026, 4, 1⟩ ∧ beginn ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ = some ⟨2026, 10, 1⟩ ∧
    beginn ⟨2021, 9, 30⟩ ⟨2021, 10, 5⟩ = none := by decide +kernel

/-- § 16 Abs 10: Ruht der Anspruch? Nur für Ansprüche ab dem 18. Geburtstag (Abs 2 und 9). `einkuenfte`: reichen zum
angemessenen Lebensunterhalt; `stift`: ein Stift oder Kloster kommt für den Unterhalt auf; `ehegatte`: verheiratet, und
die Einkünfte des Ehegatten reichen; `nurFreiwilligendienst`: der Anspruch besteht allein nach Abs 8a, den Abs 10 nicht
nennt. -/
def ruht (geburt tag : Datum) (nurFreiwilligendienst : Bool) (einkuenfte : Wertung) (stift : Bool) (ehegatte : Wertung) :
    Wertung :=
  und (ofBool (vollendetAmAnfang geburt tag 18 && !nurFreiwilligendienst)) (oder einkuenfte (oder (ofBool stift) ehegatte))

/-- § 16 Abs 3: Wird ein Studienabschnitt ernsthaft und zielstrebig betrieben? `ueberschritten` zählt Semester über der
vorgesehenen Studienzeit dieses Abschnitts, `verlaengerung` die Semester nach Abs 5. Wurde ein früherer Abschnitt in der
Zeit absolviert, kann ein Semester zugerechnet werden (dann `offen`). `covid`: vor der Altersgrenze begonnenes Studium, dessen
Nachweiszeitraum sich nach Abs 8b Satz 2 um ein Semester verlängert. -/
def zielstrebig (ueberschritten verlaengerung : Nat) (covid frueherInZeit : Bool) : Wertung :=
  let v := verlaengerung + (if covid then 1 else 0)
  if ueberschritten ≤ 1 + v then .ja
  else if frueherInZeit && decide (ueberschritten ≤ 2 + v) then .offen
  else .nein

/-- § 16 Abs 3, zweiter Fall: Ausbildung mit vorgesehener Ausbildungszeit statt Studienabschnitten. `ueberschritten` zählt
Ausbildungsjahre über der vorgesehenen Zeit, ohne die nach Abs 6 gehemmten Zeiten. `covid`: vor der Altersgrenze begonnen,
Verlängerung um ein Ausbildungsjahr (Abs 8b Satz 2). `verlaengert`: Es gibt Zeiten nach Abs 5. Dort steht die Verlängerung nur
in Semestern; wie sie auf Ausbildungsjahre wirkt, sagt der Text nicht (dann `offen`). -/
def ausbildungZielstrebig (ueberschritten : Nat) (covid verlaengert : Bool) : Wertung :=
  if ueberschritten ≤ 1 + (if covid then 1 else 0) then .ja
  else if verlaengert then .offen
  else .nein

/-- § 16 Abs 5: Semester Verlängerung für eine Studienbehinderung von `monate` Monaten (je volle drei Monate eines). -/
def verlaengerungSemester (monate : Nat) : Nat := monate / 3

/-- § 16 Abs 4 Satz 2: Leistungsnachweis ab dem zweiten Studienjahr: Teilprüfung einer Diplomprüfung oder eines
Rigorosums, oder Prüfungen im Umfang von acht Semesterwochenstunden oder 16 ECTS-Punkten. -/
def studiennachweis (teilpruefung : Bool) (semesterwochenstunden ects : Nat) : Bool :=
  teilpruefung || decide (8 ≤ semesterwochenstunden) || decide (16 ≤ ects)

/-- § 17 Abs 1: Waisenversorgungsgenuss in Cent aus der Ruhegenussberechnungsgrundlage `bg`, kaufmännisch gerundet
(**Lesart**). `none` vor `fassungAb`. -/
def genuss (stichtag : Datum) (bg : Nat) (vollwaise : Bool) : Option Nat :=
  if lt stichtag fassungAb then none else some (rundeKaufm (bg * (if vollwaise then 2490 else 996)) 10000)

/-- § 70 Abs 3: Bei Parallelrechnung 24 % oder 36 % der Gesamtpension. `none` vor `fassungAb`. -/
def genussParallel (stichtag : Datum) (gesamtpension : Nat) (vollwaise : Bool) : Option Nat :=
  if lt stichtag fassungAb then none else some (rundeKaufm (gesamtpension * (if vollwaise then 36 else 24)) 100)

/-- § 17 Abs 3: Ist ein Stiefkind Vollwaise? Beide Elternteile der Verbindung, die das Stiefverhältnis begründet, sind tot. -/
def stiefkindVollwaise (ersterTot zweiterTot : Bool) : Bool := ersterTot && zweiterTot

/-- § 17 Abs 4: Monatlich anzurechnender Betrag aus einer Kapitalabfindung von `kapital` Cent: ein Zwölftel von 4 %
im Jahr, kaufmännisch gerundet. Er entfällt, wenn das Kapital ohne vorsätzliches Verschulden untergegangen ist. -/
def kapitalAnteil (kapital : Nat) (ohneVerschuldenUntergegangen : Bool) : Nat :=
  if ohneVerschuldenUntergegangen then 0 else rundeKaufm (kapital * 4) 1200

/-- § 17 Abs 4: Bezug eines Wahl- oder Stiefkindes nach Anrechnung der wiederkehrenden Unterhaltsleistungen und des
Kapitalanteils; nie unter null. -/
def nachAnrechnung (bezug unterhalt anteil : Nat) : Nat := bezug - (unterhalt + anteil)

theorem anrechnung_nie_unter_null (b u a : Nat) : nachAnrechnung b u a ≤ b ∧ (b ≤ u + a → nachAnrechnung b u a = 0) := by
  unfold nachAnrechnung; omega

/-- Vergleich § 17 Abs 1 mit § 70 Abs 3 bei einer Gesamtpension von 83 % der Berechnungsgrundlage `10000 · n`: die
Halbwaise erhält nach § 70 das Doppelte. Der Satz gilt für Berechnungsgrundlagen in vollen 100 Euro. -/
theorem parallel_doppelt (n : Nat) :
    genussParallel ⟨2026, 1, 1⟩ (8300 * n) false = (genuss ⟨2026, 1, 1⟩ (10000 * n) false).map (2 * ·) := by
  have h : lt ⟨2026, 1, 1⟩ fassungAb = false := by decide
  unfold genussParallel genuss rundeKaufm
  simp only [h, Bool.false_eq_true, ↓reduceIte, Option.map_some, Option.some.injEq]
  omega

/-- Beispielkind: 2004 geboren, in Ausbildung, mit Antrag. -/
def musterkind : Kind :=
  { geburt := ⟨2004, 3, 1⟩, ruhegenussAnspruch := true, stiefkind := false, kinderzulage := true, antrag := true,
    ausbildung := .ja, familienbeihilfe := false, freiwilligendienst := false, erwerbsunfaehig := .nein, toetungsurteil := none,
    erloschenAm := none }

/-- § 16: Grenzen am 18. und 27. Geburtstag und die einzelnen Wege. -/
theorem waisen_anspruch_beispiele :
    anspruch { musterkind with antrag := false, ausbildung := .nein } ⟨2022, 2, 28⟩ = .ja ∧
    anspruch { musterkind with antrag := false } ⟨2022, 3, 1⟩ = .nein ∧
    anspruch { musterkind with ausbildung := .nein } ⟨2022, 3, 1⟩ = .nein ∧
    anspruch musterkind ⟨2031, 2, 28⟩ = .ja ∧ anspruch musterkind ⟨2031, 3, 1⟩ = .nein ∧
    anspruch { musterkind with erwerbsunfaehig := .ja } ⟨2040, 1, 1⟩ = .ja ∧
    anspruch { musterkind with ausbildung := .nein, familienbeihilfe := true } ⟨2026, 1, 1⟩ = .ja ∧
    anspruch { musterkind with ausbildung := .nein, freiwilligendienst := true } ⟨2026, 1, 1⟩ = .ja ∧
    anspruch { musterkind with ausbildung := .offen } ⟨2026, 1, 1⟩ = .offen ∧
    anspruch { musterkind with stiefkind := true, kinderzulage := false } ⟨2022, 1, 1⟩ = .nein ∧
    anspruch { musterkind with ruhegenussAnspruch := false } ⟨2022, 1, 1⟩ = .nein ∧
    anspruch musterkind ⟨2021, 9, 30⟩ = .offen ∧
    anspruch { musterkind with toetungsurteil := some ⟨2022, 1, 1⟩ } ⟨2022, 1, 1⟩ = .nein ∧
    anspruch { musterkind with toetungsurteil := some ⟨2022, 1, 2⟩ } ⟨2022, 1, 1⟩ = .ja ∧
    anspruch { musterkind with erloschenAm := some ⟨2022, 1, 1⟩ } ⟨2022, 1, 1⟩ = .nein ∧
    anspruch { musterkind with erloschenAm := some ⟨2022, 1, 2⟩ } ⟨2022, 1, 1⟩ = .ja ∧
    ausbildungZielstrebig 1 false false = .ja ∧ ausbildungZielstrebig 2 false false = .nein ∧
    ausbildungZielstrebig 2 true false = .ja ∧ ausbildungZielstrebig 3 true false = .nein ∧
    ausbildungZielstrebig 2 false true = .offen := by decide

/-- § 16 Abs 1: Die Kinderzulage verlangt das Gesetz nur beim Stiefkind. -/
example : anspruch { musterkind with kinderzulage := false } ⟨2022, 1, 1⟩ = .ja := by decide

/-- § 16 Abs 3 bis 5 und 10, § 17: Beispiele an den Grenzen. -/
theorem waisen_studium_genuss_beispiele :
    ruht ⟨2004, 3, 1⟩ ⟨2022, 2, 28⟩ false .ja true .ja = .nein ∧ ruht ⟨2004, 3, 1⟩ ⟨2022, 3, 1⟩ false .nein true .nein = .ja ∧
    ruht ⟨2004, 3, 1⟩ ⟨2026, 1, 1⟩ false .nein false .nein = .nein ∧ ruht ⟨2004, 3, 1⟩ ⟨2026, 1, 1⟩ false .offen false .nein = .offen ∧
    ruht ⟨2004, 3, 1⟩ ⟨2026, 1, 1⟩ true .ja false .nein = .nein ∧
    zielstrebig 1 0 false false = .ja ∧ zielstrebig 2 0 false false = .nein ∧ zielstrebig 2 0 false true = .offen ∧
    zielstrebig 3 0 false true = .nein ∧ zielstrebig 2 (verlaengerungSemester 3) false false = .ja ∧
    zielstrebig 2 0 true false = .ja ∧
    verlaengerungSemester 2 = 0 ∧ studiennachweis false 7 15 = false ∧ studiennachweis false 8 0 = true ∧
    studiennachweis false 0 16 = true ∧ studiennachweis true 0 0 = true ∧
    genuss ⟨2026, 1, 1⟩ 300000 false = some 29880 ∧ genuss ⟨2026, 1, 1⟩ 300000 true = some 74700 ∧
    genuss ⟨2021, 9, 30⟩ 300000 true = none ∧ genussParallel ⟨2026, 1, 1⟩ 249000 false = some 59760 ∧
    genussParallel ⟨2026, 1, 1⟩ 249000 true = some 89640 ∧ stiefkindVollwaise true false = false ∧ stiefkindVollwaise true true = true ∧
    kapitalAnteil 3000000 false = 10000 ∧ kapitalAnteil 3000000 true = 0 ∧ nachAnrechnung 29880 5000 10000 = 14880 := by
  decide

end AustrianLawLean.BBPG.Waisen
