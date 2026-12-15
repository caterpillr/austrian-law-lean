/-!
# Vorarlberg, Feuerpolizeiordnung II. Hauptstück: Dienstpflicht der Männer von 18 bis 60

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Feuerpolizeiwesen im Lande Vorarlberg (Feuerpolizeiordnung; Gesetzesnummer 20000264;
Gesetz selbst, nicht ein „Feuerwehrgesetz“). Gesamtfassung abgerufen am 15. Dezember 2026, letzte Änderung LGBl. Nr. 43/2022.
§ 15 Abs 1 `LVB40003639` (gültig ab 1. Jänner 2014). § 15 steht im II. Hauptstück („Brandbekämpfung“), die Feuerwehr
selbst im III. Hauptstück.

**§ 15 Abs 1 Feuerpolizeiordnung (Wortlaut):** „Alle in der Gemeinde ständig wohnhaften Männer im Alter von 18 bis
60 Jahren sind auch außerhalb des Brandfalles zur Dienstleistung in der Feuerwehr nach Maßgabe des bestehenden Bedarfes
und der nachfolgenden Bestimmungen verpflichtet.“

Modelliert wird nur die Altersgrenze der Dienstpflicht nach § 15 Abs 1. Der ständige Wohnsitz in der Gemeinde ist eine
Tatsache (Parameter `staendigWohnhaft`).

## Lesarten

* **„Im Alter von 18 bis 60 Jahren“ (Lesart):** Das Modell nimmt das Alter 18 und das Alter 60 als noch verpflichtet an
  (`18 ≤ alter ≤ 60`), wie der Wortlaut „18 bis 60 Jahren“ nahelegt. Ob das Alter 60 eingeschlossen ist, ist offen:
  § 36 Abs 3 spricht von „bis zum vollendeten 60. Lebensjahr“ und wird in diesem Modell nicht gelesen. Die Grenze 60
  ist deshalb ausgewiesen.
* **Männer (Wortlaut):** Die Verpflichtung trifft nach dem Wortlaut nur Männer. Ob diese Unterscheidung mit dem
  Gleichheitsgebot vereinbar ist, ist eine Rechtsfrage, die das Modell nicht entscheidet; das Modell bildet den
  geltenden Wortlaut ab.

## Nicht modelliert

* §§ 14, 16 und 30 bis 38 (Feuerwehr, Gliederung, Mitglieder, Einsatz, Kosten; die Feuerwehr selbst steht im III. Hauptstück):
  nicht modelliert.
* Ausnahmen von der Dienstpflicht nach dem Gesetz: nicht modelliert.
* Die Verordnung zur Feuerwehrmedaille und die Durchführungsverordnung: nicht gelesen.

## Rechtsprechung

Keine gefundene Entscheidung des VwGH oder LVwG Vbg zu § 15 Abs 1 (Suche im RIS am 15. Dezember 2026). Das Modell
folgt dem Wortlaut.

## Befunde

* **Dienstpflicht nur für Männer im Alter 18 bis 60 (`vbgDienstpflicht`):** Frauen sind nach dem Wortlaut nicht
  verpflichtet, unabhängig vom Alter (`vbg_frau_nicht_verpflichtet`).
* **Grenzen beidseitig (`vbg_grenzen`):** Das Alter 17 und 61 sind nicht erfasst, 18 und 60 nach der Lesart oben.
-/

namespace AustrianLawLean.VbgFwG.Dienstpflicht

/-- § 15 Abs 1 Feuerpolizeiordnung: Männer, ständig in der Gemeinde wohnhaft, im Alter von 18 bis 60 Jahren
(Lesart: 60 eingeschlossen, ganze Jahre; siehe Dateikopf). -/
def vbgDienstpflicht (maennlich staendigWohnhaft : Bool) (alter : Nat) : Bool :=
  maennlich && staendigWohnhaft && decide (18 ≤ alter) && decide (alter ≤ 60)

theorem vbg_grenzen :
    vbgDienstpflicht true true 17 = false ∧ vbgDienstpflicht true true 18 = true ∧
    vbgDienstpflicht true true 60 = true ∧ vbgDienstpflicht true true 61 = false := by
  decide

theorem vbg_frau_nicht_verpflichtet (alter : Nat) :
    vbgDienstpflicht false true alter = false := by
  simp [vbgDienstpflicht]

example : vbgDienstpflicht true true 40 = true := by decide

end AustrianLawLean.VbgFwG.Dienstpflicht
