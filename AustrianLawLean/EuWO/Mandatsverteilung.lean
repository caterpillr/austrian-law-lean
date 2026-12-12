import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Europawahl: Sperrklausel, Mandate und Vorzugsstimmen (§§ 3, 63, 73, 77 EuWO)

Fassung: RIS, geltende Fassungen am 11. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436). Die im RIS ausgewiesene Fassung vom 1. Mai 2029 unterscheidet sich von der heutigen in
keiner der hier zitierten Bestimmungen. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 3 Abs 1 EuWO (`NOR40250899`): „Das Bundesgebiet bildet einen einheitlichen Wahlkörper.“

§ 63 Abs 1 EuWO (`NOR40190983`): „Der Wähler kann eine Vorzugsstimme für einen Bewerber der Parteiliste der von
ihm gewählten Partei vergeben.“ Abs 3: „Die Bezeichnung eines Bewerbers durch den Wähler gilt als nicht
beigesetzt, wenn mehrere Bewerber bezeichnet wurden oder der Bezeichnete Bewerber einer Partei ist, die der Wähler
nicht gewählt hat.“

§ 73 Abs 1 EuWO (`NOR12015727`): „Jeder Bewerber eines veröffentlichten Wahlvorschlags hat durch jede gültige
Bezeichnung seines Namens auf dem amtlichen Stimmzettel durch den Wähler eine Vorzugsstimme erhalten.“

§ 77 EuWO (`NOR40161140`): „(1) Die Bundeswahlbehörde stellt zunächst auf Grund der ihr von den
Landeswahlbehörden gemäß § 76 übermittelten Niederschriften die Parteisummen für das ganze Bundesgebiet fest.
(2) Parteien, denen im ganzen Bundesgebiet weniger als 4 % der abgegebenen gültigen Stimmen zugefallen sind,
haben keinen Anspruch auf die Zuweisung von Mandaten. (3) Auf die übrigen Parteien werden die Mandate nach der
Wahlzahl verteilt, die nach den Abs. 4 und 5 zu berechnen ist. (4) Die Summen der Parteistimmen werden, nach
ihrer Größe geordnet, nebeneinander geschrieben; unter jeder Summe wird die Hälfte geschrieben, darunter das
Drittel, das Viertel und die weiterfolgenden Teilzahlen. (5) Sämtliche Teilzahlen sind in absteigender
Reihenfolge zu ordnen. Die Wahlzahl ist die Teilzahl, die an jener Stelle steht, die der Anzahl der auf Grund
dieses Bundesgesetzes zu wählenden Mitglieder des Europäischen Parlaments entspricht. (6) Jede Partei erhält
soviele Mandate wie die Wahlzahl in ihrer Parteisumme enthalten ist. Wenn nach dieser Berechnungsmethode zwei oder
mehrere Parteien auf ein Mandat den gleichen Anspruch haben, entscheidet das Los. (7) Die zu vergebenden Mandate
werden zunächst der Reihe nach jenen Bewerbern zugewiesen, die im Bundesgebiet Vorzugsstimmen im Ausmaß von
mindestens 5 % der auf ihre Parteiliste entfallenen gültigen Stimmen erzielt haben. Die Reihenfolge der
Zuweisung der Mandate richtet sich hierbei nach der Reihenfolge der Vorzugsstimmenzahlen eines jeden Bewerbers,
wobei die Reihenfolge mit der Höchstzahl der Vorzugsstimmen beginnt, der jeweils die nächstniedrigere Anzahl der
Vorzugsstimmen folgt. Hätten Bewerber auf die Zuweisung eines Mandats den gleichen Anspruch, so sind die
Reihungsvermerke der Bewerber auf der Parteiliste maßgebend. (8) Mandate einer Partei, die auf Grund der
Vorzugsstimmen nicht oder nicht zur Gänze an Bewerber vergeben werden können, sind den Bewerbern in der
Reihenfolge zuzuweisen, in der sie auf der Parteiliste angeführt sind. Hierbei bleiben Bewerber außer Betracht,
die bereits auf Grund ihrer Vorzugsstimme ein Mandat zugewiesen erhalten haben. (9) Nicht gewählte Bewerber sind
für den Fall, daß ein Mandat ihrer Liste erledigt wird, zu berücksichtigen. Hierbei sind die Abs. 7 und 8
anzuwenden.“

Die Zahl der in Österreich zu wählenden Mitglieder des Europäischen Parlaments steht nicht in der EuWO (§ 77
Abs 5 spricht von der „Anzahl der auf Grund dieses Bundesgesetzes zu wählenden Mitglieder“); sie folgt aus dem
Unionsrecht. Das Modell rechnet deshalb mit jeder Zahl `k` von Mandaten; die Beispiele nehmen 20 an.

## Rechtsprechung

Abgefragt (RIS-Website, 11. 12. 2026): VfGH, Suchfeld Norm „EuWO“ (keine Treffer) und Suchworte
„Europawahlordnung“ (13 Treffer: neun Entscheidungen über Wahlanfechtungen, zwei Rechtssätze dazu, B598/97 und
G144/96). Über die Schnittstelle (`ris.py judikatur`, VfGH): Norm „EuropawahlO §77“ keine Treffer, „EuropawahlO
§80“ fünf (siehe `EuWO.Wahlvorschlag`). Zur Sperrklausel und zu den Vorzugsstimmen der
EuWO hat keiner der Treffer in der Sache entschieden.

* **VfGH WI-8/04, 18. 8. 2004** (`ECLI:AT:VFGH:2004:WI8.2004`, VfSlg 17269): Der Listenerste einer Partei focht die
  Europawahl 2004 an, weil das einzige Mandat seiner Partei nach § 77 Abs 7 einem Bewerber mit Vorzugsstimmen
  zugewiesen worden war, und begehrte, § 77 Abs 7 als verfassungswidrig aufzuheben. Der VfGH wies die Anfechtung als
  verspätet zurück, »ohne dass der Verfassungsgerichtshof auf die Frage der Legitimation des Anfechtungswerbers und
  die von ihm geltend gemachten Anfechtungsgründe eingehen konnte«. Über § 77 Abs 7 ist damit nicht entschieden; zur
  Frist siehe `EuWO.Wahlvorschlag.anfechtung_wi8_04`.
* Zur Sperrklausel der NRWO (4 %) siehe VfGH WI-5/06 im Kopf von `NRWO.Mandatsverteilung`; eine Entscheidung zu § 77
  Abs 2 EuWO wurde nicht gefunden.

## Befunde

* **Mehr als ein Einundzwanzigstel sichert ein Mandat, über vier Prozent zu liegen nicht (`mandat_sicher_europawahl`,
  `vier_prozent_ohne_mandat`):** Hat eine Partei über der Sperrklausel mehr als den `(k+1)`-ten Teil der Stimmen der
  Parteien über der Sperrklausel, erhält sie im Modell des § 77 Abs 4 bis 6 sicher ein Mandat (für jede
  Parteienzahl, jede Mandatszahl `k` und jede Stimmenverteilung; allgemein für D'Hondt `mandat_sicher`; Gleichstand
  im Modell nach dem Index statt durch das Los). Bei 20 Mandaten ist das ein Einundzwanzigstel, rund 4,76 %; die 4 %
  des § 77 Abs 2 liegen darunter. Dass weniger nicht in jedem Fall reicht, zeigt ein Beispiel: Eine Partei mit 100
  von 2 101 Stimmen (4,76 %) gegen eine Partei mit 2 001 liegt über der Sperrklausel und erhält kein Mandat, mit einer
  Stimme mehr erhält sie eines (in diesem Beispiel ist die Grenze scharf).
* **Mehr Stimmen kosten nie ein Mandat, auch nicht über die Sperrklausel hinweg (`verteilung_monoton`):** Erhält eine
  Partei zusätzliche Stimmen, während alle anderen gleich bleiben, sinkt ihre Mandatszahl nie, für jede
  Stimmenverteilung (im Modell: Gleichstand nach dem Index statt durch das Los). Das ist nicht selbstverständlich:
  Die zusätzlichen Stimmen heben die Gesamtzahl, sodass andere Parteien unter die 4 % fallen können; das schadet
  der Partei nicht (`dhondt_monoton_allgemein`: D'Hondt ist monoton in den eigenen Stimmen und in den Verlusten der
  anderen). Anders das erste und zweite Ermittlungsverfahren der NRWO
  (`NRWO.Mandatsverteilung.wahlzahl_nicht_monoton`).
* **Unter der Sperrklausel kein Mandat (`unter_sperrklausel_kein_mandat`):** Eine Partei unter 4 % erhält nie ein
  Mandat, sobald eine Partei die Sperrklausel überwindet. Überwindet keine Partei die Sperrklausel (erst ab 26 Listen
  möglich), regelt § 77 nicht, was gilt; das Modell sagt dann `none` (`mandate`, `keine_partei_ueber_vier`).
  Gleichwertigkeit mit dem Wortlaut des § 77 Abs 4 bis 6 (Wahlzahl als `k`-größte Teilzahl): `wahlzahl_gleich_dhondt`,
  ohne Gleichstand (Losentscheid nicht modelliert), mit den Parteien über der Sperrklausel als Teilzahltafel
  (**Lesart**, siehe `teilnehmend`).
* **Die Schwelle verschlechtert den eigenen Platz nie (`vorzug_schadet_nie`):** Erreicht ein Bewerber 5 % der
  Stimmen seiner Partei als Vorzugsstimmen, steht er in der Reihenfolge der Zuweisung nie hinter dem Platz, den er
  ohne diese Schwelle hätte, für jede Liste (anderen Bewerbern können die Vorzugsstimmen eines Bewerbers das Mandat
  kosten, siehe unten). Wer die Schwelle erreicht und mehr Vorzugsstimmen als alle anderen hat, erhält das erste
  Mandat der Partei, gleich auf welchem Listenplatz (`meiste_vorzugsstimmen_erstes_mandat`); der Listenerste ohne 5 % kann dann
  leer ausgehen (`listenerster_kann_leer_ausgehen`, der Fall der Anfechtung VfGH WI-8/04, dort nicht in der Sache
  entschieden).

## Nicht modelliert

* Der Losentscheid bei gleichem Anspruch (§ 77 Abs 6 Satz 2): Das Modell gibt bei Gleichstand das Mandat der Partei
  mit dem kleineren Index (`NRWO.Mandatsverteilung.besser`); der Gleichwertigkeitssatz schließt Gleichstand aus.
* Was eine gültige Stimme und eine gültige Vorzugsstimme ist (§§ 62 bis 65, § 63 Abs 2 und 3); das Modell nimmt die
  Parteisummen und die Vorzugsstimmen je Bewerber als Eingabe. Die „abgegebenen gültigen Stimmen“ (§ 77 Abs 2) liest
  es als Summe aller Parteisummen (Lesart).
* Was gilt, wenn keine Partei die Sperrklausel überwindet (siehe `mandate`).
* Die Ermittlung in Stimmbezirken und Ländern (§§ 66 bis 76), Einsprüche (§ 79), die Berufung auf ein frei gewordenes
  Mandat (§ 77 Abs 9, § 81) und die gemeinsame Durchführung mit anderen Wahlen (§ 82).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EuWO.Mandatsverteilung

open NRWO.Mandatsverteilung

/-! ## Sperrklausel und Verteilung (§ 77 Abs 1 bis 6) -/

/-- § 77 Abs 2: Keinen Anspruch haben Parteien mit „weniger als 4 %“ der abgegebenen gültigen Stimmen; über der
    Sperrklausel ist also, wer mindestens 4 % hat. Ganzzahlig: `s / gesamt ≥ 1/25` heißt `gesamt ≤ 25 * s`
    (und `0 < gesamt`). -/
def ueberVierProzent (s gesamt : Nat) : Bool := 0 < gesamt && gesamt ≤ 25 * s

/-- Grenze der 4 % beidseitig: Bei 10 000 gültigen Stimmen ist eine Partei mit 400 Stimmen über der Sperrklausel,
    mit 399 nicht. -/
theorem sperrklausel_grenze : ueberVierProzent 400 10000 = true ∧ ueberVierProzent 399 10000 = false := by
  decide

/-- § 77 Abs 2 und 3: Die Parteisummen, mit denen die Mandate verteilt werden. Parteien unter der Sperrklausel
    zählen mit null Stimmen, auch für die Teilzahlen und die Wahlzahl (**Lesart**: Abs 3 verteilt die Mandate „auf
    die übrigen Parteien“ nach der Wahlzahl; Abs 4 nennt nur „die Summen der Parteistimmen“. Nähme man die Parteien
    unter 4 % in die Tafel auf, würde die Wahlzahl kleiner, und weil sie nach Abs 2 nichts erhalten, blieben Mandate
    unverteilt, im Beispiel `sperrklausel_bindet` eines der 20). `summe n stimmen` sind die abgegebenen gültigen
    Stimmen (Lesart, siehe Kopf). Parteien sind `0, …, n - 1`. -/
def teilnehmend (n : Nat) (stimmen : Nat → Nat) (i : Nat) : Nat :=
  if ueberVierProzent (stimmen i) (summe n stimmen) then stimmen i else 0

/-- § 77 Abs 3 bis 6: Mandate jeder Partei bei `k` zu vergebenden Mandaten, schrittweise nach D'Hondt
    (`NRWO.Mandatsverteilung.dhondt`; gleichwertig mit der Wahlzahl des Gesetzes, `wahlzahl_gleich_dhondt`).
    Nur sinnvoll, wenn mindestens eine Partei die Sperrklausel überwindet; sonst gäbe die Gleichstandsregel alle
    Mandate der Partei 0. Das Ergebnis mit dieser Unterscheidung ist `mandate`. -/
def verteilung (n k : Nat) (stimmen : Nat → Nat) : Nat → Nat :=
  dhondt n k (teilnehmend n stimmen)

/-- § 77 Abs 2 bis 6 mit ehrlichem Ergebnis: `none`, wenn keine Partei die Sperrklausel überwindet (dann regelt
    § 77 nicht, wer die Mandate erhält), sonst die Verteilung. -/
def mandate (n k : Nat) (stimmen : Nat → Nat) : Option (Nat → Nat) :=
  if summe n (teilnehmend n stimmen) = 0 then none else some (verteilung n k stimmen)

/-- Ausgewiesen (Anwendung von `NRWO.Mandatsverteilung.dhondt_summe`): `verteilung` vergibt immer genau `k`
    Mandate; bedeutsam nur, wenn eine Partei die Sperrklausel überwindet (siehe `mandate`). -/
theorem verteilung_summe (n k : Nat) (hn : 0 < n) (stimmen : Nat → Nat) :
    summe n (verteilung n k stimmen) = k :=
  dhondt_summe n k hn _

/-- Ausgewiesen (Anwendung von `NRWO.Mandatsverteilung.dhondt_aequivalent_wahlzahl`): § 77 Abs 4 bis 6 rechnet
    wie § 107 Abs 4 bis 6 NRWO; die Wahlzahl als `k`-größte Teilzahl und die Division der Parteisummen ergeben ohne
    Gleichstand dieselben Mandate wie das schrittweise Verfahren `verteilung` mit `k' + 1` Mandaten, für jede
    Partei. Die Hypothesen an konkreten Daten: `beispiel_sieben_wahlzahl` rechnet die Wahlzahl des Gesetzes für das
    Beispiel mit sieben Parteien unabhängig nach. -/
theorem wahlzahl_gleich_dhondt (n k' : Nat) (hn : 0 < n) (stimmen : Nat → Nat)
    (hwZ : 0 < (wahlzahlDhondt n k' (teilnehmend n stimmen)).1)
    (hKeinGleichstand : ∀ i, i < n → i ≠ besterIndex n (teilnehmend n stimmen)
        (dhondt n k' (teilnehmend n stimmen)) →
      teilnehmend n stimmen i * (wahlzahlDhondt n k' (teilnehmend n stimmen)).2 ≠
        (wahlzahlDhondt n k' (teilnehmend n stimmen)).1 *
          (dhondt n (k' + 1) (teilnehmend n stimmen) i + 1)) (i : Nat) (hi : i < n) :
    mandateNachWahlzahl (teilnehmend n stimmen) (wahlzahlDhondt n k' (teilnehmend n stimmen)).1
      (wahlzahlDhondt n k' (teilnehmend n stimmen)).2 i = verteilung n (k' + 1) stimmen i :=
  dhondt_aequivalent_wahlzahl n k' hn _ hwZ hKeinGleichstand i hi

/-! ### Hilfssätze über D'Hondt -/

/-- Hat eine Partei `j < n` Stimmen, so gewinnt den nächsten Schritt eine Partei mit Stimmen. -/
theorem besterIndex_positiv {n : Nat} (hn : 0 < n) (s m : Nat → Nat) {j : Nat} (hj : j < n)
    (hsj : 0 < s j) : 0 < s (besterIndex n s m) := by
  by_cases hw : j = besterIndex n s m
  · rw [← hw]; exact hsj
  · have h := besterIndex_max hn s m j hj hw
    simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    rcases Nat.eq_zero_or_pos (s (besterIndex n s m)) with h0 | h0
    · rw [h0] at h
      rcases h with h | ⟨h, _⟩
      · simp at h
      · have : s j * (m (besterIndex n s m) + 1) = 0 := by simpa using h.symm
        rcases Nat.mul_eq_zero.mp this with h1 | h1 <;> omega
    · exact h0

/-- Eine Partei ohne Stimmen erhält nach D'Hondt kein Mandat, sobald eine Partei `j < n` Stimmen hat (für jede
    Mandatszahl). -/
theorem dhondt_null (n k : Nat) (hn : 0 < n) (s : Nat → Nat) {j : Nat} (hj : j < n)
    (hsj : 0 < s j) (i : Nat) (hi : s i = 0) : dhondt n k s i = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [dhondt]
    have hpos := besterIndex_positiv hn s (dhondt n k s) hj hsj
    have hne : i ≠ besterIndex n s (dhondt n k s) := by
      intro h; rw [← h, hi] at hpos; omega
    simp [hne, ih]

/-- Hat Partei `q` nach `k` Schritten kein Mandat, ist jede Partei `j` mit `m_j` Mandaten mindestens `m_j`-mal so
    stark wie `q`: `s q * m_j ≤ s j`. -/
theorem ohne_mandat_schranke (n k : Nat) (hn : 0 < n) (s : Nat → Nat) {q : Nat} (hq : q < n)
    (h0 : dhondt n k s q = 0) (j : Nat) : s q * dhondt n k s j ≤ s j := by
  induction k generalizing j with
  | zero => simp [dhondt]
  | succ k ih =>
    have hw : q ≠ besterIndex n s (dhondt n k s) := by
      intro h; simp [dhondt, ← h] at h0
    have h0' : dhondt n k s q = 0 := by simpa [dhondt, hw] using h0
    by_cases hj : j = besterIndex n s (dhondt n k s)
    · have hb := besterIndex_max hn s (dhondt n k s) q hq hw
      rw [← hj] at hb
      simp only [besser, h0', Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
        beq_iff_eq] at hb
      simp only [dhondt, ← hj, ite_true]
      rcases hb with hb | ⟨hb, _⟩ <;> simp at hb <;> omega
    · simp only [dhondt, hj, ite_false]
      exact ih h0' j

/-- Summen vertragen einen gemeinsamen Faktor: aus `a * f j ≤ g j` für alle `j < n` folgt die Ungleichung der
    Summen. -/
theorem summe_mul_le (n a : Nat) (f g : Nat → Nat) (h : ∀ j, j < n → a * f j ≤ g j) :
    a * summe n f ≤ summe n g := by
  induction n with
  | zero => simp [summe]
  | succ m ih =>
    simp only [summe, Nat.mul_add]
    have := ih (fun j hj => h j (by omega))
    have := h m (by omega)
    omega

/-- **Sitzgarantie** nach D'Hondt: Hat eine Partei mehr als den `(k+1)`-ten Teil aller (teilnehmenden) Stimmen,
    erhält sie mindestens ein Mandat, für jede Parteienzahl, jede Mandatszahl `k` und jede Stimmenverteilung. -/
theorem mandat_sicher (n k : Nat) (hn : 0 < n) (s : Nat → Nat) {q : Nat} (hq : q < n)
    (h : summe n s < (k + 1) * s q) : 0 < dhondt n k s q := by
  rcases Nat.eq_zero_or_pos (dhondt n k s q) with h0 | h0
  · exfalso
    have hb := summe_mul_le n (s q)
      (fun i => if i = q then dhondt n k s i + 1 else dhondt n k s i) s (by
        intro j hj
        by_cases hjq : j = q
        · subst hjq; simp [h0]
        · simp only [hjq, ite_false]; exact ohne_mandat_schranke n k hn s hq h0 j)
    rw [summe_inc n q hq, dhondt_summe n k hn s] at hb
    rw [Nat.mul_comm] at h
    omega
  · exact h0

/-- D'Hondt ist monoton in den eigenen Stimmen und in den Verlusten der anderen: Hat Partei `p` in `s'` mindestens so
    viele Stimmen wie in `s` und jede andere Partei höchstens so viele, erhält `p` in `s'` mindestens so viele
    Mandate (für jede Parteienzahl, jede Mandatszahl und alle Verteilungen; verallgemeinert
    `NRWO.Mandatsverteilung.dhondt_monoton`, dessen Beweis er folgt). -/
theorem dhondt_monoton_allgemein (n k p : Nat) (hn : 0 < n) (hp : p < n)
    (s s' : Nat → Nat) (hsp : s p ≤ s' p) (hoth : ∀ i, i < n → i ≠ p → s' i ≤ s i) :
    dhondt n k s p ≤ dhondt n k s' p := by
  by_cases hle : dhondt n k s p ≤ dhondt n k s' p
  · exact hle
  · exfalso
    have hlt : dhondt n k s' p < dhondt n k s p := by omega
    have hsum : summe n (dhondt n k s') = summe n (dhondt n k s) := by
      rw [dhondt_summe n k hn s', dhondt_summe n k hn s]
    obtain ⟨q, hqn, hqp, hqlt⟩ := schubfach_summe n (dhondt n k s') (dhondt n k s) hsum p hp hlt
    have hp_pos : 0 < dhondt n k s p := by omega
    have hq_pos : 0 < dhondt n k s' q := by omega
    have h1 := dhondt_gewinner_schlaegt_nichtgewonnen n k hn s hqn (Ne.symm hqp) hp_pos
    have h2 := dhondt_gewinner_schlaegt_nichtgewonnen n k hn s' hp hqp hq_pos
    have h1' : besser (s' p) (dhondt n k s' p + 1) p (s q) (dhondt n k s q + 1) q = true :=
      besser_mono_links hsp (by omega) h1
    have hsq : s' q ≤ s q := hoth q hqn hqp
    have hcycle := besser_trans hq_pos (by omega : 0 < dhondt n k s' p + 1)
      (by omega : 0 < dhondt n k s q + 1) h2 h1'
    simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hcycle
    have hle_d : dhondt n k s q + 1 ≤ dhondt n k s' q := by omega
    have hmul : s q * (dhondt n k s q + 1) ≤ s q * dhondt n k s' q := Nat.mul_le_mul_left _ hle_d
    have hmul2 : s' q * (dhondt n k s q + 1) ≤ s q * (dhondt n k s q + 1) :=
      Nat.mul_le_mul_right _ hsq
    omega

/-! ### Sätze über § 77 Abs 2 bis 6 -/

/-- Erhöht man `f` an der Stelle `p < n` um `d`, wächst die Summe um `d`. -/
theorem summe_add_at (n p d : Nat) (hp : p < n) (f : Nat → Nat) :
    summe n (fun i => if i = p then f i + d else f i) = summe n f + d := by
  induction d with
  | zero => simp
  | succ d ih =>
    have := summe_inc n p hp (fun i => if i = p then f i + d else f i)
    have hfun : (fun i => if i = p then (if i = p then f i + d else f i) + 1
        else (if i = p then f i + d else f i)) = (fun i => if i = p then f i + (d + 1) else f i) := by
      funext i; by_cases h : i = p <;> simp [h]; omega
    rw [hfun] at this; omega

/-- Ein Summand ist höchstens die Summe. -/
theorem le_summe' {n i : Nat} (hi : i < n) (f : Nat → Nat) : f i ≤ summe n f := by
  induction n with
  | zero => omega
  | succ m ih =>
    simp only [summe]
    by_cases h : i = m
    · subst h; omega
    · have := ih (by omega); omega

/-- Die Stimmen nach einem Zuwachs von `d` Stimmen für Partei `p` (alle anderen gleich). -/
def plus (stimmen : Nat → Nat) (p d : Nat) : Nat → Nat :=
  fun i => if i = p then stimmen i + d else stimmen i

/-- Mit mehr Stimmen bleibt eine Partei über der Sperrklausel, wenn sie es war. -/
theorem teilnehmend_eigene (n p d : Nat) (hp : p < n) (s : Nat → Nat) :
    teilnehmend n s p ≤ teilnehmend n (plus s p d) p := by
  have hsum : summe n (plus s p d) = summe n s + d := summe_add_at n p d hp s
  simp only [teilnehmend, plus, ite_true, hsum]
  by_cases h : ueberVierProzent (s p) (summe n s) = true
  · have h' : ueberVierProzent (s p + d) (summe n s + d) = true := by
      simp only [ueberVierProzent, Bool.and_eq_true, decide_eq_true_eq] at h ⊢; omega
    simp [h, h']
  · simp only [Bool.not_eq_true] at h; simp [h]

/-- Wächst eine andere Partei, kann eine Partei unter die Sperrklausel fallen, aber nie darüber steigen. -/
theorem teilnehmend_fremde (n p d : Nat) (hp : p < n) (s : Nat → Nat) (i : Nat) (hi : i < n)
    (hip : i ≠ p) : teilnehmend n (plus s p d) i ≤ teilnehmend n s i := by
  have hsum : summe n (plus s p d) = summe n s + d := summe_add_at n p d hp s
  have hle := le_summe' hi s
  simp only [teilnehmend, plus, hip, ite_false, hsum]
  by_cases h' : ueberVierProzent (s i) (summe n s + d) = true
  · have h : ueberVierProzent (s i) (summe n s) = true := by
      simp only [ueberVierProzent, Bool.and_eq_true, decide_eq_true_eq] at h' ⊢; omega
    simp [h, h']
  · simp only [Bool.not_eq_true] at h'; simp [h']

/-- **Mehr Stimmen kosten nie ein Mandat** (§ 77 Abs 2 bis 6): Erhält Partei `p` zusätzlich `d` Stimmen, während
    alle anderen gleich bleiben, erhält sie mindestens so viele Mandate wie vorher, für jede Parteienzahl, jede
    Mandatszahl und jede Stimmenverteilung, auch wenn dadurch andere Parteien unter die Sperrklausel fallen (im
    Modell `verteilung`: Gleichstand nach dem Index statt durch das Los). -/
theorem verteilung_monoton (n k p d : Nat) (hp : p < n) (s : Nat → Nat) :
    verteilung n k s p ≤ verteilung n k (plus s p d) p := by
  unfold verteilung
  apply dhondt_monoton_allgemein n k p (by omega) hp
  · exact teilnehmend_eigene n p d hp s
  · intro i hi hip
    exact teilnehmend_fremde n p d hp s i hi hip

/-- § 77 Abs 2: Eine Partei unter der Sperrklausel erhält kein Mandat, sobald eine Partei `j` sie überwindet (für
    jede Parteienzahl, Mandatszahl und Stimmenverteilung). -/
theorem unter_sperrklausel_kein_mandat (n k : Nat) (s : Nat → Nat) {i j : Nat} (hj : j < n)
    (hjs : ueberVierProzent (s j) (summe n s) = true) (hjpos : 0 < s j)
    (hi : ueberVierProzent (s i) (summe n s) = false) : verteilung n k s i = 0 := by
  apply dhondt_null n k (by omega) _ hj (by simp [teilnehmend, hjs]; exact hjpos)
  simp [teilnehmend, hi]

/-- Sitzgarantie für die Europawahl (im Modell `verteilung`, Gleichstand nach dem Index): Wer über der
    Sperrklausel liegt und mehr als den `(k+1)`-ten Teil der Stimmen aller Parteien über der Sperrklausel hat, erhält
    mindestens ein Mandat, für jede Parteienzahl, jede Mandatszahl und jede Stimmenverteilung. -/
theorem mandat_sicher_europawahl (n k : Nat) (hn : 0 < n) (s : Nat → Nat) {q : Nat} (hq : q < n)
    (hs : ueberVierProzent (s q) (summe n s) = true)
    (h : summe n (teilnehmend n s) < (k + 1) * s q) : 0 < verteilung n k s q := by
  apply mandat_sicher n k hn _ hq
  simpa [teilnehmend, hs] using h

/-- 26 Parteien mit je 100 Stimmen: Jede hat 3,85 %, keine überwindet die Sperrklausel, `mandate` sagt `none`. -/
theorem keine_partei_ueber_vier :
    ueberVierProzent 100 2600 = false ∧ (mandate 26 20 (fun i => if i < 26 then 100 else 0)).isNone = true := by
  decide

/-- Ohne abgegebene gültige Stimmen überwindet keine Partei die Sperrklausel (die Rechnung `gesamt ≤ 25 * s` allein
    würde mit `gesamt = 0` und `s = 0` „über vier Prozent“ sagen; der Nenner null ist ausgeschlossen). -/
theorem ohne_stimmen_keine_sperrklausel : ueberVierProzent 0 0 = false := by
  decide

/-- Das ehrliche Ergebnis `mandate` ist genau dann die Verteilung `verteilung`, wenn eine Partei die Sperrklausel
    überwindet (Gegenstück zu `keine_partei_ueber_vier`): sonst `none`, nie eine stille Verteilung. -/
theorem mandate_some (n k : Nat) (stimmen : Nat → Nat) (h : summe n (teilnehmend n stimmen) ≠ 0) :
    mandate n k stimmen = some (verteilung n k stimmen) := by
  simp [mandate, h]

/-! ### Beispiele mit 20 Mandaten -/

/-- Zwei Parteien: 2 001 und 100 Stimmen. -/
def zweiParteien (b : Nat) : Nat → Nat
  | 0 => 2001
  | 1 => b
  | _ => 0

/-- **Über der Sperrklausel ohne Mandat** (20 Mandate), Grenze scharf: Mit 100 von 2 101 Stimmen (4,76 %) ist die
    kleine Partei über der Sperrklausel und erhält kein Mandat; mit 101 Stimmen erhält sie eines. Nach
    `mandat_sicher` reicht schon jedes `b` mit `21 * b > 2001 + b`, also `b ≥ 101`. Gerechnet mit
    `dhondtListe` (nach `NRWO.Mandatsverteilung.dhondtListe_eq_dhondt` gleich `dhondt`). -/
theorem vier_prozent_ohne_mandat :
    ueberVierProzent 100 2101 = true ∧
    dhondtListe 2 20 (teilnehmend 2 (zweiParteien 100)) = [20, 0] ∧
    dhondtListe 2 20 (teilnehmend 2 (zweiParteien 101)) = [19, 1] := by
  decide

/-- Dasselbe in `verteilung` ausgedrückt (über `dhondtListe_eq_dhondt`). -/
theorem vier_prozent_ohne_mandat' :
    verteilung 2 20 (zweiParteien 100) 1 = 0 ∧ verteilung 2 20 (zweiParteien 101) 1 = 1 := by
  have h1 := dhondtListe_eq_dhondt 2 20 (by omega) (teilnehmend 2 (zweiParteien 100)) 1 (by omega)
  have h2 := dhondtListe_eq_dhondt 2 20 (by omega) (teilnehmend 2 (zweiParteien 101)) 1 (by omega)
  have e := vier_prozent_ohne_mandat
  rw [e.2.1] at h1; rw [e.2.2] at h2
  exact ⟨h1.symm, h2.symm⟩

/-- Der Wert `some …` von `mandate` am Beispiel der zwei Parteien: Die kleine Partei hat mit 100 Stimmen kein Mandat,
    mit 101 Stimmen eines (über `mandate_some` und `vier_prozent_ohne_mandat'`). -/
theorem mandate_zwei_parteien :
    (mandate 2 20 (zweiParteien 100)).map (fun f => f 1) = some 0 ∧
    (mandate 2 20 (zweiParteien 101)).map (fun f => f 1) = some 1 := by
  rw [mandate_some 2 20 _ (by decide), mandate_some 2 20 _ (by decide)]
  exact ⟨congrArg some vier_prozent_ohne_mandat'.1, congrArg some vier_prozent_ohne_mandat'.2⟩

/-- Sieben Parteien (fiktive Stimmen in Hundert): fünf über der Sperrklausel, zwei darunter (2,95 % und 2,70 %). -/
def siebenParteien : Nat → Nat
  | 0 => 2536 | 1 => 2452 | 2 => 2322 | 3 => 1108 | 4 => 1014 | 5 => 295 | 6 => 270
  | _ => 0

/-- Verteilung der 20 Mandate auf die sieben Parteien: 6, 5, 5, 2, 2; die beiden Parteien unter 4 % erhalten
    keines. Ohne Sperrklausel änderte sich hier nichts: Auch D'Hondt auf alle sieben Parteien gibt ihnen keines
    (die Sperrklausel bindet in diesem Beispiel nicht). -/
theorem beispiel_sieben :
    dhondtListe 7 20 (teilnehmend 7 siebenParteien) = [6, 5, 5, 2, 2, 0, 0] ∧
    dhondtListe 7 20 siebenParteien = [6, 5, 5, 2, 2, 0, 0] := by
  decide

/-- Gesetzesformulierung des § 77 Abs 4 bis 6 am Beispiel der sieben Parteien: Die 20. größte Teilzahl ist
    2 536/6 (unabhängige Zählbedingung `istKGroessteTeilzahl`: weniger als 20 Teilzahlen echt größer, mindestens 20
    größer oder gleich), und die Division der Parteisummen durch diese Wahlzahl ergibt dieselben Mandate wie das
    schrittweise Verfahren. -/
theorem beispiel_sieben_wahlzahl :
    istKGroessteTeilzahl 7 20 (teilnehmend 7 siebenParteien) 2536 6 ∧
    (List.range 7).map (mandateNachWahlzahl (teilnehmend 7 siebenParteien) 2536 6) = [6, 5, 5, 2, 2, 0, 0] := by
  refine ⟨⟨⟨0, 6, by omega, by omega, by omega, by decide, rfl⟩, by decide, by decide⟩, by decide⟩

/-- Wo die Sperrklausel bindet: Zehn Parteien, neun mit 1 000 bis 1 008 Stimmen und eine mit 370 (3,93 % von
    9 406). -/
def zehnParteien : Nat → Nat
  | 9 => 370
  | i => if i < 9 then 1000 + i else 0

/-- Die Sperrklausel kostet die Partei mit 3,93 % hier ein Mandat: Ohne Sperrklausel (D'Hondt auf alle zehn
    Parteien) erhielte sie das 19. Mandat, weil 370 mehr ist als jedes Drittel der großen Parteien (höchstens 336);
    mit Sperrklausel erhält sie keines, und die beiden Mandate gehen an die zwei größten Parteien. -/
theorem sperrklausel_bindet :
    summe 10 zehnParteien = 9406 ∧ ueberVierProzent 370 9406 = false ∧
    dhondtListe 10 20 zehnParteien = [2, 2, 2, 2, 2, 2, 2, 2, 3, 1] ∧
    dhondtListe 10 20 (teilnehmend 10 zehnParteien) = [2, 2, 2, 2, 2, 2, 2, 3, 3, 0] := by
  decide

/-- `sperrklausel_bindet` für `verteilung` selbst (nicht nur für `dhondtListe`, über `dhondtListe_eq_dhondt`): Die Partei
    mit 370 Stimmen (3,93 %) erhält kein Mandat, die Parteien 8 und 9 (Index 7 und 8) erhalten je drei. Ohne
    Sperrklausel in der Verteilung (`dhondt` auf `zehnParteien`) hätte die Partei eines. -/
theorem verteilung_zehn_parteien :
    verteilung 10 20 zehnParteien 9 = 0 ∧ verteilung 10 20 zehnParteien 7 = 3 ∧
    verteilung 10 20 zehnParteien 8 = 3 := by
  have e := sperrklausel_bindet.2.2.2
  have h9 := dhondtListe_eq_dhondt 10 20 (by omega) (teilnehmend 10 zehnParteien) 9 (by omega)
  have h7 := dhondtListe_eq_dhondt 10 20 (by omega) (teilnehmend 10 zehnParteien) 7 (by omega)
  have h8 := dhondtListe_eq_dhondt 10 20 (by omega) (teilnehmend 10 zehnParteien) 8 (by omega)
  rw [e] at h9 h7 h8
  exact ⟨h9.symm, h7.symm, h8.symm⟩

/-! ## Vorzugsstimmen (§ 77 Abs 7 und 8) -/

/-- § 77 Abs 7 Satz 1: Vorzugsstimmen „im Ausmaß von mindestens 5 % der auf ihre Parteiliste entfallenen gültigen
    Stimmen“; ganzzahlig `parteistimmen ≤ 20 * v`. -/
def schwelle (parteistimmen v : Nat) : Bool := parteistimmen ≤ 20 * v

/-- Die Vorzugsstimmen des Bewerbers auf Listenplatz `i + 1` (Index `i`) einer Liste. -/
def vs (l : List Nat) (i : Nat) : Nat := l.getD i 0

/-- Ein Platz außerhalb der Liste hat keine Vorzugsstimmen. -/
theorem vs_ausserhalb : vs [3, 4] 2 = 0 ∧ vs [] 0 = 0 ∧ vs [3, 4] 1 = 4 := by
  decide

/-- Bewerber `i` hat die Schwelle des § 77 Abs 7 erreicht. -/
def vorzug (P : Nat) (l : List Nat) (i : Nat) : Bool := schwelle P (vs l i)

/-- § 77 Abs 7 Satz 2 und 3: Bewerber `j` geht Bewerber `i` in der Zuweisung nach Vorzugsstimmen vor: mehr
    Vorzugsstimmen, bei gleicher Zahl der bessere Listenplatz. -/
def vorVorzug (l : List Nat) (j i : Nat) : Bool :=
  vs l i < vs l j || (vs l j == vs l i && j < i)

/-- Platz (ab 0) eines Bewerbers `i` in der Reihenfolge der Zuweisung, wenn er die Schwelle erreicht hat (`mit =
    true`) bzw. nicht (`mit = false`); die anderen Bewerber nach ihren tatsächlichen Vorzugsstimmen.
    § 77 Abs 7: Mit Schwelle stehen vor ihm die Bewerber mit Schwelle, die ihm nach `vorVorzug` vorgehen.
    § 77 Abs 8: Ohne Schwelle stehen vor ihm alle anderen Bewerber mit Schwelle und die Bewerber ohne Schwelle auf
    früheren Listenplätzen. Die Zählung über Platzzahlen statt einer sortierten Liste ist eine gleichwertige
    Umformulierung (Beispiele `zuweisung_wie_im_text`). -/
def platzAls (P : Nat) (l : List Nat) (i : Nat) (mit : Bool) : Nat :=
  if mit then
    (List.range l.length).countP fun j => vorzug P l j && vorVorzug l j i
  else
    (List.range l.length).countP (fun j => j != i && vorzug P l j) +
      (List.range i).countP fun j => !vorzug P l j

/-- Der Platz eines Bewerbers in der Reihenfolge der Zuweisung (§ 77 Abs 7 und 8). -/
def platz (P : Nat) (l : List Nat) (i : Nat) : Nat := platzAls P l i (vorzug P l i)

/-- Bewerber `i` erhält eines der `m` Mandate seiner Partei. -/
def gewaehlt (P m : Nat) (l : List Nat) (i : Nat) : Bool := platz P l i < m

/-- Gewählte Bewerber (Indizes) einer Liste. -/
def gewaehlte (P m : Nat) (l : List Nat) : List Nat :=
  (List.range l.length).filter (gewaehlt P m l)

/-- § 77 Abs 7 und 8 als Reihenfolge nach dem Wortlaut: zuerst die Bewerber mit Schwelle, sortiert nach
    `vorVorzug` (Einfügen), dann die übrigen in der Reihenfolge der Liste. -/
def einfuegen (l : List Nat) (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if vorVorzug l x y then x :: y :: ys else y :: einfuegen l x ys

/-- Siehe `einfuegen`. -/
def reihenfolge (P : Nat) (l : List Nat) : List Nat :=
  ((List.range l.length).filter (vorzug P l)).foldr (einfuegen l) [] ++
    (List.range l.length).filter fun j => !vorzug P l j

/-- Grenze der 5 % beidseitig: Bei 1 000 Stimmen der Partei erreichen 50 Vorzugsstimmen die Schwelle, 49 nicht. -/
theorem schwelle_grenze : schwelle 1000 50 = true ∧ schwelle 1000 49 = false := by decide

/-- **Die Schwelle verschlechtert den eigenen Platz nie:** Für jeden Bewerber ist der Platz, den er mit erreichter
    Schwelle hat (`mit = true`), nie schlechter als der Platz ohne Schwelle, bei unveränderten Vorzugsstimmen der
    anderen, für jede Liste und jede Parteisumme. -/
theorem vorzug_schadet_nie (P : Nat) (l : List Nat) (i : Nat) :
    platzAls P l i true ≤ platzAls P l i false := by
  simp only [platzAls, ite_true, Bool.false_eq_true, ite_false]
  have h : (List.range l.length).countP (fun j => vorzug P l j && vorVorzug l j i) ≤
      (List.range l.length).countP (fun j => j != i && vorzug P l j) := by
    apply List.countP_mono_left
    intro j _ hj
    simp only [Bool.and_eq_true] at hj ⊢
    refine ⟨?_, hj.1⟩
    have h2 := hj.2
    simp only [vorVorzug, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h2
    simp only [bne_iff_ne, ne_eq]
    intro hji; subst hji; omega
  omega

/-- **Meiste Vorzugsstimmen, erstes Mandat:** Erreicht ein Bewerber die Schwelle und hat er mehr Vorzugsstimmen als
    jeder andere Bewerber der Liste, steht er an erster Stelle der Zuweisung und erhält das erste Mandat der
    Partei, gleich auf welchem Listenplatz (für jede Liste und jede Mandatszahl ab 1). -/
theorem meiste_vorzugsstimmen_erstes_mandat (P m : Nat) (l : List Nat) (i : Nat)
    (hs : vorzug P l i = true) (hmax : ∀ j, j < l.length → j ≠ i → vs l j < vs l i) (hm : 0 < m) :
    platz P l i = 0 ∧ gewaehlt P m l i = true := by
  have h0 : platz P l i = 0 := by
    simp only [platz, hs, platzAls, ite_true]
    rw [List.countP_eq_zero]
    intro j hj hp
    simp only [List.mem_range] at hj
    simp only [Bool.and_eq_true, vorVorzug, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
      beq_iff_eq] at hp
    by_cases hji : j = i
    · subst hji; omega
    · have := hmax j hj hji; omega
  exact ⟨h0, by simp [gewaehlt, h0, hm]⟩

/-- **Der Listenerste kann leer ausgehen** (Anwendung; die Lage der Anfechtung VfGH WI-8/04, dort nicht in der Sache
    entschieden): Partei mit 1 000 Stimmen und einem Mandat; der Listenerste hat 40 Vorzugsstimmen (unter 5 %), der
    Zweite 50 (genau 5 %): Der Zweite erhält das Mandat. Mit 49 Vorzugsstimmen bliebe es beim Listenersten. -/
theorem listenerster_kann_leer_ausgehen :
    gewaehlte 1000 1 [40, 50, 0] = [1] ∧ gewaehlte 1000 1 [40, 49, 0] = [0] := by
  decide

/-- Gleichstand der Vorzugsstimmen (§ 77 Abs 7 Satz 3): Der bessere Listenplatz entscheidet; bei zwei Mandaten
    und drei Bewerbern mit Schwelle bleibt der mit den wenigsten Vorzugsstimmen außen vor, und § 77 Abs 8 kommt
    nicht mehr zum Zug. -/
theorem vorzug_gleichstand :
    gewaehlte 1000 1 [0, 60, 60] = [1] ∧ gewaehlte 1000 2 [0, 50, 70, 60] = [2, 3] := by
  decide

/-- Gleichwertigkeit mit der Reihenfolge nach dem Wortlaut (Beispiele): Die ersten `m` der Reihenfolge
    `reihenfolge` sind genau die Bewerber, die `gewaehlt` auswählt, und `platz` ist ihr Index darin. -/
theorem zuweisung_wie_im_text :
    reihenfolge 1000 [40, 50, 0, 120, 50] = [3, 1, 4, 0, 2] ∧
    (List.range 5).map (platz 1000 [40, 50, 0, 120, 50]) =
      (List.range 5).map (fun j => [3, 1, 4, 0, 2].idxOf j) ∧
    gewaehlte 1000 3 [40, 50, 0, 120, 50] = [1, 3, 4] := by
  decide

/-! ## Anwendungen der allgemeinen Sätze auf konkrete Daten -/

/-- `mandat_sicher_europawahl` für die kleine Partei mit 101 von 2 102 Stimmen: 2 102 < 21 · 101 = 2 121, also
    mindestens ein Mandat. -/
example : 0 < verteilung 2 20 (zweiParteien 101) 1 :=
  mandat_sicher_europawahl 2 20 (by decide) _ (q := 1) (by decide) (by decide) (by decide)

/-- `unter_sperrklausel_kein_mandat` für die Partei mit 370 von 9 406 Stimmen (Index 9) im Beispiel der zehn
    Parteien. -/
example : verteilung 10 20 zehnParteien 9 = 0 :=
  unter_sperrklausel_kein_mandat 10 20 zehnParteien (j := 0) (by decide) (by decide) (by decide) (by decide)

/-- `verteilung_monoton` für die kleine Partei: mit einer Stimme mehr (101 statt 100) nicht weniger Mandate. -/
example : verteilung 2 20 (zweiParteien 100) 1 ≤ verteilung 2 20 (plus (zweiParteien 100) 1 1) 1 :=
  verteilung_monoton 2 20 1 1 (by decide) _

/-- `vorzug_schadet_nie` für den Bewerber auf Listenplatz 2 (50 Vorzugsstimmen bei 1 000 Parteistimmen). -/
example : platzAls 1000 [40, 50, 0, 120, 50] 1 true ≤ platzAls 1000 [40, 50, 0, 120, 50] 1 false :=
  vorzug_schadet_nie _ _ _

/-- `meiste_vorzugsstimmen_erstes_mandat` für den Bewerber auf Listenplatz 4 mit 120 Vorzugsstimmen. -/
example : platz 1000 [40, 50, 0, 120, 50] 3 = 0 ∧ gewaehlt 1000 1 [40, 50, 0, 120, 50] 3 = true :=
  meiste_vorzugsstimmen_erstes_mandat 1000 1 _ 3 (by decide) (by decide) (by decide)

end AustrianLawLean.EuWO.Mandatsverteilung
