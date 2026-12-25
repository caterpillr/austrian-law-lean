import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Gemeindeordnung 2019: Einberufung, Beschlussfähigkeit und Abstimmung der Gemeindevertretung

Keine Rechtsauskunft. Siehe README.

Das Gesetz nennt das Gemeindeorgan „Gemeindevertretung“, nicht „Gemeinderat“. Das Modul folgt dem Gesetz.

Quelle: RIS, Salzburger Gemeindeordnung 2019, Gesetzesnummer 20001240, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LSB…`). § 30 gilt seit dem 23. Dezember 2026 in der Fassung `LSB40032154`; die hier
wiedergegebenen Stellen (Abs 1, 3 Z 1 und 4) lauten darin wie in der früheren Fassung `LSB40023445` (Stand 25. Dezember 2026):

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
* **§ 31 Abs 3** (`LSB40023446`): „Ist zu Beginn einer Sitzung oder zur Zeit der Beschlussfassung nicht die erforderliche Zahl an
  Mitgliedern der Gemeindevertretung anwesend, kann für denselben Verhandlungsgegenstand eine neuerliche Sitzung einberufen
  werden (§ 30 Abs 2), bei der die Gemeindevertretung ohne Rücksicht auf die Zahl der bei der Beschlussfassung Anwesenden
  beschlussfähig ist. Darauf ist in der Einberufung zu dieser Sitzung hinzuweisen.“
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
* **Eine Woche Vorlauf, drei Tage nur im Einvernehmen (`SbgGO.Gemeinderat.vorlauf`).** Zwischen 48 und 167 Stunden ist das Ergebnis offen: das
  Einvernehmen mit der Gemeindevorstehung (Tatsache) und die besondere Dringlichkeit (Wertung) sind keine Eingaben des Modells.
  Ohne Einvernehmen verlangt der Text die Woche; wie sie in Stunden zu zählen ist, steht unter Lesarten.

## Nicht modelliert

* § 30 Abs 1 Satz 1 (Zusammentreten mindestens vierteljährlich) und Abs 2 (gesetzwidrige Sitzung ohne Einberufung nach Abs 1 und die
  Aufhebung der Beschlüsse innerhalb von sechs Monaten). Die Frist nach dem Verlangen rechnet `SbgGO/Sitzung.lean`.
* § 30 Abs 3 Z 2 (nachweisliche Zustellung auf Verlangen) und die Berechnung der Rechtzeitigkeit nach § 27 Abs 1.
* „soweit gesetzlich nicht anderes bestimmt ist“ (§ 35 Abs 1): abweichende Mehrheiten sind nicht gerechnet; `SbgGO.Gemeinderat.beschluss` ist nur
  der Regelfall.
* § 33 (Öffentlichkeit) und § 35 Abs 2 (Abstimmung durch Stimmzettel auf Verlangen).
* § 31 Abs 1 Satz 2 (unbesetzte Mandate und Mandate von Mitgliedern, die mehr als drei Monate ferngeblieben sind, bleiben bei der erforderlichen Zahl außer Betracht): Die Zahl der Mitglieder ist als bereinigte Zahl Eingabe des Aufrufers; Annahme: Als anwesend zählt nur, wer auch in dieser Zahl enthalten ist.
* § 30 Abs 5 (Festsetzung der Tagesordnung, Fragestunde) und Abs 6 (Amtsberichte); Abs 5a, 7 und 8 stehen in `SbgGO/Sitzung.lean`.

## Lesarten

* „spätestens eine Woche vor dem Sitzungstermin“ (§ 30 Abs 3 Z 1) und die Herabsetzung „auf drei Tage“ (§ 30 Abs 4) sind in Stunden
  gezählt. Ab 168 Stunden ist der Vorlauf in jeder Zählweise ausreichend (ja). Nach Kalendertagen kann eine Zustellung am dritten Tag
  vor dem Sitzungstag weniger als 72 Stunden vor der Sitzung liegen, aber nie 48 Stunden oder weniger; daher ist erst unter 48 Stunden
  das Ergebnis nein (`vorlauf_drei_tage_grenze`), dazwischen offen.
* Fällt der Tag, an dem die Einberufung spätestens übermittelt sein muss, auf einen Samstag, Sonntag oder Feiertag, ordnet der Text keine
  Verschiebung an. Annahme des Modells: ohne Verschiebung gerechnet, weil der Text keine anordnet (§ 45 Abs 3 NÖ GO ordnet sie
  dagegen ausdrücklich an). Geklärt ist die Frage damit nicht; Rechtsprechung dazu wurde nicht gefunden.

-/

-- Modultabelle: §§ 30 Abs 1, 3 und 4, 31 Abs 1 bis 3, 35 Abs 1 SbgGO (Salzburg) | `sbg_vorlauf_woche`, `beschlussfaehig_neuerlich_ohne_zahl`, `beschluss_stichentscheid`, `gleichstand_ohne_vorsitz_abgelehnt`

namespace AustrianLawLean.SbgGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 30 Abs 3 Z 1: eine Woche (168 Stunden) vor dem Sitzungstermin. § 30 Abs 4: drei Tage nur im Einvernehmen
mit der Gemeindevorstehung, daher offen. Annahme: ohne Verschiebung bei Samstag, Sonntag oder Feiertag gerechnet, weil der
Text keine anordnet (anders § 45 Abs 3 NÖ GO, der sie ausdrücklich anordnet). Nein erst unter 48 Stunden: nach Kalendertagen gezählt kann eine Zustellung am
dritten Tag vor dem Sitzungstag weniger als 72, aber mehr als 48 Stunden vorher liegen (Lesarten im Dateikopf). -/
def vorlauf (stunden : Nat) : Wertung :=
  if 168 ≤ stunden then .ja else if 48 ≤ stunden then .offen else .nein

/-- § 31 Abs 1: beschlussfähig mit mindestens der Hälfte der Mitglieder zur Zeit der Beschlussfassung. -/
def beschlussfaehigRegel (anwesend mitglieder : Nat) (ordnungsgemaess : Bool) : Wertung :=
  pruefeZahl anwesend mitglieder (ordnungsgemaess && mindestensHaelfte anwesend mitglieder)

/-- § 31 Abs 2: Sonderfälle (Ehrungen, Geschäftsordnung, Misstrauen, dringliche Behandlung) mit zwei Dritteln. -/
def beschlussfaehigSonderfall (anwesend mitglieder : Nat) (ordnungsgemaess : Bool) : Wertung :=
  pruefeZahl anwesend mitglieder (ordnungsgemaess && mindestensZweiDrittel anwesend mitglieder)

/-- § 31 Abs 3: neuerliche Sitzung, ohne Rücksicht auf die Zahl der Anwesenden beschlussfähig. Annahme, nicht geprüft: Zuvor
war die erforderliche Zahl nicht anwesend, und die Sitzung ist für denselben Verhandlungsgegenstand einberufen. Lesart: Der
Absatz erlässt nur die Zahl; die ordnungsgemäße Einberufung aller Mitglieder (Abs 1) bleibt Voraussetzung. hingewiesen: die
Einberufung weist darauf hin; fehlt der Hinweis, nennt der Text keine Rechtsfolge, also offen. -/
def beschlussfaehigNeuerlich (anwesend mitglieder : Nat) (ordnungsgemaess hingewiesen : Bool) : Wertung :=
  if mitglieder = 0 ∨ mitglieder < anwesend then .offen
  else if !ordnungsgemaess then .nein
  else if hingewiesen then .ja else .offen

/-- § 30 Abs 1: ein Viertel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Wertung :=
  pruefeZahl verlangende mitglieder (mindestensEinTeil 4 verlangende mitglieder)

/-- § 35 Abs 1 (offene Abstimmung; bei Stimmzetteln gilt nach § 35 Abs 2 Gleichstand als abgelehnt, das ist hier
nicht modelliert): ja zählt die Zustimmungen ohne den Vorsitz, vorsitzJa ist die Stimme des Vorsitzes, und anwesend
zählt alle Anwesenden einschließlich des Vorsitzes. Die Vorsitzende oder der Vorsitzende stimmt zuletzt; bei
Stimmengleichheit gilt die Meinung, für die sie oder er gestimmt hat. Enthaltung zählt als Nein. Unmögliche Eingaben
(mehr Zustimmungen einschließlich des Vorsitzes als Anwesende, oder ohne den Vorsitz alle Anwesenden dafür) entscheidet das
Modell nicht: offen. -/
def beschluss (ja anwesend : Nat) (vorsitzJa : Bool) : Ergebnis :=
  let zustimmung := if vorsitzJa then ja + 1 else ja
  if anwesend < zustimmung then .offen
  else if !vorsitzJa && (anwesend ≤ ja && 0 < anwesend) then .offen
  else if mehrAlsHaelfte zustimmung anwesend then .angenommen
  else if vorsitzJa && 2 * zustimmung = anwesend then .angenommen
  else .abgelehnt

/-! ## Einberufung -/

/-- Beispiel: eine Woche reicht; drei Tage sind nur im Einvernehmen offen; einen Tag vorher nicht. -/
example : vorlauf 168 = .ja ∧ vorlauf 72 = .offen ∧ vorlauf 24 = .nein := by decide

/-- Untere Grenze: 48 Stunden sind noch offen (nach Kalendertagen kann das der dritte Tag vor dem Sitzungstag sein), 47 Stunden
sind in keiner Zählweise drei Tage. -/
theorem vorlauf_drei_tage_grenze : vorlauf 48 = .offen ∧ vorlauf 47 = .nein := by decide

/-- Grenze der Woche: 167 Stunden sind nicht mehr die Regel. -/
theorem sbg_vorlauf_woche : vorlauf 168 = .ja ∧ vorlauf 167 = .offen := by decide

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, fünf anwesend, reicht in der Regel; im Sonderfall braucht es sieben (2/3 von 10 aufgerundet). -/
example : beschlussfaehigRegel 5 10 true = .ja ∧ beschlussfaehigSonderfall 5 10 true = .nein ∧
    beschlussfaehigSonderfall 7 10 true = .ja ∧ beschlussfaehigRegel 10 10 false = .nein := by
  decide

/-- Neuerliche Sitzung: auch ein Anwesender von zehn reicht mit Hinweis; ohne Hinweis offen, ohne ordnungsgemäße Einberufung nein. -/
example : beschlussfaehigNeuerlich 1 10 true true = .ja ∧ beschlussfaehigNeuerlich 1 10 true false = .offen ∧
    beschlussfaehigNeuerlich 10 10 false true = .nein := by decide

/-- Unmögliche Zahlen bleiben offen: null Mitglieder, mehr Anwesende als Mitglieder. -/
example : beschlussfaehigRegel 0 0 true = .offen ∧ beschlussfaehigSonderfall 11 10 true = .offen ∧
    beschlussfaehigNeuerlich 0 0 true true = .offen ∧ beschlussfaehigNeuerlich 11 10 true true = .offen ∧
    beschlussfaehigNeuerlich 10 10 true true = .ja ∧ verlangenReicht 0 0 = .offen ∧ verlangenReicht 11 10 = .offen := by decide

/-- Mit Hinweis in der Einberufung hängt die neuerliche Sitzung an keiner Zahl der Anwesenden. -/
theorem beschlussfaehig_neuerlich_ohne_zahl (a m : Nat) (hm : 0 < m) (ha : a ≤ m) :
    beschlussfaehigNeuerlich a m true true = .ja := by
  have h : ¬ (m = 0 ∨ m < a) := by omega
  simp [beschlussfaehigNeuerlich, h]

/-- Der Sonderfall ist nie leichter als die Regel: zwei Drittel anwesend reichen immer für die Hälfte. -/
theorem sonderfall_schwerer (a m : Nat) (h : beschlussfaehigSonderfall a m true = .ja) :
    beschlussfaehigRegel a m true = .ja := by
  unfold beschlussfaehigSonderfall at h
  unfold beschlussfaehigRegel
  rw [pruefeZahl_ja] at h ⊢
  obtain ⟨hm, ha, hb⟩ := h
  rw [Bool.true_and] at hb ⊢
  exact ⟨hm, ha, zweiDrittel_stark_genug a m hb⟩

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden (ohne Vorsitz) stimmen zu, das reicht. Fünf von zehn Anwesenden mit Vorsitz
dagegen nicht. -/
example : beschluss 6 10 false = .angenommen ∧ beschluss 5 10 false = .abgelehnt := by decide

/-- Unmöglich und daher offen: ohne den Vorsitz alle Anwesenden dafür, oder mehr Zustimmungen als Anwesende. -/
example : beschluss 10 10 false = .offen ∧ beschluss 10 10 true = .offen ∧ beschluss 9 10 true = .angenommen ∧
    beschluss 0 0 false = .abgelehnt := by decide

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
  · have c : ¬ (2 * n ≤ n) := by omega
    have a : ¬ (2 * n < n) := by omega
    have b : ¬ (2 * n > 2 * n) := by omega
    simp [a, b, c]

/-- Beispiel: vier Zustimmungen ohne Vorsitz, zehn Anwesende. -/
example : beschluss 4 10 true = .angenommen ∧ beschluss 4 10 false = .abgelehnt := by decide

/-- Hat der Vorsitz nicht zugestimmt, ist Gleichstand bei offener Abstimmung abgelehnt: dann gilt die Gegenmeinung. -/
theorem gleichstand_ohne_vorsitz_abgelehnt (ja anwesend : Nat) (h : 2 * ja = anwesend) :
    beschluss ja anwesend false = .abgelehnt := by
  unfold beschluss
  simp only [Bool.false_eq_true, ite_false, Bool.false_and]
  have hn : ¬ (2 * ja > anwesend) := by omega
  have hm : ¬ (anwesend < ja) := by omega
  have hk : ¬ (anwesend ≤ ja ∧ 0 < anwesend) := by omega
  simp [mehrAlsHaelfte, hn, hm, hk]

/-- Grenze des Verlangens (1/4 der Mitglieder): bei 8 Mitgliedern reichen 2, 1 nicht. -/
example : verlangenReicht 2 8 = .ja ∧ verlangenReicht 1 8 = .nein ∧ verlangenReicht 2 9 = .nein := by decide

end AustrianLawLean.SbgGO.Gemeinderat
