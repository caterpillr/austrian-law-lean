import AustrianLawLean.Tierzucht.Strafrahmen

/-!
# Tiroler Tierzuchtgesetz 2019: Strafbestimmung § 19

Fassung: RIS, geltende Fassung am 29. Dezember 2026. § 19: LTI40042375 (seit dem 1. Mai 2019).

§ 19 Abs 1 Tir. TZG 2019 (Auszug): „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7.300,- Euro zu bestrafen.“

§ 19 Abs 2 Tir. TZG 2019 (Auszug): „Der Verfall von Samen, Eizellen oder Embryonen, die entgegen den Bestimmungen dieses Gesetzes oder von Verordnungen aufgrund dieses Gesetzes in Verkehr gebracht, abgegeben oder verwendet werden, und von Samen, der mit Erbfehlern behaftet ist, kann gegenüber jeder Person, der Samen, Eizellen oder Embryonen gehören, von der Bezirksverwaltungsbehörde ausgesprochen werden.“

Im Modell: Geldstrafe bis 7.300 Euro durch die Bezirksverwaltungsbehörde, Verfall als Befugnis.
Der Paragraph sagt nichts zur Ersatzfreiheitsstrafe, zum Versuch und zur Subsidiarität; insoweit gilt das VStG
(`Tierzucht.Strafrahmen`): Ersatzfreiheitsstrafe höchstens zwei Wochen, Versuch nicht strafbar.

## Geltungsbeginn

Diese Fassung von § 19 gilt seit 1. Mai 2019 (RIS-Verzeichnis, Fassung am 29. Dezember 2026). Das RIS führt für § 19 keine frühere Fassung. Für Taten vor diesem Tag antwortet das Modell `nichtGeregelt`; was das frühere Gesetz bestimmte, ist nicht gelesen. Anhängige Verwaltungsstrafverfahren bei Inkrafttreten regelt § 21 Abs 8 (nicht modelliert; das Modell antwortet für Taten vor diesem Tag nicht).

## Nicht modelliert

* Die Tatbestände des Abs 1 (Ziffern 1 bis 27) als Straftatbestände. Die zugrunde liegenden Pflichten stehen teilweise in
  `TirTZG.Besamung` und `TirTZG.Verfahren`.
* Strafbemessung im Einzelfall und Verjährung.
* Die Vorschreibung von Kosten für Maßnahmen nach Art. 47 der Verordnung (EU) 2016/1012 neben der Verwaltungsstrafe (§ 17).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 Tir. TZG 2019 (Strafrahmen, Behörde, Verfall) | `strafparagraph`

namespace AustrianLawLean.TirTZG

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- § 19 Tir. TZG 2019: Geldstrafe bis 7.300 Euro durch die Bezirksverwaltungsbehörde (Abs 1), Verfall (Abs 2). -/
def strafparagraph : Strafparagraph where
  gesetz := "Tir. TZG 2019"
  paragraph := "§ 19"
  inkraft := { jahr := 2019, monat := 5, tag := 1 }
  behoerde := .wert .bezirksverwaltungsbehoerde
  hoechstbetragEuro := .wert 7300
  ersatzfreiheitWochen := .schweigt "§ 19 nennt keine Ersatzfreiheitsstrafe"
  versuchStrafbar := .schweigt "§ 19 sagt nichts zum Versuch"
  verfall := .wert .rechtswidrigOderErbfehlerSamen
  subsidiaer := .schweigt "§ 19 enthält keine Subsidiaritätsklausel"

/-- Beispiel: Der Verfall ist im Paragraphen eine Befugnis, der Versuch steht nicht drin. -/
example : strafparagraph.verfall = .wert .rechtswidrigOderErbfehlerSamen ∧ strafparagraph.versuchStrafbar ≠ .wert true := by
  decide

end AustrianLawLean.TirTZG
