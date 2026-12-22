import AustrianLawLean.HG.Fristen
import AustrianLawLean.HG.Zulassung
import AustrianLawLean.HG.Erloeschen
import AustrianLawLean.HG.Anerkennung

/-!
# Fragen: Studium an der Pädagogischen Hochschule

Beispielfragen an die Module `HG/Fristen.lean`, `HG/Zulassung.lean`, `HG/Erloeschen.lean` und `HG/Anerkennung.lean`
(Hochschulgesetz 2005). Die Antworten gelten im Modell (siehe die Abschnitte „Lesarten“ der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PaedagogischeHochschule

open HG.Fristen in
/-- **Frage:** Ich möchte im Sommersemester 2027 ein Bachelorstudium an der Pädagogischen Hochschule
    beginnen. Mein Ergebnis im Aufnahmeverfahren eines anderen Studiums habe ich erst am 3. Februar 2027
    bekommen (nicht bestanden). Darf ich am 10. Februar 2027 noch zugelassen werden? **Antwort:**
    Ja, und zwar bis längstens 31. März 2027: Die allgemeine Zulassungsfrist für Bachelorstudien
    endete am 5. Februar 2027, aber nach § 51 Abs 3 Z 1 HG darf die Zulassung bis längstens 31. März erfolgen, wenn
    das Ergebnis erst nach dem 31. Jänner vorliegt. Lag das Ergebnis schon am 20. Jänner 2027 vor, ist das Ergebnis
    „offen“: Dann liegt keiner der genannten Ausnahmefälle vor; ob das Rektorat die Zulassung in einem weiteren
    Ausnahmefall zulässt, kann das Modell nicht sagen. Nach dem 31. März ist es nicht mehr möglich. -/
theorem frage_spaete_zulassung :
    zulassungMoeglich .sommer 2027 ⟨2027, 2, 10⟩ (.nichtbestanden ⟨2027, 2, 3⟩) = .ja ∧
    zulassungMoeglich .sommer 2027 ⟨2027, 2, 10⟩ (.nichtbestanden ⟨2027, 1, 20⟩) = .offen ∧
    zulassungMoeglich .sommer 2027 ⟨2027, 3, 31⟩ (.nichtbestanden ⟨2027, 2, 3⟩) = .ja ∧
    zulassungMoeglich .sommer 2027 ⟨2027, 4, 1⟩ (.nichtbestanden ⟨2027, 2, 3⟩) = .nein := by decide +kernel

open HG.Erloeschen in
/-- **Frage:** Ich habe am 25. Oktober 2026 die Fortsetzung meines Studiums gemeldet, den Studierendenbeitrag
    aber erst am 4. November 2026 überwiesen und er ist an diesem Tag eingelangt. War die Meldung rechtzeitig?
    **Antwort:** Nein, im Modell nicht: Nach § 55 Abs 2 HG ist die Meldung unwirksam, solange die Beiträge nicht
    eingelangt sind, und die Frist für das Wintersemester endet am 31. Oktober (§ 55 Abs 1 HG). Dass die Meldung
    dann mit dem Eingang der Beiträge wirksam wird, ist eine Lesart. Der 31. Oktober 2026 ist ein Samstag: Der 4. November
    liegt auch nach dem nächsten Werktag (2. November); ein Eingang am 1. oder 2. November wäre `offen`. -/
theorem frage_fortsetzung_zu_spaet :
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 25⟩ ⟨2026, 11, 4⟩ = .nein ∧
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 25⟩ ⟨2026, 11, 1⟩ = .offen ∧
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 25⟩ ⟨2026, 11, 2⟩ = .offen ∧
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 25⟩ ⟨2026, 10, 31⟩ = .ja := by decide +kernel

open HG.Erloeschen in
/-- **Frage:** Ich habe nach vier Semestern im Bachelorstudium nur 15 ECTS-Punkte. Erlischt meine Zulassung?
    **Antwort:** Ja, wenn ich ab dem Wintersemester 2022/23 zugelassen wurde (§ 80 Abs 20 Z 6 HG), keine Behinderung nach § 3 BGStG habe und die 15 Punkte der Stand nach Ablauf der Nachfrist (31. Oktober bzw. 31. März) sind (§ 63a Abs 1, 2, 4 und 5, § 59 Abs 1 Z 2a HG); innerhalb der Nachfrist kann ich den fehlenden Punkt noch erbringen. Mit 16
    Punkten nein, auch wenn offen ist, ob eine Behinderung vorliegt. Mit 15 Punkten und offener Behinderungsfrage ist
    das Ergebnis „offen“. Wer früher zugelassen wurde, verliert die Zulassung aus diesem Grund nicht. -/
theorem frage_mindeststudienleistung :
    erloeschenStichtag .winter 2021 [false, false, false, false] [] .nein = .nein ∧
    erloeschenMindest 4 15 .nein = .ja ∧ erloeschenMindest 4 16 .nein = .nein ∧
    erloeschenMindest 4 16 .offen = .nein ∧ erloeschenMindest 4 15 .offen = .offen := by decide

open HG.Zulassung in
/-- **Frage:** Meine Zulassung zum Lehramtsstudium ist erloschen, weil ich eine Prüfung auch bei der letzten
    zulässigen Wiederholung nicht bestanden habe. Darf ich mich an derselben Pädagogischen Hochschule wieder zulassen lassen? **Antwort:** Nein für Studien,
    bei denen dieselbe Prüfung verpflichtend vorgesehen ist (§ 52 Abs 6 Satz 1 HG); für Studien ohne diese
    Prüfung sperrt Abs 6 nicht, die anderen Voraussetzungen (Abs 1 und 2) müssen aber erfüllt sein. Zu einer anderen
    Pädagogischen Hochschule sagt Satz 1 nichts. -/
theorem frage_neuzulassung_nach_wiederholung :
    neuzulassung .letzteWiederholung ⟨true, true, .nein, false, true⟩ = .gesperrt ∧
    neuzulassung .letzteWiederholung ⟨true, false, .nein, false, true⟩ = .keineSperre := by decide

open HG.Anerkennung in
/-- **Frage:** Ich habe an einer Handelsakademie Prüfungen im Umfang von 60 ECTS und aus meiner Berufserfahrung
    Kompetenzen im Umfang von 40 ECTS. Kann die Pädagogische Hochschule alles anerkennen? **Antwort:** Nein: Nach
    § 56 Abs 4 Z 6 HG sind die beiden Arten zusammen nur bis 90 ECTS anzuerkennen (jede für sich bis 60); 60 und 30
    wären zulässig. -/
theorem frage_anerkennung_hoechstausmass :
    hoechstausmassEingehalten ⟨60, 40⟩ = false ∧ hoechstausmassEingehalten ⟨60, 30⟩ = true := by decide

end AustrianLawLean.Fragen.PaedagogischeHochschule
