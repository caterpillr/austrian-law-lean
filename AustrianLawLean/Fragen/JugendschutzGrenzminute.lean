import AustrianLawLean.Jugendschutz.AusgehzeitenGrenzminute

/-!
# Fragen: Ausgehzeiten und die Grenzminute

Beispielfragen an `Jugendschutz/AusgehzeitenGrenzminute.lean`. Die Antworten gelten im Modell der Ausgehzeiten (ohne Begleitung, Heimweg und
Ausnahmen) und für die dort benannten Lesarten der Grenzminute. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JugendschutzGrenzminute

open Grundlagen Jugendschutz

/-- **Frage:** Mein 13-jähriges Kind ist um genau 23:00 Uhr allein auf der Straße. Ist das in Wien und in Tirol gleich erlaubt?
    **Antwort:** Offen, das hängt an der Lesart: Liest man die Grenzminute nach der Formulierung des Landes (Wien beschreibt die erlaubte Zeit, Tirol die verbotene), ist es in Wien erlaubt und in Tirol nicht. Das Gesetz sagt nicht, zu welcher Seite 23:00 Uhr gehört; eine Entscheidung dazu wurde nicht gesucht. -/
theorem frage_dreizehn_um_2300 :
    erlaubteZeitFassung .wien 13 (Uhrzeit.um 23 0) = true ∧ erlaubteZeitFassung .tirol 13 (Uhrzeit.um 23 0) = false :=
  wien_tirol_grenzminute

/-- **Frage:** Ändert die Lesart der Grenzminute etwas für ein 13-jähriges Kind um 22:30 Uhr?
    **Antwort:** Nein. Die beiden Lesarten unterscheiden sich nur an den Minuten 0:00, 1:00, 5:00, 21:00, 22:00 und 23:00 Uhr; um 22:30 Uhr ist das Ergebnis in jedem Land in beiden Lesarten dasselbe (im Modell). -/
theorem frage_dreizehn_um_2230 (land : Bundesland) :
    erlaubteZeitG .verboten land 13 (Uhrzeit.um 22 30) = erlaubteZeitG .erlaubt land 13 (Uhrzeit.um 22 30) :=
  lesarten_gleich_ausser_grenzen land 13 _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

/-- **Frage:** Wenn eine Uhrzeit für ein 12-jähriges Kind erlaubt ist, ist sie dann bei beiden einheitlichen Lesarten der Grenzminute auch für ein 15-jähriges erlaubt?
    **Antwort:** Ja, in jedem der neun Länder und in beiden einheitlichen Lesarten (auch in der Lesart nach der Fassung, `erlaubteZeitFassung_monoton`): Älter ist nie strenger (im Modell, jede Uhrzeit). -/
theorem frage_aelter_nie_strenger_lesart (g : Grenzminute) (land : Bundesland) (t : Uhrzeit)
    (h : erlaubteZeitG g land 12 t = true) : erlaubteZeitG g land 15 t = true :=
  erlaubteZeitG_monoton g land t (by decide) h

end AustrianLawLean.Fragen.JugendschutzGrenzminute
