import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Ansprüche im Todesfall (§ 3c BUAG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. BUAG (Gesetzesnummer 10008275), § 3c (`NOR40232184`).

Zitate:
* **§ 3c BUAG:** „Im Todesfall des Arbeitnehmers gebühren“ die Abfindung, die Abfertigung, der ersatzweise Anspruch auf Abgeltung der Winterfeiertage, „die Überbrückungsabgeltung im Ausmaß des § 13m Abs. 1 erster Satz und Abs. 3“ und „das Überbrückungsgeld im Ausmaß des § 13l Abs. 1 bis 4“, „dem Ehegatten oder dem eingetragenen Partner sowie den Kindern (Wahl-, Pflege- und Stiefkinder) des Arbeitnehmers zu gleichen Teilen.“
* **§ 3c BUAG:** „innerhalb von drei Monaten ab dem Zeitpunkt des Todes des Arbeitnehmers gegenüber der Urlaubs- und Abfertigungskasse schriftlich geltend zu machen.“ „Wird innerhalb dieser Frist kein entsprechender Antrag gestellt, fallen die Ansprüche in die Verlassenschaft“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die modellierte Fassung (BGBl. I Nr. 71/2021) gilt seit 1. April 2021 (§ 40 Abs 46); für frühere Todesfälle antworten die Funktionen `none`. § 3c in der Fassung davor galt für Todesfälle nach dem 31. Juli 2017 (§ 40 Abs 34), das Modell beantwortet sie nicht.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BUAG §3c"` (Justiz): kein Treffer.

## Annahmen (Lesart)

* **Kreis und Teile:** Ehegatte oder eingetragener Partner (höchstens einer) und Kinder teilen zu gleichen Teilen nach Köpfen.
* **Keine solche Person:** Der Text sagt dazu nichts; `anteilNenner` gibt dann `none`.
* **Frist:** Drei Monate ab dem Todestag nach § 902 Abs 2 ABGB (`Datum.plusMonate`), ein freier letzter Tag wird nach § 903 Satz 3 ABGB und Art 5 EuFrÜb verschoben (`Regel.zivilrecht`, Anwendung).

## Befunde

* Wortlautfrage: § 13l Abs 3 sagt, mit dem Tod des Arbeitnehmers ende der Anspruch auf Überbrückungsgeld; § 3c Z 5 lässt es im Todesfall den Angehörigen gebühren. Wie weit Z 5 reicht (schon verdiente oder auch künftige Monate), sagt der Wortlaut nicht; das Modell rechnet keine Höhe.
* Die Arbeitgeberabgeltung nach § 13m Abs 2 geht nicht auf die Angehörigen über, weil Z 4 nur Abs 1 erster Satz und Abs 3 nennt (`uebergehend`).

## Nicht modelliert

* Die Höhe der einzelnen Ansprüche, die Voraussetzungen der §§ 13b, 13c und 13j Abs 1 (siehe `BUAG.Abfertigung`, `BUAG.Winterfeiertage`), § 29a (sinngemäß).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3c BUAG (Ansprüche im Todesfall: Kreis, Teile, Frist, Verlassenschaft) | `beispiel_todesfall`

namespace AustrianLawLean.BUAG.Todesfall

open AustrianLawLean.AVG.Fristen (Datum tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung gilt für Todesfälle ab dem 1. April 2021. -/
def giltAb : Datum := ⟨2021, 4, 1⟩

/-- Die Ansprüche, die es im BUAG gibt. -/
inductive Anspruch where
  /-- Abfindung des Urlaubs (Z 1). -/
  | abfindung
  /-- Abfertigung (Z 2). -/
  | abfertigung
  /-- Winterfeiertagsabgeltung nach § 13j (Z 3). -/
  | winterfeiertage
  /-- Überbrückungsabgeltung des Arbeitnehmers nach § 13m Abs 1 oder 3 (Z 4). -/
  | abgeltungArbeitnehmer
  /-- Überbrückungsabgeltung des Arbeitgebers nach § 13m Abs 2. -/
  | abgeltungArbeitgeber
  /-- Überbrückungsgeld nach § 13l (Z 5). -/
  | ueberbrueckungsgeld
  deriving DecidableEq, Repr

/-- § 3c Z 1 bis 5: Gebührt der Anspruch den Angehörigen? Die Winterfeiertage nur, wenn der Tod nach Erwerb des Anspruchs und vor der Auszahlung eingetreten ist (`nachErwerbVorAuszahlung`). -/
def geht (a : Anspruch) (nachErwerbVorAuszahlung : Bool) : Bool :=
  match a with
  | .winterfeiertage => nachErwerbVorAuszahlung
  | .abgeltungArbeitgeber => false
  | _ => true

/-- § 3c Z 4: Die Abgeltung des Arbeitgebers geht nicht über (ausgewiesen: entfaltet nur die Definition). -/
theorem uebergehend (a : Anspruch) (h : a = .abgeltungArbeitgeber) (b : Bool) : geht a b = false := by
  subst h; rfl

/-- § 3c letzter Satz vor der Frist: Die Zahl, durch die geteilt wird: Ehegatte oder Partner und Kinder, je ein gleicher Teil. `none` vor dem 1. April 2021 und ohne solche Person. -/
def anteilNenner (todestag : Datum) (ehegatten kinder : Nat) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt todestag giltAb || min ehegatten 1 + kinder = 0 then none
  else some (min ehegatten 1 + kinder)

/-- § 3c: Der Nenner zählt den Ehegatten höchstens einmal und jedes Kind (ausgewiesen: entfaltet nur die Definition). -/
theorem nenner_zaehlt_koepfe (d : Datum) (e k n : Nat) (h : anteilNenner d e k = some n) : n = min e 1 + k := by
  unfold anteilNenner at h
  split at h
  · simp at h
  · exact (Option.some.inj h).symm

/-- Liegt der Tag ab 2000? Nur dort zählt `Datum.toTag` richtig. -/
def zaehlbar (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- § 3c: Ist der schriftliche Antrag am Tag `eingang` innerhalb von drei Monaten ab dem Tod? `none` vor dem 1. April 2021. -/
def antragRechtzeitig (todestag eingang : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt todestag giltAb || !zaehlbar eingang then none
  else some ((Regel.zivilrecht.ende k (AustrianLawLean.Grundlagen.Datum.plusMonate todestag 3).toTag).rechtzeitig eingang.toTag)

/-- Wohin die Ansprüche gehen. -/
inductive Zuordnung where
  /-- An die Angehörigen nach § 3c. -/
  | angehoerige
  /-- In die Verlassenschaft (§ 531 ABGB). -/
  | verlassenschaft
  /-- Offen, weil das Ende der Frist vom Karfreitag abhängt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3c: Wer bekommt den Anspruch, wenn der Antrag am Tag `eingang` einlangt (`none`: keiner gestellt)? Ohne Antrag in der Frist fällt er in die Verlassenschaft. `none` auch, wenn es weder Ehegatten noch Partner noch Kinder gibt (`angehoerigeVorhanden`): dazu sagt der Text nichts. -/
def zuordnung (todestag : Datum) (angehoerigeVorhanden : Bool) (eingang : Option Datum) (k : Fristkalender := argKalender) : Option Zuordnung :=
  if AustrianLawLean.Grundlagen.Datum.lt todestag giltAb || !angehoerigeVorhanden then none
  else match eingang with
    | none => some .verlassenschaft
    | some e => (antragRechtzeitig todestag e k).map fun
      | .ja => .angehoerige
      | .nein => .verlassenschaft
      | .offen => .offen

/-- Beispiele (Grenzen auf beiden Seiten): Ein Ehegatte und zwei Kinder: je ein Drittel; zwei „Ehegatten“ zählen als einer; ohne Angehörige keine Antwort; vor April 2021 keine Antwort. Tod am 12. Mai 2026: Antrag bis 12. August 2026, am 13. ist er zu spät. -/
theorem beispiel_todesfall :
    anteilNenner ⟨2026, 5, 12⟩ 1 2 = some 3 ∧ anteilNenner ⟨2026, 5, 12⟩ 2 0 = some 1 ∧ anteilNenner ⟨2026, 5, 12⟩ 0 0 = none ∧ anteilNenner ⟨2021, 3, 31⟩ 1 0 = none ∧
    zuordnung ⟨2026, 5, 12⟩ true (some ⟨2026, 8, 12⟩) = some .angehoerige ∧ zuordnung ⟨2026, 5, 12⟩ true (some ⟨2026, 8, 13⟩) = some .verlassenschaft ∧
    zuordnung ⟨2026, 5, 12⟩ true none = some .verlassenschaft ∧ zuordnung ⟨2021, 3, 31⟩ true none = none ∧ zuordnung ⟨2026, 5, 12⟩ false (some ⟨2026, 8, 12⟩) = none ∧
    geht .winterfeiertage true = true ∧ geht .winterfeiertage false = false ∧ geht .ueberbrueckungsgeld false = true := by
  decide +kernel

end AustrianLawLean.BUAG.Todesfall
