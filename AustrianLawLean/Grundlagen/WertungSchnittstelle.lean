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
* **Vollständigkeit:** `Vollstaendig f` heißt: Ist die Eingabe entschieden (`Verfeinerbar.Entschieden` des Eingabetyps), ist
  das Ergebnis entschieden. Das ist weder `Monoton` noch `Exakt`. Aus `Exakt` folgt es, wenn Entschiedenes unter Verfeinerung
  unverändert bleibt (`Exakt.vollstaendig`); `und`, `oder`, `nicht` und read-once-Ausdrücke sind vollständig
  (`und_vollstaendig`, `oder_vollstaendig`, `nicht_vollstaendig`, `einmalig_vollstaendig`), `x ∨ ¬x` ebenfalls
  (`tertium_vollstaendig`), die Konstante `offen` nicht (`konstante_offen_nicht_vollstaendig`).
* **Exaktheit zusammensetzen:** Kombinatoren, mit denen ein Fach-Modul Exaktheit aus den Teilen folgert, statt sie je Modul
  neu zu beweisen. Sie gelten nur dort, wo sie wahr sind (Kleene ist nicht Supervaluation): `Exakt.nicht`;
  `Exakt.ofBool_und` und `Exakt.ofBool_oder` (eine feststehende Tatsache links vor einem exakten Teil); `Exakt.prod_und` und
  `Exakt.prod_oder` (zwei exakte Teile über getrennten Eingaben); `Exakt.fst` und `Exakt.snd` (ein Teil sieht nur eine
  Komponente des Paares); `Exakt.zerlegt` und `Monoton.zerlegt` (ein Ergebnis `g a (r a)`, in das die
  Wertungen nur über `r` eingehen); `flach_monoton_exakt` (ein flacher Ergebnistyp, der aus einer exakten Wertung `W` und zwei
  Zweigen `X`, `Y` gebildet wird). Beispiele stehen in dieser Datei für `Exakt.nicht`, `Exakt.ofBool_und`, `Exakt.ofBool_oder`,
  `Exakt.prod_und`, `Exakt.fst`, `Exakt.snd` und `flach_monoton_exakt` (`beispiel_kombinatoren`, `beispiel_ofBool_und`,
  `beispiel_projektion`, `beispiel_flach`); `Exakt.prod_oder`, `Exakt.zerlegt` und `Monoton.zerlegt` zeigen die Fach-Module
  (etwa `PRG.Gewaehrleistung.ersatz_monoton_exakt`).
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
* `Verfeinerbar.Entschieden` eines Eingabetyps (Lage, Paar, Belegung) benutzt nur `Vollstaendig`. Die älteren Fach-Module
  (DSG, IFG, StGB, Fund und andere) haben die Instanz, aber noch keinen `Vollstaendig`-Satz; er wäre über `Exakt.vollstaendig`
  zu haben, braucht aber je Modul den Nachweis, dass Entschiedenes bei Verfeinerung unverändert bleibt.
* Die Kombinatoren decken nicht jede Verknüpfung: `Exakt.prod_und` und `Exakt.prod_oder` brauchen getrennte Eingaben. Teilen
  zwei Teile dieselbe Wertung, muss das Modul sie über `Exakt.zerlegt` oder von Hand zusammenführen.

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

/-- Eine aus einer Tatsache gebildete Wertung (`Wertung.ofBool`) ist entschieden und bleibt, wie sie ist. -/
theorem entscheideWertung_ofBool (b : Bool) (w : Wertung) :
    entscheideWertung (Wertung.ofBool b) w = Wertung.ofBool b := by
  cases b <;> rfl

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

/-! ## Vollständigkeit: entschiedene Eingabe, entschiedenes Ergebnis (AP 209c, Issues #800, #801) -/

/-- **Vollständigkeit:** Ist die Eingabe entschieden (keine Wertung offen), ist das Ergebnis entschieden. Das ist etwas anderes
    als `Exakt` (das offene Ergebnisse auf offene Wertungen zurückführt) und als `Monoton`: `x ∨ ¬x` ist vollständig, aber nicht
    exakt (`tertium_vollstaendig`, `tertium_nicht_exakt`), die Konstante `offen` ist weder vollständig noch exakt
    (`konstante_offen_nicht_vollstaendig`). Eine Fachfunktion, die für entschiedene Eingaben ein Ergebnis ohne Offen-Ausgang
    liefert, sagt das mit `… : Vollstaendig …`; so liest ein Satz das `Verfeinerbar.Entschieden` des Eingabetyps. -/
def Vollstaendig {α β : Type} [Verfeinerbar α] [Verfeinerbar β] (f : α → β) : Prop :=
  ∀ a : α, Entschieden a → Entschieden (f a)

/-- **Satz (exakt ⇒ vollständig):** Ist `f` exakt und werden entschiedene Eingaben von keiner Verfeinerung geändert (der
    zweite Teil von `EntschiedenMaximal`), ist `f` vollständig: Wäre das Ergebnis bei einer entschiedenen Eingabe offen,
    lieferte `Exakt` zwei Verfeinerungen mit entschiedenem Ergebnis, die aber die Eingabe selbst sind. -/
theorem Exakt.vollstaendig {α β : Type} [Verfeinerbar α] [Verfeinerbar β] {f : α → β}
    (hα : ∀ a a' : α, Entschieden a → Verfeinert a a' → a' = a) (hx : Exakt f) : Vollstaendig f := by
  intro a ha
  refine Classical.byContradiction fun ho => ?_
  obtain ⟨a1, _, h1, _, e1, _, _⟩ := hx a ho
  rw [hα a a1 ha h1] at e1
  exact ho e1

/-- **Satz (Paare):** Sind in beiden Typen die entschiedenen Werte maximal, auch im Paar. -/
theorem entschiedenMaximal_prod {α β : Type} [Verfeinerbar α] [Verfeinerbar β]
    (hα : EntschiedenMaximal α) (hβ : EntschiedenMaximal β) : EntschiedenMaximal (α × β) :=
  ⟨fun p => ⟨hα.1 p.1, hβ.1 p.2⟩,
   fun p q hp h => Prod.ext (hα.2 p.1 q.1 hp.1 h.1) (hβ.2 p.2 q.2 hp.2 h.2)⟩

/-- **Satz (Belegungen):** Sind in `β` die entschiedenen Werte maximal, auch in Belegungen `ι → β`. -/
theorem entschiedenMaximal_belegung {ι β : Type} [Verfeinerbar β] (hβ : EntschiedenMaximal β) :
    EntschiedenMaximal (ι → β) :=
  ⟨fun b i => hβ.1 (b i), fun b b' hb h => funext fun i => hβ.2 (b i) (b' i) (hb i) (h i)⟩

/-- **Satz (Vollständigkeit, `und`):** Sind beide Argumente entschieden, ist `und` entschieden. -/
theorem und_vollstaendig : Vollstaendig (fun p : Wertung × Wertung => Wertung.und p.1 p.2) :=
  Exakt.vollstaendig (entschiedenMaximal_prod wertung_maximal wertung_maximal).2 und_exakt

/-- **Satz (Vollständigkeit, `oder`).** -/
theorem oder_vollstaendig : Vollstaendig (fun p : Wertung × Wertung => Wertung.oder p.1 p.2) :=
  Exakt.vollstaendig (entschiedenMaximal_prod wertung_maximal wertung_maximal).2 oder_exakt

/-- **Satz (Vollständigkeit, `nicht`).** -/
theorem nicht_vollstaendig : Vollstaendig Wertung.nicht :=
  Exakt.vollstaendig wertung_maximal.2 nicht_exakt

/-! ## Exaktheit zusammensetzen (AP 209c, Issues #800, #801)

Kleine Bausteine für Fach-Ergebnisse, die als Kleene-Ausdruck von Wertungen der Eingabe gebaut sind. Alle Sätze gelten nur dort,
wo Exaktheit stimmt: **Kleene ist nicht Supervaluation** (`tertium_nicht_exakt`). Deshalb verbindet `Exakt.prod_und` zwei Funktionen
auf **verschiedenen** Eingaben (einem Paar), nie zwei Funktionen derselben Eingabe (`x ∧ ¬x` ist bei offenem `x` offen, aber
jede Verfeinerung ergibt `nein`). Die Konstante ist stets eine entschiedene Tatsache (`Wertung.ofBool`), nie `offen`
(`konstante_offen_nicht_exakt`). -/

/-- **Satz (Identität):** Die Wertung selbst ist exakt: Ist sie offen, ergeben `ja` und `nein` zwei verschiedene entschiedene
    Werte. Grundbaustein der Kombinatoren unten. -/
theorem exakt_wertung : Exakt (fun w : Wertung => w) := by
  intro w ho
  have ho' : w = .offen := Decidable.of_not_not ho
  subst ho'
  exact ⟨.ja, .nein, Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, (by decide : Wertung.ja ≠ .offen),
    (by decide : Wertung.nein ≠ .offen), (by decide : ¬ Wertung.Verfeinert .ja .nein)⟩

/-- **Satz (Exaktheit, Verneinung):** Ist `f` exakt, ist `nicht (f a)` exakt: Dieselben zwei Verfeinerungen ergeben
    entgegengesetzte, also wieder verschiedene entschiedene Werte. -/
theorem Exakt.nicht {α : Type} [Verfeinerbar α] {f : α → Wertung} (hf : Exakt f) :
    Exakt (fun a => Wertung.nicht (f a)) := by
  intro a ho
  have ho' : f a = .offen := by
    have h : Wertung.nicht (f a) = .offen := Decidable.of_not_not ho
    revert h; generalize f a = x; cases x <;> decide
  obtain ⟨a1, a2, h1, h2, e1, e2, hn⟩ := hf a (fun h => h ho')
  have e1' : f a1 ≠ .offen := e1
  have e2' : f a2 ≠ .offen := e2
  refine ⟨a1, a2, h1, h2, ?_, ?_, ?_⟩
  · show Wertung.nicht (f a1) ≠ .offen
    revert e1'; generalize f a1 = x; cases x <;> decide
  · show Wertung.nicht (f a2) ≠ .offen
    revert e2'; generalize f a2 = x; cases x <;> decide
  · show ¬ Wertung.Verfeinert (Wertung.nicht (f a1)) (Wertung.nicht (f a2))
    intro hv
    apply hn
    have := Wertung.nicht_mono hv
    rwa [Wertung.nicht_nicht, Wertung.nicht_nicht] at this

/-- **Satz (Exaktheit, `und` mit einer Tatsache):** Ist `f` exakt und `b` eine entschiedene Tatsache, ist `ofBool b ∧ f a`
    exakt: Bei `b = true` ist es `f a`, bei `b = false` stets `nein` (nie offen). -/
theorem Exakt.ofBool_und {α : Type} [Verfeinerbar α] {f : α → Wertung} (b : Bool) (hf : Exakt f) :
    Exakt (fun a => Wertung.und (Wertung.ofBool b) (f a)) := by
  cases b
  · intro a ho
    have h : Wertung.und (Wertung.ofBool false) (f a) ≠ .offen := by
      generalize f a = x; cases x <;> decide
    exact absurd h ho
  · have h : ∀ x : Wertung, Wertung.und (Wertung.ofBool true) x = x := by intro x; cases x <;> rfl
    have : (fun a => Wertung.und (Wertung.ofBool true) (f a)) = f := funext fun a => h (f a)
    rw [this]; exact hf

/-- **Satz (Exaktheit, `oder` mit einer Tatsache):** Ist `f` exakt und `b` eine entschiedene Tatsache, ist `ofBool b ∨ f a`
    exakt: Bei `b = false` ist es `f a`, bei `b = true` stets `ja` (nie offen). -/
theorem Exakt.ofBool_oder {α : Type} [Verfeinerbar α] {f : α → Wertung} (b : Bool) (hf : Exakt f) :
    Exakt (fun a => Wertung.oder (Wertung.ofBool b) (f a)) := by
  cases b
  · have h : ∀ x : Wertung, Wertung.oder (Wertung.ofBool false) x = x := by intro x; cases x <;> rfl
    have : (fun a => Wertung.oder (Wertung.ofBool false) (f a)) = f := funext fun a => h (f a)
    rw [this]; exact hf
  · intro a ho
    have h : Wertung.oder (Wertung.ofBool true) (f a) ≠ .offen := by
      generalize f a = x; cases x <;> decide
    exact absurd h ho

/-- Hilfssatz zu `Exakt.ja_nein`: Zwei entschiedene Wertungen, von denen die erste die zweite nicht verfeinert, sind `ja` und
    `nein` oder `nein` und `ja`. -/
private theorem ja_nein_faelle (x y : Wertung) (hx : x ≠ .offen) (hy : y ≠ .offen) (hn : ¬ Wertung.Verfeinert x y) :
    (x = .ja ∧ y = .nein) ∨ (x = .nein ∧ y = .ja) := by
  cases x <;> cases y <;> simp_all [Wertung.Verfeinert]

/-- Hilfssatz: Ist `f a` offen und `f` exakt, gibt es zwei Verfeinerungen, die `f` zu `ja` und zu `nein` entscheiden. -/
theorem Exakt.ja_nein {α : Type} [Verfeinerbar α] {f : α → Wertung} (hf : Exakt f) {a : α} (ho : f a = .offen) :
    ∃ aj an : α, Verfeinert a aj ∧ Verfeinert a an ∧ f aj = .ja ∧ f an = .nein := by
  obtain ⟨a1, a2, h1, h2, e1, e2, hn⟩ := hf a (fun h => h ho)
  rcases ja_nein_faelle (f a1) (f a2) e1 e2 hn with ⟨hx, hy⟩ | ⟨hx, hy⟩
  · exact ⟨a1, a2, h1, h2, hx, hy⟩
  · exact ⟨a2, a1, h2, h1, hy, hx⟩

/-- **Satz (Exaktheit, `und` zweier Eingaben):** Sind `f` und `g` exakt, ist `(f a) ∧ (g b)` auf dem Paar `(a, b)` exakt (die
    Eingaben `a` und `b` sind unabhängig: jede Wertung steht nur in einem der beiden Teile). Gebraucht wird, dass jede Eingabe
    sich selbst verfeinert (`Verfeinert a a`), denn eine der beiden Eingaben bleibt, wie sie ist, wenn die andere entschieden
    wird. -/
theorem Exakt.prod_und {α β : Type} [Verfeinerbar α] [Verfeinerbar β] {f : α → Wertung} {g : β → Wertung}
    (hα : ∀ a : α, Verfeinert a a) (hβ : ∀ b : β, Verfeinert b b) (hf : Exakt f) (hg : Exakt g) :
    Exakt (fun p : α × β => Wertung.und (f p.1) (g p.2)) := by
  rintro ⟨a, b⟩ ho
  have ho' : Wertung.und (f a) (g b) = .offen := Decidable.of_not_not ho
  have hcase : (f a = .offen ∧ g b = .ja) ∨ (f a = .offen ∧ g b = .offen) ∨ (f a = .ja ∧ g b = .offen) := by
    revert ho'; generalize f a = x; generalize g b = y; cases x <;> cases y <;> decide
  -- zwei Verfeinerungen des Paars mit den Ergebnissen `ja` und `nein`
  have key : ∃ p1 p2 : α × β, Verfeinert (a, b) p1 ∧ Verfeinert (a, b) p2 ∧
      Wertung.und (f p1.1) (g p1.2) = .ja ∧ Wertung.und (f p2.1) (g p2.2) = .nein := by
    rcases hcase with ⟨hfa, hgb⟩ | ⟨hfa, hgb⟩ | ⟨hfa, hgb⟩
    · obtain ⟨aj, an, h1, h2, e1, e2⟩ := hf.ja_nein hfa
      exact ⟨(aj, b), (an, b), ⟨h1, hβ b⟩, ⟨h2, hβ b⟩, by simp [e1, hgb, Wertung.und], by simp [e2, hgb, Wertung.und]⟩
    · obtain ⟨aj, an, h1, h2, e1, e2⟩ := hf.ja_nein hfa
      obtain ⟨bj, bn, k1, k2, d1, d2⟩ := hg.ja_nein hgb
      exact ⟨(aj, bj), (an, bn), ⟨h1, k1⟩, ⟨h2, k2⟩, by simp [e1, d1, Wertung.und], by simp [e2, d2, Wertung.und]⟩
    · obtain ⟨bj, bn, k1, k2, d1, d2⟩ := hg.ja_nein hgb
      exact ⟨(a, bj), (a, bn), ⟨hα a, k1⟩, ⟨hα a, k2⟩, by simp [hfa, d1, Wertung.und], by simp [hfa, d2, Wertung.und]⟩
  obtain ⟨p1, p2, h1, h2, e1, e2⟩ := key
  refine ⟨p1, p2, h1, h2, ?_, ?_, ?_⟩
  · show Wertung.und (f p1.1) (g p1.2) ≠ .offen
    rw [e1]; decide
  · show Wertung.und (f p2.1) (g p2.2) ≠ .offen
    rw [e2]; decide
  · show ¬ Wertung.Verfeinert (Wertung.und (f p1.1) (g p1.2)) (Wertung.und (f p2.1) (g p2.2))
    rw [e1, e2]; decide

/-- Hilfssatz (De Morgan in Kleene-Logik): `a ∨ b = ¬(¬a ∧ ¬b)`. -/
private theorem oder_eq_nicht_und (x y : Wertung) :
    Wertung.oder x y = Wertung.nicht (Wertung.und (Wertung.nicht x) (Wertung.nicht y)) := by
  cases x <;> cases y <;> rfl

/-- **Satz (Exaktheit, `oder` zweier Eingaben):** wie `Exakt.prod_und`; nach De Morgan (`a ∨ b = ¬(¬a ∧ ¬b)`) aus `Exakt.prod_und`
    und `Exakt.nicht`. -/
theorem Exakt.prod_oder {α β : Type} [Verfeinerbar α] [Verfeinerbar β] {f : α → Wertung} {g : β → Wertung}
    (hα : ∀ a : α, Verfeinert a a) (hβ : ∀ b : β, Verfeinert b b) (hf : Exakt f) (hg : Exakt g) :
    Exakt (fun p : α × β => Wertung.oder (f p.1) (g p.2)) := by
  have h := (Exakt.prod_und hα hβ hf.nicht hg.nicht).nicht
  have e : (fun p : α × β => Wertung.oder (f p.1) (g p.2)) =
      fun p : α × β => Wertung.nicht (Wertung.und (Wertung.nicht (f p.1)) (Wertung.nicht (g p.2))) :=
    funext fun p => oder_eq_nicht_und _ _
  rw [e]; exact h

/-- **Satz (Exaktheit, Projektion auf die erste Komponente):** Ist `f` exakt, ist `p ↦ f p.1` auf dem Paar exakt, wenn jede zweite
    Komponente sich selbst verfeinert (`hβ`): Die zweite Komponente bleibt in den beiden Verfeinerungen unverändert. So
    behandelt man einen Zweig, der eine der beiden Wertungen gar nicht liest. -/
theorem Exakt.fst {α β γ : Type} [Verfeinerbar α] [Verfeinerbar β] [Verfeinerbar γ] {f : α → γ}
    (hβ : ∀ b : β, Verfeinert b b) (hf : Exakt f) : Exakt (fun p : α × β => f p.1) := by
  intro p ho
  obtain ⟨a1, a2, h1, h2, e1, e2, hn⟩ := hf p.1 ho
  exact ⟨(a1, p.2), (a2, p.2), ⟨h1, hβ _⟩, ⟨h2, hβ _⟩, e1, e2, hn⟩

/-- **Satz (Exaktheit, Projektion auf die zweite Komponente):** wie `Exakt.fst`. -/
theorem Exakt.snd {α β γ : Type} [Verfeinerbar α] [Verfeinerbar β] [Verfeinerbar γ] {f : β → γ}
    (hα : ∀ a : α, Verfeinert a a) (hf : Exakt f) : Exakt (fun p : α × β => f p.2) := by
  intro p ho
  obtain ⟨b1, b2, h1, h2, e1, e2, hn⟩ := hf p.2 ho
  exact ⟨(p.1, b1), (p.1, b2), ⟨hα _, h1⟩, ⟨hα _, h2⟩, e1, e2, hn⟩

/-- **Satz (Zerlegung, Exaktheit):** Eine Fachfunktion `a ↦ g a (r a)`, die eine Wertung der Eingabe (`r a`, etwa ein Feld oder ein
    Paar von Feldern) mit festen Tatsachen verknüpft (`g a`; Verfeinern ändert `g` nicht: `hfix`), ist exakt, wenn jedes `g a` exakt ist
    (aus den Kombinatoren) und sich jede Verfeinerung von `r a` zu einer Verfeinerung von `a` heben lässt (`hlift`). -/
theorem Exakt.zerlegt {α β γ : Type} [Verfeinerbar α] [Verfeinerbar β] [Verfeinerbar γ] {g : α → γ → β} {r : α → γ}
    (hg : ∀ a, Exakt (g a)) (hfix : ∀ a a', Verfeinert a a' → g a' = g a)
    (hlift : ∀ a c, Verfeinert (r a) c → ∃ a', Verfeinert a a' ∧ r a' = c) :
    Exakt (fun a => g a (r a)) := by
  intro a ho
  obtain ⟨c1, c2, h1, h2, e1, e2, hn⟩ := hg a (r a) ho
  obtain ⟨a1, ha1, hr1⟩ := hlift a c1 h1
  obtain ⟨a2, ha2, hr2⟩ := hlift a c2 h2
  refine ⟨a1, a2, ha1, ha2, ?_, ?_, ?_⟩
  · show Entschieden (g a1 (r a1))
    rw [hfix a a1 ha1, hr1]; exact e1
  · show Entschieden (g a2 (r a2))
    rw [hfix a a2 ha2, hr2]; exact e2
  · show ¬ Verfeinert (g a1 (r a1)) (g a2 (r a2))
    rw [hfix a a1 ha1, hfix a a2 ha2, hr1, hr2]; exact hn

/-- **Satz (Zerlegung, Monotonie):** wie `Exakt.zerlegt`; verlangt `r` monoton und jedes `g a` monoton. -/
theorem Monoton.zerlegt {α β γ : Type} [Verfeinerbar α] [Verfeinerbar β] [Verfeinerbar γ] {g : α → γ → β} {r : α → γ}
    (hg : ∀ a, Monoton (g a)) (hfix : ∀ a a', Verfeinert a a' → g a' = g a) (hr : Monoton r) :
    Monoton (fun a => g a (r a)) := by
  intro a a' h
  show Verfeinert (g a (r a)) (g a' (r a'))
  rw [hfix a a' h]
  exact hg a _ _ (hr a a' h)

/-- **Satz (Exaktheit durch Entscheiden in beide Richtungen, AP 209c Gruppe 7):** Gibt es zu jeder Richtung `pos` eine
    Verfeinerung `e pos a` der Eingabe, deren Ergebnis das in Richtung `pos` entschiedene Ergebnis von `a` ist
    (`entscheideWertung (f a) (ofBool pos)`: offen wird `ja` beziehungsweise `nein`, Entschiedenes bleibt), ist `f` exakt.
    Das ist der Weg für Funktionen, die mehrere Wertungen derselben Eingabe als read-once-Ausdruck verknüpfen (Kleene-„und“,
    „oder“ und „nicht“ über Tatsachen): `e pos` entscheidet alle offenen Wertungen der Eingabe mit `entscheideWertung`, und
    `he` folgt aus den Verteilungssätzen `entscheideWertung_und`, `entscheideWertung_oder`, `entscheideWertung_nicht` und
    `entscheideWertung_ofBool`. Kein Ersatz für Supervaluation: Kommt eine Wertung zweimal vor, gilt `he` nicht
    (`tertium_nicht_exakt`). -/
theorem Exakt.entscheide {α : Type} [Verfeinerbar α] {f : α → Wertung} (e : Bool → α → α)
    (hv : ∀ pos a, Verfeinert a (e pos a))
    (he : ∀ pos a, f (e pos a) = entscheideWertung (f a) (Wertung.ofBool pos)) : Exakt f := by
  intro a ho
  have ho' : f a = .offen := Decidable.of_not_not ho
  refine ⟨e true a, e false a, hv true a, hv false a, ?_, ?_, ?_⟩
  · show f (e true a) ≠ .offen
    rw [he, ho']; decide
  · show f (e false a) ≠ .offen
    rw [he, ho']; decide
  · show ¬ Wertung.Verfeinert (f (e true a)) (f (e false a))
    rw [he, he, ho']; decide

/-- **Satz (flacher Ergebnistyp aus einer Wertung, monoton und exakt):** Entscheidet ein flacher Ergebnistyp mit Offen-Ausgang `o`
    nach einer Wertung `W a` (`ja`: `X a`, `nein`: `Y a`, `offen`: `o`), ist die Funktion monoton und exakt, sobald

    * `W` monoton und exakt ist (etwa aus den Kombinatoren `Exakt.ofBool_und`, `Exakt.prod_oder`, `Exakt.zerlegt`),
    * die beiden entschiedenen Ausgänge beim Verfeinern gleich bleiben (hX, hY),
    * keiner der beiden der Offen-Ausgang ist (hXo, hYo) und
    * sie bei offener Wertung verschieden sind (hXY).

    Damit entfällt der Fall-für-Fall-Beweis der Fach-Module, deren Ergebnis eine Wertung nur in zwei entschiedene Ausgänge
    übersetzt. Die Aussage steht mit der Instanz `Verfeinerbar.flach o`. -/
theorem flach_monoton_exakt {α β : Type} [Verfeinerbar α] (o : β) {F : α → β} (W : α → Wertung) (X Y : α → β)
    (hF : ∀ a, F a = match W a with | .ja => X a | .nein => Y a | .offen => o)
    (hWm : Monoton W) (hWe : Exakt W)
    (hX : ∀ a a', Verfeinert a a' → X a' = X a) (hY : ∀ a a', Verfeinert a a' → Y a' = Y a)
    (hXo : ∀ a, X a ≠ o) (hYo : ∀ a, Y a ≠ o) (hXY : ∀ a, W a = .offen → X a ≠ Y a) :
    letI := Verfeinerbar.flach o
    Monoton F ∧ Exakt F := by
  letI := Verfeinerbar.flach o
  have hFo : ∀ a, F a = o → W a = .offen := by
    intro a h
    rw [hF a] at h
    revert h
    cases W a <;> simp [hXo a, hYo a]
  refine ⟨?_, ?_⟩
  · intro a a' h
    show F a = o ∨ F a = F a'
    by_cases hw : W a = .offen
    · left; rw [hF a, hw]
    · right
      have hw' : W a' = W a := (Wertung.gleich_wenn_bestimmt (hWm a a' h) hw).symm
      rw [hF a, hF a', hw']
      cases hwa : W a
      · exact (hX a a' h).symm
      · exact (hY a a' h).symm
      · exact absurd hwa hw
  · intro a ho
    have ho' : F a = o := Classical.byContradiction fun h => ho h
    have hwo : W a = .offen := hFo a ho'
    obtain ⟨a1, a2, h1, h2, e1, e2, hn⟩ := hWe a (fun h => h hwo)
    have e1' : W a1 ≠ .offen := e1
    have e2' : W a2 ≠ .offen := e2
    have hFne : ∀ b, W b ≠ .offen → F b ≠ o := fun b hb hh => hb (hFo b hh)
    refine ⟨a1, a2, h1, h2, hFne a1 e1', hFne a2 e2', ?_⟩
    show ¬ (F a1 = o ∨ F a1 = F a2)
    rintro (h | h)
    · exact hFne a1 e1' h
    · have x1 := hX a a1 h1
      have x2 := hX a a2 h2
      have y1 := hY a a1 h1
      have y2 := hY a a2 h2
      have hxy := hXY a hwo
      rw [hF a1, hF a2] at h
      have hn' : ¬ Wertung.Verfeinert (W a1) (W a2) := hn
      have hyx : Y a ≠ X a := fun h => hxy h.symm
      revert h hn' e1' e2'
      cases W a1 <;> cases W a2 <;> simp [Wertung.Verfeinert, x1, x2, y1, y2, hxy, hyx]

/-- Beispiel (`flach_monoton_exakt`): Die Wertung selbst als Auswahl: `ja` gibt `some true`, `nein` gibt `some false`, `offen`
    gibt `none`. Das ist monoton und exakt; bei `offen` ist das Ergebnis offen, die beiden Verfeinerungen geben `some true` und
    `some false`. -/
theorem beispiel_flach :
    (letI := Verfeinerbar.flach (none : Option Bool);
      Monoton (fun w : Wertung => match w with | .ja => some true | .nein => some false | .offen => none) ∧
      Exakt (fun w : Wertung => match w with | .ja => some true | .nein => some false | .offen => none)) ∧
    (match Wertung.offen with | .ja => some true | .nein => some false | .offen => none) = (none : Option Bool) ∧
    (match Wertung.ja with | .ja => some true | .nein => some false | .offen => none) = some true ∧
    (match Wertung.nein with | .ja => some true | .nein => some false | .offen => none) = some false :=
  ⟨flach_monoton_exakt (none : Option Bool) (fun w : Wertung => w) (fun _ => some true) (fun _ => some false)
      (fun w => by cases w <;> rfl) (fun _ _ h => h) exakt_wertung (fun _ _ _ => rfl) (fun _ _ _ => rfl)
      (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp),
    rfl, rfl, rfl⟩

/-- Beispiel (Nicht-Leerheit der Kombinatoren): `(¬x) ∧ (nein ∨ y)` auf dem Paar `(x, y)` ist exakt (`Exakt.prod_und` mit
    `Exakt.nicht` und `Exakt.ofBool_oder`), bei `(offen, offen)` offen, und die beiden Verfeinerungen `(nein, ja)` und
    `(ja, nein)` ergeben `ja` und `nein`. -/
theorem beispiel_kombinatoren :
    Exakt (fun p : Wertung × Wertung => Wertung.und (Wertung.nicht p.1) (Wertung.oder (Wertung.ofBool false) p.2)) ∧
    Wertung.und (Wertung.nicht .offen) (Wertung.oder (Wertung.ofBool false) .offen) = .offen ∧
    Wertung.und (Wertung.nicht .nein) (Wertung.oder (Wertung.ofBool false) .ja) = .ja ∧
    Wertung.und (Wertung.nicht .ja) (Wertung.oder (Wertung.ofBool false) .nein) = .nein :=
  ⟨Exakt.prod_und Wertung.verfeinert_refl Wertung.verfeinert_refl (Exakt.nicht exakt_wertung)
    (Exakt.ofBool_oder false exakt_wertung), by decide, by decide, by decide⟩

/-- Beispiel (`Exakt.fst`, `Exakt.snd`): Aus der exakten Verneinung wird auf dem Paar die Verneinung der ersten oder der zweiten
    Komponente; bei `(offen, ja)` ist die erste offen, die zweite entschieden. -/
theorem beispiel_projektion :
    Exakt (fun p : Wertung × Wertung => Wertung.nicht p.1) ∧ Exakt (fun p : Wertung × Wertung => Wertung.nicht p.2) ∧
    Wertung.nicht (Wertung.offen, Wertung.ja).1 = .offen ∧ Wertung.nicht (Wertung.offen, Wertung.ja).2 = .nein :=
  ⟨Exakt.fst Wertung.verfeinert_refl (Exakt.nicht exakt_wertung), Exakt.snd Wertung.verfeinert_refl (Exakt.nicht exakt_wertung),
    by decide, by decide⟩

/-- Beispiel (`Exakt.ofBool_und`): `ofBool b ∧ x` ist exakt; bei `b = true` und offenem `x` offen, bei `b = false` entschieden
    (`nein`). -/
theorem beispiel_ofBool_und :
    Exakt (fun w : Wertung => Wertung.und (Wertung.ofBool true) w) ∧ Exakt (fun w : Wertung => Wertung.und (Wertung.ofBool false) w) ∧
    Wertung.und (Wertung.ofBool true) .offen = .offen ∧ Wertung.und (Wertung.ofBool false) .offen = .nein :=
  ⟨Exakt.ofBool_und true exakt_wertung, Exakt.ofBool_und false exakt_wertung, by decide, by decide⟩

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

/-- **Satz (Vollständigkeit, read-once):** Ein read-once-Ausdruck ist vollständig: Sind alle Wertungen entschieden, ist der Wert
    entschieden (`Exakt.vollstaendig` mit `entschiedenMaximal_belegung`). -/
theorem einmalig_vollstaendig (e : Ausdruck) (h : Einmalig e) : Vollstaendig (fun b : Nat → Wertung => e.wert b) :=
  Exakt.vollstaendig (entschiedenMaximal_belegung (ι := Nat) wertung_maximal).2 (einmalig_exakt e h)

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

/-- **Satz (Vollständigkeit und Exaktheit sind verschieden):** `x ∨ ¬x` ist vollständig (bei entschiedenem `x` ist es `ja`),
    aber nicht exakt (`tertium_nicht_exakt`). -/
theorem tertium_vollstaendig : Vollstaendig (fun b : Nat → Wertung => tertiumNonDatur.wert b) := by
  intro b hb
  have h0 : b 0 ≠ .offen := hb 0
  show tertiumNonDatur.wert b ≠ .offen
  simp only [tertiumNonDatur, Ausdruck.wert]
  revert h0; cases b 0 <;> decide

/-- **Satz (Gegenbeispiel zur Vollständigkeit):** Der Ausdruck `offen` ist nicht vollständig: Auch bei entschiedener Eingabe
    bleibt er offen. -/
theorem konstante_offen_nicht_vollstaendig : ¬ Vollstaendig (fun b : Nat → Wertung => (Ausdruck.const .offen).wert b) := by
  intro hv
  exact hv (fun _ => .ja) (fun _ => (by decide : Wertung.ja ≠ .offen)) rfl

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
