import AustrianLawLean.Jugendschutz.Ausgehzeiten

/-!
# Ausgehzeiten der neun Jugendschutzgesetze: Ordnung und Monotonie auch bei ‚Grenzminute verboten‘

Dieses Modul zitiert keinen Gesetzestext. Es ergänzt `Jugendschutz/Ausgehzeiten.lean`; die Fassung und die
Dokumentnummern stehen in den Modulen der Länder (`WrJSchG.Ausgehzeiten`, `BgldJSchG.Querschnitt`,
`KJSG.Querschnitt`, `NOeJG.Querschnitt`, `OoeJSchG.Querschnitt`, `SJG.Querschnitt`, `StJG.Querschnitt`,
`TJG.Querschnitt`, `VbgKJG.Querschnitt`).

## Was fehlte

Der Kopf von `Jugendschutz/Ausgehzeiten.lean` sagt: Wird die Grenzminute (23:00, 1:00, 5:00 usw.) in allen
Ländern gleich als verboten gelesen, sei zu erwarten, dass Ordnung und Monotonie bleiben, „nicht bewiesen“. Das
Modul holt den Beweis nach. Es führt die Lesart `erlaubteZeitStreng` ein: die `erlaubteZeit` des Landes, aber
ohne die Minuten, an denen der erlaubte Zeitraum beginnt oder endet (`istGrenzminute`).

## Befunde (Lesart: Grenzminute in allen neun Ländern verboten; ohne Begleitung, Heimweg und Ausnahmen)

* **Der Unterschied zur einheitlichen Lesart liegt genau an den Grenzminuten (`streng_gdw`):** Eine Uhrzeit ist in
  der strengen Lesart genau dann erlaubt, wenn sie in der Lesart ‚Grenzminute erlaubt‘ erlaubt ist und keine
  Grenzminute des Alters und des Landes ist. Die strenge Lesart erlaubt nie mehr (`streng_erlaubt`).
* **Ältere sind auch hier nie strenger gestellt (`erlaubteZeitStreng_monoton`):** In jedem der neun Länder und für
  jede Uhrzeit: Ist sie für ein Alter in der strengen Lesart erlaubt, dann für jedes höhere Alter auch. Die
  Grenzminute des jüngeren Alters kann beim älteren im Inneren des Zeitraums liegen (23:00 Uhr: mit 13 Jahren
  Grenzminute, mit 14 Jahren erlaubt: `streng_grenze_wandert`); das bricht die Monotonie nicht.
* **Die Gruppen bleiben (`streng_standard_gleich`, `streng_ooe_strenger_als_standard`,
  `streng_salzburg_strenger_als_standard`, `streng_ooe_salzburg_unvergleichbar`, `streng_laender_gleich_gdw`):** Auch in der strengen Lesart haben die
  sieben Länder der Standardgruppe dieselbe erlaubte Zeit, Oberösterreich und Salzburg sind strenger als sie und nicht gegeneinander ordenbar, und zwei
  Länder stimmen in jedem Alter und zu jeder Uhrzeit genau dann überein, wenn beide zur Standardgruppe gehören
  oder dasselbe Land sind.

**Lesart (Modellentscheidung, nicht Gesetzesinhalt):** Als Grenzminuten gelten die Zahlen, die `erlaubteZeit_minuten`
als Ränder nennt: Standard unter 14 Jahren 5:00 und 23:00, 14 und 15 Jahre 5:00 und 1:00, Oberösterreich unter
14 Jahren 5:00 und 22:00, 14 und 15 Jahre 5:00 und 0:00, Salzburg unter 12 Jahren 5:00 und 21:00, 12 und 13 Jahre
5:00 und 23:00, 14 und 15 Jahre 5:00 und 1:00; ab 16 Jahren gibt es keine. Welche Lesart je Land dem Wortlaut näher
liegt, ist eine Wortlautfrage ohne eigenen Rechtssatz (siehe Kopf von `Jugendschutz/Ausgehzeiten.lean`). Die dort
beschriebene dritte Lesart (länderweise nach der Fassung, fünf Länder „erlaubt“, vier „verboten“) wird hier nicht
verallgemeinert; `streng_beispiel_gemischte_lesart` zeigt nur an einem Beispiel, dass die Standardgruppe dann
an der Grenzminute zerfällt, wenn ein Land „erlaubt“ und ein anderes „verboten“ liest.

## Nicht modelliert

* Die gemischte Lesart nach der Fassung der einzelnen Länder als eigene Funktion samt Ordnungssätzen.
* Begleitung, Heimweg, berufliche Tätigkeit, behördliche Beschränkungen (wie in `Jugendschutz/Ausgehzeiten.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Lesart ‚Grenzminute verboten‘ der Ausgehzeiten: Monotonie im Alter und Ordnung der neun Länder bleiben | `erlaubteZeitStreng_monoton`, `streng_ooe_salzburg_unvergleichbar`, `streng_laender_gleich_gdw`

namespace AustrianLawLean.Jugendschutz

open Grundlagen

/-- Die Grenzminuten (Minuten seit Mitternacht), an denen der erlaubte Zeitraum eines Landes für ein Alter beginnt
    oder endet, wie sie `erlaubteZeit_minuten` nennt (Lesart, siehe Kopf). Ab 16 Jahren gibt es keinen Zeitraum und
    keine Grenzminute. -/
def istGrenzminute (land : Bundesland) (alter m : Nat) : Bool :=
  match land with
  | .oberoesterreich =>
      if alter < 14 then m == 300 || m == 1320
      else if alter < 16 then m == 300 || m == 0
      else false
  | .salzburg =>
      if alter < 12 then m == 300 || m == 1260
      else if alter < 14 then m == 300 || m == 1380
      else if alter < 16 then m == 300 || m == 60
      else false
  | _ =>
      if alter < 14 then m == 300 || m == 1380
      else if alter < 16 then m == 300 || m == 60
      else false

/-- Lesart ‚Grenzminute verboten‘ (Lesart, nicht Gesetzesinhalt): die `erlaubteZeit` des Landes ohne die Minuten,
    an denen der Zeitraum beginnt oder endet. -/
def erlaubteZeitStreng (land : Bundesland) (alter : Nat) (t : Uhrzeit) : Bool :=
  erlaubteZeit land alter t && !istGrenzminute land alter t.minute

/-- Ausgewiesen (Entfaltung der Definitionen): Die strenge Lesart genau dann, wenn die einheitliche Lesart erlaubt
    und die Minute keine Grenzminute ist. -/
theorem streng_gdw (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeitStreng land alter t = true ↔
      erlaubteZeit land alter t = true ∧ istGrenzminute land alter t.minute = false := by
  simp [erlaubteZeitStreng]

/-- Die strenge Lesart erlaubt nie mehr als die einheitliche Lesart ‚Grenzminute erlaubt‘. -/
theorem streng_erlaubt (land : Bundesland) (alter : Nat) (t : Uhrzeit)
    (h : erlaubteZeitStreng land alter t = true) : erlaubteZeit land alter t = true :=
  ((streng_gdw land alter t).1 h).1

/-- Ausgewiesen (Entfaltung): die strenge Lesart als Rechnung mit Minuten, mit echten Ungleichungen an den Rändern. -/
theorem erlaubteZeitStreng_minuten (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeitStreng land alter t = true ↔
      (istStandard land = true ∧
        ((alter < 14 ∧ 300 < t.minute ∧ t.minute < 1380) ∨
         (14 ≤ alter ∧ alter < 16 ∧ (300 < t.minute ∨ t.minute < 60)) ∨ 16 ≤ alter)) ∨
      (land = .oberoesterreich ∧
        ((alter < 14 ∧ 300 < t.minute ∧ t.minute < 1320) ∨
         (14 ≤ alter ∧ alter < 16 ∧ 300 < t.minute) ∨ 16 ≤ alter)) ∨
      (land = .salzburg ∧
        ((alter < 12 ∧ 300 < t.minute ∧ t.minute < 1260) ∨
         (12 ≤ alter ∧ alter < 14 ∧ 300 < t.minute ∧ t.minute < 1380) ∨
         (14 ≤ alter ∧ alter < 16 ∧ (300 < t.minute ∨ t.minute < 60)) ∨ 16 ≤ alter)) := by
  rw [streng_gdw, erlaubteZeit_minuten]
  have := t.gueltig
  cases land <;> simp [istGrenzminute, istStandard] <;>
    (by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;>
      simp [h12, h14, h16] <;> omega)

/-- In jedem der neun Länder ist eine Uhrzeit, die für ein Alter in der Lesart ‚Grenzminute verboten‘ erlaubt ist,
    für jedes höhere Alter auch erlaubt. -/
theorem erlaubteZeitStreng_monoton (land : Bundesland) {a b : Nat} (t : Uhrzeit) (hab : a ≤ b)
    (h : erlaubteZeitStreng land a t = true) : erlaubteZeitStreng land b t = true := by
  rw [erlaubteZeitStreng_minuten] at *
  have := t.gueltig
  cases land <;> simp [istStandard] at * <;> omega

/-- In der Lesart ‚Grenzminute verboten‘ haben die sieben Länder der Standardgruppe für jedes Alter und jede
    Uhrzeit dieselbe erlaubte Zeit wie Wien. -/
theorem streng_standard_gleich (land : Bundesland) (h : istStandard land = true) (alter : Nat)
    (t : Uhrzeit) : erlaubteZeitStreng land alter t = erlaubteZeitStreng .wien alter t := by
  have e : istGrenzminute land alter t.minute = istGrenzminute .wien alter t.minute := by
    cases land <;> simp [istStandard] at h <;> rfl
  simp only [erlaubteZeitStreng, standard_gleich land h, e]

/-- Was in der strengen Lesart in Oberösterreich erlaubt ist, ist es auch in der Standardgruppe. -/
theorem streng_ooe_strenger_als_standard (land : Bundesland) (h : istStandard land = true)
    (alter : Nat) (t : Uhrzeit) (ho : erlaubteZeitStreng .oberoesterreich alter t = true) :
    erlaubteZeitStreng land alter t = true := by
  rw [streng_standard_gleich land h]
  rw [erlaubteZeitStreng_minuten] at *
  simp [istStandard] at *
  omega

/-- Was in der strengen Lesart in Salzburg erlaubt ist, ist es auch in der Standardgruppe. -/
theorem streng_salzburg_strenger_als_standard (land : Bundesland) (h : istStandard land = true)
    (alter : Nat) (t : Uhrzeit) (hs : erlaubteZeitStreng .salzburg alter t = true) :
    erlaubteZeitStreng land alter t = true := by
  rw [streng_standard_gleich land h]
  rw [erlaubteZeitStreng_minuten] at *
  simp [istStandard] at *
  omega

/-- Auch in der strengen Lesart sind Oberösterreich und Salzburg nicht ordenbar: 13 Jahre, 22:30 Uhr ist in Salzburg
    erlaubt, in Oberösterreich nicht; 11 Jahre, 21:30 Uhr in Oberösterreich erlaubt, in Salzburg nicht. -/
theorem streng_ooe_salzburg_unvergleichbar :
    (erlaubteZeitStreng .salzburg 13 (Uhrzeit.um 22 30) = true ∧
      erlaubteZeitStreng .oberoesterreich 13 (Uhrzeit.um 22 30) = false) ∧
    (erlaubteZeitStreng .oberoesterreich 11 (Uhrzeit.um 21 30) = true ∧
      erlaubteZeitStreng .salzburg 11 (Uhrzeit.um 21 30) = false) := by
  decide

/-- Zwei Länder haben in der strengen Lesart genau dann in jedem Alter und zu jeder Uhrzeit dieselbe erlaubte Zeit,
    wenn beide zur Standardgruppe gehören oder dasselbe Land sind. -/
theorem streng_laender_gleich_gdw (l1 l2 : Bundesland) :
    (∀ (alter : Nat) (t : Uhrzeit), erlaubteZeitStreng l1 alter t = erlaubteZeitStreng l2 alter t) ↔
      (istStandard l1 = true ∧ istStandard l2 = true) ∨ l1 = l2 := by
  constructor
  · intro h
    cases l1 <;> cases l2 <;>
      first
      | (simp [istStandard]; done)
      | (exfalso; first
          | exact absurd (h 13 (Uhrzeit.um 22 30)) (by decide)
          | exact absurd (h 11 (Uhrzeit.um 21 30)) (by decide)
          | exact absurd (h 15 (Uhrzeit.um 0 30)) (by decide))
  · rintro (⟨h1, h2⟩ | rfl) alter t
    · rw [streng_standard_gleich l1 h1, streng_standard_gleich l2 h2]
    · rfl

/-- Beispiel zu `erlaubteZeitStreng_monoton` und zum Wandern der Grenzminute: 23:00 Uhr ist für 13-Jährige in
    der Standardgruppe Grenzminute (verboten), für 14-Jährige liegt sie im Inneren des Zeitraums (erlaubt). -/
theorem streng_grenze_wandert (land : Bundesland) (h : istStandard land = true) :
    erlaubteZeitStreng land 13 (Uhrzeit.um 23 0) = false ∧
    erlaubteZeitStreng land 14 (Uhrzeit.um 23 0) = true ∧
    erlaubteZeitStreng land 13 (Uhrzeit.um 22 59) = true ∧
    erlaubteZeitStreng land 14 (Uhrzeit.um 1 0) = false ∧
    erlaubteZeitStreng land 14 (Uhrzeit.um 0 59) = true ∧
    erlaubteZeitStreng land 16 (Uhrzeit.um 1 0) = true := by
  simp only [streng_standard_gleich land h]
  decide

/-- Beispiel (Lesart gemischt, nur ein Wert): Liest Wien ‚Grenzminute erlaubt‘ (`erlaubteZeit`) und Tirol ‚Grenzminute
    verboten‘ (`erlaubteZeitStreng`), sind beide für ein 13-jähriges Kind um 23:00 Uhr verschieden: Die Standardgruppe zerfällt dann an
    der Grenzminute. Welches Land welche Lesart verdient, entscheidet dieses Modul nicht. -/
theorem streng_beispiel_gemischte_lesart :
    erlaubteZeit .wien 13 (Uhrzeit.um 23 0) = true ∧
    erlaubteZeitStreng .tirol 13 (Uhrzeit.um 23 0) = false := by
  decide

/-- Beispiel zu `streng_ooe_strenger_als_standard`: Eine 15-Jährige um 23:30 Uhr ist in Oberösterreich und
    Tirol erlaubt. -/
example : erlaubteZeitStreng .tirol 15 (Uhrzeit.um 23 30) = true :=
  streng_ooe_strenger_als_standard .tirol rfl 15 (Uhrzeit.um 23 30) (by decide)

/-- Beispiel zu `streng_salzburg_strenger_als_standard`: Ein 12-Jähriger um 22:00 Uhr ist in Salzburg und in Kärnten erlaubt. -/
example : erlaubteZeitStreng .kaernten 12 (Uhrzeit.um 22 0) = true :=
  streng_salzburg_strenger_als_standard .kaernten rfl 12 (Uhrzeit.um 22 0) (by decide)

/-- Beispiel zu `erlaubteZeitStreng_monoton`: Ein 13-Jähriger darf in Salzburg um 22:30 Uhr in der strengen Lesart
    draußen sein, ein 14-Jähriger dann auch. -/
example : erlaubteZeitStreng .salzburg 14 (Uhrzeit.um 22 30) = true :=
  erlaubteZeitStreng_monoton .salzburg (Uhrzeit.um 22 30) (by decide : 13 ≤ 14) (by decide)

/-- Beispiel zu `streng_gdw`: In Oberösterreich ist 22:00 Uhr für 13-Jährige erlaubt (einheitliche Lesart), in der
    strengen Lesart nicht (Grenzminute); 21:59 Uhr ist in beiden erlaubt. -/
example : erlaubteZeit .oberoesterreich 13 (Uhrzeit.um 22 0) = true ∧
    erlaubteZeitStreng .oberoesterreich 13 (Uhrzeit.um 22 0) = false ∧
    erlaubteZeitStreng .oberoesterreich 13 (Uhrzeit.um 21 59) = true := by
  decide

end AustrianLawLean.Jugendschutz
