import AustrianLawLean.EMRK.Eingriff

/-!
# Grundrechte des Staatsgrundgesetzes (Art 2, 5, 6, 12, 13 StGG)

Fassung: RIS, 4. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der
Staatsbürger (Gesetzesnummer 10000006): Art 2 `NOR12000059`, Art 5 `NOR12000061`, Art 6
`NOR12000062`, Art 12 `NOR12000052`, Art 13 `NOR12000053`.

* **Art 2 StGG:** „Vor dem Gesetze sind alle Staatsbürger gleich.“
* **Art 5 StGG:** „Das Eigenthum ist unverletzlich. Eine Enteignung gegen den Willen des Eigenthümers
  kann nur in den Fällen und in der Art eintreten, welche das Gesetz bestimmt.“
* **Art 6 StGG Abs 1:** „Jeder Staatsbürger kann an jedem Orte des Staatsgebietes seinen Aufenthalt
  und Wohnsitz nehmen, Liegenschaften jeder Art erwerben und über dieselben frei verfügen, sowie
  unter den gesetzlichen Bedingungen jeden Erwerbszweig ausüben.“
* **Art 12 StGG:** „Die österreichischen Staatsbürger haben das Recht, sich zu versammeln und Vereine
  zu bilden. Die Ausübung dieser Rechte wird durch besondere Gesetze geregelt.“
* **Art 13 StGG:** „Jedermann hat das Recht, durch Wort, Schrift, Druck oder durch bildliche
  Darstellung seine Meinung innerhalb der gesetzlichen Schranken frei zu äußern.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "StGG Art2" --gericht Vfgh` und die Rechtssätze zu Art 5 und 11
aus der Abfrage zu `EMRK Art11`):

* **Gleichheit (Art 2 StGG):** Der VfGH prüft am „Sachlichkeitsgebot“: Eine Regelung ist nicht
  gleichheitswidrig, wenn „keine Bedenken im Hinblick auf das Sachlichkeitsgebot bestehen“ (Rechtssatz
  zu § 10 Z 1a RATG, Abfrage vom 4. 12. 2026). Dass Art 2 StGG und Art 7 B-VG nach Lehre und
  Rechtsprechung dasselbe Sachlichkeitsgebot tragen, ist hier **Lehre**; das Modell verwendet nur die
  Prüffrage „sachlich gerechtfertigt?“ als Parameter.
* **Eigentum (Art 5 StGG):** VfGH G127/2024 ua (ECLI:AT:VFGH:2025:G127.2024) im Leitsatz: „keine
  Verletzung im Recht auf Unverletzlichkeit des Eigentums auf Grund der im öffentlichen Interesse
  liegenden Eigentumsbeschränkung und der Verhältnismäßigkeit des Eingriffs“. Das Erfordernis
  „öffentliches Interesse“ steht nicht im Wortlaut von Art 5 und folgt hier aus dieser Rechtsprechung.
* **Versammlung (Art 12 StGG):** VfGH E3792/2023 (ECLI:AT:VFGH:2024:E3792.2023) nennt Art 12 StGG
  gemeinsam mit Art 11 EMRK unter den geprüften Normen; die Prüfung folgt in der Sache Art 11 EMRK
  (siehe `Faelle/Versammlung.lean`; ob eine Zusammenkunft eine „Versammlung“ ist: `VersG/Begriff.lean`, die
  Meinungsäußerung auf der Straße ohne Versammlung: `StVO/Verkehrsfremd.lean` und Fall 7.13,
  `Faelle/Einzelkundgebung.lean`). **Analogie:** Das Modell wendet auf Art 5, 6, 12 und 13 StGG
  dasselbe Schema wie auf Art 8, 10, 11 EMRK an, mit dem „öffentlichen Interesse“ als einzigem Ziel.

## Befunde

* **Staatsbürger-Rechte (`staatsbuerger_rechte`, Beispiel `art12_gilt_nur_fuer_staatsbuerger`):**
  Art 12 StGG und Art 6 StGG sprechen von „Staatsbürgern“; für jeden Sachverhalt mit eröffnetem
  Schutzbereich ist ein Nicht-Staatsbürger bei beiden `nichtBetroffen`, bei Art 5 und Art 13 ändert
  die Staatsbürgerschaft nichts; Art 11 EMRK („Alle Menschen“) und Art 13 StGG („Jedermann“) gelten
  für alle.
  Ein Drittstaatsangehöriger ist bei einer Versammlungsuntersagung vom Schutzbereich des Art 12 StGG
  nicht erfasst (`nichtBetroffen`), wohl aber von Art 11 EMRK (`art12_und_art11_unterschied`).
* **Gesetzesvorbehalt in allen vier Freiheitsrechten (`ohne_gesetz_nie_gerechtfertigt`):** Art 5
  („welche das Gesetz bestimmt“), Art 6 („gesetzlichen Bedingungen“), Art 12 („durch
  besondere Gesetze geregelt“) und Art 13 („gesetzlichen Schranken“): ohne Gesetz kein
  gerechtfertigter Eingriff.
* **Gleichheit ist ein anderes Schema (`gleichheit_pruefe`):** Art 2 StGG prüft keine Ziele aus einem
  Katalog, sondern Gleichbehandlung oder sachliche Rechtfertigung der Differenzierung; das Ergebnis
  bleibt am Parameter `sachlich` hängen.

## Nicht modelliert

* Art 2 StGG und Art 7 B-VG, Art 14 EMRK (Diskriminierungsverbot) und die Reichweite für Fremde
  (Art I Abs 1 BVG gegen rassische Diskriminierung); die Sachlichkeitsprüfung selbst.
* Enteignung und Eigentumsbeschränkung (Art 5): die Unterscheidung und die Entschädigung; Art 1
  1. ZP EMRK (Eigentum).
* Art 6: Erwerbsfreiheit gegenüber der Freizügigkeit (Abs 1 enthält beides) und die „todte Hand“
  (Abs 2); Art 13 Abs 2 und 3 (Zensurverbot, Konzessionssystem); die besonderen Gesetze zu Art 12
  (Versammlungsgesetz, Vereinsgesetz).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Grundrechte

open EMRK.Eingriff

/-- Das einzige „Ziel“ der StGG-Grundrechte im Modell: ein öffentliches Interesse (nicht im
    Wortlaut, sondern aus der Rechtsprechung; siehe Dateikopf). -/
inductive Interesse where
  | oeffentlich
  deriving DecidableEq, Repr

/-- Schema der StGG-Freiheitsrechte mit Gesetzesvorbehalt. -/
def oeffentlichesInteresse : Schema Interesse := ⟨[.oeffentlich]⟩

/-- Prüfung eines StGG-Grundrechts. `nurStaatsbuerger` sagt, ob das Recht dem Wortlaut nach nur
    Staatsbürgern zusteht; ein Nicht-Staatsbürger ist dann `nichtBetroffen`. -/
def pruefeStGG (nurStaatsbuerger staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefe oeffentlichesInteresse
    { s with schutzbereich := s.schutzbereich && (staatsbuerger || !nurStaatsbuerger) }

/-- Art 5 StGG (Eigentum): Jedermann-Recht im Modell (der Wortlaut nennt keinen Personenkreis). -/
def art5 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG false staatsbuerger s

/-- Art 6 StGG Abs 1 (Aufenthalt, Liegenschaftserwerb, Erwerbsfreiheit): „Jeder Staatsbürger“. -/
def art6 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG true staatsbuerger s

/-- Art 12 StGG (Versammlungs- und Vereinsfreiheit): „Die österreichischen Staatsbürger“. -/
def art12 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG true staatsbuerger s

/-- Art 13 StGG (Meinungsfreiheit): „Jedermann“. -/
def art13 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG false staatsbuerger s

/-- Beispielsachverhalt: alle Stufen bestanden. -/
def vollstaendig : Sachverhalt Interesse :=
  { schutzbereich := true, eingriff := true, gesetzlicheGrundlage := true, ziel := some .oeffentlich,
    verhaeltnismaessig := true }

/-- Art 12 StGG gilt nur für Staatsbürger: ein Fremder ist nicht betroffen, ein Staatsbürger
    gerechtfertigt; Art 13 gilt für jedermann. -/
theorem art12_gilt_nur_fuer_staatsbuerger :
    art12 false vollstaendig = .nichtBetroffen ∧ art12 true vollstaendig = .gerechtfertigt ∧
    art13 false vollstaendig = .gerechtfertigt := by
  decide

/-- Allgemein, für jeden Sachverhalt mit eröffnetem Schutzbereich: Art 6 und Art 12 StGG
    („Staatsbürger“) sind für einen Nicht-Staatsbürger `nichtBetroffen`; Art 5 und Art 13 StGG
    („Jedermann“, Eigentum ohne Personenkreis) kommen für ihn zum selben Ergebnis wie für einen
    Staatsbürger, und Art 6 und Art 12 verhalten sich für einen Staatsbürger wie diese. -/
theorem staatsbuerger_rechte (s : Sachverhalt Interesse) (h : s.schutzbereich = true) :
    art6 false s = .nichtBetroffen ∧ art12 false s = .nichtBetroffen ∧
    art5 false s = art5 true s ∧ art13 false s = art13 true s ∧
    art6 true s = art13 false s ∧ art12 true s = art13 false s := by
  simp [art5, art6, art12, art13, pruefeStGG, pruefe, h]

/-- Art 12 StGG ist für den Drittstaatsangehörigen nicht einschlägig, Art 11 EMRK schon:
    derselbe Sachverhalt führt zu zwei Ergebnissen. -/
theorem art12_und_art11_unterschied :
    art12 false vollstaendig = .nichtBetroffen ∧
    pruefe art11 (EMRK.Eingriff.vollstaendig .oeffentlicheSicherheit) = .gerechtfertigt := by
  decide

/-- Gesetzesvorbehalt: in allen vier Freiheitsrechten ist ein Eingriff ohne gesetzliche Grundlage nie
    gerechtfertigt, gleich ob Staatsbürger oder nicht. -/
theorem ohne_gesetz_nie_gerechtfertigt (staatsbuerger : Bool) (s : Sachverhalt Interesse)
    (h : s.gesetzlicheGrundlage = false) :
    art5 staatsbuerger s ≠ .gerechtfertigt ∧ art6 staatsbuerger s ≠ .gerechtfertigt ∧
    art12 staatsbuerger s ≠ .gerechtfertigt ∧ art13 staatsbuerger s ≠ .gerechtfertigt := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    exact ohne_grundlage_nie_gerechtfertigt _ _ (by simpa using h)

/-- Eigentum: ohne Verhältnismäßigkeit verletzt, mit ihr gerechtfertigt. -/
example : art5 true vollstaendig = .gerechtfertigt ∧
    art5 true { vollstaendig with verhaeltnismaessig := false } = .verletzt .unverhaeltnismaessig ∧
    art5 true { vollstaendig with gesetzlicheGrundlage := false }
      = .verletzt .keineGesetzlicheGrundlage := by decide

/-- Art 6 StGG: Erwerbsfreiheit, nur Staatsbürger. -/
example : art6 true vollstaendig = .gerechtfertigt ∧ art6 false vollstaendig = .nichtBetroffen := by
  decide

/-- Ergebnis der Gleichheitsprüfung nach Art 2 StGG. -/
inductive GleichheitsErgebnis where
  /-- Kein Staatsbürger: Art 2 StGG spricht von „Staatsbürgern“, die Prüfung ist hier nicht
      eröffnet (das sagt nichts darüber, ob die Ungleichbehandlung sonst zulässig wäre). -/
  | nichtBetroffen
  | keineUngleichbehandlung
  | unsachlich
  | sachlichGerechtfertigt
  deriving DecidableEq, Repr

/-- Art 2 StGG: „Vor dem Gesetze sind alle Staatsbürger gleich.“ Prüfung: Staatsbürger? Wird
    ungleich behandelt? Ist die Differenzierung sachlich gerechtfertigt (Parameter)? -/
def gleichheit_pruefe (staatsbuerger ungleichbehandelt sachlich : Bool) : GleichheitsErgebnis :=
  if staatsbuerger = false then .nichtBetroffen
  else if ungleichbehandelt = false then .keineUngleichbehandlung
  else if sachlich then .sachlichGerechtfertigt else .unsachlich

/-- Die Gleichheitsprüfung kennt vier Ausgänge, und nur die Sachlichkeit entscheidet über
    Verletzung oder Rechtfertigung. -/
theorem gleichheit_pruefe_vier_ausgaenge :
    gleichheit_pruefe false true true = .nichtBetroffen ∧
    gleichheit_pruefe true false true = .keineUngleichbehandlung ∧
    gleichheit_pruefe true true true = .sachlichGerechtfertigt ∧
    gleichheit_pruefe true true false = .unsachlich := by
  decide

/-- Für einen Staatsbürger, der ungleich behandelt wird, hängt das Ergebnis genau an `sachlich`. -/
theorem gleichheit_haengt_an_sachlichkeit (sachlich : Bool) :
    gleichheit_pruefe true true sachlich = .sachlichGerechtfertigt ↔ sachlich = true := by
  cases sachlich <;> simp [gleichheit_pruefe]

end AustrianLawLean.StGG.Grundrechte
