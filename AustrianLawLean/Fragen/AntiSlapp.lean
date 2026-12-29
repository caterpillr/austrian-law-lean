import AustrianLawLean.ZPO.AntiSlappUrteil
import AustrianLawLean.ZPO.Klage226

/-!
# Fragen: Klagen gegen öffentliche Beteiligung (SLAPP)

Beispielfragen an die Module `ZPO/AntiSlapp.lean` und `ZPO/AntiSlappUrteil.lean` (§§ 62a, 73c, 408, 422, 423 ZPO, Art 4 ASRUN, BGBl. I Nr. 110/2026).
Die neuen Regeln gelten nur für Klagen, die nach dem 23. Dezember 2026 eingebracht wurden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntiSlapp

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)
open AustrianLawLean.ZPO.AntiSlapp
open AustrianLawLean.ZPO.AntiSlappUrteil

/-- **Frage:** Jemand klagt Sie in Österreich, weil Sie sich öffentlich zu einem Thema von allgemeinem Interesse geäußert haben. Können Sie sich früh dagegen wehren?
    **Antwort:** Ja, wenn die Klage nach dem 23. Dezember 2026 eingebracht wurde. Ist sie offensichtlich unbegründet (das beurteilt das Gericht), können Sie beantragen, dass es sie früh abweist. Bei hinreichenden Anhaltspunkten dafür können Sie vom Kläger Sicherheit für die Kosten verlangen, auch wenn er Österreicher ist. Sie dürfen dann eine Person aus einer Einrichtung beiziehen, die solche Beklagten unterstützt. Stellen Sie die Anträge in der Klagebeantwortung und halten Sie deren Frist ein: vier Wochen ab Zustellung des Auftrags, bei Zustellung am 15. Jänner 2027 also bis 12. Februar 2027 (§§ 62a, 73c, 230, 239 Abs 3 ZPO). -/
theorem frage_slapp_fruehe_abwehr :
    fruehabweisung (tagNr 2027 1 15) true ja ja = .besteht ∧
    sicherheitsleistung62a (tagNr 2027 1 15) .sicherheitKosten ja nein ja = .besteht ∧
    beiziehung73c (tagNr 2027 1 15) .fruehabweisung .ehrenamtlich ja = .besteht ∧
    AustrianLawLean.ZPO.Klage226.beantwortungsfristEnde kalender2026 (tagNr 2027 1 15) = tagNr 2027 2 12 := by
  decide +kernel

/-- **Frage:** Die Klage gegen Sie wurde in Österreich am 20. Dezember 2026 eingebracht. Gelten die neuen Regeln gegen solche Klagen für Sie?
    **Antwort:** Nein. Sie gelten nur für Klagen, die nach dem 23. Dezember 2026 eingebracht wurden. Nach § 408 ZPO kann Ihnen das Gericht dann auf Antrag eine Entschädigung nur bei offenbar mutwilliger Prozessführung zusprechen, wenn Sie gewinnen. Andere Ansprüche sind hier nicht geprüft. -/
theorem frage_slapp_alte_klage :
    neuesRecht (tagNr 2026 12 20) = false ∧
    fruehabweisung (tagNr 2026 12 20) true ja ja = .nichtGeregelt ∧
    entschaedigung408 (tagNr 2026 12 20) true true nein ja ja = .nichtGeregelt ∧
    entschaedigung408 (tagNr 2026 12 20) true true ja nein nein = .besteht := by
  decide +kernel

/-- **Frage:** Eine Klage gegen Sie in Österreich war offensichtlich unbegründet und richtete sich gegen Ihre öffentliche Äußerung. Muss der Kläger dafür eine Strafe zahlen?
    **Antwort:** Ja, wenn die Klage nach dem 23. Dezember 2026 eingebracht wurde und ein Urteil ergeht. Die Strafe ist das Dreifache des Streitwerts, bei 5 000 Euro also 15 000 Euro. Sie fließt an den Bund, nicht an Sie. Zieht der Kläger die Klage zurück, ergeht kein Urteil, und der Wortlaut sieht dann keine Strafe vor (§ 423 ZPO). -/
theorem frage_slapp_strafe :
    geldstrafePflicht (tagNr 2027 1 15) true ja nein = .besteht ∧
    geldstrafeHoehe423 500000 = 1500000 ∧
    geldstrafeFliesstDemBund = .besteht ∧
    geldstrafePflicht (tagNr 2027 1 15) false ja nein = .nichtGeregelt := by
  decide +kernel

/-- **Frage:** Ein österreichisches Gericht hat eine solche Klage gegen Sie abgewiesen. Dürfen Sie das Urteil auf Kosten des Klägers veröffentlichen?
    **Antwort:** Ja, wenn die Klage offensichtlich unbegründet oder missbräuchlich war und das Gericht Ihnen auf Antrag die Befugnis zuspricht; veröffentlichen dürfen Sie innerhalb der Frist, die das Gericht bestimmt. Den Antrag müssen Sie spätestens vier Wochen nach Rechtskraft des Urteils stellen. Wird das Urteil am 4. Jänner 2027 rechtskräftig, ist der 1. Februar der letzte Tag (§ 422 ZPO). -/
theorem frage_slapp_veroeffentlichung :
    veroeffentlichungsbefugnis (tagNr 2027 1 1) true ja nein = .besteht ∧
    veroeffentlichungsbefugnis (tagNr 2027 1 1) true nein nein = .nichtGeregelt ∧
    veroeffentlichungsantragEnde kalender2026 (tagNr 2027 1 4) = tagNr 2027 2 1 ∧
    veroeffentlichungsantragRechtzeitig kalender2026 (tagNr 2027 1 4) (tagNr 2027 2 2) = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.Fragen.AntiSlapp
