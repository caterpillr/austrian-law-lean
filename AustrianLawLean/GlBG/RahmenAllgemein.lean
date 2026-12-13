import AustrianLawLean.GlBG.Rechtsfolgen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Rechtsfolgen der Diskriminierung: Rahmen, Belästigung und Beweislast für alle Eingaben (§ 12 Abs 1, 5, 11, 12 GlBG)

Fassung: wie `GlBG.Rechtsfolgen` (RIS, geltende Fassung am 11. Dezember 2026; § 12 `NOR40151376`, § 26 `NOR40151382`, jeweils in Kraft seit 1. 8. 2013).
Dieses Modul zitiert keinen neuen Gesetzestext; die Wortlaute der Absätze 1, 5, 11 und 12 stehen im Kopf von `GlBG.Rechtsfolgen`.

`GlBG.Rechtsfolgen` prüft die Grenzen an einzelnen Beträgen (`einstellung_grenzen`: 2 000 Euro Monatsentgelt, `aufstieg_grenzen`: 300 Euro Entgeltdifferenz).
Hier stehen dieselben Grenzen als Aussagen **für jedes Monatsentgelt und jeden Betrag**:

* **Z 1 und Z 2 genau an der Grenze** (`einstellung_z1_gdw`, `einstellung_z2_gdw`, `aufstieg_z1_gdw`, `aufstieg_z2_gdw`): Der Betrag ist im Rahmen genau dann, wenn er mindestens zwei Monatsentgelte (drei Monatsdifferenzen) bzw. höchstens 500 Euro beträgt; „nicht im Rahmen“ genau darunter bzw. darüber.
* **Z 1 geht vor** (`einstellung_z1_vor`, `aufstieg_z1_vor`): Hätte die Person die Stelle erhalten, ist der Rahmen unabhängig davon, ob der Arbeitgeber die Z 2 nachweist.
* **Wo Z 1 und Z 2 sich nicht überschneiden** (`z1_z2_ueberschneiden_gdw`, `z1_z2_aufstieg_ueberschneiden_gdw`): Ein Betrag, der zugleich die Z 1 erfüllt und die Z 2 nicht überschreitet, existiert genau bis zu einem Monatsentgelt von 250 Euro (Einstellung) bzw. einer Monatsdifferenz von 166,66 Euro in ganzen Cent (Aufstieg; genau 500/3 Euro, bei ganzen Cent also 16 666). Das ist eine Rechnung des Modells; das Gesetz sagt nichts über das Verhältnis beider Ziffern.
* **Belästigung** (`belaestigung_entschaedigung_im_rahmen`, `belaestigung_monoton`, `belaestigung_gdw_angemessen`): Die Rechnung `entschaedigungBelaestigung` liegt immer im Rahmen `belaestigung .ja`, sinkt nie, wenn der angemessene Betrag steigt (unter 1 000 Euro bleibt sie gleich), und ist genau ab 1 000 Euro gleich dem angemessenen Betrag.
* **Offen und Schnittstelle** (`einstellung_offen_gdw`, `einstellung_monoton`, `beweislast_monoton`, `beweislast_exakt`): `einstellung`, `aufstieg` und `beweislast` verfeinern monoton; der Offen-Ausgang ist bei `einstellung`, `aufstieg` und `beweislast` exakt (`einstellung_exakt`, `aufstieg_exakt`, `beweislast_exakt`; `Grundlagen.WertungSchnittstelle`).
* **Beweislast** (`beweislast_festgestellt_gdw`, `beweislast_nichtFestgestellt_gdw`): festgestellt genau dann, wenn glaubhaft gemacht und der Gegenbeweis gescheitert; nicht festgestellt genau dann, wenn nicht glaubhaft gemacht oder der Gegenbeweis gelungen.

## Befund

* **Korrektur an `GlBG.Rechtsfolgen.beweislast` (Verhältnis zur Wertungsregel „Feststehend schlägt offen“):** Ist der Gegenbeweis des Beklagten gelungen (`beklagterBeweist = .ja`), steht die Diskriminierung nicht fest, gleich ob die Glaubhaftmachung noch offen ist: Sie ist entweder nicht erfolgt (Abs 12 Satz 1) oder durch den Gegenbeweis entkräftet (Satz 2). Die frühere Fassung gab bei `.offen .ja` `.offen` zurück, obwohl beide Verfeinerungen `nichtFestgestellt` ergeben; `beweislast_exakt` konnte so nicht bewiesen werden. Der Satz `beweislast_ausgaenge` in `GlBG.Rechtsfolgen` ist angepasst.
  **Annahme:** Das gilt für das Modell der Beweislast in zwei Stufen (Glaubhaftmachung, Gegenbeweis), wie es in `GlBG.Rechtsfolgen.beweislast` steht; ob ein Gericht den Gegenbeweis ohne vorherige Glaubhaftmachung überhaupt prüft, ist nicht modelliert (Reading).

## Nicht modelliert

* Die Höhe der Entschädigung im Einzelnen (Abs 14), Mehrfachdiskriminierung (Abs 13), Beendigung: wie in `GlBG.Rechtsfolgen`.
* Die Rundung von Monatsentgelten auf Cent und die Frage, was „Monatsentgelt“ umfasst: Der Aufrufer gibt es in Cent an.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.RahmenAllgemein

open Grundlagen.Wertung
open Rechtsfolgen
open Grundlagen.WertungSchnittstelle

/-! ## Der Rahmen und der Betrag -/

/-- Hilfssatz (ausgewiesen: entfaltet `imRahmen`). Der Betrag ist beim Rahmen „mindestens `m`“ im Rahmen genau dann, wenn er mindestens `m` ist, und nicht im Rahmen genau dann, wenn er darunter liegt (§ 12 Abs 1 Z 1, Abs 5 Z 1, Abs 11). -/
theorem imRahmen_mindestens (m b : Nat) :
    (imRahmen (.mindestens m) b = .ja ↔ m ≤ b) ∧ (imRahmen (.mindestens m) b = .nein ↔ b < m) := by
  unfold imRahmen
  by_cases h : m ≤ b <;> simp [h, Wertung.ofBool] <;> omega

/-- Hilfssatz (ausgewiesen: entfaltet `imRahmen`). Der Betrag ist beim Rahmen „höchstens `h`“ im Rahmen genau dann, wenn er höchstens `h` ist, und nicht im Rahmen genau dann, wenn er darüber liegt (§ 12 Abs 1 Z 2, Abs 5 Z 2). -/
theorem imRahmen_hoechstens (h b : Nat) :
    (imRahmen (.hoechstens h) b = .ja ↔ b ≤ h) ∧ (imRahmen (.hoechstens h) b = .nein ↔ h < b) := by
  unfold imRahmen
  by_cases hb : b ≤ h <;> simp [hb, Wertung.ofBool] <;> omega

/-- **Z 1 der Einstellung für jedes Monatsentgelt:** Hätte die Person die Stelle erhalten, ist ein Betrag genau dann im Rahmen, wenn er mindestens zwei Monatsentgelte beträgt; darunter ist er `nein`.
    Das gilt unabhängig davon, ob die Z 2 nachgewiesen ist. -/
theorem einstellung_z1_gdw (nur : Wertung) (me b : Nat) :
    (imRahmen (einstellung .ja nur me) b = .ja ↔ 2 * me ≤ b) ∧ (imRahmen (einstellung .ja nur me) b = .nein ↔ b < 2 * me) := by
  cases nur <;> exact imRahmen_mindestens (2 * me) b

/-- Ausgewiesen (entfaltet die Reihenfolge der Fälle in `einstellung`, Modellkonvention: Z 1 geht vor, siehe `GlBG.Rechtsfolgen`). Der Rahmen bei „Stelle erhalten“ hängt nicht vom Nachweis der Z 2 ab. -/
theorem einstellung_z1_vor (n n' : Wertung) (me : Nat) : einstellung .ja n me = einstellung .ja n' me := by
  cases n <;> cases n' <;> rfl

/-- **Z 2 der Einstellung für jedes Monatsentgelt:** Ist die Stelle nicht zu erhalten gewesen und der Nachweis der Z 2 geführt, ist ein Betrag genau dann im Rahmen, wenn er höchstens 500 Euro
    (50 000 Cent) beträgt; die Höhe des Monatsentgelts spielt keine Rolle. -/
theorem einstellung_z2_gdw (me b : Nat) :
    (imRahmen (einstellung .nein .ja me) b = .ja ↔ b ≤ 50000) ∧ (imRahmen (einstellung .nein .ja me) b = .nein ↔ 50000 < b) :=
  imRahmen_hoechstens 50000 b

/-- **Z 1 des Aufstiegs für jede Entgeltdifferenz:** mindestens drei Monatsdifferenzen (§ 12 Abs 5 Z 1). -/
theorem aufstieg_z1_gdw (nur : Wertung) (d b : Nat) :
    (imRahmen (aufstieg .ja nur d) b = .ja ↔ 3 * d ≤ b) ∧ (imRahmen (aufstieg .ja nur d) b = .nein ↔ b < 3 * d) := by
  cases nur <;> exact imRahmen_mindestens (3 * d) b

/-- Ausgewiesen (entfaltet die Reihenfolge der Fälle in `aufstieg`, Modellkonvention). Der Rahmen bei „wäre aufgestiegen“ hängt nicht vom Nachweis der Z 2 ab. -/
theorem aufstieg_z1_vor (n n' : Wertung) (d : Nat) : aufstieg .ja n d = aufstieg .ja n' d := by
  cases n <;> cases n' <;> rfl

/-- **Z 2 des Aufstiegs für jede Entgeltdifferenz:** höchstens 500 Euro (§ 12 Abs 5 Z 2). -/
theorem aufstieg_z2_gdw (d b : Nat) :
    (imRahmen (aufstieg .nein .ja d) b = .ja ↔ b ≤ 50000) ∧ (imRahmen (aufstieg .nein .ja d) b = .nein ↔ 50000 < b) :=
  imRahmen_hoechstens 50000 b

/-- Es gibt einen Betrag, der die Z 1 der Einstellung erfüllt und die Z 2 nicht überschreitet, genau bis zu einem Monatsentgelt von 250 Euro (25 000 Cent). Von 250,01 Euro an schließen sich beide
    Ziffern gegenseitig aus. (Rechnung des Modells.) -/
theorem z1_z2_ueberschneiden_gdw (me : Nat) :
    (∃ b, imRahmen (einstellung .ja .nein me) b = .ja ∧ imRahmen (einstellung .nein .ja me) b = .ja) ↔ me ≤ 25000 := by
  constructor
  · rintro ⟨b, h1, h2⟩
    have := (einstellung_z1_gdw .nein me b).1.1 h1
    have := (einstellung_z2_gdw me b).1.1 h2
    omega
  · intro h
    exact ⟨2 * me, (einstellung_z1_gdw .nein me _).1.2 (Nat.le_refl _), (einstellung_z2_gdw me _).1.2 (by omega)⟩

/-- Beim Aufstieg überschneiden sich Z 1 und Z 2 genau bis zu einer Monatsdifferenz von 16 666 Cent (in ganzen Cent; exakt wäre die Grenze 500/3 = 166,666… Euro); ab 166,67 Euro (drei Monate: 500,01 Euro) nicht mehr. -/
theorem z1_z2_aufstieg_ueberschneiden_gdw (d : Nat) :
    (∃ b, imRahmen (aufstieg .ja .nein d) b = .ja ∧ imRahmen (aufstieg .nein .ja d) b = .ja) ↔ d ≤ 16666 := by
  constructor
  · rintro ⟨b, h1, h2⟩
    have := (aufstieg_z1_gdw .nein d b).1.1 h1
    have := (aufstieg_z2_gdw d b).1.1 h2
    omega
  · intro h
    exact ⟨3 * d, (aufstieg_z1_gdw .nein d _).1.2 (Nat.le_refl _), (aufstieg_z2_gdw d _).1.2 (by omega)⟩

/-- Beispiele zu beiden Sätzen, an beiden Seiten der Grenze: 250 Euro Monatsentgelt (zwei Monate: genau 500 Euro) überschneiden sich, 250,01 Euro nicht; 166,66 Euro Differenz (drei Monate: 499,98 Euro)
    überschneiden sich, 166,67 Euro (500,01 Euro) nicht. -/
example :
    imRahmen (einstellung .ja .nein 25000) 50000 = .ja ∧ imRahmen (einstellung .nein .ja 25000) 50000 = .ja ∧
    imRahmen (einstellung .ja .nein 25001) 50002 = .ja ∧ imRahmen (einstellung .nein .ja 25001) 50002 = .nein ∧
    imRahmen (einstellung .ja .nein 25001) 50001 = .nein ∧
    imRahmen (aufstieg .ja .nein 16666) 49998 = .ja ∧ imRahmen (aufstieg .nein .ja 16666) 49998 = .ja ∧
    imRahmen (aufstieg .ja .nein 16667) 50001 = .ja ∧ imRahmen (aufstieg .nein .ja 16667) 50001 = .nein := by
  decide

/-! ## Belästigung -/

/-- Die Entschädigung bei Belästigung liegt für jeden angemessenen Betrag im Rahmen `belaestigung .ja` (§ 12 Abs 11 Satz 2): Rechnung und Rahmen sind miteinander verträglich. -/
theorem belaestigung_entschaedigung_im_rahmen (angemessen : Nat) :
    imRahmen (belaestigung .ja) (entschaedigungBelaestigung angemessen) = .ja := by
  unfold imRahmen belaestigung entschaedigungBelaestigung mindestbetragBelaestigungCent
  have h : 100000 ≤ max angemessen 100000 := by omega
  simp [h, Wertung.ofBool]

/-- Ein höherer angemessener Betrag ergibt nie eine niedrigere Entschädigung. -/
theorem belaestigung_monoton (a a' : Nat) (h : a ≤ a') :
    entschaedigungBelaestigung a ≤ entschaedigungBelaestigung a' := by
  unfold entschaedigungBelaestigung
  omega

/-- Die Entschädigung ist genau dann der angemessene Betrag, wenn dieser mindestens 1 000 Euro beträgt; darunter ist sie 1 000 Euro, also höher. -/
theorem belaestigung_gdw_angemessen (a : Nat) :
    (entschaedigungBelaestigung a = a ↔ mindestbetragBelaestigungCent ≤ a) ∧
    (a < mindestbetragBelaestigungCent → entschaedigungBelaestigung a = mindestbetragBelaestigungCent) := by
  unfold entschaedigungBelaestigung
  constructor <;> omega

/-- Ausgewiesen (entfaltet `belaestigung` und `imRahmen`). Besteht der Nachteil nur in einer Vermögenseinbuße, nennt das Gesetz keinen Mindestbetrag: kein Betrag ist „im Rahmen“ oder „außerhalb“, die Antwort ist `offen` (nicht `nein`). -/
theorem belaestigung_nur_vermoegen_offen (b : Nat) : imRahmen (belaestigung .nein) b = .offen := rfl

/-- Beispiel zu `belaestigung_gdw_angemessen`: Bei 999,99 Euro angemessen sind es 1 000 Euro, bei 1 000,00 und 1 500,00 Euro bleibt es beim angemessenen Betrag. -/
example : entschaedigungBelaestigung 99999 = 100000 ∧ entschaedigungBelaestigung 100000 = 100000 ∧ entschaedigungBelaestigung 150000 = 150000 := by decide

/-! ## Der Offen-Ausgang -/

instance : Verfeinerbar Rahmen := Verfeinerbar.flach Rahmen.offen
instance : Verfeinerbar Rechtsfolgen.Ausgang := Verfeinerbar.flach Rechtsfolgen.Ausgang.offen

/-- `einstellung` ist genau dann offen, wenn die Frage, ob die Stelle zu erhalten gewesen wäre, offen ist oder sie zu verneinen ist und der Nachweis der Z 2 offen bleibt. -/
theorem einstellung_offen_gdw (h n : Wertung) (me : Nat) :
    einstellung h n me = .offen ↔ (h = .offen ∨ (h = .nein ∧ n = .offen)) := by
  cases h <;> cases n <;> simp [einstellung]

/-- Genau so `aufstieg`. -/
theorem aufstieg_offen_gdw (h n : Wertung) (d : Nat) :
    aufstieg h n d = .offen ↔ (h = .offen ∨ (h = .nein ∧ n = .offen)) := by
  cases h <;> cases n <;> simp [aufstieg]

/-- **Monotonie von `einstellung`** (Schnittstelle `Grundlagen.WertungSchnittstelle`): Entscheidet man eine offene Wertung, ändert sich nichts Entschiedenes. -/
theorem einstellung_monoton (me : Nat) :
    Monoton (fun p : Wertung × Wertung => einstellung p.1 p.2 me) := by
  rintro ⟨h, n⟩ ⟨h', n'⟩ ⟨hh, hn⟩
  change Wertung.Verfeinert h h' at hh
  change Wertung.Verfeinert n n' at hn
  show _ = Rahmen.offen ∨ _ = _
  cases h <;> cases h' <;> cases n <;> cases n' <;> simp_all [Wertung.Verfeinert, einstellung]

/-- **Monotonie von `aufstieg`.** -/
theorem aufstieg_monoton (d : Nat) :
    Monoton (fun p : Wertung × Wertung => aufstieg p.1 p.2 d) := by
  rintro ⟨h, n⟩ ⟨h', n'⟩ ⟨hh, hn⟩
  change Wertung.Verfeinert h h' at hh
  change Wertung.Verfeinert n n' at hn
  show _ = Rahmen.offen ∨ _ = _
  cases h <;> cases h' <;> cases n <;> cases n' <;> simp_all [Wertung.Verfeinert, aufstieg]


/-- **Exaktheit von `einstellung`:** Ist der Rahmen offen, gibt es zwei Verfeinerungen mit entschiedenen, verschiedenen Rahmen. -/
theorem einstellung_exakt (me : Nat) :
    Exakt (fun p : Wertung × Wertung => einstellung p.1 p.2 me) := by
  rintro ⟨h, n⟩ ho
  have hf : einstellung h n me = .offen := Decidable.of_not_not ho
  rw [einstellung_offen_gdw] at hf
  cases h <;> cases n <;> simp at hf <;>
    first
    | (refine ⟨(Wertung.ja, Wertung.ja), (Wertung.nein, Wertung.ja), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, einstellung]; done)
    | (refine ⟨(Wertung.ja, Wertung.nein), (Wertung.nein, Wertung.nein), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, einstellung]; done)
    | (refine ⟨(Wertung.ja, Wertung.nein), (Wertung.nein, Wertung.ja), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, einstellung]; done)
    | (refine ⟨(Wertung.nein, Wertung.ja), (Wertung.nein, Wertung.nein), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, einstellung]; done)

/-- **Exaktheit von `aufstieg`:** Ist der Rahmen offen, gibt es zwei Verfeinerungen mit entschiedenen, verschiedenen Rahmen. -/
theorem aufstieg_exakt (d : Nat) :
    Exakt (fun p : Wertung × Wertung => aufstieg p.1 p.2 d) := by
  rintro ⟨h, n⟩ ho
  have hf : aufstieg h n d = .offen := Decidable.of_not_not ho
  rw [aufstieg_offen_gdw] at hf
  cases h <;> cases n <;> simp at hf <;>
    first
    | (refine ⟨(Wertung.ja, Wertung.ja), (Wertung.nein, Wertung.ja), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, aufstieg]; done)
    | (refine ⟨(Wertung.ja, Wertung.nein), (Wertung.nein, Wertung.nein), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, aufstieg]; done)
    | (refine ⟨(Wertung.ja, Wertung.nein), (Wertung.nein, Wertung.ja), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, aufstieg]; done)
    | (refine ⟨(Wertung.nein, Wertung.ja), (Wertung.nein, Wertung.nein), ?_, ?_, ?_, ?_, ?_⟩ <;> simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, aufstieg]; done)

/-! ## Beweislast (§ 12 Abs 12 Satz 1 und 2) -/

/-- **Festgestellt genau dann, wenn** die Diskriminierung glaubhaft gemacht und der Gegenbeweis gescheitert ist (beide Wertungen entschieden). -/
theorem beweislast_festgestellt_gdw (a b : Wertung) :
    beweislast a b = .festgestellt ↔ (a = .ja ∧ b = .nein) := by
  cases a <;> cases b <;> simp [beweislast]

/-- **Nicht festgestellt genau dann, wenn** die Diskriminierung nicht glaubhaft gemacht ist oder der Gegenbeweis gelungen ist. -/
theorem beweislast_nichtFestgestellt_gdw (a b : Wertung) :
    beweislast a b = .nichtFestgestellt ↔ (a = .nein ∨ b = .ja) := by
  cases a <;> cases b <;> simp [beweislast]

/-- **Offen genau dann, wenn** beides nicht feststeht: Weder steht ein Ausschluss fest (nicht glaubhaft, Gegenbeweis gelungen) noch die Feststellung. -/
theorem beweislast_offen_gdw (a b : Wertung) :
    beweislast a b = .offen ↔ (a ≠ .nein ∧ b ≠ .ja ∧ ¬ (a = .ja ∧ b = .nein)) := by
  cases a <;> cases b <;> simp [beweislast]

/-- **Monotonie von `beweislast`:** Wer eine offene Wertung entscheidet, ändert keinen entschiedenen Ausgang. -/
theorem beweislast_monoton :
    Monoton (fun p : Wertung × Wertung => beweislast p.1 p.2) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  change Wertung.Verfeinert a a' at ha
  change Wertung.Verfeinert b b' at hb
  show _ = Rechtsfolgen.Ausgang.offen ∨ _ = _
  cases a <;> cases a' <;> cases b <;> cases b' <;> simp_all [Wertung.Verfeinert, beweislast]

/-- **Exaktheit von `beweislast`:** Ist der Ausgang offen, gibt es zwei Verfeinerungen mit entschiedenen, verschiedenen Ausgängen. Offen heißt hier wirklich: Es hängt an der offenen Wertung. -/
theorem beweislast_exakt : Exakt (fun p : Wertung × Wertung => beweislast p.1 p.2) := by
  rintro ⟨a, b⟩ ho
  have h : beweislast a b = .offen := Decidable.of_not_not ho
  rw [beweislast_offen_gdw] at h
  obtain ⟨h1, h2, h3⟩ := h
  cases a <;> cases b <;>
    first | exact absurd rfl h1 | exact absurd rfl h2 | exact absurd ⟨rfl, rfl⟩ h3 | skip
  · refine ⟨(Wertung.ja, Wertung.ja), (Wertung.ja, Wertung.nein), ?_, ?_, ?_, ?_, ?_⟩ <;>
      first | (simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, beweislast]; done) | skip
  · refine ⟨(Wertung.nein, Wertung.nein), (Wertung.ja, Wertung.nein), ?_, ?_, ?_, ?_, ?_⟩ <;>
      first | (simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, beweislast]; done) | skip
  · refine ⟨(Wertung.nein, Wertung.nein), (Wertung.ja, Wertung.nein), ?_, ?_, ?_, ?_, ?_⟩ <;>
      first | (simp [Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert, beweislast]; done) | skip

/-- Beispiel zu Offen, Feststehend und Verfeinerung: Ist die Glaubhaftmachung offen, aber der Gegenbeweis gelungen, ist die Diskriminierung nicht festgestellt (nicht `offen`); ist er gescheitert, bleibt es offen. -/
example : beweislast .offen .ja = .nichtFestgestellt ∧ beweislast .offen .nein = .offen ∧ beweislast .offen .offen = .offen := by decide

end AustrianLawLean.GlBG.RahmenAllgemein
