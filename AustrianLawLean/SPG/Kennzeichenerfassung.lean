import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Darf die Polizei automatisch Autokennzeichen erfassen? (§ 54 Abs 4b SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 54 (`NOR40263021`) in Kraft ab 23. Juli 2024.

* **Wofür:** Nur zur Fahndung. Die Polizei darf dafür verdeckt Kennzeichen, Type, Marke und Farbe von Autos erfassen.
* **Menschen im Bild:** Sie müssen ohne unnötige Verzögerung unkenntlich gemacht werden.
* **Kein Treffer:** Die Daten sind zu löschen.
* **Länger am selben Ort:** Mehr als 72 Stunden in einer Woche gehen nur an Routen des internationalen Durchzugsverkehrs oder nach einer Risikoanalyse.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 54 SPG.

* **VfGH G72/2019 ua** (Dokumentnummer `JFR_20191211_19G00072_01`): Die frühere Fassung war verfassungswidrig. Sie erfasste Daten »fast ausschließlich von Personen«, die dazu keinen Anlass gegeben haben, und erlaubte Rückschlüsse auf »das Bewegungsverhalten und die persönlichen Vorlieben einer Person«. Aufgehoben wurden § 54 Abs 4b und § 57 Abs 2a. Zur neuen Fassung seit 2024 fand sich keine Entscheidung.

## Befunde

* **Abgleich nur mit dem Kennzeichen** (`spg_kennzeichen_abgleich`): Type, Marke und Farbe darf die Polizei erfassen, aber nicht automatisch mit den Fahndungslisten abgleichen.
* **Sechs Wochen, dann neu prüfen** (`spg_kennzeichen_ort`): So lange gilt eine Risikoanalyse höchstens. Ob danach eine neue zum selben Ergebnis kommen darf, sagt das Gesetz nicht.

## Auslegung

* **Innerhalb einer Woche:** Das Modell bekommt die Stunden am selben Ort in einer Woche als Eingabe. Genau 72 Stunden sind noch nicht länger als 72 Stunden.
* **Löschen:** Für Daten ohne Treffer nennt Abs 4b keine Frist. Das Modell sagt nur, dass sie zu löschen sind.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 23. Juli 2024; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* Abschnittskontrollen und Radarkameras (§§ 98a ff StVO).
* Die Protokollierung der Abfragen (`SPG/Richtigstellung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 54 Abs 4b SPG; VfGH G72/2019 | `spg_kennzeichen_erfassen`, `spg_kennzeichen_abgleich`, `spg_kennzeichen_ort`, `spg_kennzeichen_loeschen`

namespace AustrianLawLean.SPG.Kennzeichenerfassung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Ein Merkmal des Fahrzeugs. -/
inductive Merkmal where
  | kennzeichen
  | type
  | marke
  | farbe
  deriving DecidableEq, Repr

/-- § 54 Abs 4b Satz 1 und 2: Darf die Polizei so erfassen? `personImBild`: Das System erfasst auch Personen. `vermeidbar`: Das wäre technisch auszuschließen. `unkenntlich`: Die Personen werden ohne unnötigen Verzug und nicht rückführbar unkenntlich gemacht.
    * @key p54/abs4b/satz1
    * @key p54/abs4b/satz2 -/
def darfErfassen (zurFahndung : Bool) (personImBild vermeidbar unkenntlich : Wertung) : Wertung :=
  und (ofBool zurFahndung) (oder (nicht personImBild) (und (nicht vermeidbar) unkenntlich))

/-- § 54 Abs 4b Satz 3: Darf dieses Merkmal automatisch mit den Fahndungslisten abgeglichen werden? `sofort`: zeitlich unmittelbar nach der Erfassung.
    * @key p54/abs4b/satz3 -/
def darfAbgleichen (sofort : Bool) : Merkmal → Bool
  | .kennzeichen => sofort
  | _ => false

/-- Letzter Tag, an dem die Risikoanalyse gilt.
    * @key p54/abs4b/satz5 -/
def risikoanalyseGiltBis (erstellt : Datum) : Datum := plusTage erstellt 42

/-- § 54 Abs 4b Satz 4: Darf das Gerät an diesem Tag so lange an dieser Stelle stehen? `stundenInDerWoche`: innerhalb einer Woche an derselben Örtlichkeit. `risikoanalyse`: Tag, an dem eine ortsbezogene Risikoanalyse mit dem Ergebnis erstellt wurde, dass der Einsatz hier nötig ist.
    * @key p54/abs4b/satz4 -/
def standortErlaubt (stundenInDerWoche : Nat) (durchzugsroute : Bool) (risikoanalyse : Option Datum) (tag : Datum) : Bool :=
  decide (stundenInDerWoche ≤ 72) || durchzugsroute || match risikoanalyse with
    | some d => le d tag && le tag (risikoanalyseGiltBis d)
    | none => false

/-- § 54 Abs 4b Satz 6: Müssen die Daten gelöscht werden?
    * @key p54/abs4b/satz6 -/
def mussLoeschen (treffer : Bool) : Bool := !treffer

/-- Nur zur Fahndung; Menschen im Bild müssen unkenntlich werden. -/
theorem spg_kennzeichen_erfassen :
    darfErfassen true nein nein nein = ja ∧ darfErfassen false nein nein nein = nein ∧ darfErfassen true ja nein ja = ja ∧ darfErfassen true ja nein nein = nein ∧
    darfErfassen true ja ja ja = nein ∧ darfErfassen true ja nein offen = offen := by
  decide

/-- Befund: Automatisch abgleichen darf die Polizei nur das Kennzeichen, und nur sofort. -/
theorem spg_kennzeichen_abgleich :
    darfAbgleichen true .kennzeichen = true ∧ darfAbgleichen false .kennzeichen = false ∧ darfAbgleichen true .type = false ∧ darfAbgleichen true .marke = false ∧ darfAbgleichen true .farbe = false := by
  decide

/-- Befund: Bis 72 Stunden in der Woche überall; darüber nur auf Durchzugsrouten oder bis zu sechs Wochen nach einer Risikoanalyse. -/
theorem spg_kennzeichen_ort :
    standortErlaubt 72 false none ⟨2026, 6, 1⟩ = true ∧ standortErlaubt 73 false none ⟨2026, 6, 1⟩ = false ∧ standortErlaubt 168 true none ⟨2026, 6, 1⟩ = true ∧
    risikoanalyseGiltBis ⟨2026, 6, 1⟩ = ⟨2026, 7, 13⟩ ∧ standortErlaubt 73 false (some ⟨2026, 6, 1⟩) ⟨2026, 7, 13⟩ = true ∧ standortErlaubt 73 false (some ⟨2026, 6, 1⟩) ⟨2026, 7, 14⟩ = false ∧
    standortErlaubt 73 false (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = true ∧ standortErlaubt 73 false (some ⟨2026, 6, 2⟩) ⟨2026, 6, 1⟩ = false := by
  decide +kernel

/-- Ohne Treffer sind die Daten zu löschen. -/
theorem spg_kennzeichen_loeschen : mussLoeschen false = true ∧ mussLoeschen true = false := by
  decide

end AustrianLawLean.SPG.Kennzeichenerfassung
