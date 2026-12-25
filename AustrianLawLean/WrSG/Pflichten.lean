import AustrianLawLean.WrSG.Sammlung

/-!
# Wiener Sammlungsgesetz: Ausnahmen, Inhalt der Bewilligung, Sammelunterlagen, Zurückweisung und Strafen (§§ 4 bis 8 WrSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Fassung vom 25. Dezember 2026, CC BY 4.0. Wiener Sammlungsgesetz, LGBl. Nr. 16/1946,
Gesetzesnummer `20000159`: § 4 (`LWI40003081`, seit 30. 7. 1999), § 5 (`LWI40003082`, seit 30. 7. 1999), § 6 (`LWI40009757`, seit
16. 4. 2014), § 7 (`LWI40009758`, seit 16. 4. 2014), § 8 (`LWI40009759`, seit 16. 4. 2014).

Zitate (wörtlich, mit […] gekürzt):
* **§ 4 Abs 5** (`LWI40003081`): „Wird eine Sammlung bewilligt, deren Erträgnis unter mehrere Beteiligte aufgeteilt werden soll, so ist
  der Aufteilungsplan im Bewilligungsbescheide anzugeben.“
* **§ 5 Abs 1** (`LWI40003082`): „Personen, die nicht vertrauenswürdig sind, ist die Legitimation zu verweigern.“
* **§ 6 Abs 4** (`LWI40009757`): „Ansuchen um Bewilligung von Sammlungen, deren Veranstalter den in früheren Bewilligungen
  vorgeschriebenen Bedingungen nicht entsprochen haben, können ohne weiteres Verfahren zurückgewiesen werden.“
* **§ 7** (`LWI40009758`): „Einer Bewilligung bedürfen nicht: 1. Sammlungen in den der Religionsausübung gewidmeten Räumen von
  gesetzlich anerkannten Kirchen und Religionsgesellschaften sowie staatlich eingetragenen religiösen Bekenntnisgemeinschaften; 2.
  Sammlungen, die in außerordentlichen Notständen vom Bürgermeister angeordnet werden; 3. Sammlungen für einen wohltätigen Zweck unter
  den Teilnehmern einer Veranstaltung, sofern die Veranstaltung in einem anderen Personen nicht zugänglichem Raume stattfindet; 4.
  herkömmliche Sammlungen durch Angehörige eines Betriebes bei den dort Beschäftigten; 5. herkömmliche Sammlungen unter den Parteien
  eines Wohnhauses in Angelegenheiten der Hausbewohner; 6. die Werbung von nach den Vereinsstatuten mit Rechten und Pflichten
  ausgestatteten Vereinsmitgliedern.“
* **§ 8 Abs 1 Z 3** (`LWI40009759`): „versucht, durch unwahre Angaben die Bewilligung zu einer öffentlichen Sammlung zu erlangen,“
* **§ 8 Abs 1** (`LWI40009759`): „begeht eine Verwaltungsübertretung und ist, sofern keine gerichtlich strafbare Handlung vorliegt,
  vom Magistrat mit einer Geldstrafe bis zu 2 100 Euro zu bestrafen. Neben der Geldstrafe kann der Verfall des Erlöses der unbefugten
  Sammlung ausgesprochen werden.“

## Geltungsbeginn

Jede Funktion mit Datum antwortet vor dem Geltungsbeginn der verwendeten Fassung nicht (`none`): §§ 4 und 5 seit 30. 7. 1999,
§§ 6 bis 8 seit 16. 4. 2014 (RIS-Metadaten). Frühere Fassungen sind nicht modelliert.

## Rechtsprechung

VGW 28. 1. 2015, VGW-001/003/25424/2014 (zu § 8 Abs 1 Z 1 und § 2 Abs 1) steht in `WrSG.Sammlung`; zu den hier modellierten
Ausnahmen, Unterlagen und zur Zurückweisung ist im RIS keine Entscheidung verzeichnet (Suchwort ‚Sammlungsgesetz‘, 25. Dezember 2026).

## Befunde

* `wr_teilnahme_strafbar`: Strafbar ist auch, wer an einer unbewilligten Sammlung teilnimmt oder mitwirkt (§ 8 Abs 1 Z 2), nicht nur
  der Veranstalter.
* `wr_versuch_nur_erschleichen`: Ein allgemeiner Versuch ist nicht angeordnet; nur der Versuch, die Bewilligung durch unwahre Angaben
  zu erlangen, ist selbst ein Tatbestand (Z 3).
* `wr_gericht_geht_vor`: Liegt eine gerichtlich strafbare Handlung vor, gibt es keine Verwaltungsstrafe nach Abs 1.

## Nicht modelliert

* § 4 Abs 1 bis 4 (Festsetzungen zu Form, Zweck, Zeit, Ort, Entlohnung), § 4 Abs 5 außer dem Aufteilungsplan, § 5 Abs 4.
* § 5 Abs 1 Satz 2 (Lichtbild) und Satz 4 (Widerruf der Legitimation), § 8 Abs 3 (selbständiger Verfall).
* § 9 (eigener Wirkungsbereich) und § 10 (Inkrafttreten). § 6 Abs 1 bis 3 und § 2 in `WrSG.Sammlung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4 bis 8 Wr. Sammlungsgesetz (Ausnahmen, Unterlagen, Zurückweisung, Strafen) | `wr_ausnahme_befreit`, `wr_ein_beteiligter_kein_plan`

namespace AustrianLawLean.WrSG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Sammlungsrecht
open AustrianLawLean.WrSG.Sammlung (Sammlung Form verbotRegel)

/-! ## Ausnahmen (§ 7) -/

inductive Ausnahme where
  /-- Z 1: in Räumen der Religionsausübung anerkannter Kirchen, Religionsgesellschaften oder eingetragener
      Bekenntnisgemeinschaften -/
  | religionsraum (anerkanntOderEingetragen inKultraeumen : Bool)
  /-- Z 2: in außerordentlichen Notständen vom Bürgermeister angeordnet -/
  | notstand (ausserordentlich vomBuergermeisterAngeordnet : Bool)
  /-- Z 3: wohltätiger Zweck, unter den Teilnehmern, in einem anderen nicht zugänglichen Raum -/
  | veranstaltung (wohltaetig unterTeilnehmern raumNichtZugaenglich : Bool)
  /-- Z 4: herkömmlich, Betriebsangehörige bei den Beschäftigten -/
  | betrieb (angehoerige beiBeschaeftigten : Bool) (herkoemmlich : Wertung)
  /-- Z 5: herkömmlich, unter Parteien eines Wohnhauses in Angelegenheiten der Hausbewohner -/
  | wohnhaus (unterParteien hausangelegenheiten : Bool) (herkoemmlich : Wertung)
  /-- Z 6: Werbung von Vereinsmitgliedern mit Rechten und Pflichten -/
  | mitgliederwerbung (mitRechtenUndPflichten : Bool)

def ausnahmeRegel : Ausnahme → Wertung
  | .religionsraum a r => Wertung.ofBool (a && r)
  | .notstand a o => Wertung.ofBool (a && o)
  | .veranstaltung w u r => Wertung.ofBool (w && u && r)
  | .betrieb a b h => Wertung.und (Wertung.ofBool (a && b)) h
  | .wohnhaus p h w => Wertung.und (Wertung.ofBool (p && h)) w
  | .mitgliederwerbung m => Wertung.ofBool m

/-- § 7 am Stichtag `stichtag` (Fassung seit 16. 4. 2014). -/
def ausnahme (stichtag : Datum) (a : Ausnahme) : Option Wertung := abGeltung ⟨2014, 4, 16⟩ stichtag (ausnahmeRegel a)

/-- Außerhalb der Kultusräume greift Z 1 auch für eine anerkannte Kirche nicht. -/
theorem wr_religionsraum_nur_im_raum (a : Bool) : ausnahmeRegel (.religionsraum a false) = .nein := by
  cases a <;> rfl

/-- Die Ausnahme steht im Grundmodul als `ausgenommen`: Greift sie, braucht es keine Bewilligung. -/
theorem wr_ausnahme_befreit (a : Ausnahme) (h : ausnahmeRegel a = .ja) (bew offen : Bool) (f : Form) :
    verbotRegel ⟨true, ausnahmeRegel a == .ja, bew, f, offen⟩ = .ja := by
  rw [h]; cases bew <;> cases offen <;> rfl

example : ausnahmeRegel (.religionsraum true true) = .ja ∧ ausnahmeRegel (.notstand true false) = .nein ∧
    ausnahmeRegel (.veranstaltung true true true) = .ja ∧ ausnahmeRegel (.veranstaltung true true false) = .nein ∧
    ausnahmeRegel (.betrieb true true .offen) = .offen ∧ ausnahmeRegel (.wohnhaus true true .ja) = .ja ∧
    ausnahmeRegel (.wohnhaus true false .ja) = .nein ∧ ausnahmeRegel (.mitgliederwerbung true) = .ja ∧
    ausnahme ⟨2014, 4, 15⟩ (.mitgliederwerbung true) = none ∧ ausnahme ⟨2014, 4, 16⟩ (.mitgliederwerbung true) = some .ja := by
  decide

/-! ## Bewilligung und Unterlagen (§ 4 Abs 5, § 5) -/

/-- § 4 Abs 5: Soll der Erlös mehreren Beteiligten zukommen, gehört der Aufteilungsplan in den Bescheid. -/
def aufteilungsplanFehlt (mehrereBeteiligte imBescheid : Bool) : Bool := mehrereBeteiligte && !imBescheid

theorem wr_ein_beteiligter_kein_plan (b : Bool) : aufteilungsplanFehlt false b = false := rfl

example : aufteilungsplanFehlt true false = true ∧ aufteilungsplanFehlt true true = false := by decide

/-- § 5 Abs 1: Nicht Vertrauenswürdigen ist die Legitimation zu verweigern; die Vertrauenswürdigkeit ist eine Wertung. -/
def legitimationZuVerweigern (vertrauenswuerdig : Wertung) : Wertung := Wertung.nicht vertrauenswuerdig

/-- § 5 Abs 1 am Stichtag `stichtag` (seit 30. 7. 1999). -/
def legitimation (stichtag : Datum) (v : Wertung) : Option Wertung := abGeltung ⟨1999, 7, 30⟩ stichtag (legitimationZuVerweigern v)

/-- § 5 Abs 2 und 3: Büchsen sind amtlich zu kennzeichnen, Bogen, Bücher und Listen nach amtlichem Muster mit Vermerk und
    fortlaufenden Nummern. -/
structure Unterlagen where
  buechsen : Bool
  buechsenGekennzeichnet : Bool
  listen : Bool
  amtlichesMuster : Bool
  vermerkBestaetigt : Bool
  nummern : Bool

def unterlagenErfuellt (u : Unterlagen) : Bool :=
  (!u.buechsen || u.buechsenGekennzeichnet) && (!u.listen || (u.amtlichesMuster && u.vermerkBestaetigt && u.nummern))

/-- Nicht nummerierte Listen genügen nie. -/
theorem wr_listen_ohne_nummern (u : Unterlagen) (h1 : u.listen = true) (h2 : u.nummern = false) :
    unterlagenErfuellt u = false := by
  simp [unterlagenErfuellt, h1, h2]

example : unterlagenErfuellt ⟨true, false, false, false, false, false⟩ = false ∧
    unterlagenErfuellt ⟨true, true, true, true, true, true⟩ = true ∧ legitimation ⟨1999, 7, 30⟩ .nein = some .ja ∧
    legitimation ⟨1999, 7, 29⟩ .nein = none ∧ legitimationZuVerweigern .offen = .offen := by decide

/-! ## Zurückweisung (§ 6 Abs 4) -/

inductive Zurueckweisung where
  /-- Das Ansuchen kann ohne weiteres Verfahren zurückgewiesen werden (Ermessen). -/
  | ermessen
  /-- Kein Grund nach § 6 Abs 4; andere Bestimmungen sind damit nicht geprüft. -/
  | keinGrund
  deriving DecidableEq, Repr

def zurueckweisungRegel (fruehereBedingungenNichtErfuellt : Bool) : Zurueckweisung :=
  if fruehereBedingungenNichtErfuellt then .ermessen else .keinGrund

/-- § 6 Abs 4 am Stichtag `stichtag` (seit 16. 4. 2014). -/
def zurueckweisung (stichtag : Datum) (v : Bool) : Option Zurueckweisung := abGeltung ⟨2014, 4, 16⟩ stichtag (zurueckweisungRegel v)

example : zurueckweisung ⟨2014, 4, 16⟩ true = some .ermessen ∧ zurueckweisung ⟨2014, 4, 15⟩ true = none ∧
    zurueckweisung ⟨2027, 1, 4⟩ false = some .keinGrund := by decide

/-! ## Strafen (§ 8) -/

/-- Die Tatbestände der Abs 1 Z 1 bis 6 und 4a sowie Abs 2. -/
inductive Verstoss where
  | veranstaltenOhneBewilligung
  | teilnehmenOderMitwirken
  | erschleichenVersucht
  | bewilligungUeberschritten
  | einsichtOderAuskunftVerweigert
  | vereinswerbungZumSchein
  | anordnungenUebertreten
  | irrefuehrung
  deriving DecidableEq, Repr

structure Ahndung where
  geldstrafeMaxCent : Nat
  verfallMoeglich : Bool
  deriving DecidableEq, Repr

inductive Folge where
  | strafbar (a : Ahndung)
  /-- gerichtlich strafbare Handlung: keine Verwaltungsstrafe nach Abs 1 -/
  | gerichtlichStrafbar
  /-- Versuch eines anderen Tatbestands: nach § 8 Abs 1 VStG ohne ausdrückliche Anordnung straflos -/
  | versuchStraflos
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2. `unbefugteSammlung`: es gibt den Erlös einer unbefugten Sammlung, dessen Verfall möglich ist. Die
    Subsidiarität (‚sofern keine gerichtlich strafbare Handlung vorliegt‘) steht in Abs 1; Abs 2 nennt die ‚unbeschadet einer
    strafgerichtlichen Verfolgung‘ und bleibt daneben. -/
def strafRegel (v : Verstoss) (versuch gerichtlichStrafbar unbefugteSammlung : Bool) : Folge :=
  if versuch && v != .erschleichenVersucht then .versuchStraflos
  else if gerichtlichStrafbar && v != .irrefuehrung then .gerichtlichStrafbar
  else .strafbar ⟨210000, unbefugteSammlung⟩

/-- § 8 am Stichtag `stichtag` (Fassung seit 16. 4. 2014). -/
def strafe (stichtag : Datum) (v : Verstoss) (versuch g u : Bool) : Option Folge :=
  abGeltung ⟨2014, 4, 16⟩ stichtag (strafRegel v versuch g u)

/-- Befund `wr_teilnahme_strafbar`: Die Teilnahme an einer unbewilligten Sammlung ist mit derselben Höchststrafe bedroht wie das
    Veranstalten. Folgt unmittelbar aus der Definition. -/
theorem wr_teilnahme_strafbar (u : Bool) :
    strafRegel .teilnehmenOderMitwirken false false u = strafRegel .veranstaltenOhneBewilligung false false u ∧
    strafRegel .teilnehmenOderMitwirken false false u = .strafbar ⟨210000, u⟩ := by
  cases u <;> decide

/-- Befund `wr_versuch_nur_erschleichen` (ausgewiesen, folgt aus der Definition): Der Versuch als solcher ist straflos;
    der Tatbestand der Z 3 ist selbst der Versuch, die Bewilligung zu erschleichen, und bleibt deshalb strafbar. -/
theorem wr_versuch_nur_erschleichen (v : Verstoss) (hv : v ≠ .erschleichenVersucht) (g u : Bool) :
    strafRegel v true g u = .versuchStraflos ∧
    strafRegel .erschleichenVersucht true false u = .strafbar ⟨210000, u⟩ := by
  cases v <;> cases g <;> cases u <;> first | exact absurd rfl hv | decide

/-- Befund `wr_gericht_geht_vor` (ausgewiesen): Außer bei Abs 2 tritt die Verwaltungsstrafe hinter die gerichtliche zurück. -/
theorem wr_gericht_geht_vor (v : Verstoss) (hv : v ≠ .irrefuehrung) (u : Bool) :
    strafRegel v false true u = .gerichtlichStrafbar := by
  cases v <;> simp_all [strafRegel]

example : strafe ⟨2014, 4, 16⟩ .bewilligungUeberschritten false false false = some (.strafbar ⟨210000, false⟩) ∧
    strafe ⟨2014, 4, 15⟩ .bewilligungUeberschritten false false false = none ∧
    strafe ⟨2027, 1, 4⟩ .irrefuehrung false true true = some (.strafbar ⟨210000, true⟩) := by decide

end AustrianLawLean.WrSG.Pflichten
