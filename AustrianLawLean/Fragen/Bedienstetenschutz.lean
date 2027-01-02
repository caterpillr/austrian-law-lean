import AustrianLawLean.OoeBSG.Praeventionszeit
import AustrianLawLean.OoeBSG.Aufbewahrung
import AustrianLawLean.SbgBSV.Bildschirm

/-!
# Fragen: Schutz der Landes- und Gemeindebediensteten bei der Arbeit

Beispielfragen an die Module `OoeBSG` (Oö. Bediensteten-Schutzgesetz 2017) und `SbgBSV` (Salzburger
Bedienstetenschutzverordnung 2021). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bedienstetenschutz

open AustrianLawLean.OoeBSG.Praeventionszeit
open AustrianLawLean.OoeBSG.Aufbewahrung
open AustrianLawLean.SbgBSV.Bildschirm
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Muss eine Gemeinde in Oberösterreich, in der 30 Bedienstete mit mittlerem Gefährdungspotential arbeiten, ihre
Sicherheitsfachkräfte im Jahr mindestens 18 Stunden einsetzen (§ 40 Abs 2 und 4 Oö. Bediensteten-Schutzgesetz 2017)?
    **Antwort:** Ja, wenn alle 30 Bediensteten voll beschäftigt sind: 30 mal 48 Minuten ergibt 1 440 Minuten, und 75 Prozent davon
    sind 1 080 Minuten, also 18 Stunden. 1 079 Minuten genügen nicht. Die Kopfzahl muss Teilzeit schon anteilig enthalten; das Modell
    rechnet sie nicht um. Zeit und Gefährdungsstufe gelten je Dienststelle; die Antwort setzt eine Dienststelle mit einer Stufe voraus. -/
theorem frage_gemeinde_mindestens_18_stunden :
    sfkZeit 30 .mittel = 1440 ∧ sfkMindestFestgestellt 1080 (sfkZeit 30 .mittel) = true ∧
      sfkMindestFestgestellt 1079 (sfkZeit 30 .mittel) = false := by
  decide

/-- **Frage:** Gilt die Zeitregel für Sicherheitsfachkräfte auch für das Land Oberösterreich selbst (§ 40 Oö. Bediensteten-Schutzgesetz 2017)?
    **Antwort:** Nein. § 40 gilt nur für Gemeinden und Gemeindeverbände (Abs 1). Für das Land setzt das Gesetz keine Stundenzahl (das Gesetz gilt nicht für Lehrpersonen bestimmter Schulen und Bedienstete in Betrieben);
    § 39 Abs 1 verlangt nur „die … notwendige“ Zeit. -/
theorem frage_land_nein :
    geltung .land = .nichtGeregelt := rfl

/-- **Frage:** Muss meine Gemeinde in Oberösterreich die Unterlagen über Eignungs- und Folgeuntersuchungen einer früheren Mitarbeiterin
auch nach ihrem Ausscheiden aufbewahren (§ 32 Abs 4 Oö. Bediensteten-Schutzgesetz 2017)?
    **Antwort:** Ja, mindestens 40 Jahre nach dem Ausscheiden. Nach dem Modell endet die Frist bei einem Ausscheiden am 15. Juni 2020
    am 15. Juni 2060. -/
theorem frage_untersuchungsunterlagen_40_jahre :
    personalUnterlagenMindestensBis ⟨2020, 6, 15⟩ = ⟨2060, 6, 15⟩ := by
  decide

/-- **Frage:** Muss ich als Bediensteter in Salzburg nach jeder vollen Stunde Bildschirmarbeit eine Pause machen (§ 12 Z 2
Salzburger Bedienstetenschutzverordnung 2021)?
    **Antwort:** Nein, nicht immer. Wenn Sie regelmäßig mehr als drei Stunden am Tag am Bildschirm arbeiten und aus dienstlichen Gründen
    kein Wechsel zu einer anderen Tätigkeit möglich ist, folgen zehn Minuten Pause auf jede volle Stunde, nicht nach der letzten
    Dienststunde des Tages. Das gilt nicht für Bedienstete in Betrieben und bestimmte Landeslehrer. -/
theorem frage_bildschirm_pause :
    pausenMinuten 240 .ja 3 true false = some 20 ∧ pausenMinuten 240 .ja 3 false true = some 0 := by
  decide

end AustrianLawLean.Fragen.Bedienstetenschutz
