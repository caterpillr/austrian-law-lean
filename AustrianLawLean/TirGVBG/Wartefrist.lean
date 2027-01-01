import AustrianLawLean.TirGVBG.Grundausbildung

/-!
# Tirol: Wartefrist vor der Wiederholung einer Teilprüfung der Dienstprüfung (§§ 10, 19, 28 Gemeinde-Grundausbildungsverordnung)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Gemeinde-Grundausbildungsverordnung (LGBl. Nr. 79/2018,
Gesetzesnummer `20000727`): § 10 (`LTI40041025`), § 19 (`LTI40041034`), § 28 (`LTI40041043`).

§§ 10, 19 und 28 (gleichlautend für die drei Verwendungen): „(1) Hat der Bedienstete eine Teilprüfung der Dienstprüfung
nicht bestanden, so kann er diese frühestens nach vier Wochen wiederholen. Die Zulassung zur Wiederholungsprüfung ist im
Dienstweg über die Gemeinde bzw. den Gemeindeverband beim Vorsitzenden der Prüfungskommission zu beantragen. […] (2) Eine
mehr als zweimalige Wiederholung der Dienstprüfung ist unzulässig.“

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Vier Wochen (`wartefrist_grenze`):** Am 29. Tag nach der Prüfung ist die Wiederholung möglich, vor dem 28. Tag nicht.

## Annahmen

* Vier Wochen sind 28 Tage; ‚nach‘ vier Wochen beginnt am Tag danach. Am 28. Tag selbst ist es `offen`.

## Nicht modelliert

* Antrag im Dienstweg und Terminfestlegung (Abs 1 Sätze 2 und 3): keine Rechtsfolge im Modell.
* Die Höchstzahl der Antritte rechnet `TirGVBG.Grundausbildung.antrittImRahmen` (§ 36 Abs 4 G-VBG).
* @nicht-modelliert 20000727/p10@LTI40041025/abs1/satz2: Zulassungsantrag.
* @nicht-modelliert 20000727/p10@LTI40041025/abs1/satz3: Terminfestlegung.
* @nicht-modelliert 20000727/p10@LTI40041025/abs2: wie § 36 Abs 4 G-VBG.
* @nicht-modelliert 20000727/p19/abs1/satz2: Zulassungsantrag.
* @nicht-modelliert 20000727/p19/abs1/satz3: Terminfestlegung.
* @nicht-modelliert 20000727/p19/abs2: wie § 36 Abs 4 G-VBG.
* @nicht-modelliert 20000727/p28/abs1/satz2: Zulassungsantrag.
* @nicht-modelliert 20000727/p28/abs1/satz3: Terminfestlegung.
* @nicht-modelliert 20000727/p28/abs2: wie § 36 Abs 4 G-VBG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 19, 28 Gemeinde-Grundausbildungsverordnung Tirol (Wartefrist) | `wartefrist_grenze`

set_option autoImplicit false

namespace AustrianLawLean.TirGVBG.Wartefrist

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Darf am Tag `tag` eine am `nichtBestanden` nicht bestandene Teilprüfung wiederholt werden? Nur die Wartefrist.
    @key 20000727/p10@LTI40041025/abs1/satz1
    @key 20000727/p19/abs1/satz1
    @key 20000727/p28/abs1/satz1 -/
def wiederholungFruehestensErreicht (nichtBestanden tag : Datum) : Wertung :=
  let ende := Datum.plusTage nichtBestanden 28
  if ende.lt tag then .ja else if tag.lt ende then .nein else .offen

/-- Die Wartefrist der Verordnung hält die Grenze des § 36 Abs 8 lit b Z 7 G-VBG ein (Teilprüfung innerhalb von
    sechs Monaten wiederholbar) und wirkt: nach dem 1. März 2027 nicht am 28. März, offen am 29., möglich am 30. März. -/
theorem wartefrist_grenze :
    wiederholungFruehestensErreicht ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ = .nein ∧
    wiederholungFruehestensErreicht ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .offen ∧
    wiederholungFruehestensErreicht ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .ja ∧
    TirGVBG.Grundausbildung.wiederholbarRechtzeitig .teilpruefung ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.TirGVBG.Wartefrist
