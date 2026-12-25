import AustrianLawLean.KtnCPG.Verfahren
import AustrianLawLean.KtnCPG.Betrieb
import AustrianLawLean.KtnCPG.Strafen
import AustrianLawLean.NOeCPG.Verfahren
import AustrianLawLean.NOeCPG.Strafen
import AustrianLawLean.NOeCPG.Ausstattung

/-!
# Fragen: Campingplätze in Kärnten und Niederösterreich (Verfahren, Betrieb, Strafen)

Beispielfragen an die Module `KtnCPG` und `NOeCPG`. Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die
genannten Tage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.CampingplatzKtnNoe

open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Sie wollen am 1. Juni 2026 in Niederösterreich mit dem Bau eines Campingplatzes beginnen und zeigen das am 17. April 2026 an. Ist das früh genug?
    **Antwort:** Ja. In Niederösterreich müssen Sie seit 1. Jänner 2026 mindestens sechs Wochen vorher anzeigen. Bis Ende 2025 waren es acht Wochen, da wäre derselbe Abstand zu kurz gewesen. -/
theorem frage_noe_campingplatz_anzeige :
    NOeCPG.Verfahren.anzeigeRechtzeitig ⟨2026, 4, 17⟩ ⟨2026, 6, 1⟩ = .ja ∧
      NOeCPG.Verfahren.anzeigeRechtzeitig ⟨2025, 4, 17⟩ ⟨2025, 6, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ihr Campingplatz in Niederösterreich ist fertig, und Sie haben das angezeigt. Dürfen Sie schon Gäste aufnehmen, bevor die Behörde ihre Feststellung getroffen hat?
    **Antwort:** Nein. Wer in Niederösterreich den Platz vorher betreibt, begeht eine Verwaltungsübertretung. -/
theorem frage_noe_betrieb :
    NOeCPG.Verfahren.betriebStrafbar { abgeschlossen := true, angezeigt := true, festgestellt := false } false = .ja := by
  decide

/-- **Frage:** Ihre Bewilligung für einen Campingplatz in Kärnten ist seit 4. März 2025 rechtskräftig. Der Platz ist fertig und entspricht dem Gesetz und der Bewilligung, die Fertigstellung haben Sie noch nicht angezeigt. Dürfen Sie am 1. Juli 2026 aufsperren?
    **Antwort:** Ja, in Kärnten dürfen Sie das. Die Fertigstellung müssen Sie aber unverzüglich anzeigen, sonst droht Ihnen eine Strafe. Zeigen Sie sie nie an, verliert die Bewilligung nach zwei Jahren ihre Wirkung, wenn sie nicht verlängert wird. -/
theorem frage_ktn_aufsperren :
    KtnCPG.Verfahren.betriebAufnehmbar ⟨2026, 7, 1⟩ true .ja (KtnCPG.Verfahren.anzeigeInFrist ⟨2025, 3, 4⟩ ⟨2026, 7, 1⟩ 0) = .ja ∧
      KtnCPG.Strafen.strafbar ⟨2026, 7, 1⟩ false .fertigstellungNichtAngezeigt = some true ∧
      KtnCPG.Verfahren.anzeigeInFrist ⟨2025, 3, 4⟩ ⟨2027, 3, 5⟩ 0 = .nein := by
  decide +kernel

/-- **Frage:** Ihre Bewilligung für einen Campingplatz in Kärnten wurde schon zweimal verlängert. Können Sie 2026 eine dritte Verlängerung verlangen?
    **Antwort:** Nein. In Kärnten sind höchstens zwei Verlängerungen um je zwei Jahre möglich. -/
theorem frage_ktn_dritte_verlaengerung :
    KtnCPG.Verfahren.verlaengerungsAnspruch ⟨2026, 3, 1⟩ 2 true .nein .ja = .nein := by
  decide

/-- **Frage:** Sie wollen 2026 in Kärnten einen Stellplatz für Wohnmobile für zwölf Personen einrichten. Die Stellflächen hängen räumlich zusammen, die Gäste bleiben meist nur kurz, und Sie bieten neben dem Platz Strom als weitere Leistung an. Müssen Sie ihn anzeigen?
    **Antwort:** Ja. In Kärnten beginnt die Anzeigepflicht für solche Plätze bei mehr als zehn Personen. Sie müssen die Anzeige vor der Inbetriebnahme erstatten. -/
theorem frage_ktn_abstellplatz :
    KtnCPG.Betrieb.anzeigepflichtig ⟨2026, 7, 1⟩ KtnCPG.Betrieb.musterFlaeche = some true := by
  decide

/-- **Frage:** Ihr Campingplatz in Kärnten wurde 2021 überprüft. Muss die Behörde schon nach drei Jahren wiederkommen?
    **Antwort:** Nein. In Kärnten genügt seit 1. August 2020 eine Überprüfung alle fünf Jahre. Bei Ihnen ist das spätestens 2026. -/
theorem frage_ktn_pruefung :
    KtnCPG.Betrieb.pruefIntervall 2021 = some (.bis 2026) := by
  decide

/-- **Frage:** Bei der Überprüfung Ihres bewilligten Campingplatzes in Kärnten wird 2026 ein Mangel gefunden, der Gäste gefährden kann. Darf der Platz bis zur Behebung offen bleiben?
    **Antwort:** Nein. In Kärnten muss die Behörde den Platz sperren, bis der Mangel behoben ist. -/
theorem frage_ktn_gefahr :
    KtnCPG.Betrieb.massnahme ⟨2026, 6, 1⟩ { bewilligt := true, beanstandung := true, gefahr := true, auftragVersaeumt := false } =
      some .auftragUndSperre := by
  decide

/-- **Frage:** Sie machen 2026 auf einem Campingplatz in Kärnten ein offenes Holzfeuer, und zwar nicht an einer dafür ausgestatteten Stelle. Das Feuer ist keine gerichtlich strafbare Tat. Kann das bis zu 2.500 Euro kosten?
    **Antwort:** Ja, das ist in Kärnten die Höchststrafe. Den Betrag im Einzelfall bestimmt die Behörde. -/
theorem frage_ktn_holzfeuer :
    KtnCPG.Strafen.strafbar ⟨2026, 7, 1⟩ false (.holzfeuer false) = some true ∧
      KtnCPG.Strafen.hoechststrafe ⟨2026, 7, 1⟩ = some 2500 := by
  decide

/-- **Frage:** Sie haben in Niederösterreich einen Campingplatz ohne Anzeige errichtet, und an dieser Stelle ist er unzulässig. Muss Ihnen die Behörde zuerst eine Frist für eine nachträgliche Anzeige geben?
    **Antwort:** Nein. In Niederösterreich muss die Behörde dann gleich anordnen, dass Sie den früheren Zustand wiederherstellen. -/
theorem frage_noe_schwarzbau :
    NOeCPG.Strafen.beseitigungZ1 { anzeige := .keine, unzulaessig := .ja, fristVersaeumt := false } = .ja := by
  decide

/-- **Frage:** Ihr Campingplatz in Niederösterreich hat 24 Standplätze, und eines Ihrer Klosette ist behindertengerecht. Reichen zwei Klosette für Männer und eines für Frauen?
    **Antwort:** Offen. In Niederösterreich sind hier drei Klosette vorgeschrieben, je zur Hälfte für Männer und Frauen. Wer bei drei Klosetten das dritte bekommt, sagt das Gesetz nicht. -/
theorem frage_noe_klosette :
    NOeCPG.Ausstattung.trennungGenuegt 24 2 1 0 true = .offen := by
  decide

end AustrianLawLean.Fragen.CampingplatzKtnNoe
