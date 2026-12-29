import AustrianLawLean.Tierzucht.Strafrahmen

/-!
# Kärntner Tierzuchtgesetz 2020 (K-TZG 2020): Strafbestimmung § 19

Fassung: RIS, geltende Fassung am 29. Dezember 2026. § 19: LKT40014851 (in dieser Fassung seit dem 29. Juli 2020).

§ 19 Abs 1 K-TZG 2020 (Auszug): „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7.300 Euro zu bestrafen.“

§ 19 Abs 2 K-TZG 2020 (Auszug): „Der Verfall von Samen, Eizellen oder Embryonen, die entgegen den Bestimmungen dieses Gesetzes oder von Verordnungen aufgrund dieses Gesetzes in Verkehr gebracht, abgegeben oder verwendet werden, kann gegenüber jeder Person, der Samen, Eizellen oder Embryonen gehören, von der Bezirksverwaltungsbehörde ausgesprochen werden.“

Im Modell: die Geldstrafe bis 7.300 Euro und die Behörde nach Abs 1; der Verfall nach Abs 2 (Befugnis, kein Zwang).
Der Paragraph sagt nichts zu Ersatzfreiheitsstrafe, Versuch und Subsidiarität; insoweit gilt das VStG (`Tierzucht.Strafrahmen`):
Ersatzfreiheitsstrafe höchstens zwei Wochen, Versuch nicht strafbar.

## Geltungsbeginn

Diese Fassung von § 19 gilt seit 29. Juli 2020 (RIS-Verzeichnis, Fassung am 29. Dezember 2026). Das RIS führt für § 19 keine frühere Fassung. Für Taten vor diesem Tag antwortet das Modell `nichtGeregelt`; was das frühere Gesetz bestimmte, ist nicht gelesen. Anhängige Verwaltungsstrafverfahren bei Inkrafttreten regelt § 21 Abs 10 (nicht modelliert; das Modell antwortet für Taten vor diesem Tag nicht).

## Nicht modelliert

* Die Tatbestände des Abs 1 (Ziffern 1 bis 31: Anerkennung, Zuchtprogramme, Meldepflichten, Besamung, Verpflichtungen nach der
  Verordnung (EU) 2016/1012). Sie setzen Pflichten voraus, die in den §§ 2 bis 18 und im Unionsrecht stehen; hier nicht gelesen.
* Die Verjährung und die Strafbemessung im Einzelfall (§ 19 bestimmt nur den Rahmen).
* Die Vorschreibung von Kosten für Maßnahmen nach Art. 47 der Verordnung (EU) 2016/1012 neben der Verwaltungsstrafe (§ 17).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 K-TZG 2020 (Strafrahmen, Behörde, Verfall) | `strafparagraph`

namespace AustrianLawLean.KTZG

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- § 19 K-TZG 2020: Geldstrafe bis 7.300 Euro durch die Bezirksverwaltungsbehörde (Abs 1), Verfall (Abs 2).
Die Ersatzfreiheitsstrafe, der Versuch und eine Subsidiaritätsklausel stehen nicht im Paragraphen. -/
def strafparagraph : Strafparagraph where
  gesetz := "K-TZG 2020"
  paragraph := "§ 19"
  inkraft := { jahr := 2020, monat := 7, tag := 29 }
  behoerde := .wert .bezirksverwaltungsbehoerde
  hoechstbetragEuro := .wert 7300
  ersatzfreiheitWochen := .schweigt "§ 19 nennt keine Ersatzfreiheitsstrafe"
  versuchStrafbar := .schweigt "§ 19 sagt nichts zum Versuch"
  verfall := .wert .rechtswidrigVerwendet
  subsidiaer := .schweigt "§ 19 enthält keine Subsidiaritätsklausel"

/-- Beispiel: Der Verfall ist im Paragraphen eine Befugnis, und der Versuch steht nicht drin. -/
example : strafparagraph.verfall = .wert .rechtswidrigVerwendet ∧ strafparagraph.versuchStrafbar ≠ .wert true := by
  decide

end AustrianLawLean.KTZG
