import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Baurechtsgesetzes (§ 0 BauRG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Baurechtsgesetz (BauRG, RGBl. Nr. 86/1912, Gesetzesnummer `10001732`): § 0 (`NOR11002968`, Kopfdokument).

Zitate:
* **§ 0 BauRG (Kopfdokument), Titel:** „Gesetz vom 26. April 1912, betreffend das Baurecht (Baurechtsgesetz – BauRG).“
* **§ 0 BauRG, Stammfassung:** „StF: RGBl. Nr. 86/1912“.
* **§ 0 BauRG, jüngste genannte Novelle:** „BGBl. I Nr. 30/2012“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die genannten Novellen sind zeitlich geordnet (`novellen_geordnet`):** 1977, 1990, 2010, 2012.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die Daten und Novellen; die Materialien sind
  nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 BauRG (Kopf: Stammfassung, Novellen) | `novellen_geordnet`, `kopf_beispiel`

namespace AustrianLawLean.BauRG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung („StF: RGBl. Nr. 86/1912“): Nummer und Jahr. -/
def stammfassungRgbl : Nat × Nat := (86, 1912)

/-- Tag des Gesetzes laut Titel („Gesetz vom 26. April 1912“). -/
def beschluss : Datum := ⟨1912, 4, 26⟩

/-- Die im Kopf genannten Novellen (Nummer, Jahr), in der Reihenfolge des RIS. -/
def novellen : List (Nat × Nat) := [(403, 1977), (258, 1990), (111, 2010), (30, 2012)]

/-- Befund (§ 0): Die Novellen sind nach Jahren aufsteigend. -/
theorem novellen_geordnet : (novellen.map (·.2)).Pairwise (· < ·) := by decide

/-- Nicht-Leerheit. -/
theorem kopf_beispiel :
    stammfassungRgbl = (86, 1912) ∧ beschluss = ⟨1912, 4, 26⟩ ∧ beschluss.jahr = stammfassungRgbl.2 ∧
      novellen = [(403, 1977), (258, 1990), (111, 2010), (30, 2012)] := by decide

end AustrianLawLean.BauRG.Gesetzeskopf
