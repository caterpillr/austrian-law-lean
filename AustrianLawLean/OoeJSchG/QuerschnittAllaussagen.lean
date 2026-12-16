import AustrianLawLean.OoeJSchG.Querschnitt

/-!
# Oö. Jugendschutzgesetz 2001: Allaussagen zu Ausgehzeit, Alkohol und Tabak

Ergänzt `OoeJSchG.Querschnitt`. Dort stehen Einzelwerte (`strenger_als_23_und_1`,
`privat_auch_verboten`) und ein Satz für ab 16 (`ab_16_keine_ausgehzeit`). Dieses Modul beweist
für **jedes** Alter und **jede** Uhrzeit, was das Modell aus `OoeJSchG.Querschnitt` ergibt:

* die genaue Menge der erlaubten Minuten je Altersstufe (`erlaubteZeit_unter14_gdw`,
  `erlaubteZeit_14_bis_15_gdw`), damit beide Seiten jeder Grenze (22:00/22:01, 0:00/0:01, 13/14
  Jahre, 15/16 Jahre) für alle Minuten des Tages gelten und nicht nur an Stichproben;
* Monotonie im Alter: Wer jünger ist und zu einer Zeit allein bleiben darf, darf es auch älter
  (`erlaubteZeit_mono`, `aufenthaltErlaubt_mono`); Verbote werden mit dem Alter nur weniger
  (`stoffVerboten_anti`, `abgabeVerboten_anti`);
* die genauen Altersgrenzen der Verbote (`stoffVerboten_gdw`, `abgabeVerboten_gdw`);
* die Berufsausnahme (§ 8 Abs 3) macht Verbote nie strenger (`mitBeruf_hoechstens`);
* die Begleitung durch einen Erziehungsberechtigten hebt die Zeitgrenze im Modell auf (wirksam nur unter 16)
  (`begleitet_erziehungsberechtigt_erlaubt`; eine **Lesart**, siehe unten).

Quelle der Wortlaute: Kopf von `OoeJSchG.Querschnitt` (RIS, § 5 `LOO40019668`, § 8 `LOO40024476`);
dieses Modul zitiert keinen neuen Wortlaut.

## Befunde

* **Im Modell genau 17 Stunden und eine Minute am Tag für unter 14 (`erlaubteZeit_unter14_gdw`):** Für
  unter 14 ist die Menge der Minuten, in denen der Aufenthalt allein erlaubt ist, genau
  5:00 bis 22:00 einschließlich beider Grenzen, im Modell also 1021 Minuten von 1440
  (`erlaubteMinuten_unter14`). Der Wortlaut „von 5.00 bis 22.00 Uhr“ lässt offen, ob 22:00
  noch zählt (Modellentscheidung, `Grundlagen.Uhrzeit`).
* **14 bis 15: der Tag minus 4:59 Stunden (`erlaubteZeit_14_bis_15_gdw`):** Erlaubt ist
  0:00 sowie 5:00 und später, verboten sind 0:01 bis 4:59. Das sind im Modell 1141 erlaubte
  Minuten (`erlaubteMinuten_14_bis_15`), weil „bis 24.00 Uhr“ im Modell die Minute 0:00 des
  Folgetags einschließt (Modellentscheidung, siehe Kopf von `OoeJSchG.Querschnitt`).
* **Monotonie:** Es gibt kein Alter, ab dem etwas verboten wird, was jünger erlaubt war
  (`erlaubteZeit_mono`, `stoffVerboten_anti`). Beides ist im Modell für alle Altersangaben
  bewiesen; das Gesetz sagt es nicht ausdrücklich, es folgt aus den Stufen des Wortlauts.

## Nicht modelliert

* Berufsausnahme (§ 8 Abs 3) beim Abgabeverbot (§ 8 Abs 2) und der Wortlaut von Abs 2 für sonstige
  Rauschmittel (`abgabeVerboten` gibt dort `false` als „nicht erfasst“).
* Alles, was `OoeJSchG.Querschnitt` nicht modelliert (Abs 1a Einverständnis, Wohl des
  Jugendlichen, Lokalverbote, Verordnungen nach Abs 3, Strafen).
* **Lesart zur Begleitung (§ 5 Abs 1 Z 2):** Das Modell kennt die einschränkende Bedingung „sofern
  dies mit den Zielen gemäß § 1 Abs. 1 Z 1 vereinbar ist und das Wohl des Jugendlichen nicht
  gefährdet ist“ nicht (sie ist ein unbestimmter Rechtsbegriff, hier nicht modelliert); der Satz
  `begleitet_erziehungsberechtigt_erlaubt` gilt daher nur unter dieser Annahme und ist keine Aussage über das
  Gesetz selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 8 Oö. JSchG 2001 (Allaussagen) | `erlaubteZeit_unter14_gdw`, `erlaubteZeit_mono`, `stoffVerboten_gdw`, `mitBeruf_hoechstens`

namespace AustrianLawLean.OoeJSchG

open Grundlagen

/-! ## Ausgehzeit: genaue Menge der erlaubten Minuten -/

/-- § 5 Abs 1 Z 1 lit a: Für unter 14 ist die Zeit genau dann erlaubt, wenn sie zwischen 5:00 und
    22:00 liegt (beide Grenzen eingeschlossen), für **jede** Uhrzeit. -/
theorem erlaubteZeit_unter14_gdw (alter : Nat) (h : alter < 14) (t : Uhrzeit) :
    erlaubteZeit alter t = true ↔ 300 ≤ t.minute ∧ t.minute ≤ 1320 := by
  unfold erlaubteZeit
  simp only [h, ite_true]
  unfold Uhrzeit.zwischen
  simp [Uhrzeit.um]
  exact ⟨fun ⟨a, b⟩ => ⟨of_decide_eq_true a, of_decide_eq_true b⟩,
    fun ⟨a, b⟩ => ⟨decide_eq_true a, decide_eq_true b⟩⟩

/-- § 5 Abs 1 Z 1 lit b: Für 14 und 15 ist die Zeit genau dann erlaubt, wenn sie ab 5:00 liegt oder
    genau 0:00 ist, für **jede** Uhrzeit. -/
theorem erlaubteZeit_14_bis_15_gdw (alter : Nat) (h1 : 14 ≤ alter) (h2 : alter < 16) (t : Uhrzeit) :
    erlaubteZeit alter t = true ↔ 300 ≤ t.minute ∨ t.minute = 0 := by
  have h3 : ¬ alter < 14 := by omega
  unfold erlaubteZeit
  simp only [h3, h2, ite_true, ite_false]
  unfold Uhrzeit.zwischen
  simp [Uhrzeit.um]
  exact ⟨fun h => h.imp of_decide_eq_true id, fun h => h.imp decide_eq_true id⟩

/-- Ab 16 ist jede Uhrzeit erlaubt (Lesart ohne Verordnung; hier für jede Uhrzeit). -/
theorem erlaubteZeit_ab16 (alter : Nat) (h : 16 ≤ alter) (t : Uhrzeit) :
    erlaubteZeit alter t = true := by
  have h1 : ¬ alter < 14 := by omega
  have h2 : ¬ alter < 16 := by omega
  simp [erlaubteZeit, h1, h2]

/-- Gesamtform von `erlaubteZeit` für jedes Alter und jede Uhrzeit (Hilfssatz). -/
theorem erlaubteZeit_gdw (alter : Nat) (t : Uhrzeit) :
    erlaubteZeit alter t = true ↔
      (alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1320) ∨
      (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute = 0)) ∨ 16 ≤ alter := by
  by_cases h1 : alter < 14
  · rw [erlaubteZeit_unter14_gdw alter h1]; omega
  · by_cases h2 : alter < 16
    · rw [erlaubteZeit_14_bis_15_gdw alter (by omega) h2]; omega
    · exact ⟨fun _ => Or.inr (Or.inr (by omega)), fun _ => erlaubteZeit_ab16 alter (by omega) t⟩

/-- Die Minuten des Tages, in denen `erlaubteZeit` für 13 Jahre `true` ist: 1021 von 1440 (Zählung
    über `erlaubteZeit` selbst; `decide +kernel` über 1440 Fälle). -/
theorem erlaubteMinuten_unter14 :
    ((List.range 1440).filter (fun m =>
      if h : m < 1440 then erlaubteZeit 13 ⟨m, by omega⟩ else false)).length = 1021 := by
  decide +kernel

/-- Dasselbe für 15 Jahre: 1141 von 1440. -/
theorem erlaubteMinuten_14_bis_15 :
    ((List.range 1440).filter (fun m =>
      if h : m < 1440 then erlaubteZeit 15 ⟨m, by omega⟩ else false)).length = 1141 := by
  decide +kernel

/-- Beispiel zu den Altersgrenzen der Ausgehzeit: 13 Jahre um 23:00 nicht, 14 Jahre ja; 15 Jahre um
    0:30 nicht, 16 Jahre ja. -/
example :
    erlaubteZeit 13 (Uhrzeit.um 23 0) = false ∧ erlaubteZeit 14 (Uhrzeit.um 23 0) = true ∧
    erlaubteZeit 15 (Uhrzeit.um 0 30) = false ∧ erlaubteZeit 16 (Uhrzeit.um 0 30) = true := by
  decide

/-- Beispiel zu `erlaubteZeit_unter14_gdw`: 12 Jahre, 22:00 erlaubt, 22:01 nicht (Grenze beidseitig). -/
example :
    erlaubteZeit 12 (Uhrzeit.um 22 0) = true ∧ erlaubteZeit 12 (Uhrzeit.um 22 1) = false ∧
    erlaubteZeit 12 (Uhrzeit.um 5 0) = true ∧ erlaubteZeit 12 (Uhrzeit.um 4 59) = false := by
  decide

/-- Beispiel zu `erlaubteZeit_14_bis_15_gdw`: 15 Jahre, 0:00 erlaubt, 0:01 und 4:59 nicht, 5:00 wieder. -/
example :
    erlaubteZeit 15 (Uhrzeit.um 0 0) = true ∧ erlaubteZeit 15 (Uhrzeit.um 0 1) = false ∧
    erlaubteZeit 15 (Uhrzeit.um 4 59) = false ∧ erlaubteZeit 15 (Uhrzeit.um 5 0) = true := by
  decide

/-! ## Ausgehzeit: Monotonie im Alter -/

/-- Wer jünger zu einer Zeit allein bleiben darf, darf es auch mit höherem Alter (für alle Alter und
    alle Uhrzeiten). -/
theorem erlaubteZeit_mono (a b : Nat) (hab : a ≤ b) (t : Uhrzeit)
    (h : erlaubteZeit a t = true) : erlaubteZeit b t = true := by
  rw [erlaubteZeit_gdw] at h ⊢
  omega

/-- Beispiel zu `erlaubteZeit_mono`: 13 Jahre um 22:00 erlaubt, also auch mit 14, 15 und 30. -/
example : erlaubteZeit 13 (Uhrzeit.um 22 0) = true ∧ erlaubteZeit 14 (Uhrzeit.um 22 0) = true ∧
    erlaubteZeit 15 (Uhrzeit.um 22 0) = true ∧ erlaubteZeit 30 (Uhrzeit.um 22 0) = true := by
  decide

/-- Der Aufenthalt (§ 5 Abs 1) ist bei gleichem Ort, gleicher Uhrzeit und gleicher Begleitung mit
    höherem Alter nie weniger erlaubt (für alle Alter). -/
theorem aufenthaltErlaubt_mono (a : Aufenthalt) (b : Nat) (hab : a.alter ≤ b)
    (h : aufenthaltErlaubt a = true) : aufenthaltErlaubt { a with alter := b } = true := by
  unfold aufenthaltErlaubt at *
  simp only [jung] at *
  by_cases hort : (a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung) = true
  · simp only [hort] at *
    by_cases hbe : a.behoerdlichBeschraenkt = true
    · by_cases hj : a.alter < 18
      · simp [hbe, hj] at h
      · have hb : ¬ b < 18 := by omega
        simp [hbe, hj, hb] at h ⊢
        rcases h with h | h
        · exact Or.inl (erlaubteZeit_mono _ _ hab _ h)
        · exact Or.inr h
    · simp only [Bool.not_eq_true] at hbe
      simp [hbe] at h ⊢
      rcases h with h | h
      · exact Or.inl (erlaubteZeit_mono _ _ hab _ h)
      · exact Or.inr h
  · simp_all

/-- Beispiel zu `aufenthaltErlaubt_mono`: Ein 13-Jähriger an einer Straße um 22:00 allein; mit 14
    gilt dasselbe. -/
example :
    aufenthaltErlaubt ⟨13, Ort.strasse, Uhrzeit.um 22 0, none, false, false⟩ = true ∧
    aufenthaltErlaubt ⟨14, Ort.strasse, Uhrzeit.um 22 0, none, false, false⟩ = true := by
  decide

/-! ## Alkohol und Tabak: genaue Altersgrenzen und Monotonie -/

/-- § 8 Abs 1 und 1a: Das Verbot für einen Stoff (ohne Berufsausnahme) gilt genau so: Bier und Wein
    unter 16, Spirituosen und Nikotin unter 18, alkoholfreies nie, sonstige Rauschmittel unter 18,
    soweit nicht medizinisch. Für jedes Alter. Die Zeile zu Rauschmitteln ist eine Modellentscheidung:
    § 8 Abs 4 verbietet die „missbräuchliche Verwendung“, das Modell unterscheidet dort weder Handlung
    noch Ort. -/
theorem stoffVerboten_gdw (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (med : Bool) :
    stoffVerboten alter s h o med = true ↔
      (match s with
        | .alkoholfrei => False
        | .bierWein => alter < 16
        | .spirituose | .nikotin => alter < 18
        | .rauschmittel => alter < 18 ∧ med = false) := by
  cases s <;> simp [stoffVerboten, jung]
  · omega

/-- § 8 Abs 2: Das Abgabeverbot folgt denselben Altersgrenzen (für jedes Alter); sonstige
    Rauschmittel sind im Modell nicht erfasst (`false`). -/
theorem abgabeVerboten_gdw (alter : Nat) (s : Stoff) (o : Ort) :
    abgabeVerboten alter s o = true ↔
      (match s with
        | .alkoholfrei => False
        | .bierWein => alter < 16
        | .spirituose | .nikotin => alter < 18
        | .rauschmittel => False) := by
  cases s <;> simp [abgabeVerboten, jung]
  · omega

/-- Ein Verbot gilt mit höherem Alter nie neu: Gilt es für das höhere Alter, galt es auch für das
    niedrigere (für alle Alter, Stoffe, Handlungen). -/
theorem stoffVerboten_anti (a b : Nat) (hab : a ≤ b) (s : Stoff) (h : Handlung) (o : Ort) (med : Bool)
    (hb : stoffVerboten b s h o med = true) : stoffVerboten a s h o med = true := by
  rw [stoffVerboten_gdw] at hb ⊢
  cases s
  · exact hb
  · simp only at hb ⊢; omega
  · simp only at hb ⊢; omega
  · simp only at hb ⊢; omega
  · simp only at hb ⊢; exact ⟨by omega, hb.2⟩

/-- Dasselbe für das Abgabeverbot (§ 8 Abs 2). -/
theorem abgabeVerboten_anti (a b : Nat) (hab : a ≤ b) (s : Stoff) (o : Ort)
    (hb : abgabeVerboten b s o = true) : abgabeVerboten a s o = true := by
  rw [abgabeVerboten_gdw] at hb ⊢
  cases s <;> simp at hb ⊢ <;> omega

/-- Beispiele zu den Altersgrenzen, beidseitig: Bier mit 15 verboten, mit 16 nicht; Schnaps und
    Nikotin mit 17 verboten, mit 18 nicht. -/
example :
    stoffVerboten 15 .bierWein .konsumieren Ort.strasse false = true ∧
    stoffVerboten 16 .bierWein .konsumieren Ort.strasse false = false ∧
    stoffVerboten 17 .spirituose .besitzen Ort.privat false = true ∧
    stoffVerboten 18 .spirituose .besitzen Ort.privat false = false ∧
    stoffVerboten 17 .nikotin .erwerben Ort.strasse false = true ∧
    stoffVerboten 18 .nikotin .erwerben Ort.strasse false = false := by
  decide

/-- Beispiel zum Abgabeverbot: an 15-Jährige kein Bier, an 16-Jährige schon, an 17-Jährige kein Schnaps. -/
example :
    abgabeVerboten 15 .bierWein Ort.strasse = true ∧ abgabeVerboten 16 .bierWein Ort.strasse = false ∧
    abgabeVerboten 17 .spirituose Ort.strasse = true ∧ abgabeVerboten 18 .spirituose Ort.strasse = false := by
  decide

/-! ## Berufsausnahme (§ 8 Abs 3) -/

/-- Die Berufsausnahme macht das Verbot nie strenger: Gilt es mit der Ausnahme, gilt es auch ohne sie
    (für alle Alter, Stoffe, Handlungen). -/
theorem mitBeruf_hoechstens (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (med beruf : Bool)
    (hv : stoffVerbotenMitBeruf alter s h o med beruf = true) : stoffVerboten alter s h o med = true := by
  cases s <;> simp_all [stoffVerbotenMitBeruf]

/-- Bei Erfüllung beruflicher Aufgaben ist Alkohol und Tabak nie verboten, bei sonstigen
    Rauschmitteln bleibt die Ausnahme ohne Wirkung (`stoffVerbotenMitBeruf` für jedes Alter). -/
theorem mitBeruf_gdw (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (med : Bool) :
    stoffVerbotenMitBeruf alter s h o med true =
      (match s with
        | .bierWein | .spirituose | .nikotin => false
        | _ => stoffVerboten alter s h o med) := by
  cases s <;> simp [stoffVerbotenMitBeruf]

/-- Beispiel: Ein 16-jähriger Lehrling darf Schnaps bei der Arbeit (Gastronomie) anfassen, privat nicht. -/
example :
    stoffVerbotenMitBeruf 16 .spirituose .besitzen Ort.strasse false true = false ∧
    stoffVerbotenMitBeruf 16 .spirituose .besitzen Ort.strasse false false = true := by
  decide

/-! ## Begleitung (§ 5 Abs 1 Z 2) -/

/-- **Lesart:** Im Modell genügt (für jedes Alter, wirksam aber nur unter 16, da ab 16 ohnehin nichts verboten ist) die Begleitung durch einen Erziehungsberechtigten für
    jede Uhrzeit, solange keine behördliche Beschränkung besteht. Die Bedingung der Vereinbarkeit
    mit den Zielen und des Kindeswohls ist nicht modelliert (siehe „Nicht modelliert“). -/
theorem begleitet_erziehungsberechtigt_erlaubt (a : Aufenthalt) (b : Begleitung) (hb : a.begleitung = some b)
    (heb : b.erziehungsberechtigt = true)
    (hbe : a.behoerdlichBeschraenkt = false) : aufenthaltErlaubt a = true := by
  unfold aufenthaltErlaubt
  simp [hb, istAufsichtsperson, heb, hbe]

/-- Beispiel: Ein 12-Jähriger mit Mutter um 2:00 Uhr nachts an einer Straße. -/
example :
    aufenthaltErlaubt ⟨12, Ort.strasse, Uhrzeit.um 2 0, some ⟨40, true, false, false⟩, false, false⟩ = true ∧
    aufenthaltErlaubt ⟨12, Ort.strasse, Uhrzeit.um 2 0, none, false, false⟩ = false := by
  decide

end AustrianLawLean.OoeJSchG
