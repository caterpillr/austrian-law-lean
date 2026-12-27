import AustrianLawLean.Gruppen.VerkehrsvertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Flug, Bahn, Straße und Schiff‘: Abfragen und Sätze

Welche zweiseitigen Verträge über Flüge, Güter und Busse auf der Straße, Bahn, Schiff, Grenzabfertigung und Sonstiges führt
das RIS mit einem Staat? Schema und Instanzen stehen in `AustrianLawLean/Gruppen/VerkehrsvertraegeListe.lean` (erzeugt von
`tools/laendervertraege.py` aus `site/laendervertraege.json`, denselben Daten wie die Seite „Flug, Bahn, Straße und
Schiff“). Die Liste gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Kopfvermerke abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Mit jedem Nachbarstaat außer Liechtenstein führt die Liste einen Eintrag zur Bahn (`verkehr_nachbarn_bahn`).
* Als teilweise suspendiert führt das RIS unter den Einträgen das Straßenverkehrsabkommen mit Russland
  (`verkehr_suspendiert`).

## Nicht modelliert

* Rechte von Reisenden (Fluggäste, Fahrgäste) und die Haftung nach Verkehrsunfällen.
* Ob ein Unternehmen fliegen, fahren oder befördern darf; Bedingungen, Anwendbarkeit neben Unionsrecht und ob ein alter
  Vertrag noch angewendet wird.
* Die mehrseitigen Übereinkommen und die Verträge unter „Weitere Verträge“ der Seite (vor allem einzelne Grenzübergänge).
  Kein Eintrag heißt nicht, dass es keinen Vertrag gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Flug, Bahn, Straße und Schiff laut RIS, je Staat | `mit`, `eigene`, `hat`, `verkehr_nachbarn_bahn`

namespace AustrianLawLean.Gruppen.Verkehrsvertraege

/-- Die Einträge zu einem Staat, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art in der Tabelle. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

/-- Die Nachbarstaaten Österreichs ohne Liechtenstein. -/
def bahnNachbarn : List Staat :=
  [.deutschland, .italien, .schweiz, .slowakei, .slowenien, .tschechien, .ungarn]

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Staat. -/
theorem verkehr_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by
  decide +kernel

/-- Mit jedem Nachbarstaat außer Liechtenstein führt die Liste einen Eintrag zur Bahn. -/
theorem verkehr_nachbarn_bahn : ∀ s ∈ bahnNachbarn, hat s .bahn = true := by decide +kernel

/-- Als teilweise suspendiert führt die Liste genau den Vertrag über den Straßenverkehr mit Russland (in den Spalten
    Güter und Bus). -/
theorem verkehr_suspendiert : (vertraege.filter (·.eingeschraenkt)).map (·.gesetzesnummer) = [10011443, 10011443] := by
  decide +kernel

-- Beispiele zur Abfrage
example : hat .japan .flug = true := by decide +kernel
example : hat .japan .bahn = false := by decide +kernel
example : hat .ungarn .schiff = true := by decide +kernel

end AustrianLawLean.Gruppen.Verkehrsvertraege
