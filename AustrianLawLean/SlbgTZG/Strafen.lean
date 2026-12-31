import AustrianLawLean.Tierzucht.Strafrahmen

/-!
# Salzburger Tierzuchtgesetz 2021: Strafbestimmung § 25

Fassung: RIS, geltende Fassung am 29. Dezember 2026. § 25: LSB40025175 (seit dem 1. August 2021).

§ 25 Abs 2 Sbg. TZG 2021 (Auszug): „Verwaltungsübertretungen gemäß Abs 1 sind, unbeschadet sonstiger Folgen (Untersagungen udgl), mit einer Geldstrafe bis zu 7.300 € und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen zu bestrafen.“

§ 25 Abs 3 Sbg. TZG 2021: „Auch der Versuch ist strafbar.“

Im Modell: Geldstrafe bis 7.300 Euro, Ersatzfreiheitsstrafe bis zwei Wochen, Versuch strafbar.
Der Paragraph nennt keine Behörde, keinen Verfall und keine Subsidiarität.

Zur Behörde: § 19 Abs 1 Sbg. TZG 2021 (LSB40025169) sagt: „Zuständige Behörde im Sinn der Verordnung (EU) 2016/1012 sowie Behörde im Sinn dieses Gesetzes und der dazu erlassenen Verordnungen ist das nach den Organisationsvorschriften zuständige Organ der Landwirtschaftskammer, soweit nicht anderes bestimmt ist.“ Nach § 26 Abs 1 VStG sind die Bezirksverwaltungsbehörden zuständig, wenn die Verwaltungsvorschriften dazu nichts
bestimmen (Wortlaut im Modul `VStG.Zustaendigkeit25`). Ob § 19 Abs 1 auch die Strafsachen meint, ist eine offene Lesart; die Strafbehörde bleibt offen.

## Geltungsbeginn

Diese Fassung von § 25 gilt seit 1. August 2021 (RIS-Verzeichnis, Fassung am 29. Dezember 2026). Das RIS führt für § 25 keine frühere Fassung. Für Taten vor diesem Tag antwortet das Modell `nichtGeregelt`; was das frühere Gesetz bestimmte, ist nicht gelesen. Eine eigene Regel über anhängige Strafverfahren bei Inkrafttreten wurde im Gesetzestext nicht gefunden.

## Nicht modelliert

* Die Tatbestände des Abs 1 (Ziffern 1 bis 25) als Straftatbestände. Die zugrunde liegenden Pflichten stehen teilweise in
  `SlbgTZG.Besamung` und `SlbgTZG.Verfahren`.
* Strafbemessung im Einzelfall und Verjährung.
* Die Untersagungen nach Abs 2 („unbeschadet sonstiger Folgen“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 Sbg. TZG 2021 (Strafrahmen, Ersatzfreiheitsstrafe, Versuch) | `strafparagraph`

namespace AustrianLawLean.SlbgTZG

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- § 25 Sbg. TZG 2021: Geldstrafe bis 7.300 Euro und Ersatzfreiheitsstrafe bis 2 Wochen (Abs 2); Versuch strafbar (Abs 3). -/
def strafparagraph : Strafparagraph where
  gesetz := "Sbg. TZG 2021"
  paragraph := "§ 25"
  inkraft := { jahr := 2021, monat := 8, tag := 1 }
  behoerde := .schweigt "§ 25 nennt keine Behörde; § 19 Abs 1 Sbg. TZG 2021 und § 26 Abs 1 VStG: offen"
  hoechstbetragEuro := .wert 7300
  ersatzfreiheitWochen := .wert 2
  versuchStrafbar := .wert true
  verfall := .schweigt "§ 25 sieht keinen Verfall vor"
  subsidiaer := .schweigt "§ 25 enthält keine Subsidiaritätsklausel"

/-- Beispiel: Der Versuch ist strafbar, eine Behörde ist im Paragraphen nicht genannt. -/
example : strafparagraph.versuchStrafbar = .wert true ∧ nenntWert strafparagraph.behoerde = false := by
  decide

end AustrianLawLean.SlbgTZG
