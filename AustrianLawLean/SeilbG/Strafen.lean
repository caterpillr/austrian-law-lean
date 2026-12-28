import AustrianLawLean.Grundlagen.Datum

/-!
# Verwaltungsstrafen (SeilbG 2003 §§ 113 bis 116, 122 Abs 1)

Fassung: RIS, Gesamtfassung des Seilbahngesetzes 2003 (Gesetzesnummer 20002994), Stand 22. Dezember 2026.
Dokumentnummern (ab 1. Dezember 2018): § 113 `NOR40209259`, § 114 `NOR40209260`, § 115 `NOR40209261`, § 116 `NOR40209262`,
§ 122 `NOR40209267`. Frühere Fassungen: § 113 `NOR40046241` (22. November 2003 bis 13. November 2007) und `NOR40092171` (bis
30. November 2018), § 114 `NOR40046242` und § 115 `NOR40046243` (bis 30. November 2018).
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 113 Abs 1:** „Wer den Bestimmungen der §§ 53, 55, 56, 106, 107 und 108 zuwider handelt, begeht eine Verwaltungsübertretung und ist von der Behörde mit einer Geldstrafe bis zu 3 000 € zu bestrafen.“
* **§ 113 Abs 2:** „ist von der Behörde mit einer Geldstrafe bis zu 15 000 € zu bestrafen.“
* **§ 114 Abs 1:** „Wer eine Seilbahnanlage ohne die erforderliche Baugenehmigung oder Betriebsbewilligung baut, verändert oder betreibt, begeht eine Verwaltungsübertretung und ist von der Behörde mit einer Geldstrafe bis zu 20 000 € zu bestrafen.“
* **§ 114 Abs 2:** „Wer eine Seilbahnanlage ohne Genehmigung gemäß § 90 länger als ein halbes Jahr einstellt oder ohne Genehmigung gemäß § 52 beseitigt“
* **§ 115:** „Wer seinen Verpflichtungen gemäß §§ 49, 49a und 51 nicht nachkommt, begeht eine Verwaltungsübertretung und ist von der Behörde mit einer Geldstrafe bis zu 15 000 € zu bestrafen.“
* **§ 116 (Schluss):** „ist von der Behörde mit einer Geldstrafe bis zu 50 000 € zu bestrafen.“
* **§ 113 Abs 2 in der Fassung bis 30. November 2018 (`NOR40092171`):** „trotz Ermahnung“ und „mit einer Geldstrafe bis zu 8 000 €, zu bestrafen.“
* **§ 114 in der Fassung bis 30. November 2018 (`NOR40046242`):** „mit einer Geldstrafe bis zu 10 000 €, zu bestrafen.“
* **§ 122 Abs 1:** „Die Strafbestimmungen gemäß Abschnitt 20 dieses Bundesgesetzes sind ab 3. Mai 2004 anzuwenden.“

## Geltungsbeginn

Gelesen: § 122 (Inkrafttreten). Modelliert sind die Strafsätze ab dem 3. Mai 2004 (§ 122 Abs 1) in den Fassungen bis
30. November 2018 und seit dem 1. Dezember 2018 (BGBl. I Nr. 79/2018); `stichtag` ist der Tag der Tat.

## Rechtsprechung

VwGH, Normsuche ‚SeilbG 2003 §‘ 113 und 114 (28. Dezember 2026): keine Treffer. Zu den §§ 115 und 116 nicht gesucht.

## Befunde

* **Strafrahmen seit 1. Dezember 2018 höher (`strafrahmen_alt`):** Für den Betrieb ohne Bewilligung stieg der Rahmen von 10 000 auf
  20 000 Euro, für versäumte Überprüfungen von 10 000 auf 15 000 Euro, für Organe von 8 000 auf 15 000 Euro; bei den Organen
  entfiel zugleich die Voraussetzung ‚trotz Ermahnung‘.
* **Einstellen ohne Genehmigung erst nach einem halben Jahr (`einstellung_strafbar_gdw`):** § 114 Abs 2 straft erst ein Einstellen,
  das länger als ein halbes Jahr dauert; vor dem 1. Dezember 2018 nannte § 114 weder das Einstellen noch das Beseitigen.

## Nicht modelliert

* Vor dem 3. Mai 2004 galten die Strafbestimmungen des Eisenbahngesetzes 1957 bzw. der Gewerbeordnung 1994 (§ 122 Abs 1
  Satz 2): `strafrahmen` gibt für frühere Tattage kein Ergebnis.
* Ob ein Organ durch das Einstellen nach § 113 Abs 2 (etwa mit § 99 oder Anordnungen) strafbar ist: `einstellungStrafbar` und
  `einstellungStrafbarZum` antworten nur für § 114 Abs 2.
* Strafbehörde (§§ 14b, 14c).
* § 116 vor dem 1. Dezember 2018 (frühere Fassung nicht gelesen).
* Die einzelnen Unionsverstöße des § 116 Z 1 bis 24: hier nur der Strafrahmen.
* Ob eine später geänderte Fassung für den Täter günstiger ist (§ 1 Abs 2 VStG), Verjährung (§§ 31, 32 VStG), Strafbemessung
  (§ 19 VStG), Verschulden (§ 5 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113, 114, 115, 116, 122 Abs 1 SeilbG | `strafrahmen_alt`, `einstellung_strafbar_gdw`, `strafrahmen_hoechstens`

namespace AustrianLawLean.SeilbG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Übertretungen der §§ 113 bis 116. -/
inductive Uebertretung where
  /-- § 113 Abs 1: §§ 53, 55, 56, 106, 107, 108. -/
  | anrainerOderFahrgast
  /-- § 113 Abs 2: Organ oder Bediensteter gegen Pflichten des Unternehmens, Betriebsvorschrift oder Anordnungen. -/
  | unternehmensPflicht
  /-- § 113 Abs 2: Organ oder Bediensteter gegen Verordnungen oder darauf gestützte Anordnungen (erst seit 14. November 2007). -/
  | verordnungsVerstoss
  /-- § 114 Abs 1: Bau, Änderung oder Betrieb ohne Baugenehmigung oder Betriebsbewilligung. -/
  | ohneBewilligung
  /-- § 114 Abs 2 erster Fall: Einstellung ohne Genehmigung nach § 90 länger als ein halbes Jahr. -/
  | einstellung
  /-- § 114 Abs 2 zweiter Fall: Beseitigung ohne Genehmigung nach § 52. -/
  | beseitigung
  /-- § 115: §§ 49, 49a, 51. -/
  | ueberpruefungsPflicht
  /-- § 116: Wirtschaftsakteur gegen die Verordnung (EU) 2016/424. -/
  | wirtschaftsakteur
  deriving DecidableEq, Repr

/-- Höchststrafe in Cent ab dem 1. Dezember 2018. -/
def hoechststrafeCent : Uebertretung → Nat
  | .anrainerOderFahrgast => 300000
  | .unternehmensPflicht => 1500000
  | .verordnungsVerstoss => 1500000
  | .ohneBewilligung => 2000000
  | .einstellung => 2000000
  | .beseitigung => 2000000
  | .ueberpruefungsPflicht => 1500000
  | .wirtschaftsakteur => 5000000

/-- Ergebnis für einen Tattag. -/
inductive Rahmen where
  /-- Geldstrafe bis zu diesem Betrag in Cent. -/
  | bisCent (cent : Nat)
  /-- Nur, wenn der Täter trotz Ermahnung nicht Folge geleistet hat (§ 113 Abs 2 vor 2018). -/
  | bisCentNachErmahnung (cent : Nat)
  /-- Das Gesetz nannte damals keinen Tatbestand dafür. -/
  | keinTatbestand
  /-- Anderes Gesetz oder ungelesene Fassung. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- §§ 113 und 114 in den Fassungen bis 30. November 2018 (ab dem 3. Mai 2004, § 122 Abs 1). -/
def rahmenAlt : Uebertretung → Rahmen
  | .anrainerOderFahrgast => .bisCent 300000
  | .unternehmensPflicht => .bisCentNachErmahnung 800000
  | .verordnungsVerstoss => .bisCentNachErmahnung 800000
  | .ohneBewilligung => .bisCent 1000000
  | .einstellung => .keinTatbestand
  | .beseitigung => .keinTatbestand
  | .ueberpruefungsPflicht => .bisCent 1000000
  | .wirtschaftsakteur => .nichtModelliert

/-- §§ 113 bis 116 nach dem Tattag (§ 1 Abs 2 VStG: Es gilt das Recht zur Zeit der Tat). Die Pflicht zur Generalrevision
(§ 49a) gilt erst seit dem 1. November 2024 (§ 122 Abs 4 Z 2); für frühere Tattage meint `ueberpruefungsPflicht` die §§ 49
und 51. Die Fassung des § 113 Abs 2 bis 13. November 2007 (`NOR40046241`) nannte Verordnungen nicht. -/
def strafrahmen (u : Uebertretung) (stichtag : Datum) : Rahmen :=
  if Datum.lt stichtag ⟨2004, 5, 3⟩ then .nichtModelliert
  else if u = .verordnungsVerstoss && Datum.lt stichtag ⟨2007, 11, 14⟩ then .keinTatbestand
  else if Datum.lt stichtag ⟨2018, 12, 1⟩ then rahmenAlt u
  else .bisCent (hoechststrafeCent u)

/-- Keine Übertretung des geltenden Gesetzes geht über 50 000 Euro hinaus. -/
theorem strafrahmen_hoechstens (u : Uebertretung) : hoechststrafeCent u ≤ 5000000 := by
  cases u <;> decide

/-- § 113 Abs 1 und 2: Fahrgäste und Anrainer bis 3 000, Organe bis 15 000 Euro. -/
theorem strafe_fahrgast :
    strafrahmen .anrainerOderFahrgast ⟨2030, 1, 1⟩ = .bisCent 300000 ∧
    strafrahmen .unternehmensPflicht ⟨2030, 1, 1⟩ = .bisCent 1500000 := by decide +kernel

/-- Die Grenzen am 3. Mai 2004 und am 1. Dezember 2018. -/
theorem strafrahmen_alt :
    strafrahmen .ohneBewilligung ⟨2004, 5, 2⟩ = .nichtModelliert ∧
    strafrahmen .ohneBewilligung ⟨2004, 5, 3⟩ = .bisCent 1000000 ∧
    strafrahmen .ohneBewilligung ⟨2018, 11, 30⟩ = .bisCent 1000000 ∧
    strafrahmen .ohneBewilligung ⟨2018, 12, 1⟩ = .bisCent 2000000 ∧
    strafrahmen .unternehmensPflicht ⟨2018, 11, 30⟩ = .bisCentNachErmahnung 800000 ∧
    strafrahmen .ueberpruefungsPflicht ⟨2018, 11, 30⟩ = .bisCent 1000000 ∧
    strafrahmen .einstellung ⟨2018, 11, 30⟩ = .keinTatbestand ∧
    strafrahmen .verordnungsVerstoss ⟨2007, 11, 13⟩ = .keinTatbestand ∧
    strafrahmen .verordnungsVerstoss ⟨2007, 11, 14⟩ = .bisCentNachErmahnung 800000 := by decide +kernel

/-- § 114 Abs 2 (ab 1. Dezember 2018): Strafbar ist das Einstellen ohne Genehmigung erst, wenn es länger als ein halbes Jahr
dauert. `wiederaufnahme = none`: noch eingestellt am Tag `heute`. Die Genehmigung nach § 90 gibt es nur für öffentliche
Seilbahnen. -/
def einstellungStrafbar (beginn : Datum) (wiederaufnahme : Option Datum) (heute : Datum) (genehmigtP90 : Bool) : Bool :=
  !genehmigtP90 && Datum.lt (beginn.plusMonate 6) (wiederaufnahme.getD heute)

/-- § 114 Abs 2 mit Geltungsbeginn und Anwendungsbereich. Nicht öffentliche Anlagen (Schlepplifte, Werksverkehr): `none`, weil
§ 90 nur die öffentliche Seilbahn nennt und sie keine Betriebspflicht haben (§ 6 Abs 1). Endete die Einstellung vor dem
3. Mai 2004, entscheidet das Modell nicht (§ 122 Abs 1). Endete sie bis zum 30. November 2018, gab es den Tatbestand des § 114 Abs 2 nicht
(über § 113 Abs 2 sagt das nichts); begann sie davor und dauerte darüber hinaus, entscheidet das Modell nicht. -/
def einstellungStrafbarZum (oeffentlich : Bool) (beginn : Datum) (wiederaufnahme : Option Datum) (heute : Datum)
    (genehmigtP90 : Bool) : Option Bool :=
  if !oeffentlich then none
  else if Datum.lt (wiederaufnahme.getD heute) ⟨2004, 5, 3⟩ then none
  else if Datum.lt (wiederaufnahme.getD heute) ⟨2018, 12, 1⟩ then some false
  else if Datum.lt beginn ⟨2018, 12, 1⟩ then none
  else some (einstellungStrafbar beginn wiederaufnahme heute genehmigtP90)

/-- § 114 Abs 2 (nur dieser Tatbestand): genau dann strafbar, wenn ohne Genehmigung und die Einstellung über den Tag sechs Monate nach Beginn hinausgeht. -/
theorem einstellung_strafbar_gdw (beginn : Datum) (w : Option Datum) (heute : Datum) (g : Bool) :
    einstellungStrafbar beginn w heute g = true ↔ g = false ∧ Datum.lt (beginn.plusMonate 6) (w.getD heute) = true := by
  cases g <;> simp [einstellungStrafbar]

example : einstellungStrafbarZum true ⟨2030, 1, 15⟩ none ⟨2030, 7, 15⟩ false = some false ∧
    einstellungStrafbarZum true ⟨2030, 1, 15⟩ none ⟨2030, 7, 16⟩ false = some true ∧
    einstellungStrafbarZum false ⟨2030, 1, 15⟩ none ⟨2030, 12, 1⟩ false = none ∧
    einstellungStrafbarZum true ⟨2030, 1, 15⟩ (some ⟨2030, 3, 1⟩) ⟨2040, 1, 1⟩ false = some false ∧
    einstellungStrafbarZum true ⟨2030, 1, 15⟩ none ⟨2040, 1, 1⟩ true = some false ∧
    einstellungStrafbarZum true ⟨2015, 1, 1⟩ (some ⟨2016, 1, 1⟩) ⟨2030, 1, 1⟩ false = some false ∧
    einstellungStrafbarZum true ⟨2018, 11, 30⟩ none ⟨2030, 1, 1⟩ false = none ∧
    einstellungStrafbarZum true ⟨1995, 1, 1⟩ (some ⟨2004, 5, 2⟩) ⟨2030, 1, 1⟩ false = none ∧
    einstellungStrafbarZum true ⟨1995, 1, 1⟩ (some ⟨2004, 5, 3⟩) ⟨2030, 1, 1⟩ false = some false := by decide +kernel

end AustrianLawLean.SeilbG.Strafen
