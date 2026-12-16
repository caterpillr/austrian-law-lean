import AustrianLawLean.EStG.Kinderzuschlag

/-!
# Kinderzuschlag (§ 104 EStG 1988): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.Kinderzuschlag` für **alle** Eingaben (Jahre, Monate, Beträge, Geburtsdaten, Einkünfte), wo das Ausgangsmodul
einzelne Werte mit `decide` prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Dokumentnummern und Fassungsdatum
(geltende Fassung 15. Dezember 2026, § 104 `NOR40274904`, § 105 `NOR40018905`, § 106 `NOR40115101`) stehen im Kopf von `EStG.Kinderzuschlag`.
Neue wörtliche Zitate enthält dieses Modul nicht.

Alle Sätze gelten für das **Modell** (Beträge, Grenzbeträge und Rundung auf zehn Cent sind dort aus den Fußnoten und dem Wortlaut des Abs 4 gebildet, siehe
`EStG.Kinderzuschlag.valorisiere`), nicht unmittelbar für den Gesetzestext. Was ein Satz über das Gesetz sagt, steht in seinem Docstring.

## Rechtsprechung

Keine eigene Abfrage: Das Ausgangsmodul nennt für §§ 104 bis 106 EStG keine Rechtsprechung (Justiz, 15. 12. 2026, je 0 Treffer; VwGH und VfGH dort nicht abgefragt). Alle Sätze dieses Moduls sind
Eigenschaften des Modells, keine Rechtsprechungssätze.

## Befunde

* **Das Bescheidjahr ist je Anspruchszeitraum konstant, springt im Juli um eins und fällt nie (`bescheidjahr_anspruchszeitraum`, `bescheidjahr_sprung_im_juli`, `bescheidjahr_mono`):**
  Für jedes Jahr `j` zählt in jedem Monat von Juli `j` bis Juni `j + 1` der Bescheid des Jahres `j - 1`; der Wert fällt mit der Zeit nie. Die Sätze folgen aus der Definition (ausgewiesen).
* **Zu jedem Monat mit Betrag gibt es einen Grenzbetrag, die Umkehrung gilt nicht (`betrag_hat_grenzbetrag`, `betrag_ohne_grenzbetrag_gegenbeispiel`):** Zu jedem gültigen Monat mit einem Kinderzuschlagsbetrag
  gibt es im Modell einen Grenzbetrag; von Jänner bis Juni 2028 gibt es für das Bescheidjahr 2026 noch einen Grenzbetrag, aber keinen Betrag mehr.
* **Der Betrag sinkt nie, hat nur drei Werte und ändert sich innerhalb eines Anspruchszeitraums (`betrag_mono`, `betrag_nur_drei_werte`, `betrag_wechselt_im_anspruchszeitraum`):**
  Zwischen Dezember 2025 und Jänner 2026 gilt dasselbe Bescheidjahr, der Betrag wechselt aber von 60 auf 61,60 Euro (nach Abs 4 Satz 1 wird der Kinderzuschlag erstmals ab Jänner 2026 vervielfacht,
  der Grenzbetrag erst für Bescheide des Jahres 2025). Alle Beträge und Grenzbeträge des Modells sind durch zehn Cent teilbar (`betrag_durch_zehn`, `grenzbetrag_durch_zehn`);
  die Grenzbeträge wachsen mit dem Bescheidjahr streng (`grenzbetrag_streng_steigend`).
* **Rundung auf zehn Cent (`valorisiere_nah`):** Das Ergebnis liegt in der Nähe des exakten Werts `betrag * zaehler / nenner`: Der exakte Wert liegt im halboffenen Intervall `[Ergebnis - 5 Cent, Ergebnis + 5 Cent)`.
  Annahme (Lesart des Ausgangsmoduls): die Rundung „auf eine Dezimalstelle“ (§ 104 Abs 4 Satz 2, Wortlaut im Kopf von `EStG.Kinderzuschlag`) in Euro heißt auf zehn Cent, halbe Zehntel auf. Die Rundung ist in Betrag und Faktor monoton (`valorisiere_mono_betrag`,
  `valorisiere_mono_faktor`), senkt bei einem Faktor von mindestens 1 einen durch zehn Cent teilbaren Betrag nie (`valorisiere_nie_niedriger`) und lässt ihn beim Faktor 1 unverändert (`valorisiere_faktor_eins`).
* **Nachzahlung (`nachzahlung_hoechstens_zwoelf`, `nachzahlung_mono`, `nachzahlung_ab_zwoelf`):** Nie mehr als zwölf Monatsbeträge, mit den Monaten nicht fallend, ab zwölf Monaten gleich.
* **18. Geburtstag (`vorAchtz_nein_ab_geburtsmonat`, `vorAchtz_nein_bleibt`, `vorAchtz_ja_gdw`, `vorAchtz_offen_nur`, `vorAchtz_offen_hoechstens_ein_monat`):**
  Ab dem Monat des 18. Geburtstags ist das Ergebnis `nein`, und es bleibt `nein`. Bei einem Geburtstag nach dem Monatsersten ist es nie `offen`: `ja` genau vor dem Geburtsmonat.
  Offen ist es höchstens in einem einzigen Monat, dem Vormonat bei einem Geburtstag am Monatsersten (Lesart zur Vollendung des Lebensjahres, siehe `EStG.Kinderzuschlag.vorAchtzehntemGeburtstagsmonat`).
* **Der Anspruch eines Monats, vollständig beschrieben (`kinderzuschlag_zu_gdw`, `kinderzuschlag_offen_gdw`, `kinderzuschlag_offen_nur_monatserster`):** `zu c` genau dann, wenn alle sieben Bedingungen des Modells erfüllt sind
  (Betrag vorhanden und gleich `c`, Grenzbetrag eingehalten, Kinderabsetzbetrag gewährt, Einkünfte nach § 2 Abs 3 Z 1 bis 4, Z 1, Z 3 und `ja` beim 18. Geburtstag). `lesartOffen` nur, wenn alles
  andere schon feststeht und nur die Lesart zum Monatsersten fehlt: Innerhalb der Wertung schlägt Feststehendes Offenes. Bei sonst unveränderten Verhältnissen können mehr Gesamtbetrag der Einkünfte den Anspruch nur beenden, nie begründen (`kinderzuschlag_mono_einkuenfte`; nur für diesen Posten bewiesen, nicht für sonstige Bezüge und völkerrechtlich steuerfreie Einkünfte).
* **Grenze des Modells (`betragOffen_vor_nein`):** Für einen Monat ohne Betrag (etwa Jänner 2028) antwortet `kinderzuschlag` mit `betragOffen`, auch wenn schon aus anderen Gründen feststeht, dass der Zuschlag nicht zusteht (der Satz zeigt es am fehlenden Kinderabsetzbetrag; dasselbe gilt für jeden anderen feststehenden Ausschluss, etwa das Alter ab 18). Für die praktische Antwort „steht nicht zu“ wäre `stehtNichtZu` ehrlicher (AGENTS.md 3.2, „Feststehend schlägt offen“). Das Modul ändert die Definition nicht; der Satz hält den Unterschied fest.

## Nicht modelliert

* Alles, was `EStG.Kinderzuschlag` „Nicht modelliert“ nennt (§ 26 FLAG, § 106 Abs 4) sowie der Kinderzuschlag für Monate vor Juli 2025 und nach 2027.
* Die Anpassungsfaktoren selbst (§ 108f ASVG): `valorisiere` bekommt sie als Bruch; die Sätze gelten für jeden Bruch mit Nenner über null (wo nötig), nicht für einen bestimmten Faktor.
* § 105 und § 106 (Freibetrag, Kind, Partner): Sätze über `istKind` und `istPartner` sind hier nicht aufgenommen (beide sind endliche Fallunterscheidungen, die das Ausgangsmodul vollständig mit `decide` abdeckt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 104 EStG 1988 (Allaussagen zu Bescheidjahr, Betrag, Rundung, 18. Geburtstag und Anspruch) | `kinderzuschlag_zu_gdw`, `valorisiere_nah`, `bescheidjahr_mono`, `vorAchtz_offen_hoechstens_ein_monat`

namespace AustrianLawLean.EStG.Kinderzuschlag

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Bescheidjahr -/
/-- **Satz (Bescheidjahr je Anspruchszeitraum, für jedes Jahr und jeden Monat; ausgewiesen: folgt aus der Definition):** Von Juli bis Dezember `j` und von Jänner bis Juni `j + 1` ist das Bescheidjahr `j - 1`. -/
theorem bescheidjahr_anspruchszeitraum (j m : Nat) :
    (7 ≤ m → m ≤ 12 → bescheidjahr j m = j - 1) ∧ (1 ≤ m → m ≤ 6 → bescheidjahr (j + 1) m = j - 1) := by
  unfold bescheidjahr
  constructor <;> intro h1 h2 <;> split <;> omega

/-- Beispiel: Juli 2027 bis Juni 2028 gehört zum Bescheid 2026. -/
example : bescheidjahr 2027 7 = 2026 ∧ bescheidjahr 2027 12 = 2026 ∧ bescheidjahr 2028 6 = 2026 := by decide

/-- **Satz (Sprung im Juli):** Das Bescheidjahr wächst von Juni auf Juli um genau eins (ab dem Jahr 2). Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem bescheidjahr_sprung_im_juli (j : Nat) (hj : 2 ≤ j) : bescheidjahr j 7 = bescheidjahr j 6 + 1 := by
  simp only [bescheidjahr]; simp; omega

/-- Beispiel: Juni 2026 Bescheid 2024, Juli 2026 Bescheid 2025. -/
example : bescheidjahr 2026 6 = 2024 ∧ bescheidjahr 2026 7 = 2025 := by decide

/-- **Satz (Bescheidjahr fällt nie; ausgewiesen):** Für gültige Monate (1 bis 12) ist das Bescheidjahr eines späteren Monats nie kleiner als das eines früheren. -/
theorem bescheidjahr_mono (j m j' m' : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (h1' : 1 ≤ m') (h2' : m' ≤ 12)
    (h : monatsnummer j m ≤ monatsnummer j' m') : bescheidjahr j m ≤ bescheidjahr j' m' := by
  unfold monatsnummer at h; unfold bescheidjahr; split <;> split <;> omega

/-- Beispiel: Dezember 2025 (Bescheid 2024) liegt vor Juli 2026 (Bescheid 2025). -/
example : bescheidjahr 2025 12 ≤ bescheidjahr 2026 7 :=
  bescheidjahr_mono 2025 12 2026 7 (by decide) (by decide) (by decide) (by decide) (by decide)

/-! ## Beträge und Grenzbeträge -/

/-- **Satz (Grenzbetrag wächst streng; ausgewiesen: folgt aus der Tabelle):** Für zwei Bescheidjahre, für die das Modell einen Grenzbetrag kennt, ist der des späteren Jahres höher (Cent). -/
theorem grenzbetrag_streng_steigend (a b x y : Nat) (hab : a < b)
    (hx : grenzbetrag a = some x) (hy : grenzbetrag b = some y) : x < y := by
  unfold grenzbetrag at hx hy
  split at hx <;> split at hy <;> simp_all <;> omega

/-- Beispiel: 25 725,00 Euro (2024) sind weniger als 26 419,60 Euro (2025). -/
example : 2572500 < 2641960 := grenzbetrag_streng_steigend 2024 2025 _ _ (by decide) rfl rfl

/-- **Satz (Bescheidjahre mit Grenzbetrag):** Das Modell kennt einen Grenzbetrag genau für die Bescheidjahre 2024 bis 2026 (ausgewiesen: folgt aus der Tabelle). -/
theorem grenzbetrag_isSome_gdw (y : Nat) : (grenzbetrag y).isSome = true ↔ 2024 ≤ y ∧ y ≤ 2026 := by
  unfold grenzbetrag
  split <;> simp_all <;> omega

/-- Beispiel: 2023 und 2027 haben keinen Grenzbetrag, 2024 und 2026 schon. -/
example : (grenzbetrag 2023).isSome = false ∧ (grenzbetrag 2024).isSome = true ∧ (grenzbetrag 2026).isSome = true ∧
    (grenzbetrag 2027).isSome = false := by decide

/-- **Satz (Monate mit Betrag):** Das Modell kennt einen Kinderzuschlagsbetrag genau von Juli 2025 bis Dezember 2027, für jede Monatszahl `m` (auch ungültige; ausgewiesen: folgt aus der Tabelle). -/
theorem betrag_isSome_gdw (j m : Nat) :
    (kinderzuschlagBetrag j m).isSome = true ↔ (2025 ≤ j ∧ j ≤ 2027 ∧ (j = 2025 → 7 ≤ m)) := by
  unfold kinderzuschlagBetrag
  repeat' split
  all_goals simp_all
  all_goals omega

/-- Beispiel: Juni 2025 und Jänner 2028 ohne Betrag, Juli 2025 und Dezember 2027 mit. -/
example : (kinderzuschlagBetrag 2025 6).isSome = false ∧ (kinderzuschlagBetrag 2025 7).isSome = true ∧
    (kinderzuschlagBetrag 2027 12).isSome = true ∧ (kinderzuschlagBetrag 2028 1).isSome = false := by decide

/-- **Satz (Betrag und Grenzbetrag passen zusammen):** Für jeden gültigen Monat, für den das Modell einen Betrag kennt, kennt es auch den Grenzbetrag seines Bescheidjahres. -/
theorem betrag_hat_grenzbetrag (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12)
    (h : (kinderzuschlagBetrag j m).isSome = true) : (grenzbetrag (bescheidjahr j m)).isSome = true := by
  rw [betrag_isSome_gdw] at h
  rw [grenzbetrag_isSome_gdw]
  unfold bescheidjahr
  split <;> omega

/-- Beispiel: Für Juli 2025 (Bescheid 2024) gibt es beides. -/
example : (grenzbetrag (bescheidjahr 2025 7)).isSome = true :=
  betrag_hat_grenzbetrag 2025 7 (by decide) (by decide) (by decide)

/-- **Satz (Gegenbeispiel zur Umkehrung; Tabellenwerte, ausgewiesen):** Die Umkehrung gilt nicht: Für Jänner 2028 (Bescheidjahr 2026) gibt es einen Grenzbetrag, aber keinen Betrag. -/
theorem betrag_ohne_grenzbetrag_gegenbeispiel :
    kinderzuschlagBetrag 2028 1 = none ∧ (grenzbetrag (bescheidjahr 2028 1)).isSome = true := by decide

/-- **Satz (ausgewiesen: folgt aus der Tabelle; Betrag sinkt nie, im Modell wächst er von 60 über 61,60 auf 63,70 Euro):** Für zwei gültige Monate mit Betrag ist der Betrag des späteren nie kleiner als der des früheren (Cent). -/
theorem betrag_mono (j m j' m' x y : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (h1' : 1 ≤ m') (h2' : m' ≤ 12)
    (h : monatsnummer j m ≤ monatsnummer j' m')
    (hx : kinderzuschlagBetrag j m = some x) (hy : kinderzuschlagBetrag j' m' = some y) : x ≤ y := by
  unfold monatsnummer at h
  unfold kinderzuschlagBetrag at hx hy
  repeat' (first | split at hx | split at hy)
  all_goals simp_all
  all_goals omega

/-- Beispiel: Juli 2025 (60 Euro) bis Dezember 2027 (63,70 Euro). -/
example : 6000 ≤ 6370 := betrag_mono 2025 7 2027 12 _ _ (by decide) (by decide) (by decide) (by decide) (by decide) rfl rfl

/-- **Satz (Betrag wechselt im Anspruchszeitraum; Tabellenwerte, ausgewiesen):** Dezember 2025 und Jänner 2026 haben dasselbe Bescheidjahr, aber verschiedene Beträge (60 und 61,60 Euro): Der Betrag ändert sich auch innerhalb eines Anspruchszeitraums, der Grenzbetrag nicht. -/
theorem betrag_wechselt_im_anspruchszeitraum :
    bescheidjahr 2025 12 = bescheidjahr 2026 1 ∧ kinderzuschlagBetrag 2025 12 = some 6000 ∧
    kinderzuschlagBetrag 2026 1 = some 6160 := by decide

/-- **Satz (nur drei Beträge):** Der Kinderzuschlag des Modells ist, wenn vorhanden, 60, 61,60 oder 63,70 Euro (Cent). Ausgewiesen: folgt aus der Tabelle. -/
theorem betrag_nur_drei_werte (j m c : Nat) (h : kinderzuschlagBetrag j m = some c) : c = 6000 ∨ c = 6160 ∨ c = 6370 := by
  unfold kinderzuschlagBetrag at h
  repeat' split at h
  all_goals simp_all

/-- Beispiel: Jänner 2027 ist einer der drei Beträge. -/
example : kinderzuschlagBetrag 2027 1 = some 6370 ∧ (6370 = 6000 ∨ 6370 = 6160 ∨ 6370 = 6370) := by decide

/-- **Satz (Betrag durch zehn Cent teilbar):** Jeder Betrag des Modells ist ein Vielfaches von zehn Cent (die Rundung des Abs 4 Satz 2 auf eine Dezimalstelle in Euro; Lesart des Ausgangsmoduls). Ausgewiesen: folgt aus der Tabelle. -/
theorem betrag_durch_zehn (j m c : Nat) (h : kinderzuschlagBetrag j m = some c) : c % 10 = 0 := by
  unfold kinderzuschlagBetrag at h
  repeat' split at h
  all_goals simp_all
  all_goals omega

/-- Beispiel: 61,60 Euro. -/
example : 6160 % 10 = 0 := betrag_durch_zehn 2026 1 6160 rfl

/-- **Satz (Grenzbetrag durch zehn Cent teilbar):** Jeder Grenzbetrag des Modells ist ein Vielfaches von zehn Cent. Ausgewiesen: folgt aus der Tabelle. -/
theorem grenzbetrag_durch_zehn (y c : Nat) (h : grenzbetrag y = some c) : c % 10 = 0 := by
  unfold grenzbetrag at h
  split at h <;> simp_all <;> omega

/-- Beispiel: 27 317,90 Euro. -/
example : 2731790 % 10 = 0 := grenzbetrag_durch_zehn 2026 2731790 rfl

/-! ## Rundung der Valorisierung (§ 104 Abs 4 Satz 1 und 2) -/

/-- **Satz (Ergebnis in vollen zehn Cent):** Das Ergebnis von `valorisiere` ist für jeden Betrag und jeden Bruch ein Vielfaches von zehn Cent (ausgewiesen: folgt aus der Definition). -/
theorem valorisiere_durch_zehn (b z n : Nat) : valorisiere b z n % 10 = 0 := by
  unfold valorisiere; omega

/-- Beispiel: 61,60 Euro. -/
example : valorisiere 6000 1027 1000 % 10 = 0 := valorisiere_durch_zehn 6000 1027 1000

/-- **Satz (Rundung auf den nächsten Zehn-Cent-Betrag, halbe Zehntel auf):** Für jeden Nenner über null liegt der exakte Wert `betrag * zaehler / nenner` im Intervall `[Ergebnis - 5 Cent, Ergebnis + 5 Cent)`; in Ganzzahlform `nenner * Ergebnis ≤ betrag * zaehler + 5 * nenner` und `betrag * zaehler < nenner * Ergebnis + 5 * nenner`. Die obere Grenze ist offen: genau 5 Cent über dem Ergebnis rundet auf. -/
theorem valorisiere_nah (b z n : Nat) (hn : 0 < n) :
    n * valorisiere b z n ≤ b * z + 5 * n ∧ b * z < n * valorisiere b z n + 5 * n := by
  unfold valorisiere
  have h1 := Nat.div_mul_le_self (2 * b * z + 10 * n) (20 * n)
  have h2 := Nat.lt_mul_div_succ (2 * b * z + 10 * n) (show 0 < 20 * n by omega)
  generalize (2 * b * z + 10 * n) / (20 * n) = q at h1 h2 ⊢
  have e1 : q * (20 * n) = 20 * (n * q) := by simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have e2 : 2 * b * z = 2 * (b * z) := Nat.mul_assoc _ _ _
  have e3 : 20 * n * (q + 1) = 20 * (n * q) + 20 * n := by rw [Nat.mul_add, Nat.mul_one]; simp [Nat.mul_assoc]
  have e4 : n * (q * 10) = 10 * (n * q) := by simp [Nat.mul_assoc, Nat.mul_comm]
  rw [e1, e2] at h1
  rw [e2, e3] at h2
  rw [e4]
  omega

/-- Beispiel: 60 Euro mal 1,027 sind 61,62 Euro (6 162 000 / 1 000 Cent), gerundet 61,60 Euro: 1000 · 6160 ≤ 6000 · 1027 + 5000 und 6000 · 1027 < 1000 · 6160 + 5000. -/
example : 1000 * 6160 ≤ 6000 * 1027 + 5 * 1000 ∧ 6000 * 1027 < 1000 * 6160 + 5 * 1000 := by
  have h := valorisiere_nah 6000 1027 1000 (by decide)
  rwa [show valorisiere 6000 1027 1000 = 6160 by decide] at h

/-- **Satz (monoton im Betrag):** Ein höherer Ausgangsbetrag führt bei gleichem Bruch nie zu einem niedrigeren Ergebnis. -/
theorem valorisiere_mono_betrag (b b' z n : Nat) (h : b ≤ b') :
    valorisiere b z n ≤ valorisiere b' z n := by
  unfold valorisiere
  have : (2 * b * z + 10 * n) / (20 * n) ≤ (2 * b' * z + 10 * n) / (20 * n) :=
    Nat.div_le_div_right (by have := Nat.mul_le_mul_right z (Nat.mul_le_mul_left 2 h); omega)
  omega

/-- Beispiel: 60 Euro gegen 61,60 Euro, beide mit dem Faktor 1,027. -/
example : valorisiere 6000 1027 1000 ≤ valorisiere 6160 1027 1000 := valorisiere_mono_betrag _ _ _ _ (by decide)

/-- **Satz (monoton im Faktor):** Ein höherer Zähler führt bei gleichem Betrag und Nenner nie zu einem niedrigeren Ergebnis. -/
theorem valorisiere_mono_faktor (b z z' n : Nat) (h : z ≤ z') :
    valorisiere b z n ≤ valorisiere b z' n := by
  unfold valorisiere
  have : (2 * b * z + 10 * n) / (20 * n) ≤ (2 * b * z' + 10 * n) / (20 * n) :=
    Nat.div_le_div_right (by have := Nat.mul_le_mul_left (2 * b) h; omega)
  omega

/-- Beispiel: 60 Euro mit den Faktoren 1,027 und 1,034. -/
example : valorisiere 6000 1027 1000 ≤ valorisiere 6000 1034 1000 := valorisiere_mono_faktor _ _ _ _ (by decide)

/-- **Satz (kein Rückgang bei einem Faktor von mindestens 1):** Ein durch zehn Cent teilbarer Betrag wird bei `nenner ≤ zaehler` (Faktor mindestens 1, Nenner über null) nie niedriger. -/
theorem valorisiere_nie_niedriger (b z n : Nat) (hn : 0 < n) (hb : b % 10 = 0) (hz : n ≤ z) :
    b ≤ valorisiere b z n := by
  have h := (valorisiere_nah b z n hn).2
  have hd := valorisiere_durch_zehn b z n
  have h2 : b * n ≤ b * z := Nat.mul_le_mul_left b hz
  have h3 : n * b < n * (valorisiere b z n + 5) := by
    have := Nat.mul_add n (valorisiere b z n) 5
    rw [Nat.mul_comm b n] at h2
    omega
  have h4 := Nat.lt_of_mul_lt_mul_left h3
  omega

/-- Beispiel: 60 Euro mit dem Faktor 1,027 bleiben mindestens 60 Euro. -/
example : 6000 ≤ valorisiere 6000 1027 1000 := valorisiere_nie_niedriger 6000 1027 1000 (by decide) (by decide) (by decide)

/-- **Satz (Faktor 1 ändert nichts):** Ein durch zehn Cent teilbarer Betrag bleibt beim Faktor 1 (`nenner / nenner`, Nenner über null) unverändert. -/
theorem valorisiere_faktor_eins (b n : Nat) (hn : 0 < n) (hb : b % 10 = 0) : valorisiere b n n = b := by
  have h := valorisiere_nah b n n hn
  have hd := valorisiere_durch_zehn b n n
  have hle := valorisiere_nie_niedriger b n n hn hb (Nat.le_refl n)
  have h1 : n * valorisiere b n n ≤ n * (b + 5) := by
    have := Nat.mul_add n b 5
    have e : b * n = n * b := Nat.mul_comm b n
    omega
  have h2 := Nat.le_of_mul_le_mul_left h1 hn
  omega

/-- Beispiel: 61,60 Euro mit dem Faktor 1 000/1 000. -/
example : valorisiere 6160 1000 1000 = 6160 := valorisiere_faktor_eins 6160 1000 (by decide) (by decide)

/-! ## Nachzahlung (§ 104 Abs 3 Satz 2) -/

/-- **Satz (höchstens zwölf Monatsbeträge; ausgewiesen):** Die Nachzahlung übersteigt für jeden Monatsbetrag und jede Zahl unberücksichtigter Monate nie zwölf Monatsbeträge. -/
theorem nachzahlung_hoechstens_zwoelf (b m : Nat) : nachzahlung b m ≤ 12 * b := by
  unfold nachzahlung
  have := Nat.mul_le_mul_left b (show min m 12 ≤ 12 by omega)
  rw [Nat.mul_comm 12 b]; exact this

/-- Beispiel: 100 unberücksichtigte Monate zu 61,60 Euro: höchstens 739,20 Euro. -/
example : nachzahlung 6160 100 ≤ 12 * 6160 := nachzahlung_hoechstens_zwoelf 6160 100

/-- **Satz (monoton in den Monaten; ausgewiesen):** Mehr unberücksichtigte Monate führen nie zu einer niedrigeren Nachzahlung. -/
theorem nachzahlung_mono (b m m' : Nat) (h : m ≤ m') : nachzahlung b m ≤ nachzahlung b m' := by
  unfold nachzahlung
  exact Nat.mul_le_mul_left b (by omega)

/-- Beispiel: Fünf gegen sieben Monate. -/
example : nachzahlung 6160 5 ≤ nachzahlung 6160 7 := nachzahlung_mono 6160 5 7 (by decide)

/-- **Satz (ab zwölf Monaten gleich):** Ab zwölf unberücksichtigten Monaten ändert sich die Nachzahlung nicht mehr (der Anspruchszeitraum hat zwölf Monate; der Deckel folgt daraus, ausgewiesen). -/
theorem nachzahlung_ab_zwoelf (b m : Nat) (h : 12 ≤ m) : nachzahlung b m = nachzahlung b 12 := by
  unfold nachzahlung
  have : min m 12 = min 12 12 := by omega
  rw [this]

/-- Beispiel: 13 Monate wie zwölf. -/
example : nachzahlung 6160 13 = nachzahlung 6160 12 := nachzahlung_ab_zwoelf 6160 13 (by decide)

/-! ## 18. Geburtstag (§ 104 Abs 1 Satz 2) -/

/-- **Satz (kein Anspruch ab dem Monat des 18. Geburtstags; ausgewiesen):** Für jedes Geburtsdatum ist das Ergebnis ab dem Monat des 18. Geburtstags `nein` (verglichen über die Monatsnummer). -/
theorem vorAchtz_nein_ab_geburtsmonat (g : Datum) (j m : Nat)
    (h : monatsnummer (g.jahr + 18) g.monat ≤ monatsnummer j m) :
    vorAchtzehntemGeburtstagsmonat g j m = .nein := by
  unfold vorAchtzehntemGeburtstagsmonat
  simp only []
  have : ¬ (monatsnummer j m + 1 < monatsnummer (g.jahr + 18) g.monat) := by omega
  have h2 : ¬ (monatsnummer j m + 1 = monatsnummer (g.jahr + 18) g.monat) := by omega
  simp [this, h2]

/-- Beispiel: Geboren am 20. März 2010: ab März 2028 `nein`, hier Jänner 2030. -/
example : vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2030 1 = .nein :=
  vorAchtz_nein_ab_geburtsmonat _ _ _ (by decide)

/-- **Satz (Verlust bleibt):** Ist das Ergebnis in einem Monat `nein`, ist es in jedem späteren Monat `nein`. -/
theorem vorAchtz_nein_bleibt (g : Datum) (j m j' m' : Nat) (h : monatsnummer j m ≤ monatsnummer j' m')
    (hn : vorAchtzehntemGeburtstagsmonat g j m = .nein) : vorAchtzehntemGeburtstagsmonat g j' m' = .nein := by
  apply vorAchtz_nein_ab_geburtsmonat
  unfold vorAchtzehntemGeburtstagsmonat at hn
  simp only [] at hn
  split at hn
  · simp at hn
  · split at hn
    · split at hn <;> simp at hn
    · omega

/-- Beispiel: Geboren am 20. März 2010: `nein` im März 2028 und deshalb auch im Dezember 2029. -/
example : vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2029 12 = .nein :=
  vorAchtz_nein_bleibt _ 2028 3 2029 12 (by decide) (by decide)

/-- **Satz (genau bis zum Geburtsmonat, nach dem Monatsersten; ausgewiesen):** Bei einem Geburtstag, der nicht auf den Monatsersten fällt, ist das Ergebnis genau dann `ja`, wenn der Monat vor dem Monat des 18. Geburtstags liegt (Monatsnummer). -/
theorem vorAchtz_ja_gdw (g : Datum) (j m : Nat) (_h1 : g.tag ≠ 1) :
    vorAchtzehntemGeburtstagsmonat g j m = .ja ↔ monatsnummer j m < monatsnummer (g.jahr + 18) g.monat := by
  unfold vorAchtzehntemGeburtstagsmonat
  simp only []
  split
  · simp; omega
  · split
    · simp; omega
    · simp; omega

/-- Beispiel: Geboren am 20. März 2010: Februar 2028 `ja`. -/
example : vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2028 2 = .ja :=
  (vorAchtz_ja_gdw _ 2028 2 (by decide)).2 (by decide)

/-- **Satz (offen nur am Monatsersten; ausgewiesen):** Ist das Ergebnis `offen`, fällt der Geburtstag auf den Monatsersten, und der Monat liegt unmittelbar vor dem Monat des 18. Geburtstags. -/
theorem vorAchtz_offen_nur (g : Datum) (j m : Nat)
    (h : vorAchtzehntemGeburtstagsmonat g j m = .offen) :
    g.tag = 1 ∧ monatsnummer j m + 1 = monatsnummer (g.jahr + 18) g.monat := by
  unfold vorAchtzehntemGeburtstagsmonat at h
  simp only [] at h
  split at h
  · simp at h
  · rename_i h1
    split at h
    · rename_i h2
      split at h
      · rename_i h3; exact ⟨h3, h2⟩
      · simp at h
    · simp at h

/-- Beispiel: Geboren am 1. März 2010: Februar 2028 ist `offen`. -/
example : vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 1⟩ 2028 2 = .offen ∧ (⟨2010, 3, 1⟩ : Datum).tag = 1 := by decide

/-- **Satz (höchstens ein offener Monat):** Je Geburtsdatum gibt es höchstens einen Monat mit dem Ergebnis `offen`: zwei offene Monate haben dieselbe Monatsnummer. -/
theorem vorAchtz_offen_hoechstens_ein_monat (g : Datum) (j m j' m' : Nat)
    (h : vorAchtzehntemGeburtstagsmonat g j m = .offen) (h' : vorAchtzehntemGeburtstagsmonat g j' m' = .offen) :
    monatsnummer j m = monatsnummer j' m' := by
  have a := vorAchtz_offen_nur g j m h
  have b := vorAchtz_offen_nur g j' m' h'
  omega

/-- Beispiel: Geboren am 1. März 2010: von Jänner 2027 bis Dezember 2028 genau ein offener Monat. -/
example : ((List.range 24).filter (fun i => vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 1⟩ (2027 + i / 12) (i % 12 + 1) == .offen)).length = 1 := by
  decide

/-! ## Grenzbetrag und Anspruch eines Monats -/

/-- **Satz (Grenzbetrag, monoton; ausgewiesen):** Hat eine Summe den Grenzbetrag eines Bescheidjahres nicht überschritten, hat ihn jede kleinere Summe auch nicht überschritten. -/
theorem grenze_monoton (y s s' : Nat) (h : s ≤ s') (hs : grenzbetragEingehalten y s' = some true) :
    grenzbetragEingehalten y s = some true := by
  unfold grenzbetragEingehalten at *
  cases hg : grenzbetrag y <;> simp_all
  omega

/-- Beispiel: Bescheid 2025: Wer mit 26 419,60 Euro den Grenzbetrag einhält, hält ihn mit 20 000 Euro ein. -/
example : grenzbetragEingehalten 2025 2000000 = some true :=
  grenze_monoton 2025 2000000 2641960 (by decide) (by decide)

/-- **Satz (Anspruch, vollständig beschrieben):** `kinderzuschlag f = .zu c` gilt genau dann, wenn der Betrag des Monats `c` ist, der Grenzbetrag des Bescheidjahres eingehalten ist, der Kinderabsetzbetrag gewährt wird, die Einkünfte nach § 2 Abs 3 Z 1 bis 4 vorliegen, Z 1 und Z 3 erfüllt sind und der Monat vor dem Monat des 18. Geburtstags `ja` ist. Eine Umformung der Definition (ausgewiesen), die aber alle weiteren Sätze trägt. -/
theorem kinderzuschlag_zu_gdw (f : Fall) (c : Nat) :
    kinderzuschlag f = .zu c ↔
      kinderzuschlagBetrag f.jahr f.monat = some c ∧
      grenzbetragEingehalten (bescheidjahr f.jahr f.monat)
        (einkuenfteFuerGrenzbetrag f.gesamtbetragEinkuenfte f.sonstigeBezuegeBemessung f.voelkerrechtlichSteuerfrei) = some true ∧
      f.kinderabsetzbetragGewaehrt = true ∧ f.einkuenfteNachParagraph2Abs3Z1Bis4 = true ∧
      z1Erfuellt f.alleinerzieherabsetzbetrag f.alleinverdienerabsetzbetrag = true ∧
      z3Erfuellt f.leitetSichAusAlleinverdienerabsetzbetragAb f.massgebendePerson = true ∧
      vorAchtzehntemGeburtstagsmonat f.geburt f.jahr f.monat = .ja := by
  unfold kinderzuschlag
  cases hb : kinderzuschlagBetrag f.jahr f.monat with
  | none => simp
  | some betrag =>
    cases hg : grenzbetragEingehalten (bescheidjahr f.jahr f.monat)
        (einkuenfteFuerGrenzbetrag f.gesamtbetragEinkuenfte f.sonstigeBezuegeBemessung f.voelkerrechtlichSteuerfrei) with
    | none => simp
    | some e =>
      simp only []
      generalize vorAchtzehntemGeburtstagsmonat f.geburt f.jahr f.monat = v
      generalize f.kinderabsetzbetragGewaehrt = a1
      generalize f.einkuenfteNachParagraph2Abs3Z1Bis4 = a2
      generalize z1Erfuellt f.alleinerzieherabsetzbetrag f.alleinverdienerabsetzbetrag = a3
      generalize z3Erfuellt f.leitetSichAusAlleinverdienerabsetzbetragAb f.massgebendePerson = a4
      cases v <;> cases e <;> cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> simp [Wertung.und, Wertung.ofBool]

/-- Beispiel: Im Beispielfall (Oktober 2026) ist der Betrag des Monats 61,60 Euro und die Einkünfte-Bedingung erfüllt. -/
example : kinderzuschlagBetrag beispiel.jahr beispiel.monat = some 6160 ∧
    grenzbetragEingehalten (bescheidjahr beispiel.jahr beispiel.monat)
      (einkuenfteFuerGrenzbetrag beispiel.gesamtbetragEinkuenfte beispiel.sonstigeBezuegeBemessung beispiel.voelkerrechtlichSteuerfrei) = some true :=
  let h := (kinderzuschlag_zu_gdw beispiel 6160).1 (by decide +kernel)
  ⟨h.1, h.2.1⟩

/-- **Satz (offener Ausgang, vollständig beschrieben):** `lesartOffen` gilt genau dann, wenn ein Betrag vorhanden ist, alle übrigen Bedingungen feststehen und nur der 18. Geburtstag `offen` ist. -/
theorem kinderzuschlag_offen_gdw (f : Fall) :
    kinderzuschlag f = .lesartOffen ↔
      (kinderzuschlagBetrag f.jahr f.monat).isSome = true ∧
      grenzbetragEingehalten (bescheidjahr f.jahr f.monat)
        (einkuenfteFuerGrenzbetrag f.gesamtbetragEinkuenfte f.sonstigeBezuegeBemessung f.voelkerrechtlichSteuerfrei) = some true ∧
      f.kinderabsetzbetragGewaehrt = true ∧ f.einkuenfteNachParagraph2Abs3Z1Bis4 = true ∧
      z1Erfuellt f.alleinerzieherabsetzbetrag f.alleinverdienerabsetzbetrag = true ∧
      z3Erfuellt f.leitetSichAusAlleinverdienerabsetzbetragAb f.massgebendePerson = true ∧
      vorAchtzehntemGeburtstagsmonat f.geburt f.jahr f.monat = .offen := by
  unfold kinderzuschlag
  cases hb : kinderzuschlagBetrag f.jahr f.monat with
  | none => simp
  | some betrag =>
    cases hg : grenzbetragEingehalten (bescheidjahr f.jahr f.monat)
        (einkuenfteFuerGrenzbetrag f.gesamtbetragEinkuenfte f.sonstigeBezuegeBemessung f.voelkerrechtlichSteuerfrei) with
    | none => simp
    | some e =>
      simp only []
      generalize vorAchtzehntemGeburtstagsmonat f.geburt f.jahr f.monat = v
      generalize f.kinderabsetzbetragGewaehrt = a1
      generalize f.einkuenfteNachParagraph2Abs3Z1Bis4 = a2
      generalize z1Erfuellt f.alleinerzieherabsetzbetrag f.alleinverdienerabsetzbetrag = a3
      generalize z3Erfuellt f.leitetSichAusAlleinverdienerabsetzbetragAb f.massgebendePerson = a4
      cases v <;> cases e <;> cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> simp [Wertung.und, Wertung.ofBool]

/-- Beispiel: Im Beispielfall mit Geburt am 1. November 2008 ist der Ausgang offen, bei Geburt am 2. November 2008 nicht. -/
example : kinderzuschlag { beispiel with geburt := ⟨2008, 11, 1⟩ } = .lesartOffen ∧
    kinderzuschlag { beispiel with geburt := ⟨2008, 11, 2⟩ } ≠ .lesartOffen := by decide +kernel

/-- **Satz (Offenheit nur am Monatsersten):** Ist der Ausgang `lesartOffen`, fällt der Geburtstag auf einen Monatsersten, der Monat liegt unmittelbar vor dem des 18. Geburtstags, und mit einem Geburtstag am zweiten desselben Monats wäre der Ausgang nicht offen. -/
theorem kinderzuschlag_offen_nur_monatserster (f : Fall) (h : kinderzuschlag f = .lesartOffen) :
    f.geburt.tag = 1 ∧ monatsnummer f.jahr f.monat + 1 = monatsnummer (f.geburt.jahr + 18) f.geburt.monat ∧
    kinderzuschlag { f with geburt := ⟨f.geburt.jahr, f.geburt.monat, 2⟩ } ≠ .lesartOffen := by
  have h' := (kinderzuschlag_offen_gdw f).1 h
  obtain ⟨_, _, _, _, _, _, hv⟩ := h'
  have := vorAchtz_offen_nur _ _ _ hv
  refine ⟨this.1, this.2, ?_⟩
  intro hc
  have hc' := (kinderzuschlag_offen_gdw _).1 hc
  obtain ⟨_, _, _, _, _, _, hv2⟩ := hc'
  have := vorAchtz_offen_nur _ _ _ hv2
  simp at this

/-- Beispiel: Geburt am 1. November 2008, Oktober 2026. -/
example : (⟨2008, 11, 1⟩ : Datum).tag = 1 ∧ monatsnummer 2026 10 + 1 = monatsnummer (2008 + 18) 11 := by decide

/-- **Satz (weniger Einkünfte schaden nie):** Steht der Kinderzuschlag zu, steht er mit niedrigerem Gesamtbetrag der Einkünfte (sonst unverändert) in gleicher Höhe zu. -/
theorem kinderzuschlag_mono_einkuenfte (f : Fall) (c x : Nat) (hx : x ≤ f.gesamtbetragEinkuenfte)
    (h : kinderzuschlag f = .zu c) : kinderzuschlag { f with gesamtbetragEinkuenfte := x } = .zu c := by
  rw [kinderzuschlag_zu_gdw] at h ⊢
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨h1, ?_, h3⟩
  refine grenze_monoton _ _ _ ?_ h2
  dsimp only; unfold einkuenfteFuerGrenzbetrag; omega

/-- Beispiel: Am Grenzbetrag (24 419,60 Euro Einkünfte plus 2 000 Euro sonstige Bezüge) steht er zu, mit 20 000 Euro Einkünften auch. -/
example : kinderzuschlag { beispiel with gesamtbetragEinkuenfte := 2000000 } = .zu 6160 :=
  kinderzuschlag_mono_einkuenfte { beispiel with gesamtbetragEinkuenfte := 2441960 } 6160 2000000 (by decide) (by decide +kernel)

/-- **Satz (Grenzbetrag genau):** Für ein Bescheidjahr mit Grenzbetrag `g` ist die Summe genau dann eingehalten, wenn sie höchstens `g` beträgt (der Grenzbetrag selbst genügt; ausgewiesen). -/
theorem grenzbetragEingehalten_gdw (y s g : Nat) (h : grenzbetrag y = some g) :
    grenzbetragEingehalten y s = some (decide (s ≤ g)) := by
  unfold grenzbetragEingehalten; rw [h]; rfl

/-- Beispiel: Bescheid 2025, Grenzbetrag 26 419,60 Euro: genau er genügt, ein Cent mehr nicht. -/
example : grenzbetragEingehalten 2025 2641960 = some true ∧ grenzbetragEingehalten 2025 2641961 = some false := by decide

/-- **Satz (Grenze des Modells: `betragOffen` vor `stehtNichtZu`):** Für Jänner 2028 ohne gewährten Kinderabsetzbetrag antwortet `kinderzuschlag` mit `betragOffen`, obwohl schon feststeht, dass der
    Zuschlag nicht zusteht. Mit Betrag (Oktober 2026) ist dieselbe Eingabe `stehtNichtZu`. Beobachtung über das Modell, kein Satz über das Gesetz; die Definition bleibt unverändert. -/
theorem betragOffen_vor_nein :
    kinderzuschlag { beispiel with jahr := 2028, monat := 1, kinderabsetzbetragGewaehrt := false } = .betragOffen ∧
    kinderzuschlag { beispiel with kinderabsetzbetragGewaehrt := false } = .stehtNichtZu := by
  decide +kernel

end AustrianLawLean.EStG.Kinderzuschlag
