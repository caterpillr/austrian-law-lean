import AustrianLawLean.FSG.Klassen

/-!
# Was deckt der Besitz einer Klasse? Allaussagen zu § 2 Abs 1 und 3 FSG (Ergänzung zu `FSG/Klassen.lean`)

Fassung: wie `FSG/Klassen.lean` (RIS, Führerscheingesetz, Gesetzesnummer 10012723, § 2; der Wortlaut von Abs 1 und Abs 3 und die
Dokumentnummern stehen im Kopf von `FSG/Klassen.lean`). Dieses Modul zitiert keinen neuen Gesetzestext und ändert keine Definition; es fügt **nur Sätze** hinzu.
Bewiesen wird eine Eigenschaft des Modells (`umfasst`, `inKlasse`, `deckt`), nicht eine eigene Aussage des Gesetzes.

`FSG/Klassen.lean` rechnet die Klassengrenzen an einzelnen Fahrzeugen nach (`decide`) und beweist die Schachtelung der Klassen und die Monotonie von
`deckt`. Es sagt selbst, dass ein Satz nur als Beispiel steht: Dass der Besitz von A2 ein von einem Fahrzeug mit mehr als doppelter Leistung abgeleitetes
11-kW-Motorrad über die Klasse A1 deckt, zeigt dort nur ein Beispiel, „nicht allgemein bewiesen“. Dieses Modul schließt die Lücke und beweist für **jedes** Fahrzeug
(alle Merkmale beliebig), was der Besitz **einer einzigen** Klasse deckt.

## Befunde

* **Der Besitz einer Kraftradklasse deckt genau die Klassen, die die Tabelle `umfasst` nennt (`deckt_a1_gdw`, `deckt_a2_gdw`, `deckt_a_gdw`):** Wer nur A1 besitzt, ist im
  Modell für ein Fahrzeug gedeckt, das in A1 oder in AM fällt; wer nur A2 besitzt, für eines in A2, A1 oder AM; wer nur A besitzt, für eines in A, A2, A1 oder AM. Weil `inKlasse .A` im Modell jedes Motorrad und jedes
  Dreirad umfasst (`a_deckt_jedes_motorrad`, `a_deckt_jedes_dreirad`), ist das für A jedes Kraftrad. Dass
  jede Klasse außer AM auch die Klasse AM umfasst (Z 7), steht schon in `FSG.Klassen.alle_umfassen_am`.
* **Die Lücke aus `FSG.Klassen` ist geschlossen (`a2_deckt_a1_fahrzeug`):** Jedes Fahrzeug der Klasse A1 ist durch den Besitz von A2 gedeckt, auch ein Motorrad, das die Grenzen der Klasse A1
  einhält (höchstens 125 ccm, 11 kW, 0,1 kW/kg), aber von einem Fahrzeug mit mehr als doppelter Leistung abgeleitet ist und deshalb selbst nicht in A2 fällt (`a2_abgeleitet_nur_ueber_a1`). Ein abgeleitetes Motorrad, das auch A1 nicht einhält, ist durch A2 nicht gedeckt. Die Lücke beruht nur darauf, dass A2 die Klasse A1 umfasst (Abs 3), nicht auf dem
  Fahrzeug.
* **Leistungsgrenzen des Besitzes (`a1_besitz_grenze`, `a2_besitz_grenze`):** Ein Motorrad mit mehr als 11 kW wird von A1 allein nie gedeckt, eines mit mehr als 35 kW von A2 allein nie; Klasse A
  deckt es immer (`a_deckt_jedes_motorrad`). Für Motorräder gilt eine Kette: was A1 deckt, deckt A2, was A2 deckt, deckt A (`kette_a1_a2_a`, die Implikationen); dass die Umkehrungen nicht gelten, zeigt nur das Beispiel nach `kette_a1_a2_a` (11 000, 11 001 und 35 001 W), kein Satz.
* **Kraftwagen (`deckt_b_kraftwagen`, `deckt_c1_kraftwagen`, `deckt_c_kraftwagen`, `deckt_d_kraftwagen`):** Für einen Kraftwagen deckt B genau die Klasse B (`inB`, höchstens 3500 kg und acht Plätze; ohne die
  Erweiterung des Abs 1a, die in `deckt` nicht eingebaut ist), C1 genau die Klasse C1, C genau die Klasse C (C1 liegt in C), D die Klassen D und D1. Insbesondere deckt C1 nie einen Kraftwagen über
  7500 kg (`c1_nie_ueber_7500`) und B nie einen über 3500 kg (`b_nie_ueber_3500`), wie schwer er auch ist.

**Lesart und Annahmen:** Die Sätze beruhen auf der Lesart von § 2 Abs 3 als einstufiger Tabelle (`umfasst`, siehe `FSG.Klassen`; für die sieben Klassen hier fällt sie mit dem transitiven Abschluss zusammen, weil Z 1, Z 4 und Z 7 die Stufen ausdrücklich nennen)
und darauf, dass die Deckung nur über eine Klasse geht, in die das Fahrzeug fällt (§ 1 Abs 3 Satz 1); keine Rechtsprechung. Die Fahrzeugmerkmale sind gegeben (`Fahrzeug`); Anhänger, die Erweiterung des Abs 1a, der Vorbehalt der Genehmigung und die Ausnahmen des § 1 Abs 3 Satz 2 ff sind wie in
`FSG.Klassen` nicht modelliert. „Besitz einer einzigen Klasse“ heißt die Liste `[k]`; für mehrere Klassen gilt `deckt_mono` (mehr Besitz deckt nie weniger), aber keine Gleichung.

## Rechtsprechung

Keine: Die Sätze sind Rechnung aus der Tabelle des Abs 3 und den Klassendefinitionen des Abs 1; zum Klassenumfang wurde im RIS keine VwGH-Rechtsprechung gefunden (Abfrage in `FSG.Klassen`).

## Nicht modelliert

* Alles, was `FSG.Klassen` „Nicht modelliert“ nennt (Anhänger, Genehmigungsvorbehalt, Abs 1a im Besitzvergleich, Sonderfälle des § 1 Abs 3 Satz 2 ff).
* Besitz mehrerer Klassen: `deckt_mono` gilt, die Gleichungen dieses Moduls aber nur für eine einzige Klasse; die Klasse D schaltet im Besitz Abs 3 Z 6 ein (`umfasst .CE .DE`), betrifft aber nicht die Sätze hier.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FSG.KlassenAllaussagen

open AustrianLawLean.FSG.Klassen

/-- Jede Klasse steht in `alleKlassen` (Hilfssatz zu `deckt`, das nur über diese Liste sucht). Ausgewiesen. -/
theorem mem_alleKlassen (k : Klasse) : k ∈ alleKlassen := by
  cases k <;> decide

/-- Der Besitz einer einzigen Klasse `k` deckt `f` genau dann, wenn eine Klasse `k'` existiert, die `k` umfasst und in die `f` fällt. Ausgewiesen: Entfaltung von `deckt` und
    `berechtigt` für die einelementige Liste (`[k].contains .D` ist der Besitz von D, der nur Abs 3 Z 6 einschaltet). -/
theorem deckt_einzel (k : Klasse) (f : Fahrzeug) :
    deckt [k] f = true ↔ ∃ k', umfasst k k' ([k].contains .D) = true ∧ inKlasse k' f = true := by
  unfold deckt berechtigt
  simp only [List.any_eq_true, List.mem_singleton, Bool.and_eq_true, exists_eq_left]
  constructor
  · rintro ⟨k', _, h1, h2⟩
    exact ⟨k', by simpa using h2, h1⟩
  · rintro ⟨k', h1, h2⟩
    exact ⟨k', mem_alleKlassen k', h2, by simpa using h1⟩

/-- § 2 Abs 3 (Tabelle `umfasst`) für den Besitz von A1: A1 selbst und AM. Ausgewiesen (Entfaltung der Tabelle). -/
theorem umfasst_a1 (k' : Klasse) :
    umfasst .A1 k' ([Klasse.A1].contains .D) = true ↔ (k' = .A1 ∨ k' = .AM) := by
  cases k' <;> decide

/-- Dasselbe für den Besitz von A2: A2, A1 und AM. -/
theorem umfasst_a2 (k' : Klasse) :
    umfasst .A2 k' ([Klasse.A2].contains .D) = true ↔ (k' = .A2 ∨ k' = .A1 ∨ k' = .AM) := by
  cases k' <;> decide

/-- Dasselbe für den Besitz von A: A, A2, A1 und AM. -/
theorem umfasst_a (k' : Klasse) :
    umfasst .A k' ([Klasse.A].contains .D) = true ↔ (k' = .A ∨ k' = .A2 ∨ k' = .A1 ∨ k' = .AM) := by
  cases k' <;> decide

/-- Dasselbe für den Besitz von B: B und AM. -/
theorem umfasst_b (k' : Klasse) :
    umfasst .B k' ([Klasse.B].contains .D) = true ↔ (k' = .B ∨ k' = .AM) := by
  cases k' <;> decide

/-- Dasselbe für den Besitz von C1: C1, F und AM. -/
theorem umfasst_c1 (k' : Klasse) :
    umfasst .C1 k' ([Klasse.C1].contains .D) = true ↔ (k' = .C1 ∨ k' = .F ∨ k' = .AM) := by
  cases k' <;> decide

/-- Dasselbe für den Besitz von C: C, C1, F und AM. -/
theorem umfasst_c (k' : Klasse) :
    umfasst .C k' ([Klasse.C].contains .D) = true ↔ (k' = .C ∨ k' = .C1 ∨ k' = .F ∨ k' = .AM) := by
  cases k' <;> decide

/-- Dasselbe für den Besitz von D: D, D1 und AM. -/
theorem umfasst_d (k' : Klasse) :
    umfasst .D k' ([Klasse.D].contains .D) = true ↔ (k' = .D ∨ k' = .D1 ∨ k' = .AM) := by
  cases k' <;> decide

/-- **Befund (für jedes Fahrzeug):** Der Besitz von A1 allein deckt ein Fahrzeug genau dann, wenn es in A1 oder in AM fällt (§ 2 Abs 3 Z 2: A2 umfasst A1, aber nicht umgekehrt;
    Z 7: jede Klasse außer AM umfasst AM). -/
theorem deckt_a1_gdw (f : Fahrzeug) :
    deckt [.A1] f = true ↔ (inKlasse .A1 f = true ∨ inKlasse .AM f = true) := by
  rw [deckt_einzel]
  constructor
  · rintro ⟨k', h1, h2⟩
    rcases (umfasst_a1 k').1 h1 with rfl | rfl
    · exact Or.inl h2
    · exact Or.inr h2
  · rintro (h | h)
    · exact ⟨.A1, (umfasst_a1 _).2 (Or.inl rfl), h⟩
    · exact ⟨.AM, (umfasst_a1 _).2 (Or.inr rfl), h⟩

/-- **Befund (für jedes Fahrzeug):** Der Besitz von A2 allein deckt ein Fahrzeug genau dann, wenn es in A2, A1 oder AM fällt (§ 2 Abs 3 Z 2, Z 7). -/
theorem deckt_a2_gdw (f : Fahrzeug) :
    deckt [.A2] f = true ↔ (inKlasse .A2 f = true ∨ inKlasse .A1 f = true ∨ inKlasse .AM f = true) := by
  rw [deckt_einzel]
  constructor
  · rintro ⟨k', h1, h2⟩
    rcases (umfasst_a2 k').1 h1 with rfl | rfl | rfl
    · exact Or.inl h2
    · exact Or.inr (Or.inl h2)
    · exact Or.inr (Or.inr h2)
  · rintro (h | h | h)
    · exact ⟨.A2, (umfasst_a2 _).2 (Or.inl rfl), h⟩
    · exact ⟨.A1, (umfasst_a2 _).2 (Or.inr (Or.inl rfl)), h⟩
    · exact ⟨.AM, (umfasst_a2 _).2 (Or.inr (Or.inr rfl)), h⟩

/-- **Befund (für jedes Fahrzeug):** Der Besitz von A allein deckt ein Fahrzeug genau dann, wenn es in A, A2, A1 oder AM fällt (§ 2 Abs 3 Z 1, Z 7). -/
theorem deckt_a_gdw (f : Fahrzeug) :
    deckt [.A] f = true ↔
      (inKlasse .A f = true ∨ inKlasse .A2 f = true ∨ inKlasse .A1 f = true ∨ inKlasse .AM f = true) := by
  rw [deckt_einzel]
  constructor
  · rintro ⟨k', h1, h2⟩
    rcases (umfasst_a k').1 h1 with rfl | rfl | rfl | rfl
    · exact Or.inl h2
    · exact Or.inr (Or.inl h2)
    · exact Or.inr (Or.inr (Or.inl h2))
    · exact Or.inr (Or.inr (Or.inr h2))
  · rintro (h | h | h | h)
    · exact ⟨.A, (umfasst_a _).2 (Or.inl rfl), h⟩
    · exact ⟨.A2, (umfasst_a _).2 (Or.inr (Or.inl rfl)), h⟩
    · exact ⟨.A1, (umfasst_a _).2 (Or.inr (Or.inr (Or.inl rfl))), h⟩
    · exact ⟨.AM, (umfasst_a _).2 (Or.inr (Or.inr (Or.inr rfl))), h⟩

/-- **Befund (schließt die Lücke aus `FSG.Klassen`, für jedes Fahrzeug):** Was in die Klasse A1 fällt, deckt der Besitz von A2, auch wenn das Fahrzeug selbst nicht in A2 fällt (§ 2 Abs 3 Z 2). -/
theorem a2_deckt_a1_fahrzeug (f : Fahrzeug) (h : inKlasse .A1 f = true) : deckt [.A2] f = true :=
  (deckt_a2_gdw f).2 (Or.inr (Or.inl h))

/-- Der Fall, der in `FSG.Klassen` nur als Beispiel stand: Ein Motorrad der Klasse A1, das von einem Fahrzeug mit mehr als doppelter Leistung abgeleitet ist, fällt nicht in A2
    (§ 2 Abs 1 Z 3 letzter Halbsatz), wird aber vom Besitz von A2 gedeckt, **für jedes solche Motorrad**. -/
theorem a2_abgeleitet_nur_ueber_a1 (f : Fahrzeug) (h1 : a1Motorrad f = true) (h2 : f.abgeleitetVonDoppelterLeistung = true) :
    inKlasse .A2 f = false ∧ deckt [.A2] f = true := by
  refine ⟨?_, a2_deckt_a1_fahrzeug f (by simp [inKlasse, inA1, h1])⟩
  simp [inKlasse, inA2, h2]

/-- Beispiel zu `a2_abgeleitet_nur_ueber_a1`: das 125-ccm-Motorrad mit 11 kW und 110 kg, abgeleitet von einem Fahrzeug mit mehr als doppelter Leistung. -/
example :
    let m : Fahrzeug := { Fahrzeug.leer .motorrad with hubraumCcm := 125, leistungWatt := 11000, eigengewichtKg := 110, abgeleitetVonDoppelterLeistung := true }
    a1Motorrad m = true ∧ inKlasse .A2 m = false ∧ deckt [.A2] m = true := by
  decide

/-- Ein Motorrad ist nie in der Klasse AM (das AM-Fahrzeug ist ein Motorfahrrad oder ein vierrädriges Leichtkraftfahrzeug, § 2 Abs 1 Z 1). Ausgewiesen. -/
theorem motorrad_nicht_am (f : Fahrzeug) (h : f.art = .motorrad) : inKlasse .AM f = false := by
  simp [inKlasse, h]

/-- **Befund (Leistungsgrenze des Besitzes, für jedes Motorrad):** Ein Motorrad mit mehr als 11 kW (11 000 W) wird vom Besitz von A1 allein nie gedeckt, welche Merkmale es sonst hat. -/
theorem a1_besitz_grenze (f : Fahrzeug) (h : f.art = .motorrad) (hl : 11000 < f.leistungWatt) :
    deckt [.A1] f = false := by
  cases hd : deckt [.A1] f
  · rfl
  · exfalso
    rcases (deckt_a1_gdw f).1 hd with h1 | h1
    · simp [inKlasse, inA1, a1Motorrad, h] at h1
      omega
    · rw [motorrad_nicht_am f h] at h1; exact absurd h1 (by decide)

/-- **Befund (Leistungsgrenze des Besitzes, für jedes Motorrad):** Ein Motorrad mit mehr als 35 kW (35 000 W) wird vom Besitz von A2 allein nie gedeckt. -/
theorem a2_besitz_grenze (f : Fahrzeug) (h : f.art = .motorrad) (hl : 35000 < f.leistungWatt) :
    deckt [.A2] f = false := by
  cases hd : deckt [.A2] f
  · rfl
  · exfalso
    rcases (deckt_a2_gdw f).1 hd with h1 | h1 | h1
    · simp [inKlasse, inA2, h] at h1
      omega
    · simp [inKlasse, inA1, a1Motorrad, h] at h1
      omega
    · rw [motorrad_nicht_am f h] at h1; exact absurd h1 (by decide)

/-- Die Klasse A deckt jedes Motorrad, gleich welche Leistung (§ 2 Abs 1 Z 4: Motorräder; ohne Leistungsgrenze). -/
theorem a_deckt_jedes_motorrad (f : Fahrzeug) (h : f.art = .motorrad) : deckt [.A] f = true :=
  (deckt_a_gdw f).2 (Or.inl (by simp [inKlasse, h]))

/-- **Befund (Kette, für jedes Motorrad):** Was der Besitz von A1 deckt, deckt der Besitz von A2, und was der von A2 deckt, deckt der von A. -/
theorem kette_a1_a2_a (f : Fahrzeug) (h : f.art = .motorrad) :
    (deckt [.A1] f = true → deckt [.A2] f = true) ∧ (deckt [.A2] f = true → deckt [.A] f = true) :=
  ⟨fun _ => by
    have := a_deckt_jedes_motorrad f h
    rcases (deckt_a1_gdw f).1 ‹_› with h1 | h1
    · exact a2_deckt_a1_fahrzeug f h1
    · rw [motorrad_nicht_am f h] at h1; exact absurd h1 (by decide),
   fun _ => a_deckt_jedes_motorrad f h⟩

/-- Die Klasse A deckt jedes Dreirad (im Modell fällt jedes Dreirad in `inKlasse .A`; die Dreiräder bis 15 kW liegen zugleich in A1). -/
theorem a_deckt_jedes_dreirad (f : Fahrzeug) (h : f.art = .dreirad) : deckt [.A] f = true :=
  (deckt_a_gdw f).2 (Or.inl (by simp [inKlasse, h]))

/-- Beispiel zu den Leistungsgrenzen, beidseitig und mit den Umkehrungen der Kette: Ein Motorrad mit 11 000 W und 110 kg (A1) deckt der Besitz von A1; mit 11 001 W und 111 kg nicht mehr, wohl aber A2 (auch bei 35 000 W
    und 175 kg, der oberen Grenze); mit 35 001 W und 176 kg nur noch A. -/
example :
    let m : Fahrzeug := { Fahrzeug.leer .motorrad with hubraumCcm := 125, leistungWatt := 11000, eigengewichtKg := 110 }
    let n : Fahrzeug := { m with leistungWatt := 11001, eigengewichtKg := 111 }
    let g : Fahrzeug := { m with leistungWatt := 35000, eigengewichtKg := 175 }
    let o : Fahrzeug := { m with leistungWatt := 35001, eigengewichtKg := 176 }
    deckt [.A1] m = true ∧ deckt [.A1] n = false ∧ deckt [.A2] n = true ∧ deckt [.A2] g = true ∧
    deckt [.A2] o = false ∧ deckt [.A] o = true := by
  decide

/-- Ein Kraftwagen fällt weder in die Klasse AM noch in die Klasse F (§ 2 Abs 1 Z 1 und Z 15: Motorfahrräder, Leichtkraftfahrzeuge, Zugmaschinen und Arbeitsmaschinen, Sonderkraftfahrzeuge). Ausgewiesen. -/
theorem kraftwagen_nicht_am_f (f : Fahrzeug) (h : f.art = .kraftwagen) :
    inKlasse .AM f = false ∧ inKlasse .F f = false := by
  simp [inKlasse, inF, h]

/-- **Befund (für jeden Kraftwagen):** Der Besitz von B allein deckt einen Kraftwagen genau dann, wenn er in B fällt (§ 2 Abs 1 Z 5 lit a; B umfasst nur AM, Abs 3 Z 7). Die Erweiterung des Abs 1a ist in
    `deckt` nicht eingebaut (siehe Kopf). -/
theorem deckt_b_kraftwagen (f : Fahrzeug) (h : f.art = .kraftwagen) : deckt [.B] f = true ↔ inKlasse .B f = true := by
  rw [deckt_einzel]
  constructor
  · rintro ⟨k', h1, h2⟩
    rcases (umfasst_b k').1 h1 with rfl | rfl
    · exact h2
    · rw [(kraftwagen_nicht_am_f f h).1] at h2; exact absurd h2 (by decide)
  · intro h1
    exact ⟨.B, (umfasst_b _).2 (Or.inl rfl), h1⟩

/-- **Befund (für jeden Kraftwagen):** Der Besitz von C1 allein deckt einen Kraftwagen genau dann, wenn er in C1 fällt (C1 umfasst nur F und AM, und ein Kraftwagen ist weder das eine noch das andere). -/
theorem deckt_c1_kraftwagen (f : Fahrzeug) (h : f.art = .kraftwagen) : deckt [.C1] f = true ↔ inKlasse .C1 f = true := by
  rw [deckt_einzel]
  constructor
  · rintro ⟨k', h1, h2⟩
    rcases (umfasst_c1 k').1 h1 with rfl | rfl | rfl
    · exact h2
    · rw [(kraftwagen_nicht_am_f f h).2] at h2; exact absurd h2 (by decide)
    · rw [(kraftwagen_nicht_am_f f h).1] at h2; exact absurd h2 (by decide)
  · intro h1
    exact ⟨.C1, (umfasst_c1 _).2 (Or.inl rfl), h1⟩

/-- **Befund (für jeden Kraftwagen):** Der Besitz von C allein deckt einen Kraftwagen genau dann, wenn er in C fällt; die Klasse C1 liegt im Modell in C (`FSG.Klassen.kraftwagen_klassen_getrennt`),
    der Besitz von C deckt also die Kraftwagen der Klasse C1 mit. -/
theorem deckt_c_kraftwagen (f : Fahrzeug) (h : f.art = .kraftwagen) : deckt [.C] f = true ↔ inKlasse .C f = true := by
  rw [deckt_einzel]
  constructor
  · rintro ⟨k', h1, h2⟩
    rcases (umfasst_c k').1 h1 with rfl | rfl | rfl | rfl
    · exact h2
    · have := (kraftwagen_klassen_getrennt f h).2.1
      simp only [inKlasse] at h2 ⊢
      exact this h2
    · rw [(kraftwagen_nicht_am_f f h).2] at h2; exact absurd h2 (by decide)
    · rw [(kraftwagen_nicht_am_f f h).1] at h2; exact absurd h2 (by decide)
  · intro h1
    exact ⟨.C, (umfasst_c _).2 (Or.inl rfl), h1⟩

/-- **Befund (für jeden Kraftwagen):** Der Besitz von D allein deckt einen Kraftwagen genau dann, wenn er in D oder D1 fällt (§ 2 Abs 3 Z 5: D umfasst D1). -/
theorem deckt_d_kraftwagen (f : Fahrzeug) (h : f.art = .kraftwagen) :
    deckt [.D] f = true ↔ (inKlasse .D f = true ∨ inKlasse .D1 f = true) := by
  rw [deckt_einzel]
  constructor
  · rintro ⟨k', h1, h2⟩
    rcases (umfasst_d k').1 h1 with rfl | rfl | rfl
    · exact Or.inl h2
    · exact Or.inr h2
    · rw [(kraftwagen_nicht_am_f f h).1] at h2; exact absurd h2 (by decide)
  · rintro (h1 | h1)
    · exact ⟨.D, (umfasst_d _).2 (Or.inl rfl), h1⟩
    · exact ⟨.D1, (umfasst_d _).2 (Or.inr (Or.inl rfl)), h1⟩

/-- **Befund (für jeden Kraftwagen, jede Masse):** Über 7500 kg höchster zulässiger Gesamtmasse deckt der Besitz von C1 den Kraftwagen nie (Z 7: „bis 7500 kg“). -/
theorem c1_nie_ueber_7500 (f : Fahrzeug) (h : f.art = .kraftwagen) (hm : 7500 < f.gesamtmasseKg) :
    deckt [.C1] f = false := by
  cases hd : deckt [.C1] f
  · rfl
  · have := ((deckt_c1_kraftwagen f h).1 hd)
    simp [inKlasse, inC1, h] at this
    omega

/-- **Befund (für jeden Kraftwagen, jede Masse):** Über 3500 kg deckt der Besitz von B den Kraftwagen nie (Z 5 lit a, ohne Abs 1a). -/
theorem b_nie_ueber_3500 (f : Fahrzeug) (h : f.art = .kraftwagen) (hm : 3500 < f.gesamtmasseKg) :
    deckt [.B] f = false := by
  cases hd : deckt [.B] f
  · rfl
  · have := ((deckt_b_kraftwagen f h).1 hd)
    simp [inKlasse, inB, h] at this
    omega

/-- Beispiel zu den Kraftwagen: Ein Lkw mit 7500 kg ist mit C1 gedeckt, bei 7501 kg nur noch mit C (nicht mit C1); der Pkw mit 3500 kg ist mit B gedeckt, mit 3501 kg nicht mehr. -/
example :
    let lkw : Fahrzeug := { Fahrzeug.leer .kraftwagen with plaetze := 2, gesamtmasseKg := 7500 }
    let pkw : Fahrzeug := { Fahrzeug.leer .kraftwagen with plaetze := 4, gesamtmasseKg := 3500 }
    deckt [.C1] lkw = true ∧ deckt [.C1] { lkw with gesamtmasseKg := 7501 } = false ∧
    deckt [.C] { lkw with gesamtmasseKg := 7501 } = true ∧
    deckt [.B] pkw = true ∧ deckt [.B] { pkw with gesamtmasseKg := 3501 } = false := by
  decide

end AustrianLawLean.FSG.KlassenAllaussagen
