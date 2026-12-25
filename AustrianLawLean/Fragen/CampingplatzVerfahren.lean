import AustrianLawLean.TirCampG.Verfahren
import AustrianLawLean.TirCampG.Strafen
import AustrianLawLean.VbgCampG.Verfahren
import AustrianLawLean.VbgCampG.Strafen
import AustrianLawLean.SbgCampG.Verfahren
import AustrianLawLean.SbgCampG.Strafen

/-!
# Fragen: Verfahren, Betrieb und Strafen auf Campingplätzen in Tirol, Vorarlberg und Salzburg

Beispielfragen an die Module `TirCampG`, `VbgCampG` und `SbgCampG`. Die Antworten gelten im Modell (siehe Dateikopf der Module) und zum Stand 25. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.CampingplatzVerfahren

/-! ## Tirol -/

open AustrianLawLean.TirCampG.Verfahren in
/-- **Frage:** Sie haben am 2. März 2026 in Tirol vollständig angezeigt, dass Sie Ihren Campingplatz wesentlich ändern, und nichts gehört. Dürfen Sie am 3. Juli bauen?
    **Antwort:** Ja. Die Behörde hat vier Monate Zeit, hier bis 2. Juli. Meldet sie sich bis dahin nicht, dürfen Sie das Vorhaben ausführen. Am 2. Juli dürfen Sie noch nicht beginnen. -/
theorem frage_tirol_schweigen_camp :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ .keine ⟨2026, 3, 2⟩ false false = .erlaubt ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ .keine ⟨2026, 3, 2⟩ false false = .verboten := by decide +kernel

open AustrianLawLean.TirCampG.Strafen in
/-- **Frage:** Sie haben in Tirol ein Mobilheim ohne Anzeige aufgestellt, am Campingplatz hat sich sonst nichts wesentlich geändert. Droht Ihnen dafür eine Geldstrafe, und können Sie es einfach stehen lassen?
    **Antwort:** Nein, eine Geldstrafe droht nach der Rechtsprechung nicht. Stehen lassen können Sie es aber nicht einfach: Die Behörde muss Ihnen die Fortsetzung und einen Betrieb untersagen. Zeigen Sie das Mobilheim nicht binnen eines Monats nach der Untersagung nachträglich an, muss sie Ihnen die Wiederherstellung des früheren Zustands auftragen. Das gilt auch, wenn sie Ihre nachträgliche Anzeige untersagt. -/
theorem frage_tirol_mobilheim_ohne_anzeige :
    strafrahmen ⟨2026, 6, 1⟩ (.mobilheimOhneAnzeige false) = .keinTatbestand ∧
      TirCampG.Verfahren.ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ none false = .fortsetzungUntersagen ∧
      TirCampG.Verfahren.ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ none false = .wiederherstellen ∧
      TirCampG.Verfahren.ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ (some ⟨2026, 3, 3⟩) true = .wiederherstellen := by decide +kernel

open AustrianLawLean.TirCampG.Verfahren in
/-- **Frage:** Sie wollen Ihren Campingplatz in Tirol für 13 Monate zusperren und dann wieder aufmachen. Müssen Sie das der Behörde sagen?
    **Antwort:** Ja. Eine Unterbrechung von mehr als einem Jahr müssen Sie unverzüglich schriftlich anzeigen. Bei genau zwölf Monaten müssen Sie das nicht. -/
theorem frage_tirol_unterbrechung :
    anzeigepflichtig (.unterbrechung 13) = true ∧ anzeigepflichtig (.unterbrechung 12) = false := by decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgCampG.Verfahren in
/-- **Frage:** Darf Ihr Wohnwagen auf einem normalen Standplatz in Vorarlberg zwölf Wochen stehen?
    **Antwort:** Nein, so lange geht das nur auf einem Dauerstandplatz. Acht Wochen, also 56 Tage, darf er auf jedem Standplatz stehen. Kurze Unterbrechungen ändern am Ablauf dieser Frist nichts. -/
theorem frage_vbg_acht_wochen :
    aufstelldauerZulaessig ⟨2026, 12, 25⟩ 84 false = some false ∧ aufstelldauerZulaessig ⟨2026, 12, 25⟩ 84 true = some true ∧
      aufstelldauerZulaessig ⟨2026, 12, 25⟩ 56 false = some true := by decide

open AustrianLawLean.VbgCampG.Verfahren in
/-- **Frage:** Dürfen Sie in Vorarlberg neben Ihren Wohnwagen einen festen Anbau bauen, der nicht beim Eingang steht?
    **Antwort:** Ja, grundsätzlich seit 11. Juli 2026, wenn er demontierbar ist und keine Fundamente hat. Kleine Punktfundamente sind erlaubt, eine Betonplatte nicht. Vor dem 11. Juli 2026 ging ein Anbau nur im Eingangsbereich. -/
theorem frage_vbg_anbau :
    bauteilZulaessig ⟨2026, 12, 25⟩ (.anbau false musterBauweise) = some .ja ∧
      bauteilZulaessig ⟨2026, 7, 10⟩ (.anbau false musterBauweise) = some .nein ∧
      bauteilZulaessig ⟨2026, 12, 25⟩ (.anbau false { musterBauweise with fundamente := true }) = some .nein ∧
      bauteilZulaessig ⟨2026, 12, 25⟩ (.anbau false { musterBauweise with fundamente := true, nurKleinePunktfundamente := .ja }) = some .ja := by decide

open AustrianLawLean.VbgCampG.Strafen in
/-- **Frage:** Sie stellen in Vorarlberg trotz Untersagung des Bürgermeisters ein Zelt außerhalb eines Campingplatzes auf. Müssen Sie mit bis zu 700 Euro Strafe rechnen, und läuft die Tat weiter, solange das Zelt steht?
    **Antwort:** Ja, beides. Die Höchststrafe beträgt 700 Euro. Die Tat ist ein Dauerdelikt, sie dauert also an, solange das Zelt steht. -/
theorem frage_vbg_zelt :
    hoechststrafe ⟨2026, 12, 25⟩ .g = some 700 ∧ dauerdelikt ⟨2026, 12, 25⟩ .g = some true := by decide

/-! ## Salzburg -/

open AustrianLawLean.SbgCampG.Verfahren in
/-- **Frage:** Sie betreiben seit Jahren einen kostenlosen Zeltplatz in Salzburg, der seit 1. August 2026 als Campingplatz bewilligungspflichtig ist. Dürfen Sie ihn 2027 weiter betreiben, wenn Sie am 1. Dezember 2026 um die Bewilligung angesucht haben?
    **Antwort:** Ja, vorläufig, bis über das Ansuchen rechtskräftig entschieden ist. Wer erst am 2. Dezember einbringt oder aufgibt, ist zu spät. -/
theorem frage_sbg_uebergang :
    vorlaeufigZulaessig true ⟨2027, 6, 1⟩ (some ⟨2026, 12, 1⟩) none = some .ja ∧
      vorlaeufigZulaessig true ⟨2027, 6, 1⟩ (some ⟨2026, 12, 2⟩) none = some .nein := by decide +kernel

open AustrianLawLean.SbgCampG.Verfahren in
/-- **Frage:** Ihr Campingplatz in Salzburg war vier Jahre geschlossen. Ist Ihr Betriebsrecht deshalb schon erloschen?
    **Antwort:** Nein, nicht von selbst. Erloschen ist es erst, wenn die Behörde mit Bescheid feststellt, dass Sie mehr als drei Jahre nicht betrieben haben. Diese drei Jahre können auf Ihr Ansuchen einmal um zwei Jahre verlängert werden. -/
theorem frage_sbg_erloschen :
    betriebsrechtErloschen (.nichtAusgeuebt 48 false false) = .nein ∧ betriebsrechtErloschen (.nichtAusgeuebt 48 true false) = .ja ∧
      betriebsrechtErloschen (.nichtAusgeuebt 48 true true) = .nein := by decide

open AustrianLawLean.SbgCampG.Strafen in
/-- **Frage:** Können Sie in Salzburg bestraft werden, wenn auf Ihrem Campingplatz für die Gäste niemand als Verantwortlicher erreichbar ist?
    **Antwort:** Offen. Nach dem Wortlaut wird nämlich bestraft, dass jemand erreichbar ist; gemeint ist offensichtlich das Gegenteil. Ob die allgemeine Strafe für verletzte Pflichten greift, ist nicht entschieden. Die Pflicht, erreichbar zu sein, besteht in jedem Fall. -/
theorem frage_sbg_verantwortlicher :
    ergebnis ⟨2026, 12, 25⟩ .verantwortlicherUnerreichbar = some .offen := by decide

end AustrianLawLean.Fragen.CampingplatzVerfahren
