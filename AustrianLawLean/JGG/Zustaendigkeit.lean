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
* Die Fassung richtet sich nach dem Tag der Anklage (§ 63 und § 64 Abs 1 bis 4: anhängige Verfahren nach dem bisherigen Recht).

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

/-- § 27 Abs 1: Ist das Landesgericht als Geschworenengericht nach dieser Bestimmung zuständig? Z 1: Tat vor dem 21. Geburtstag und Delikt des § 31 Abs 2 Z 2 bis 12 StPO (`katalog`). Z 2: Jugendliche Tat nach dem 16. Geburtstag mit lebenslanger Drohung (§ 5 Z 2 lit a). Z 3: Tat vor dem 21. Geburtstag mit solcher Drohung nach § 19 Abs 1 (hier von 18 bis 20). `nein`: nach § 27 nicht (ab 21 gilt die StPO). `none`: Anklage vor dem 1. Jänner 2016.
    @key p27/abs1/satz1, p27/abs1/z1, p27/abs1/z2, p27/abs1/z3 -/
def geschworenengericht27 (alterBeiTat : Nat) (anklageTag : Datum) (allgemein : Strafrahmen) (katalog : Wertung) : Option Wertung :=
  if !gilt .bgbl154_2015 anklageTag then none
  else some (if 21 ≤ alterBeiTat then .nein
    else if lebenslangDrohung allgemein && (decide (16 ≤ alterBeiTat ∧ alterBeiTat < 18) || istJungerErwachsener alterBeiTat) then .ja
    else katalog)

/-- § 27 Abs 2: Die Strafdrohung für die Abgrenzung Einzelrichter/Schöffengericht und Bezirksgericht/Landesgericht: ohne die Herabsetzung nach § 5 Z 4 (wie § 5 Z 7).
    @key p27/abs2 -/
def abgrenzungsRahmen27 (alterBeiTat : Nat) (allgemein : Strafrahmen) : Strafrahmen :=
  einteilungsRahmen alterBeiTat allgemein

/-- **Satz (§ 27):** Mit 16 und lebenslang: Geschworenengericht; mit 15 nur bei Katalogdelikt; mit 20 bei lebenslang; mit 21 nicht nach § 27. Ein bis zehn Jahre bleiben für die Abgrenzung erhalten. -/
theorem jggGeschworene_grenzen :
    geschworenengericht27 16 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some .ja ∧
    geschworenengericht27 15 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some .nein ∧
    geschworenengericht27 15 ⟨2024, 1, 1⟩ (Strafrahmen.bis 24) .ja = some .ja ∧
    geschworenengericht27 20 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some .ja ∧
    geschworenengericht27 21 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .ja = some .nein ∧
    abgrenzungsRahmen27 17 (Strafrahmen.vonBis 12 120) = Strafrahmen.vonBis 12 120 := by
  decide

/-! ## § 28: Besetzung -/

/-- § 28 Abs 1 Satz 1 und Abs 2: Geschworenengericht mit mindestens vier fachlich tätigen Personen und mindestens zwei Geschworenen des Geschlechts der angeklagten Person. `none`: vor dem 1. Jänner 2016.
    @key p28/abs1/satz1, p28/abs2 -/
def geschworeneBesetzung28 (tag : Datum) (fachlichTaetige gleichenGeschlechts : Nat) : Option Bool :=
  if !gilt .bgbl154_2015 tag then none
  else some (decide (4 ≤ fachlichTaetige) && decide (2 ≤ gleichenGeschlechts))

/-- § 28 Abs 1 Satz 2 und Abs 2: Schöffengericht mit mindestens einer solchen Person und mindestens einer Schöffin oder einem Schöffen gleichen Geschlechts.
    @key p28/abs1/satz2, p28/abs2 -/
def schoeffenBesetzung28 (tag : Datum) (fachlichTaetige gleichenGeschlechts : Nat) : Option Bool :=
  if !gilt .bgbl154_2015 tag then none
  else some (decide (1 ≤ fachlichTaetige) && decide (1 ≤ gleichenGeschlechts))

/-- **Satz (§ 28):** Grenzen an beiden Seiten. -/
theorem jggBesetzung28_grenzen :
    geschworeneBesetzung28 ⟨2024, 1, 1⟩ 4 2 = some true ∧ geschworeneBesetzung28 ⟨2024, 1, 1⟩ 3 2 = some false ∧
    geschworeneBesetzung28 ⟨2024, 1, 1⟩ 4 1 = some false ∧ schoeffenBesetzung28 ⟨2024, 1, 1⟩ 1 1 = some true ∧
    schoeffenBesetzung28 ⟨2024, 1, 1⟩ 0 1 = some false ∧ schoeffenBesetzung28 ⟨2024, 1, 1⟩ 1 0 = some false := by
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

/-- § 34 Abs 2: Darf die Sache gegen den Erwachsenen abgesondert geführt werden? Wenn nicht ausschließlich oder überwiegend dieselbe Tat betroffen ist oder die Erwachsenensache vor ein höheres Gericht gehört.
    @key p34/abs2/satz1, p34/abs2/z1, p34/abs2/z2, p34/abs2/s1 -/
def abtrennenZulaessig34 (nichtUeberwiegendDieselbeTat : Wertung) (erwachsenensacheHoehererOrdnung : Bool) : Wertung :=
  Wertung.oder nichtUeberwiegendDieselbeTat (Wertung.ofBool erwachsenensacheHoehererOrdnung)

/-- § 34 Abs 1: Sind die Verfahren gemeinsam von den Jugendstellen zu führen? Bei Beteiligung an derselben Tat ja, soweit nicht abgetrennt wird (`abgetrennt`). Ohne gemeinsame Tat: nicht geregelt.
    @key p34/abs1 -/
def gemeinsamZuFuehren34 (beteiligungAnDerselbenTat abgetrennt : Bool) : Option Bool :=
  if !beteiligungAnDerselbenTat then none else some (!abgetrennt)

/-- **Beispiele (§ 34):** -/
theorem jggVerbindung34 :
    abtrennenZulaessig34 .nein false = .nein ∧ abtrennenZulaessig34 .nein true = .ja ∧ abtrennenZulaessig34 .offen false = .offen ∧
    gemeinsamZuFuehren34 true false = some true ∧ gemeinsamZuFuehren34 false false = none := by
  decide

/-! ## Weitere Randfälle -/

/-- Muster-Anklagetat: keine Katalogtat (Körperverletzung § 83). -/
private def jggMusterTat : Anklagetat :=
  { drohung := .freiheitsstrafeMonate 0 12, tatbestand := ⟨83, 0, none, none, none⟩, ausnuetzungAmtsstellung := .nein,
    betragCent := 0, vorsatzBetragCent := 0, bezugAufStaatsschutz := .nein, besondereBestimmung := none,
    finanzvergehen := false, wertabhaengigesVermoegensdelikt := .nein }

/-- **Sätze (§ 27 Abs 1 Z 1):** Katalogtat (Raub mit Todesfolge ist keine; Mord § 75), Beziehungsdelikt und besondere Bestimmung. -/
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
    geschworenengericht27 18 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some .ja ∧
    geschworenengericht27 17 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = some .ja ∧
    geschworenengericht27 16 ⟨2015, 12, 31⟩ Strafrahmen.zehnBisZwanzigOderLebenslang .nein = none ∧
    geschworeneBesetzung28 ⟨2015, 12, 31⟩ 4 2 = none ∧ schoeffenBesetzung28 ⟨2015, 12, 31⟩ 1 1 = none ∧
    oertlich29 16 ⟨2007, 12, 31⟩ true = none ∧ oertlich29 16 ⟨2008, 1, 1⟩ true = some .gewoehnlicherAufenthalt ∧
    oertlich29 16 ⟨2024, 1, 1⟩ false = some .nichtNach29 ∧ oertlich29 19 ⟨2024, 1, 1⟩ true = some .nichtNach29 := by
  decide

end AustrianLawLean.JGG.Zustaendigkeit
