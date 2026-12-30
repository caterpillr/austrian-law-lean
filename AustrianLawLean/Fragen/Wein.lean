import AustrianLawLean.WeinG.Hoechstmenge
import AustrianLawLean.WeinG.Meldungen

/-!
# Fragen: Wein (Hektarhöchstmenge und Meldungen)

Beispielfragen an `WeinG/Hoechstmenge.lean` (§ 23 Weingesetz 2009) und `WeinG/Meldungen.lean` (§ 29 Weingesetz 2009).
Wo der Text schweigt, ist die Antwort offen. Die Verordnungen nach § 23 Abs 2 Satz 3 sind nicht berücksichtigt.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wein

open AustrianLawLean.WeinG.Hoechstmenge
open AustrianLawLean.WeinG.Meldungen

/-- **Frage:** Sie haben in Österreich einen Hektar eingetragenen Weingarten, vor der Umstellung auf das integrierte System, keine Verordnung hat die Grenze für dieses Jahr geändert, und Sie haben 9 500 kg Trauben geerntet. Dürfen Sie den Wein mit Rebsorte oder Jahrgang verkaufen?
    **Antwort:** Nein. Über der Hektarhöchstmenge von 9 000 kg darf die ganze Ernte des Jahrgangs nur als Wein ohne Rebsorten- und Jahrgangsbezeichnung verkauft werden (§ 23 Abs 1 und 3 Weingesetz 2009). -/
theorem frage_hoechstmenge_ueberschritten :
    folge (pruefen ⟨2026, 9, 1⟩ .vor .trauben 10000 9500) = .nurOhneRebsorteUndJahrgang := by
  decide

/-- **Frage:** Sie haben in Österreich im selben Jahr auf demselben Hektar nach der Umstellung 9 500 kg Trauben geerntet. Ist das noch im Rahmen?
    **Antwort:** Ja. Nach der Umstellung liegt die Grenze bei 10 000 kg je Hektar (§ 23 Abs 2 Satz 2 Weingesetz 2009), damit bleibt die Ernte innerhalb der Grenze. -/
theorem frage_hoechstmenge_nach_umstellung :
    pruefen ⟨2026, 9, 1⟩ .nach .trauben 10000 9500 = .eingehalten := by
  decide

/-- **Frage:** Sie haben in Österreich in diesem Jahr 3 000 Liter Wein gewonnen. Müssen Sie bis 15. Dezember eine Ernte- und Erzeugungsmeldung abgeben?
    **Antwort:** Das ist offen. Die Frist 15. Dezember nennt das Gesetz nur für mehr als 3 000 Liter; eine Erntemeldung müssen
    Sie als Erzeuger von Trauben trotzdem abgeben, ohne dass dafür ein Tag genannt ist (§ 29 Abs 1 Weingesetz 2009). -/
theorem frage_erntemeldung_genau_3000 :
    ausgangMitFrist 3000 ⟨2026, 12, 1⟩ (ernteFrist 2026) ⟨2026, 12, 16⟩ = .offen := by
  decide

/-- **Frage:** Sie haben in Österreich mehr als 3 000 Liter Wein gewonnen und Ihre Bestandsmeldung geht am Montag, dem 16. August 2027, ein. Der 15. August ist ein Sonntag und Feiertag. Ist das rechtzeitig?
    **Antwort:** Das ist offen. Das Gesetz sagt nicht, ob die Frist auf den nächsten Werktag rückt (§ 29 Abs 2 Satz 2 Weingesetz 2009). Rückt sie nicht, ist die Meldung zu spät. -/
theorem frage_bestandsmeldung_sonntag_feiertag :
    ausgangMitFrist 3001 ⟨2027, 1, 1⟩ (bestandFrist 2027) ⟨2027, 8, 16⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.Wein
