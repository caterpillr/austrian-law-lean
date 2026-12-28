import AustrianLawLean.BAO.Fristen
import AustrianLawLean.VbgBestG.Grab

/-!
# Vorarlberger Bestattungsgesetz: Friedhofsgebühren und Benützungsrecht an Grabstätten

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Leichen- und Bestattungswesen (Bestattungsgesetz), Vorarlberg, Gesetzesnummer 20000387, Fassung
vom 27. Dezember 2026, CC BY 4.0. § 38 (`LVB40005434`), § 39 (`LVB40005435`), § 40 (`LVB40005436`), § 41 (`LVB40005437`),
§ 42 (`LVB40005476`), § 46 (`LVB40005477`), § 47 (`LVB40005478`), § 48 (`LVB40005479`), § 49 (`LVB40005480`), § 50
(`LVB40005441`), § 51 (`LVB40005442`).

**§ 38 Abs 1:** „Einem Antrag ist stattzugeben, wenn die Grabstätte für eine Leiche in Anspruch genommen wird, für deren
Bestattung der Friedhof bestimmt ist.“ „Ein Rechtsanspruch auf Zuweisung einer bestimmten Grabstättenart besteht nicht.“

**§ 39 Abs 1:** „Das Benützungsrecht ist vom Bürgermeister auf Antrag des Benützungsberechtigten anderen Personen zuzuweisen,
wenn es weiterhin für eine Person in Anspruch genommen wird, für deren Bestattung der Friedhof nach der Friedhofsordnung
bestimmt ist.“

**§ 40 Abs 3:** „Falls der Benützungsberechtigte die Instandhaltungspflicht (§ 38 Abs. 2) vernachlässigt, kann ihm vom
Bürgermeister das Benützungsrecht entzogen werden. Der Entzug ist unter Festsetzung einer angemessenen Frist zur Vornahme der
Instandhaltung vorher anzudrohen.“

**§ 41:** „Ab dem Zeitpunkt der Stilllegung eines Friedhofes wird das Benützungsrecht auf das Recht und die Pflicht zur
Ausgestaltung und Instandhaltung der Grabstätte eingeschränkt.“

**§ 42 Abs 2:** „Das zu erwartende Aufkommen an Friedhofsgebühren darf das doppelte Jahreserfordernis nicht übersteigen.“ Abs
3: „Anstelle der nach den §§ 44 bis 48 vorgesehenen Friedhofsgebühren dürfen keine privatrechtlichen Entgelte eingehoben
werden.“

**§ 48:** „Die Aufbahrungsgebühr ist nach Kalendertagen zu berechnen. Die Tage, die eine Leiche aufgrund behördlicher
Anordnung über die übliche Zeit hinaus aufgebahrt bleiben muss, sind bei Berechnung der Aufbahrungsgebühr nicht zu
berücksichtigen.“

**§ 50 Abs 1:** „Die Friedhofs- und Feuerbestattungsgebühren sind vom Bürgermeister durch Bescheid vorzuschreiben und werden
einen Monat nach Zustellung des Bescheides fällig.“ Abs 4: „Ist ein Schuldner im Sinne des Abs. 2 nicht oder nicht mehr
vorhanden, so sind bis zur Einantwortung der Nachlass nach dem Bestatteten, danach die Erben Schuldner der Gebühren.“

**§ 50 Abs 3:** „Sind nach Abs. 2 mehrere Personen zur Entrichtung der Gebühr verpflichtet, so sind sie Gesamtschuldner.“
Abs 5: „Dem Schuldner steht ein Ersatzanspruch in der Höhe der geleisteten Friedhofsgebühren gegenüber den Personen zu, die
auf Grund gesetzlicher, vertraglicher oder sonstiger Verpflichtungen zur Übernahme der Bestattungskosten verpflichtet sind.“

Die §§ 38 bis 41 (Benützungsrecht) stehen im Abschnitt über **gemeindliche** Bestattungsanlagen. Für kirchliche und private
Friedhöfe sagen die Funktionen dazu nichts.

## Geltungsbeginn

Jede Funktion rechnet nur ab dem Inkrafttreten der heutigen Fassung und sagt für frühere Tage nichts (`none`): §§ 38 bis 41
und 50, 51 ab 31. Dezember 1969 (die Fälligkeit erst ab 1. Jänner 2010, weil erst seit dann die
Bundesabgabenordnung für Gemeindeabgaben gilt, § 323a Abs 1 Z 1 BAO), §§ 42 und 46 bis 49 ab 14. August 2009 (davor etwa § 42 in `LVB40024496`).

## Lesarten

* **Fälligkeit (§ 50 Abs 1):** Ein Monat nach Zustellung, gerechnet wie § 108 Abs 2 und 3 BAO, weil die Gebühren Abgaben
  sind (§ 42 Abs 1): am selben Tag des Folgemonats, auf Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember rückt
  das Ende weiter. Die Bundesabgabenordnung regelt die Frist, das Gesetz nennt sie nicht ausdrücklich.
* **§ 39 Abs 1:** Der Antrag muss von der berechtigten Person kommen. Sind mehrere berechtigt, braucht es nach dem VwGH die
  Anträge aller (unten). Die Voraussetzung (weiterhin für eine Person, die bestattet werden darf) ist notwendig und zusammen mit
  dem Antrag auch hinreichend („ist … zuzuweisen“).
* **§ 40 Abs 3:** „kann“ entzogen werden: liegen Vernachlässigung, Androhung und verstrichene Frist vor, ist das Ergebnis
  `offen` (Ermessen), sonst `nein`.
* **§ 47:** Die Ermächtigung nennt nur die nicht behördlich angeordnete Enterdigung; für die angeordnete bleibt es `offen`,
  weil § 43 die Gebührenarten nur beispielhaft aufzählt.
* **§ 42 Abs 2:** Für Feuerbestattungsgebühren gilt Abs 2 sinngemäß (§ 49), außer für Anlagen nach § 37a.

## Rechtsprechung

**VwGH 23. 2. 2023, Ro 2020/11/0019** (ECLI:AT:VWGH:2023:RO2020110019.J01): Für die Übertragung nach § 39 Abs 1 an einen
von mehreren Berechtigten bedarf es der Anträge aller; ohne Antrag der berechtigten Person keine Zuweisung. Daraus folgt die
Eingabe `alleBerechtigtenBeantragen`.

**VwGH 4. 2. 2009, 2006/15/0220** (ECLI:AT:VWGH:2009:2006150220.X03): Die Gebühr für die Aufbahrungshalle ist durch Bescheid
vorzuschreiben; »An Stelle der in diesem Gesetz geregelten Aufbahrungsgebühr dürfen keine privatrechtlichen Entgelte
eingehoben werden.« Entscheidung zur Umsatzsteuer, nicht zum Gebührenrecht.

Abgefragt am 27. 12. 2026 (Norm ‚LeichenbestattungsG Vlbg‘ bei Vwgh, Lvwg, Vfgh, Justiz): keine weiteren Rechtssätze zu
diesen Bestimmungen.

## Befunde

* Anstelle der Aufbahrungsgebühr darf kein privatrechtliches Entgelt verlangt werden (§ 42 Abs 3, `privatEntgelt_nie`); der
  VwGH hat das in einer Entscheidung zur Umsatzsteuer bestätigt, die noch zu § 42 in der Fassung ohne den heutigen Abs 2 erging.

## Nicht modelliert

* § 38 Abs 2 und 4 (Recht zur Ausgestaltung, gemeinsamer Bevollmächtigter), § 43 (beispielhafte Aufzählung), § 44 (Abstufung nach
  Grabarten ohne Zahl), § 45 (`VbgBestG/Grab.lean`), die Höhe der Gebühren (Verordnung der Gemeindevertretung),
  die Verjährung und Einhebung nach der BAO, § 51.
-/

-- Modultabelle: §§ 38 Abs 1, 39 Abs 1, 40 Abs 1 und 3, 41, 42, 46 bis 50 Vorarlberger Bestattungsgesetz (Gebühren, Benützungsrecht) | `vbg_uebertragung_faelle`, `faellig_faelle`, `privatEntgelt_nie`

namespace AustrianLawLean.VbgBestG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgBestG.Grab (ab inKraft)

/-- Inkrafttreten der heutigen Fassung der §§ 42 und 46 bis 49. -/
def inKraft2009 : Datum := ⟨2009, 8, 14⟩

/-! ## Benützungsrecht -/

/-- § 38 Abs 1 Satz 3 (gemeindliche Anlagen): Dem Antrag auf Zuweisung ist stattzugeben, wenn die Grabstätte für eine Leiche in Anspruch genommen
wird, für deren Bestattung der Friedhof bestimmt ist. Der Antrag hat die gewünschte Grabstättenart zu nennen (Satz 4). -/
def zuweisungAnspruch (stichtag : Datum) (leicheFuerFriedhofBestimmt : Bool) : Option Wertung :=
  ab inKraft stichtag (if leicheFuerFriedhofBestimmt then .ja else .offen)

/-- § 38 Abs 1 Satz 6 (gemeindliche Anlagen): Auf die Zuweisung einer bestimmten Grabstättenart besteht kein Rechtsanspruch. -/
def bestimmteArtAnspruch (stichtag : Datum) : Option Wertung := ab inKraft stichtag .nein

/-- § 39 Abs 1 (gemeindliche Anlagen; VwGH Ro 2020/11/0019): Ist das Recht an andere Personen zu übertragen? Es braucht den Antrag der (aller)
Berechtigten und die weitere Nutzung für eine bestattungsberechtigte Person. -/
def uebertragung (stichtag : Datum) (alleBerechtigtenBeantragen fuerBestattungsberechtigte : Bool) : Option Bool :=
  ab inKraft stichtag (alleBerechtigtenBeantragen && fuerBestattungsberechtigte)

/-- § 40 Abs 1: Wodurch das Recht erlischt. -/
inductive Erloeschensgrund where
  | zeitablauf
  | verzicht (schriftlich : Bool)
  /-- Entzug nach Abs 3. -/
  | entzug
  | auflassung
  deriving DecidableEq, Repr

/-- § 40 Abs 1 (gemeindliche Anlagen): Erlischt das Recht? Ein Verzicht nur schriftlich. Zum Zeitablauf: Endet das Recht vor Ablauf der
    Mindestruhezeit, ist es bis dahin zu verlängern (§ 38 Abs 5, siehe `Grab.aufrechtBis`). -/
def erlischt (stichtag : Datum) (g : Erloeschensgrund) : Option Bool :=
  ab inKraft stichtag
    (match g with
     | .verzicht s => s
     | .zeitablauf | .entzug | .auflassung => true)

/-- § 40 Abs 3 (gemeindliche Anlagen): Darf der Bürgermeister das Recht entziehen? -/
def entzugZulaessig (stichtag : Datum) (vernachlaessigt angedrohtMitFrist fristVerstrichen : Bool) : Option Wertung :=
  ab inKraft stichtag (if vernachlaessigt && angedrohtMitFrist && fristVerstrichen then .offen else .nein)

/-- § 41 (gemeindliche Anlagen): Ab der Stilllegung bleiben nur Ausgestaltung und Instandhaltung; eine Bestattung ist nicht mehr möglich. Ohne
Stilllegung sagt die Bestimmung nichts (`offen`). -/
def bestattungInGrabMoeglich (stichtag : Datum) (stillgelegt : Bool) : Option Wertung :=
  ab inKraft stichtag (if stillgelegt then .nein else .offen)

/-! ## Gebühren -/

/-- § 42 Abs 2: Jahreserfordernis (in Cent): Tilgung der Errichtungs- und Erneuerungskosten, angemessene Zinsen und Betrieb
mit Erhaltung. -/
structure Jahreserfordernis where
  tilgung : Nat
  zinsen : Nat
  betrieb : Nat

/-- § 42 Abs 2 (für die Feuerbestattungsgebühren § 49): Das erwartete Aufkommen darf das doppelte Jahreserfordernis nicht
übersteigen. -/
def aufkommenZulaessig (stichtag : Datum) (e : Jahreserfordernis) (aufkommen : Nat) : Option Bool :=
  ab inKraft2009 stichtag (decide (aufkommen ≤ 2 * (e.tilgung + e.zinsen + e.betrieb)))

/-- § 42 Abs 3: privatrechtliches Entgelt anstelle einer Gebühr nach den §§ 44 bis 48. -/
def privatrechtlichesEntgeltZulaessig (stichtag : Datum) (anstelleGebuehr : Bool) : Option Wertung :=
  ab inKraft2009 stichtag (if anstelleGebuehr then .nein else .offen)

/-- § 47: Ermächtigt das Gesetz zu einer Enterdigungsgebühr? -/
def enterdigungsgebuehrErmaechtigt (stichtag : Datum) (behoerdlichAngeordnet : Bool) : Option Wertung :=
  ab inKraft2009 stichtag (if behoerdlichAngeordnet then .offen else .ja)

/-- § 48: Die Kalendertage, die für die Aufbahrungsgebühr zählen. `behoerdlich`: Tage, die aufgrund behördlicher Anordnung
über die übliche Zeit hinaus gelegen sind (höchstens alle Tage, sonst `none`). -/
def aufbahrungstage (stichtag : Datum) (tage behoerdlich : Nat) : Option Nat :=
  if behoerdlich ≤ tage then ab inKraft2009 stichtag (tage - behoerdlich) else none

/-- Seit diesem Tag gilt die Bundesabgabenordnung auch für Gemeindeabgaben (§ 323a Abs 1 Z 1 BAO). -/
def baoFuerGemeinden : Datum := ⟨2010, 1, 1⟩

/-- § 50 Abs 1: Fälligkeit einen Monat nach der Zustellung des Bescheids (Lesart § 108 BAO); vor 2010 `none`. -/
def faellig (zustellung : Datum) : Option Fristende.Ende :=
  ab baoFuerGemeinden zustellung (Fristende.Regel.bao108.ende (Fristende.argKalender .offen) (zustellung.plusMonate 1).toTag)

/-- Gebührenarten im Sinne von § 50 Abs 2. -/
inductive Gebuehr where
  | grabstaette
  | verlaengerung
  | enterdigung
  | aufbahrung
  | sonstigeFriedhofsgebuehr
  | feuerbestattung
  deriving DecidableEq, Repr

/-- Wer eine Gebühr schuldet. -/
inductive Schuldner where
  | benuetzungsberechtigter
  /-- Wer für die Bestattung zu sorgen hat oder die Sorge auf sich nimmt (§ 3 Abs 1). -/
  | sorgepflichtiger
  | nachlass
  | erben
  deriving DecidableEq, Repr

/-- § 50 Abs 2 und 4. `vorhanden`: Ein Schuldner nach Abs 2 ist vorhanden; `eingeantwortet`: der Nachlass ist
eingeantwortet. -/
def schuldner (stichtag : Datum) (g : Gebuehr) (vorhanden eingeantwortet : Bool) : Option Schuldner :=
  ab inKraft stichtag <|
    if vorhanden then
      match g with
      | .grabstaette | .verlaengerung | .enterdigung => .benuetzungsberechtigter
      | .aufbahrung | .sonstigeFriedhofsgebuehr | .feuerbestattung => .sorgepflichtiger
    else if eingeantwortet then .erben else .nachlass

/-- § 50 Abs 3: Sind mehrere nach Abs 2 verpflichtet, schulden sie gemeinsam (jeder haftet für alles). -/
def gesamtschuld (stichtag : Datum) (mehrereVerpflichtete : Bool) : Option Bool := ab inKraft stichtag mehrereVerpflichtete

/-- § 50 Abs 5: Ersatzanspruch des Schuldners in Höhe der geleisteten Friedhofsgebühren (in Cent) gegen die, die zur
Übernahme der Bestattungskosten verpflichtet sind; gibt es niemanden, gibt es keinen (0). -/
def ersatzanspruchCent (stichtag : Datum) (geleistetCent : Nat) (kostenpflichtigeVorhanden : Bool) : Option Nat :=
  ab inKraft stichtag (if kostenpflichtigeVorhanden then geleistetCent else 0)

/-! ## Sätze -/

/-- § 50 Abs 3 und 5. -/
theorem vbg_gesamtschuld_ersatz_faelle :
    gesamtschuld ⟨2026, 1, 1⟩ true = some true ∧ gesamtschuld ⟨2026, 1, 1⟩ false = some false ∧
    ersatzanspruchCent ⟨2026, 1, 1⟩ 30000 true = some 30000 ∧ ersatzanspruchCent ⟨2026, 1, 1⟩ 30000 false = some 0 := by
  decide

/-- Zuweisung, Übertragung, Erlöschen, Entzug und Stilllegung. -/
theorem vbg_uebertragung_faelle :
    uebertragung ⟨2026, 1, 1⟩ true true = some true ∧ uebertragung ⟨2026, 1, 1⟩ false true = some false ∧
    uebertragung ⟨2026, 1, 1⟩ true false = some false ∧
    zuweisungAnspruch ⟨2026, 1, 1⟩ true = some .ja ∧ zuweisungAnspruch ⟨2026, 1, 1⟩ false = some .offen ∧
    bestimmteArtAnspruch ⟨2026, 1, 1⟩ = some .nein ∧
    erlischt ⟨2026, 1, 1⟩ (.verzicht true) = some true ∧ erlischt ⟨2026, 1, 1⟩ (.verzicht false) = some false ∧
    erlischt ⟨2026, 1, 1⟩ .zeitablauf = some true ∧ erlischt ⟨2026, 1, 1⟩ .entzug = some true ∧
    erlischt ⟨2026, 1, 1⟩ .auflassung = some true ∧
    entzugZulaessig ⟨2026, 1, 1⟩ true true true = some .offen ∧ entzugZulaessig ⟨2026, 1, 1⟩ false true true = some .nein ∧
    entzugZulaessig ⟨2026, 1, 1⟩ true false true = some .nein ∧ entzugZulaessig ⟨2026, 1, 1⟩ true true false = some .nein ∧
    bestattungInGrabMoeglich ⟨2026, 1, 1⟩ true = some .nein ∧ bestattungInGrabMoeglich ⟨2026, 1, 1⟩ false = some .offen := by
  decide

/-- Kein privatrechtliches Entgelt anstelle einer Gebühr, gleich an welchem Tag ab dem 14. August 2009. -/
theorem privatEntgelt_nie (t : Datum) (ht : Datum.le inKraft2009 t = true) :
    privatrechtlichesEntgeltZulaessig t true = some .nein := by
  simp [privatrechtlichesEntgeltZulaessig, ab, ht]

/-- Das Aufkommen: genau das Doppelte ist zulässig, ein Cent mehr nicht. -/
theorem aufkommen_grenze :
    aufkommenZulaessig ⟨2026, 1, 1⟩ ⟨100000, 20000, 80000⟩ 400000 = some true ∧
    aufkommenZulaessig ⟨2026, 1, 1⟩ ⟨100000, 20000, 80000⟩ 400001 = some false ∧
    aufkommenZulaessig ⟨2009, 8, 13⟩ ⟨100000, 20000, 80000⟩ 1 = none := by decide

/-- Aufbahrungstage, Enterdigungsgebühr und privates Entgelt. -/
theorem gebuehr_faelle :
    aufbahrungstage ⟨2026, 1, 1⟩ 7 0 = some 7 ∧ aufbahrungstage ⟨2026, 1, 1⟩ 7 3 = some 4 ∧
    aufbahrungstage ⟨2026, 1, 1⟩ 7 7 = some 0 ∧ aufbahrungstage ⟨2026, 1, 1⟩ 7 8 = none ∧
    enterdigungsgebuehrErmaechtigt ⟨2026, 1, 1⟩ false = some .ja ∧
    enterdigungsgebuehrErmaechtigt ⟨2026, 1, 1⟩ true = some .offen ∧
    privatrechtlichesEntgeltZulaessig ⟨2026, 1, 1⟩ false = some .offen := by decide

/-- Wer zahlt. -/
theorem schuldner_faelle :
    schuldner ⟨2026, 1, 1⟩ .grabstaette true false = some .benuetzungsberechtigter ∧
    schuldner ⟨2026, 1, 1⟩ .verlaengerung true false = some .benuetzungsberechtigter ∧
    schuldner ⟨2026, 1, 1⟩ .enterdigung true false = some .benuetzungsberechtigter ∧
    schuldner ⟨2026, 1, 1⟩ .aufbahrung true false = some .sorgepflichtiger ∧
    schuldner ⟨2026, 1, 1⟩ .feuerbestattung true false = some .sorgepflichtiger ∧
    schuldner ⟨2026, 1, 1⟩ .sonstigeFriedhofsgebuehr true false = some .sorgepflichtiger ∧
    schuldner ⟨2026, 1, 1⟩ .aufbahrung false false = some .nachlass ∧
    schuldner ⟨2026, 1, 1⟩ .grabstaette false true = some .erben := by decide

/-- Bescheid zugestellt am 2. März 2026: fällig am 2. April 2026 (Donnerstag); zugestellt am 3. März: der 3. April 2026 ist
Karfreitag, fällig also erst am 7. April (Dienstag nach Ostern). -/
theorem faellig_faelle :
    faellig ⟨2026, 3, 2⟩ = some (.am (⟨2026, 4, 2⟩ : Datum).toTag) ∧
    faellig ⟨2026, 3, 3⟩ = some (.am (⟨2026, 4, 7⟩ : Datum).toTag) ∧ faellig ⟨2009, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.VbgBestG.Gebuehren
