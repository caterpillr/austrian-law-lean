import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Fischereigesetz: Betreten fremder Grundstücke und Überflutungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026, § 39 (`LWI40008671`), § 40 (`LWI40008672`);
Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 39 Abs 3:** „Das Betreten solcher eingefriedeter Stellen ist den Fischern nur nach vorhergehender Anmeldung beim
  Eigentümer oder bei den Hausinsassen gestattet“.
* **§ 40:** „Vorkehrungen, die die Rückkehr der Fische in das Wasserbett behindern, dürfen von den Grundeigentümern nicht
  angebracht werden.“

## Geltungsbeginn

§§ 39 und 40 stehen im RIS seit 1. Jänner 2014 unverändert. Für Tage davor antworten die Funktionen mit `none`.

**Annahme:** Das Gesetz ist anwendbar (§ 1 Abs 5). Ein „nein“ heißt: § 39 gibt kein Recht; eine Erlaubnis des Eigentümers oder
ein anderes Recht bleibt möglich.

## Lesarten

* **Eingefriedete Grundstücke:** Abs 3 nimmt sie von Abs 1 und 2 aus und erlaubt das Betreten ‚den Fischern‘ nach Anmeldung.
  Der Fischereiaufseher darf sie in seinem Aufsichtsgebiet nach § 58 Abs 2 lit a betreten, Ausschussmitglieder bei der
  Aufsicht ebenso (§ 57b Abs 2). Ob Ausschussmitglieder sonst unter ‚den Fischern‘ sind, ist offen.
* **„nur nach vorhergehender Anmeldung“:** Nach Anmeldung ist das Betreten den Fischern gestattet (`ja`); dem
  Eigentümer bleibt das Recht, bei der Ausübung der Fischerei anwesend zu sein, jedoch ohne sie zu beeinträchtigen.
* **Befahren:** Nur zum Einbringen des Besatzes und zum Abfischen, auf dafür geeigneten Fahrwegen.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (VwGH, VfGH, LVwG, Justiz; Volltext „Wiener Fischereigesetz“): VwGH kein Treffer, VfGH zwei,
Justiz drei, LVwG fünf. Die drei Entscheidungen des OGH (1 Ob 68/74, 1 Ob 26/91, 5 Ob 193/01w) betreffen Fischereigesetze anderer
Länder. Von den LVwG führt nur LVwG-AV-555/001-2015 das Wiener Fischereigesetz unter seinen Normen (§§ 9, 10, 61 Abs 1); keine
Entscheidung zu diesen Bestimmungen.

## Befunde

* **Kein Recht, zum Fischen ans Wasser zu fahren (`befahren_nicht_zum_fischen`):** § 39 gibt zum Fischen nur das Betreten.

## Nicht modelliert

* @nicht-modelliert 20000446/p39/abs4: Entscheidung des Magistrats im Streitfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 40 Wiener Fischereigesetz: Betretungsrecht auf Ufergrundstücken, Überflutungen | `befahren_nicht_zum_fischen`

namespace AustrianLawLean.WrFischG.Nachbarn

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

def stand : Datum := ⟨2014, 1, 1⟩

/-- Die Berechtigten des § 39 Abs 1. -/
inductive Person where
  | ausuebungsberechtigter | aufseher | ausschussmitglied | lizenznehmer | sonstige
  deriving DecidableEq, Repr

/-- Wozu das Grundstück betreten wird. -/
inductive Zweck where
  | fischen | beaufsichtigen | hege | besatzEinbringen | abfischen | sonstiger
  deriving DecidableEq, Repr

/-- Der Zugang. -/
structure Zugang where
  person : Person
  zweck : Zweck
  /-- Im unumgänglich notwendigen Ausmaß und mit angemessener Vorsicht. -/
  imNoetigenAusmass : Wertung
  /-- Mit einem Fahrzeug. -/
  befahren : Bool
  /-- Auf dafür geeigneten Fahrwegen. -/
  geeigneterWeg : Bool
  /-- Eingefriedetes Zubehör von Gebäuden oder sonst durch ständige Vorrichtungen verschlossen (§ 39 Abs 3). -/
  eingefriedet : Bool
  /-- Vorher beim Eigentümer oder den Hausinsassen angemeldet. -/
  angemeldet : Bool
  /-- Ufergrundstück oder wasserführendes Grundstück. -/
  uferOderWasser : Bool
  /-- Im Aufsichtsgebiet des Aufsehers. -/
  imAufsichtsgebiet : Bool
  deriving DecidableEq, Repr

/-- Gehört der Zweck zu § 39 Abs 1? -/
def Zweck.zulaessig : Zweck → Bool
  | .sonstiger => false
  | _ => true

/-- Darf mit dem Zweck gefahren werden? -/
def Zweck.befahrbar : Zweck → Bool
  | .besatzEinbringen => true
  | .abfischen => true
  | _ => false

/-- § 39 Abs 1 und 3 (mit § 58 Abs 2 lit a und § 57b Abs 2): Gibt das Gesetz das Recht zum Zugang? Nur auf Ufer- und
    wasserführenden Grundstücken. Auf eingefriedeten Grundstücken gilt Abs 3 (Anmeldung); Aufseher und Ausschussmitglieder
    dürfen sie bei der Aufsicht im Aufsichtsgebiet ohne Anmeldung betreten. Wer nach Anmeldung betritt, muss dem Eigentümer das
    Recht lassen, bei der Ausübung der Fischerei anwesend zu sein, ohne sie zu beeinträchtigen (Abs 3 Satz 2).
    @key p39/abs1
    @key p39/abs3 -/
def zugangsrecht (tag : Datum) (z : Zugang) : Option Wertung :=
  if Datum.lt tag stand then none
  else if z.person = .sonstige then some nein
  else if !z.zweck.zulaessig || !z.uferOderWasser then some nein
  else if z.befahren && (!z.zweck.befahrbar || !z.geeigneterWeg) then some nein
  else if z.eingefriedet then
    some (if !z.befahren && z.zweck = .beaufsichtigen && z.imAufsichtsgebiet &&
            (z.person = .aufseher || z.person = .ausschussmitglied) then ja
      else if !z.angemeldet then nein
      else if z.befahren || z.person = .ausschussmitglied then offen
      else z.imNoetigenAusmass)
  else some z.imNoetigenAusmass

/-- § 39 Abs 1 Satz 2: Für einen trotz allem zugefügten Schaden ist Entschädigung zu leisten, gleich ob mit Vorsicht.
    @key p39/abs1/satz2 -/
def entschaedigung (tag : Datum) (schaden : Bool) : Option Bool :=
  if Datum.lt tag stand then none else some schaden

/-- § 39 Abs 2: Befestigen von Fanggeräten und Aufstellen von Verbotstafeln auf fremden Grundstücken, sinngemäß wie Abs 1.
    Die eingefriedeten Grundstücke des Abs 3 sind ausgenommen (Abs 3 nennt Abs 2 mit). Annahme: Die Person gehört
    zum Kreis des Abs 1.
    @key p39/abs2 -/
def befestigen (tag : Datum) (ausmass : Wertung) (eingefriedet : Bool) : Option Wertung :=
  if Datum.lt tag stand then none else some (if eingefriedet then nein else ausmass)

/-! ## Überflutungen (§ 40) -/

/-- Ergebnis zum Fischen in überfluteten Flächen. -/
inductive Ueberschwemmungsfang where
  /-- § 40 Satz 1 gibt kein Recht. -/
  | nein
  /-- Das Recht besteht; ein allfälliger Schaden ist zu ersetzen. -/
  | jaGegenErsatz
  | offen
  deriving DecidableEq, Repr

/-- § 40 Satz 1: Darf der Fischereiausübungsberechtigte außerhalb seines Fischwassers in den entlang davon auf fremdem Grund
    entstandenen Wasseransammlungen fischen? `ueberflutet`: während der Überflutung; `angemesseneVorsicht`: mit der zur
    Vermeidung von Beschädigungen angemessenen Vorsicht (Wertung). Das Recht steht nur gegen Ersatz des allfälligen Schadens zu.
    @key p40/t1/satz1 -/
def fischenImUeberschwemmten (tag : Datum) (ausuebungsberechtigt ueberflutet langsDesWassers : Bool)
    (angemesseneVorsicht : Wertung) : Option Ueberschwemmungsfang :=
  if Datum.lt tag stand then none
  else some <|
    if !(ausuebungsberechtigt && ueberflutet && langsDesWassers) then .nein
    else match angemesseneVorsicht with
      | .ja => .jaGegenErsatz
      | .nein => .nein
      | .offen => .offen

/-- § 40 Satz 2: Dürfen die Grundeigentümer die zurückgebliebenen Fische behalten? Erst nach Ablauf der Überflutung.
    @key p40/t1/satz2 -/
def eigentuemerAneignung (tag : Datum) (ueberflutungAbgelaufen aufSeinemGrund : Bool) : Option Bool :=
  if Datum.lt tag stand then none else some (ueberflutungAbgelaufen && aufSeinemGrund)

/-- § 40 Satz 3: Vorkehrungen, die die Rückkehr der Fische behindern, sind verboten.
    @key p40/t1/satz3 -/
def sperreVerboten (tag : Datum) (grundeigentuemer behindertRueckkehr : Bool) : Option Bool :=
  if Datum.lt tag stand then none else some (grundeigentuemer && behindertRueckkehr)

/-! ## Sätze und Beispiele -/

/-- **Satz (§ 39 Abs 1):** Zum Fischen gibt es kein Befahrungsrecht, auf keinem Grundstück. -/
theorem befahren_nicht_zum_fischen (tag : Datum) (h : Datum.lt tag stand = false) (z : Zugang) (hz : z.zweck = .fischen)
    (hb : z.befahren = true) : zugangsrecht tag z = some nein := by
  unfold zugangsrecht
  simp [h, hz, hb, Zweck.zulaessig, Zweck.befahrbar]

/-- Muster: Ufer betreten zum Fischen. -/
def muster : Zugang := ⟨.lizenznehmer, .fischen, ja, false, false, false, false, true, true⟩

example : zugangsrecht ⟨2026, 5, 1⟩ { muster with befahren := true, geeigneterWeg := true } = some nein :=
  befahren_nicht_zum_fischen _ (by decide) _ rfl rfl

example : zugangsrecht ⟨2026, 5, 1⟩ muster = some ja ∧ zugangsrecht ⟨2026, 5, 1⟩ { muster with person := .sonstige } = some nein ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with zweck := .sonstiger } = some nein ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with zweck := .abfischen, befahren := true, geeigneterWeg := true } = some ja ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with zweck := .abfischen, befahren := true } = some nein ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with eingefriedet := true } = some nein ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with eingefriedet := true, angemeldet := true } = some ja ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with eingefriedet := true, angemeldet := true, person := .ausschussmitglied } = some offen ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with imNoetigenAusmass := offen } = some offen ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with uferOderWasser := false } = some nein ∧
    zugangsrecht ⟨2026, 5, 1⟩ { muster with eingefriedet := true, person := .aufseher, zweck := .beaufsichtigen } = some ja ∧
    zugangsrecht ⟨2026, 5, 1⟩ ⟨.aufseher, .beaufsichtigen, ja, false, false, true, false, true, false⟩ = some nein ∧
    zugangsrecht ⟨2013, 5, 1⟩ muster = none := by
  decide

example : entschaedigung ⟨2026, 5, 1⟩ true = some true ∧ entschaedigung ⟨2026, 5, 1⟩ false = some false ∧
    entschaedigung ⟨2013, 12, 31⟩ true = none ∧ befestigen ⟨2026, 5, 1⟩ ja false = some ja ∧
    befestigen ⟨2026, 5, 1⟩ ja true = some nein ∧ fischenImUeberschwemmten ⟨2026, 5, 1⟩ true true true ja = some .jaGegenErsatz ∧
    fischenImUeberschwemmten ⟨2026, 5, 1⟩ true false true ja = some .nein ∧
    fischenImUeberschwemmten ⟨2026, 5, 1⟩ true true true nein = some .nein ∧
    fischenImUeberschwemmten ⟨2026, 5, 1⟩ true true true offen = some .offen ∧
    eigentuemerAneignung ⟨2026, 5, 1⟩ true true = some true ∧ eigentuemerAneignung ⟨2026, 5, 1⟩ false true = some false ∧
    sperreVerboten ⟨2026, 5, 1⟩ true true = some true ∧ sperreVerboten ⟨2026, 5, 1⟩ true false = some false := by decide

example : fischenImUeberschwemmten ⟨2014, 1, 1⟩ true true true ja = some .jaGegenErsatz := by decide

end AustrianLawLean.WrFischG.Nachbarn
