import AustrianLawLean.Tierzucht.Strafrahmen

/-!
# NÖ Tierzuchtgesetz 2020: Strafbestimmung § 22

Fassung: RIS, geltende Fassung am 29. Dezember 2026. § 22: LNO40049498 (seit dem 18. August 2020).

§ 22 Abs 1 NÖ TZG 2020 (Auszug): „Soweit die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, begeht eine Verwaltungsübertretung, wer“

§ 22 Abs 2 NÖ TZG 2020 (Auszug; die Geldstrafe steht dort als „€ 7.300,--“): „im Falle der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 3 Wochen zu bestrafen.“ Davor: „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu“

§ 22 Abs 3 NÖ TZG 2020: „Die Strafgelder fließen dem Land zu.“

Im Modell: Geldstrafe bis 7.300 Euro, Ersatzfreiheitsstrafe bis drei Wochen, Behörde nach Abs 2, Subsidiarität nach Abs 1.
Der Paragraph sagt nichts zum Versuch und nichts zum Verfall; nach § 8 Abs 1 VStG ist der Versuch deshalb nicht strafbar.

## Geltungsbeginn

Diese Fassung von § 22 gilt seit 18. August 2020 (RIS-Verzeichnis, Fassung am 29. Dezember 2026). Das RIS führt für § 22 keine frühere Fassung. Für Taten vor diesem Tag antwortet das Modell `nichtGeregelt`; was das frühere Gesetz bestimmte, ist nicht gelesen. Anhängige Verwaltungsstrafverfahren bei Inkrafttreten regelt § 23 Abs 6 (nicht modelliert; das Modell antwortet für Taten vor diesem Tag nicht).

## Nicht modelliert

* Die Tatbestände des Abs 1 (Ziffern 1 bis 27: Anerkennung, Zuchtprogramme, Meldepflichten, Besamung, Verpflichtungen nach der
  Verordnung (EU) 2016/1012). Hier nicht gelesen.
* Die Strafbemessung im Einzelfall und die Verjährung.
* Die Vorschreibung von Kosten für Maßnahmen nach Art. 47 der Verordnung (EU) 2016/1012 neben der Verwaltungsstrafe (§ 18).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 NÖ TZG 2020 (Strafrahmen, Ersatzfreiheitsstrafe, Subsidiarität) | `strafparagraph`

namespace AustrianLawLean.NOeTZG

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- § 22 NÖ TZG 2020: Geldstrafe bis 7.300 Euro und Ersatzfreiheitsstrafe bis 3 Wochen durch die
Bezirksverwaltungsbehörde (Abs 2); Subsidiarität gegenüber gerichtlich strafbaren Handlungen (Abs 1). -/
def strafparagraph : Strafparagraph where
  gesetz := "NÖ TZG 2020"
  paragraph := "§ 22"
  inkraft := { jahr := 2020, monat := 8, tag := 18 }
  behoerde := .wert .bezirksverwaltungsbehoerde
  hoechstbetragEuro := .wert 7300
  ersatzfreiheitWochen := .wert 3
  versuchStrafbar := .schweigt "§ 22 sagt nichts zum Versuch"
  verfall := .schweigt "§ 22 sieht keinen Verfall vor"
  subsidiaer := .wert true

/-- Beispiel: Die Ersatzfreiheitsstrafe ist im Text genannt, der Verfall nicht. -/
example : strafparagraph.ersatzfreiheitWochen = .wert 3 ∧ strafparagraph.verfall ≠ .wert .rechtswidrigVerwendet := by
  decide

end AustrianLawLean.NOeTZG
