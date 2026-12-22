import AustrianLawLean.Jugendschutz.Ausgehzeiten

/-!
# Ausgehzeiten der neun Jugendschutzgesetze: die Grenzminute als Lesart

Fassung: wie `Jugendschutz.Ausgehzeiten` und die Module der Länder (`WrJSchG.Ausgehzeiten`, `BgldJSchG.Querschnitt`,
`KJSG.Querschnitt`, `NOeJG.Querschnitt`, `OoeJSchG.Querschnitt`, `SJG.Querschnitt`, `StJG.Querschnitt`,
`TJG.Querschnitt`, `VbgKJG.Querschnitt`); die Gesetzeszitate und Dokumentnummern stehen dort. Dieses Modul zitiert keinen Gesetzestext neu.

## Was fehlte

`Jugendschutz.Ausgehzeiten` sagt im Kopf: Wird die Grenzminute in allen Ländern gleich als verboten gelesen, ‚ist zu erwarten, dass Ordnung und
Monotonie bleiben (nicht bewiesen)‘, und bei länderweiser Lesart nach der Fassung zerfalle die Standardgruppe an den Grenzminuten, ‚das beweist
dieses Modul nicht‘. Dieses Modul beweist für `erlaubteZeitG` die Monotonie, die Gleichheit der Standardgruppe, die Ordnung Oberösterreich und Salzburg gegen die Standardgruppe (nicht die echte Strenge und nicht die Unvergleichbarkeit) und den Zerfall der Standardgruppe nach der Fassung. Es ist reine Lesart-Arbeit: Das Gesetz sagt nicht, ob 23:00 Uhr zur erlaubten oder zur
verbotenen Zeit gehört (Wortlautfrage ohne eigenen Rechtssatz, nicht als Spannung geführt); die Rechtsprechung dazu wurde nicht gesucht.

## Modell

* `Grenzminute` ist die Lesart: `.erlaubt` schließt die Grenzminuten in die erlaubte Zeit ein (so rechnet `Jugendschutz.erlaubteZeit`),
  `.verboten` schließt sie aus (die erlaubte Zeit ist dann offen: 5:00 Uhr und 23:00 Uhr sind selbst nicht erlaubt).
* `erlaubteZeitG` hat dieselben Stufen und Uhrzeiten wie `erlaubteZeit_minuten` (Tabelle in Minuten), die Lesart ist Parameter.
* `lesartFassung` ordnet jedem Land die Lesart zu, die seine Formulierung nahelegt: Wien, Burgenland, Niederösterreich, Steiermark und
  Oberösterreich beschreiben die erlaubte Zeit, Kärnten, Salzburg, Tirol und Vorarlberg die verbotene (Zuordnung wie im Kopf von
  `Jugendschutz.Ausgehzeiten`, aus den Zitaten in den Länder-Modulen übernommen; sie ist eine **Lesart**, kein Gesetzesinhalt, und der Text
  der Verbotsfassungen sagt ebensowenig, ob die Endminute des Verbots selbst verboten ist). Kärnten führt `KJSG.Querschnitt` mit der
  Einheitslesart ‚erlaubt‘; hier wird es gegen diese Lesart nach seiner Verbotsformulierung gelesen.

## Befunde (für `erlaubteZeitG`, ohne Begleitung, Heimweg und Ausnahmen)

* **Mit der Lesart `.erlaubt` ist `erlaubteZeitG` genau `erlaubteZeit` (`erlaubteZeitG_erlaubt`).**
* **Für jede der beiden einheitlichen Lesarten ist älter nie strenger (`erlaubteZeitG_monoton`).**
* **Die verbotene Lesart erlaubt nie mehr als die erlaubte, und beide stimmen außer an den Grenzminuten überein
  (`verboten_le_erlaubt`, `lesarten_gleich_ausser_grenzen`):** Die Grenzminuten sind 0:00, 1:00, 5:00, 21:00, 22:00, 23:00.
* **Die Standardgruppe bleibt bei einheitlicher Lesart eine Gruppe (`standard_gleichG`, ausgewiesen: die sieben Länder haben in `erlaubteZeitG` einen Zweig)**; Oberösterreich und Salzburg sind
  nie großzügiger als sie (`ooe_strenger_als_standardG`, `salzburg_strenger_als_standardG`).
* **Nach der Fassung zerfällt die Standardgruppe (`fassung_standard_gleich_gdw`):** Zwei Länder der Standardgruppe haben in jedem Alter
  und zu jeder Uhrzeit dieselbe erlaubte Zeit genau dann, wenn sie dieselbe Lesart haben; Wien und Tirol unterscheiden sich um 23:00 Uhr
  für 13-Jährige (`wien_tirol_grenzminute`).
* **Älter ist nie strenger bleibt nach der Fassung (`erlaubteZeitFassung_monoton`).**
* **Die Ordnung ‚Oberösterreich strenger als Standard‘ bricht gegenüber Tirol (`ooe_nicht_strenger_als_tirol`):** Um 5:00 Uhr ist ein
  13-Jähriger in Oberösterreich erlaubt (geschlossene Lesart), in Tirol nicht. Gegenüber Wien, Burgenland, Niederösterreich und Steiermark bleibt sie
  bestehen; gegenüber Kärnten, Tirol und Vorarlberg bricht sie nur bei 5:00 Uhr unter 16 Jahren (`ooe_strenger_als_standard_fassung`).

## Nicht modelliert

* Begleitung, Heimweg, berufliche Tätigkeit, behördliche Beschränkungen (wie im Modul `Jugendschutz.Ausgehzeiten`).
* Eine andere Zuordnung von Lesart und Land als `lesartFassung`; sie ist hier Eingabe der Lesart, nicht belegt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grenzminute als Lesart (erlaubt/verboten) der Ausgehzeiten, Gruppenzerfall nach der Fassung | `erlaubteZeitG_monoton`, `fassung_standard_gleich_gdw`, `ooe_nicht_strenger_als_tirol`

namespace AustrianLawLean.Jugendschutz

open Grundlagen

/-- Lesart der Grenzminute: gehört sie zur erlaubten Zeit (`erlaubt`) oder zur verbotenen (`verboten`)? Lesart, nicht Gesetzesinhalt. -/
inductive Grenzminute
  | erlaubt
  | verboten
  deriving DecidableEq, Repr

/-- Beginn der erlaubten Zeit (`lo`): ab `lo` in der Lesart `g`. -/
def abG (g : Grenzminute) (lo t : Nat) : Bool :=
  match g with
  | .erlaubt => decide (lo ≤ t)
  | .verboten => decide (lo < t)

/-- Ende der erlaubten Zeit (`hi`): bis `hi` in der Lesart `g`. -/
def bisG (g : Grenzminute) (hi t : Nat) : Bool :=
  match g with
  | .erlaubt => decide (t ≤ hi)
  | .verboten => decide (t < hi)

/-- Zeitraum von `lo` bis `hi` in Minuten, über Mitternacht, wenn `hi < lo` (wie `Uhrzeit.zwischen`, mit Lesart der Grenzen). -/
def zeitG (g : Grenzminute) (lo hi t : Nat) : Bool :=
  if lo ≤ hi then abG g lo t && bisG g hi t else abG g lo t || bisG g hi t

/-- Die erlaubte Zeit eines Landes in der Lesart `g`: Tabelle von `erlaubteZeit_minuten` (Standardgruppe: unter 14 Jahren 5:00 bis 23:00,
    14 und 15 Jahre 5:00 bis 1:00, ab 16 frei; Oberösterreich 22:00 und 0:00; Salzburg zusätzlich unter 12 Jahren bis 21:00). -/
def erlaubteZeitG (g : Grenzminute) (land : Bundesland) (alter : Nat) (t : Uhrzeit) : Bool :=
  let m := t.minute
  match land with
  | .oberoesterreich =>
      if alter < 14 then zeitG g 300 1320 m else if alter < 16 then zeitG g 300 0 m else true
  | .salzburg =>
      if alter < 12 then zeitG g 300 1260 m else if alter < 14 then zeitG g 300 1380 m
      else if alter < 16 then zeitG g 300 60 m else true
  | _ =>
      if alter < 14 then zeitG g 300 1380 m else if alter < 16 then zeitG g 300 60 m else true

/-- Ausgewiesen (Entfaltung): `erlaubteZeitG` als Aussage über Minuten. -/
theorem erlaubteZeitG_iff (g : Grenzminute) (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeitG g land alter t = true ↔
      (match g with
       | .erlaubt =>
          (istStandard land = true ∧
            ((alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1380) ∨
             (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute ≤ 60)) ∨ 16 ≤ alter)) ∨
          (land = .oberoesterreich ∧
            ((alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1320) ∨
             (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute ≤ 0)) ∨ 16 ≤ alter)) ∨
          (land = .salzburg ∧
            ((alter < 12 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1260) ∨
             (12 ≤ alter ∧ alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1380) ∨
             (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute ≤ 60)) ∨ 16 ≤ alter))
       | .verboten =>
          (istStandard land = true ∧
            ((alter < 14 ∧ 300 < t.minute ∧ t.minute < 1380) ∨
             (14 ≤ alter ∧ alter < 16 ∧ (300 < t.minute ∨ t.minute < 60)) ∨ 16 ≤ alter)) ∨
          (land = .oberoesterreich ∧
            ((alter < 14 ∧ 300 < t.minute ∧ t.minute < 1320) ∨
             (14 ≤ alter ∧ alter < 16 ∧ (300 < t.minute ∨ t.minute < 0)) ∨ 16 ≤ alter)) ∨
          (land = .salzburg ∧
            ((alter < 12 ∧ 300 < t.minute ∧ t.minute < 1260) ∨
             (12 ≤ alter ∧ alter < 14 ∧ 300 < t.minute ∧ t.minute < 1380) ∨
             (14 ≤ alter ∧ alter < 16 ∧ (300 < t.minute ∨ t.minute < 60)) ∨ 16 ≤ alter))) := by
  cases g <;> cases land <;>
    (simp only [erlaubteZeitG, istStandard, zeitG, abG, bisG]
     by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;>
      simp [h12, h14, h16] <;> omega)

/-- **Mit der Lesart `.erlaubt` ist `erlaubteZeitG` genau die `erlaubteZeit` von `Jugendschutz.Ausgehzeiten`** (für jedes Land, Alter und jede Uhrzeit). -/
theorem erlaubteZeitG_erlaubt (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeitG .erlaubt land alter t = erlaubteZeit land alter t := by
  have key : erlaubteZeitG .erlaubt land alter t = true ↔ erlaubteZeit land alter t = true := by
    rw [erlaubteZeitG_iff, erlaubteZeit_minuten]
    dsimp only
    have := t.gueltig
    cases land <;> simp [istStandard] <;> omega
  cases h1 : erlaubteZeitG .erlaubt land alter t <;> cases h2 : erlaubteZeit land alter t <;> simp_all

/-- **Für jede der beiden einheitlichen Lesarten ist älter nie strenger:** Ist eine Uhrzeit für ein Alter erlaubt, dann für jedes höhere Alter auch
    (jedes Land, jede Uhrzeit). -/
theorem erlaubteZeitG_monoton (g : Grenzminute) (land : Bundesland) {a b : Nat} (t : Uhrzeit) (hab : a ≤ b)
    (h : erlaubteZeitG g land a t = true) : erlaubteZeitG g land b t = true := by
  rw [erlaubteZeitG_iff] at *
  have := t.gueltig
  cases g <;> cases land <;> simp [istStandard] at * <;> omega

/-- **Die verbotene Lesart erlaubt nie mehr als die erlaubte** (jedes Land, Alter, jede Uhrzeit). -/
theorem verboten_le_erlaubt (land : Bundesland) (alter : Nat) (t : Uhrzeit)
    (h : erlaubteZeitG .verboten land alter t = true) : erlaubteZeitG .erlaubt land alter t = true := by
  rw [erlaubteZeitG_iff] at *
  have := t.gueltig
  cases land <;> simp [istStandard] at * <;> omega

/-- **Die beiden Lesarten unterscheiden sich nur an den Grenzminuten:** Liegt die Uhrzeit nicht auf 0:00, 1:00, 5:00, 21:00, 22:00 oder 23:00 Uhr,
    ist die erlaubte Zeit in beiden Lesarten dieselbe (jedes Land, Alter, jede Uhrzeit). -/
theorem lesarten_gleich_ausser_grenzen (land : Bundesland) (alter : Nat) (t : Uhrzeit)
    (h0 : t.minute ≠ 0) (h1 : t.minute ≠ 60) (h5 : t.minute ≠ 300) (h21 : t.minute ≠ 1260)
    (h22 : t.minute ≠ 1320) (h23 : t.minute ≠ 1380) :
    erlaubteZeitG .verboten land alter t = erlaubteZeitG .erlaubt land alter t := by
  have key : erlaubteZeitG .verboten land alter t = true ↔ erlaubteZeitG .erlaubt land alter t = true := by
    rw [erlaubteZeitG_iff, erlaubteZeitG_iff]
    have := t.gueltig
    cases land <;> simp [istStandard] <;> omega
  cases h1 : erlaubteZeitG .verboten land alter t <;> cases h2 : erlaubteZeitG .erlaubt land alter t <;> simp_all

/-- Die Standardgruppe (alle Länder außer Oberösterreich und Salzburg) hat in jeder einheitlichen Lesart dieselbe erlaubte Zeit (ausgewiesen: ein Zweig der Definition). -/
theorem standard_gleichG (g : Grenzminute) (land : Bundesland) (h : istStandard land = true) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeitG g land alter t = erlaubteZeitG g .wien alter t := by
  cases land <;> simp [istStandard] at h <;> rfl

/-- Was in Oberösterreich erlaubt ist, ist in jeder einheitlichen Lesart auch in der Standardgruppe erlaubt. -/
theorem ooe_strenger_als_standardG (g : Grenzminute) (land : Bundesland) (h : istStandard land = true) (alter : Nat)
    (t : Uhrzeit) (ho : erlaubteZeitG g .oberoesterreich alter t = true) : erlaubteZeitG g land alter t = true := by
  rw [standard_gleichG g land h]
  rw [erlaubteZeitG_iff] at *
  have := t.gueltig
  cases g <;> simp [istStandard] at * <;> omega

/-- Was in Salzburg erlaubt ist, ist in jeder einheitlichen Lesart auch in der Standardgruppe erlaubt. -/
theorem salzburg_strenger_als_standardG (g : Grenzminute) (land : Bundesland) (h : istStandard land = true) (alter : Nat)
    (t : Uhrzeit) (hs : erlaubteZeitG g .salzburg alter t = true) : erlaubteZeitG g land alter t = true := by
  rw [standard_gleichG g land h]
  rw [erlaubteZeitG_iff] at *
  have := t.gueltig
  cases g <;> simp [istStandard] at * <;> omega

/-! ## Lesart nach der Fassung -/

/-- Die Lesart, die die Formulierung des Landes nahelegt (Lesart, nicht Gesetzesinhalt): Wien, Burgenland, Niederösterreich, Steiermark und
    Oberösterreich beschreiben die erlaubte Zeit (`.erlaubt`), Kärnten, Salzburg, Tirol und Vorarlberg die verbotene (`.verboten`). -/
def lesartFassung : Bundesland → Grenzminute
  | .kaernten | .salzburg | .tirol | .vorarlberg => .verboten
  | .burgenland | .niederoesterreich | .oberoesterreich | .steiermark | .wien => .erlaubt

/-- Die erlaubte Zeit eines Landes in der Lesart seiner Fassung. -/
def erlaubteZeitFassung (land : Bundesland) (alter : Nat) (t : Uhrzeit) : Bool :=
  erlaubteZeitG (lesartFassung land) land alter t

/-- Älter ist nie strenger, auch in der Lesart nach der Fassung (jedes Land, jede Uhrzeit). -/
theorem erlaubteZeitFassung_monoton (land : Bundesland) {a b : Nat} (t : Uhrzeit) (hab : a ≤ b)
    (h : erlaubteZeitFassung land a t = true) : erlaubteZeitFassung land b t = true :=
  erlaubteZeitG_monoton _ land t hab h

/-- Beispiel zur Zerlegung: Ein 13-Jähriger um 23:00 Uhr ist in Wien erlaubt, in Tirol nicht (Lesart nach der Fassung). -/
theorem wien_tirol_grenzminute :
    erlaubteZeitFassung .wien 13 (Uhrzeit.um 23 0) = true ∧ erlaubteZeitFassung .tirol 13 (Uhrzeit.um 23 0) = false := by
  decide

/-- **Nach der Fassung zerfällt die Standardgruppe:** Zwei Länder der Standardgruppe haben in jedem Alter und zu jeder Uhrzeit dieselbe erlaubte
    Zeit genau dann, wenn sie dieselbe Lesart haben (zwei verschiedene Lesarten unterscheiden sich schon um 23:00 Uhr bei 13-Jährigen). -/
theorem fassung_standard_gleich_gdw (l1 l2 : Bundesland) (h1 : istStandard l1 = true) (h2 : istStandard l2 = true) :
    (∀ (alter : Nat) (t : Uhrzeit), erlaubteZeitFassung l1 alter t = erlaubteZeitFassung l2 alter t) ↔
      lesartFassung l1 = lesartFassung l2 := by
  constructor
  · intro h
    have e := h 13 (Uhrzeit.um 23 0)
    unfold erlaubteZeitFassung at e
    rw [standard_gleichG _ l1 h1, standard_gleichG _ l2 h2] at e
    cases g1 : lesartFassung l1 <;> cases g2 : lesartFassung l2 <;> first | rfl | (exfalso; rw [g1, g2] at e; revert e; decide)
  · intro h alter t
    unfold erlaubteZeitFassung
    rw [h, standard_gleichG _ l1 h1, standard_gleichG _ l2 h2]

/-- **Oberösterreich ist nach der Fassung nicht mehr strenger als jedes Land der Standardgruppe:** Ein 13-Jähriger um 5:00 Uhr ist in
    Oberösterreich erlaubt (geschlossene Lesart), in Tirol nicht (offene Lesart). Das ist an `ooe_strenger_als_standard` gegenüberzustellen. -/
theorem ooe_nicht_strenger_als_tirol :
    erlaubteZeitFassung .oberoesterreich 13 (Uhrzeit.um 5 0) = true ∧ erlaubteZeitFassung .tirol 13 (Uhrzeit.um 5 0) = false := by
  decide

/-- **Die Abweichung ist auf die Minute 5:00 Uhr beschränkt:** Ist etwas in Oberösterreich (nach der Fassung) erlaubt, in einem Land der
    Standardgruppe (nach seiner Fassung) aber nicht, dann ist die Uhrzeit 5:00 Uhr, das Alter unter 16 und das Land liest die Grenzminute als verboten. -/
theorem ooe_strenger_als_standard_fassung (land : Bundesland) (h : istStandard land = true) (alter : Nat) (t : Uhrzeit)
    (ho : erlaubteZeitFassung .oberoesterreich alter t = true) (hn : erlaubteZeitFassung land alter t = false) :
    t.minute = 300 ∧ alter < 16 ∧ lesartFassung land = .verboten := by
  unfold erlaubteZeitFassung at ho hn
  simp only [lesartFassung] at ho
  have := t.gueltig
  cases hl : lesartFassung land
  · rw [hl, standard_gleichG _ land h] at hn
    have := ooe_strenger_als_standardG .erlaubt land h alter t ho
    rw [standard_gleichG _ land h] at this
    simp_all
  · refine ⟨?_, ?_, rfl⟩ <;>
    · rw [hl, standard_gleichG _ land h] at hn
      rw [erlaubteZeitG_iff] at ho
      have hn' : ¬ erlaubteZeitG .verboten .wien alter t = true := by simp [hn]
      rw [erlaubteZeitG_iff] at hn'
      simp [istStandard] at ho hn'
      omega

end AustrianLawLean.Jugendschutz
