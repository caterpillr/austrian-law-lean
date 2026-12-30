import AustrianLawLean.SaatG.Sortenzulassung
import AustrianLawLean.SaatG.Strafen
import AustrianLawLean.DuengMG.Zulassung

/-!
# Fragen: Saatgut und Düngemittel

Beispielfragen an die Module `SaatG.Sortenzulassung`, `SaatG.Strafen` und `DuengMG.Zulassung`. Die Antworten gelten
im Modell (Fassung am 30. Dezember 2026; Geltungsbeginn je Bestimmung im Abschnitt „Geltungsbeginn“ der Modulköpfe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SaatgutDuenger

open AustrianLawLean.SaatG.Sortenzulassung AustrianLawLean.SaatG.Strafen AustrianLawLean.DuengMG.Zulassung
open AustrianLawLean.Grundlagen

/-- **Frage:** Ihre Sortenzulassung läuft in Österreich Ende 2036 ab und Ihr Antrag auf Verlängerung kommt erst am
    3. Jänner 2035 bei der Behörde an. Ist er rechtzeitig?
    **Antwort:** Nein. Er muss spätestens zwei Jahre vor dem Ablauf eingebracht sein; bis Freitag, 29. Dezember 2034, sind
    Sie sicher rechtzeitig. Ob danach noch der 2. Jänner 2035 genügt, ist offen, und ob das Aufgabedatum bei der Post
    zählt, wurde nicht geprüft (§ 60 Abs 3 Saatgutgesetz 1997). -/
theorem frage_saatgut_verlaengerung :
    antragAusgang 2036 ⟨2034, 12, 29⟩ = .rechtzeitig ∧
    antragAusgang 2036 ⟨2034, 12, 31⟩ = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 2⟩ = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ = .verspaetet := by
  decide

/-- **Frage:** Eine Saatgutsorte wird in Österreich im Jahr 2026 zugelassen. Gilt die Zulassung bis Ende 2036?
    **Antwort:** Ja, wenn sie nicht vorzeitig beendet wird. Sie gilt bis zum Ende des zehnten Kalenderjahres nach der
    Zulassung und kann verlängert werden (§ 59 Abs 1 Saatgutgesetz 1997). -/
theorem frage_saatgut_dauer :
    endeOhneVerlaengerung 2026 = some ⟨2036, 12, 31⟩ := by
  decide

/-- **Frage:** Sie wurden in Österreich schon einmal bestraft, weil Sie genetisch verändertes Saatgut verkauft haben, und
    tun es wieder. Kann die Geldstrafe mehr als 21 800 Euro betragen?
    **Antwort:** Nein, nach dem Saatgutgesetz sind es höchstens 21 800 Euro, beim ersten Mal 14 530 Euro. Ist die Tat
    gerichtlich strafbar oder nach einer anderen Vorschrift strenger bedroht, gilt diese (§ 71 Abs 1 Saatgutgesetz 1997). -/
theorem frage_saatgut_strafe :
    hoechststrafe ⟨2026, 5, 1⟩ .z1l true = some 21800 ∧ hoechststrafe ⟨2026, 5, 1⟩ .z1l false = some 14530 ∧
    subsidiaritaet .ja .nein = .nein ∧ subsidiaritaet .nein .ja = .nein := by
  decide

/-- **Frage:** Sie beginnen in Österreich am 2. März 2026, Dünger zu verkaufen, und melden das der Behörde erst am selben
    Tag. Droht Ihnen eine Strafe?
    **Antwort:** Das ist offen. Die Meldung muss vor der Aufnahme der Tätigkeit erfolgen; am Tag davor wäre sie
    rechtzeitig. Wer gar nicht meldet, dem drohen bis zu 4 000 Euro. Ausgenommen sind etwa Produkte nur für
    Zierwasserpflanzen (§§ 1 Abs 5, 16 und 19 Düngemittelgesetz 2021). -/
theorem frage_duenger_meldung :
    meldungStrafbar false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) = .offen ∧
    meldungStrafbar false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) = .nein ∧
    meldungStrafbar false ⟨2026, 3, 2⟩ none = .ja ∧
    meldungStrafbar true ⟨2026, 3, 2⟩ none = .nein ∧
    StrafZiffer.z2.hoechstbetrag = 4000 := by
  decide

/-- **Frage:** Darf die Behörde in Österreich einen Dünger für zwölf Jahre zulassen?
    **Antwort:** Nein, die Zulassung wird für höchstens zehn Jahre erteilt (§ 9 Abs 5 Düngemittelgesetz 2021). -/
theorem frage_duenger_befristung :
    zulassungsEnde ⟨2026, 3, 15⟩ 12 = .unzulaessig ∧ zulassungsEnde ⟨2026, 3, 15⟩ 10 = .endet ⟨2036, 3, 15⟩ := by
  decide

end AustrianLawLean.Fragen.SaatgutDuenger
