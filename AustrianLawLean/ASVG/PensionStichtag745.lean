import AustrianLawLean.APG.Pension
import AustrianLawLean.APG.Pensionskonto
import AustrianLawLean.ASVG.Kinderzuschuss262
import AustrianLawLean.Grundlagen.Datum

/-!
# ASVG: Übergangsregeln für Pensionen, die noch rechnen (§§ 726, 736, 745 ASVG)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 717a (`NOR40209620`), § 726 (`NOR40216123`), § 727 (`NOR40264380`), § 728 (`NOR40264382`), § 736 (`NOR40253582`), § 739 (`NOR40225016`), § 744 (`NOR40229986`), § 745 (`NOR40228025`), § 759 (`NOR40239417`), § 759a (`NOR40241554`), § 762 (`NOR40242768`).
Vorfassungen: § 236 (`NOR40218686`, Stand 31. Dezember 2021, historisch).

Zitate:
* **§ 236 Abs 4b Satz 1 ASVG** (Stand 31. Dezember 2021): „Hat die versicherte Person mindestens 540 Beitragsmonate der Pflichtversicherung auf Grund einer Erwerbstätigkeit erworben, so ist eine Verminderung der Leistung nach diesem Bundesgesetz sowie nach dem APG unzulässig“
* **§ 236 Abs 4b Satz 2 ASVG** (Stand 31. Dezember 2021): „Als Beitragsmonate auf Grund einer Erwerbstätigkeit gelten auch bis zu 60 Versicherungsmonate für Zeiten der Kindererziehung“
* **§ 745 Abs 3 ASVG:** „§ 108h Abs. 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 28/2021 ist nur auf Leistungen anzuwenden, deren Stichtag (§ 223 Abs. 2) nach dem 31. Dezember 2020 liegt.“
* **§ 745 Abs 4 ASVG:** „Auf Personen, die die Anspruchsvoraussetzungen nach § 236 Abs. 4b in der am 31. Dezember 2021 geltenden Fassung spätestens am 31. Dezember 2021 erfüllen, ist die genannte Bestimmung weiterhin anzuwenden; die §§ 262a und 286a sind dabei nicht anzuwenden.“
* **§ 745 Abs 5 ASVG:** „Die §§ 262a und 286a in der Fassung des Bundesgesetzes BGBl. I Nr. 28/2021 sind auf Pensionen anzuwenden, deren Stichtag nach dem 31. Dezember 2021 liegt.“
* **§ 736 Abs 10 Satz 1 ASVG:** „Die Rahmenfrist von 240 Kalendermonaten nach § 607 Abs. 14 dieses Bundesgesetzes und nach § 4 Abs. 3 Z 1 APG verlängert sich um die Monate der Kurzarbeit wegen der COVID19Pandemie, wenn diese Monate keine Schwerarbeitsmonate sind.“
* **§ 726 Abs 3 ASVG:** „Pensionsbeziehern, die Anspruch auf eine Leistung nach § 293 Abs. 1 lit. a sublit. cc bis zum 31. Dezember 2019 gehabt haben oder hätten, gebührt der Bonus nach § 299a in der Höhe, die sich aus § 293 Abs. 1 lit. a sublit. cc ergibt, wenn dies günstiger ist und spätestens im Jahr 2020 beantragt wird.“

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (OGH, Justiz, Rechtssätze): ‚ASVG §726‘ (1 Treffer), ‚ASVG §736‘ und ‚ASVG §745‘ (je 0), Suchworte ‚540 Beitragsmonate‘ und ‚Schwerarbeit UND Kurzarbeit‘ (je 0). Entscheidungstexte zu 10ObS83/21k (auszugsweise), 10ObS118/21g und 10ObS35/23d gelesen.
VwGH und VfGH nicht abgefragt.

* **OGH 10ObS118/21g** (16. 11. 2021, `ECLI:AT:OGH0002:2021:010OBS00118.21G.1116.000`), Rz 19 und 21: Die Abschlagsfreiheit des
  § 236 Abs 4b gilt bei allen Pensionsarten (auch Schwerarbeit, Sonderruhegeld, geminderte Arbeitsfähigkeit) und nur für Pensionen
  mit Stichtag ab 1. Jänner 2020.
* **OGH 10ObS35/23d** (25. 4. 2023, `ECLI:AT:OGH0002:2023:010OBS00035.23D.0425.000`, Zurückweisung der außerordentlichen
  Revision): 537 Beitragsmonate aus Erwerbstätigkeit und acht Monate Ersatzzeit für den Präsenzdienst reichen nicht; der Beschluss
  verweist auf 10ObS175/21i (zur gleichartigen Regel des GSVG) und 10ObS24/22k (beide nicht gelesen). Ersatzzeiten für den
  Zivildienst stehen in denselben Ziffern (§ 227 Abs 1 Z 7 und 8 ASVG); die Gleichbehandlung ist aus dem Wortlaut von § 236 Abs 4b
  („auf Grund einer Erwerbstätigkeit“) erschlossen, der Beschluss spricht nur vom Präsenzdienst.

* **OGH RS0133765** (10ObS83/21k; `ECLI:AT:OGH0002:2021:RS0133765`): »Nach dem Übergangsrecht (§ 726 Abs 3 ASVG) kann einem Versicherten aufgrund eines Günstigkeitsvergleichs ein die Ausgleichszulage ergänzender Ausgleichszulagenbonus oder ein eine geringe Pensionsleistung verbessernder Pensionsbonus zustehen, selbst wenn die Berechnung nach § 299a ASVG keinen Bonusanspruch ergäbe.« Die Entscheidung liest § 726 Abs 3 nicht als Weitergeltung des alten Richtsatzes, sondern als Parallelrechnung; für den Vergleich 2020 hat sie den alten Richtsatz mit dem Faktor 1,036 aufgewertet (1.235,47 € gegen Pension samt Kinderzuschuss 1.200,35 €, Unterschied 35,12 €). Das Modell verlangt die Alt-Höhe als Eingabe.

## Spannungen

**Wortlaut:**
* § 745 Abs 4 nennt „Anspruchsvoraussetzungen nach § 236 Abs. 4b“. Der Absatz selbst verlangt nur die 540 Monate. Ob mit den
  Voraussetzungen mehr gemeint ist, etwa auch das Antrittsalter bis Ende 2021, sagt der Text nicht. Das Modell folgt der ersten
  Lesart; Gegenlesart: Auch das Alter muss bis 31. Dezember 2021 erreicht sein, dann wäre bei späterem Antritt nichts verschont.
* „dabei nicht anzuwenden“ (§§ 262a und 286a): Das Modell schließt den Frühstarterbonus für jeden aus, der die 540 Monate hat.
  Gegenlesart: „dabei“ meint nur Fälle, in denen § 236 Abs 4b tatsächlich etwas bewirkt; wer ohnehin keinen Abschlag hätte (etwa
  bei Antritt zum Regelpensionsalter), behielte den Bonus. Materialien zu BGBl. I Nr. 28/2021 nicht gelesen.

## Befunde

* Nach dem Wortlaut bleibt, wer die 540 Monate bis Ende 2021 hatte, auch bei späterem Stichtag ohne Abschlag und erhält keinen
  Frühstarterbonus (`asvg_verschont_ohne_bonus`); beide Folgen sind Lesarten, siehe Spannungen.
* Zählt ein Kurzarbeitsmonat ohne Schwerarbeit nicht mit, können ältere Schwerarbeitsmonate in die Rahmenfrist rücken (`asvg_kurzarbeit_rettet_schwerarbeit`).

## Annahmen

* Die Monatszahlen nach § 236 Abs 4b sind die bis zum Stichtag, höchstens bis zum 31. Dezember 2021 erworbenen; Kindererziehungsmonate sind nur solche, die sich nicht mit Erwerbsmonaten decken. Ersatz- und Teilversicherungszeiten für Präsenz- und
  Zivildienst sind weder Erwerbs- noch Kindererziehungsmonate (10ObS35/23d für den Präsenzdienst).
* Die Lesart, dass „Anspruchsvoraussetzungen“ in § 745 Abs 4 allein die 540 Monate sind, folgt dem Wortlaut von § 236 Abs 4b.
* Die Monatsliste nach § 736 Abs 10 läuft vom Monat vor dem Stichtag rückwärts.

## Nicht modelliert

Die Pensionsanpassungen 2019 bis 2022 und die Einmalzahlung 2022 sind in den laufenden Beträgen enthalten oder ausgezahlt.

## Stellen

@nicht-modelliert 10008147/p726/abs1: Inkrafttreten mit 1. Jänner 2020.
@nicht-modelliert 10008147/p726/abs2: Außerkrafttreten des Richtsatzes für Langzeitversicherte mit Ende 2019; wirkt nur noch über Abs 3.
@nicht-modelliert 10008147/p726/abs4: Evaluierungsauftrag an die Ministerin, bis 2021 zu erfüllen.
@nicht-modelliert 10008147/p727/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p727/abs1/z1: Inkrafttreten mit 1. Jänner 2020, als Beginn in `verschonung` berücksichtigt.
@nicht-modelliert 10008147/p727/abs1/z2: Rückwirkendes Inkrafttreten (1. September 2019) des § 689 Abs 9: keine Säumniszuschläge für bestimmte Meldeverstöße 2019 und 2020.
@nicht-modelliert 10008147/p727/abs2: Richtsatz des Jahres 2020 mit Faktor 1,036; für 2020 abgeschlossen.
@nicht-modelliert 10008147/p736/abs9: Ausnahme vom Wegfall der Alterspension auch für 2022 (§ 32 APG), befristet bis 2023.
@nicht-modelliert 10008147/p736/abs10/satz2: Anmerkung des RIS zu einer nicht durchführbaren Novellenanweisung.
@nicht-modelliert 10008147/p736/abs10/satz3: Anmerkung des RIS, kein Normtext.
@nicht-modelliert 10008147/p745/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p745/abs1/z1: Inkrafttreten des § 736 Abs 10 mit 2021.
@nicht-modelliert 10008147/p745/abs1/z2: Inkrafttreten der §§ 108h Abs 1a, 262a, 286a mit 2022; in den Stichtagsregeln der Abs 3 und 5 abgebildet.
@nicht-modelliert 10008147/p745/abs1/z3: Rückwirkendes Inkrafttreten einer befristeten COVID-19-Freistellungsregel.
@nicht-modelliert 10008147/p745/abs1/z4: Rückwirkendes Inkrafttreten eines inzwischen aufgehobenen Absatzes von § 733.
@nicht-modelliert 10008147/p745/abs2: Außerkrafttreten des § 236 Abs 4b mit Ende 2021; in `verschonung` berücksichtigt.
@nicht-modelliert 10008147/p717a/abs1-5: Pensionsanpassung 2019 samt Richtsätzen; das Jahr ist vorbei, die Erhöhung steckt in den heutigen Beträgen.
@nicht-modelliert 10008147/p728/abs1-7: Pensionsanpassung 2020 samt Richtsätzen; das Jahr ist vorbei, die Erhöhung steckt in den heutigen Beträgen.
@nicht-modelliert 10008147/p744/abs1-7: Pensionsanpassung 2021 samt Richtsätzen und Bonusbeträgen; das Jahr ist vorbei.
@nicht-modelliert 10008147/p759/abs1-7: Pensionsanpassung 2022 samt Richtsätzen und Meldung; das Jahr ist vorbei.
@nicht-modelliert 10008147/p759a/abs1-3: Einmalzahlung von 150 € im Jahr 2022, ausgezahlt.
@nicht-modelliert 10008147/p739/abs1: Rückwirkendes Inkrafttreten mit 2020.
@nicht-modelliert 10008147/p739/abs2: Rückwirkende Ausgleichszulage nur bei Antrag im Jahr 2020; das Antragsfenster ist zu.
@nicht-modelliert 10008147/p762/abs1: Rückwirkendes Inkrafttreten mit 2022.
@nicht-modelliert 10008147/p762/abs2: Rückwirkende Ausgleichszulage nur bei Antrag im Jahr 2022; das Antragsfenster ist zu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 726, 736, 745 ASVG, OGH RS0133765 | `asvg_verschont_ohne_bonus`, `asvg_kurzarbeit_rettet_schwerarbeit`, `asvg_bonus726_guenstiger`

namespace AustrianLawLean.ASVG.PensionStichtag745

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 745 Abs 4: die alte Abschlagsfreiheit -/

/-- Wie § 236 Abs 4b auf eine Pension mit diesem Stichtag wirkt. -/
inductive Verschonung where
  /-- Kein Abschlag (§ 236 Abs 4b, fortgeltend nach § 745 Abs 4). -/
  | frei
  /-- Die Regel greift nicht; es gilt der gewöhnliche Abschlag. -/
  | keine
  /-- § 236 Abs 4b galt am Stichtag noch nicht (§ 727 Abs 1 Z 1: ab 2020). -/
  | nochNichtInKraft
  deriving DecidableEq, Repr

/-- § 745 Abs 4 und § 236 Abs 4b (Stand 2021): 540 Beitragsmonate aus Erwerbstätigkeit, bis zu 60 Monate Kindererziehung
    mitgezählt. `erwerb` und `kindererziehung` sind die bis zum Stichtag, höchstens bis 31. Dezember 2021 erworbenen Monate.
    Präsenz- und Zivildienst zählen nicht (10ObS35/23d) und gehören in keine der beiden Zahlen.
    @key 10008147/p745/abs4 -/
def verschonung (stichtag : Datum) (erwerb kindererziehung : Nat) : Verschonung :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then .nochNichtInKraft
  else if 540 ≤ erwerb + min kindererziehung 60 then .frei else .keine

/-- Pension nach dem Abschlag für `m` Monate früheren Antritts (§ 5 Abs 2 APG, `APG.Pensionskonto.mitAbschlag`); bei Verschonung ohne
    Abschlag. Galt § 236 Abs 4b noch nicht, ist diese Regel kein Maßstab (`none`). -/
def pensionNach (v : Verschonung) (art : APG.Pensionskonto.Abschlagsart) (m p : Nat) : Option Nat :=
  match v with
  | .frei => some p
  | .keine => some (APG.Pensionskonto.mitAbschlag art m p)
  | .nochNichtInKraft => none

/-- § 745 Abs 4 und 5 mit §§ 262a, 286a: Frühstarterbonus je Monat in Cent. Stichtag bis 2021: die Paragraphen sind nicht
    anwendbar; Verschonte nach § 236 Abs 4b: nicht anwendbar; sonst `Kinderzuschuss262.fruehstarterbonus`.
    @key 10008147/p745/abs5 -/
def bonus262a (stichtag : Datum) (v : Verschonung) (jahr beitragsmonate vorZwanzig : Nat) (genannteLeistung : Bool) :
    Option Nat :=
  if Datum.le stichtag ⟨2021, 12, 31⟩ then some 0
  else if v = .frei then some 0
  else Kinderzuschuss262.fruehstarterbonus jahr beitragsmonate vorZwanzig genannteLeistung

/-- § 745 Abs 3: Die Staffelung der ersten Anpassung (§ 108h Abs 1a) gilt nur für Stichtage nach dem 31. Dezember 2020.
    @key 10008147/p745/abs3 -/
def ersteAnpassungGestaffelt (stichtag : Datum) : Bool := Datum.lt ⟨2020, 12, 31⟩ stichtag

theorem asvg_verschonung_grenzen :
    verschonung ⟨2026, 3, 1⟩ 540 0 = .frei ∧ verschonung ⟨2026, 3, 1⟩ 539 0 = .keine ∧
    verschonung ⟨2026, 3, 1⟩ 480 60 = .frei ∧ verschonung ⟨2026, 3, 1⟩ 479 100 = .keine ∧
    verschonung ⟨2020, 1, 1⟩ 540 0 = .frei ∧ verschonung ⟨2019, 12, 31⟩ 540 0 = .nochNichtInKraft := by decide

/-- 10ObS35/23d: 537 Erwerbsmonate und 8 Monate Präsenzdienst reichen nicht, denn der Präsenzdienst geht in keine der beiden
    Zahlen ein; als Erwerbsmonate gezählt (537 + 8) wäre die Schwelle überschritten. -/
theorem asvg_praesenzdienst_zaehlt_nicht :
    verschonung ⟨2021, 12, 1⟩ 537 0 = .keine ∧ verschonung ⟨2021, 12, 1⟩ (537 + 8) 0 = .frei := by decide

theorem asvg_pensionNach_varianten :
    pensionNach .frei .korridor 24 100000 = some 100000 ∧ pensionNach .keine .korridor 24 100000 = some 89800 ∧
    pensionNach .nochNichtInKraft .korridor 24 100000 = none := by decide

/-- Stichtag 2027 mit 540 Monaten bis Ende 2021: kein Abschlag, aber auch kein Frühstarterbonus. Mit 539 Monaten gibt es den
    Bonus. -/
theorem asvg_verschont_ohne_bonus :
    bonus262a ⟨2027, 1, 1⟩ (verschonung ⟨2027, 1, 1⟩ 540 0) 2027 540 60 true = some 0 ∧
    bonus262a ⟨2027, 1, 1⟩ (verschonung ⟨2027, 1, 1⟩ 539 0) 2027 539 60 true = some 7680 ∧
    bonus262a ⟨2022, 1, 1⟩ .keine 2027 539 60 true = some 7680 ∧ bonus262a ⟨2021, 12, 31⟩ .keine 2027 539 60 true = some 0 ∧
    bonus262a ⟨2027, 1, 1⟩ .keine 2028 539 60 true = none := by decide

theorem asvg_ersteAnpassung_grenze :
    ersteAnpassungGestaffelt ⟨2020, 12, 31⟩ = false ∧ ersteAnpassungGestaffelt ⟨2021, 1, 1⟩ = true := by decide

/-! ## § 736 Abs 10: Rahmenfrist der Schwerarbeit -/

/-- Ein Kalendermonat vor dem Stichtag. -/
structure Monat where
  /-- Schwerarbeitsmonat. -/
  schwer : Bool
  /-- Monat der Kurzarbeit wegen der COVID-19-Pandemie. -/
  kurzarbeit : Bool
  deriving DecidableEq, Repr

/-- Schwerarbeitsmonate unter den nächsten `rest` zählenden Monaten. Kurzarbeit ohne Schwerarbeit zählt nicht und
    verbraucht nichts von der Frist. -/
def zaehle : Nat → List Monat → Nat
  | _, [] => 0
  | rest, m :: ms =>
    if m.kurzarbeit && !m.schwer then zaehle rest ms
    else match rest with
      | 0 => 0
      | r + 1 => (if m.schwer then 1 else 0) + zaehle r ms

/-- § 736 Abs 10 Satz 1: Schwerarbeitsmonate in der verlängerten Rahmenfrist von 240 Monaten, für § 4 Abs 3 Z 1 APG
    (`APG.Pension.Zeiten.schwerarbeitsmonate`) und § 607 Abs 14. `monate` beginnt beim Monat vor dem Stichtag.
    @key 10008147/p736/abs10/satz1 -/
def schwerarbeitsmonate (monate : List Monat) : Nat := zaehle 240 monate

/-- 30 Monate Kurzarbeit ohne Schwerarbeit, 120 sonstige Monate, 120 Schwerarbeitsmonate: mit der Verlängerung 120 und damit
    genug für die Schwerarbeitspension. Wäre dieselbe Zeit keine COVID-Kurzarbeit, bliebe es bei 90. -/
theorem asvg_kurzarbeit_rettet_schwerarbeit :
    schwerarbeitsmonate (List.replicate 30 ⟨false, true⟩ ++ List.replicate 120 ⟨false, false⟩ ++
      List.replicate 120 ⟨true, false⟩) = 120 ∧
    schwerarbeitsmonate (List.replicate 30 ⟨false, false⟩ ++ List.replicate 120 ⟨false, false⟩ ++
      List.replicate 120 ⟨true, false⟩) = 90 ∧
    APG.Pension.zeitenErfuellt .schwerarbeit ⟨1966, 1⟩ 100000 ⟨540, 540, 120⟩ {} = true ∧
    APG.Pension.zeitenErfuellt .schwerarbeit ⟨1966, 1⟩ 100000 ⟨540, 540, 90⟩ {} = false := by decide +kernel

/-- Kurzarbeit mit Schwerarbeit zählt wie jeder Monat und wird mitgezählt. -/
theorem asvg_kurzarbeit_mit_schwerarbeit :
    schwerarbeitsmonate [⟨true, true⟩, ⟨true, false⟩, ⟨false, true⟩] = 2 ∧ zaehle 1 [⟨true, true⟩, ⟨true, false⟩] = 1 ∧
    zaehle 0 [⟨false, true⟩, ⟨true, false⟩] = 0 := by decide

/-! ## § 726 Abs 3: Bonus nach dem alten Langzeitversichertenrichtsatz -/

/-- § 726 Abs 3: Bonus in Cent. `neu` nach § 299a (`ASVG.Pensionsbonus299a`), `alt` die Höhe, die sich aus dem alten
    Richtsatz ergibt. `altAnspruch`: Anspruch nach § 293 Abs 1 lit a sublit cc bis Ende 2019 gehabt oder hätte ihn gehabt;
    `antrag`: Antragstag (`none`: kein Antrag).
    @key 10008147/p726/abs3 -/
def bonus726 (altAnspruch : Bool) (antrag : Option Datum) (neu alt : Nat) : Nat :=
  if altAnspruch && antrag.any (fun d => Datum.le d ⟨2020, 12, 31⟩) then max neu alt else neu

/-- Beispielwerte aus 10ObS83/21k: 35,12 € ist die dort errechnete alte Höhe, 28,80 € der vom Kläger selbst errechnete Betrag
    (Rz 27), über den der OGH nicht entschieden hat. Die alte Höhe gilt nur mit Anspruch und Antrag bis Ende 2020. -/
theorem asvg_bonus726_guenstiger :
    bonus726 true (some ⟨2020, 12, 31⟩) 2880 3512 = 3512 ∧ bonus726 true (some ⟨2021, 1, 1⟩) 2880 3512 = 2880 ∧
    bonus726 false (some ⟨2020, 3, 1⟩) 2880 3512 = 2880 ∧ bonus726 true none 2880 3512 = 2880 ∧
    bonus726 true (some ⟨2020, 3, 1⟩) 4000 3512 = 4000 := by decide

end AustrianLawLean.ASVG.PensionStichtag745
