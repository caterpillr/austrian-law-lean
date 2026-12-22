import AustrianLawLean.AlVG.Pensionsleistungen

/-!
# Pension und Arbeitslosengeld (Art. 2 §§ 22, 23 AlVG): Aussagen für alle Eingaben

Fassung: wie `AustrianLawLean.AlVG.Pensionsleistungen` (RIS, geltende Fassung vom 16. Dezember 2026, Arbeitslosenversicherungsgesetz 1977, Gesetzesnummer
`10008407`: Art. 2 § 22 `NOR40144548`, Art. 2 § 23 `NOR40210700`). Dieses Modul zitiert keinen Gesetzestext neu und ändert keine Definition; es beweist
Sätze über die Definitionen des Moduls `AustrianLawLean.AlVG.Pensionsleistungen`, dessen Beispiele (`…_beispiele`) einzelne Werte prüfen.

Was hier **für alle Eingaben** bewiesen ist (mit `∀`):
* Korridorausnahme (§ 22 Abs 1 Satz 2): Sie setzt eine begünstigte Beendigung voraus, und eine nicht begünstigte Beendigung schließt sie aus, gleich wie die übrigen
  Eingaben; vor dem Beginn und nach dem Ende des Jahres gilt sie nie, am Beginn gilt sie bei begünstigter Beendigung unter den Hypothesen des Satzes, am letzten Tag zeigen es Beispiele
  (`korridor_ja_gdw`, `korridor_unbegruenstigt_nein`, `korridor_grenzen`).
* Ausländische Leistungen (§ 22 Abs 3): Bei fehlender Gleichstellung genau dann, wenn der Richtsatz erreicht ist (`ausland_schwelle`).
* Zuerkennung zu rechnen und Vorschuss möglich (§ 23 Abs 2 und 3): Fehlt die Wartezeit, so ist das Ergebnis `nein`, auch wenn die Umstände offen sind; `offen` ergibt
  sich nur aus offenen Umständen (`zuerkennung_ohne_wartezeit_nein`, `zuerkennung_offen_nur_umstaende`, `vorschuss_ohne_antrag_nein`, `vorschuss_ja_gdw`,
  `vorschuss_bestaetigung_nur_alterspension`, `vorschuss_monoton`).
* Ruhen beim Vorschuss (§ 23 Abs 4 Satz 1): Die Unterbringung in einer Anstalt ist unerheblich, ein gemeldeter Auslandsaufenthalt auch; der Vorschuss ruht nie
  in einem Fall, in dem der Anspruch nicht auch sonst ruhte (`ruht_anstalt_unerheblich`, `ruht_ausland_gemeldet_unerheblich`, `ruht_vorschuss_impliziert_ruht`).
* Höhe des Vorschusses (§ 23 Abs 5 Satz 1 und 2): genau das Minimum, nie mehr als das gebührende Arbeitslosengeld, nie mehr als die zu erwartende Leistung
  (`hoehe_le_erwartet`, `hoehe_le_gebuehrend`, `hoehe_gleich_gebuehrend_gdw`).
* Rückwirkung (§ 23 Abs 5 Satz 3): Ein Antrag bis einschließlich des 14. Tages nach der Bestätigung ist nach beiden Lesarten rechtzeitig
  (`rueckwirkend_bis_14_tage_ja`).
* Übergang und Erstattung (§ 23 Abs 6 und 7): genaue Formel, Monotonie und die Fälle, in denen nichts übergeht (`uebergang_hoechstens_ohne_kv`, `uebergang_null_gdw`,
  `uebergang_mono_gewaehrt`, `uebergang_anti_kv`, `erstattung_le_rueckerstattet`).

Die Aufzählung ist nicht abschließend. Nicht bewiesen sind Allaussagen zu `ausgeschlossen` (§ 22 Abs 1 Satz 1) und zur Gutachtenvermutung (dort stehen nur Beispiele); bei der Rückwirkung ist nur bewiesen, dass ein Antrag bis zum 14. Tag nach der Bestätigung rechtzeitig ist (das Ende der Rechtzeitigkeit nach hinten hängt vom Kalender ab; ein Antrag vor der Bestätigung gilt im Modell auch als rechtzeitig, die Definition schließt ihn nicht aus);
`erstattung_le_rueckerstattet` setzt voraus, dass der Prozentsatz höchstens 100 ist. Nach § 23 Abs 7 ist es der nach § 42 Abs 1 in Verbindung mit
Abs 5 festgelegte Satz (7,5 bis 7,65 vH); `erstattungKrankenversicherung` im Grundmodul nimmt nur ganze Prozent und kann ihn nicht genau darstellen.

**Lesart des Grundmoduls (§ 23 Abs 6):** `uebergang` zieht die Krankenversicherungsbeiträge vom Parameter `gewaehrt` ab. Die Sätze gelten also, wenn
`gewaehrt` das Gewährte **einschließlich** der Beiträge meint. Ist damit nur die ausbezahlte Leistung gemeint, gehen die Beiträge nicht noch einmal ab
(dann ist `krankenversicherungsbeitraege` mit null einzugeben); der Text sagt „mit Ausnahme der Krankenversicherungsbeiträge“, und diese werden nach Abs 7
gesondert erstattet.

**Geltung, Änderung mit 1. Jänner 2027:** Die Sätze betreffen § 22 in der Fassung `NOR40144548`, die bis 31. Dezember 2026 gilt. Die Fassung danach
(`NOR40280221`, BGBl. I Nr. 62/2026) ist nicht modelliert: Die Korridorausnahme (letzter Satz des Abs 1) tritt mit Ablauf des 31. Dezember 2026 außer
Kraft und gilt nur für Ansprüche weiter, deren Leistungsbezug bis dahin begonnen hat und keine Unterbrechung von mehr als 62 Tagen aufweist (§ 80 Abs 20);
nach dem neuen Abs 3 schließen vergleichbare ausländische Pensionsleistungen ohne die Schwelle des Richtsatzes aus.

## Befunde

* **Die Korridorausnahme hat ein festes Jahresfenster.** Für jede begünstigte Beendigung ist sie genau im Fenster vom Beginn bis zum Vortag des Jahrestages (und vor der langen Versicherungsdauer, falls bekannt) `ja`
  (`korridor_ja_gdw`). Beginnt das Jahr an einem 29. Februar, endet es im Modell (Lesart des Moduls `Grundlagen.Datum`: Klemmung auf den 28. 2. des Folgejahres, dann Vortag) am 27. 2.; wer am
  28. 2. beginnt, hat dasselbe Ende (`korridor_schalttag_beispiel`). Der Text sagt zum Jahresende bei fehlendem Jahrestag nichts; liest man den 28. 2. als letzten Tag, ergäbe sich ein anderes Ende. Das Modell entscheidet diese Lesart, das Beispiel zeigt nur ihre Folge.
* **Fehlt die Wartezeit, ist die Zuerkennung nicht zu erwarten, auch wenn die Umstände offen sind** (`zuerkennung_ohne_wartezeit_nein`). `offen` kommt nur aus den Umständen
  (`zuerkennung_offen_nur_umstaende`).
* **Beim Vorschuss ist die Bestätigung nur bei der Altersleistung nötig** (`vorschuss_ja_gdw`; `vorschuss_bestaetigung_nur_alterspension` zeigt ihre Unerheblichkeit ohne Altersleistung).
* **Die Legalzession ist im Modell nie größer als die Nachzahlung und nie größer als `gewaehrt` abzüglich der Beiträge (Lesart zum Parameter siehe oben)** (`uebergang_hoechstens_ohne_kv`, für alle Eingaben).

## Nicht modelliert

Alles, was `AustrianLawLean.AlVG.Pensionsleistungen` nicht modelliert; dieses Modul fügt keine Stelle hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 23 AlVG (Allaussagen: Korridorfenster, Vorschuss, Höhe, Übergang) | `korridor_grenzen`, `zuerkennung_offen_nur_umstaende`, `erstattung_le_rueckerstattet`

namespace AustrianLawLean.AlVG.Pensionsleistungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 22 Abs 1 Satz 2: Korridorausnahme -/

/-- Das Jahresfenster der Korridorausnahme als `Bool`: nicht vor dem Beginn, nicht nach dem Vortag des Jahrestages, vor dem Tag der langen Versicherungsdauer (falls bekannt). -/
def inFenster (beginn : Datum) (langeVersicherung : Option Datum) (tag : Datum) : Bool :=
  Datum.le beginn tag && Datum.le tag (Datum.vortag (Datum.plusJahre beginn 1))
    && match langeVersicherung with
       | none => true
       | some d => Datum.lt tag d

/-- Ausgewiesen (Entfaltung): Die Korridorausnahme ist die Kleene-Verbindung der Beendigungswertung mit dem Fenster. -/
theorem korridor_eq (b : Beendigung) (beginn : Datum) (lv : Option Datum) (tag : Datum) :
    korridorAusnahme b beginn lv tag = Wertung.und (beendigungBegruenstigt b) (Wertung.ofBool (inFenster beginn lv tag)) := rfl

/-- **Satz (für alle Eingaben):** Die Korridorausnahme ist genau dann `ja`, wenn die Beendigung begünstigt ist (`ja`) und der Tag im Fenster liegt. Gegenüber der Definition
    ausgewiesen als Umformung: ohne begünstigte Beendigung ist `ja` unmöglich, mit ihr braucht es zusätzlich das Fenster. -/
theorem korridor_ja_gdw (b : Beendigung) (beginn : Datum) (lv : Option Datum) (tag : Datum) :
    korridorAusnahme b beginn lv tag = .ja ↔ beendigungBegruenstigt b = .ja ∧ inFenster beginn lv tag = true := by
  rw [korridor_eq]
  generalize beendigungBegruenstigt b = w
  generalize inFenster beginn lv tag = f
  cases w <;> cases f <;> simp [Wertung.und, Wertung.ofBool]

/-- **Satz (für alle Eingaben):** Ist die Beendigung nicht begünstigt, gilt die Ausnahme nicht, gleich wie Beginn, lange Versicherungsdauer und Tag liegen. -/
theorem korridor_unbegruenstigt_nein (b : Beendigung) (hb : beendigungBegruenstigt b = .nein) (beginn : Datum) (lv : Option Datum) (tag : Datum) :
    korridorAusnahme b beginn lv tag = .nein := by
  rw [korridor_eq, hb]
  rfl

/-- **Satz (für alle Eingaben):** Liegt der Tag nicht im Fenster, so ist die Ausnahme `nein`, auch wenn die Beendigung offen ist (feststehend schlägt offen). -/
theorem korridor_ausserhalb_nein (b : Beendigung) (beginn : Datum) (lv : Option Datum) (tag : Datum) (h : inFenster beginn lv tag = false) :
    korridorAusnahme b beginn lv tag = .nein := by
  rw [korridor_eq, h]
  cases beendigungBegruenstigt b <;> rfl

/-- **Satz (für alle Eingaben, Grenzen):** Vor dem Beginn gilt die Ausnahme nicht (`nein`), auch nicht bei offener Beendigung. -/
theorem korridor_vor_beginn_nein (b : Beendigung) (beginn : Datum) (lv : Option Datum) (tag : Datum) (h : Datum.le beginn tag = false) :
    korridorAusnahme b beginn lv tag = .nein :=
  korridor_ausserhalb_nein b beginn lv tag (by simp [inFenster, h])

/-- **Satz (für alle Eingaben, Grenzen):** Nach dem Vortag des Jahrestages gilt die Ausnahme nicht (`nein`), auch nicht bei offener Beendigung. -/
theorem korridor_nach_ende_nein (b : Beendigung) (beginn : Datum) (lv : Option Datum) (tag : Datum)
    (h : Datum.le tag (Datum.vortag (Datum.plusJahre beginn 1)) = false) :
    korridorAusnahme b beginn lv tag = .nein :=
  korridor_ausserhalb_nein b beginn lv tag (by simp [inFenster, h])

/-- **Satz (für alle Eingaben, Grenzen):** Bei begünstigter Beendigung gilt die Ausnahme am Beginn selbst, sofern die lange Versicherungsdauer nicht schon erreicht ist
    (Tag des Beginns ist im Fenster, wenn der Vortag des Jahrestages nicht vor dem Beginn liegt). -/
theorem korridor_grenzen (b : Beendigung) (hb : beendigungBegruenstigt b = .ja) (beginn : Datum) (lv : Option Datum)
    (h1 : Datum.le beginn beginn = true) (h2 : Datum.le beginn (Datum.vortag (Datum.plusJahre beginn 1)) = true)
    (h3 : match lv with | none => true | some d => Datum.lt beginn d) :
    korridorAusnahme b beginn lv beginn = .ja := by
  rw [korridor_ja_gdw]
  refine ⟨hb, ?_⟩
  simp only [inFenster, h1, h2, Bool.true_and]
  cases lv <;> simp_all

/-- **Beispiel zu `korridor_ja_gdw`:** Kündigung durch den Arbeitgeber, Beginn 1. 3. 2026: ja am 28. 2. 2027, nein am 1. 3. 2027. -/
example : korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2027, 2, 28⟩ = .ja ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2027, 3, 1⟩ = .nein := by decide +kernel

/-- **Beispiel der Lesart des Modells:** Beginnt das Jahr am 29. 2. 2024, endet das Fenster im Modell am 27. 2. 2025 (Klemmung auf den 28. 2. 2025 als Jahrestag, davon der
    Vortag); beginnt es am 28. 2. 2024, ist das Ende dasselbe. Der Text sagt zum Jahresende bei fehlendem Jahrestag nichts; der 28. 2. 2025 liegt im Modell nicht mehr im Fenster
    des 29. 2. 2024; läse man den Monatsletzten als letzten Tag, läge er darin. Das Modell entscheidet diese Lesart (wie `Grundlagen.Datum.plusJahre`); der Text lässt sie offen. -/
theorem korridor_schalttag_beispiel :
    korridorAusnahme .kuendigungArbeitgeber ⟨2024, 2, 29⟩ none ⟨2025, 2, 27⟩ = .ja ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2024, 2, 29⟩ none ⟨2025, 2, 28⟩ = .nein ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2024, 2, 28⟩ none ⟨2025, 2, 27⟩ = .ja ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2024, 2, 28⟩ none ⟨2025, 2, 28⟩ = .nein := by decide +kernel

/-! ## § 22 Abs 3: Ausländische Leistungen -/

/-- **Satz (für alle Beträge):** Ohne Gleichstellung schließt eine ausländische Leistung genau dann aus, wenn sie den Richtsatz erreicht (der Richtsatz selbst genügt). -/
theorem ausland_schwelle (m r : Nat) : auslandsleistungSchliesstAus false m r = true ↔ r ≤ m := by
  simp [auslandsleistungSchliesstAus]

/-- Ausgewiesen (Entfaltung): Bei Gleichstellung schließt die Leistung aus, gleich wie hoch sie ist. -/
theorem ausland_gleichgestellt (m r : Nat) : auslandsleistungSchliesstAus true m r = true := rfl

/-- **Satz (Monotonie):** Eine höhere ausländische Leistung schließt aus, wenn es die niedrigere tut. -/
theorem ausland_mono (g : Bool) (m m' r : Nat) (h : m ≤ m') (h1 : auslandsleistungSchliesstAus g m r = true) :
    auslandsleistungSchliesstAus g m' r = true := by
  unfold auslandsleistungSchliesstAus at *
  cases g <;> simp at * <;> omega

/-- **Beispiel zu `ausland_schwelle`:** Richtsatz 1 000 €: 999,99 € schließen nicht aus, 1 000 € schon. -/
example : auslandsleistungSchliesstAus false 99999 100000 = false ∧ auslandsleistungSchliesstAus false 100000 100000 = true := by decide

/-! ## § 23 Abs 2 und 3: Zuerkennung und Vorschuss -/

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Fehlt die Wartezeit, ist die Zuerkennung nicht zu rechnen (`nein`), auch bei offenen Umständen. -/
theorem zuerkennung_ohne_wartezeit_nein (u : Wertung) (m a : Bool) : zuerkennungZuRechnen u false m a = .nein := by
  simp [zuerkennungZuRechnen]

/-- **Satz (für alle Eingaben):** `offen` kommt nur aus den Umständen, und dann sind Wartezeit und die Bedingung der Minderung erfüllt. -/
theorem zuerkennung_offen_nur_umstaende (u : Wertung) (w m a : Bool) (h : zuerkennungZuRechnen u w m a = .offen) :
    u = .offen ∧ w = true ∧ (m = false ∨ a = true) := by
  unfold zuerkennungZuRechnen at h
  by_cases hc : (w && (!m || a)) = true
  · simp only [hc, ite_true] at h
    refine ⟨h, ?_⟩
    cases w <;> cases m <;> cases a <;> simp_all
  · simp only [hc] at h
    simp at h

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Bei einer Leistung wegen geminderter Arbeitsfähigkeit oder Erwerbsunfähigkeit ist mit der Zuerkennung nicht zu rechnen, wenn das Fehlen der
    Arbeitsfähigkeit nicht feststeht. Ob es feststeht, entscheidet `arbeitsfaehigkeitFehlt` (nach dem Gutachten, ohne Gutachten nach der Vermutung des Abs 4). -/
theorem zuerkennung_minderung_ohne_feststellung_nein (u : Wertung) (w : Bool) : zuerkennungZuRechnen u w true false = .nein := by
  cases w <;> simp [zuerkennungZuRechnen]

/-- **Satz (für alle Eingaben):** Ohne Antrag ist der Vorschuss nicht möglich (`nein`), auch bei offener Zuerkennung. -/
theorem vorschuss_ohne_antrag_nein (u : Bool) (z : Wertung) (a b : Bool) : vorschussMoeglich false u z a b = .nein := by
  simp [vorschussMoeglich, Wertung.ofBool, Wertung.und]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Der Vorschuss ist genau dann `ja`, wenn beantragt ist, die übrigen Voraussetzungen vorliegen, bei der Altersleistung die Bestätigung vorliegt
    und die Zuerkennung `ja` zu rechnen ist. -/
theorem vorschuss_ja_gdw (be u : Bool) (z : Wertung) (a b : Bool) :
    vorschussMoeglich be u z a b = .ja ↔ (be = true ∧ u = true ∧ (a = false ∨ b = true)) ∧ z = .ja := by
  cases be <;> cases u <;> cases a <;> cases b <;> cases z <;> simp [vorschussMoeglich, Wertung.ofBool, Wertung.und]

/-- **Satz (für alle Eingaben, unerheblich):** Ohne Altersleistung (Abs 1 Z 1) ist die Bestätigung des Pensionsversicherungsträgers unerheblich. -/
theorem vorschuss_bestaetigung_nur_alterspension (be u : Bool) (z : Wertung) (b b' : Bool) :
    vorschussMoeglich be u z false b = vorschussMoeglich be u z false b' := by
  simp [vorschussMoeglich]

/-- **Satz (Monotonie):** Entscheidet man die Wertung der Zuerkennung, verfeinert sich das Ergebnis; ein entschiedenes Ergebnis ändert sich dabei nicht. -/
theorem vorschuss_monoton (be u : Bool) (z z' : Wertung) (a b : Bool) (h : Wertung.Verfeinert z z') :
    Wertung.Verfeinert (vorschussMoeglich be u z a b) (vorschussMoeglich be u z' a b) :=
  Wertung.und_mono (Wertung.verfeinert_refl _) h

/-- **Beispiel zu `vorschuss_ohne_antrag_nein`:** Ohne Antrag `nein` trotz offener Zuerkennung; mit Antrag bleibt sie offen. -/
example : vorschussMoeglich false true .offen false false = .nein ∧ vorschussMoeglich true true .offen false false = .offen := by decide

/-! ## § 23 Abs 4 Satz 1: Ruhen beim Vorschuss -/

/-- **Satz (für alle Lagen, unerheblich):** Die Unterbringung in einer Heil- oder Pflegeanstalt (§ 16 Abs 1 lit c) ändert beim Vorschuss nichts. -/
theorem ruht_anstalt_unerheblich (l : AlVG.Ruhen.Lage) (g : Bool) (x y : Bool) :
    ruhtBeiVorschuss { l with unterbringungAnstalt := x } g = ruhtBeiVorschuss { l with unterbringungAnstalt := y } g := by
  simp [ruhtBeiVorschuss]

/-- **Satz (für alle Lagen, unerheblich):** Ist der Auslandsaufenthalt gemeldet, ändert er beim Vorschuss nichts (§ 16 Abs 1 lit g). -/
theorem ruht_ausland_gemeldet_unerheblich (l : AlVG.Ruhen.Lage) (x y : Bool) :
    ruhtBeiVorschuss { l with auslandsaufenthalt := x } true = ruhtBeiVorschuss { l with auslandsaufenthalt := y } true := by
  simp [ruhtBeiVorschuss]

/-- **Satz (für alle Lagen):** Ruht der Vorschuss, so ruhte auch der Anspruch ohne die Sonderregel: Abs 4 Satz 1 nimmt Ruhensgründe aus, fügt aber keinen hinzu. -/
theorem ruht_vorschuss_impliziert_ruht (l : AlVG.Ruhen.Lage) (g : Bool) (h : ruhtBeiVorschuss l g = true) : AlVG.Ruhen.ruht l = true := by
  unfold ruhtBeiVorschuss at h
  unfold AlVG.Ruhen.ruht at h ⊢
  rw [List.any_eq_true] at h ⊢
  obtain ⟨x, hx, hr⟩ := h
  refine ⟨x, hx, ?_⟩
  cases x <;> simp_all [AlVG.Ruhen.ruhtGrund] <;> cases g <;> simp_all

/-! ## § 23 Abs 5: Höhe und Rückwirkung -/

/-- Ausgewiesen (Entfaltung): Der Vorschuss ist das Minimum aus dem gebührenden Arbeitslosengeld und der bekannten zu erwartenden Leistung; ohne bekannte Leistung das gebührende. -/
theorem hoehe_eq_min (g : Nat) (e : Option Nat) : vorschussHoehe g e = match e with | none => g | some x => min g x := rfl

/-- **Satz (für alle Beträge):** Der Vorschuss übersteigt das gebührende Arbeitslosengeld nie. -/
theorem hoehe_le_gebuehrend (g : Nat) (e : Option Nat) : vorschussHoehe g e ≤ g := by
  cases e <;> simp [vorschussHoehe, Nat.min_le_left]

/-- **Satz (für alle Beträge):** Ist die zu erwartende Leistung bekannt, übersteigt der Vorschuss sie nie. -/
theorem hoehe_le_erwartet (g x : Nat) : vorschussHoehe g (some x) ≤ x := by
  simp [vorschussHoehe, Nat.min_le_right]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Beträge, scharf):** Der Vorschuss ist genau dann das gebührende Arbeitslosengeld, wenn keine niedrigere Leistung bekannt ist (bei Gleichheit ist er es auch). -/
theorem hoehe_gleich_gebuehrend_gdw (g : Nat) (e : Option Nat) :
    vorschussHoehe g e = g ↔ (e = none ∨ ∃ x, e = some x ∧ g ≤ x) := by
  cases e with
  | none => simp [vorschussHoehe]
  | some x => simp [vorschussHoehe]; omega

/-- **Beispiel zu `hoehe_gleich_gebuehrend_gdw`:** Bei gleich hoher erwarteter Leistung bleibt es beim gebührenden Betrag; ein Cent weniger kürzt. -/
example : vorschussHoehe 3000 (some 3000) = 3000 ∧ vorschussHoehe 3000 (some 2999) = 2999 := by decide

/-- **Satz (für alle Daten):** Wird der Antrag spätestens am 14. Tag nach dem Ausstellungstag der Bestätigung gestellt (der Ausstellungstag zählt nicht mit; ein Antrag vor der Bestätigung ist im Modell nicht ausgeschlossen, das ist eine Lesart), ist er rückwirkend
    rechtzeitig, nach beiden Lesarten (§ 33 Abs 2 AVG und Art 5 EuFrÜb). Nur diese Richtung ist allgemein bewiesen: Ob ein späterer Antrag wegen des Verschiebens noch
    rechtzeitig ist, hängt vom Kalender ab (`rueckwirkend_beispiele`). -/
theorem rueckwirkend_bis_14_tage_ja (bestaetigung antrag : Datum) (h : antrag.toTag ≤ (Datum.plusTage bestaetigung 14).toTag) :
    rueckwirkendAbStichtag bestaetigung antrag = .ja := by
  unfold rueckwirkendAbStichtag rechtzeitigAvgOderArt5 endeAvgOderArt5
  have h1 := ende_frueh_nie_frueher Regel.avg33 (argKalender .offen) (Datum.plusTage bestaetigung 14).toTag
  have h2 := ende_frueh_nie_frueher Regel.art5 (argKalender .offen) (Datum.plusTage bestaetigung 14).toTag
  have h3 := Nat.le_min.mpr ⟨Nat.le_trans h h1, Nat.le_trans h h2⟩
  have key : ∀ (f s tag : Nat), tag ≤ f → (Ende.aus f s).rechtzeitig tag = .ja := by
    intro f s tag hf
    unfold Ende.aus
    split <;> simp [Ende.rechtzeitig, hf, Wertung.ofBool]
  exact key _ _ _ h3

/-! ## § 23 Abs 6 und 7: Übergang und Erstattung -/

/-- Ausgewiesen (Entfaltung): Ist der Übergang geltend gemacht, so ist er das Minimum aus der gewährten Leistung ohne Krankenversicherungsbeiträge und der Nachzahlung. -/
theorem uebergang_formel (gew kv nach : Nat) : uebergang true gew kv nach = min (gew - kv) nach := rfl

/-- **Satz (für alle Beträge, scharf):** Es geht genau dann nichts über, wenn der Übergang nicht geltend gemacht ist, die Beiträge die Leistung erreichen, oder nichts nachzuzahlen ist. -/
theorem uebergang_null_gdw (g : Bool) (gew kv nach : Nat) :
    uebergang g gew kv nach = 0 ↔ (g = false ∨ gew ≤ kv ∨ nach = 0) := by
  cases g <;> simp [uebergang] <;> omega

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Der Übergang übersteigt weder die gewährte Leistung ohne Krankenversicherungsbeiträge noch die Nachzahlung, gleich ob geltend gemacht. -/
theorem uebergang_hoechstens_ohne_kv (g : Bool) (gew kv nach : Nat) :
    uebergang g gew kv nach ≤ gew - kv ∧ uebergang g gew kv nach ≤ nach := by
  cases g <;> simp [uebergang, Nat.min_le_left, Nat.min_le_right]

/-- **Satz (Monotonie):** Eine höhere gewährte Leistung lässt nie weniger übergehen. -/
theorem uebergang_mono_gewaehrt (g : Bool) (gew gew' kv nach : Nat) (h : gew ≤ gew') :
    uebergang g gew kv nach ≤ uebergang g gew' kv nach := by
  cases g <;> simp [uebergang] <;> omega

/-- **Satz (Monotonie):** Höhere Krankenversicherungsbeiträge lassen nie mehr übergehen. -/
theorem uebergang_anti_kv (g : Bool) (gew kv kv' nach : Nat) (h : kv ≤ kv') :
    uebergang g gew kv' nach ≤ uebergang g gew kv nach := by
  cases g <;> simp [uebergang] <;> omega

/-- **Satz (Voraussetzung: Prozentsatz höchstens 100):** Die Erstattung (Zähler durch Nenner 100) übersteigt die rückerstatteten Beträge nicht. Der Satz nach
    § 23 Abs 7 (§ 42 Abs 1 und 5) liegt weit darunter; das Grundmodul führt ihn als beliebige ganze Zahl in Prozent, daher die Voraussetzung. -/
theorem erstattung_le_rueckerstattet (r p : Nat) (hp : p ≤ 100) :
    (erstattungKrankenversicherung r p).1 ≤ r * (erstattungKrankenversicherung r p).2 := by
  simp only [erstattungKrankenversicherung]
  exact Nat.mul_le_mul_left r hp

/-- **Beispiel zu `uebergang_formel` und `uebergang_null_gdw`:** 50 € gewährt, 5 € Beiträge, 100 € nachzuzahlen: 45 €; Beiträge in Höhe der Leistung: nichts. -/
example : uebergang true 5000 500 10000 = 4500 ∧ uebergang true 500 500 10000 = 0 := by decide

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := korridor_eq .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2026, 6, 1⟩
example := korridor_ja_gdw .berechtigterAustritt ⟨2026, 3, 1⟩ none ⟨2026, 6, 1⟩
example := korridor_unbegruenstigt_nein (.fristablauf true) (by decide) ⟨2026, 3, 1⟩ none ⟨2026, 6, 1⟩
example := korridor_ausserhalb_nein .probezeit ⟨2026, 3, 1⟩ none ⟨2028, 1, 1⟩ (by decide +kernel)
example := korridor_vor_beginn_nein .probezeit ⟨2026, 3, 1⟩ none ⟨2026, 2, 28⟩ (by decide +kernel)
example := korridor_nach_ende_nein .probezeit ⟨2026, 3, 1⟩ none ⟨2027, 3, 1⟩ (by decide +kernel)
example := korridor_grenzen .kuendigungArbeitgeber (by decide) ⟨2026, 3, 1⟩ none (by decide +kernel) (by decide +kernel) (by decide)
example := korridor_schalttag_beispiel.1
example := ausland_schwelle 150000 130000
example := ausland_gleichgestellt 90000 130000
example := ausland_mono false 140000 150000 130000 (by decide) (by decide)
example := zuerkennung_ohne_wartezeit_nein .offen true false
example := zuerkennung_offen_nur_umstaende .offen true false false (by decide)
example := zuerkennung_minderung_ohne_feststellung_nein .ja true
example := vorschuss_ohne_antrag_nein true .ja true false
example := vorschuss_ja_gdw true true .ja true false
example := vorschuss_bestaetigung_nur_alterspension true true .ja true false
example := vorschuss_monoton true true .offen .ja true false (by decide)
example := ruht_anstalt_unerheblich ⟨false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false⟩ false true false
example := ruht_ausland_gemeldet_unerheblich ⟨false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false⟩ true false
example := ruht_vorschuss_impliziert_ruht ⟨true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false⟩ false (by decide)
example := hoehe_eq_min 120000 (some 100000)
example := hoehe_le_gebuehrend 120000 none
example := hoehe_le_erwartet 120000 100000
example := hoehe_gleich_gebuehrend_gdw 120000 (some 130000)
example := rueckwirkend_bis_14_tage_ja ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ (by decide +kernel)
example := uebergang_formel 90000 6000 120000
example := uebergang_null_gdw true 90000 6000 80000
example := uebergang_hoechstens_ohne_kv false 90000 6000 120000
example := uebergang_mono_gewaehrt true 80000 90000 6000 120000 (by decide)
example := uebergang_anti_kv true 90000 5000 6000 120000 (by decide)
example := erstattung_le_rueckerstattet 90000 50 (by decide)

end AustrianLawLean.AlVG.Pensionsleistungen
