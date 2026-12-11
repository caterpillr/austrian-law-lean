import AustrianLawLean.Grundlagen.Wertung

/-!
# Schnittstelle für Ergebnisse mit offenem Ausgang: monoton, entschieden, exakt (reine Logik)

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ergänzt `Grundlagen.Wertung` (das unverändert bleibt) um eine
gemeinsame Sprache für Fach-Ergebnistypen, die einen Offen-Ausgang haben (AP 203 und AP 209 Teil b, Issues #675, #636,
#751, Audit `reviews/2026-12-11-kernlogik-audit.md`, Klasse E). Bisher hat jedes Modul seine Monotonie- und Exaktheitssätze
in eigener Form bewiesen (`DSG.Grundrecht.interesseBesteht_exakt`, `IFG.Geheimhaltung.geheim_monoton`,
`DSG.Beschraenkung.beschraenkung_bestimmt_bleibt`). Die Sätze hier sagen dasselbe einheitlich.

## Was modelliert ist

* **Die Schnittstelle `Verfeinerbar`:** ein Typ mit einer Verfeinerungsordnung (`Verfeinerbar.Verfeinert a b`: `b`
  entscheidet, was `a` offen lässt, und ändert nichts Entschiedenes) und einem Prädikat `Verfeinerbar.Entschieden` (bei einem
  Ergebnistyp: der Ausgang ist nicht offen; bei einer Eingabe: keine Wertung ist offen). Die Schnittstelle verlangt keine
  Gesetze; wo ein Satz eines braucht, steht es als Annahme da (`EntschiedenMaximal`).
* **Drei Prädikate mit festem Namen:**
  * `Monoton f`: Verfeinert man die Eingabe, verfeinert sich das Ergebnis. Bei Ergebnistypen, deren entschiedene Werte
    maximal sind (`EntschiedenMaximal`), folgt daraus „bestimmt bleibt bestimmt“ (`Monoton.bestimmt_bleibt`).
  * `Verfeinerbar.Entschieden`: der Ausgang ist nicht offen (bei `Wertung`: `≠ offen`).
  * `Exakt f`: Ist das Ergebnis offen, gibt es zwei Verfeinerungen der Eingabe mit entschiedenen Ergebnissen, von denen das
    erste das zweite nicht verfeinert (bei `EntschiedenMaximal`: sie sind verschieden). Mit `Monoton` zusammen heißt das:
    offen genau dann, wenn zwei Verfeinerungen verschieden ausgehen (`offen_gdw`, die Gleichwertigkeit aus Issue #675).
* **Instanzen:** `Wertung` (mit `⊑` aus `Grundlagen.Wertung`), Paare (komponentenweise) und Belegungen `ι → β`
  (punktweise), dazu `Verfeinerbar.flach` für Ergebnistypen mit genau einem Konstruktor `offen`.
* **Kleene-Verknüpfungen:** `und`, `oder` und `nicht` sind je für sich monoton und exakt in ihren Argumenten
  (`und_monoton`, `und_exakt`, `oder_monoton`, `oder_exakt`, `nicht_monoton`, `nicht_exakt`). `Wertung.Monoton` aus
  `Grundlagen.Wertung` ist der Sonderfall der Belegungen (`monoton_belegung_gdw`).
* **Read-once-Ausdrücke:** Ein `Wertung.Ausdruck`, in dem jede Variable höchstens einmal vorkommt und keine Konstante
  `offen` steht (`Einmalig`), ist exakt (`einmalig_exakt`, `einmalig_offen_gdw`). Der Beweis entscheidet jede offene Variable
  in der Richtung ihres Vorzeichens (`belege`, `wert_belege`).
* **Hilfsmittel zum Entscheiden offener Wertungen:** `entscheideWertung v w` ersetzt `offen` durch `w` und lässt
  Entschiedenes stehen; es verteilt sich über die Kleene-Verknüpfungen (`entscheideWertung_und_ja` und die übrigen). Diese
  Deklarationen standen bis AP 209 in `DSG.Grundrecht` und werden von `DSG.Beschraenkung` und den IFG-Modulen benutzt.

## Befunde

* **Kleene ist nicht Supervaluation** (`kleene_nicht_supervaluation`, `tertium_nicht_exakt`): Supervaluation hieße: ein Wert
  gilt, wenn er bei allen Entscheidungen der offenen Wertungen gilt. `x ∨ ¬x` ergibt bei `x = offen` aber den Wert `offen`,
  obwohl beide Entscheidungen von `x` den Wert `ja` ergeben. Ein offenes Kleene-Ergebnis heißt also nicht immer, dass die
  offene Wertung das Ergebnis entscheidet. Exaktheit ist eine Eigenschaft, die ein Ergebnis hat oder nicht hat, und kein Satz
  über `Wertung.oder` und `Wertung.und` schlechthin.
* **Read-once genügt** (`einmalig_exakt`): Kommt jede Wertung höchstens einmal vor und steht keine Konstante `offen` im
  Ausdruck, ist der Offen-Ausgang exakt. Keine der beiden Bedingungen kann entfallen: ohne die erste ist `x ∨ ¬x` nicht exakt
  (`tertium_nicht_exakt`, `tertium_nicht_einmalig`), ohne die zweite die Konstante `offen` (`konstante_offen_nicht_exakt`).
  Bewiesen ist nur „read-once ⇒ exakt“; ob andere Ausdrücke exakt sind, entscheidet der Einzelfall.

## Nicht modelliert

* Ob die Fach-Module read-once sind, prüft dieses Modul nicht; das zeigt jedes Modul selbst (mit einem Satz `… : Exakt …`).
  Angeschlossen sind bisher `DSG.Beschraenkung` (`DSG.Beschraenkung.beschraenkung_monoton`,
  `DSG.Beschraenkung.Lage.istBeschraenkung_exakt`) und `IFG.Geheimhaltung` (`IFG.Geheimhaltung.geheim_monoton_exakt`,
  `IFG.Geheimhaltung.geheimPrivat_monoton_exakt`, `IFG.Geheimhaltung.geheim_offen_gdw`).
* Exaktheit für Ausdrücke, die nicht read-once sind, und für zusammengesetzte Ergebnistypen mit mehreren Offen-Ausgängen
  (etwa `offen` je Stufe einer Schablone) ist nicht allgemein bewiesen.
* Gesetze der Ordnung (reflexiv, transitiv) sind nicht Teil der Schnittstelle; `Grundlagen.Wertung` beweist sie für
  `Wertung` (`halbordnung`).
* `Verfeinerbar.Entschieden` eines Eingabetyps (Lage, Paar, Belegung) benutzt bisher kein Satz; `Monoton` und `Exakt` brauchen es
  nur für das Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.WertungSchnittstelle

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Schnittstelle -/

/-- Ein Typ mit Informationsordnung und einem Begriff „entschieden“. Für Ergebnistypen mit Offen-Ausgang: `Verfeinert a b`
    heißt, `b` entscheidet, was `a` offen lässt; `Entschieden a` heißt, der Ausgang ist nicht offen. Für Eingaben (Lagen,
    Belegungen): `Verfeinert` entscheidet offene Wertungen und lässt alles andere gleich; `Entschieden` heißt, keine Wertung
    ist offen. -/
class Verfeinerbar (α : Type) where
  /-- `b` entscheidet, was `a` offen lässt, und ändert nichts Entschiedenes. -/
  Verfeinert : α → α → Prop
  /-- Nichts ist mehr offen. -/
  Entschieden : α → Prop

open Verfeinerbar (Verfeinert Entschieden)

/-- **Monotonie:** Verfeinert man die Eingabe, verfeinert sich das Ergebnis. -/
def Monoton {α β : Type} [Verfeinerbar α] [Verfeinerbar β] (f : α → β) : Prop :=
  ∀ a a' : α, Verfeinert a a' → Verfeinert (f a) (f a')

/-- **Exaktheit des Offen-Ausgangs:** Ist das Ergebnis bei `a` nicht entschieden, gibt es zwei Verfeinerungen von `a` mit
    entschiedenen Ergebnissen, von denen das erste das zweite nicht verfeinert. Bei `EntschiedenMaximal` heißt das: Die beiden
    Ergebnisse sind verschieden, ein offenes Ergebnis hängt wirklich an einer offenen Wertung (`offen_gdw`). Kein allgemeiner
    Satz: für Kleene-Ausdrücke ist es für read-once-Ausdrücke bewiesen (`einmalig_exakt`), Gegenbeispiel `tertium_nicht_exakt`. -/
def Exakt {α β : Type} [Verfeinerbar α] [Verfeinerbar β] (f : α → β) : Prop :=
  ∀ a : α, ¬ Entschieden (f a) →
    ∃ a1 a2 : α, Verfeinert a a1 ∧ Verfeinert a a2 ∧ Entschieden (f a1) ∧ Entschieden (f a2) ∧
      ¬ Verfeinert (f a1) (f a2)

/-- Entschiedene Werte sind maximal: Die Ordnung ist reflexiv, und was entschieden ist, wird durch keine Verfeinerung mehr
    verändert. Das gilt für `Wertung` (`wertung_maximal`) und jeden flachen Ergebnistyp (`Verfeinerbar.flach_maximal`). -/
def EntschiedenMaximal (β : Type) [Verfeinerbar β] : Prop :=
  (∀ x : β, Verfeinert x x) ∧ ∀ x y : β, Entschieden x → Verfeinert x y → y = x

/-- **Satz (bestimmt bleibt bestimmt):** Ist `f` monoton, sind entschiedene Ergebnisse maximal und ist `f a` entschieden, so
    ergibt jede Verfeinerung `a'` von `a` dasselbe Ergebnis. -/
theorem Monoton.bestimmt_bleibt {α β : Type} [Verfeinerbar α] [Verfeinerbar β] {f : α → β}
    (hβ : EntschiedenMaximal β) (hf : Monoton f) {a a' : α} (h : Verfeinert a a') (he : Entschieden (f a)) :
    f a' = f a :=
  hβ.2 _ _ he (hf a a' h)

/-- **Satz (offen genau bei zwei verschiedenen Verfeinerungen, Issue #675):** Ist `f` monoton und exakt und sind entschiedene
    Ergebnisse maximal, ist `f a` genau dann nicht entschieden, wenn es zwei Verfeinerungen von `a` mit entschiedenen,
    verschiedenen Ergebnissen gibt. Die Richtung „⇐“ ist `Monoton.bestimmt_bleibt`, die Richtung „⇒“ ist `Exakt`. -/
theorem offen_gdw {α β : Type} [Verfeinerbar α] [Verfeinerbar β] {f : α → β}
    (hβ : EntschiedenMaximal β) (hf : Monoton f) (hx : Exakt f) (a : α) :
    ¬ Entschieden (f a) ↔
      ∃ a1 a2 : α, Verfeinert a a1 ∧ Verfeinert a a2 ∧ Entschieden (f a1) ∧ Entschieden (f a2) ∧ f a1 ≠ f a2 := by
  constructor
  · intro ho
    obtain ⟨a1, a2, h1, h2, e1, e2, hn⟩ := hx a ho
    refine ⟨a1, a2, h1, h2, e1, e2, fun heq => hn ?_⟩
    rw [heq]
    exact hβ.1 _
  · rintro ⟨a1, a2, h1, h2, _, _, hne⟩ he
    exact hne ((Monoton.bestimmt_bleibt hβ hf h1 he).trans (Monoton.bestimmt_bleibt hβ hf h2 he).symm)

/-- **Satz (Verkettung):** Monotone Funktionen hintereinander sind monoton. -/
theorem Monoton.comp {α β γ : Type} [Verfeinerbar α] [Verfeinerbar β] [Verfeinerbar γ] {g : β → γ} {f : α → β}
    (hg : Monoton g) (hf : Monoton f) : Monoton (fun a => g (f a)) :=
  fun a a' h => hg (f a) (f a') (hf a a' h)

/-! ## Instanzen -/

/-- Ein flacher Ergebnistyp: genau der Wert `o` ist offen, er wird durch jeden Wert verfeinert, sonst verfeinert jeder Wert nur
    sich selbst. So sind die meisten Fach-Ergebnistypen gebaut (etwa `IFG.Geheimhaltung.Ergebnis` mit `offen`). -/
@[instance_reducible] def Verfeinerbar.flach {β : Type} (o : β) : Verfeinerbar β :=
  ⟨fun a b => a = o ∨ a = b, fun a => a ≠ o⟩

/-- Ausgewiesen: In einem flachen Ergebnistyp sind die entschiedenen Werte maximal. -/
theorem Verfeinerbar.flach_maximal {β : Type} (o : β) : @EntschiedenMaximal β (Verfeinerbar.flach o) := by
  refine ⟨fun x => Or.inr rfl, fun x y hx h => ?_⟩
  rcases h with h | h
  · exact absurd h hx
  · exact h.symm

/-- `Wertung` mit der Informationsordnung `⊑` aus `Grundlagen.Wertung`; entschieden heißt `≠ offen`. -/
instance : Verfeinerbar Wertung := ⟨Wertung.Verfeinert, fun w => w ≠ .offen⟩

/-- Paare: komponentenweise verfeinert und entschieden. -/
instance {α β : Type} [Verfeinerbar α] [Verfeinerbar β] : Verfeinerbar (α × β) :=
  ⟨fun p q => Verfeinert p.1 q.1 ∧ Verfeinert p.2 q.2, fun p => Entschieden p.1 ∧ Entschieden p.2⟩

/-- Belegungen (etwa `Nat → Wertung`): punktweise verfeinert und entschieden. -/
instance {ι β : Type} [Verfeinerbar β] : Verfeinerbar (ι → β) :=
  ⟨fun b b' => ∀ i, Verfeinert (b i) (b' i), fun b => ∀ i, Entschieden (b i)⟩

/-- **Satz:** In `Wertung` sind die entschiedenen Werte maximal (`ja` und `nein` werden nicht weiter verfeinert). -/
theorem wertung_maximal : EntschiedenMaximal Wertung :=
  ⟨Wertung.verfeinert_refl, fun _ _ hx h => (Wertung.gleich_wenn_bestimmt h hx).symm⟩

/-- **Satz (Sonderfall):** Für Funktionen von Belegungen auf Wertungen ist `Monoton` genau `Wertung.Monoton` aus
    `Grundlagen.Wertung`; der Hauptsatz `Wertung.bestimmt_bleibt` ist ein Fall von `Monoton.bestimmt_bleibt`. -/
theorem monoton_belegung_gdw (f : (Nat → Wertung) → Wertung) : Monoton f ↔ Wertung.Monoton f := Iff.rfl

/-! ## Offene Wertungen entscheiden (aus `DSG.Grundrecht`, AP 209) -/

/-- Ersetzt `Wertung.offen` durch `w` und lässt entschiedene Wertungen unverändert. Mit `w = ja` oder `w = nein` ist das die
    Verfeinerung, die eine offene Wertung in eine Richtung entscheidet. -/
def entscheideWertung (v w : Wertung) : Wertung :=
  match v with
  | .offen => w
  | _ => v

/-- `entscheideWertung v w` verfeinert `v`. -/
theorem entscheideWertung_verfeinert (v w : Wertung) :
    Wertung.Verfeinert v (entscheideWertung v w) := by
  cases v <;> simp [entscheideWertung, Wertung.Verfeinert]

/-- Mit entschiedenem `w` ist `entscheideWertung v w` entschieden. -/
theorem entscheideWertung_ne_offen (v w : Wertung) (hw : w ≠ .offen) :
    entscheideWertung v w ≠ .offen := by
  cases v <;> simp [entscheideWertung, hw]

/-- Eine entschiedene Wertung bleibt, wie sie ist. -/
theorem entscheideWertung_bestimmt (v w : Wertung) (hv : v ≠ .offen) : entscheideWertung v w = v := by
  cases v <;> simp_all [entscheideWertung]

/-- `entscheideWertung … .ja` verteilt sich über `und`. -/
theorem entscheideWertung_und_ja (a b : Wertung) :
    entscheideWertung (Wertung.und a b) .ja =
      Wertung.und (entscheideWertung a .ja) (entscheideWertung b .ja) := by
  cases a <;> cases b <;> rfl

/-- `entscheideWertung … .nein` verteilt sich über `und`. -/
theorem entscheideWertung_und_nein (a b : Wertung) :
    entscheideWertung (Wertung.und a b) .nein =
      Wertung.und (entscheideWertung a .nein) (entscheideWertung b .nein) := by
  cases a <;> cases b <;> rfl

/-- `entscheideWertung … .ja` verteilt sich über `oder`. -/
theorem entscheideWertung_oder_ja (a b : Wertung) :
    entscheideWertung (Wertung.oder a b) .ja =
      Wertung.oder (entscheideWertung a .ja) (entscheideWertung b .ja) := by
  cases a <;> cases b <;> rfl

/-- `entscheideWertung … .nein` verteilt sich über `oder`. -/
theorem entscheideWertung_oder_nein (a b : Wertung) :
    entscheideWertung (Wertung.oder a b) .nein =
      Wertung.oder (entscheideWertung a .nein) (entscheideWertung b .nein) := by
  cases a <;> cases b <;> rfl

/-- `nicht` dreht die Richtung: `ja` für `nicht a` ist `nein` für `a`. -/
theorem entscheideWertung_nicht_ja (a : Wertung) :
    entscheideWertung (Wertung.nicht a) .ja = Wertung.nicht (entscheideWertung a .nein) := by
  cases a <;> rfl

/-- `nicht` dreht die Richtung: `nein` für `nicht a` ist `ja` für `a`. -/
theorem entscheideWertung_nicht_nein (a : Wertung) :
    entscheideWertung (Wertung.nicht a) .nein = Wertung.nicht (entscheideWertung a .ja) := by
  cases a <;> rfl

/-! ## Die Kleene-Verknüpfungen einzeln: monoton und exakt -/

/-- **Satz (Monotonie, `und`)** in beiden Argumenten zugleich. -/
theorem und_monoton : Monoton (fun p : Wertung × Wertung => Wertung.und p.1 p.2) :=
  fun _ _ h => Wertung.und_mono h.1 h.2

/-- **Satz (Monotonie, `oder`)** in beiden Argumenten zugleich. -/
theorem oder_monoton : Monoton (fun p : Wertung × Wertung => Wertung.oder p.1 p.2) :=
  fun _ _ h => Wertung.oder_mono h.1 h.2

/-- **Satz (Monotonie, `nicht`).** -/
theorem nicht_monoton : Monoton Wertung.nicht := fun _ _ h => Wertung.nicht_mono h

/-- **Satz (Exaktheit, `und`):** Ist `und a b` offen, ergibt das Entscheiden aller offenen Argumente mit `ja` den Wert `ja`
    und mit `nein` den Wert `nein`. -/
theorem und_exakt : Exakt (fun p : Wertung × Wertung => Wertung.und p.1 p.2) := by
  rintro ⟨a, b⟩ ho
  have ho' : Wertung.und a b = .offen := Decidable.of_not_not ho
  refine ⟨(entscheideWertung a .ja, entscheideWertung b .ja), (entscheideWertung a .nein, entscheideWertung b .nein),
    ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩,
    ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩, ?_, ?_, ?_⟩
  · show Wertung.und (entscheideWertung a .ja) (entscheideWertung b .ja) ≠ .offen
    rw [← entscheideWertung_und_ja, ho']; decide
  · show Wertung.und (entscheideWertung a .nein) (entscheideWertung b .nein) ≠ .offen
    rw [← entscheideWertung_und_nein, ho']; decide
  · show ¬ Wertung.Verfeinert (Wertung.und (entscheideWertung a .ja) (entscheideWertung b .ja))
      (Wertung.und (entscheideWertung a .nein) (entscheideWertung b .nein))
    rw [← entscheideWertung_und_ja, ← entscheideWertung_und_nein, ho']; decide

/-- **Satz (Exaktheit, `oder`):** wie `und_exakt`. -/
theorem oder_exakt : Exakt (fun p : Wertung × Wertung => Wertung.oder p.1 p.2) := by
  rintro ⟨a, b⟩ ho
  have ho' : Wertung.oder a b = .offen := Decidable.of_not_not ho
  refine ⟨(entscheideWertung a .ja, entscheideWertung b .ja), (entscheideWertung a .nein, entscheideWertung b .nein),
    ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩,
    ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩, ?_, ?_, ?_⟩
  · show Wertung.oder (entscheideWertung a .ja) (entscheideWertung b .ja) ≠ .offen
    rw [← entscheideWertung_oder_ja, ho']; decide
  · show Wertung.oder (entscheideWertung a .nein) (entscheideWertung b .nein) ≠ .offen
    rw [← entscheideWertung_oder_nein, ho']; decide
  · show ¬ Wertung.Verfeinert (Wertung.oder (entscheideWertung a .ja) (entscheideWertung b .ja))
      (Wertung.oder (entscheideWertung a .nein) (entscheideWertung b .nein))
    rw [← entscheideWertung_oder_ja, ← entscheideWertung_oder_nein, ho']; decide

/-- **Satz (Exaktheit, `nicht`):** Ist `nicht a` offen, ist `a` offen, und beide Entscheidungen ergeben `nein` und `ja`. -/
theorem nicht_exakt : Exakt Wertung.nicht := by
  intro a ho
  have ho' : Wertung.nicht a = .offen := Decidable.of_not_not ho
  refine ⟨entscheideWertung a .nein, entscheideWertung a .ja,
    entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, ?_, ?_, ?_⟩
  · show Wertung.nicht (entscheideWertung a .nein) ≠ .offen
    rw [← entscheideWertung_nicht_ja, ho']; decide
  · show Wertung.nicht (entscheideWertung a .ja) ≠ .offen
    rw [← entscheideWertung_nicht_nein, ho']; decide
  · show ¬ Wertung.Verfeinert (Wertung.nicht (entscheideWertung a .nein)) (Wertung.nicht (entscheideWertung a .ja))
    rw [← entscheideWertung_nicht_ja, ← entscheideWertung_nicht_nein, ho']; decide

/-! ## Read-once-Ausdrücke sind exakt -/

open AustrianLawLean.Grundlagen.Wertung.Wertung (Ausdruck)

/-- Die Nummern der Variablen eines Ausdrucks, mit Wiederholungen. -/
def variablen : Ausdruck → List Nat
  | .var i => [i]
  | .const _ => []
  | .und a b => variablen a ++ variablen b
  | .oder a b => variablen a ++ variablen b
  | .nicht a => variablen a

/-- **Read-once:** Jede Variable kommt höchstens einmal vor (die Teile einer Verknüpfung haben keine gemeinsame Variable),
    und keine Konstante ist `offen`. -/
def Einmalig : Ausdruck → Prop
  | .var _ => True
  | .const w => w ≠ .offen
  | .und a b => Einmalig a ∧ Einmalig b ∧ ∀ i, i ∈ variablen a → i ∉ variablen b
  | .oder a b => Einmalig a ∧ Einmalig b ∧ ∀ i, i ∈ variablen a → i ∉ variablen b
  | .nicht a => Einmalig a

/-- Entscheidet jede offene Variable des Ausdrucks in Richtung `pos` (bei `true` so, dass der Ausdruck möglichst `ja` wird),
    unter `nicht` in der Gegenrichtung. Variablen außerhalb des Ausdrucks bleiben. -/
def belege : Bool → Ausdruck → (Nat → Wertung) → (Nat → Wertung)
  | pos, .var i, b => fun j => if j = i then entscheideWertung (b i) (Wertung.ofBool pos) else b j
  | _, .const _, b => b
  | pos, .und x y, b => belege pos y (belege pos x b)
  | pos, .oder x y, b => belege pos y (belege pos x b)
  | pos, .nicht x, b => belege (!pos) x b

/-- Der Wert hängt nur an den Variablen des Ausdrucks. -/
theorem wert_lokal (e : Ausdruck) : ∀ {b b' : Nat → Wertung}, (∀ i, i ∈ variablen e → b i = b' i) →
    e.wert b = e.wert b' := by
  induction e with
  | var i => intro b b' h; exact h i (by simp [variablen])
  | const w => intro _ _ _; rfl
  | und x y ihx ihy =>
      intro b b' h
      simp only [Ausdruck.wert]
      rw [ihx (fun i hi => h i (List.mem_append_left _ hi)), ihy (fun i hi => h i (List.mem_append_right _ hi))]
  | oder x y ihx ihy =>
      intro b b' h
      simp only [Ausdruck.wert]
      rw [ihx (fun i hi => h i (List.mem_append_left _ hi)), ihy (fun i hi => h i (List.mem_append_right _ hi))]
  | nicht x ih =>
      intro b b' h
      simp only [Ausdruck.wert]
      rw [ih h]

/-- `belege` ändert nur Variablen des Ausdrucks. -/
theorem belege_ausserhalb (e : Ausdruck) : ∀ (pos : Bool) (b : Nat → Wertung) (i : Nat),
    i ∉ variablen e → belege pos e b i = b i := by
  induction e with
  | var j =>
      intro pos b i h
      have hij : i ≠ j := fun hij => h (by simp [variablen, hij])
      simp [belege, hij]
  | const _ => intro _ _ _ _; rfl
  | und x y ihx ihy =>
      intro pos b i h
      simp only [variablen, List.mem_append, not_or] at h
      simp only [belege]
      rw [ihy pos _ i h.2, ihx pos b i h.1]
  | oder x y ihx ihy =>
      intro pos b i h
      simp only [variablen, List.mem_append, not_or] at h
      simp only [belege]
      rw [ihy pos _ i h.2, ihx pos b i h.1]
  | nicht x ih => intro pos b i h; exact ih (!pos) b i h

/-- `belege` verfeinert die Belegung. -/
theorem belege_verfeinert (e : Ausdruck) : ∀ (pos : Bool) (b : Nat → Wertung) (i : Nat),
    Wertung.Verfeinert (b i) (belege pos e b i) := by
  induction e with
  | var j =>
      intro pos b i
      simp only [belege]
      by_cases hij : i = j
      · subst hij; simp only [↓reduceIte]; exact entscheideWertung_verfeinert _ _
      · simp only [hij, ↓reduceIte]; exact Wertung.verfeinert_refl _
  | const _ => intro _ _ i; exact Wertung.verfeinert_refl _
  | und x y ihx ihy => intro pos b i; exact Wertung.verfeinert_trans (ihx pos b i) (ihy pos _ i)
  | oder x y ihx ihy => intro pos b i; exact Wertung.verfeinert_trans (ihx pos b i) (ihy pos _ i)
  | nicht x ih => intro pos b i; exact ih (!pos) b i

/-- `entscheideWertung` in Richtung `pos` verteilt sich über `und`. -/
theorem entscheideWertung_und (a c : Wertung) (pos : Bool) :
    entscheideWertung (Wertung.und a c) (Wertung.ofBool pos) =
      Wertung.und (entscheideWertung a (Wertung.ofBool pos)) (entscheideWertung c (Wertung.ofBool pos)) := by
  cases pos
  · exact entscheideWertung_und_nein a c
  · exact entscheideWertung_und_ja a c

/-- `entscheideWertung` in Richtung `pos` verteilt sich über `oder`. -/
theorem entscheideWertung_oder (a c : Wertung) (pos : Bool) :
    entscheideWertung (Wertung.oder a c) (Wertung.ofBool pos) =
      Wertung.oder (entscheideWertung a (Wertung.ofBool pos)) (entscheideWertung c (Wertung.ofBool pos)) := by
  cases pos
  · exact entscheideWertung_oder_nein a c
  · exact entscheideWertung_oder_ja a c

/-- `entscheideWertung` in Richtung `pos` geht unter `nicht` in die Gegenrichtung. -/
theorem entscheideWertung_nicht (a : Wertung) (pos : Bool) :
    entscheideWertung (Wertung.nicht a) (Wertung.ofBool pos) =
      Wertung.nicht (entscheideWertung a (Wertung.ofBool (!pos))) := by
  cases pos
  · exact entscheideWertung_nicht_nein a
  · exact entscheideWertung_nicht_ja a

/-- **Satz (read-once, Kern der Exaktheit):** In einem read-once-Ausdruck ergibt das Entscheiden aller offenen Variablen in
    Richtung `pos` genau das in Richtung `pos` entschiedene Ergebnis: Ein offenes Ergebnis wird bei `pos = true` zu `ja` und
    bei `pos = false` zu `nein`, ein entschiedenes bleibt. -/
theorem wert_belege (e : Ausdruck) (h : Einmalig e) : ∀ (pos : Bool) (b : Nat → Wertung),
    e.wert (belege pos e b) = entscheideWertung (e.wert b) (Wertung.ofBool pos) := by
  induction e with
  | var i => intro pos b; simp [Ausdruck.wert, belege]
  | const w =>
      intro pos b
      simp only [Einmalig] at h
      exact (entscheideWertung_bestimmt w _ h).symm
  | und x y ihx ihy =>
      simp only [Einmalig] at h
      obtain ⟨hx, hy, hd⟩ := h
      intro pos b
      have e1 : x.wert (belege pos y (belege pos x b)) = x.wert (belege pos x b) :=
        wert_lokal x (fun i hi => belege_ausserhalb y pos _ i (hd i hi))
      have e2 : y.wert (belege pos x b) = y.wert b :=
        wert_lokal y (fun i hi => belege_ausserhalb x pos b i (fun hx' => hd i hx' hi))
      simp only [Ausdruck.wert, belege]
      rw [e1, ihx hx pos b, ihy hy pos (belege pos x b), e2, entscheideWertung_und]
  | oder x y ihx ihy =>
      simp only [Einmalig] at h
      obtain ⟨hx, hy, hd⟩ := h
      intro pos b
      have e1 : x.wert (belege pos y (belege pos x b)) = x.wert (belege pos x b) :=
        wert_lokal x (fun i hi => belege_ausserhalb y pos _ i (hd i hi))
      have e2 : y.wert (belege pos x b) = y.wert b :=
        wert_lokal y (fun i hi => belege_ausserhalb x pos b i (fun hx' => hd i hx' hi))
      simp only [Ausdruck.wert, belege]
      rw [e1, ihx hx pos b, ihy hy pos (belege pos x b), e2, entscheideWertung_oder]
  | nicht x ih =>
      simp only [Einmalig] at h
      intro pos b
      simp only [Ausdruck.wert, belege]
      rw [ih h (!pos) b, entscheideWertung_nicht]

/-- **Satz (Monotonie der Ausdrücke):** jeder Ausdruck, `Wertung.wert_mono` in der Sprache der Schnittstelle. -/
theorem ausdruck_monoton (e : Ausdruck) : Monoton (fun b : Nat → Wertung => e.wert b) := Wertung.wert_mono e

/-- **Satz (Exaktheit read-once, AP 203):** Ein read-once-Ausdruck ohne Konstante `offen` ist exakt: Ist er offen, ergibt das
    Entscheiden der offenen Variablen nach ihrem Vorzeichen einmal `ja` und einmal `nein`. -/
theorem einmalig_exakt (e : Ausdruck) (h : Einmalig e) : Exakt (fun b : Nat → Wertung => e.wert b) := by
  intro b ho
  have ho' : e.wert b = .offen := Decidable.of_not_not ho
  refine ⟨belege true e b, belege false e b, belege_verfeinert e true b, belege_verfeinert e false b, ?_, ?_, ?_⟩
  · show e.wert (belege true e b) ≠ .offen
    rw [wert_belege e h true b, ho']; decide
  · show e.wert (belege false e b) ≠ .offen
    rw [wert_belege e h false b, ho']; decide
  · show ¬ Wertung.Verfeinert (e.wert (belege true e b)) (e.wert (belege false e b))
    rw [wert_belege e h true b, wert_belege e h false b, ho']; decide

/-- **Satz (offen genau bei zwei verschiedenen Entscheidungen, read-once):** Ein read-once-Ausdruck ist bei `b` genau dann
    offen, wenn zwei Verfeinerungen von `b` verschiedene entschiedene Werte ergeben. -/
theorem einmalig_offen_gdw (e : Ausdruck) (h : Einmalig e) (b : Nat → Wertung) :
    e.wert b = .offen ↔
      ∃ b1 b2 : Nat → Wertung, (∀ i, Wertung.Verfeinert (b i) (b1 i)) ∧ (∀ i, Wertung.Verfeinert (b i) (b2 i)) ∧
        e.wert b1 ≠ .offen ∧ e.wert b2 ≠ .offen ∧ e.wert b1 ≠ e.wert b2 :=
  Decidable.not_not.symm.trans
    (offen_gdw (f := fun b : Nat → Wertung => e.wert b) wertung_maximal (ausdruck_monoton e) (einmalig_exakt e h) b)

/-! ## Die Grenze: Kleene ist nicht Supervaluation -/

/-- Der Ausdruck `x ∨ ¬x` mit `x` = Wertung 0 (tertium non datur). -/
def tertiumNonDatur : Ausdruck := .oder (.var 0) (.nicht (.var 0))

/-- Die Belegung, in der alles offen ist. -/
def alleOffen : Nat → Wertung := fun _ => .offen

/-- **Befund (Kleene ist nicht Supervaluation):** `x ∨ ¬x` ist bei offenem `x` offen, obwohl beide Entscheidungen von `x` den
    Wert `ja` ergeben. Das offene Ergebnis hängt also nicht wirklich an `x`. -/
theorem kleene_nicht_supervaluation :
    tertiumNonDatur.wert alleOffen = .offen ∧ tertiumNonDatur.wert (fun _ => .ja) = .ja ∧
      tertiumNonDatur.wert (fun _ => .nein) = .ja := by decide

/-- **Satz (Gegenbeispiel zur allgemeinen Exaktheit):** `x ∨ ¬x` ist nicht exakt: Jede Verfeinerung von „alles offen“ ergibt
    `offen` oder `ja`, nie `nein`; zwei unvereinbare entschiedene Ergebnisse gibt es nicht. -/
theorem tertium_nicht_exakt : ¬ Exakt (fun b : Nat → Wertung => tertiumNonDatur.wert b) := by
  intro hx
  obtain ⟨b1, b2, _, _, e1, e2, hn⟩ := hx alleOffen (fun h => h (kleene_nicht_supervaluation.1))
  have werte : ∀ b : Nat → Wertung, tertiumNonDatur.wert b ≠ .offen → tertiumNonDatur.wert b = .ja := by
    intro b hb
    simp only [tertiumNonDatur, Ausdruck.wert] at hb ⊢
    revert hb
    cases b 0 <;> decide
  apply hn
  show Wertung.Verfeinert (tertiumNonDatur.wert b1) (tertiumNonDatur.wert b2)
  rw [werte b1 e1, werte b2 e2]
  exact Wertung.verfeinert_refl _

/-- Ausgewiesen: `x ∨ ¬x` ist nicht read-once (die Variable 0 steht in beiden Teilen). -/
theorem tertium_nicht_einmalig : ¬ Einmalig tertiumNonDatur := by
  intro h
  simp only [tertiumNonDatur, Einmalig] at h
  exact h.2.2 0 (by simp [variablen]) (by simp [variablen])

/-- **Satz (Konstante `offen`):** Der Ausdruck `offen` ist offen, aber keine Verfeinerung entscheidet ihn: nicht exakt. Deshalb
    verlangt `Einmalig`, dass keine Konstante `offen` vorkommt. -/
theorem konstante_offen_nicht_exakt : ¬ Exakt (fun b : Nat → Wertung => (Ausdruck.const .offen).wert b) := by
  intro hx
  obtain ⟨_, _, _, _, e1, _, _⟩ := hx alleOffen (fun h => h rfl)
  exact e1 rfl

/-- Nicht-Leerheit von `einmalig_exakt`: `x ∧ ¬y` ist read-once, bei offenen Wertungen offen, und die beiden Verfeinerungen
    aus `belege` ergeben `ja` und `nein`. -/
theorem beispiel_einmalig :
    let e : Ausdruck := .und (.var 0) (.nicht (.var 1))
    Einmalig e ∧ e.wert alleOffen = .offen ∧ e.wert (belege true e alleOffen) = .ja ∧
      e.wert (belege false e alleOffen) = .nein := by
  refine ⟨⟨trivial, trivial, ?_⟩, by decide, by decide, by decide⟩
  intro i hi
  simp only [variablen, List.mem_singleton] at hi ⊢
  omega

/-- Nicht-Leerheit mit entschiedener Konstante: `ja ∧ x` ist read-once, bei offenem `x` offen, und die beiden Verfeinerungen aus
    `belege` ergeben `ja` und `nein`. -/
theorem beispiel_einmalig_konstante :
    let e : Ausdruck := .und (.const .ja) (.var 0)
    Einmalig e ∧ e.wert alleOffen = .offen ∧ e.wert (belege true e alleOffen) = .ja ∧
      e.wert (belege false e alleOffen) = .nein := by
  refine ⟨⟨(by decide : Wertung.ja ≠ Wertung.offen), trivial, ?_⟩, by decide, by decide, by decide⟩
  intro i hi
  simp [variablen] at hi

end AustrianLawLean.Grundlagen.WertungSchnittstelle
