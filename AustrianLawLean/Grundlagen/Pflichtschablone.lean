import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Diagramm
import AustrianLawLean.Grundlagen.DiagrammLinks

/-!
# Pflichten-Schablone: Partei, Handlung, Frist, Folge und ein Zustand aus Ereignissen

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist die Schablone (AP 200), in der die Module `ABGB.Verzug`,
`KSchG.RuecktrittAblauf` und `EMRK.EingriffAblauf` einen Ablauf mit Fristen beschreiben. Sie ist das Gegenstück zu den
Pflichten-Regeln von L4 (`PARTY … MUST … WITHIN … HENCE … LEST`, Endzustände erfüllt und verletzt, `#TRACE` über eine Ereignisliste,
siehe `site/verwandte.md`), gebaut in Lean selbst und mit Beweisen.

## Was modelliert ist

* **`Pflicht`:** eine Partei (Typparameter), eine Handlung (Typparameter), eine Frist (`beginn` und `ende`, beides `Datum`; `ende` ist der
  letzte Tag, an dem die Handlung noch rechtzeitig ist), die Folge bei Erfüllung und bei Verletzung (zwei Beschriftungen aus dem
  Normtext, die das Modell **nicht rechnet**) und zwei Wertungen mit der Voreinstellung `offen`: `vorzeitig` (genügt eine Handlung
  vor dem Fristbeginn?) und `hinderung` (liegt ein Grund vor, der den Fristablauf ohne Handlung folgenlos macht?). Die Frist ist
  ein Parameter; `Pflicht.monatsfrist` und `Pflicht.tagesfrist` rechnen das Ende mit der Fristrechnung der Grundlagen
  (`Datum.plusMonate`, `Datum.plusTage`), keine zweite Fristrechnung.
* **`Ereignis`:** ein Tag und eine Art (`Ereignisart`): Handlung vorgenommen, gemahnt, Nachfrist gesetzt (mit Ende), zurückgetreten. Für den
  Zustand der Pflicht zählen nur die Handlungen der Pflicht; die anderen Arten lesen die Anwendungsmodule (`ABGB.Verzug`).
* **`Pflicht.zustand`:** der Zustand zu einem Stichtag als `Wertung`: **`ja` = erfüllt, `nein` = verletzt, `offen`**. Erfüllt ist die Pflicht, wenn
  eine Handlung der Pflicht bis zum Stichtag rechtzeitig war (`rechtzeitig`: Tag nach dem Fristende `nein`, Tag vor dem Fristbeginn die
  Wertung `vorzeitig`, dazwischen `ja`). **Verletzt** ist sie nur, wenn das Modell die Verletzung aus Datum und Ereignissen sicher
  bestimmt: Das Fristende liegt vor dem Stichtag, keine Handlung war rechtzeitig, keine Handlung hängt an der offenen Wertung
  `vorzeitig` und der Hinderungsgrund ist `nein`. Sonst ist der Zustand `offen`, auch nach Fristablauf (etwa bei `hinderung = offen`).
  Ein feststehender Mangel schlägt Offen (Kleene).
* **`Pflicht.diagramm`:** das Diagramm der Pflicht (Knoten offen, erfüllt, verletzt; Kanten: Handlung, Fristablauf, Fristablauf mit offenem
  Hinderungsgrund) mit dem Zustand zum Stichtag als markiertem Knoten, für den DOT-Export (`Grundlagen/Diagramm.lean`).

## Wertungen (AGENTS.md 3.2)

Der Zustand ist nie ein `Bool`. Voreinstellung der beiden Wertungen ist `offen`: Wer eine Pflicht ohne Angabe baut, bekommt nach
Fristablauf `offen`, nie `verletzt`. Ein Aufrufer, der `hinderung := .nein` setzt, sagt damit „kein Hinderungsgrund“ und nennt diese
Annahme dort, wo der Leser das Ergebnis liest. Die Handlung wird nach der **Art** (`Ereignisart.handlung`) und dem Wert der Handlung
zugeordnet; ob ein tatsächliches Verhalten diese Handlung ist, entscheidet der Aufrufer.

## Befunde

* **Der Zustand ist eindeutig bestimmt (`zustand_ja_iff`, `zustand_nein_iff`, `zustand_gleiche_ereignisse`, `zustand_perm`):** Erfüllt ist eine
  Pflicht genau dann, wenn eine rechtzeitige Handlung bis zum Stichtag vorliegt; verletzt genau dann, wenn das Fristende vor dem
  Stichtag liegt, kein Hinderungsgrund besteht und jede Handlung bis zum Stichtag nicht rechtzeitig ist (verspätet, bei `vorzeitig = nein` auch verfrüht). Der Zustand hängt nur davon ab, welche
  Ereignisse in der Liste stehen, nicht von der Reihenfolge und nicht von Doppelungen.
* **Monotonie (`zustand_mono`, `zustand_bestimmt_bleibt`):** Entscheidet man `vorzeitig` oder `hinderung`, verfeinert sich der Zustand (`⊑`
  der Wertungen); ein schon entschiedener Zustand bleibt bei jeder Entscheidung gleich (Anschluss an `Wertung.bestimmt_bleibt`).
* **Die Zukunft ändert den Stichtag nicht (`zustand_nach_stichtag`, `zustand_sonstige_ereignisse`, `zustand_verspaetete_handlung`):** Ereignisse
  nach dem Stichtag, Ereignisse anderer Art und verspätete Handlungen ändern den Zustand zum Stichtag nicht.
* **Verletzt bleibt verletzt, erfüllt bleibt erfüllt (`verletzt_bleibt`, `erfuellt_bleibt`):** Ist die Pflicht zu einem Stichtag verletzt, ist
  sie es zu jedem späteren Stichtag, auch wenn Handlungen nachkommen: **eine verspätete Handlung macht die Pflicht nicht rückwirkend
  rechtzeitig.**
* **Grenzen beidseitig (`letzter_tag_erfuellt`, `naechster_tag_verletzt`, `letzter_tag_ohne_handlung_offen`, `fristablauf_ohne_handlung_verletzt`):**
  Am letzten Tag der Frist ist die Handlung rechtzeitig; am Tag danach ist sie es nicht; am letzten Tag ohne Handlung ist die Pflicht
  noch offen. Für jede Eingabe, nicht nur an Beispielen.
* **Monatsfrist (`monatsfrist_grenzen_allgemein`):** Für jedes gültige Beginndatum ab 1600 endet eine Frist von einem Monat nach
  `Datum.plusMonate` 28 bis 31 Tage später (`Datum.monatsfrist_laenge`); am letzten Tag erfüllt, am Folgetag verletzt (Hinderungsgrund `nein`).
* **Das Diagramm zeigt den Zustand (`diagramm_markiert_zustand`):** Genau ein Knoten ist als aktuell markiert, und zwar der, der zum
  Zustand gehört. Das Diagramm ist wohlgeformt (`diagramm_wohlgeformt`).

## Nicht modelliert

* Welche Folge die Norm an Erfüllung oder Verletzung knüpft: `folgeErfuellt` und `folgeVerletzt` sind Beschriftungen, keine Rechnung. Ein
  Satz, der eine Rechtsfolge aus einem Rechtsgrund ableitet, gehört in das Anwendungsmodul, mit dem Wortlaut der Norm.
* Hemmung, Unterbrechung, Wiedereinsetzung, Verschiebung des Fristendes auf einen Werktag (für Erklärungen und Leistungen nach dem
  ABGB regelt das § 903: fällt der letzte Tag auf einen Sonntag oder anerkannten Feiertag, tritt vorbehaltlich anderer Vereinbarung der nächste Werktag
  an seine Stelle; siehe auch `AVG.Fristen`; die Beispiele sind so gewählt, dass das Fristende ein Werktag ist): Das Fristende ist ein
  Parameter; ob ein Grund es verschiebt, steckt in `hinderung`, sonst im Aufrufer.
* Uhrzeiten; mehrere gleichzeitige Pflichten derselben Partei; Teilleistungen (jede Handlung gilt ganz).
* Verschulden der Partei: Ob eine Verletzung vorwerfbar ist, rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Pflichten-Schablone: Partei, Handlung, Frist (Datum), Folgen; Zustand erfüllt, verletzt oder offen aus einer Ereignisliste (Wertung, Hinderungsgrund und Vorzeitigkeit mit Voreinstellung offen); DOT-Diagramm der Pflicht | `zustand_perm`, `zustand_mono`, `zustand_bestimmt_bleibt`, `zustand_nach_stichtag`, `verletzt_bleibt`, `letzter_tag_erfuellt`, `naechster_tag_verletzt`, `monatsfrist_grenzen_allgemein`, `diagramm_markiert_zustand`

namespace AustrianLawLean.Grundlagen.Pflichtschablone

open Grundlagen.Wertung
open Grundlagen.Diagramm

/-! ## Ordnung der Daten

`Datum.le` und `Datum.lt` sind die lexikographische Ordnung auf (Jahr, Monat, Tag); sie sind für beliebige Werte total und transitiv. -/

/-- `lt` ist transitiv. -/
theorem lt_trans {a b c : Datum} (h1 : Datum.lt a b = true) (h2 : Datum.lt b c = true) : Datum.lt a c = true := by
  simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- `le` ist transitiv. -/
theorem le_trans {a b c : Datum} (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) : Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- `le` ist reflexiv. -/
theorem le_refl (a : Datum) : Datum.le a a = true := by
  simp [Datum.le]

/-- Aus `lt` folgt `le`. -/
theorem le_of_lt {a b : Datum} (h : Datum.lt a b = true) : Datum.le a b = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- `lt` ist irreflexiv. -/
theorem lt_irrefl (a : Datum) : Datum.lt a a = false := by
  simp [Datum.lt]

/-- Wer vor `b` liegt und höchstens `c` ist, liegt vor `c`. -/
theorem lt_of_lt_of_le {a b c : Datum} (h1 : Datum.lt a b = true) (h2 : Datum.le b c = true) : Datum.lt a c = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- Liegt `a` nicht höchstens bei `b` (`le a b` falsch), so liegt `b` vor `a`. -/
theorem lt_of_le_eq_false {a b : Datum} (h : Datum.le a b = false) : Datum.lt b a = true := by
  cases hl : Datum.lt b a with
  | true => rfl
  | false =>
    simp only [Datum.lt, Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at *
    omega

/-- Der Folgetag liegt nach dem Tag. -/
theorem lt_folgetag (d : Datum) : Datum.lt d (Datum.folgetag d) = true := by
  unfold Datum.folgetag Datum.lt
  split
  · simp
  · split <;> simp

/-! ## Oder über eine Liste von Wertungen -/

/-- Kleene-Oder über eine Liste: `ja`, wenn ein Eintrag `ja` ist; sonst `offen`, wenn ein Eintrag `offen` ist; sonst (auch bei der
    leeren Liste) `nein`. -/
def oderListe : List Wertung → Wertung
  | [] => .nein
  | w :: ws => Wertung.oder w (oderListe ws)

/-- **Satz (Wert der Oder-Liste):** `oderListe` hängt nur davon ab, ob `ja` und ob `offen` in der Liste vorkommen. -/
theorem oderListe_eq (xs : List Wertung) :
    oderListe xs = if Wertung.ja ∈ xs then Wertung.ja else if Wertung.offen ∈ xs then Wertung.offen else Wertung.nein := by
  induction xs with
  | nil => simp [oderListe]
  | cons w ws ih =>
    by_cases hj : Wertung.ja ∈ ws <;> by_cases ho : Wertung.offen ∈ ws <;> cases w <;>
      simp [oderListe, hj, ho, Wertung.oder] at ih ⊢ <;> simp [ih]

/-- `oderListe` ist `ja` genau dann, wenn ein Eintrag `ja` ist. -/
theorem oderListe_eq_ja (xs : List Wertung) : oderListe xs = .ja ↔ Wertung.ja ∈ xs := by
  rw [oderListe_eq]
  by_cases h1 : Wertung.ja ∈ xs <;> by_cases h2 : Wertung.offen ∈ xs <;> simp [h1, h2]

/-- `oderListe` ist `nein` genau dann, wenn jeder Eintrag `nein` ist. -/
theorem oderListe_eq_nein (xs : List Wertung) : oderListe xs = .nein ↔ ∀ w ∈ xs, w = Wertung.nein := by
  rw [oderListe_eq]
  constructor
  · intro h w hw
    by_cases h1 : Wertung.ja ∈ xs
    · simp [h1] at h
    · by_cases h2 : Wertung.offen ∈ xs
      · simp [h1, h2] at h
      · cases w <;> simp_all
  · intro h
    have h1 : Wertung.ja ∉ xs := fun hm => by simpa using h _ hm
    have h2 : Wertung.offen ∉ xs := fun hm => by simpa using h _ hm
    simp [h1, h2]

/-- Gleiche Anteile von `ja` und `offen` ergeben dasselbe. -/
theorem oderListe_gleich {xs ys : List Wertung} (h1 : Wertung.ja ∈ xs ↔ Wertung.ja ∈ ys)
    (h2 : Wertung.offen ∈ xs ↔ Wertung.offen ∈ ys) : oderListe xs = oderListe ys := by
  rw [oderListe_eq, oderListe_eq]
  simp [h1, h2]

/-- Hängt man lauter `nein` an, ändert sich der Wert nicht. -/
theorem oderListe_append_nein (xs ys : List Wertung) (h : ∀ w ∈ ys, w = Wertung.nein) :
    oderListe (xs ++ ys) = oderListe xs := by
  apply oderListe_gleich
  · simp only [List.mem_append]
    constructor
    · rintro (h1 | h1)
      · exact h1
      · have := h _ h1; simp at this
    · exact Or.inl
  · simp only [List.mem_append]
    constructor
    · rintro (h1 | h1)
      · exact h1
      · have := h _ h1; simp at this
    · exact Or.inl

/-- **Satz (Monotonie von `oderListe`):** Entscheidet man die Einträge (punktweise `⊑`), verfeinert sich das Ergebnis. Formuliert für
    die Bilder zweier Funktionen auf derselben Liste. -/
theorem oderListe_map_mono {α : Type} (l : List α) (f g : α → Wertung)
    (h : ∀ x ∈ l, Wertung.Verfeinert (f x) (g x)) :
    Wertung.Verfeinert (oderListe (l.map f)) (oderListe (l.map g)) := by
  induction l with
  | nil => exact Wertung.verfeinert_refl _
  | cons x xs ih =>
    exact Wertung.oder_mono (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

/-! ## Die Pflicht -/

/-- Eine Handlung, die einer Pflicht zugeordnet wird, ist eine Art eines Ereignisses. Arten: `handlung h` (die Handlung `h` wurde
    vorgenommen), `gemahnt`, `nachfristGesetzt bis` (eine Nachfrist bis zum Tag `bis` wurde gesetzt), `zurueckgetreten`. Die Arten
    außer `handlung` ändern den Zustand einer Pflicht nicht (`zustand_sonstige_ereignisse`); die Anwendungsmodule lesen sie. -/
inductive Ereignisart (H : Type) where
  /-- Die Handlung `h` wurde vorgenommen. -/
  | handlung (h : H)
  /-- Gemahnt. -/
  | gemahnt
  /-- Eine Nachfrist wurde gesetzt; sie endet am Tag `bis` (dem letzten Tag, an dem noch rechtzeitig gehandelt werden kann). -/
  | nachfristGesetzt (bis : Datum)
  /-- Zurückgetreten. -/
  | zurueckgetreten
  deriving DecidableEq, Repr

/-- Ein Ereignis: ein Tag und eine Art. -/
structure Ereignis (H : Type) where
  /-- Der Tag des Ereignisses. -/
  tag : Datum
  /-- Was geschah. -/
  art : Ereignisart H
  deriving DecidableEq, Repr

/-- Eine Pflicht: Partei, Handlung, Frist (`beginn` bis `ende` einschließlich), Folgen (Beschriftungen), zwei Wertungen.

    **Wertungen und Voreinstellung (AGENTS.md 3.2):** `vorzeitig` und `hinderung` haben die Voreinstellung `Wertung.offen`
    (sichtbar im Feld): Ohne Angabe entscheidet das Modell weder, dass eine Handlung vor dem Fristbeginn genügt, noch, dass es keinen
    Hinderungsgrund gibt, und nach Fristablauf ist der Zustand `offen`. Wer `.nein` einsetzt, nennt die Annahme dort, wo der Leser das
    Ergebnis liest. -/
structure Pflicht (P H : Type) where
  /-- Die verpflichtete Partei. -/
  partei : P
  /-- Die geschuldete Handlung. -/
  handlung : H
  /-- Erster Tag der Frist. -/
  beginn : Datum
  /-- Letzter Tag der Frist: eine Handlung an diesem Tag ist noch rechtzeitig. -/
  ende : Datum
  /-- Beschriftung der Folge bei Erfüllung (Wortlaut oder Umschreibung der Norm; das Modell rechnet sie nicht). -/
  folgeErfuellt : String := ""
  /-- Beschriftung der Folge bei Verletzung (Wortlaut oder Umschreibung der Norm; das Modell rechnet sie nicht). -/
  folgeVerletzt : String := ""
  /-- Genügt eine Handlung vor dem Fristbeginn? Wertung, Voreinstellung offen. -/
  vorzeitig : Wertung := .offen
  /-- Liegt ein Hinderungsgrund vor, der den Fristablauf ohne Handlung folgenlos macht (etwa ein Grund aus der Sphäre der Gegenseite)?
      Wertung, Voreinstellung offen; das Modell kennt keinen Grund selbst. -/
  hinderung : Wertung := .offen

namespace Pflicht

variable {P H : Type}

/-- Die Frist von `n` Monaten ab `beginn`, gerechnet mit der Monatsrechnung der Grundlagen (`Datum.plusMonate`: gleicher Tag des
    Zielmonats, sonst dessen letzter Tag). -/
def monatsfrist (partei : P) (handlung : H) (beginn : Datum) (n : Nat) : Pflicht P H :=
  { partei := partei, handlung := handlung, beginn := beginn, ende := Datum.plusMonate beginn n }

/-- Die Frist von `n` Tagen ab `beginn`, gerechnet mit der Tageszählung der Grundlagen (`Datum.plusTage`: der Beginntag wird nicht
    mitgezählt, das Ende ist `n` Tage später). -/
def tagesfrist (partei : P) (handlung : H) (beginn : Datum) (n : Nat) : Pflicht P H :=
  { partei := partei, handlung := handlung, beginn := beginn, ende := Datum.plusTage beginn n }

/-- Ist eine Handlung am Tag `t` rechtzeitig? Nach dem Fristende `nein`, vor dem Fristbeginn die Wertung `vorzeitig`, dazwischen
    (einschließlich beider Grenztage) `ja`. -/
def rechtzeitig (p : Pflicht P H) (t : Datum) : Wertung :=
  if Datum.lt p.ende t then .nein else if Datum.lt t p.beginn then p.vorzeitig else .ja

/-- Was ein Ereignis zur Erfüllung beiträgt: eine Handlung der Pflicht bis zum Stichtag zählt rechtzeitig (`rechtzeitig`);
    jedes andere Ereignis, auch ein späteres, ist `nein`. -/
def beitrag [DecidableEq H] (p : Pflicht P H) (s : Datum) (e : Ereignis H) : Wertung :=
  match e.art with
  | .handlung h => if h = p.handlung then (if Datum.le e.tag s then p.rechtzeitig e.tag else .nein) else .nein
  | _ => .nein

/-- Wurde bis zum Stichtag rechtzeitig gehandelt? Kleene-Oder der Beiträge aller Ereignisse. -/
def erfuellung [DecidableEq H] (p : Pflicht P H) (evs : List (Ereignis H)) (s : Datum) : Wertung :=
  oderListe (evs.map (p.beitrag s))

/-- Der Zustand aus der Erfüllung `e` zum Stichtag `s`: `ja` (erfüllt), wenn `e = ja`; `nein` (verletzt), wenn das Fristende vor dem
    Stichtag liegt, keine rechtzeitige Handlung vorliegt (`nicht e`) und kein Hinderungsgrund besteht (`nicht hinderung`), alles
    feststehend (Kleene-Und gleich `ja`); sonst `offen`. -/
def zustandAus (p : Pflicht P H) (e : Wertung) (s : Datum) : Wertung :=
  if e = .ja then .ja
  else if Wertung.und (Wertung.ofBool (Datum.lt p.ende s)) (Wertung.und (Wertung.nicht e) (Wertung.nicht p.hinderung)) = .ja
    then .nein
  else .offen

/-- **Der Zustand einer Pflicht zu einem Stichtag** aus der Ereignisliste: `ja` = erfüllt, `nein` = verletzt, `offen`. Verletzt nur,
    wenn das Modell es aus Datum und Ereignissen sicher bestimmt (siehe Kopf). -/
def zustand [DecidableEq H] (p : Pflicht P H) (evs : List (Ereignis H)) (s : Datum) : Wertung :=
  p.zustandAus (p.erfuellung evs s) s

/-! ### Hilfssätze zu den Bausteinen -/

theorem rechtzeitig_nach_ende (p : Pflicht P H) (t : Datum) (h : Datum.lt p.ende t = true) : p.rechtzeitig t = .nein := by
  simp [rechtzeitig, h]

theorem rechtzeitig_im_zeitraum (p : Pflicht P H) (t : Datum) (h1 : Datum.le p.beginn t = true) (h2 : Datum.le t p.ende = true) :
    p.rechtzeitig t = .ja := by
  have a : Datum.lt p.ende t = false := Datum.lt_eq_false_of_le _ _ h2
  have b : Datum.lt t p.beginn = false := Datum.lt_eq_false_of_le _ _ h1
  simp [rechtzeitig, a, b]

theorem rechtzeitig_vor_beginn (p : Pflicht P H) (t : Datum) (h1 : Datum.lt t p.beginn = true) (h2 : Datum.le t p.ende = true) :
    p.rechtzeitig t = p.vorzeitig := by
  have a : Datum.lt p.ende t = false := Datum.lt_eq_false_of_le _ _ h2
  simp [rechtzeitig, a, h1]

theorem und_eq_ja {a b : Wertung} : Wertung.und a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [Wertung.und]

theorem nicht_eq_ja {a : Wertung} : Wertung.nicht a = .ja ↔ a = .nein := by
  cases a <;> simp [Wertung.nicht]

theorem ofBool_eq_ja {b : Bool} : Wertung.ofBool b = .ja ↔ b = true := by
  cases b <;> simp [Wertung.ofBool]

/-- Der Beitrag eines Ereignisses ist `ja` genau dann, wenn es eine Handlung der Pflicht bis zum Stichtag ist, die rechtzeitig ist. -/
theorem beitrag_eq_ja [DecidableEq H] (p : Pflicht P H) (s : Datum) (e : Ereignis H) :
    p.beitrag s e = .ja ↔ e.art = .handlung p.handlung ∧ Datum.le e.tag s = true ∧ p.rechtzeitig e.tag = .ja := by
  obtain ⟨t, art⟩ := e
  cases art with
  | handlung h =>
    by_cases hh : h = p.handlung <;> by_cases hs : Datum.le t s = true <;> simp [beitrag, hh, hs, eq_comm]
  | gemahnt => simp [beitrag]
  | nachfristGesetzt b => simp [beitrag]
  | zurueckgetreten => simp [beitrag]

/-- Der Beitrag eines Ereignisses ist `nein` genau dann, wenn es keine Handlung der Pflicht bis zum Stichtag ist oder diese verspätet ist. -/
theorem beitrag_eq_nein [DecidableEq H] (p : Pflicht P H) (s : Datum) (e : Ereignis H) :
    p.beitrag s e = .nein ↔
      (e.art = .handlung p.handlung → Datum.le e.tag s = true → p.rechtzeitig e.tag = .nein) := by
  obtain ⟨t, art⟩ := e
  cases art with
  | handlung h =>
    by_cases hh : h = p.handlung <;> by_cases hs : Datum.le t s = true <;> simp [beitrag, hh, hs, eq_comm]
  | gemahnt => simp [beitrag]
  | nachfristGesetzt b => simp [beitrag]
  | zurueckgetreten => simp [beitrag]

theorem zustandAus_eq_ja (p : Pflicht P H) (e : Wertung) (s : Datum) : p.zustandAus e s = .ja ↔ e = .ja := by
  unfold zustandAus
  split
  · simp_all
  · split <;> simp_all

theorem zustandAus_eq_nein (p : Pflicht P H) (e : Wertung) (s : Datum) :
    p.zustandAus e s = .nein ↔ Datum.lt p.ende s = true ∧ e = .nein ∧ p.hinderung = .nein := by
  unfold zustandAus
  by_cases h : e = .ja
  · simp [h]
  · simp only [h, ite_false]
    split
    · rename_i hv
      simp only [und_eq_ja, ofBool_eq_ja, nicht_eq_ja] at hv
      simp [hv]
    · rename_i hv
      simp only [und_eq_ja, ofBool_eq_ja, nicht_eq_ja] at hv
      constructor
      · intro h2; simp at h2
      · intro h3; exact absurd ⟨h3.1, h3.2.1, h3.2.2⟩ hv

/-! ### Eindeutigkeit -/

/-- **Satz (erfüllt):** Die Pflicht ist zum Stichtag erfüllt genau dann, wenn eine Handlung der Pflicht bis zum Stichtag
    vorliegt, die rechtzeitig ist. -/
theorem zustand_ja_iff [DecidableEq H] (p : Pflicht P H) (evs : List (Ereignis H)) (s : Datum) :
    p.zustand evs s = .ja ↔
      ∃ e ∈ evs, e.art = .handlung p.handlung ∧ Datum.le e.tag s = true ∧ p.rechtzeitig e.tag = .ja := by
  unfold zustand erfuellung
  rw [zustandAus_eq_ja, oderListe_eq_ja]
  simp only [List.mem_map]
  constructor
  · rintro ⟨e, he, h⟩
    exact ⟨e, he, (beitrag_eq_ja p s e).1 h⟩
  · rintro ⟨e, he, h⟩
    exact ⟨e, he, (beitrag_eq_ja p s e).2 h⟩

/-- **Satz (verletzt):** Die Pflicht ist zum Stichtag verletzt genau dann, wenn das Fristende vor dem Stichtag liegt, kein
    Hinderungsgrund besteht (`nein`) und jede Handlung der Pflicht bis zum Stichtag nicht rechtzeitig ist (`rechtzeitig = nein`):
    verspätet, bei `vorzeitig = nein` auch vor dem Fristbeginn vorgenommen. -/
theorem zustand_nein_iff [DecidableEq H] (p : Pflicht P H) (evs : List (Ereignis H)) (s : Datum) :
    p.zustand evs s = .nein ↔
      Datum.lt p.ende s = true ∧ p.hinderung = .nein ∧
      ∀ e ∈ evs, e.art = .handlung p.handlung → Datum.le e.tag s = true → p.rechtzeitig e.tag = .nein := by
  unfold zustand erfuellung
  rw [zustandAus_eq_nein, oderListe_eq_nein]
  simp only [List.mem_map, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h1, h3, fun e he => (beitrag_eq_nein p s e).1 (h2 e he)⟩
  · rintro ⟨h1, h3, h2⟩
    exact ⟨h1, fun e he => (beitrag_eq_nein p s e).2 (h2 e he), h3⟩

/-- **Satz (eindeutig bestimmt):** Zwei Ereignislisten mit denselben Ereignissen ergeben denselben Zustand. Der Zustand hängt nicht von der
    Reihenfolge und nicht von Doppelungen ab. -/
theorem zustand_gleiche_ereignisse [DecidableEq H] (p : Pflicht P H) (evs evs' : List (Ereignis H)) (s : Datum)
    (h : ∀ e, e ∈ evs ↔ e ∈ evs') : p.zustand evs s = p.zustand evs' s := by
  unfold zustand erfuellung
  congr 1
  apply oderListe_gleich
  · simp only [List.mem_map]
    constructor
    · rintro ⟨e, he, h2⟩; exact ⟨e, (h e).1 he, h2⟩
    · rintro ⟨e, he, h2⟩; exact ⟨e, (h e).2 he, h2⟩
  · simp only [List.mem_map]
    constructor
    · rintro ⟨e, he, h2⟩; exact ⟨e, (h e).1 he, h2⟩
    · rintro ⟨e, he, h2⟩; exact ⟨e, (h e).2 he, h2⟩

/-- **Satz (Reihenfolge egal):** Vertauscht man die Ereignisse (Permutation), ändert sich der Zustand nicht. -/
theorem zustand_perm [DecidableEq H] (p : Pflicht P H) (evs evs' : List (Ereignis H)) (s : Datum)
    (h : List.Perm evs evs') : p.zustand evs s = p.zustand evs' s :=
  zustand_gleiche_ereignisse p evs evs' s (fun _ => h.mem_iff)

/-! ### Monotonie: Entscheiden der offenen Wertungen verfeinert den Zustand -/

/-- `q` entsteht aus `p`, indem man die beiden Wertungen `vorzeitig` und `hinderung` entscheidet (`⊑`): Handlung, Frist und
    Folgen bleiben gleich. -/
structure Verfeinert (p q : Pflicht P H) : Prop where
  /-- Dieselbe Handlung. -/
  handlung : q.handlung = p.handlung
  /-- Derselbe Fristbeginn. -/
  beginn : q.beginn = p.beginn
  /-- Dasselbe Fristende. -/
  ende : q.ende = p.ende
  /-- `vorzeitig` ist entschieden oder gleich geblieben. -/
  vorzeitig : Wertung.Verfeinert p.vorzeitig q.vorzeitig
  /-- `hinderung` ist entschieden oder gleich geblieben. -/
  hinderung : Wertung.Verfeinert p.hinderung q.hinderung

theorem rechtzeitig_mono {p q : Pflicht P H} (h : Verfeinert p q) (t : Datum) :
    Wertung.Verfeinert (p.rechtzeitig t) (q.rechtzeitig t) := by
  unfold rechtzeitig
  rw [h.ende, h.beginn]
  by_cases a : Datum.lt p.ende t = true <;> by_cases b : Datum.lt t p.beginn = true <;>
    simp [a, b, h.vorzeitig, Wertung.verfeinert_refl]

theorem beitrag_mono [DecidableEq H] {p q : Pflicht P H} (h : Verfeinert p q) (s : Datum) (e : Ereignis H) :
    Wertung.Verfeinert (p.beitrag s e) (q.beitrag s e) := by
  obtain ⟨t, art⟩ := e
  cases art with
  | handlung x =>
    unfold beitrag
    simp only [h.handlung]
    by_cases hx : x = p.handlung <;> by_cases hs : Datum.le t s = true <;>
      simp [hx, hs, rechtzeitig_mono h, Wertung.verfeinert_refl]
  | gemahnt => exact Wertung.verfeinert_refl _
  | nachfristGesetzt b => exact Wertung.verfeinert_refl _
  | zurueckgetreten => exact Wertung.verfeinert_refl _

/-- Hilfssatz: Die Fallunterscheidung von `zustandAus` ist monoton. -/
theorem ite_mono (e e' v v' : Wertung) (he : Wertung.Verfeinert e e') (hv : Wertung.Verfeinert v v')
    (hk : v = .ja → e = .nein) (hk' : v' = .ja → e' = .nein) :
    Wertung.Verfeinert (if e = .ja then Wertung.ja else if v = .ja then Wertung.nein else Wertung.offen)
      (if e' = .ja then Wertung.ja else if v' = .ja then Wertung.nein else Wertung.offen) := by
  cases e <;> cases e' <;> cases v <;> cases v' <;> simp_all [Wertung.Verfeinert]

theorem und_nicht_eq_ja (a b c : Wertung) (h : Wertung.und a (Wertung.und (Wertung.nicht b) c) = .ja) : b = .nein := by
  cases a <;> cases b <;> cases c <;> simp_all [Wertung.und, Wertung.nicht]

theorem zustandAus_mono {p q : Pflicht P H} (h : Verfeinert p q) {e e' : Wertung} (he : Wertung.Verfeinert e e') (s : Datum) :
    Wertung.Verfeinert (p.zustandAus e s) (q.zustandAus e' s) := by
  unfold zustandAus
  rw [h.ende]
  exact ite_mono e e' _ _ he
    (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono (Wertung.nicht_mono he) (Wertung.nicht_mono h.hinderung)))
    (fun hv => und_nicht_eq_ja _ _ _ hv) (fun hv => und_nicht_eq_ja _ _ _ hv)

/-- **Satz (Monotonie):** Entscheidet man `vorzeitig` oder `hinderung` (Verfeinerung `⊑`), verfeinert sich der Zustand. Aus `offen`
    kann `ja` oder `nein` werden; `ja` und `nein` bleiben. -/
theorem zustand_mono [DecidableEq H] {p q : Pflicht P H} (h : Verfeinert p q) (evs : List (Ereignis H)) (s : Datum) :
    Wertung.Verfeinert (p.zustand evs s) (q.zustand evs s) := by
  unfold zustand erfuellung
  exact zustandAus_mono h (oderListe_map_mono evs (p.beitrag s) (q.beitrag s) (fun e _ => beitrag_mono h s e)) s

/-- **Satz (bestimmt bleibt bestimmt, Anschluss an `Wertung.bestimmt_bleibt`):** Ist der Zustand bei offenen Wertungen schon `ja` oder
    `nein`, bleibt er bei jeder Entscheidung von `vorzeitig` und `hinderung` gleich: Die offenen Wertungen müssen dann nicht entschieden
    werden. -/
theorem zustand_bestimmt_bleibt [DecidableEq H] (p : Pflicht P H) (evs : List (Ereignis H)) (s : Datum)
    (hb : p.zustand evs s ≠ .offen) (v' h' : Wertung)
    (hv : Wertung.Verfeinert p.vorzeitig v') (hh : Wertung.Verfeinert p.hinderung h') :
    ({ p with vorzeitig := v', hinderung := h' } : Pflicht P H).zustand evs s = p.zustand evs s := by
  let f : (Nat → Wertung) → Wertung := fun b => ({ p with vorzeitig := b 0, hinderung := b 1 } : Pflicht P H).zustand evs s
  have hf : Wertung.Monoton f := by
    intro b b' hbb
    show Wertung.Verfeinert (({ p with vorzeitig := b 0, hinderung := b 1 } : Pflicht P H).zustand evs s)
      (({ p with vorzeitig := b' 0, hinderung := b' 1 } : Pflicht P H).zustand evs s)
    have hv : Verfeinert ({ p with vorzeitig := b 0, hinderung := b 1 } : Pflicht P H)
        ({ p with vorzeitig := b' 0, hinderung := b' 1 } : Pflicht P H) := ⟨rfl, rfl, rfl, hbb 0, hbb 1⟩
    exact zustand_mono hv evs s
  let b : Nat → Wertung := fun i => match i with | 0 => p.vorzeitig | _ => p.hinderung
  let b' : Nat → Wertung := fun i => match i with | 0 => v' | _ => h'
  have hbb : ∀ i, Wertung.Verfeinert (b i) (b' i) := by
    intro i
    match i with
    | 0 => exact hv
    | 1 => exact hh
    | n + 2 => exact hh
  exact Wertung.bestimmt_bleibt f hf b b' hbb hb

/-! ### Die Zukunft und andere Ereignisse ändern den Stichtag nicht -/

theorem zustand_append_neutral [DecidableEq H] (p : Pflicht P H) (evs neue : List (Ereignis H)) (s : Datum)
    (h : ∀ e ∈ neue, p.beitrag s e = .nein) : p.zustand (evs ++ neue) s = p.zustand evs s := by
  unfold zustand erfuellung
  rw [List.map_append, oderListe_append_nein]
  intro w hw
  simp only [List.mem_map] at hw
  obtain ⟨e, he, rfl⟩ := hw
  exact h e he

/-- **Satz (Ereignisse nach dem Stichtag):** Neue Ereignisse, die nach dem Stichtag liegen, ändern den Zustand zum Stichtag nicht. -/
theorem zustand_nach_stichtag [DecidableEq H] (p : Pflicht P H) (evs neue : List (Ereignis H)) (s : Datum)
    (hn : ∀ e ∈ neue, Datum.lt s e.tag = true) : p.zustand (evs ++ neue) s = p.zustand evs s := by
  apply zustand_append_neutral
  intro e he
  obtain ⟨t, art⟩ := e
  have h1 : Datum.le t s = false := Datum.le_eq_false_of_lt t s (hn _ he)
  cases art <;> simp [beitrag, h1]

/-- **Satz (andere Arten von Ereignissen):** Mahnung, Nachfristsetzung und Rücktritt ändern den Zustand der Pflicht nicht; nur
    Handlungen zählen. -/
theorem zustand_sonstige_ereignisse [DecidableEq H] (p : Pflicht P H) (evs neue : List (Ereignis H)) (s : Datum)
    (hn : ∀ e ∈ neue, ∀ x, e.art ≠ .handlung x) : p.zustand (evs ++ neue) s = p.zustand evs s := by
  apply zustand_append_neutral
  intro e he
  obtain ⟨t, art⟩ := e
  cases art with
  | handlung x => exact absurd rfl (hn _ he x)
  | gemahnt => simp [beitrag]
  | nachfristGesetzt b => simp [beitrag]
  | zurueckgetreten => simp [beitrag]

/-- **Satz (verspätete Handlungen):** Eine Handlung nach dem Fristende ändert den Zustand zu keinem Stichtag: weder vor noch nach ihrem
    Tag. Eine verspätete Handlung macht die Pflicht nicht rückwirkend rechtzeitig. -/
theorem zustand_verspaetete_handlung [DecidableEq H] (p : Pflicht P H) (evs neue : List (Ereignis H)) (s : Datum)
    (hn : ∀ e ∈ neue, Datum.lt p.ende e.tag = true) : p.zustand (evs ++ neue) s = p.zustand evs s := by
  apply zustand_append_neutral
  intro e he
  obtain ⟨t, art⟩ := e
  have h1 : p.rechtzeitig t = .nein := rechtzeitig_nach_ende p t (hn _ he)
  cases art <;> simp [beitrag, h1]

/-! ### Verletzt bleibt verletzt, erfüllt bleibt erfüllt -/

/-- **Satz (einmal verletzt, immer verletzt):** Ist die Pflicht zum Stichtag `s` verletzt, ist sie es zu jedem späteren Stichtag
    `s'`, auch wenn weitere Ereignisse (hier: nach `s`) hinzukommen, darunter Handlungen. Eine verspätete Handlung heilt die Pflicht nicht. -/
theorem verletzt_bleibt [DecidableEq H] (p : Pflicht P H) (evs neue : List (Ereignis H)) (s s' : Datum)
    (hs : p.zustand evs s = .nein) (hss : Datum.le s s' = true) (hn : ∀ e ∈ neue, Datum.lt s e.tag = true) :
    p.zustand (evs ++ neue) s' = .nein := by
  obtain ⟨h1, h2, h3⟩ := (zustand_nein_iff p evs s).1 hs
  refine (zustand_nein_iff p (evs ++ neue) s').2 ⟨lt_of_lt_of_le h1 hss, h2, ?_⟩
  intro e he hart hle
  have spaet : Datum.lt s e.tag = true → p.rechtzeitig e.tag = .nein :=
    fun hl => rechtzeitig_nach_ende p _ (lt_trans h1 hl)
  rcases List.mem_append.1 he with he | he
  · by_cases hl : Datum.le e.tag s = true
    · exact h3 e he hart hl
    · exact spaet (lt_of_le_eq_false (by simpa using hl))
  · exact spaet (hn e he)

/-- **Satz (einmal erfüllt, immer erfüllt):** Ist die Pflicht zum Stichtag `s` erfüllt, ist sie es zu jedem späteren Stichtag, was auch
    hinzukommt. -/
theorem erfuellt_bleibt [DecidableEq H] (p : Pflicht P H) (evs neue : List (Ereignis H)) (s s' : Datum)
    (hs : p.zustand evs s = .ja) (hss : Datum.le s s' = true) : p.zustand (evs ++ neue) s' = .ja := by
  obtain ⟨e, he, h1, h2, h3⟩ := (zustand_ja_iff p evs s).1 hs
  exact (zustand_ja_iff p (evs ++ neue) s').2 ⟨e, List.mem_append_left _ he, h1, le_trans h2 hss, h3⟩

/-! ### Grenzen beidseitig -/

/-- **Grenze (letzter Tag):** Eine Handlung am letzten Tag der Frist ist rechtzeitig: Die Pflicht ist an diesem Tag erfüllt (für jede
    Pflicht, deren Fristbeginn nicht nach dem Fristende liegt). -/
theorem letzter_tag_erfuellt [DecidableEq H] (p : Pflicht P H) (h : Datum.le p.beginn p.ende = true) :
    p.zustand [⟨p.ende, .handlung p.handlung⟩] p.ende = .ja := by
  refine (zustand_ja_iff p _ _).2 ⟨⟨p.ende, .handlung p.handlung⟩, by simp, rfl, le_refl _, ?_⟩
  exact rechtzeitig_im_zeitraum p _ h (le_refl _)

/-- **Grenze (erster Tag):** Eine Handlung am ersten Tag der Frist ist rechtzeitig. -/
theorem erster_tag_erfuellt [DecidableEq H] (p : Pflicht P H) (h : Datum.le p.beginn p.ende = true) :
    p.zustand [⟨p.beginn, .handlung p.handlung⟩] p.beginn = .ja := by
  refine (zustand_ja_iff p _ _).2 ⟨⟨p.beginn, .handlung p.handlung⟩, by simp, rfl, le_refl _, ?_⟩
  exact rechtzeitig_im_zeitraum p _ (le_refl _) h

/-- **Grenze (Tag nach dem letzten):** Eine Handlung am Tag nach dem Fristende ist verspätet: Ist ein Hinderungsgrund ausgeschlossen
    (`hinderung = nein`), ist die Pflicht an diesem Tag verletzt, für jede solche Pflicht. -/
theorem naechster_tag_verletzt [DecidableEq H] (p : Pflicht P H) (hh : p.hinderung = .nein) :
    p.zustand [⟨Datum.folgetag p.ende, .handlung p.handlung⟩] (Datum.folgetag p.ende) = .nein := by
  refine (zustand_nein_iff p _ _).2 ⟨lt_folgetag _, hh, ?_⟩
  intro e he _ _
  simp only [List.mem_singleton] at he
  subst he
  exact rechtzeitig_nach_ende p _ (lt_folgetag _)

/-- **Grenze (Fristablauf ohne Handlung):** Ohne Handlung und ohne Hinderungsgrund ist die Pflicht am Tag nach dem Fristende
    verletzt. -/
theorem fristablauf_ohne_handlung_verletzt [DecidableEq H] (p : Pflicht P H) (hh : p.hinderung = .nein) :
    p.zustand [] (Datum.folgetag p.ende) = .nein :=
  (zustand_nein_iff p _ _).2 ⟨lt_folgetag _, hh, by simp⟩

/-- **Grenze (am letzten Tag noch offen):** Am letzten Tag der Frist ist die Pflicht ohne Handlung noch nicht verletzt, sondern
    offen, gleich welchen Wert der Hinderungsgrund hat. -/
theorem letzter_tag_ohne_handlung_offen [DecidableEq H] (p : Pflicht P H) :
    p.zustand [] p.ende = .offen := by
  have h1 : p.zustand [] p.ende ≠ .ja := fun h => by
    obtain ⟨e, he, _⟩ := (zustand_ja_iff p _ _).1 h
    simp at he
  have h2 : p.zustand [] p.ende ≠ .nein := fun h => by
    have := ((zustand_nein_iff p _ _).1 h).1
    simp [lt_irrefl] at this
  cases hz : p.zustand [] p.ende
  · exact absurd hz h1
  · exact absurd hz h2
  · rfl

/-- **Grenze (vor dem Fristbeginn):** Eine Handlung am Tag vor dem Fristbeginn zählt so, wie `vorzeitig` es entscheidet; ist es `offen`,
    bleibt der Zustand offen, auch am Fristende (die Pflicht ist dann weder erfüllt noch verletzt festgestellt). -/
theorem tag_vor_beginn_offen [DecidableEq H] (p : Pflicht P H) (t : Datum) (h1 : Datum.lt t p.beginn = true)
    (h2 : Datum.le t p.ende = true) (hv : p.vorzeitig = .offen) :
    p.zustand [⟨t, .handlung p.handlung⟩] p.ende = .offen := by
  have hr : p.rechtzeitig t = .offen := by rw [rechtzeitig_vor_beginn p t h1 h2, hv]
  have hle : Datum.le t p.ende = true := h2
  have hb : p.beitrag p.ende ⟨t, .handlung p.handlung⟩ = .offen := by simp [beitrag, hle, hr]
  have e : p.erfuellung [⟨t, .handlung p.handlung⟩] p.ende = .offen := by
    simp [erfuellung, hb, oderListe, Wertung.oder]
  unfold zustand
  rw [e]
  simp [zustandAus, lt_irrefl, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-! ### Fristen aus den Grundlagen -/

theorem lt_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2 : 1600 ≤ a.jahr) (hb2 : 1600 ≤ b.jahr) :
    Datum.lt a b = true ↔ Datum.toTag a < Datum.toTag b :=
  ⟨Datum.toTag_lt a b ha hb ha2, Datum.lt_of_toTag_lt a b ha hb hb2⟩

/-- Für gültige Daten ab 1600 ist `le` der Vergleich der Tageszahlen. -/
theorem le_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2 : 1600 ≤ a.jahr)
    (hb2 : 1600 ≤ b.jahr) : Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  have h1 := lt_iff_toTag b a hb ha hb2 ha2
  constructor
  · intro h
    have h4 : Datum.lt b a = false := Datum.lt_eq_false_of_le b a h
    rcases Nat.lt_or_ge (Datum.toTag b) (Datum.toTag a) with hlt | hge
    · have h3 : Datum.lt b a = true := h1.2 hlt
      simp_all
    · omega
  · intro h
    cases hl : Datum.le a b
    · have h5 := h1.1 (lt_of_le_eq_false hl)
      omega
    · rfl

/-- **Satz (Monatsfrist aus den Grundlagen):** Für jedes gültige Beginndatum ab 1600 liegt das Ende einer Frist von einem Monat
    (`Datum.plusMonate`) 28 bis 31 Tage nach dem Beginn (`Datum.monatsfrist_laenge`); an diesem letzten Tag ist die Handlung rechtzeitig
    (erfüllt), am Tag danach ohne Handlung verletzt (Hinderungsgrund `nein`). -/
theorem monatsfrist_grenzen_allgemein [DecidableEq H] (partei : P) (handlung : H) (d : Datum) (hd : d.gueltig = true)
    (h1600 : 1600 ≤ d.jahr) :
    Datum.toTag d + 28 ≤ Datum.toTag (monatsfrist partei handlung d 1).ende ∧
    Datum.toTag (monatsfrist partei handlung d 1).ende ≤ Datum.toTag d + 31 ∧
    (monatsfrist partei handlung d 1).zustand
      [⟨(monatsfrist partei handlung d 1).ende, .handlung handlung⟩] (monatsfrist partei handlung d 1).ende = .ja ∧
    ({ monatsfrist partei handlung d 1 with hinderung := .nein } : Pflicht P H).zustand []
      (Datum.folgetag (monatsfrist partei handlung d 1).ende) = .nein := by
  obtain ⟨hl1, hl2⟩ := Datum.monatsfrist_laenge d hd h1600
  have hg : (Datum.plusMonate d 1).gueltig = true := (Datum.plusMonate_klemmt d 1 hd).1
  have hj : 1600 ≤ (Datum.plusMonate d 1).jahr := by simp [Datum.plusMonate]; omega
  have hlt : Datum.lt d (Datum.plusMonate d 1) = true := Datum.lt_of_toTag_lt d _ hd hg hj (by omega)
  have hle : Datum.le (monatsfrist partei handlung d 1).beginn (monatsfrist partei handlung d 1).ende = true :=
    le_of_lt hlt
  refine ⟨hl1, hl2, letzter_tag_erfuellt _ hle, ?_⟩
  exact fristablauf_ohne_handlung_verletzt ({ monatsfrist partei handlung d 1 with hinderung := .nein } : Pflicht P H) rfl

/-! ### Das Diagramm einer Pflicht -/

/-- Ein Datum als Text: „Tag. Monat. Jahr“ (österreichische Schreibweise ohne führende Nullen). -/
def datumText (d : Datum) : String := s!"{d.tag}. {d.monat}. {d.jahr}"

/-- Die Adresse einer Deklaration dieses Moduls in der API-Dokumentation (Link der Knoten des Diagramms, `Grundlagen/DiagrammLinks.lean`). -/
def schablonenSeite (decl : Lean.Name) : String :=
  DiagrammLinks.docs `AustrianLawLean.Grundlagen.Pflichtschablone decl

/-- Das Diagramm einer Pflicht mit dem Zustand zum Stichtag als markiertem Knoten. Knoten: `offen` (Anfang), `erfuellt`, `verletzt`.
    Kanten: die Handlung bis zum Fristende (Übergang nach `erfuellt`); der Fristablauf ohne Handlung und ohne Hinderungsgrund (gestrichelt,
    nach `verletzt`); der Fristablauf bei `hinderung` gleich `ja` oder `offen` (gestrichelt, bleibt `offen`: das Modell entscheidet nicht).
    `erfuelltText` und `verletztText` benennen die beiden Endzustände für die Norm (etwa „rechtzeitig abgesendet“). -/
def diagramm [DecidableEq H] [ToString P] [ToString H] (p : Pflicht P H) (evs : List (Ereignis H)) (s : Datum)
    (erfuelltText : String := "erfüllt") (verletztText : String := "verletzt") : Diagramm :=
  let z := p.zustand evs s
  let folge (f : String) : String := if f = "" then "" else "\n" ++ f
  { titel := s!"Pflicht: {p.partei}, {p.handlung}"
    knoten :=
      [ { id := "offen", art := .anfang, aktuell := z == .offen,
          beschriftung := s!"offen\n{p.partei}: {p.handlung}\nFrist {datumText p.beginn} bis {datumText p.ende}",
          url := schablonenSeite ``Pflicht },
        { id := "erfuellt", art := .erfuellt, aktuell := z == .ja,
          beschriftung := erfuelltText ++ folge p.folgeErfuellt, url := schablonenSeite ``Pflicht.erfuellung },
        { id := "verletzt", art := .verletzt, aktuell := z == .nein,
          beschriftung := verletztText ++ folge p.folgeVerletzt, url := schablonenSeite ``Pflicht.zustand } ]
    kanten :=
      [ { von := "offen", nach := "erfuellt", beschriftung := s!"Handlung bis {datumText p.ende}" },
        { von := "offen", nach := "verletzt", frist := true,
          beschriftung := s!"Fristablauf {datumText p.ende} ohne Handlung, kein Hinderungsgrund" },
        { von := "offen", nach := "offen", frist := true,
          beschriftung := "Fristablauf, Hinderungsgrund ja oder offen" } ] }

/-- **Satz (das Diagramm markiert den Zustand):** Genau ein Knoten des Diagramms ist als aktuell markiert, und zwar der Knoten, der zum
    Zustand zum Stichtag gehört: `erfuellt` bei `ja`, `verletzt` bei `nein`, `offen` bei `offen`. -/
theorem diagramm_markiert_zustand [DecidableEq H] [ToString P] [ToString H] (p : Pflicht P H) (evs : List (Ereignis H))
    (s : Datum) (a b : String) :
    ((p.diagramm evs s a b).knoten.filter (·.aktuell)).map (·.id) =
      [match p.zustand evs s with | .ja => "erfuellt" | .nein => "verletzt" | .offen => "offen"] := by
  unfold diagramm
  cases hz : p.zustand evs s <;> simp_all

/-- **Satz (Aufbau des Diagramms):** drei Knoten (offen, erfüllt, verletzt), drei Kanten, zwei Endzustände (erfüllt und verletzt),
    und das Diagramm ist wohlgeformt. -/
theorem diagramm_aufbau [DecidableEq H] [ToString P] [ToString H] (p : Pflicht P H) (evs : List (Ereignis H)) (s : Datum)
    (a b : String) :
    (p.diagramm evs s a b).knoten.length = 3 ∧ (p.diagramm evs s a b).kanten.length = 3 ∧
    (p.diagramm evs s a b).endknoten.length = 2 ∧ (p.diagramm evs s a b).Wohlgeformt := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  unfold Diagramm.Wohlgeformt diagramm
  simp

end Pflicht

/-! ## Beispiele (Nicht-Leerheit und Grenzen an Daten) -/

/-- Eine Pflicht ohne Rechtsgrund, nur zur Probe: Die Schuldnerin zahlt zwischen dem 1. und dem 31. März 2027; ohne Hinderungsgrund
    (Annahme dieses Beispiels, `hinderung := .nein`). -/
def beispiel : Pflicht String String :=
  { partei := "Schuldnerin", handlung := "Zahlung", beginn := ⟨2027, 3, 1⟩, ende := ⟨2027, 3, 31⟩,
    folgeErfuellt := "Pflicht getilgt", folgeVerletzt := "Folge der Verletzung", hinderung := .nein }

/-- **Grenze beidseitig an Daten:** Eine Zahlung am 31. März 2027 (letzter Tag) erfüllt die Pflicht; eine Zahlung am 1. April 2027 (nächster
    Tag) ist verspätet und die Pflicht ist verletzt; am 31. März ohne Zahlung ist sie noch offen, am 1. April ohne Zahlung verletzt.
    Die Sätze `Pflicht.letzter_tag_erfuellt` und `Pflicht.naechster_tag_verletzt` gelten für jede Pflicht. -/
theorem beispiel_grenzen :
    beispiel.zustand [⟨⟨2027, 3, 31⟩, .handlung "Zahlung"⟩] ⟨2027, 3, 31⟩ = .ja ∧
    beispiel.zustand [⟨⟨2027, 4, 1⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩ = .nein ∧
    beispiel.zustand [] ⟨2027, 3, 31⟩ = .offen ∧
    beispiel.zustand [] ⟨2027, 4, 1⟩ = .nein := by decide

/-- **Grenze am Fristbeginn:** Eine Zahlung am 1. März 2027 (erster Tag) ist rechtzeitig. Eine Zahlung am 28. Februar 2027 (Tag davor)
    zählt nach der Wertung `vorzeitig`: mit der Voreinstellung `offen` bleibt der Zustand offen, mit `ja` ist sie erfüllt. -/
theorem beispiel_beginn :
    beispiel.zustand [⟨⟨2027, 3, 1⟩, .handlung "Zahlung"⟩] ⟨2027, 3, 1⟩ = .ja ∧
    beispiel.zustand [⟨⟨2027, 2, 28⟩, .handlung "Zahlung"⟩] ⟨2027, 3, 31⟩ = .offen ∧
    ({ beispiel with vorzeitig := .ja } : Pflicht String String).zustand [⟨⟨2027, 2, 28⟩, .handlung "Zahlung"⟩] ⟨2027, 3, 31⟩ = .ja := by
  decide

/-- **Verspätete Handlung (Anwendung von `verletzt_bleibt`):** Am 1. April ist die Pflicht verletzt; die Zahlung vom 15. April ändert
    daran nichts, weder am 1. April noch am 30. April. -/
theorem beispiel_verspaetet :
    beispiel.zustand [] ⟨2027, 4, 1⟩ = .nein ∧
    beispiel.zustand [⟨⟨2027, 4, 15⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩ = .nein ∧
    beispiel.zustand [⟨⟨2027, 4, 15⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 30⟩ = .nein := by decide

/-- **Nicht-Leerheit von `verletzt_bleibt`:** Die Annahmen sind erfüllt (verletzt am 1. April, Stichtag 30. April, neue Zahlung am 15. April
    liegt nach dem 1. April); die Folgerung gilt. -/
example : beispiel.zustand ([] ++ [⟨⟨2027, 4, 15⟩, .handlung "Zahlung"⟩]) ⟨2027, 4, 30⟩ = .nein :=
  Pflicht.verletzt_bleibt beispiel [] _ ⟨2027, 4, 1⟩ ⟨2027, 4, 30⟩ (by decide) (by decide) (by decide)

/-- **Monotonie an Daten (Voreinstellung `offen`):** Ohne Angabe zum Hinderungsgrund ist der Zustand nach Fristablauf `offen`, nie
    `verletzt`; entscheidet man `hinderung` mit `nein`, wird er `verletzt`; mit `ja` bleibt er `offen`. Eine schon erfüllte Pflicht bleibt
    bei jeder Entscheidung erfüllt (`zustand_bestimmt_bleibt`). -/
theorem beispiel_hinderung :
    ({ beispiel with hinderung := .offen } : Pflicht String String).zustand [] ⟨2027, 4, 1⟩ = .offen ∧
    ({ beispiel with hinderung := .nein } : Pflicht String String).zustand [] ⟨2027, 4, 1⟩ = .nein ∧
    ({ beispiel with hinderung := .ja } : Pflicht String String).zustand [] ⟨2027, 4, 1⟩ = .offen ∧
    ({ beispiel with hinderung := .offen } : Pflicht String String).zustand [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩ = .ja ∧
    ({ beispiel with hinderung := .ja } : Pflicht String String).zustand [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩ = .ja := by
  decide

/-- **Nicht-Leerheit von `zustand_bestimmt_bleibt`:** Die Pflicht ist mit `hinderung := .offen` schon erfüllt (nicht `offen`), also bleibt
    sie es bei jeder Entscheidung von `hinderung`; hier mit `nein`. -/
example : ({ beispiel with hinderung := .nein, vorzeitig := .ja } : Pflicht String String).zustand
      [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩ =
    ({ beispiel with hinderung := .offen } : Pflicht String String).zustand [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩ :=
  Pflicht.zustand_bestimmt_bleibt ({ beispiel with hinderung := .offen } : Pflicht String String) _ _ (by decide) _ _
    (by decide) (by decide)

/-- **Andere Handlung, andere Art:** Eine Handlung, die nicht die der Pflicht ist, und eine Mahnung ändern den Zustand nicht. -/
theorem beispiel_andere_ereignisse :
    beispiel.zustand [⟨⟨2027, 3, 10⟩, .handlung "Lieferung"⟩, ⟨⟨2027, 3, 11⟩, .gemahnt⟩] ⟨2027, 4, 1⟩ = .nein := by decide

/-- **Eindeutigkeit an Daten:** Dieselben Ereignisse in anderer Reihenfolge und mit einer Doppelung ergeben denselben Zustand. -/
theorem beispiel_reihenfolge :
    beispiel.zustand [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩, ⟨⟨2027, 4, 15⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 30⟩ =
    beispiel.zustand [⟨⟨2027, 4, 15⟩, .handlung "Zahlung"⟩, ⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩,
      ⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 30⟩ := by decide

/-- **Monatsfrist an Daten:** Eine Frist von einem Monat ab dem 31. Jänner 2028 endet am 29. Februar 2028 (Klemmregel der Grundlagen, Schaltjahr,
    29 Tage; ein Dienstag); eine Zahlung am 29. Februar ist rechtzeitig, am 1. März verspätet. Eine Frist von einem Monat ab dem 16. Jänner 2027 endet
    am 16. Februar (31 Tage, ein Dienstag). -/
theorem beispiel_monatsfrist :
    (Pflicht.monatsfrist "Schuldnerin" "Zahlung" ⟨2028, 1, 31⟩ 1).ende = ⟨2028, 2, 29⟩ ∧
    (Pflicht.monatsfrist "Schuldnerin" "Zahlung" ⟨2028, 1, 31⟩ 1).zustand [⟨⟨2028, 2, 29⟩, .handlung "Zahlung"⟩] ⟨2028, 2, 29⟩ = .ja ∧
    ({ Pflicht.monatsfrist "Schuldnerin" "Zahlung" ⟨2028, 1, 31⟩ 1 with hinderung := .nein } : Pflicht String String).zustand
      [⟨⟨2028, 3, 1⟩, .handlung "Zahlung"⟩] ⟨2028, 3, 1⟩ = .nein ∧
    (Pflicht.monatsfrist "Schuldnerin" "Zahlung" ⟨2027, 1, 16⟩ 1).ende = ⟨2027, 2, 16⟩ ∧
    (Pflicht.tagesfrist "Schuldnerin" "Zahlung" ⟨2027, 3, 1⟩ 14).ende = ⟨2027, 3, 15⟩ := by decide +kernel

/-- **Diagramm an einem Beispiel:** Das Diagramm von `beispiel` nach der Zahlung vom 10. März hat die Knoten `offen`, `erfuellt`,
    `verletzt`, markiert `erfuellt`, und der DOT-Text hat die sechs Zeilen Kopf und Ende, drei Knotenzeilen und drei Kantenzeilen. -/
theorem beispiel_diagramm :
    ((beispiel.diagramm [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩).knoten.map (·.id)) = ["offen", "erfuellt", "verletzt"] ∧
    ((beispiel.diagramm [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩).knoten.filter (·.aktuell)).map (·.id) = ["erfuellt"] ∧
    (beispiel.diagramm [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩).zeilen.length = 12 := by decide

end AustrianLawLean.Grundlagen.Pflichtschablone
