import AustrianLawLean.GSVG.Beitrag
import AustrianLawLean.GSVG.Faelligkeit

/-!
# GSVG: Mehrfachversicherung, Differenzvorschreibung und Erstattung (§§ 26 Abs 3 bis 7, 35a, 35b, 36)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 26 (`NOR40071077`),
§ 35a (`NOR40210880`), § 35b (`NOR40210881`), § 36 (`NOR40264394`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.
§ 26 Abs 1 und 2 (Elementarereignis) steht in `GSVG.BeitraegeBesondere`.

Zitate:
* **§ 35a Abs 1 GSVG** (`NOR40210880`): „die vorläufige Beitragsgrundlage in der Pensionsversicherung (§ 25a) für die Monate der
  gleichzeitigen Pflichtversicherung“ so festzusetzen, dass die Summe „die Summe der monatlichen Höchstbeitragsgrundlagen nach
  § 48 für die im Kalenderjahr liegenden Beitragsmonate der Pflichtversicherung voraussichtlich nicht überschreitet; sich
  deckende Beitragsmonate sind dabei nur einmal zu zählen.“
* **§ 35b Abs 1 Satz 1 GSVG** (`NOR40210881`): „(vorläufige Differenzbeitragsgrundlage); sich deckende Monate der
  Pflichtversicherung in der Krankenversicherung sind dabei nur einmal zu zählen.“
* **§ 35b Abs 5 Satz 2 GSVG:** „so sind die auf diesen Differenzbetrag entfallenden Beitragsteile dem/der Versicherten zu
  vergüten.“
* **§ 36 Abs 1 GSVG** (`NOR40264394`): „die auf den Überschreitungsbetrag entfallenden Beiträge zur Krankenversicherung in
  jener Höhe zu erstatten, in der diese Beiträge von der versicherten Person zu tragen sind.“ Abs 2: „alle Kalendermonate zu
  zählen, in denen der (die) Versicherte zumindest für einen Tag in der Krankenversicherung pflichtversichert war.“
* **§ 26 Abs 4 GSVG** (`NOR40071077`), Schlussteil: „so ist Beitragsgrundlage nach diesem Bundesgesetz der Unterschiedsbetrag
  zwischen der anteiligen Beitragsgrundlage nach dem ASVG und dem Betrag nach § 25 Abs. 4 oder nach § 236.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026 mit der Zahl der Treffer (VwGH): `GSVG § 26` fünf, `§ 35b` acht, `§ 36` vier; Rechtssätze nicht
ausgewertet. `§ 35a` nur aus der Abfrage zu § 25a gesehen:

* VwGH 29. 1. 2020, Ra 2019/08/0129 (`ECLI:AT:VWGH:2020:RA2019080129.L01`): »gilt gemäß § 25 Abs. 7 GSVG auch eine vorläufige
  Differenzbeitragsgrundlage, die zum Stichtag (1. Jänner 2018) noch nicht nachbemessen ist, als endgültige
  Differenzbeitragsgrundlage«; eine nachträgliche Vorschreibung ist dann ausgeschlossen.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Die Stichtagsfolge aus Ra 2019/08/0129 ist Anwendung von § 25 Abs 7 und steht in
`GSVG.Beitragsgrundlage.massgeblich`.

## Befunde

* **Höchstbeitragsgrundlage nur einmal (`differenz_grenze`):** Wer in Österreich zugleich angestellt und selbständig pensionsversichert
  ist, zahlt nach dem GSVG vorläufig nur noch auf die Differenz zur Höchstbeitragsgrundlage; sich deckende Monate zählen einmal.
* **Zu viel gezahlte Krankenversicherungsbeiträge werden erstattet (`erstattung_beispiele`):** Überschreiten alle
  Beitragsgrundlagen eines Jahres die Summe der monatlichen Höchstbeitragsgrundlagen, ist der Teil des Versicherten bis
  30. Juni des Jahres nach der vollständigen Entrichtung zu erstatten.

**Annahmen:** (1) Beträge in Cent. (2) Der Erstattungsbetrag wird in Zehntausendstel Cent ausgegeben (Satz in Basispunkten);
eine Rundung nennt § 36 nicht. (3) Die anteilige ASVG-Grundlage nach § 26 Abs 4 Z 1 ist Eingabe.

## Nicht modelliert

* Der Satz, mit dem die versicherte Person die Beiträge trägt (§ 36 Abs 1), ist Eingabe; er ist je Gesetz verschieden.
* Die Festlegung der Richtlinie nach § 30a Abs 1 Z 33 ASVG, welcher Träger erstattet.

@nicht-modelliert p26/abs4/satz1: Einleitung der Z 1 und 2, deren Summe in `mitAsvg` verglichen wird
@nicht-modelliert p26/abs4/z1: Berechnung der anteiligen ASVG-Grundlage aus der Jahressumme; hier Eingabe
@nicht-modelliert p26/abs4/z2: Beitragsgrundlage nach § 25 Abs 2, gerechnet in GSVG.Beitragsgrundlage; hier Eingabe
@nicht-modelliert p26/abs5/satz1: Einleitung der Z 1 bis 3, deren Summe in `mitFsvg` verglichen wird
@nicht-modelliert p26/abs5/z1: Beitragsgrundlage nach § 25 Abs 2, Eingabe
@nicht-modelliert p26/abs5/z2: Beitragsgrundlage nach dem FSVG, Eingabe
@nicht-modelliert p26/abs5/z3: anteilige ASVG-Grundlage, Eingabe
@nicht-modelliert p26/abs6/satz1: Einleitung der Z 1 und 2, deren Summe in `mitBkuvg` verglichen wird
@nicht-modelliert p26/abs6/z1: Beitragsgrundlage nach dem B-KUVG, Eingabe
@nicht-modelliert p26/abs6/z2: Beitragsgrundlage nach § 25 Abs 2, Eingabe
@nicht-modelliert p26/abs3/satz1: Einleitung der Z 1 bis 3, deren Versicherungen `WeitereVersicherung` aufzählt
@nicht-modelliert p36/abs4/satz2: Ersatzanspruch zwischen den Versicherungsträgern, kein Recht der versicherten Person

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py` (31. 12. 2026). Verblieben sind gleichwertige Mutanten: `≤` statt `<` in `mitAsvg` (bei Gleichheit
ist der Unterschiedsbetrag die GSVG-Grundlage); `mitBkuvg` statt `mitAsvg` in `mitPension` und `vorlaeufigMehrfach` (dieselbe
Rechnung); vertauschte Listen in `monateKv` und vertauschte Faktoren in `verguetung`. `monateVereint` und `differenzFaellig`
haben keinen gültigen Mutanten.

-/

-- Modultabelle: §§ 26, 35a, 35b, 36 GSVG, VwGH Ra 2019/08/0129 | `differenz_grenze`, `erstattung_beispiele`, `mindest_mehrfach`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Mehrfachversicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 26 Abs 3: Welche weitere Pflichtversicherung zur GSVG-Versicherung tritt. -/
inductive WeitereVersicherung where
  | keine
  | asvg
  | bkuvg
  | fsvg
  | asvgUndFsvg
  deriving DecidableEq, Repr

/-- § 26 Abs 3: Neben einer solchen Versicherung sind § 25 Abs 4 (Mindestbeitragsgrundlage) und § 236 nicht anzuwenden (die
    Untergrenze wirkt dann nur über die Summenrechnung der Abs 4 bis 6).
    @key p26/abs3/z1
    @key p26/abs3/z1a
    @key p26/abs3/z2
    @key p26/abs3/z3 -/
def mindestEntfaellt (w : WeitereVersicherung) : Bool := w != .keine

/-- § 26 Abs 4 Schlussteil: Erreicht die Summe aus anteiliger ASVG-Grundlage und GSVG-Grundlage nach § 25 Abs 2 den Mindestbetrag
    nicht, ist die GSVG-Grundlage der Unterschiedsbetrag zwischen der ASVG-Grundlage und dem Mindestbetrag.
    @key p26/abs4/s1 -/
def mitAsvg (mind asvgAnteil gsvg : Nat) : Nat := if asvgAnteil + gsvg < mind then mind - asvgAnteil else gsvg

/-- § 26 Abs 6 Schlussteil (Krankenversicherung mit B-KUVG): wie Abs 4 mit der B-KUVG-Grundlage.
    @key p26/abs6/s1 -/
def mitBkuvg (mind bkuvg gsvg : Nat) : Nat := mitAsvg mind bkuvg gsvg

/-- § 26 Abs 5 Schlussteil (mit FSVG, gegebenenfalls ASVG-Anteil `asvg`): Reicht die Summe nicht, werden die GSVG- und die
    FSVG-Grundlage nach dem Anteil der Einkünfte (`eg`, `ef`) um den Fehlbetrag erhöht. Ausgegeben sind die Zähler der beiden
    Grundlagen und der gemeinsame Nenner (keine Rundung im Text). `mind` ist der Betrag nach § 25 Abs 4, wenn er auch nur in einer
    Versicherung galt. `none`, wenn keine Einkünfte angegeben sind.
    @key p26/abs5/s1/satz1
    @key p26/abs5/s1/satz2
    @key p26/abs5/s1/satz3 -/
def mitFsvg (mind asvg gsvg fsvg eg ef : Nat) : Option (Nat × Nat × Nat) :=
  if eg + ef = 0 then none
  else
    let fehlt := mind - (asvg + gsvg + fsvg)
    some (gsvg * (eg + ef) + fehlt * eg, fsvg * (eg + ef) + fehlt * ef, eg + ef)

/-- § 26 Abs 7 Satz 1: Bezieht eine pflichtversicherte Person auch eine Pension nach ASVG oder GSVG oder eine B-KUVG-Leistung des
    § 1 Abs 1 Z 7, 12 oder 14 lit b, entfällt in der Krankenversicherung die Mindestbeitragsgrundlage.
    @key p26/abs7/satz1 -/
def mindestKvEntfaellt (bezugPensionOderBkuvg : Bool) : Bool := bezugPensionOderBkuvg

/-- § 26 Abs 7 Satz 2: Abs 4 und 6 mit der Pension statt der ASVG-Grundlage (§ 73 ASVG) oder § 29.
    @key p26/abs7/satz2 -/
def mitPension (mind pension gsvg : Nat) : Nat := mitAsvg mind pension gsvg

/-- Zahl der Monate, in denen eine der Versicherungen bestand: deckende Monate nur einmal (§§ 35a, 35b, 36 Abs 1 und 2).
    @key p36/abs2 -/
def monateVereint (a b : List Nat) : Nat := (a ++ b).eraseDups.length

/-- §§ 35a Abs 1 und 35b Abs 1: Vorläufige Differenzbeitragsgrundlage: die GSVG-Grundlage, gedeckelt auf das, was von der Summe der
    monatlichen Höchstbeitragsgrundlagen (`monate` mal `hbg`) nach den anderen Grundlagen (`andere`, mit Sonderzahlungen)
    bleibt. -/
def differenz (monate hbg andere gsvg : Nat) : Nat := min gsvg (monate * hbg - andere)

/-- § 35a Abs 1: nur neben einer ASVG-Pensionsversicherung; sonst unverändert.
    @key p35a/abs1/satz1
    @key p35a/abs1/z1
    @key p35a/abs1/z2
    @key p35a/abs1/s1 -/
def differenzPv (auchAsvg : Bool) (monate hbg andere gsvg : Nat) : Nat :=
  if auchAsvg then differenz monate hbg andere gsvg else gsvg

/-- § 35b Abs 1 und 2: neben einer Krankenversicherung nach ASVG oder B-KUVG oder neben einer Pension oder B-KUVG-Leistung; sonst
    unverändert.
    @key p35b/abs1/satz1
    @key p35b/abs2 -/
def differenzKv (auchAsvgOderBkuvg pensionOderBkuvgLeistung : Bool) (monate hbg andere gsvg : Nat) : Nat :=
  if auchAsvgOderBkuvg || pensionOderBkuvgLeistung then differenz monate hbg andere gsvg else gsvg

/-- § 35b Abs 1 Satz 2: Die vorläufige Festsetzung bleibt zulässig, solange die Voraussetzungen erst nach dem Beitragsjahr
    feststellbar sind und die Summe noch nicht endgültig feststellbar ist; sonst sagt der Satz nichts.
    @key p35b/abs1/satz2 -/
def vorlaeufigeFestsetzungZulaessig (erstNachBeitragsjahr endgueltigFeststellbar : Bool) : Wertung :=
  if erstNachBeitragsjahr && !endgueltigFeststellbar then .ja else .offen

/-- § 35b Abs 1 Satz 3: Die Monate werden nach § 36 Abs 2 gezählt.
    @key p35b/abs1/satz3 -/
def monateKv (gsvg asvgOderBkuvg : List Nat) : Nat := monateVereint gsvg asvgOderBkuvg

/-- §§ 35a Abs 2 und 35b Abs 3: Bei den Fällen des § 26 Abs 3 ergibt sich die vorläufige Grundlage aus § 26 mit den vorläufigen und
    glaubhaft gemachten Grundlagen; gerechnet ist der Fall mit ASVG oder B-KUVG.
    @key p35a/abs2
    @key p35b/abs3 -/
def vorlaeufigMehrfach (mind andereGlaubhaft gsvgVorlaeufig : Nat) : Nat := mitAsvg mind andereGlaubhaft gsvgVorlaeufig

/-- § 35b Abs 4: Steht die Summe aller endgültigen Grundlagen fest, wird die endgültige Differenzbeitragsgrundlage wie Abs 1
    gebildet; vorher `none`.
    @key p35b/abs4 -/
def endgueltigeDifferenz (summeSteht : Bool) (monate hbg andere gsvg : Nat) : Option Nat :=
  if summeSteht then some (differenz monate hbg andere gsvg) else none

/-- §§ 35a Abs 4, 35b Abs 5 Satz 2: Zu viel vorgeschriebene Beitragsteile der versicherten Person werden vergütet; Pension mit
    18,5 %, Kranken mit 6,8 % (Lesart: die auf die Person entfallenden Teile).
    @key p35a/abs4
    @key p35b/abs5/satz2 -/
def verguetung (vorlaeufig endgueltig satzBp : Nat) : Nat := GSVG.Beitrag.beitrag (vorlaeufig - endgueltig) satzBp

/-- §§ 35a Abs 3, 35b Abs 5 Satz 1: Nachzuzahlende Beiträge sind mit dem Ablauf des zweiten Monats des Quartals der Vorschreibung
    fällig.
    @key p35a/abs3
    @key p35b/abs5/satz1 -/
def differenzFaellig (vorschreibung : Datum) : Datum := GSVG.Faelligkeit.faelligBeiVorschreibung vorschreibung

/-- § 36 Abs 1: Erstattungsbetrag in Zehntausendstel Cent: Der Überschreitungsbetrag aller Grundlagen und Pensionen über die
    Summe der monatlichen Höchstbeitragsgrundlagen mal dem Satz, den die Person trägt (Basispunkte).
    @key p36/abs1 -/
def erstattung (monate hbg summeAllerGrundlagen satzBp : Nat) : Nat := (summeAllerGrundlagen - monate * hbg) * satzBp

/-- § 36 Abs 3: Der zuständige Träger erstattet bis 30. Juni des Jahres nach der gänzlichen Entrichtung der Beiträge.
    @key p36/abs3 -/
def erstattungBis (jahrEntrichtet : Nat) : Datum := ⟨jahrEntrichtet + 1, 6, 30⟩

/-- § 36 Abs 4 Satz 1: Aufteilung im Verhältnis der Grundlagen je Gesetz: Anteil als Bruch (Zähler, Nenner).
    @key p36/abs4/satz1 -/
def anteil (erstattungsbetrag teil gesamt : Nat) : Nat × Nat := (erstattungsbetrag * teil, gesamt)

/-- Befund: Von der Höchstbeitragsgrundlage zählt nur, was die andere Versicherung übrig lässt: 12 Monate zu 8 085 Euro, andere
    Grundlagen 80 000 Euro, GSVG-Grundlage 30 000 Euro ergibt 17 020 Euro. -/
theorem differenz_grenze :
    differenzPv true 12 808500 8000000 3000000 = 1702000 ∧ differenzPv false 12 808500 8000000 3000000 = 3000000 ∧
    differenzKv false true 12 808500 9702000 3000000 = 0 ∧ differenzKv false false 12 808500 9702000 3000000 = 3000000 ∧
    differenzKv true false 12 808500 0 3000000 = 3000000 ∧ endgueltigeDifferenz true 12 808500 8000000 3000000 = some 1702000 ∧
    endgueltigeDifferenz false 12 808500 8000000 3000000 = none ∧ monateKv [1, 2, 3] [3, 4] = 4 := by
  decide

/-- Befund: Erstattung nur auf den Überschreitungsbetrag; bei genau der Höchstsumme nichts. -/
theorem erstattung_beispiele :
    erstattung 12 808500 9702000 680 = 0 ∧ erstattung 12 808500 9702100 680 = 68000 ∧ erstattung 12 808500 5000000 680 = 0 ∧
    erstattungBis 2027 = ⟨2028, 6, 30⟩ ∧ anteil 68000 3 4 = (204000, 4) := by
  decide

/-- Befund: Die Mindestbeitragsgrundlage wird nur bis zum Fehlbetrag aufgefüllt. -/
theorem mindest_mehrfach :
    mitAsvg 55110 40000 10000 = 15110 ∧ mitAsvg 55110 40000 15110 = 15110 ∧ mitAsvg 55110 40000 20000 = 20000 ∧
    mitBkuvg 55110 55110 0 = 0 ∧ mitPension 55110 0 100 = 55110 ∧ vorlaeufigMehrfach 55110 50000 100 = 5110 ∧
    mitFsvg 1000 0 200 100 3 1 = some (2900, 1100, 4) ∧ mitFsvg 1000 700 200 100 3 1 = some (800, 400, 4) ∧
    mitFsvg 1000 0 200 100 0 0 = none := by
  decide

example : mindestEntfaellt .keine = false ∧ mindestEntfaellt .asvg = true ∧ mindestEntfaellt .bkuvg = true ∧
    mindestEntfaellt .fsvg = true ∧ mindestEntfaellt .asvgUndFsvg = true ∧ mindestKvEntfaellt true = true ∧
    mindestKvEntfaellt false = false ∧ vorlaeufigeFestsetzungZulaessig true false = .ja ∧
    vorlaeufigeFestsetzungZulaessig true true = .offen ∧ vorlaeufigeFestsetzungZulaessig false false = .offen ∧
    verguetung 300000 200000 1850 = 18500 ∧ differenzFaellig ⟨2027, 4, 1⟩ = ⟨2027, 5, 31⟩ := by decide

/-- Randfall: Die FSVG-Einkünfte überwiegen. -/
example : mitFsvg 1000 0 200 100 1 3 = some (1500, 2500, 4) := by decide

end AustrianLawLean.GSVG.Mehrfachversicherung
