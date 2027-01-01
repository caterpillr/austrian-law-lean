import AustrianLawLean.Gruppen.SteuervertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Steuern und Zoll‘: Abfragen und Sätze

Welche zweiseitigen Verträge über Steuern vom Einkommen und Vermögen, Erbschaft und Schenkung, Auskünfte, Zoll und
Sonstiges führt das RIS mit einem Staat? Schema und Instanzen stehen in
`AustrianLawLean/Gruppen/SteuervertraegeListe.lean` (erzeugt von `tools/laendervertraege.py` aus
`site/laendervertraege.json`, denselben Daten wie die Seite „Steuern und Zoll mit anderen Ländern“). Die Liste gibt
Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Hinweise abgerufen am 27. Dezember 2026, die befristete
Suspendierung (Belarus) am 1. Jänner 2027 nachgezogen.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Teilweise suspendiert ist am 1. Jänner 2027 nur mehr das Abkommen mit Russland (BGBl. III Nr. 200/2023)
  (`steuer_suspendiert`). Beim Abkommen mit Belarus war die Suspendierung der Art. 10, 11 und 13 nach BGBl. III
  Nr. 100/2024 bis 31. Dezember 2026 befristet; eine Kundmachung über eine neue Suspendierung wurde im BGBl bis
  1. Jänner 2027 nicht gefunden.
* Mit Deutschland steht nur ein auf Todesfälle von Jänner bis Juli 2008 beschränktes Erbschaftssteuerabkommen
  in der Liste (`steuer_erbschaft_deutschland`).

## Nicht modelliert

* Der Inhalt der Verträge, ihr zeitlicher und räumlicher Geltungsbereich (außer den Merkmalen oben), Änderungen durch das
  Mehrseitige Übereinkommen (MLI) und ob Unionsrecht einen Vertrag verdrängt.
* Die mehrseitigen Übereinkommen, § 48 BAO samt Verordnung, das EU-Amtshilfegesetz und die kurzen Verträge unter
  „Weitere Verträge“ der Seite. Kein Eintrag heißt nicht, dass keine Entlastung oder keine Auskunft möglich ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Steuern und Zoll laut RIS, je Staat | `mit`, `eigene`, `hat`, `steuer_nachbarn_einkommen`

namespace AustrianLawLean.Gruppen.Steuervertraege

/-- Die Einträge zu einem Staat, auch die für andere Gebiete und frühere Zeiträume. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die den Staat selbst betreffen und nicht nur für frühere Zeiträume stehen. -/
def eigene (s : Staat) (a : Art) : List Vertrag :=
  (mit s).filter fun v => v.art = a && !v.gebiet && !v.nurFrueher

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

/-- Die Nachbarstaaten Österreichs. -/
def nachbarstaaten : List Staat :=
  [.deutschland, .italien, .liechtenstein, .schweiz, .slowakei, .slowenien, .tschechien, .ungarn]

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal. -/
theorem steuer_eintraege_eindeutig : (vertraege.map fun v => (v.gesetzesnummer, v.art)).Nodup := by decide

/-- Mit jedem Nachbarstaat führt die Liste einen Vertrag über Einkommen und Vermögen. -/
theorem steuer_nachbarn_einkommen : ∀ s ∈ nachbarstaaten, hat s .einkommen = true := by decide

/-- Als suspendiert geführt ist am 1. Jänner 2027 nur das Abkommen mit Russland; die Befristung für Belarus ist abgelaufen. -/
theorem steuer_suspendiert : (vertraege.filter (·.suspendiert)).map (·.staat) = [.russland] := by decide

/-- Mit Deutschland gibt es einen Erbschaftssteuer-Eintrag, aber nur für einen früheren Zeitraum. -/
theorem steuer_erbschaft_deutschland :
    (mit .deutschland).any (·.art = .erbschaft) = true ∧ hat .deutschland .erbschaft = false := by decide

-- Beispiele zur Abfrage
example : hat .schweiz .erbschaft = true := by decide
example : hat .italien .erbschaft = false := by decide
/- Hongkong steht unter China, zählt aber nicht als Abkommen mit China selbst. -/
example : (eigene .china .einkommen).map (·.fundstelle) = ["BGBl. Nr. 679/1992"] := by decide
/- Jersey, Guernsey und Gibraltar stehen unter dem Vereinigten Königreich; für dieses selbst steht dort nichts. -/
example : hat .vereinigtesKoenigreich .auskunft = false := by decide

end AustrianLawLean.Gruppen.Steuervertraege
