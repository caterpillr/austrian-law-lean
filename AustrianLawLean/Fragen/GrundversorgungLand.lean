import AustrianLawLean.BgldLBetrG.Gesetz
import AustrianLawLean.KGrvG.Gesetz
import AustrianLawLean.NOeGrvG.Gesetz
import AustrianLawLean.OOeGrvG.Gesetz
import AustrianLawLean.SbgGrvG.Gesetz
import AustrianLawLean.StmkGrvG.Gesetz
import AustrianLawLean.TirGrvG.Gesetz

/-!
# Fragen: Grundversorgung hilfsbedürftiger Fremder in den Ländern

Beispielfragen an die Module der Landesgesetze zur Grundversorgung (Burgenland, Kärnten, Niederösterreich, Oberösterreich,
Salzburg, Steiermark, Tirol). Die Antworten gelten im Modell der jeweiligen Dateien (siehe deren Kopf, Fassung 28. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundversorgungLand

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Grundversorgung im Burgenland -/

open AustrianLawLean.BgldLBetrG.Gesetz in
/-- **Frage:** Sie sind im Jahr 2026 Asylwerber im Burgenland, nicht in Haft und brauchen Hilfe zum Lebensunterhalt. Haben Sie Anspruch
    auf Grundversorgung?
    **Antwort:** Ja, wenn Sie hilfsbedürftig sind. Sie müssen die Zuweisung an das Burgenland abgewartet haben und an Ihrer
    Adresse erreichbar sein. Versorgt Sie der Bund, gibt es nichts vom Land. Ab 1. Jänner 2027 gilt eine neue Fassung. -/
theorem frage_bgld_asylwerber : anspruch heute beispielAsylwerber = ja := by decide

open AustrianLawLean.BgldLBetrG.Gesetz in
/-- **Frage:** Sie sind Staatsbürger eines EU-Landes und leben 2026 im Burgenland. Bekommen Sie Grundversorgung?
    **Antwort:** Nein. EU-Staatsangehörige sind ausgeschlossen. -/
theorem frage_bgld_eu : anspruch heute { beispielAsylwerber with euStaat := true } = nein := by decide

/-! ## Grundversorgung in Kärnten -/

open AustrianLawLean.KGrvG.Gesetz in
/-- **Frage:** Ich bin Asylwerber in Kärnten. Habe ich einen Rechtsanspruch auf Grundversorgung?
    **Antwort:** Ja, wenn Sie hilfsbedürftig und unterstützungswürdig sind. Kein Anspruch besteht etwa im
    Zulassungsverfahren, ohne Zuweisung durch den Bund oder wenn schon der Bund oder ein anderes Land Sie versorgt. -/
theorem frage_ktn_asylwerber : rechtsanspruch heute beispielAsylwerber = ja := by decide

open AustrianLawLean.KGrvG.Gesetz in
/-- **Frage:** Ich bin in Kärnten nicht Asylwerber, habe aber ein Aufenthaltsrecht nach dem Asylgesetz. Habe ich einen
    Rechtsanspruch auf Grundversorgung?
    **Antwort:** Nein. Für Ihre Gruppe entscheidet das Land, ein Rechtsanspruch besteht nicht. -/
theorem frage_ktn_aufenthaltsrecht : rechtsanspruch heute { beispielAsylwerber with schutz := .aufenthaltsrecht } = nein := by
  decide

/-! ## Grundversorgung in Niederösterreich -/

open AustrianLawLean.NOeGrvG.Gesetz in
/-- **Frage:** Ich bin Staatsbürger eines EU- oder EWR-Staates und wohne in Niederösterreich. Habe ich Anspruch auf
    Grundversorgung?
    **Antwort:** Nein. Die Grundversorgung gibt es nur für Fremde, und dazu zählen Sie nicht. -/
theorem frage_noe_eu : anspruch heute { beispielAsylwerber with fremd := false } = nein := by decide

open AustrianLawLean.NOeGrvG.Gesetz in
/-- **Frage:** Ich bin in Niederösterreich subsidiär schutzberechtigt und konnte den Deutschkurs nachweislich nicht machen,
    weil ich ein Kind unter drei Jahren ohne Betreuungsplatz habe. Werden meine Leistungen gekürzt?
    **Antwort:** Nein. Wer deshalb nachweislich gehindert war, handelt nicht schuldhaft. Halten Sie Nachweise bereit. -/
theorem frage_noe_kuerzung : kuerzungFaellig heute .subsidiaer true true offen ja = nein := by decide

/-! ## Grundversorgung in Oberösterreich -/

open AustrianLawLean.OOeGrvG.Gesetz in
/-- **Frage:** Ich wohne und lebe in Oberösterreich, bin hilfsbedürftig und gehöre zum Kreis der Grundversorgung. Muss das
    Land mir helfen?
    **Antwort:** Ja. Das Land muss die Hilfen erbringen, soweit die Hilfe keinen Aufenthalt außerhalb des Landes braucht.
    Leistungen können aber verweigert oder gekürzt werden. Auf eine bestimmte Form der Hilfe haben Sie keinen Anspruch. -/
theorem frage_ooe_pflicht : pflichtDesLandes heute beispiel = ja := by decide

open AustrianLawLean.OOeGrvG.Gesetz in
/-- **Frage:** Ich bin in Oberösterreich in der Grundversorgung, aber weder asylberechtigt noch aufenthaltsberechtigt.
    Bekomme ich zusätzlich Sozialhilfe nach dem alten Sozialhilfegesetz?
    **Antwort:** Nein. Dieses Gesetz und die Mindestsicherung sind für Sie ausgeschlossen. Ob Sie heute Sozialhilfe bekommen,
    richtet sich nach dem Sozialhilfe-Ausführungsgesetz. -/
theorem frage_ooe_sozialhilfe : sozialhilfeAusgeschlossen heute beispiel = ja := by decide

/-! ## Grundversorgung in Salzburg -/

open AustrianLawLean.SbgGrvG.Gesetz in
/-- **Frage:** Der Bund versorgt mich schon. Bekomme ich in Salzburg zusätzlich Grundversorgung?
    **Antwort:** Nein. Wer vom Bund versorgt wird, gilt nicht als hilfsbedürftig. -/
theorem frage_sbg_verpflichtung : anspruch heute { beispielAntragsteller with verpflichtetAnderer := true } = nein := by decide

open AustrianLawLean.SbgGrvG.Gesetz in
/-- **Frage:** Ich habe in Salzburg um Asyl angesucht und habe genug eigenes Geld. Bekomme ich trotzdem die kostenlose
    Rechtsberatung?
    **Antwort:** Nein. Bei ausreichenden eigenen Mitteln gibt es sie nicht. -/
theorem frage_sbg_beratung : beratungAusgeschlossen heute true offen = ja := by decide

/-! ## Grundversorgung in der Steiermark -/

open AustrianLawLean.StmkGrvG.Gesetz in
/-- **Frage:** Ich bin in der Steiermark in der Grundversorgung und 25 Stunden ohne Abmeldung von meinem Quartier weg. Kann
    das mein Geld kosten?
    **Antwort:** Ja. Mehr als 24 Stunden ohne begründete Abmeldung kann zu Kürzung oder Einstellung führen. Vorher müssen Sie
    angehört werden, und die Maßnahme muss verhältnismäßig sein. -/
theorem frage_stmk_abwesenheit : abwesenheitAusloeser heute (25 * 60) false = ja := by decide

open AustrianLawLean.StmkGrvG.Gesetz in
/-- **Frage:** Ich habe in der Steiermark zweimal eine Hilfstätigkeit verweigert. Werden alle weiteren Sachleistungen
    eingestellt?
    **Antwort:** Ja, nach der zweiten Verweigerung. Ein angemessener Lebensstandard bleibt gesichert. Vorher müssen Sie
    angehört werden. -/
theorem frage_stmk_hilfstaetigkeit : einstellungPflicht heute false false 2 = ja := by decide

/-! ## Grundversorgung in Tirol -/

open AustrianLawLean.TirGrvG.Gesetz in
/-- **Frage:** Ich habe in Tirol als Minderjährige Grundversorgung bekommen und verdiene jetzt gut. Muss ich sie
    zurückzahlen?
    **Antwort:** Nein. Kosten aus der Zeit vor der Volljährigkeit müssen Sie nicht ersetzen. -/
theorem frage_tir_minderjaehrig : kostenersatzPflicht heute .abgeschlossenSchutz true true true false = nein := by decide

open AustrianLawLean.TirGrvG.Gesetz in
/-- **Frage:** Ich war in Tirol vier Tage ohne Abmeldung nicht in meiner Unterkunft. Bekomme ich noch Grundversorgung?
    **Antwort:** Nein. Nach mehr als drei Tagen ohne begründete Abmeldung gilt die Notlage nicht mehr. Melden Sie sich und
    klären Sie die Gründe. -/
theorem frage_tir_abwesenheit : grundversorgung heute { beispielAsylwerber with abwesendTage := 4 } = nein := by decide

end AustrianLawLean.Fragen.GrundversorgungLand
