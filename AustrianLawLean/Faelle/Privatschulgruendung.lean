import AustrianLawLean.PrivSchG.Schulerhalter
import AustrianLawLean.PrivSchG.Errichtung
import AustrianLawLean.PrivSchG.Oeffentlichkeitsrecht
import AustrianLawLean.PrivSchG.Novelle2027

/-!
# Fall: Eine Elterninitiative gründet eine Privatschule (fiktiver Fall)

## Sachverhalt

Der Verein „Lernwerkstatt Waldviertel“ (ein fiktiver Name), ein inländischer Verein, dessen Vorstandsmitglieder österreichische
Staatsbürger und voll handlungsfähig sind, will zum Schuljahr 2026/27 eine Privatschule ohne gesetzlich geregelte
Schulartbezeichnung (nach einem Organisationsstatut) eröffnen. Als Leiterin ist eine Lehrerin vorgesehen, die österreichische
Staatsbürgerin ist und Deutsch auf dem Niveau B 2 nachweist. Der Verein zeigt die Errichtung der zuständigen Schulbehörde am
15. März 2026 an und will am 14. September 2026 eröffnen. Die Behörde meldet sich nicht. Ein Jahr später stellt sich die Frage nach
dem Öffentlichkeitsrecht (die Schule ist noch nicht lehrplanmäßig voll ausgebaut), und der Verein möchte wissen, was sich ab
1. Jänner 2027 ändert.

Ist der Verein als Schulerhalter berechtigt? Genügt das Deutsch der Leiterin? War die Anzeige rechtzeitig, und darf die Schule am
14. September 2026 eröffnen? Für wie lange kann das Öffentlichkeitsrecht verliehen werden? Was gilt für eine Anzeige am
1. März 2027, und bis wann muss eine bestehende Schule ohne Schulartbezeichnung und ohne Statut nach der Novelle handeln?

## Was der Fall zeigt

Der Fall führt durch die Module `PrivSchG/Schulerhalter.lean`, `PrivSchG/Errichtung.lean`, `PrivSchG/Oeffentlichkeitsrecht.lean` und
`PrivSchG/Novelle2027.lean`.

* **Schulerhalter:** Ein inländischer Verein, dessen Organe die Voraussetzungen der lit a erfüllen, ist nach § 4 Abs 1 lit c
  berechtigt, wenn „sittlich verlässlich“ und „keine nachteiligen Auswirkungen“ bejaht sind (`fall_verein_schulerhalter`); mit
  offenen Wertungen bleibt die Antwort offen (`fall_verein_offen`).
* **Leiterin:** Mit B 2 genügt das Deutsch an einer Schule mit gesetzlich geregelter Schulartbezeichnung nicht, an der
  Statutschule des Vereins, die keine gesetzlich geregelte Schulartbezeichnung führt, entfällt die Sprachpflicht nach § 5 Abs 1
  letzter Satz (erste Alternative; `fall_leiterin`). Als Lehrerin an derselben Schule bräuchte sie nach dem Wortlaut des Abs 4 lit c den Nachweis oder eine Nachsicht.
* **Anzeige und Eröffnung:** Die Anzeige vom 15. März 2026 ist für eine beabsichtigte Eröffnung am 14. September 2026 rechtzeitig
  (die Grenze der Anzeigefrist liegt bei einer beabsichtigten Eröffnung am 15. Juni); die Untersagungsfrist endete am 15. Mai, ab
  16. Mai ist die Eröffnung nach dem Wortlaut des § 7 Abs 2 Satz 2 möglich (Lesart (4) der Datei `Errichtung.lean`; `fall_anzeige`).
* **Öffentlichkeitsrecht:** Solange die Schule nicht lehrplanmäßig voll ausgebaut ist, gilt es höchstens für ein Schuljahr (§ 15
  Satz 1; `fall_dauer`). Als Statutschule müssen für die Verleihung alle Voraussetzungen des § 14 Abs 2 bejaht sein (`fall_verleihung`).
* **Novelle (am 13. 12. 2026 noch nicht in Kraft):** Eine Anzeige am 1. März 2027 für den 1. Juli 2027 genügte der Dreimonatsfrist, nicht der neuen Sechsmonatsfrist; eine
  bestehende Schule ohne Schulartbezeichnung und Statut muss bis 1. September 2027 den Antrag stellen (`fall_novelle`).

## Verwendete Normen

§§ 2a, 4, 5, 7, 14, 15 PrivSchG (Fassung bis 31. 12. 2026), § 3 Abs 3 und § 27b Abs 3 PrivSchG in der Fassung BGBl. I Nr. 31/2026
(ab 1. 1. 2027, am 13. 12. 2026 noch nicht in Kraft).

## Nicht modelliert

Die Prüfung der Wertungen selbst (sie sind angenommen), das Verfahren vor der Behörde, die Subvention (§§ 17 bis 21), das neue
Genehmigungsverfahren (§ 7 neu) und die Frage, ob die Schulbehörde die Eröffnung in der laufenden Frist verhindern könnte.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Privatschulgruendung

open PrivSchG.Schulerhalter PrivSchG.Errichtung PrivSchG.Oeffentlichkeitsrecht PrivSchG.Novelle2027

/-- Der Verein als Schulerhalter: inländische juristische Person, Organe erfüllen lit a, Wertungen im Beispiel bejaht. -/
def verein : Schulerhalter := Schulerhalter.mk' .inlaendischeJP false true true false .ja .ja

/-- Die Leiterin: Staatsbürgerin, B 2, Wertungen im Beispiel bejaht. -/
def leiterin : Person := ⟨true, false, false, .b2, false, false, false, .ja, .ja, .ja⟩

/-- Die Schule des Vereins: ohne gesetzlich geregelte Schulartbezeichnung (Statutschule), mit erfüllbarer Schulpflicht und deutscher
    Unterrichtssprache (angenommen). -/
def statutSchule : Schule := ⟨false, true, false⟩

/-- Zum Vergleich: eine Schule mit gesetzlich geregelter Schulartbezeichnung. -/
def regelschule : Schule := ⟨true, true, false⟩

/-- Der Verein ist als Schulerhalter berechtigt (bei bejahten Wertungen). -/
theorem fall_verein_schulerhalter : berechtigung verein = some .ja := by decide

/-- Mit offenen Wertungen bleibt die Antwort offen. -/
theorem fall_verein_offen : berechtigung { verein with verlaesslich := .offen, keineNachteile := .offen } = some .offen := by
  decide

/-- Die Leiterin ist an der Statutschule geeignet, an einer Schule mit geregelter Schulartbezeichnung nicht (B 2 genügt nicht). -/
theorem fall_leiterin : leiterGeeignet leiterin statutSchule = .ja ∧ leiterGeeignet leiterin regelschule = .nein := by
  decide

/-- Die Anzeige vom 15. März 2026 ist für den 14. September 2026 rechtzeitig, die Frist der Behörde endet am 15. Mai, am 16. Mai ist
    die Eröffnung möglich, am 14. September 2026 ebenfalls. -/
theorem fall_anzeige :
    anzeigeRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 9, 14⟩ = true ∧ untersagungsfristEnde ⟨2026, 3, 15⟩ = ⟨2026, 5, 15⟩ ∧
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 5, 16⟩ = .eroeffnungMoeglich ∧
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 9, 14⟩ = .eroeffnungMoeglich := by
  decide

/-- Die Schule ist nicht voll ausgebaut: Das Öffentlichkeitsrecht kann nur für ein Schuljahr verliehen werden, auch bei bejahter
    Gewähr. -/
theorem fall_dauer : dauer false .ja = .einSchuljahr := by decide

/-- Als Statutschule sind für die Verleihung alle Voraussetzungen zu bejahen: Mit bejahten Wertungen ist das Öffentlichkeitsrecht zu
    verleihen, mit einem verneinten Unterrichtsmittel nicht. -/
theorem fall_verleihung :
    verleihungZuErteilen .keinerSchulartEntsprechend ⟨.ja, .offen, .ja, .ja, .ja, false⟩ = .ja ∧
    verleihungZuErteilen .keinerSchulartEntsprechend ⟨.ja, .offen, .ja, .ja, .nein, false⟩ = .nein := by
  decide

/-- Novelle: Eine Anzeige am 1. März 2027 für den 1. Juli 2027 genügte der Dreimonatsfrist, nicht der Sechsmonatsfrist; die
    Übergangsfrist für bestehende Schulen ohne Statut endet am 1. September 2027. -/
theorem fall_novelle :
    anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = true ∧ anzeigeRechtzeitigNeu ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = false ∧
    antragRechtzeitig ⟨2027, 9, 1⟩ = true ∧ antragRechtzeitig ⟨2027, 9, 2⟩ = false := by
  decide

end AustrianLawLean.Faelle.Privatschulgruendung
