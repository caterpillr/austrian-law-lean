import AustrianLawLean.Jugendschutz.Ausgehzeiten
import AustrianLawLean.Jugendschutz.AusgehzeitenGrenzlesart

/-!
# Fragen: Ausgehzeiten Jugendlicher in den neun Ländern

Beispielfragen an `Jugendschutz/Ausgehzeiten.lean`. Die Antworten gelten im Modell der Ausgehzeiten
(ohne Begleitung, Heimweg und Ausnahmen) und mit der Lesart, dass die Grenzminute zur erlaubten Zeit
gehört (siehe Dateikopf des Moduls); die beiden letzten Fragen gelten für die Lesart ‚Grenzminute verboten‘
(`Jugendschutz/AusgehzeitenGrenzlesart.lean`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JugendschutzAusgehzeiten

open Grundlagen Jugendschutz

/-- **Frage:** Mein Kind ist 13 Jahre alt und allein auf der Straße. Ist es um 22:30 Uhr überall in Österreich gleich erlaubt?
    **Antwort:** Nein. In Oberösterreich nicht, in den anderen acht Ländern schon (im Modell der Ausgehzeiten, ohne Begleitung und Ausnahmen). Oberösterreich ist bis zum vollendeten 14. Lebensjahr mit 22:00 Uhr um eine Stunde strenger als die übrigen Länder. -/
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

/-- **Frage:** Die Grenzminute (zum Beispiel 23:00 Uhr bei Kindern unter 14) gilt als verboten. Ist eine Uhrzeit für mein 12-jähriges Kind erlaubt, dann auch für seine 15-jährige Schwester?
    **Antwort:** Ja, in jedem der neun Länder und für jede Uhrzeit (im Modell der Ausgehzeiten, in der Lesart ‚Grenzminute verboten‘ für alle neun Länder, ohne Begleitung und Ausnahmen). Ein Beispiel (Standardgruppe, nicht Oberösterreich): 23:00 Uhr ist mit 13 Jahren Grenzminute und damit verboten, mit 14 Jahren erlaubt. -/
theorem frage_grenzminute_verboten_aelter_nie_strenger (land : Bundesland) (t : Uhrzeit)
    (h : erlaubteZeitStreng land 12 t = true) : erlaubteZeitStreng land 15 t = true :=
  erlaubteZeitStreng_monoton land t (by decide) h

/-- **Frage:** Wird eine Uhrzeit für ein Kind erlaubt, wenn man die Grenzminute plötzlich als verboten liest?
    **Antwort:** Nein, nie: In keinem der neun Länder erlaubt die Lesart ‚Grenzminute verboten‘ eine Uhrzeit, die in der Lesart ‚Grenzminute erlaubt‘ verboten ist (im Modell der Ausgehzeiten, jedes Alter und jede Uhrzeit). -/
theorem frage_grenzminute_verboten_erlaubt_nie_mehr (land : Bundesland) (alter : Nat) (t : Uhrzeit)
    (h : erlaubteZeitStreng land alter t = true) : erlaubteZeit land alter t = true :=
  streng_erlaubt land alter t h

end AustrianLawLean.Fragen.JugendschutzAusgehzeiten
