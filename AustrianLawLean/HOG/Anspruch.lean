/-!
# Anspruch auf Heimopferrente (§ 1 HOG)

Fassung: RIS, Heimopferrentengesetz (Gesetzesnummer 20009898), Abfrage vom 14. Dezember 2026.
Stammfassung BGBl. I Nr. 69/2017; § 1 (`NOR40250784`), § 3 (`NOR40204774`),
§ 5 (`NOR40206248`).

Zitate (Auszüge, wörtlich):
* **§ 1 Abs 1 HOG:** „Personen, die eine Entschädigungsleistung wegen nach dem 9. Mai 1945 bis zum
  31. Dezember 1999 erlittener Gewalt im Rahmen einer Unterbringung in Kinder- oder Jugendheimen, als
  Kinder oder Jugendliche in Kranken-, Psychiatrie- und Heilanstalten beziehungsweise in vergleichbaren
  Einrichtungen [...] oder in Pflegefamilien [...] erhalten haben, haben ab dem Zeitpunkt und für die
  Dauer der Zuerkennung einer Eigenpension, spätestens aber mit Beginn des Monats, der auf die Erreichung
  des Regelpensionsalters (§§ 253 und 617 Abs. 11 ASVG) folgt, Anspruch auf eine monatliche
  Rentenleistung nach diesem Bundesgesetz.“
* **§ 1 Abs 2 HOG** (Auszug): „Personen, die eine Eigenpension beziehen oder das Regelpensionsalter
  erreicht haben, aber kein Ansuchen auf eine Entschädigung [...] gestellt haben, oder deren Ansuchen
  nicht entsprochen wurde, erhalten die Rentenleistung unter den sonstigen Voraussetzungen des Abs. 1,
  wenn sie wahrscheinlich machen, dass sie nach dem 9. Mai 1945 bis zum 31. Dezember 1999 in einem der
  genannten Heime oder in Pflegefamilien Opfer eines vorsätzlichen Gewaltdeliktes im Sinne des
  Strafgesetzbuches – StGB, BGBl. Nr. 60/1974, in der geltenden Fassung, wurden.“
* **§ 1 Abs 3 HOG** (Auszug): Personen, die laufende Geldleistungen nach den Mindestsicherungsgesetzen
  der Länder beziehen und wegen einer auf Dauer festgestellten Arbeitsunfähigkeit vom Einsatz der
  Arbeitskraft befreit sind, „sind Beziehern einer Eigenpension ebenso gleichgestellt“ (weitere Fälle
  des Abs 3 und Abs 3a nicht modelliert).
* **§ 1 Abs 4 HOG** (Auszug): „Ebenso gleichgestellt sind Personen, die wahrscheinlich machen, dass sie als Kinder oder Jugendliche nach dem 9. Mai 1945 bis zum 31. Dezember 1999 bei Unterbringung in Kranken-, Psychiatrie- und Heilanstalten beziehungsweise in diesen vergleichbaren Einrichtungen [...] Opfer eines vorsätzlichen Gewaltdeliktes im Sinne des Strafgesetzbuches – StGB, [...] wurden.“
* **§ 5 Abs 1 Satz 2 und 3 HOG:** „Wird sie innerhalb eines Jahres ab dem Inkrafttreten dieses
  Bundesgesetzes beantragt, gebührt sie bei Zutreffen der Voraussetzungen ab dem Inkrafttreten dieses
  Bundesgesetzes. Bei späterer Antragstellung ist die Rentenleistung mit dem auf die Antragstellung
  folgenden Monat zu erbringen.“

## Rechtsprechung

Abfrage `ris.py judikatur "HOG §1" --text` (Justiz; Vwgh: keine Treffer). Der VfGH hat zu § 1 den Parteienantrag G 96/2019
(11. Juni 2019, ECLI:AT:VFGH:2019:G96.2019) mangels Präjudizialität zurückgewiesen; die Volltextsuche dort ergab außerdem
G 189/2018 (§ 5 Abs 6) und G 209/2021 (§ 5 Abs 1, siehe `HOG/Verfahren.lean`). Drei Rechtssätze
des OGH zu § 1 HOG, die über den Wortlaut hinausgehen:
* **RS0143764** (OGH 19. 5. 2026, 10 ObS 41/26s, ECLI:AT:OGH0002:2026:RS0143764): »Der Anspruch auf eine
  Rentenleistung nach dem Heimopferrentengesetz hängt auch für die in § 1 Abs 4 HOG genannten Personen davon
  ab, dass sie nicht im Erwerbsleben stehen, also das Regelpensionsalter erreicht haben, eine Eigenpension
  beziehen oder Beziehern einer Eigenpension gemäß § 1 Abs 3 oder 3a HOG gleichgestellt sind.« Das Modell
  verlangt die Pensionsvoraussetzung daher auch für Abs 4 (`pensionErfuellt`).
* **RS0133504** (OGH 19. 1. 2021, 10 ObS 148/20t u. a., ECLI:AT:OGH0002:2021:RS0133504): »Das für den
  Anspruch auf eine Heimopferrente erforderliche Tatbestandsmerkmal „im Rahmen einer Unterbringung“ nach
  § 1 Abs 1 HOG ist im Falle einer Klägerin, die als „Lehrling“ in einem Kloster beschäftigt war und während
  ihrer Beschäftigung dort in einem Knabeninternat untergebracht war, nicht erfüllt.« Das ist eine
  Anwendung auf einen Sachverhalt; das Modell kennt die Unterbringung nur als Ort (`Ort`).
* **RS0133915** (OGH 25. 1. 2022, 10 ObS 103/21a, ECLI:AT:OGH0002:2022:RS0133915): Ein Schadenersatzanspruch
  gegen den Schädiger steht dem Anspruch auf Heimopferrente nicht entgegen. Nicht modelliert (kein Feld).

Keine Rechtsauskunft. Siehe README.

## Befunde

* `pensionErfuellt`: Die Pensionsvoraussetzung gilt für alle drei Wege (Entschädigung, Nachweis, Abs 4).
* `nachweis_genuegt_ohne_entschaedigung`: Ohne Entschädigung reicht der Nachweis der Gewalt (Abs 2 und 4);
  der Anspruch hängt dann nur noch an Zeitraum, Ort und Pension. Mit Entschädigung trägt Abs 1 allein
  (`gewaltGrundlage` ist eine Disjunktion; dazu gibt es kein eigenes Theorem).
* Klinikunterbringung als Erwachsener (`Ort.sonstige`, Beispiel nach `zeitraum_grenzen`): kein Anspruch, auch mit
  Gewalt; `Ort.klinikAlsKind` ist ein eigener Konstruktor.
* `zeitraum_grenzen`: Der 9. Mai 1945 und der 1. Jänner 2000 sind nicht erfasst, der 10. Mai 1945 und der
  31. Dezember 1999 sind erfasst.

## Nicht modelliert

* Die Anrechnung eines VOG-Ersatzes und die Neubemessung (§ 2 Abs 1 Satz 2), die Steuer- und
  Sozialversicherungsfreiheit (§ 2 Abs 1 Satz 4 und 5), Zuständigkeiten (§§ 3, 4).
  Siehe `HOG/Rente.lean` für Betrag und Ruhen, `HOG/Verfahren.lean` für Rückforderungen (§ 9).
* Die Folgen verweigerter Mitwirkung (§ 5 Abs 4 und 5) und der Beginn der Leistung (§ 5 Abs 1) stehen in
  `HOG/Verfahren.lean`, nicht in diesem Modul.
* Welche Einrichtungen „vergleichbar“ oder „entsprechend“ sind (§ 1 Abs 1 und 4), prüft das Modell nicht: Der Aufrufer
  wählt `Ort.vergleichbar`, wenn er die Einrichtung dazu zählt; `Ort.sonstige` ist eine Einrichtung, die nicht dazugehört.
* Die Tatsachenfrage „wahrscheinlich gemacht“ (Abs 2 und 4) ist ein Eingabefeld, keine Beweiswürdigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 HOG, OGH RS0143764, RS0133504, RS0133915 | `anspruchDemGrunde`, `nachweis_genuegt_ohne_entschaedigung`, `zeitraum_grenzen`

namespace AustrianLawLean.HOG.Anspruch

/-- Datum als Zahl JJJJMMTT (Kodierung; Vergleiche wie auf Kalendertagen). -/
abbrev Datum := Nat

/-- Ort der Unterbringung. `klinikAlsKind` steht für Kranken-, Psychiatrie- oder Heilanstalten
als Kind oder Jugendlicher (§ 1 Abs 1 und 4); `vergleichbar` für die diesen vergleichbaren oder entsprechenden
Einrichtungen des § 1 Abs 1 und 4 (der Gebietskörperschaften, Gemeindeverbände oder Kirchen, private Einrichtungen nur,
sofern sie funktional für einen Jugendwohlfahrtsträger tätig wurden; ob eine Einrichtung dazugehört, ist eine Wertung,
die der Aufrufer trifft); `sonstige` für alles, was nicht genannt ist. -/
inductive Ort where
  | heim
  | pflegefamilie
  | klinikAlsKind
  | vergleichbar
  | sonstige
  deriving DecidableEq, Repr

/-- Pensionsstatus (§ 1 Abs 1, Abs 3 und 3a). `gleichgestellt` steht für die Fälle des Abs 3 und 3a. -/
inductive Pension where
  | eigenpension
  | regelpensionsalter
  | gleichgestellt
  | keine
  deriving DecidableEq, Repr

/-- Tatsachen eines Antrags. Alle Felder sind Pflichtfelder; es gibt keine Voreinstellung. -/
structure Sachverhalt where
  /-- Datum der erlittenen Gewalt (JJJJMMTT). -/
  gewaltDatum : Datum
  ort : Ort
  pension : Pension
  /-- § 1 Abs 1: Entschädigungsleistung erhalten. -/
  entschaedigungErhalten : Bool
  /-- § 1 Abs 2 und Abs 4: Opfer eines vorsätzlichen Gewaltdeliktes wahrscheinlich gemacht. -/
  gewaltWahrscheinlich : Bool

/-- Beispielfälle: Felder in der Reihenfolge der Struktur. -/
def fall (d : Datum) (o : Ort) (p : Pension) (e w : Bool) : Sachverhalt :=
  ⟨d, o, p, e, w⟩

/-- § 1 Abs 1 Satz 1 HOG: Gewalt nach dem 9. Mai 1945 und bis zum 31. Dezember 1999. -/
def imZeitraum (s : Sachverhalt) : Bool :=
  decide (19450509 < s.gewaltDatum ∧ s.gewaltDatum ≤ 19991231)

/-- Die Unterbringung gehört zu einer der genannten Einrichtungen (§ 1 Abs 1 und 4). -/
def ortErfasst : Ort → Bool
  | .heim => true
  | .pflegefamilie => true
  | .klinikAlsKind => true
  | .vergleichbar => true
  | .sonstige => false

/-- Pensionsvoraussetzung (§ 1 Abs 1 Satz 1 und Abs 3; Rechtssatz RS0143764 auch für Abs 4). -/
def pensionErfuellt : Pension → Bool
  | .keine => false
  | _ => true

/-- § 1 Abs 1 (Entschädigung erhalten) oder Abs 2 und 4 (Gewalt wahrscheinlich gemacht). Ist eine
Entschädigung erhalten, braucht es den Nachweis nicht; ist keine erhalten, reicht der Nachweis. -/
def gewaltGrundlage (s : Sachverhalt) : Bool :=
  ortErfasst s.ort && (s.entschaedigungErhalten || s.gewaltWahrscheinlich)

/-- Anspruch dem Grunde nach (§ 1 HOG). -/
def anspruchDemGrunde (s : Sachverhalt) : Bool :=
  imZeitraum s && gewaltGrundlage s && pensionErfuellt s.pension

/-! ## Grenzen und Beispiele -/

/-- Der 9. Mai 1945 gehört nicht dazu, der 10. Mai 1945 schon; der 31. Dezember 1999 gehört dazu,
der 1. Jänner 2000 nicht. -/
theorem zeitraum_grenzen :
    imZeitraum (fall 19450509 .heim .eigenpension true false) = false ∧
    imZeitraum (fall 19450510 .heim .eigenpension true false) = true ∧
    imZeitraum (fall 19991231 .heim .eigenpension true false) = true ∧
    imZeitraum (fall 20000101 .heim .eigenpension true false) = false := by
  decide

/-- Beispiel (nicht leer): Heim, Gewalt 1975, Entschädigung erhalten, Regelpensionsalter erreicht. -/
example : anspruchDemGrunde (fall 19750301 .heim .regelpensionsalter true false) = true := by
  decide

/-- Beispiel: ohne Entschädigung, aber mit Nachweis der Gewalt in einer Pflegefamilie. -/
example : anspruchDemGrunde (fall 19850601 .pflegefamilie .eigenpension false true) = true := by
  decide

/-- Ohne Pensionsvoraussetzung kein Anspruch, auch nicht mit Entschädigung und Gewaltnachweis
(§ 1 Abs 1 Satz 1, Abs 4; RS0143764). -/
theorem ohne_pension_kein_anspruch (s : Sachverhalt) (h : s.pension = .keine) :
    anspruchDemGrunde s = false := by
  simp [anspruchDemGrunde, pensionErfuellt, h]

/-- Nachweis genügt ohne Entschädigung: Ist keine Entschädigung erhalten und die Gewalt wahrscheinlich
gemacht, hängt der Anspruch nur noch am Zeitraum, am Ort und an der Pension. -/
theorem nachweis_genuegt_ohne_entschaedigung (s : Sachverhalt)
    (he : s.entschaedigungErhalten = false) (hw : s.gewaltWahrscheinlich = true) :
    anspruchDemGrunde s = (imZeitraum s && ortErfasst s.ort && pensionErfuellt s.pension) := by
  simp [anspruchDemGrunde, gewaltGrundlage, he, hw]

/-- Weder Entschädigung noch Nachweis: kein Anspruch. -/
theorem ohne_entschaedigung_und_nachweis (s : Sachverhalt)
    (he : s.entschaedigungErhalten = false) (hw : s.gewaltWahrscheinlich = false) :
    anspruchDemGrunde s = false := by
  simp [anspruchDemGrunde, gewaltGrundlage, he, hw]

/-- Klinikunterbringung als Erwachsener: kein Anspruch, auch mit Nachweis (§ 1 Abs 4 nur als Kind). -/
example : anspruchDemGrunde (fall 19600101 .sonstige .eigenpension true true) = false := by
  decide

/-- Klinikunterbringung als Kind mit Nachweis (§ 1 Abs 4), Pensionsstatus nach § 1 Abs 3 (gleichgestellt). -/
example : anspruchDemGrunde (fall 19600101 .klinikAlsKind .gleichgestellt false true) = true := by
  decide

/-- Eine vergleichbare Einrichtung (§ 1 Abs 1 und 4), die der Aufrufer als solche einordnet, ist erfasst. -/
example : anspruchDemGrunde (fall 19700101 .vergleichbar .eigenpension false true) = true := by
  decide

/-- Erwerbstätig ohne Pensionsstatus: auch der Nachweis hilft nicht (RS0143764). -/
example : anspruchDemGrunde (fall 19700101 .heim .keine false true) = false := by
  decide

/-- Gewalt nach dem 31. Dezember 1999: kein Anspruch, auch mit Entschädigung und Pension. -/
example : anspruchDemGrunde (fall 20000301 .heim .regelpensionsalter true true) = false := by
  decide

end AustrianLawLean.HOG.Anspruch
