import AustrianLawLean.TilgG.Tilgungsfrist
import AustrianLawLean.TilgG.Auskunft
import AustrianLawLean.TilgG.Anschluss

/-!
# Fragen: Tilgung von Verurteilungen

Beispielfragen an die Module von AP 62. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tilgung

/-! ## Tilgungsfristen -/

open TilgG.Tilgungsfrist in
/-- **Frage:** Ich wurde im Jänner 2018 zu vier Monaten Freiheitsstrafe verurteilt, bedingt nachgesehen, und
    sonst nie. Bin ich im Dezember 2023 gerichtlich unbescholten? Und wie lange wäre es, wenn die Strafe
    zwei Jahre unbedingt gewesen wäre?
    **Antwort:** Ja, bis zu einem Jahr Freiheitsstrafe beträgt die Tilgungsfrist fünf Jahre ab Beginn
    (§ 3 Abs 1 Z 2 TilgG), bei bedingter Nachsicht mit der Rechtskraft; Monat 71 ist nach Monat 60. Bei zwei
    Jahren sind es zehn Jahre (§ 3 Abs 1 Z 3), also noch nicht. -/
theorem frage_einzelne_verurteilung :
    gerichtlichUnbescholten 71 [{ rechtskraft := 0, freiheitTage := 120 }] = true ∧
    gerichtlichUnbescholten 71 [{ rechtskraft := 0, freiheitTage := 720, unbedingt := true }] = false := by
  decide

open TilgG.Tilgungsfrist in
/-- **Frage:** Ich habe vier Monate bedingt bekommen (Jänner 2018, Monat 0) und im Mai 2021 (Monat 40) noch
    eine Geldstrafe von 60 Tagessätzen mit 30 Tagen Ersatzfreiheitsstrafe, bezahlt im Juni 2021. Ist das
    Urteil von 2018 im Februar 2023 getilgt?
    **Antwort:** Nein, weil die zweite Verurteilung rechtskräftig wurde, bevor die erste getilgt war,
    werden beide nur gemeinsam getilgt (§ 4 Abs 1 TilgG). Die Geldstrafe mit höchstens einem Monat
    Ersatzfreiheitsstrafe verlängert die Frist nicht (§ 4 Abs 3), sie endet im Monat 101, im Juni 2026. -/
theorem frage_zweite_verurteilung :
    getilgt 61 [{ rechtskraft := 0, freiheitTage := 120 },
                { rechtskraft := 40, tagessaetze := 60, ersatzTage := 30, vollzug := .beendetIm 41 }]
      { rechtskraft := 0, freiheitTage := 120 } = false ∧
    tilgungsende [{ rechtskraft := 0, freiheitTage := 120 },
                  { rechtskraft := 40, tagessaetze := 60, ersatzTage := 30, vollzug := .beendetIm 41 }]
      { rechtskraft := 0, freiheitTage := 120 } = .am 101 := by
  decide

open TilgG.Tilgungsfrist in
/-- **Frage:** Ich wurde wegen eines Delikts nach § 207 StGB zu zwei Jahren unbedingter Freiheitsstrafe
    verurteilt. Ist das nach fünfzehn Jahren getilgt?
    **Antwort:** Nein, die Frist beträgt zehn Jahre nach § 3 Abs 1 Z 3 TilgG, verlängert nach § 4a Abs 1
    um das Einfache, also zwanzig Jahre (240 Monate); das Gericht kann die Verlängerung auf Antrag beenden (§ 4a Abs 3). -/
theorem frage_sexualdelikt :
    einzelEnde { rechtskraft := 0, freiheitTage := 720, unbedingt := true, gruppe := .sexualliste }
      = .am 240 := by
  decide

/-! ## Auskunft und Strafregisterbescheinigung -/

open TilgG.Auskunft TilgG.Tilgungsfrist in
/-- **Frage:** Ich habe 50 Tage Ersatzfreiheitsstrafe bei einer Geldstrafe bekommen, im Monat 40
    rechtskräftig, sonst nichts. Steht das im Monat 45 in meiner Strafregisterbescheinigung für den
    Arbeitgeber?
    **Antwort:** Nein, bei höchstens drei Monaten Freiheits- und Ersatzfreiheitsstrafe ist die Auskunft ab der
    Rechtskraft beschränkt (§ 6 Abs 2 Z 1 TilgG) und die Bescheinigung nennt sie nicht (§ 6 Abs 4); sie
    ist aber nicht getilgt, die Waffenbehörde erfährt sie (§ 6 Abs 1 Z 3). -/
theorem frage_bescheinigung_beschraenkt :
    bescheinigung 45 .normal true false
      [⟨{ rechtskraft := 40, tagessaetze := 100, ersatzTage := 50 }, false⟩] = .keineVerurteilung ∧
    inAuskunft 45 [{ rechtskraft := 40, tagessaetze := 100, ersatzTage := 50 }]
      { rechtskraft := 40, tagessaetze := 100, ersatzTage := 50 } .waffenZ3 = true := by
  decide

open TilgG.Auskunft in
/-- **Frage:** Ich bin vor vier Jahren zu 120 Tagen bedingter Freiheitsstrafe verurteilt worden. Muss ich
    das im Gespräch mit einem privaten Arbeitgeber angeben, wenn er danach fragt? Und im
    Verfahren der Waffenbehörde?
    **Antwort:** Nein, die Verurteilung ist nach drei Jahren (§ 6 Abs 3) beschränkt auskunftspflichtig;
    gegenüber einem privaten Arbeitgeber muss ich sie nicht angeben (§ 6 Abs 5 TilgG; eine Auskunft bekäme er
    aus dem Strafregister ohnehin nicht, § 6 Abs 4); ja im Verfahren der Waffenbehörde nach § 6 Abs 1
    Z 3, dort müsste ich es angeben. -/
theorem frage_angabepflicht :
    beschraenkungsbeginn { rechtskraft := 0, freiheitTage := 120, bedingtAb := some 0 } = .ab 36 ∧
    Empfaenger.mussAngeben .sonstige = some false ∧ Empfaenger.mussAngeben .waffenZ3 = some true := by
  decide

/-! ## Folgen der Tilgung -/

open TilgG.Tilgungsfrist TilgG.Anschluss in
/-- **Frage:** Ich war zu 120 Tagen Freiheitsstrafe verurteilt (Beginn der Tilgungsfrist im Monat 4). Darf ich
    im Monat 63 ein Gewerbe anmelden, und im Monat 64?
    **Antwort:** Nein, im Monat 63 schließt die ungetilgte Verurteilung mit mehr als drei Monaten
    Freiheitsstrafe von der Gewerbeausübung aus (§ 13 Abs 1 GewO); Ja im Monat 64, weil die Frist von fünf
    Jahren abgelaufen ist und mit der Tilgung die nachteiligen Folgen erlöschen (§ 1 Abs 2 TilgG). -/
theorem frage_gewerbe_nach_tilgung :
    let v : Verurteilung :=
      { rechtskraft := 0, freiheitTage := 120, unbedingt := true, vollzug := .beendetIm 4 }
    GewO.Gewerbe.schliesstAus (zuGewerbe 63 [v] v false) = true ∧
    GewO.Gewerbe.schliesstAus (zuGewerbe 64 [v] v false) = false := by
  decide

end AustrianLawLean.Fragen.Tilgung
