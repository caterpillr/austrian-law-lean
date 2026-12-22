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

**Annahme:** Das Datum des Inkrafttretens ist aus dem im RIS angezeigten Kopf gelesen („01.07.1996“ im Kopfdokument).

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge; die einzelnen Novellen mit Fundstellen im Nationalrat und Bundesrat sind nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 MaklerG (Kopf: Stammfassung, Inkrafttreten, jüngste Novelle) | `inkrafttreten_wie_uebergang`

namespace AustrianLawLean.MaklerG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Inkrafttreten laut Kopfdokument („01.07.1996“). -/
def inkrafttreten : Datum := ⟨1996, 7, 1⟩

/-- § 0 und Art 3 Abs 1: dasselbe Inkrafttreten. -/
theorem inkrafttreten_wie_uebergang : inkrafttreten = Uebergang.inkraftStamm := by decide

end AustrianLawLean.MaklerG.Gesetzeskopf
