import AustrianLawLean.Jugendschutz

/-!
# Ausgehzeiten der neun Jugendschutzgesetze: Ordnung der Länder und Monotonie im Alter

Fassung: wie die Module der einzelnen Länder (`WrJSchG.Ausgehzeiten`, `BgldJSchG.Querschnitt`,
`KJSG.Querschnitt`, `NOeJG.Querschnitt`, `OoeJSchG.Querschnitt`, `SJG.Querschnitt`,
`StJG.Querschnitt`, `TJG.Querschnitt`, `VbgKJG.Querschnitt`); die Gesetzeszitate und
Dokumentnummern stehen dort. Dieses Modul zitiert keinen Gesetzestext neu, es beweist Aussagen über
die dort modellierten Zeiträume (`erlaubteZeit` jedes Landes).

## Was fehlte

`Jugendschutz.lean` vergleicht die Länder nur an einzelnen Werten (ein 11-Jähriger um 21:30 Uhr,
ein 13-Jähriger um 22:30 Uhr, eine 15-Jährige um 0:30 Uhr) und beweist für Wien, dass die
Ausgehzeit bei höherem Alter nie strenger wird (`WrJSchG.erlaubteZeit_monoton`; für Oberösterreich
steht jetzt auch `OoeJSchG.erlaubteZeit_mono` im Modul `OoeJSchG.QuerschnittAllaussagen`). Für die
übrigen Länder fehlte diese Monotonie, und es fehlte die genaue Ordnung der neun Länder bei den
Ausgehzeiten (nicht nur ein Vergleich mit Wien).

## Befunde (alle für `erlaubteZeit` der neun Länder, ohne Begleitung, Heimweg und Ausnahmen)

* **Älter ist nie strenger (`erlaubteZeit_monoton`):** In jedem der neun Länder gilt für jede
  Uhrzeit: Ist eine Uhrzeit für ein Alter erlaubt, dann für jedes höhere Alter auch.
* **Sieben Länder haben dieselbe Ausgehzeit (`standard_gleich`, bei einheitlicher Lesart der Grenzminute, siehe unten):** Burgenland, Kärnten,
  Niederösterreich, Steiermark, Tirol, Vorarlberg und Wien stimmen für jedes Alter und jede Uhrzeit
  überein (unter 14 Jahren 5:00 bis 23:00 Uhr, 14 und 15 Jahre 5:00 bis 1:00 Uhr, ab 16 frei).
* **Oberösterreich und Salzburg sind strenger, aber nicht gegeneinander ordenbar:** Jede Uhrzeit,
  die in Oberösterreich (`ooe_strenger_als_standard`) oder in Salzburg
  (`salzburg_strenger_als_standard`) erlaubt ist, ist es auch in der Standardgruppe. Umgekehrt
  nicht (`ooe_echt_strenger`, `salzburg_echt_strenger`). Zwischen Oberösterreich und Salzburg gibt
  es keine Ordnung: Ein 13-Jähriger um 22:30 Uhr ist in Salzburg erlaubt, in Oberösterreich nicht;
  ein 11-Jähriger um 21:30 Uhr ist in Oberösterreich erlaubt, in Salzburg nicht
  (`ooe_salzburg_unvergleichbar`).
* **Drei Gruppen (`laender_gleich_gdw`):** Zwei Länder haben in jedem Alter und zu jeder
  Uhrzeit dieselbe erlaubte Zeit genau dann, wenn beide zur Standardgruppe gehören oder dasselbe
  Land sind; Oberösterreich und Salzburg weichen von allen anderen ab (und voneinander).

**Lesart der Grenzen (Modellentscheidung, nicht Gesetzesinhalt):** Das Modell lässt in allen neun
Ländern die Grenzen der erlaubten Zeit selbst dazugehören (`Uhrzeit.zwischen`): 23:00 Uhr und 5:00
Uhr sind für Unter-14-Jährige erlaubt, 23:01 Uhr nicht (`grenze_standard`). Die Gesetze formulieren
verschieden: Wien, Burgenland, Niederösterreich, Steiermark und Oberösterreich beschreiben die
erlaubte Zeit („von … Uhr bis … Uhr“; dort liegt „Grenzminute erlaubt“ nahe), Kärnten, Salzburg, Tirol
und Vorarlberg die verbotene Zeit (dort liegt „Grenzminute verboten“ näher). Die einheitliche Lesart
„Grenzminute erlaubt“ geht also in vier Ländern gegen den näherliegenden Wortlaut und dient der
Vergleichbarkeit (Wortlautfrage ohne eigenen Rechtssatz, nicht als Spannung geführt). Die Sätze dieses
Moduls gelten für diese einheitliche Lesart. Wird die Grenzminute in allen Ländern gleich als
verboten gelesen, ist zu erwarten, dass Ordnung und Monotonie bleiben (nicht bewiesen). Wird sie länderweise nach der Fassung
gelesen (erlaubt in den fünf, verboten in den vier Ländern), zerfällt die Standardgruppe an den
Grenzminuten (23:00, 1:00, 5:00) in zwei Gruppen, und `standard_gleich`, `laender_gleich_gdw` und
`ooe_strenger_als_standard` gelten dann nur für die übrigen Minuten; das beweist dieses Modul nicht; `Jugendschutz.AusgehzeitenGrenzminute` beweist für die länderweise Lesart den Zerfall der Standardgruppe (`fassung_standard_gleich_gdw`) und `ooe_strenger_als_standard_fassung`, nicht `laender_gleich_gdw`.

## Welche Sätze die Zahlen sichern

Die Zahlen der Länder (Uhrzeiten und Altersstufen) sichert allein `erlaubteZeit_minuten` (ausgewiesene
Entfaltung der Definitionen; bei jeder Änderung einer Zahl in einem Land bricht der Beweis). Die
Sätze `grenze_standard`, `grenze_14_15`, `grenze_ooe`, `grenze_salzburg`, `ooe_echt_strenger` und
`salzburg_echt_strenger` sind dazu für die Mutation redundant (Review `reviews/2026-12-17-pr1162-review.md`);
sie bleiben als Beispiele stehen, die den Wortlaut beidseitig der Grenze zeigen.

## Nicht modelliert

* Begleitung, Heimweg, berufliche Tätigkeit, behördliche Beschränkungen: sie stehen in den
  `aufenthaltErlaubt` der Länder, nicht in `erlaubteZeit`.
* Landesunterschiede bei Alkohol und Tabak (siehe `Jugendschutz.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ordnung der neun Länder bei den Ausgehzeiten, Monotonie im Alter für alle Länder | `erlaubteZeit_monoton`, `standard_gleich`, `ooe_salzburg_unvergleichbar`

namespace AustrianLawLean.Jugendschutz

open Grundlagen

/-- Die erlaubte Zeit eines Landes (ohne Begleitung und Ausnahmen): die `erlaubteZeit` des jeweiligen
    Landesmoduls. -/
def erlaubteZeit (land : Bundesland) (alter : Nat) (t : Uhrzeit) : Bool :=
  match land with
  | .burgenland        => BgldJSchG.erlaubteZeit alter t
  | .kaernten          => KJSG.erlaubteZeit alter t
  | .niederoesterreich => NOeJG.erlaubteZeit alter t
  | .oberoesterreich   => OoeJSchG.erlaubteZeit alter t
  | .salzburg          => SJG.erlaubteZeit alter t
  | .steiermark        => StJG.erlaubteZeit alter t
  | .tirol             => TJG.erlaubteZeit alter t
  | .vorarlberg        => VbgKJG.erlaubteZeit alter t
  | .wien              => WrJSchG.erlaubteZeit alter t

/-- Die Länder, deren Ausgehzeiten übereinstimmen (alle außer Oberösterreich und Salzburg). -/
def istStandard : Bundesland → Bool
  | .oberoesterreich | .salzburg => false
  | _ => true

/-- Hilfssatz (ausgewiesen, Entfaltung von `Uhrzeit.zwischen`): Der Zeitraum von `a` bis `b` in
    Minuten, mit und ohne Wechsel über Mitternacht. -/
theorem zwischen_gdw (a b t : Uhrzeit) :
    Uhrzeit.zwischen a b t = true ↔
      (a.minute ≤ b.minute ∧ a.minute ≤ t.minute ∧ t.minute ≤ b.minute) ∨
      (¬ a.minute ≤ b.minute ∧ (a.minute ≤ t.minute ∨ t.minute ≤ b.minute)) := by
  unfold Uhrzeit.zwischen
  by_cases h : a.minute ≤ b.minute <;> simp [h]

/-- Ausgewiesen (Entfaltung der Definitionen): Die Zeiträume aller neun Länder in Minuten seit
    Mitternacht. Standard: unter 14 Jahren 300 bis 1380, 14 und 15 Jahre ab 300 oder bis 60, ab 16
    frei; Oberösterreich: 300 bis 1320 bzw. ab 300 oder bis 0; Salzburg mit zusätzlicher Stufe unter 12
    Jahren (300 bis 1260). -/
theorem erlaubteZeit_minuten (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeit land alter t = true ↔
      (istStandard land = true ∧
        ((alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1380) ∨
         (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute ≤ 60)) ∨ 16 ≤ alter)) ∨
      (land = .oberoesterreich ∧
        ((alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1320) ∨
         (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute = 0)) ∨ 16 ≤ alter)) ∨
      (land = .salzburg ∧
        ((alter < 12 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1260) ∨
         (12 ≤ alter ∧ alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1380) ∨
         (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute ≤ 60)) ∨ 16 ≤ alter)) := by
  cases land <;>
    (simp only [erlaubteZeit, istStandard, BgldJSchG.erlaubteZeit, KJSG.erlaubteZeit,
      NOeJG.erlaubteZeit, OoeJSchG.erlaubteZeit, SJG.erlaubteZeit, StJG.erlaubteZeit,
      TJG.erlaubteZeit, VbgKJG.erlaubteZeit, WrJSchG.erlaubteZeit]
     by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;>
      simp [h12, h14, h16, zwischen_gdw, Uhrzeit.um] <;> omega)

/-- In jedem der neun Länder ist eine Uhrzeit, die für ein Alter erlaubt ist, für jedes höhere
    Alter auch erlaubt (für `erlaubteZeit`, ohne Begleitung und Ausnahmen). Für Wien allein stand
    das als `WrJSchG.erlaubteZeit_monoton`. -/
theorem erlaubteZeit_monoton (land : Bundesland) {a b : Nat} (t : Uhrzeit) (hab : a ≤ b)
    (h : erlaubteZeit land a t = true) : erlaubteZeit land b t = true := by
  rw [erlaubteZeit_minuten] at *
  have := t.gueltig
  cases land <;> simp [istStandard] at * <;> omega

/-- Burgenland, Kärnten, Niederösterreich, Steiermark, Tirol, Vorarlberg und Wien haben für jedes
    Alter und jede Uhrzeit dieselbe erlaubte Zeit wie Wien. -/
theorem standard_gleich (land : Bundesland) (h : istStandard land = true) (alter : Nat)
    (t : Uhrzeit) : erlaubteZeit land alter t = erlaubteZeit .wien alter t := by
  cases land <;> simp [istStandard] at h <;>
    simp only [erlaubteZeit, BgldJSchG.erlaubteZeit, KJSG.erlaubteZeit, NOeJG.erlaubteZeit,
      StJG.erlaubteZeit, TJG.erlaubteZeit, VbgKJG.erlaubteZeit, WrJSchG.erlaubteZeit]

/-- Was in Oberösterreich erlaubt ist, ist auch in der Standardgruppe erlaubt. -/
theorem ooe_strenger_als_standard (land : Bundesland) (h : istStandard land = true) (alter : Nat)
    (t : Uhrzeit) (ho : erlaubteZeit .oberoesterreich alter t = true) :
    erlaubteZeit land alter t = true := by
  rw [standard_gleich land h]
  rw [erlaubteZeit_minuten] at *
  simp [istStandard] at *
  omega

/-- Was in Salzburg erlaubt ist, ist auch in der Standardgruppe erlaubt. -/
theorem salzburg_strenger_als_standard (land : Bundesland) (h : istStandard land = true)
    (alter : Nat) (t : Uhrzeit) (hs : erlaubteZeit .salzburg alter t = true) :
    erlaubteZeit land alter t = true := by
  rw [standard_gleich land h]
  rw [erlaubteZeit_minuten] at *
  simp [istStandard] at *
  omega

/-- Gegenbeispiel (für die Mutation redundant zu `erlaubteZeit_minuten`). Die Umkehrung gilt nicht, und zwar für beide: Ein 13-Jähriger um 22:30 Uhr (Standard erlaubt,
    Oberösterreich nicht) und ein 11-Jähriger um 21:30 Uhr (Standard erlaubt, Salzburg nicht). -/
theorem ooe_echt_strenger :
    erlaubteZeit .wien 13 (Uhrzeit.um 22 30) = true ∧
    erlaubteZeit .oberoesterreich 13 (Uhrzeit.um 22 30) = false := by
  decide

/-- Gegenbeispiel (für die Mutation redundant zu `erlaubteZeit_minuten`). Siehe `ooe_echt_strenger`: Salzburg ist für Kinder unter 12 Jahren echt strenger. -/
theorem salzburg_echt_strenger :
    erlaubteZeit .wien 11 (Uhrzeit.um 21 30) = true ∧
    erlaubteZeit .salzburg 11 (Uhrzeit.um 21 30) = false := by
  decide

/-- Oberösterreich und Salzburg sind nicht ordenbar: Es gibt eine Uhrzeit, die in Salzburg erlaubt
    ist und in Oberösterreich nicht (13 Jahre, 22:30 Uhr), und eine, die in Oberösterreich erlaubt
    ist und in Salzburg nicht (11 Jahre, 21:30 Uhr: in Oberösterreich bis 22:00 Uhr erlaubt). -/
theorem ooe_salzburg_unvergleichbar :
    (erlaubteZeit .salzburg 13 (Uhrzeit.um 22 30) = true ∧
      erlaubteZeit .oberoesterreich 13 (Uhrzeit.um 22 30) = false) ∧
    (erlaubteZeit .oberoesterreich 11 (Uhrzeit.um 21 30) = true ∧
      erlaubteZeit .salzburg 11 (Uhrzeit.um 21 30) = false) := by
  decide

/-- Zwei Länder haben genau dann in jedem Alter und zu jeder Uhrzeit dieselbe erlaubte Zeit, wenn
    beide zur Standardgruppe gehören oder dasselbe Land sind. -/
theorem laender_gleich_gdw (l1 l2 : Bundesland) :
    (∀ (alter : Nat) (t : Uhrzeit), erlaubteZeit l1 alter t = erlaubteZeit l2 alter t) ↔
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
    · rw [standard_gleich l1 h1, standard_gleich l2 h2]
    · rfl

/-- Beispiel (Wortlaut beidseitig; für die Mutation redundant zu `erlaubteZeit_minuten`). Grenzminute (Lesart, siehe Kopf): Für Kinder unter 14 Jahren ist in der Standardgruppe 23:00 Uhr
    erlaubt, 23:01 Uhr nicht; 5:00 Uhr erlaubt, 4:59 Uhr nicht. -/
theorem grenze_standard (land : Bundesland) (h : istStandard land = true) :
    erlaubteZeit land 13 (Uhrzeit.um 23 0) = true ∧
    erlaubteZeit land 13 (Uhrzeit.um 23 1) = false ∧
    erlaubteZeit land 13 (Uhrzeit.um 5 0) = true ∧
    erlaubteZeit land 13 (Uhrzeit.um 4 59) = false := by
  simp only [standard_gleich land h]
  decide

/-- Beispiel zu `erlaubteZeit_monoton`: Ein 13-Jähriger darf in Salzburg um 22:30 Uhr allein
    draußen sein; ein 14-Jähriger dann auch (und ein 14-Jähriger sogar um 0:30 Uhr). -/
example : erlaubteZeit .salzburg 14 (Uhrzeit.um 22 30) = true :=
  erlaubteZeit_monoton .salzburg (Uhrzeit.um 22 30) (by decide : 13 ≤ 14) (by decide)

/-- Beispiel zu `ooe_strenger_als_standard`: Was für eine 15-Jährige in Oberösterreich um 23:30 Uhr
    erlaubt ist, ist es in Tirol auch. -/
example : erlaubteZeit .tirol 15 (Uhrzeit.um 23 30) = true :=
  ooe_strenger_als_standard .tirol rfl 15 (Uhrzeit.um 23 30) (by decide)

/-- Beispiel zu `salzburg_strenger_als_standard`: Ein 12-Jähriger um 22:00 Uhr ist in Salzburg und
    in Kärnten erlaubt. -/
example : erlaubteZeit .kaernten 12 (Uhrzeit.um 22 0) = true :=
  salzburg_strenger_als_standard .kaernten rfl 12 (Uhrzeit.um 22 0) (by decide)

/-- Beispiel (für die Mutation redundant zu `erlaubteZeit_minuten`). Beidseitige Grenzen (einheitliche Lesart): Standardgruppe 14 und 15 Jahre: 1:00 erlaubt, 1:01
    nicht, 5:00 erlaubt, 4:59 nicht; 13 gegen 14 Jahre um 0:30 Uhr; 15 gegen 16 Jahre um 3:00 Uhr. -/
theorem grenze_14_15 :
    erlaubteZeit .tirol 15 (Uhrzeit.um 1 0) = true ∧ erlaubteZeit .tirol 15 (Uhrzeit.um 1 1) = false ∧
    erlaubteZeit .tirol 15 (Uhrzeit.um 5 0) = true ∧ erlaubteZeit .tirol 15 (Uhrzeit.um 4 59) = false ∧
    erlaubteZeit .tirol 13 (Uhrzeit.um 0 30) = false ∧ erlaubteZeit .tirol 14 (Uhrzeit.um 0 30) = true ∧
    erlaubteZeit .tirol 15 (Uhrzeit.um 3 0) = false ∧ erlaubteZeit .tirol 16 (Uhrzeit.um 3 0) = true := by
  decide

/-- Beispiel (für die Mutation redundant zu `erlaubteZeit_minuten`). Beidseitige Grenzen Oberösterreich: unter 14 Jahren 22:00 erlaubt, 22:01 nicht; 14 und 15 Jahre
    0:00 erlaubt, 0:01 nicht. -/
theorem grenze_ooe :
    erlaubteZeit .oberoesterreich 13 (Uhrzeit.um 22 0) = true ∧
    erlaubteZeit .oberoesterreich 13 (Uhrzeit.um 22 1) = false ∧
    erlaubteZeit .oberoesterreich 15 (Uhrzeit.um 0 0) = true ∧
    erlaubteZeit .oberoesterreich 15 (Uhrzeit.um 0 1) = false := by
  decide

/-- Beispiel (für die Mutation redundant zu `erlaubteZeit_minuten`). Beidseitige Grenzen Salzburg: unter 12 Jahren 21:00 erlaubt, 21:01 nicht; 11 gegen 12 Jahre um
    21:30 Uhr; 12 und 13 Jahre bis 23:00 Uhr. -/
theorem grenze_salzburg :
    erlaubteZeit .salzburg 11 (Uhrzeit.um 21 0) = true ∧
    erlaubteZeit .salzburg 11 (Uhrzeit.um 21 1) = false ∧
    erlaubteZeit .salzburg 11 (Uhrzeit.um 21 30) = false ∧
    erlaubteZeit .salzburg 12 (Uhrzeit.um 21 30) = true ∧
    erlaubteZeit .salzburg 13 (Uhrzeit.um 23 0) = true ∧
    erlaubteZeit .salzburg 13 (Uhrzeit.um 23 1) = false := by
  decide

end AustrianLawLean.Jugendschutz
