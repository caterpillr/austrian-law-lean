import AustrianLawLean.EisbG.Verhalten

/-!
# Eisenbahnkreuzungen: Sätze für alle Eingaben (§§ 96, 97, 99 EisbKrV 2012)

Dieses Modul ergänzt `EisbG.Verhalten` um Aussagen, die dort nur an einzelnen Werten geprüft sind (`decide` an Grenzfällen). Hier steht jede Aussage für **alle** Eingaben: alle Zeichen,
alle Abstände, alle Gewichte, alle Längen und Höhen. Der Wortlaut der Bestimmungen, ihre Dokumentnummern (§ 96 `NOR40140540`, § 97 `NOR40280415`, § 99 `NOR40140543`, Fassung des
Moduls `EisbG.Verhalten` vom 10. Dezember 2026) und die Rechtsprechung (VwGH Ra 2022/03/0229, ECLI:AT:VWGH:2023:RA2022030229.L01) stehen im Kopf von `EisbG.Verhalten`; dieses Modul
zitiert keinen neuen Wortlaut und verändert keine Definition. Es trifft keine Aussage über das, was das Gesetz nicht sagt.

## Was bewiesen ist

* **Gebot (§ 99 Abs 1 und 2):** `gebot` ist genau dann `weiterfahren`, wenn das Zeichen das gelbe Licht ist, das Anhalten nicht mehr sicher möglich ist und das Fahrzeug noch nicht auf der Kreuzung steht
  (`gebot_weiterfahren_gdw`); `anhalten` genau dann, wenn es ein Zeichen gibt, das Fahrzeug nicht auf der Kreuzung steht und nicht der Gelb-Fall vorliegt (`gebot_anhalten_gdw`). Gibt es ein Zeichen
  und steht das Fahrzeug schon auf der Kreuzung, ist das Gebot nie `anhalten` oder `weiterfahren` (`gebot_auf_kreuzung`, reine Entfaltung der Definition). Ist `anhalten` geboten, bleibt es geboten, wenn ein sicheres Anhalten
  möglich ist (`gebot_anhalten_bleibt`; über die übrigen Gebote sagt der Satz nichts).
* **Rechtsprechung gegen Wortlaut (Ra 2022/03/0229, Lesart nach Annahme 6 des Moduls `EisbG.Verhalten`):** `gebotNachRechtsprechung` weicht vom Wortlautmodell `gebot` genau in einem Fall ab:
  erstes Zeichen, Signal außer Gelb, Anhalten nicht mehr möglich, Fahrzeug noch nicht auf der Kreuzung (`rechtsprechung_weicht_ab_gdw`). Die Abweichung geht nur in eine Richtung: aus `anhalten` wird `weiterfahren`,
  nie umgekehrt (`rechtsprechung_nie_strenger`).
* **Haltepunkt (§ 97 Abs 4):** Gibt es mindestens eine Markierung, gibt es einen Haltepunkt (`haltepunkt_isSome_gdw`); er liegt für jede vorhandene Markierung mindestens so weit vom Gleis wie diese
  (`haltepunkt_fernste_ueberall`), für Andreaskreuz, Lichtzeichen und Bewachungsorgan mindestens 3 m (`haltepunkt_mindestens_3m`) und ist die Lage der Haltelinie oder des Schrankenbaums oder das Maximum aus Lage und 3 m bei den übrigen Markierungen
  (`haltepunkt_ist_eine_marke`). Das ist die Lesart „je nachdem, was sie zuerst erreichen“ als „die vom Gleis am weitesten entfernte“ (Lesart des Moduls `EisbG.Verhalten`).
* **100 m vorher anhalten (§ 97 Abs 5):** für Lkw genau bei mehr als 7 500 kg und den drei übrigen Voraussetzungen (`haltepflicht_lkw_gdw`), monoton im Gewicht (`haltepflicht_lkw_mono`); Pkw und andere nie
  (`haltepflicht_sonstiges`); ohne eine der drei Tatsachen nie (`haltepflicht_braucht_tatsachen`).
* **Länge und Höhe (§ 96 Abs 2 und 3):** `uebersetzen` ist genau dann ein Verbotsfall, wenn die Länge 20 m übersteigt oder bei Oberleitung die Höhe 4,00 m (`uebersetzen_verbot_gdw`); die Zustimmung
  ändert nur, welcher Verbotsfall es ist (`uebersetzen_zustimmung`), und macht aus einem Nicht-Verbotsfall keinen (`uebersetzen_zustimmung_kein_verbot`); längere und höhere Fahrzeuge bleiben Verbotsfälle (`uebersetzen_mono_laenge`, `uebersetzen_mono_hoehe`); ohne Oberleitung zählt die Höhe nie
  (`uebersetzen_ohne_oberleitung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbG.VerhaltenAllaussagen

open AustrianLawLean.EisbG.Verhalten

/-! ## Gebot bei Zeichen (§ 99 Abs 1 und 2) -/

/-- § 99 Abs 2 (reine Entfaltung der Definition `gebot`): Wer schon auf der Kreuzung steht, bekommt, wenn es ein Zeichen gibt, nie das Gebot anzuhalten oder weiterzufahren; es gilt das Verlassen (Z 1 bis 4) oder nichts (`nichtGeregelt`). Für jedes Zeichen
    und jeden Wert von `sicheresAnhaltenMoeglich`. -/
theorem gebot_auf_kreuzung (z : Zeichen) (m : Bool) :
    gebot (some z) m true = (if verlassenBeiZeichen z then Gebot.kreuzungRaschVerlassen else Gebot.nichtGeregelt) := by
  simp [gebot]

/-- § 99 Abs 1 Satz 2: `weiterfahren` kommt in `gebot` genau im Fall des gelben Lichts vor, wenn ein sicheres Anhalten nicht mehr möglich ist und das Fahrzeug nicht schon auf der Kreuzung steht. Alle Eingaben. -/
theorem gebot_weiterfahren_gdw (z : Option Zeichen) (m s : Bool) :
    gebot z m s = .weiterfahren ↔ z = some .gelbesLicht ∧ m = false ∧ s = false := by
  cases z with
  | none => simp [gebot]
  | some z =>
    cases z <;> cases m <;> cases s <;> simp [gebot, verlassenBeiZeichen]

/-- § 99 Abs 1 Satz 1: `anhalten` kommt in `gebot` genau vor, wenn es ein Zeichen gibt, das Fahrzeug nicht auf der Kreuzung steht und nicht der Gelb-Fall mit unmöglichem Anhalten vorliegt. Alle Eingaben. -/
theorem gebot_anhalten_gdw (z : Option Zeichen) (m s : Bool) :
    gebot z m s = .anhalten ↔
      ∃ z', z = some z' ∧ s = false ∧ ¬ (z' = .gelbesLicht ∧ m = false) := by
  cases z with
  | none => simp [gebot]
  | some z =>
    cases z <;> cases m <;> cases s <;> simp [gebot, verlassenBeiZeichen]

/-- Wenn nach § 99 Abs 1 das Anhalten geboten ist, bleibt es geboten, sobald ein sicheres Anhalten möglich ist: Mehr Möglichkeit zum Anhalten macht das Gebot nie milder. Alle Eingaben. -/
theorem gebot_anhalten_bleibt (z : Option Zeichen) (s : Bool) (h : gebot z false s = .anhalten) :
    gebot z true s = .anhalten := by
  rw [gebot_anhalten_gdw] at h ⊢
  obtain ⟨z', hz, hs, _⟩ := h
  exact ⟨z', hz, hs, by simp⟩

/-- Außer beim gelben Licht gibt es nie `weiterfahren`: Für jedes andere Zeichen ist das Gebot beim Annähern (nicht auf der Kreuzung) immer `anhalten`, gleichgültig ob ein sicheres Anhalten möglich ist. Das ist die
    Wortlautlesart; die Spannung zu Ra 2022/03/0229 steht in `rechtsprechung_weicht_ab_gdw`. -/
theorem gebot_ausser_gelb_anhalten (z : Zeichen) (hz : z ≠ .gelbesLicht) (m : Bool) :
    gebot (some z) m false = .anhalten := by
  rw [gebot_anhalten_gdw]
  exact ⟨z, rfl, rfl, fun h => hz h.1⟩

/-- **Beispiel zu `gebot_weiterfahren_gdw` und `gebot_ausser_gelb_anhalten`:** Gelb ohne sicheres Anhalten: weiterfahren; Gelb mit sicherem Anhalten und rot blinkendes Licht ohne: anhalten. -/
example : gebot (some .gelbesLicht) false false = .weiterfahren ∧ gebot (some .gelbesLicht) true false = .anhalten ∧
    gebot (some .rotBlinkendesLicht) false false = .anhalten := by
  decide

/-- **Satz (Rechtsprechung gegen Wortlaut):** Das Gebot nach Ra 2022/03/0229 (`gebotNachRechtsprechung`) unterscheidet sich vom Gebot nach dem Wortlaut (`gebot`) genau dann, wenn es ein Zeichen gibt, das ein Signal
    (`istSignal`) außer dem gelben Licht ist, es das erste Zeichen ist, ein sicheres Anhalten nicht mehr möglich ist und das Fahrzeug noch nicht auf der Kreuzung steht. In allen anderen Fällen (jedes Zeichen, jede Belegung
    der drei Tatsachen) stimmen beide überein. Lesart: auf welche Zeichen der Rechtssatz bezogen wird, ist Annahme 6 des Moduls `EisbG.Verhalten`. -/
theorem rechtsprechung_weicht_ab_gdw (z : Option Zeichen) (e m s : Bool) :
    gebotNachRechtsprechung z e m s ≠ gebot z m s ↔
      ∃ z', z = some z' ∧ istSignal z' = true ∧ z' ≠ .gelbesLicht ∧ e = true ∧ m = false ∧ s = false := by
  cases z with
  | none => simp [gebotNachRechtsprechung]
  | some z =>
    cases z <;> cases e <;> cases m <;> cases s <;>
      simp [gebotNachRechtsprechung, gebot, istSignal, verlassenBeiZeichen]

/-- Die Rechtsprechung macht das Gebot nie strenger als der Wortlaut: Weicht `gebotNachRechtsprechung` von `gebot` ab, dann verlangt der Wortlaut `anhalten` und die Rechtsprechung `weiterfahren`. Alle Eingaben. -/
theorem rechtsprechung_nie_strenger (z : Option Zeichen) (e m s : Bool)
    (h : gebotNachRechtsprechung z e m s ≠ gebot z m s) :
    gebot z m s = .anhalten ∧ gebotNachRechtsprechung z e m s = .weiterfahren := by
  obtain ⟨z', hz, hsig, hne, he, hm, hs⟩ := (rechtsprechung_weicht_ab_gdw z e m s).1 h
  subst hz hs hm he
  exact ⟨gebot_ausser_gelb_anhalten z' hne false, by simp [gebotNachRechtsprechung, hsig]⟩

/-- **Beispiel zu `rechtsprechung_weicht_ab_gdw`:** Rotlicht als erstes Zeichen, Anhalten nicht mehr möglich: Wortlaut `anhalten`, Rechtsprechung `weiterfahren`; ist es nicht das erste Zeichen, stimmen beide überein. -/
example : gebot (some .rotesLicht) false false = .anhalten ∧
    gebotNachRechtsprechung (some .rotesLicht) true false false = .weiterfahren ∧
    gebotNachRechtsprechung (some .rotesLicht) false false false = .anhalten := by
  decide

/-! ## Halteabstand vor der Kreuzung (§ 97 Abs 4) -/

/-- Gibt es mindestens eine Markierung, gibt es einen Haltepunkt, und umgekehrt: Der Haltepunkt fehlt (`none`) genau dann, wenn keine der fünf Markierungen vorhanden ist. -/
theorem haltepunkt_isSome_gdw (m : Haltemarken) :
    (haltepunkt m).isSome = true ↔
      (m.haltelinie.isSome ∨ m.andreaskreuz.isSome ∨ m.lichtzeichen.isSome ∨ m.schrankenbaum.isSome ∨ m.bewachung.isSome) = true := by
  obtain ⟨a, b, c, d, e⟩ := m
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [haltepunkt, abstand]

/-- Jede vorhandene Markierung wird eingehalten: Der Haltepunkt ist mindestens so weit vom Gleis entfernt wie jede vorhandene Markierung (ohne Mindestabstand ihre Lage, bei Andreaskreuz, Lichtzeichen und Bewachung die größere
    Zahl aus Lage und 300 cm). Für alle Abstände und alle Belegungen der fünf Markierungen. -/
theorem haltepunkt_fernste_ueberall (m : Haltemarken) :
    (∀ d, m.haltelinie = some d → ∃ p, haltepunkt m = some p ∧ d ≤ p) ∧
    (∀ d, m.andreaskreuz = some d → ∃ p, haltepunkt m = some p ∧ max d 300 ≤ p) ∧
    (∀ d, m.lichtzeichen = some d → ∃ p, haltepunkt m = some p ∧ max d 300 ≤ p) ∧
    (∀ d, m.schrankenbaum = some d → ∃ p, haltepunkt m = some p ∧ d ≤ p) ∧
    (∀ d, m.bewachung = some d → ∃ p, haltepunkt m = some p ∧ max d 300 ≤ p) := by
  obtain ⟨a, b, c, d, e⟩ := m
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp [haltepunkt, abstand] <;> omega

/-- § 97 Abs 4 Z 2, 3 und 5: Ist ein Andreaskreuz, ein Lichtzeichen oder ein Bewachungsorgan vorhanden, beträgt der Halteabstand mindestens 3 m (300 cm), gleichgültig wo das Zeichen steht und welche anderen
    Markierungen es gibt. -/
theorem haltepunkt_mindestens_3m (m : Haltemarken)
    (h : m.andreaskreuz.isSome = true ∨ m.lichtzeichen.isSome = true ∨ m.bewachung.isSome = true) :
    ∃ p, haltepunkt m = some p ∧ 300 ≤ p := by
  obtain ⟨a, b, c, d, e⟩ := m
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp [haltepunkt, abstand] at h ⊢ <;> omega

/-- Der Haltepunkt ist der Abstand einer vorhandenen Markierung (nichts Erfundenes): Ist `p` der Haltepunkt, dann ist `p` die Lage der Haltelinie oder des Schrankenbaums, oder das Maximum aus Lage und 300 cm bei Andreaskreuz,
    Lichtzeichen oder Bewachungsorgan. -/
theorem haltepunkt_ist_eine_marke (m : Haltemarken) (p : Nat) (h : haltepunkt m = some p) :
    m.haltelinie = some p ∨ m.schrankenbaum = some p ∨
    (∃ d, m.andreaskreuz = some d ∧ p = max d 300) ∨ (∃ d, m.lichtzeichen = some d ∧ p = max d 300) ∨
    (∃ d, m.bewachung = some d ∧ p = max d 300) := by
  obtain ⟨a, b, c, d, e⟩ := m
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp [haltepunkt, abstand] at h ⊢ <;> omega

/-- **Beispiel zu `haltepunkt_mindestens_3m` und `haltepunkt_fernste_ueberall`:** Ein Lichtzeichen 1,20 m vor dem Gleis und ein Schrankenbaum 2 m davor: Der Haltepunkt liegt bei 3 m (nicht 1,20 m und nicht 2 m);
    kommt eine Haltelinie 6 m vor dem Gleis dazu, bei 6 m. -/
example : haltepunkt ⟨none, none, some 120, some 200, none⟩ = some 300 ∧
    haltepunkt ⟨some 600, none, some 120, some 200, none⟩ = some 600 := by
  decide

/-! ## Lkw über 7,5 t (§ 97 Abs 5) -/

/-- § 97 Abs 5, Lkw, Sattelkraftfahrzeug und selbstfahrende Arbeitsmaschine: Die Pflicht besteht genau dann, wenn das höchste zulässige Gesamtgewicht mehr als 7 500 kg beträgt und die Straße außerhalb des Ortsgebiets liegt,
    die Kreuzung gesichert ist und das Haltgebot rechtzeitig erkennbar ist. Für jedes Gewicht. -/
theorem haltepflicht_lkw_gdw (g : Nat) (a s e : Bool) :
    haltepflicht100m (.lkwSattelOderArbeitsmaschine g) a s e = true ↔ 7500 < g ∧ a = true ∧ s = true ∧ e = true := by
  cases a <;> cases s <;> cases e <;> simp [haltepflicht100m]

/-- Ein schwereres Fahrzeug hat die Pflicht, wenn ein leichteres sie hat (sonst gleiche Umstände). Für alle Gewichte. -/
theorem haltepflicht_lkw_mono (g g' : Nat) (a s e : Bool) (hg : g ≤ g')
    (h : haltepflicht100m (.lkwSattelOderArbeitsmaschine g) a s e = true) :
    haltepflicht100m (.lkwSattelOderArbeitsmaschine g') a s e = true := by
  rw [haltepflicht_lkw_gdw] at h ⊢
  obtain ⟨h1, h2, h3, h4⟩ := h
  exact ⟨by omega, h2, h3, h4⟩

/-- Zugmaschinen, Fuhrwerke und Motorkarren: Die Pflicht hängt nur an den drei Tatsachen, nicht am Gewicht. -/
theorem haltepflicht_zugmaschine_gdw (a s e : Bool) :
    haltepflicht100m .zugmaschineFuhrwerkMotorkarren a s e = true ↔ a = true ∧ s = true ∧ e = true := by
  cases a <;> cases s <;> cases e <;> simp [haltepflicht100m]

/-- Andere Fahrzeuge (zum Beispiel Pkw) haben die Pflicht des § 97 Abs 5 nie, unter allen Umständen (reine Entfaltung der Definition `haltepflicht100m`). -/
theorem haltepflicht_sonstiges (a s e : Bool) : haltepflicht100m .sonstiges a s e = false := by
  simp [haltepflicht100m]

/-- Ohne eine der drei Tatsachen (außerhalb des Ortsgebiets, gesicherte Kreuzung, rechtzeitig erkennbares Haltgebot) besteht die Pflicht für kein Fahrzeug. -/
theorem haltepflicht_braucht_tatsachen (f : Fahrzeug) (a s e : Bool)
    (h : haltepflicht100m f a s e = true) : a = true ∧ s = true ∧ e = true := by
  cases f <;> cases a <;> cases s <;> cases e <;> simp_all [haltepflicht100m]

/-- **Beispiel:** Ein Lkw mit 12 000 kg und ein Traktor haben die Pflicht außerhalb des Ortsgebiets an der gesicherten Kreuzung mit erkennbarem Halt, ein Lkw mit 3 500 kg und ein Pkw nicht. -/
example : haltepflicht100m (.lkwSattelOderArbeitsmaschine 12000) true true true = true ∧
    haltepflicht100m .zugmaschineFuhrwerkMotorkarren true true true = true ∧
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 3500) true true true = false ∧
    haltepflicht100m .sonstiges true true true = false := by
  decide

/-! ## Länge und Höhe beim Übersetzen (§ 96 Abs 2 und 3) -/

/-- § 96 Abs 2: `uebersetzen` ist genau dann kein Verbotsfall (`keinVerbotNachAbs2`), wenn die Länge höchstens 20 m beträgt und, bei einer Kreuzung mit Oberleitung, die Höhe höchstens 4,00 m. Für alle Längen und Höhen
    (in cm), mit und ohne Oberleitung, mit und ohne Zustimmung. -/
theorem uebersetzen_verbot_gdw (l h : Nat) (o z : Bool) :
    uebersetzen l h o z ≠ .keinVerbotNachAbs2 ↔ 2000 < l ∨ (o = true ∧ 400 < h) := by
  cases o <;> cases z <;> unfold uebersetzen <;> split <;> simp_all <;> omega

/-- § 96 Abs 3: Die Zustimmung ändert nur, welcher Verbotsfall vorliegt, nie ob einer vorliegt: Im Verbotsfall ist das Ergebnis mit Zustimmung `mitZustimmung`, ohne sie `verbotenOhneZustimmung`. -/
theorem uebersetzen_zustimmung (l h : Nat) (o : Bool) (hv : 2000 < l ∨ (o = true ∧ 400 < h)) :
    uebersetzen l h o true = .mitZustimmung ∧ uebersetzen l h o false = .verbotenOhneZustimmung := by
  have : (decide (2000 < l) || (o && decide (400 < h))) = true := by
    cases o <;> simp_all
  simp [uebersetzen, this]

/-- § 96 Abs 3, Gegenstück: Liegt kein Verbotsfall vor (Länge höchstens 20 m und bei Oberleitung Höhe höchstens 4,00 m), ändert auch die Zustimmung daran nichts: mit und ohne sie `keinVerbotNachAbs2`. -/
theorem uebersetzen_zustimmung_kein_verbot (l h : Nat) (o : Bool) (hv : ¬ (2000 < l ∨ (o = true ∧ 400 < h))) :
    uebersetzen l h o true = .keinVerbotNachAbs2 ∧ uebersetzen l h o false = .keinVerbotNachAbs2 := by
  have h1 := uebersetzen_verbot_gdw l h o true
  have h2 := uebersetzen_verbot_gdw l h o false
  exact ⟨Classical.byContradiction fun hc => hv (h1.1 hc), Classical.byContradiction fun hc => hv (h2.1 hc)⟩

/-- Ein längeres Fahrzeug bleibt ein Verbotsfall, wenn ein kürzeres (gleiche Höhe, Oberleitung, Zustimmung) einer ist. Für alle Längen. -/
theorem uebersetzen_mono_laenge (l l' h : Nat) (o z : Bool) (hl : l ≤ l')
    (hv : uebersetzen l h o z ≠ .keinVerbotNachAbs2) : uebersetzen l' h o z ≠ .keinVerbotNachAbs2 := by
  rw [uebersetzen_verbot_gdw] at hv ⊢
  rcases hv with hv | ⟨ho, hv⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨ho, hv⟩

/-- Ein höheres Fahrzeug bleibt ein Verbotsfall, wenn ein niedrigeres (gleiche Länge, Oberleitung, Zustimmung) einer ist. Für alle Höhen. -/
theorem uebersetzen_mono_hoehe (l h h' : Nat) (o z : Bool) (hh : h ≤ h')
    (hv : uebersetzen l h o z ≠ .keinVerbotNachAbs2) : uebersetzen l h' o z ≠ .keinVerbotNachAbs2 := by
  rw [uebersetzen_verbot_gdw] at hv ⊢
  rcases hv with hv | ⟨ho, hv⟩
  · exact Or.inl hv
  · exact Or.inr ⟨ho, by omega⟩

/-- § 96 Abs 2 Z 2: Ohne Oberleitung zählt die Höhe nie: Zwei Fahrzeuge gleicher Länge, die sich nur in der Höhe unterscheiden, werden gleich beurteilt. Für alle Höhen. -/
theorem uebersetzen_ohne_oberleitung (l h h' : Nat) (z : Bool) :
    uebersetzen l h false z = uebersetzen l h' false z := by
  simp [uebersetzen]

/-- **Beispiel zu `uebersetzen_verbot_gdw` und `uebersetzen_ohne_oberleitung`:** Ein Fahrzeug von 18,50 m Länge und 4,30 m Höhe: mit Oberleitung ein Verbotsfall (ohne Zustimmung `verbotenOhneZustimmung`), ohne Oberleitung nicht. -/
example : uebersetzen 1850 430 true false = .verbotenOhneZustimmung ∧ uebersetzen 1850 430 true true = .mitZustimmung ∧
    uebersetzen 1850 430 false false = .keinVerbotNachAbs2 := by
  decide

/-- **Weitere Beispiele:** keine Markierung: kein Haltepunkt; Schrankenbaum 1,50 m vor dem Gleis allein: 1,50 m. Zu `gebot_auf_kreuzung`: Wer bei sich senkenden Schranken schon auf der Kreuzung steht, bekommt
    nichts geregelt, bei rotierenden Warnsignalen das Verlassen. Zu `haltepflicht_braucht_tatsachen`: Ein schwerer Lkw ohne eine der drei Tatsachen hat die Pflicht nicht. Zu `haltepflicht_lkw_mono`: 8 000 und 20 000 kg.
    Zu `uebersetzen_verbot_gdw` und `uebersetzen_mono_laenge`: 21 m sind ein Verbotsfall, 22 m auch; zu `uebersetzen_ohne_oberleitung`: 4,30 m und 3,00 m ohne Oberleitung gleich beurteilt;
    zu `gebot_anhalten_bleibt`: rot blinkendes Licht ohne und mit sicherem Anhalten: anhalten. -/
example : haltepunkt ⟨none, none, none, none, none⟩ = none ∧ haltepunkt ⟨none, none, none, some 150, none⟩ = some 150 ∧
    gebot (some .schrankenSenkenSich) true true = .nichtGeregelt ∧ gebot (some .rotierendesWarnsignal) true true = .kreuzungRaschVerlassen ∧
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 12000) false true true = false ∧
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 12000) true false true = false ∧
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 12000) true true false = false ∧
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 8000) true true true = true ∧
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 20000) true true true = true ∧
    uebersetzen 2100 300 false false = .verbotenOhneZustimmung ∧ uebersetzen 2200 300 false false = .verbotenOhneZustimmung ∧
    uebersetzen 1850 430 false false = uebersetzen 1850 300 false false ∧
    uebersetzen 1900 380 true true = .keinVerbotNachAbs2 ∧
    gebot (some .rotBlinkendesLicht) false false = .anhalten ∧ gebot (some .rotBlinkendesLicht) true false = .anhalten := by
  decide

end AustrianLawLean.EisbG.VerhaltenAllaussagen
