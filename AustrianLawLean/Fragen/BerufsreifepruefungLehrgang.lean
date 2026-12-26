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
/-- **Frage:** Man hat mir am Montag, 1. März 2027, mündlich und mit Belehrung mitgeteilt, dass ich die Teilprüfung
    nicht bestanden habe. Reicht es, am Dienstag eine E-Mail an den Vorsitzenden zu schicken? **Antwort:** Nein. Der
    Widerspruch muss schriftlich sein, aber nicht per E-Mail (§ 71 Abs 1 SchUG, anzuwenden nach § 10 BRPG). -/
theorem frage_widerspruch_email :
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .email, ⟨2027, 3, 2⟩, true⟩ = .formUngueltig := by
  decide +kernel

open AustrianLawLean.BRPG.Widerspruch in
/-- **Frage:** Gleiche Mitteilung am 1. März 2027: Habe ich fünf Tage oder länger? Ist ein Brief, den ich am
    15. März zur Post an den Vorsitzenden gebe, noch rechtzeitig? **Antwort:** Ja, die Berufsreifeprüfung gibt zwei Wochen
    statt fünf Tage (§ 10 BRPG), und der Postlauf zählt nicht (§ 74 Abs 5 SchUG; Annahme des Modells,
    denn § 10 BRPG verweist nur auf §§ 70 und 71 SchUG). Erst am 16. März aufgegeben wäre er zu
    spät. -/
theorem frage_widerspruch_zwei_wochen :
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .brief, ⟨2027, 3, 15⟩, true⟩ = .zulaessig ∧
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .brief, ⟨2027, 3, 16⟩, true⟩ = .verspaetet := by
  decide +kernel

open AustrianLawLean.BRPG.Widerspruch in
/-- **Frage:** Kann ich gegen eine nicht bestandene Abschlussprüfung meines Vorbereitungslehrgangs Widerspruch nach
    § 10 BRPG erheben? **Antwort:** Nein. Das Bundesverwaltungsgericht (W111 2294156-2) sieht diese Prüfung nicht als
    Teilprüfung vor der Prüfungskommission der Berufsreifeprüfung. -/
theorem frage_widerspruch_lehrgang :
    zulaessigkeit (.schriftlich ⟨2027, 3, 1⟩) ⟨.lehrgangsAbschluss, .brief, ⟨2027, 3, 2⟩, true⟩ = .keinWiderspruch := by
  decide +kernel

open AustrianLawLean.BRPG.Widerspruch in
/-- **Frage:** Die Note wurde mir 2027 nur mündlich und ohne jede Belehrung gesagt. Ist mein Widerspruch nach drei
    Wochen sicher zu spät? **Antwort:** Offen. Der Wortlaut lässt die Frist mit der Verkündung beginnen, das
    Bundesverwaltungsgericht hat in einem solchen Fall aber einen viel späteren Widerspruch fristgerecht genannt, ohne
    das zu begründen. -/
theorem frage_widerspruch_ohne_belehrung :
    rechtzeitig (.muendlich ⟨2027, 3, 1⟩ false) ⟨2027, 3, 22⟩ = .offen := by decide +kernel

/-! ## Lehrgänge -/

open AustrianLawLean.BRPG.Lehrgang in
/-- **Frage:** Ich habe ein Studium, das zum Unterricht an höheren Schulen befähigt, und ein Jahr Erfahrung als
    Vortragende. Darf ich in einem anerkannten Lehrgang Mathematik unterrichten? Darf ich dort auch prüfen?
    **Antwort:** Ja für das Unterrichten, Nein für das Prüfen, wenn mir die Befähigung für berufsbildende höhere Schulen
    fehlt (§ 8 Abs 1a BRPG: der zweite Weg gilt nur „als Vortragende“). -/
theorem frage_vortragen_und_pruefen :
    geeignet ⟨2026, 12, 26⟩ (musterStudium .vortragende 12) = .ja ∧
    geeignet ⟨2026, 12, 26⟩ (musterStudium .pruefer 12) = .nein := by decide

open AustrianLawLean.BRPG.Lehrgang in
/-- **Frage:** Unser Termin für die Abschlussprüfung ist am 14. Juni 2027. Bis wann muss der Lehrgang die Person für den
    Vorsitz vorschlagen? Reicht der 12. März? **Antwort:** Ja, der 12. März reicht sicher; der 16. März wäre sicher zu
    spät. Dazwischen liegt ein Wochenende, für das die Verschiebung nicht geregelt ist. -/
theorem frage_vorsitz_vorschlag :
    vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 12⟩ = .ja ∧ vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 15⟩ = .offen ∧
    vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-! ## Gebühr und Wiederholung -/

open AustrianLawLean.BRPG.Gebuehren in
/-- **Frage:** Zahle ich für eine Teilprüfung im Lehrgang dieselbe Prüfungsgebühr wie an der öffentlichen Schule?
    **Antwort:** Nein. Im Lehrgang fällt nur die Taxe für den Vorsitz an, an der Schule die Taxen der Kommission (§ 11
    Abs 2 BRPG). Die Beträge stehen im Prüfungstaxengesetz; hier als Beispiel 15 und 42 Euro. -/
theorem frage_gebuehr_lehrgang :
    gebuehr ⟨2027, 1, 15⟩ .lehrgang musterTaxen = some 1500 ∧
    gebuehr ⟨2027, 1, 15⟩ .oeffentlicheSchule musterTaxen = some 4200 := by decide

open AustrianLawLean.BRPG.Uebergang in
/-- **Frage:** Ich bin dreimal durchgefallen, zuletzt im Juni 2015. Durfte ich im Jänner 2016 ein drittes Mal
    wiederholen? **Antwort:** Offen. Nach der alten Regel gab es zwei Wiederholungen, nach der neuen drei; § 12 Abs 11
    BRPG knüpft die neue an Prüfungen, die ab 1. September 2015 abgelegt wurden. -/
theorem frage_alter_antritt :
    wiederholung false 3 ⟨2015, 6, 15⟩ ⟨2016, 1, 15⟩ = .offen := by decide

open AustrianLawLean.BRPG.Kommission in
/-- **Frage:** Ich bin schon zugelassen und ziehe in eine andere Stadt. Darf ich die Prüfungskommission wechseln?
    **Antwort:** Nein, nach der Zulassung ist der Wechsel nicht mehr zulässig (§ 4 Abs 5 BRPG). -/
theorem frage_kommissionswechsel : wechselZulaessig ⟨2027, 1, 15⟩ true = some false := by decide

open AustrianLawLean.BRPG.Kommission in
/-- **Frage:** Ich suche um Zulassung an, habe aber meine Lehre noch nicht abgeschlossen. Ist das Ansuchen vollständig,
    wenn ich sonst alles angegeben habe? **Antwort:** Offen. § 4 Abs 3 BRPG erlaubt Teilprüfungen vor dem Abschluss,
    § 4 Abs 2 Z 1 verlangt aber den Nachweis schon im Ansuchen. -/
theorem frage_ansuchen_vor_abschluss :
    vollstaendig { musterAnsuchen with nachweisVoraussetzungen := false, ausbildungAbgeschlossen := false } = .offen := by
  decide

end AustrianLawLean.Fragen.BerufsreifepruefungLehrgang
