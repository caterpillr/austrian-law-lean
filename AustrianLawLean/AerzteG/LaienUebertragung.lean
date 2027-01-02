import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Übertragung ärztlicher Tätigkeiten an Angehörige und Betreuungskräfte (§§ 50a, 50b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 50a (`NOR40185104`), § 50b (`NOR40254183`).

Zitate:
* **§ 50a Abs 2 ÄrzteG:** „Eine berufsmäßige Ausübung der nach Abs. 1 übertragenen ärztlichen Tätigkeiten, auch im
  Rahmen nicht medizinischer Betreuung, ist untersagt.“
* **§ 50b Abs 5 ÄrzteG** (Auszug): „Die Übertragung gemäß Abs. 1 oder 3 hat befristet, höchstens aber für die Dauer des
  Betreuungsverhältnisses, schriftlich zu erfolgen. In begründeten Ausnahmefällen kann die Übertragung auch mündlich
  erfolgen, sofern die Eindeutigkeit und Zweifelsfreiheit sichergestellt sind. Die mündliche Übertragung ist längstens
  innerhalb von 24 Stunden schriftlich zu dokumentieren.“

## Rechtsprechung

* **OGH RS0130338** (9Ob48/15x): »Die im ÄrzteG 1998 geregelte Übertragung einzelner ärztlicher Tätigkeiten im Einzelfall an
  Laien (§ 50a) lässt familien- und pflegschaftsrechtlich gebotene Maßnahmen ausdrücklich unberührt.«
* VwGH zu § 50a nichts verzeichnet („ÄrzteG 1998 §50a“, Rechtssätze).

## Annahmen

* „Vergewissern“ und „Fähigkeiten“ sind Eingaben.
* Bei Personen nach § 50a zählt der Aufenthalt in einer Einrichtung; die Einrichtungen des § 3a Abs 3 GuKG sind
  ausgenommen, dort gelten die Abs 5 bis 7 des § 50b (Abs 3 des § 50a).

## Nicht modelliert

Familien- und pflegschaftsrechtliche Maßnahmen und § 3a GuKG.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p50a/abs1/s1/satz4: Vorbehalt familien- und pflegschaftsrechtlicher Maßnahmen und § 49 Abs 3`
* `@nicht-modelliert 10011138/p50b/abs1/s1/satz4: Vorbehalt familien- und pflegschaftsrechtlicher Maßnahmen und § 49 Abs 3`
-/

-- Modultabelle: §§ 50a, 50b ÄrzteG (Übertragung an Angehörige, Personenbetreuer, persönliche Assistenz) | `aerzteg_laie_nur_mit_unterweisung_und_hinweis`, `aerzteg_betreuer_hoechstens_drei_personen`, `aerzteg_keine_berufsmaessige_ausuebung`

namespace AustrianLawLean.AerzteG.LaienUebertragung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wem die Tätigkeit übertragen werden soll (§ 50a Abs 1). -/
inductive Naheperson where
  /-- Angehörige. -/
  | angehoerige
  /-- Person, in deren Obhut die Patientin steht. -/
  | obhut
  /-- Person mit örtlichem und persönlichem Naheverhältnis. -/
  | naheverhaeltnis
  /-- Sonst. -/
  | andere
  deriving DecidableEq, Repr

/-- Die drei Pflichten vor der Übertragung (Unterweisung, Vergewisserung, Hinweis auf die Ablehnung). -/
structure Vorbereitung where
  /-- Anleitung und Unterweisung im erforderlichen Ausmaß. -/
  unterwiesen : Bool
  /-- Vergewisserung über die Fähigkeiten. -/
  faehigkeitGeprueft : Bool
  /-- Gesonderter Hinweis, dass abgelehnt werden kann. -/
  ablehnungsHinweis : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p50a/abs1/s1/satz2, 10011138/p50a/abs1/s1/satz3, 10011138/p50b/abs4/z1-3, 10011138/p50b/abs4/satz1
    § 50a Abs 1 und § 50b Abs 4: Unterweisung, Vergewisserung und Hinweis auf die Ablehnung. -/
def vorbereitet (v : Vorbereitung) : Bool := v.unterwiesen && v.faehigkeitGeprueft && v.ablehnungsHinweis

/-- @key 10011138/p50a/abs1/satz1, 10011138/p50a/abs1/z1-3, 10011138/p50a/abs1/s1/satz1
    § 50a Abs 1: Übertragung an Angehörige und Nahepersonen nur, wenn die Patientin nicht in einer Einrichtung der
    Behandlung, Pflege oder Betreuung ist (ausgenommen jene nach § 3a Abs 3 GuKG) und vorbereitet wurde. Ob im
    Einzelfall übertragen wird, entscheidet die Ärztin. `false` heißt nur: nicht nach § 50a; daneben gibt es die
    Übertragung an Betreuungskräfte und Assistenz (§ 50b) und an Gesundheitsberufe (§ 49 Abs 3). -/
def anNahepersonErlaubt (wem : Naheperson) (inEinrichtung einrichtungNach3aAbs3 : Bool) (v : Vorbereitung) : Bool :=
  wem != .andere && (!inEinrichtung || einrichtungNach3aAbs3) && vorbereitet v

/-- @key 10011138/p50a/abs2
    § 50a Abs 2: Die berufsmäßige Ausübung der übertragenen Tätigkeiten ist untersagt. -/
def berufsmaessigUntersagt (uebertragenNach50a berufsmaessig : Bool) : Wertung :=
  if uebertragenNach50a && berufsmaessig then .ja else .offen

/-- @key 10011138/p50a/abs3
    § 50a Abs 3: Für Übertragungen nach Abs 1 in Einrichtungen nach § 3a Abs 3 GuKG gelten § 50b Abs 5 bis 7; sonst sagt
    die Stelle nichts. -/
def formNach50bAbs5bis7 (uebertragenNach50a inEinrichtungNach3aAbs3 : Bool) : Wertung :=
  if uebertragenNach50a && inEinrichtungNach3aAbs3 then .ja else .offen

/-- Die Tätigkeit nach § 50b Abs 2. -/
inductive Taetigkeit where
  /-- Z 1: Verabreichen von Arzneimitteln. -/
  | arzneimittel
  /-- Z 2: Bandagen und Verbände. -/
  | verband
  /-- Z 3: subkutane Insulin- und Antikoagulanz-Injektionen. -/
  | subkutan
  /-- Z 4: Kapillarblut für den Blutzucker. -/
  | blutzucker
  /-- Z 5: einfache Wärme- und Lichtanwendungen. -/
  | waermeLicht
  /-- Z 6: weitere; `vergleichbar`: vergleichbarer Schwierigkeitsgrad und Sorgfaltsanforderungen. -/
  | weitere (vergleichbar : Wertung)
  deriving DecidableEq, Repr

/-- @key 10011138/p50b/abs2/satz1, 10011138/p50b/abs2/z1-6
    § 50b Abs 2: Die übertragbaren Tätigkeiten. -/
def taetigkeitUebertragbar : Taetigkeit → Wertung
  | .arzneimittel | .verband | .subkutan | .blutzucker | .waermeLicht => .ja
  | .weitere v => v

/-- @key 10011138/p50b/abs1/satz1, 10011138/p50b/abs1/z1-2, 10011138/p50b/abs1/s1/satz1, 10011138/p50b/abs1/s1/satz2, 10011138/p50b/abs1/s1/satz3
    § 50b Abs 1: Personenbetreuung in Privathaushalten, dauernd oder zumindest mehrmals wöchentlich anwesend, höchstens
    drei Menschen in einem Haushalt; ausnahmsweise in höchstens zwei Haushalten durch dieselbe Ärztin. `.nein` bei mehr als
    drei Menschen oder mehr als zwei Haushalten; ob der Ausnahmefall begründet ist, ist Wertung. -/
def betreuungsLageTaugt (betreuungskraftOderGewerbe regelmaessigAnwesend : Bool) (menschen haushalte : Nat)
    (dieselbeAerztin : Bool) (ausnahmeBegruendet : Wertung) : Wertung :=
  if !(betreuungskraftOderGewerbe && regelmaessigAnwesend) || 3 < menschen || 2 < haushalte || menschen == 0
      || haushalte == 0 then .nein
  else if haushalte == 1 then .ja
  else if dieselbeAerztin then ausnahmeBegruendet else .nein

/-- @key 10011138/p50b/abs3/satz1, 10011138/p50b/abs3/satz2, 10011138/p50b/abs3/z1-2
    § 50b Abs 3: Persönliche Assistenz für Menschen mit Behinderung: nicht in institutioneller Betreuung und nur bei
    einem Betreuungsverhältnis zu einer Person. -/
def assistenzTaugt (unterstuetztBeeintraechtigte institutionell betreutMehrereAlsEine : Bool) : Bool :=
  unterstuetztBeeintraechtigte && !institutionell && !betreutMehrereAlsEine

/-- Wie die Übertragung erfolgt (§ 50b Abs 5). -/
inductive Form where
  /-- Schriftlich. -/
  | schriftlich
  /-- Mündlich; `ausnahme` begründet, `eindeutig` sichergestellt, `dokumentiertNachStunden`. -/
  | muendlich (ausnahme eindeutig : Bool) (dokumentiertNachStunden : Option Nat)
  deriving DecidableEq, Repr

/-- @key 10011138/p50b/abs5/satz1, 10011138/p50b/abs5/satz2, 10011138/p50b/abs5/satz3
    § 50b Abs 5: Befristet und höchstens bis zum Ende des Betreuungsverhältnisses, schriftlich; mündlich nur im
    begründeten Ausnahmefall mit Eindeutigkeit und Dokumentation binnen 24 Stunden. -/
def formKorrekt (befristet nichtUeberBetreuungHinaus : Bool) : Form → Bool
  | .schriftlich => befristet && nichtUeberBetreuungHinaus
  | .muendlich a e d => befristet && nichtUeberBetreuungHinaus && a && e &&
      (match d with
        | some h => decide (h ≤ 24)
        | none => false)

/-- @key 10011138/p50b/abs5/satz4
    § 50b Abs 5: Der Widerruf ist geboten, wenn Qualitätssicherung oder Zustandsänderung es erfordern. -/
def widerrufGeboten (qualitaetssicherungErfordert zustandGeaendertErfordert : Bool) : Wertung :=
  if qualitaetssicherungErfordert || zustandGeaendertErfordert then .ja else .nein

/-- Nach welcher Bestimmung übertragen wurde. -/
inductive Grundlage where
  /-- § 50b Abs 1: Personenbetreuung. -/
  | personenbetreuung
  /-- § 50b Abs 3: persönliche Assistenz. -/
  | assistenz
  /-- § 50a Abs 1: Angehörige und Nahepersonen; `einrichtungNach3aAbs3`: in einer Einrichtung nach § 3a Abs 3 GuKG. -/
  | naheperson (einrichtungNach3aAbs3 : Bool)
  deriving DecidableEq, Repr

/-- @key 10011138/p50b/abs6
    § 50b Abs 6, § 50a Abs 3: Müssen die Beauftragten der Ärztin unverzüglich alles mitteilen, was für die Anordnung
    wichtig sein kann, etwa einen geänderten Zustand oder eine Unterbrechung der Betreuung? Für Nahepersonen außerhalb
    der Einrichtungen nach § 3a Abs 3 GuKG sagt das Gesetz das nicht. -/
def informationspflichtDerBeauftragten (g : Grundlage) : Wertung :=
  match g with
  | .personenbetreuung | .assistenz => .ja
  | .naheperson e => if e then .ja else .offen

/-- @key 10011138/p50b/abs7
    § 50b Abs 7, § 50a Abs 3: Müssen sie die Durchführung dokumentieren und den Gesundheitsberufen zugänglich machen?
    Abs 7 nennt nur Personen nach Abs 1, nicht die persönliche Assistenz. -/
def dokumentationDerBeauftragten (g : Grundlage) : Wertung :=
  match g with
  | .personenbetreuung => .ja
  | .assistenz => .offen
  | .naheperson e => if e then .ja else .offen

/-- @key 10011138/p50b/abs5/satz5
    § 50b Abs 5: Übertragung und Widerruf sind nach § 51 zu dokumentieren. -/
def aerztlichZuDokumentieren (uebertragungOderWiderruf : Bool) : Wertung :=
  if uebertragungOderWiderruf then .ja else .offen

/-! ## Befunde -/

/-- Angehörige dürfen nur nach Unterweisung, Vergewisserung und Hinweis auf die Ablehnung handeln, und nicht in
    Einrichtungen (außer jenen nach § 3a Abs 3 GuKG). -/
theorem aerzteg_laie_nur_mit_unterweisung_und_hinweis :
    anNahepersonErlaubt .angehoerige false false ⟨true, true, true⟩ = true ∧
    anNahepersonErlaubt .obhut false false ⟨true, true, false⟩ = false ∧
    anNahepersonErlaubt .naheverhaeltnis false false ⟨true, false, true⟩ = false ∧
    anNahepersonErlaubt .angehoerige false false ⟨false, true, true⟩ = false ∧
    anNahepersonErlaubt .andere false false ⟨true, true, true⟩ = false ∧
    anNahepersonErlaubt .angehoerige true false ⟨true, true, true⟩ = false ∧
    anNahepersonErlaubt .angehoerige true true ⟨true, true, true⟩ = true := by
  decide

/-- Personenbetreuung: höchstens drei Menschen, ausnahmsweise in zwei Haushalten durch dieselbe Ärztin. -/
theorem aerzteg_betreuer_hoechstens_drei_personen :
    betreuungsLageTaugt true true 3 1 false .nein = .ja ∧ betreuungsLageTaugt true true 4 1 false .nein = .nein ∧
    betreuungsLageTaugt true true 2 2 true .ja = .ja ∧ betreuungsLageTaugt true true 2 2 true .offen = .offen ∧
    betreuungsLageTaugt true true 2 2 false .ja = .nein ∧ betreuungsLageTaugt true true 2 3 true .ja = .nein ∧
    betreuungsLageTaugt true false 1 1 true .ja = .nein ∧ betreuungsLageTaugt false true 1 1 true .ja = .nein ∧
    betreuungsLageTaugt true true 0 1 true .ja = .nein ∧ betreuungsLageTaugt true true 1 0 true .ja = .nein := by
  decide

/-- Wer nach § 50a übertragen bekommen hat, darf das nicht berufsmäßig tun. -/
theorem aerzteg_keine_berufsmaessige_ausuebung :
    berufsmaessigUntersagt true true = .ja ∧ berufsmaessigUntersagt true false = .offen ∧
    berufsmaessigUntersagt false true = .offen := by
  decide

example :
    vorbereitet ⟨true, true, true⟩ = true ∧ formNach50bAbs5bis7 true true = .ja ∧ formNach50bAbs5bis7 true false = .offen ∧
    formNach50bAbs5bis7 false true = .offen ∧
    taetigkeitUebertragbar .arzneimittel = .ja ∧ taetigkeitUebertragbar .verband = .ja ∧
    taetigkeitUebertragbar .subkutan = .ja ∧ taetigkeitUebertragbar .blutzucker = .ja ∧
    taetigkeitUebertragbar .waermeLicht = .ja ∧ taetigkeitUebertragbar (.weitere .nein) = .nein ∧
    taetigkeitUebertragbar (.weitere .offen) = .offen ∧
    assistenzTaugt true false false = true ∧ assistenzTaugt true true false = false ∧
    assistenzTaugt true false true = false ∧ assistenzTaugt false false false = false ∧
    formKorrekt true true .schriftlich = true ∧ formKorrekt false true .schriftlich = false ∧
    formKorrekt true false .schriftlich = false ∧ formKorrekt true true (.muendlich true true (some 24)) = true ∧
    formKorrekt true true (.muendlich true true (some 25)) = false ∧
    formKorrekt true true (.muendlich true true none) = false ∧
    formKorrekt true true (.muendlich false true (some 1)) = false ∧
    formKorrekt true true (.muendlich true false (some 1)) = false ∧
    widerrufGeboten true false = .ja ∧ widerrufGeboten false true = .ja ∧ widerrufGeboten false false = .nein ∧
    dokumentationDerBeauftragten .personenbetreuung = .ja ∧ dokumentationDerBeauftragten .assistenz = .offen ∧
    dokumentationDerBeauftragten (.naheperson true) = .ja ∧ dokumentationDerBeauftragten (.naheperson false) = .offen ∧
    informationspflichtDerBeauftragten .personenbetreuung = .ja ∧ informationspflichtDerBeauftragten .assistenz = .ja ∧
    informationspflichtDerBeauftragten (.naheperson true) = .ja ∧
    informationspflichtDerBeauftragten (.naheperson false) = .offen ∧
    aerztlichZuDokumentieren true = .ja ∧ aerztlichZuDokumentieren false = .offen := by
  decide

end AustrianLawLean.AerzteG.LaienUebertragung
