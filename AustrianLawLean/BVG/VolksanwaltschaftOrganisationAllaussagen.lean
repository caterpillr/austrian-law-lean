import AustrianLawLean.BVG.VolksanwaltschaftOrganisation
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Volksanwaltschaft (Art 148f bis 148j B-VG): Aussagen für alle Eingaben

Fassung: wie `AustrianLawLean.BVG.VolksanwaltschaftOrganisation` (RIS, geltende Fassung vom 15. Dezember 2026, B-VG, Gesetzesnummer `10000138`,
Art. 148g `NOR40180903`, Art. 148h `NOR40277965`). Dieses Modul ändert keine Definition und fügt keinen Gesetzestext hinzu; es beweist
zu den dortigen Definitionen, was dort nur an einzelnen Werten geprüft ist. Jede Aussage nennt die Stelle, die sie trägt.

Was bewiesen ist (jeweils für alle Eingaben der genannten Art):
* **Mandatsvergleich (Art 148g Abs 2 Satz 3):** `staerkerAls` ist die Verneinung der Gegenrichtung (`staerker_gegenrichtung`), offen genau bei
  gleichen Mandaten und gleichen Stimmen (`staerker_offen_gdw`), und `ja` setzt sich fort (`staerker_trans`).
* **Namhaftmachung (Abs 2 Satz 2 und Abs 4 Satz 1):** bei höchstens zwei anderen Parteien hat jede das Recht (`hoechstens_drei_parteien_alle_berechtigt`);
  die Pflicht zur Nachfolge trifft höchstens eine Partei (`nachfolge_hoechstens_eine_partei`).
* **Beschlussfähigkeit und Einstimmigkeit:** der Hauptausschuss ist beschlussfähig genau dann, wenn er Mitglieder hat und die Anwesenden mindestens die aufgerundete Hälfte und höchstens alle sind (`beschlussfaehig_gdw`,
  `beschlussfaehig_mono`); `einstimmig` verlangt genau, dass mindestens ein Mitglied im Amt ist und alle im Amt befindlichen zustimmen (Lesart ‚alle im Amt‘, nicht alle drei; `einstimmig_gdw`).
* **Vorsitz (Abs 3):** jedes Jahr wechselt der Rang im Vorsitz (`vorsitz_wechselt_jaehrlich`, für alle Jahre, auch über die Periode hinaus gerechnet), und in je drei aufeinanderfolgenden Jahren kommen die drei Ränge 0, 1, 2 je einmal dran (`vorsitz_drei_jahre_verschieden`); der Rang steht für die Person, solange die Reihenfolge unverändert bleibt (Art 148g Abs 3 Satz 2).
* **Funktionsperiode (Abs 1 Satz 3, Abs 4 Satz 2):** für jedes gültige Datum ab 2000 gehört der Beginn dazu und der Jahrestag nicht mehr
  (`funktionsperiode_gdw_tage`, `beginn_gehoert_dazu`, `jahrestag_gehoert_nicht_mehr`); die Periode ist 2190 bis 2192 Tage lang
  (`periodenlaenge_schranken`; 2191 und 2192 kommen bis 2099 vor, 2190 erstmals bei einem Beginn am 29. 2. 2096, weil 2100 kein
  Schaltjahr ist: `periodenlaenge_beispiele`); eine Neuwahl bis zum Jahrestag endet am Jahrestag (`neuwahl_verlaengert_nicht`, ausgewiesen: entfaltet `restdauerTage`).
* **Zählweise der Periode (Lesart, wie Annahme 4 des Moduls `VolksanwaltschaftOrganisation`):** Der Jahrestag des Beginns gehört nicht mehr dazu, der 29. Februar wird im Nichtschaltjahr zum 28. Februar geklemmt; der Text sagt dazu nichts. `jahrestag_gehoert_nicht_mehr` und `periode_schalttag_beispiel` folgen dieser Lesart.

**Lesarten:** Die Zahl der Mitglieder ist durch Art 148g Abs 1 Satz 2 mit drei festgelegt (`sollMitglieder`); `vorsitz_drei_jahre_verschieden`
gilt daher für die Dreierreihenfolge der Mandatsstärke und sagt nichts über eine andere Mitgliederzahl.

## Befunde

* **Die Mandatsstärke ist eine Ordnung, kein Würfel (`staerker_gegenrichtung`, `staerker_trans`).** Eine Partei ist genau dann stärker (`ja`) als eine andere, wenn die andere schwächer (`nein`) ist, außer bei völligem Gleichstand (`staerker_offen_gdw`).
* **Bei höchstens drei Parteien im Nationalrat haben alle das Recht zur Namhaftmachung (`hoechstens_drei_parteien_alle_berechtigt`).** Jede hat es, gleich welche Stärke sie hat.
* **Ein halbes Hauptausschussmitglied gibt es nicht (`beschlussfaehig_gdw`).** Bei ungerader Mitgliederzahl braucht es die aufgerundete Hälfte. Unmögliche Eingaben (kein Mitglied oder mehr Anwesende als Mitglieder) fängt das Modell mit `false` ab (`beschlussfaehig_unmoeglich`); das ist kein Ergebnis über das Gesetz.
* **Die Periode ist nie kürzer als 2190 und nie länger als 2192 Tage (`periodenlaenge_schranken`)**; eine Neuwahl bis zum Jahrestag ändert ihr Ende nicht (`neuwahl_verlaengert_nicht`, ausgewiesen: entfaltet `restdauerTage`).

**Annahmen:** (1) Die Eingaben sind gültige Daten ab 2000 (die Tageszählung des Moduls `Grundlagen.Datum` gilt dort). (2) `einstimmig` nimmt die Zahl der Zustimmenden
als Eingabe: mehr Zustimmende als Mitglieder im Amt ist eine unmögliche Eingabe, die das Modell mit `false` abfängt (`einstimmig_gdw`), kein Ergebnis über das Gesetz; ebenso fängt `gesamtvorschlagBeschlussfaehig` mehr Anwesende als Mitglieder ab. (3) Die Zählweise der Periode ist die Lesart oben.

## Mutationstest

Nicht ausgeführt: Das Modul fügt keine Definition hinzu, nur Sätze über die unveränderten Definitionen des Moduls `VolksanwaltschaftOrganisation`; dessen Mutationstest steht dort.

## Nicht modelliert

* Dieses Modul fügt keine Stelle hinzu; was nicht modelliert ist, steht im Modul `VolksanwaltschaftOrganisation`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 148g, 148h B-VG, Allaussagen: Mandatsvergleich, Hauptausschuss, Vorsitz, Funktionsperiode | `staerker_gegenrichtung`, `vorsitz_drei_jahre_verschieden`, `funktionsperiode_gdw_tage`

namespace AustrianLawLean.BVG.VolksanwaltschaftOrganisation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Mandatsvergleich (Art 148g Abs 2 Satz 3) -/

/-- **Satz (Gegenrichtung):** Für alle Parteien `a`, `b` ist `staerkerAls a b` die Verneinung von `staerkerAls b a` (Kleene: `offen` bleibt `offen`).
    Stützt sich auf Art 148g Abs 2 Satz 3 („Bei Mandatsgleichheit gibt die Zahl der bei der letzten Nationalratswahl abgegebenen Stimmen den Ausschlag.“): kein Fall ist für beide Richtungen `ja`. -/
theorem staerker_gegenrichtung (a b : Partei) : staerkerAls a b = Wertung.nicht (staerkerAls b a) := by
  by_cases h1 : b.mandate < a.mandate <;> by_cases h2 : a.mandate < b.mandate <;>
    by_cases h3 : b.stimmen < a.stimmen <;> by_cases h4 : a.stimmen < b.stimmen <;>
    first | (simp [staerkerAls, Wertung.Wertung.nicht, h1, h2, h3, h4]; done) | (exfalso; omega)

-- Anwendung auf konkrete Werte:
example := staerker_gegenrichtung ⟨1, 50, 900⟩ ⟨2, 40, 800⟩

/-- **Satz (offen genau bei völligem Gleichstand):** `staerkerAls a b = .offen` genau dann, wenn Mandate und Stimmen übereinstimmen. -/
theorem staerker_offen_gdw (a b : Partei) :
    staerkerAls a b = .offen ↔ a.mandate = b.mandate ∧ a.stimmen = b.stimmen := by
  unfold staerkerAls
  repeat' split
  all_goals first | (simp; omega) | simp

-- Anwendung auf konkrete Werte:
example : staerkerAls ⟨1, 50, 900⟩ ⟨2, 50, 900⟩ = .offen := (staerker_offen_gdw _ _).2 ⟨rfl, rfl⟩

/-- **Satz (Fortsetzung):** Ist `a` stärker als `b` und `b` stärker als `c`, ist `a` stärker als `c`. -/
theorem staerker_trans (a b c : Partei) (h1 : staerkerAls a b = .ja) (h2 : staerkerAls b c = .ja) :
    staerkerAls a c = .ja := by
  unfold staerkerAls at h1 h2 ⊢
  repeat' (first | split at h1 | split at h2 | split)
  all_goals first | rfl | contradiction | (exfalso; omega)

-- Anwendung auf konkrete Werte:
example : staerkerAls ⟨1, 50, 900⟩ ⟨3, 30, 700⟩ = .ja :=
  staerker_trans _ ⟨2, 40, 800⟩ _ (by decide) (by decide)

/-! ## Namhaftmachung (Art 148g Abs 2 Satz 2, Abs 4 Satz 1) -/

/-- **Satz:** Bei höchstens zwei anderen Parteien (also höchstens drei im Nationalrat) gehört jede Partei zu den drei mandatsstärksten
    (`ja`, nie `nein` oder `offen`): Es gibt nicht mehr als zwei andere, die stärker sein könnten.
    Trägt Art 148g Abs 2 Satz 2 („die drei mandatsstärksten Parteien“). -/
theorem hoechstens_drei_parteien_alle_berechtigt (p : Partei) (andere : List Partei) (h : andere.length ≤ 2) :
    unterDenDreiStaerksten p andere = .ja := by
  unfold unterDenDreiStaerksten
  have h1 := List.length_filter_le (fun q => staerkerAls q p == .ja) andere
  have h2 := List.length_filter_le (fun q => staerkerAls q p != .nein) andere
  simp only
  split
  · omega
  · split
    · rfl
    · omega

-- Anwendung auf konkrete Werte:
example : unterDenDreiStaerksten ⟨3, 10, 100⟩ [⟨1, 50, 900⟩, ⟨2, 40, 800⟩] = .ja :=
  hoechstens_drei_parteien_alle_berechtigt _ _ (by decide)

/-- **Satz:** Die Pflicht, ein neues Mitglied namhaft zu machen (`ja`), trifft höchstens eine Partei. Trägt Art 148g Abs 4 Satz 1 („jene im Nationalrat vertretene Partei, die dieses Mitglied namhaft gemacht hat“). -/
theorem nachfolge_hoechstens_eine_partei (m p q : Nat) (v w : Bool)
    (hp : nachfolgeNamhaftmachung m p v = .ja) (hq : nachfolgeNamhaftmachung m q w = .ja) : p = q := by
  unfold nachfolgeNamhaftmachung at hp hq
  split at hp <;> split at hq <;> simp_all

-- Anwendung auf konkrete Werte:
example : 1 = 1 := nachfolge_hoechstens_eine_partei 1 1 1 true true (by decide) (by decide)

/-- Beispiel zu `nachfolge_hoechstens_eine_partei`: Partei 1 hat das Mitglied namhaft gemacht; nur für sie ist das Ergebnis `ja`. -/
example : nachfolgeNamhaftmachung 1 1 true = .ja ∧ nachfolgeNamhaftmachung 1 2 true ≠ .ja ∧ nachfolgeNamhaftmachung 1 3 true ≠ .ja := by
  decide

/-- Beispiel zu `hoechstens_drei_parteien_alle_berechtigt`: drei Parteien, jede mit Recht, auch die schwächste und bei Gleichstand. -/
example :
    unterDenDreiStaerksten ⟨3, 10, 100⟩ [⟨1, 50, 100⟩, ⟨2, 40, 100⟩] = .ja ∧
    unterDenDreiStaerksten ⟨3, 10, 100⟩ [⟨1, 10, 100⟩, ⟨2, 10, 100⟩] = .ja := by
  decide

/-! ## Beschlussfähigkeit und Einstimmigkeit (Art 148g Abs 2 Satz 2, Art 148h Abs 5 Satz 2) -/

/-- **Satz (genau, ausgewiesen: Entfaltung):** Der Hauptausschuss ist bei `anwesend` Anwesenden genau dann beschlussfähig, wenn er Mitglieder
    hat, nicht mehr Anwesende als Mitglieder da sind und mindestens die Hälfte seiner `n` Mitglieder da ist, also mindestens `(n + 1) / 2` (aufgerundet).
    Trägt Art 148g Abs 2 Satz 2 („mindestens der Hälfte“). -/
theorem beschlussfaehig_gdw (n anwesend : Nat) :
    gesamtvorschlagBeschlussfaehig n anwesend = true ↔ 0 < n ∧ anwesend ≤ n ∧ (n + 1) / 2 ≤ anwesend := by
  unfold gesamtvorschlagBeschlussfaehig
  simp only [decide_eq_true_eq]
  omega

-- Anwendung auf konkrete Werte:
example : gesamtvorschlagBeschlussfaehig 28 14 = true := (beschlussfaehig_gdw 28 14).2 (by decide)

/-- **Satz (monoton):** Wer bei `a` Anwesenden beschlussfähig ist, ist es auch bei mehr Anwesenden, höchstens so vielen wie Mitglieder. -/
theorem beschlussfaehig_mono (n a b : Nat) (hab : a ≤ b) (hbn : b ≤ n) (h : gesamtvorschlagBeschlussfaehig n a = true) :
    gesamtvorschlagBeschlussfaehig n b = true := by
  rw [beschlussfaehig_gdw] at *
  omega

-- Anwendung auf konkrete Werte:
example : gesamtvorschlagBeschlussfaehig 28 20 = true := beschlussfaehig_mono 28 14 20 (by decide) (by decide) (by decide)

/-- **Satz (unmögliche Eingaben):** Ohne Mitglieder oder mit mehr Anwesenden als Mitgliedern ist das Ergebnis `false`. -/
theorem beschlussfaehig_unmoeglich (n anwesend : Nat) (h : n = 0 ∨ n < anwesend) :
    gesamtvorschlagBeschlussfaehig n anwesend = false := by
  unfold gesamtvorschlagBeschlussfaehig
  simp only [decide_eq_false_iff_not]
  omega

-- Anwendung auf konkrete Werte:
example : gesamtvorschlagBeschlussfaehig 0 0 = false := beschlussfaehig_unmoeglich 0 0 (Or.inl rfl)

/-- Beispiel zu `beschlussfaehig_gdw`: bei 30 Mitgliedern 15 Anwesende, bei 31 Mitgliedern 16 (aufgerundet). -/
example : (30 + 1) / 2 = 15 ∧ (31 + 1) / 2 = 16 ∧
    gesamtvorschlagBeschlussfaehig 30 15 = true ∧ gesamtvorschlagBeschlussfaehig 31 15 = false := by
  decide

/-- **Satz (genau):** `einstimmig imAmt zustimmende` gilt genau dann, wenn es mindestens ein Mitglied im Amt gibt und alle im Amt befindlichen Mitglieder zustimmen (Lesart: ‚alle im Amt‘, nicht alle drei).
    Mehr Zustimmende als Mitglieder (unmögliche Eingabe) ergibt `false`, nicht ‚einstimmig‘. Trägt Art 148h Abs 5 Satz 2 („Einstimmigkeit der Mitglieder“). -/
theorem einstimmig_gdw (imAmt zustimmende : Nat) :
    einstimmig imAmt zustimmende = true ↔ 0 < imAmt ∧ zustimmende = imAmt := by
  unfold einstimmig
  simp

-- Anwendung auf konkrete Werte:
example : einstimmig 3 3 = true := (einstimmig_gdw 3 3).2 ⟨by decide, rfl⟩

/-- Beispiel zu `einstimmig_gdw`: bei drei Mitgliedern fehlt mit jeder fehlenden Stimme die Einstimmigkeit. -/
example : einstimmig 3 3 = true ∧ einstimmig 3 2 = false ∧ einstimmig 3 1 = false := by decide

/-! ## Vorsitz (Art 148g Abs 3) -/

/-- **Satz:** In jedem Jahr `j` (auch über die sechs Jahre der Periode hinaus gerechnet) wechselt der Rang im Vorsitz (`vorsitzRang (j + 1) ≠ vorsitzRang j`); der Rang steht für die Person, solange die Reihenfolge unverändert bleibt (Abs 3 Satz 2). Trägt Art 148g Abs 3 Satz 1 („wechselt jährlich“). -/
theorem vorsitz_wechselt_jaehrlich (j : Nat) : vorsitzRang (j + 1) ≠ vorsitzRang j := by
  unfold vorsitzRang sollMitglieder
  omega

-- Anwendung auf konkrete Werte:
example : vorsitzRang 3 ≠ vorsitzRang 2 := vorsitz_wechselt_jaehrlich 2

/-- **Satz:** In drei aufeinanderfolgenden Jahren `j`, `j + 1`, `j + 2` sind die drei Ränge paarweise verschieden und der Rang von `j` ist kleiner als drei (also kommen die Ränge 0, 1, 2 je einmal dran; Rang steht für Person wie bei `vorsitz_wechselt_jaehrlich`). Trägt Art 148g Abs 3 Satz 1 (Reihenfolge der Mandatsstärke) und Abs 1 Satz 2 (drei Mitglieder). -/
theorem vorsitz_drei_jahre_verschieden (j : Nat) :
    vorsitzRang j ≠ vorsitzRang (j + 1) ∧ vorsitzRang (j + 1) ≠ vorsitzRang (j + 2) ∧ vorsitzRang j ≠ vorsitzRang (j + 2) ∧
    vorsitzRang j < sollMitglieder := by
  unfold vorsitzRang sollMitglieder
  omega

-- Anwendung auf konkrete Werte:
example : vorsitzRang 4 < sollMitglieder := (vorsitz_drei_jahre_verschieden 4).2.2.2

/-- Beispiel zu `vorsitz_drei_jahre_verschieden`: im vierten bis sechsten Jahr der Periode (j = 3) wieder 0, 1, 2. -/
example : vorsitzRang 3 = 0 ∧ vorsitzRang 4 = 1 ∧ vorsitzRang 5 = 2 := by decide

/-! ## Funktionsperiode (Art 148g Abs 1 Satz 3 und Abs 4 Satz 2) -/

/-- Hilfsaussage: Für ein gültiges Datum ab 2000 ist `plusJahre d 6` gültig und ab 2000. -/
theorem plusJahre_sechs_gueltig (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (Datum.plusJahre d 6).gueltig = true ∧ 2000 ≤ (Datum.plusJahre d 6).jahr := by
  refine ⟨(Datum.plusMonate_klemmt d _ hd).1, ?_⟩
  unfold Datum.plusJahre Datum.plusMonate
  simp only
  omega

-- Anwendung auf konkrete Werte:
example := plusJahre_sechs_gueltig ⟨2024, 1, 1⟩ (by decide) (by decide)

/-- **Satz (Länge der Periode):** Die Funktionsperiode (Beginn bis zum Jahrestag) ist für jedes gültige Datum ab 2000 zwischen 2190 und 2192 Tage lang. -/
theorem periodenlaenge_schranken (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    d.toTag + 2190 ≤ (Datum.plusJahre d 6).toTag ∧ (Datum.plusJahre d 6).toTag ≤ d.toTag + 2192 := by
  have h := Datum.jahre_laenge d 6 hd h2000 (by omega)
  simp only [Datum.jahreUntergrenze, Datum.jahreObergrenze] at h
  omega

-- Anwendung auf konkrete Werte:
example := periodenlaenge_schranken ⟨2024, 1, 1⟩ (by decide) (by decide)

/-- Beispiele zu `periodenlaenge_schranken`, alle drei Längen: Beginn 24. 10. 2024 (Schalttag 2028): 2191; Beginn 1. 3. 2027 (Schalttage 2028 und 2032): 2192;
    Beginn 1. 3. 2097 (2100 ist kein Schaltjahr): 2190. -/
theorem periodenlaenge_beispiele :
    (Datum.plusJahre ⟨2024, 10, 24⟩ 6).toTag = (⟨2024, 10, 24⟩ : Datum).toTag + 2191 ∧
    (Datum.plusJahre ⟨2027, 3, 1⟩ 6).toTag = (⟨2027, 3, 1⟩ : Datum).toTag + 2192 ∧
    (Datum.plusJahre ⟨2097, 3, 1⟩ 6).toTag = (⟨2097, 3, 1⟩ : Datum).toTag + 2190 := by
  decide +kernel

/-- Hilfssatz: Für gültige Daten ab 2000 ist `le a b` dasselbe wie `toTag a ≤ toTag b`. -/
theorem le_gdw_toTagVolksanwaltschaft (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2 : 2000 ≤ a.jahr) (hb2 : 2000 ≤ b.jahr) :
    a.le b = true ↔ a.toTag ≤ b.toTag := by
  have h1 := Datum.le_iff_schluessel a b ha hb
  have h2 := Datum.lt_iff_schluessel b a hb ha
  have h3 := Datum.toTag_lt b a hb ha hb2
  have h4 := Datum.lt_of_toTag_lt b a hb ha ha2
  constructor
  · intro h
    rcases Nat.lt_or_ge b.toTag a.toTag with hl | hl
    · have := h2.1 (h4 hl)
      have := h1.1 h
      omega
    · omega
  · intro h
    apply h1.2
    rcases Nat.lt_or_ge b.schluessel a.schluessel with hl | hl
    · have := h3 (h2.2 hl)
      omega
    · exact hl

-- Anwendung auf konkrete Werte:
example := le_gdw_toTagVolksanwaltschaft ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ (by decide) (by decide) (by decide) (by decide)

/-- **Satz (genau):** `inFunktionsperiode d heute` gilt genau dann, wenn die Tageszahl von `heute` nicht vor der des Beginns liegt und vor der des
    Jahrestags (sechs Jahre später). Trägt Art 148g Abs 1 Satz 3 („Die Funktionsperiode beträgt sechs Jahre“); der Jahrestag gehört nicht mehr dazu
    (Annahme 4 des Moduls `VolksanwaltschaftOrganisation`). -/
theorem funktionsperiode_gdw_tage (d heute : Datum) (hd : d.gueltig = true) (hh : heute.gueltig = true)
    (hd2 : 2000 ≤ d.jahr) (hh2 : 2000 ≤ heute.jahr) :
    inFunktionsperiode d heute = true ↔ d.toTag ≤ heute.toTag ∧ heute.toTag < (Datum.plusJahre d 6).toTag := by
  obtain ⟨hg, hj⟩ := plusJahre_sechs_gueltig d hd hd2
  unfold inFunktionsperiode
  rw [Bool.and_eq_true, le_gdw_toTagVolksanwaltschaft d heute hd hh hd2 hh2]
  apply and_congr_right
  intro _
  constructor
  · intro h
    exact Datum.toTag_lt heute _ hh hg hh2 h
  · intro h
    exact Datum.lt_of_toTag_lt heute _ hh hg hj h

-- Anwendung auf konkrete Werte:
example := funktionsperiode_gdw_tage ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ (by decide) (by decide) (by decide) (by decide)

/-- **Satz:** Der Beginn gehört zur Funktionsperiode (für jedes gültige Datum ab 2000). -/
theorem beginn_gehoert_dazu (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    inFunktionsperiode d d = true := by
  rw [funktionsperiode_gdw_tage d d hd hd h2000 h2000]
  have := periodenlaenge_schranken d hd h2000
  omega

-- Anwendung auf konkrete Werte:
example : inFunktionsperiode ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ = true := beginn_gehoert_dazu _ (by decide) (by decide)

/-- **Satz:** Der Jahrestag des Beginns (sechs Jahre später) gehört nicht mehr zur Funktionsperiode. -/
theorem jahrestag_gehoert_nicht_mehr (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    inFunktionsperiode d (Datum.plusJahre d 6) = false := by
  obtain ⟨hg, hj⟩ := plusJahre_sechs_gueltig d hd h2000
  have h := funktionsperiode_gdw_tage d (Datum.plusJahre d 6) hd hg h2000 hj
  cases hx : inFunktionsperiode d (Datum.plusJahre d 6)
  · rfl
  · rw [hx] at h
    have := h.1 rfl
    omega

-- Anwendung auf konkrete Werte:
example : inFunktionsperiode ⟨2024, 1, 1⟩ (Datum.plusJahre ⟨2024, 1, 1⟩ 6) = false := jahrestag_gehoert_nicht_mehr _ (by decide) (by decide)

/-- Beispiel zu `beginn_gehoert_dazu` und `jahrestag_gehoert_nicht_mehr` mit dem Beginn am 29. 2. 2024: Der Jahrestag fällt in 2030 auf den 28. 2. (Klemmregel
    `Datum.plusJahre`); an diesem Tag ist die Periode zu Ende, am Tag davor nicht. -/
theorem periode_schalttag_beispiel :
    Datum.plusJahre ⟨2024, 2, 29⟩ 6 = ⟨2030, 2, 28⟩ ∧ inFunktionsperiode ⟨2024, 2, 29⟩ ⟨2024, 2, 29⟩ = true ∧
    inFunktionsperiode ⟨2024, 2, 29⟩ ⟨2030, 2, 27⟩ = true ∧ inFunktionsperiode ⟨2024, 2, 29⟩ ⟨2030, 2, 28⟩ = false := by
  decide +kernel

/-- **Satz (ausgewiesen: entfaltet `restdauerTage`):** Die Neuwahl nach vorzeitigem Ausscheiden verlängert die Periode nicht: Für jeden Neuwahltag, der nicht nach dem Jahrestag des Beginns liegt,
    ist Neuwahltag plus Restdauer genau der Jahrestag (`restdauerTage`). Trägt Art 148g Abs 4 Satz 2 („für den Rest der Funktionsperiode“). -/
theorem neuwahl_verlaengert_nicht (beginn neuwahl : Datum) (h : neuwahl.toTag ≤ (Datum.plusJahre beginn 6).toTag) :
    neuwahl.toTag + restdauerTage beginn neuwahl = (Datum.plusJahre beginn 6).toTag := by
  unfold restdauerTage
  omega

-- Anwendung auf konkrete Werte:
example := neuwahl_verlaengert_nicht ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ (by decide)

/-- **Satz (ausgewiesen: entfaltet `restdauerTage`):** Je später die Neuwahl, desto kürzer die Restdauer (nie länger als bei einer Neuwahl am Beginn). -/
theorem restdauer_antiton (beginn n1 n2 : Datum) (h : n1.toTag ≤ n2.toTag) :
    restdauerTage beginn n2 ≤ restdauerTage beginn n1 := by
  unfold restdauerTage
  omega

-- Anwendung auf konkrete Werte:
example : restdauerTage ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ ≤ restdauerTage ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ := restdauer_antiton _ _ _ (by decide)

end AustrianLawLean.BVG.VolksanwaltschaftOrganisation
