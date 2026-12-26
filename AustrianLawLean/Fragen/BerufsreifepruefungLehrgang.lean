import AustrianLawLean.BRPG.Widerspruch
import AustrianLawLean.BRPG.Lehrgang
import AustrianLawLean.BRPG.Gebuehren
import AustrianLawLean.BRPG.Kommission
import AustrianLawLean.BRPG.Uebergang

/-!
# Fragen: Berufsreifeprüfung (Widerspruch, Lehrgänge, Gebühr, Ansuchen, Wiederholung)

Beispielfragen an die Module `BRPG/Widerspruch.lean`, `BRPG/Lehrgang.lean`, `BRPG/Gebuehren.lean`,
`BRPG/Kommission.lean` und `BRPG/Uebergang.lean` (Berufsreifeprüfungsgesetz, Fassung vom 26. Dezember 2026). Die
Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsreifepruefungLehrgang

open AustrianLawLean.Grundlagen

/-! ## Widerspruch -/

open AustrianLawLean.BRPG.Widerspruch in
/-- **Frage:** Sie erfahren in Österreich am Montag, 1. März 2027, mündlich und mit Belehrung, dass Sie eine
    Teilprüfung der Berufsreifeprüfung nicht bestanden haben. Genügt am Dienstag eine E-Mail an den Vorsitzenden?
    **Antwort:** Nein. In Österreich muss der Widerspruch schriftlich sein, E-Mail ist aber ausdrücklich
    ausgeschlossen. -/
theorem frage_widerspruch_email :
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .email, ⟨2027, 3, 2⟩, true⟩ = .formUngueltig := by
  decide +kernel

open AustrianLawLean.BRPG.Widerspruch in
/-- **Frage:** Sie erfahren in Österreich am 1. März 2027 mündlich und mit Belehrung, dass Sie eine Teilprüfung der
    Berufsreifeprüfung nicht bestanden haben. Ist Ihr Brief an den Vorsitzenden noch rechtzeitig, wenn Sie ihn am 15.
    März zur Post geben?
    **Antwort:** Ja, nach den österreichischen Fristregeln des Schulrechts. Sie haben zwei Wochen statt der sonst
    üblichen fünf Tage, und der Postlauf zählt nicht. Geben Sie den Brief erst am 16. März auf, ist er zu spät. -/
theorem frage_widerspruch_zwei_wochen :
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .brief, ⟨2027, 3, 15⟩, true⟩ = .zulaessig ∧
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .brief, ⟨2027, 3, 16⟩, true⟩ = .verspaetet := by
  decide +kernel

open AustrianLawLean.BRPG.Widerspruch in
/-- **Frage:** Sie haben in Österreich die Abschlussprüfung Ihres Vorbereitungslehrgangs zur Berufsreifeprüfung nicht
    bestanden. Können Sie dagegen Widerspruch wie gegen eine Teilprüfung erheben?
    **Antwort:** Nein. Das österreichische Bundesverwaltungsgericht sieht diese Abschlussprüfung nicht als Teilprüfung
    vor der Kommission der Berufsreifeprüfung an. -/
theorem frage_widerspruch_lehrgang :
    zulaessigkeit (.schriftlich ⟨2027, 3, 1⟩) ⟨.lehrgangsAbschluss, .brief, ⟨2027, 3, 2⟩, true⟩ = .keinWiderspruch := by
  decide +kernel

open AustrianLawLean.BRPG.Widerspruch in
/-- **Frage:** Sie erfahren in Österreich am 1. März 2027 nur mündlich und ohne Belehrung, dass Sie eine Teilprüfung
    der Berufsreifeprüfung nicht bestanden haben. Ist Ihr Widerspruch drei Wochen später sicher zu spät?
    **Antwort:** Offen. Warten Sie nicht. In einem Fall kam der Widerspruch am Tag nach der nachgeholten Belehrung;
    das österreichische Bundesverwaltungsgericht nannte ihn fristgerecht, ohne das zu begründen. -/
theorem frage_widerspruch_ohne_belehrung :
    rechtzeitig (.muendlich ⟨2027, 3, 1⟩ false) ⟨2027, 3, 22⟩ = .offen := by decide +kernel

/-! ## Lehrgänge -/

open AustrianLawLean.BRPG.Lehrgang in
/-- **Frage:** Sie haben ein Studium, das zum Unterricht an höheren Schulen befähigt, aber keine Befähigung für
    berufsbildende höhere Schulen, und ein Jahr Erfahrung als Vortragende. Dürfen Sie in Österreich in einem
    anerkannten Lehrgang Mathematik prüfen?
    **Antwort:** Nein. Mit diesem Weg dürfen Sie in Österreich dort Mathematik unterrichten, aber nicht prüfen. -/
theorem frage_vortragen_und_pruefen :
    geeignet ⟨2026, 12, 26⟩ (musterStudium .vortragende 12) = .ja ∧
    geeignet ⟨2026, 12, 26⟩ (musterStudium .pruefer 12) = .nein := by decide

open AustrianLawLean.BRPG.Lehrgang in
/-- **Frage:** Sie leiten in Österreich einen Lehrgang zur Berufsreifeprüfung, und die Abschlussprüfung ist am 14.
    Juni 2027. Reicht es, die Person für den Vorsitz am 12. März vorzuschlagen?
    **Antwort:** Ja. In Österreich ist der 12. März sicher rechtzeitig, der 16. März wäre zu spät. Am 15. März ist es
    offen, weil die Frist an einem Wochenende endet und eine Verschiebung nicht geregelt ist. -/
theorem frage_vorsitz_vorschlag :
    vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 12⟩ = .ja ∧ vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 15⟩ = .offen ∧
    vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-! ## Gebühr und Wiederholung -/

open AustrianLawLean.BRPG.Gebuehren in
/-- **Frage:** Sie legen in Österreich eine Teilprüfung der Berufsreifeprüfung in einem Lehrgang ab. Zahlen Sie
    dieselbe Prüfungsgebühr wie an der öffentlichen Schule?
    **Antwort:** Nein. In Österreich zahlen Sie im Lehrgang nur die Gebühr für den Vorsitz, an der Schule die Gebühren
    der Prüfungskommission. Wie hoch sie sind, steht im Prüfungstaxengesetz. -/
theorem frage_gebuehr_lehrgang :
    gebuehr ⟨2027, 1, 15⟩ .lehrgang musterTaxen = some 1500 ∧
    gebuehr ⟨2027, 1, 15⟩ .oeffentlicheSchule musterTaxen = some 4200 := by decide

open AustrianLawLean.BRPG.Uebergang in
/-- **Frage:** Sie sind in Österreich bei der Berufsreifeprüfung dreimal durchgefallen, zuletzt im Juni 2015. Durften
    Sie im Jänner 2016 ein drittes Mal wiederholen?
    **Antwort:** Offen. Früher gab es in Österreich zwei Wiederholungen, seit der Änderung drei. Die neue Regel gilt
    für Prüfungen ab dem 1. September 2015. -/
theorem frage_alter_antritt :
    wiederholung false 3 ⟨2015, 6, 15⟩ ⟨2016, 1, 15⟩ = .offen := by decide

open AustrianLawLean.BRPG.Kommission in
/-- **Frage:** Sie sind in Österreich schon zur Berufsreifeprüfung zugelassen und ziehen in eine andere Stadt. Dürfen
    Sie die Prüfungskommission wechseln?
    **Antwort:** Nein. In Österreich ist nach der Zulassung kein Wechsel der Prüfungskommission mehr möglich. -/
theorem frage_kommissionswechsel : wechselZulaessig ⟨2027, 1, 15⟩ true = some false := by decide

open AustrianLawLean.BRPG.Kommission in
/-- **Frage:** Sie suchen in Österreich um Zulassung zur Berufsreifeprüfung an, haben Ihre Lehre aber noch nicht
    abgeschlossen. Ist Ihr Ansuchen vollständig, wenn sonst alles angegeben ist?
    **Antwort:** Offen. Einzelne Teilprüfungen dürfen Sie in Österreich schon vor dem Abschluss ablegen. Das Gesetz
    verlangt aber, dass schon das Ansuchen den Nachweis der Voraussetzungen enthält. -/
theorem frage_ansuchen_vor_abschluss :
    vollstaendig { musterAnsuchen with nachweisVoraussetzungen := false, ausbildungAbgeschlossen := false } = .offen := by
  decide

end AustrianLawLean.Fragen.BerufsreifepruefungLehrgang
