import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Allgemeinen Grundbuchsgesetzes 1955 (§ 0 GBG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955,
Gesetzesnummer `10001941`): § 0 (`NOR11001964`) (Kopfdokument).

Zitate:
* **§ 0 GBG, Titel:** „Bundesgesetz vom 2. Feber 1955 über die Grundbücher (Allgemeines Grundbuchsgesetz 1955 – GBG. 1955)“.
* **§ 0 GBG, Stammfassung:** „StF: BGBl. Nr. 39/1955“.
* **§ 0 GBG, jüngste genannte Novelle:** „BGBl. I Nr. 81/2020“ (GB-Nov 2020).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die jüngste genannte Novelle liegt nach der Stammfassung (`juengste_novelle_nach_stammfassung`).**

## Annahmen

* Das Inkrafttreten (§ 137 Abs 1: drei Monate nach der Kundmachung) ist hier nicht gerechnet.

## Nicht modelliert

Der Kopf enthält keine Rechtsfolge; die Novellen sind nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 GBG (Kopf) | `juengste_novelle_nach_stammfassung`, `kopf_beispiel`

namespace AustrianLawLean.GBG.Gesetzeskopf

open AustrianLawLean.Grundlagen (Datum)

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 39/1955“): Nummer 39 des Jahres 1955. -/
def stammfassungBgbl : Nat × Nat := (39, 1955)

/-- Tag des Gesetzesbeschlusses laut Titel. -/
def beschluss : Datum := ⟨1955, 2, 2⟩

/-- Jüngste im Kopf genannte Novelle (BGBl. I Nr. 81/2020). -/
def juengsteNovelleBgbl : Nat × Nat := (81, 2020)

/-- Die jüngste genannte Novelle liegt nach der Stammfassung. -/
theorem juengste_novelle_nach_stammfassung : stammfassungBgbl.2 < juengsteNovelleBgbl.2 := by decide

/-- Nicht-Leerheit: Nummern, Jahre und Datum des Beschlusses. -/
theorem kopf_beispiel :
    stammfassungBgbl = (39, 1955) ∧ Datum.gueltig beschluss = true ∧ beschluss = ⟨1955, 2, 2⟩ ∧ beschluss.jahr = stammfassungBgbl.2 ∧
      juengsteNovelleBgbl = (81, 2020) := by decide

end AustrianLawLean.GBG.Gesetzeskopf
