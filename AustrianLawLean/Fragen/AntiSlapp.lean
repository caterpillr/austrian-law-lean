import AustrianLawLean.ZPO.AntiSlappUrteil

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
    **Antwort:** Ja, wenn die Klage nach dem 23. Dezember 2026 eingebracht wurde und offensichtlich unbegründet ist. Sie können dann beantragen, dass das Gericht sie früh abweist, und vom Kläger Sicherheit für die Kosten verlangen, auch wenn er Österreicher ist. Eine Einrichtung, die solche Beklagten unterstützt, darf Ihnen jemanden zur Seite stellen (§§ 62a, 73c, 239 Abs 3 ZPO). -/
theorem frage_slapp_fruehe_abwehr :
    fruehabweisung (tagNr 2027 1 15) true ja ja = .besteht ∧
    sicherheitsleistung62a (tagNr 2027 1 15) .sicherheitKosten ja nein ja = .besteht ∧
    beiziehung73c (tagNr 2027 1 15) .fruehabweisung .ehrenamtlich ja = .besteht := by
  decide +kernel

/-- **Frage:** Die Klage gegen Sie wurde in Österreich am 20. Dezember 2026 eingebracht. Gelten die neuen Regeln gegen solche Klagen für Sie?
    **Antwort:** Nein. Sie gelten nur für Klagen, die nach dem 23. Dezember 2026 eingebracht wurden. Eine Entschädigung können Sie dann nur verlangen, wenn die Gegenseite offenbar mutwillig prozessiert hat (§ 408 ZPO). -/
theorem frage_slapp_alte_klage :
    neuesRecht (tagNr 2026 12 20) = false ∧
    fruehabweisung (tagNr 2026 12 20) true ja ja = .nichtGeregelt ∧
    entschaedigung408 (tagNr 2026 12 20) true true nein ja ja = .nichtGeregelt := by
  decide +kernel

/-- **Frage:** Eine Klage gegen Sie in Österreich war offensichtlich unbegründet und richtete sich gegen Ihre öffentliche Äußerung. Muss der Kläger dafür eine Strafe zahlen?
    **Antwort:** Ja, wenn die Klage nach dem 23. Dezember 2026 eingebracht wurde und ein Urteil ergeht. Die Strafe ist das Dreifache des Streitwerts, bei 5 000 Euro also 15 000 Euro. Sie fließt an den Bund, nicht an Sie. Zieht der Kläger die Klage zurück, gibt es nach dem Wortlaut keine Strafe (§ 423 ZPO). -/
theorem frage_slapp_strafe :
    geldstrafePflicht (tagNr 2027 1 15) true ja nein = .besteht ∧
    geldstrafeHoehe423 500000 = 1500000 ∧
    geldstrafeFliesstDemBund = .besteht ∧
    geldstrafePflicht (tagNr 2027 1 15) false ja nein = .ausgeschlossen := by
  decide +kernel

/-- **Frage:** Ein österreichisches Gericht hat eine solche Klage gegen Sie abgewiesen. Dürfen Sie das Urteil auf Kosten des Klägers veröffentlichen?
    **Antwort:** Ja, wenn Sie das beantragen, und zwar spätestens vier Wochen nach Rechtskraft des Urteils. Wird das Urteil am 4. Jänner 2027 rechtskräftig, ist der 1. Februar der letzte Tag (§ 422 ZPO). -/
theorem frage_slapp_veroeffentlichung :
    veroeffentlichungsbefugnis (tagNr 2027 1 1) true ja nein = .besteht ∧
    veroeffentlichungsantragEnde kalender2026 (tagNr 2027 1 4) = tagNr 2027 2 1 ∧
    veroeffentlichungsantragRechtzeitig kalender2026 (tagNr 2027 1 4) (tagNr 2027 2 2) = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.Fragen.AntiSlapp
