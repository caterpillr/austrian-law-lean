import AustrianLawLean.WrLAOG.Geschaeftsfuehrung

/-!
# Fragen: Wiener Landarbeitsrecht-Organisationsgesetz (Organe in Wien)

Beispielfragen an `WrLAOG/Geschaeftsfuehrung.lean`. Die Antworten gelten im Modell (Dateikopf des Moduls, Fassung vom 31. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrLandarbeitsOrganisation

open AustrianLawLean.Grundlagen
open AustrianLawLean.WrLAOG.Geschaeftsfuehrung

/-- **Frage:** Sie vertreten in Wien die Land- und Forstwirtschaft in der Gleichbehandlungskommission, und zur Sitzung kommen nur sechs der elf
Mitglieder. Kann die Kommission trotzdem beschließen?
    **Antwort:** Ja, denn mehr als die Hälfte genügt, fünf wären zu wenig (§ 16 Abs 3 Wr. LAOG). -/
theorem frage_wrlaog_gleichbehandlung_sechs :
    gleichbehandlungBeschlussfaehig ⟨2026, 12, 31⟩ 6 = .ja ∧ gleichbehandlungBeschlussfaehig ⟨2026, 12, 31⟩ 5 = .nein := by
  decide

/-- **Frage:** Ihr Betrieb streitet in Wien vor der land- und forstwirtschaftlichen Schlichtungsstelle. Die Verhandlung wurde schon einmal vertagt,
weil ein Beisitzer der Gegenseite unentschuldigt fehlte, und jetzt fehlt er wieder unentschuldigt. Kann trotzdem entschieden werden?
    **Antwort:** Ja, wenn der Vorsitz und mindestens ein Beisitzer da sind (§ 9 Abs 1 Wr. LAOG). -/
theorem frage_wrlaog_schlichtung_fernbleiben :
    schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 1 true = .ja ∧ schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 1 false = .nein := by
  decide

/-- **Frage:** Die Wiener Landesregierung hat Ihren Verband am 2. März 2026 aufgefordert, Mitglieder für die Obereinigungskommission vorzuschlagen.
Reicht der Vorschlag am 4. Mai 2026 noch?
    **Antwort:** Ja, denn die zwei Monate enden an einem Samstag und damit erst am Montag, 4. Mai; am 5. Mai wäre es zu spät, und die
    Landesregierung entscheidet dann selbständig (§ 3 Abs 3 Wr. LAOG). -/
theorem frage_wrlaog_vorschlag_frist :
    vorschlagRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .ja ∧ vorschlagRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide

/-- **Frage:** In der Wiener Obereinigungskommission für die Land- und Forstwirtschaft haben sich einige enthalten;
von den abgegebenen Stimmen, auch der zuletzt abgegebenen des Vorsitzes, sind drei dafür und drei dagegen. Ist Ihr Antrag angenommen?
    **Antwort:** Nein, ohne einfache Mehrheit kommt kein Beschluss zustande (§ 4 Abs 2 Wr. LAOG). -/
theorem frage_wrlaog_gleichstand :
    mehrheitObereinigung ⟨2026, 12, 31⟩ 3 3 = .nein ∧ mehrheitObereinigung ⟨2026, 12, 31⟩ 4 3 = .ja := by
  decide

end AustrianLawLean.Fragen.WrLandarbeitsOrganisation
