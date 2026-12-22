import AustrianLawLean.Jugendschutz.AusgehzeitenGrenzminute

/-!
# Fragen: Ausgehzeiten und die Grenzminute

Beispielfragen an `Jugendschutz/AusgehzeitenGrenzminute.lean`. Die Antworten gelten im Modell der Ausgehzeiten (ohne Begleitung, Heimweg und
Ausnahmen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JugendschutzGrenzminute

open Grundlagen Jugendschutz
open Grundlagen.Wertung
open Grundlagen.Wertung.Wertung

/-- **Frage:** Mein 13-jähriges Kind will allein ausgehen. Reicht es, wenn es genau um 23:00 Uhr daheim ist?
    **Antwort:** Offen. Plant besser so, dass es vor 23 Uhr daheim ist, in Oberösterreich vor 22 Uhr: Die Minute, mit der die Sperrzeit beginnt, zählt
    je nach Lesart noch dazu oder nicht, und kein Gesetz sagt es. Mit Begleitung oder, je nach Land, auf dem Heimweg oder aus einem wichtigen Grund gelten
    Ausnahmen (in Oberösterreich etwa keine allgemeine Heimweg-Ausnahme); was genau gilt, steht im Jugendschutzgesetz des Landes. -/
theorem frage_dreizehn_um_2300 (land : Bundesland) (h : land ≠ .oberoesterreich) :
    erlaubteZeitW land 13 (Uhrzeit.um 23 0) = offen ∧ erlaubteZeitW land 13 (Uhrzeit.um 22 59) = ja := by
  cases land <;> first | exact absurd rfl h | decide

/-- **Frage:** Ändert die Lesart der Grenzminute etwas für ein 13-jähriges Kind um 22:30 Uhr?
    **Antwort:** Nein. Die Lesarten unterscheiden sich nur an den Minuten 0:00, 1:00, 5:00, 21:00, 22:00 und 23:00 Uhr; um 22:30 Uhr ist das Ergebnis in jedem Land in jeder Lesart dasselbe (im Modell). -/
theorem frage_grenzminute_um_2230 (land : Bundesland) (a e a' e' : Grenzminute) :
    erlaubteZeitG a e land 13 (Uhrzeit.um 22 30) = erlaubteZeitG a' e' land 13 (Uhrzeit.um 22 30) :=
  lesarten_gleich_ausser_grenzen a e a' e' land 13 _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

/-- **Frage:** Wenn eine Uhrzeit für ein 12-jähriges Kind erlaubt ist, ist sie es dann bei jeder Lesart der Grenzminute auch für ein 15-jähriges?
    **Antwort:** Ja, in jedem der neun Länder (im Modell, jede Uhrzeit, bei derselben Lesart für beide). -/
theorem frage_aelter_nie_strenger_lesart (a e : Grenzminute) (land : Bundesland) (t : Uhrzeit)
    (h : erlaubteZeitG a e land 12 t = true) : erlaubteZeitG a e land 15 t = true :=
  erlaubteZeitG_monoton a e land t (by decide) h

end AustrianLawLean.Fragen.JugendschutzGrenzminute
