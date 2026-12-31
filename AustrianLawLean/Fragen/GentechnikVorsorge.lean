import AustrianLawLean.KGtVG.Vorsorge
import AustrianLawLean.BgldGtVG.Vorsorge

/-!
# Fragen: Gentechnik-Vorsorge in Kärnten und im Burgenland

Beispielfragen an die Module `KGtVG.Vorsorge` und `BgldGtVG.Vorsorge`. Die Antworten gelten für die Fassungen am
31. Dezember 2026; wann eine Fassung gilt, steht im Abschnitt „Geltungsbeginn“ der Modulköpfe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GentechnikVorsorge

open AustrianLawLean.Grundlagen
open AustrianLawLean.GentechnikVorsorge.Fristen
open AustrianLawLean.KGtVG.Vorsorge AustrianLawLean.BgldGtVG.Vorsorge

/-- **Frage:** Sie möchten in Kärnten im April gentechnisch veränderte Pflanzen ausbringen. Ihre Anzeige bei der
    Landesregierung geht am 16. Jänner ein, die Nutzung soll am 15. April beginnen. Ist die Anzeige rechtzeitig?
    **Antwort:** Nein. Verschieben Sie den Beginn auf frühestens 16. April, dann ist Ihre Anzeige rechtzeitig. Sie muss
    spätestens drei Monate vor der Nutzung eingehen; wer ohne diese Frist nutzt, riskiert eine Geldstrafe
    (§ 4 Abs 1 und § 14 Abs 1 lit b K-GtVG). -/
theorem frage_kaernten_anzeige_zu_spaet :
    anzeigeRechtzeitig KGtVG.Vorsorge.fassungAb ⟨2026, 1, 16⟩ ⟨2026, 4, 15⟩ = .nein ∧
      anzeigeRechtzeitig KGtVG.Vorsorge.fassungAb ⟨2026, 1, 16⟩ ⟨2026, 4, 16⟩ = .ja := by
  constructor <;> decide

/-- **Frage:** Ihre vollständige Anzeige in Kärnten ist am 15. Jänner 2026 eingelangt. Die Landesregierung hat bis
    15. April weder untersagt noch festgestellt, dass keine Untersagungsgründe entgegenstehen. Dürfen Sie am 16. April
    ausbringen?
    **Antwort:** Ja, wenn für die GVO eine gentechnikrechtliche Zulassung vorliegt, Sie die Vorsichtsmaßnahmen und
    Schutzgebietsregeln des § 3 Abs 1 und 2 einhalten und kein Verbot nach § 5a besteht (§ 5 Abs 3 K-GtVG). Ist die
    Zulassung nicht geklärt, ist es offen. Hat die Landesregierung bis einschließlich 15. April auf der Amtstafel kundgemacht,
    dass die Zustellung eines Untersagungsbescheides eingeleitet ist, dürfen Sie sich auf diesen Absatz nicht berufen. -/
theorem frage_kaernten_ausbringen_nach_frist :
    beispielVerfahren.ausgang ⟨2026, 4, 16⟩ = .erlaubtNachAbs3 := by decide

/-- **Frage:** Sie wollen im Burgenland im Juni GVO ausbringen und reichen den Antrag bei der Landesregierung am 2. März
    ein. Ist er rechtzeitig?
    **Antwort:** Nein. Der Antrag muss spätestens drei Monate vor der Nutzung eingebracht werden (§ 4 Abs 2
    Bgld. GtVG). Der rechnerisch letzte Tag, der 1. März, ist ein Sonntag: Sicher rechtzeitig wäre der Antrag bis Freitag,
    27. Februar; die Frist rückt nicht auf den Montag vor. Ob eine verspätete Antragstellung eine Strafe nach sich zieht, sagt
    der Text nicht; das Ausbringen ohne Bewilligung ist es jedenfalls (§ 14 Abs 1 Z 1). -/
theorem frage_burgenland_antrag_zu_spaet :
    anzeigeRechtzeitig BgldGtVG.Vorsorge.antragFassungAb ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ = .nein := by decide

/-- **Frage:** Im Burgenland bringen Sie GVO ohne Bewilligung aus. Wie hoch kann die Geldstrafe sein, und ist schon der
    Versuch strafbar?
    **Antwort:** Ja, der Versuch ist strafbar. Der Höchstbetrag ist 20 000 Euro, mit erschwerenden Umständen oder im
    Wiederholungsfall 40 000 Euro (§ 14 Abs 1 Z 1 und Abs 2 Bgld. GtVG, Fassung ab 25. Oktober 2019). -/
theorem frage_burgenland_versuch_strafbar :
    versuchStrafbar .ohneBewilligung = true ∧
      hoechststrafeCent ⟨2026, 5, 1⟩ .nein .nein = some 2000000 := by
  constructor <;> decide

end AustrianLawLean.Fragen.GentechnikVorsorge
