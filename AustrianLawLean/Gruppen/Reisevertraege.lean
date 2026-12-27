import AustrianLawLean.Gruppen.ReisevertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Reisen, Visum und Aufenthalt‘: Abfragen und Sätze

Welche zweiseitigen Verträge über Visa (für gewöhnliche Pässe oder nur für Diplomaten- und Dienstpässe),
Rückübernahme, Arbeit und Aufenthalt, Grenzübertritt und Sonstiges führt das RIS mit einem Staat? Schema und
Instanzen stehen in `AustrianLawLean/Gruppen/ReisevertraegeListe.lean` (erzeugt von `tools/laendervertraege.py` aus
`site/laendervertraege.json`, denselben Daten wie die Seite „Reisen, Visum und Aufenthalt“). Die Liste gibt Titel,
Fundstellen und bei Visaverträgen die Passart laut Titel oder Text wieder, nicht den weiteren Inhalt.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Texte abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Nach dem RIS sind von den Visabefreiungen für Bahamas, Barbados, die Seychellen und Trinidad und Tobago die
  für gewöhnliche Pässe dieser Staaten aufgehoben, bei den Philippinen die Art. 1 und 2 vorübergehend ausgesetzt
  (`reise_eingeschraenkt`).
* Mit jedem Nachbarstaat führt die Liste einen Vertrag über die Rückübernahme (`reise_nachbarn_rueckuebernahme`).

## Nicht modelliert

* Ob jemand ein Visum braucht. Für kurze Aufenthalte im Schengenraum entscheidet vor allem Unionsrecht
  (Verordnung (EU) 2018/1806), für Reisen ins Ausland das Recht des anderen Landes.
* Aufenthaltsdauer, Bedingungen, Anwendbarkeit neben Unionsrecht und ob ein alter Vertrag noch angewendet wird.
* Die mehrseitigen Übereinkommen und die Verträge unter „Weitere Verträge“ der Seite (etwa die Vertretung bei der
  Visaerteilung). Kein Eintrag heißt nicht, dass ein Visum nötig ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Reisen, Visum und Aufenthalt laut RIS, je Staat | `mit`, `eigene`, `hat`, `reise_nachbarn_rueckuebernahme`

namespace AustrianLawLean.Gruppen.Reisevertraege

/-- Die Einträge zu einem Staat, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

/-- Die Nachbarstaaten Österreichs. -/
def nachbarstaaten : List Staat :=
  [.deutschland, .italien, .liechtenstein, .schweiz, .slowakei, .slowenien, .tschechien, .ungarn]

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Staat. -/
theorem reise_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by decide

/-- Mit jedem Nachbarstaat führt die Liste einen Vertrag über die Rückübernahme. -/
theorem reise_nachbarn_rueckuebernahme : ∀ s ∈ nachbarstaaten, hat s .rueckuebernahme = true := by decide

/-- Teilweise gekündigt, aufgehoben oder ausgesetzt führt die Liste genau diese Verträge (samt Teilkündigungen). -/
theorem reise_eingeschraenkt : (vertraege.filter (·.eingeschraenkt)).map (·.gesetzesnummer) =
    [10005510, 10006072, 10005392, 10006015, 10005442, 10005572, 10006063, 10005430] := by decide

-- Beispiele zur Abfrage: Japan mit gewöhnlichen Pässen, Indien nur mit Diplomatenpässen
example : hat .japan .visumAllePaesse = true := by decide
example : hat .indien .visumAllePaesse = false := by decide
example : hat .indien .visumDienstpaesse = true := by decide

end AustrianLawLean.Gruppen.Reisevertraege
