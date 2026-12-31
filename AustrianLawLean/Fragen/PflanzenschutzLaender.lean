import AustrianLawLean.SbgPSMG.Strafen
import AustrianLawLean.SbgPSMG.Verwendung
import AustrianLawLean.StmkPSMG.Strafen
import AustrianLawLean.StmkPSMG.Ausbildung
import AustrianLawLean.WrPSMG.Strafen
import AustrianLawLean.WrPSMG.Verwendung

/-!
# Fragen: Pflanzenschutzmittel in Salzburg, der Steiermark und Wien

Beispielfragen an die Module zum Salzburger Pflanzenschutzmittelgesetz 2014 (Gesetzesnummer 20000878), zum Steiermärkischen
Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer 20000061) und zum Wiener Pflanzenschutzmittelgesetz (Gesetzesnummer 20000418),
jeweils in der Fassung, die das Modell nennt. Die Antworten gelten im Modell mit seinen Annahmen (Wiederholungsfall als Eingabe,
Besitz der Bescheinigung als Eingabe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflanzenschutzLaender

/-- **Frage:** Darf ich in Wien in meinem Garten ein Pflanzenschutzmittel verwenden, das nur für Berufsverwender zugelassen ist?
    **Antwort:** Nein, wenn Sie keine Ausbildungsbescheinigung haben. Wer nicht beruflich verwendet, darf nur Mittel verwenden, deren Zulassung das für Nichtberufliche vorsieht
    (§ 4 Abs 1). Auch mit Bescheinigung dürfen Sie im Garten, der weder Landwirtschaft noch Wald ist, nur Grundstoffe, Mittel mit geringem Risiko oder für die biologische Produktion
    geeignete Mittel verwenden, außer eine Ausnahme des § 6a Abs 3 trifft zu (§ 6a Abs 2). -/
theorem frage_wien_garten_nur_beruflich :
    AustrianLawLean.WrPSMG.Verwendung.personSteht ⟨false, false, false⟩ = .nein ∧
    AustrianLawLean.WrPSMG.Verwendung.personSteht ⟨false, false, true⟩ = .ja ∧
    AustrianLawLean.WrPSMG.Verwendung.flaecheZulaessig
      (⟨.sonstige, false, false, none, false⟩ : AustrianLawLean.WrPSMG.Verwendung.Fall) = .nein := ⟨rfl, rfl, rfl⟩

/-- **Frage:** Darf ich in Wien auf einer Fläche, die weder landwirtschaftlich noch Wald ist, ein chemisch-synthetisches
    Pflanzenschutzmittel verwenden?
    **Antwort:** Nein, außer eine Ausnahme nach § 6a Abs 3 trifft zu, etwa eine behördliche Anordnung oder eine Forschungsfläche.
    Mittel mit geringem Risiko oder für die biologische Produktion sind erlaubt (§ 6a Abs 2). -/
theorem frage_wien_stadt_chemisch :
    AustrianLawLean.WrPSMG.Verwendung.flaecheZulaessig
      (⟨.sonstige, false, false, none, false⟩ : AustrianLawLean.WrPSMG.Verwendung.Fall) = .nein := rfl

/-- **Frage:** Wie hoch kann in Wien die Strafe sein, wenn ich keinen gültigen Lichtbildausweis bei mir habe?
    **Antwort:** Nach dem Wortlaut bis zu 1.000 Euro; ob die Strafe trotz eines falschen Verweises greift, ist offen. Mitführen
    müssen Sie den Ausweis nur, wenn Sie beruflich verwenden und eine gleichwertige Bescheinigung ohne Lichtbild haben (§ 4 Abs 4).
    Die Strafbestimmung nennt aber § 4 Abs 3 (§ 11 Abs 1 Z 2 lit d). Nehmen Sie den Ausweis jedenfalls mit. -/
theorem frage_wien_lichtbild_strafe :
    AustrianLawLean.WrPSMG.Strafen.hoechstbetrag .lichtbild1000 = 100000 ∧
    AustrianLawLean.WrPSMG.Strafen.verweisTrifft .lichtbild1000 = .offen := ⟨rfl, rfl⟩

/-- **Frage:** Darf ich in Salzburg mit 13 Jahren Pflanzenschutzmittel verwenden, auch wenn ich eine Ausbildungsbescheinigung hätte?
    **Antwort:** Nein. Personen vor Vollendung des 14. Lebensjahres dürfen Pflanzenschutzmittel nicht verwenden (§ 6 Abs 1). -/
theorem frage_salzburg_unter_vierzehn :
    AustrianLawLean.SbgPSMG.Verwendung.verwendungSteht
      (⟨13, false, false, true, false, false, false⟩ : AustrianLawLean.SbgPSMG.Verwendung.Person) = .nein := rfl

/-- **Frage:** Wie hoch kann in Salzburg die Geldstrafe für Verstöße gegen das Pflanzenschutzmittelgesetz am 30. Dezember 2026 sein?
    **Antwort:** Bis zu 10.000 Euro für jeden Punkt des § 26 Abs 1. Der Betrag ist nicht neu, er galt auch schon vor dem
    1. Jänner 2026. -/
theorem frage_salzburg_strafe :
    AustrianLawLean.SbgPSMG.Strafen.hoechstbetragAm ⟨2026, 12, 30⟩ = some 1000000 := by decide

/-- **Frage:** Darf ich in der Steiermark als Privatperson im Garten ein Pflanzenschutzmittel verwenden, das nur für berufliche
    Verwender zugelassen ist?
    **Antwort:** Nein, wenn Sie keine Ausbildungsbescheinigung haben. Die Verwendung ist nur für berufliche Verwender erlaubt, und das Mittel ist für den Haus- und Kleingarten nicht
    zugelassen (§ 3 Abs 1 und § 2 Z 15). Ausnahmen gibt es im Rahmen einer Ausbildung unter Anleitung und Aufsicht und bei
    einfachen Hilfstätigkeiten unter Anleitung, etwa beim Auslegen von Mäuseködern (§ 3 Abs 1 Z 2 und 3). -/
theorem frage_stmk_garten_beruflich :
    AustrianLawLean.StmkPSMG.Ausbildung.erlaubt
      (⟨false, false, none, false, false, .offen, false, false⟩ : AustrianLawLean.StmkPSMG.Ausbildung.Verwendung) = .nein := rfl

/-- **Frage:** Wie hoch kann in der Steiermark die Strafe sein, wenn ich beruflich Pflanzenschutzmittel verwende, ohne eine
    Ausbildungsbescheinigung zu besitzen?
    **Antwort:** Bis zu 3.500 Euro, im Wiederholungsfall bis zu 7.000 Euro (§ 20 Abs 1 Z 2 und Schlussteil). Das steht in der seit dem
    26. Februar 2020 geltenden Fassung; die Beträge selbst sind nicht neu. -/
theorem frage_stmk_strafe_ausbildung :
    AustrianLawLean.StmkPSMG.Strafen.hoechstbetrag .z2 false = 350000 ∧
      AustrianLawLean.StmkPSMG.Strafen.hoechstbetrag .z2 true = 700000 :=
  ⟨rfl, rfl⟩

end AustrianLawLean.Fragen.PflanzenschutzLaender
