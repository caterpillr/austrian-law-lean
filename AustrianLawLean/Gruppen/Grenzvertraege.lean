import AustrianLawLean.Gruppen.GrenzvertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Grenze, Flüsse und Umwelt‘: Abfragen und Sätze

Welche zweiseitigen Verträge über den Verlauf der Staatsgrenze, Grenzübergänge, Gewässer, Umwelt und Sonstiges an der Grenze
führt das RIS mit einem Staat? Schema und Instanzen stehen in `AustrianLawLean/Gruppen/GrenzvertraegeListe.lean` (erzeugt von
`tools/laendervertraege.py` aus `site/laendervertraege.json`, denselben Daten wie die Seite „Grenze, Flüsse und Umwelt“).
Die Liste gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Kopfvermerke abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Mit allen acht Nachbarstaaten führt die Liste einen Vertrag zum Verlauf oder zur Vermessung der Grenze
  (`grenze_nachbarn_verlauf`).
* Zum Umweltschutz führt sie eigene zweiseitige Einträge mit Deutschland, Polen, der Slowakei, Tschechien und Ungarn
  (`grenze_umwelt_staaten`).

## Nicht modelliert

* Der Verlauf der Grenze selbst, Öffnungszeiten und Abfertigung an Grenzübergängen, ob ein Übergang noch benützt wird.
* Die mehrseitigen Übereinkommen (etwa Alpenkonvention, Donauschutz) und die Verträge unter „Weitere Verträge“ der Seite.
  Kein Eintrag heißt nicht, dass es keinen Vertrag gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Grenze, Flüsse und Umwelt laut RIS, je Staat | `mit`, `eigene`, `hat`, `grenze_nachbarn_verlauf`

namespace AustrianLawLean.Gruppen.Grenzvertraege

/-- Die Einträge zu einem Staat, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art in der Tabelle. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

/-- Die acht Nachbarstaaten Österreichs. -/
def nachbarn : List Staat :=
  [.deutschland, .italien, .schweiz, .liechtenstein, .slowakei, .slowenien, .tschechien, .ungarn]

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Staat. -/
theorem grenze_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by
  decide +kernel

/-- Mit allen acht Nachbarstaaten führt die Liste einen Vertrag zum Verlauf oder zur Vermessung der Grenze. -/
theorem grenze_nachbarn_verlauf : ∀ s ∈ nachbarn, hat s .verlauf = true := by decide +kernel

/-- Staaten mit einem eigenen Eintrag zum Umweltschutz. -/
theorem grenze_umwelt_staaten : (vertraege.filter fun v => v.art = .umwelt && !v.nachtrag).map (·.staat) =
    [.deutschland, .polen, .slowakei, .tschechien, .tschechien, .ungarn] := by decide +kernel

-- Beispiele zur Abfrage
example : hat .schweiz .gewaesser = true := by decide +kernel
example : hat .liechtenstein .umwelt = false := by decide +kernel
example : hat .deutschland .uebergang = true := by decide +kernel

end AustrianLawLean.Gruppen.Grenzvertraege
