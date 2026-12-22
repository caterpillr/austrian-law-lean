import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.Grundlagen.Datum

/-!
# Heizkosten: Wechsel des Abnehmers oder Abgebers, Grundbuch (§§ 14, 15 HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, HeizKG (Gesetzesnummer `10007277`): § 14 (`NOR40234273`),
§ 15 (`NOR40234274`).

Zitate (die RIS-Anmerkungen zur Ersetzung von „Wärmeabnehmer“ und „Wärmeabgeber“ sind ausgelassen, sie trennen die
Sätze nicht):
* **§ 14 HeizKG:**
  * § 14 Abs 1: „Durch den Wechsel eines Abnehmers“ „oder des Abgebers“ „werden die Aufteilungsschlüssel (§§ 9 bis 13) nicht berührt.“
  * § 14 Abs 2: „Im Fall eines Wechsels des Abnehmers“ „oder des Abgebers“ „nach Aufnahme des Betriebes der gemeinsamen Versorgungsanlage treten die neuen Abnehmer und Abgeber in die Rechte und Pflichten der bisher Berechtigten ein.“
  * § 14 Abs 3: „Bei Wechsel eines Abnehmers“ „während der Abrechnungsperiode (§ 16) gelten die §§ 21 und 23.“
* **§ 15 HeizKG:** „Aufteilungsschlüssel (§§ 9 bis 13) sind bei Festsetzung durch das Gericht von Amts wegen, sonst, sofern die Unterschrift des betreffenden Liegenschaftseigentümers öffentlich beglaubigt ist, auf Antrag des Abgebers“ „oder auch nur eines Abnehmers“ „im Grundbuch ersichtlich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 14 (0 Treffer), § 15 (0 Treffer). Das heißt nur, dass unter diesen Normen nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine.

## Befunde

* **Der Eintritt braucht die Betriebsaufnahme (`eintritt_neuer_abnehmer_beispiele`):** Vor der Aufnahme des Betriebes sagt § 14 Abs 2 nichts.
* **Der Schlüssel bleibt immer (`schluessel_bleibt`):** § 14 Abs 1 kennt die Bedingung der Betriebsaufnahme nicht; er gilt für jeden Wechsel.
* **Wechsel in der Periode (`wechsel_in_der_periode`):** Ein Wechsel zum ersten Tag der Periode ist keiner während der Periode.
* **Grundbuch (`schluessel_grundbuch_beispiele`):** Das Gericht trägt von Amts wegen ein; sonst braucht es die beglaubigte Unterschrift und einen Antrag.

**Annahmen:** Der Wechseltag ist der erste Tag der Nutzung des neuen Abnehmers; „während der Abrechnungsperiode“ liegt er nach dem ersten und nicht nach dem letzten Tag der Periode.

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach dem Review): die geänderten Definitionen 14 gültige Mutanten, alle getötet; `schluesselNachWechsel` (ohne Werkzeug-Mutanten) durch einen Mutanten von Hand gebrochen.

## Nicht modelliert

* @nicht-modelliert p14/abs3/satz3-5: RIS-Anmerkungen zu den ersetzten Wörtern „Wärmeabnehmer“ und „Wärmeabgeber“, keine Rechtsregeln.
* @nicht-modelliert p15/t1/satz4-6: RIS-Anmerkungen zu den ersetzten Wörtern, keine Rechtsregeln.
* §§ 21 und 23 selbst (`HeizKG.Abrechnung`) und das Grundbuchsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15 HeizKG | `wechsel_in_der_periode`, `schluessel_grundbuch_beispiele`

namespace AustrianLawLean.HeizKG.WechselGrundbuch

open AustrianLawLean.Grundlagen

/-! ## Wechsel (§ 14) -/

/-- Die Lage eines Nutzungsobjekts: wer Abnehmer ist, welche Rechte und Pflichten bestehen und der vereinbarte
    Verbrauchsanteil in vH. -/
structure Lage where
  abnehmer : String
  abgeber : String
  rechteUndPflichten : List String
  verbrauchsanteil : Nat
  deriving DecidableEq, Repr

/-- Wer wechselt. -/
inductive Wechsel where
  | abnehmer (neu : String)
  | abgeber (neu : String)
  deriving DecidableEq, Repr

/-- § 14 Abs 1: Der Wechsel eines Abnehmers oder des Abgebers berührt den Aufteilungsschlüssel nicht. Anders als
    Abs 2 setzt Abs 1 keine Betriebsaufnahme voraus.

    @key p14/abs1/satz1-3 -/
def schluesselNachWechsel (lage : Lage) (_w : Wechsel) : Nat := lage.verbrauchsanteil

/-- § 14 Abs 2: Nach Aufnahme des Betriebes treten die neuen Abnehmer und Abgeber in die Rechte und Pflichten der
    bisherigen ein. Vor der Aufnahme des Betriebes sagt Abs 2 nichts (`none`); den Schlüssel regelt Abs 1
    (`schluesselNachWechsel`).

    @key p14/abs2/satz1-3 -/
def nachWechsel (betriebAufgenommen : Bool) (lage : Lage) (w : Wechsel) : Option Lage :=
  if betriebAufgenommen = false then none
  else some (match w with
    | .abnehmer neu => { lage with abnehmer := neu, verbrauchsanteil := schluesselNachWechsel lage w }
    | .abgeber neu => { lage with abgeber := neu, verbrauchsanteil := schluesselNachWechsel lage w })

/-- Abnehmer- und Abgeberwechsel: Person neu, Pflichten und Schlüssel gleich; vor Betriebsaufnahme kein Eintritt,
    der Schlüssel bleibt trotzdem. -/
theorem eintritt_neuer_abnehmer_beispiele :
    nachWechsel true ⟨"A", "B", ["Nachzahlung"], 70⟩ (.abnehmer "C") = some ⟨"C", "B", ["Nachzahlung"], 70⟩ ∧
    nachWechsel true ⟨"A", "B", ["Nachzahlung"], 70⟩ (.abgeber "D") = some ⟨"A", "D", ["Nachzahlung"], 70⟩ ∧
    nachWechsel false ⟨"A", "B", [], 70⟩ (.abnehmer "C") = none ∧
    schluesselNachWechsel ⟨"A", "B", [], 70⟩ (.abnehmer "C") = 70 ∧
    schluesselNachWechsel ⟨"A", "B", [], 60⟩ (.abgeber "D") = 60 := by decide

/-- Der Schlüssel bleibt bei jeder Wechselart, mit und ohne Betriebsaufnahme; wo Abs 2 einen Eintritt ergibt,
    trägt die neue Lage denselben Schlüssel und dieselben Rechte und Pflichten. -/
theorem schluessel_bleibt (betriebAufgenommen : Bool) (lage : Lage) (w : Wechsel) :
    schluesselNachWechsel lage w = lage.verbrauchsanteil ∧
    ∀ neu, nachWechsel betriebAufgenommen lage w = some neu →
      neu.verbrauchsanteil = lage.verbrauchsanteil ∧ neu.rechteUndPflichten = lage.rechteUndPflichten := by
  refine ⟨rfl, fun neu h => ?_⟩
  cases betriebAufgenommen <;> cases w <;> simp [nachWechsel, schluesselNachWechsel] at h <;> subst h <;> simp

/-- § 14 Abs 3: Bei Wechsel eines Abnehmers während der Abrechnungsperiode gelten die §§ 21 und 23; zu einem
    Abgeberwechsel und zu Wechseln außerhalb der Periode sagt Abs 3 nichts.

    @key p14/abs3/satz1-2 -/
def regelnBeiWechsel (w : Wechsel) (periodenBeginn periodenEnde wechselTag : Datum) : Option (List Nat) :=
  match w with
  | .abgeber _ => none
  | .abnehmer _ =>
    if Datum.lt periodenBeginn wechselTag && Datum.le wechselTag periodenEnde then some [21, 23] else none

/-- Am ersten Tag nicht, am zweiten und am letzten Tag ja, danach nicht; ein Abgeberwechsel nie. -/
theorem wechsel_in_der_periode :
    regelnBeiWechsel (.abnehmer "C") ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 1, 1⟩ = none ∧
    regelnBeiWechsel (.abnehmer "C") ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 1, 2⟩ = some [21, 23] ∧
    regelnBeiWechsel (.abnehmer "C") ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = some [21, 23] ∧
    regelnBeiWechsel (.abnehmer "C") ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ = none ∧
    regelnBeiWechsel (.abgeber "D") ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 6, 1⟩ = none := by decide

/-! ## Grundbuch (§ 15) -/

/-- Wie der Aufteilungsschlüssel festgelegt wurde. -/
inductive Festsetzung where
  | durchGericht
  | sonst
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  | abgeber
  | einAbnehmer
  | sonstigePerson
  deriving DecidableEq, Repr

/-- Folge für das Grundbuch. -/
inductive Grundbuchsfolge where
  | vonAmtsWegen
  | aufAntrag
  /-- Eine Voraussetzung (beglaubigte Unterschrift, Antrag eines Berechtigten) fehlt. -/
  | keineErsichtlichmachung
  deriving DecidableEq, Repr

/-- § 15: Festsetzung durch das Gericht: von Amts wegen; sonst nur mit öffentlich beglaubigter Unterschrift des
    Liegenschaftseigentümers auf Antrag des Abgebers oder auch nur eines Abnehmers.

    @key p15/t1/satz1-3 -/
def ersichtlichmachung (festsetzung : Festsetzung) (unterschriftBeglaubigt : Bool)
    (antrag : Option Antragsteller) : Grundbuchsfolge :=
  match festsetzung with
  | .durchGericht => .vonAmtsWegen
  | .sonst =>
    if unterschriftBeglaubigt = false then .keineErsichtlichmachung
    else match antrag with
      | some .abgeber => .aufAntrag
      | some .einAbnehmer => .aufAntrag
      | _ => .keineErsichtlichmachung

/-- Alle Wege: Gericht ohne Antrag und Unterschrift; sonst beglaubigt und ein Berechtigter. -/
theorem schluessel_grundbuch_beispiele :
    ersichtlichmachung .durchGericht false none = .vonAmtsWegen ∧
    ersichtlichmachung .sonst true (some .abgeber) = .aufAntrag ∧
    ersichtlichmachung .sonst true (some .einAbnehmer) = .aufAntrag ∧
    ersichtlichmachung .sonst false (some .abgeber) = .keineErsichtlichmachung ∧
    ersichtlichmachung .sonst true (some .sonstigePerson) = .keineErsichtlichmachung ∧
    ersichtlichmachung .sonst true none = .keineErsichtlichmachung := by decide

end AustrianLawLean.HeizKG.WechselGrundbuch
