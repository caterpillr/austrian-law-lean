import AustrianLawLean.KtnWBFG.Foerderungswerber

/-!
# K-WBFG 2017: Wer eine geförderte Wohnung bekommen darf (§ 20 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom 27. Dezember 2026: § 20 (`LKT40020067`, seit
21. Dezember 2024); frühere Fassung (`LKT40011840`, bis 20. Dezember 2024). Die beiden unterscheiden sich nur in Abs 4 Z 2: Der Verweis auf
das Finanzausgleichsgesetz (früher § 10 Abs. 7 FAG 2017, heute § 11 Abs. 8 FAG 2024) wurde nachgezogen. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich aus `LKT40020067`):
* **§ 20 Abs 1:** „Geförderte Wohnungen gemäß § 16 Abs. 1 dürfen in das Wohnungseigentum übertragen werden an: 1. begünstigte Personen iSd § 5
  Z 21, 2. Gemeinden und gemeinnützige Bauvereinigungen zur Weitergabe an begünstigte Personen.“
* **§ 20 Abs 3:** „Geförderte Wohnungen gemäß § 1 Abs. 1 dürfen nur an folgende Personen vermietet oder zur Nutzung überlassen werden: 1.
  begünstigte Personen iSd § 5 Z 21, 2. Gebietskörperschaften zur Weitergabe an begünstigte Personen, 3. natürliche oder juristische Personen
  zur Weitergabe an ihre Dienstnehmer, sofern es sich bei den Dienstnehmern um begünstigte Personen handelt, 4. gemeinnützige juristische
  Personen, die nach ihrer Satzung die Aufgabe haben, Menschen mit Behinderung, Menschen in Notsituationen (Frauenhäuser udgl.) oder alte
  Menschen zu betreuen, zur Überlassung an Menschen mit Behinderung, Menschen in Notsituationen oder alte Menschen.“
* **§ 20 Abs 4 (Auszug):** „Vom Erfordernis des § 5 Z 21 lit. e und lit. f nach Abs. 3 kann abgesehen werden, wenn 1. es sich um eine Wohnung
  handelt, für die nachweislich seit mindestens drei Monaten kein Mieter gefunden werden konnte, und 2. die Wohnung in einer Gemeinde liegt,
  deren Volkszahl gemäß § 11 Abs. 8 FAG 2024 abnehmend ist, und im Hinblick auf die Bevölkerungsentwicklung eine Vermietung dieser Wohnung an
  eine begünstigte Person iSd § 5 Z 21 in absehbarer Zeit nicht zu erwarten ist.“
* **§ 20 Abs 5:** „Vom Erfordernis des § 5 Z 21 lit. e nach Abs. 3 kann abgesehen werden, wenn ein neues Wohnobjekt anstelle des bisherigen
  Wohnobjektes errichtet wird und diese Wohnungen als Ersatzwohnungen zur Befriedigung des dringenden, ganzjährig gegebenen Wohnbedürfnisses
  für die bisherigen Mieter vorgesehen sind.“
* **§ 20 Abs 6 (Auszug):** „gilt Abs. 1 Z 1 mit der Maßgabe, dass bei gegebenen Einkommensvoraussetzungen zum Zeitpunkt des Bezuges (Abschluss
  des Miet- oder Nutzungsvertrages) eine neuerliche Prüfung des höchstzulässigen Jahreseinkommens entfällt.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Maßgeblich ist das Wohnbauprogramm, das das Bauvorhaben ausweist (§ 50 Abs 7): Für Programme vor 2018 gilt das alte Recht, die Funktionen
liefern `none`. Das Modell rechnet die heutige Fassung der Überlassung.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`Vwgh`, `Lvwg`, `Justiz`; siehe `KtnWBFG.Mietwohnbau`): kein Rechtssatz zum K-WBFG.

## Befunde

* **Bei der Miete gibt es keine Toleranz beim Einkommen** (`miete_ohne_toleranz`): § 5a Abs 1 nennt nur Eigentum (II. Abschnitt), Ersterwerb
  (IV.) und Sanierung. Wer die Einkommensgrenze um einen Cent überschreitet, kann eine Förderung für den Kauf einer neuen Wohnung noch mit Kürzung bekommen,
  eine geförderte Mietwohnung nach § 20 Abs 3 aber nicht (ohne Ausnahme nach Abs 4 und 5).
* **Ausnahmen nur vom Einkommen und von der Staatsbürgerschaft** (`ausnahme_nie_bedarf`): Abs 4 und 5 erlauben das Absehen nur von lit e und f
  (Abs 5 nur von lit e); Bedarf, Nutzungsabsicht und Aufgabe der alten Wohnung bleiben nötig.

## Lesarten

* „§ 1 Abs. 1“ in Abs 3 nennt die Ziele des Gesetzes. Das Modell versteht „geförderte Wohnungen gemäß § 1 Abs. 1“ als die nach diesem Gesetz
  geförderten Wohnungen.
* „kann abgesehen werden“ ist Ermessen: Liegen die Voraussetzungen der Ausnahme vor und fehlt nur das, wovon abgesehen werden darf, ist das
  Ergebnis `offen`, nicht `ja`.
* Die Ausnahmen nach Abs 4 und 5 wirken auch für die Weitergabe nach Z 2 und 3 (die Personen dort müssen begünstigt sein).

## Nicht modelliert

* § 20 Abs 2 (Vergabe zur Nutzung zwischen Fertigstellung und Übertragung: Abs 1 sinngemäß, hier mit `uebertragungZulaessig` rechenbar).
* Welche Gemeinde eine abnehmende Volkszahl hat (§ 11 Abs 8 FAG 2024): Eingabe.
* Die Zuweisungsrechte der Gemeinde und die Richtlinien.
-/

-- Modultabelle: § 20 K-WBFG 2017 (Übertragung und Vermietung geförderter Wohnungen) | `miete_ohne_toleranz`, `ausnahme_nie_bedarf`

namespace AustrianLawLean.KtnWBFG.Vergabe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnWBFG.Foerderungswerber

/-- § 50 Abs 7: Geltungsbeginn für Wohnungen aus dem III. Abschnitt ist das Wohnbauprogramm 2018. -/
def vorGeltungsbeginn (programmJahr : Nat) : Bool := decide (programmJahr < 2018)

/-- § 5 Z 21 lit a bis f, wobei lit e und f weggelassen werden können (`ohneE`, `ohneF`). § 5a (Kürzung bei Überschreitung) gilt für Mietwohnungen
    nicht. `g` sind die Einkommensgrenzen. -/
def beguenstigt (g : Grenzen) (ohneE ohneF : Bool) (p : Person) : Wertung :=
  let tatsachen := p.altwohnungAufgabe
    && (ohneF || p.staatsbuergerOderGleichgestellt)
    && (ohneE || decide (p.einkommenCent ≤ hoechstEinkommenCent g p.haushalt))
  Wertung.und (Wertung.ofBool tatsachen) (persoenlicheWertung p)

/-- Die Tatsachen zu den Ausnahmen des § 20 Abs 4 und 5. -/
structure Ausnahmen where
  /-- Abs 4 Z 1: seit so vielen vollen Monaten wurde nachweislich kein Mieter gefunden. -/
  monateLeer : Nat
  /-- Abs 4 Z 2: Gemeinde mit abnehmender Volkszahl. -/
  volkszahlAbnehmend : Bool
  /-- Abs 4 Z 2: eine Vermietung an eine begünstigte Person ist in absehbarer Zeit nicht zu erwarten (Wertung). -/
  keineVermietungInSicht : Wertung
  /-- Abs 5: Ersatzwohnung für die bisherigen Mieter beim Neubau anstelle des bisherigen Objekts. -/
  ersatzwohnung : Bool
  deriving Repr

/-- § 20 Abs 4: darf von lit e und f abgesehen werden? -/
def abs4 (a : Ausnahmen) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (3 ≤ a.monateLeer) && a.volkszahlAbnehmend)) a.keineVermietungInSicht

/-- § 20 Abs 3 Z 1 mit Abs 4 und 5: Vermietung an die Person. `ja`: die Person ist begünstigt; `offen`: nur im Ermessen (Ausnahme) oder bei offenen
    Wertungen; `nein`: nicht zulässig. -/
def vermietungZulaessig (programmJahr : Nat) (g : Grenzen) (p : Person) (a : Ausnahmen) : Option Wertung :=
  if vorGeltungsbeginn programmJahr then none else
  let regel := beguenstigt g false false p
  let mitAbs4 := Wertung.und (abs4 a) (beguenstigt g true true p)
  let mitAbs5 := Wertung.und (Wertung.ofBool a.ersatzwohnung) (beguenstigt g true false p)
  -- Die Ausnahmen sind Ermessen („kann“): Sie heben das Ergebnis höchstens auf `offen`.
  some (match regel, Wertung.oder mitAbs4 mitAbs5 with
    | .ja, _ => .ja
    | .nein, .nein => .nein
    | _, _ => .offen)

/-- Wem eine geförderte Wohnung überlassen werden darf (§ 20 Abs 3 Z 1 bis 4). -/
inductive Empfaenger where
  /-- Z 1: die Person selbst. -/
  | person
  /-- Z 2: eine Gebietskörperschaft zur Weitergabe an begünstigte Personen. -/
  | gebietskoerperschaft
  /-- Z 3: ein Dienstgeber zur Weitergabe an Dienstnehmer. -/
  | dienstgeber
  /-- Z 4: eine gemeinnützige juristische Person mit Betreuungsaufgabe nach der Satzung, zur Überlassung an die genannten Personen. -/
  | betreuungstraeger
  /-- Jeder andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 20 Abs 3 Z 2 bis 4: Überlassung an einen Mittler. `endnutzer` sagt, ob der Endnutzer begünstigt ist (Z 2, 3); `zielgruppe`, ob es ein Mensch mit
    Behinderung, in einer Notsituation oder ein alter Mensch ist (Z 4; die Begünstigung verlangt Z 4 nicht). -/
def mittlerZulaessig (e : Empfaenger) (endnutzer : Wertung) (zielgruppe : Bool) : Wertung :=
  match e with
  | .person => endnutzer
  | .gebietskoerperschaft => endnutzer
  | .dienstgeber => endnutzer
  | .betreuungstraeger => Wertung.ofBool zielgruppe
  | .sonstige => .nein

/-- Wer in das Wohnungseigentum übernehmen kann (§ 20 Abs 1). -/
inductive Erwerber where
  /-- Die Person selbst (Z 1). -/
  | person
  /-- Gemeinde oder gemeinnützige Bauvereinigung zur Weitergabe (Z 2). -/
  | zurWeitergabe
  /-- Jeder andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und 6: Übertragung in das Wohnungseigentum. `begBeiBezug` sagt, ob die Person beim Abschluss des Miet- oder Nutzungsvertrages das
    Einkommen einhielt und durch einen Grund- oder Baukostenbeitrag die Kaufoption erworben hat (Abs 6: dann wird das Einkommen nicht neuerlich
    geprüft, die anderen Voraussetzungen der Begünstigung schon; Lesart). -/
def uebertragungZulaessig (programmJahr : Nat) (g : Grenzen) (e : Erwerber) (p : Person) (optionMitEinkommenBeiBezug : Bool) :
    Option Wertung :=
  if vorGeltungsbeginn programmJahr then none else
  some (match e with
    | .person => beguenstigt g optionMitEinkommenBeiBezug false p
    | .zurWeitergabe => .ja
    | .sonstige => .nein)

/-! ## Beispiele -/

/-- Kein Leerstand, keine Ersatzwohnung. -/
def beispielKeine : Ausnahmen := { monateLeer := 0, volkszahlAbnehmend := false, keineVermietungInSicht := .nein, ersatzwohnung := false }

/-- Drei Monate Leerstand in einer Gemeinde mit abnehmender Volkszahl. -/
def beispielLeerstand : Ausnahmen :=
  { monateLeer := 3, volkszahlAbnehmend := true, keineVermietungInSicht := .ja, ersatzwohnung := false }

example : vermietungZulaessig 2026 geltend beispielPerson beispielKeine = some .ja := by decide
example : vermietungZulaessig 2026 geltend beispielPersonCentUeber beispielKeine = some .nein := by decide
example : vermietungZulaessig 2026 geltend beispielPersonCentUeber beispielLeerstand = some .offen := by decide
example : vermietungZulaessig 2026 geltend beispielPersonCentUeber { beispielLeerstand with monateLeer := 2 } = some .nein := by decide
example : vermietungZulaessig 2026 geltend beispielPersonCentUeber { beispielLeerstand with volkszahlAbnehmend := false } = some .nein := by decide
example : vermietungZulaessig 2026 geltend beispielPersonCentUeber { beispielLeerstand with keineVermietungInSicht := .nein } = some .nein := by decide
example : vermietungZulaessig 2026 geltend beispielOhneStaatsbuerger beispielLeerstand = some .offen := by decide
example : vermietungZulaessig 2026 geltend beispielPersonCentUeber { beispielKeine with ersatzwohnung := true } = some .offen := by decide
example : vermietungZulaessig 2026 geltend beispielOhneStaatsbuerger { beispielKeine with ersatzwohnung := true } = some .nein := by decide
example : vermietungZulaessig 2026 geltend { beispielPerson with bedarf := .nein } beispielLeerstand = some .nein := by decide
example : vermietungZulaessig 2017 geltend beispielPerson beispielKeine = none ∧
    uebertragungZulaessig 2017 geltend .person beispielPerson false = none := by decide
example : mittlerZulaessig .dienstgeber .ja false = .ja ∧ mittlerZulaessig .sonstige .ja true = .nein ∧
    mittlerZulaessig .betreuungstraeger .nein true = .ja := by decide
example : uebertragungZulaessig 2026 geltend .person beispielPersonCentUeber false = some .nein ∧
    uebertragungZulaessig 2026 geltend .person beispielPersonCentUeber true = some .ja ∧
    uebertragungZulaessig 2026 geltend .zurWeitergabe beispielPersonCentUeber false = some .ja ∧
    uebertragungZulaessig 2026 geltend .sonstige beispielPerson true = some .nein := by decide

/-! ## Sätze -/

/-- Ein Cent über der Einkommensgrenze: § 5a erlaubt beim Eigentum noch eine Förderung mit 25 % Kürzung, die Vermietung nach § 20 Abs 3 Z 1
    ist ohne Ausnahme ausgeschlossen. -/
theorem miete_ohne_toleranz :
    ausgang geltend beispielPersonCentUeber = .gefoerdert 25 ∧
    vermietungZulaessig 2026 geltend beispielPersonCentUeber beispielKeine = some .nein := by decide

/-- § 20 Abs 4 und 5: Fehlt der Bedarf, die Nutzungsabsicht oder die Verpflichtung zur Aufgabe der alten Wohnung, ist die Vermietung mit
    keiner Ausnahme zulässig. -/
theorem ausnahme_nie_bedarf (j : Nat) (hj : 2018 ≤ j) (g : Grenzen) (p : Person) (a : Ausnahmen)
    (h : p.bedarf = .nein ∨ p.hauptwohnsitzAbsicht = .nein ∨ p.altwohnungAufgabe = false) :
    vermietungZulaessig j g p a = some .nein := by
  have hg : vorGeltungsbeginn j = false := by simp [vorGeltungsbeginn]; omega
  have hb : ∀ e f, beguenstigt g e f p = .nein := by
    intro e f
    unfold beguenstigt persoenlicheWertung
    rcases h with h | h | h <;> rw [h]
    · cases p.volljaehrigOderAusnahme <;> cases p.hauptwohnsitzAbsicht <;>
        cases (p.altwohnungAufgabe && (f || p.staatsbuergerOderGleichgestellt)
          && (e || decide (p.einkommenCent ≤ hoechstEinkommenCent g p.haushalt))) <;> rfl
    · cases p.volljaehrigOderAusnahme <;> cases p.bedarf <;>
        cases (p.altwohnungAufgabe && (f || p.staatsbuergerOderGleichgestellt)
          && (e || decide (p.einkommenCent ≤ hoechstEinkommenCent g p.haushalt))) <;> rfl
    · cases p.volljaehrigOderAusnahme <;> cases p.bedarf <;> cases p.hauptwohnsitzAbsicht <;> rfl
  unfold vermietungZulaessig
  simp only [hg, Bool.false_eq_true, ite_false, hb false false, hb true true, hb true false]
  cases abs4 a <;> cases a.ersatzwohnung <;> rfl

example : vermietungZulaessig 2026 geltend { beispielPerson with bedarf := .nein } beispielLeerstand = some .nein :=
  ausnahme_nie_bedarf 2026 (by decide) _ _ _ (Or.inl rfl)

end AustrianLawLean.KtnWBFG.Vergabe
