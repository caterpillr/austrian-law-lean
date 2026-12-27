import AustrianLawLean.Gruppen.SicherheitsvertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Polizei, Sicherheit und Katastrophenhilfe‘: Abfragen und Sätze

Welche zweiseitigen Verträge über Polizei, Kriminalität, Geheimschutz, Militär, Katastrophenhilfe und Strahlenschutz führt
das RIS mit einem Staat? Schema und Instanzen stehen in `AustrianLawLean/Gruppen/SicherheitsvertraegeListe.lean` (erzeugt
von `tools/laendervertraege.py` aus `site/laendervertraege.json`, denselben Daten wie die Seite „Polizei, Sicherheit und
Katastrophenhilfe“). Die Liste gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Kopfvermerke abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Zur Katastrophenhilfe führt die Liste einen Eintrag mit jedem Nachbarstaat außer Italien
  (`sicherheit_nachbarn_katastrophenhilfe`).

## Nicht modelliert

* Befugnisse ausländischer Polizei (Nacheile, Festhalten, Gefahrenabwehr), Einsatzregeln und Verfahren der Verträge.
* Unionsrecht und ob ein alter Vertrag noch angewendet wird.
* Die mehrseitigen Übereinkommen, die Verträge unter „Weitere Verträge“ der Seite und der Polizeivertrag mit Tschechien, der
  bei der Rechtshilfe steht. Kein Eintrag heißt nicht, dass es keine Zusammenarbeit gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Polizei, Sicherheit und Katastrophenhilfe laut RIS, je Staat | `mit`, `eigene`, `hat`, `sicherheit_nachbarn_katastrophenhilfe`

namespace AustrianLawLean.Gruppen.Sicherheitsvertraege

/-- Die Einträge zu einem Staat, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art in der Tabelle. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Staat. -/
theorem sicherheit_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by
  decide +kernel

/-- Zur Katastrophenhilfe führt die Liste einen Eintrag mit jedem Nachbarstaat außer Italien. -/
theorem sicherheit_nachbarn_katastrophenhilfe :
    (∀ s ∈ [Staat.deutschland, .schweiz, .liechtenstein, .slowakei, .slowenien, .tschechien, .ungarn],
        hat s .katastrophenhilfe = true) ∧ hat .italien .katastrophenhilfe = false := by
  decide +kernel

-- Beispiele zur Abfrage
example : hat .albanien .polizei = true := by decide +kernel
example : hat .ungarn .kriminalitaet = true := by decide +kernel
example : hat .italien .strahlenschutz = false := by decide +kernel

end AustrianLawLean.Gruppen.Sicherheitsvertraege
