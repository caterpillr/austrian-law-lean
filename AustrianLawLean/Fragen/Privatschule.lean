import AustrianLawLean.PrivSchG.Schulerhalter
import AustrianLawLean.PrivSchG.Errichtung
import AustrianLawLean.PrivSchG.Oeffentlichkeitsrecht
import AustrianLawLean.PrivSchG.Novelle2027

/-!
# Fragen: Eine Privatschule gründen und führen (PrivSchG)

Beispielfragen an die Module `PrivSchG/Schulerhalter.lean`, `PrivSchG/Errichtung.lean`, `PrivSchG/Oeffentlichkeitsrecht.lean` und
`PrivSchG/Novelle2027.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module) und beginnen mit Ja, Nein oder Offen.
Die Daten und Zahlen in den Beispielen sind Annahmen der Frage. Wertungen wie „sittlich verlässlich“ sind in den Beispielen
entschieden, wo es dabei steht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Privatschule

/-! ## Wer darf eine Privatschule erhalten? -/

open PrivSchG.Schulerhalter in
/-- **Frage:** Eine Gemeinde will eine Privatschule errichten. Muss sie in sittlicher Hinsicht verlässlich sein?
    **Antwort:** Nein, nicht nach § 4 Abs 1 lit b PrivSchG: Gebietskörperschaften, gesetzlich anerkannte Kirchen und
    Religionsgesellschaften und sonstige Körperschaften des öffentlichen Rechts sind als Schulerhalter berechtigt, ohne dass
    der Wortlaut Verlässlichkeit oder fehlende nachteilige Auswirkungen nennt. Bei einem österreichischen Staatsbürger gehört
    beides dazu. Das gilt nur für die Person des Schulerhalters; Leiter, Räume und Anzeige bleiben zu prüfen. -/
theorem frage_gemeinde_schulerhalter :
    berechtigung (Schulerhalter.mk' .oeffentlichRechtlich false false false false) = some .ja ∧
    berechtigung (Schulerhalter.mk' .staatsbuerger false true true false) = some .offen := by
  decide

open PrivSchG.Schulerhalter in
/-- **Frage:** Die vorgesehene Leiterin einer Privatschule mit gesetzlich geregelter Schulartbezeichnung spricht Deutsch auf
    dem Niveau B 2. Genügt das?
    **Antwort:** Nein, nach § 5 Abs 1 lit d PrivSchG sind „zumindest“ die Kenntnisse des Referenzniveaus C 1 nachzuweisen (ein
    gleichwertiger Nachweis genügt auch). Leitet sie dagegen eine Schule ohne gesetzlich geregelte Schulartbezeichnung, entfällt
    nach dem letzten Satz des Absatzes 1 die Sprachpflicht. Im Beispiel: österreichische Staatsbürgerin, Eignung, Befähigung und
    fehlende Nachteile angenommen. -/
theorem frage_leiterin_sprache :
    leiterGeeignet { musterPerson with niveau := .b2 } musterSchule = .nein ∧
    leiterGeeignet { musterPerson with niveau := .b2 } { musterSchule with gesetzlicheSchulartbezeichnung := false } = .ja := by
  decide

/-! ## Anzeige und Untersagung -/

open PrivSchG.Errichtung in
/-- **Frage:** Der Schulerhalter zeigt die Errichtung am 15. März 2026 an und will am 14. Juni 2026 eröffnen. Ist die Anzeige
    rechtzeitig?
    **Antwort:** Nein: Nach § 7 Abs 1 PrivSchG (bis 31. 12. 2026) ist sie „mindestens drei Monate vor der beabsichtigten
    Eröffnung“ einzubringen, hier also nur für eine beabsichtigte Eröffnung frühestens am 15. Juni 2026 (Lesart: Monatsfrist
    vorwärts von der Anzeige). Bei beabsichtigter Eröffnung am 15. Juni wäre sie rechtzeitig. -/
theorem frage_anzeige_drei_monate :
    anzeigeRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 6, 14⟩ = false ∧ anzeigeRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = true := by
  decide

open PrivSchG.Errichtung in
/-- **Frage:** Die Schulbehörde meldet sich nach der Anzeige vom 15. März 2026 nicht. Darf der Schulerhalter am 16. Mai 2026
    eröffnen?
    **Antwort:** Ja, nach dem Wortlaut des § 7 Abs 2 Satz 2 PrivSchG (bis 31. 12. 2026): Die Behörde muss „binnen zwei Monaten ab
    dem Zeitpunkt der Einbringung“ untersagen, das ist bis 15. Mai 2026; danach „kann sie eröffnet werden“. Am 15. Mai selbst läuft die
    Frist noch. Eine erst am 16. Mai ergehende Untersagung kam nach dieser Frist. Ob die Dreimonatsfrist des Abs 1 (für die
    beabsichtigte Eröffnung erst ab 15. Juni rechtzeitig angezeigt) eine so frühe Eröffnung ausschließt, sagt der Wortlaut nicht
    ausdrücklich; das Modell folgt hier Abs 2 Satz 2 (Lesart, keine Rechtsprechung gefunden). -/
theorem frage_behoerde_schweigt :
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 5, 16⟩ = .eroeffnungMoeglich ∧
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 5, 15⟩ = .fristLaeuft ∧
    lage (some ⟨2026, 3, 15⟩) (some ⟨2026, 5, 16⟩) ⟨2026, 6, 1⟩ = .eroeffnungMoeglich := by
  decide

/-! ## Die Novelle ab 2027 -/

open PrivSchG.Novelle2027 in
/-- **Frage:** Ab 1. Jänner 2027 (die Novelle BGBl. I Nr. 31/2026 ist am 13. 12. 2026 noch nicht in Kraft): Wer die Errichtung am 1. März 2027 anzeigt und den Unterrichtsbetrieb am 1. Juli 2027
    aufnehmen will, ist die Anzeige rechtzeitig?
    **Antwort:** Nein: § 3 Abs 3 PrivSchG in der Fassung BGBl. I Nr. 31/2026 verlangt die Anzeige „mindestens sechs Monate vor der
    Aufnahme des Unterrichtsbetriebs“, hier also eine Aufnahme frühestens am 1. September 2027 (Lesart: Monatsfrist vorwärts).
    Nach der bis 31. 12. 2026 geltenden Frist von drei Monaten wäre die Anzeige rechtzeitig gewesen. -/
theorem frage_anzeige_sechs_monate :
    anzeigeRechtzeitigNeu ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = false ∧ anzeigeRechtzeitigNeu ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = true ∧
    PrivSchG.Errichtung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = true := by
  decide

/-! ## Subvention -/

open PrivSchG.Oeffentlichkeitsrecht in
/-- **Frage:** Eine private Volksschule mit Öffentlichkeitsrecht hat in einer Klasse 19 Schüler, an öffentlichen Schulen gleicher
    Art und Lage sind 20 üblich. Sind die Voraussetzungen des Bundes für eine Subvention zum Personalaufwand erfüllt?
    **Antwort:** Nein, nicht nach § 21 Abs 1 lit d PrivSchG: Die Schülerzahl darf nicht unter der üblichen Klassenschülerzahl
    liegen. Mit 20 Schülern wären die Voraussetzungen (bei bejahtem Bedarf, ohne Gewinnabsicht und mit den Aufnahmsbedingungen
    öffentlicher Schulen) erfüllt; ob die Subvention gewährt wird, steht dann noch im Ermessen des Bundes und unter dem Vorbehalt
    der Mittel des Bundesfinanzgesetzes. -/
theorem frage_klassenschuelerzahl :
    voraussetzungenSubvention { musterSubvention with klassenschuelerzahl := 19 } = .nein ∧
    voraussetzungenSubvention musterSubvention = .ja := by
  decide

end AustrianLawLean.Fragen.Privatschule
