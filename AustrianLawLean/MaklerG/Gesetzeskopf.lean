import AustrianLawLean.MaklerG.Uebergang

/-!
# Kopf des Maklergesetzes (§ 0 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 0 (`NOR11003442`, Kopfdokument des Gesetzes, mit Inkrafttreten 1. 7. 1996 angezeigt).

Zitate:
* **§ 0 MaklerG (Kopfdokument), Titel:** „Bundesgesetz über die Rechtsverhältnisse der Makler (Maklergesetz – MaklerG)“.
* **§ 0 MaklerG, Stammfassung:** „StF: BGBl. Nr. 262/1996“.
* **§ 0 MaklerG, jüngste genannte Novelle:** „BGBl. I Nr. 36/2026“ (Verbraucherkreditrechts-Änderungsgesetz 2026).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Das angezeigte Inkrafttreten stimmt mit dem Tag überein, den das Übergangsrecht verwendet (`inkrafttreten_wie_uebergang`).**
* **Die jüngste genannte Novelle liegt nach der Stammfassung (`maklergesetz_novelle_nach_stammfassung`).**

**Annahme:** Das Datum des Inkrafttretens ist aus dem im RIS angezeigten Kopf gelesen („01.07.1996“ im Kopfdokument).

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge; die einzelnen Novellen mit Fundstellen im Nationalrat und Bundesrat sind nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 MaklerG (Kopf: Stammfassung, Inkrafttreten, jüngste Novelle) | `inkrafttreten_wie_uebergang`, `maklergesetz_novelle_nach_stammfassung`

namespace AustrianLawLean.MaklerG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 262/1996“): Nummer 262 des Jahres 1996. -/
def stammfassungBgbl : Nat × Nat := (262, 1996)

/-- Inkrafttreten laut Kopfdokument („01.07.1996“). -/
def inkrafttreten : Datum := ⟨1996, 7, 1⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 36/2026“): Nummer 36 des Jahres 2026. -/
def juengsteNovelleBgbl : Nat × Nat := (36, 2026)

/-- § 0 und Art 3 Abs 1: dasselbe Inkrafttreten. -/
theorem inkrafttreten_wie_uebergang : inkrafttreten = Uebergang.inkraftStamm := by decide

/-- Befund (§ 0): Das Jahr der jüngsten genannten Novelle liegt nach dem Jahr der Stammfassung. -/
theorem maklergesetz_novelle_nach_stammfassung : stammfassungBgbl.2 < juengsteNovelleBgbl.2 := by decide
/-- Nicht-Leerheit: die im Kopf genannten Nummern der Stammfassung und der jüngsten Novelle. -/
theorem maklergesetz_kopf_beispiel : stammfassungBgbl = (262, 1996) ∧ juengsteNovelleBgbl = (36, 2026) := by decide

end AustrianLawLean.MaklerG.Gesetzeskopf
