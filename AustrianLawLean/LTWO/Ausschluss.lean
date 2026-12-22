import AustrianLawLean.Grundlagen.Wertung

/-!
# Landtagswahl: Ausschluss von der Wählbarkeit wegen gerichtlicher Verurteilung (gemeinsam für drei Länder)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026, CC BY 4.0. Gesetzesnummern und
Dokumentnummern (Gesamtfassung vom 21. 12. 2026): Salzburg, Landtagswahlordnung 1998 `10001107`, § 37 Abs 1 und 2
`LSB40027533`; Tirol, Landtagswahlordnung 2017 `20000686`, § 4 Abs 3 und 4 `LTI40055492`; Kärnten, K-LTWO
`20000022`, § 39 Abs 1 `LKT40018439`.

Zitate (wörtlich, Salzburg § 37 Abs 1, Satz 2 und 3):
* „Nicht wählbar ist, wer durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig zu einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe oder zu einer bedingt nachgesehenen ein Jahr übersteigenden Freiheitsstrafe verurteilt wurde. Der Ausschluss von der Wählbarkeit endet nach sechs Monaten.“
* Salzburg § 37 Abs 2 Z 3 (wortgleich in Kärnten § 39 Abs 1 Z 3; Tirol § 4 Abs 3 lit c schreibt ‚des Strafgesetzbuches‘ statt ‚StGB‘): „zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“
* Tirol § 4 Abs 4 Satz 1 und 2 (Fristbeginn): „Der Ausschluss nach Abs. 3 endet nach sechs Monaten. Diese Frist beginnt, sobald die Strafe vollstreckt ist und die mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen vollzogen oder weggefallen sind.“

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wählbarkeit‘ und ‚Landtagswahl Wahlberechtigung‘): keine Entscheidung,
die den Ausschluss dieser drei Länder auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **‚Übersteigend‘ ist strikt (`unbedingt_grenze`, `bedingt_grenze`, `paragraph304_grenze`):** Eine unbedingte Strafe von genau
  sechs Monaten schließt nicht aus, eine von sechs Monaten und einem Tag schon; bei der bedingt nachgesehenen Strafe ist die
  Grenze ein Jahr, bei Verurteilungen wegen §§ 304 bis 307b StGB sechs Monate ohne Rücksicht auf die Nachsicht.
* **Teilbedingte Strafen entscheidet der Wortlaut nicht (`teilbedingt_offen_gdw`, Beispiele `teilbedingt_offen`, `teilbedingt_kurz`):** Die Sätze nennen nur
  nicht bedingt und bedingt nachgesehene Strafen. Bis sechs Monate Gesamtdauer ist keine Grenze erreichbar (nein), wegen
  §§ 304 bis 307b StGB über sechs Monate greift Z 3 (ja), darüber hinaus ist das Ergebnis `offen`.
* **Die Wirkung ist befristet (`beispiel_frist_beendet`):** Ein Urteil wirkt nur, solange der Ausschluss für dieses Urteil
  noch nicht beendet ist. Ob das der Fall ist, hängt an Tatsachen (Vollzug, Vorhaft, Sechs-Monats-Frist); das Modell nimmt
  sie je Urteil als Eingabe.

## Annahmen (Lesarten)

(1) Die Eingabe enthält nur Verurteilungen, die die Merkmale des Satzes erfüllen: durch ein inländisches Gericht,
mit Vorsatz begangen, von Amts wegen zu verfolgen, rechtskräftig. Diese Merkmale sind Tatsachen des Einzelfalls; das
Modell prüft sie nicht. Eine fahrlässige Tat, eine Privatanklage oder ein ausländisches Urteil darf nicht als
Eingabe kommen. (2) Jede Verurteilung wird für sich an den Grenzen gemessen; mehrere Freiheitsstrafen werden nicht
zusammengezählt. Der Wortlaut nennt „einer oder mehrerer“ Handlungen, die zu einer Freiheitsstrafe führen; die Lesart
ist hier gewählt (`zwei_urteile_je_fuer_sich` zeigt den Unterschied). (3) Die Dauer wird so eingegeben, wie das Urteil
sie ausspricht: volle Monate und zusätzliche Tage (`Dauer`, höchstens 30 Tage). (4) Ob der Ausschluss für ein Urteil im
maßgeblichen Zeitpunkt besteht, ist je Urteil eine Tatsache (Paar mit dem Wahrheitswert). Tirol (§ 3 Satz 2) und Kärnten
(§ 1 Abs 2) nennen den Stichtag; Salzburg nennt beim Ausschluss keinen Zeitpunkt, dort vergleicht das Modell Stichtag und
Wahltag (`lesarten`). (5) Eine bedingte Nachsicht ist nicht widerrufen; nach einem Widerruf tritt der Ausschluss nach Tirol § 4
Abs 4 und Kärnten § 39 Abs 2 ein, das bildet das Modell nicht ab.

## Nicht modelliert

Die Sechs-Monats-Frist im Einzelnen (Beginn, Fristrechnung), die Anrechnung der Vorhaft, der Widerruf der bedingten
Nachsicht (Tirol § 4 Abs 4 letzter Satz, Kärnten § 39 Abs 2 Satz 2), welcher Teil einer teilbedingten Strafe (§ 43a
StGB) an den Grenzen zu messen ist, und der Ausschluss vom Wahlrecht (Salzburg § 22: nach § 446a StPO; Tirol § 4 Abs 1
und Kärnten § 18 Abs 1: nach § 22 Abs 1 NRWO).

-/

-- Modultabelle: § 37 LTWO Salzburg, § 4 TLWO, § 39 K-LTWO: Ausschluss von der Wählbarkeit nach Verurteilung | `unbedingt_grenze`, `teilbedingt_offen_gdw`

namespace AustrianLawLean.LTWO

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Dauer, wie das Urteil sie ausspricht: volle Monate und zusätzliche Tage. -/
structure Dauer where
  /-- Volle Monate. -/
  monate : Nat
  /-- Tage über die vollen Monate hinaus. -/
  tage : Fin 31

/-- Ist die Dauer länger als `n` Monate (‚übersteigend‘)? -/
def Dauer.uebersteigt (d : Dauer) (n : Nat) : Bool :=
  decide (n < d.monate) || (decide (d.monate = n) && decide (0 < d.tage.val))

/-- Nachsicht der Freiheitsstrafe. -/
inductive Nachsicht where
  | unbedingt
  | bedingt
  /-- Teil bedingt nachgesehen (§ 43a StGB); die Wahlordnungen nennen den Fall nicht. -/
  | teilbedingt
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung zu einer Freiheitsstrafe (Tatsachen). -/
structure Verurteilung where
  /-- Gesamtdauer der Freiheitsstrafe. -/
  dauer : Dauer
  /-- Nachsicht. -/
  nachsicht : Nachsicht
  /-- Erfolgte die Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB? -/
  korruption : Bool

/-- Schließt eine Verurteilung von der Wählbarkeit aus? Salzburg § 37 Abs 1 Satz 2 und Abs 2 Z 1 bis 3, Tirol § 4 Abs 3
lit a bis c, Kärnten § 39 Abs 1 Satz 2 und Z 1 bis 3: unbedingt mehr als sechs Monate, bedingt mehr als ein Jahr, oder
mehr als sechs Monate wegen §§ 304 bis 307b StGB. Teilbedingt über sechs Monate ohne diesen Tatbezug: `offen`. -/
def schliesstAus (v : Verurteilung) : Wertung :=
  if v.korruption && v.dauer.uebersteigt 6 then .ja
  else match v.nachsicht with
    | .unbedingt => ofBool (v.dauer.uebersteigt 6)
    | .bedingt => ofBool (v.dauer.uebersteigt 12)
    | .teilbedingt => if v.dauer.uebersteigt 6 then .offen else .nein

/-- Zwei Lesarten eines Zeitpunkts: Stimmen sie überein, gilt ihr Ergebnis, sonst `offen`. -/
def lesarten (a b : Wertung) : Wertung := if a = b then a else .offen

/-- Ist die Wählbarkeit durch die Urteile ausgeschlossen? Jedes Urteil ist ein Paar aus der Verurteilung und der
Tatsache, dass sein Ausschluss im maßgeblichen Zeitpunkt besteht (Vollzug oder Sechs-Monats-Frist, für dieses Urteil). Die
laufenden Urteile werden nach Kleene mit „oder“ verbunden. -/
def wahlbarkeitsAusschluss : List (Verurteilung × Bool) → Wertung
  | [] => .nein
  | u :: rest => oder (if u.2 then schliesstAus u.1 else .nein) (wahlbarkeitsAusschluss rest)

/-- Verurteilung zu `m` Monaten und `t` Tagen, nicht wegen §§ 304 bis 307b StGB. -/
def strafe (n : Nachsicht) (m : Nat) (t : Fin 31 := 0) : Verurteilung := ⟨⟨m, t⟩, n, false⟩

/-- Wie `strafe`, aber wegen §§ 304 bis 307b StGB. -/
def korruptionsStrafe (n : Nachsicht) (m : Nat) (t : Fin 31 := 0) : Verurteilung := ⟨⟨m, t⟩, n, true⟩

/-- Grenze unbedingt: sechs Monate schließen nicht aus, sechs Monate und ein Tag schon. -/
theorem unbedingt_grenze :
    schliesstAus (strafe .unbedingt 6) = .nein ∧ schliesstAus (strafe .unbedingt 6 1) = .ja := by decide

/-- Grenze bedingt: zwölf Monate schließen nicht aus, zwölf Monate und ein Tag schon. -/
theorem bedingt_grenze :
    schliesstAus (strafe .bedingt 12) = .nein ∧ schliesstAus (strafe .bedingt 12 1) = .ja := by decide

/-- Grenze §§ 304 bis 307b StGB, auch bei bedingter Nachsicht. -/
theorem paragraph304_grenze :
    schliesstAus (korruptionsStrafe .bedingt 6) = .nein ∧ schliesstAus (korruptionsStrafe .bedingt 6 1) = .ja := by
  decide

/-- Teilbedingt über sechs Monate, ohne §§ 304 bis 307b: der Wortlaut entscheidet nicht. -/
theorem teilbedingt_offen :
    schliesstAus (strafe .teilbedingt 6 1) = .offen ∧ schliesstAus (strafe .teilbedingt 24) = .offen ∧
      schliesstAus (korruptionsStrafe .teilbedingt 7) = .ja := by decide

/-- Teilbedingt bis sechs Monate: keine Grenze ist erreichbar. -/
theorem teilbedingt_kurz : schliesstAus (strafe .teilbedingt 6) = .nein := by decide

/-- **Satz (wann ein Urteil offen ist):** Ein einzelnes Urteil ist genau dann `offen`, wenn die Strafe teilbedingt ist, sechs
Monate übersteigt und nicht wegen §§ 304 bis 307b StGB verhängt wurde. -/
theorem teilbedingt_offen_gdw (v : Verurteilung) :
    schliesstAus v = .offen ↔
      v.nachsicht = .teilbedingt ∧ v.dauer.uebersteigt 6 = true ∧ v.korruption = false := by
  obtain ⟨d, n, k⟩ := v
  cases n <;> cases k <;> cases h6 : d.uebersteigt 6 <;> cases h12 : d.uebersteigt 12 <;>
    simp [schliesstAus, ofBool, h6, h12]

/-- Zwei unbedingte Strafen zu je vier Monaten werden nicht zusammengezählt (Lesart, Annahme 2). -/
theorem zwei_urteile_je_fuer_sich :
    wahlbarkeitsAusschluss [(strafe .unbedingt 4, true), (strafe .unbedingt 4, true)] = .nein ∧
      schliesstAus (strafe .unbedingt 8) = .ja := by decide

/-- Länger hilft nie (unbedingte Strafe): Schließt eine Dauer aus, schließt auch eine mit mehr vollen Monaten aus. -/
theorem unbedingt_mono (m m' : Nat) (t : Fin 31) (h : m ≤ m') (hm : schliesstAus (strafe .unbedingt m t) = .ja) :
    schliesstAus (strafe .unbedingt m' t) = .ja := by
  have key : ∀ k, schliesstAus (strafe .unbedingt k t) = .ja ↔ (6 < k ∨ (k = 6 ∧ 0 < t.val)) := by
    intro k
    have hk : schliesstAus (strafe .unbedingt k t) = ofBool (Dauer.uebersteigt ⟨k, t⟩ 6) := by
      simp [schliesstAus, strafe]
    have hb : ∀ b, ofBool b = .ja ↔ b = true := by decide
    rw [hk, hb]
    simp [Dauer.uebersteigt]
  rw [key] at hm ⊢
  omega

/-- Beispiel: sieben unbedingte Monate, der Ausschluss läuft noch. -/
theorem beispiel_ausgeschlossen : wahlbarkeitsAusschluss [(strafe .unbedingt 7, true)] = .ja := by decide

/-- Gegenbeispiel: sieben Monate, aber der Ausschluss ist für dieses Urteil beendet. -/
theorem beispiel_frist_beendet : wahlbarkeitsAusschluss [(strafe .unbedingt 7, false)] = .nein := by decide

/-- Ein altes, beendetes Urteil stört nicht; ein sicheres Ausschlussurteil entscheidet auch neben einem offenen. -/
theorem beispiel_mehrere_urteile :
    wahlbarkeitsAusschluss [(strafe .unbedingt 7, false), (strafe .unbedingt 2, true)] = .nein ∧
      wahlbarkeitsAusschluss [(strafe .teilbedingt 8, true), (strafe .unbedingt 7, true)] = .ja ∧
      wahlbarkeitsAusschluss [(strafe .teilbedingt 8, true), (strafe .unbedingt 2, true)] = .offen := by decide

/-- Zwei Lesarten: Nur ein übereinstimmendes Ergebnis steht fest. -/
theorem lesarten_einig_oder_offen :
    lesarten .ja .ja = .ja ∧ lesarten .nein .nein = .nein ∧ lesarten .ja .nein = .offen ∧ lesarten .nein .ja = .offen := by
  decide

end AustrianLawLean.LTWO
