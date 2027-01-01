import AustrianLawLean.LAG.Betrieb
import AustrianLawLean.LAG.Versammlung
import AustrianLawLean.LAG.Betriebsratswahl
import AustrianLawLean.LAG.Betriebsratsfonds

/-!
# Fragen: Betriebsrat in Land- und Forstwirtschaft

Beispielfragen an die Module `LAG/` zu den §§ 276 bis 320 LAG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitBetriebsrat

open AustrianLawLean.Grundlagen
open AustrianLawLean.LAG

/-! ## Ob es einen Betriebsrat gibt -/

/-- **Frage:** Auf unserem Bauernhof in Österreich arbeitet die Familie mit, wir wohnen mit den Beschäftigten zusammen und es gibt keinen Betriebsleiter. Von sechs dauernd Wahlberechtigten sind nur vier ständige Arbeitskräfte ohne Familienarbeitskräfte. Brauchen wir Organe der Arbeitnehmerschaft?
    **Antwort:** Nein. Bäuerliche Betriebe sind ausgenommen, wenn sie weniger als fünf ständige Arbeitnehmer ohne die Familienarbeitskräfte nach § 2 Abs 3 beschäftigen (§ 282 Abs 2 LAG). In anderen Betrieben gilt diese Ausnahme nicht. -/
theorem frage_bauernhof_organe :
    Versammlung.lag_baeuerlich .ja .ja .nein = .ja ∧ Versammlung.lag_organeZuBilden 6 .ja 4 = .nein ∧
      Versammlung.lag_organeZuBilden 6 .nein 4 = .ja := by decide

/-- **Frage:** Unsere Forstarbeitsstätte in Österreich hat dauernd zwölf Beschäftigte, liegt weit vom Hauptbetrieb entfernt und arbeitet weitgehend eigenständig. Kann sie auf Klage wie ein eigener Betrieb behandelt werden?
    **Antwort:** Ja. Auf Klage ist eine Arbeitsstätte mit dauernd mehr als zehn Beschäftigten gleichzustellen, wenn sie räumlich weit entfernt und ähnlich eigenständig ist (§ 277 Abs 1 LAG). In anderen Betrieben braucht es mehr als 50. -/
theorem frage_forststelle_gleichstellen :
    Betrieb.lag_gleichstellung true 12 .nein .ja .ja = .gleichzustellen ∧
      AustrianLawLean.ArbVG.Betriebsbegriff33.gleichstellung true 12 .nein .ja .ja = .nichtGleichzustellen := by decide

/-! ## Wahl -/

/-- **Frage:** Bei der Betriebsratswahl in unserem Betrieb in Österreich mit 20 Beschäftigten unterschreiben drei Kandidatinnen und drei andere Wahlberechtigte unseren Wahlvorschlag. Reicht das?
    **Antwort:** Ja. Nötig sind doppelt so viele Unterschriften wie Mandate, hier sechs, und die Unterschriften der Kandidatinnen zählen bis zur Zahl der Mandate mit (§ 297 Abs 4 LAG). -/
theorem frage_wahlvorschlag_unterschriften :
    Betriebsratswahl.lag_wahlvorschlagGueltig 20 3 3 = some true := by decide

/-- **Frage:** Das Ergebnis der Betriebsratswahl in unserem Betrieb in Österreich wurde am 1. März 2027 mitgeteilt. Kann ich die Wahl am 5. April noch anfechten?
    **Antwort:** Nein. Die Anfechtung ist binnen eines Monats ab der Mitteilung beim Arbeits- und Sozialgericht einzubringen (§ 301 LAG). Die Feststellung der Nichtigkeit ist bei rechtlichem Interesse jederzeit möglich (§ 302 LAG). -/
theorem frage_anfechtung_zu_spaet :
    Betriebsratswahl.lag_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 5⟩ = .nein ∧
      Betriebsratswahl.lag_nichtigkeitsantrag .ja ⟨2027, 4, 5⟩ = .ja := by decide +kernel

/-! ## Umlage und Versammlung -/

/-- **Frage:** Unser Betriebsrat in Österreich will eine Umlage von einem Prozent des Bruttolohns einheben. Ist das zulässig?
    **Antwort:** Nein. Die Betriebsratsumlage darf höchstens ein halbes Prozent des Bruttoarbeitsentgelts betragen (§ 318 Abs 1 LAG). -/
theorem frage_landarbeit_umlage_ein_prozent :
    Betriebsratsfonds.lag_umlageZulaessig 2000 200000 = false ∧ Betriebsratsfonds.lag_umlageZulaessig 1000 200000 = true := by decide

/-- **Frage:** Zur Betriebsversammlung über die Umlage in unserem Betrieb in Österreich sind vier von zehn Wahlberechtigten gekommen. Wir haben eine halbe Stunde gewartet. Können wir jetzt beschließen?
    **Antwort:** Nein. Über die Umlage braucht die Versammlung mindestens die Hälfte der Wahlberechtigten, das Warten ändert daran nichts (§ 291 Abs 3, § 318 Abs 2 LAG). Für die meisten anderen Beschlüsse genügt nach dem Warten jede Anwesenheit. -/
theorem frage_umlage_versammlung :
    Versammlung.lag_beschlussfaehig .umlage 4 10 true = .nein ∧ Versammlung.lag_beschlussfaehig .sonstiger 4 10 true = .ja := by decide

end AustrianLawLean.Fragen.LandarbeitBetriebsrat
