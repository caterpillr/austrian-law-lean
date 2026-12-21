import AustrianLawLean.AlVG.Altersteilzeitgeld

/-!
# Altersteilzeitgeld (Art. 2 §§ 27 und 28 AlVG): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `AlVG.Altersteilzeitgeld` für **alle** Eingaben (Arbeitszeiten, Entgelte, Wochen, Beträge in Cent), wo das
Ausgangsmodul einzelne Werte prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut und Dokumentnummern von
§ 27 (`NOR40280223`) und § 28 (`NOR40270646`) AlVG stehen im Kopf von `AlVG.Altersteilzeitgeld` (geltende Fassung vom 16. Dezember 2026).

Alle Sätze gelten für das **Modell**. Wo das Modell eine Lesart wählt (Bezugsgröße des Bandes nach Abs 2 Z 2, Deckel des Aufwands beim aufgerundeten Mindest-Lohnausgleich, Durchrechnung unter
sechs Monaten offen, Abgeltung als Bruch ohne Rundung), steht das beim Satz. Sätze, die nur eine Definition ausrollen, sind als „ausgewiesen“ gekennzeichnet und stehen nicht als
Beleg für Gesetzesinhalt in den Befunden: `arbeitszeitVerringert_ja_gdw`, `durchrechnung_ja_gdw`, `entgeltUndAbfertigungErfuellt_gdw`, `anpassungErforderlich_gdw`, `mehrarbeitSchliesstAus_gdw`,
`ausgeschlossen_gdw`, `anspruch_im_bezugszeitraum_unabhaengig_vom_tatsaechlichen`.

## Befunde

* **Im Modell ist die Arbeitszeit-Wertung außerhalb des Bandes nein, nie offen (`arbeitszeitVerringert_nein_ausserhalb_band`, `arbeitszeitVerringert_offen_gdw`):**
  Das ist eine Eigenschaft des Modells und folgt aus seiner Lesart (Lesart des Ausgangsmoduls): Das Band von 40 bis 60 vH bezieht sich auf die bisherige Arbeitszeit. Gestützt wird sie von „der vorherigen Normalarbeitszeit“ in Abs 3 Satz 1; der Text sagt aber nicht, ob bei einer bisherigen Arbeitszeit über der gesetzlichen Normalarbeitszeit stattdessen diese die Bezugsgröße ist (bisher 400, gesetzlich 385, neu 154: 38,5 vH der bisherigen, 40 vH der gesetzlichen). Bei dieser Lesart und ohne Durchrechnung nach Abs 3 (nicht in `anspruchDemGrunde` verdrahtet) ist das Ergebnis außerhalb des Bandes für jede gesetzliche oder kollektivvertragliche Normalarbeitszeit nein, nie offen.
  Offen ist es im Modell genau dann, wenn das Band eingehalten ist und die bisherige Arbeitszeit über der gesetzlichen oder kollektivvertraglichen lag (das Ausgangsmodul entscheidet das so; der Text sagt dazu nichts).
* **Mindest-Lohnausgleich: scharfe Schwelle im Modell (`lohnausgleichMindestens_gdw`):** Ein Lohnausgleich genügt genau dann, wenn Oberwert ≤ Unterwert + 2 · Lohnausgleich
  (in ganzen Cent: „mindestens 50 vH“ verlangt bei ungeradem Unterschied den aufgerundeten halben Cent); jeder höhere Lohnausgleich genügt auch (`entgeltUndAbfertigungErfuellt_mono`). Das Aufrunden folgt aus „mindestens“, weil Beträge ganze Cent sind: bei ungeradem Unterschied (Oberwert 4001, Unterwert 2000, Unterschied 2001) liegt die Schwelle bei 1001 Cent, also knapp über 50 vH.
* **Deckel des Aufwands (`lohnausgleichAufwand_gedeckelt`, `lohnausgleichAufwand_hoeher_ohne_wirkung`, `abgeltung_gedeckelt`):** Bei gleichen Dienstgeberbeiträgen erhöht ein Lohnausgleich über dem Mindest-Lohnausgleich (50 vH; dass der Deckel beim aufgerundeten Betrag liegt und nicht beim halben Cent, ist eine Lesart des Ausgangsmoduls)
  den Lohnausgleichs-Aufwand nach Abs 5 Satz 1 und 2 nicht (Dienstgeberbeiträge und Sozialversicherungs-Mehraufwand sind Eingaben und werden nicht berührt; bei höherem Entgelt fallen in der Wirklichkeit höhere Dienstgeberbeiträge an; Abs 5 Satz 3 knüpft den Mehraufwand an das Entgelt einschließlich Lohnausgleich); die Abgeltung ist (Abs 5 Satz 1 und 7 für die 80 vH; Abs 5 Satz 4, monatliche Teilbeträge, nicht modelliert; die Eingaben gelten für denselben Zeitraum) für jeden Lohnausgleich höchstens 80 vH von (halber Unterschiedsbetrag + Dienstgeberbeiträge + Sozialversicherungs-Mehraufwand).
* **Ein Ausschluss oder ein fehlendes Merkmal schlägt die offene Wertung (`anspruch_nein_wenn_ausgeschlossen`, `anspruch_nein_wenn_wochen_fehlen`, `anspruch_nein_wenn_nicht_pensionsnah`, `anspruch_offen_nur_wenn_alles_andere_erfuellt`):**
  Für jede Eingabe, auch bei offener Arbeitszeit-Wertung, ist der Anspruch dem Grunde nach nein, wenn ein Ausschluss nach Abs 4 vorliegt, weniger als 884 Wochen vorliegen oder die Pensionsnähe fehlt;
  offen ist er nur, wenn alles andere erfüllt ist. Annahmen: „alles andere“ und „Ausschluss“ meinen nur die in `anspruchDemGrunde` verdrahteten Merkmale; die Ausnahme des Abs 4 Satz 2 (`langeVersicherungAusnahme`), die Ausschlüsse nach § 28 und die Durchrechnung nach Abs 3 gehen nur über die Eingabe „ausgeschlossen“ bzw. gar nicht ein.
* **Durchrechnung (`durchrechnung_nein_ueber_sechs_monate`):** Lesart des Ausgangsmoduls: ja nur bei genau sechs Monaten, Band 20 bis 80 vH und ausgeglichenen Schwankungen; unter sechs Monaten offen, über sechs Monate nein. Das nein heißt nur, dass Abs 3 Satz 1 („auch“ zulässig) nicht greift; ein flaches Band nach Abs 2 Z 2 bleibt unberührt.
* **Zeitbezug:** Z 2 („im letzten Jahr“) und Z 3 lit a („in den letzten zwölf vollen Kalendermonaten“) sind im Ausgangsmodul als Einzelwerte der Eingaben modelliert; einen Zeitverlauf prüft dieses Modul nicht.

## Ausgewiesene Sätze (kein Befund)

Diese Sätze entfalten eine Definition und sagen über das Gesetz nichts, was nicht schon in der Definition steht:

* `arbeitszeitVerringert_ja_gdw`, `durchrechnung_ja_gdw`, `entgeltUndAbfertigungErfuellt_gdw`: die Grenzen der Definitionen als Äquivalenz.
* `anpassungErforderlich_gdw`: Im Modell sind die Teilbeträge anzupassen bei mehr als 2 000 Cent Unterschied, in beide Richtungen. Abs 5 Satz 6 nennt nur Lohnerhöhungen; die Anpassung in beide Richtungen ist eine Modellwahl des Ausgangsmoduls, kein Gesetzesinhalt, und „sofern“ im Text ist kein Umkehrschluss („genau dann“).
* `mehrarbeitSchliesstAus_gdw`, `ausgeschlossen_gdw`: Das Gesetz nennt die Rechtsfolge („so gebührt … kein“, § 28 Abs 1; Abs 4 Satz 1); dass sie nur dann eintritt, ist eine Modellwahl.
* `anspruch_im_bezugszeitraum_unabhaengig_vom_tatsaechlichen` (entfaltet `massgeblicherWert`): Im Zeitraum nach Abs 3 Satz 2 hängt das Ergebnis weder von der tatsächlichen bisherigen Arbeitszeit noch vom tatsächlichen Oberwert ab (der Text ordnet an, sie so zu behandeln, als ob „keine Herabsetzung der Arbeitszeit und keine Verminderung des Entgelts vorgelegen wären“). Lesart des Ausgangsmoduls: nur bisherige Arbeitszeit und Oberwert werden ersetzt, nicht die neue Arbeitszeit und der Unterwert.

## Rechtsprechung

Keine eigene Abfrage; die Abfragen (Justiz zu §§ 27 und 28) stehen im Kopf von `AlVG.Altersteilzeitgeld`, VwGH und VfGH sind dort nicht abgefragt.
Die Sätze dieses Moduls sind Aussagen über das Modell und stützen sich auf keine Entscheidung.

## Nicht modelliert

Dieses Modul fügt dem Ausgangsmodul nichts hinzu; was dort unter „Nicht modelliert“ steht, gilt weiter.

* Nicht modelliert (Abs 5 Satz 4, wie im Ausgangsmodul): monatliche Teilbeträge; die Eingaben gelten für denselben Zeitraum.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 28 AlVG (Allaussagen) | `arbeitszeitVerringert_nein_ausserhalb_band`, `lohnausgleichMindestens_gdw`, `abgeltung_gedeckelt`, `anspruch_nein_wenn_ausgeschlossen`

namespace AustrianLawLean.AlVG.AltersteilzeitgeldAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AlVG.Altersteilzeitgeld

/-! ## Abs 2 Z 2: Arbeitszeitband -/

/-- Hilfssatz: `nein` auf der rechten Seite entscheidet die Kleene-Konjunktion. -/
theorem und_nein_rechts (x : Wertung) : Wertung.und x .nein = .nein := by cases x <;> rfl

/-- Außerhalb des Bandes von 40 bis 60 vH der bisherigen Arbeitszeit ist Z 2 im Modell für jede gesetzliche oder kollektivvertragliche Normalarbeitszeit nein, nie offen (folgt aus der Lesart des Ausgangsmoduls, das Band auf die bisherige Arbeitszeit zu beziehen). -/
theorem arbeitszeitVerringert_nein_ausserhalb_band (bisher gesetzlichOderKV neu : Nat)
    (h : ¬ (40 * bisher ≤ 100 * neu ∧ 100 * neu ≤ 60 * bisher)) :
    arbeitszeitVerringert bisher gesetzlichOderKV neu = .nein := by
  have hb : (decide (40 * bisher ≤ 100 * neu) && decide (100 * neu ≤ 60 * bisher)) = false := by
    by_cases h1 : 40 * bisher ≤ 100 * neu
    · have h2 : ¬ 100 * neu ≤ 60 * bisher := fun h2 => h ⟨h1, h2⟩
      simp [h2]
    · simp [h1]
  unfold arbeitszeitVerringert
  rw [hb]
  exact und_nein_rechts _

/-- Z 2 ist im Modell offen genau dann, wenn das Band eingehalten ist und die bisherige Arbeitszeit über der gesetzlichen oder kollektivvertraglichen lag (Lesart: der Text sagt dazu nichts). -/
theorem arbeitszeitVerringert_offen_gdw (bisher gesetzlichOderKV neu : Nat) :
    arbeitszeitVerringert bisher gesetzlichOderKV neu = .offen ↔
      (40 * bisher ≤ 100 * neu ∧ 100 * neu ≤ 60 * bisher) ∧ gesetzlichOderKV < bisher := by
  unfold arbeitszeitVerringert
  by_cases h1 : gesetzlichOderKV < bisher <;> by_cases h2 : 60 * gesetzlichOderKV ≤ 100 * bisher <;>
    by_cases h3 : 40 * bisher ≤ 100 * neu <;> by_cases h4 : 100 * neu ≤ 60 * bisher <;>
    simp [h1, h2, h3, h4, Wertung.und, Wertung.ofBool]

/-- (Ausgewiesen: entfaltet die Definition.) Z 2 ist ja genau dann, wenn die bisherige Arbeitszeit die gesetzliche oder kollektivvertragliche nicht überstieg, sie diese um höchstens 40 vH unterschritt und die neue Arbeitszeit
    im Band von 40 bis 60 vH der bisherigen liegt. -/
theorem arbeitszeitVerringert_ja_gdw (bisher gesetzlichOderKV neu : Nat) :
    arbeitszeitVerringert bisher gesetzlichOderKV neu = .ja ↔
      bisher ≤ gesetzlichOderKV ∧ 60 * gesetzlichOderKV ≤ 100 * bisher ∧
        40 * bisher ≤ 100 * neu ∧ 100 * neu ≤ 60 * bisher := by
  unfold arbeitszeitVerringert
  by_cases h1 : gesetzlichOderKV < bisher <;> by_cases h2 : 60 * gesetzlichOderKV ≤ 100 * bisher <;>
    by_cases h3 : 40 * bisher ≤ 100 * neu <;> by_cases h4 : 100 * neu ≤ 60 * bisher <;>
    simp [h1, h2, h3, h4, Wertung.und, Wertung.ofBool] <;> omega

/-- Beispiel zu den drei Sätzen: bisher 385 (gleich der Normalarbeitszeit 385) auf 154 (40 vH) ist `ja`, auf 153 `nein`; bisher 400 über 385 bei Verringerung auf 160 ist `offen`,
    bei Verringerung auf 100 (unter dem Band) `nein`; bisher 400 über 385 bei Verringerung auf 154 (38,5 vH der bisherigen, 40 vH der gesetzlichen) ist `nein` nach der Lesart des Ausgangsmoduls (Bezug: bisherige Arbeitszeit), die gesetzliche Normalarbeitszeit als Bezug könnte es anders einordnen; auf der Untergrenze der Normalarbeitszeit (bisher 231 = 60 vH von 385) ist `ja`, bei 230 `nein`. -/
example :
    arbeitszeitVerringert 385 385 154 = .ja ∧ arbeitszeitVerringert 385 385 153 = .nein ∧
    arbeitszeitVerringert 400 385 160 = .offen ∧ arbeitszeitVerringert 400 385 100 = .nein ∧
    arbeitszeitVerringert 400 385 154 = .nein ∧ arbeitszeitVerringert 231 385 93 = .ja ∧ arbeitszeitVerringert 230 385 92 = .nein := by decide

/-! ## Abs 2 Z 3 lit a und Abs 5: Lohnausgleich und Aufwand -/

/-- Scharfe Schwelle des Mindest-Lohnausgleichs: `lohnausgleichMindestens` ist höchstens der Lohnausgleich genau dann, wenn Oberwert höchstens Unterwert plus das Doppelte des Lohnausgleichs
    (in ganzen Cent verlangt „mindestens 50 vH“ bei ungeradem Unterschied den aufgerundeten Betrag). -/
theorem lohnausgleichMindestens_gdw (oberwert unterwert lohnausgleich : Nat) :
    lohnausgleichMindestens oberwert unterwert ≤ lohnausgleich ↔ oberwert ≤ unterwert + 2 * lohnausgleich := by
  unfold lohnausgleichMindestens; omega

/-- Der Mindest-Lohnausgleich wächst mit dem Oberwert und sinkt, wenn der Unterwert steigt (schwach monoton in beiden Argumenten). -/
theorem lohnausgleichMindestens_mono (o o' u u' : Nat) (ho : o ≤ o') (hu : u' ≤ u) :
    lohnausgleichMindestens o u ≤ lohnausgleichMindestens o' u' := by
  unfold lohnausgleichMindestens; omega

/-- Der Mindest-Lohnausgleich liegt für jeden Unterschiedsbetrag (ist der Oberwert nicht größer als der Unterwert, ist beides null) zwischen der Hälfte und der Hälfte plus ein halber Cent. -/
theorem lohnausgleichMindestens_halb (o u : Nat) :
    o - u ≤ 2 * lohnausgleichMindestens o u ∧ 2 * lohnausgleichMindestens o u ≤ o - u + 1 := by
  unfold lohnausgleichMindestens; omega

/-- (Ausgewiesen: entfaltet die Definition.) Z 3 und Z 4 zusammen: erfüllt genau dann, wenn der Lohnausgleich die Schwelle erreicht und beide Bedingungen (Beiträge, Abfertigung) vorliegen. -/
theorem entgeltUndAbfertigungErfuellt_gdw (lohnausgleich oberwert unterwert : Nat) (b1 b2 : Bool) :
    entgeltUndAbfertigungErfuellt lohnausgleich oberwert unterwert b1 b2 = true ↔
      oberwert ≤ unterwert + 2 * lohnausgleich ∧ b1 = true ∧ b2 = true := by
  unfold entgeltUndAbfertigungErfuellt
  simp only [Bool.and_eq_true, decide_eq_true_eq, and_assoc]
  rw [lohnausgleichMindestens_gdw]

/-- Ein höherer Lohnausgleich genügt, wenn ein niedrigerer genügt. -/
theorem entgeltUndAbfertigungErfuellt_mono (l l' o u : Nat) (b1 b2 : Bool) (h : l ≤ l')
    (he : entgeltUndAbfertigungErfuellt l o u b1 b2 = true) :
    entgeltUndAbfertigungErfuellt l' o u b1 b2 = true := by
  rw [entgeltUndAbfertigungErfuellt_gdw] at he ⊢
  obtain ⟨h1, h2, h3⟩ := he
  exact ⟨by omega, h2, h3⟩

/-- Beispiel: Oberwert 4000, Unterwert 2000: 1000 genügt, 999 nicht; bei Oberwert 4001 und Unterwert 2000 (Unterschied 2001) genügen 1001, nicht 1000 (halber Cent aufgerundet);
    ohne Beiträge auf die frühere Grundlage genügt auch ein hoher Lohnausgleich nicht. -/
example :
    entgeltUndAbfertigungErfuellt 1000 4000 2000 true true = true ∧
    entgeltUndAbfertigungErfuellt 999 4000 2000 true true = false ∧
    entgeltUndAbfertigungErfuellt 1000 4001 2000 true true = false ∧
    entgeltUndAbfertigungErfuellt 1001 4001 2000 true true = true ∧
    entgeltUndAbfertigungErfuellt 5000 4000 2000 false true = false := by decide

/-- Der Aufwand für den Lohnausgleich übersteigt nie den Mindest-Lohnausgleich plus die Dienstgeberbeiträge, wie hoch das tatsächliche zusätzliche Entgelt auch ist. -/
theorem lohnausgleichAufwand_gedeckelt (zusaetzlich dgb o u : Nat) :
    lohnausgleichAufwand zusaetzlich dgb o u ≤ lohnausgleichMindestens o u + dgb := by
  unfold lohnausgleichAufwand; omega

/-- Reicht das zusätzliche Entgelt schon an 50 vH des Unterschiedsbetrags heran, ändert ein weiteres zusätzliches Entgelt den Aufwand nicht, **bei gleichen Dienstgeberbeiträgen** (Eingabe;
    in der Wirklichkeit fallen bei höherem Entgelt höhere Beiträge an; Abs 5 Satz 1: abgegolten wird nur ein Lohnausgleich „in der Höhe von 50 vH“; der Deckel beim aufgerundeten Betrag ist Lesart des Ausgangsmoduls). -/
theorem lohnausgleichAufwand_hoeher_ohne_wirkung (z z' dgb o u : Nat) (hz : lohnausgleichMindestens o u ≤ z)
    (hz' : lohnausgleichMindestens o u ≤ z') :
    lohnausgleichAufwand z dgb o u = lohnausgleichAufwand z' dgb o u := by
  unfold lohnausgleichAufwand; omega

/-- Unterhalb des Mindest-Lohnausgleichs wächst der Aufwand mit dem zusätzlichen Entgelt, Cent für Cent. -/
theorem lohnausgleichAufwand_unter_deckel (z dgb o u : Nat) (hz : z ≤ lohnausgleichMindestens o u) :
    lohnausgleichAufwand z dgb o u = z + dgb := by
  unfold lohnausgleichAufwand; omega

/-- Die Abgeltung für den Zeitraum der Eingaben (Zähler; Nenner stets 100; Abs 5 Satz 1 und 7: 80 vH) ist für jeden Lohnausgleich höchstens 80 vH von (Mindest-Lohnausgleich + Dienstgeberbeiträge + Sozialversicherungs-Mehraufwand). -/
theorem abgeltung_gedeckelt (zusaetzlich dgb o u sv : Nat) :
    (abgeltung (lohnausgleichAufwand zusaetzlich dgb o u) sv).1 ≤
      80 * (lohnausgleichMindestens o u + dgb + sv) ∧
    (abgeltung (lohnausgleichAufwand zusaetzlich dgb o u) sv).2 = 100 := by
  unfold abgeltung lohnausgleichAufwand lohnausgleichMindestens
  refine ⟨?_, rfl⟩
  simp only
  omega

/-- Die Abgeltung ist schwach monoton im Aufwand (ausgewiesen: entfaltet die Definition). -/
theorem abgeltung_mono (a a' s s' : Nat) (ha : a ≤ a') (hs : s ≤ s') :
    (abgeltung a s).1 ≤ (abgeltung a' s').1 := by
  unfold abgeltung; simp only; omega

/-- Beispiel: Oberwert 4000, Unterwert 2000, Dienstgeberbeiträge 220, SV-Mehraufwand 300: 80 vH von 1520 gilt für zusätzliches Entgelt 1000 und 1500 gleich, bei 900 weniger. -/
example :
    abgeltung (lohnausgleichAufwand 1000 220 4000 2000) 300 = (80 * 1520, 100) ∧
    abgeltung (lohnausgleichAufwand 1500 220 4000 2000) 300 = (80 * 1520, 100) ∧
    abgeltung (lohnausgleichAufwand 900 220 4000 2000) 300 = (80 * 1420, 100) := by decide

/-! ## Abs 3 Satz 1: Durchrechnung -/

/-- (Ausgewiesen: entfaltet die Definition.) Eine Durchrechnungsvereinbarung ist ja genau dann, wenn der Zeitraum genau sechs Monate beträgt, die Arbeitszeit zwischen 20 und 80 vH der bisherigen bleibt und die Schwankungen
    insgesamt ausgeglichen werden. -/
theorem durchrechnung_ja_gdw (monate bisher niedrigste hoechste : Nat) (ausgeglichen : Bool) :
    durchrechnungZulaessig monate bisher niedrigste hoechste ausgeglichen = .ja ↔
      monate = 6 ∧ 20 * bisher ≤ 100 * niedrigste ∧ 100 * hoechste ≤ 80 * bisher ∧ ausgeglichen = true := by
  unfold durchrechnungZulaessig
  by_cases h1 : 20 * bisher ≤ 100 * niedrigste <;> by_cases h2 : 100 * hoechste ≤ 80 * bisher <;>
    cases ausgeglichen <;> by_cases h3 : monate < 6 <;> by_cases h4 : monate = 6 <;> simp [h1, h2, h3, h4] <;> omega

/-- Über sechs Monate greift Abs 3 Satz 1 nicht (nein, Lesart des Ausgangsmoduls zu „von sechs Monaten“), für jede Arbeitszeit; ein flaches Band nach Abs 2 Z 2 bleibt unberührt. -/
theorem durchrechnung_nein_ueber_sechs_monate (monate bisher niedrigste hoechste : Nat) (ausgeglichen : Bool) (h : 6 < monate) :
    durchrechnungZulaessig monate bisher niedrigste hoechste ausgeglichen = .nein := by
  unfold durchrechnungZulaessig
  have h3 : ¬ monate < 6 := by omega
  have h4 : monate ≠ 6 := by omega
  split <;> rfl

/-- Beispiel: sechs Monate, bisher 385, niedrigste 77 (20 vH), höchste 308 (80 vH), ausgeglichen: `ja`; höchste 309 `nein`; fünf Monate `offen`; sieben Monate `nein`. -/
example :
    durchrechnungZulaessig 6 385 77 308 true = .ja ∧ durchrechnungZulaessig 6 385 77 309 true = .nein ∧
    durchrechnungZulaessig 6 385 76 308 true = .nein ∧ durchrechnungZulaessig 5 385 77 308 true = .offen ∧
    durchrechnungZulaessig 7 385 77 308 true = .nein ∧ durchrechnungZulaessig 6 385 77 308 false = .nein := by decide

/-! ## Abs 1, 3 und 4: der Anspruch dem Grunde nach -/

/-- Liegt ein Ausschluss nach Abs 4 vor, ist der Anspruch dem Grunde nach für jede Eingabe nein, auch bei offener Wertung der Arbeitszeit (feststehend schlägt offen). -/
theorem anspruch_nein_wenn_ausgeschlossen (beginn pv : Datum) (wochen : Nat) (bz : Bool)
    (bt bu kv neu l ot ou u : Nat) (b1 b2 : Bool) :
    anspruchDemGrunde beginn pv wochen bz bt bu kv neu l ot ou u b1 b2 true = .nein := by
  unfold anspruchDemGrunde
  simp [Wertung.und, Wertung.ofBool]

/-- Fehlen die 884 Wochen, ist der Anspruch dem Grunde nach für jede Eingabe nein. -/
theorem anspruch_nein_wenn_wochen_fehlen (beginn pv : Datum) (wochen : Nat) (bz : Bool)
    (bt bu kv neu l ot ou u : Nat) (b1 b2 ausg : Bool) (h : wochen < 884) :
    anspruchDemGrunde beginn pv wochen bz bt bu kv neu l ot ou u b1 b2 ausg = .nein := by
  unfold anspruchDemGrunde wochenErfuellt
  have : ¬ 884 ≤ wochen := by omega
  simp [this, Wertung.und, Wertung.ofBool]

/-- Fehlt die Pensionsnähe, ist der Anspruch dem Grunde nach für jede Eingabe nein. -/
theorem anspruch_nein_wenn_nicht_pensionsnah (beginn pv : Datum) (wochen : Nat) (bz : Bool)
    (bt bu kv neu l ot ou u : Nat) (b1 b2 ausg : Bool) (h : pensionsnaehe beginn pv = false) :
    anspruchDemGrunde beginn pv wochen bz bt bu kv neu l ot ou u b1 b2 ausg = .nein := by
  unfold anspruchDemGrunde
  simp [h, Wertung.und, Wertung.ofBool]

/-- Offen ist der Anspruch dem Grunde nach nur, wenn alles außer der Arbeitszeit-Wertung feststeht: Pensionsnähe, 884 Wochen, Lohnausgleich, Beiträge, Abfertigung und kein Ausschluss. -/
theorem anspruch_offen_nur_wenn_alles_andere_erfuellt (beginn pv : Datum) (wochen : Nat) (bz : Bool)
    (bt bu kv neu l ot ou u : Nat) (b1 b2 ausg : Bool)
    (h : anspruchDemGrunde beginn pv wochen bz bt bu kv neu l ot ou u b1 b2 ausg = .offen) :
    pensionsnaehe beginn pv = true ∧ 884 ≤ wochen ∧
      entgeltUndAbfertigungErfuellt l (massgeblicherWert bz ot ou) u b1 b2 = true ∧ ausg = false := by
  unfold anspruchDemGrunde wochenErfuellt at h
  by_cases hc : (pensionsnaehe beginn pv && decide (884 ≤ wochen) &&
      entgeltUndAbfertigungErfuellt l (massgeblicherWert bz ot ou) u b1 b2 && !ausg) = true
  · simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hc
    exact ⟨hc.1.1.1, hc.1.1.2, hc.1.2, hc.2⟩
  · have hf : (pensionsnaehe beginn pv && decide (884 ≤ wochen) &&
        entgeltUndAbfertigungErfuellt l (massgeblicherWert bz ot ou) u b1 b2 && !ausg) = false := by
      simpa using hc
    rw [hf] at h
    simp [Wertung.und, Wertung.ofBool] at h

/-- (Ausgewiesen: entfaltet `massgeblicherWert`.) Im Zeitraum mit Wiedereingliederungsgeld oder Kurzarbeit (Abs 3 Satz 2) hängt der Anspruch dem Grunde nach weder von der tatsächlichen bisherigen Arbeitszeit noch vom tatsächlichen
    Oberwert ab (Lesart des Ausgangsmoduls: nur diese zwei Größen werden ersetzt). -/
theorem anspruch_im_bezugszeitraum_unabhaengig_vom_tatsaechlichen (beginn pv : Datum) (wochen : Nat)
    (bt bt' bu kv neu l ot ot' ou u : Nat) (b1 b2 ausg : Bool) :
    anspruchDemGrunde beginn pv wochen true bt bu kv neu l ot ou u b1 b2 ausg =
      anspruchDemGrunde beginn pv wochen true bt' bu kv neu l ot' ou u b1 b2 ausg := by
  unfold anspruchDemGrunde massgeblicherWert
  simp

/-- Beispiel zu den Sätzen: Muster mit 884 Wochen und Pensionsnähe; mit Ausschluss `nein`; mit 883 Wochen `nein`; bisherige Arbeitszeit 400 über der Normalarbeitszeit 385 offen, aber mit
    883 Wochen `nein`; im Bezugszeitraum zählt der unverminderte Wert 385 statt des tatsächlichen 100. -/
example :
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 400 400 385 160 1000 4000 4000 2000 true true false = .offen ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 400 400 385 160 1000 4000 4000 2000 true true true = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 883 false 400 400 385 160 1000 4000 4000 2000 true true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 true 100 385 385 154 1000 4000 4000 2000 true true false = .ja ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 true 385 385 385 154 1000 4000 4000 2000 true true false = .ja := by decide +kernel

/-- (Ausgewiesen: entfaltet die Definition.) Im Modell besteht der Ausschluss nach Abs 4 Satz 1, sobald einer der fünf Umstände vorliegt; der Text nennt nur diese Rechtsfolge, dass sie nur dann eintritt, ist Modellwahl. -/
theorem ausgeschlossen_gdw (a b c d e : Bool) :
    ausgeschlossen a b c d e = true ↔ a = true ∨ b = true ∨ c = true ∨ d = true ∨ e = true := by
  unfold ausgeschlossen; simp [Bool.or_eq_true, or_assoc]

/-! ## Abs 5 Satz 6 und § 28 Abs 1: Schwellen -/

/-- (Ausgewiesen: entfaltet die Definition.) Im Modell sind die Teilbeträge anzupassen genau dann, wenn der Unterschied zwischen tatsächlichem und indexiertem Lohn mehr als 2 000 Cent (20 Euro) beträgt.
    Abs 5 Satz 6 nennt nur Lohnerhöhungen; die Anpassung in beide Richtungen ist Modellwahl, und „genau dann“ bei „sofern“ ist kein Gesetzesinhalt (kein Umkehrschluss). -/
theorem anpassungErforderlich_gdw (t i : Nat) :
    anpassungErforderlich t i = true ↔ t + 2000 < i ∨ i + 2000 < t := by
  unfold anpassungErforderlich
  simp only [decide_eq_true_eq]
  omega

/-- Die Anpassungsschwelle ist in beiden Argumenten symmetrisch (ausgewiesen: folgt aus `max`/`min`). -/
theorem anpassungErforderlich_symmetrisch (t i : Nat) : anpassungErforderlich t i = anpassungErforderlich i t := by
  unfold anpassungErforderlich
  have h1 : max t i = max i t := Nat.max_comm t i
  have h2 : min t i = min i t := Nat.min_comm t i
  rw [h1, h2]

/-- (Ausgewiesen: entfaltet die Definition.) Im Modell schließt Mehrarbeit aus, wenn das übliche Einkommen die Geringfügigkeitsgrenze überschreitet (Gleichheit genügt nicht); § 28 Abs 1 („so gebührt … kein“) nennt nur diese Rechtsfolge, dass sie nur dann eintritt, ist Modellwahl. -/
theorem mehrarbeitSchliesstAus_gdw (uebliches grenze : Nat) :
    mehrarbeitSchliesstAus uebliches grenze = true ↔ grenze < uebliches := by
  unfold mehrarbeitSchliesstAus; simp

/-- Die Ausschlusswirkung der Mehrarbeit bleibt bei höherem üblichem Einkommen und bei niedrigerer Grenze bestehen (schwach monoton); eine höhere Grenze kann sie nur nehmen, nie begründen. -/
theorem mehrarbeitSchliesstAus_mono (u u' g g' : Nat) (hu : u ≤ u') (hg : g' ≤ g)
    (h : mehrarbeitSchliesstAus u g = true) : mehrarbeitSchliesstAus u' g' = true := by
  rw [mehrarbeitSchliesstAus_gdw] at h ⊢
  omega

/-- Beispiel: Unterschied 2000 Cent: keine Anpassung, 2001: Anpassung, in beiden Richtungen; Mehrarbeit auf der Grenze schließt nicht aus. -/
example :
    anpassungErforderlich 202000 200000 = false ∧ anpassungErforderlich 202001 200000 = true ∧
    anpassungErforderlich 200000 202000 = false ∧ anpassungErforderlich 200000 202001 = true ∧
    mehrarbeitSchliesstAus 55000 55000 = false ∧ mehrarbeitSchliesstAus 55001 55000 = true := by decide

end AustrianLawLean.AlVG.AltersteilzeitgeldAllaussagen
