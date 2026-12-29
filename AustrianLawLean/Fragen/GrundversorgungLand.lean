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
/-- **Frage:** Ich bin Asylwerber, wohne im Burgenland, bin nicht in Haft und brauche Hilfe zum Lebensunterhalt. Habe ich nach dem
    Burgenländischen Landesbetreuungsgesetz Anspruch auf Grundversorgung?
    **Antwort:** Ja, wenn die Hilfsbedürftigkeit feststeht (§ 2 Abs 1 Z 1, § 3 Abs 2). Vorausgesetzt ist außerdem, dass die Zuweisung an das
    Burgenland abgewartet wurde, keine Unterbringung beim Bund besteht (§ 2 Abs 5) und die Anwesenheit an der bekannten Adresse
    glaubhaft ist oder Änderungen gemeldet werden (§ 3 Abs 3). -/
theorem frage_bgld_asylwerber : anspruch heute beispielAsylwerber = ja := by decide

open AustrianLawLean.BgldLBetrG.Gesetz in
/-- **Frage:** Ich bin Staatsbürger eines EU-Landes und lebe im Burgenland. Bekomme ich Grundversorgung nach dem Landesgesetz?
    **Antwort:** Nein, EU-Staatsangehörige zählen nicht zur Zielgruppe und sind ausgeschlossen (§ 2 Abs 4). -/
theorem frage_bgld_eu : anspruch heute { beispielAsylwerber with euStaat := true } = nein := by decide

/-! ## Grundversorgung in Kärnten -/

open AustrianLawLean.KGrvG.Gesetz in
/-- **Frage:** Ich bin Asylwerber in Kärnten. Habe ich einen Rechtsanspruch auf Grundversorgung, wenn alle Voraussetzungen erfüllt sind?
    **Antwort:** Ja, nur die Asylwerber nach § 2 Abs 3 lit a haben einen Rechtsanspruch (§ 9 Abs 2). Ob er im Einzelfall besteht, hängt
    von der Hilfsbedürftigkeit und der Unterstützungswürdigkeit ab, die das Modell als Eingabe führt. Kein Anspruch besteht
    insbesondere im Zulassungsverfahren (außer das Land nimmt die Person nach § 2 Abs 5a auf), ohne Zuweisung durch den Bund oder
    bei Versorgung durch den Bund oder ein anderes Land (§ 2 Abs 5). -/
theorem frage_ktn_asylwerber : rechtsanspruch heute beispielAsylwerber = ja := by decide

open AustrianLawLean.KGrvG.Gesetz in
/-- **Frage:** Ich bin in Kärnten nicht als Asylwerber, sondern nach einem Aufenthaltsrecht nach dem Asylgesetz geschützt. Habe ich
    einen Rechtsanspruch auf Grundversorgung?
    **Antwort:** Nein, für diese Gruppe entscheidet das Land im Wege der Privatwirtschaftsverwaltung (§ 9 Abs 3). -/
theorem frage_ktn_aufenthaltsrecht : rechtsanspruch heute { beispielAsylwerber with schutz := .aufenthaltsrecht } = nein := by
  decide

/-! ## Grundversorgung in Niederösterreich -/

open AustrianLawLean.NOeGrvG.Gesetz in
/-- **Frage:** Ich bin Staatsbürger eines EU- oder EWR-Staates und wohne in Niederösterreich. Habe ich nach dem NÖ
    Grundversorgungsgesetz Anspruch auf Grundversorgung?
    **Antwort:** Nein, wer Staatsangehöriger eines EU- oder EWR-Staates ist, ist kein „Fremder“ im Sinn des § 2 Abs 1 Z 1. -/
theorem frage_noe_eu : anspruch heute { beispielAsylwerber with fremd := false } = nein := by decide

open AustrianLawLean.NOeGrvG.Gesetz in
/-- **Frage:** Ich bin in Niederösterreich subsidiär schutzberechtigt und konnte nachweislich den Deutschkurs nicht rechtzeitig
    abschließen, weil ich ein Kind unter drei Jahren betreue und es keine geeignete Betreuung gibt. Werden meine Leistungen gekürzt?
    **Antwort:** Nein, diese Betreuung ist ein Grund des § 7a Abs 5 Z 2; wer deshalb nachweislich gehindert war, verletzt nicht schuldhaft. -/
theorem frage_noe_kuerzung : kuerzungFaellig heute .subsidiaer true true offen ja = nein := by decide

/-! ## Grundversorgung in Oberösterreich -/

open AustrianLawLean.OOeGrvG.Gesetz in
/-- **Frage:** Ich habe in Oberösterreich meinen Hauptwohnsitz und Aufenthalt, bin hilfsbedürftig und gehöre zum Personenkreis
    der Grundversorgungsvereinbarung. Muss das Land Oberösterreich mir helfen?
    **Antwort:** Ja, das Land hat die Hilfen zu erbringen (§ 1 Abs 1), sofern die Hilfeart keinen Aufenthalt außerhalb des Landes
    verlangt. Leistungen können nach § 3 Abs 2 verweigert, eingeschränkt oder entzogen werden. Einen Anspruch auf eine bestimmte Form oder einen Ort gibt es nicht (§ 1 Abs 2). -/
theorem frage_ooe_pflicht : pflichtDesLandes heute beispiel = ja := by decide

open AustrianLawLean.OOeGrvG.Gesetz in
/-- **Frage:** Ich gehöre in Oberösterreich zum Personenkreis der Grundversorgungsvereinbarung, bin aber weder asylberechtigt noch
    nach § 8 AsylG aufenthaltsberechtigt. Habe ich Anspruch auf Leistungen nach dem Oö. Sozialhilfegesetz 1998 oder dem Oö.
    Mindestsicherungsgesetz?
    **Antwort:** Nein (§ 7 Abs 1). Beide Gesetze sind inzwischen abgelöst; wer heute Sozialhilfe bekommt, regelt § 4 Oö.
    Sozialhilfe-Ausführungsgesetz selbst, das hier nicht modelliert ist. -/
theorem frage_ooe_sozialhilfe : sozialhilfeAusgeschlossen heute beispiel = ja := by decide

/-! ## Grundversorgung in Salzburg -/

open AustrianLawLean.SbgGrvG.Gesetz in
/-- **Frage:** Der Bund versorgt mich bereits. Bekomme ich in Salzburg zusätzlich Grundversorgung?
    **Antwort:** Nein, eine Verpflichtung des Bundes schließt die Hilfsbedürftigkeit aus (§ 5 Abs 2). -/
theorem frage_sbg_verpflichtung : anspruch heute { beispielAntragsteller with verpflichtetAnderer := true } = nein := by decide

open AustrianLawLean.SbgGrvG.Gesetz in
/-- **Frage:** Ich habe einen Antrag auf internationalen Schutz gestellt und ausreichend eigene Mittel. Bekomme ich in Salzburg trotzdem die kostenlose Rechtsberatung?
    **Antwort:** Nein, bei ausreichenden eigenen Mitteln kommt sie nicht in Betracht (§ 15a Abs 2 Z 1). -/
theorem frage_sbg_beratung : beratungAusgeschlossen heute true offen = ja := by decide

/-! ## Grundversorgung in der Steiermark -/

open AustrianLawLean.StmkGrvG.Gesetz in
/-- **Frage:** Ich bleibe in der Steiermark 25 Stunden ohne begründete Abmeldung von meinem Quartier weg. Kann das meine
    Zuwendungen für den täglichen Bedarf kosten?
    **Antwort:** Ja, „länger als 24 Stunden“ verwirklicht den Grund des § 7 Abs 1 Z 1 (Einstellung oder Einschränkung, nach Anhörung
    und verhältnismäßig, § 7 Abs 3). -/
theorem frage_stmk_abwesenheit : abwesenheitAusloeser heute (25 * 60) false = ja := by decide

open AustrianLawLean.StmkGrvG.Gesetz in
/-- **Frage:** Ich habe in der Steiermark zweimal eine Hilfstätigkeit verweigert. Sind alle weiteren materiellen Leistungen
    einzustellen?
    **Antwort:** Ja, nach zweimaliger Verweigerung in den Fällen des § 7 Abs 1 Z 13 und 14 (§ 7 Abs 2); der angemessene
    Lebensstandard bleibt gewährleistet (§ 7 Abs 4). Die Entscheidung muss verhältnismäßig sein, und vorher ist
    anzuhören (§ 7 Abs 3). -/
theorem frage_stmk_hilfstaetigkeit : einstellungPflicht heute false false 2 = ja := by decide

/-! ## Grundversorgung in Tirol -/

open AustrianLawLean.TirGrvG.Gesetz in
/-- **Frage:** Ich habe in Tirol als Minderjährige Grundversorgung bekommen und verdiene jetzt gut. Muss ich sie zurückzahlen?
    **Antwort:** Nein, Kosten der Grundversorgung vor der Volljährigkeit sind nicht zu ersetzen (§ 10 Abs 3). -/
theorem frage_tir_minderjaehrig : kostenersatzPflicht heute .abgeschlossenSchutz true true true false = nein := by decide

open AustrianLawLean.TirGrvG.Gesetz in
/-- **Frage:** Ich war in Tirol vier Tage ohne Abmeldung nicht in meiner Unterkunft. Liegt weiterhin eine Notlage vor?
    **Antwort:** Nein, nach mehr als drei Tagen ohne begründete Abmeldung nicht (§ 2 Abs 10). -/
theorem frage_tir_abwesenheit : grundversorgung heute { beispielAsylwerber with abwesendTage := 4 } = nein := by decide

end AustrianLawLean.Fragen.GrundversorgungLand
