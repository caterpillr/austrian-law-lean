import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum

/-!
# Landesverfassungen: die Tabelle über alle neun Länder (Bausteine)

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Die neun Landesverfassungen,
auf die sich die Module dieses Verzeichnisses stützen (Gesetzesnummer im RIS-Landesrecht des jeweiligen Landes):

| Land | Landesverfassung | Gesetzesnummer |
|---|---|---|
| Burgenland | Landes-Verfassungsgesetz (L-VG 1981), im RIS „Landes-Verfassungsgesetz“ | 10000141 |
| Kärnten | Kärntner Landesverfassung (K-LVG) | 10000208 |
| Niederösterreich | NÖ Landesverfassung 1979 (LV 1979) | 20000038 |
| Oberösterreich | Oö. Landes-Verfassungsgesetz 1991 (Oö. L-VG) | 10000595 |
| Salzburg | Landes-Verfassungsgesetz 1999 (L-VG 1999) | 10001123 |
| Steiermark | Landes-Verfassungsgesetz 2010 (L-VG 2010) | 20000229 |
| Tirol | Tiroler Landesordnung 1989 (LVerf), Landesverfassung | 10000103 |
| Vorarlberg | Landesverfassung (LV) | 20000001 |
| Wien | Wiener Stadtverfassung (WStV) | 20000308 |

In der Planung stand für das Burgenland eine „Burgenländische Landesverfassung 2024“; im RIS-Landesrecht steht als
Landesverfassung des Burgenlandes das Landes-Verfassungsgesetz mit der Gesetzesnummer 10000141 (Abfrage nach „Landesverfassung“
und „Verfassungsgesetz“ im Landesrecht Burgenland, 9. 12. 2026). Eine Landesverfassung 2024 wurde nicht gefunden.

## Was dieses Modul liefert

Den Baustein für alle Tabellen: Eine Tabelle ist eine Funktion vom Land zu einer Zelle (`Tabelle.Zelle`). Jede Zelle hat
einen Wert (oder keinen), die Fundstelle im Text der Landesverfassung, die RIS-Dokumentnummer und das Datum, ab dem die
Fassung dieser Bestimmung gilt (Inkrafttreten laut RIS). **Kein Wert heißt: im Text der Landesverfassung nicht geregelt,
nicht: gibt es nicht.** Vieles regeln die Länder in Landesgesetzen (Wahlordnungen, Volksrechtegesetze,
Geschäftsordnungen der Landtage); diese Gesetze sind nicht gelesen.

Fassungsstichtag aller Zellen ist `Tabelle.stichtag`. Zum 1. Jänner 2027 oder später ist keine neue Fassung einer
gelesenen Bestimmung kundgemacht: Der Vergleich der Bestimmungslisten der neun Landesverfassungen für den 2. Jänner 2027 und
den 1. Jänner 2035 mit der Liste vom 9. Dezember 2026 zeigt neue Fassungen nur für drei Bestimmungen der Wiener Stadtverfassung
und fünf des Kärntner Landesverfassungsgesetzes, die in den Modulen nicht vorkommen (Haushalt und Finanzen); diese sind nicht
gelesen. Eine zweite Fassung je Zelle gibt es deshalb nicht.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Die Länder sind vollständig aufgezählt (`alleLaender_vollstaendig`):** Jede Zelle einer Tabelle gehört zu genau einem
  der neun Länder; die Tabellen sind totale Funktionen, ein fehlendes Land kann es nicht geben.

## Nicht modelliert

* Der Inhalt der Landesgesetze, auf die die Landesverfassungen verweisen, und alles, was im Verfassungstext nur mit „das Nähere
  regelt ein Landesgesetz“ angesprochen ist.
* Die Gemeinden (Gemeindeordnungen, Stadtrechte), mit einer Ausnahme in `Landesverfassung.Wien` (Gemeinderat als Landtag).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Landesverfassung.Tabelle

open Grundlagen

/-- Ein Land (Art 2 Abs 2 B-VG), siehe `Grundlagen.Bundesland`. -/
abbrev Land := Bundesland

/-- Die neun Länder in alphabetischer Reihenfolge. -/
def alleLaender : List Land :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- Jedes Land kommt in `alleLaender` vor. -/
theorem alleLaender_vollstaendig (l : Land) : l ∈ alleLaender := by
  cases l <;> decide

/-- Es sind neun. -/
theorem alleLaender_laenge : alleLaender.length = 9 := rfl

/-- Fassungsstichtag aller Tabellen dieses Verzeichnisses: 9. Dezember 2026. -/
def stichtag : Datum := ⟨2026, 12, 9⟩

/-- Eine Zelle einer Tabelle: der Wert (`none`: im Text der Landesverfassung nicht geregelt), die Fundstelle
    (Artikel oder Paragraph, Absatz), die RIS-Dokumentnummer der Bestimmung und das Datum, ab dem die am
    Stichtag geltende Fassung dieser Bestimmung gilt (Inkrafttretensdatum laut RIS). -/
structure Zelle (α : Type) where
  /-- Der Wert; `none` heißt „im Text der Landesverfassung nicht geregelt“. -/
  wert : Option α
  /-- Die Fundstelle in der Landesverfassung. -/
  fundstelle : String
  /-- Die RIS-Dokumentnummer der Bestimmung. -/
  dokument : String
  /-- Beginn der am Stichtag geltenden Fassung dieser Bestimmung. -/
  seit : Datum
  deriving Repr

/-- Eine Zelle mit Wert, Fundstelle, Dokumentnummer und Datum des Inkrafttretens (Jahr, Monat, Tag). -/
def zelle {α : Type} (w : Option α) (fundstelle dokument : String) (j m t : Nat) : Zelle α :=
  ⟨w, fundstelle, dokument, ⟨j, m, t⟩⟩

/-- Hat die Zelle einen Wert, steht die Regelung also im Text der Landesverfassung? -/
def Zelle.geregelt {α : Type} (z : Zelle α) : Bool := z.wert.isSome

/-- Eine Zelle ohne Wert ist nicht „geregelt“. -/
theorem Zelle.nicht_geregelt_iff {α : Type} (z : Zelle α) : z.geregelt = false ↔ z.wert = none := by
  unfold Zelle.geregelt
  cases h : z.wert <;> simp

end AustrianLawLean.Landesverfassung.Tabelle
