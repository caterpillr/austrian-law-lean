import AustrianLawLean.Grundlagen.Datum

/-!
# Zeitliches Regime des EheG (§§ 131, Novellen 2017 und 2025)

Welche Fassung der §§ 1 bis 66 anzuwenden ist, hängt je nach Bestimmung am Tag der **Eheschließung** oder am Tag, an dem der
**verfahrenseinleitende Schriftsatz** bei Gericht eingebracht wird. Dieses Modul rechnet nur diese Weichen; die Fassungsunterschiede
selbst stehen in den Modulen der Bestimmungen.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, Ehegesetz (Gesetzesnummer `10001871`): § 131 (`NOR40270609`).

Zitate:
* **§ 131 Abs 1 Z 1 EheG** (`NOR40270609`): „Die §§ 1, 15, 22, 28, 29, 35, 39a, 40, 41, 47, 50, 54, 61, 69 und 69b samt
  Überschriften, die Überschrift vor § 31 und der Entfall der §§ 2, 3, 51 und 102 samt Überschriften in der Fassung des 2. ErwSchG
  treten mit 1. Juli 2018 in Kraft.“
* **§ 131 Abs 2 Z 1 EheG:** „Die §§ 1, 6, 10, § 22 Abs. 1, § 28 Abs. 1, § 33, § 40 Abs. 1 (Anm.: wohl gemeint: § 40 Abs. 2) ,
  § 42 Abs. 2 samt Überschriften und die Aufhebung des § 35 samt Überschrift treten mit 1. August 2025 in Kraft.“
* **§ 131 Abs 2 Z 2 EheG:** „Die §§ 1 und 6, 10, 22, 35, 40 und 42 sind in der Fassung vor dem EPaRÄG 2025 anzuwenden, wenn die
  Ehe vor Inkrafttreten des EPaRÄG 2025 geschlossen wurde.“
* **§ 131 Abs 1 Z 2 Satz 2 EheG:** „Die §§ 28, 29, 35, 39a, 40, 41, 47, 50, 54, 61, 69 und 69b in dieser Fassung sind auf Verfahren
  anzuwenden, in denen der verfahrenseinleitende Schriftsatz nach dem 30. Juni 2018 bei Gericht eingebracht wurde.“
* **Art VII Z 4 BGBl I 125/1999** (`NOR12160385`): „§§ 68a und 69b Ehegesetz sind auf Unterhaltsansprüche auf Grund von Scheidungen
  anzuwenden, bei denen die mündliche Streitverhandlung erster Instanz im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes noch
  nicht geschlossen war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Inkrafttreten und Entfall anderer Paragraphen (§§ 2, 3, 51, 102) sind nicht Teil der Weiche; § 131 selbst gehört zu Paket 3.

## Rechtsprechung

Zu § 131 wurde keine Rechtsprechung abgefragt (Übergangsrecht; die Fassungsweichen sind an den Bestimmungen zitiert).

## Spannungen

### § 28 Abs 1 und § 33 haben 2025 keine Übergangsbestimmung für frühere Ehen

**Art:** Ergänzung
**Wortlaut:** § 131 Abs 2 Z 2 nennt „§§ 1 und 6, 10, 22, 35, 40 und 42“, nicht § 28 und nicht § 33.
**Rechtsprechung:** Dazu ist keine bekannt (nicht gesondert gesucht).
**Modell:** Für §§ 28 und 33 zählt die seit 1. August 2025 geltende Fassung auch bei älteren Ehen, für § 35 in der alten Fassung die
alte (Z 2). Daraus folgt eine Reibung: Der neue § 33 nennt § 35 nicht mehr, § 35 alt bleibt aber für Ehen vor dem 1. August 2025
anwendbar (Modul `EheG.Aufhebung`).

## Annahmen

* Die Novelle 2025 knüpft an den Tag der Eheschließung an, die Verfahrensregeln von 2018 an den Tag des verfahrenseinleitenden
  Schriftsatzes; beide Tage sind Eingaben.
* Für §§ 28 und 33 seit 2025 zählt ohne Übergangsregel der Tag des Verfahrens (Schriftsatz), siehe Spannung.

## Nicht modelliert

* Übergangsbestimmungen anderer Novellen (Art XXIII BGBl 280/1978, die übrigen Ziffern von Art VII BGBl I 125/1999, Art 32 BGBl I
  112/2003), soweit sie hier nicht gerechnet sind; § 45, § 61 und § 69 rechnen sie im jeweiligen Modul, BGBl I 75/2009 in
  `AussStrG.Uebergangsrecht.neu2009Nr75`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 131 EheG (Weiche Eheschließungstag 1. 8. 2025, Schriftsatz nach dem 30. 6. 2018, Verhandlungsschluss 2000) | `ehegNeuesRechtGrenze`, `ehegVerfahren2018Grenze`, `ehegUnterhalt1999Grenze`

namespace AustrianLawLean.EheG.Geltung

open AustrianLawLean.Grundlagen

/-- Welche Fassung der Novelle 2025 (§ 131 Abs 2 Z 2) auf eine Ehe anzuwenden ist. -/
inductive Ehefassung where
  /-- Ehe vor dem 1. August 2025 geschlossen: die Fassung davor. -/
  | vor2025
  /-- Ehe ab dem 1. August 2025 geschlossen (oder erst geplant): die geltende Fassung. -/
  | ab2025
  deriving DecidableEq, Repr

/-- § 131 Abs 2 Z 2: Weiche nach dem Tag der Eheschließung. -/
def ehefassung (geschlossen : Datum) : Ehefassung :=
  if Datum.lt geschlossen ⟨2025, 8, 1⟩ then .vor2025 else .ab2025

/-- § 131 Abs 1 Z 2: Gelten die Verfahrensregeln des 2. ErwSchG? Ja, wenn der verfahrenseinleitende Schriftsatz nach dem
    30. Juni 2018 eingebracht wurde. -/
def verfahren2018 (schriftsatz : Datum) : Bool := Datum.lt ⟨2018, 6, 30⟩ schriftsatz

/-- Art VII Z 4 BGBl I 125/1999: §§ 68a und 69b gelten für Unterhaltsansprüche aus Scheidungen, deren mündliche
    Streitverhandlung erster Instanz am 1. Jänner 2000 noch nicht geschlossen war, also am 1. Jänner 2000 oder später
    geschlossen wurde. -/
def unterhalt1999 (schlussDerVerhandlung : Datum) : Bool := !Datum.lt schlussDerVerhandlung ⟨2000, 1, 1⟩

/-- Grenztag 1999: eine am 31. Dezember 1999 geschlossene Verhandlung zählt nicht. -/
theorem ehegUnterhalt1999Grenze :
    unterhalt1999 ⟨1999, 12, 31⟩ = false ∧ unterhalt1999 ⟨2000, 1, 1⟩ = true := by decide

/-- Grenztage der Weiche 2025: Der 31. Juli 2025 ist alt, der 1. August 2025 neu. -/
theorem ehegNeuesRechtGrenze :
    ehefassung ⟨2025, 7, 31⟩ = .vor2025 ∧ ehefassung ⟨2025, 8, 1⟩ = .ab2025 := by decide

/-- Grenztage der Weiche 2018: Am 30. Juni 2018 gilt sie noch nicht, am 1. Juli 2018 schon. -/
theorem ehegVerfahren2018Grenze :
    verfahren2018 ⟨2018, 6, 30⟩ = false ∧ verfahren2018 ⟨2018, 7, 1⟩ = true := by decide

end AustrianLawLean.EheG.Geltung
