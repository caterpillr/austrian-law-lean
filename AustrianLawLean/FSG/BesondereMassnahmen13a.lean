import AustrianLawLean.FSG.Vormerkdelikte30a

/-!
# Besondere Maßnahmen des Vormerksystems (§ 30b Abs 3 FSG, §§ 13a bis 13f FSG-DV)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. FSG (Gesetzesnummer `10012723`): § 30b (`NOR40277351`).
FSG-DV (Gesetzesnummer `10012724`): § 13a (`NOR40264491`), § 13b (`NOR40274496`), § 13c (`NOR40274494`),
§ 13d (`NOR40038065`), § 13e (`NOR40264492`), § 13f (`NOR40216793`).

Zitate:
* **§ 13f Abs 1 FSG-DV:** „1. bei Delikten gemäß § 30a Abs. 2 Z 1, 2 und 5 FSG eine Nachschulung gemäß § 4a
  FSG-NV; 1a. bei Delikten gemäß § 30a Abs. 2 Z 13 FSG einen Kurs über geeignete Maßnahmen zur
  Kindersicherung; 2. bei Delikten gemäß § 30a Abs. 2 Z 4, 6, 7 und 11 FSG eine Perfektionsfahrt gemäß
  § 13a, bei Delikten gemäß § 30a Abs. 2 Z 4, 6 und 7 FSG kann anstelle der Perfektionsfahrt ein
  Fahrsicherheitstraining angeordnet werden, wenn die Deliktsbegehung auf mangelnde Fahrzeugbeherrschung
  zurückzuführen ist; 3. bei Delikten gemäß § 30a Abs. 2 Z 9, 10 und 12 FSG, bei letzterem sofern ein
  Kraftfahrzeug mit nicht entsprechend gesicherter Beladung gelenkt wurde, einen Vortrag oder ein Seminar
  über geeignete Ladungssicherung gemäß § 13e Abs. 2, bei Delikten gemäß § 30a Abs. 2 Z 12 FSG, sofern ein
  Kraftfahrzeug gelenkt wurde, dessen technischer Zustand eine Gefährdung der Verkehrssicherheit
  darstellt, ein Fahrsicherheitstraining gemäß § 13b oder, wenn vor Fahrtantritt keine Fahrzeugkontrolle
  durchgeführt worden ist, eine Perfektionsfahrt gemäß § 13a; 4. bei Delikten gemäß § 30a Abs. 2 Z 8 und
  8a FSG eine Nachschulung gemäß § 4a FSG-NV.“
* **§ 13f Abs 2 FSG-DV:** „Liegen der Anordnung der besonderen Maßnahme verschiedene Delikte zugrunde, die
  in unterschiedlichen Ziffern gemäß Abs. 1 enthalten sind, so hat die Behörde die besondere Maßnahme nach
  dem Delikt anzuordnen, welches in Abs. 1 unter der niedrigeren Ziffer genannt ist. Liegen der Anordnung
  der besonderen Maßnahme verschiedene Delikte zugrunde, die in derselben Ziffer gemäß Abs. 1 enthalten
  sind und jeweils unterschiedliche Maßnahmen nach sich ziehen würden, so richtet sich die Maßnahme nach
  dem später begangenen Delikt.“
* **§ 13e Abs 2 Satz 1 FSG-DV:** „Der Vortrag oder das Seminar über geeignete Ladungssicherung hat aus
  einem theoretischen und praktischen Teil in der Dauer von insgesamt acht Unterrichtsseinheiten zu
  bestehen, welche an einem Tag zu absolvieren sind.“
* **§ 13e Abs 4 Satz 1 FSG-DV:** „Der Kurs über geeignete Maßnahmen zur Kindersicherung hat aus einem
  theoretischen und praktischen Teil in der Dauer von insgesamt vier Unterrichtseinheiten zu bestehen,
  welche an einem Halbtag zu absolvieren sind.“
* **§ 13b Abs 1 Satz 6 FSG-DV:** „Das Fahrsicherheitstraining ist in Gruppen von mindestens vier und
  höchstens zwölf Teilnehmern durchzuführen und hat sechs Unterrichtseinheiten zu umfassen.“
* **§ 13a Abs 5 FSG-DV:** „Eine Unterrichtseinheit im Sinne der §§ 13a bis 13c hat 50 Minuten zu betragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Perfektionsfahrt.** § 13e Abs 1 verweist auf § 13a; gerechnet werden die zwei Unterrichtseinheiten
  des § 13a Abs 2 und, mit dem Motorrad in Gruppen bis vier, die vier des Abs 3a.
* **‚kann‘.** Ob bei mangelnder Fahrzeugbeherrschung statt der Perfektionsfahrt ein Fahrsicherheitstraining
  angeordnet wird, entscheidet die Behörde (`Zuordnung.perfektionsfahrtOderFahrsicherheitstraining`).

## Rechtsprechung

* **VwGH 2013/11/0101** (26. September 2013, `ECLI:AT:VWGH:2013:2013110101.X01`): Ein Hauptwohnsitz im
  Ausland steht der Anordnung einer besonderen Maßnahme nach § 30b Abs 1 nicht entgegen.

## Befunde

* **Anhänger (`fsg_anhaenger_ohne_massnahme`):** § 30a Abs 2 Z 12 erfasst auch den gezogenen Anhänger, die
  Zuordnung in § 13f Abs 1 Z 3 nennt nur ein gelenktes Kraftfahrzeug: Für den Anhänger ordnet § 13f keine
  Maßnahme zu.
* **Sofortmaßnahmen (`fsg_sofortmassnahmen_nie_zugeordnet`):** § 30b Abs 3 Z 5 FSG nennt Unterweisungen in
  lebensrettenden Sofortmaßnahmen, § 13f ordnet sie keinem Delikt zu.

## Nicht modelliert

* @nicht-modelliert 10012724/p13a/abs1: Ausbildungsinhalt.
* @nicht-modelliert 10012724/p13a/abs4: Berechtigte Stellen und Personen.
* @nicht-modelliert 10012724/p13a/abs2/z1-13: Inhalte der ersten Perfektionsfahrt.
* @nicht-modelliert 10012724/p13a/abs2a/satz1: Schwerpunkt der zweiten Perfektionsfahrt.
* @nicht-modelliert 10012724/p13a/abs2a/z1-5: Ablauf der zweiten Perfektionsfahrt.
* @nicht-modelliert 10012724/p13a/abs2a/s1: Fahrten in Gruppen.
* @nicht-modelliert 10012724/p13a/abs3/z1-2: Aufteilung auf Fahrt und Gespräch.
* @nicht-modelliert 10012724/p13a/abs3a/satz1: Einleitung der Inhalte für das Motorrad.
* @nicht-modelliert 10012724/p13a/abs3a/z1-9: Inhalte für das Motorrad.
* @nicht-modelliert 10012724/p13a/abs3a/s1/satz1: Gruppengröße der Motorradfahrt.
* @nicht-modelliert 10012724/p13a/abs3a/s1/satz5-9: Gespräch, Funk, Fahrzeug und Begleitung.
* @nicht-modelliert 10012724/p13b/abs1/satz1-5: Ausbildungsinhalt des Fahrsicherheitstrainings.
* @nicht-modelliert 10012724/p13e/abs2/satz2: Theorieanteil und Themenliste.
* @nicht-modelliert 10012724/p13e/abs2/z1-7: Themenliste Ladungssicherung.
* @nicht-modelliert 10012724/p13e/abs2/s1: Praktischer Teil, Dauer einer Einheit und Gruppengröße.
* @nicht-modelliert 10012724/p13e/abs4/satz2: Theorieanteil und Themenliste.
* @nicht-modelliert 10012724/p13e/abs4/z1-6: Themenliste Kindersicherung.
* @nicht-modelliert 10012724/p13e/abs4/s1: Praktischer Teil, Dauer einer Einheit und Gruppengröße.
* @nicht-modelliert 10012724/p13a/abs4a: Bestätigung der Instruktoren.
* @nicht-modelliert 10012724/p13a/abs4b: Aufzeichnungspflicht.
* @nicht-modelliert 10012724/p13b/abs2: Lehrinhalte für die Klasse B.
* @nicht-modelliert 10012724/p13b/abs3: Lehrinhalte für die Klassen A.
* @nicht-modelliert 10012724/p13b/abs4: Voraussetzungen der Instruktoren.
* @nicht-modelliert 10012724/p13b/abs4a: Weiterbildung der Instruktoren.
* @nicht-modelliert 10012724/p13b/abs5: Anforderungen an den Übungsplatz.
* @nicht-modelliert 10012724/p13b/abs6: Ermächtigung durch die Kommission.
* @nicht-modelliert 10012724/p13c: Gruppengespräch und Gefahrenwahrnehmungstraining der zweiten
  Ausbildungsphase, keine besondere Maßnahme.
* @nicht-modelliert 10012724/p13d: Vergütung für den Antrag einer Stelle, nicht für Lenker.
* @nicht-modelliert 10012724/p13e/abs3: Berechtigte Stellen.
* @nicht-modelliert 10012724/p13e/abs5: Berechtigte Stellen.
* @nicht-modelliert 10012723/p30b/abs4: Vorlage der Bestätigung; die Folge einer Nichtbefolgung rechnet
  `FSG/Massnahmen24`.
* @nicht-modelliert 10012723/p30b/abs6: Verordnungsermächtigung.
* Kosten für den Teilnehmer (die §§ 13a bis 13f regeln keine) und die Nachschulung nach der FSG-NV.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30b Abs 3 FSG, §§ 13a, 13b, 13e, 13f FSG-DV (Zuordnung und Umfang der besonderen Maßnahmen) | `fsg_anhaenger_ohne_massnahme`, `fsg_sofortmassnahmen_nie_zugeordnet`, `fsg_13f_niedrigere_ziffer`

set_option autoImplicit false

namespace AustrianLawLean.FSG.BesondereMassnahmen13a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Vormerkdelikte30a (Ziffer)

/-- Die Maßnahmen des § 30b Abs 3 FSG. -/
inductive Massnahme where
  | nachschulung
  | perfektionsfahrt
  | fahrsicherheitstraining
  | ladungssicherung
  | sofortmassnahmen
  | kindersicherung
  deriving DecidableEq, Repr

/-- Was bei § 30a Abs 2 Z 12 vorlag. -/
inductive MangelZ12 where
  /-- Ein Kraftfahrzeug mit nicht gesicherter Beladung wurde gelenkt. -/
  | ladungKraftfahrzeug
  /-- Ein Kraftfahrzeug mit gefährdendem technischen Zustand wurde gelenkt. -/
  | technikKraftfahrzeug (kontrolleVorFahrtantritt : Bool)
  /-- Gezogener Anhänger (Zustand oder Beladung). -/
  | anhaenger
  deriving DecidableEq, Repr

/-- Ein vorgemerktes Delikt mit den Umständen, die für die Wahl der Maßnahme zählen. -/
inductive Anlass where
  | alkohol148
  | alkohol204
  | schutzweg (mangelndeFahrzeugbeherrschung : Bool)
  | abstand
  | vorrang (mangelndeFahrzeugbeherrschung : Bool)
  | rotlicht (mangelndeFahrzeugbeherrschung : Bool)
  | pannenstreifen
  | rettungsgasse
  | verbot7e
  | gefahrgutTunnel
  | eisenbahnkreuzung
  | technikOderLadung (mangel : MangelZ12)
  | kindersicherung
  deriving DecidableEq, Repr

/-- Die Ziffer in § 30a Abs 2. -/
def Anlass.ziffer : Anlass → Ziffer
  | .alkohol148 => .z1
  | .alkohol204 => .z2
  | .schutzweg _ => .z4
  | .abstand => .z5
  | .vorrang _ => .z6
  | .rotlicht _ => .z7
  | .pannenstreifen => .z8
  | .rettungsgasse => .z8a
  | .verbot7e => .z9
  | .gefahrgutTunnel => .z10
  | .eisenbahnkreuzung => .z11
  | .technikOderLadung _ => .z12
  | .kindersicherung => .z13

/-- Ergebnis der Zuordnung. -/
inductive Zuordnung where
  | anordnen (massnahme : Massnahme)
  /-- Perfektionsfahrt; die Behörde kann stattdessen ein Fahrsicherheitstraining anordnen. -/
  | perfektionsfahrtOderFahrsicherheitstraining
  /-- § 13f ordnet diesem Fall keine Maßnahme zu. -/
  | nichtZugeordnet
  deriving DecidableEq, Repr

/-- § 13f Abs 1: die Maßnahme zu einem Delikt.
@key 10012724/p13f/abs1
@key 10012723/p30b/abs3 -/
def zuordnung : Anlass → Zuordnung
  | .alkohol148 | .alkohol204 | .abstand => .anordnen .nachschulung
  | .kindersicherung => .anordnen .kindersicherung
  | .schutzweg m | .vorrang m | .rotlicht m =>
    if m then .perfektionsfahrtOderFahrsicherheitstraining else .anordnen .perfektionsfahrt
  | .eisenbahnkreuzung => .anordnen .perfektionsfahrt
  | .verbot7e | .gefahrgutTunnel => .anordnen .ladungssicherung
  | .technikOderLadung .ladungKraftfahrzeug => .anordnen .ladungssicherung
  | .technikOderLadung (.technikKraftfahrzeug kontrolle) =>
    .anordnen (if kontrolle then .fahrsicherheitstraining else .perfektionsfahrt)
  | .technikOderLadung .anhaenger => .nichtZugeordnet
  | .pannenstreifen | .rettungsgasse => .anordnen .nachschulung

/-- Rang der Gruppe in § 13f Abs 1 (1, 1a, 2, 3, 4), kleiner geht vor. -/
def gruppe : Anlass → Nat
  | .alkohol148 | .alkohol204 | .abstand => 0
  | .kindersicherung => 1
  | .schutzweg _ | .vorrang _ | .rotlicht _ | .eisenbahnkreuzung => 2
  | .verbot7e | .gefahrgutTunnel | .technikOderLadung _ => 3
  | .pannenstreifen | .rettungsgasse => 4

/-- § 13f Abs 2: die Maßnahme bei zwei verschiedenen Delikten, mit den Tattagen. Die niedrigere Gruppe
    geht vor; in derselben Gruppe mit verschiedenen Maßnahmen entscheidet das später begangene Delikt.
    Ist die Reihenfolge nicht feststellbar (gleicher Tag), ist das Ergebnis `none`. Ein Delikt ohne
    Zuordnung bleibt außer Betracht.
@key 10012724/p13f/abs2/satz1
@key 10012724/p13f/abs2/satz2 -/
def massnahmeBeiZwei (a b : Anlass) (tagA tagB : Datum) : Option Zuordnung :=
  if zuordnung a = .nichtZugeordnet then some (zuordnung b)
  else if zuordnung b = .nichtZugeordnet then some (zuordnung a)
  else if gruppe a < gruppe b then some (zuordnung a)
  else if gruppe b < gruppe a then some (zuordnung b)
  else if zuordnung a = zuordnung b then some (zuordnung a)
  else if tagA.lt tagB then some (zuordnung b)
  else if tagB.lt tagA then some (zuordnung a)
  else none

/-- Eine Alkoholfahrt geht der Kindersicherung vor, die Kindersicherung der Rotlichtfahrt; in derselben
    Gruppe entscheidet das spätere Delikt. -/
theorem fsg_13f_niedrigere_ziffer :
    massnahmeBeiZwei .kindersicherung .alkohol148 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      = some (.anordnen .nachschulung) ∧
    massnahmeBeiZwei (.rotlicht false) .kindersicherung ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      = some (.anordnen .kindersicherung) ∧
    massnahmeBeiZwei .gefahrgutTunnel (.technikOderLadung (.technikKraftfahrzeug true))
      ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = some (.anordnen .fahrsicherheitstraining) ∧
    massnahmeBeiZwei (.technikOderLadung (.technikKraftfahrzeug true)) .gefahrgutTunnel
      ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = some (.anordnen .ladungssicherung) ∧
    massnahmeBeiZwei .gefahrgutTunnel (.technikOderLadung (.technikKraftfahrzeug true))
      ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = none := by decide

/-- Der Anhänger ist vorgemerkt, § 13f ordnet ihm aber keine Maßnahme zu. -/
theorem fsg_anhaenger_ohne_massnahme :
    AustrianLawLean.FSG.Vormerkdelikte30a.istVormerkdelikt (.technikOderLadung true true) = true ∧
    zuordnung (.technikOderLadung .anhaenger) = .nichtZugeordnet := by decide

/-- § 13f ordnet keinem Delikt die Unterweisung in lebensrettenden Sofortmaßnahmen zu. -/
theorem fsg_sofortmassnahmen_nie_zugeordnet (a : Anlass) :
    zuordnung a ≠ .anordnen .sofortmassnahmen := by
  cases a with
  | technikOderLadung m =>
    cases m with
    | technikKraftfahrzeug k => cases k <;> decide
    | _ => decide
  | schutzweg m => cases m <;> decide
  | vorrang m => cases m <;> decide
  | rotlicht m => cases m <;> decide
  | _ => decide

/-! ## Umfang (§§ 13a, 13b, 13e FSG-DV) -/

/-- Unterrichtseinheiten zu 50 Minuten; für die Nachschulung und die Sofortmaßnahmen regeln die §§ 13a bis
    13e keine Zahl (`none`). `motorradGruppeBisVier`: Perfektionsfahrt mit dem Motorrad in einer Gruppe
    von bis zu vier (§ 13a Abs 3a).
@key 10012724/p13a/abs2/satz1
@key 10012724/p13a/abs2a/satz2
@key 10012724/p13a/abs3/satz1
@key 10012724/p13a/abs3a/s1/satz2
@key 10012724/p13a/abs3a/s1/satz3
@key 10012724/p13a/abs3a/s1/satz4
@key 10012724/p13a/abs5
@key 10012724/p13b/abs1/satz6
@key 10012724/p13e/abs1
@key 10012724/p13e/abs2/satz1
@key 10012724/p13e/abs4/satz1 -/
def unterrichtseinheiten (motorradGruppeBisVier : Bool) : Massnahme → Option Nat
  | .perfektionsfahrt => some (if motorradGruppeBisVier then 4 else 2)
  | .fahrsicherheitstraining => some 6
  | .ladungssicherung => some 8
  | .kindersicherung => some 4
  | .nachschulung | .sofortmassnahmen => none

/-- Höchste Gruppengröße, wo die Verordnung eine nennt. -/
def gruppeHoechstens : Massnahme → Option Nat
  | .fahrsicherheitstraining => some 12
  | .ladungssicherung => some 15
  | .kindersicherung => some 12
  | _ => none

/-- Kindersicherung vier Einheiten (200 Minuten), Ladungssicherung acht (400 Minuten), Fahrsicherheit sechs
    in Gruppen bis zwölf. -/
theorem fsg_massnahmen_umfang :
    unterrichtseinheiten false .kindersicherung = some 4 ∧
    unterrichtseinheiten false .ladungssicherung = some 8 ∧
    unterrichtseinheiten false .fahrsicherheitstraining = some 6 ∧
    unterrichtseinheiten false .perfektionsfahrt = some 2 ∧
    unterrichtseinheiten true .perfektionsfahrt = some 4 ∧
    gruppeHoechstens .ladungssicherung = some 15 := by decide

/-- Die Zuordnung des § 13f Abs 1 für alle Fälle, mit den Gruppen (Ziffern 1, 1a, 2, 3, 4) in der Reihenfolge
    des Abs 2. -/
theorem fsg_13f_tabelle :
    [Anlass.alkohol148, .alkohol204, .abstand, .kindersicherung, .schutzweg false, .schutzweg true,
      .vorrang true, .rotlicht true, .rotlicht false, .eisenbahnkreuzung, .verbot7e, .gefahrgutTunnel,
      .technikOderLadung .ladungKraftfahrzeug, .technikOderLadung (.technikKraftfahrzeug true),
      .technikOderLadung (.technikKraftfahrzeug false), .technikOderLadung .anhaenger,
      .pannenstreifen, .rettungsgasse].map zuordnung =
    [.anordnen .nachschulung, .anordnen .nachschulung, .anordnen .nachschulung,
      .anordnen .kindersicherung, .anordnen .perfektionsfahrt,
      .perfektionsfahrtOderFahrsicherheitstraining, .perfektionsfahrtOderFahrsicherheitstraining,
      .perfektionsfahrtOderFahrsicherheitstraining, .anordnen .perfektionsfahrt,
      .anordnen .perfektionsfahrt, .anordnen .ladungssicherung, .anordnen .ladungssicherung,
      .anordnen .ladungssicherung, .anordnen .fahrsicherheitstraining, .anordnen .perfektionsfahrt,
      .nichtZugeordnet, .anordnen .nachschulung, .anordnen .nachschulung] ∧
    [Anlass.alkohol148, .alkohol204, .abstand, .kindersicherung, .schutzweg true, .vorrang true,
      .rotlicht true, .eisenbahnkreuzung, .verbot7e, .gefahrgutTunnel,
      .technikOderLadung .anhaenger, .pannenstreifen, .rettungsgasse].map gruppe
      = [0, 0, 0, 1, 2, 2, 2, 2, 3, 3, 3, 4, 4] := by decide

/-- Ein Delikt ohne Zuordnung bleibt außer Betracht, gleich an welcher Stelle; bei gleicher Maßnahme oder
    klarer Gruppe kommt ein Ergebnis heraus. -/
theorem fsg_13f_zwei_delikte :
    massnahmeBeiZwei (.technikOderLadung .anhaenger) .kindersicherung ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      = some (.anordnen .kindersicherung) ∧
    massnahmeBeiZwei .kindersicherung (.technikOderLadung .anhaenger) ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      = some (.anordnen .kindersicherung) ∧
    massnahmeBeiZwei (.schutzweg true) .eisenbahnkreuzung ⟨2027, 2, 1⟩ ⟨2027, 1, 1⟩
      = some .perfektionsfahrtOderFahrsicherheitstraining ∧
    massnahmeBeiZwei .alkohol148 .kindersicherung ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      = some (.anordnen .nachschulung) ∧
    massnahmeBeiZwei .alkohol148 .alkohol204 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      = some (.anordnen .nachschulung) ∧
    massnahmeBeiZwei .eisenbahnkreuzung (.schutzweg true) ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩
      = some .perfektionsfahrtOderFahrsicherheitstraining := by decide

/-- Gruppengrößen nach §§ 13b und 13e. -/
theorem fsg_gruppengroessen :
    [Massnahme.nachschulung, .perfektionsfahrt, .fahrsicherheitstraining, .ladungssicherung,
      .sofortmassnahmen, .kindersicherung].map gruppeHoechstens
      = [none, none, some 12, some 15, none, some 12] := by decide

end AustrianLawLean.FSG.BesondereMassnahmen13a
