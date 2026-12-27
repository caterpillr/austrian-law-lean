import AustrianLawLean.Gruppen.WirtschaftsvertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Investitionen, Handel und Wirtschaft‘: Abfragen und Sätze

Welche zweiseitigen Verträge über Investitionsschutz, Handel, Marken und Herkunft, Entwicklungszusammenarbeit, Kredite,
Prüfzeichen und Sonstiges führt das RIS mit einem Staat? Schema und Instanzen stehen in
`AustrianLawLean/Gruppen/WirtschaftsvertraegeListe.lean` (erzeugt von `tools/laendervertraege.py` aus
`site/laendervertraege.json`, denselben Daten wie die Seite „Investitionen, Handel und Wirtschaft“). Die Liste gibt Titel
und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Kopfvermerke abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Für keinen EU-Staat der Liste führt sie ein Abkommen über Investitionsschutz (`wirtschaft_eu_ohne_investitionsschutz`).
* Als gekündigt mit künftigem Ende führt die Liste nur das Investitionsschutzabkommen mit Oman
  (`wirtschaft_gekuendigt`).

## Nicht modelliert

* Inhalt, Anwendbarkeit neben Unionsrecht und Fortwirkung beendeter Verträge; ob ein alter Vertrag noch angewendet wird.
* Die mehrseitigen Übereinkommen und die Verträge unter „Weitere Verträge“ der Seite.
  Kein Eintrag heißt nicht, dass es keinen Vertrag oder keinen Schutz gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Investitionen, Handel und Wirtschaft laut RIS, je Staat | `mit`, `eigene`, `hat`, `wirtschaft_eu_ohne_investitionsschutz`

namespace AustrianLawLean.Gruppen.Wirtschaftsvertraege

/-- Die Einträge zu einem Staat, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art in der Tabelle. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

/-- Die EU-Staaten, die in der Liste vorkommen. -/
def euStaaten : List Staat :=
  [.bulgarien, .deutschland, .finnland, .frankreich, .griechenland, .italien, .kroatien, .litauen, .niederlande, .polen,
    .portugal, .rumaenien, .schweden, .slowakei, .spanien, .tschechien, .ungarn, .zypern]

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Staat. -/
theorem wirtschaft_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by
  decide +kernel

/-- Für keinen EU-Staat der Liste führt sie ein Abkommen über Investitionsschutz. -/
theorem wirtschaft_eu_ohne_investitionsschutz : ∀ s ∈ euStaaten, hat s .investitionsschutz = false := by decide +kernel

/-- Als gekündigt mit künftigem Ende führt die Liste genau das Investitionsschutzabkommen mit Oman. -/
theorem wirtschaft_gekuendigt : (vertraege.filter (·.eingeschraenkt)).map (·.gesetzesnummer) = [20001631] := by
  decide +kernel

-- Beispiele zur Abfrage
example : hat .kasachstan .investitionsschutz = true := by decide +kernel
example : hat .japan .investitionsschutz = false := by decide +kernel
example : hat .japan .handel = true := by decide +kernel

end AustrianLawLean.Gruppen.Wirtschaftsvertraege
