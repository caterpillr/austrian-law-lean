import AustrianLawLean.WrAufzG.Betrieb

/-!
# Wiener Aufzugsgesetz 2006: Sicherheitsprüfung bestehender Aufzüge (§ 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Landesrecht, Fassung vom 25. Dezember 2026, § 22 (`LWI40000554`, Konsolidierung ab 1. Jänner 2014; die
Stammfassung LGBl. Nr. 68/2006 hat nach dem im Urteil unten wiedergegebenen Wortlaut dieselben Zeitpunkte), CC BY 4.0.

Zitate (wörtlich):
* **§ 22 Abs 3 letzter Satz:** „Die Durchführung der erforderlichen Maßnahmen hat spätestens 5 Jahre nach der durchgeführten
  Überprüfung zu erfolgen.“
* **§ 22 Abs 4:** „Die Durchführung dieser Sicherheitsprüfung hat längstens bis zu den nachstehend angeführten Zeitpunkten zu
  erfolgen“, gefolgt von der Tabelle nach Baujahr (bis 1966: 31. Dezember 2007; 1967 bis 1976: 2008; 1977 bis 1983: 2009;
  1984 bis 1990: 2010; 1991 bis 1995: 2011; 1996 bis 1999: 2012; nach bestimmten Positionen der ÖNORM B 2454 umgebaute Aufzüge: 2012).
* **§ 22 Abs 6:** „Für Gefährdungssituationen, die bereits durch den Aufzugsprüfer oder die Aufzugsprüferin anlässlich der
  Überprüfung gemäß Abs. 3 festgestellt wurden, wird die Frist zur Erfüllung der erforderlichen Maßnahmen durch diese
  Sicherheitsprüfung nicht erstreckt.“
* **§ 22 Abs 9:** „hat der Aufzugsprüfer oder die Aufzugsprüferin nach Setzung einer Nachfrist von zwei Monaten die Behörde
  schriftlich zu verständigen“.

## Annahmen und Lesarten

1. **Führungsneigung.** Ob die Bedingung ‚um mehr als 15 Grad geneigt‘ nur lit c oder auch lit a und b erfasst, ist aus dem
   Satzbau nicht eindeutig; bei lit a und b ohne die Neigung ist die Antwort `offen`.
2. **Umbauzeile.** Ob die Zeile für umgebaute Aufzüge der Baujahrzeile vorgeht oder neben ihr gilt (dann bindet bei
   ‚spätestens‘ die frühere), sagt der Text nicht: `pruefungRechtzeitig` antwortet für umgebaute Aufzüge nur, wo beide Lesarten
   übereinstimmen. `fristAbs4` gibt für sie die Umbauzeile.
3. **Baujahr ab 2000.** Die Tabelle nennt kein Datum (`none`); ob eine Prüfpflicht aus Abs 4 Satz 1 ohne Zeitpunkt besteht, ist
   nicht entschieden.
4. **Ende an einem freien Tag.** ‚Längstens bis‘ und die Fristen nach Monaten: ob ein freier Tag das Ende verschiebt, ordnet der
   Text nicht an; dazwischen `offen` (`Grundlagen.Fristende`).
5. **Abs 5 Satz 2** (Sicherheitsprüfung im Zeitraum des Abs 3 erfüllt Abs 3): Was der ‚Zeitraum gemäß Abs. 3‘ ist, lässt der Text offen
   (nur die erste regelmäßige Überprüfung oder auch die fünf Jahre danach); sicher `ja` nur bis zu dieser Überprüfung.

## Geltungsbeginn

Die Zeitpunkte des Abs 4 liegen zwischen 2007 und 2012 und sind heute alle abgelaufen. Der Text enthält keine Übergangsregel zu § 22
in der Novelle LGBl. Nr. 28/2023 (§ 26 nennt andere Bestimmungen). Aufzüge nach dem II. Abschnitt der ASV 1996 sind ausgenommen.

## Rechtsprechung

LVwG Wien 3. November 2017, VGW-011/030/33336/2014 (ECLI:AT:LVWGWI:2017:VGW.011.030.33336.2014): Die Verständigung nach
§ 22 Abs 9 setzt das Vorliegen eines Mangels voraus; ein Straferkenntnis gegen einen Aufzugsprüfer wurde aufgehoben, weil ein
Mangel zum Tatzeitraum nicht festgestellt war. Das Modell macht den Mangel zur Voraussetzung (`verstaendigung_nur_mit_mangel`).
Abfragen im RIS (Vwgh und Lvwg, Entscheidungstexte, Suchworte zu Aufzug und Sicherheitsprüfung): keine weitere Entscheidung zu
§ 22.

## Befunde

* Die Fristen nach Abs 4 sind mit steigendem Baujahr nie früher.
* Eine Sicherheitsprüfung kann eine bereits laufende Frist aus Abs 3 nur verkürzen, nie verlängern.

## Nicht modelliert

* § 22 Abs 1 (Maßnahmen bei Änderungen), Abs 7 (geänderte Maßnahmen der Prüfstelle), Abs 5 Satz 1 (Mehrfachbeauftragung).
* Wer die Prüfstelle ist (Abs 4 lit a und b), der Prüfbericht und seine Hinterlegung.
* Die Verantwortung nach Abs 8 als Tatbestand einer Strafe (dazu `WrAufzG.Betrieb.strafrahmen`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 22 Wiener Aufzugsgesetz 2006 (Sicherheitsprüfung, Maßnahmenfristen, Verständigung) | `fristAbs4_monoton`, `massnahmenFrist_nie_spaeter`, `verstaendigung_nur_mit_mangel`

namespace AustrianLawLean.WrAufzG.Sicherheitspruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Anwendungsbereich (§ 22 Abs 2) -/

/-- Zweck nach § 22 Abs 2 Z 1 lit a bis c. `gueterBetretbarGesteuert`: betretbarer Fahrkorb mit Steuerung im Inneren, nur zur
    Güterbeförderung (lit c). -/
inductive Zweck where
  | personen
  | personenUndGueter
  | gueterBetretbarGesteuert
  | sonstige
  deriving DecidableEq, Repr

/-- § 22 Abs 2: bestehende, in Betrieb befindliche Aufzüge mit Fahrkorb zwischen festgelegten Ebenen, an starren Führungen mit mehr
    als 15 Grad Neigung, die nicht nach dem II. Abschnitt der ASV 1996 in Verkehr gebracht wurden. -/
def erfasst (inBetrieb zwischenEbenenMitFahrkorb : Bool) (zweck : Zweck) (starreFuehrungenNeigung : Option Nat)
    (nachAsv1996 : Bool) : Wertung :=
  if !inBetrieb || !zwischenEbenenMitFahrkorb || nachAsv1996 then .nein
  else match zweck with
    | .sonstige => .nein
    | .gueterBetretbarGesteuert => if starreFuehrungenNeigung.any (15 < ·) then .ja else .nein
    | _ => if starreFuehrungenNeigung.any (15 < ·) then .ja else .offen

/-! ## Zeitpunkte der Sicherheitsprüfung (§ 22 Abs 4) -/

/-- § 22 Abs 4: spätester Tag der Sicherheitsprüfung. `umgebaut`: nach den genannten Positionen der ÖNORM B 2454 umgebaut (Lesart 2).
    `none`: Baujahr ab 2000 und nicht umgebaut (Lesart 3). -/
def fristAbs4 (baujahr : Nat) (umgebaut : Bool) : Option Datum :=
  if umgebaut then some ⟨2012, 12, 31⟩
  else if baujahr ≤ 1966 then some ⟨2007, 12, 31⟩
  else if baujahr ≤ 1976 then some ⟨2008, 12, 31⟩
  else if baujahr ≤ 1983 then some ⟨2009, 12, 31⟩
  else if baujahr ≤ 1990 then some ⟨2010, 12, 31⟩
  else if baujahr ≤ 1995 then some ⟨2011, 12, 31⟩
  else if baujahr ≤ 1999 then some ⟨2012, 12, 31⟩
  else none

/-- War bzw. ist eine Sicherheitsprüfung am Tag `tag` noch rechtzeitig? `offen` auch ohne Zeitpunkt der Tabelle und, bei
    umgebauten Aufzügen, wo Umbau- und Baujahrzeile verschieden antworten (Lesart 2). -/
def pruefungRechtzeitig (baujahr : Nat) (umgebaut : Bool) (tag : Datum) : Wertung :=
  match fristAbs4 baujahr umgebaut with
  | none => .offen
  | some f =>
    let w := rechtzeitigMitOderOhneVerschiebung f tag
    match fristAbs4 baujahr false with
    | some g => if rechtzeitigMitOderOhneVerschiebung g tag = w then w else .offen
    | none => w

/-! ## Maßnahmenfristen (§ 22 Abs 3 und 6) -/

/-- Risikostufen des Abs 6. -/
inductive Risiko where
  | hoch
  | mittel
  | niedrig
  deriving DecidableEq, Repr

/-- § 22 Abs 6: Frist ab der Sicherheitsprüfung: hoch 5 Jahre, mittel 10 Jahre, niedrig ohne Kalenderfrist (nächste Modernisierung
    oder Änderung). -/
def fristAbs6 (pruefung : Datum) : Risiko → Option Datum
  | .hoch => some (pruefung.plusMonate 60)
  | .mittel => some (pruefung.plusMonate 120)
  | .niedrig => none

/-- § 22 Abs 3 und 6 letzter Satz: die maßgebliche Kalenderfrist einer Gefährdungssituation. `abs3` ist der Tag der Überprüfung nach
    Abs 3, wenn die Situation dabei festgestellt wurde (Frist 5 Jahre danach); `sicherheit` die Sicherheitsprüfung mit Risikostufe.
    Ist die Situation in beiden festgestellt, gilt die frühere Frist („wird die Frist … nicht erstreckt“). -/
def massnahmenFrist (abs3 : Option Datum) (sicherheit : Option (Datum × Risiko)) : Option Datum :=
  match abs3.map (·.plusMonate 60), sicherheit.bind (fun p => fristAbs6 p.1 p.2) with
  | some a, some s => some (if a.le s then a else s)
  | some a, none => some a
  | none, s => s

/-- § 22 Abs 5 Satz 2: erfüllt die Sicherheitsprüfung auch die Überprüfung nach Abs 3? Sicher für eine Prüfung nach
    Inkrafttreten bis zur ersten regelmäßigen Überprüfung (Lesart 5); sonst `offen`. -/
def erfuelltAbs3 (nachInkrafttreten : Bool) (sicherheitspruefung ersteUeberpruefung : Datum) : Wertung :=
  if nachInkrafttreten && sicherheitspruefung.le ersteUeberpruefung then .ja else .offen

/-! ## Verständigung der Behörde (§ 22 Abs 9) -/

/-- Lage des Aufzugsprüfers bei einer überschrittenen Frist oder unzureichend durchgeführten Maßnahme. -/
inductive Verstaendigung where
  /-- Kein Mangel: keine Verständigungspflicht (LVwG Wien VGW-011/030/33336/2014). -/
  | keine
  /-- Mangel, noch keine Nachfrist gesetzt. -/
  | nachfristSetzen
  | nachfristLaeuft
  /-- Ende der Nachfrist zwischen rechnerischem und verschobenem Tag, oder in der Nachfrist nachgerüstet. -/
  | offen
  | behoerdeVerstaendigen
  deriving DecidableEq, Repr

/-- § 22 Abs 9 Satz 2. `mangel`: Frist nicht eingehalten oder Maßnahmen unzureichend. `nachfrist`: Tag, an dem die zweimonatige
    Nachfrist gesetzt wurde. Wird innerhalb der Nachfrist nachgerüstet, sagt der Text nichts Ausdrückliches (`offen`; *Lesart*:
    die Nachfrist spricht dafür, dass dann nicht zu verständigen ist). -/
def verstaendigung (mangel behobenInNachfrist : Bool) (nachfrist : Option Datum) (heute : Datum) : Verstaendigung :=
  if !mangel then .keine
  else if behobenInNachfrist then .offen
  else match nachfrist with
    | none => .nachfristSetzen
    | some n =>
      match rechtzeitigMitOderOhneVerschiebung (n.plusMonate 2) heute with
      | .ja => .nachfristLaeuft
      | .offen => .offen
      | .nein => .behoerdeVerstaendigen

/-! ## Sperre nach § 13 Abs 3 Z 6 -/

/-- § 13 Abs 3 Z 6: Grund, wenn ein von § 22 erfasster Aufzug (`erfasst`) der vorgesehenen Sicherheitsprüfung nicht unterzogen
    wurde oder die Maßnahmen nicht fristgerecht durchgeführt wurden. `none`, wenn offen ist, ob § 22 gilt, oder wenn die Tabelle
    für eine ausstehende Prüfung keinen Zeitpunkt nennt. -/
def sperrgrundZ6 (erfasst : Wertung) (baujahr : Nat) (umgebaut pruefungDurchgefuehrt fristenEingehalten : Bool) :
    Option (List Betrieb.Sperrgrund) :=
  match erfasst with
  | .nein => some []
  | .offen => none
  | .ja =>
    if !fristenEingehalten then some [.sicherheitspruefung]
    else if pruefungDurchgefuehrt then some []
    else (fristAbs4 baujahr umgebaut).map fun _ => [.sicherheitspruefung]

/-! ## Sätze -/

/-- Ein späteres Baujahr hat nie einen früheren Zeitpunkt (ohne Umbau, soweit beide einen haben). -/
theorem fristAbs4_monoton (a b : Nat) (f g : Datum) (h : a ≤ b) (ha : fristAbs4 a false = some f) (hb : fristAbs4 b false = some g) :
    f.toTag ≤ g.toTag := by
  have key : ∀ n d, fristAbs4 n false = some d →
      (n ≤ 1966 ∧ d = ⟨2007, 12, 31⟩) ∨ (1966 < n ∧ n ≤ 1976 ∧ d = ⟨2008, 12, 31⟩) ∨ (1976 < n ∧ n ≤ 1983 ∧ d = ⟨2009, 12, 31⟩) ∨
      (1983 < n ∧ n ≤ 1990 ∧ d = ⟨2010, 12, 31⟩) ∨ (1990 < n ∧ n ≤ 1995 ∧ d = ⟨2011, 12, 31⟩) ∨ (1995 < n ∧ n ≤ 1999 ∧ d = ⟨2012, 12, 31⟩) := by
    intro n d hn
    unfold fristAbs4 at hn
    simp only [Bool.false_eq_true, ite_false] at hn
    repeat' split at hn
    all_goals first | cases hn | injection hn with hn; subst hn
    all_goals simp_all <;> omega
  have v1 : (Datum.mk 2007 12 31).toTag ≤ (Datum.mk 2008 12 31).toTag := by decide +kernel
  have v2 : (Datum.mk 2008 12 31).toTag ≤ (Datum.mk 2009 12 31).toTag := by decide +kernel
  have v3 : (Datum.mk 2009 12 31).toTag ≤ (Datum.mk 2010 12 31).toTag := by decide +kernel
  have v4 : (Datum.mk 2010 12 31).toTag ≤ (Datum.mk 2011 12 31).toTag := by decide +kernel
  have v5 : (Datum.mk 2011 12 31).toTag ≤ (Datum.mk 2012 12 31).toTag := by decide +kernel
  rcases key a f ha with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
    rcases key b g hb with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
    omega

/-- Mit Überprüfung nach Abs 3 ist die maßgebliche Frist, was immer die Sicherheitsprüfung ergibt, nie später (nach dem
    Datumsschlüssel) als die fünf Jahre aus Abs 3. -/
theorem massnahmenFrist_nie_spaeter (u : Datum) (s : Option (Datum × Risiko)) (f : Datum) (h : massnahmenFrist (some u) s = some f) :
    f.le (u.plusMonate 60) = true := by
  unfold massnahmenFrist at h
  simp only [Option.map_some] at h
  have hrefl : (u.plusMonate 60).le (u.plusMonate 60) = true := by simp [Datum.le]
  split at h
  · rename_i x y hx _
    injection hx with hx
    subst hx
    injection h with h
    split at h
    · subst h; exact hrefl
    · rename_i hle
      subst h
      simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle ⊢
      omega
  · rename_i x hx _
    injection hx with hx
    injection h with h
    subst hx h
    exact hrefl
  · rename_i hx
    cases hx

/-- Ohne Mangel nie eine Verständigungspflicht, was immer mit der Nachfrist ist. -/
theorem verstaendigung_nur_mit_mangel (b : Bool) (n : Option Datum) (t : Datum) : verstaendigung false b n t = .keine := by
  simp [verstaendigung]

/-! ## Beispiele: Nicht-Leerheit und Grenzen -/

example : erfasst true true .personen (some 90) false = .ja := by decide
example : erfasst true true .personenUndGueter (some 16) false = .ja := by decide
example : erfasst true true .personen (some 15) false = .offen := by decide
example : erfasst true true .gueterBetretbarGesteuert (some 90) false = .ja := by decide
example : erfasst true true .gueterBetretbarGesteuert (some 15) false = .nein := by decide
example : erfasst true true .sonstige (some 90) false = .nein := by decide
example : erfasst true true .personen (some 90) true = .nein := by decide
example : erfasst false true .personen (some 90) false = .nein := by decide
example : erfasst true false .personen (some 90) false = .nein := by decide
example : erfasst true true .personen none false = .offen := by decide
example : erfasst true true .gueterBetretbarGesteuert none false = .nein := by decide

example : fristAbs4 1950 false = some ⟨2007, 12, 31⟩ := by decide
example : fristAbs4 1966 false = some ⟨2007, 12, 31⟩ := by decide
example : fristAbs4 1967 false = some ⟨2008, 12, 31⟩ := by decide
example : fristAbs4 1976 false = some ⟨2008, 12, 31⟩ := by decide
example : fristAbs4 1977 false = some ⟨2009, 12, 31⟩ := by decide
example : fristAbs4 1983 false = some ⟨2009, 12, 31⟩ := by decide
example : fristAbs4 1984 false = some ⟨2010, 12, 31⟩ := by decide
example : fristAbs4 1990 false = some ⟨2010, 12, 31⟩ := by decide
example : fristAbs4 1991 false = some ⟨2011, 12, 31⟩ := by decide
example : fristAbs4 1995 false = some ⟨2011, 12, 31⟩ := by decide
example : fristAbs4 1996 false = some ⟨2012, 12, 31⟩ := by decide
example : fristAbs4 1999 false = some ⟨2012, 12, 31⟩ := by decide
example : fristAbs4 2000 false = none := by decide
example : fristAbs4 1950 true = some ⟨2012, 12, 31⟩ := by decide
example := fristAbs4_monoton 1966 1967 _ _ (by decide) (rfl : fristAbs4 1966 false = some _) (rfl : fristAbs4 1967 false = some _)

/-- 31. Dezember 2011 ist ein Samstag: der 2. Jänner 2012 (Montag) ist offen, der 3. zu spät. -/
example : pruefungRechtzeitig 1995 false ⟨2011, 12, 31⟩ = .ja := by decide +kernel
example : pruefungRechtzeitig 1995 false ⟨2012, 1, 2⟩ = .offen := by decide +kernel
example : pruefungRechtzeitig 1995 false ⟨2012, 1, 3⟩ = .nein := by decide +kernel
/-- Nach einem Umbau nach ÖNORM: bis Ende 2011 rechtzeitig, im Juni 2012 hängt es an der Lesart, 2013 zu spät. -/
example : pruefungRechtzeitig 1995 true ⟨2011, 6, 1⟩ = .ja := by decide +kernel
example : pruefungRechtzeitig 1995 true ⟨2012, 6, 1⟩ = .offen := by decide +kernel
example : pruefungRechtzeitig 1995 true ⟨2013, 1, 3⟩ = .nein := by decide +kernel
example : pruefungRechtzeitig 2001 true ⟨2012, 6, 1⟩ = .ja := by decide +kernel
example : pruefungRechtzeitig 2001 false ⟨2026, 1, 1⟩ = .offen := by decide +kernel

example : massnahmenFrist none (some (⟨2009, 3, 2⟩, .hoch)) = some ⟨2014, 3, 2⟩ := by decide
example : massnahmenFrist none (some (⟨2009, 3, 2⟩, .mittel)) = some ⟨2019, 3, 2⟩ := by decide
example : massnahmenFrist none (some (⟨2009, 3, 2⟩, .niedrig)) = none := by decide
example : massnahmenFrist (some ⟨2007, 5, 2⟩) (some (⟨2009, 3, 2⟩, .hoch)) = some ⟨2012, 5, 2⟩ := by decide
example : massnahmenFrist (some ⟨2007, 5, 2⟩) (some (⟨2009, 3, 2⟩, .niedrig)) = some ⟨2012, 5, 2⟩ := by decide
example : massnahmenFrist (some ⟨2010, 5, 3⟩) (some (⟨2008, 3, 3⟩, .hoch)) = some ⟨2013, 3, 3⟩ := by decide
example : massnahmenFrist none none = none := by decide
example := massnahmenFrist_nie_spaeter ⟨2007, 5, 2⟩ (some (⟨2009, 3, 2⟩, .hoch)) ⟨2012, 5, 2⟩ (by decide)

example : erfuelltAbs3 true ⟨2007, 5, 2⟩ ⟨2007, 5, 2⟩ = .ja := by decide
example : erfuelltAbs3 true ⟨2007, 5, 3⟩ ⟨2007, 5, 2⟩ = .offen := by decide
example : erfuelltAbs3 false ⟨2000, 5, 2⟩ ⟨2007, 5, 2⟩ = .offen := by decide

example : verstaendigung true false none ⟨2012, 8, 2⟩ = .nachfristSetzen := by decide +kernel
example : verstaendigung true false (some ⟨2026, 3, 2⟩) ⟨2026, 5, 2⟩ = .nachfristLaeuft := by decide +kernel
/-- Zwei Monate nach dem 2. März 2026: Samstag, 2. Mai; der Montag danach ist offen. -/
example : verstaendigung true false (some ⟨2026, 3, 2⟩) ⟨2026, 5, 4⟩ = .offen := by decide +kernel
example : verstaendigung true false (some ⟨2026, 3, 2⟩) ⟨2026, 5, 5⟩ = .behoerdeVerstaendigen := by decide +kernel
example : verstaendigung true true (some ⟨2026, 3, 2⟩) ⟨2026, 6, 1⟩ = .offen := by decide +kernel
example : verstaendigung false false (some ⟨2026, 3, 2⟩) ⟨2027, 1, 1⟩ = .keine := verstaendigung_nur_mit_mangel _ _ _

example : sperrgrundZ6 .ja 1980 false true true = some [] := by decide
example : sperrgrundZ6 .ja 1980 false false true = some [.sicherheitspruefung] := by decide
example : sperrgrundZ6 .ja 1980 false true false = some [.sicherheitspruefung] := by decide
example : sperrgrundZ6 .ja 2005 false false true = none := by decide
example : sperrgrundZ6 .nein 1980 false false false = some [] := by decide
example : sperrgrundZ6 .offen 1980 false false false = none := by decide
example : (sperrgrundZ6 .ja 1980 false false true).bind (Betrieb.sperre ⟨2026, 1, 15⟩ · .nein) = some .sofortZuSperren := by decide

end AustrianLawLean.WrAufzG.Sicherheitspruefung
