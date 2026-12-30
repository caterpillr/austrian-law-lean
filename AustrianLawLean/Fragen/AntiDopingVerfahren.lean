import AustrianLawLean.ADBG.Verfahren
import AustrianLawLean.ADBG.Ausnahmegenehmigung
import AustrianLawLean.ADBG.Pflichten

/-!
# Fragen: Anti-Doping (Verfahren, Ausnahmegenehmigung, Pflichten)

Beispielfragen an die Module `ADBG/Verfahren.lean`, `ADBG/Ausnahmegenehmigung.lean` und `ADBG/Pflichten.lean`. Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntiDopingVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ADBG

/-- **Frage:** Die Anti-Doping-Rechtskommission in Österreich hat Sie gesperrt, die Entscheidung wurde Ihnen am 3. März 2027 zugestellt. Können Sie am 1. April 2027 noch eine Überprüfung verlangen?
    **Antwort:** Nein. Die Frist beträgt vier Wochen ab Zustellung und endete am 31. März 2027. (§ 23 Abs 1 ADBG 2021) -/
theorem frage_ueberpruefung_frist :
    Verfahren.begehrenRechtzeitig .entscheidungOeadr ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = nein := by
  decide +kernel

/-- **Frage:** Sie haben in Österreich selbst die Überprüfung Ihrer Dopingsperre verlangt und 700 Euro Gebühr vorausbezahlt, der Verstoß wird bestätigt, die Verfahrenskosten sind 10 000 Euro. Müssen Sie den ganzen Rest von 9 300 Euro bezahlen?
    **Antwort:** Nein. Zusätzlich zum Vorschuss werden Ihnen höchstens 6 500 Euro auferlegt (§ 23 Abs 7 ADBG 2021). -/
theorem frage_kosten_deckel :
    Verfahren.kostentragung ⟨⟨2027, 1, 1⟩, .entscheidungOeadr, .betroffene, ja, 1000000, 70000, false⟩ = .betroffene 650000 := by
  decide

/-- **Frage:** Sie spielen in Österreich Freizeitsport, gehören nicht zum Testpool und brauchen ein Medikament mit einem verbotenen Wirkstoff. Müssen Sie die Ausnahmegenehmigung schon vorher beantragen?
    **Antwort:** Nein. Den Antrag können Sie erst stellen, wenn ein Dopingkontrollverfahren gegen Sie läuft. Genehmigt wird dann nur, wenn die Einnahme zum Zeitpunkt der Probe ärztlich angezeigt und durch Befunde belegt war (§ 12 Abs 5 ADBG 2021). -/
theorem frage_ausnahme_hobby :
    Ausnahmegenehmigung.antragszeit ⟨false, ja, nein, false, ⟨2027, 1, 1⟩, nein⟩ = .erstImKontrollverfahren := by
  decide

/-- **Frage:** Sie haben in Österreich eine medizinische Ausnahmegenehmigung. Schützt Sie diese auch, wenn Sie eine Dopingkontrolle ohne zwingenden Grund verweigern?
    **Antwort:** Nein. Die Genehmigung schließt nur den Nachweis im Körper, die Anwendung an sich selbst, die Verabreichung und den Besitz als Verstoß aus, nicht das Verweigern einer Kontrolle (§ 1 Abs 3 ADBG 2021). -/
theorem frage_ausnahme_kontrolle :
    Ausnahmegenehmigung.ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 5 ja = nein := by
  decide

/-- **Frage:** Sie waren in Österreich im Nationalen Testpool, haben Ihre Laufbahn beendet und wollen am 1. September 2027 wieder bei einem Wettkampf starten. Reicht es, wenn Sie das am 2. März 2027 melden?
    **Antwort:** Nein. Sie müssen die Rückkehr sechs Monate vor dem Wettkampf schriftlich melden, die Verpflichtungserklärung neu abgeben und für Kontrollen zur Verfügung stehen. Vom 2. März aus ist erst ab dem 2. September ein Start möglich (§ 25 Abs 7 ADBG 2021). -/
theorem frage_rueckkehr_testpool :
    Pflichten.rueckkehrNachLaufbahnende true ⟨2027, 3, 2⟩ ⟨2027, 9, 1⟩ true true true = nein := by
  decide +kernel

/-- **Frage:** Ein Trainer in Österreich wurde für mehr als zwei Jahre wegen Dopings gesperrt, die Sperre begann am 1. März 2027 und endete am 1. März 2029. Darf Ihr Bundes-Sportfachverband ihn am 2. März 2029 wieder einsetzen?
    **Antwort:** Nein. Bei mehr als 24 Monaten Sperre darf er insgesamt sechs Jahre ab Beginn der Sperre nicht eingesetzt werden (§ 24 Abs 4 ADBG 2021). -/
theorem frage_betreuer_nach_sperre :
    Pflichten.nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 3, 1⟩⟩ ⟨2029, 3, 2⟩ = nein := by
  decide +kernel

/-- **Frage:** Sie sind in Österreich im Basissegment des Nationalen Testpools. Müssen Sie wie die Topathleten für jeden Tag ein 60-Minuten-Fenster angeben, in dem Sie für Kontrollen erreichbar sind?
    **Antwort:** Nein. Das Zeitfenster gilt nur für das Topsegment, die übrigen Quartalsangaben zu Wohnort, Training und Wettkämpfen müssen Sie aber machen (§ 25 Abs 3 und 4 ADBG 2021). -/
theorem frage_basis_zeitfenster :
    Pflichten.quartalsangabeNoetig .basis 4 = false := by
  decide

/-- **Frage:** Sie sind für ein Jahr gesperrt, vom 1. Jänner bis 31. Dezember 2027, und spielen in Österreich in einer Mannschaft. Dürfen Sie schon im November wieder mit der Mannschaft trainieren?
    **Antwort:** Das ist offen. Der Bundes-Sportfachverband kann es in den letzten zwei Monaten gestatten, also ab 1. November 2027, wenn von Ihrem Verhalten her kein weiterer Verstoß zu erwarten ist. Ein Anspruch darauf besteht nicht (§ 24 Abs 6 ADBG 2021). -/
theorem frage_training :
    Pflichten.trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ offen = offen := by
  decide +kernel

end AustrianLawLean.Fragen.AntiDopingVerfahren
