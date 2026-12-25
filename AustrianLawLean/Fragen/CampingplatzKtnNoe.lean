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

/-- **Frage:** Wir wollen am 1. Juni 2026 mit der Errichtung eines Campingplatzes in Niederösterreich beginnen und zeigen das am
    17. April 2026 an. Reicht das?
    **Antwort:** Ja, die Frist ist gewahrt (Plan, Beschreibung und weitere Bewilligungen sind damit nicht geprüft). Seit 1. Jänner 2026 sind es mindestens sechs Wochen (§ 3 Abs 1); bis Ende 2025 waren es acht, dann wäre derselbe
    Abstand zu knapp gewesen. -/
theorem frage_noe_anzeige :
    NOeCPG.Verfahren.anzeigeRechtzeitig ⟨2026, 4, 17⟩ ⟨2026, 6, 1⟩ = .ja ∧
      NOeCPG.Verfahren.anzeigeRechtzeitig ⟨2025, 4, 17⟩ ⟨2025, 6, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Unser Platz in Niederösterreich ist fertig und die Fertigstellung angezeigt. Dürfen wir schon Gäste aufnehmen, bevor die
    Behörde ihre Feststellung getroffen hat?
    **Antwort:** Nein. Wer vor der Feststellung nach § 4 betreibt, begeht eine Verwaltungsübertretung (§ 11 Abs 1 Z 2). -/
theorem frage_noe_betrieb :
    NOeCPG.Verfahren.betriebStrafbar { abgeschlossen := true, angezeigt := true, festgestellt := false } false = .ja := by
  decide

/-- **Frage:** Unsere Bewilligung in Kärnten ist seit 4. März 2025 rechtskräftig. Der Platz ist fertig und entspricht Gesetz und
    Bewilligung, angezeigt haben wir die Fertigstellung noch nicht. Dürfen wir am 1. Juli 2026 aufsperren?
    **Antwort:** Ja, die Bewilligung wirkt noch, und der Betrieb kann mit der Fertigstellung aufgenommen werden (§ 11 Abs 1). Die
    Anzeige ist aber unverzüglich zu erstatten, sonst droht eine Strafe (§ 15 Abs 1 lit d), und ohne sie erlischt die Wirkung der
    Bewilligung nach zwei Jahren (§ 10 Abs 1). -/
theorem frage_ktn_aufsperren :
    KtnCPG.Verfahren.betriebAufnehmbar ⟨2026, 7, 1⟩ true .ja (KtnCPG.Verfahren.anzeigeInFrist ⟨2025, 3, 4⟩ ⟨2026, 7, 1⟩ 0) = .ja ∧
      KtnCPG.Strafen.strafbar ⟨2026, 7, 1⟩ .fertigstellungNichtAngezeigt = some true := by
  decide +kernel

/-- **Frage:** Unsere Bewilligung in Kärnten wurde schon zweimal verlängert. Geht eine dritte Verlängerung?
    **Antwort:** Nein, höchstens zwei Verlängerungen um je zwei Jahre (§ 10 Abs 2). -/
theorem frage_ktn_dritte_verlaengerung :
    KtnCPG.Verfahren.verlaengerungsAnspruch ⟨2026, 3, 1⟩ 2 true .nein .ja = .nein := by
  decide

/-- **Frage:** Ein Stellplatz für Wohnmobile in Kärnten mit Stromanschluss ist für zwölf Personen gedacht. Müssen wir ihn anzeigen?
    **Antwort:** Ja, wenn die Fahrzeuge dort in der Regel nur kurz stehen und die Stellflächen räumlich zusammenhängen: mehr als zehn
    Personen und andere Leistungen neben der Stellfläche (§ 1 Abs 5 und 6). Angenommen ist, dass der Stromanschluss als andere infrastrukturelle Leistung genügt; das sagt der
    Text nicht ausdrücklich. -/
theorem frage_ktn_abstellplatz :
    KtnCPG.Betrieb.anzeigepflichtig ⟨2026, 7, 1⟩ KtnCPG.Betrieb.musterFlaeche = some true := by
  decide

/-- **Frage:** Unser Campingplatz in Kärnten wurde 2021 überprüft. Muss die Behörde schon nach drei Jahren wiederkommen?
    **Antwort:** Nein, seit 1. August 2020 genügt eine Überprüfung mindestens alle fünf Jahre, hier spätestens 2026 (§ 14 Abs 1). -/
theorem frage_ktn_pruefung :
    KtnCPG.Betrieb.pruefIntervall 2021 = some (.bis 2026) := by
  decide

/-- **Frage:** Bei der Überprüfung in Kärnten wird ein Mangel gefunden, der die Gäste gefährden kann. Darf der bewilligte Platz bis
    zur Behebung offen bleiben?
    **Antwort:** Nein, die Behörde hat ihn bis zur Behebung zu sperren (§ 14 Abs 2). -/
theorem frage_ktn_gefahr :
    KtnCPG.Betrieb.massnahme { bewilligt := true, beanstandung := true, gefahr := true, auftragVersaeumt := false } =
      .auftragUndSperre := by
  decide

/-- **Frage:** Wir haben 2026 auf einem Campingplatz in Kärnten außerhalb der dafür ausgestatteten Anlagen ein offenes Holzfeuer.
    Kann das bis zu 2.500 Euro kosten?
    **Antwort:** Ja (§ 15 Abs 1 lit g); wie hoch die Strafe im Einzelfall ist, bestimmt die Behörde. -/
theorem frage_ktn_holzfeuer :
    KtnCPG.Strafen.strafbar ⟨2026, 7, 1⟩ (.holzfeuer false) = some true ∧
      KtnCPG.Strafen.hoechststrafe ⟨2026, 7, 1⟩ = some 2500 := by
  decide

/-- **Frage:** Ein Platz in Niederösterreich wurde ohne Anzeige errichtet und ist dort unzulässig. Muss die Behörde ihm erst eine
    Frist für eine nachträgliche Anzeige setzen?
    **Antwort:** Nein, bei einem unzulässigen Platz ist die Herstellung des früheren Zustandes anzuordnen (§ 10 Abs 3 Z 1 lit a). -/
theorem frage_noe_schwarzbau :
    NOeCPG.Strafen.beseitigungZ1 { ohneAnzeige := true, unzulaessig := .ja, fristVersaeumt := false } = .ja := by
  decide

/-- **Frage:** Unser Platz in Niederösterreich hat 24 Standplätze. Reichen zwei Klosette für Männer und eines für Frauen, eines davon
    behindertengerecht?
    **Antwort:** Offen. Verlangt sind drei Klosette, je zur Hälfte getrennt (§ 6 Abs 2 und 3); bei einer ungeraden Zahl sagt das Gesetz
    nicht, wer das dritte bekommt. -/
theorem frage_noe_klosette :
    NOeCPG.Ausstattung.trennungGenuegt 24 2 1 0 true = .offen := by
  decide

end AustrianLawLean.Fragen.CampingplatzKtnNoe
