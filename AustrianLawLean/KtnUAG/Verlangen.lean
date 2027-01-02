/-!
# Kärnten: Verlangen auf Einsetzung, ergänzende Beweisanforderungen und Ladungen (K-UAG § 1 Abs 1, § 13 Abs 1 und 3, § 16)

Keine Rechtsauskunft. Siehe README.

Quelle: Gesetz über Untersuchungsausschüsse des Kärntner Landtages (Gesetzesnummer 20000278), geltende Fassung am
2. Jänner 2027, RIS. Dokumentnummern: § 1 `LKT40019474` (seit 8. März 2024), § 13 `LKT40019479` (seit 8. März 2024),
§ 16 `LKT40011562` (seit 30. Juni 2017). Die Vorfassungen (§ 1 `LKT40011558`, § 13 `LKT40011561`) sind nicht
verglichen; die Funktionen sagen nur, was die geltende Fassung bestimmt.

Wortlaut (wörtlich):
* **§ 1 Abs 1 erster Satz:** „ist auf schriftliches Verlangen eines Viertels der Mitglieder des Landtages ein Untersuchungsausschuss einzusetzen.“
* **§ 1 Abs 1 zweiter Satz:** „ist ein Untersuchungsausschuss auf schriftliches Verlangen eines Klubs einzusetzen, wobei dies je Klub nur einmal in der Gesetzgebungsperiode erfolgen darf; für ein solches Verlangen ist die Unterschrift aller im Klub zusammengeschlossenen Mitglieder des Landtages erforderlich.“
* **§ 1 Abs 1 dritter Satz:** „Solange die Beweisaufnahme eines bestehenden Untersuchungsausschusses nicht beendet ist, kann die Einsetzung eines Untersuchungsausschusses nicht verlangt werden.“
* **§ 13 Abs 1:** „Ein Viertel der Ausschussmitglieder kann in einer Sitzung des Ausschusses ergänzende Beweisanforderungen schriftlich verlangen. Das Verlangen wird wirksam, wenn die Mehrheit der Mitglieder in dieser Sitzung nicht den sachlichen Zusammenhang mit dem Untersuchungsgegenstand mit Beschluss bestreitet.“
* **§ 13 Abs 3 (Auszug):** „Wenn der Präsident des Landtages unter Bedachtnahme auf die Beratungen der Präsidialkonferenz gegenüber dem Untersuchungsausschuss begründete Bedenken gegen die Zulässigkeit des Beschlusses gemäß Abs. 1 letzter Satz äußert, wird mit dem Tag des Einlangens dieser Äußerung beim Obmann des Ausschusses das Verlangen auf ergänzende Beweisanforderung wirksam.“
* **§ 16 Abs 1:** „Ein Viertel der Mitglieder des Untersuchungsausschusses kann in einer Sitzung die Ladung von Auskunftspersonen schriftlich verlangen.“ Der letzte Satz lautet wie § 13 Abs 1 (Wirksamkeit bei fehlendem Bestreiten).
* **§ 16 Abs 3:** Dieselbe Regel wie § 13 Abs 3 für Ladungen; dort „wird mit dem Tag des Einlangens dieser Äußerung beim Obmann des Ausschusses das Verlangen auf Ladung wirksam.“
* **§ 16 Abs 2:** „Eine Auskunftsperson kann aufgrund eines Verlangens gemäß Abs. 1 höchstens zweimal geladen und gemäß dem 5. Abschnitt dieses Gesetzes befragt werden.“

## Geltungsbeginn

Die Funktionen gelten für die Fassung vom 8. März 2024 (§ 1, § 13) und vom 30. Juni 2017 (§ 16). Eine Einsetzung oder Ladung
nach einer früheren Fassung ist nicht modelliert.

**Übergang:** Nach Anl. 1, Artikel IV Abs 3 (Novelle LGBl Nr 18/2024) wird ein Untersuchungsausschuss, der beim Inkrafttreten
schon beantragt oder eingesetzt war, nach der bis dahin geltenden Rechtslage geführt. Die Funktionen sind für Verlangen nach dem
8. März 2024 gedacht. Ob ein Verlangen davor gestellt war, ist keine Eingabe dieses Moduls: Das ist `offen`, bis ein Eingabewert
dafür besteht.

## Lesarten

**Ein Viertel ohne Rundung:** Der Text sagt nichts zu Bruchteilen. Das Modell nimmt „mindestens ein Viertel“ als
`n ≤ 4 · k` (exakt, ohne Rundung). Bei 36 Mitgliedern genügen 9, bei 37 braucht es 10 (9 sind 36, also weniger als ein
Viertel von 37).

**Klub und Viertel:** Das Klubverlangen (§ 1 Abs 1 zweiter Satz, „Darüber hinaus“) ist ein eigener Weg neben dem Viertel. Es
verlangt kein Viertel, sondern alle Unterschriften der Klubmitglieder; das Modell fragt Viertel und Klub getrennt.

**Wirksamkeit bei Bestreiten:** § 13 Abs 1 und § 16 Abs 1 sprechen von der „Mehrheit der Mitglieder“ (nicht der
anwesenden). Das Modell zählt die Bestreitenden gegen die Mitgliederzahl `n` (`2 · ja ≤ n` heißt: nicht bestritten).

## Rechtsprechung

Abfrage im RIS nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): keine Entscheidung, die § 1, § 13 oder § 16 dieses Gesetzes
auslegt. Die Funktionen sind der Gesetzeswortlaut.

## Befunde

* **Sperre während der Beweisaufnahme (`laufende_beweisaufnahme_sperrt`):** Solange ein Untersuchungsausschuss Beweise
  aufnimmt, ist auch ein Verlangen mit einem Viertel oder einem Klub nicht möglich (§ 1 Abs 1 dritter Satz).
* **Klub nur einmal je Gesetzgebungsperiode (`klub_zweites_mal_nicht`):** Dieselbe Klubunterschrift zu einem zweiten Zeitpunkt
  wirkt nicht, auch wenn sie vollständig ist.
* **Annahmen zur Form:** Schriftlichkeit, Sitzung, Benennung der Auskunftspersonen und Begründung (§ 13 Abs 1, § 16 Abs 1)
  sind als erfüllt angenommen; das Modell prüft sie nicht.
* **Dritte Ladung ausgeschlossen (`ladung_dritte_nicht`):** Das Viertel kann eine Auskunftsperson zweimal laden lassen, nicht
  öfter (§ 16 Abs 2). Das gilt für Ladungen aufgrund eines Verlangens; eine Ladung durch Beschluss (§ 15) steht nicht darunter.
* **Bestreiten ohne Bedenken (`bestreitung_ohne_bedenken`):** Bestreitet die Mehrheit den Zusammenhang, wird das Verlangen erst
  durch die Bedenken des Präsidenten wirksam (§ 13 Abs 3, für Ladungen § 16 Abs 3).

## Nicht modelliert

* § 1 Abs 2 und Abs 4 bis 9 (Form, Präsidialkonferenz, Fristen von fünf Werktagen, Zurückweisung nach Abs 5): Zuständigkeit
  und Zulässigkeit sind Wertungen; das Modell nimmt sie nicht vorweg. Die Frist von fünf Werktagen (Abs 4) wird nicht
  gerechnet.
* § 1 Abs 5 (Angelegenheit der Landesverwaltung, Verlangen nicht rechtens gestellt): Rechtsfrage, kein Eingabewert.
* § 13 Abs 2 (Inhalt der ergänzenden Beweisanforderung, Frist) und Abs 3 Satz 2 bis 4 (Gutachten, Fristen): nicht modelliert.
* § 15 (Ladung durch Beschluss): kein Viertelverlangen, nicht modelliert.
* Übergang nach Anl. 1 Art IV Abs 3 (siehe Geltungsbeginn): kein Eingabewert für den Stand vor dem Inkrafttreten.
* Ob eine neuerliche Ladung nach § 21 Abs 2 auf die zwei Ladungen des § 16 Abs 2 angerechnet wird: nicht entschieden;
  `bisherigeLadungen` ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: K-UAG § 1 Abs 1, § 13 Abs 1 und 3, § 16: Einsetzung, Ergänzung und Ladung durch ein Viertel | `viertelErreicht`, `verlangenWirksam`, `ladungVerlangbar`

namespace AustrianLawLean.KtnUAG.Verlangen

/-- Ein Viertel der Mitglieder (§ 1 Abs 1, § 13 Abs 1, § 16 Abs 1). `k` von `n` Mitgliedern erreichen ein Viertel genau dann,
    wenn `n ≤ 4 · k` (Lesart: ohne Rundung). -/
def viertelErreicht (n k : Nat) : Bool := decide (n ≤ 4 * k)

/-- Klubverlangen (§ 1 Abs 1 zweiter Satz): Alle `unterschriften` der `klubMitglieder` müssen unterschreiben, und
    der Klub darf in dieser Gesetzgebungsperiode noch nicht verlangt haben (`schonGestellt`). Angenommen ist, dass das
    Verlangen ausdrücklich durch den betreffenden Klub gestellt wird (§ 1 Abs 2). -/
def klubverlangenWirksam (klubMitglieder unterschriften : Nat) (schonGestellt : Bool) : Bool :=
  decide (0 < klubMitglieder) && decide (unterschriften = klubMitglieder) && !schonGestellt

/-- Einsetzung (§ 1 Abs 1): ein Viertel oder ein Klub, und nur solange keine Beweisaufnahme läuft. -/
def einsetzungsverlangenMoeglich (beweisaufnahmeLaeuft viertel klub : Bool) : Bool :=
  !beweisaufnahmeLaeuft && (viertel || klub)

/-- Wirksamkeit eines ergänzenden Verlangens (§ 13 Abs 1 und 3, § 16 Abs 1 und 3): Ein Viertel der `n` Mitglieder verlangt,
    und die Mehrheit bestreitet nicht (`2 · bestreitungJa ≤ n`) oder der Präsident äußert begründete Bedenken. -/
def verlangenWirksam (n k bestreitungJa : Nat) (praesidentBedenken : Bool) : Bool :=
  viertelErreicht n k && (decide (2 * bestreitungJa ≤ n) || praesidentBedenken)

/-- Ladung durch Verlangen (§ 16 Abs 1 und 2): wirksames Verlangen, und die Auskunftsperson ist bisher weniger als zweimal
    aufgrund eines Verlangens geladen (`bisherigeLadungen < 2`). -/
def ladungVerlangbar (n k bestreitungJa : Nat) (praesidentBedenken : Bool) (bisherigeLadungen : Nat) : Bool :=
  verlangenWirksam n k bestreitungJa praesidentBedenken && decide (bisherigeLadungen < 2)

-- Beispiele: ein Viertel (§ 1 Abs 1)

theorem viertel_36_neun_ja : viertelErreicht 36 9 = true ∧ viertelErreicht 36 8 = false := by
  decide

theorem viertel_37_zehn_noetig : viertelErreicht 37 9 = false ∧ viertelErreicht 37 10 = true := by
  decide

-- Klub: alle unterschreiben, nur einmal je Periode

theorem klub_drei_von_vier_reicht_nicht : klubverlangenWirksam 4 3 false = false := by
  decide

theorem klub_zweites_mal_nicht : klubverlangenWirksam 4 4 true = false := by
  decide

theorem klub_alle_unterschreiben : klubverlangenWirksam 4 4 false = true := by
  decide

-- Sperre während der Beweisaufnahme (§ 1 Abs 1 dritter Satz)

theorem laufende_beweisaufnahme_sperrt : einsetzungsverlangenMoeglich true true true = false := by
  decide

theorem ohne_laufende_beweisaufnahme_reicht_klub : einsetzungsverlangenMoeglich false false true = true := by
  decide

-- Bestreiten und Bedenken des Präsidenten (§ 13 Abs 1 und 3)

theorem bestreitung_ohne_bedenken : verlangenWirksam 20 5 11 false = false := by
  decide

theorem bedenken_macht_wirksam : verlangenWirksam 20 5 11 true = true := by
  decide

theorem nicht_bestritten_wirksam : verlangenWirksam 20 5 10 false = true := by
  decide

-- Ladungen (§ 16 Abs 2: höchstens zweimal)

theorem ladung_zweite_ja : ladungVerlangbar 20 5 0 false 1 = true := by
  decide

theorem ladung_dritte_nicht : ladungVerlangbar 20 5 0 false 2 = false := by
  decide

/-- Ein wirksames Verlangen setzt immer ein Viertel der Mitglieder voraus (Satz, kein Beispiel). -/
theorem wirksam_braucht_viertel (n k j : Nat) (b : Bool) (h : verlangenWirksam n k j b = true) :
    viertelErreicht n k = true := by
  simp only [verlangenWirksam, Bool.and_eq_true] at h
  exact h.1

end AustrianLawLean.KtnUAG.Verlangen
