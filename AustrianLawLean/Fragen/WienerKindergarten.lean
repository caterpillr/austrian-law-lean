import AustrianLawLean.WrKGG.Gruppen
import AustrianLawLean.WrKGG.Personal
import AustrianLawLean.WrKGG.Betrieb

/-!
# Fragen: Wiener Kindergartengesetz

Beispielfragen an die Module zum Wiener Kindergartengesetz (`WrKGG/Gruppen.lean`, `WrKGG/Personal.lean`, `WrKGG/Betrieb.lean`). Die
Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienerKindergarten

/-! ## Wiener Kindergarten: Aufnahme, Leitung, Personal und Elternabend -/

open WrKGG.Gruppen in
/-- **Frage:** Mein Sohn wird am 15. November 2026 drei Jahre alt. Kann er schon am 15. August 2026, also genau drei Monate vorher, in eine Kindergartengruppe aufgenommen werden? Und am 14. August 2026?
    **Antwort:** Offen für den 15. August: Nach § 3 Abs 1 Z 3 WKGG ist die Aufnahme möglich, wenn das Kind das dritte Lebensjahr „innerhalb von 3 Monaten ab Aufnahme“ vollendet, aber nur, wenn das „für das Kindeswohl und die bestmögliche Förderung und Entwicklung eines Kindes vorteilhaft ist“; diese Wertung lässt das Modell offen (bejaht ist die Aufnahme zulässig, verneint nicht). Nein für den 14. August: Dann liegt der dritte Geburtstag mehr als drei Monate nach der Aufnahme. -/
theorem frage_fruehaufnahme :
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .offen = .offen ∧
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .ja = .zulaessig ∧
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 14⟩ .ja = .unzulaessig := by
  decide

open WrKGG.Gruppen in
/-- **Frage:** Ein privater Kindergarten hat drei Gruppen, und der Träger übernimmt einen Teil der Leitungsaufgaben. Genügen der Leiterin 17 Wochenstunden? Und 18?
    **Antwort:** Nein für 17, Ja für 18: Bei drei Gruppen verlangt § 3a Abs 4 WKGG 25 Stunden, übernimmt der Träger Aufgaben, darf das Soll nach Abs 5 „um bis zu 30 %“ unterschritten werden, also nicht unter 17,5 Stunden. Annahme: Es zählen drei Gruppen im Sinn des Abs 4 (der Wortlaut sagt „Kindergartengruppen“). Ab sieben Gruppen gilt diese Kürzung nicht mehr. -/
theorem frage_leitungsstunden :
    ausreichend 3 17 true = some false ∧ ausreichend 3 18 true = some true := by
  decide

open WrKGG.Betrieb in
/-- **Frage:** In unserem Kindergarten sind 24 Kinder. Die Eltern von sechs Kindern verlangen schriftlich einen Elternabend. Muss die Leiterin ihn einberufen? Und wenn es nur fünf Familien sind?
    **Antwort:** Ja bei sechs, Nein bei fünf: Die Erziehungsberechtigten von „mindestens einem Viertel der Kinder“ müssen es verlangen (§ 4 Abs 4 WKGG), das sind bei 24 Kindern sechs. Der Termin muss innerhalb der nächsten drei Betriebswochen liegen. Annahme: Es zählen die Kinder, nicht die einzelnen Erziehungsberechtigten. -/
theorem frage_elternabend :
    elternabendPflicht 24 6 = true ∧ elternabendPflicht 24 5 = false ∧ elternabendRechtzeitig 3 = true := by
  decide

open WrKGG.Personal in
/-- **Frage:** Der Träger setzt im Juni 2026 eine Assistenzpädagogin, die 16 Unterrichtseinheiten Fortbildung hat, an Stelle einer Elementarpädagogin ein, und zeigt das der Behörde am 15. Juni 2026 an. Bis wann darf sie so eingesetzt werden? Und bei Anzeige am 1. September 2026?
    **Antwort:** Bis 31. August 2026 und im zweiten Fall bis 31. August 2027: Der Einsatz darf nach § 3b Abs 5 WKGG „längstens bis zum Ablauf des Kindergartenjahres“ erfolgen, in dem er angezeigt wird; das Kindergartenjahr läuft vom 1. September bis 31. August (§ 4 Abs 2). Die Behörde hat den Einsatz nur zu untersagen, wenn die Voraussetzungen des § 3b Abs 2 und 3 fehlen: hier liegt die Ausbildung nach § 3 Abs 2 Z 7 vor, und 16 Einheiten genügen (`untersagungsPflicht` ist `false`). -/
theorem frage_assistenzpaedagogin :
    kindergartenjahrEnde ⟨2026, 6, 15⟩ = ⟨2026, 8, 31⟩ ∧ kindergartenjahrEnde ⟨2026, 9, 1⟩ = ⟨2027, 8, 31⟩ ∧
    untersagungsPflicht .elementar nurAssistenz = false := by
  decide

open WrKGG.Betrieb in
/-- **Frage:** Ein Kind mit ärztlicher Diagnose und besonderem Betreuungsbedarf soll in die Hortgruppe. Geht das als Betreuung nach § 3c?
    **Antwort:** Nein: § 3c Abs 1 WKGG nennt nur die Gruppen nach § 3 Abs 1 Z 1 lit a, b, d und e, nicht die Hortgruppe (lit c); für den Hort sind Integrationsgruppen mit drei bis sechs Kindern mit Behinderung vorgesehen (§ 3 Abs 1 Z 2 lit a). Annahme: Die Tatsachen (Diagnose, rechtzeitige Anzeige am 14. Tag nach der Kenntnis, Inklusionskonzept) liegen vor. -/
theorem frage_hort_inklusion :
    inklusionPruefung { beispiel with art := .hort } .ja = .nichtErfuellt ∧
    inklusionPruefung { beispiel with art := .kindergarten } .ja = .erfuellt := by
  decide

end AustrianLawLean.Fragen.WienerKindergarten
