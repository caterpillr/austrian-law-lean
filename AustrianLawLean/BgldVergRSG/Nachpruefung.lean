import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Burgenländisches Vergaberechtsschutzgesetz: Fristen der Nachprüfung, Beginn bei fehlender Mitteilung, Entscheidungsfrist (§§ 4, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000601, Gesamtfassung vom 23. Dezember 2026 (Bgld. VergRSG). Dokumentnummern:
§ 4 `LBG40020111`, § 20 `LBG40020126`, § 13 `LBG40020119` (Feststellung). Die übrigen Zitate stehen im Modul
`LandesVergabe.Nachpruefung` (Kopf).

**§ 4 Abs 1 Bgld. VergRSG** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer
Übermittlung bzw. Bereitstellung der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen
zehn Tagen einzubringen, über den Postweg oder einer anderen geeigneten Übermittlung binnen 15 Tagen. Die Frist beginnt mit der
Übermittlung bzw. Bereitstellung der Entscheidung bzw. der erstmaligen Verfügbarkeit der Bekanntmachung.“

**§ 4 Abs 2 Bgld. VergRSG** (Auszug): „Wenn die Entscheidung der Antragstellerin oder dem Antragsteller weder übermittelt noch
bereitgestellt wurde und auch keine Bekanntmachung der Entscheidung erfolgte, beginnt die Frist ab dem Zeitpunkt zu laufen, in dem
die Antragstellerin oder der Antragsteller von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte
können.“

**§ 20 Abs 1 Bgld. VergRSG** (Auszug): „Über Anträge auf Nichtigerklärung von Entscheidungen einer Auftraggeberin oder eines
Auftraggebers ist unverzüglich, spätestens sechs Wochen nach Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Landesgesetz tritt mit dem Ablauf des Tages seiner Kundmachung in Kraft und hebt das Burgenländische Vergabe-Nachprüfungsgesetz (VNPG,
LGBl. Nr. 34/2003) auf (§ 26 Abs 1). Das Kundmachungsdatum steht im Wortlaut nicht; es ist die Eingabe `inkraft`. Verfahren, die beim
Unabhängigen Verwaltungssenat anhängig waren, und ein bereits anhängiges Nachprüfungsverfahren für einstweilige Verfügungen laufen nach
dem VNPG weiter (§ 25 Abs 1). Vor dem Inkrafttreten gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Kenntnis als Beginn (§ 4 Abs 2):** Der Wortlaut sagt, ab wann die Frist läuft, nennt aber die Dauer nicht eigens. Das Modell
  nimmt die Zahlen des Abs 1 (zehn bzw. 15 Tage) an, wenn die Entscheidung weder übermittelt noch bereitgestellt noch bekannt
  gemacht wurde. Die Zahl ist also eine Lesart, kein Wortlaut.
* **Sechs Wochen (§ 20 Abs 1):** 42 Tage. Die Entscheidungsfrist ist eine Ordnungsfrist; das Gesetz nennt keine Rechtsfolge.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (VwGH, Normtreffer „LVergRG Bgld 2006 §8“ und „§11“, also die frühere Fassung des Gesetzes): Die beiden
Treffer (Ro 2025/04/0018, 17. Dezember 2025, ECLI:AT:VWGH:2025:RO2025040018.J10 und .J11) betreffen die einstweilige Verfügung und die
Wirkung einer Aufhebung, nicht die Fristen der §§ 4 und 20. Ein Treffer zur Entscheidungsfrist des § 20 gibt es nicht. Die Fristen
sind deshalb nach dem Wortlaut der heutigen Fassung gelesen.

## Befunde

* **Im Burgenland gilt für die Entscheidung sechs Wochen, in Kärnten zwei Monate (`burgenland_sechs_wochen`):** Die Nachprüfungsfrist
  des Abs 1 ist mit Kärnten gleich; die Entscheidungsfristen unterscheiden sich, und das Modell hält sie getrennt.
* **Die Kenntnis-Regel hat keine eigene Zahl (`kenntnisFristende`):** Bei fehlender Mitteilung läuft die Frist ab Kenntnis; wie lang,
  sagt § 4 Abs 2 nicht ausdrücklich. Das Ergebnis trägt diese Lesart und ist als solche zu lesen.

## Nicht modelliert

* Das Verfahren nach § 5 (Inhalt und Zulässigkeit des Antrags) und die Parteistellung (§ 6); die Frist der Bieter, Einwendungen zu erheben
  (zehn Tage ab Bekanntmachung der Verfahrenseinleitung).
* Die einstweilige Verfügung (§§ 8 bis 11) und die Entscheidungsfrist dafür (§ 20 Abs 2: zehn Tage, verbessern 15 Tage).
* Das Feststellungsverfahren (§§ 12 ff, Frist nach § 13: sechs Monate) und die Gebühren.
-/

-- Modultabelle: § 4 Abs 1 bis 3 und § 20 Abs 1 Bgld. VergRSG: Nachprüfungsfristen, Kenntnis-Beginn, Entscheidungsfrist sechs Wochen | `bgld_frist_wie_gemeinsam`, `burgenland_sechs_wochen`, `kenntnisFristende`

namespace AustrianLawLean.BgldVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Geltungsbeginn (§ 26 Abs 1 und § 25 Abs 1 Bgld. VergRSG): die Fristen des § 4 gelten für Verfahren, die ab `inkraft` eingeleitet wurden
(`stichtag`); davor gibt das Modell kein Ergebnis. -/
def antragsfristFuer (inkraft stichtag : Datum) (w : Zustellweg) : Option Nat :=
  antragsfristAb inkraft stichtag w


/-- § 20 Abs 1 Bgld. VergRSG: sechs Wochen (42 Tage) ab Einlangen des Antrags auf Nichtigerklärung. -/
def entscheidungsfristTage : Nat := 42

/-- § 4 Abs 2 (Lesart): ohne Übermittlung, Bereitstellung oder Bekanntmachung beginnt die Frist ab der Kenntnis; ihre Dauer ist
die des Abs 1 (elektronisch zehn Tage, sonst 15). `kenntnisTag` ist der Tag der Kenntnis oder des Kennenmüssens. -/
def kenntnisFristende (kenntnisTag : Datum) (w : Zustellweg) : Fristende.Ende :=
  fristende kenntnisTag (antragsfristTage w)

/-- § 4 Abs 1 und 2 Bgld. VergRSG: die Zahlen sind die des Kärntner Gesetzes (zehn und 15 Tage). -/
theorem bgld_frist_wie_gemeinsam :
    antragsfristTage .elektronischOderBekanntmachung = 10 ∧ antragsfristTage .postOderAnders = 15 := by
  decide

/-- Die Entscheidungsfrist im Burgenland (42 Tage) ist kürzer als die zwei Monate des Kärntner Rechts (§ 20 K-VergRG 2018). Beim Einlangen
am 2. März 2026 endet die Burgenländer Frist am 13. April 2026; die Kärntner Frist endet erst am 2. Mai 2026 (Klemmregel des Monats).
Der Satz zeigt die Grenze am 13. und 14. April 2026, nicht den Vergleich mit Kärnten. -/
theorem burgenland_sechs_wochen :
    innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ entscheidungsfristTage = true ∧
    innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ entscheidungsfristTage = false ∧
    innerhalbMonate ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ 2 = true := by
  decide +kernel

/-- Beispiel: Die Entscheidung ist den Beteiligten am Montag, 2. März 2026, nicht übermittelt worden; die Kenntnis liegt am selben Tag.
Zehn Tage (elektronisch) ergeben das Ende am Donnerstag, 12. März 2026. -/
example : kenntnisFristende ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung = .am (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

end AustrianLawLean.BgldVergRSG.Nachpruefung
