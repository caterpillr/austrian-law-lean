import AustrianLawLean.WrPSMG.Bescheinigung
import AustrianLawLean.WrPSMG.Aufzeichnungen
import AustrianLawLean.WrPSMG.Massnahmen
import AustrianLawLean.SbgPSMG.Bescheinigung
import AustrianLawLean.SbgPSMG.Aufzeichnungen
import AustrianLawLean.SbgPSMG.Strafen

/-!
# Fragen: Pflanzenschutzmittel in Wien und Salzburg (Ausbildungsbescheinigung, Aufzeichnungen, Beschlagnahme)

Beispielfragen zum Wiener Pflanzenschutzmittelgesetz (Gesetzesnummer 20000418) und zum Salzburger Pflanzenschutzmittelgesetz 2014
(Gesetzesnummer 20000878) in den Fassungen, die die Module nennen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflanzenschutzBescheinigung

open AustrianLawLean
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ihre Wiener Ausbildungsbescheinigung läuft am 30. Juni 2027 ab. Sie haben keinen Weiterbildungskurs besucht. Wird
    sie verlängert?
    **Antwort:** Nein. Verlängert wird nur, wenn Sie innerhalb der letzten zwei Jahre vor dem Ablauf erfolgreich einen
    Weiterbildungskurs absolviert haben. Besuchen Sie den Kurs rechtzeitig und stellen Sie den Antrag vor dem Ablauf (§ 9e Abs 5
    Wr. Pflanzenschutzmittelgesetz). -/
theorem frage_wien_psm_verlaengerung_ohne_kurs :
    ({ WrPSMG.Bescheinigung.musterVerlaengerung with kurs := none } : WrPSMG.Bescheinigung.Verlaengerung).ergebnis
      = some .nein := by decide +kernel

/-- **Frage:** Sie spritzen beruflich in Wien mit der Bescheinigung eines anderen Bundeslandes, die kein Lichtbild hat. Genügt es,
    nur diese Bescheinigung mitzuhaben?
    **Antwort:** Nein. Sie brauchen dazu einen gültigen amtlichen Lichtbildausweis und müssen beides auf Verlangen vorweisen. Dafür
    droht nach dem Gesetz eine Geldstrafe bis 1 000 Euro; ob sie trotz eines falschen Absatzverweises greift, ist offen (§ 4 Abs 4
    und § 11 Abs 1 Z 2 Wr. Pflanzenschutzmittelgesetz). -/
theorem frage_wien_psm_ohne_lichtbild :
    (⟨true, true, false⟩ : WrPSMG.Bescheinigung.Mitfuehren).verstoesse = [.lichtbild1000] ∧
    WrPSMG.Strafen.hoechstbetrag .lichtbild1000 = 100000 ∧ WrPSMG.Strafen.verweisTrifft .lichtbild1000 = .offen := by decide

/-- **Frage:** Sie haben Ihre Ausbildung vor mehr als sechs Jahren abgeschlossen und seither durchgehend im Fach gearbeitet.
    Bekommen Sie in Wien erstmals eine Ausbildungsbescheinigung?
    **Antwort:** Das ist offen. Die Behörde kann sie dann ausstellen, sie muss Ihre durchgehende einschlägige Tätigkeit seit dem
    Abschluss bewerten; außerdem müssen Sie verlässlich sein. Legen Sie dazu Nachweise vor (§ 9e Abs 2 lit b Wr. Pflanzenschutzmittelgesetz). -/
theorem frage_wien_psm_alte_ausbildung :
    ({ WrPSMG.Bescheinigung.musterErstantrag with antragstag := ⟨2027, 6, 1⟩, durchgehendTaetig := .ja } :
      WrPSMG.Bescheinigung.Erstantrag).stattgeben = some .offen := by decide +kernel

/-- **Frage:** Sie haben in Wien im Jahr 2028 gespritzt und auf Papier mitgeschrieben. Reicht es, wenn Sie das am 31. Jänner 2029 in
    das elektronische Format übertragen?
    **Antwort:** Das ist offen. Das Wiener Gesetz nennt den 31. Jänner, die EU-Verordnung verlangt, dass die Aufzeichnungen davor
    elektronisch vorliegen. Übertragen Sie spätestens am 30. Jänner. Bewahren Sie die Aufzeichnungen zumindest drei Jahre auf; ob
    die sieben Jahre für Geschäftsunterlagen auch für sie gelten, ist offen (§ 5 Abs 2 und § 10b Abs 3 Wr.
    Pflanzenschutzmittelgesetz, Art 3 Abs 3 Durchführungsverordnung (EU) 2023/564). -/
theorem frage_wien_psm_papier_2028 :
    WrPSMG.Aufzeichnungen.umgewandeltRechtzeitig false ⟨2028, 5, 2⟩ ⟨2028, 5, 2⟩ ⟨2029, 1, 31⟩ = .offen ∧
    WrPSMG.Aufzeichnungen.umgewandeltRechtzeitig false ⟨2028, 5, 2⟩ ⟨2028, 5, 2⟩ ⟨2029, 1, 30⟩ = .ja := by decide +kernel

/-- **Frage:** Aufsichtsorgane haben am 1. Juni 2027 in Ihrem Wiener Betrieb Pflanzenschutzmittel vorläufig beschlagnahmt. Bis
    30. Juni ist kein Bescheid gekommen. Sind die Mittel noch beschlagnahmt?
    **Antwort:** Nein. Der Magistrat muss die Beschlagnahme binnen vier Wochen mit Bescheid anordnen, sonst tritt sie außer Kraft.
    Verlangen Sie schriftlich die Freigabe (§ 10d Abs 2 Wr. Pflanzenschutzmittelgesetz). -/
theorem frage_wien_psm_beschlagnahme_vier_wochen :
    WrPSMG.Massnahmen.beschlagnahmeInKraft ⟨2027, 6, 1⟩ none ⟨2027, 6, 30⟩ = .nein := by decide +kernel

/-- **Frage:** Ihre Salzburger Ausbildungsbescheinigung läuft am 31. März 2027 ab. Ihre Ausbildung haben Sie 2021 abgeschlossen,
    eine Fortbildung haben Sie seither nicht besucht. Wird die Bescheinigung verlängert?
    **Antwort:** Nein. Wer die Ausbildung vor mehr als zwei Jahren abgeschlossen hat, braucht eine Fortbildung aus den letzten zwei
    Jahren vor dem Antrag, auch für die Verlängerung. Besuchen Sie sie, bevor Sie den Antrag vor dem Ablauf stellen (§ 6 Abs 4, 5
    und 8 Sbg. Pflanzenschutzmittelgesetz 2014). -/
theorem frage_sbg_psm_verlaengerung_ohne_fortbildung :
    ({ SbgPSMG.Bescheinigung.musterAntrag with fortbildung := none } : SbgPSMG.Bescheinigung.Antrag).verlaengern
      ⟨2021, 4, 1⟩ ⟨2027, 3, 31⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie sind in Salzburg in den letzten fünf Jahren zweimal wegen Übertretungen von Pflanzenschutzvorschriften
    rechtskräftig bestraft worden. Bekommen Sie eine Ausbildungsbescheinigung?
    **Antwort:** Nein. Wer mehr als einmal bestraft wurde, ist nicht zuverlässig. Prüfen Sie die Daten Ihrer Strafen, denn nach fünf
    Jahren zählen sie nicht mehr (§ 6 Abs 6 Sbg. Pflanzenschutzmittelgesetz 2014). -/
theorem frage_sbg_psm_zwei_strafen :
    ({ SbgPSMG.Bescheinigung.musterAntrag with vorgeschichte := ⟨[], [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩]⟩ } :
      SbgPSMG.Bescheinigung.Antrag).ausstellen = some .nein := by decide +kernel

/-- **Frage:** Sie haben in Salzburg im Jahr 2028 gespritzt und auf Papier mitgeschrieben. Reicht es, wenn Sie das am
    31. Jänner 2029 in das elektronische Format übertragen?
    **Antwort:** Nein. Salzburg verlangt die Übertragung vor dem 31. Jänner, also spätestens am 30. Jänner. Sonst droht eine
    Geldstrafe bis 10 000 Euro; übertragen Sie besser gleich nach der Anwendung (§ 3a Abs 4 und § 26 Abs 1 Z 22 Sbg.
    Pflanzenschutzmittelgesetz 2014). -/
theorem frage_sbg_psm_papier_2028 :
    SbgPSMG.Aufzeichnungen.sbgUmgewandeltRechtzeitig false ⟨2028, 5, 2⟩ ⟨2029, 1, 31⟩ = .nein ∧
    SbgPSMG.Strafen.hoechstbetrag = 1000000 := by decide +kernel

/-- **Frage:** Sie haben in Salzburg im Herbst 2026 gespritzt und das Spritztagebuch auf Papier geführt. Müssen Sie diese Einträge
    noch in das elektronische Format übertragen?
    **Antwort:** Nein. Das elektronische Format gilt erst für Anwendungen ab dem 1. Jänner 2027. Ab dann müssen Sie
    elektronisch aufzeichnen oder umwandeln (§ 3a Abs 3 Sbg. Pflanzenschutzmittelgesetz 2014). -/
theorem frage_sbg_psm_papier_2026 :
    SbgPSMG.Aufzeichnungen.sbgUmgewandeltRechtzeitig false ⟨2026, 9, 17⟩ ⟨2029, 1, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.PflanzenschutzBescheinigung
