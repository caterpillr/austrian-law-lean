import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Schifferausweis und Aussetzung des Befähigungszeugnisses (Schifffahrtsgesetz 1997, SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer 10012703), Stand 21. Dezember 2026. Dokumentnummern
der Paragraphen (`NOR…`, RIS-Titelsuche): § 10 `NOR40104737` (gültig ab 26. März 2009), § 125 `NOR40240203` (gültig ab
17. Jänner 2022), § 44 `NOR12158402`, § 126 `NOR40240204`, § 156 `NOR40240241`, Kopf § 0 `NOR40270522`. CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 10 Abs 3:** „Der Schifferausweis eines Fremden ist entsprechend der Dauer der Aufenthaltsberechtigung, längstens jedoch mit fünf Jahren zu befristen; innerhalb dieser Frist ist eine zweimalige Verlängerung zulässig.“
* **§ 125 Abs 2 (Schluss):** „ist die Gültigkeit des Befähigungszeugnisses für die Dauer von sechs Monaten, im ersten Wiederholungsfall innerhalb eines Beobachtungszeitraumes von fünf Jahren ab dem ersten Anlassfall für die Dauer von einem Jahr, im zweiten Wiederholungsfall innerhalb eines Beobachtungszeitraumes von fünf Jahren ab dem ersten Anlassfall für die Dauer von zwei Jahren, auszusetzen.“
  Die Anlässe der Z 1 (gewerbsmäßige Schifffahrt, 0,5 g/l Blutalkohol oder 0,25 mg/l Atemluft), Z 2 (nicht gewerbsmäßige Schifffahrt, 0,8 g/l oder 0,4 mg/l) und Z 3 (Verwaltungsübertretung nach § 42 Abs 2 Z 2a oder Z 3) sind nicht einzeln nachgebildet: jeder Anlass zählt gleich.

## Materialien

ErlRV 1161 BlgNR 27. GP (parlament.gv.at, Volltext gelesen am 22. Dezember 2026), zu § 125: Abs 2 ‚gibt den Inhalt des § 129
Abs. 4 der geltenden Fassung wieder‘ (Fassung vor der Novelle), und zum Beobachtungszeitraum: ‚In Anlehnung an die
führerscheinrechtlichen Entzugsbestimmungen in Bezug auf Alkoholdelikte erfolgte die Festlegung eines angemessenen
Beobachtungszeitraums (fünf Jahre), nach dessen Verstreichen ein Delikt wieder als Erstdelikt gilt.‘ Die Materialien sprechen
dafür, dass mit dem neuen Erstdelikt ein neuer Zeitraum beginnt; das entschieden hat niemand.

## Rechtsprechung

LVwG Vorarlberg 28. November 2023, LVwG-459-1/2023-R1 (ECLI:AT:LVWGVO:2023:LVwG.459.1.2023.R1, Volltext gelesen): Die
Gültigkeit eines Bodensee-Schifferpatents wurde für sechs Monate ab Zustellung des Bescheides ausgesetzt; die Revision ist
zugelassen. Das Erkenntnis gibt die zitierte Stelle der Materialien wieder.

* ECLI:AT:LVWGVO:2023:LVwG.459.1.2023.R1: »§ 125 Abs 2 SchFG ist auch auf Bodensee-Schifferpatente anwendbar. Bei einer Alkoholisierung im Schiffsverkehr geht § 125 Abs 2 SchFG als lex specialis und lex posterior dem § 12.08 BSO vor.«

Abgefragt am 22. Dezember 2026: VwGH, Rechtssätze zur Norm ‚SchFG‘ § 125 (keine Treffer), Entscheidungstexte dazu und zu den
Wörtern ‚Schifffahrtsgesetz‘ und ‚Befähigungszeugnis‘ sowie ‚Bodensee Schifferpatent Aussetzung‘ (keine Treffer); zur Norm
‚SchFG‘ 16 Rechtssätze (alle gelesen, keiner nennt § 10 oder § 125) und 10 Entscheidungstexte (nur die Liste; alle zu
Entscheidungen aus diesen Rechtssätzen). LVwG: nur die Norm ‚SchFG‘ § 125 (das Erkenntnis oben). Andere Gerichte: nicht
abgefragt. Zu § 10: keine Rechtsprechung gefunden.

## Befunde

* **Der Schifferausweis eines Fremden ist höchstens auf fünf Jahre und höchstens auf die Dauer der Aufenthaltsberechtigung
  befristet (`schifferausweisFremde`):** Die Verlängerungen nach § 10 Abs 3 Satz 2 stehen nach dem Wortlaut ‚innerhalb dieser
  Frist‘, führen also nicht darüber hinaus; das Modell rechnet sie nicht.
* **Die Aussetzung dauert 6, 12 oder 24 Monate (`aussetzung_werte`).** Ab dem dritten Wiederholungsfall im Zeitraum sagt der
  Text nichts (`nichtGeregelt`).
* **Ob nach Ablauf der fünf Jahre ein neuer Zeitraum beginnt, sagt der Text nicht (`aussetzung_neubeginn_unterschied`):**
  Liest man ja (dafür sprechen die Materialien), zählen spätere Wiederholungen ab dem ersten Anlass des neuen Zeitraumes;
  liest man nein, ist jeder Anlass nach den ersten fünf Jahren wieder einer mit sechs Monaten
  (`aussetzung_ohne_neubeginn_spaet`). Die Wertung `neubeginn` ist voreingestellt offen. Im ersten Zeitraum kommt es darauf
  nicht an (`aussetzung_erster_zeitraum`).

**Annahmen:** (1) Alle Daten sind gültige Kalendertage; der Beobachtungszeitraum endet am fünften Jahrestag des ersten
Anlasses, der noch dazu zählt (§ 902 Abs 2 ABGB, Lesart); ein bloßer Zeitablauf, keine Verschiebung. (2) Die Person verfügt
über ein Befähigungszeugnis für Schiffsführer, und jeder übergebene Tag ist ein Anlass nach § 125 Abs 2. Als Wiederholungsfall
zählt jeder weitere Anlass, auch nach einer anderen Ziffer als der erste (Lesart: der Text verlangt nicht, dass die Anlässe
gleichartig sind). Die früheren Anlässe sind vollständig (nicht geprüft) und zeitlich geordnet; eine falsche Reihenfolge ergibt
`ungueltig`.

## Nicht modelliert

* In diesem Modul nicht: die Anlässe selbst. Die Alkoholgrenzen der Z 1 und 2 samt der Unterscheidung nach gewerbsmäßiger und
  nicht gewerbsmäßiger Schifffahrt stehen in `SchFG/Verkehr.lean`; die Anlässe nach Z 3 (Verwaltungsübertretungen) und die
  Verfahrensschritte (§ 125 Abs 4 bis 10) sind nicht modelliert.
* **Beginn und Ende der Aussetzung:** Nach § 125 Abs 7 gilt die Sicherstellung des Zeugnisses bis zur Entscheidung der Behörde
  zugleich als Aussetzung, und nach § 125 Abs 10 ist vor der Wiederausfolgung das selbstständige Führen nicht zulässig. Die
  Dauer allein sagt also nicht, ob man wieder fahren darf.
* **Anlässe von vor dem 17. Jänner 2022:** Die Vorgängerregel (§ 129 Abs 4 in der Fassung vor der Novelle) sah sechs Monate, im
  ersten Wiederholungsfall ein Jahr und im zweiten unbefristet vor, ohne Beobachtungszeitraum. Ob ein solcher Anlass in der
  geltenden Regel mitzählt, sagt kein Übergangsrecht: Liegt ein übergebener Anlass davor, ist das Ergebnis offen.
* Die Aussetzung aus Gründen der Sicherheit (§ 125 Abs 1), die Aussetzung während einer Entziehung nach Eisenbahn-,
  Luftfahrt- oder Kraftfahrrecht (§ 125 Abs 3) und die Entziehung (§ 126).
* Die sinngemäße Geltung für ausländische und alte Befähigungsausweise (§ 126 Abs 6, § 156 Abs 4).
* Die zweimalige Verlängerung des Schifferausweises (§ 10 Abs 3 Satz 2) und die Befristung bei österreichischen
  Staatsbürgern nach dem Reisepass (§ 10 Abs 2), die Ausstellung nach § 10 Abs 1, 4 und 5.
* Übergang: Nach früheren Rechtsvorschriften ausgestellte Schifferausweise gelten bis zum Ablauf ihrer Gültigkeitsdauer weiter
  und dürfen nicht verlängert werden (§ 44); `schifferausweisFremde` betrifft nur Ausweise, die nach § 10 ausgestellt werden.
  Welche alten Befähigungsausweise weitergelten und wie lange, sagt § 156 (Abs 1, 3, 6 und 7).
* Geltungsbereich und Begriffsbestimmungen (§§ 1 und 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 Abs 3, 125 Abs 2 SchFG, LVwG-459-1/2023-R1 | `aussetzung_erster_zeitraum`, `aussetzung_ohne_neubeginn_spaet`, `aussetzung_neubeginn_unterschied`

namespace AustrianLawLean.SchFG.Befaehigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Die Aufenthaltsberechtigung eines Fremden: bis zu einem Tag oder unbefristet. -/
inductive Aufenthalt where
  | befristet (bis : Datum)
  | unbefristet
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 1 SchFG: letzter Tag, auf den der am `ausgestellt` ausgestellte Schifferausweis eines Fremden zu befristen
ist: entsprechend der Dauer der Aufenthaltsberechtigung, längstens fünf Jahre (Jahrestag, § 902 Abs 2 ABGB). -/
def schifferausweisFremde (ausgestellt : Datum) : Aufenthalt → Datum
  | .befristet e => if Datum.le e (ausgestellt.plusJahre 5) then e else ausgestellt.plusJahre 5
  | .unbefristet => ausgestellt.plusJahre 5

/-- Ausgewiesen (entfaltet nur das Minimum): nie über fünf Jahre. -/
theorem schifferausweis_hoechstens_fuenf_jahre (d : Datum) (a : Aufenthalt) :
    Datum.lt (d.plusJahre 5) (schifferausweisFremde d a) = false := by
  have h5 : Datum.le (d.plusJahre 5) (d.plusJahre 5) = true := by
    simp [Datum.le]
  cases a with
  | unbefristet => exact Datum.lt_eq_false_of_le _ _ h5
  | befristet e =>
    simp only [schifferausweisFremde]
    split
    · next h => exact Datum.lt_eq_false_of_le _ _ h
    · exact Datum.lt_eq_false_of_le _ _ h5

/-- Beispiel zum Satz. -/
example : Datum.lt (Datum.plusJahre ⟨2026, 3, 1⟩ 5) (schifferausweisFremde ⟨2026, 3, 1⟩ (.befristet ⟨2040, 1, 1⟩)) = false :=
  schifferausweis_hoechstens_fuenf_jahre _ _

/-- Beispiele auf beiden Seiten der Grenze: Aufenthalt bis vor, auf und nach dem fünften Jahrestag. -/
theorem schifferausweis_grenzen :
    schifferausweisFremde ⟨2026, 3, 1⟩ (.befristet ⟨2029, 2, 28⟩) = ⟨2029, 2, 28⟩ ∧
    schifferausweisFremde ⟨2026, 3, 1⟩ (.befristet ⟨2031, 3, 1⟩) = ⟨2031, 3, 1⟩ ∧
    schifferausweisFremde ⟨2026, 3, 1⟩ (.befristet ⟨2031, 3, 2⟩) = ⟨2031, 3, 1⟩ ∧
    schifferausweisFremde ⟨2026, 3, 1⟩ .unbefristet = ⟨2031, 3, 1⟩ ∧
    schifferausweisFremde ⟨2028, 2, 29⟩ .unbefristet = ⟨2033, 2, 28⟩ := by
  decide

/-- Ergebnis zur Dauer der Aussetzung nach § 125 Abs 2 SchFG. -/
inductive Dauer where
  | monate (n : Nat)
  /-- Dritter oder späterer Wiederholungsfall im Zeitraum: nicht geregelt. -/
  | nichtGeregelt
  /-- Hängt daran, ob nach Ablauf des Zeitraumes ein neuer beginnt, oder ob ein Anlass von vor der Novelle mitzählt. -/
  | offen
  /-- Die Anlässe sind nicht zeitlich geordnet. -/
  | ungueltig
  deriving DecidableEq, Repr

instance : Verfeinerbar Dauer := Verfeinerbar.flach Dauer.offen

/-- Dauer zum wievielten Anlass im Zeitraum: sechs Monate, ein Jahr, zwei Jahre. -/
def stufe : Nat → Dauer
  | 1 => .monate 6
  | 2 => .monate 12
  | 3 => .monate 24
  | _ => .nichtGeregelt

/-- Liegt der Anlass `m` noch im Beobachtungszeitraum von fünf Jahren ab `erster` (Jahrestag eingeschlossen)? -/
def imZeitraum (erster m : Datum) : Bool := Datum.le m (erster.plusJahre 5)

/-- Ein Schritt der Zählung mit Neubeginn: `(erster Anlass des Zeitraumes, Zahl der Anlässe darin)`. -/
def schritt (s : Datum × Nat) (m : Datum) : Datum × Nat :=
  if imZeitraum s.1 m then (s.1, s.2 + 1) else (m, 1)

/-- Der wievielte Anlass im Zeitraum ist `jetzt`, wenn nach Ablauf von fünf Jahren ein neuer Zeitraum beginnt? -/
def nummerMitNeubeginn : List Datum → Datum → Nat
  | [], _ => 1
  | erster :: rest, jetzt => ((rest ++ [jetzt]).foldl schritt (erster, 1)).2

/-- Dasselbe ohne Neubeginn: Nur im Zeitraum ab dem allerersten Anlass gibt es Wiederholungsfälle. -/
def nummerOhneNeubeginn : List Datum → Datum → Nat
  | [], _ => 1
  | erster :: rest, jetzt =>
    if imZeitraum erster jetzt then ((erster :: rest).filter (imZeitraum erster)).length + 1 else 1

/-- Liegt ein Anlass vor dem 17. Jänner 2022 (Beginn der geltenden Fassung)? -/
def vorNovelle (m : Datum) : Bool := Datum.lt m ⟨2022, 1, 17⟩

/-- § 125 Abs 2 SchFG: Dauer der Aussetzung für den Anlass am `jetzt` nach den Anlässen `fruehere`. `neubeginn`: Beginnt nach
Ablauf des Beobachtungszeitraumes mit dem nächsten Anlass ein neuer? Wo beide Lesarten dasselbe ergeben, steht es auch bei
offener Wertung fest. Liegt ein Anlass vor der Novelle, ist es offen. -/
def aussetzungDauer (fruehere : List Datum) (jetzt : Datum) (neubeginn : Wertung := .offen) : Dauer :=
  if ¬ (fruehere ++ [jetzt]).Pairwise (fun a b => Datum.le a b = true) then .ungueltig
  else if (fruehere ++ [jetzt]).any vorNovelle then .offen
  else
    let mit_ := stufe (nummerMitNeubeginn fruehere jetzt)
    let ohne := stufe (nummerOhneNeubeginn fruehere jetzt)
    match neubeginn with
    | .ja => mit_
    | .nein => ohne
    | .offen => if mit_ = ohne then mit_ else .offen

/-- Entscheidet man die offene Wertung, ändert sich nichts Entschiedenes. -/
theorem aussetzung_monoton (fruehere : List Datum) (jetzt : Datum) :
    Monoton (fun w : Wertung => aussetzungDauer fruehere jetzt w) := by
  intro w w' h
  rcases h with h | h
  · subst h
    show aussetzungDauer fruehere jetzt .offen = .offen ∨
      aussetzungDauer fruehere jetzt .offen = aussetzungDauer fruehere jetzt w'
    unfold aussetzungDauer
    by_cases hg : (fruehere ++ [jetzt]).Pairwise (fun a b => Datum.le a b = true)
    · by_cases hv : (fruehere ++ [jetzt]).any vorNovelle = true
      · left; simp [hg, hv]
      · by_cases he : stufe (nummerMitNeubeginn fruehere jetzt) = stufe (nummerOhneNeubeginn fruehere jetzt)
        · right; cases w' <;> simp [he]
        · left; simp [hg, hv, he]
    · right; simp [hg]
  · subst h; exact Or.inr rfl

/-- Beispiel zum Satz: offene und entschiedene Wertung. -/
example := aussetzung_monoton [⟨2023, 1, 1⟩, ⟨2030, 1, 1⟩] ⟨2031, 1, 1⟩ .offen .ja (Or.inl rfl)

/-- Die geregelten Dauern sind 6, 12 und 24 Monate (Fallunterscheidung über `stufe`). -/
theorem aussetzung_werte (fruehere : List Datum) (jetzt : Datum) (d : Nat) (w : Wertung)
    (h : aussetzungDauer fruehere jetzt w = .monate d) : d = 6 ∨ d = 12 ∨ d = 24 := by
  have key : ∀ n, stufe n = .monate d → d = 6 ∨ d = 12 ∨ d = 24 := by
    intro n hn
    unfold stufe at hn
    split at hn <;> simp at hn <;> omega
  unfold aussetzungDauer at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · cases w
      · exact key _ h
      · exact key _ h
      · dsimp only at h
        split at h
        · exact key _ h
        · simp at h

/-- Beispiel zum Satz. -/
example : aussetzungDauer [⟨2023, 1, 1⟩] ⟨2023, 3, 1⟩ .offen = .monate 12 ∧ ((12 : Nat) = 6 ∨ (12 : Nat) = 12 ∨ (12 : Nat) = 24) :=
  ⟨by decide, aussetzung_werte [⟨2023, 1, 1⟩] ⟨2023, 3, 1⟩ 12 .offen (by decide)⟩

/-- Hilfssatz: Liegen alle Anlässe im Zeitraum ab `e`, wird nur weitergezählt. -/
theorem schritt_im_zeitraum (l : List Datum) (e : Datum) (n : Nat) (h : ∀ m ∈ l, imZeitraum e m = true) :
    l.foldl schritt (e, n) = (e, n + l.length) := by
  induction l generalizing n with
  | nil => simp
  | cons a t ih =>
    have ha : imZeitraum e a = true := h a (by simp)
    have hs : schritt (e, n) a = (e, n + 1) := by simp [schritt, ha]
    rw [List.foldl_cons, hs, ih (n + 1) (fun m hm => h m (by simp [hm]))]
    simp only [List.length_cons, Prod.mk.injEq, true_and]
    omega

/-- Beispiel zum Satz. -/
example : [⟨2023, 5, 1⟩, ⟨2023, 10, 1⟩].foldl schritt (⟨2023, 1, 1⟩, 1) = (⟨2023, 1, 1⟩, 3) :=
  schritt_im_zeitraum [⟨2023, 5, 1⟩, ⟨2023, 10, 1⟩] ⟨2023, 1, 1⟩ 1 (by decide)

/-- Liest man keinen Neubeginn, sind es für jeden Anlass nach den ersten fünf Jahren sechs Monate (Anlässe seit der Novelle). -/
theorem aussetzung_ohne_neubeginn_spaet (erster : Datum) (rest : List Datum) (jetzt : Datum)
    (hg : (erster :: rest ++ [jetzt]).Pairwise (fun a b => Datum.le a b = true))
    (hv : (erster :: rest ++ [jetzt]).any vorNovelle = false) (h : imZeitraum erster jetzt = false) :
    aussetzungDauer (erster :: rest) jetzt .nein = .monate 6 := by
  have h2 : nummerOhneNeubeginn (erster :: rest) jetzt = 1 := by
    simp [nummerOhneNeubeginn, h]
  unfold aussetzungDauer
  simp only [hg, not_true_eq_false, hv, h2, stufe, ↓reduceIte, Bool.false_eq_true]

/-- Beispiel zum Satz. -/
example : aussetzungDauer [⟨2023, 1, 1⟩, ⟨2028, 6, 1⟩] ⟨2030, 1, 1⟩ .nein = .monate 6 :=
  aussetzung_ohne_neubeginn_spaet ⟨2023, 1, 1⟩ [⟨2028, 6, 1⟩] ⟨2030, 1, 1⟩ (by decide) (by decide) (by decide)

/-- Liegt der Anlass noch im ersten Beobachtungszeitraum (und jeder frühere auch), kommt es auf den Neubeginn nicht an. -/
theorem aussetzung_erster_zeitraum (erster : Datum) (rest : List Datum) (jetzt : Datum) (w : Wertung)
    (hg : (erster :: rest ++ [jetzt]).Pairwise (fun a b => Datum.le a b = true))
    (hv : (erster :: rest ++ [jetzt]).any vorNovelle = false)
    (h : ∀ m ∈ rest ++ [jetzt], imZeitraum erster m = true) :
    aussetzungDauer (erster :: rest) jetzt w = stufe (rest.length + 2) := by
  have h1 : nummerMitNeubeginn (erster :: rest) jetzt = rest.length + 2 := by
    simp only [nummerMitNeubeginn, schritt_im_zeitraum (rest ++ [jetzt]) erster 1 h, List.length_append,
      List.length_singleton]
    omega
  have h2 : nummerOhneNeubeginn (erster :: rest) jetzt = rest.length + 2 := by
    have hself : imZeitraum erster erster = true := by
      have hle : Datum.le erster jetzt = true := by
        rw [List.cons_append, List.pairwise_cons] at hg
        exact hg.1 jetzt (by simp)
      have hj : imZeitraum erster jetzt = true := h jetzt (by simp)
      unfold imZeitraum at hj ⊢
      simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle hj ⊢
      omega
    have hf : (erster :: rest).filter (imZeitraum erster) = erster :: rest := by
      apply List.filter_eq_self.2
      intro m hm
      rcases List.mem_cons.1 hm with hm | hm
      · subst hm; exact hself
      · exact h m (by simp [hm])
    simp [nummerOhneNeubeginn, h jetzt (by simp), hf]
  unfold aussetzungDauer
  cases w <;> simp only [hg, not_true_eq_false, hv, h1, h2, ↓reduceIte, Bool.false_eq_true]

/-- Beispiel zum Satz: dritter Anlass im Zeitraum, zwei Jahre. -/
example : aussetzungDauer [⟨2023, 1, 1⟩, ⟨2023, 6, 1⟩] ⟨2024, 1, 1⟩ .offen = .monate 24 :=
  aussetzung_erster_zeitraum ⟨2023, 1, 1⟩ [⟨2023, 6, 1⟩] ⟨2024, 1, 1⟩ .offen (by decide) (by decide) (by decide)

/-- Anlässe am 1. Jänner 2023, 1. März 2028 und 1. Juni 2028: Mit Neubeginn ist der letzte der erste Wiederholungsfall des neuen
Zeitraumes (ein Jahr), ohne Neubeginn gelten sechs Monate; bei offener Wertung offen. -/
theorem aussetzung_neubeginn_unterschied :
    aussetzungDauer [⟨2023, 1, 1⟩, ⟨2028, 3, 1⟩] ⟨2028, 6, 1⟩ .ja = .monate 12 ∧
    aussetzungDauer [⟨2023, 1, 1⟩, ⟨2028, 3, 1⟩] ⟨2028, 6, 1⟩ .nein = .monate 6 ∧
    aussetzungDauer [⟨2023, 1, 1⟩, ⟨2028, 3, 1⟩] ⟨2028, 6, 1⟩ = .offen := by
  decide

/-- Grenzen und alle Ausgänge: erster Anlass; der fünfte Jahrestag zählt noch, der Tag danach nicht; dritter
Wiederholungsfall nicht geregelt; ungeordnete Eingabe; Anlass von vor der Novelle. -/
theorem aussetzung_grenzen :
    aussetzungDauer [] ⟨2026, 1, 1⟩ = .monate 6 ∧
    aussetzungDauer [⟨2026, 1, 1⟩] ⟨2031, 1, 1⟩ = .monate 12 ∧
    aussetzungDauer [⟨2026, 1, 1⟩] ⟨2031, 1, 2⟩ = .monate 6 ∧
    aussetzungDauer [⟨2026, 1, 1⟩] ⟨2031, 1, 31⟩ = .monate 6 ∧
    aussetzungDauer [⟨2023, 1, 1⟩, ⟨2023, 2, 1⟩, ⟨2023, 3, 1⟩] ⟨2023, 4, 1⟩ = .nichtGeregelt ∧
    aussetzungDauer [⟨2028, 1, 1⟩, ⟨2027, 1, 1⟩] ⟨2029, 1, 1⟩ = .ungueltig ∧
    aussetzungDauer [⟨2022, 1, 16⟩] ⟨2023, 1, 1⟩ = .offen ∧
    aussetzungDauer [⟨2022, 1, 17⟩] ⟨2023, 1, 1⟩ = .monate 12 ∧
    aussetzungDauer [] ⟨2021, 1, 1⟩ = .offen := by
  decide

end AustrianLawLean.SchFG.Befaehigung
