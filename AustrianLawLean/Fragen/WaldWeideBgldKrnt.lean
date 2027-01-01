import AustrianLawLean.BgldForstAusfG.Waldteilung
import AustrianLawLean.BgldForstAusfG.Windschutz
import AustrianLawLean.BgldForstAusfG.Strafe

/-!
# Fragen: Waldteilung, Windschutzanlagen und Strafen (Burgenland)

Beispielfragen an die Module `BgldForstAusfG/` (Burgenländisches Forstausführungsgesetz, Gesetzesnummer 10000196).
Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldWeideBgldKrnt

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ich möchte in Burgenland ein Grundstück mit Wald teilen, und die Teilung betrifft die Waldfläche. Ich habe keine Rodungsbewilligung. Darf ich das?
    **Antwort:** Nein. Eine Teilung, die Wald betrifft, braucht eine rechtskräftige, unbefristete Rodungsbewilligung (§ 1 Z 1 Burgenländisches Forstausführungsgesetz). Eine Ausnahme nach § 2 hilft dafür nicht. -/
theorem frage_bgld_rodung_fehlt :
    AustrianLawLean.BgldForstAusfG.Waldteilung.pruefen false [(15000, 60)] {} = .nichtGestattet := by
  decide

/-- **Frage:** Welche Mindestgröße muss ein Waldstück im Burgenland nach einer Teilung haben?
    **Antwort:** Mindestens 1 ha, und die Breite muss im Durchschnitt mindestens 50 m betragen (§ 1 Z 2 Burgenländisches Forstausführungsgesetz). Die Behörde kann Ausnahmen nach § 2 bewilligen, wenn einer der dort genannten Fälle vorliegt. -/
theorem frage_bgld_mindestgroesse :
    AustrianLawLean.BgldForstAusfG.Waldteilung.mindestmassErfuellt 10000 50 = true ∧
      AustrianLawLean.BgldForstAusfG.Waldteilung.mindestmassErfuellt 9999 50 = false := by
  decide

/-- **Frage:** Ich habe im Burgenland eine Windschutzanlage von 25 m Breite. Muss ich sie auf einmal schlägern?
    **Antwort:** Nein. Bei mehr als 20 m Breite ist sie in Etappen zu schlägern. Den zweiten Teil darf ich erst schlägern, wenn der erste Teil 3 m hoch ist (§ 9 Abs 2 Burgenländisches Forstausführungsgesetz). Die Fällung ist sechs Wochen vorher bei der Behörde anzumelden (§ 9 Abs 5). -/
theorem frage_bgld_windschutz_etappen :
    AustrianLawLean.BgldForstAusfG.Windschutz.etappenPflicht 25 = true ∧
      AustrianLawLean.BgldForstAusfG.Windschutz.zweiterTeilFrei 299 = false := by
  decide

/-- **Frage:** Darf ich im Burgenland eine Windschutzanlage einfach auflassen?
    **Antwort:** Nein. Wer eine Windschutzanlage entgegen § 11 auflässt, begeht eine Verwaltungsübertretung mit einer Geldstrafe bis zu 4 360 Euro (§ 23 Abs 1 lit a Z 1 und Abs 2 Burgenländisches Forstausführungsgesetz). -/
theorem frage_bgld_auflassung_strafe :
    AustrianLawLean.BgldForstAusfG.Strafe.einordnen .auflassung false =
      .verwaltungsuebertretung 436000 := by
  decide

