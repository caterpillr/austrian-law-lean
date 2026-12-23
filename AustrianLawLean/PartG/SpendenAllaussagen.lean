import AustrianLawLean.PartG.Spenden

/-!
# Parteispenden (§ 6 PartG): die Sätze für alle Eingaben

Fassung: wie `AustrianLawLean.PartG.Spenden` (RIS, geltende Fassung am 9. Dezember 2026; § 2 `NOR40279744`, § 6 `NOR40269640`). Dieses Modul ändert keine Definition von `Spenden`;
es beweist für alle Beträge, Schwellen und Summen, was dort nur an einzelnen Werten mit `decide` geprüft ist. Keine neue Rechtsprechung, kein neues Zitat des Gesetzestextes;
Wortlaut und Rechtsprechung stehen im Kopf von `Spenden`.

Die Sätze betreffen § 6 Abs 1a („höchstens Spenden im Gesamtwert von“), Abs 5 („nur in der Höhe von insgesamt“), Abs 6 („übersteigt“, „mehr als“) und Abs 7 („spätestens vier Monate nach Erhalt“).

## Befunde

* **Die Verbotsgründe sind genau beschrieben** (`mem_verbotsgruende`): Z 6 bis 9 treffen genau dann zu, wenn das Merkmal vorliegt und der Betrag die Schwelle des Jahres **übersteigt** (bei genau der Schwelle kein Verbot; Z 6 nie bei EU-Bürgern mit Wohnsitz in Österreich);
  Z 1 bis 5, 10 und 11 hängen nie vom Betrag ab (`verbot_ohne_betrag`). Ein höherer Betrag macht nie ein Verbot rückgängig (`verbot_mono_betrag`); `verbotsgruende_leer_gdw` gibt die Umkehrung: Die Liste ist leer genau dann, wenn kein einzelner Grund zutrifft.
* **Die Grenzen sind Obergrenzen mit „höchstens“** (`abwicklung_keine_gdw`): Im Modell ist nach Abs 7 nichts zu tun (`Abwicklung.keine`) genau dann, wenn kein Verbotsgrund des Abs 6 zutrifft und die Summe des Spenders **höchstens** die Spendergrenze, die der Partei **höchstens** die Gesamtgrenze beträgt;
  ein Cent mehr löst die Abwicklung aus (bewiesen ist `≠ .keine`; die Rechtsfolge im Einzelnen, Rückerstattung oder Rechnungshof, zeigen die Beispiele). Ob die Spende damit zulässig ist, ist nicht bewiesen (Abs 8 bis 10 sind nicht modelliert, siehe unten). Das gilt für alle Summen und alle Beträge, nicht nur für 2026 (Beispiele: `grenzen_2026_beidseitig`). Wer nach Abs 7 etwas zu tun hat (Verbot oder Grenze überschritten), hat es bei größeren Summen weiterhin (`abwicklung_nicht_keine_mono`).
* **Reihenfolge der Grenzen** (`spenderGrenze_zwischen`, `gesamtgrenze_zwischen`, `spenderGrenze_erstesAntreten`): Die Spendergrenze liegt in jeder Lage zwischen dem Einfachen und dem Fünffachen des Jahresbetrags; beim ersten Antreten ist sie das Fünffache,
  gleich ob zweckgewidmet und gleich wie viele Landtagswahlen (**Lesart**: Abs 5 Satz 3 geht im Modell vor Satz 4; das Gesetz sagt für das Zusammentreffen nichts; Beispiel `spenderGrenze_satz3_vor_satz4_beispiel`). Die Gesamtgrenze ist mindestens der Jahresbetrag und beim ersten Antreten um genau einen Jahresbetrag höher (`gesamtgrenze_erstesAntreten`).
* **Grenze des Modells (Eingabe, die das Gesetz nicht vorsieht, `gesamtgrenze_beide_zuschlaege`):** § 6 Abs 1a Satz 2 betrifft neue Parteien, Satz 3 „bestehende“ Parteien. `Lage` kann beides zugleich setzen, und `gesamtgrenze` addiert dann das Doppelte und den Zuschlag je Wahl (für jede Zahl von Wahlen, `gesamtgrenze_beide_zuschlaege`); `gesamtgrenze_erstesAntreten` gilt auch dafür (Modellkombination).
  Ob das Gesetz einen solchen Fall überhaupt kennt, sagt es nicht; das Modell führt keine Unterscheidung ein (Eingabe nicht modelliert), und der Satz zeigt nur, was `gesamtgrenze` für diese Eingabe rechnet. Keine Aussage über die Rechtslage.
* **Rückerstattung: 120 bis 123 Tage** (`rueckerstattung_laenge`): Unter der **Lesart** von `rueckerstattungBis` (rechnerisches Ende: Monatsfrist mit Klemmregel, ohne Verschiebung über freie Tage; das Gesetz ordnet keine Berechnung an, die Verschiebung auf den nächsten Werktag nach Art 5 EuFrÜb steht in `Spenden.rueckerstattungEnde`) endet die Frist von vier Monaten 120 bis 123 Tage nach dem Erhalt,
  für gültige Daten ab dem Jahr 2000, aus `Datum.monate_laenge`. Beide Enden werden erreicht (`rueckerstattung_laenge_erreicht`). Wer später erhält, muss nicht früher zurückerstatten (`rueckerstattungBis_mono`).
* **Bagatellgrenze und Meldeschwelle für alle Beträge** (`bagatell_luecke_alle`): Für jeden Betrag über 150 Euro und bis 180 Euro fällt die Zuwendung nicht mehr unter lit h (bewiesen: `keineSpendeBagatell = false`) und liegt nicht über der Meldeschwelle 2026 (also keine Meldepflicht nach § 6 Abs 2); ebenso ist eine anonyme Spende über 150 bis 180 Euro nicht nach Z 8 verboten (valorisierte Schwelle 2026 von 180 Euro, Annahme).
  Voraussetzung: das Modell rechnet lit h mit 150 Euro (Wortlaut); ob lit h mitwächst, ist die offene Frage im Kopf von `Spenden` (Issue #153).

## Nicht modelliert

Was in `Spenden` nicht modelliert ist (Zurechnung der Summen, Sachleistungen, Mitgliedsbeiträge, § 6 Abs 8 bis 10), bleibt es. Die Sätze beweisen Eigenschaften des Modells, keine Auslegung durch Gerichte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 1a, 5, 6, 7 PartG (Allaussagen zu `PartG/Spenden.lean`) | `mem_verbotsgruende`, `abwicklung_keine_gdw`, `abwicklung_nicht_keine_mono`, `spenderGrenze_zwischen`, `rueckerstattung_laenge`, `bagatell_luecke_alle`

namespace AustrianLawLean.PartG.SpendenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.PartG.Valorisierung
open AustrianLawLean.PartG.Spenden

/-- Die Bedingung, unter der ein Verbotsgrund des § 6 Abs 6 auf eine Spende zutrifft, als Aussage über Merkmale und Schwellen (Ziffern 6 bis 9: Betrag über der Schwelle). -/
def Trifft (b : Betraege) (s : Spende) : Verbotsgrund → Prop
  | .z1Klub => s.klub = true
  | .z2PublizistikRechtstraeger => s.publizistikRechtstraeger = true
  | .z3OeffentlichRechtlich => s.oeffentlichRechtlich = true
  | .z4Gemeinnuetzig => s.gemeinnuetzig = true
  | .z5OeffentlicheHand => s.oeffentlicheHand = true
  | .z6Ausland => s.auslaendisch = true ∧ s.euBuergerMitWohnsitzInAT = false ∧ b.auslandSchwelle < s.betrag
  | .z7Bar => s.bar = true ∧ b.barSchwelle < s.betrag
  | .z8Anonym => s.anonym = true ∧ b.anonymSchwelle < s.betrag
  | .z9Weiterleitung => s.weiterleitungNichtGenannterDritter = true ∧ b.weiterleitungSchwelle < s.betrag
  | .z10Vorteil => s.vorteilErwartet = true
  | .z11Einwerbung => s.einwerbungGegenEntgelt = true

/-- § 6 Abs 6 PartG, für jede Spende und jeden Verbotsgrund: `verbotsgruende` enthält den Grund genau dann, wenn `Trifft` gilt. Z 6 bis 9 nur bei Beträgen **über** der Schwelle, Z 6 nicht bei EU-Bürgern mit Wohnsitz in Österreich. -/
theorem mem_verbotsgruende (b : Betraege) (s : Spende) (z : Verbotsgrund) :
    z ∈ verbotsgruende b s ↔ Trifft b s z := by
  cases z <;> simp [verbotsgruende, Trifft, List.mem_filterMap, and_assoc]

/-- Z 1 bis 5, 10 und 11 hängen nicht vom Betrag der Spende ab: Wird der Betrag ersetzt, ändert sich ihre Zugehörigkeit nicht. -/
theorem verbot_ohne_betrag (b : Betraege) (s : Spende) (n : Nat) :
    (∀ z, (z = .z1Klub ∨ z = .z2PublizistikRechtstraeger ∨ z = .z3OeffentlichRechtlich ∨ z = .z4Gemeinnuetzig ∨
        z = .z5OeffentlicheHand ∨ z = .z10Vorteil ∨ z = .z11Einwerbung) →
      (z ∈ verbotsgruende b s ↔ z ∈ verbotsgruende b { s with betrag := n })) := by
  intro z hz
  rw [mem_verbotsgruende, mem_verbotsgruende]
  rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact Iff.rfl

/-- Ein höherer Betrag macht nie ein Verbot rückgängig: Trifft ein Grund bei einem Betrag zu, trifft er bei jedem höheren Betrag derselben Spende zu. -/
theorem verbot_mono_betrag (b : Betraege) (s : Spende) (z : Verbotsgrund) {n : Nat} (h : s.betrag ≤ n)
    (hz : z ∈ verbotsgruende b s) : z ∈ verbotsgruende b { s with betrag := n } := by
  rw [mem_verbotsgruende] at hz ⊢
  cases z <;> simp_all [Trifft] <;> omega

/-- Die Verbotsliste ist leer genau dann, wenn kein einzelner Verbotsgrund zutrifft (Umkehrung von `mem_verbotsgruende`; `[]` heißt: kein Verbotsgrund des Abs 6). -/
theorem verbotsgruende_leer_gdw (b : Betraege) (s : Spende) :
    verbotsgruende b s = [] ↔ ∀ z, ¬ Trifft b s z := by
  rw [List.eq_nil_iff_forall_not_mem]
  exact forall_congr' fun z => not_congr (mem_verbotsgruende b s z)

/-- **Im Modell ist nach Abs 7 nichts zu tun (`Abwicklung.keine`) genau dann, wenn kein Verbotsgrund des Abs 6 zutrifft und beide Summen höchstens an der Grenze liegen** (für alle Summen, Lagen und Beträge): Die Grenzen des Abs 1a und 5 gelten als Höchstbeträge („höchstens“, „nur in der Höhe von insgesamt“),
    ein Cent darüber löst die Abwicklung aus. Ein Verbotsgrund trifft nur zu, wo der Wortlaut des Abs 6 ihn gibt; so gilt Z 6 nicht für „EU-Bürger mit Wohnsitz in Österreich“ („ausgenommen von dieser Beschränkung sind EU-Bürger mit Wohnsitz in Österreich“). Das ist keine Aussage, dass die Spende zulässig ist: Abs 8 bis 10, die Zurechnung der Summen, Sachleistungen und Mitgliedsbeiträge sind nicht modelliert. -/
theorem abwicklung_keine_gdw (b : Betraege) (l : Lage) (z : Bool) (s : Spende) (a c : Nat) :
    abwicklung (pruefe b l z s a c) = .keine ↔
      verbotsgruende b s = [] ∧ a ≤ spenderGrenze b l z ∧ c ≤ gesamtgrenze b l := by
  rw [abwicklung_keine_iff]
  simp only [pruefe, decide_eq_false_iff_not, Nat.not_lt]

/-- Wer bei einer Summe nicht ‚keine‘ Abwicklung hat, hat sie auch bei jeder größeren Summe des Spenders und der Partei nicht (Monotonie der Rechtsfolge in den Summen). -/
theorem abwicklung_nicht_keine_mono (b : Betraege) (l : Lage) (z : Bool) (s : Spende) {a a' c c' : Nat}
    (ha : a ≤ a') (hc : c ≤ c') (h : abwicklung (pruefe b l z s a c) ≠ .keine) :
    abwicklung (pruefe b l z s a' c') ≠ .keine := by
  intro h'
  apply h
  rw [abwicklung_keine_gdw] at h' ⊢
  obtain ⟨h1, h2, h3⟩ := h'
  exact ⟨h1, by omega, by omega⟩

/-- Die Spendergrenze liegt in jeder Lage zwischen dem Einfachen und dem Fünffachen des Jahresbetrags (§ 6 Abs 5 Satz 1, 3, 4). -/
theorem spenderGrenze_zwischen (b : Betraege) (l : Lage) (z : Bool) :
    b.spenderJahr ≤ spenderGrenze b l z ∧ spenderGrenze b l z ≤ 5 * b.spenderJahr := by
  unfold spenderGrenze
  by_cases h1 : l.erstesAntreten = true
  · simp [h1]; omega
  · by_cases h2 : (decide (0 < l.landtagZuschlaege) && z) = true
    · simp [h1, h2]; omega
    · simp [h1, h2]
      omega

/-- Beim ersten Antreten ist die Spendergrenze das Fünffache, gleich ob zweckgewidmet und gleich wie viele Landtagswahlen (Abs 5 Satz 3 geht vor Satz 4 im Modell; **Lesart**: das Gesetz sagt für das Zusammentreffen beider Sätze nichts). -/
theorem spenderGrenze_erstesAntreten (b : Betraege) (n : Nat) (z : Bool) :
    spenderGrenze b { erstesAntreten := true, landtagZuschlaege := n } z = 5 * b.spenderJahr := by
  simp [spenderGrenze, Nat.mul_comm]

/-- **Beispiel zur Lesart „Satz 3 vor Satz 4“:** Tritt eine Partei zum ersten Mal an und zugleich bei einer Landtagswahl ohne Vertretung im Landtag an, mit zweckgewidmeten Spenden, trifft Abs 5 Satz 3 (Fünffaches) mit Satz 4 (Doppeltes) zusammen.
    Das Modell wendet Satz 3 an: 2026 beträgt die Spendergrenze 49 500 Euro (das Fünffache von 9 900 Euro); ginge Satz 4 vor, wären es nur 19 800 Euro (das Doppelte). Das Gesetz sagt für das Zusammentreffen nichts, die Lesart ist nicht entschieden. -/
theorem spenderGrenze_satz3_vor_satz4_beispiel :
    spenderGrenze betraege2026 { erstesAntreten := true, landtagZuschlaege := 1 } true = 4950000 ∧
    spenderGrenze betraege2026 { landtagZuschlaege := 1 } true = 1980000 := by
  decide

/-- Die Zweckwidmung senkt die Spendergrenze nie: mit Zweckwidmung mindestens so hoch wie ohne. -/
theorem spenderGrenze_zweckwidmung_mono (b : Betraege) (l : Lage) :
    spenderGrenze b l false ≤ spenderGrenze b l true := by
  unfold spenderGrenze
  by_cases h1 : l.erstesAntreten = true
  · simp [h1]
  · by_cases h2 : 0 < l.landtagZuschlaege
    · simp [h1, h2]; omega
    · simp [h1, h2]

/-- Die Gesamtgrenze ist mindestens der Jahresbetrag (§ 6 Abs 1a Satz 1) und höchstens das Doppelte plus der Zuschlag je Landtagswahl. -/
theorem gesamtgrenze_zwischen (b : Betraege) (l : Lage) :
    b.spendenGesamt ≤ gesamtgrenze b l ∧
    gesamtgrenze b l ≤ 2 * b.spendenGesamt + l.landtagZuschlaege * b.landtagZuschlag := by
  unfold gesamtgrenze
  split <;> omega

/-- Beim ersten Antreten ist die Gesamtgrenze bei jeder Zahl von Landtagswahlen um genau einen Jahresbetrag höher als sonst (Satz 2: „das Doppelte“). -/
theorem gesamtgrenze_erstesAntreten (b : Betraege) (n : Nat) :
    gesamtgrenze b { erstesAntreten := true, landtagZuschlaege := n } =
      gesamtgrenze b { erstesAntreten := false, landtagZuschlaege := n } + b.spendenGesamt := by
  simp only [gesamtgrenze]
  simp only [ite_true, Bool.false_eq_true, ite_false]
  omega

/-- **Grenze des Modells:** `Lage` kann das erste Antreten (Satz 2) und den Landtagszuschlag (Satz 3, „bestehende“ Parteien) zugleich setzen; `gesamtgrenze` addiert dann beides (das Doppelte plus `n` Zuschläge).
    Das Gesetz sagt nicht, dass so ein Fall vorkommt; der Satz zeigt nur die Rechnung des Modells für diese Eingabe. -/
theorem gesamtgrenze_beide_zuschlaege (b : Betraege) (n : Nat) :
    gesamtgrenze b { erstesAntreten := true, landtagZuschlaege := n } = 2 * b.spendenGesamt + n * b.landtagZuschlag := by
  simp [gesamtgrenze]

/-- Die vier Monate sind 120 bis 123 Tage (Hilfszahlen aus `Datum.monateUntergrenze` und `monateObergrenze`). -/
theorem vier_monate_schranken : Datum.monateUntergrenze 4 = 120 ∧ Datum.monateObergrenze 4 = 123 := by
  decide

/-- **§ 6 Abs 7 Satz 1, Lesart `rueckerstattungBis`:** Für jedes gültige Datum des Erhalts ab dem Jahr 2000 endet die Rückerstattungsfrist 120 bis 123 Tage danach (Monatsfrist mit Klemmregel, ohne Verschiebung über freie Tage). -/
theorem rueckerstattung_laenge (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    Datum.toTag d + 120 ≤ Datum.toTag (rueckerstattungBis d) ∧
    Datum.toTag (rueckerstattungBis d) ≤ Datum.toTag d + 123 := by
  have h := Datum.monate_laenge d 4 hd h2000
  have h4 := vier_monate_schranken
  unfold rueckerstattungBis
  omega

/-- Beide Enden werden erreicht: Erhalt am 31. Oktober 2026 gibt 120 Tage (Frist bis 28. Februar 2027), Erhalt am 1. Mai 2026 gibt 123 Tage (Frist bis 1. September 2026). -/
theorem rueckerstattung_laenge_erreicht :
    Datum.toTag (rueckerstattungBis ⟨2026, 10, 31⟩) = Datum.toTag ⟨2026, 10, 31⟩ + 120 ∧
    Datum.toTag (rueckerstattungBis ⟨2026, 5, 1⟩) = Datum.toTag ⟨2026, 5, 1⟩ + 123 := by
  decide +kernel

/-- Wer später erhält, muss nicht früher zurückerstatten (aus `Datum.plusMonate_mono`; bei Klemmung kann das Ende gleich sein). -/
theorem rueckerstattungBis_mono (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h2000 : 2000 ≤ a.jahr) (hle : Datum.le a b = true) :
    Datum.toTag (rueckerstattungBis a) ≤ Datum.toTag (rueckerstattungBis b) :=
  Datum.plusMonate_mono a b 4 ha hb h2000 hle

/-- **Für jeden Betrag zwischen 150 und 180 Euro (in Cent 15 001 bis 18 000):** keine Ausnahme nach lit h (`keineSpendeBagatell`), nicht über der Meldeschwelle 2026 und, bei anonymem Spender, kein Verbot nach Z 8.
    Voraussetzung: lit h mit 150 Euro gerechnet (Wortlaut; ob lit h mitwächst, ist offen, Issue #153). -/
theorem bagatell_luecke_alle (n : Nat) (h1 : 15000 < n) (h2 : n ≤ 18000) :
    keineSpendeBagatell n = false ∧ n ≤ betraege2026.meldeschwelle ∧
    Verbotsgrund.z8Anonym ∉ verbotsgruende betraege2026 { betrag := n, anonym := true } := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [keineSpendeBagatell, decide_eq_false_iff_not, Nat.not_le]; exact h1
  · show n ≤ 18000; exact h2
  · intro hm
    rw [mem_verbotsgruende] at hm
    have := hm.2
    change 18000 < n at this
    omega

/-- Die Grenzen 2026 beidseitig, für die Beträge des Jahres (Spender 9 900 Euro, Partei 989 435 Euro, jeweils in Cent): genau an der Grenze keine Abwicklung, ein Cent darüber Rückerstattung;
    beim ersten Antreten 49 500 Euro je Spender. -/
theorem grenzen_2026_beidseitig :
    abwicklung (pruefe betraege2026 {} false { betrag := 1000 } 990000 98943500) = .keine ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 1000 } 990001 98943500) = .rueckerstattenSonstRechnungshof ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 1000 } 990000 98943501) = .rueckerstattenSonstRechnungshof ∧
    abwicklung (pruefe betraege2026 { erstesAntreten := true } false { betrag := 1000 } 4950000 197887000) = .keine ∧
    abwicklung (pruefe betraege2026 { erstesAntreten := true } false { betrag := 1000 } 4950001 197887000) = .rueckerstattenSonstRechnungshof := by
  decide

/-- Genau an der Schwelle kein Verbot, ein Cent darüber ein Verbot (Z 7 Bar, Z 8 anonym, Z 6 Ausland, Z 9 Weiterleitung; Beträge 2026: 580, 180, 580, 180 Euro). -/
theorem schwellen_2026_beidseitig :
    verbotsgruende betraege2026 { betrag := 58000, bar := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 58001, bar := true } = [.z7Bar] ∧
    verbotsgruende betraege2026 { betrag := 18000, anonym := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 18001, anonym := true } = [.z8Anonym] ∧
    verbotsgruende betraege2026 { betrag := 58000, auslaendisch := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 58001, auslaendisch := true } = [.z6Ausland] ∧
    verbotsgruende betraege2026 { betrag := 18000, weiterleitungNichtGenannterDritter := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 18001, weiterleitungNichtGenannterDritter := true } = [.z9Weiterleitung] := by
  decide

end AustrianLawLean.PartG.SpendenAllaussagen
