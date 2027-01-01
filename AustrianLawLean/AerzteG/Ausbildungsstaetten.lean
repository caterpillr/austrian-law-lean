import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Anerkennung von Ausbildungsstätten und Stellen (§§ 9, 10)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 9 (`NOR40279697`), § 10 (`NOR40279698`).
Geltung: § 9 Abs 2 Z 4 und § 10 Abs 2 Z 4 in dieser Fassung seit 1. August 2026 (§ 254c Abs 4), § 9 insgesamt seit
1. Juni 2026 (§ 263 Abs 3). Frühere Fassungen rechnet das Modul nicht.

Zitate:
* **§ 9 Abs 3 Satz 3:** „Die Zahl der in einer Ausbildungsstätte festgesetzten Ausbildungsstellen für die Ausbildung zur
  Fachärztin/zum Facharzt für Allgemeinmedizin und Familienmedizin darf die Zahl der dort beschäftigten
  Fachärztinnen/Fachärzte nicht überschreiten.“
* **§ 9 Abs 7 Satz 1:** „ist nur auf Antrag und nur für einen Zeitraum von höchstens einem Jahr ab Antragstellung
  zulässig.“
* **§ 10 Abs 4 Satz 1** (Auszug): „mindestens eine Fachärztin/ein Facharzt des betreffenden Sonderfachs in
  Vollzeitbeschäftigung (oder mehrere teilzeitbeschäftigte Fachärztinnen/Fachärzte im Ausmaß eines
  Vollzeitäquivalents) zu beschäftigen.“

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027; auch unter „ÄrzteG §N“ gesucht, dort nur Treffer zu älteren Ärztegesetzen mit anderer
Zählung): zu §§ 9 und 10 je 0 Treffer. VwGH, Rechtssätze zu Ro 2022/11/0008 gelesen:
* **VwGH Ro 2022/11/0008** (`ECLI:AT:VWGH:2023:RO2022110008.J06`): »Es ist davon auszugehen, dass es sich bei "sonstigen
  Organisationseinheiten" einer Krankenanstalt, die gemäß § 10 Abs. 1 ÄrzteG 1998 als Ausbildungsstätte anerkannt werden können, um
  Organisationseinheiten einer über Abteilungen verfügenden und somit bettenführenden Krankenanstalt handeln muss«.
* **VwGH Ro 2022/11/0008** (`ECLI:AT:VWGH:2023:RO2022110008.J05`): Selbständige Ambulatorien können als Ausbildungsstätte nur
  nach § 10 Abs 1 Z 3 anerkannt werden, nicht nach Z 1; das Modell führt sie als eigene Einrichtungsart.

Nicht gelesen: die übrigen Treffer zu § 10, darunter Ro 2019/11/0003 (Zuständigkeit).

## Spannungen

### § 13c Abs 2 verweist für das Verzeichnis auf § 9 Abs 9

**Art:** Wortlaut. **Wortlaut:** § 13c Abs 2 nennt die Verzeichnisse „gemäß § 9 Abs. 9“; das Verzeichnis steht in
§ 9 Abs 8, Abs 9 regelt das Einvernehmen mit dem Bundesminister für Bildung. **Modell:** Das Modell rechnet das
Verzeichnis nicht.

### Rückwirkende Anerkennung: „ab Antragstellung“

**Art:** Wortlaut. **Wortlaut:** „nur für einen Zeitraum von höchstens einem Jahr ab Antragstellung“. **Modell:** Lesart:
Der Zeitraum liegt vor dem Antrag; die Anerkennung wirkt höchstens ein Jahr zurück (`rueckwirkungZulaessig`).

## Annahmen

* Ob die Ausbildungsstätte die Voraussetzungen erfüllt, ist Wertung (Leistungsspektrum) oder Angabe.
* Das Vollzeitäquivalent ist eine ganze Zahl der Vollzeitäquivalente (die Teile abgerundet), weil jede Ausbildungsstelle
  mindestens ein ganzes verlangt.

## Nicht modelliert

* Die Schablonen, Leistungszahlen und Richtzahlen (§ 9 Abs 3b, 3c, § 10 Abs 4b, 4c), ihr Nachweis und das
  Definitionenhandbuch.
* Das Verzeichnis und seine Veröffentlichung, das Einvernehmen mit dem Bundesminister für Bildung oder Wissenschaft.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p9/abs3a: Antragspflicht und Unterlagen des Trägers; Verfahren ohne Rechengröße`
* `@nicht-modelliert 10011138/p9/abs3b: Form des Nachweises mit Schablonen und Leistungszahlen; die Richtzahlen stehen in der nicht gelesenen Verordnung`
* `@nicht-modelliert 10011138/p9/abs3c: Herkunft der Leistungszahlen (DIAG, Trägerdaten) und Bereitstellung durch den Minister`
* `@nicht-modelliert 10011138/p9/abs8: Aufnahme in das Verzeichnis und Veröffentlichung`
* `@nicht-modelliert 10011138/p9/abs9: Einvernehmen mit dem Bundesminister für Universitätseinrichtungen`
* `@nicht-modelliert 10011138/p9/abs11: Unterlagen zur abteilungsübergreifenden Tätigkeit; Verfahren ohne Rechengröße`
* `@nicht-modelliert 10011138/p9/abs10/satz3: „sinngemäß“ gelten die sonstigen Bestimmungen und die Wahrung der Qualität`
* `@nicht-modelliert 10011138/p9/abs10/satz4: Verordnungsermächtigung für die durch Konsiliarärzte vermittelbaren Fachgebiete`
* `@nicht-modelliert 10011138/p10/abs4a: Antragspflicht und Unterlagen des Trägers`
* `@nicht-modelliert 10011138/p10/abs4b: Form des Nachweises mit Schablonen und Leistungszahlen; die Richtzahlen stehen in der nicht gelesenen Verordnung`
* `@nicht-modelliert 10011138/p10/abs4c: Herkunft der Leistungszahlen und Bereitstellung durch den Minister`
* `@nicht-modelliert 10011138/p10/abs5/satz2: Verordnungsermächtigung für Begleitmaßnahmen`
* `@nicht-modelliert 10011138/p10/abs11: Aufnahme in das Verzeichnis und Veröffentlichung`
* `@nicht-modelliert 10011138/p10/abs12: Einvernehmen mit dem Bundesminister für Universitätseinrichtungen`
* `@nicht-modelliert 10011138/p10/abs13: Unterlagen zur abteilungsübergreifenden Tätigkeit`
-/

-- Modultabelle: §§ 9, 10 ÄrzteG (Anerkennung, Stellenzahl, Rücknahme, Rückwirkung, Konsiliararzt) | `aerzteg_stellen_allgemeinmedizin_deckel`, `aerzteg_rueckwirkung_ein_jahr`, `aerzteg_stelle_braucht_vollzeit_facharzt`

namespace AustrianLawLean.AerzteG.Ausbildungsstaetten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Einrichtungen, die als Ausbildungsstätte anerkannt werden können (§ 9 Abs 1, § 10 Abs 1). -/
inductive Einrichtung where
  /-- Abteilung oder Organisationseinheit einer Krankenanstalt, einschließlich Universitätsklinik, oder einer
      medizinischen Universität; bei § 9 einschließlich der Zentralen Ambulanten Erstversorgung. -/
  | abteilung
  /-- Sonderkrankenanstalt. -/
  | sonderkrankenanstalt
  /-- Gruppenpraxis oder selbständiges Ambulatorium (nur § 10, bestimmte Fächer). -/
  | gruppenpraxisOderAmbulatorium (fachGeeignet : Bool)
  /-- Untersuchungsanstalt der Gesundheitsverwaltung (nur § 10). -/
  | untersuchungsanstalt
  /-- Arbeitsmedizinisches Zentrum nach § 80 ASchG (nur § 10). -/
  | arbeitsmedizinischesZentrum
  /-- Anstalt für die Unterbringung geistig abnormer oder entwöhnungsbedürftiger Rechtsbrecher. -/
  | massnahmenanstalt
  /-- Krankenabteilung in einer Justizanstalt. -/
  | justizkrankenabteilung
  /-- Andere Einrichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p9/abs1
    § 9 Abs 1: Kann diese Einrichtung Ausbildungsstätte für die Allgemeinmedizin sein? Anerkannt muss sie zusätzlich
    sein. -/
def kommtAlsStaette9 : Einrichtung → Bool
  | .abteilung | .sonderkrankenanstalt | .massnahmenanstalt | .justizkrankenabteilung => true
  | _ => false

/-- @key 10011138/p10/abs1
    § 10 Abs 1: Kann diese Einrichtung Ausbildungsstätte für ein Sonderfach sein? Gruppenpraxen und Ambulatorien nur für
    die genannten Fächer. -/
def kommtAlsStaette10 : Einrichtung → Bool
  | .andere => false
  | .gruppenpraxisOderAmbulatorium f => f
  | _ => true

/-- Die Voraussetzungen des Abs 2 Z 1 bis 5 (§ 9 und § 10). -/
structure Voraussetzungen where
  /-- Z 1: fachärztlicher Dienst unter Leitung eines Facharztes (bei § 10 des Sonderfaches, sonst mit betrautem
      Facharzt), Leiter oder Vertreter während der Kernarbeitszeit anwesend. -/
  fachaerztlicherDienst : Bool
  /-- Z 2: ausreichendes Leistungsspektrum (Wertung). -/
  leistungsspektrum : Wertung
  /-- Z 3: erforderliche fachliche Einrichtungen, Geräte, Lehr- und Untersuchungsmaterial. -/
  ausstattung : Bool
  /-- Sind pflegerische Leistungen zu erbringen? -/
  pflegerischeLeistungen : Bool
  /-- Z 4: Pflegedienst, der die Tätigkeiten des § 15 Abs 5 GuKG gewährleistet (nur wenn pflegerische Leistungen). -/
  pflegedienst : Bool
  /-- Z 5: schriftliches Ausbildungskonzept. -/
  ausbildungskonzept : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p9/abs2, 10011138/p10/abs2
    § 9 Abs 2 und § 10 Abs 2: Die Anerkennung ist zu erteilen, wenn alle Voraussetzungen nachweislich gewährleistet
    sind. -/
def anerkennungsvoraussetzungen (v : Voraussetzungen) : Wertung :=
  if !v.fachaerztlicherDienst || !v.ausstattung || (v.pflegerischeLeistungen && !v.pflegedienst) ||
      !v.ausbildungskonzept then .nein
  else v.leistungsspektrum

/-- @key 10011138/p9/abs3/satz3
    § 9 Abs 3: Die Zahl der Ausbildungsstellen darf die Zahl der dort beschäftigten Fachärzte nicht überschreiten. -/
def stellenDeckel9 (stellen fachaerzte : Nat) : Bool :=
  decide (stellen ≤ fachaerzte)

/-- @key 10011138/p9/abs3/satz1, 10011138/p9/abs3/satz2, 10011138/p10/abs3
    § 9 Abs 3 und § 10 Abs 3: Stellen werden gleichzeitig mit der Anerkennung festgesetzt; ohne Anerkennung darf keine
    Stelle festgesetzt sein, mit Anerkennung sagt die Stelle nicht, wie viele (Bemessung nach Ärzten, Betten,
    Leistungen). -/
def stellenFestsetzung (anerkannt : Bool) (stellen : Nat) : Wertung :=
  if !anerkannt && decide (0 < stellen) then .nein else .offen

/-- @key 10011138/p10/abs4, 10011138/p10/abs5/satz1
    § 10 Abs 4 und 5: Jede Stelle braucht mindestens ein Vollzeitäquivalent Facharzt des Sonderfaches (auch der
    Ausbildungsverantwortliche zählt). Davon kann die Verordnung für bestimmte Fächer absehen, außer wenn nur eine
    einzige Stelle angestrebt wird (Lesart: wenn es insgesamt bei einer Stelle bliebe). -/
def stellenDeckel10 (stellen vzaeFachaerzte : Nat) (verordnungAusnahme : Bool) : Bool :=
  decide (stellen ≤ vzaeFachaerzte) || (verordnungAusnahme && decide (stellen ≠ 1))

/-- Die Tatbestände der Rücknahme oder Einschränkung (§ 9 Abs 5, § 10 Abs 8). -/
structure Mangel where
  /-- Z 1: Voraussetzungen schon ursprünglich nicht gegeben. -/
  urspruenglich : Bool
  /-- Z 2: teilweise oder ganz weggefallen. -/
  weggefallen : Bool
  /-- Z 3: Tatsachen zeigen, dass die Anforderungen nicht oder nicht mehr erfüllt werden. -/
  anforderungenNichtErfuellt : Bool
  /-- Z 4: Veränderungen im Versorgungsauftrag, in der Leistungsstatistik oder Ausstattung, die die Ausbildung nicht
      mehr gewährleisten. -/
  veraenderungen : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p9/abs5/satz1, 10011138/p9/abs5/s1/satz1, 10011138/p9/abs5/z1, 10011138/p9/abs5/z2, 10011138/p9/abs5/z3, 10011138/p9/abs5/z4, 10011138/p10/abs8/satz1, 10011138/p10/abs8/s1/satz1, 10011138/p10/abs8/z1, 10011138/p10/abs8/z2, 10011138/p10/abs8/z3, 10011138/p10/abs8/z4
    § 9 Abs 5 und § 10 Abs 8: Ist die Anerkennung (sinngemäß die Stellenzahl) zurückzunehmen oder einzuschränken? -/
def ruecknahmePflicht (m : Mangel) : Bool :=
  m.urspruenglich || m.weggefallen || m.anforderungenNichtErfuellt || m.veraenderungen

/-- @key 10011138/p9/abs5/s1/satz2, 10011138/p10/abs8/s1/satz2
    § 9 Abs 5 und § 10 Abs 8: Bei einer Umstrukturierung muss der Träger sie unverzüglich schriftlich bekanntgeben; die
    Anerkennung bleibt, wenn die Voraussetzungen weiter erfüllt sind; sonst sagt die Stelle nichts. Erster Wert: Steht die
    Bekanntgabe noch aus? Zweiter Wert: Bleibt die Anerkennung? -/
def umstrukturierung (bekanntgegeben voraussetzungenErfuellt : Bool) : Bool × Wertung :=
  (!bekanntgegeben, if voraussetzungenErfuellt then .ja else .offen)

/-- @key 10011138/p9/abs4, 10011138/p10/abs6
    § 9 Abs 4 und § 10 Abs 6: Auflagen und Bedingungen sind zu setzen, wenn sie für gesetzmäßige Ausbildung, Niveau oder
    Voraussetzungen geboten sind. -/
def auflagenPflicht (gebotenFuerAusbildung gebotenFuerNiveau gebotenFuerVoraussetzungen : Wertung) : Wertung :=
  Wertung.oder gebotenFuerAusbildung (Wertung.oder gebotenFuerNiveau gebotenFuerVoraussetzungen)

/-- @key 10011138/p9/abs6, 10011138/p10/abs9
    § 9 Abs 6 und § 10 Abs 9: Einschränkung des Anerkennungsausmaßes möglich, wenn nicht das gesamte Gebiet umfasst ist
    oder die Leistungen nicht alles vermitteln; nicht für Gruppenpraxen und Ambulatorien (§ 10 Abs 1 Z 3). -/
def einschraenkungMoeglich (gesamtesGebiet leistungenGenuegen gruppenpraxisOderAmbulatorium : Bool) : Bool :=
  (!gesamtesGebiet || !leistungenGenuegen) && !gruppenpraxisOderAmbulatorium

/-- @key 10011138/p9/abs7, 10011138/p10/abs10
    § 9 Abs 7 und § 10 Abs 10: Eine rückwirkende Anerkennung oder Stelle nur auf Antrag, höchstens ein Jahr (Lesart:
    zurück vom Antrag) und nur, wenn die Voraussetzungen ununterbrochen vorlagen. -/
def rueckwirkungZulaessig (antrag : Bool) (antragstag beginnWirkung : Datum) (ununterbrochen : Bool) : Bool :=
  antrag && Datum.le antragstag (Datum.plusJahre beginnWirkung 1) && ununterbrochen

/-- @key 10011138/p9/abs10/satz1, 10011138/p9/abs10/satz2
    § 9 Abs 10: Eine Konsiliarärztin mit durchschnittlich 20 Wochenstunden (Lesart: mindestens) kann die Anerkennung einer
    Abteilung ersetzen, wenn die Krankenanstalt schon eine Ausbildungsstätte hat und auf dem Teil des Fachgebiets
    Ausbildung von mindestens 30 Wochenstunden gewährleistet ist; je Konsiliarärztin eine Stelle. -/
def konsiliarErsetzt (wochenstundenAnwesenheit : Nat) (hatBereitsStaette : Bool) (ausbildungsstunden : Nat) : Bool :=
  decide (20 ≤ wochenstundenAnwesenheit) && hatBereitsStaette && decide (30 ≤ ausbildungsstunden)

/-- @key 10011138/p9/abs10/satz5
    § 9 Abs 10 Satz 5: Ist die Konsiliarärztin auch Lehrpraxisinhaberin oder Gesellschafterin einer Lehrgruppenpraxis,
    darf die Turnusärztin auch dort tätig werden. -/
def konsiliarLehrpraxisTaetigkeit (inhaberinOderGesellschafterin : Bool) : Wertung :=
  if inhaberinOderGesellschafterin then .ja else .offen

/-- Allgemeinmedizin: Ausbildungsstellen höchstens so viele wie beschäftigte Fachärzte. -/
theorem aerzteg_stellen_allgemeinmedizin_deckel :
    stellenDeckel9 4 4 = true ∧ stellenDeckel9 5 4 = false := by
  decide

/-- Jede Stelle im Sonderfach braucht ein Vollzeitäquivalent; die Verordnungsausnahme hilft nicht bei nur einer Stelle. -/
theorem aerzteg_stelle_braucht_vollzeit_facharzt :
    stellenDeckel10 3 3 false = true ∧ stellenDeckel10 3 2 false = false ∧ stellenDeckel10 3 2 true = true ∧
    stellenDeckel10 1 0 true = false ∧ stellenDeckel10 2 1 true = true := by
  decide

/-- Rückwirkung höchstens ein Jahr, nur auf Antrag und ohne Unterbrechung. -/
theorem aerzteg_rueckwirkung_ein_jahr :
    rueckwirkungZulaessig true ⟨2027, 3, 15⟩ ⟨2026, 3, 15⟩ true = true ∧
    rueckwirkungZulaessig true ⟨2027, 3, 15⟩ ⟨2026, 3, 14⟩ true = false ∧
    rueckwirkungZulaessig false ⟨2027, 3, 15⟩ ⟨2026, 3, 15⟩ true = false ∧
    rueckwirkungZulaessig true ⟨2027, 3, 15⟩ ⟨2026, 3, 15⟩ false = false := by
  decide

/-- Beispiel: alle Voraussetzungen erfüllt. -/
def vorausErfuellt : Voraussetzungen :=
  { fachaerztlicherDienst := true, leistungsspektrum := .ja, ausstattung := true, pflegerischeLeistungen := true,
    pflegedienst := true, ausbildungskonzept := true }

example :
    anerkennungsvoraussetzungen vorausErfuellt = .ja ∧
    anerkennungsvoraussetzungen { vorausErfuellt with fachaerztlicherDienst := false } = .nein ∧
    anerkennungsvoraussetzungen { vorausErfuellt with ausstattung := false } = .nein ∧
    anerkennungsvoraussetzungen { vorausErfuellt with pflegedienst := false } = .nein ∧
    anerkennungsvoraussetzungen { vorausErfuellt with pflegedienst := false, pflegerischeLeistungen := false } = .ja ∧
    anerkennungsvoraussetzungen { vorausErfuellt with ausbildungskonzept := false } = .nein ∧
    anerkennungsvoraussetzungen { vorausErfuellt with leistungsspektrum := .offen } = .offen ∧
    stellenFestsetzung false 1 = .nein ∧ stellenFestsetzung false 0 = .offen ∧ stellenFestsetzung true 3 = .offen := by
  decide

example :
    kommtAlsStaette9 .abteilung = true ∧ kommtAlsStaette9 .sonderkrankenanstalt = true ∧
    kommtAlsStaette9 .massnahmenanstalt = true ∧ kommtAlsStaette9 .justizkrankenabteilung = true ∧
    kommtAlsStaette9 .untersuchungsanstalt = false ∧ kommtAlsStaette10 .untersuchungsanstalt = true ∧
    kommtAlsStaette10 .arbeitsmedizinischesZentrum = true ∧ kommtAlsStaette10 .abteilung = true ∧
    kommtAlsStaette10 (.gruppenpraxisOderAmbulatorium true) = true ∧
    kommtAlsStaette10 (.gruppenpraxisOderAmbulatorium false) = false ∧ kommtAlsStaette10 .andere = false := by
  decide

example :
    ruecknahmePflicht ⟨false, false, false, false⟩ = false ∧ ruecknahmePflicht ⟨true, false, false, false⟩ = true ∧
    ruecknahmePflicht ⟨false, true, false, false⟩ = true ∧ ruecknahmePflicht ⟨false, false, true, false⟩ = true ∧
    ruecknahmePflicht ⟨false, false, false, true⟩ = true ∧
    umstrukturierung true true = (false, .ja) ∧ umstrukturierung false true = (true, .ja) ∧ umstrukturierung true false = (false, .offen) ∧
    auflagenPflicht .nein .nein .nein = .nein ∧ auflagenPflicht .nein .ja .nein = .ja ∧
    auflagenPflicht .nein .nein .ja = .ja ∧ auflagenPflicht .ja .nein .nein = .ja ∧
    einschraenkungMoeglich false true false = true ∧ einschraenkungMoeglich true false false = true ∧
    einschraenkungMoeglich true true false = false ∧ einschraenkungMoeglich false false true = false ∧
    konsiliarErsetzt 20 true 30 = true ∧ konsiliarErsetzt 19 true 30 = false ∧ konsiliarErsetzt 20 false 30 = false ∧
    konsiliarErsetzt 20 true 29 = false ∧
    konsiliarLehrpraxisTaetigkeit true = .ja ∧ konsiliarLehrpraxisTaetigkeit false = .offen := by
  decide

end AustrianLawLean.AerzteG.Ausbildungsstaetten
