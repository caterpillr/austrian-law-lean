import AustrianLawLean.BgldLDLG.Dienstleistung
import AustrianLawLean.SbgLDLG.Dienstleistung
import AustrianLawLean.StmkDLG.Dienstleistung
import AustrianLawLean.TirDLG.Dienstleistung

/-!
# Fragen: Fristen der Landesdienstleistungsgesetze

Keine Rechtsauskunft. Siehe README.

Jede Frage: Die Antwort beginnt mit Ja, Nein oder Das ist offen; der Satz darunter belegt sie.
-/

namespace AustrianLawLean.Fragen.DienstleistungLandesrecht

open AustrianLawLean

/-- **Frage.** Sie haben im Burgenland am 1. März 2027 beim einheitlichen Ansprechpartner einen vollständigen Antrag auf eine
Genehmigung eingebracht. Die Vorschriften sehen eine Genehmigung durch Fristablauf vor, nennen keine andere Frist, und die Frist wurde
nicht verlängert. Ist ein Bescheid noch rechtzeitig, der Ihnen am 4. Juni 2027
zugestellt wird?

**Antwort.** Ja. Die drei Monate beginnen erst mit dem dritten Werktag, dem 4. März, und enden am 4. Juni. Eine Genehmigung durch Zeitablauf gibt es nur, wo das Fachgesetz für Ihr Verfahren sie vorsieht. (§§ 2 und 8 Burgenländisches
Landesdienstleistungsgesetz) -/
theorem frage_bgld_entscheidungsfrist :
    BgldLDLG.entscheidungRechtzeitig true .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ = some .ja ∧
    BgldLDLG.entscheidungRechtzeitig true .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 5⟩ = some .nein := by
  decide +kernel

/-- **Frage.** Gilt im Burgenland eine beantragte Genehmigung immer von selbst als erteilt, wenn die Behörde drei Monate lang nicht
entscheidet?

**Antwort.** Nein. Eine Genehmigung durch Zeitablauf gibt es nur, wo das Fachgesetz für Ihr Verfahren sie vorsieht. (§ 8 Abs 1 Burgenländisches
Landesdienstleistungsgesetz) -/
theorem frage_bgld_fiktion :
    BgldLDLG.genehmigungFingiert false .nein .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 12, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage.** In Salzburg wurde Ihnen am 26. Februar 2027 die Bestätigung zugestellt, dass Ihre Genehmigung durch Fristablauf erteilt
ist. Die Vorschriften für Ihr Verfahren bestimmen nichts anderes. Können Sie noch am 30. März 2027 einen Bescheid darüber verlangen?

**Antwort.** Ja. Die vier Wochen endeten am Karfreitag und laufen deshalb bis zum Dienstag nach Ostern, dem 30. März. Eine Genehmigung durch Zeitablauf gibt es nur, wo das Fachgesetz für Ihr Verfahren sie vorsieht. (§ 10 Abs 4
Salzburger Allgemeines Landesdienstleistungsgesetz) -/
theorem frage_slbg_begehren : SbgLDLG.begehrenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = some .ja := by
  decide +kernel

/-- **Frage.** Sie bringen in der Steiermark am Freitag, 5. März 2027, einen Antrag beim einheitlichen Ansprechpartner ein. Läuft die
Entscheidungsfrist der Behörde schon am Montag, 8. März?

**Antwort.** Nein. Sie beginnt frühestens mit dem dritten Werktag nach der Einbringung. Eine Genehmigung durch Zeitablauf gibt es nur, wo das Fachgesetz für Ihr Verfahren sie vorsieht. (§ 5 Abs 4 Steiermärkisches
Dienstleistungsgesetz) -/
theorem frage_stmk_beginn : StmkDLG.fristLaeuft true ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ = some .nein := by
  decide +kernel

/-- **Frage.** Eine steirische Behörde hat einem anderen Staat am 1. März 2027 mitgeteilt, dass sie gegen Sie als Dienstleister aus
diesem Staat vorgehen will. Die Vorschriften sehen dieses Verfahren vor, kein anderer Unionsrechtsakt regelt die Zusammenarbeit, und die Sache ist nicht
dringend. Darf sie schon am 8. März
handeln?

**Antwort.** Nein. Sie muss mindestens fünfzehn Werktage nach dem Absenden warten. (§§ 13 und 18 Steiermärkisches Dienstleistungsgesetz) -/
theorem frage_stmk_massnahme : StmkDLG.wartefristGewahrt .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .nein := by
  decide +kernel

/-- **Frage.** Sie haben in Tirol am 1. März 2027 einen vollständigen Antrag eingebracht. Die Vorschriften sehen eine Genehmigung durch
Fristablauf vor, nennen keine andere Frist, und die Frist wurde nicht verlängert. Ist ein Bescheid noch rechtzeitig, der Ihnen am 2. Juni 2027
zugestellt wird?

**Antwort.** Nein. Die drei Monate endeten am 1. Juni. Eine Genehmigung durch Zeitablauf gibt es nur, wo das Fachgesetz für Ihr Verfahren sie vorsieht. Dann gilt die Genehmigung als erteilt; die Behörde muss Ihnen das bestätigen. (§ 10 Tiroler Dienstleistungsgesetz) -/
theorem frage_tirol_entscheidungsfrist :
    TirDLG.entscheidungRechtzeitig .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.DienstleistungLandesrecht
