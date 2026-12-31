import AustrianLawLean.WrLAOG.Geschaeftsfuehrung

/-!
# Fragen: Wiener Landarbeitsrecht-Organisationsgesetz (Organe in Wien)

Beispielfragen an `WrLAOG/Geschaeftsfuehrung.lean`. Die Antworten gelten im Modell (Dateikopf des Moduls, Fassung vom 31. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrLandarbeitsOrganisation

open AustrianLawLean.Grundlagen
open AustrianLawLean.WrLAOG.Geschaeftsfuehrung

/-- **Frage:** Ihr Betrieb streitet in Wien vor der land- und forstwirtschaftlichen Schlichtungsstelle. Die Verhandlung wurde schon einmal vertagt,
weil ein Beisitzer der Gegenseite unentschuldigt fehlte, und jetzt fehlt er wieder unentschuldigt. Kann trotzdem entschieden werden?
    **Antwort:** Ja, wenn der Vorsitz und mindestens ein Beisitzer da sind (§ 9 Abs 1 Wr. LAOG). -/
theorem frage_wrlaog_schlichtung_fernbleiben :
    schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 1 true = .ja ∧ schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 1 false = .nein := by
  decide

/-- **Frage:** Ihr Betrieb hat in Wien am 2. März 2026 die land- und forstwirtschaftliche Schlichtungsstelle beantragt und benennt
seine Beisitzer erst am 17. März. Ist das zu spät?
    **Antwort:** Ja. Sie hatten dafür zwei Wochen ab Antragstellung, also bis 16. März. Danach bestellt die oder der Vorsitzende der
Obereinigungskommission Ihre Beisitzer aus der Liste Ihrer Gruppe (§ 7 Abs 3 Wr. LAOG). -/
theorem frage_wrlaog_beisitzer_zu_spaet :
    nominierungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ nominierungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein := by
  decide

/-- **Frage:** In der Wiener Obereinigungskommission für die Land- und Forstwirtschaft haben sich einige enthalten;
von den abgegebenen Stimmen, auch der zuletzt abgegebenen des Vorsitzes, sind drei dafür und drei dagegen. Ist Ihr Antrag angenommen?
    **Antwort:** Nein, ohne einfache Mehrheit kommt kein Beschluss zustande (§ 4 Abs 2 Wr. LAOG). -/
theorem frage_wrlaog_gleichstand :
    mehrheitObereinigung ⟨2026, 12, 31⟩ 3 3 = .nein ∧ mehrheitObereinigung ⟨2026, 12, 31⟩ 4 3 = .ja := by
  decide

end AustrianLawLean.Fragen.WrLandarbeitsOrganisation
