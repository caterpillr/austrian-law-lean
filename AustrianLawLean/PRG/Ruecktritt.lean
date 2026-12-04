/-!
# Rücktritt vom Pauschalreisevertrag vor Reisebeginn (§ 10 PRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. PRG § 10 (`NOR40192815`), § 2 Abs 12
(`NOR40192807`).

Zitate:
* **§ 10 Abs 1 PRG:** „Der Reisende kann vor Beginn der Pauschalreise jederzeit ohne Angabe von Gründen vom
  Pauschalreisevertrag zurücktreten. Tritt der Reisende nach diesem Absatz vom Pauschalreisevertrag
  zurück, so kann der Reiseveranstalter die Zahlung einer angemessenen und vertretbaren Entschädigung
  verlangen. Im Pauschalreisevertrag können angemessene Entschädigungspauschalen festgelegt werden, die
  sich nach dem zeitlichen Abstand zwischen dem Rücktritt und dem vorgesehenen Beginn der Pauschalreise
  sowie nach den erwarteten ersparten Aufwendungen und Einnahmen aus anderweitigen Verwendungen der
  Reiseleistungen bemessen. Wenn vertraglich kein Entschädigungspauschale festgelegt wurde, hat die
  Entschädigung dem Preis der Pauschalreise abzüglich der ersparten Aufwendungen und Einnahmen aus
  anderweitigen Verwendungen der Reiseleistungen zu entsprechen.“
* **§ 10 Abs 2 PRG:** „Unbeschadet des Rücktrittsrechts nach Abs. 1 kann der Reisende vor Beginn der
  Pauschalreise ohne Zahlung einer Entschädigung vom Pauschalreisevertrag zurücktreten, wenn am
  Bestimmungsort oder in dessen unmittelbarer Nähe unvermeidbare und außergewöhnliche Umstände auftreten,
  die die Durchführung der Pauschalreise oder die Beförderung von Personen an den Bestimmungsort
  erheblich beeinträchtigen. Tritt der Reisende nach diesem Absatz vom Pauschalreisevertrag zurück, so hat
  er Anspruch auf volle Erstattung aller für die Pauschalreise getätigten Zahlungen, nicht aber auf eine
  zusätzliche Entschädigung.“
* **§ 10 Abs 3 PRG:** „Der Reiseveranstalter kann vor Beginn der Pauschalreise gegen volle Erstattung aller
  für die Pauschalreise getätigten Zahlungen, aber ohne Zahlung einer zusätzlichen Entschädigung vom
  Pauschalreisevertrag zurücktreten, 1. wenn sich für die Pauschalreise weniger Personen als die im
  Vertrag angegebene Mindestteilnehmerzahl angemeldet haben und die Rücktrittserklärung des
  Reiseveranstalters dem Reisenden innerhalb der im Vertrag festgelegten Frist zugeht, spätestens jedoch
  a) 20 Tage vor Beginn der Pauschalreise bei Reisen von mehr als sechs Tagen, b) sieben Tage vor Beginn
  der Pauschalreise bei Reisen zwischen zwei und sechs Tagen, c) 48 Stunden vor Beginn der Pauschalreise
  bei Reisen, die weniger als zwei Tage dauern, oder 2. wenn der Reiseveranstalter aufgrund
  unvermeidbarer und außergewöhnlicher Umstände an der Erfüllung des Vertrags gehindert ist und seine
  Rücktrittserklärung dem Reisenden unverzüglich, spätestens jedoch vor Beginn der Pauschalreise
  zugeht.“
* **§ 10 Abs 4 PRG:** „Der Reiseveranstalter hat bei einem Rücktritt nach den vorstehenden Absätzen dem
  Reisenden alle von diesem oder in dessen Namen für die Pauschalreise geleisteten Beträge – im Fall des
  Rücktritts nach Abs. 1 abzüglich der Entschädigung nach dieser Bestimmung – unverzüglich, spätestens
  jedoch binnen 14 Tagen ab Zugang der Rücktrittserklärung, zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "PRG §10" --gericht Justiz` (6 Treffer):
* **RS0135290** (OGH 4 Ob 189/24h, zu § 10 Abs 2): „Ob und ab welchem Zeitpunkt die Umstände am
  Reiseort ein Rücktrittsrecht der Reisenden nach § 10 Abs 2 PRG rechtfertigen, ist eine klassische
  Einzelfallbeurteilung. […] Je längerfristig mit Folgen der besonderen Ereignisse offenkundig zu
  rechnen ist, desto früher ist auch ein Rücktritt möglich.“ Darum sind die Umstände und die erhebliche
  Beeinträchtigung als Parameter eingebaut (`umstaende`, `erheblichBeeintraechtigt`).
* **RS0135289** (OGH 4 Ob 189/24h): Der Verbraucher kann nach § 10 Abs 2 PRG zurücktreten, wenn ein
  „normal informierter, angemessen aufmerksamer und verständiger Durchschnittsreisender“ im Zeitpunkt
  der Rücktrittserklärung vernünftigerweise annehmen könne, dass diese Umstände die Durchführung seiner
  Pauschalreise oder die Beförderung von Personen an den Bestimmungsort wahrscheinlich erheblich
  beeinträchtigen würden. Dieser Maßstab ist Teil des Parameters `erheblichBeeintraechtigt`; das Modell
  prüft ihn nicht.

## Befunde

* **Wer kostenlos zurücktritt, bekommt alles zurück** (`rueckerstattung_abs2_voll`); wer nach Abs 1
  zurücktritt, bekommt nie mehr zurück, als er gezahlt hat (`rueckerstattung_abs1_hoechstens_gezahlt`).
* **Ohne Pauschale: Preis minus Ersparnis** (`entschaedigung_ohne_pauschale`): Die Entschädigung ist nie
  höher als der Preis (`entschaedigung_hoechstens_preis`).
* **Staffel der Mindestteilnehmerzahl** (`mindestfrist_abs3`): 20 Tage bei mehr als sechs Tagen
  Reisedauer, 7 Tage bei zwei bis sechs Tagen, 48 Stunden bei kürzeren Reisen.
* **Rückerstattung binnen 14 Tagen** (`erstattungsfrist`).

**Annahmen:** (1) Beträge in Cent. (2) Ob eine vereinbarte Pauschale „angemessen“ ist (Abs 1
Satz 3), sagt der Aufrufer (`pauschaleAngemessen`); ist sie es nicht, liefert `entschaedigung` `none`,
weil dann die Entschädigung „angemessen und vertretbar“ (Satz 2) vom Gericht zu bestimmen wäre. (3) Zeiten
in Stunden vor Reisebeginn; „weniger als zwei Tage“ heißt Dauer unter zwei Tagen (`dauerTage < 2`).
(4) Die Frist von 14 Tagen für die Rückerstattung zählt ab Zugang ohne Tag des Zugangs (wie § 902 ABGB,
als Rechenregel).

## Nicht modelliert

* Das Verhältnis zur Zahlung von Anzahlungen und zur Insolvenzabsicherung, Rücktritt des
  Reisenden nach § 9 Abs 2 PRG (erhebliche Änderung oder Preiserhöhung über 8 vH).
* Die angemessene und vertretbare Entschädigung im Einzelnen und die Begründung auf Verlangen
  (Abs 1 letzter Satz).
* Abs 3 Z 2 im Einzelnen: ob der Reiseveranstalter „gehindert“ ist, und was „unverzüglich“ ist (Parameter
  `unverzueglich`).
* Kündigungsrecht nach Reisebeginn (§§ 11 Abs 6, 12 PRG, siehe `Gewaehrleistung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PRG.Ruecktritt

/-- Art des Rücktritts vor Reisebeginn. -/
inductive Art where
  /-- Abs 1: Rücktritt des Reisenden ohne Grund; angemessene Entschädigung. -/
  | reisenderOhneGrund
  /-- Abs 2: Rücktritt des Reisenden wegen unvermeidbarer und außergewöhnlicher Umstände am Zielort:
      keine Entschädigung. -/
  | reisenderWegenUmstaenden
  /-- Abs 3: Rücktritt des Reiseveranstalters: volle Erstattung, keine Entschädigung. -/
  | veranstalter
  deriving DecidableEq, Repr

/-- Die Umstände am Bestimmungsort nach Abs 2 (Parameter, Einzelfallbeurteilung nach
    OGH RS0135290 und RS0135289). -/
structure Umstaende where
  /-- Unvermeidbare und außergewöhnliche Umstände im Sinn des § 2 Abs 12 PRG am Bestimmungsort oder
      in dessen unmittelbarer Nähe (Wertung). -/
  unvermeidbarAussergewoehnlich : Bool
  /-- Sie beeinträchtigen die Durchführung der Reise oder die Beförderung von Personen an den
      Bestimmungsort erheblich (Wertung nach dem Maßstab des Durchschnittsreisenden zur Zeit der
      Rücktrittserklärung). -/
  erheblichBeeintraechtigt : Bool
  deriving DecidableEq, Repr

/-- Abs 2: Der Reisende darf ohne Entschädigung zurücktreten. -/
def abs2Erfuellt (u : Umstaende) : Bool := u.unvermeidbarAussergewoehnlich && u.erheblichBeeintraechtigt

/-- Abs 1 Satz 3 und 4: Entschädigung in Cent. Mit Pauschale und angemessener Pauschale: die Pauschale;
    ohne Pauschale: Preis abzüglich der ersparten Aufwendungen und Einnahmen aus anderweitiger
    Verwendung (nicht unter null). Eine unangemessene Pauschale: `none` (Entschädigung nach Satz 2
    vom Gericht zu bestimmen, nicht modelliert). -/
def entschaedigung (preis : Nat) (pauschale : Option Nat) (pauschaleAngemessen : Bool)
    (ersparteAufwendungen anderweitigeEinnahmen : Nat) : Option Nat :=
  match pauschale with
  | some p => if pauschaleAngemessen then some p else none
  | none => some (preis - (ersparteAufwendungen + anderweitigeEinnahmen))

/-- Abs 4: Der Reiseveranstalter erstattet alle geleisteten Beträge, bei Rücktritt nach Abs 1 abzüglich
    der Entschädigung (Cent). Bei Abs 2 und 3 voll, ohne zusätzliche Entschädigung. -/
def rueckerstattung (art : Art) (gezahlt entsch : Nat) : Nat :=
  match art with
  | .reisenderOhneGrund => gezahlt - entsch
  | .reisenderWegenUmstaenden => gezahlt
  | .veranstalter => gezahlt

/-- Abs 4: Letzter Tag der Erstattung: 14 Tage nach dem Zugang der Rücktrittserklärung (Tageszahl). -/
def erstattungsfrist (zugang : Nat) : Nat := zugang + 14

/-- Abs 3 Z 1: Äußerste Frist der Rücktrittserklärung des Veranstalters bei Unterschreiten der
    Mindestteilnehmerzahl, in Stunden vor Reisebeginn: 20 Tage (480) bei Reisen von mehr als sechs
    Tagen, sieben Tage (168) bei Reisen von zwei bis sechs Tagen, 48 Stunden bei Reisen unter
    zwei Tagen. -/
def mindestfrist (dauerTage : Nat) : Nat :=
  if 6 < dauerTage then 480 else if 2 ≤ dauerTage then 168 else 48

/-- Abs 3 Z 1: Rücktritt des Veranstalters wegen Mindestteilnehmerzahl. Die Erklärung geht
    `stundenVorBeginn` Stunden vor Beginn zu; `vertragsfrist` ist die im Vertrag festgelegte Frist (in
    Stunden vor Beginn). Zulässig, wenn die Mindestteilnehmerzahl unterschritten ist und die Erklärung
    innerhalb der vertraglichen Frist und spätestens zur gesetzlichen Frist zugeht. -/
def veranstalterMindestteilnehmer (unterschritten : Bool) (dauerTage vertragsfrist stundenVorBeginn : Nat) :
    Bool :=
  unterschritten && decide (vertragsfrist ≤ stundenVorBeginn) &&
    decide (mindestfrist dauerTage ≤ stundenVorBeginn)

/-- Abs 3 Z 2: Rücktritt des Veranstalters, weil er durch unvermeidbare und außergewöhnliche Umstände an
    der Erfüllung gehindert ist, wenn die Erklärung unverzüglich (Wertung) und vor Beginn der
    Pauschalreise zugeht. -/
def veranstalterUmstaende (gehindert unverzueglich : Bool) (stundenVorBeginn : Nat) : Bool :=
  gehindert && unverzueglich && decide (0 < stundenVorBeginn)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiele zu Abs 1: Preis 2 000 Euro; Pauschale 600 Euro (angemessen): 600; unangemessene
    Pauschale: `none`; ohne Pauschale: Preis minus Ersparnis 300 und Einnahmen 100 = 1 600 Euro; die
    Rückerstattung bei gezahlten 2 000 Euro und Entschädigung 600 Euro: 1 400 Euro. -/
example :
    entschaedigung 200000 (some 60000) true 0 0 = some 60000 ∧
    entschaedigung 200000 (some 60000) false 0 0 = none ∧
    entschaedigung 200000 none true 30000 10000 = some 160000 ∧
    rueckerstattung .reisenderOhneGrund 200000 60000 = 140000 ∧
    rueckerstattung .reisenderWegenUmstaenden 200000 60000 = 200000 ∧
    rueckerstattung .veranstalter 200000 0 = 200000 := by
  decide

/-- Beispiele zu Abs 2 und 3: Abs 2 nur mit beiden Wertungen; Mindestteilnehmerzahl bei einer Reise von
    8 Tagen: 21 Tage (504 Stunden) vorher zulässig, 19 Tage (456) nicht; bei 3 Tagen: 8 Tage (192)
    zulässig, 6 Tage (144) nicht; bei einem Tag: 50 Stunden zulässig, 40 nicht; die vertragliche Frist
    von 30 Tagen (720 Stunden) verlangt mehr als das Gesetz. -/
example :
    abs2Erfuellt ⟨true, true⟩ = true ∧ abs2Erfuellt ⟨true, false⟩ = false ∧
    abs2Erfuellt ⟨false, true⟩ = false ∧
    veranstalterMindestteilnehmer true 8 0 504 = true ∧
    veranstalterMindestteilnehmer true 8 0 456 = false ∧
    veranstalterMindestteilnehmer true 3 0 192 = true ∧
    veranstalterMindestteilnehmer true 3 0 144 = false ∧
    veranstalterMindestteilnehmer true 1 0 50 = true ∧
    veranstalterMindestteilnehmer true 1 0 40 = false ∧
    veranstalterMindestteilnehmer true 8 720 504 = false ∧
    veranstalterMindestteilnehmer false 8 0 504 = false ∧
    veranstalterUmstaende true true 5 = true ∧ veranstalterUmstaende true false 5 = false ∧
    veranstalterUmstaende true true 0 = false := by
  decide

/-- Befund (§ 10 Abs 2 und 3): Bei Rücktritt wegen Umständen oder durch den Veranstalter werden die
    geleisteten Zahlungen voll erstattet, unabhängig von einer Entschädigung. -/
theorem rueckerstattung_abs2_voll (art : Art) (h : art ≠ .reisenderOhneGrund) (gezahlt e : Nat) :
    rueckerstattung art gezahlt e = gezahlt := by
  cases art <;> simp_all [rueckerstattung]

/-- Befund (§ 10 Abs 4): Bei Rücktritt nach Abs 1 wird nie mehr erstattet, als gezahlt wurde. -/
theorem rueckerstattung_abs1_hoechstens_gezahlt (art : Art) (gezahlt e : Nat) :
    rueckerstattung art gezahlt e ≤ gezahlt := by
  cases art <;> simp [rueckerstattung]

/-- Befund (§ 10 Abs 1 Satz 4): Ohne Pauschale beträgt die Entschädigung Preis abzüglich ersparter
    Aufwendungen und Einnahmen; sie übersteigt nie den Preis, und je größer die Ersparnis, desto kleiner
    die Entschädigung. -/
theorem entschaedigung_ohne_pauschale (preis a1 a2 e : Nat) (h : a1 ≤ a2) :
    ∃ x y, entschaedigung preis none true a1 e = some x ∧ entschaedigung preis none true a2 e = some y ∧
      y ≤ x ∧ x ≤ preis := by
  refine ⟨preis - (a1 + e), preis - (a2 + e), rfl, rfl, ?_, Nat.sub_le _ _⟩
  omega

/-- Befund: Jede ausgewiesene Entschädigung ohne Pauschale ist höchstens der Preis. -/
theorem entschaedigung_hoechstens_preis (preis ersparnis einnahmen x : Nat)
    (h : entschaedigung preis none true ersparnis einnahmen = some x) : x ≤ preis := by
  simp only [entschaedigung, Option.some.injEq] at h
  omega

/-- Befund (§ 10 Abs 3 Z 1): Die gesetzliche Mindestfrist wird mit kürzerer Reisedauer nie länger
    (480, 168, 48 Stunden). -/
theorem mindestfrist_abs3 :
    mindestfrist 7 = 480 ∧ mindestfrist 6 = 168 ∧ mindestfrist 2 = 168 ∧ mindestfrist 1 = 48 ∧
    (∀ a b, a ≤ b → mindestfrist a ≤ mindestfrist b) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro a b h
  unfold mindestfrist
  repeat' split
  all_goals omega

end AustrianLawLean.PRG.Ruecktritt
