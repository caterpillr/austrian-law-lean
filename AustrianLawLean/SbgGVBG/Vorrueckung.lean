import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Vorrückung, Besoldungsdienstalter, Überstellung (§§ 75 bis 77)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026.

**§ 75 Gem-VBG (LSB40026955, in Kraft seit 1. Jänner 2023).** Abs 2: „Die Vorrückung in die nächsthöhere Erfahrungsstufe erfolgt
jeweils mit dem ersten Tag jenes Monats, der auf den Tag folgt, an dem die oder der Vertragsbedienstete weitere zwei Jahre ihres
oder seines Besoldungsdienstalters vollendet (Vorrückungstermin).“ Satz 2: „Die gemäß § 76 anrechenbaren Vordienstzeiten der neu
anzustellenden Vertragsbediensteten sind dabei zu deren Gunsten so festzulegen, dass sich nach Dienstbeginn stets ein 1. Jänner oder
ein 1. Juli als Zeitpunkt für das Vorrücken“ ergibt (`terminNeuanstellung`). Abs 3: „Wenn Vertragsbedienstete des Entlohnungsschemas VD
zwei Jahre in der höchsten Erfahrungsstufe einer Dienstklasse verbracht haben, rücken sie in die nächsthöhere Dienstklasse auf.“
Abs 4: „Der Zeitraum der Hemmung beginnt mit dem Zeitpunkt des fruchtlosen Ablaufs der Frist und endet mit dem Ablauf jenes
Monats, in welchem die letzte maßgebliche Prüfung erfolgreich absolviert wurde.“ Die Fassung 2016 bis 2022 (LSB40017963) hatte
in Abs 2 nicht den Zusatz über den Ausgangszeitpunkt für die Beförderungen; die Zahlen sind gleich.

**§ 76 Gem-VBG (LSB40022084, in Kraft seit 1. Jänner 2019).** Abs 2: „Einschlägige Berufstätigkeiten, die nicht eine
Universitäts-, Fachhochschul-, Schul-, Lehr- oder sonstige, zumindest einjährige Berufsausbildung voraussetzen, dürfen maximal
mit fünf Jahren angerechnet werden.“ Abs 3: „Als dienstverwandte Zeiten sind Zeiträume zu 55 % anrechenbar“, „Dabei dürfen als
Schulzeiten nur maximal fünf Jahre, als Lehrzeiten nur maximal vier Jahre, als Zeit eines Hochschulstudiums nur maximal fünf
Jahre, als Zeit eines Fachhochschulstudiums nur maximal vier Jahre und als Zeit eines Grundwehr- oder Zivildienstes mit maximal
einem Jahr angerechnet werden.“ Abs 3a: „für jedes Kind bzw jede gepflegte Person maximal sechs Jahre angerechnet werden können.“
Abs 5: „Teilen sie eine anrechenbare Vordienstzeit nicht innerhalb von drei Monaten ab erfolgter Belehrung mit, ist ein späterer
Antrag auf Anrechnung dieser Vordienstzeit unzulässig. Der Nachweis über eine Vordienstzeit ist spätestens bis zum Ablauf eines
Jahres nach dem Tag der Belehrung zu erbringen.“

**§ 77 Gem-VBG (LSB40026956, in Kraft seit 1. Jänner 2023).** Abs 3: „wird die oder der Vertragsbedienstete in jene
Erfahrungsstufe eingereiht, die ein zumindest gleich hohes Monatsentgelt ergibt. Dies gilt nicht, wenn die Überstellung in eine
niedrigere Entlohnungsgruppe auf Antrag der oder des Vertragsbediensteten erfolgt.“ Abs 7: „Eine Überstellung kann zu jedem
Monatsersten erfolgen und darf maximal sechs Monate rückwirkend vereinbart werden.“

**§ 129 Gem-VBG (LSB40017982, in Kraft seit 1. Jänner 2016).** Abs 10: Bei Dienstbeginn vor dem 1. Mai 2009 ist bei Überstellung „aus der Entlohnungsgruppe a in eine
niedrigere Entlohnungsgruppe“ das Besoldungsdienstalter „um vier Jahre zu verbessern“, in die Gruppe a „um vier Jahre zu
vermindern.“

## Geltungsbeginn

§§ 75 bis 77 gelten in der Zählung mit Besoldungsdienstalter seit dem 1. Jänner 2016 (LGBl Nr 117/2015). § 76 Abs 2 bis 4 gelten
in der gerechneten Fassung erst seit dem 1. Jänner 2019 (§ 130); die Fassung 2016 bis 2018 (LSB40017964, dort 60 %) ist nicht
gerechnet, `dienstverwandtHundertstel` und `pflegeHundertstel` geben davor `none`. § 77 Abs 7 gilt seit dem 1. Juli 2021 (LGBl Nr 118/2022, § 130); davor `none`. Wer am
31. Dezember 2015 im Dienststand war, wurde nach § 131 übergeleitet: Die erste Vorrückung nach der Überleitung richtet sich nach
dem alten System (§ 131 Abs 4) und ist nicht modelliert.

## Lesarten

* **Vorrückungstermin (§ 75 Abs 2):** Zwei Jahre Besoldungsdienstalter sind mit Ablauf des Tages vor dem Jahrestag vollendet;
  die Vorrückung folgt am Ersten des nächsten Monats. Wer mit 1. Jänner oder 1. Juli beginnt, rückt so wieder an diesen Tagen vor.
* **Deckel vor oder nach den 55 % (§ 76 Abs 3):** Der Satz „Dabei dürfen als Schulzeiten nur maximal fünf Jahre … angerechnet
  werden“ lässt offen, ob die fünf Jahre den Zeitraum oder die Anrechnung begrenzen. `dienstverwandtHundertstel` rechnet beide
  Lesarten und gibt nur dann eine Zahl, wenn sie übereinstimmen.
* **Höchstmaß in Abs 3a:** Dieselbe Frage wie bei Abs 3; `pflegeHundertstel` gibt nur eine Zahl, wenn beide Lesarten
  übereinstimmen.
* **§ 76 Abs 5:** Die Mitteilungsfrist wird als Frist des Privatrechts gerechnet (`Grundlagen.Fristende`,
  `Regel.zivilrecht`); ob sie bei einem Ende auf einem freien Tag verschoben wird, sagt das Gesetz nicht.
* **§ 77 Abs 7:** „rückwirkend“ zählt vom Tag der Vereinbarung: Wirksam darf höchstens sechs Monate davor sein.

## Rechtsprechung

Zum Norm-Suchwort „Gem-VBG“ fand die Suche am 28. Dezember 2026 weder in der Justiz-Datenbank noch bei VwGH und LVwG einen
Treffer. Eine Wortsuche beim VwGH brachte acht ältere Treffer ohne Salzburger Bezug nach ihren Schlagworten; sie wurden nicht
geprüft.

## Befunde

* Sieben Jahre Hochschulstudium zählen nach der einen Lesart 33 Monate (55 % von 60), nach der anderen 46,2 Monate (55 % von
  84, höchstens 60; `deckel_lesarten_sbg`).
* Eine Überstellung zum Monatsersten darf am selben Tag des Monats sechs Monate später noch vereinbart werden, am Tag danach
  nicht mehr (`ueberstellung_grenze`).

## Nicht modelliert

* Die Entlohnungsschemas und Tabellenbeträge (§§ 61 bis 74), Beförderungen (§§ 79 bis 83), die Vorrückungsbeträge; die Wertung,
  ob eine Tätigkeit einschlägig oder dienstverwandt ist (§ 76 Abs 2 und 3, Eingaben); die Belehrung selbst (§ 76 Abs 1); die
  Aufrundung auf volle Monate (§ 76 Abs 4, „können“); das Verbot der mehrfachen Anrechnung desselben Zeitraums (§ 76 Abs 4) ist
  eine Annahme an die Eingaben; die freie Höherreihung (§ 77 Abs 6); die Überleitung (§ 131).
-/

-- Modultabelle: §§ 75 bis 77 Gem-VBG (Salzburg): Vorrückung, Vordienstzeiten, Überstellung | `deckel_lesarten_sbg`, `ueberstellung_nicht_niedriger`

namespace AustrianLawLean.SbgGVBG.Vorrueckung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- LGBl Nr 117/2015: das neue Besoldungssystem gilt seit dem 1. Jänner 2016. -/
def geltungsbeginn : Datum := ⟨2016, 1, 1⟩

/-- § 77 Abs 7 gilt seit dem 1. Juli 2021. -/
def abs7Beginn : Datum := ⟨2021, 7, 1⟩

/-- Der Erste des Monats, der auf den Monat von `d` folgt. -/
def naechsterMonatserster (d : Datum) : Datum := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1

/-- § 75 Abs 2: der `k`-te Vorrückungstermin. `bdaBeginn` ist der Tag, ab dem das Besoldungsdienstalter gerechnet wird (samt
Vordienstzeiten, ohne Hemmung). `none`, wenn der Termin vor dem 1. Jänner 2016 läge. -/
def vorrueckungstermin (bdaBeginn : Datum) (k : Nat) : Option Datum :=
  let t := naechsterMonatserster (Datum.vortag (Datum.plusJahre bdaBeginn (2 * k)))
  if Datum.lt t geltungsbeginn then none else some t

example : vorrueckungstermin ⟨2026, 1, 1⟩ 1 = some ⟨2028, 1, 1⟩ := by decide +kernel
example : vorrueckungstermin ⟨2026, 7, 1⟩ 2 = some ⟨2030, 7, 1⟩ := by decide +kernel
example : vorrueckungstermin ⟨2026, 3, 1⟩ 1 = some ⟨2028, 3, 1⟩ := by decide +kernel
example : vorrueckungstermin ⟨2026, 3, 15⟩ 1 = some ⟨2028, 4, 1⟩ := by decide +kernel
/-- Schalttag: zwei Jahre ab dem 29. Februar 2024 sind mit Ablauf des 27. Februar 2026 vollendet. -/
example : vorrueckungstermin ⟨2024, 2, 29⟩ 1 = some ⟨2026, 3, 1⟩ := by decide +kernel
example : vorrueckungstermin ⟨2012, 1, 1⟩ 1 = none := by decide +kernel

/-- § 75 Abs 2 Satz 2: Vorrückungstermin bei Neuanstellung: der 1. Jänner oder 1. Juli, der zugunsten der Person (also nicht
später) zum gerechneten Termin liegt. `none`, wenn er nicht nach dem Dienstbeginn läge. -/
def terminNeuanstellung (dienstbeginn termin : Datum) : Option Datum :=
  let t : Datum := if 7 ≤ termin.monat then ⟨termin.jahr, 7, 1⟩ else ⟨termin.jahr, 1, 1⟩
  if Datum.lt dienstbeginn t then some t else none

example : terminNeuanstellung ⟨2027, 3, 1⟩ ⟨2028, 4, 1⟩ = some ⟨2028, 1, 1⟩ := by decide +kernel
example : terminNeuanstellung ⟨2027, 3, 1⟩ ⟨2028, 7, 1⟩ = some ⟨2028, 7, 1⟩ := by decide +kernel
example : terminNeuanstellung ⟨2027, 3, 1⟩ ⟨2028, 12, 1⟩ = some ⟨2028, 7, 1⟩ := by decide +kernel
example : terminNeuanstellung ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = none := by decide +kernel

/-- Entlohnungsgruppen des Schemas VD, die § 75 Abs 3 nennt. -/
inductive Gruppe where
  | a | b | c | d | fh | w2 | w3
  deriving DecidableEq, Repr

/-- § 75 Abs 3 Z 1 bis 4: niedrigste und höchste durch Vorrückung erreichbare Dienstklasse (II bis VI). -/
def dienstklassen : Gruppe → Nat × Nat
  | .d | .w3 => (2, 3)
  | .c | .w2 => (2, 4)
  | .b => (3, 5)
  | .a | .fh => (4, 6)

/-- § 75 Abs 3: Folgt nach zwei Jahren in der höchsten Erfahrungsstufe der Dienstklasse `klasse` eine höhere Dienstklasse?
`some` mit der neuen Klasse, sonst `none` (auch wenn die zwei Jahre noch nicht vorliegen). -/
def aufstieg (g : Gruppe) (klasse : Nat) (monateInHoechsterStufe : Nat) : Option Nat :=
  if 24 ≤ monateInHoechsterStufe ∧ (dienstklassen g).1 ≤ klasse ∧ klasse < (dienstklassen g).2 then some (klasse + 1) else none

example : aufstieg .d 2 24 = some 3 := by decide
example : aufstieg .d 3 60 = none := by decide
example : aufstieg .c 3 23 = none := by decide
example : aufstieg .a 5 24 = some 6 := by decide
example : aufstieg .b 2 24 = none := by decide

/-- § 75 Abs 3 letzter Satz: Entgelt in der neuen Dienstklasse. `stufen` sind die Entgelte der für die Gruppe vorgesehenen
Erfahrungsstufen, aufsteigend; ist das der niedrigsten nicht höher als das bisherige, gilt das nächsthöhere. `none`, wenn keine
Stufe höher ist (der Text regelt das nicht). -/
def entgeltNachAufstieg (bisher : Nat) (stufen : List Nat) : Option Nat := stufen.find? (fun s => bisher < s)

example : entgeltNachAufstieg 250000 [260000, 270000] = some 260000 := by decide
example : entgeltNachAufstieg 260000 [260000, 270000] = some 270000 := by decide
example : entgeltNachAufstieg 265000 [260000, 270000] = some 270000 := by decide
example : entgeltNachAufstieg 270000 [260000, 270000] = none := by decide

/-- § 75 Abs 4: Monat, mit dessen Ablauf die Hemmung endet, wenn die letzte Prüfung an `bestanden` erfolgreich war; der erste Tag
ohne Hemmung. `fristablauf` ist der Tag, an dem die Prüfungsfrist fruchtlos ablief. `none`, wenn die Prüfung in der Frist
bestanden wurde (keine Hemmung). -/
def hemmungBis (fristablauf bestanden : Datum) : Option Datum :=
  if Datum.le bestanden fristablauf then none else some (naechsterMonatserster bestanden)

example : hemmungBis ⟨2026, 6, 30⟩ ⟨2026, 9, 10⟩ = some ⟨2026, 10, 1⟩ := by decide +kernel
example : hemmungBis ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = none := by decide +kernel
example : hemmungBis ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = some ⟨2026, 8, 1⟩ := by decide +kernel
/-- Auch die Prüfung am Monatsletzten: die Hemmung endet mit diesem Monat. -/
example : hemmungBis ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = some ⟨2027, 1, 1⟩ := by decide +kernel

/-- § 76 Abs 2: anrechenbare Monate einschlägiger Berufstätigkeit (zu 100 %). `ausbildungNoetig`: Die Tätigkeit setzt eine
Ausbildung der genannten Art voraus. -/
def einschlaegigMonate (monate : Nat) (ausbildungNoetig : Bool) : Nat :=
  if ausbildungNoetig then monate else min monate 60

example : einschlaegigMonate 120 true = 120 := by decide
example : einschlaegigMonate 120 false = 60 := by decide
example : einschlaegigMonate 59 false = 59 := by decide

/-- Arten dienstverwandter Zeiten mit eigenem Höchstmaß (§ 76 Abs 3) oder ohne. -/
inductive Zeitart where
  | schule | lehre | hochschule | fachhochschule | wehrOderZivildienst | sonstige
  deriving DecidableEq, Repr

/-- § 76 Abs 3: Höchstmaß in Monaten; `none` ohne eigenes Höchstmaß. -/
def hoechstmass : Zeitart → Option Nat
  | .schule => some 60
  | .lehre => some 48
  | .hochschule => some 60
  | .fachhochschule => some 48
  | .wehrOderZivildienst => some 12
  | .sonstige => none

/-- § 76 Abs 3: Anrechnung in Hundertstelmonaten, Lesart A: Das Höchstmaß begrenzt den Zeitraum, davon 55 %. -/
def anrechnungZeitraumDeckel (art : Zeitart) (monate : Nat) : Nat :=
  55 * (match hoechstmass art with | some h => min monate h | none => monate)

/-- § 76 Abs 3: Lesart B: Das Höchstmaß begrenzt die Anrechnung (nach den 55 %). -/
def anrechnungErgebnisDeckel (art : Zeitart) (monate : Nat) : Nat :=
  match hoechstmass art with | some h => min (55 * monate) (100 * h) | none => 55 * monate

/-- Beginn der gerechneten Fassung von § 76 Abs 2 bis 4. -/
def fassung76 : Datum := ⟨2019, 1, 1⟩

/-- § 76 Abs 3: anrechenbare Hundertstelmonate, wenn beide Lesarten übereinstimmen, sonst `none` (offen). Auch `none` vor 2019.
`monate` sind nur Monate nach der Vollendung der allgemeinen Schulpflicht, die als dienstverwandt festgestellt sind (Annahme
an die Eingabe). -/
def dienstverwandtHundertstel (stichtag : Datum) (art : Zeitart) (monate : Nat) : Option Nat :=
  if Datum.lt stichtag fassung76 then none
  else if anrechnungZeitraumDeckel art monate = anrechnungErgebnisDeckel art monate then
    some (anrechnungZeitraumDeckel art monate) else none

example : dienstverwandtHundertstel ⟨2027, 1, 1⟩ .hochschule 60 = some 3300 := by decide +kernel
example : dienstverwandtHundertstel ⟨2027, 1, 1⟩ .hochschule 61 = none := by decide +kernel
example : dienstverwandtHundertstel ⟨2027, 1, 1⟩ .sonstige 200 = some 11000 := by decide +kernel
example : dienstverwandtHundertstel ⟨2019, 1, 1⟩ .wehrOderZivildienst 9 = some 495 := by decide +kernel
example : dienstverwandtHundertstel ⟨2018, 12, 31⟩ .wehrOderZivildienst 9 = none := by decide +kernel

/-- Befund: Bei sieben Jahren Hochschulstudium liegen die beiden Lesarten um 13,2 Monate auseinander. -/
theorem deckel_lesarten_sbg :
    anrechnungZeitraumDeckel .hochschule 84 = 3300 ∧ anrechnungErgebnisDeckel .hochschule 84 = 4620 := by decide

/-- Die Lesart A rechnet nie mehr an als die Lesart B, für jede Art und Dauer. -/
theorem zeitraumDeckel_le_ergebnisDeckel (art : Zeitart) (monate : Nat) :
    anrechnungZeitraumDeckel art monate ≤ anrechnungErgebnisDeckel art monate := by
  unfold anrechnungZeitraumDeckel anrechnungErgebnisDeckel
  have h (m c : Nat) (hc : 55 * c ≤ 100 * c) : 55 * min m c ≤ min (55 * m) (100 * c) :=
    Nat.le_min.mpr ⟨Nat.mul_le_mul_left 55 (Nat.min_le_left _ _),
      Nat.le_trans (Nat.mul_le_mul_left 55 (Nat.min_le_right _ _)) hc⟩
  cases art <;> first | exact h _ _ (by decide) | exact Nat.le_refl _

example : anrechnungZeitraumDeckel .lehre 100 ≤ anrechnungErgebnisDeckel .lehre 100 :=
  zeitraumDeckel_le_ergebnisDeckel .lehre 100

/-- § 76 Abs 3a: Kinderbetreuungs- und Pflegezeiten einer Person (eines Kindes) als dienstverwandte Zeit, in Hundertstelmonaten:
55 % nach Abs 3, höchstens sechs Jahre. `monate` sind nur Monate, die nicht schon für eine andere Person oder nach Abs 2 oder 3
angerechnet werden (§ 76 Abs 4). `none` vor 2019 und wo die beiden Lesarten des Höchstmaßes (Zeitraum oder Anrechnung)
verschieden ausgehen. -/
def pflegeHundertstel (stichtag : Datum) (monate : Nat) : Option Nat :=
  if Datum.lt stichtag fassung76 then none
  else if 55 * min monate 72 = min (55 * monate) 7200 then some (55 * min monate 72) else none

example : pflegeHundertstel ⟨2027, 1, 1⟩ 72 = some 3960 := by decide +kernel
example : pflegeHundertstel ⟨2027, 1, 1⟩ 73 = none := by decide +kernel
example : pflegeHundertstel ⟨2018, 12, 31⟩ 12 = none := by decide +kernel

/-- § 76 Abs 5 Satz 2: Wurde die Zeit binnen drei Monaten ab der Belehrung mitgeteilt? `none` vor dem 1. Jänner 2016. -/
def mitteilungRechtzeitig (belehrung mitteilung : Datum) : Option Wertung :=
  if Datum.lt belehrung geltungsbeginn then none
  else some ((Regel.zivilrecht.ende (argKalender .offen) (Datum.plusMonate belehrung 3).toTag).rechtzeitig mitteilung.toTag)

example : mitteilungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = some .ja := by decide +kernel
example : mitteilungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = some .nein := by decide +kernel
/-- Der 16. Mai 2026 ist ein Samstag: Das Fristende rückt nach dem Europäischen Fristenübereinkommen auf Montag, den 18. Mai. -/
example : mitteilungRechtzeitig ⟨2026, 2, 16⟩ ⟨2026, 5, 18⟩ = some .ja := by decide +kernel
example : mitteilungRechtzeitig ⟨2026, 2, 16⟩ ⟨2026, 5, 19⟩ = some .nein := by decide +kernel
example : mitteilungRechtzeitig ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ = none := by decide +kernel

/-- § 76 Abs 5 Satz 3 und 4: Nachweis bis zum Ablauf eines Jahres nach der Belehrung. -/
def nachweisRechtzeitig (belehrung nachweis : Datum) : Option Wertung :=
  if Datum.lt belehrung geltungsbeginn then none
  else some ((Regel.zivilrecht.ende (argKalender .offen) (Datum.plusJahre belehrung 1).toTag).rechtzeitig nachweis.toTag)

/-- Der 15. März 2027 ist ein Montag. -/
example : nachweisRechtzeitig ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ = some .ja := by decide +kernel
example : nachweisRechtzeitig ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel
example : nachweisRechtzeitig ⟨2015, 12, 31⟩ ⟨2016, 1, 1⟩ = none := by decide +kernel

/-- § 76 Abs 5: Sind Mitteilungs- und Nachweisfrist gewahrt? Ob die Zeit nach Abs 2, 3 oder 3a überhaupt anrechenbar ist, sagt
das Ergebnis nicht. -/
def vordienstzeitFristenGewahrt (belehrung mitteilung nachweis : Datum) : Option Wertung :=
  match mitteilungRechtzeitig belehrung mitteilung, nachweisRechtzeitig belehrung nachweis with
  | some m, some n => some (Wertung.und m n)
  | _, _ => none

example : vordienstzeitFristenGewahrt ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : vordienstzeitFristenGewahrt ⟨2026, 1, 15⟩ ⟨2026, 5, 1⟩ ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : vordienstzeitFristenGewahrt ⟨2015, 1, 15⟩ ⟨2015, 2, 1⟩ ⟨2015, 3, 1⟩ = none := by decide +kernel

/-- § 77 Abs 3 und 4: Erfahrungsstufe (ihr Entgelt) nach einer Überstellung im Schema VD oder aus HD und KD in VD. `regulaer` ist
das Entgelt der Stufe, die sich aus dem Besoldungsdienstalter ergibt (Abs 2), `stufen` die Entgelte der neuen Gruppe,
aufsteigend. `antragNachUnten`: Überstellung in eine niedrigere Gruppe auf Antrag. -/
def entgeltNachUeberstellung (bisher regulaer : Nat) (stufen : List Nat) (antragNachUnten : Bool) : Option Nat :=
  if regulaer < bisher ∧ antragNachUnten = false then stufen.find? (fun s => bisher ≤ s) else some regulaer

example : entgeltNachUeberstellung 270000 260000 [250000, 260000, 270000, 280000] false = some 270000 := by decide
example : entgeltNachUeberstellung 270000 260000 [250000, 260000] true = some 260000 := by decide
example : entgeltNachUeberstellung 270000 260000 [250000, 260000] false = none := by decide
example : entgeltNachUeberstellung 250000 260000 [250000, 260000] false = some 260000 := by decide

/-- Ein Fall ohne Antrag: Wird eine Stufe gefunden, ist ihr Entgelt nicht niedriger als das bisherige. -/
theorem ueberstellung_nicht_niedriger (bisher regulaer e : Nat) (stufen : List Nat)
    (h : entgeltNachUeberstellung bisher regulaer stufen false = some e) : bisher ≤ e := by
  unfold entgeltNachUeberstellung at h
  split at h
  · have := List.find?_some h
    simpa using this
  · rename_i hn
    simp only [Option.some.injEq] at h
    subst h
    simp only [and_true] at hn
    omega

example : (260000 : Nat) ≤ 270000 :=
  ueberstellung_nicht_niedriger 260000 250000 270000 [270000] (by decide)

/-- § 77 Abs 7: Darf die Überstellung mit Wirkung `wirksam` am `vereinbart` vereinbart werden? Zum Monatsersten und höchstens sechs
Monate rückwirkend. `none` vor dem 1. Juli 2021. -/
def ueberstellungZulaessig (wirksam vereinbart : Datum) : Option Bool :=
  if Datum.lt vereinbart abs7Beginn then none
  else some (wirksam.tag == 1 && Datum.le vereinbart (Datum.plusMonate wirksam 6))

theorem ueberstellung_grenze :
    ueberstellungZulaessig ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = some true ∧
    ueberstellungZulaessig ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩ = some false := by decide +kernel

example : ueberstellungZulaessig ⟨2026, 9, 15⟩ ⟨2026, 8, 1⟩ = some false := by decide +kernel
example : ueberstellungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 8, 1⟩ = some true := by decide +kernel
example : ueberstellungZulaessig ⟨2020, 1, 1⟩ ⟨2020, 2, 1⟩ = none := by decide +kernel

/-- § 129 Abs 10: Änderung des Besoldungsdienstalters in Monaten bei Überstellung zwischen Gruppe a und niedrigeren Gruppen für
Dienstverhältnisse mit Beginn vor dem 1. Mai 2009. `vonA`: aus a in eine niedrigere Gruppe, `nachA`: in die Gruppe a. -/
def bdaAenderungMonate (beginn : Datum) (vonA nachA : Bool) : Int :=
  if Datum.lt beginn ⟨2009, 5, 1⟩ then (if vonA then 48 else 0) - (if nachA then 48 else 0) else 0

example : bdaAenderungMonate ⟨2009, 4, 30⟩ true false = 48 := by decide +kernel
example : bdaAenderungMonate ⟨2009, 4, 30⟩ false true = -48 := by decide +kernel
example : bdaAenderungMonate ⟨2009, 5, 1⟩ true false = 0 := by decide +kernel

end AustrianLawLean.SbgGVBG.Vorrueckung
