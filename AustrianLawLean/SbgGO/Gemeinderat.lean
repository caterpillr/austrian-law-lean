import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Gemeindeordnung 2019: Einberufung, Beschlussfähigkeit und Abstimmung der Gemeindevertretung

Keine Rechtsauskunft. Siehe README.

Das Gesetz nennt das Gemeindeorgan „Gemeindevertretung“, nicht „Gemeinderat“. Das Modul folgt dem Gesetz.

Quelle: RIS, Salzburger Gemeindeordnung 2019, Gesetzesnummer 20001240, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LSB…`):

* **§ 30 Abs 1** (`LSB40023445`): die Bürgermeisterin oder der Bürgermeister muss die Gemeindevertretung „unverzüglich, spätestens
  jedoch für einen Tag in den nächsten zwei Wochen einberufen, wenn es unter Angabe des begehrten Verhandlungsgegenstandes von
  wenigstens einem Viertel der Mitglieder oder von der Aufsichtsbehörde verlangt wird.“
* **§ 30 Abs 3 Z 1** (`LSB40023445`): die Einberufung ist den Mitgliedern „spätestens eine Woche vor dem Sitzungstermin zu übermitteln“.
* **§ 30 Abs 4** (`LSB40023445`): „Im Fall besonderer Dringlichkeit kann die Einberufungsfrist im Einvernehmen mit den Mitgliedern
  der Gemeindevorstehung auf drei Tage herabgesetzt werden.“
* **§ 31 Abs 1 und 2** (`LSB40023446`): „Die Gemeindevertretung ist beschlussfähig, wenn sämtliche Mitglieder ordnungsgemäß einberufen
  und – mit Ausnahme der im Abs 2 geregelten Sonderfälle – wenigstens die Hälfte der Mitglieder zur Zeit der Beschlussfassung
  anwesend sind.“ Abs 2: zwei Drittel der Mitglieder bei Ehrungen, Erlassung oder Änderung der Geschäftsordnung, Misstrauen gegen
  die Bürgermeisterin oder den Bürgermeister und Anträgen zur dringlichen Behandlung.
* **§ 35 Abs 1** (`LSB40023450`): „Zu einem gültigen Beschluss der Gemeindevertretung ist, soweit gesetzlich nicht anderes bestimmt
  ist, die Zustimmung von mehr als der Hälfte der anwesenden Mitglieder der Gemeindevertretung (absolute Mehrheit) erforderlich.
  Stimmenthaltung gilt als Ablehnung. Die oder der Vorsitzende gibt ihre oder seine Stimme zuletzt ab. Entsteht dadurch
  Stimmengleichheit, gilt jene Meinung als angenommen, für die die oder der Vorsitzende gestimmt hat.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Index ‚Gemeindeordnung Salzburg‘ (VwGH) mit ‚Gemeinderatssitzung‘: 0 Treffer; mit ‚Gemeindevertretung Sitzung‘: ein Treffer, VwGH 16. 6. 2003, 2000/02/0206 (Arbeitslosenversicherung, Vizebürgermeister), nicht einschlägig. Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).
Norm-Abfragen in der RIS-Schreibweise ‚GdO Slbg 2019‘ (VwGH, 21. Dezember 2026): ‚§30‘, ‚§31‘ und ‚§35‘ je 0 Treffer (zum ganzen Gesetz ein
Treffer zu § 44, nicht einschlägig). Zur Vorgängerin ‚GdO Slbg 1994‘: ‚§26‘ ein Treffer, VwGH 17. 11. 2009, 2009/06/0145
(ECLI:AT:VWGH:2009:2009060145.X01) zur Einberufung von Ersatzmitgliedern bei Befangenheit; er nennt als Schwelle »eine Anwesenheit von zwei Drittel
der Mitglieder (§ 26 Abs. 1 Slbg GdO 1994)«. Das ist die Schwelle der alten Fassung; nach § 31 Abs 1 der geltenden Fassung genügt außer in den
Sonderfällen des Abs 2 die Hälfte, der Rechtssatz trägt daher für die geltende Fassung nichts. ‚§27‘ (Befangenheit nach der alten Gliederung):
sechs Treffer, nicht modelliert. Keine Entscheidung zu §§ 30, 31, 35 Sbg. GdO 2019 gefunden.

## Befunde

* **Der Vorsitz entscheidet die Stimmengleichheit bei offener Abstimmung (`beschluss_stichentscheid`).** Ein Gleichstand ist hier nicht immer abgelehnt:
  hat die Vorsitzende oder der Vorsitzende dafür gestimmt, ist der Antrag angenommen. Das gilt in Salzburg bei offener Abstimmung; im
  Burgenland nur bei Bescheiden (`BgldGO.Gemeinderat`).
* **Mehr Anwesende bei Sonderfällen (`beschlussfaehigSonderfall`).** Bei Ehrungen, Geschäftsordnung, Misstrauen und dringlicher
  Behandlung braucht es zwei Drittel, sonst die Hälfte. Ob ein Gegenstand ein solcher Sonderfall ist, ist eine Tatfrage des
  Gegenstands; das Modell nimmt sie als Eingabe.
* **Eine Woche Vorlauf, drei Tage nur im Einvernehmen (`vorlauf`).** Zwischen 48 und 167 Stunden ist das Ergebnis `offen`: das
  Einvernehmen mit der Gemeindevorstehung (Tatsache) und die besondere Dringlichkeit (Wertung) sind keine Eingaben des Modells.
  Ohne Einvernehmen reicht die Woche, darunter wäre die Einberufung nicht rechtzeitig; das Modell sagt das nicht, es bleibt `offen`.

## Nicht modelliert

* § 30 Abs 1 Satz 1 (Zusammentreten nach Notwendigkeit, mindestens vierteljährlich), Satz 2 (Frist „spätestens … für einen Tag in den
  nächsten zwei Wochen“, nicht gerechnet) und Abs 2 (gesetzwidrige Sitzung ohne Einberufung
  nach Abs 1 und die Aufhebung der Beschlüsse innerhalb von sechs Monaten).
* § 30 Abs 3 Z 2 (nachweisliche Zustellung auf Verlangen) und die Berechnung der Rechtzeitigkeit nach § 27 Abs 1.
* § 31 Abs 3 (neuerliche Sitzung bei fehlender Beschlussfähigkeit): sie wird nicht als eigene Schwelle modelliert.
* § 33 (Öffentlichkeit) und § 35 Abs 2 (Abstimmung durch Stimmzettel auf Verlangen).
* § 31 Abs 1 Satz 2 (unbesetzte Mandate und Mandate von Mitgliedern, die mehr als drei Monate ferngeblieben sind, bleiben bei der erforderlichen Zahl außer Betracht): `mitglieder` ist als bereinigte Zahl Eingabe des Aufrufers.
* § 30 Abs 5 bis 8 (Tagesordnung, Aufnahme von Gegenständen, Dringlichkeitsanträge, Änderung der Tagesordnung): nicht modelliert; Abs 7 betrifft die Anträge zur dringlichen Behandlung des Sonderfalls in § 31 Abs 2.

## Lesarten

* „spätestens eine Woche vor dem Sitzungstermin“ (§ 30 Abs 3 Z 1) und die Herabsetzung „auf drei Tage“ (§ 30 Abs 4) sind in Stunden
  gezählt. Ab 168 Stunden ist der Vorlauf in jeder Zählweise ausreichend (`ja`). Nach Kalendertagen kann eine Zustellung am dritten Tag
  vor dem Sitzungstag weniger als 72 Stunden vor der Sitzung liegen, aber nie 48 Stunden oder weniger; daher ist erst unter 48 Stunden
  das Ergebnis `nein` (`vorlauf_drei_tage_grenze`), dazwischen `offen`.
* Fällt der Tag, an dem die Einberufung spätestens übermittelt sein muss, auf einen Samstag, Sonntag oder Feiertag, ordnet der Text keine
  Verschiebung an. Das Modell verschiebt nicht; ob eine Verschiebung gilt, ist nicht entschieden (offene Frage, keine Rechtsprechung
  dazu gefunden).

-/

-- Modultabelle: §§ 30 Abs 1, 3 und 4, 31 Abs 1 und 2, 35 Abs 1 SbgGO (Salzburg) | `vorlauf_woche`, `beschlussfaehigSonderfall`, `beschluss_stichentscheid`, `gleichstand_ohne_vorsitz_abgelehnt`

namespace AustrianLawLean.SbgGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 30 Abs 3 Z 1: eine Woche (168 Stunden) vor dem Sitzungstermin. § 30 Abs 4: drei Tage nur im Einvernehmen
mit der Gemeindevorstehung, daher `offen`. `nein` erst unter 48 Stunden: nach Kalendertagen gezählt kann eine Zustellung am
dritten Tag vor dem Sitzungstag weniger als 72, aber mehr als 48 Stunden vorher liegen (Lesarten im Dateikopf). -/
def vorlauf (stunden : Nat) : Wertung :=
  if 168 ≤ stunden then .ja else if 48 ≤ stunden then .offen else .nein

/-- § 31 Abs 1: beschlussfähig mit mindestens der Hälfte der Mitglieder zur Zeit der Beschlussfassung. -/
def beschlussfaehigRegel (anwesend mitglieder : Nat) (ordnungsgemaess : Bool) : Bool :=
  ordnungsgemaess && mindestensHaelfte anwesend mitglieder

/-- § 31 Abs 2: Sonderfälle (Ehrungen, Geschäftsordnung, Misstrauen, dringliche Behandlung) mit zwei Dritteln. -/
def beschlussfaehigSonderfall (anwesend mitglieder : Nat) (ordnungsgemaess : Bool) : Bool :=
  ordnungsgemaess && mindestensZweiDrittel anwesend mitglieder

/-- § 30 Abs 1: ein Viertel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Bool := mindestensEinTeil 4 verlangende mitglieder

/-- § 35 Abs 1 (offene Abstimmung; bei Stimmzetteln gilt nach § 35 Abs 2 Gleichstand als abgelehnt, das ist hier
nicht modelliert): `ja` zählt die Zustimmungen ohne den Vorsitz, `vorsitzJa` ist die Stimme des Vorsitzes, und `anwesend`
zählt alle Anwesenden einschließlich des Vorsitzes. Die Vorsitzende oder der Vorsitzende stimmt zuletzt; bei
Stimmengleichheit gilt die Meinung, für die sie oder er gestimmt hat. Enthaltung zählt als Nein. Eine unmögliche Eingabe
(mehr Zustimmungen einschließlich des Vorsitzes als Anwesende) entscheidet das Modell nicht: `offen`. -/
def beschluss (ja anwesend : Nat) (vorsitzJa : Bool) : Ergebnis :=
  let zustimmung := if vorsitzJa then ja + 1 else ja
  if anwesend < zustimmung then .offen
  else if mehrAlsHaelfte zustimmung anwesend then .angenommen
  else if vorsitzJa && 2 * zustimmung = anwesend then .angenommen
  else .abgelehnt

/-! ## Einberufung -/

/-- Beispiel: eine Woche reicht; drei Tage sind nur im Einvernehmen offen; einen Tag vorher nicht. -/
example : vorlauf 168 = .ja ∧ vorlauf 72 = .offen ∧ vorlauf 24 = .nein := by decide

/-- Untere Grenze: 48 Stunden sind noch `offen` (nach Kalendertagen kann das der dritte Tag vor dem Sitzungstag sein), 47 Stunden
sind in keiner Zählweise drei Tage. -/
theorem vorlauf_drei_tage_grenze : vorlauf 48 = .offen ∧ vorlauf 47 = .nein := by decide

/-- Grenze der Woche: 167 Stunden sind nicht mehr die Regel. -/
theorem vorlauf_woche : vorlauf 168 = .ja ∧ vorlauf 167 = .offen := by decide

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, fünf anwesend, reicht in der Regel; im Sonderfall braucht es sieben (2/3 von 10 aufgerundet). -/
example : beschlussfaehigRegel 5 10 true = true ∧ beschlussfaehigSonderfall 5 10 true = false ∧
    beschlussfaehigSonderfall 7 10 true = true := by
  decide

/-- Der Sonderfall ist nie leichter als die Regel: zwei Drittel anwesend reichen immer für die Hälfte. -/
theorem sonderfall_schwerer (a m : Nat) (h : beschlussfaehigSonderfall a m true = true) :
    beschlussfaehigRegel a m true = true := by
  unfold beschlussfaehigSonderfall at h
  unfold beschlussfaehigRegel
  simp only [Bool.true_and] at h ⊢
  exact zweiDrittel_stark_genug a m h

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden (ohne Vorsitz) stimmen zu, das reicht. Fünf von zehn Anwesenden mit Vorsitz
dagegen nicht. -/
example : beschluss 6 10 false = .angenommen ∧ beschluss 5 10 false = .abgelehnt := by decide

/-- Stichentscheid bei offener Abstimmung, für jede Zahl `n ≥ 1` und `2 * n` Anwesende, jeweils mit Gleichstand `n` zu `n`:
stimmt der Vorsitz zu (ohne ihn `n - 1` Zustimmungen), gilt der Antrag als angenommen; stimmt er nicht zu (`n` Zustimmungen), ist er abgelehnt. -/
theorem beschluss_stichentscheid (n : Nat) (hn : 1 ≤ n) :
    beschluss (n - 1) (2 * n) true = .angenommen ∧ beschluss n (2 * n) false = .abgelehnt := by
  unfold beschluss mehrAlsHaelfte
  have h1 : n - 1 + 1 = n := by omega
  constructor
  · simp only [h1, ite_true]
    have a : ¬ (2 * n < n) := by omega
    have b : ¬ (2 * n > 2 * n) := by omega
    simp [a, b]
  · have a : ¬ (2 * n < n) := by omega
    have b : ¬ (2 * n > 2 * n) := by omega
    simp [a, b]

/-- Beispiel: vier Zustimmungen ohne Vorsitz, zehn Anwesende. -/
example : beschluss 4 10 true = .angenommen ∧ beschluss 4 10 false = .abgelehnt := by decide

/-- Hat der Vorsitz nicht zugestimmt, ist Gleichstand bei offener Abstimmung abgelehnt: dann gilt die Gegenmeinung. -/
theorem gleichstand_ohne_vorsitz_abgelehnt (ja anwesend : Nat) (h : 2 * ja = anwesend) :
    beschluss ja anwesend false = .abgelehnt := by
  unfold beschluss
  simp only [Bool.false_eq_true, ite_false, Bool.false_and]
  have hn : ¬ (2 * ja > anwesend) := by omega
  have hm : ¬ (anwesend < ja) := by omega
  simp [mehrAlsHaelfte, hn, hm]

/-- Grenze des Verlangens (1/4 der Mitglieder): bei 8 Mitgliedern reichen 2, 1 nicht. -/
example : verlangenReicht 2 8 = true ∧ verlangenReicht 1 8 = false := by decide

end AustrianLawLean.SbgGO.Gemeinderat
