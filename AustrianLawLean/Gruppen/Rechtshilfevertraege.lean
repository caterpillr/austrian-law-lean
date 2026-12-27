import AustrianLawLean.Gruppen.RechtshilfevertraegeDaten

/-!
# Gruppe ‚Zweiseitige Rechtshilfe- und Auslieferungsverträge‘: Abfragen und Sätze

Welche zweiseitigen Verträge über Rechtshilfe, Auslieferung, Überstellung und Zivilsachen führt das RIS mit einem Staat?
Schema und Instanzen stehen in `AustrianLawLean/Gruppen/RechtshilfevertraegeDaten.lean` (erzeugt von
`tools/laendervertraege.py` aus `site/laendervertraege.json`, denselben Daten wie die Seite „Rechtshilfe und
Auslieferung“). Die Liste gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Bei Slowenien, Kroatien, Bosnien und Herzegowina, Montenegro, Nordmazedonien und Kosovo stehen in jeder Spalte die
  Fundstellen der Verträge mit Jugoslawien (`nachfolger_wie_jugoslawien`).

## Nicht modelliert

* Der Inhalt der Verträge, ihr zeitlicher und räumlicher Geltungsbereich und ob Unionsrecht sie verdrängt.
* Die mehrseitigen Übereinkommen, das EU-JZG und das ARHG. Kein Eintrag heißt deshalb nicht, dass es keine
  Rechtshilfe oder keine Auslieferung gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Rechtshilfe-, Auslieferungs-, Überstellungs- und Zivilverfahrensverträge laut RIS, je Staat | `mit`, `hat`, `nachfolger_wie_jugoslawien`

namespace AustrianLawLean.Gruppen.Rechtshilfevertraege

/-- Die Einträge zu einem Staat. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Führt die Liste mit dem Staat einen Vertrag dieser Art? `false` heißt nur: kein zweiseitiger Eintrag. -/
def hat (s : Staat) (a : Art) : Bool := (mit s).any (·.art = a)

/-- Die Fundstellen eines Staates in einer Spalte. -/
def fundstellen (s : Staat) (a : Art) : List String := ((mit s).filter (·.art = a)).map (·.fundstelle)

/-- Die Nachfolgestaaten Jugoslawiens, die in der Liste eigene Einträge haben. -/
def nachfolger : List Staat := [.slowenien, .kroatien, .bosnienUndHerzegowina, .montenegro, .nordmazedonien, .kosovo]

set_option maxRecDepth 4000 in
/-- Kein Vertrag steht in derselben Spalte zweimal. -/
theorem eintraege_eindeutig : (vertraege.map fun v => (v.gesetzesnummer, v.art)).Nodup := by decide

/-- Jede Fundstelle, die in einer Spalte bei Jugoslawien steht, steht in derselben Spalte auch bei jedem der sechs
Nachfolgestaaten. Umgekehrt gilt das nicht: Kroatien hat zusätzlich einen späteren Ergänzungsvertrag. -/
theorem nachfolger_wie_jugoslawien :
    ∀ s ∈ nachfolger, ∀ a ∈ [Art.rechtshilfeStraf, Art.auslieferung, Art.ueberstellung, Art.zivil],
      ∀ f ∈ fundstellen .jugoslawien a, f ∈ fundstellen s a := by decide

/-- Zu jeder Spalte hat jeder dieser Staaten einen Eintrag. -/
theorem nachfolger_in_jeder_spalte :
    ∀ s ∈ nachfolger, ∀ a ∈ [Art.rechtshilfeStraf, Art.auslieferung, Art.ueberstellung, Art.zivil], hat s a = true := by
  decide

-- Beispiele zur Abfrage
example : hat .thailand .ueberstellung = true := by decide
example : hat .thailand .auslieferung = false := by decide
example : fundstellen .brasilien .auslieferung = ["BGBl. III Nr. 60/2024"] := by decide
example : (mit .thailand).length = 1 := by decide
/- Der Vertrag mit Estland von 1928 steht in zwei Spalten. -/
example : fundstellen .estland .rechtshilfeStraf = fundstellen .estland .auslieferung := by decide

end AustrianLawLean.Gruppen.Rechtshilfevertraege
