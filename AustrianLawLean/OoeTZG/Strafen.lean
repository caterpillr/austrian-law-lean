import AustrianLawLean.Tierzucht.Strafrahmen

/-!
# Oö. Tierzuchtgesetz 2019: Strafbestimmung § 20

Fassung: RIS, geltende Fassung am 29. Dezember 2026. § 20: LOO40020637 (seit dem 24. Dezember 2019).

§ 20 Oö. TZG 2019 (Auszug): „Eine Verwaltungsübertretung begeht und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7.300 Euro zu bestrafen, wer“

Im Modell: Geldstrafe bis 7.300 Euro durch die Bezirksverwaltungsbehörde.
Der Paragraph sagt nichts zur Ersatzfreiheitsstrafe, zum Versuch, zum Verfall und zur Subsidiarität. Nach dem VStG gilt:
Ersatzfreiheitsstrafe höchstens zwei Wochen, Versuch nicht strafbar, keine Verwaltungsstrafe neben einer gerichtlich
strafbaren Tat (`Tierzucht.Strafrahmen`).

## Geltungsbeginn

Diese Fassung von § 20 gilt seit 24. Dezember 2019 (RIS-Verzeichnis, Fassung am 29. Dezember 2026). Das RIS führt für § 20 keine frühere Fassung. Für Taten vor diesem Tag antwortet das Modell `nichtGeregelt`; was das frühere Gesetz bestimmte, ist nicht gelesen. Eine eigene Regel über anhängige Strafverfahren bei Inkrafttreten wurde im Gesetzestext nicht gefunden.

## Nicht modelliert

* Die Tatbestände (die Ziffern der Aufzählung nach „wer“; Verpflichtungen nach der Verordnung (EU) 2016/1012). Hier nicht gelesen.
* Strafbemessung im Einzelfall und Verjährung.
* Die Vorschreibung von Kosten für Maßnahmen nach Art. 47 der Verordnung (EU) 2016/1012 neben der Verwaltungsstrafe (§ 16).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 Oö. TZG 2019 (Strafrahmen, Behörde) | `strafparagraph`

namespace AustrianLawLean.OoeTZG

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- § 20 Oö. TZG 2019: Geldstrafe bis 7.300 Euro durch die Bezirksverwaltungsbehörde. -/
def strafparagraph : Strafparagraph where
  gesetz := "Oö. TZG 2019"
  paragraph := "§ 20"
  inkraft := { jahr := 2019, monat := 12, tag := 24 }
  behoerde := .wert .bezirksverwaltungsbehoerde
  hoechstbetragEuro := .wert 7300
  ersatzfreiheitWochen := .schweigt "§ 20 nennt keine Ersatzfreiheitsstrafe"
  versuchStrafbar := .schweigt "§ 20 sagt nichts zum Versuch"
  verfall := .schweigt "§ 20 sieht keinen Verfall vor"
  subsidiaer := .schweigt "§ 20 enthält keine Subsidiaritätsklausel"

/-- Beispiel: Die Behörde ist genannt, eine Ersatzfreiheitsstrafe nicht. -/
example : strafparagraph.behoerde = .wert .bezirksverwaltungsbehoerde ∧ nenntWert strafparagraph.ersatzfreiheitWochen = false := by
  decide

end AustrianLawLean.OoeTZG
