import AustrianLawLean.SbgMBG.Kuendigung
import AustrianLawLean.SbgMBG.Urlaub

/-!
# Fragen: Vertragsbedienstete der Stadt Salzburg (Kündigung, Kündigungsfrist, Karenzurlaub, Urlaub, Verfall)

Beispielfragen an die Module `SbgMBG.Kuendigung` und `SbgMBG.Urlaub` (Magistrats-Bedienstetengesetz, Gesetzesnummer 20000806). Die
Antworten gelten im Modell, Fassung am 31. Dezember 2026. Sie gelten für Vertragsbedienstete, nicht für Beamtinnen und Beamte.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MagistratsBedienstete

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.SbgMBG.Kuendigung AustrianLawLean.SbgMBG.Urlaub
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie sind seit 1. März 2020 unbefristet und außerhalb der Probezeit Vertragsbedienstete(r) der Stadt Salzburg und hatten keinen Karenzurlaub. Darf die Stadt Ihr
Dienstverhältnis am 1. März 2023 mündlich kündigen? (§ 26 Abs 1 MBG)
    **Antwort:** Nein. Nach zwei Jahren darf die Stadt nur schriftlich und mit Angabe des Grundes kündigen. -/
theorem frage_sbg_kuendigung_schriftlich :
    formOk ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ 0 false true = .nein ∧ formOk ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ 0 true true = .ja := by
  decide +kernel

/-- **Frage:** Sie sind seit 1. Mai 2020 unbefristet und außerhalb der Probezeit Vertragsbedienstete(r) der Stadt Salzburg und hatten keinen Karenzurlaub. Beträgt Ihre Kündigungsfrist zwei Monate, wenn Sie am 15. Oktober 2024
kündigen, und endet sie mit dem 31. Dezember 2024? (§ 27 MBG)
    **Antwort:** Ja. Nach zwei Jahren beträgt die Frist zwei Monate, und sie endet mit dem Kalendermonat. -/
theorem frage_sbg_kuendigungsfrist :
    kuendigungsfrist ⟨2020, 5, 1⟩ ⟨2024, 10, 15⟩ 0 = some (.monate 2) ∧
    kuendigungsende ⟨2020, 5, 1⟩ ⟨2024, 10, 15⟩ 0 none = some (Ende.am (Datum.toTag ⟨2024, 12, 31⟩)) := by
  decide +kernel

/-- **Frage:** Sie sind seit 1. März 2021 unbefristet und außerhalb der Probezeit Vertragsbedienstete(r) der Stadt Salzburg und waren
365 Tage in einem Karenzurlaub, der nicht nach § 86 Abs 2 bis 5 zählt. Haben Sie am 1. Juni 2023 schon eine Kündigungsfrist von zwei
Monaten? (§§ 27, 86 Abs 1 MBG)
    **Antwort:** Nein. Die Zeit des Karenzurlaubs zählt nicht; anzurechnen sind 15 Monate, die Frist beträgt einen Monat. Eine Karenz
    nach dem MSchG oder VKG würde dagegen zählen. -/
theorem frage_sbg_karenzurlaub :
    kuendigungsfrist ⟨2021, 3, 1⟩ ⟨2023, 6, 1⟩ 365 = some (.monate 1) ∧
    kuendigungsfrist ⟨2021, 3, 1⟩ ⟨2023, 6, 1⟩ 0 = some (.monate 2) := by
  decide +kernel

/-- **Frage:** Sie sind am 15. September 1983 geboren, arbeiten in Vollbeschäftigung in der Stadt Salzburg und haben keinen Anspruch aus dem Recht vor 2016. Ihr Dienstverhältnis hat vor 2026 begonnen, Sie haben keinen verlängerten
Dienstplan (§ 74 Abs 6), 2026 keine Zeiten nach § 74 Abs 4 (etwa Karenz) und keine Freistellung in einer Rahmenzeit. Haben Sie im Jahr 2026 schon 240 Stunden Erholungsurlaub?
    **Antwort:** Nein, im Jahr 2026 sind es 220 Stunden; 240 Stunden haben Sie ab 2027 (§ 74 Abs 2 MBG, Fassung ab 1. Jänner 2026). Eine Erhöhung nach § 75 (Behinderung) ist nicht berücksichtigt. -/
theorem frage_sbg_urlaub_220 :
    stunden ⟨1983, 9, 15⟩ 2026 false = some 220 ∧ stunden ⟨1983, 9, 15⟩ 2027 false = some 240 := by
  decide

/-- **Frage:** Sie sind Vertragsbedienstete(r) der Stadt Salzburg. Verfällt Ihr Erholungsurlaub des Jahres 2026 am 31. Dezember 2027, wenn Sie ihn nicht verbraucht haben? (§ 79 Abs 1 MBG)
    **Antwort:** Nein. Er verfällt erst danach. Konnten Sie ihn aus dienstlichen Gründen, wegen Krankheit, Unfall oder
    Beschäftigungsverbot nicht verbrauchen, haben Sie bis Ende 2028 Zeit; nach einer Karenz oder einer längeren Verhinderung
    kann er noch später verfallen (§ 79 Abs 1 bis 4 MBG). Beim Mindesturlaub von vier Wochen verfällt er nach EU-Recht nur, wenn
    die Stadt Sie zum Verbrauch aufgefordert und auf den Verfall hingewiesen hat. -/
theorem frage_sbg_urlaub_verfall :
    verfallen 2026 ⟨2027, 12, 31⟩ false none none true .nein = .nein ∧ verfallen 2026 ⟨2028, 1, 1⟩ false none none true .ja = .ja ∧
    verfallen 2026 ⟨2028, 1, 1⟩ false none none true .nein = .offen ∧
    verfallen 2026 ⟨2028, 12, 31⟩ true none none false .ja = .nein := by
  decide

end AustrianLawLean.Fragen.MagistratsBedienstete
