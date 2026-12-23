import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Krankenanstalten der Länder: Kostenbeitrag je Tag und Höchstdauer je Kalenderjahr (gemeinsame Form)

Keine Rechtsauskunft. Siehe README.

Die Krankenanstaltengesetze von Steiermark, Oberösterreich, Salzburg und Tirol verlangen von bestimmten Patienten
der allgemeinen Gebührenklasse einen Kostenbeitrag je Verpflegs- oder Pflegetag, aber nur für eine begrenzte Zahl
von Tagen je Kalenderjahr. Diese Datei modelliert die gemeinsame Rechnung: Betrag des Jahres mal Tage, höchstens
Höchstdauer abzüglich der Tage, für die im selben Kalenderjahr schon ein Beitrag angefallen ist. Voraussetzungen,
Ausnahmen, Beträge und Fundstellen stehen in den Modulen der einzelnen Gesetze.

## Geltungsbeginn

Die Rechnung selbst hat keinen Geltungsbeginn. Die Beträge gelten je Kalenderjahr des Verpflegstags; welche
Jahre erfasst sind, steht in den Modulen der Gesetze (nur 2026 und, wo kundgemacht, 2027).

## Befunde

* **Über den Jahreswechsel läuft die Höchstdauer neu (`jahreswechsel_mehr_tage_gdw`):** Ein Aufenthalt von `n`
  Tagen, davon `k` im alten Jahr, hat (ohne frühere Tage) genau dann mehr zählende Tage als derselbe
  Aufenthalt in einem Jahr, wenn die Höchstdauer positiv ist, `n` über ihr liegt und beide Jahre mindestens
  einen Tag haben. Gerechnet wird mit demselben `min` wie in `zaehltage`; über Beträge sagt der Satz nichts.
* **Null schlägt offen (`betrag_offen_nur_mit_tagen`, ausgewiesen: folgt aus der Definition):** Ist eine Ausnahme
  eine offene Wertung, bleibt das Ergebnis nur offen, wenn überhaupt ein Beitrag in Frage kommt.

## Nicht modelliert

* Die weiteren Beiträge (1,45 und 0,73 Euro), Einhebung, Verrechnung und Rückstandsausweise.
-/

namespace AustrianLawLean.Krankenanstalten.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Die Tatsachen für die Tage eines Kalenderjahres. Jedes Feld ist eine Eingabe ohne Voreinstellung. -/
structure Jahresteil where
  /-- Zahl der Verpflegs- oder Pflegetage dieses Aufenthalts in diesem Kalenderjahr. -/
  tage : Nat
  /-- Tage desselben Patienten, für die im selben Kalenderjahr schon ein Beitrag angefallen ist. -/
  vorher : Nat
  /-- Die Voraussetzungen der Beitragspflicht nach dem ersten Absatz liegen vor. -/
  pflichtig : Bool
  /-- Der Patient hat das 18. Lebensjahr noch nicht vollendet (an diesen Tagen; wird er während des Aufenthalts
  18, sind die Tage davor und danach getrennt einzugeben). -/
  minderjaehrig : Bool
  /-- Ein Ausnahmetatbestand liegt vor; `offen`, wenn eine Wertung nicht entschieden ist. -/
  befreit : Wertung

/-- Ergebnis: ein Betrag in Cent, offen (Wertung nicht entschieden) oder für dieses Jahr kein Betrag erfasst. -/
inductive Beitrag where
  | cent (c : Nat)
  | offen
  | keinBetragErfasst
  deriving Repr, DecidableEq

instance : Verfeinerbar Beitrag := Verfeinerbar.flach Beitrag.offen

/-- Die Tage, die bei einer Höchstdauer von `hoechst` Tagen je Kalenderjahr noch zählen. -/
def zaehltage (hoechst : Nat) (t : Jahresteil) : Nat := min t.tage (hoechst - t.vorher)

/-- Der Kostenbeitrag für die Tage eines Kalenderjahres. `satz` ist der für dieses Jahr kundgemachte Betrag je
Tag in Cent (`none`, wenn das Jahr nicht erfasst ist; dann sagt das Modell nichts, auch nicht zu Ausnahmen, denn
sie galten nicht immer). In erfassten Jahren geht Feststehendes vor: ohne Beitragspflicht, bei Minderjährigen, bei
feststehender Ausnahme und ohne zählende Tage ist der Beitrag null, auch wenn anderes offen ist. -/
def betrag (satz : Option Nat) (hoechst : Nat) (t : Jahresteil) : Beitrag :=
  match satz with
  | none => .keinBetragErfasst
  | some s =>
    if !t.pflichtig || t.minderjaehrig || zaehltage hoechst t == 0 then .cent 0
    else match t.befreit with
      | .ja => .cent 0
      | .offen => .offen
      | .nein => .cent (s * zaehltage hoechst t)

/-- Für ein nicht erfasstes Jahr gibt es nie einen Betrag, auch nicht null (ausgewiesen: Definition). -/
theorem betrag_nicht_erfasst (hoechst : Nat) (t : Jahresteil) : betrag none hoechst t = .keinBetragErfasst := rfl

/-- Wer pflichtig, erwachsen und nicht befreit ist, zahlt den Betrag mal die zählenden Tage. -/
theorem betrag_ohne_ausnahme (s hoechst : Nat) (t : Jahresteil) (hp : t.pflichtig = true)
    (hm : t.minderjaehrig = false) (hb : t.befreit = .nein) :
    betrag (some s) hoechst t = .cent (s * zaehltage hoechst t) := by
  unfold betrag
  by_cases hz : zaehltage hoechst t = 0 <;> simp [hp, hm, hb, hz]

/-- Offen ist das Ergebnis nur, wenn das Jahr erfasst ist, Beitragspflicht besteht, der Patient erwachsen ist, Tage zählen und die
Ausnahme offen ist. -/
theorem betrag_offen_nur_mit_tagen (satz : Option Nat) (hoechst : Nat) (t : Jahresteil) :
    betrag satz hoechst t = .offen ↔
      satz ≠ none ∧ t.pflichtig = true ∧ t.minderjaehrig = false ∧ zaehltage hoechst t ≠ 0 ∧ t.befreit = .offen := by
  unfold betrag
  cases hp : t.pflichtig <;> cases hm : t.minderjaehrig <;> cases hb : t.befreit <;>
    by_cases hz : zaehltage hoechst t = 0 <;> cases satz <;> simp [hz]

/-- Die Entscheidung der offenen Ausnahme ändert ein entschiedenes Ergebnis nicht (Monotonie in der Wertung). -/
theorem beitrag_monoton_befreit (satz : Option Nat) (hoechst : Nat) (t : Jahresteil) :
    Monoton (fun w : Wertung => betrag satz hoechst { t with befreit := w }) := by
  intro a b hab
  rcases hab with ha | ha
  · subst ha
    by_cases h : betrag satz hoechst { t with befreit := .offen } = .offen
    · exact Or.inl h
    · refine Or.inr ?_
      revert h
      unfold betrag zaehltage
      cases satz <;> cases t.pflichtig <;> cases t.minderjaehrig <;>
        by_cases hz : min t.tage (hoechst - t.vorher) = 0 <;> simp [hz]
  · subst ha
    exact Or.inr rfl

/-! ## Mehrere Aufenthalte im selben Jahr -/

/-- Zwei Aufenthalte im selben Kalenderjahr, der zweite mit den zählenden Tagen des ersten als Vortagen, haben
zusammen so viele zählende Tage wie ein Aufenthalt mit allen Tagen: die Höchstdauer gilt für das Jahr. -/
theorem zwei_aufenthalte (h v t u : Nat) :
    min t (h - v) + min u (h - (v + min t (h - v))) = min (t + u) (h - v) := by
  omega

/-- Anwendung: 20 und 12 Tage, Höchstdauer 28: zusammen 28. -/
example : min 20 (28 - 0) + min 12 (28 - (0 + min 20 (28 - 0))) = min (20 + 12) (28 - 0) :=
  zwei_aufenthalte 28 0 20 12

/-! ## Jahreswechsel -/

/-- Die zählenden Tage übersteigen nie die Höchstdauer. -/
theorem zaehltage_le_hoechst (hoechst : Nat) (t : Jahresteil) : zaehltage hoechst t ≤ hoechst := by
  unfold zaehltage
  omega

/-- Ein Aufenthalt von `n` Tagen, davon `k` im alten Kalenderjahr, hat (ohne frühere Tage) genau dann mehr
zählende Tage als derselbe Aufenthalt innerhalb eines Jahres, wenn er länger als die Höchstdauer ist und in
beiden Jahren liegt. -/
theorem jahreswechsel_mehr_tage_gdw (h k n : Nat) (hk : k ≤ n) :
    min n h < min k h + min (n - k) h ↔ 0 < h ∧ h < n ∧ 0 < k ∧ k < n := by
  omega

/-- Ein Jahreswechsel verringert die Zahl der zählenden Tage nie. -/
theorem jahreswechsel_nie_weniger (h k n : Nat) (hk : k ≤ n) : min n h ≤ min k h + min (n - k) h := by
  omega

/-- Anwendung: 40 Tage, davon 20 im alten Jahr, Höchstdauer 28: 40 zählende Tage statt 28. -/
example : min 40 28 < min 20 28 + min (40 - 20) 28 :=
  (jahreswechsel_mehr_tage_gdw 28 20 40 (by decide)).mpr (by decide)

/-- Anwendung von `jahreswechsel_nie_weniger`: 10 Tage, 3 davon im alten Jahr. -/
example : min 10 28 ≤ min 3 28 + min (10 - 3) 28 := jahreswechsel_nie_weniger 28 3 10 (by decide)

/-! ## Überstellung in eine andere Krankenanstalt -/

/-- Zahl der Kalendertage von `auf` bis `ab`, beide eingeschlossen (Tage als laufende Nummern). -/
def kalendertage (auf ab : Nat) : Nat := ab + 1 - auf

/-- Der Tag der Überstellung gehört nur der übernehmenden Krankenanstalt: § 73 Abs 4 StKAG, § 62 Abs 1 SKAG,
§ 41a Abs 5 Tir KAG; § 52 Abs 1 Oö. KAG nur bei Überstellung in eine andere öffentliche Krankenanstalt innerhalb
Oberösterreichs. Zählt die erste
Anstalt die Tage vor dem Überstellungstag `u` und die zweite ab `u`, ist kein Tag doppelt und keiner verloren
(ausgewiesen: folgt aus der Zählung).
@key 20000106/p73/abs4 -/
theorem ueberstellung_ohne_doppelzaehlung (auf u ab : Nat) (h1 : auf < u) (h2 : u ≤ ab) :
    kalendertage auf (u - 1) + kalendertage u ab = kalendertage auf ab := by
  unfold kalendertage
  omega

/-- Anwendung: Aufnahme an Tag 10, Überstellung an Tag 14, Entlassung an Tag 20: 4 und 7, zusammen 11 Tage. -/
example : kalendertage 10 13 + kalendertage 14 20 = 11 :=
  ueberstellung_ohne_doppelzaehlung 10 14 20 (by decide) (by decide)

/-! ## Beispiele -/

/-- Musterfall nur für die Beispiele: 30 Tage, noch keine früheren, pflichtig, erwachsen, nicht befreit. -/
def musterJahresteil : Jahresteil :=
  { tage := 30, vorher := 0, pflichtig := true, minderjaehrig := false, befreit := .nein }

example : betrag (some 1000) 28 musterJahresteil = .cent 28000 := by decide
example : betrag none 28 musterJahresteil = .keinBetragErfasst := by decide
/-- Anwendung von `betrag_nicht_erfasst`: auch für Minderjährige keine Aussage. -/
example : betrag none 28 { musterJahresteil with minderjaehrig := true } = .keinBetragErfasst :=
  betrag_nicht_erfasst _ _
example : betrag (some 1000) 28 { musterJahresteil with befreit := .offen } = .offen := by decide
example : betrag (some 1000) 28 { musterJahresteil with befreit := .ja } = .cent 0 := by decide
example : betrag (some 1000) 28 { musterJahresteil with befreit := .offen, vorher := 28 } = .cent 0 := by decide
example : betrag (some 1000) 28 { musterJahresteil with minderjaehrig := true } = .cent 0 := by decide
example : betrag (some 1000) 28 { musterJahresteil with pflichtig := false } = .cent 0 := by decide
/-- Anwendung von `betrag_ohne_ausnahme`. -/
example : betrag (some 500) 28 musterJahresteil = .cent (500 * zaehltage 28 musterJahresteil) :=
  betrag_ohne_ausnahme 500 28 musterJahresteil rfl rfl rfl
/-- Anwendung von `beitrag_monoton_befreit`: Wird die offene Ausnahme mit `ja` entschieden, verfeinert sich das Ergebnis. -/
example : Verfeinerbar.Verfeinert (betrag (some 500) 28 { musterJahresteil with befreit := .offen })
    (betrag (some 500) 28 { musterJahresteil with befreit := .ja }) :=
  beitrag_monoton_befreit (some 500) 28 musterJahresteil .offen .ja (Or.inl rfl)
/-- Anwendung von `betrag_offen_nur_mit_tagen`. -/
example : betrag (some 500) 28 { musterJahresteil with befreit := .offen } = .offen :=
  (betrag_offen_nur_mit_tagen _ _ _).mpr ⟨by decide, rfl, rfl, by decide, rfl⟩
/-- Anwendung von `zaehltage_le_hoechst`. -/
example : zaehltage 25 musterJahresteil ≤ 25 := zaehltage_le_hoechst 25 musterJahresteil

end AustrianLawLean.Krankenanstalten.Kostenbeitrag
