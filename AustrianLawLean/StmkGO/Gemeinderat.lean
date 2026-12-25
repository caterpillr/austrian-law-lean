import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Gemeindeordnung 1967: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LST…`):

* **§ 51 Abs 3** (`LST40032531`): die Verständigung hat den Mitgliedern „spätestens eine Woche vor dem Tag des Sitzungstermins
  zuzukommen“. Der Satz gilt nach seinem Anfang: „Kommt ein Sitzungsplan nach Abs. 2 zweiter Satz nicht zustande oder liegt
  ein Fall des Abs. 2 letzter Satz vor“ (Abweichung vom Sitzungsplan oder Einschub einer Sitzung, auch bei besonderer
  Dringlichkeit). Nach einem genehmigten Sitzungsplan verlangt Abs 2 eine Information eine Woche vor dem Termin. Letzter Satz:
  „Eine Verletzung von Form und Frist gilt als geheilt und löst somit keine Sanktionen gemäß § 58a Z 1 und 2 aus, wenn das
  betreffende Mitglied zu Beginn der Sitzung erscheint oder vor Beginn der Sitzung dem Bürgermeister unter Angabe eines Grundes
  bekanntgibt, an der Teilnahme der Sitzung verhindert zu sein.“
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
  Einordnung (eigene Wörter): Für die Beschlussfähigkeit zählt nur, dass die Voraussetzungen des § 56 erfüllt sind; der Grund, weshalb ein Mitglied nicht mitstimmt (der Rechtssatz nennt keinen bestimmten Grund), ändert daran nichts. Die Entscheidung erging 1991 (die damalige Fassung des § 56 wurde nicht gelesen) und zu einem Berufungsbescheid; die Übertragung auf andere Beschlüsse ist Analogie. Im Modell ist anwesend Eingabe und der Grund der Nichtteilnahme kein Parameter; ein eigener Satz zum Rechtssatz fehlt, er wäre nur die Definition (kein Rechtsprechungssatz im Sinn des Projekts).
  Zur Stimmengleichheit (Stand 21. Dezember 2026, Norm ‚GdO Stmk 1967 §57‘, VwGH: drei Treffer, alle gelesen): VwGH 17. 12. 1998, 97/06/0146 (ECLI:AT:VWGH:1998:1997060146.X01) und VwGH 11. 9. 1997, 97/06/0135 (ECLI:AT:VWGH:1997:1997060135.X01) nennen die Ablehnung bei Stimmengleichheit in ‚§ 57 Abs 4 Stmk GdO 1967‘, nicht in Abs 6 der heute geltenden Fassung (Gliederung geändert); sie stützen die Aussage des Modells, dass der Antrag bei Gleichstand nur ‚abgelehnt‘ ist (»Aus dem Umstand, daß ein Antrag nicht die gem § 57 Abs 1 Stmk GdO 1967 geforderte einfache Mehrheit erreicht hat, sondern sich Stimmengleichheit ergibt, kann gem § 57 Abs 4 Stmk GdO 1967 lediglich abgeleitet werden, daß dieser Antrag nicht angenommen, sondern abgelehnt wurde.«, 97/06/0135), und sagen darüber hinaus, dass der Antrag neu gestellt werden darf (nicht modelliert). Der Rechtssatz VwGH 17. 9. 2003, 2000/03/0316 (ECLI:AT:VWGH:2003:2000030316.X03) betrifft die Frage, ob eine bloße ‚Kenntnisnahme‘ ein Beschluss nach § 57 Abs 1 ist; er gibt die Beschwerde wieder und ist hier nicht verwertet.
  Kein Treffer zur Einwochenfrist des § 51 (Norm ‚GdO Stmk 1967 §51‘, VwGH: 0 Treffer). Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).

## Befunde

* **Zwei Drittel, aufgerundet (`beschlussfaehig_aufgerundet_beispiel`; Allsatz `Beschluss.mindestensZweiDrittel_iff_aufgerundet`).** Bei zehn Mitgliedern braucht es sieben, nicht sechs.
  Die Aufrundung ist dieselbe Schwelle wie die Kreuzmultiplikation; das beweist `mindestensZweiDrittel_iff_aufgerundet`.
* **Die Mitgliederzahl ist der Ist-Stand (`beschlussfaehig_istStand_beispiel`).** Im Modell ist der Ist-Stand eine Eingabe; das Beispiel zeigt nur die Zahlen. Nicht die volle Zahl des § 15 Abs 1, sondern
  die am Tag der Sitzung tatsächlich angehörenden Mitglieder zählen.
* **Dringlichkeit in 48 Stunden braucht einen Beschluss des Vorstandes (`StmkGO.Gemeinderat.vorlauf`).** Ohne ihn gilt nach dem Text eine Woche. Das
  Modell hat den Beschluss nicht als Eingabe; wo die Woche nicht gewahrt ist, aber mindestens 48 Stunden Vorlauf bestehen,
  sagt es daher ohne Heilung offen.
* **Wochenfrist an einem freien Tag (`stmk_vorlauf_freier_tag`).** Fällt der Tag eine Woche vor der Sitzung auf einen
  Samstag, Sonntag oder Feiertag, sagt § 51 Abs 3 nicht, ob der vorangehende Werktag maßgeblich ist. Zwischen diesem und dem
  freien Tag ist die Antwort `offen`.
* **Stimmengleichheit ist abgelehnt (`stmk_beschluss_gleichstand_abgelehnt`).** Enthaltung zählt als Nein.

## Nicht modelliert

* § 51 Abs 3: Form und Weg der Übermittlung und das Zustellgesetz. Die Heilung nach dem letzten Satz ist gerechnet (Eingabe von
  `StmkGO.Gemeinderat.vorlauf`); die Sanktionsfolge nach § 58a nicht.
* „soweit dieses Gesetz oder andere Gesetze nicht eine erhöhte Stimmenmehrheit vorsehen“ (§ 57 Abs 1): erhöhte Mehrheiten sind
  nicht gerechnet, auch nicht für die Abänderung solcher Beschlüsse. `StmkGO.Gemeinderat.beschluss` ist nur der Regelfall.
* § 51 Abs 4 Satz 2 (Frist „binnen drei Wochen“) rechnet `StmkGO/Sitzung.lean`.
* § 51 Abs 2: der Sitzungsplan, seine Genehmigung und die Abweichung davon (letzte Sätze).
* § 56 Abs 2 Satz 3 (Hinweis auf die zweite Einberufung) und Abs 4 (Beschlüsse nur über Tagesordnungspunkte).
* § 57 Abs 2 bis 4 (Art der Abstimmung, geheime Abstimmung bei Bescheiden).
* § 57 Abs 7 („Der Bürgermeister stimmt nur dann mit, wenn er Mitglied des Gemeinderates ist“): wer zu den „anwesenden
  Stimmberechtigten“ zählt, ist Eingabe des Aufrufers.

## Lesarten

* Die Anwesenheit zum Zeitpunkt der Beschlussfassung (§ 56 Abs 1) ist hier die Anwesenheit bei der Abstimmung.
* Die Grenze „eine Woche vor dem Tag des Sitzungstermins“ rechnet nach Tagen: sieben Tage vor dem Sitzungstag. Fällt dieser
  Tag auf einen Samstag, Sonntag oder Feiertag, ordnet der Text keine Verschiebung an; dazwischen ist die Antwort `offen`
  (Rahmen § 33 Abs 2 AVG, `GemeindeOrdnung.Sitzungsfristen.vorDemTagRueckwaerts`; anders § 45 Abs 3 NÖ GO).

-/

-- Modultabelle: §§ 51 Abs 2 bis 4, 56 Abs 1 bis 3, 57 Abs 1, 5, 6 StmkGO (Steiermark) | `stmk_vorlauf_woche`, `stmk_vorlauf_geheilt`, `beschlussfaehig_aufgerundet_beispiel`, `beschlussfaehig_istStand_beispiel`, `stmk_beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.StmkGO.Gemeinderat

open AustrianLawLean.Grundlagen
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.Grundlagen.Wertung

/-- § 51 Abs 3: Die Verständigung kommt spätestens eine Woche vor dem Tag der Sitzung zu (`zugekommen`). `stundenVorher` ist
der Abstand zum Sitzungsbeginn: 48 Stunden reichen nur mit einem Beschluss des Gemeindevorstandes nach § 51 Abs 4 Satz 3, daher
offen; darunter nein. geheilt ist die Tatsache nach Abs 3 letzter Satz (Erscheinen zu Beginn der Sitzung oder Mitteilung der
Verhinderung mit Grund vor Beginn): dann ist der Mangel der Frist geheilt. Fällt der Tag eine Woche vorher auf einen freien Tag,
ist zwischen dem vorangehenden Werktag und ihm `offen` (*Lesart*). -/
def vorlauf (sitzung zugekommen : Datum) (stundenVorher : Nat) (geheilt : Bool) : Wertung :=
  if geheilt then .ja else
  match vorDemTagRueckwaerts sitzung zugekommen 7 with
  | .ja => .ja
  | .offen => .offen
  | .nein => if 48 ≤ stundenVorher then .offen else .nein

/-- § 56 Abs 1: beschlussfähig, wenn mindestens zwei Drittel der Mitglieder (Ist-Stand) anwesend sind, aufgerundet
(§ 56 Abs 3). istStand ist die Zahl der am Tag der Sitzung angehörenden Mitglieder. -/
def beschlussfaehig (anwesend istStand : Nat) (ordnungsgemaess : Bool) : Wertung :=
  pruefeZahl anwesend istStand (ordnungsgemaess && mindestensZweiDrittel anwesend istStand)

/-- § 56 Abs 2: zweite Sitzung, mindestens die Hälfte der Mitglieder (Ist-Stand). Annahme, nicht geprüft: Die erste
Sitzung war beschlussunfähig, die neuerliche ist für denselben Tagesordnungspunkt ordnungsgemäß einberufen, und die Einberufung
weist ausdrücklich auf die Hälfte hin. -/
def beschlussfaehigZweiteSitzung (anwesend istStand : Nat) : Wertung :=
  pruefeZahl anwesend istStand (mindestensHaelfte anwesend istStand)

/-- § 51 Abs 4: ein Drittel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende istStand : Nat) : Wertung :=
  pruefeZahl verlangende istStand (mindestensEinTeil 3 verlangende istStand)

/-- § 57 Abs 1, 5 und 6: einfache Mehrheit der anwesenden Stimmberechtigten; Enthaltung gilt als Nein, und bei
Gleichstand ist der Antrag abgelehnt. -/
def beschluss (ja anwesend : Nat) : Ergebnis := einfacheMehrheit ja anwesend

/-! ## Vorlauf -/

/-- Beispiel: Sitzung am Mittwoch, 17. März 2027; eine Woche vorher ist Mittwoch, der 10. März. Einen Tag später nur mit
Beschluss des Vorstandes. -/
example : vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 10⟩ 168 false = .ja ∧ vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 11⟩ 144 false = .offen ∧
    vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 16⟩ 47 false = .nein := by decide +kernel

/-- Grenze der Woche und der 48 Stunden. -/
theorem stmk_vorlauf_woche :
    vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 10⟩ 168 false = .ja ∧ vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 11⟩ 144 false = .offen ∧
    vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 15⟩ 48 false = .offen ∧ vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 15⟩ 47 false = .nein := by
  decide +kernel

/-- Sitzung am Sonntag, 21. März 2027: Eine Woche vorher ist Sonntag, der 14. März. Bis Freitag, 12. März, rechtzeitig, am
Wochenende offen, ab Montag nur noch wegen der 48 Stunden offen. -/
theorem stmk_vorlauf_freier_tag :
    vorlauf ⟨2027, 3, 21⟩ ⟨2027, 3, 12⟩ 0 false = .ja ∧ vorlauf ⟨2027, 3, 21⟩ ⟨2027, 3, 13⟩ 0 false = .offen ∧
    vorlauf ⟨2027, 3, 21⟩ ⟨2027, 3, 14⟩ 0 false = .offen ∧ vorlauf ⟨2027, 3, 21⟩ ⟨2027, 3, 15⟩ 47 false = .nein := by
  decide +kernel

/-- § 51 Abs 3 letzter Satz: Erscheinen oder Verhinderungsmitteilung heilt die Frist, für jeden Vorlauf. -/
theorem stmk_vorlauf_geheilt (sitzung zugekommen : Datum) (stunden : Nat) :
    vorlauf sitzung zugekommen stunden true = .ja := by
  simp [vorlauf]

/-! ## Beschlussfähigkeit -/

/-- Aufrundung: bei zehn Mitgliedern sind sieben nötig; sechs reichen nicht (2/3 von 10 sind 6,67, also 7). -/
theorem beschlussfaehig_aufgerundet_beispiel : beschlussfaehig 7 10 true = .ja ∧ beschlussfaehig 6 10 true = .nein := by decide

/-- Bei sieben Mitgliedern reichen fünf (2/3 von 7 sind 4,67, also 5). Die Teilzahl ist nicht abgerundet. -/
example : beschlussfaehig 5 7 true = .ja ∧ beschlussfaehig 4 7 true = .nein := by decide

/-- Ohne ordnungsgemäße Einberufung ist der Gemeinderat nicht beschlussfähig, auch mit allen Anwesenden (§ 56 Abs 1 Satz 1). -/
example : beschlussfaehig 10 10 false = .nein := by decide

/-- Unmögliche Zahlen bleiben offen: Ist-Stand null, mehr Anwesende als Mitglieder. -/
example : beschlussfaehig 0 0 true = .offen ∧ beschlussfaehig 11 10 true = .offen ∧ beschlussfaehigZweiteSitzung 0 0 = .offen ∧
    verlangenReicht 0 0 = .offen ∧ verlangenReicht 11 10 = .offen := by decide

/-- Der Ist-Stand zählt: wenn ein Mitglied ausgeschieden ist, sinkt die Zahl der benötigten Anwesenden. -/
theorem beschlussfaehig_istStand_beispiel : beschlussfaehig 6 9 true = .ja ∧ beschlussfaehig 6 10 true = .nein := by decide

/-- Zweite Sitzung: die Hälfte reicht, bei zehn Mitgliedern also fünf. -/
example : beschlussfaehigZweiteSitzung 5 10 = .ja ∧ beschlussfaehigZweiteSitzung 4 10 = .nein := by decide

/-- Die erste Sitzung braucht mehr als die zweite: jede beschlussfähige Sitzung nach § 56 Abs 1 ist es auch nach Abs 2. -/
theorem stmk_zweite_sitzung_leichter (a m : Nat) (h : beschlussfaehig a m true = .ja) :
    beschlussfaehigZweiteSitzung a m = .ja := by
  unfold beschlussfaehig at h
  unfold beschlussfaehigZweiteSitzung
  rw [pruefeZahl_ja] at h ⊢
  obtain ⟨hm, ha, hb⟩ := h
  rw [Bool.true_and] at hb
  exact ⟨hm, ha, zweiDrittel_stark_genug a m hb⟩

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen (§ 57 Abs 6). -/
theorem stmk_beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  exact einfacheMehrheit_gleichstand n

/-- Grenze des Verlangens (1/3 der Mitglieder): bei 9 Mitgliedern reichen 3, 2 nicht. -/
example : verlangenReicht 3 9 = .ja ∧ verlangenReicht 2 9 = .nein ∧ verlangenReicht 3 10 = .nein := by decide

end AustrianLawLean.StmkGO.Gemeinderat
