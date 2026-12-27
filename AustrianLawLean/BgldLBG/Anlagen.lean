import AustrianLawLean.BgldLBG.Grab

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019: Friedhöfe, Krematorien und Aufbahrungshallen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, Gesetzesnummer 20001189, Fassung vom 27. Dezember
2026, CC BY 4.0. §§ 30, 31, 33, 34 (`LBG40020413`, `LBG40020414`, `LBG40020416`, `LBG40020417`), in Kraft seit 1. Jänner 2019.

**§ 31 Abs 2 Satz 3:** „Die Freigabe eines Grundstückes zu anderweitiger Verwendung darf hierbei frühestens 30 Jahre nach der
letzten Bestattung erfolgen.“

**§ 33 Abs 3 Z 5:** „die einzuhaltende Mindestüberdeckung von 80 cm ab Erdniveau inklusive einer einzuhaltenden
Abstandsdeckung von mindestens 20 cm zwischen Särgen;“

## Mutmaßlicher Verweisfehler

§ 33 Abs 3 Z 2 verlangt „die Arten der Grabstellen gemäß § 30 Abs. 3“. Die Arten der Grabstellen nennt § 30 Abs 4
(Erdgräber, Grüfte, Urnenbestattungsanlagen; „Darüber hinausgehende Arten von Grabstellen sind in der Friedhofsordnung (§ 33)
zu regeln.“); § 30 Abs 3 handelt von der Pflicht der Gemeinde, einen Friedhof zu errichten. § 23 Abs 1 verweist für die
Urnenbestattungsanlagen richtig auf § 30 Abs 4 Z 3. Das Modell folgt dem Inhalt (Abs 4).

## Geltungsbeginn

Alle Bestimmungen gelten seit 1. Jänner 2019. Jede Funktion sagt für Tage davor nichts (`none`).

## Rechnung (Lesarten)

* **§ 31 Abs 2 Satz 3:** Die 30-jährige Sperre der Freigabe steht in `BgldLBG.Grab.freigabeFristGewahrt` und wird hier nicht
  wiederholt.

## Rechtsprechung

LVwG Burgenland 2. 7. 2026, E 202/15/2026.001/008 (ECLI:AT:LVWGBU:2026:E.202.15.2026.001.008), zu § 33 Abs 5 Z 4: »Daraus ergibt sich, dass Normadressat derjenige ist, der die gewerblichen Arbeiten durchführt.« Wer eine Firma nur beauftragt, erfüllt den Tatbestand nicht (`auftraggeber_nicht_erfasst`). Eine Entscheidung eines Verwaltungsgerichts, keine Höchstgerichts-Rechtsprechung.

Abfragen am 27. Dezember 2026: Suchworte ‚Leichenbestattungsgesetz‘ und ‚Bestattungswesengesetz Burgenland‘ bei Vwgh, Justiz und
Vfgh (Rechtssätze; die Treffer des Vfgh betreffen die Steiermark, Wien und das B-VG) und beim Lvwg (Entscheidungstexte: zwei zu
Tirol, eine zu § 33 Bgld. LBwG, siehe oben); nach Norm bei Vwgh und Lvwg zu §§ 10, 15 und 31 Oö. und §§ 11 und
19 Bgld. (ein Treffer, zu § 31 Oö., siehe `OoeLBG.Anlagen`).

## Nicht modelliert

* § 31 Abs 1 (sanitätspolizeiliche Erfordernisse im Widmungsverfahren), Abs 4 und 5 (Verfahren der Enteignung), § 32.
* § 33 Abs 3 Z 1, 3, 4, 7 und 8, Abs 4 (Kundmachung), § 34 Abs 3 Satz 1 (Größe) und Abs 5.
* Was ‚unbedingt erforderlich‘ und ‚in ausreichendem Maße‘ heißt: Eingaben.
-/

-- Modultabelle: §§ 30, 31, 33, 34 Bgld. LBwG 2019, LVwG Burgenland | `ruhefrist_nie_unter_zehn`, `familiengrab_offen_fuer_alle`, `auftraggeber_nicht_erfasst`

namespace AustrianLawLean.BgldLBG.Anlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldLBG.Grab (abInKraft inKraft)

/-- Wer eine Anlage errichten und erhalten kann (§ 30 Abs 2). -/
inductive Traeger where
  | gemeinde
  | kirche
  /-- Statutengemäß hierzu berufene juristische Person. -/
  | juristischePerson
  | sonst
  deriving DecidableEq, Repr

/-- § 30 Abs 2. -/
def traegerZulaessig (stichtag : Datum) (t : Traeger) : Option Bool :=
  abInKraft stichtag <|
    match t with
    | .sonst => false
    | _ => true

/-- § 30 Abs 3: Muss die Gemeinde einen Friedhof errichten und erhalten? `anderswoAusreichend`: ein Friedhof für das
Gemeindegebiet steht in ausreichendem Maß durch Kirche, juristische Person oder Nachbargemeinde zur Verfügung. -/
def gemeindeFriedhofPflicht (stichtag : Datum) (anderswoAusreichend : Bool) : Option Bool :=
  abInKraft stichtag (!anderswoAusreichend)

/-- § 31 Abs 2 Satz 1: Nach der Schließung ist die Bestattung untersagt. -/
def bestattungNachSchliessung (stichtag : Datum) (geschlossen : Bool) : Option Bool :=
  abInKraft stichtag (!geschlossen)

/-- § 31 Abs 3 und § 32 Abs 2: Enteignung nur auf Antrag des Betreibers und wenn unbedingt erforderlich. -/
def enteignungMoeglich (stichtag : Datum) (antragDesBetreibers unbedingtErforderlich : Bool) : Option Bool :=
  abInKraft stichtag (antragDesBetreibers && unbedingtErforderlich)

/-- Wer die Friedhofsordnung erlässt (§ 33 Abs 1 und 2). -/
inductive Erlass where
  | friedhofsverwaltung
  /-- Auf Grund eines Beschlusses des Gemeinderates. -/
  | gemeinderat
  deriving DecidableEq, Repr

def friedhofsordnungVon (stichtag : Datum) (t : Traeger) : Option (Option Erlass) :=
  abInKraft stichtag <|
    match t with
    | .gemeinde => some .gemeinderat
    | .kirche | .juristischePerson => some .friedhofsverwaltung
    | .sonst => none

/-- § 33 Abs 3 Z 5: Mindestüberdeckung 80 cm und mindestens 20 cm zwischen Särgen (in Zentimetern). -/
def ueberdeckungGenuegt (stichtag : Datum) (cmUnterErdniveau cmZwischenSaergen : Nat) : Option Bool :=
  abInKraft stichtag (decide (80 ≤ cmUnterErdniveau) && decide (20 ≤ cmZwischenSaergen))

/-- § 33 Abs 3 Z 6: Ist eine Ruhefrist in der Friedhofsordnung nicht unter der Mindestruhefrist von zehn Jahren? -/
def ruhefristZulaessig (stichtag : Datum) (jahre : Nat) : Option Bool :=
  abInKraft stichtag (decide (10 ≤ jahre))

/-- Die ausdrücklich verbotenen Handlungen am Friedhof (§ 33 Abs 5). -/
inductive Handlung where
  | abraumAusserhalbDerPlaetze
  | ungebuehrlicherLaerm
  | drucksorten
  | trauerdrucksortenSterbefall
  | gewerblicheArbeitAngemeldet
  | gewerblicheArbeitOhneAnmeldung
  | pietaetlos
  | sonstiges
  deriving DecidableEq, Repr

/-- § 33 Abs 5: `true` verboten; `none`: das Gesetz nennt die Handlung nicht (die Friedhofsordnung kann mehr verbieten). -/
def verboten (stichtag : Datum) (h : Handlung) : Option (Option Bool) :=
  abInKraft stichtag <|
    match h with
    | .abraumAusserhalbDerPlaetze | .ungebuehrlicherLaerm | .drucksorten | .gewerblicheArbeitOhneAnmeldung | .pietaetlos =>
      some true
    | .trauerdrucksortenSterbefall | .gewerblicheArbeitAngemeldet => some false
    | .sonstiges => none

/-- § 33 Abs 5 Z 4 in der Auslegung des LVwG Burgenland (E 202/15/2026.001/008): Trifft das Verbot diese Person?
`fuehrtAus`: sie verrichtet die gewerbliche Arbeit an der Grabstelle selbst (nicht: sie hat sie nur beauftragt). -/
def grabarbeitVerbotTrifft (stichtag : Datum) (fuehrtAus angemeldet : Bool) : Option Bool :=
  abInKraft stichtag (fuehrtAus && !angemeldet)

/-- **Rechtsprechung (LVwG Burgenland):** Wer nur beauftragt, ist nicht erfasst, auch wenn nicht angemeldet wurde. -/
theorem auftraggeber_nicht_erfasst (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (angemeldet : Bool) :
    grabarbeitVerbotTrifft stichtag false angemeldet = some false := by
  simp [grabarbeitVerbotTrifft, abInKraft, h]

example : grabarbeitVerbotTrifft ⟨2025, 11, 21⟩ false false = some false := auftraggeber_nicht_erfasst _ (by decide) _

theorem grabarbeit_faelle :
    grabarbeitVerbotTrifft ⟨2026, 1, 1⟩ true false = some true ∧ grabarbeitVerbotTrifft ⟨2026, 1, 1⟩ true true = some false ∧
    grabarbeitVerbotTrifft ⟨2018, 12, 31⟩ true false = none := by decide

/-- § 33 Abs 6: Muss die Friedhofsordnung einer Kirche (oder juristischen Person) die Beerdigung Nichtangehöriger zulassen?
Bei Familiengrab oder wenn in der Ortsgemeinde weder ein Friedhof seiner Kirche noch eine Anlage der Gemeinde ist. -/
def fremdeZuzulassen (stichtag : Datum) (familiengrab eigenerFriedhofOderGemeindeanlage : Bool) : Option Bool :=
  abInKraft stichtag (familiengrab || !eigenerFriedhofOderGemeindeanlage)

/-- § 34 Abs 2: Wer eine Aufbahrungshalle errichten und erhalten muss. `gemeindeHalle`: die Gemeinde errichtet oder erhält
eine. -/
def halleVerpflichtet (stichtag : Datum) (t : Traeger) (gemeindeHalle : Bool) : Option (Option Bool) :=
  abInKraft stichtag <|
    match t with
    | .gemeinde => some true
    | .kirche | .juristischePerson => some (!gemeindeHalle)
    | .sonst => none

/-- § 34 Abs 3 Satz 2: Die Halle braucht einen Obduktionsraum, außer ein anderer gleichartiger ist benützbar. -/
def obduktionsraumNoetig (stichtag : Datum) (andererBenuetzbar : Bool) : Option Bool :=
  abInKraft stichtag (!andererBenuetzbar)

/-- § 34 Abs 4: Kühlplätze belegt: Überführung in die nächste Halle oder einen Kühlraum, Mehrkosten trägt die Gemeinde mit
den belegten Plätzen. -/
def mehrkostenTraegtGemeinde (stichtag : Datum) (kuehlplaetzeBelegt : Bool) : Option Bool :=
  abInKraft stichtag kuehlplaetzeBelegt

/-! ## Sätze -/

/-- § 33 Abs 3 Z 5 und 6 beiderseits der Grenze. -/
theorem ruhefrist_nie_unter_zehn (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (j : Nat) :
    ruhefristZulaessig stichtag j = some true ↔ 10 ≤ j := by
  simp [ruhefristZulaessig, abInKraft, h]

example : ruhefristZulaessig ⟨2026, 1, 1⟩ 10 = some true := (ruhefrist_nie_unter_zehn _ (by decide) _).2 (by decide)

theorem masse_faelle :
    ruhefristZulaessig ⟨2026, 1, 1⟩ 9 = some false ∧
    ueberdeckungGenuegt ⟨2026, 1, 1⟩ 80 20 = some true ∧ ueberdeckungGenuegt ⟨2026, 1, 1⟩ 79 20 = some false ∧
    ueberdeckungGenuegt ⟨2026, 1, 1⟩ 80 19 = some false := by decide

/-- § 33 Abs 6: In einem Familiengrab ist die Beerdigung Nichtangehöriger immer zuzulassen. -/
theorem familiengrab_offen_fuer_alle (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (e : Bool) :
    fremdeZuzulassen stichtag true e = some true := by
  simp [fremdeZuzulassen, abInKraft, h]

example : fremdeZuzulassen ⟨2026, 1, 1⟩ true true = some true := familiengrab_offen_fuer_alle _ (by decide) _

theorem anlagen_faelle_bgld :
    traegerZulaessig ⟨2026, 1, 1⟩ .juristischePerson = some true ∧ traegerZulaessig ⟨2026, 1, 1⟩ .sonst = some false ∧
    gemeindeFriedhofPflicht ⟨2026, 1, 1⟩ false = some true ∧ gemeindeFriedhofPflicht ⟨2026, 1, 1⟩ true = some false ∧
    bestattungNachSchliessung ⟨2026, 1, 1⟩ true = some false ∧ bestattungNachSchliessung ⟨2026, 1, 1⟩ false = some true ∧
    enteignungMoeglich ⟨2026, 1, 1⟩ true true = some true ∧ enteignungMoeglich ⟨2026, 1, 1⟩ false true = some false ∧
    enteignungMoeglich ⟨2026, 1, 1⟩ true false = some false ∧
    friedhofsordnungVon ⟨2026, 1, 1⟩ .gemeinde = some (some .gemeinderat) ∧
    friedhofsordnungVon ⟨2026, 1, 1⟩ .kirche = some (some .friedhofsverwaltung) ∧
    friedhofsordnungVon ⟨2026, 1, 1⟩ .sonst = some none ∧
    verboten ⟨2026, 1, 1⟩ .drucksorten = some (some true) ∧
    verboten ⟨2026, 1, 1⟩ .trauerdrucksortenSterbefall = some (some false) ∧
    verboten ⟨2026, 1, 1⟩ .gewerblicheArbeitOhneAnmeldung = some (some true) ∧
    verboten ⟨2026, 1, 1⟩ .gewerblicheArbeitAngemeldet = some (some false) ∧
    verboten ⟨2026, 1, 1⟩ .sonstiges = some none ∧
    fremdeZuzulassen ⟨2026, 1, 1⟩ false false = some true ∧ fremdeZuzulassen ⟨2026, 1, 1⟩ false true = some false ∧
    halleVerpflichtet ⟨2026, 1, 1⟩ .gemeinde true = some (some true) ∧
    halleVerpflichtet ⟨2026, 1, 1⟩ .kirche true = some (some false) ∧
    halleVerpflichtet ⟨2026, 1, 1⟩ .juristischePerson false = some (some true) ∧
    obduktionsraumNoetig ⟨2026, 1, 1⟩ false = some true ∧ obduktionsraumNoetig ⟨2026, 1, 1⟩ true = some false ∧
    mehrkostenTraegtGemeinde ⟨2026, 1, 1⟩ true = some true ∧ mehrkostenTraegtGemeinde ⟨2026, 1, 1⟩ false = some false := by
  decide

end AustrianLawLean.BgldLBG.Anlagen
