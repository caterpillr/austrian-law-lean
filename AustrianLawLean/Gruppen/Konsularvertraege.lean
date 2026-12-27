import AustrianLawLean.Gruppen.KonsularvertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Konsulate und mit internationalen Organisationen‘: Abfragen und Sätze

Welche Konsularverträge führt das RIS mit einem Staat, und welche Verträge mit internationalen Organisationen? Schema und Instanzen stehen in `AustrianLawLean/Gruppen/KonsularvertraegeListe.lean` (erzeugt von
`tools/laendervertraege.py` aus `site/laendervertraege.json`, denselben Daten wie die Seite „Botschaften, Konsulate und internationale Organisationen“). Die Liste
gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Kopfvermerke abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Gemeinsame Einrichtungen in der UNO-City führt die Liste nur mit UNO, IAEO und UNIDO
  (`konsular_uno_city`).
* Ein Konsularvertrag steht in der Liste nur mit den Staaten in `konsular_staaten`.

## Nicht modelliert

* Rechte und Ansprüche aus den Verträgen, Vorrechte und Immunitäten im Einzelnen.
* Ob ein Vertrag neben den Wiener Übereinkommen noch angewendet wird.
* Kein Eintrag heißt nicht, dass es keinen Vertrag gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Konsulate und mit internationalen Organisationen laut RIS | `mit`, `eigene`, `hat`, `konsular_staaten`

namespace AustrianLawLean.Gruppen.Konsularvertraege

/-- Die Einträge zu einem Partner, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art in der Tabelle. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Partner. -/
theorem konsular_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by
  decide +kernel

/-- Mit diesen Staaten führt die Liste einen Konsularvertrag, ohne bloße Nachträge. -/
theorem konsular_staaten : (vertraege.filter fun v => v.art = .konsular && !v.nachtrag).map (·.staat) =
    [.aegypten, .bulgarien, .bundesrepublikJugoslawien, .estland, .jugoslawien, .montenegro, .polen, .russland, .slowakei,
     .sowjetunionUdssr, .sowjetunionUdssr, .tschechien, .ungarn, .usa, .vereinigtesKoenigreich] := by decide +kernel

/-- Gemeinsame Einrichtungen der UNO-City stehen nur bei UNO, IAEO und UNIDO. -/
theorem konsular_uno_city : ∀ v ∈ vertraege, v.art = .gemeinsam →
    v.staat = .vereinteNationenUno ∨ v.staat = .internationaleAtomenergieOrganisationIaeo ∨ v.staat = .unido := by
  decide +kernel

-- Beispiele zur Abfrage
example : hat .russland .konsular = true := by decide +kernel
example : hat .russland .visum = true := by decide +kernel
example : hat .opec .sitz = true := by decide +kernel

end AustrianLawLean.Gruppen.Konsularvertraege
