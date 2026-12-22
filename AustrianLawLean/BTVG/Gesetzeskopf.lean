import AustrianLawLean.BTVG.Uebergang

/-!
# Kopf des Bauträgervertragsgesetzes (§ 0 BTVG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Bauträgervertragsgesetz (BTVG, Gesetzesnummer `10003474`):
§ 0 (`NOR11003501`) Kopfdokument des Gesetzes.

Zitate:
* **§ 0 BTVG, Titel:** „Bundesgesetz, mit dem Regelungen über den Erwerb von Rechten an Gebäuden und Wohnungen von Bauträgern getroffen
  werden (Bauträgervertragsgesetz – BTVG) und das Wohnungseigentumsgesetz 1975 geändert wird“.
* **§ 0 BTVG, Stammfassung:** „StF: BGBl. I Nr. 7/1997“.
* **§ 0 BTVG, jüngste genannte Novelle:** „BGBl. I Nr. 159/2013“ (Berufsrechts-Änderungsgesetz 2013).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Befunde

* **Die jüngste genannte Novelle ist seit 1. September 2013 in Kraft** (`novellen_inkraft`, vgl. `BTVG.Uebergang.Novelle`).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026, nach der Behebung der Review-Befunde nur die dabei geänderten Definitionen: `stammfassungJahr`, `novellen`: 4 gültige Mutanten, alle getötet.

## Nicht modelliert

* § 0: Titel und Fundstellen ohne Rechtsfolge; die Fundstellen im Nationalrat und Bundesrat sind nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 BTVG (Kopf: Stammfassung, jüngste Novelle) | `novellen_inkraft`

namespace AustrianLawLean.BTVG.Gesetzeskopf

/-- Jahr der Kundmachung der Stammfassung (§ 0, „StF: BGBl. I Nr. 7/1997“). -/
def stammfassungJahr : Nat := 1997

/-- Die im Kopf genannten Novellen mit eigenem Inkrafttreten in § 18, in der Reihenfolge ihrer Kundmachung. -/
def novellen : List BTVG.Uebergang.Novelle := [.bgbl98_2001, .bgbl56_2008, .bgbl58_2010, .bgbl159_2013]

/-- § 0 mit § 18: Alle genannten Novellen sind spätestens am 1. September 2013 in Kraft, die letzte (159/2013) aber nicht schon am Tag
    davor, und keine vor dem Jahr der Stammfassung; die Stammfassung gilt seit dem 1. Jänner dieses Jahres und nicht schon am Vortag. -/
theorem novellen_inkraft :
    novellen.all (fun n => BTVG.Uebergang.inKraft n ⟨2013, 9, 1⟩) = true ∧
    novellen.all (fun n => BTVG.Uebergang.inKraft n ⟨2013, 8, 31⟩) = false ∧
    novellen.all (fun n => !BTVG.Uebergang.inKraft n ⟨stammfassungJahr, 12, 31⟩) = true ∧
    BTVG.Uebergang.inKraft .stammfassung ⟨stammfassungJahr, 1, 1⟩ = true ∧
    BTVG.Uebergang.inKraft .stammfassung ⟨stammfassungJahr - 1, 12, 31⟩ = false := by decide

/-- § 0: Festhalten der Liste (kein Rechtssatz): die Novellen mit eigenem Inkrafttreten in § 18. -/
theorem novellen_liste : novellen = [.bgbl98_2001, .bgbl56_2008, .bgbl58_2010, .bgbl159_2013] := by decide

end AustrianLawLean.BTVG.Gesetzeskopf
