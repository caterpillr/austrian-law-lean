import AustrianLawLean.LiegTeilG.Abschreibung

/-!
# Fall: Der Streifen am Gartenzaun (fiktiv)

## Sachverhalt

Eine Grundeigentümerin besitzt ein Grundstück mit 10 000 Quadratmetern, auf dem zugunsten einer Bank eine Hypothek eingetragen ist. Ein
Wegerecht zugunsten des Nachbarn ist auf einen bestimmten Streifen räumlich begrenzt eingetragen (§ 12 Abs 2 GBG) und betrifft das Trennstück
nicht. Sie will dem Nachbarn einen Streifen von 400 Quadratmetern überlassen, der den Rest um 1 800 Euro entwertet (Wert des Grundbuchskörpers
vorher 50 000 Euro, danach 48 200 Euro verbleibend, nichts zugeschrieben). Das Ansuchen wird bei einer Bewilligung am 13. Dezember 2026
gestellt. Zuletzt wurde am 20. Mai 2023 ein Stück von diesem Grundbuchskörper lastenfrei auf Grund des § 13 Abs 4 abgeschrieben.

Ist die Abschreibung nach § 13 LiegTeilG zulässig? Was ändert sich, wenn die Bank der lastenfreien Abschreibung zugestimmt hat? Und wenn die
frühere Abschreibung vor dem 13. Dezember 2021 gewesen wäre?

## Was der Fall zeigt

* **Unzulässig wegen der früheren Abschreibung (`fall_unzulaessig`):** Das Wegerecht gilt nicht als Belastung (§ 13 Abs 5 Z 1), die Hypothek
  schon; die Fläche (4 Prozent) und der Wert (1 800 Euro) sind in Ordnung, aber die letzte lastenfreie Abschreibung liegt weniger als fünf
  Jahre zurück (Abs 4 Z 3).
* **Mit Zustimmung der Bank zulässig (`fall_zustimmung`):** Hat die Bank zugestimmt, ist der Grundbuchskörper unbelastet (Abs 5 Z 3), und es
  gilt nur Abs 3.
* **Fünf Jahre (`fall_nach_fuenf_jahren`):** Wäre die frühere Abschreibung am 12. Dezember 2021 gewesen, wäre auch der Abs 4 erfüllt.

## Verwendete Normen

§ 13 Abs 3 bis 5, § 3 LiegTeilG (Modul `LiegTeilG/Abschreibung.lean`).

## Nicht modelliert

Die Wertermittlung, der Plan und die Beurkundung, die Zustellung und der Einspruch der Bank (siehe `LiegTeilG/Aufforderung.lean`). Die Annahmen der Module
(Wertung „offenbar“, Dienstbarkeit unbehindert) sind hier getroffen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall: Der Streifen am Gartenzaun (§ 13 LiegTeilG) | `fall_unzulaessig`, `fall_zustimmung`, `fall_nach_fuenf_jahren`

namespace AustrianLawLean.Faelle.Grundstuecksabtrennung

open AustrianLawLean.LiegTeilG.Abschreibung
open AustrianLawLean.Grundlagen.Wertung

/-- Der Sachverhalt: Hypothek (gilt als Belastung), Wegerecht (räumlich begrenzt, ohne Bezug zum Trennstück), eine frühere lastenfreie Abschreibung
    am 20. Mai 2023. -/
def sachverhalt : Fall where
  trennstuecke := [⟨400, 180000, .ja⟩]
  lasten := [⟨false, false, false, .sonstige⟩, ⟨true, false, false, .grunddienstbarkeit⟩]
  gesamt := ⟨5000000, 4820000, 0, .ja⟩
  grundbuchskoerperQm := 10000
  fruehere := some ⟨2023, 5, 20⟩
  bewilligung := ⟨2026, 12, 13⟩
  dienstbarkeitUnbehindert := .ja

/-- Unzulässig: Abs 4 Z 3 (letzte lastenfreie Abschreibung vor weniger als fünf Jahren); Abs 3 und die übrigen Ziffern sind erfüllt. -/
theorem fall_unzulaessig :
    belastet sachverhalt.lasten = true ∧ abs3Alle sachverhalt.trennstuecke = .ja ∧ flaecheOk sachverhalt.trennstuecke 10000 = true ∧
    abs4Z1 sachverhalt.gesamt = .ja ∧ abs4Z3 sachverhalt.fruehere sachverhalt.bewilligung = false ∧
    zulaessig sachverhalt = .nein := by decide

/-- Mit Zustimmung der Bank zur lastenfreien Abschreibung: Das Wegerecht und die zugestimmte Hypothek gelten nicht als Belastung; zulässig. -/
theorem fall_zustimmung :
    zulaessig { sachverhalt with lasten := [⟨false, false, true, .sonstige⟩, ⟨true, false, false, .grunddienstbarkeit⟩] } = .ja := by decide

/-- Die frühere Abschreibung am 12. Dezember 2021 läge mehr als fünf Jahre zurück: zulässig. -/
theorem fall_nach_fuenf_jahren :
    zulaessig { sachverhalt with fruehere := some ⟨2021, 12, 12⟩ } = .ja := by decide

end AustrianLawLean.Faelle.Grundstuecksabtrennung
