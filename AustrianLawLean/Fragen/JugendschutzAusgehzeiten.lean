import AustrianLawLean.Jugendschutz.Ausgehzeiten

/-!
# Fragen: Ausgehzeiten Jugendlicher in den neun Ländern

Beispielfragen an `Jugendschutz/Ausgehzeiten.lean`. Die Antworten gelten im Modell der Ausgehzeiten
(ohne Begleitung, Heimweg und Ausnahmen) und mit der Lesart, dass die Grenzminute zur erlaubten Zeit
gehört (siehe Dateikopf des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JugendschutzAusgehzeiten

open Grundlagen Jugendschutz

/-- **Frage:** Mein Kind ist 13 Jahre alt und allein auf der Straße. Ist es um 22:30 Uhr überall in Österreich gleich erlaubt?
    **Antwort:** Nein. In Oberösterreich nicht, in den anderen acht Ländern schon (im Modell der Ausgehzeiten, ohne Begleitung und Ausnahmen). Oberösterreich ist für Jugendliche bis 14 Jahre mit 22:00 Uhr um eine Stunde strenger als die übrigen Länder. -/
theorem frage_dreizehn_um_2230 (land : Bundesland) :
    erlaubteZeit land 13 (Uhrzeit.um 22 30) = false ↔ land = .oberoesterreich := by
  cases land <;> decide

/-- **Frage:** Wenn für meinen 12-jährigen Neffen eine Uhrzeit erlaubt ist, ist sie es dann auch für seine 15-jährige Schwester?
    **Antwort:** Ja, in jedem der neun Länder: Wer älter ist, darf nie weniger als ein Jüngerer (im Modell der Ausgehzeiten, jede Uhrzeit). Der Satz gilt für jedes Alter, nicht nur für diese beiden. -/
theorem frage_aelter_nie_strenger (land : Bundesland) (t : Uhrzeit)
    (h : erlaubteZeit land 12 t = true) : erlaubteZeit land 15 t = true :=
  erlaubteZeit_monoton land t (by decide) h

/-- **Frage:** Gibt es ein Land, in dem alles, was in Oberösterreich erlaubt ist, auch in Salzburg erlaubt ist (oder umgekehrt)?
    **Antwort:** Nein. Beide sind strenger als die übrigen sieben Länder, aber nicht gegeneinander ordenbar: Ein 13-Jähriger um 22:30 Uhr ist in Salzburg erlaubt, in Oberösterreich nicht; ein 11-Jähriger um 21:30 Uhr in Oberösterreich, in Salzburg nicht. -/
theorem frage_ooe_oder_salzburg :
    (erlaubteZeit .salzburg 13 (Uhrzeit.um 22 30) = true ∧
      erlaubteZeit .oberoesterreich 13 (Uhrzeit.um 22 30) = false) ∧
    (erlaubteZeit .oberoesterreich 11 (Uhrzeit.um 21 30) = true ∧
      erlaubteZeit .salzburg 11 (Uhrzeit.um 21 30) = false) :=
  ooe_salzburg_unvergleichbar

end AustrianLawLean.Fragen.JugendschutzAusgehzeiten
