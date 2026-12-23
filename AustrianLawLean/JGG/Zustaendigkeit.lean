import AustrianLawLean.JGG.Schuldspruch
import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Gerichtsbarkeit in Jugendstrafsachen: sachliche und örtliche Zuständigkeit (§§ 23, 27, 28, 29, 34 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 23 (`NOR40041477`), § 27 (`NOR40177401`), § 28 (`NOR40177402`), § 29 (`NOR40093026`), § 34 (`NOR40093029`).

Zitate:
* **§ 23 JGG 1988** (`NOR40041477`):
  * § 23: „(Anm.: § 23 aufgehoben durch BGBl. I Nr. 30/2003)“
* **§ 27 JGG 1988** (`NOR40177401`):
  * § 27 Abs 1 Satz 1: „Dem Landesgericht als Geschworenengericht obliegt die Hauptverhandlung und Urteilsfällung“
  * § 27 Abs 1 Z 1: „in Jugendstrafsachen und in Strafsachen wegen Straftaten, die vor Vollendung des einundzwanzigsten Lebensjahres begangen worden sind, wegen der im § 31 Abs. 2 Z 2 bis 12 StPO angeführten strafbaren Handlungen,“
  * § 27 Abs 1 Z 2: „in Jugendstrafsachen überdies wegen Straftaten, die ein Jugendlicher nach Vollendung des sechzehnten Lebensjahres begangen hat und die mit Freiheitsstrafe von einem bis zu fünfzehn Jahren bedroht sind (§ 5 Z 2 lit. a),“
  * § 27 Abs 1 Z 3: „in Strafsachen wegen Straftaten, die vor Vollendung des einundzwanzigsten Lebensjahres begangen worden sind, überdies wegen Straftaten, die mit Freiheitsstrafe von einem bis zu fünfzehn Jahren bedroht sind (§ 19 Abs. 1 in Verbindung mit § 5 Z 2 lit. a).“
  * § 27 Abs 2: „Für die Abgrenzung der Zuständigkeit zwischen dem Landesgericht als Einzelrichter und dem Landesgericht als Schöffengericht sowie zwischen Bezirksgericht und Landesgericht bleibt die Herabsetzung der Strafdrohungen nach § 5 Z 4 außer Betracht.“
* **§ 28 JGG 1988** (`NOR40177402`):
  * § 28 Abs 1 Satz 1: „Jedem Geschworenengericht müssen vier im Lehrberuf, als Erzieher oder in der öffentlichen oder privaten Kinder- und Jugendhilfe oder Jugendbetreuung tätige oder tätig gewesene Personen als Geschworene angehören.“
  * § 28 Abs 1 Satz 2: „Jedem Schöffengericht muß eine solche Person angehören.“
  * § 28 Abs 2: „Dem Geschworenengericht müssen mindestens zwei Geschworene, dem Schöffengericht muß mindestens ein Schöffe des Geschlechtes des Angeklagten angehören.“
* **§ 29 JGG 1988** (`NOR40093026`):
  * § 29: „Für Jugendstrafsachen ist die Staatsanwaltschaft (§ 25 StPO) oder das Gericht (§ 36 StPO) örtlich zuständig, in dessen Sprengel der Beschuldigte zur Zeit des Beginns des Strafverfahrens (§ 1 Abs. 2 StPO) seinen gewöhnlichen Aufenthalt hat oder hatte.“
* **§ 34 JGG 1988** (`NOR40093029`):
  * § 34 Abs 1: „Beziehen sich eine Jugendstrafsache und eine Strafsache gegen einen Erwachsenen auf die Beteiligung an derselben Straftat, sind die Ermittlungsverfahren von der für die Jugendstrafsache zuständigen Staatsanwaltschaft und die Hauptverfahren von dem für die Jugendstrafsache zuständigen Gericht gemeinsam zu führen.“
  * § 34 Abs 2 Satz 1: „Wenn aber“
  * § 34 Abs 2 Z 1: „beide Strafsachen nicht ausschließlich oder überwiegend die Beteiligung an derselben Straftat betreffen oder“
  * § 34 Abs 2 Z 2: „die Strafsache gegen den Erwachsenen vor ein Gericht höherer Ordnung gehört,“
  * § 34 Abs 2 Schlussteil: „kann die Strafsache gegen den Erwachsenen abgesondert geführt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0109116**: Der gewöhnliche Aufenthalt richtet sich nur nach tatsächlichen Umständen.
* **OGH RS0066077**: Einleitung des Strafverfahrens ist schon die Vornahme gerichtlicher Vorerhebungen (ältere Rechtslage).
* **OGH RS0087025**: Greifen §§ 29 und 34 Abs 1, ist das Zuvorkommen eines anderen Gerichts bedeutungslos.
* **OGH RS0087018** (ältere Rechtslage): Zur Nichtigkeit bei fehlender Verteidigung und Einzelrichterzuständigkeit (nicht modelliert).
* **OGH RS0087020**: Ein Verstoß gegen § 28 Abs 2 ist sofort zu rügen (nicht modelliert).
* **OGH RS0102161**: Für die Zuständigkeit sind die durch § 5 Z 4 geänderten Drohungen nicht maßgebend (§ 27 Abs 2).

## Spannungen

* § 27 Abs 1 Z 2 und 3 nennen Straftaten, die mit Freiheitsstrafe von einem bis zu fünfzehn Jahren bedroht sind, mit Verweis auf § 5 Z 2 lit a. Das Modell liest die so geänderte Drohung einer mit lebenslang bedrohten Tat.
* § 27 nennt Z 2 bis 12 des § 31 Abs 2 StPO, nicht dessen Z 1 (Strafhöhe). Für junge Täter tritt an die Stelle der Z 1 also Z 2 beziehungsweise Z 3.

## Annahmen

* `alterBeiTat` in vollendeten Jahren. Die §§ 28 und 30 gelten auch für Taten vor dem 21. Geburtstag (§ 46a Abs 1).
* Die Funktionen der §§ 27 und 28 antworten ab 1. Jänner 2016 (maßgebend der Tag der Anklage beziehungsweise der Verhandlung), § 29 und § 34 ab 1. Jänner 2008; die früheren Fassungen sind nicht modelliert.
* Ab dem 21. Geburtstag bei der Tat `nichtGeregelt`: die Zuständigkeit richtet sich dann allein nach der StPO (`StPO.SachlicheZustaendigkeit`).

## Nicht modelliert

* Die Zuständigkeit nach StPO im Übrigen (`StPO.SachlicheZustaendigkeit`); § 30; die Geschäftsverteilung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 27, 28, 29, 34 JGG 1988, § 31 StPO, OGH RS0109116, RS0087025, RS0102161 | `jggGeschworene_grenzen`, `jggBesetzung28_grenzen`

namespace AustrianLawLean.JGG.Zustaendigkeit

open Grundlagen Grundlagen.Wertung StGB.Bausteine
open AustrianLawLean.JGG.Geltung AustrianLawLean.JGG.Strafdrohung
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Anklagetat katalogTrifft katalogGeschworenengericht par Hauptverfahrensgericht)

/- @nicht-modelliert p23: Aufgehoben (BGBl I 30/2003). -/

/-! ## § 27: Geschworenengericht und Abgrenzung -/

/-- Die Delikte des § 31 Abs 2 Z 2 bis 12 StPO (Katalog, Beziehungsdelikt und besondere Bestimmung), ohne die Strafhöhe der Z 1. -/
def katalog2bis12 (t : Anklagetat) : Wertung :=
  Wertung.oder (katalogTrifft katalogGeschworenengericht t.tatbestand)
    (Wertung.oder (Wertung.und (katalogTrifft [par 282, par 286] t.tatbestand) t.bezugAufStaatsschutz)
      (Wertung.ofBool (decide (t.besondereBestimmung = some Hauptverfahrensgericht.geschworenengericht))))

/-- Ist die allgemeine Drohung lebenslang (auch zehn bis zwanzig Jahre oder lebenslang), also nach § 5 Z 2 lit a (oder § 19 Abs 1) die Drohung von einem bis zu fünfzehn Jahren? -/
def lebenslangDrohung (r : Strafrahmen) : Bool := decide (r.freiheitsstrafeBis = some .lebenslang)

/-- Tat zwischen dem 14. und dem 21. Geburtstag: der persönliche Bereich der §§ 27 und 28. -/
def vor21 (alterBeiTat : Nat) : Wertung := Wertung.ofBool (decide (14 ≤ alterBeiTat ∧ alterBeiTat < 21))

/-- § 27 Abs 1: Ist das Landesgericht als Geschworenengericht nach dieser Bestimmung zuständig? Z 1: Tat vor dem 21. Geburtstag und Delikt des § 31 Abs 2 Z 2 bis 12 StPO (`katalog`). Z 2: Jugendliche Tat nach dem 16. Geburtstag mit lebenslanger Drohung (§ 5 Z 2 lit a). Z 3: Tat vor dem 21. Geburtstag mit solcher Drohung nach § 19 Abs 1 (hier von 18 bis 20). Ab 21 `nichtGeregelt`. `none`: Anklage vor dem 1. Jänner 2016.
    @key p27/abs1/satz1, p27/abs1/z1, p27/abs1/z2, p27/abs1/z3 -/
def geschworenengericht27 (alterBeiTat : Nat) (anklageTag : Datum) (allgemein : Strafrahmen) (katalog : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl154_2015 anklageTag then none
  else some (Jgg.aus (vor21 alterBeiTat)
    (if lebenslangDrohung allgemein && (decide (16 ≤ alterBeiTat ∧ alterBeiTat < 18) || istJungerErwachsener alterBeiTat) then .ja
     else katalog))

/-- § 27 Abs 2: Die Strafdrohung für die Abgrenzung Einzelrichter/Schöffengericht und Bezirksgericht/Landesgericht: ohne die Herabsetzung nach § 5 Z 4 (wie § 5 Z 7). `none`: Anklage vor dem 1. Jänner 2016.
    @key p27/abs2 -/
def abgrenzungsRahmen27 (alterBeiTat : Nat) (anklageTag : Datum) (allgemein : Strafrahmen) : Option Spanne :=
  if !gilt .bgbl154_2015 anklageTag then none else einteilungsRahmen alterBeiTat anklageTag allgemein

/-- **Satz (§ 27):** Mit 16 und lebenslang: Geschworenengericht; mit 15 nur bei Katalogdelikt; mit 20 bei lebenslang; mit 21 nicht geregelt. Ein bis zehn Jahre bleiben für die Abgrenzung erhalten. -/
theorem jggGeschworene_grenzen :
    geschworenengericht27 16 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    geschworenengericht27 15 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some (.geregelt .nein) ∧
    geschworenengericht27 15 ⟨2024, 1, 1⟩ (Strafrahmen.bis 24) .ja = some (.geregelt .ja) ∧
    geschworenengericht27 20 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    geschworenengericht27 21 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .ja = some .nichtGeregelt ∧
    abgrenzungsRahmen27 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 12 120) = some (.fest (Strafrahmen.vonBis 12 120)) ∧
    abgrenzungsRahmen27 17 ⟨2015, 12, 31⟩ (Strafrahmen.vonBis 12 120) = none := by
  decide

/-! ## § 28: Besetzung -/

/-- § 28 Abs 1 Satz 1 und Abs 2: Geschworenengericht mit mindestens vier fachlich tätigen Personen und mindestens zwei Geschworenen des Geschlechts der angeklagten Person, auch bei Taten vor dem 21. Geburtstag (§ 46a Abs 1). `none`: vor dem 1. Jänner 2016.
    @key p28/abs1/satz1, p28/abs2 -/
def geschworeneBesetzung28 (alterBeiTat : Nat) (tag : Datum) (fachlichTaetige gleichenGeschlechts : Nat) : Option (Jgg Bool) :=
  if !gilt .bgbl154_2015 tag then none
  else some (Jgg.aus (vor21 alterBeiTat) (decide (4 ≤ fachlichTaetige) && decide (2 ≤ gleichenGeschlechts)))

/-- § 28 Abs 1 Satz 2 und Abs 2: Schöffengericht mit mindestens einer solchen Person und mindestens einer Schöffin oder einem Schöffen gleichen Geschlechts.
    @key p28/abs1/satz2, p28/abs2 -/
def schoeffenBesetzung28 (alterBeiTat : Nat) (tag : Datum) (fachlichTaetige gleichenGeschlechts : Nat) : Option (Jgg Bool) :=
  if !gilt .bgbl154_2015 tag then none
  else some (Jgg.aus (vor21 alterBeiTat) (decide (1 ≤ fachlichTaetige) && decide (1 ≤ gleichenGeschlechts)))

/-- **Satz (§ 28):** Grenzen an beiden Seiten. -/
theorem jggBesetzung28_grenzen :
    geschworeneBesetzung28 17 ⟨2024, 1, 1⟩ 4 2 = some (.geregelt true) ∧ geschworeneBesetzung28 17 ⟨2024, 1, 1⟩ 3 2 = some (.geregelt false) ∧
    geschworeneBesetzung28 20 ⟨2024, 1, 1⟩ 4 1 = some (.geregelt false) ∧ schoeffenBesetzung28 17 ⟨2024, 1, 1⟩ 1 1 = some (.geregelt true) ∧
    schoeffenBesetzung28 17 ⟨2024, 1, 1⟩ 0 1 = some (.geregelt false) ∧ schoeffenBesetzung28 17 ⟨2024, 1, 1⟩ 1 0 = some (.geregelt false) ∧
    geschworeneBesetzung28 21 ⟨2024, 1, 1⟩ 4 2 = some .nichtGeregelt ∧ schoeffenBesetzung28 30 ⟨2024, 1, 1⟩ 1 1 = some .nichtGeregelt ∧
    geschworeneBesetzung28 14 ⟨2024, 1, 1⟩ 4 2 = some (.geregelt true) ∧ geschworeneBesetzung28 13 ⟨2024, 1, 1⟩ 4 2 = some .nichtGeregelt := by
  decide

/-! ## § 29: Örtliche Zuständigkeit -/

/-- Wer örtlich zuständig ist. -/
inductive Oertlich29 where
  /-- Sprengel des gewöhnlichen Aufenthalts zu Beginn des Verfahrens. -/
  | gewoehnlicherAufenthalt
  /-- § 29 hilft nicht (keine Jugendstrafsache oder kein gewöhnlicher Aufenthalt): die allgemeinen Regeln der §§ 25 und 36 StPO. -/
  | nichtNach29
  deriving DecidableEq, Repr

/-- § 29: Für Jugendstrafsachen (Alter zur Tat 14 bis 17) Staatsanwaltschaft und Gericht am gewöhnlichen Aufenthalt zur Zeit des Verfahrensbeginns. `none`: Beginn vor dem 1. Jänner 2008.
    @key p29 -/
def oertlich29 (alterBeiTat : Nat) (beginn : Datum) (gewoehnlicherAufenthaltBestand : Bool) : Option Oertlich29 :=
  if !gilt .bgbl93_2007 beginn then none
  else some (if istJugendlich alterBeiTat && gewoehnlicherAufenthaltBestand then .gewoehnlicherAufenthalt else .nichtNach29)

/-! ## § 34: Verbindung mit einer Strafsache gegen Erwachsene -/

/-- § 34 Abs 2: Darf die Sache gegen den Erwachsenen abgesondert geführt werden? Wenn nicht ausschließlich oder überwiegend dieselbe Tat betroffen ist oder die Erwachsenensache vor ein höheres Gericht gehört. `none`: Tag vor dem 1. Jänner 2008.
    @key p34/abs2/satz1, p34/abs2/z1, p34/abs2/z2, p34/abs2/s1 -/
def abtrennenZulaessig34 (tag : Datum) (nichtUeberwiegendDieselbeTat : Wertung) (erwachsenensacheHoehererOrdnung : Bool) : Option Wertung :=
  if !gilt .bgbl93_2007 tag then none
  else some (Wertung.oder nichtUeberwiegendDieselbeTat (Wertung.ofBool erwachsenensacheHoehererOrdnung))

/- @nicht-modelliert p34/abs1: Grundsatz der gemeinsamen Verfahrensführung bei Beteiligung an derselben Tat; eine Regel dazu gäbe nur das Fehlen der Abtrennung wieder (`abtrennenZulaessig34`). -/

/-- **Beispiele (§ 34):** -/
theorem jggVerbindung34 :
    abtrennenZulaessig34 ⟨2024, 1, 1⟩ .nein false = some .nein ∧ abtrennenZulaessig34 ⟨2024, 1, 1⟩ .nein true = some .ja ∧
    abtrennenZulaessig34 ⟨2024, 1, 1⟩ .offen false = some .offen ∧ abtrennenZulaessig34 ⟨2007, 12, 31⟩ .nein false = none ∧
    abtrennenZulaessig34 ⟨2008, 1, 1⟩ .nein true = some .ja := by
  decide

/-! ## Weitere Randfälle -/

/-- Muster-Anklagetat: keine Katalogtat (Körperverletzung § 83). -/
private def jggMusterTat : Anklagetat :=
  { drohung := .freiheitsstrafeMonate 0 12, tatbestand := ⟨83, 0, none, none, none⟩, ausnuetzungAmtsstellung := .nein,
    betragCent := 0, vorsatzBetragCent := 0, bezugAufStaatsschutz := .nein, besondereBestimmung := none,
    finanzvergehen := false, wertabhaengigesVermoegensdelikt := .nein }

/-- **Sätze (§ 27 Abs 1 Z 1):** Katalogtat (§ 250 StGB), Beziehungsdelikte (§§ 282, 286 mit Staatsschutzbezug) und besondere Bestimmung; die Körperverletzung (§ 83) ist keine. -/
theorem jggKatalog_tabelle :
    katalog2bis12 jggMusterTat = .nein ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨250, 0, none, none, none⟩ } = .ja ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨282, 0, none, none, none⟩, bezugAufStaatsschutz := .ja } = .ja ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨286, 0, none, none, none⟩, bezugAufStaatsschutz := .ja } = .ja ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨282, 0, none, none, none⟩, bezugAufStaatsschutz := .nein } = .nein ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨281, 0, none, none, none⟩, bezugAufStaatsschutz := .ja } = .nein ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨283, 0, none, none, none⟩, bezugAufStaatsschutz := .ja } = .nein ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨285, 0, none, none, none⟩, bezugAufStaatsschutz := .ja } = .nein ∧
    katalog2bis12 { jggMusterTat with tatbestand := ⟨287, 0, none, none, none⟩, bezugAufStaatsschutz := .ja } = .nein ∧
    katalog2bis12 { jggMusterTat with besondereBestimmung := some .geschworenengericht } = .ja := by
  decide

/-- **Sätze (§§ 27, 28, 29):** Altersgrenze 18 bei lebenslang, Datumsgrenzen und Voraussetzungen. -/
theorem jggZustaendigkeit_tabelle :
    geschworenengericht27 18 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    geschworenengericht27 17 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    geschworenengericht27 16 ⟨2015, 12, 31⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = none ∧
    geschworeneBesetzung28 17 ⟨2015, 12, 31⟩ 4 2 = none ∧ schoeffenBesetzung28 17 ⟨2015, 12, 31⟩ 1 1 = none ∧
    oertlich29 16 ⟨2007, 12, 31⟩ true = none ∧ oertlich29 16 ⟨2008, 1, 1⟩ true = some .gewoehnlicherAufenthalt ∧
    oertlich29 16 ⟨2024, 1, 1⟩ false = some .nichtNach29 ∧ oertlich29 19 ⟨2024, 1, 1⟩ true = some .nichtNach29 := by
  decide

end AustrianLawLean.JGG.Zustaendigkeit
