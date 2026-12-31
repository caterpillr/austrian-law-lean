import AustrianLawLean.ADBG.Verfahren
import AustrianLawLean.ADBG.Ausnahmegenehmigung
import AustrianLawLean.ADBG.Pflichten

/-!
# Fragen: Anti-Doping (Verfahren, Ausnahmegenehmigung, Pflichten)

Stand: Anti-Doping-Bundesgesetz 2027 (ab 1. Jänner 2027) und, für frühere Verstöße, ADBG 2021.

Beispielfragen an die Module `ADBG/Verfahren.lean`, `ADBG/Ausnahmegenehmigung.lean` und `ADBG/Pflichten.lean`. Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntiDopingVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ADBG

/-- **Frage:** Die Anti-Doping-Rechtskommission in Österreich hat Sie wegen eines Verstoßes aus dem Jahr 2027 gesperrt, die Entscheidung wurde Ihnen am 3. März 2027 zugestellt. Können Sie am 1. April 2027 noch eine Überprüfung verlangen?
    **Antwort:** Nein. Bei Verstößen ab 1. Jänner 2027 haben Sie 21 Tage ab Zustellung, also bis 24. März 2027. Bei Verstößen bis 31. Dezember 2026 sind es vier Wochen, hier bis 31. März 2027. Verlangen Sie die Überprüfung rechtzeitig bei der Unabhängigen Schiedskommission, sonst wird die Entscheidung bestandskräftig (§ 21 Abs 1 ADBG 2027, § 23 Abs 1 ADBG 2021). -/
theorem frage_ueberpruefung_frist :
    Verfahren.begehrenRechtzeitig .entscheidungOeadr ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = nein := by
  decide +kernel

/-- **Frage:** Sie werden in Österreich wegen eines Dopingverstoßes aus dem Jahr 2027 vor die Rechtskommission gebracht. Das Verfahren wurde am 3. März 2027 eingeleitet. Können Sie sich noch am 1. April 2027 rechtzeitig schriftlich äußern?
    **Antwort:** Nein. Seit 2027 haben Sie nur zwei Wochen ab Einleitung, also bis 17. März 2027, und in dieser Zeit können Sie auch auf die mündliche Verhandlung verzichten. Hatten Sie schon nach der ersten Benachrichtigung Stellung genommen, gilt dieser Hinweis nicht. Bei Verstößen bis 2026 waren es vier Wochen (§ 18 Abs 4 ADBG 2027). -/
theorem frage_aeusserung_frist :
    Verfahren.aeusserungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = nein := by
  decide +kernel

/-- **Frage:** Sie haben in Österreich selbst die Überprüfung Ihrer Dopingsperre verlangt und 700 Euro Gebühr vorausbezahlt, der Verstoß wird bestätigt, die Verfahrenskosten sind 10 000 Euro. Müssen Sie den ganzen Rest von 9 300 Euro bezahlen?
    **Antwort:** Nein. Zusätzlich zum Vorschuss werden Ihnen höchstens 6 500 Euro auferlegt (§ 21 Abs 7 ADBG 2027, für Verstöße bis 2026 § 23 Abs 7 ADBG 2021). Kosten der Kontrolle, des Labors und der Rechtskommission können dazukommen. -/
theorem frage_kosten_deckel :
    Verfahren.kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .betroffene, ja, 1000000, 70000, false⟩ = .betroffene 650000 := by
  decide

/-- **Frage:** Sie spielen in Österreich Freizeitsport, gehören nicht zum Testpool und brauchen 2027 ein Medikament mit einem verbotenen Wirkstoff. Müssen Sie die Ausnahmegenehmigung schon vorher beantragen?
    **Antwort:** Nein. Den Antrag können Sie erst stellen, wenn ein Dopingkontrollverfahren gegen Sie läuft, und er kostet nichts. Genehmigt wird nur, wenn die Einnahme zum Zeitpunkt der Probe ärztlich angezeigt und durch Befunde belegt war. Spielen Sie in der höchsten Liga oder im höchsten Kader, können Sie seit 2027 auch freiwillig vorher gegen 360 Euro beantragen (§ 12 Abs 2 bis 5 ADBG 2027). -/
theorem frage_ausnahme_hobby :
    Ausnahmegenehmigung.antragszeit ⟨false, false, ja, nein, false, ⟨2027, 1, 1⟩, nein⟩ = .erstImKontrollverfahren := by
  decide

/-- **Frage:** Sie haben in Österreich eine medizinische Ausnahmegenehmigung. Schützt Sie diese auch, wenn Sie 2027 eine Dopingkontrolle ohne zwingenden Grund verweigern?
    **Antwort:** Nein. Die Genehmigung schließt nur den Nachweis im Körper, die Anwendung an sich selbst, den Besitz und die Verabreichung als Verstoß aus, nicht das Verweigern einer Kontrolle (§ 1 Abs 3 ADBG 2027). -/
theorem frage_ausnahme_kontrolle :
    Ausnahmegenehmigung.ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 3 ja = nein := by
  decide

/-- **Frage:** Sie waren in Österreich im Topsegment des Nationalen Testpools, haben Ihre Laufbahn beendet und wollen am 1. September 2027 wieder bei einem Wettkampf starten. Reicht es, wenn Sie das am 2. März 2027 melden?
    **Antwort:** Nein. Sie müssen die Rückkehr sechs Monate vor dem Wettkampf schriftlich melden, die Verpflichtungserklärung neu abgeben und für Kontrollen zur Verfügung stehen. Vom 2. März aus ist erst ab dem 2. September ein Start möglich. Ergebnisse, die jemand ganz ohne vorherige Meldung erzielt, werden gestrichen (§ 25 Abs 8 ADBG 2027). -/
theorem frage_rueckkehr_testpool :
    Pflichten.rueckkehrNachLaufbahnende (some .top) ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 1⟩ true true true = nein := by
  decide +kernel

/-- **Frage:** Sie waren in Österreich im Basissegment des Testpools und haben 2027 Ihre Laufbahn beendet. Müssen Sie die Rückkehr zu einem Wettkampf im Jahr 2027 sechs Monate vorher melden?
    **Antwort:** Nein. Seit 2027 verlangt das Gesetz diese Vorlaufmeldung nur vom Topsegment. Anders ist es, wenn Sie während einer Suspendierung oder Sperre aufgehört haben: Dann müssen Sie mindestens sechs Monate vorher melden. Haben Sie schon vor 2027 aufgehört, ist es offen, dann melden Sie vorsichtshalber sechs Monate vorher (§ 25 Abs 8 und 9 ADBG 2027). -/
theorem frage_rueckkehr_basis :
    Pflichten.rueckkehrMeldungNoetig (some .basis) ⟨2027, 1, 1⟩ ⟨2027, 9, 1⟩ = nein := by
  decide

/-- **Frage:** Ein Trainer in Österreich wurde für mehr als zwei Jahre wegen Dopings gesperrt, die Sperre begann am 1. März 2027 und endete am 1. März 2029. Darf Ihr Sportfachverband ihn am 2. März 2029 wieder einsetzen?
    **Antwort:** Nein. Bei mehr als 24 Monaten Sperre darf er insgesamt sechs Jahre ab Beginn der Sperre nicht tätig werden (§ 24 Abs 2 ADBG 2027). -/
theorem frage_betreuer_nach_sperre :
    Pflichten.nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 3, 1⟩⟩ ⟨2029, 3, 2⟩ = nein := by
  decide +kernel

/-- **Frage:** Sie sind in Österreich im Basissegment des Nationalen Testpools. Müssen Sie wie die Topathleten für jeden Tag ein 60-Minuten-Fenster angeben, in dem Sie für Kontrollen erreichbar sind?
    **Antwort:** Nein. Das Zeitfenster gilt nur für das Topsegment. Übernachtungsort, Trainingsort und Wettkämpfe müssen Sie aber für jedes Quartal melden, seit 2027 bis 15. März, 15. Juni, 15. September und 15. Dezember (§ 25 Abs 3 und 4 ADBG 2027). -/
theorem frage_basis_zeitfenster :
    Pflichten.quartalsangabeNoetig .basis .zeitfenster = false := by
  decide

/-- **Frage:** Sie sind wegen eines Verstoßes aus dem Jahr 2027 für ein Jahr gesperrt, vom 1. Jänner bis 31. Dezember 2027, und spielen in Österreich in einer Mannschaft. Dürfen Sie schon im November wieder mit der Mannschaft trainieren?
    **Antwort:** Ja, wenn der Bundes-Sportfachverband es gestattet; das kann er ab 1. November 2027, einen Anspruch haben Sie aber nicht. Waren Sie beim Verstoß besonders schutzbedürftig, ist das schon ab der zweiten Hälfte der Sperre möglich. Bitten Sie den Verband darum; bei Verstößen bis 2026 muss er zusätzlich keinen Rückfall erwarten (§ 23 Abs 5 ADBG 2027). -/
theorem frage_training :
    Pflichten.trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ false offen = ja := by
  decide +kernel

end AustrianLawLean.Fragen.AntiDopingVerfahren
