import AustrianLawLean.GemeindeAbg.Gemeindegrundbenuetzung

/-!
# Allaussagen zur Kärntner Gemeindegrund-Benützungsabgabe (Ergänzung zu `GemeindeAbg/Gemeindegrundbenuetzung.lean`)

Fassung: wie `GemeindeAbg/Gemeindegrundbenuetzung.lean` (RIS, Landesrecht Kärnten, K-GGBG, Gesetzesnummer 10000019; § 1 `LKT12000051`,
§ 2 `LKT40009269`, § 3 `LKT40005896`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. Das Modul
`Gemeindegrundbenuetzung` prüft die Abgabe, den Rahmen von 6 v.H. und die Pauschale an einzelnen Zahlen und beweist nur, dass die Abgabe bei zulässigem
Satz nie über 6 v.H. liegt. Hier stehen Aussagen **für alle Hundertsätze und alle Nettoerlöse**.

Wortlaut, auf den sich die Sätze beziehen (Zitate im Kopf von `Gemeindegrundbenuetzung`): § 1 Abs 1 („mit mehr als 50 vH der Anteile bzw. des
Kapitals beteiligt“), § 2 Abs 1 („Der Hundertsatz darf 6 v.H. der Bemessungsgrundlage jährlich nicht überschreiten. Pauschalvereinbarungen sind
zulässig.“), § 3 Abs 2 („die Abgabe ist auch für diese Benützungen zu entrichten“).

## Was bewiesen ist (Aussagen mit `∀`; Zahlenbeispiele stehen bei den Sätzen und in den Fragen)

* **Rundung der Abgabe (Annahme 2 des Moduls `Gemeindegrundbenuetzung`: abgerundet):** `abgabe_scharf`: für jeden Satz und alle Nettoerlöse liegt die
  Abgabe nie über dem genauen Betrag und weniger als einen Cent darunter. `abgabe_null_gdw`: die Abgabe ist genau dann null, wenn Satz mal Nettoerlöse
  unter 1000 liegt (also nicht „null bei Satz null“ allein).
* **Rahmen (§ 2 Abs 1):** `imRahmen_gdw`: mit gegebenem Satz ist er genau bei höchstens 60 Promille im Rahmen. `abgabe_hoechstens_bei_rahmen`: bei jedem
  zulässigen Satz ist die Abgabe höchstens die Abgabe bei 60 Promille. `abgabe_ueber_rahmen`: bei jedem Satz über 60 Promille gibt es Nettoerlöse (jedes
  positive Vielfache von 1000 Cent), bei denen die Abgabe über 6 v.H. liegt; die Grenze von 60 Promille ist also im Modell scharf.
* **Pauschale (§ 2 Abs 1 Satz 3, Lesart des Moduls):** `pauschale_gdw_hoechstabgabe`: eine Pauschale ist genau dann im Rahmen, wenn sie die Abgabe bei
  60 Promille nicht übersteigt; Pauschalrahmen und Satzrahmen sind also derselbe Höchstbetrag. `pauschale_monoton`: was im Rahmen ist, bleibt es
  bei kleinerer Pauschale und bei höheren Nettoerlösen.
* **Durchleitung (§ 3 Abs 2, Lesart des Moduls):** `durchleitung_getrennt_gemeinsam`: wer die Abgabe für eigene und fremde Nettoerlöse getrennt rechnet
  und zusammenzählt, kommt nie auf mehr und höchstens einen Cent weniger als bei der Rechnung aus der Summe der Nettoerlöse.
* **Gemeindeunternehmen (§ 1 Abs 1):** `erfasst_gdw`, `erfasst_beteiligung_scharf`, `erfasst_monoton`: erfasst ist ein Unternehmen genau dann, wenn
  es nicht „sonstige“ Tätigkeit betreibt und entweder eigen ist oder mehr als 500 Promille Beteiligung hat; für jedes fremde Unternehmen der
  Versorgung oder des Verkehrs gilt die Grenze bei 501 Promille, von dort an bleibt es erfasst.

## Rechtsprechung

Keine. Abfragen und Ergebnis stehen im Kopf von `Gemeindegrundbenuetzung` (VwGH, VfGH, Landesverwaltungsgerichte: je 0 Treffer). Die Sätze dieses Moduls sind
Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

* **Die Rundung kostet die Gemeinde weniger als einen Cent je Rechnung (`abgabe_scharf`).** Annahme: das Modell rundet ab (Annahme 2 des Moduls
  `Gemeindegrundbenuetzung`); das Gesetz sagt nichts zur Rundung. Rechnet man die Abgabe für eigene und fremde Leistungen getrennt (Lesart des Moduls `Gemeindegrundbenuetzung`: derselbe Hundertsatz, § 3 Abs 2), kann dadurch
  gegenüber der gemeinsamen Rechnung ein Cent fehlen, nie ein Cent zu viel (`durchleitung_getrennt_gemeinsam`).
* **Der Rahmen von 6 v.H. ist für Satz und Pauschale derselbe Betrag (`pauschale_gdw_hoechstabgabe`).** Das gilt unter der Lesart, dass die Obergrenze auch für
  die Pauschale gilt (der Wortlaut sagt es nicht; Frage für ein Issue steht im Kopf von `Gemeindegrundbenuetzung`).
* **Jeder Satz über 6 v.H. überschreitet den Rahmen bei passenden Nettoerlösen (`abgabe_ueber_rahmen`).** Bei Nettoerlösen, die kein Vielfaches von 1000 Cent
  sind, kann die Abrundung die Überschreitung verschlucken (Beispiel in `abgabe_ueber_rahmen_beispiel`); das ist eine Eigenschaft der Rundung des Modells.

## Nicht modelliert

* Alles, was in `Gemeindegrundbenuetzung` unter „Nicht modelliert“ steht (Vorauszahlungen, Bescheid bei Streit, Weiterverrechnung nach § 3 Abs 3, Verschiebung
  der Fälligkeit auf einen Werktag).
* Eine Aussage über `faelligkeit` für alle Jahre: das Ergebnis ist eine Zahlengruppe und kein `Datum`; `faelligkeit_folgejahr` zeigt nur den Zusammenhang
  mit dem Jahr und ist eine Ausweisung der Definition.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.GemeindegrundbenuetzungAllaussagen

open Gemeindegrundbenuetzung

/-! ## Rundung -/

/-- § 2 Abs 1 (Annahme 2: abgerundet), für alle Eingaben: Die Abgabe liegt nie über dem genauen Betrag (Satz mal Nettoerlöse durch 1000)
    und weniger als einen Cent darunter. -/
theorem abgabe_scharf (s n : Nat) :
    1000 * abgabe s n ≤ n * s ∧ n * s < 1000 * (abgabe s n + 1) := by
  unfold abgabe
  omega

/-- Beispiel zu `abgabe_scharf`: Bei 33 Promille und 1001 Cent Nettoerlösen ist der genaue Betrag 33,033 Cent, die Abgabe 33 Cent. -/
example : abgabe 33 1001 = 33 ∧ 1000 * abgabe 33 1001 ≤ 1001 * 33 ∧ 1001 * 33 < 1000 * (abgabe 33 1001 + 1) := by
  decide

/-- § 2 Abs 1, für alle Eingaben: Die Abgabe ist genau dann null, wenn Satz mal Nettoerlöse unter 1000 (Cent mal Promille) liegt. -/
theorem abgabe_null_gdw (s n : Nat) : abgabe s n = 0 ↔ n * s < 1000 := by
  unfold abgabe
  omega

/-- Beispiel zu `abgabe_null_gdw`: 999 Cent bei 1 Promille ergeben null, 1000 Cent einen Cent; ein Satz von 60 Promille bei 16 Cent noch null,
    bei 17 Cent einen Cent. -/
example : abgabe 1 999 = 0 ∧ abgabe 1 1000 = 1 ∧ abgabe 60 16 = 0 ∧ abgabe 60 17 = 1 := by decide

/-! ## Rahmen von 6 v.H. -/

/-- § 2 Abs 1, für alle Hundertsätze: Mit gegebenem Satz ist der Rahmen genau bei höchstens 60 Promille eingehalten. -/
theorem imRahmen_gdw (s : Nat) : imRahmen (some s) = some true ↔ s ≤ 60 := by
  unfold imRahmen hoechstsatzPromille
  simp only [Option.map_some, Option.some.injEq, decide_eq_true_eq]

/-- Beispiel zu `imRahmen_gdw`: 60 Promille im Rahmen, 61 nicht, ohne Satz keine Aussage. -/
example : imRahmen (some 60) = some true ∧ imRahmen (some 61) ≠ some true ∧ imRahmen none ≠ some true := by decide

/-- § 2 Abs 1, für alle Eingaben: Bei jedem zulässigen Satz ist die Abgabe höchstens die Abgabe bei 60 Promille (Höchstabgabe). -/
theorem abgabe_hoechstens_bei_rahmen (s n : Nat) (h : imRahmen (some s) = some true) : abgabe s n ≤ abgabe hoechstsatzPromille n :=
  abgabe_monoton ((imRahmen_gdw s).1 h) (Nat.le_refl n)

/-- Beispiel zu `abgabe_hoechstens_bei_rahmen`: Bei Nettoerlösen von 2 Mio. Euro ist die Höchstabgabe 120 000 Euro, bei 5 v.H. nur 100 000 Euro. -/
example : abgabe 50 200000000 ≤ abgabe hoechstsatzPromille 200000000 ∧ abgabe hoechstsatzPromille 200000000 = 12000000 := by decide

/-- § 2 Abs 1, für alle Hundertsätze über 60 Promille: Bei jedem positiven Vielfachen von 1000 Cent als Nettoerlösen liegt die Abgabe über
    sechs Hundertsteln der Nettoerlöse. Die Grenze von 60 Promille ist im Modell scharf. -/
theorem abgabe_ueber_rahmen (s k : Nat) (hs : hoechstsatzPromille < s) (hk : 0 < k) :
    6 * (1000 * k) < 100 * abgabe s (1000 * k) := by
  have h1 : abgabe s (1000 * k) = k * s := by
    unfold abgabe
    rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide : 0 < 1000)]
  rw [h1]
  unfold hoechstsatzPromille at hs
  have h2 : 60 * k < s * k := Nat.mul_lt_mul_of_pos_right hs hk
  rw [Nat.mul_comm s k] at h2
  omega

/-- Beispiel zu `abgabe_ueber_rahmen`: 61 Promille bei 1000 Cent: 61 Cent, mehr als 60 Cent (6 v.H.). Bei 100 Cent verschluckt die Abrundung die
    Überschreitung (6 Cent, genau 6 v.H.); das Vielfache von 1000 Cent ist also nötig. -/
theorem abgabe_ueber_rahmen_beispiel :
    abgabe 61 1000 = 61 ∧ 100 * abgabe 61 1000 > 6 * 1000 ∧ abgabe 61 100 = 6 ∧ 100 * abgabe 61 100 = 6 * 100 := by
  decide

/-! ## Pauschale -/

/-- § 2 Abs 1 (Lesart: Obergrenze auch für die Pauschale), für alle Eingaben: Eine Pauschale ist genau dann im Rahmen, wenn sie die
    Abgabe bei 60 Promille nicht übersteigt. -/
theorem pauschale_gdw_hoechstabgabe (p n : Nat) :
    pauschaleImRahmen p n = true ↔ p ≤ abgabe hoechstsatzPromille n := by
  unfold pauschaleImRahmen abgabe hoechstsatzPromille
  simp only [decide_eq_true_eq]
  omega

/-- Beispiel zu `pauschale_gdw_hoechstabgabe`: Bei Nettoerlösen von 2 Mio. Euro ist die Höchstabgabe 12 000 000 Cent; 12 000 000 Cent sind im Rahmen,
    12 000 001 nicht. Bei 17 Cent Nettoerlösen ist 1 Cent als Pauschale noch im Rahmen (rund 5,88 v.H.), bei 16 Cent nicht (1 Cent wären 6,25 v.H.). -/
example : pauschaleImRahmen 12000000 200000000 = true ∧ pauschaleImRahmen 12000001 200000000 = false ∧
    pauschaleImRahmen 1 17 = true ∧ pauschaleImRahmen 1 16 = false := by decide

/-- § 2 Abs 1 (Lesart), für alle Eingaben: Was im Rahmen ist, bleibt es bei kleinerer Pauschale und bei höheren Nettoerlösen. -/
theorem pauschale_monoton {p p' n n' : Nat} (hp : p' ≤ p) (hn : n ≤ n') (h : pauschaleImRahmen p n = true) :
    pauschaleImRahmen p' n' = true := by
  unfold pauschaleImRahmen at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Beispiel zu `pauschale_monoton`: Eine Pauschale von 12 000 000 Cent bei 200 000 000 Cent ist im Rahmen; eine kleinere (11 000 000) auch, und mit
    höheren Nettoerlösen (300 000 000) bleibt die größere im Rahmen. -/
example : pauschaleImRahmen 12000000 200000000 = true ∧ pauschaleImRahmen 11000000 200000000 = true ∧
    pauschaleImRahmen 12000000 300000000 = true := by decide

/-! ## Durchleitung -/

/-- § 3 Abs 2 (Lesart: derselbe Hundertsatz), für alle Eingaben: Eigene und fremde Nettoerlöse getrennt gerechnet und die Abgaben zusammengezählt
    sind nie mehr und höchstens einen Cent weniger als die Abgabe aus der Summe der Nettoerlöse. -/
theorem durchleitung_getrennt_gemeinsam (s n f : Nat) :
    abgabe s n + durchleitung s f ≤ abgabe s (n + f) ∧ abgabe s (n + f) ≤ abgabe s n + durchleitung s f + 1 := by
  unfold durchleitung abgabe
  rw [Nat.add_mul]
  omega

/-- Beispiel zu `durchleitung_getrennt_gemeinsam`: Bei 5 v.H. und je 10 Cent eigenen und fremden Nettoerlösen ist getrennt jeweils 0 Cent, zusammen
    (20 Cent) 1 Cent: der Höchstunterschied von einem Cent wird erreicht. Bei 100 000 Euro und 50 000 Euro (in Cent) ist der Unterschied null. -/
example : abgabe 50 10 = 0 ∧ durchleitung 50 10 = 0 ∧ abgabe 50 (10 + 10) = 1 ∧
    abgabe 50 (10000000 + 5000000) = abgabe 50 10000000 + durchleitung 50 5000000 := by decide

/-! ## Gemeindeunternehmen -/

/-- § 1 Abs 1, für alle Eingaben: Erfasst ist ein Unternehmen genau dann, wenn es nicht „sonstige“ Tätigkeit betreibt und entweder eigen
    ist oder mit mehr als 500 Promille der Gemeinde gehört. -/
theorem erfasst_gdw (art : Unternehmensart) (eigen : Bool) (b : Nat) :
    erfasst art eigen b = true ↔ art ≠ .sonstige ∧ (eigen = true ∨ 500 < b) := by
  cases art <;> cases eigen <;> simp [erfasst, istGemeindeunternehmen]

/-- § 1 Abs 1, für alle Beteiligungen: Für ein fremdes (nicht eigenes) Unternehmen der Versorgung oder des Verkehrs liegt die Grenze genau bei 501
    Promille: Mit 501 Promille ist es erfasst, mit 500 nicht. -/
theorem erfasst_beteiligung_scharf (art : Unternehmensart) (h : art ≠ .sonstige) (b : Nat) :
    erfasst art false b = true ↔ 501 ≤ b := by
  rw [erfasst_gdw]
  simp only [ne_eq, h, not_false_eq_true, Bool.false_eq_true, false_or, true_and]
  omega

/-- § 1 Abs 1, für alle Eingaben: Wer bei einer Beteiligung erfasst ist, bleibt es bei jeder höheren. -/
theorem erfasst_monoton {art : Unternehmensart} {eigen : Bool} {b b' : Nat} (hb : b ≤ b')
    (h : erfasst art eigen b = true) : erfasst art eigen b' = true := by
  rw [erfasst_gdw] at h ⊢
  obtain ⟨h1, h2 | h2⟩ := h
  · exact ⟨h1, Or.inl h2⟩
  · exact ⟨h1, Or.inr (Nat.lt_of_lt_of_le h2 hb)⟩

/-- Beispiele zu den drei Sätzen: Ein Versorger mit 501 Promille ist erfasst, mit 500 nicht, mit 1000 erst recht; eine sonstige Tätigkeit nie, auch nicht
    bei 1000 Promille oder als eigener Betrieb. -/
example : erfasst .versorgung false 501 = true ∧ erfasst .versorgung false 500 = false ∧ erfasst .verkehr false 1000 = true ∧
    erfasst .sonstige true 1000 = false ∧ erfasst .sonstige false 1000 = false := by decide

/-! ## Fälligkeit -/

/-- § 2 Abs 2 (Ausweisung der Definition): Die Abgabe für das Jahr `j` wird im Jahr `j + 1` fällig, am 31. Jänner. -/
theorem faelligkeit_folgejahr (j : Nat) : (faelligkeit j).1 = j + 1 ∧ (faelligkeit j).2 = (1, 31) := by
  simp [faelligkeit]

end AustrianLawLean.GemeindeAbg.GemeindegrundbenuetzungAllaussagen
