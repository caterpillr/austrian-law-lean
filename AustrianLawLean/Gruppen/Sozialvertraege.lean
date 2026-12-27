import AustrianLawLean.Gruppen.SozialvertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über soziale Sicherheit‘: Abfragen und Sätze

Welche zweiseitigen Abkommen über soziale Sicherheit, Durchführungsvereinbarungen, Verträge zur
Arbeitslosenversicherung und zur Kostenerstattung führt das RIS mit einem Staat? Schema und Instanzen stehen in
`AustrianLawLean/Gruppen/SozialvertraegeListe.lean` (erzeugt von `tools/laendervertraege.py` aus
`site/laendervertraege.json`, denselben Daten wie die Seite „Pension und Krankenversicherung mit anderen Ländern“). Die
Liste gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen und Hinweise abgerufen am 27. Dezember 2026.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Das Abkommen mit Jugoslawien ist im Verhältnis zum Kosovo seit 29. August 2012 bis auf die Regeln über das anzuwendende
  Recht suspendiert (BGBl. III Nr. 132/2012) (`sozial_suspendiert`).
* Von den Staaten außerhalb von EU, EWR und Schweiz nennt in Art. 2 das Arbeitslosengeld oder die
  Arbeitslosenversicherung für die Leistungen: Bosnien und Herzegowina, Israel, Montenegro, Nordmazedonien, Serbien und das
  Vereinigte Königreich (`sozial_arbeitslosengeld_drittstaaten`).

## Nicht modelliert

* Der Inhalt der Verträge, ihr persönlicher, zeitlicher und räumlicher Geltungsbereich, die Ausnahmen beim Abkommen mit dem
  Vereinigten Königreich und ob Unionsrecht (Verordnung (EG) Nr. 883/2004) oder das Protokoll mit dem Vereinigten
  Königreich einen Vertrag verdrängt.
* Die mehrseitigen Übereinkommen und die Verträge unter „Weitere Verträge“ der Seite. Kein Eintrag heißt nicht, dass kein
  Schutz besteht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über soziale Sicherheit laut RIS, je Staat | `mit`, `eigene`, `hat`, `sozial_nachbarn_abkommen`

namespace AustrianLawLean.Gruppen.Sozialvertraege

/-- Die Einträge zu einem Staat. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte zu einem Staat. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter (·.art = a)

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

/-- Die Nachbarstaaten Österreichs. -/
def nachbarstaaten : List Staat :=
  [.deutschland, .italien, .liechtenstein, .schweiz, .slowakei, .slowenien, .tschechien, .ungarn]

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal. -/
theorem sozial_eintraege_eindeutig : (vertraege.map fun v => (v.gesetzesnummer, v.art)).Nodup := by decide

/-- Mit jedem Nachbarstaat führt die Liste ein Abkommen über soziale Sicherheit. -/
theorem sozial_nachbarn_abkommen : ∀ s ∈ nachbarstaaten, hat s .abkommen = true := by decide

set_option maxRecDepth 8000 in
/-- Zu jeder Durchführungsvereinbarung der Liste gibt es mit demselben Staat ein Abkommen. -/
theorem sozial_durchfuehrung_hat_abkommen :
    ∀ v ∈ vertraege, v.art = .durchfuehrung → hat v.staat .abkommen = true := by decide

/-- Teilweise suspendiert führt das RIS nur das Abkommen im Verhältnis zum Kosovo. -/
theorem sozial_suspendiert : (vertraege.filter (·.suspendiert)).map (·.staat) = [.kosovo] := by decide

/-- Die Staaten außerhalb von EU, EWR und Schweiz, deren Abkommen die Leistungen bei Arbeitslosigkeit erfasst. -/
theorem sozial_arbeitslosengeld_drittstaaten :
    (vertraege.filter (·.arbeitslosengeld)).map (·.staat) =
      [.bosnienUndHerzegowina, .israel, .montenegro, .nordmazedonien, .serbien, .vereinigtesKoenigreich] := by decide

/-- Eigene Verträge zur Arbeitslosenversicherung führt die Liste nur mit Deutschland und der Schweiz. -/
theorem sozial_arbeitslosenversicherung :
    ((vertraege.filter (·.art = .arbeitslos)).map (·.staat)).eraseDups = [.deutschland, .schweiz] := by decide

-- Beispiele zur Abfrage
example : hat .tuerkei .abkommen = true := by decide
example : hat .serbien .durchfuehrung = true := by decide
/- Mit Argentinien steht nur ein Vertrag über Arbeitsunfälle in der Liste, kein Abkommen über soziale Sicherheit. -/
example : hat .argentinien .abkommen = false ∧ hat .argentinien .sonstiges = true := by decide
example : (eigene .kanada .abkommen).map (·.fundstelle) = ["BGBl. III Nr. 47/2023", "BGBl. III Nr. 199/2023"] := by decide

end AustrianLawLean.Gruppen.Sozialvertraege
