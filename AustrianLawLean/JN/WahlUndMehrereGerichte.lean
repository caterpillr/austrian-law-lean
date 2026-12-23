import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Ehegerichtsstand
import AustrianLawLean.JN.WahlgerichtsstandNetzUndReise

/-!
# Klagen aus dem Ehe- und Partnerschaftsverhältnis und mehrere Gerichtsstände (§§ 100, 102, 103 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 100 (`NOR40112807`), § 102 (`NOR12020891`), § 103 (`NOR12020892`).

Zitate:
* **§ 100 JN:**
  * § 100: „Das im § 76 Abs. 1 bezeichnete Gericht ist auch für andere Klagen wegen nicht rein vermögensrechtlicher Streitigkeiten aus dem Eheverhältnis oder aus der eingetragenen Partnerschaft zuständig.“
* **§ 102 JN:**
  * § 102: „Unter mehreren zuständigen Gerichten hat der Kläger die Wahl; dieselbe ist mit der Zustellung der Klage an den Beklagten vollzogen.“
* **§ 103 JN:**
  * § 103 Abs 1 Satz 1: „Ist jemand bei dem Bezirksgericht an einem Ort zu klagen, wo mehrere Bezirksgerichte eingerichtet sind, so ist die Klage bei demjenigen Bezirksgericht anzubringen, in dessen Sprengel der Beklagte seinen Wohnsitz, seinen gewöhnlichen Aufenthalt oder – ist keines der Fall – seinen Aufenthalt hat.“
  * § 103 Abs 1 Satz 2: „Wenn hingegen der Beklagte an diesem Orte sich nicht wirklich aufhält, so hat der Kläger zwischen den mehreren Bezirksgerichten die Wahl (§. 102).“
  * § 103 Abs 2: „Bestehen am Sitz einer zur Vertretung eines Minderjährigen berufenen Bezirksverwaltungsbehörde oder einer zur Anstalts- oder Vereinsvormundschaft berufenen Stelle mehrere Bezirksgerichte, so ist für Klagen, die von der betreffenden Stelle in Vertretung des Minderjährigen bei einem Bezirksgericht erhoben werden, auch das Bezirksgericht zuständig, in dessen Sprengel die die Vertretung besorgende Stelle ihren Sitz hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** § 100 in dieser Fassung seit 1. Jänner 2010 (Art. 79 BGBl. I Nr. 135/2009: mit der eingetragenen Partnerschaft). Von 1987 bis
2009 nannte er nur das Eheverhältnis (`NOR12020889`); welche Fassung des § 76 Abs 1 damals galt, ist nicht berechnet. § 102 seit 1898,
§ 103 seit 1. Mai 1983 (Fassungsdaten des RIS).

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 100 (7 Treffer), § 102 (2), § 103 (0). Nicht abgefragt: VwGH und VfGH.

* § 102, OGH **RS0134535** (`ECLI:AT:OGH0002:2023:RS0134535`, 1Nc86/23x): »Wird ein einheitlicher Schaden geltend gemacht und bezieht sich das behauptete schuldhafte Verhalten (eines Organs) auf mehrere Gerichtshofsprengel, ist jedes Landesgericht zuständig, in dessen Sprengel die Rechtsverletzung ebenfalls stattgefunden hat.« Einordnung: Zur Wahl unter mehreren Gerichten; bestätigt die Wahl des Klägers.
* § 102, OGH **RS0045041** (`ECLI:AT:OGH0002:1990:RS0045041`, 3Ob609/89): »Die Vereinbarung eines Schiedsgerichts begründet im Zweifel keine bloße Wahlzuständigkeit.« Einordnung: Zur Auslegung einer Schiedsvereinbarung, nicht zur Bindung an die Wahl nach § 102; nicht modelliert.

Die Treffer zu § 100 betreffen überwiegend den früheren § 100 (vor 1983 und 1985) und sind nicht herangezogen.

## Spannungen

**Wortlautfragen ohne belegtes Auseinandergehen:**

* § 103 Abs 1 sagt ‚an diesem Orte sich nicht wirklich aufhält‘ für die Wahl. Das Modell liest das als: weder Wohnsitz noch gewöhnlicher
  noch sonstiger Aufenthalt in einem der Sprengel.

## Befunde

* § 100 verweist auf das Gericht des § 76 Abs 1; dessen Kette ist in `JN.Ehegerichtsstand` berechnet.
* § 102: Vor der Zustellung ist die Wahl noch nicht vollzogen.

## Annahmen

* Die Sprengel in § 103 sind nur die der Bezirksgerichte des einen Ortes.

## Nicht modelliert

Welche Streitigkeiten nicht rein vermögensrechtlich sind; der Vorrang unionsrechtlicher Zuständigkeiten in Ehesachen; die Wirkung der
Streitanhängigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 100, 102 und 103 JN, OGH RS0134535 | `jnKlageAusEhe`, `jnBezirksgerichtsWahl`

namespace AustrianLawLean.JN.WahlUndMehrereGerichte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.JN.Ehegerichtsstand (Ehelage Zustaendiges gerichtsstand76)
open AustrianLawLean.JN.WahlgerichtsstandNetzUndReise (Angebot angebotBei)

/-! ## § 100 -/

/-- Ergebnis zu § 100. -/
inductive Ergebnis100 where
  | gericht (z : Zustaendiges)
  /-- Keine Klage des § 100. -/
  | nichtErfasst
  | offen
  | nichtInKraft
  deriving DecidableEq, Repr

/-- § 100: Das Gericht des § 76 Abs 1 auch für andere Klagen wegen nicht rein vermögensrechtlicher Streitigkeiten aus dem Ehe- oder
Partnerschaftsverhältnis.
@key 10001697/p100/t1 -/
def klageAusEhe (klageAm : Datum) (partnerschaft : Bool) (ausVerhaeltnis nichtReinVermoegensrechtlich : Wertung) (l : Ehelage) : Ergebnis100 :=
  if Datum.lt klageAm ⟨2010, 1, 1⟩ then (if partnerschaft then .nichtInKraft else .offen)
  else match ausVerhaeltnis.und nichtReinVermoegensrechtlich with
    | .ja => .gericht (gerichtsstand76 l)
    | .nein => .nichtErfasst
    | .offen => .offen

theorem jnKlageAusEhe :
    klageAusEhe ⟨2010, 1, 1⟩ true .ja .ja ⟨false, [3], [3], []⟩ = .gericht (.sprengel [3]) ∧
      klageAusEhe ⟨2009, 12, 31⟩ true .ja .ja ⟨false, [3], [3], []⟩ = .nichtInKraft ∧
      klageAusEhe ⟨2009, 12, 31⟩ false .ja .ja ⟨false, [3], [3], []⟩ = .offen ∧
      klageAusEhe ⟨2026, 1, 1⟩ false .ja .nein ⟨false, [3], [3], []⟩ = .nichtErfasst ∧
      klageAusEhe ⟨2026, 1, 1⟩ false .offen .ja ⟨false, [3], [3], []⟩ = .offen ∧
      klageAusEhe ⟨2026, 1, 1⟩ false .ja .ja ⟨false, [], [], []⟩ = .gericht .innereStadtWien := by decide

/-! ## § 102 -/

inductive Wahlstand where
  | nichtZustaendig
  /-- Noch nicht vollzogen; die klagende Partei ist nicht gebunden. -/
  | nochNichtVollzogen
  | vollzogen
  deriving DecidableEq, Repr

/-- § 102: Unter mehreren zuständigen Gerichten hat die klagende Partei die Wahl; vollzogen mit der Zustellung der Klage.
@key 10001697/p102/t1 -/
def wahl (zustaendig : List Nat) (gewaehlt : Nat) (zugestellt : Bool) : Wahlstand :=
  if !zustaendig.contains gewaehlt then .nichtZustaendig else if zugestellt then .vollzogen else .nochNichtVollzogen

theorem jnWahlErstMitZustellung :
    wahl [1, 2] 2 false = .nochNichtVollzogen ∧ wahl [1, 2] 2 true = .vollzogen ∧ wahl [1, 2] 3 true = .nichtZustaendig := by decide

/-! ## § 103 -/

/-- § 103 Abs 1: Welches Bezirksgericht an einem Ort mit mehreren? `bezirke` sind die Sprengel des Ortes. Erst Wohnsitz und
gewöhnlicher Aufenthalt, sonst Aufenthalt; hält sich die beklagte Person nicht dort auf, hat die klagende die Wahl.
@key 10001697/p103/abs1/satz1
@key 10001697/p103/abs1/satz2
@key 10001697/p103/abs1/satz3 -/
def bezirksgerichtAmOrt (bezirke wohnsitz gewoehnlich aufenthalt : List Nat) : Angebot :=
  let an := fun (l : List Nat) => l.filter bezirke.contains
  let erste := (an wohnsitz ++ an gewoehnlich).eraseDups
  if erste ≠ [] then .gerichte erste
  else if an aufenthalt ≠ [] then .gerichte (an aufenthalt)
  else angebotBei .ja bezirke

/-- § 103 Abs 2: Klagen der Bezirksverwaltungsbehörde oder einer zur Vormundschaft berufenen Stelle für das minderjährige Kind auch beim
Bezirksgericht am Sitz der Stelle.
@key 10001697/p103/abs2 -/
def mitVertretungsstelle (grund : Angebot) (klageDurchStelleFuerMinderjaehrigen : Bool) (sitzSprengel : Nat) (bezirkeAmSitz : List Nat) : Angebot :=
  match grund with
  | .gerichte s =>
    if klageDurchStelleFuerMinderjaehrigen && bezirkeAmSitz.length > 1 && bezirkeAmSitz.contains sitzSprengel then
      .gerichte (s ++ [sitzSprengel]).eraseDups
    else .gerichte s
  | a => a

theorem jnBezirksgerichtsWahl :
    bezirksgerichtAmOrt [1, 2, 3] [2] [] [3] = .gerichte [2] ∧ bezirksgerichtAmOrt [1, 2, 3] [] [] [3] = .gerichte [3] ∧
      bezirksgerichtAmOrt [1, 2, 3] [9] [] [] = .gerichte [1, 2, 3] ∧ bezirksgerichtAmOrt [1, 2] [1] [2] [] = .gerichte [1, 2] := by decide

theorem jnVertretungsstelle :
    mitVertretungsstelle (.gerichte [1]) true 2 [1, 2] = .gerichte [1, 2] ∧ mitVertretungsstelle (.gerichte [1]) false 2 [1, 2] = .gerichte [1] ∧
      mitVertretungsstelle (.gerichte [1]) true 2 [2] = .gerichte [1] ∧ mitVertretungsstelle .keiner true 2 [1, 2] = .keiner := by decide

end AustrianLawLean.JN.WahlUndMehrereGerichte
