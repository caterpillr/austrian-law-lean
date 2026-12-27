import AustrianLawLean.Gruppen.WeitereVertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Freundschaft, Kirche, Kriegsfolgen und anderes‘: Abfragen und Sätze

Welche Verträge, die zu keinem anderen Thema der Seite „Verträge mit anderen Ländern“ gehören, führt das RIS mit einem Staat? Schema und Instanzen stehen in `AustrianLawLean/Gruppen/WeitereVertraegeListe.lean` (erzeugt von
`tools/laendervertraege.py` aus `site/laendervertraege.json`, denselben Daten wie die Seite „Freundschaft, Kirche, Kriegsfolgen und anderes“). Die Liste
gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Kopfvermerke abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Verträge über Kirchenangelegenheiten führt die Liste nur mit dem Heiligen Stuhl (`weitere_kirche`).
* Einen Notenwechsel über die Weitergeltung alter Verträge führt die Liste mit Russland, der Slowakei und Slowenien
  (`weitere_weitergeltung`).

## Nicht modelliert

* Ansprüche aus den Entschädigungs- und Vermögensverträgen, Fristen und Fonds.
* Welche alten Verträge nach den Notenwechseln im Einzelnen gelten; das Konkordat im Einzelnen.
* Kein Eintrag heißt nicht, dass es keinen Vertrag gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Freundschaft, Kirche, Kriegsfolgen und anderes laut RIS | `mit`, `eigene`, `hat`, `weitere_weitergeltung`

namespace AustrianLawLean.Gruppen.WeitereVertraege

/-- Die Einträge zu einem Partner, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art in der Tabelle. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Staat. -/
theorem weitere_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by
  decide +kernel

/-- Verträge der Spalte Kirche gibt es nur mit dem Heiligen Stuhl. -/
theorem weitere_kirche : ∀ v ∈ vertraege, v.art = .kirche → v.staat = .heiligerStuhlVatikan := by decide +kernel

/-- Die Staaten mit einem Eintrag zur Weitergeltung alter Verträge (Slowenien zweimal). -/
theorem weitere_weitergeltung : (vertraege.filter (·.art = .weitergeltung)).map (·.staat) =
    [.russland, .slowakei, .slowenien, .slowenien] := by decide +kernel

-- Beispiele zur Abfrage
example : hat .thailand .funkUndTechnik = true := by decide +kernel
example : hat .thailand .kirche = false := by decide +kernel
example : hat .italien .kriegsfolgen = true := by decide +kernel

end AustrianLawLean.Gruppen.WeitereVertraege
