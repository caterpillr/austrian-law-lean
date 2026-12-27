import AustrianLawLean.TEG.Verschollenheit
import AustrianLawLean.Grundlagen.Fristende

/-!
# Todeserklärung: Fristsätze für alle gültigen Daten (§§ 3 bis 7 TEG)

Fassung: Todeserklärungsgesetz 1950, Gesetzesnummer 10001905, RIS, geltende Fassung laut Grundmodul (12. Dezember 2026), CC BY 4.0
(unverändert seit 27. Jänner 1951). Wortlaut und Dokumentnummern (`NOR12025192` bis `NOR12025196`) stehen im Kopf
von `TEG/Verschollenheit.lean`; dieses Modul ändert dort nichts, es beweist nur mehr über die dort definierten Fristen.

Das Grundmodul prüft die Fristen an einzelnen Tagen (beidseitig) und beweist, dass eine einmal verstrichene Frist
verstrichen bleibt. Hier stehen Aussagen über die Rechnung des Grundmoduls (Lesarten dort), jeweils mit den
Voraussetzungen, die der Satz trägt (§ 3: jedes `Datum`; §§ 4 Abs 2, 5, 6, 7: gültige Daten ab 1600):

**Lesart ‚Wartefrist ohne Verschiebung über freie Tage‘.** Das Grundmodul rechnet die Fristen als Wartefristen, nach
deren Ablauf etwas zulässig wird, und verschiebt das Fristende nicht über Samstag, Sonntag, Feiertag, Karfreitag oder
den 24. Dezember (§ 903 ABGB, Art 5 EuFrÜb, § 33 Abs 2 AVG). Ob solche Regeln auf eine Wartefrist überhaupt passen (Art 5
EuFrÜb spricht von einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist; Wortlaut in `Grundlagen/Fristende.lean`), ist offen. Mit Verschiebung bleibt
die untere Schranke („nie vor“) richtig, weil die Verschiebung nur verlängert; die obere („sicher ab“) und die Aussagen
‚verstrichen ab dem Tag …‘ gelten nur ohne Verschiebung: Mit ihr kommen bis zu mehrere Tage dazu (Beispiel
`monateSeit_laenge_mit_verschiebung`, Fristende am 15. 8. 2026, einem Samstag und Feiertag).

* **§ 3 Abs 1 und 2** (`frist3_iff`, für jedes `Datum`, ohne Gültigkeitsvoraussetzung): Die Frist ist genau dann
  abgelaufen, wenn das Kalenderjahr des Tags nach dem Jahr der letzten Nachricht plus fünf oder zehn Jahre liegt und
  nach dem Jahr des 25. Geburtstags. Daraus folgt: nie im Jahr `y + 5` oder davor (`y` ist das Jahr der letzten
  Nachricht; die Frist ist also höchstens bis zum fünften Jahr danach nie abgelaufen, im sechsten Jahr kann sie schon
  abgelaufen sein) (`frist3_nie_vor_sechs_jahren`), nie im Jahr `geburt.jahr + 25` oder davor
  (`frist3_nie_im_jahr_des_25_geburtstags`), und abgelaufen ab dem elften Jahr nach der letzten Nachricht, sobald die
  Sperre des Abs 2 vorbei ist (`frist3_spaetestens_nach_elf_jahren`; ohne Verschiebung des Fristendes über freie Tage,
  siehe oben). Lesarten des Grundmoduls: Ablauf des 31. Dezember als Fristende, der 80. und der 25. Geburtstag mit dem
  Anfang des Geburtstags, das Jahr des 25. Geburtstags ist `geburt.jahr + 25`.
* **§ 4** (`frist4_abs2_nie_spaeter`, braucht ein gültiges Vermisstendatum): Der Rechenwert der Jahresfrist ab dem
  Vermisstwerden (Abs 2) ist nie später als der ab dem Ende des Jahres der Beendigung (Abs 1), wenn der Verschollene
  nicht nach dem Jahr der Beendigung vermisst wurde. Abs 2 gilt nur bei Umständen, die eine hohe Wahrscheinlichkeit des
  Todes begründen (Wertung im Grundmodul); der Satz sagt nichts darüber, ob sie vorliegen. Dass die frühere der beiden
  Fristen genüge, ist die Lesart des Grundmoduls.
* **§§ 4 Abs 2, 5 Abs 1, 6, 7: Länge der Frist in Tagen** (`frist4Abs2_laenge`, `frist5_untergang_laenge`, `frist6_laenge`,
  `frist7_laenge`; gültige Daten ab 1600; ohne Verschiebung des Fristendes über freie Tage, siehe oben). Der Tag, ab dem die
  Frist verstrichen ist, gemessen am Ereignistag: bei drei Monaten (§ 6) nie vor dem 90. und ab dem 93. Tag sicher, bei
  sechs Monaten (§ 5 Abs 1, Untergang feststellbar) nie vor dem 182. und ab dem 185. sicher, bei zwölf Monaten (§ 4 Abs 2,
  § 7) nie vor dem 366. und ab dem 367. sicher (die Frist selbst dauert 89 bis 92, 181 bis 184, 365 oder 366 Tage,
  `monate_laenge` in `Grundlagen/Datum.lean`; verstrichen ist sie einen Tag später). Jeder der vier Sätze hängt an der
  Definition seines Tatbestands (`frist4Abs2`, `frist5`, `frist6`, `frist7`) und bricht, wenn dort die Monatszahl
  geändert wird. Die Rechenwerte der Tatbestände sind sonst nicht verglichen (verschiedene Ereignisse, teils
  ausgeschlossen); die Monotonie in der Monatszahl (`monateSeit_mono_monate`, `fristenfolge`) ist nur ein Hilfssatz
  über die Hilfsfunktion `monateSeit`, kein Satz über die Tatbestände.
* **§ 5 Abs 2** (`frist5_kuerzerer_vorlauf`; gültiges Datum ab 1600): Ein vom Gericht verkürzter Vorlauf (drei bis zwölf
  Monate) lässt die Frist nie später enden als ein längerer, auch als der volle von zwölf Monaten.

## Rechtsprechung

Keine eigene. Die Abfrage (RIS, Justiz, 12. 12. 2026) und die gelesenen Entscheidungen stehen im Kopf von
`TEG/Verschollenheit.lean`; die Sätze dieses Moduls sind Aussagen über die Rechnung des Modells, keine
Rechtsprechungssätze.

## Befunde

Alle Befunde gelten für die Rechnung des Grundmoduls (Lesarten oben), nicht für das tagesgenaue Gesetz.

* **Die Frist des § 3 hängt nur an Kalenderjahren:** Vor dem 1. Jänner des Jahres `y + 6` ist sie nie abgelaufen, auch
  nicht für einen Verschollenen über 80 (`frist3_nie_vor_sechs_jahren`); ab dem 1. Jänner des Jahres `y + 11` ist sie
  für jede Geburt abgelaufen, sobald das Jahr des 25. Geburtstags vorbei ist (`frist3_spaetestens_nach_elf_jahren`;
  ohne Verschiebung des Fristendes über freie Tage, siehe Lesart oben).
* **Die Jahresfrist nach § 4 Abs 2 ist nie später abgelaufen als die nach Abs 1**, wenn der Verschollene nicht nach dem
  Jahr der Beendigung vermisst wurde (`frist4_abs2_nie_spaeter`; gültiges Vermisstendatum); ohne diese Voraussetzung kann
  sie später enden (`frist4_abs2_ohne_hv`).
* **Die Monatsfristen der §§ 4 Abs 2, 5 Abs 1, 6 und 7 sind 89 bis 92, 181 bis 184 bzw. 365 oder 366 Tage lang**
  (`frist6_laenge`, `frist5_untergang_laenge`, `frist7_laenge`, `frist4Abs2_laenge`; gültige Daten ab 1600, ohne
  Verschiebung über freie Tage); mit Verschiebung gilt nur die untere Schranke (`monateSeit_laenge_mit_verschiebung`).
* **Ein verkürzter Vorlauf nach § 5 Abs 2 lässt die Frist nie später enden als ein längerer**
  (`frist5_kuerzerer_vorlauf`; gültiges Datum ab 1600).

## Nicht modelliert

* Alles, was im Grundmodul unter ‚Nicht modelliert‘ steht (Verschollenheit nach § 1, Umstände der §§ 4 bis 7, Verfahren).
* Die Auswahl des Vorlaufs durch das Gericht (Ermessen): `frist5_kuerzerer_vorlauf` sagt nur, wie sich jede Wahl
  auswirkt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 7 TEG (Fristen für alle gültigen Daten ab 1600) | `frist3_nie_vor_sechs_jahren`, `frist3_spaetestens_nach_elf_jahren`, `frist4_abs2_nie_spaeter`, `frist6_laenge`, `frist7_laenge`, `frist5_kuerzerer_vorlauf`

namespace AustrianLawLean.TEG.VerschollenheitAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.TEG.Verschollenheit

/-! ## § 3: Jahresrechnung für alle Eingaben -/

/-- **Satz (§ 3 Abs 1 und 2, genau):** Die Todeserklärung nach § 3 ist am Tag `tag` genau dann zeitlich zulässig (Lesarten des Grundmoduls, siehe Kopf), wenn
    das Jahr des Tags nach dem Jahr des letzten Lebenszeichens plus fünf bzw. zehn Jahre liegt und nach dem Jahr des
    25. Geburtstags. Für jede Geburt, jedes Jahr der letzten Nachricht und jeden Tag (reine Entfaltung der Definition
    `frist3`, ausgewiesen; Grundlage der folgenden Sätze). -/
theorem frist3_iff (geburt : Datum) (y : Nat) (tag : Datum) :
    frist3 geburt y tag = true ↔
      y + fristJahre3 geburt tag < tag.jahr ∧ geburt.jahr + 25 < tag.jahr := by
  simp only [frist3, jahreSeitJahresende, sperre25Vorbei, geburtstag, Bool.and_eq_true]
  exact and_congr (decide_eq_true_iff) (decide_eq_true_iff)

/-- **Satz (§ 3 Abs 1, nie vor dem sechsten Jahr):** Liegt der Tag höchstens fünf Jahre nach dem Jahr der letzten
    Nachricht (oder im selben Jahr), ist die Frist nie abgelaufen, auch nicht für einen Verschollenen über 80. Für jede
    Geburt (Beispiel für über 80: `frist3_nie_vor_sechs_jahren_ueber_achtzig`). -/
theorem frist3_nie_vor_sechs_jahren (geburt : Datum) (y : Nat) (tag : Datum) (h : tag.jahr ≤ y + 5) :
    frist3 geburt y tag = false := by
  cases hf : frist3 geburt y tag
  · rfl
  · have := (frist3_iff geburt y tag).1 hf
    unfold fristJahre3 at this
    split at this <;> omega

/-- Geburt 1. 3. 1940, letzte Nachricht 2018: Am 31. 12. 2023 (fünf Jahre danach, Verschollener über 80) nie, am 1. 1. 2024 ja. -/
theorem frist3_nie_vor_sechs_jahren_ueber_achtzig :
    frist3 ⟨1940, 3, 1⟩ 2018 ⟨2023, 12, 31⟩ = false ∧ frist3 ⟨1940, 3, 1⟩ 2018 ⟨2024, 1, 1⟩ = true :=
  ⟨frist3_nie_vor_sechs_jahren _ _ _ (by decide), by decide⟩

/-- **Satz (§ 3 Abs 2, nie im Jahr des 25. Geburtstags):** Liegt der Tag im Jahr des 25. Geburtstags oder davor, ist
    die Frist nie abgelaufen, wie lange die letzte Nachricht auch zurückliegt. Das Jahr des Geburtstags ist hier
    `geburt.jahr + 25` (`geburtstag geburt 25`, Lesart des Grundmoduls). -/
theorem frist3_nie_im_jahr_des_25_geburtstags (geburt : Datum) (y : Nat) (tag : Datum)
    (h : tag.jahr ≤ geburt.jahr + 25) : frist3 geburt y tag = false := by
  cases hf : frist3 geburt y tag
  · rfl
  · have := (frist3_iff geburt y tag).1 hf
    omega

/-- **Satz (§ 3 Abs 1, spätestens nach elf Jahren):** Liegt der Tag mindestens elf Jahre nach dem Jahr der letzten
    Nachricht und nach dem Jahr des 25. Geburtstags, ist die Frist abgelaufen, für jede Geburt (die Zehn-Jahres-Frist
    ist die längere). Lesart: Wartefrist ohne Verschiebung des Fristendes über freie Tage (Kopf). Fiele der 31. Dezember
    auf einen Samstag oder Sonntag und würde das Ende verschoben, wäre die Frist erst einige Tage später im Jahr
    `y + 11` abgelaufen, und die Aussage gälte erst von da an (offen). Ein Beispiel zur Verschiebung bei den
    Monatsfristen: `monateSeit_laenge_mit_verschiebung`. -/
theorem frist3_spaetestens_nach_elf_jahren (geburt : Datum) (y : Nat) (tag : Datum)
    (h1 : y + 11 ≤ tag.jahr) (h2 : geburt.jahr + 25 < tag.jahr) : frist3 geburt y tag = true := by
  rw [frist3_iff]
  unfold fristJahre3
  split <;> omega

/-- Beispiele zu den drei Sätzen: Letzte Nachricht 2010, Geburt 12. 3. 1990. Im Jahr 2015 (fünf Jahre danach) nie, ab
    2021 sicher; ein Kind, geboren 2008, im Jahr seines 25. Geburtstags (2033) nie. -/
example :
    frist3 ⟨1990, 3, 12⟩ 2010 ⟨2015, 12, 31⟩ = false ∧ frist3 ⟨1990, 3, 12⟩ 2010 ⟨2021, 1, 1⟩ = true ∧
    frist3 ⟨2008, 6, 1⟩ 2009 ⟨2033, 12, 31⟩ = false ∧ frist3 ⟨2008, 6, 1⟩ 2009 ⟨2034, 1, 1⟩ = true :=
  ⟨frist3_nie_vor_sechs_jahren _ _ _ (by decide), frist3_spaetestens_nach_elf_jahren _ _ _ (by decide) (by decide),
    frist3_nie_im_jahr_des_25_geburtstags _ _ _ (by decide), by decide⟩

/-! ## § 4: Abs 2 nie später als Abs 1 -/

/-- **Satz (§ 4 Abs 2 gegen Abs 1):** Wurde der Verschollene während des Krieges vermisst (das Jahr des Vermisstwerdens
    liegt nicht nach dem Jahr der Beendigung), ist die Jahresfrist des Abs 2 an jedem Tag abgelaufen, an dem die des
    Abs 1 abgelaufen ist. Für jedes Ende, jeden Tag und jeden gültigen Vermisstentag (`hg`). Es ist ein Satz über die
    beiden Rechenwerte: Abs 2 gilt nur bei Umständen, die eine hohe Wahrscheinlichkeit des Todes begründen (Wertung im
    Grundmodul). Gilt Abs 2, genügt nach der Lesart des Grundmoduls (‚Nicht modelliert‘: die frühere der beiden) seine
    Frist. Ohne `hv` stimmt der Satz nicht (`frist4_abs2_ohne_hv`). -/
theorem frist4_abs2_nie_spaeter (k : Krieg) (e : Nat) (he : k.endeJahr = some e) (hg : k.vermisstAm.gueltig = true) (hv : k.vermisstAm.jahr ≤ e)
    (tag : Datum) (h : frist4Abs1 k tag = true) : frist4Abs2 k tag = true := by
  simp only [frist4Abs1, he, jahreSeitJahresende, decide_eq_true_eq] at h
  simp only [frist4Abs2, monateSeit, plusMonate, lt, Bool.or_eq_true, Bool.and_eq_true]
  left
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have hj : (plusMonate k.vermisstAm 12).jahr = k.vermisstAm.jahr + 1 := by simp only [plusMonate]; omega
  exact decide_eq_true (by omega)

/-- Ohne die Voraussetzung `hv` gilt der Satz nicht: Krieg beendet 2025, vermisst erst 2026: am 1. 1. 2027 ist die Frist
    des Abs 1 abgelaufen, die des Abs 2 (bis 3. 5. 2027) nicht. -/
theorem frist4_abs2_ohne_hv :
    frist4Abs1 ⟨some 2025, ⟨2026, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = true ∧ frist4Abs2 ⟨some 2025, ⟨2026, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = false := by
  decide

/-- Beispiele: Krieg beendet 2025, vermisst am 3. 5. 2025. Die Frist des Abs 1 ist ab dem 1. 1. 2027 abgelaufen, die des
    Abs 2 schon am 4. 5. 2026 (`frist4Abs2` ist hier echt früher); am 1. 1. 2027 sind beide abgelaufen. -/
example :
    frist4Abs1 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2026, 5, 4⟩ = false ∧ frist4Abs2 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2026, 5, 4⟩ = true ∧
    frist4Abs1 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = true ∧ frist4Abs2 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = true := by
  decide

/-! ## Monatsfristen (§ 4 Abs 2, §§ 5, 6, 7) -/

/-- Hilfssatz: Hat `a` keine größere Tageszahl als `b` (beide gültig, `b` ab 1600), liegt `a` nicht nach `b`. -/
theorem le_of_toTag_le (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (hb2 : 1600 ≤ b.jahr) (h : toTag a ≤ toTag b) : le a b = true := by
  by_cases hlt : lt b a = true
  · have := toTag_lt b a hb ha hb2 hlt
    omega
  · simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hlt ⊢
    omega

/-- Hilfssatz: Liegt `a` vor `b`, ist das Jahr von `a` nicht größer. -/
theorem jahr_le_of_lt {a b : Datum} (h : lt a b = true) : a.jahr ≤ b.jahr := by
  simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  omega

/-- **Satz (mehr Monate, spätere Frist):** Für jeden gültigen Ereignistag `e` ab 1600, jedes `n ≤ n'` und jeden gültigen
    Tag `t` ab 1600: Ist die Frist von `n'` Monaten am Tag `t` verstrichen, so auch die von `n` Monaten. -/
theorem monateSeit_mono_monate (e : Datum) (n n' : Nat) (t : Datum) (he : e.gueltig = true) (he2 : 1600 ≤ e.jahr)
    (ht : t.gueltig = true) (h : n ≤ n') (hm : monateSeit e n' t = true) : monateSeit e n t = true := by
  unfold monateSeit at *
  have hk1 := (plusMonate_klemmt e n he).1
  have hk2 := (plusMonate_klemmt e n' he).1
  have hmono := plusMonate_mono_monate e n n' he he2 h
  have hj2 : 1600 ≤ (plusMonate e n').jahr := by simp only [plusMonate]; omega
  have hj1 : 1600 ≤ (plusMonate e n).jahr := by simp only [plusMonate]; omega
  have ht2 : 1600 ≤ t.jahr := by
    have := jahr_le_of_lt hm
    omega
  have hlt := toTag_lt _ _ hk2 ht hj2 hm
  exact lt_of_toTag_lt _ _ hk1 ht ht2 (by omega)

/-- **Hilfssatz (Monotonie in der Monatszahl, kein Satz über die Tatbestände):** Für denselben Ereignistag der Hilfsfunktion
    `monateSeit`: Ist die Frist von zwölf Monaten verstrichen, so auch die von sechs und die von drei. Die Tatbestände der
    §§ 5 bis 7 haben verschiedene Ereignistage (Untergang, Zerstörung, Ende der Gefahr, § 5 Abs 2 zweistufig, § 8
    Vorrang des § 4); „für denselben Ereignistag“ tritt zwischen ihnen nie ein. Für jeden Ereignistag ab 1600 und jeden
    gültigen Tag. -/
theorem fristenfolge (e t : Datum) (he : e.gueltig = true) (he2 : 1600 ≤ e.jahr) (ht : t.gueltig = true) :
    (monateSeit e 12 t = true → monateSeit e 6 t = true) ∧ (monateSeit e 6 t = true → monateSeit e 3 t = true) :=
  ⟨monateSeit_mono_monate e 6 12 t he he2 ht (by omega), monateSeit_mono_monate e 3 6 t he he2 ht (by omega)⟩

/-- **Satz (Länge einer Monatsfrist in Tagen, Hilfsfunktion `monateSeit`):** Für jeden gültigen Ereignistag `e` ab 1600,
    jedes `n` und jeden gültigen Tag `t` ab 1600 gilt: Ist die Frist von `n` Monaten verstrichen, liegt `t` mehr als
    `monateUntergrenze n` Tage nach `e`; liegt `t` mehr als `monateObergrenze n` Tage nach `e`, ist sie verstrichen. Für
    drei Monate: nie vor dem 90., ab dem 93. Tag sicher; für sechs Monate: nie vor dem 182., ab dem 185. Tag sicher; für
    zwölf: nie vor dem 366., ab dem 367. Tag nach dem Ereignis sicher. Lesart: Wartefrist **ohne Verschiebung** des
    Fristendes über freie Tage (Kopf). Mit Verschiebung (§ 903 ABGB, Art 5 EuFrÜb) gilt nur die untere Schranke
    („nie vor“), die obere wächst um die freien Tage, ob eine Verschiebung überhaupt gilt, ist offen
    (`monateSeit_laenge_mit_verschiebung`). Die Sätze zu den Tatbeständen (`frist4Abs2_laenge`, `frist5_untergang_laenge`,
    `frist6_laenge`, `frist7_laenge`) folgen daraus. -/
theorem monateSeit_laenge (e t : Datum) (n : Nat) (he : e.gueltig = true) (he2 : 1600 ≤ e.jahr)
    (ht : t.gueltig = true) (ht2 : 1600 ≤ t.jahr) :
    (monateSeit e n t = true → toTag e + monateUntergrenze n < toTag t) ∧
    (toTag e + monateObergrenze n < toTag t → monateSeit e n t = true) := by
  have hl := monate_laenge e n he he2
  have hk := (plusMonate_klemmt e n he).1
  have hj2 : 1600 ≤ (plusMonate e n).jahr := by simp only [plusMonate]; omega
  constructor
  · intro h
    have := toTag_lt _ _ hk ht hj2 h
    omega
  · intro h
    exact lt_of_toTag_lt _ _ hk ht ht2 (by omega)

/-- Beispiele: Ereignis am 5. 4. 2026. Die Drei-Monats-Frist (§ 6) ist am 5. 7. 2026 (91 Tage) noch nicht, am 6. 7. 2026
    abgelaufen; die Sechs-Monats-Frist am 5. 10. 2026 noch nicht und am 6. 10. 2026 abgelaufen. Mit `fristenfolge`:
    Was nach zwölf Monaten gilt, gilt schon nach sechs und drei. -/
example :
    monateSeit ⟨2026, 4, 5⟩ 3 ⟨2026, 7, 5⟩ = false ∧ monateSeit ⟨2026, 4, 5⟩ 3 ⟨2026, 7, 6⟩ = true ∧
    monateSeit ⟨2026, 4, 5⟩ 6 ⟨2026, 10, 5⟩ = false ∧ monateSeit ⟨2026, 4, 5⟩ 6 ⟨2026, 10, 6⟩ = true ∧
    monateSeit ⟨2026, 4, 5⟩ 12 ⟨2027, 4, 5⟩ = false ∧ monateSeit ⟨2026, 4, 5⟩ 12 ⟨2027, 4, 6⟩ = true := by
  decide

/-- Beispiel zum Hilfssatz `fristenfolge`: Ereignis am 5. 4. 2026, Tag 6. 4. 2027: die Jahresfrist ist verstrichen, also auch die
    von sechs und drei Monaten. -/
example : monateSeit ⟨2026, 4, 5⟩ 6 ⟨2027, 4, 6⟩ = true ∧ monateSeit ⟨2026, 4, 5⟩ 3 ⟨2027, 4, 6⟩ = true :=
  let h12 : monateSeit ⟨2026, 4, 5⟩ 12 ⟨2027, 4, 6⟩ = true := by decide
  ⟨(fristenfolge _ _ (by decide) (by decide) (by decide)).1 h12,
    (fristenfolge _ _ (by decide) (by decide) (by decide)).2
      ((fristenfolge _ _ (by decide) (by decide) (by decide)).1 h12)⟩

/-- Beispiel zu `monateSeit_laenge` (drei Monate, Untergrenze und Obergrenze): Ereignis am 30. 11. 2025: Die Frist
    endet am 28. 2. 2026 (90 Tage, Klemmregel), verstrichen ist sie am 1. 3. 2026 (91 Tage). Der Satz gibt dafür die
    gesicherten Grenzen: nie vor Tag 90, sicher ab Tag 93. -/
example :
    toTag ⟨2025, 11, 30⟩ + monateUntergrenze 3 = toTag ⟨2025, 11, 30⟩ + 89 ∧
    monateSeit ⟨2025, 11, 30⟩ 3 ⟨2026, 2, 28⟩ = false ∧ monateSeit ⟨2025, 11, 30⟩ 3 ⟨2026, 3, 1⟩ = true := by
  refine ⟨by decide, by decide, by decide⟩

/-- Hilfssatz zu den Tatbeständen: die Zahlen der Schranken für drei, sechs und zwölf Monate. -/
private theorem schranken_3_6_12 :
    monateUntergrenze 3 = 89 ∧ monateObergrenze 3 = 92 ∧ monateUntergrenze 6 = 181 ∧ monateObergrenze 6 = 184 ∧
    monateUntergrenze 12 = 365 ∧ monateObergrenze 12 = 366 := by
  decide

/-- **Satz (§ 6, drei Monate Luft):** Für jedes Ereignis (oder, wenn es nicht feststellbar ist, den letzten Lebenstag) `e`
    ab 1600 und jeden gültigen Tag `t` ab 1600: Ist die Frist des § 6 verstrichen, liegt `t` mehr als 89 Tage nach `e` (nie vor
    dem 90. Tag); liegt `t` mehr als 92 Tage danach (ab dem 93. Tag), ist sie verstrichen. Hängt an der Definition `frist6`
    (drei Monate): Bei einer anderen Monatszahl ist der Satz nicht beweisbar. Lesart: ohne Verschiebung des Fristendes über freie Tage (Kopf). -/
theorem frist6_laenge (f : Luft) (t : Datum) (he : (f.ereignis.getD f.zuletztLebend).gueltig = true)
    (he2 : 1600 ≤ (f.ereignis.getD f.zuletztLebend).jahr) (ht : t.gueltig = true) (ht2 : 1600 ≤ t.jahr) :
    (frist6 f t = true → toTag (f.ereignis.getD f.zuletztLebend) + 89 < toTag t) ∧
    (toTag (f.ereignis.getD f.zuletztLebend) + 92 < toTag t → frist6 f t = true) := by
  have h := monateSeit_laenge (f.ereignis.getD f.zuletztLebend) t 3 he he2 ht ht2
  obtain ⟨a, b, -⟩ := schranken_3_6_12
  rw [a, b] at h
  exact h

/-- **Satz (§ 5 Abs 1, sechs Monate See, Untergang feststellbar):** Für jeden Untergangstag `u` ab 1600 und jeden gültigen
    Tag `t` ab 1600: Ist die Frist verstrichen, liegt `t` mehr als 181 Tage nach `u` (nie vor dem 182. Tag); liegt `t` mehr
    als 184 Tage danach (ab dem 185. Tag), ist sie verstrichen. Hängt an `frist5` (sechs Monate, Fall `untergang = some u`).
    Lesart: ohne Verschiebung des Fristendes über freie Tage (Kopf). -/
theorem frist5_untergang_laenge (u letzter zuerst : Datum) (m : Nat) (t : Datum) (he : u.gueltig = true) (he2 : 1600 ≤ u.jahr)
    (ht : t.gueltig = true) (ht2 : 1600 ≤ t.jahr) :
    (frist5 ⟨some u, letzter, m, zuerst⟩ t = true → toTag u + 181 < toTag t) ∧
    (toTag u + 184 < toTag t → frist5 ⟨some u, letzter, m, zuerst⟩ t = true) := by
  have h := monateSeit_laenge u t 6 he he2 ht ht2
  obtain ⟨-, -, a, b, -⟩ := schranken_3_6_12
  rw [a, b] at h
  exact h

/-- **Satz (§ 7, ein Jahr Gefahr):** Für jedes Ende der Lebensgefahr `g.ende` ab 1600 und jeden gültigen Tag `t` ab 1600:
    Ist die Frist verstrichen, liegt `t` mehr als 365 Tage nach dem Ende (nie vor dem 366. Tag); liegt `t` mehr als 366 Tage
    danach (ab dem 367. Tag), ist sie verstrichen. Hängt an der Definition `frist7` (zwölf Monate). Lesart: ohne Verschiebung des
    Fristendes über freie Tage (Kopf). -/
theorem frist7_laenge (g : Gefahr) (t : Datum) (he : g.ende.gueltig = true) (he2 : 1600 ≤ g.ende.jahr)
    (ht : t.gueltig = true) (ht2 : 1600 ≤ t.jahr) :
    (frist7 g t = true → toTag g.ende + 365 < toTag t) ∧
    (toTag g.ende + 366 < toTag t → frist7 g t = true) := by
  have h := monateSeit_laenge g.ende t 12 he he2 ht ht2
  obtain ⟨-, -, -, -, a, b⟩ := schranken_3_6_12
  rw [a, b] at h
  exact h

/-- **Satz (§ 4 Abs 2, ein Jahr ab dem Vermisstwerden):** Für jeden Vermisstentag `k.vermisstAm` ab 1600 und jeden gültigen
    Tag `t` ab 1600: Ist die Frist verstrichen, liegt `t` mehr als 365 Tage nach dem Vermisstwerden (nie vor dem 366. Tag);
    liegt `t` mehr als 366 Tage danach (ab dem 367. Tag), ist sie verstrichen. Hängt an der Definition `frist4Abs2` (zwölf
    Monate). Lesart: ohne Verschiebung des Fristendes über freie Tage (Kopf). -/
theorem frist4Abs2_laenge (k : Krieg) (t : Datum) (he : k.vermisstAm.gueltig = true) (he2 : 1600 ≤ k.vermisstAm.jahr)
    (ht : t.gueltig = true) (ht2 : 1600 ≤ t.jahr) :
    (frist4Abs2 k t = true → toTag k.vermisstAm + 365 < toTag t) ∧
    (toTag k.vermisstAm + 366 < toTag t → frist4Abs2 k t = true) := by
  have h := monateSeit_laenge k.vermisstAm t 12 he he2 ht ht2
  obtain ⟨-, -, -, -, a, b⟩ := schranken_3_6_12
  rw [a, b] at h
  exact h

/-- Beispiele zu den vier Sätzen (Lesart ohne Verschiebung): Luft, letztes Lebenszeichen 5. 4. 2026, drei Monate: am 5. 7. 2026
    (91 Tage) nicht, am 6. 7. 2026 (92) verstrichen; Gefahr, Ende 5. 4. 2026: am 5. 4. 2027 (365 Tage) nicht, am 6. 4. 2027
    (366) verstrichen. -/
example :
    frist6 ⟨none, ⟨2026, 4, 5⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 5⟩ = false ∧ frist6 ⟨none, ⟨2026, 4, 5⟩, ⟨2026, 4, 5⟩⟩ ⟨2026, 7, 6⟩ = true ∧
    frist7 ⟨⟨2026, 3, 1⟩, ⟨2026, 4, 5⟩⟩ ⟨2027, 4, 5⟩ = false ∧ frist7 ⟨⟨2026, 3, 1⟩, ⟨2026, 4, 5⟩⟩ ⟨2027, 4, 6⟩ = true ∧
    frist5 ⟨some ⟨2026, 4, 5⟩, ⟨2026, 4, 1⟩, 12, ⟨2026, 4, 2⟩⟩ ⟨2026, 10, 5⟩ = false ∧
    frist5 ⟨some ⟨2026, 4, 5⟩, ⟨2026, 4, 1⟩, 12, ⟨2026, 4, 2⟩⟩ ⟨2026, 10, 6⟩ = true ∧
    frist4Abs2 ⟨some 2026, ⟨2026, 4, 5⟩⟩ ⟨2027, 4, 5⟩ = false ∧ frist4Abs2 ⟨some 2026, ⟨2026, 4, 5⟩⟩ ⟨2027, 4, 6⟩ = true := by
  decide

/-- **Beispiel zur Verschiebung über einen freien Tag (Lesart offen):** Ereignis 15. 5. 2026 (Luft, § 6): Das rechnerische Ende der
    drei Monate ist Samstag, der 15. 8. 2026, zugleich Feiertag (Mariä Himmelfahrt); die Frist ist ohne Verschiebung am 16. 8.
    verstrichen (Tag 93 nach dem Ereignis, die obere Schranke des Satzes). Verschöbe man das Ende nach Art 5 EuFrÜb
    (`Regel.art5.ende`, `Grundlagen/Fristende.lean`), endete die Frist am Montag, dem 17. 8. 2026, und wäre erst ab dem
    18. 8. verstrichen: Die untere Schranke („nie vor dem 90. Tag“) hält weiter, die obere („sicher ab dem 93. Tag“) nicht mehr.
    Ob Art 5 EuFrÜb auf eine Wartefrist, nach deren Ablauf etwas zulässig wird, überhaupt passt, ist offen. -/
theorem monateSeit_laenge_mit_verschiebung :
    plusMonate ⟨2026, 5, 15⟩ 3 = ⟨2026, 8, 15⟩ ∧
    toTag ⟨2026, 8, 16⟩ = toTag ⟨2026, 5, 15⟩ + 93 ∧
    monateSeit ⟨2026, 5, 15⟩ 3 ⟨2026, 8, 15⟩ = false ∧ monateSeit ⟨2026, 5, 15⟩ 3 ⟨2026, 8, 16⟩ = true ∧
    Fristende.Regel.art5.ende (Fristende.argKalender .offen) (toTag ⟨2026, 8, 15⟩) = .am (toTag ⟨2026, 8, 17⟩) := by
  decide

/-! ## § 5 Abs 2: Vorlauf -/

/-- **Satz (§ 5 Abs 2, kürzerer Vorlauf):** Ist der Untergang nicht feststellbar, rechnet das Gericht mit einem Vorlauf von
    `m` Monaten (drei bis zwölf) vor den sechs Monaten. Für jeden letzten intakten Tag ab 1600, jeden Vorlauf
    `m ≤ m'` im zulässigen Rahmen und jeden gültigen Tag: Ist die Frist mit dem Vorlauf `m'` verstrichen, so auch mit `m`.
    Ein vom Gericht verkürzter Vorlauf lässt die Frist also nie später enden als ein längerer, insbesondere nie
    später als der volle Vorlauf von zwölf Monaten (`frist5_kuerzerer_vorlauf_als_zwoelf`). -/
theorem frist5_kuerzerer_vorlauf (letzter zuerst : Datum) (m m' : Nat) (t : Datum)
    (hl : letzter.gueltig = true) (hl2 : 1600 ≤ letzter.jahr) (ht : t.gueltig = true)
    (hm : vorlaufZulaessig m = true) (hm' : vorlaufZulaessig m' = true) (h : m ≤ m')
    (hf : frist5 ⟨none, letzter, m', zuerst⟩ t = true) : frist5 ⟨none, letzter, m, zuerst⟩ t = true := by
  have e1 : vorlauf m = m := by simp [vorlauf, hm]
  have e2 : vorlauf m' = m' := by simp [vorlauf, hm']
  simp only [frist5, e1, e2, monateSeit] at hf ⊢
  have hk1 := (plusMonate_klemmt letzter m hl).1
  have hk2 := (plusMonate_klemmt letzter m' hl).1
  have h1 : 1600 ≤ (plusMonate letzter m).jahr := by simp only [plusMonate]; omega
  have h2 : 1600 ≤ (plusMonate letzter m').jahr := by simp only [plusMonate]; omega
  have hle : le (plusMonate letzter m) (plusMonate letzter m') = true :=
    le_of_toTag_le _ _ hk1 hk2 h2 (plusMonate_mono_monate letzter m m' hl hl2 h)
  have hmono := plusMonate_mono _ _ 6 hk1 hk2 h1 hle
  have hk3 := (plusMonate_klemmt (plusMonate letzter m) 6 hk1).1
  have hk4 := (plusMonate_klemmt (plusMonate letzter m') 6 hk2).1
  have hj4 : 1600 ≤ (plusMonate (plusMonate letzter m') 6).jahr := by simp only [plusMonate]; omega
  have hj3 : 1600 ≤ (plusMonate (plusMonate letzter m) 6).jahr := by simp only [plusMonate]; omega
  have ht2 : 1600 ≤ t.jahr := by
    have := jahr_le_of_lt hf
    omega
  have hlt := toTag_lt _ _ hk4 ht hj4 hf
  exact lt_of_toTag_lt _ _ hk3 ht ht2 (by omega)

/-- **Folgerung:** Jeder zulässige Vorlauf ergibt eine Frist, die nicht später endet als die mit dem gesetzlichen Jahr
    (zwölf Monate). -/
theorem frist5_kuerzerer_vorlauf_als_zwoelf (letzter zuerst : Datum) (m : Nat) (t : Datum)
    (hl : letzter.gueltig = true) (hl2 : 1600 ≤ letzter.jahr) (ht : t.gueltig = true)
    (hm : vorlaufZulaessig m = true)
    (hf : frist5 ⟨none, letzter, 12, zuerst⟩ t = true) : frist5 ⟨none, letzter, m, zuerst⟩ t = true :=
  frist5_kuerzerer_vorlauf letzter zuerst m 12 t hl hl2 ht hm (by decide)
    (by simp only [vorlaufZulaessig, decide_eq_true_eq] at hm; omega) hf

/-- Beispiel (letzter intakter Tag 10. 1. 2025): Mit dem vollen Vorlauf von zwölf Monaten ist die Frist am 11. 7. 2026
    abgelaufen, mit dem auf drei Monate verkürzten schon dort (und, siehe das Grundmodul, schon am 11. 10. 2025). -/
example :
    frist5 ⟨none, ⟨2025, 1, 10⟩, 12, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 3, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true :=
  ⟨by decide, frist5_kuerzerer_vorlauf_als_zwoelf _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)⟩

end AustrianLawLean.TEG.VerschollenheitAllaussagen
