import AustrianLawLean.BKUVG.NachtraeglicheAnerkennung
import AustrianLawLean.BKUVG.UebergangAngehoerige
import AustrianLawLean.BKUVG.UebergangAlt
import AustrianLawLean.BKUVG.Schlussbestimmungen

/-!
# Fragen: Beamtenversicherung, alte Rechte und Übergang

Beispielfragen zu den Übergangs- und Schlussbestimmungen des B-KUVG (§§ 160 bis 298). Stand 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BeamtenUebergang

/-! ## Berufskrankheit und alte Rechte -/

open AustrianLawLean.BKUVG.NachtraeglicheAnerkennung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich bin Beamter in Österreich, war schon am 1. Jänner 2013 an einer Krankheit erkrankt, die erst seit damals als Berufskrankheit gilt, und melde das erst im Februar 2027. Bekomme ich noch Leistungen aus der Unfallversicherung?
    **Antwort:** Ja, wenn der Versicherungsfall nach dem 31. Dezember 1955 eingetreten ist (§ 232 Abs 3 B-KUVG). Die Leistungen gebühren dann frühestens ab dem Tag Ihrer Antragstellung. Wer den Antrag bis Ende 2014 gestellt hat, bekam sie frühestens ab 1. Jänner 2013. -/
theorem frage_berufskrankheit_spaet_bkuvg :
    beginn .krankheit2013 ⟨2010, 3, 4⟩ ja ⟨2027, 2, 10⟩ = .fruehestens ⟨2027, 2, 10⟩ ∧
    beginn .krankheit2013 ⟨2010, 3, 4⟩ ja ⟨2014, 12, 31⟩ = .fruehestens ⟨2013, 1, 1⟩ := by decide +kernel

open AustrianLawLean.BKUVG.UebergangAngehoerige AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich bin mit meinem Partner, einem Beamten in Österreich, nicht verwandt, war schon vor Juli 2007 bei ihm mitversichert und war damals 27 Jahre alt. Bleibe ich mitversichert?
    **Antwort:** Ja, solange sich der dafür maßgebliche Sachverhalt nicht ändert; das gilt für die damals erfasste Mitversicherung mit einem Partner des anderen Geschlechts (§ 217 Abs 3 B-KUVG). Wer damals jünger als 27 war, hatte diesen Schutz nur bis Ende 2010. -/
theorem frage_partner_mitversichert :
    partnerSchutz217 true ⟨1980, 6, 30⟩ ja ⟨2027, 1, 1⟩ = ja ∧ partnerSchutz217 true ⟨1980, 7, 1⟩ ja ⟨2027, 1, 1⟩ = nein := by decide +kernel

/-! ## Landesdienst und Impfung -/

open AustrianLawLean.BKUVG.UebergangAlt in
/-- **Frage:** Ich bin Beamter einer österreichischen Gemeinde. Gilt für meinen Dienstunfall die Unfallversicherung des B-KUVG?
    **Antwort:** Das hängt davon ab, ob Ihr Land am 30. Juni 1969 eine eigene Unfallfürsorge hatte, die rückwirkend ab 1. Juli 1967 Ansprüche gibt (§ 172 Abs 2 B-KUVG). Wenn ja, wirkt der Unfallversicherungsteil des B-KUVG für Sie nicht. Wenn nein, gilt er, außer Sie haben aus Ihrem Dienstverhältnis Anspruch auf mindestens gleichwertige Leistungen, etwa nach einer späteren Unfallfürsorge Ihres Landes (§ 3 Z 2 B-KUVG). -/
theorem frage_gemeinde_unfall :
    uvTeilWirksam172 true true = false ∧ uvTeilWirksam172 true false = true := by decide

open AustrianLawLean.BKUVG.Schlussbestimmungen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Muss ich Anfang 2027 beim Arzt in Österreich für die Corona-Impfung etwas zuzahlen, wenn ich bei der Beamtenkasse BVAEB versichert bin?
    **Antwort:** Nein, Zuzahlungen sind unzulässig, wenn mit dem vom Bund gestellten Impfstoff geimpft wird (§ 263 Abs 2 B-KUVG). Die Regel läuft im März 2027 aus; ob sie am 31. März selbst noch gilt, ist offen. -/
theorem frage_impfung_zuzahlung_bkuvg :
    zuzahlungZulaessig263 .arztNiedergelassen true ⟨2027, 1, 15⟩ = nein ∧ impfregelGilt ⟨2027, 3, 30⟩ = ja ∧ impfregelGilt ⟨2027, 3, 31⟩ = offen ∧
    zuzahlungZulaessig263 .arztNiedergelassen true ⟨2027, 4, 1⟩ = offen := by decide +kernel

end AustrianLawLean.Fragen.BeamtenUebergang
