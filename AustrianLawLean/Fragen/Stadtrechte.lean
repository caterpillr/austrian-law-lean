import AustrianLawLean.KrntVStR.Gemeinderat
import AustrianLawLean.KrntVStR.Sitzung
import AustrianLawLean.VlbgSportbeirat.Statut

/-!
# Fragen: Stadtrechte (Villach, Vorarlberger Sportbeirat)

Beispielfragen an `KrntVStR/Gemeinderat.lean`, `KrntVStR/Sitzung.lean` (Villacher Stadtrecht 1998) und
`VlbgSportbeirat/Statut.lean` (Statut für den Sportbeirat, Vorarlberg). Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Stadtrechte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KrntVStR
open AustrianLawLean.VlbgSportbeirat

/-- **Frage:** Ist der Gemeinderat in Villach (Kärnten) bei der ersten Sitzung beschlussfähig, wenn 24 seiner 45 Mitglieder, darunter der Bürgermeister, anwesend sind?
    **Antwort:** Ja. Der Bürgermeister zählt zu den Mitgliedern, und die erste Sitzung braucht mehr als die Hälfte der übrigen 44 Mitglieder dazu (§ 38 Abs 1 K-VStR 1998). Bei 23 Anwesenden ist sie nicht beschlussfähig; erst eine eigens einberufene zweite Sitzung zu den unerledigten Punkten kommt mit weniger aus (§ 38 Abs 2). -/
theorem frage_villach_beschlussfaehig_erste_sitzung :
    Sitzung.beschlussfaehigErsteW true 24 = .ja := by
  decide +kernel

/-- **Frage:** Kann sich der Gemeinderat in Villach (Kärnten) vor Ablauf seiner Wahlperiode auflösen, wenn 30 von 45 Mitgliedern zustimmen und alle 45 anwesend sind?
    **Antwort:** Ja, denn zwei Drittel der Anwesenden sind 30 Stimmen (§ 20 Abs 2 K-VStR 1998). Mit 29 Stimmen käme die Auflösung nicht zustande. -/
theorem frage_villach_aufloesung_30_von_45 :
    Gemeinderat.aufloesungW .ja 30 45 = .ja ∧ Gemeinderat.aufloesungW .ja 29 45 = .nein := by
  decide +kernel

/-- **Frage:** Reicht es in Villach (Kärnten), wenn die Nachwahl eines Stadtrates, der am 4. Jänner 2027 ausgeschieden ist, am 19. Jänner 2027 stattfindet?
    **Antwort:** Nein. Die Nachwahl ist binnen zwei Wochen vorzunehmen, das heißt bis zum 18. Jänner 2027 (§ 25 Abs 8 K-VStR 1998). -/
theorem frage_villach_nachwahl_stadtrat :
    Gemeinderat.nachwahlStadtsenat ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Entsendet ein Dachverband mit 5 001 aktiven Mitgliedern aus Vorarlberger Sportvereinen nach dem Statut zwei Mitglieder in den Vorarlberger Sportbeirat?
    **Antwort:** Ja, wenn er die Voraussetzungen des § 2 Abs 2 erfüllt. Dann hat er nach § 4 Abs 2 des Statuts für den Sportbeirat zwei Sitze (Stufe 5 001 bis 10 000; die Stufe bis 5 000 hat einen Sitz). -/
theorem frage_vorarlberg_sitze_5001 :
    VlbgSportbeirat.Statut.sitzeAm ⟨2026, 12, 31⟩ 5001 = some 2 := by
  decide +kernel

/-- **Frage:** Ist eine Einladung zur Sitzung des Vorarlberger Sportbeirats, die am Sonntag, dem 10. Jänner 2027, zugestellt wird, für eine Sitzung am Montag, dem 18. Jänner 2027, rechtzeitig?
    **Antwort:** Das ist offen. Der Freitag davor, der 8. Jänner, genügt sicher; ob eine Zustellung am Sonntag selbst rechtzeitig ist, sagt § 5 des Statuts nicht (Rückwärtsfrist, siehe Dateikopf). -/
theorem frage_vorarlberg_einladung_sonntag :
    VlbgSportbeirat.Statut.einladungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 10⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Stadtrechte
