import AustrianLawLean.SaatG.Sortenzulassung
import AustrianLawLean.SaatG.Strafen
import AustrianLawLean.SaatG.Inverkehrbringen
import AustrianLawLean.DuengMG.Zulassung

/-!
# Fragen: Saatgut und Düngemittel

Beispielfragen an die Module `SaatG.Sortenzulassung`, `SaatG.Strafen`, `SaatG.Inverkehrbringen` und `DuengMG.Zulassung`. Die
Antworten gelten im Modell (Fassung am 30. Dezember 2026; Geltungsbeginn je Bestimmung im Abschnitt „Geltungsbeginn“ der
Modulköpfe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SaatgutDuenger

open AustrianLawLean.SaatG.Sortenzulassung AustrianLawLean.SaatG.Strafen AustrianLawLean.SaatG.Inverkehrbringen
  AustrianLawLean.DuengMG.Zulassung
open AustrianLawLean.Grundlagen

/-- **Frage:** Ihre Sortenzulassung in Österreich läuft Ende 2036 ab, Sie stehen als Züchter in der Sortenliste, und Ihr
    Antrag auf Verlängerung kommt erst am 3. Jänner 2035 beim Bundesamt für Ernährungssicherheit an. Ist er rechtzeitig?
    **Antwort:** Das hängt davon ab, wann Sie ihn zur Post gegeben haben: erst am 3. Jänner 2035, dann ist er zu spät, und
    die Zulassung endet mit Ende 2036. Saatgut der Sorte darf dann noch bis 30. Juni 2039 in Verkehr gebracht werden. Haben
    Sie ihn früher aufgegeben oder wissen Sie es nicht mehr, ist es offen; sicher rechtzeitig sind Sie nur, wenn er bis
    Freitag, 29. Dezember 2034, ankommt. Ist ein rechtzeitiger Antrag noch nicht rechtskräftig erledigt, gilt die Zulassung
    bis dahin weiter (§§ 59 und 60 Saatgutgesetz 1997). -/
theorem frage_saatgut_verlaengerung :
    antragAusgang 2036 ⟨2035, 1, 3⟩ (some ⟨2035, 1, 3⟩) = .verspaetet ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ (some ⟨2034, 12, 27⟩) = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ none = .offen ∧
    antragAusgang 2036 ⟨2034, 12, 29⟩ none = .rechtzeitig ∧
    letzteAbgabe .zeitablauf 2036 = some ⟨2039, 6, 30⟩ ∧
    geltungBis ⟨2036, 12, 31⟩ (some .rechtzeitig) = .bisZurErledigung ⟨2036, 12, 31⟩ := by
  decide +kernel

/-- **Frage:** Eine Saatgutsorte wird in Österreich im Jahr 2026 zugelassen. Gilt die Zulassung bis Ende 2036?
    **Antwort:** Ja, wenn sie nicht vorher durch Verzicht oder Aufhebung von Amts wegen endet. Sie gilt bis zum Ende des
    zehnten Kalenderjahres nach der Zulassung. Auf Antrag des eingetragenen Züchters kann sie um höchstens zehn Jahre
    verlängert werden; den Antrag stellen Sie spätestens zwei Jahre vor dem Ablauf (§§ 59 und 60 Saatgutgesetz 1997). -/
theorem frage_saatgut_dauer :
    endeOhneVerlaengerung ⟨2026, 6, 1⟩ = some ⟨2036, 12, 31⟩ ∧ verlaengerungZulaessig 10 = true ∧
    verlaengerungZulaessig 11 = false ∧ antragsfrist 2036 = some ⟨2034, 12, 31⟩ := by
  decide

/-- **Frage:** Sie wurden in Österreich schon einmal bestraft, weil Sie genetisch verändertes Saatgut ohne die
    gentechnikrechtlichen Vorschriften einzuhalten verkauft haben, und tun es wieder. Kann die Geldstrafe mehr als
    21 800 Euro betragen?
    **Antwort:** Nein, nach dem Saatgutgesetz sind es höchstens 21 800 Euro, beim ersten Mal 14 530 Euro. Ist die Tat
    gerichtlich strafbar oder nach einer anderen Vorschrift strenger bedroht, gilt diese. Beschlagnahmtes Saatgut wird für
    verfallen erklärt, außer Sie stellen sicher, dass nach der Freigabe das Gesetz eingehalten wird, oder der Verfall steht
    außer Verhältnis zur Tat. Bestraft werden darf nur, wenn binnen zwei Jahren eine Verfolgungshandlung gegen Sie gesetzt
    wurde (§§ 71 und 72 Saatgutgesetz 1997). -/
theorem frage_saatgut_strafe :
    hoechststrafe ⟨2026, 5, 1⟩ .z1l true = some 21800 ∧ hoechststrafe ⟨2026, 5, 1⟩ .z1l false = some 14530 ∧
    subsidiaritaet .ja .nein = .nein ∧ subsidiaritaet .nein .ja = .nein ∧ verfall true .nein .nein = .ja ∧
    verfall true .ja .nein = .nein ∧ verfall true .nein .ja = .nein ∧
    verfolgungszeitig none { abgeschlossen := ⟨2026, 3, 10⟩ } [] = some false := by
  decide +kernel

/-- **Frage:** Sie beginnen in Österreich am 2. März 2026, geschäftlich Dünger zu verkaufen, und melden das der Behörde erst
    am selben Tag. Droht Ihnen eine Strafe?
    **Antwort:** Das ist offen, weil die Meldung vor der Aufnahme der Tätigkeit erfolgen muss; am Tag davor wäre sie
    rechtzeitig, gar nicht oder zu spät gemeldet drohen bis zu 4 000 Euro. Melden Sie den Betriebsinhaber, Anschrift oder
    Firmensitz sowie Art und Bezeichnung der Produkte; auch Pflanzenerde und Mist zählen dazu. Keine Strafe droht bei
    Pflanzenschutzmitteln, bei Produkten nur für Zierwasserpflanzen, bei nachweislicher Abgabe für wissenschaftliche Forschung oder als
    Rohstoff an Gewerbe und Industrie und ohne geschäftlichen Verkehr (§§ 1, 16 und 19 Düngemittelgesetz 2021). -/
theorem frage_duenger_meldung :
    meldungStrafbar true false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) = .offen ∧
    meldungStrafbar true false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) = .nein ∧
    meldungStrafbar true false ⟨2026, 3, 2⟩ none = .ja ∧
    meldungStrafbar true true ⟨2026, 3, 2⟩ none = .nein ∧
    meldungStrafbar false false ⟨2026, 3, 2⟩ none = .nein ∧
    StrafZiffer.z2.hoechstbetrag = 4000 := by
  decide

/-- **Frage:** Darf die Behörde in Österreich einen Dünger für zwölf Jahre zulassen?
    **Antwort:** Nein, die Zulassung wird für höchstens zehn Jahre erteilt. Steht im Bescheid trotzdem eine längere Frist,
    erlischt die Zulassung spätestens nach zehn Jahren (§ 9 Abs 5 Düngemittelgesetz 2021). -/
theorem frage_duenger_befristung :
    zulassungsEnde ⟨2026, 3, 15⟩ ⟨2038, 3, 15⟩ = .spaetestensNachZehnJahren ⟨2036, 3, 15⟩ ∧
    zulassungsEnde ⟨2026, 3, 15⟩ ⟨2036, 3, 15⟩ = .endet ⟨2036, 3, 15⟩ := by
  decide

/-- **Frage:** Sie verschenken oder tauschen in Österreich privat Saatgut aus Ihrem Garten. Gelten dafür die Regeln des
    Saatgutgesetzes für das Inverkehrbringen?
    **Antwort:** Nein, wenn Sie das nicht geschäftlich tun, ist es kein Inverkehrbringen. Gibt ein Verein oder eine
    Genossenschaft Saatgut an die eigenen Mitglieder ab, zählt das dagegen als Inverkehrbringen. Ausgenommen ist eine
    Abgabe für nachweisliche Züchtung, Forschung oder Ausstellung sowie der Austausch zum Schutz pflanzengenetischer
    Ressourcen zwischen Landwirten und Saatgutanwendern; für nicht zugelassene Sorten legt eine Verordnung die Bedingungen
    fest. Verlangen Sie Geld, ist es offen, ob schon ein privater Verkauf zählt;
    andere Regeln, etwa zum Sortenschutz, können dennoch gelten (§ 2 Abs 2 und 3 Saatgutgesetz 1997). -/
theorem frage_saatgut_tausch :
    inverkehrbringen ⟨2026, 5, 1⟩ .schenkenOderTauschen .nein false false = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .anMitglieder .nein false false = .ja ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .anMitglieder .nein false true = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .anMitglieder .nein true false = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .verkauf .nein false false = .offen := by
  decide

end AustrianLawLean.Fragen.SaatgutDuenger
