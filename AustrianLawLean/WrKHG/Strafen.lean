import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Katastrophenhilfe- und Krisenmanagementgesetz: Verwaltungsübertretungen und Strafrahmen (§ 25)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000075). § 25 Dokumentnummer `LWI40014917` (in
Kraft am 1. Jänner 2021, nach dem RIS-Fassungsvermerk; davor galten zwei frühere Fassungen (vom 16. April bis 31. Dezember 2020 und vom
1. Jänner 2014 bis 15. April 2020, Daten laut RIS; nicht gelesen).

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 25 Abs 1** (`LWI40014917`): „Eine Verwaltungsübertretung begeht, wer 1. entgegen § 6 Abs. 1 mit Verordnung der Landesregierung bestimmte Signale des
  Alarmsystems nachahmt oder unbefugt verwendet; […] 11. entgegen § 20 Abs. 1 die von der Behörde mit Bescheid in Anspruch genommenen Baulichkeiten oder
  Liegenschaften nicht zur Verfügung stellt; 12. mutwillig einen Einsatz nach diesem Gesetz veranlasst oder vorsätzlich oder grob fahrlässig einen
  Umstand herbeiführt, der einen Einsatz nach diesem Gesetz zur Folge hat.“
* **§ 25 Abs 2** (`LWI40014917`): „Verwaltungsübertretungen nach Abs. 1 werden von der Behörde zu Z 1 bis Z 11 mit Geldstrafen bis 10 000 Euro und zu Z 12
  mit einer Geldstrafe bis 20 000 Euro bestraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 29. Dezember 2026 beim RIS nach ‚Wiener Katastrophenhilfe- und Krisenmanagementgesetz‘ (Rechtssätze und Entscheidungstexte bei VwGH,
Landesverwaltungsgerichten, Justiz) ohne Treffer. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Zwei Strafrahmen (`hoechststrafe`)**: Z 1 bis 11 bis 10.000 Euro, Z 12 bis 20.000 Euro. Das Modell fasst die Tatbestände in zwei Gruppen
  (`pflichtverletzung`, `veranlassung`), weil nur die Obergrenze von der Gruppe abhängt; die Strafbarkeit prüft `strafbar` für beide gleich.
* **Verschulden bei Z 12 ist der Tatbestand (`strafbar`)**: „mutwillig“, „vorsätzlich“ oder „grob fahrlässig“ gehören zur Tat. Das Modell
  nimmt sie als Wertung auf (Eingabe). Bei Z 1 bis 11 wendet es VStG § 5 Abs 1 an (Fahrlässigkeit genügt, sofern das Gesetz nichts anderes sagt);
  auch dieses Verschulden ist eine Wertung (Eingabe).
* **Frühere Fassung ohne Antwort (`strafbar`, `hoechstbetrag`)**: Für Taten vor dem 1. Jänner 2021 ist die Antwort `offen` bzw. `none`. Die
  früheren Fassungen von § 25 sind in der RIS-Liste verzeichnet, aber für dieses Modul nicht gelesen; was sie änderten, ist daher nicht
  festgestellt.
* **Der Höchstbetrag ist eine Obergrenze (`hoechststrafe`)**: „bis 10 000 Euro“ nennt eine Obergrenze; einen Mindestbetrag gibt es nicht.

## Geltungsbeginn

§ 25 gilt in der Fassung seit dem 1. Jänner 2021 (`stichtag`). Taten davor: `offen` bzw. `none`.

## Nicht modelliert

* Die einzelnen Tatbestände der Z 1 bis 11 (Signale, Duldung, interne Notfallpläne, Einsatzausweis, Auskunft, Aufenthalt, Betreten, Hilfsmittel,
  Baulichkeiten): sie werden zu einer Gruppe zusammengefasst; ob im Einzelfall eine Pflicht verletzt ist, ist eine Eingabe des Falls.
* Die Strafbemessung innerhalb des Rahmens (§ 19 VStG) und die Behörde (§ 26: Magistrat der Stadt Wien).
* Das Verwaltungsstrafverfahren (VStG), insbesondere Verjährung und Verfolgungsverjährung: nur als Zitat.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 25 Wiener Katastrophenhilfe- und Krisenmanagementgesetz | `strafbar`, `hoechstbetrag`

namespace AustrianLawLean.WrKHG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die zwei Gruppen des § 25 Abs 1: Z 1 bis 11 (Verletzung einer Pflicht) und Z 12 (Veranlassung eines Einsatzes). -/
inductive Tatgruppe where
  /-- § 25 Abs 1 Z 1 bis 11: entgegen einer Pflicht handeln oder sie nicht erfüllen. -/
  | pflichtverletzung
  /-- § 25 Abs 1 Z 12: mutwillig, vorsätzlich oder grob fahrlässig einen Einsatz veranlassen. -/
  | veranlassung

/-- Fassung seit dem 1. Jänner 2021 (RIS-Fassungsvermerk `LWI40014917`). -/
def stichtag : Datum := ⟨2021, 1, 1⟩

/-- Höchstbetrag der Geldstrafe in Euro nach § 25 Abs 2. -/
def hoechststrafe : Tatgruppe → Nat
  | .pflichtverletzung => 10000
  | .veranlassung => 20000

/-- Strafbarkeit nach § 25 Abs 1 (für beide Gruppen gleich; das Verschulden hat je Gruppe seinen Inhalt). `tatTag` (Eingabe): der Tag der Tat. Vor dem 1. Jänner 2021 `offen` (frühere Fassung nicht gelesen). `begangen`
    (Tatsache, Eingabe): die Handlung oder Unterlassung liegt vor. `verschulden` (Wertung, Eingabe): bei Z 12 mutwillig, vorsätzlich oder grob
    fahrlässig, bei Z 1 bis 11 das Verschulden nach VStG § 5 Abs 1. Nicht begangen ist `nein`.
    @key 20000075/p25/abs1 -/
def strafbar (tatTag : Datum) (begangen : Bool) (verschulden : Wertung) : Wertung :=
  if Datum.lt tatTag stichtag then .offen
  else if begangen then verschulden else .nein

/-- Höchstbetrag für eine Tat am `tatTag` in Euro; `none` vor dem 1. Jänner 2021 (frühere Fassung nicht gelesen).
    @key 20000075/p25/abs2 -/
def hoechstbetrag (tatTag : Datum) (g : Tatgruppe) : Option Nat :=
  if Datum.lt tatTag stichtag then none else some (hoechststrafe g)

/-- Die Obergrenze hängt nur an der Gruppe: Z 12 hat 20.000, Z 1 bis 11 haben 10.000 Euro; vor dem 1. Jänner 2021 `none`. -/
theorem hoechstbetrag_gruppen :
    hoechstbetrag ⟨2021, 1, 1⟩ .pflichtverletzung = some 10000 ∧
    hoechstbetrag ⟨2021, 1, 1⟩ .veranlassung = some 20000 ∧
    hoechstbetrag ⟨2020, 12, 31⟩ .veranlassung = none := by
  decide

/-- Strafbarkeit: Z 12 setzt Verschulden voraus; ohne Verschulden `nein`, mit offenem Verschulden `offen`. Vor dem 1. Jänner 2021 `offen`. -/
theorem strafbar_veranlassung :
    strafbar ⟨2021, 6, 1⟩ true .ja = .ja ∧
    strafbar ⟨2021, 6, 1⟩ true .nein = .nein ∧
    strafbar ⟨2021, 6, 1⟩ true .offen = .offen ∧
    strafbar ⟨2021, 6, 1⟩ false .ja = .nein ∧
    strafbar ⟨2020, 6, 1⟩ true .ja = .offen := by
  decide

end AustrianLawLean.WrKHG.Strafen
