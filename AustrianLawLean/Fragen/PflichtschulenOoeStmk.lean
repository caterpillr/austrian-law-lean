import AustrianLawLean.OOePflichtschulorgG.Sprengelfremd
import AustrianLawLean.OOePflichtschulorgG.Erhaltungsbeitraege
import AustrianLawLean.OOePflichtschulorgG.Organisation
import AustrianLawLean.StmkPflSchErhG.Cluster
import AustrianLawLean.StmkPflSchErhG.Schulliegenschaften

/-!
# Fragen: Pflichtschulen in Oberösterreich und der Steiermark (Schulwechsel, Förderung, Cluster, Räume, Zuschuss)

Beispielfragen zum Oö. Pflichtschulorganisationsgesetz 1992 (§§ 3b, 25, 27b, 47, 51) und zum Steiermärkischen
Pflichtschulerhaltungsgesetz 2004 (§§ 10a, 37a, 53). Zu den Annahmen siehe die Dateiköpfe der Module. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.PflichtschulenOoeStmk

open AustrianLawLean.Grundlagen
open AustrianLawLean.OOePflichtschulorgG
open AustrianLawLean.StmkPflSchErhG

/-- **Frage (Oberösterreich):** Ihr Kind soll ab 6. September 2027 eine Volksschule außerhalb Ihres Schulsprengels besuchen, und
die Gemeinden haben sich nicht geeinigt. Ist ein Antrag am 7. Juli 2027 noch rechtzeitig?
    **Antwort:** Nein. Der Antrag muss spätestens zwei Monate vor dem Beginn bei der Bildungsdirektion sein, hier am 6. Juli
    2027 (§ 47 Abs 1 des Oö. Pflichtschulorganisationsgesetzes 1992). -/
theorem frage_ooe_antrag_zu_spaet :
    Sprengelfremd.antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 7, 7⟩ = some .nein := by
  decide +kernel

/-- **Frage (Oberösterreich):** Ihr Kind, das in Oberösterreich zur Schule geht, soll eine Volksschule außerhalb Ihres Sprengels
besuchen, und in der eigentlich zuständigen Schule würde dadurch die Mindestzahl für eine Klasse unterschritten. Bekommen Sie
die Bewilligung der Bildungsdirektion?
    **Antwort:** Nein. Dann muss sie versagt werden, auch wenn die Vorteile für Ihr Kind überwiegen (§ 47 Abs 4 Z 2 des Oö.
    Pflichtschulorganisationsgesetzes 1992). -/
theorem frage_ooe_mindestzahl :
    Sprengelfremd.entscheidung
      { Sprengelfremd.musterOhneGrund with mindestzahlUnterschritten := .ja } = .zuVersagen :=
  Sprengelfremd.abs4_geht_vor _ (by decide)

/-- **Frage (Oberösterreich):** Acht Kinder einer Volksschule brauchen nach der Feststellung ihrer Deutschkenntnisse alle eine
Deutschförderklasse. Muss die Schule eine einrichten, wenn sie kein eigenes Sprachförderkonzept umsetzt?
    **Antwort:** Ja. Ab acht Kindern, die dieselbe Förderung brauchen, ist sie einzurichten (§ 3b Abs 2 des Oö.
    Pflichtschulorganisationsgesetzes 1992). -/
theorem frage_ooe_deutschfoerderung :
    Organisation.foerderung ⟨2027, 1, 1⟩ .klasse 8 false = some .deutschfoerderklasse := by
  decide

/-- **Frage (Oberösterreich):** Ihre Gemeinde hat am 1. März 2027 die Zahlungsaufforderung für den Schulerhaltungsbeitrag
bekommen. Ist ein Einspruch am 16. März 2027 noch rechtzeitig?
    **Antwort:** Nein. Der Einspruch ist binnen zwei Wochen ab der Zustellung beim Schulerhalter zu erheben, hier bis 15. März
    2027 (§ 51 Abs 3 des Oö. Pflichtschulorganisationsgesetzes 1992). -/
theorem frage_ooe_einspruch :
    Erhaltungsbeitraege.einspruchRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by
  decide +kernel

/-- **Frage (Steiermark):** Sie führen in der Steiermark eine Gruppe mit ganztägiger Schulform. Kann der Zweckzuschuss des
Landes für diese Gruppe mehr als 3.000 Euro betragen?
    **Antwort:** Nein. Je Gruppe sind es mindestens 600 und höchstens 3.000 Euro (§ 37a des Steiermärkischen
    Pflichtschulerhaltungsgesetzes 2004). -/
theorem frage_stmk_zuschuss (a b c : Nat) (h : Cluster.zuschussCent ⟨2027, 1, 1⟩ a b = some c) : c ≤ 300000 :=
  (Cluster.zuschuss_in_grenzen _ a b c h).2

/-- **Frage (Steiermark):** Eine Privatschule, die überwiegend nach dem Lehrplan einer allgemein bildenden Pflichtschule unterrichtet, möchte Räume
einer öffentlichen Volksschule mitbenützen. Darf der Schulerhalter das zulassen, wenn die Bildungsdirektion zustimmt?
    **Antwort:** Nein. Eine solche Mitverwendung ist unzulässig (§ 53 Abs 2 des Steiermärkischen Pflichtschulerhaltungsgesetzes
    2004). -/
theorem frage_stmk_privatschule :
    Schulliegenschaften.mitverwendung ⟨2027, 1, 1⟩ Schulliegenschaften.beispielPrivatschule = some .unzulaessig := by
  decide

/-- **Frage (Steiermark):** Das Schulgebäude Ihres Kindes ist nicht benutzbar. Darf der Schulerhalter den Unterricht fünf Wochen
lang in ein anderes, geeignetes Gebäude verlegen, ohne dass etwas anderes geregelt wird?
    **Antwort:** Nein. Die Verlegung ist auf höchstens vier Wochen begrenzt (§ 53 Abs 6 des Steiermärkischen
    Pflichtschulerhaltungsgesetzes 2004). -/
theorem frage_stmk_auslagerung :
    Schulliegenschaften.auslagerung ⟨2027, 1, 1⟩ 35 .ja .ja .ja = some .nein := by
  decide

/-- **Frage (Steiermark):** Darf ein Schulcluster aus öffentlichen Pflichtschulen neun Pflichtschulen umfassen?
    **Antwort:** Nein. Höchstens acht Schulen (§ 10a Abs 2 des Steiermärkischen Pflichtschulerhaltungsgesetzes 2004). -/
theorem frage_stmk_cluster :
    Cluster.clusterGroesse ⟨2027, 1, 1⟩ ⟨9, 900, .ja, .ja⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.PflichtschulenOoeStmk
