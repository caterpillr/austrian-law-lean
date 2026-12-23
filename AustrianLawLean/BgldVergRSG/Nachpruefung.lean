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
LGBl. Nr. 34/2003) auf (§ 26 Abs 1). Die modellierten §§ 4 und 20 stehen in der Fassung LGBl. Nr. 43/2018, laut RIS seit dem
22. August 2018 (`inkraft`); davor begann die Frist etwa mit der Absendung. Bereits eingeleitete Vergabeverfahren sind nach der
Rechtslage bei ihrer Einleitung zu Ende zu führen (§ 25 Abs 4). Verfahren, die beim
Unabhängigen Verwaltungssenat anhängig waren, und ein bereits anhängiges Nachprüfungsverfahren für einstweilige Verfügungen laufen nach
dem VNPG weiter (§ 25 Abs 1). Für ein vor dem 22. August 2018 eingeleitetes Vergabeverfahren gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Kenntnis als Beginn (§ 4 Abs 2):** Der Wortlaut sagt, ab wann die Frist läuft, nennt aber die Dauer nicht eigens, und ohne
  Übermittlung gibt es keinen Weg, nach dem Abs 1 zwischen zehn und 15 Tagen wählt. Das Modell liest die Zahlen des Abs 1 als
  Rahmen und gibt das Ende als Spanne (`kenntnisFristende`).
* **Sechs Wochen (§ 20 Abs 1):** 42 Tage. Die Entscheidungsfrist ist eine Ordnungsfrist; das Gesetz nennt keine Rechtsfolge.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (VwGH, Normtreffer „LVergRG Bgld 2006 §8“ und „§11“, also die frühere Fassung des Gesetzes): Die beiden
Treffer (Ro 2025/04/0018, 17. Dezember 2025, ECLI:AT:VWGH:2025:RO2025040018.J10 und .J11) betreffen die einstweilige Verfügung und die
Wirkung einer Aufhebung, nicht die Fristen der §§ 4 und 20. Ein Treffer zur Entscheidungsfrist des § 20 gibt es nicht. Die Fristen
sind deshalb nach dem Wortlaut der heutigen Fassung gelesen.

## Befunde

* **Bei Kenntnis ohne Mitteilung bleibt die Dauer offen (`kenntnis_offen`):** § 4 Abs 2 nennt keine Zahl; das Ende liegt zwischen
  dem zehnten und dem 15. Tag.

## Nicht modelliert

* § 3 Abs 2 (Ausscheiden und Zuschlagsentscheidung in einem Antrag) und § 5 Abs 3 (unrichtig angegebene Behörde).

* Das Verfahren nach § 5 (Inhalt und Zulässigkeit des Antrags) und die Parteistellung (§ 6); die Frist der Bieter, Einwendungen zu erheben
  (zehn Tage ab Bekanntmachung der Verfahrenseinleitung).
* Die einstweilige Verfügung (§§ 8 bis 11) und die Entscheidungsfrist dafür (§ 20 Abs 2: zehn Tage, verbessern 15 Tage).
* Das Feststellungsverfahren (§§ 12 ff, Frist nach § 13: sechs Monate) und die Gebühren.
-/

-- Modultabelle: § 4 Abs 1 bis 3 und § 20 Abs 1 Bgld. VergRSG: Nachprüfungsfristen, Kenntnis-Beginn, Entscheidungsfrist sechs Wochen | `kenntnis_offen`

namespace AustrianLawLean.BgldVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Die §§ 4 und 20 in der Fassung LGBl. Nr. 43/2018 (§ 26 Abs 4), laut RIS seit dem 22. August 2018. -/
def inkraft : Datum := ⟨2018, 8, 22⟩

/-- § 4 Abs 1 Bgld. VergRSG: die Nachprüfungsfrist in Tagen (zehn bzw. 15 Tage). -/
def frist (eingeleitet : Datum) (w : Zustellweg) : Option Nat :=
  abInkraft inkraft eingeleitet (antragsfristTage w)

/-- § 4 Abs 2 (Lesart, siehe Kopf): ohne Übermittlung, Bereitstellung und Bekanntmachung beginnt die Frist mit der Kenntnis oder dem
Kennenmüssen (`kenntnisTag`); die Dauer bleibt zwischen den zehn und 15 Tagen des Abs 1 offen. -/
def kenntnisFristende (eingeleitet kenntnisTag : Datum) : Option Fristende.Ende :=
  abInkraft inkraft eingeleitet
    (Fristende.Ende.aus (fristende kenntnisTag 10).frueh (fristende kenntnisTag 15).spaet)

/-- § 20 Abs 1 Bgld. VergRSG: Liegt die Entscheidung innerhalb von sechs Wochen (42 Tagen) nach Einlangen? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) : Option Wertung.Wertung :=
  abInkraft inkraft eingeleitet (innerhalbTage einlangen entscheidung 42)

/-- § 4 Abs 3 Bgld. VergRSG: Nachprüfung der Ausschreibung, als Zahl der Tage ab der Bekanntmachung (`ausschreibungsFristFuer`: Schwelle 17 bzw.
22 Tage, Ausnahme der Bekanntmachung bei einer Direktvergabe mit vorheriger Bekanntmachung). -/
def ausschreibungsTage (eingeleitet : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Option Nat :=
  abInkraft inkraft eingeleitet (ausschreibungsFristFuer direktMitBek elektronisch w angebotsfrist)

/-- § 4 Abs 3 Bgld. VergRSG: Bei 18 Tagen Angebotsfrist und elektronischen Unterlagen elf Tage, bei 17 Tagen zehn. -/
example : ausschreibungsTage ⟨2026, 1, 5⟩ false true .elektronischOderBekanntmachung 18 = some 11 ∧
    ausschreibungsTage ⟨2026, 1, 5⟩ false true .elektronischOderBekanntmachung 17 = some 10 := by
  decide +kernel

/-- Übergang (§ 25 Abs 4): Am 22. August 2018 eingeleitet gilt die Fassung, am Tag davor gibt das Modell kein Ergebnis. -/
theorem geltungsbeginn_grenze :
    frist ⟨2018, 8, 21⟩ .elektronischOderBekanntmachung = none ∧
    frist ⟨2018, 8, 22⟩ .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- § 4 Abs 2: Bei Kenntnis am Montag, 2. März 2026, liegt das Ende zwischen dem 12. und dem 17. März 2026. -/
theorem kenntnis_offen :
    kenntnisFristende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ =
      some (.offen (⟨2026, 3, 12⟩ : Datum).toTag (⟨2026, 3, 17⟩ : Datum).toTag) := by
  decide +kernel

/-- § 4 Abs 1: auf dem Postweg 15 Tage. -/
example : frist ⟨2026, 1, 5⟩ .postOderAnders = some 15 := by
  decide +kernel

/-- § 20 Abs 1: Einlangen am 2. März 2026; der 13. April 2026 ist innerhalb, der 14. April nicht. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.BgldVergRSG.Nachpruefung
