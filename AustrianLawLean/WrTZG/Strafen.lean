import AustrianLawLean.Tierzucht.Strafrahmen

/-!
# Wiener Tierzuchtgesetz 2021: Strafbestimmung § 19

Fassung: RIS, geltende Fassung am 29. Dezember 2026. § 19: LWI40015620 (seit dem 5. November 2022).

§ 19 Abs 1 Wr. TZG 2021 (Auszug): „Eine Verwaltungsübertretung begeht und ist vom Magistrat mit einer Geldstrafe bis zu 7.300 Euro zu bestrafen, wer“

§ 19 Abs 2 Wr. TZG 2021: „Der Versuch ist strafbar.“

Im Modell: Geldstrafe bis 7.300 Euro durch den Magistrat; der Versuch ist strafbar.
Der Paragraph sagt nichts zur Ersatzfreiheitsstrafe, zum Verfall und zur Subsidiarität.

## Geltungsbeginn

Diese Fassung von § 19 gilt seit 5. November 2022 (RIS-Verzeichnis, Fassung am 29. Dezember 2026). Das RIS führt für § 19 keine frühere Fassung. Für Taten vor diesem Tag antwortet das Modell `nichtGeregelt`; was das frühere Gesetz bestimmte, ist nicht gelesen. Inkrafttreten und Übergangsbestimmungen des Gesetzes sind hier nicht geprüft.

## Nicht modelliert

* Die Tatbestände des Abs 1 (Ziffern 1 bis 26: Anerkennung, Zuchtprogramme, Meldungen, Besamung, Verpflichtungen nach der
  Verordnung (EU) 2016/1012). Hier nicht gelesen.
* Die Ersatzfreiheitsstrafe: im Gesetz nicht geregelt. Ob das Landes-Verwaltungsstrafrecht etwas bestimmt, ist nicht gelesen.
* Strafbemessung im Einzelfall und Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 Wr. TZG 2021 (Strafrahmen, Magistrat, Versuch) | `strafparagraph`

namespace AustrianLawLean.WrTZG

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- § 19 Wr. TZG 2021: Geldstrafe bis 7.300 Euro durch den Magistrat (Abs 1); der Versuch ist strafbar (Abs 2). -/
def strafparagraph : Strafparagraph where
  gesetz := "Wr. TZG 2021"
  paragraph := "§ 19"
  inkraft := { jahr := 2022, monat := 11, tag := 5 }
  behoerde := .wert .magistrat
  hoechstbetragEuro := .wert 7300
  ersatzfreiheitWochen := .schweigt "§ 19 nennt keine Ersatzfreiheitsstrafe"
  versuchStrafbar := .wert true
  verfall := .schweigt "§ 19 sieht keinen Verfall vor"
  subsidiaer := .schweigt "§ 19 enthält keine Subsidiaritätsklausel"

/-- Beispiel: Der Magistrat verhängt die Strafe, und der Versuch ist strafbar. -/
example : strafparagraph.behoerde = .wert .magistrat ∧ strafparagraph.versuchStrafbar = .wert true := by
  decide

end AustrianLawLean.WrTZG
