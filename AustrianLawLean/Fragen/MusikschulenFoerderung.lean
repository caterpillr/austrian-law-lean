import AustrianLawLean.KtnMSchG.Finanzierung
import AustrianLawLean.NOeMSchG.Foerderung
import AustrianLawLean.NOeMSchG.Foerderung2027
import AustrianLawLean.NOeMSchG.Statut
import AustrianLawLean.OoeMSchG.Foerderung
import AustrianLawLean.TirMSchG.Foerderung

/-!
# Fragen: Förderung, Gemeindebeiträge und Aufnahme an Musikschulen (Kärnten, Niederösterreich, Oberösterreich, Tirol)

Beispielfragen an die Module `KtnMSchG.Finanzierung`, `NOeMSchG.Foerderung`, `NOeMSchG.Foerderung2027`, `NOeMSchG.Statut`,
`OoeMSchG.Foerderung` und `TirMSchG.Foerderung`. Die Antworten gelten im Modell, mit den in der Frage genannten Angaben und für die
am 26. Dezember 2026 kundgemachten Fassungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MusikschulenFoerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.NOeMSchG.Foerderung in
/-- **Frage:** Sie leiten in Niederösterreich eine Gemeindemusikschule mit 90 Wochenstunden. Bekommt die Schule für 2026 eine
Basisförderung?
**Antwort:** Nein. In Niederösterreich gibt es bis 100 Wochenstunden seit 2009 keine Basisförderung mehr. -/
theorem ms_noe_basis_neunzig :
    basisfoerderungCent 2026 true 900 = some 0 := by decide

open AustrianLawLean.NOeMSchG.Foerderung2027 in
/-- **Frage:** Sie sind am 1. März 2002 geboren und nehmen in Niederösterreich im Herbst 2027 Einzelunterricht im Hauptfach. Fördert das
Land diesen Unterricht?
**Antwort:** Nein. In Niederösterreich wird dieser Unterricht nur gefördert, wenn Sie am 30. Oktober 2027 noch nicht 24 sind. Sie sind dann
schon 25. -/
theorem ms_noe_alter_hauptfach :
    hauptfachGefoerdert ⟨2002, 3, 1⟩ ⟨2027, 10, 1⟩ = some .nein := by decide +kernel

open AustrianLawLean.NOeMSchG.Foerderung2027 in
/-- **Frage:** Ihre Gemeinde in Niederösterreich hat eine Musikschule, die am 30. Oktober 2026 mit 120 Wochenstunden im Musikschulplan stand.
Bekommen Sie 2027 noch 80 Prozent der Förderung von 2026?
**Antwort:** Ja. In Niederösterreich sind für 2027 bei 100 bis unter 250 Wochenstunden 80 Prozent vorgesehen. Anders kann es sein, wenn die
Schule schon 2005 mit 80 bis 99,9 Wochenstunden geführt war. -/
theorem ms_noe_uebergang :
    uebergang 2027 1200 false false true 1000000 = .genau 800000 := by decide +kernel

open AustrianLawLean.NOeMSchG.Statut in
/-- **Frage:** Sie haben in Niederösterreich das Statut Ihrer Musikschule ohne Öffentlichkeitsrecht am 4. Jänner 2027 der Landesregierung
vorgelegt. Gilt es am 2. März 2027 als genehmigt, wenn keine Untersagung gekommen ist?
**Antwort:** Ja. In Niederösterreich gilt das Statut als genehmigt, wenn das Land es nicht innerhalb von acht Wochen untersagt. -/
theorem ms_noe_statut_frist :
    genehmigung false ⟨2027, 1, 4⟩ none ⟨2027, 3, 2⟩ = some .genehmigt := by decide +kernel

open AustrianLawLean.NOeMSchG.Statut in
/-- **Frage:** Sie wollen Ihr Kind in Niederösterreich während des Schuljahres von der Musikschule der Gemeinde abmelden, weil es keine
Lust mehr hat. Dürfen Sie das?
**Antwort:** Nein. In Niederösterreich geht das während des Schuljahres nur bei schwerer Krankheit, Wohnsitzwechsel oder ähnlich schweren
Gründen. Fehlende Lust wiegt nicht so schwer. Bei einem anderen schweren Grund kommt es auf den Einzelfall an. -/
theorem ms_noe_abmeldung_keine_lust :
    abmeldungImSchuljahr true false false .nein = .unzulaessig ∧ abmeldungImSchuljahr true false false .offen = .offen := by decide

open AustrianLawLean.KtnMSchG.Finanzierung in
/-- **Frage:** Sie wohnen nicht in Kärnten und wollen an einer Musikschule des Landes Kärnten lernen. Müssen Sie den Beitrag zum Sachaufwand
zahlen, um aufgenommen zu werden?
**Antwort:** Ja. In Kärnten ist der Beitrag für Schüler aus anderen Bundesländern eine Voraussetzung der Aufnahme. Wird er Ihnen erlassen,
müssen Sie ihn nicht zahlen. -/
theorem ms_ktn_beitrag_aufnahme :
    aufnahme ⟨2026, 12, 26⟩ .ja true true false false = some .ausgeschlossen ∧
    aufnahme ⟨2026, 12, 26⟩ .ja true true false true = some .nichtAusgeschlossen := by decide +kernel

open AustrianLawLean.KtnMSchG.Finanzierung in
/-- **Frage:** Sie besuchen eine Musikschule des Landes Kärnten und haben monatlich 2 500 Euro steuerpflichtige Einkünfte, das maßgebende
Anfangsgehalt beträgt 2 000 Euro. Zahlt Ihre Gemeinde in Kärnten, die der Vereinbarung nicht beigetreten ist, für Sie mit?
**Antwort:** Nein. In Kärnten entfällt ihr Beitrag für Schüler, deren Einkünfte dieses Anfangsgehalt übersteigen. Den Beitrag verlangt dann
die Gemeinde am Sitz der Schule von Ihnen. -/
theorem ms_ktn_eigene_einkuenfte :
    befreitNachAbs6 250000 200000 = true ∧ beitragsschueler true false = true := by decide

open AustrianLawLean.OoeMSchG.Foerderung in
/-- **Frage:** Ihre Gemeinde in Oberösterreich errichtet eine Musikschule, obwohl es dort schon eine Landesmusikschule gibt. Kann das Land
Ihre Schule fördern?
**Antwort:** Nein. In Oberösterreich ist eine Förderung dann ausgeschlossen. -/
theorem ms_ooe_neben_landesschule :
    grundvoraussetzungen ⟨true, true, true, true, true, true⟩ = .nein := by decide

open AustrianLawLean.OoeMSchG.Foerderung in
/-- **Frage:** Sie beantragen in Oberösterreich für Ihre Gemeindemusikschule den Personalkostenzuschuss für 2025 am 2. Februar 2026. Ist das
noch rechtzeitig?
**Antwort:** Ja. In Oberösterreich ist bis zum 1. Februar zu beantragen. Der 1. Februar 2026 war ein Sonntag, daher reicht der Montag danach. -/
theorem ms_ooe_antrag_februar :
    personalantragRechtzeitig .zivilrecht 2025 ⟨2026, 2, 2⟩ = some .ja := by decide +kernel

open AustrianLawLean.TirMSchG.Foerderung in
/-- **Frage:** Ihre Gemeinde in Tirol erfüllt alle Voraussetzungen für die Förderung ihrer Musikschule. Haben Sie Anspruch darauf?
**Antwort:** Nein. In Tirol steht die Förderung im Ermessen des Landes. Einen Rechtsanspruch gibt es nicht. -/
theorem ms_tir_kein_anspruch :
    foerderfaehigkeit ⟨2026, 12, 26⟩ ⟨true, true, true, true, true, true, true, true, true⟩ = some .ermessen := by decide +kernel

open AustrianLawLean.TirMSchG.Foerderung in
/-- **Frage:** Ihre Gemeinde in Tirol schließt mit dem Land einen Vertrag über den Beitrag zu einer Landesmusikschule. Darf er schon nach
fünf Jahren kündbar sein?
**Antwort:** Nein. In Tirol darf frühestens nach zehn Jahren gekündigt werden. Die Frist beträgt mindestens fünf Jahre. -/
theorem ms_tir_kuendigung_fuenf :
    klauselZulaessig true 60 60 true true = false := by decide

end AustrianLawLean.Fragen.MusikschulenFoerderung
