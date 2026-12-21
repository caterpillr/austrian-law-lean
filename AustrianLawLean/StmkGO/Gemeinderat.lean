import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Gemeindeordnung 1967: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LST…`):

* **§ 51 Abs 3** (`LST40032531`): die Verständigung „hat … spätestens eine Woche vor dem Tag des Sitzungstermins zuzukommen“.
  Der Satz gilt, wenn kein Sitzungsplan genehmigt ist (Abs 2 letzter Satz, Abs 3 erster Satz). Abs 2 verlangt für den Sitzungsplan
  ebenfalls eine Woche Vorlauf.
* **§ 51 Abs 4** (`LST40032531`): „Der Bürgermeister hat den Gemeinderat einzuberufen, wenn es wenigstens von einem Drittel der
  Gemeinderatsmitglieder oder von der Aufsichtsbehörde schriftlich unter Bekanntgabe mindestens eines Tagesordnungspunktes
  verlangt wird. Diese Sitzung hat binnen drei Wochen ab Einlangen des Antrages beim Gemeindeamt stattzufinden.“ Satz 3: der
  Gemeindevorstand kann im Fall besonderer Dringlichkeit die Zustellung „spätestens 48 Stunden vor Beginn der
  Gemeinderatssitzung“ festlegen.
* **§ 56 Abs 1 bis 3** (`LST40028661`): „Der Gemeinderat ist beschlussfähig, wenn sämtliche Mitglieder ordnungsgemäß zur
  Sitzung einberufen wurden (§ 51) und mindestens zwei Drittel der Mitglieder des Gemeinderates zur Zeit der Beschlussfassung
  anwesend sind.“ Abs 2: „Die Beschlussfähigkeit in dieser Sitzung ist gegeben, wenn mindestens die Hälfte der Mitglieder des
  Gemeinderates anwesend ist.“ Abs 3: „Bei der Berechnung der Beschlußfähigkeit ist jede sich ergebende Teilzahl nach oben
  aufzurunden.“
* **§ 57 Abs 1, 5 und 6** (`LST40003464`): „… die einfache Mehrheit der in
  beschlußfähiger Anzahl anwesenden Stimmberechtigten erforderlich.“ Abs 5: „Stimmenthaltung gilt als Ablehnung.“ Abs 6:
  „Bei Stimmengleichheit gilt ein Antrag als abgelehnt.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Norm ‚GdO Stmk 1967 §56‘ (VwGH): ein Fall, VwGH 10. 10. 1991, 90/06/0180 (Rechtssatz `JWR_1990060180_19911010X06`).
* **VwGH 90/06/0180** (10. 10. 1991, Berufung vor dem Gemeinderat einer steirischen Gemeinde), im Wortlaut des Rechtssatzes: »Da von § 56 Stmk GdO 1967 abweichende Bestimmungen für den Fall der Entscheidung über eine Berufung in der Stmk GdO 1967 nicht vorgesehen sind, kommt es daher für die Frage der Beschlußfähigkeit des Gemeinderates nicht darauf an, aus welchen Gründen ein Gemeinderatsmitglied an einer Abstimmung nicht teilgenommen hat, solange nur die Beschlußfähigkeit des Gremiums nicht beeinträchtigt wird.«
  Einordnung (eigene Wörter): Für die Beschlussfähigkeit zählt nur, dass die Voraussetzungen des § 56 erfüllt sind; der Grund, weshalb ein Mitglied nicht mitstimmt (der Rechtssatz nennt keinen bestimmten Grund), ändert daran nichts. Die Entscheidung erging 1991 (die damalige Fassung des § 56 wurde nicht gelesen) und zu einem Berufungsbescheid; die Übertragung auf andere Beschlüsse ist Analogie. Im Modell ist `anwesend` Eingabe und der Grund der Nichtteilnahme kein Parameter; ein eigener Satz zum Rechtssatz fehlt, er wäre nur die Definition (kein Rechtsprechungssatz im Sinn des Projekts).
  Zur Stimmengleichheit (Stand 21. Dezember 2026, Norm ‚GdO Stmk 1967 §57‘, VwGH: drei Treffer, alle gelesen): VwGH 17. 12. 1998, 97/06/0146 (ECLI:AT:VWGH:1998:1997060146.X01) und VwGH 11. 9. 1997, 97/06/0135 (ECLI:AT:VWGH:1997:1997060135.X01) nennen die Ablehnung bei Stimmengleichheit in ‚§ 57 Abs 4 Stmk GdO 1967‘, nicht in Abs 6 der heute geltenden Fassung (Gliederung geändert); sie stützen die Aussage des Modells, dass der Antrag bei Gleichstand nur ‚abgelehnt‘ ist (»Aus dem Umstand, daß ein Antrag nicht die gem § 57 Abs 1 Stmk GdO 1967 geforderte einfache Mehrheit erreicht hat, sondern sich Stimmengleichheit ergibt, kann gem § 57 Abs 4 Stmk GdO 1967 lediglich abgeleitet werden, daß dieser Antrag nicht angenommen, sondern abgelehnt wurde.«, 97/06/0135), und sagen darüber hinaus, dass der Antrag neu gestellt werden darf (nicht modelliert). Der Rechtssatz VwGH 17. 9. 2003, 2000/03/0316 (ECLI:AT:VWGH:2003:2000030316.X03) betrifft die Frage, ob eine bloße ‚Kenntnisnahme‘ ein Beschluss nach § 57 Abs 1 ist; er gibt die Beschwerde wieder und ist hier nicht verwertet.
  Kein Treffer zur Einwochenfrist des § 51 (Norm ‚GdO Stmk 1967 §51‘, VwGH: 0 Treffer). Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).

## Befunde

* **Zwei Drittel, aufgerundet (`beschlussfaehig_aufgerundet_beispiel`; Allsatz `Beschluss.mindestensZweiDrittel_iff_aufgerundet`).** Bei zehn Mitgliedern braucht es sieben, nicht sechs.
  Die Aufrundung ist dieselbe Schwelle wie die Kreuzmultiplikation; das beweist `mindestensZweiDrittel_iff_aufgerundet`.
* **Die Mitgliederzahl ist der Ist-Stand (`beschlussfaehig_istStand_beispiel`).** Im Modell ist der Ist-Stand eine Eingabe; das Beispiel zeigt nur die Zahlen. Nicht die volle Zahl des § 15 Abs 1, sondern
  die am Tag der Sitzung tatsächlich angehörenden Mitglieder zählen.
* **Dringlichkeit in 48 Stunden braucht einen Beschluss des Vorstandes (`vorlauf`).** Ohne ihn gilt nach dem Text eine Woche. Das
  Modell hat den Beschluss nicht als Eingabe; zwischen 48 Stunden und einer Woche sagt es daher `offen`.
* **Stimmengleichheit ist abgelehnt (`beschluss_gleichstand_abgelehnt`).** Enthaltung zählt als Nein.

## Nicht modelliert

* § 51 Abs 3 Satz 2 bis 5 (Form der Zustellung, Zustellgesetz, Heilung bei Erscheinen oder Abwesenheitsmitteilung); das `nein` von `vorlauf` gilt daher nur ohne Heilung. Die
  Heilung ist nicht modelliert, weil sie zusätzliche Tatsachen braucht.
* § 51 Abs 4 Satz 2: die Frist „binnen drei Wochen“ ist nicht als Fristende gerechnet, nur als Text.
* § 51 Abs 2: der Sitzungsplan, seine Genehmigung und die Abweichung davon (letzte Sätze).
* § 56 Abs 2 Satz 3 (Hinweis auf die zweite Einberufung) und Abs 4 (Beschlüsse nur über Tagesordnungspunkte).
* § 57 Abs 2 bis 4 (Art der Abstimmung, geheime Abstimmung bei Bescheiden).
* § 57 Abs 7 („Der Bürgermeister stimmt nur dann mit, wenn er Mitglied des Gemeinderates ist“): wer zu den „anwesenden
  Stimmberechtigten“ zählt, ist Eingabe des Aufrufers.

## Lesarten

* Die Anwesenheit zum Zeitpunkt der Beschlussfassung (§ 56 Abs 1) ist hier die Anwesenheit bei der Abstimmung.
* Die Grenze „eine Woche vor dem Tag des Sitzungstermins“ ist als 168 Stunden gezählt. Wer nach Kalendertagen zählt, kommt bei
  168 Stunden und mehr zum selben Ergebnis `ja`; darunter sagt das Modell nie `ja`. Fällt der Tag, an dem die Verständigung spätestens
  zukommen muss, auf einen Samstag, Sonntag oder Feiertag, ordnet der Text keine Verschiebung an; das Modell verschiebt nicht, und ob
  eine Verschiebung gilt, ist nicht entschieden.

-/

-- Modultabelle: §§ 51 Abs 2 bis 4, 56 Abs 1 bis 3, 57 Abs 1, 5, 6 StmkGO (Steiermark) | `vorlauf_woche`, `beschlussfaehig_aufgerundet_beispiel`, `beschlussfaehig_istStand_beispiel`, `StmkGO.Gemeinderat.beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.StmkGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 51 Abs 3 und Abs 2: eine Woche (168 Stunden) Vorlauf. Der Vorlauf in Stunden; 48 Stunden nur mit einem
Beschluss des Gemeindevorstandes nach § 51 Abs 4 Satz 3, daher `offen`. Darunter `nein`. -/
def vorlauf (stunden : Nat) : Wertung :=
  if 168 ≤ stunden then .ja else if 48 ≤ stunden then .offen else .nein

/-- § 56 Abs 1: beschlussfähig, wenn mindestens zwei Drittel der Mitglieder (Ist-Stand) anwesend sind, aufgerundet
(§ 56 Abs 3). `istStand` ist die Zahl der am Tag der Sitzung angehörenden Mitglieder. -/
def beschlussfaehig (anwesend istStand : Nat) (ordnungsgemaess : Bool) : Bool :=
  ordnungsgemaess && mindestensZweiDrittel anwesend istStand

/-- § 56 Abs 2: zweite Sitzung, mindestens die Hälfte der Mitglieder (Ist-Stand). -/
def beschlussfaehigZweiteSitzung (anwesend istStand : Nat) : Bool := mindestensHaelfte anwesend istStand

/-- § 51 Abs 4: ein Drittel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende istStand : Nat) : Bool := mindestensEinTeil 3 verlangende istStand

/-- § 57 Abs 1, 5 und 6: einfache Mehrheit der anwesenden Stimmberechtigten; Enthaltung gilt als Nein, und bei
Gleichstand ist der Antrag abgelehnt. -/
def beschluss (ja anwesend : Nat) : Ergebnis := einfacheMehrheit ja anwesend

/-! ## Vorlauf -/

/-- Lesart: „eine Woche vor dem Tag des Sitzungstermins“ ist als 168 Stunden gezählt; der Text zählt nach Tagen, so dass eine Zustellung
mit weniger als 168 Stunden Abstand am Tag davor nach dem Wortlaut noch rechtzeitig sein kann (das Modell sagt dann `offen` oder `nein`,
entscheidet also die Tagesfrage nicht). Beispiel: eine Woche reicht; 48 Stunden allein nur mit Beschluss des Vorstandes. -/
example : vorlauf 168 = .ja ∧ vorlauf 48 = .offen ∧ vorlauf 47 = .nein := by decide

/-- Grenze der Woche: 167 Stunden sind nicht mehr die Regel; bei 168 ist der Vorlauf ausreichend. -/
theorem vorlauf_woche : vorlauf 168 = .ja ∧ vorlauf 167 = .offen := by decide

/-! ## Beschlussfähigkeit -/

/-- Aufrundung: bei zehn Mitgliedern sind sieben nötig; sechs reichen nicht (2/3 von 10 sind 6,67, also 7). -/
theorem beschlussfaehig_aufgerundet_beispiel : beschlussfaehig 7 10 true = true ∧ beschlussfaehig 6 10 true = false := by decide

/-- Bei sieben Mitgliedern reichen fünf (2/3 von 7 sind 4,67, also 5). Die Teilzahl ist nicht abgerundet. -/
example : beschlussfaehig 5 7 true = true ∧ beschlussfaehig 4 7 true = false := by decide

/-- Ohne ordnungsgemäße Einberufung ist der Gemeinderat nicht beschlussfähig, auch mit allen Anwesenden (§ 56 Abs 1 Satz 1). -/
example : beschlussfaehig 10 10 false = false := by decide

/-- Der Ist-Stand zählt: wenn ein Mitglied ausgeschieden ist, sinkt die Zahl der benötigten Anwesenden. -/
theorem beschlussfaehig_istStand_beispiel : beschlussfaehig 6 9 true = true ∧ beschlussfaehig 6 10 true = false := by decide

/-- Zweite Sitzung: die Hälfte reicht, bei zehn Mitgliedern also fünf. -/
example : beschlussfaehigZweiteSitzung 5 10 = true ∧ beschlussfaehigZweiteSitzung 4 10 = false := by decide

/-- Die erste Sitzung braucht mehr als die zweite: jede beschlussfähige Sitzung nach § 56 Abs 1 ist es auch nach Abs 2. -/
theorem zweite_sitzung_leichter (a m : Nat) (h : beschlussfaehig a m true = true) :
    beschlussfaehigZweiteSitzung a m = true := by
  unfold beschlussfaehig at h
  simp only [Bool.true_and] at h
  unfold beschlussfaehigZweiteSitzung
  exact zweiDrittel_stark_genug a m h

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen (§ 57 Abs 6). -/
theorem beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  exact einfacheMehrheit_gleichstand n

/-- Grenze des Verlangens (1/3 der Mitglieder): bei 9 Mitgliedern reichen 3, 2 nicht. -/
example : verlangenReicht 3 9 = true ∧ verlangenReicht 2 9 = false := by decide

end AustrianLawLean.StmkGO.Gemeinderat
