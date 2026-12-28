import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.TKJHG.Auskunft

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Übergabe der Dokumentation und Aufbewahrung der Daten (§§ 17 Abs 4, 45 Abs 8)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Gesetzesnummer 20000550. Dokumentnummern: § 17 `LTI40045538` (ab
1. 2. 2021), § 45 `LTI40045551`; frühere Fassung von § 17 zum 1. 1. 2020: `LTI40035481`. Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 17 Abs 4: „Bei einem Wechsel der Zuständigkeit oder bei der Gewährung von Erziehungshilfen bei Gefahr im Verzug im Sinn des
§ 6 Abs. 4 ist die Dokumentation der bisherigen Leistungserbringung an den örtlich zuständigen Kinder- und Jugendhilfeträger zu
übergeben.“

§ 17 Abs 5 und 6 (Aufbewahrung der Dokumentation) stehen in `TKJHG.Auskunft`.

§ 45 Abs 8 Satz 1: „Personenbezogene Daten dürfen nur so lange aufbewahrt werden, als es für die Zwecke, für die sie verarbeitet
wurden, erforderlich ist.“

## Rechtsprechung

* Abfragen `TKJHG §17` und `TKJHG §45` (Vwgh, Lvwg): 0 Treffer in den Rechtssätzen (27. 12. 2026).

## Lesarten

* **Fristende.** Die Frist läuft ab dem 18. Geburtstag; der Tag, an dem die Jahre ablaufen, zählt mit (dieselbe Lesart wie
  `Auskunft.aufzubewahren`).
* **Ältere Akten.** § 50 enthält keine Übergangsregel für die 2021 eingefügten Fristen. Das Modell wendet sie auf alle heute
  vorhandenen Daten an und gibt für Entscheidungstage vor dem 1. 2. 2021 `none`.
* **Nicht genannte Fälle.** Wo keine Frist angeordnet ist, gibt `jahreDaten` `none`; das heißt nicht, dass nichts aufzubewahren
  wäre. Es gilt dann § 45 Abs 8 Satz 1 (so lange wie erforderlich).

## Befunde

* § 45 Abs 8 nennt für die personenbezogenen Daten die Hilfen eines sozialen Dienstes nicht, § 17 Abs 6 verlangt von der
  beauftragten Einrichtung dafür aber zehn Jahre Dokumentation (`daten_ohne_sozialen_dienst`).

## Geltungsbeginn

§ 45 Abs 8 in dieser Fassung seit 1. 2. 2021 (RIS). Die Fassung von § 17 zum 1. 1. 2020 enthielt keine
Aufbewahrungsfristen; für Entscheidungstage vor dem 1. 2. 2021 gibt `datenAufzubewahren` `none`. Die Übergabepflicht des § 17 Abs 4
stand schon in `LTI40035481`; `uebergabePflicht` rechnet ab der Stammfassung (20. 12. 2013).

## Nicht modelliert

* § 17 Abs 1 bis 3 (Inhalt der Dokumentation). § 17 Abs 5 und 6 und § 35 Abs 5 (Aufbewahrung, Adoption): `TKJHG.Auskunft`.
* § 45 Abs 1 bis 7 und 9 bis 11, § 46 (Datenarten, Abfragen und deren Protokoll), § 45 Abs 9 (keine zusätzlichen Unterlagen bei
  automatisierter Verarbeitung).
-/

-- Modultabelle: §§ 17 Abs 4, 45 Abs 8 TKJHG | `daten_ohne_sozialen_dienst`

namespace AustrianLawLean.TKJHG.Akten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was dem Kind oder jungen Erwachsenen gewährt wurde oder geschehen ist. -/
structure Leistungen where
  volleErziehung : Bool
  pflegeOderAdoptivkind : Bool
  gefaehrdungsmeldungOderAbklaerung : Bool
  psychologischerDienst : Bool
  unterstuetzungDerErziehung : Bool
  sozialerDienst : Bool
  deriving DecidableEq, Repr

/-- § 45 Abs 8 Satz 2 und 3: Aufbewahrungsjahre der personenbezogenen Daten ab dem 18. Geburtstag. -/
def jahreDaten (l : Leistungen) : Option Nat :=
  if l.volleErziehung || l.pflegeOderAdoptivkind then some 50
  else if l.gefaehrdungsmeldungOderAbklaerung || l.psychologischerDienst || l.unterstuetzungDerErziehung then some 10
  else none

/-- § 45 Abs 8 Satz 2 und 4: Sind die Unterlagen archivwürdig? Ja bei den 50-Jahres-Gründen; bei Unterstützung der Erziehung ist es
im Einzelfall zu prüfen (`offen`). Zu den übrigen Leistungen sagt die Bestimmung nichts (`none`). -/
def archivwuerdig (l : Leistungen) : Option Wertung :=
  if l.volleErziehung || l.pflegeOderAdoptivkind then some .ja
  else if l.unterstuetzungDerErziehung then some .offen
  else none

/-- § 45 Abs 8 Satz 2 und 3: Sind die personenbezogenen Daten am Tag `stichtag` noch aufzubewahren? Der letzte Tag zählt wie bei
`Auskunft.aufzubewahren` mit. `none`, wo keine Frist genannt ist, und vor dem 1. 2. 2021. -/
def datenAufzubewahren (stichtag geburt : Datum) (l : Leistungen) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then none
  else (jahreDaten l).map (fun n => Datum.le stichtag (Datum.plusJahre (Datum.plusJahre geburt 18) n))

/-- § 17 Abs 4: Ist die Dokumentation der bisherigen Leistungen an den zuständigen Träger zu übergeben? -/
def uebergabePflicht (stichtag : Datum) (zustaendigkeitswechsel erziehungshilfeBeiGefahrImVerzug : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then .offen
  else Wertung.ofBool (zustaendigkeitswechsel || erziehungshilfeBeiGefahrImVerzug)

/-! ## Sätze und Beispiele -/

/-- Nur ein sozialer Dienst: Die beauftragte Einrichtung hat die Dokumentation nach § 17 Abs 6 zehn Jahre aufzubewahren, für die
personenbezogenen Daten nennt § 45 Abs 8 keine Frist. -/
theorem daten_ohne_sozialen_dienst :
    Auskunft.jahre .beauftragt .sozialerDienst = some 10 ∧
    jahreDaten ⟨false, false, false, false, false, true⟩ = none := by decide

/-- Ausgewiesen (entfaltet `jahreDaten`): Die für personenbezogene Daten angeordnete Frist beträgt, wo eine genannt ist, 10 oder
50 Jahre. -/
theorem jahreDaten_nur_zehn_oder_fuenfzig (l : Leistungen) : jahreDaten l = none ∨ jahreDaten l = some 10 ∨
    jahreDaten l = some 50 := by
  obtain ⟨a, b, c, d, e, f⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

example :
    jahreDaten ⟨false, false, true, false, false, false⟩ = some 10 ∧
    jahreDaten ⟨true, false, false, false, false, false⟩ = some 50 ∧
    jahreDaten ⟨false, true, false, false, false, false⟩ = some 50 ∧
    archivwuerdig ⟨true, false, false, false, false, false⟩ = some .ja ∧
    archivwuerdig ⟨false, false, false, false, true, false⟩ = some .offen ∧
    archivwuerdig ⟨false, false, true, false, false, false⟩ = none := by decide

/-- Grenztage: geboren am 15. 6. 2010. Zehn Jahre ab dem 18. Geburtstag laufen bis einschließlich 15. 6. 2038. -/
example :
    datenAufzubewahren ⟨2038, 6, 15⟩ ⟨2010, 6, 15⟩ ⟨false, false, true, false, false, false⟩ = some true ∧
    datenAufzubewahren ⟨2038, 6, 16⟩ ⟨2010, 6, 15⟩ ⟨false, false, true, false, false, false⟩ = some false ∧
    datenAufzubewahren ⟨2026, 1, 1⟩ ⟨2010, 6, 15⟩ ⟨false, false, false, false, false, true⟩ = none ∧
    datenAufzubewahren ⟨2021, 1, 31⟩ ⟨2010, 6, 15⟩ ⟨true, false, false, false, false, false⟩ = none ∧
    uebergabePflicht ⟨2026, 1, 1⟩ true false = .ja ∧ uebergabePflicht ⟨2026, 1, 1⟩ false true = .ja ∧
    uebergabePflicht ⟨2026, 1, 1⟩ false false = .nein ∧ uebergabePflicht ⟨2013, 12, 19⟩ true true = .offen := by decide +kernel

end AustrianLawLean.TKJHG.Akten
