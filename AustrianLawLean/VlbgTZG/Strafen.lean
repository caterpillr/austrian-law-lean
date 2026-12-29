import AustrianLawLean.Tierzucht.Strafrahmen

/-!
# Vorarlberger Tierzuchtgesetz: Strafbestimmung § 26

Fassung: RIS, geltende Fassung am 29. Dezember 2026. § 26: LVB40038695 (seit dem 4. September 2019).

§ 26 Abs 2 Vlbg. TZG (Auszug): „Übertretungen nach Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis 7.300 Euro zu bestrafen.“

§ 26 Abs 3 Vlbg. TZG: „Der Versuch ist strafbar.“

§ 26 Abs 4 Vlbg. TZG: „Die Behörde ist vom Ausgang des Strafverfahrens in Kenntnis zu setzen.“

Im Modell: Geldstrafe bis 7.300 Euro durch die Bezirkshauptmannschaft; der Versuch ist strafbar.
Der Paragraph sagt nichts zur Ersatzfreiheitsstrafe, zum Verfall und zur Subsidiarität. Für die Ersatzfreiheitsstrafe gilt § 16
Abs 2 VStG: höchstens zwei Wochen. Abs 4 ist eine Mitteilungspflicht
an die Behörde und hier nicht modelliert.

## Geltungsbeginn

Diese Fassung von § 26 gilt seit 4. September 2019 (RIS-Verzeichnis, Fassung am 29. Dezember 2026). Das RIS führt für § 26 keine frühere Fassung. Für Taten vor diesem Tag antwortet das Modell `nichtGeregelt`; was das frühere Gesetz bestimmte, ist nicht gelesen. Anhängige Verwaltungsstrafverfahren bei Inkrafttreten regelt § 27 Abs 8 (nicht modelliert; das Modell antwortet für Taten vor diesem Tag nicht).

## Nicht modelliert

* Die Tatbestände des Abs 1 (Buchstaben a bis x: Anerkennung, Zuchtprogramme, Meldungen, Besamung, Verpflichtungen nach der
  EU-Tierzuchtverordnung). Hier nicht gelesen.
* Die Mitteilungspflicht nach Abs 4 und die Strafbemessung im Einzelfall.
* Die Vorschreibung von Kosten für Maßnahmen nach Art. 47 der Verordnung (EU) 2016/1012 neben der Verwaltungsstrafe (§ 20).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 Vlbg. TZG (Strafrahmen, Bezirkshauptmannschaft, Versuch) | `strafparagraph`

namespace AustrianLawLean.VlbgTZG

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- § 26 Vlbg. TZG: Geldstrafe bis 7.300 Euro durch die Bezirkshauptmannschaft (Abs 2); der Versuch ist strafbar (Abs 3). -/
def strafparagraph : Strafparagraph where
  gesetz := "Vlbg. TZG"
  paragraph := "§ 26"
  inkraft := { jahr := 2019, monat := 9, tag := 4 }
  behoerde := .wert .bezirkshauptmannschaft
  hoechstbetragEuro := .wert 7300
  ersatzfreiheitWochen := .schweigt "§ 26 nennt keine Ersatzfreiheitsstrafe"
  versuchStrafbar := .wert true
  verfall := .schweigt "§ 26 sieht keinen Verfall vor"
  subsidiaer := .schweigt "§ 26 enthält keine Subsidiaritätsklausel"

/-- Beispiel: Die Bezirkshauptmannschaft verhängt die Strafe; eine Ersatzfreiheitsstrafe ist nicht genannt. -/
example : strafparagraph.behoerde = .wert .bezirkshauptmannschaft ∧ nenntWert strafparagraph.ersatzfreiheitWochen = false := by
  decide

end AustrianLawLean.VlbgTZG
