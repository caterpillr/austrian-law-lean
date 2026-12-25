import AustrianLawLean.TNG.Zahlung

/-!
# Teilzeitnutzungsgesetz 2011: Werbung und Werbe- oder Verkaufsveranstaltungen (§§ 3, 4, 18)

Fassung: RIS, TNG 2011 (Gesetzesnummer `20007145`), Fassung vom 25. Dezember 2026, CC BY 4.0: § 3 (`NOR40126616`),
§ 4 (`NOR40126617`), § 18 (`NOR40126631`), jeweils in Geltung seit 23. Februar 2011; der RIS-Abruf vom 25. Dezember 2026
führt für sie keine spätere Fassung.

**§ 3 TNG 2011:** Abs 1: „In jeder Werbung für einen in § 1 genannten Vertrag hat der Unternehmer anzugeben, dass die in
§ 5 genannten Informationen erhältlich sind und wo sie angefordert werden können.“ Abs 2: „Teilzeitnutzungs- und
Nutzungsvergünstigungsverträge dürfen nicht als Geldanlage beworben oder angeboten werden.“

**§ 4 TNG 2011:** Abs 1: „Wenn ein in § 1 genannter Vertrag einem Verbraucher auf einer Werbe- oder
Verkaufsveranstaltung persönlich angeboten werden soll, hat der Unternehmer in der Einladung den Geschäftszweck und die
Art der Veranstaltung deutlich darzulegen.“ Abs 2: „Im Rahmen einer solchen Veranstaltung müssen die in § 5 genannten
Informationen dem Verbraucher jederzeit zur Verfügung stehen.“

**§ 18 Abs 1 TNG 2011:** Z 1: „es bei der Werbung oder bei Werbe- oder Verkaufsveranstaltungen unterlässt, die in § 3
Abs. 1 und § 4 vorgeschriebenen Informationen und Hinweise zu geben“, Z 2: „Teilzeitnutzungs- und
Nutzungsvergünstigungsverträge entgegen § 3 Abs. 2 als Geldanlage bewirbt oder verkauft“; die Strafe ist eine
„Geldstrafe bis zu 1 450 Euro“, „sofern die Tat nicht den Tatbestand einer gerichtlich strafbaren Handlung erfüllt oder
nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“.

**Richtlinie 2008/122/EG** (CELEX `32008L0122`, Art 3 Abs 4, abgerufen am 25. Dezember 2026), Auslegungsbehelf: ‚Ein
Teilzeitnutzungsrecht oder ein langfristiges Urlaubsprodukt darf nicht als Investition vermarktet oder verkauft werden.‘

## Geltungsbeginn

§ 19 Abs 1 TNG 2011: Das Gesetz tritt mit 23. Februar 2011 in Kraft. Die Pflichten und Tatbestände nehmen den Tag der
Werbung bzw. der Veranstaltung und sagen für Tage davor nichts (`none` bzw. `vorGeltung`); `strafbarAbs1` verknüpft nur
schon beurteilte Wertungen und hat keinen Tag. *Lesart:* Maßgeblich ist der Tag der Handlung;
§ 19 Abs 1 Satz 2 knüpft die Anwendung an den Vertragsabschluss und sagt zur Werbung für einen erst später geschlossenen
Vertrag nichts.

## Lesarten

* **Verkaufen ist Anbieten:** § 3 Abs 2 verbietet das Bewerben und das Anbieten. Ein Verkauf als Geldanlage setzt nach
  dem Modell ein Angebot als Geldanlage voraus und ist deshalb verboten.
* **Angeboten, aber weder beworben noch verkauft:** § 3 Abs 2 verbietet es, § 18 Abs 1 Z 2 nennt nur „bewirbt oder
  verkauft“. Ob das bloße Angebot ein Bewerben ist, lässt das Modell offen.
* **Ohne Einladung** (etwa ein Stand, an dem Passanten angesprochen werden) hat § 4 Abs 1 nach seinem Wortlaut keinen
  Ort, an dem der Hinweis stünde; das Modell sagt `nichtGeregelt`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 3 Abs 2 („beworben oder angeboten“) und § 18 Abs 1 Z 2 („bewirbt oder verkauft“) nennen nicht dieselben Handlungen;
  die Richtlinie spricht von ‚vermarktet oder verkauft‘ (`geldanlage_angebot_allein`).

## Rechtsprechung

`judikatur "TNG 2011"` bei Justiz, Vfgh, Vwgh und Lvwg (nur Rechtssätze), abgerufen am 25. Dezember 2026: keine
Treffer. `judikatur "TNG"` (Justiz): RS0115410 (TNG 1997, siehe `TNG/Zahlung.lean`) und RS0111258 (§ 102 KO und § 2 TNG
1997); keiner betrifft die hier modellierten Bestimmungen.

## Befunde

* **Das Angebot als Geldanlage ist verboten, die Strafe dafür nicht sicher (`geldanlage_angebot_allein`).**
* **Tauschsystem- und Vermittlungsverträge nennt § 3 Abs 2 nicht (`geldanlage_andere_arten`).** Daraus folgt nicht, dass
  solche Werbung erlaubt ist.
* **Die Werbung braucht beide Angaben (`werbung_vollstaendig_gdw`):** dass es die Informationen gibt, und wo man sie
  anfordern kann.

## Nicht modelliert

* Die Verfolgungsverjährung (§ 31 VStG), das Verschulden und die Höhe der Strafe im Einzelfall.
* Lauterkeitsrecht (UWG) neben § 3.
* Ob ein Hinweis „deutlich“ ist und ob die Informationen „jederzeit“ zur Verfügung stehen: Wertungen (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 18 Abs 1 Z 1 und 2 (Abs 2 nicht hier) TNG 2011: Werbeangaben, Verbot der Werbung als Geldanlage, Verkaufsveranstaltung | `werbung_vollstaendig_gdw`, `geldanlage_angebot_allein`, `geldanlage_andere_arten`, `strafe_subsidiaer`

namespace AustrianLawLean.TNG.Werbung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TNG.Begriffe
open AustrianLawLean.TNG.Zahlung

/-- Ist das TNG 2011 am `stichtag` in Geltung (§ 19 Abs 1 Satz 1)? Die Schranke 2000 gehört zur Tageszählung
    (`Datum.toTag`), alle früheren Tage liegen vor dem Inkrafttreten. -/
def inGeltung (stichtag : Datum) : Bool :=
  decide (2000 ≤ stichtag.jahr) && decide (inkrafttreten.toTag ≤ stichtag.toTag)

/-- Der erste Tag der Geltung ist der 23. Februar 2011. -/
theorem geltung_grenze : inGeltung ⟨2011, 2, 22⟩ = false ∧ inGeltung ⟨2011, 2, 23⟩ = true ∧
    inGeltung ⟨1999, 12, 31⟩ = false := by decide

/-! ## Angaben in der Werbung (§ 3 Abs 1) -/

/-- Was in einer Werbung für einen Vertrag nach § 1 fehlen kann. -/
inductive WerbeMangel where
  /-- Es fehlt die Angabe, dass die Informationen nach § 5 erhältlich sind. -/
  | erhaeltlichFehlt
  /-- Es fehlt die Angabe, wo sie angefordert werden können. -/
  | stelleFehlt
  deriving DecidableEq, Repr

/-- § 3 Abs 1: die fehlenden Angaben einer Werbung; `none` vor dem 23. Februar 2011.

    @key 20007145/p3/abs1 -/
def werbeMaengel (tag : Datum) (nenntErhaeltlich nenntStelle : Bool) : Option (List WerbeMangel) :=
  if inGeltung tag then
    some ((if nenntErhaeltlich then [] else [.erhaeltlichFehlt]) ++ (if nenntStelle then [] else [.stelleFehlt]))
  else none

/-- **§ 3 Abs 1:** Ab dem 23. Februar 2011 ist die Werbung genau dann ohne Mangel nach § 3 Abs 1, wenn sie beide Angaben
    macht. -/
theorem werbung_vollstaendig_gdw (tag : Datum) (h : inGeltung tag = true) (e s : Bool) :
    werbeMaengel tag e s = some [] ↔ e = true ∧ s = true := by
  cases e <;> cases s <;> simp [werbeMaengel, h]

/-- Eine Werbung, die nur sagt, dass es Informationen gibt, aber nicht wo. -/
example : werbeMaengel ⟨2027, 3, 1⟩ true false = some [.stelleFehlt] ∧
    werbeMaengel ⟨2027, 3, 1⟩ false true = some [.erhaeltlichFehlt] ∧
    werbeMaengel ⟨2011, 2, 22⟩ false false = none := by decide

/-! ## Werbung als Geldanlage (§ 3 Abs 2) -/

/-- Was der Unternehmer mit der Bezeichnung als Geldanlage getan hat. -/
structure Geldanlage where
  /-- Er hat den Vertrag als Geldanlage beworben. -/
  beworben : Bool
  /-- Er hat ihn als Geldanlage angeboten. -/
  angeboten : Bool
  /-- Er hat ihn als Geldanlage verkauft. -/
  verkauft : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis zu § 3 Abs 2. -/
inductive Verbot where
  /-- Tag vor dem 23. Februar 2011. -/
  | vorGeltung
  /-- § 3 Abs 2 verbietet es. -/
  | verboten
  /-- § 3 Abs 2 verbietet es nicht; über andere Vorschriften ist nichts gesagt. -/
  | nichtAusAbs2
  deriving DecidableEq, Repr

/-- Nennt § 3 Abs 2 (und § 18 Abs 1 Z 2) diese Vertragsart? -/
def geldanlageArt : Vertragsart → Bool
  | .teilzeitnutzung | .nutzungsverguenstigung => true
  | .tauschsystem | .vermittlung => false

/-- § 3 Abs 2: Verbot, Teilzeitnutzungs- und Nutzungsvergünstigungsverträge als Geldanlage zu bewerben oder anzubieten;
    der Verkauf zählt nach der Lesart „Verkaufen ist Anbieten“ mit.

    @key 20007145/p3/abs2 -/
def geldanlageVerbot (tag : Datum) (art : Vertragsart) (g : Geldanlage) : Verbot :=
  if inGeltung tag then
    if geldanlageArt art && (g.beworben || g.angeboten || g.verkauft) then .verboten else .nichtAusAbs2
  else .vorGeltung

/-- § 18 Abs 1 Z 2: Ist der Tatbestand erfüllt? Er nennt „bewirbt oder verkauft“; beim bloßen Angebot offen. `none` vor
    dem 23. Februar 2011.

    @key 20007145/p18/abs1/z2 -/
def tatbestandZ2 (tag : Datum) (art : Vertragsart) (g : Geldanlage) : Option Wertung :=
  if inGeltung tag then
    some (if geldanlageArt art then
      if g.beworben || g.verkauft then .ja else if g.angeboten then .offen else .nein
    else .nein)
  else none

/-- **Befund:** Wer einen Teilzeitnutzungsvertrag nur als Geldanlage anbietet (nicht bewirbt, nicht verkauft), verstößt
    gegen § 3 Abs 2; ob § 18 Abs 1 Z 2 das bestraft, bleibt offen. -/
theorem geldanlage_angebot_allein :
    geldanlageVerbot ⟨2027, 3, 1⟩ .teilzeitnutzung ⟨false, true, false⟩ = .verboten ∧
    tatbestandZ2 ⟨2027, 3, 1⟩ .teilzeitnutzung ⟨false, true, false⟩ = some .offen := by decide

/-- **§ 3 Abs 2 nennt zwei Vertragsarten:** Für Tauschsystem- und Vermittlungsverträge folgt aus Abs 2 an keinem Tag ein
    Verbot, und § 18 Abs 1 Z 2 ist an keinem Tag seit dem Inkrafttreten erfüllt. -/
theorem geldanlage_andere_arten (tag : Datum) (art : Vertragsart) (h : geldanlageArt art = false) (g : Geldanlage) :
    geldanlageVerbot tag art g ≠ .verboten ∧ (inGeltung tag = true → tatbestandZ2 tag art g = some .nein) := by
  constructor
  · unfold geldanlageVerbot
    split <;> simp [h]
  · intro ht
    simp [tatbestandZ2, ht, h]

example : geldanlageVerbot ⟨2027, 3, 1⟩ .tauschsystem ⟨true, true, true⟩ = .nichtAusAbs2 ∧
    tatbestandZ2 ⟨2027, 3, 1⟩ .tauschsystem ⟨true, true, true⟩ = some .nein :=
  ⟨by decide, (geldanlage_andere_arten ⟨2027, 3, 1⟩ .tauschsystem rfl _).2 (by decide)⟩

/-- Bewerben und Verkaufen erfüllen Z 2; ohne jede Handlung ist er nicht erfüllt. -/
example : tatbestandZ2 ⟨2027, 3, 1⟩ .nutzungsverguenstigung ⟨true, false, false⟩ = some .ja ∧
    tatbestandZ2 ⟨2027, 3, 1⟩ .nutzungsverguenstigung ⟨false, false, true⟩ = some .ja ∧
    tatbestandZ2 ⟨2027, 3, 1⟩ .nutzungsverguenstigung ⟨false, false, false⟩ = some .nein ∧
    tatbestandZ2 ⟨2011, 2, 22⟩ .nutzungsverguenstigung ⟨true, true, true⟩ = none ∧
    geldanlageVerbot ⟨2027, 3, 1⟩ .teilzeitnutzung ⟨false, false, false⟩ = .nichtAusAbs2 ∧
    geldanlageVerbot ⟨2027, 3, 1⟩ .teilzeitnutzung ⟨false, false, true⟩ = .verboten ∧
    geldanlageVerbot ⟨2011, 2, 22⟩ .teilzeitnutzung ⟨true, true, true⟩ = .vorGeltung := by decide

/-! ## Werbe- oder Verkaufsveranstaltung (§ 4) -/

/-- Stand einer Pflicht aus § 4. -/
inductive Pflichtstand where
  /-- Tag vor dem 23. Februar 2011. -/
  | vorGeltung
  /-- Der Vertrag soll nicht persönlich angeboten werden: § 4 verlangt nichts. -/
  | keinePflicht
  /-- Ohne Einladung sagt § 4 Abs 1 nicht, wo der Hinweis stehen soll. -/
  | nichtGeregelt
  /-- Die Pflicht besteht; ob sie erfüllt ist, sagt die Wertung. -/
  | erfuellt (w : Wertung)
  deriving DecidableEq, Repr

/-- Was die Einladung darlegt. -/
structure Einladung where
  /-- Ist der Geschäftszweck deutlich dargelegt? -/
  zweck : Wertung
  /-- Ist die Art der Veranstaltung deutlich dargelegt? -/
  art : Wertung
  deriving DecidableEq, Repr

/-- § 4 Abs 1: die Pflicht zum Hinweis in der Einladung. `aufVeranstaltungAnzubieten`: Der Vertrag soll einem Verbraucher
    auf einer Werbe- oder Verkaufsveranstaltung persönlich angeboten werden.

    @key 20007145/p4/abs1 -/
def einladungsPflicht (tag : Datum) (aufVeranstaltungAnzubieten : Bool) : Option Einladung → Pflichtstand :=
  fun e =>
    if inGeltung tag then
      if aufVeranstaltungAnzubieten then
        match e with
        | none => .nichtGeregelt
        | some e => .erfuellt (und e.zweck e.art)
      else .keinePflicht
    else .vorGeltung

/-- § 4 Abs 2: Die Informationen nach § 5 stehen während der Veranstaltung jederzeit zur Verfügung.

    @key 20007145/p4/abs2 -/
def informationsPflicht (tag : Datum) (aufVeranstaltungAnzubieten : Bool) (jederzeit : Wertung) : Pflichtstand :=
  if inGeltung tag then
    if aufVeranstaltungAnzubieten then .erfuellt jederzeit else .keinePflicht
  else .vorGeltung

/-- **Beide Angaben der Einladung sind nötig:** Fehlt der Geschäftszweck, ist die Pflicht nicht erfüllt, gleich wie die
    Art dargelegt ist, und umgekehrt. -/
theorem einladung_beide (tag : Datum) (h : inGeltung tag = true) (w : Wertung) :
    einladungsPflicht tag true (some ⟨.nein, w⟩) = .erfuellt .nein ∧
    einladungsPflicht tag true (some ⟨w, .nein⟩) = .erfuellt .nein := by
  cases w <;> simp [einladungsPflicht, h, und]

example : einladungsPflicht ⟨2027, 6, 1⟩ true (some ⟨.ja, .ja⟩) = .erfuellt .ja ∧
    einladungsPflicht ⟨2027, 6, 1⟩ true (some ⟨.ja, .offen⟩) = .erfuellt .offen ∧
    einladungsPflicht ⟨2027, 6, 1⟩ true (some ⟨.nein, .ja⟩) = .erfuellt .nein ∧
    einladungsPflicht ⟨2027, 6, 1⟩ true none = .nichtGeregelt ∧
    einladungsPflicht ⟨2027, 6, 1⟩ false none = .keinePflicht ∧
    einladungsPflicht ⟨2011, 2, 22⟩ true none = .vorGeltung ∧
    informationsPflicht ⟨2027, 6, 1⟩ true .nein = .erfuellt .nein ∧
    informationsPflicht ⟨2027, 6, 1⟩ false .nein = .keinePflicht ∧
    informationsPflicht ⟨2011, 2, 22⟩ true .ja = .vorGeltung := by decide

/-! ## Strafe (§ 18 Abs 1 Z 1 und 2) -/

/-- Ist eine Pflicht aus § 4 unterlassen? Ohne Einladung offen. -/
def Pflichtstand.unterlassen : Pflichtstand → Wertung
  | .erfuellt w => nicht w
  | .nichtGeregelt => .offen
  | .keinePflicht | .vorGeltung => .nein

/-- § 18 Abs 1 Z 1: Wurde es unterlassen, die in § 3 Abs 1 und § 4 vorgeschriebenen Informationen und Hinweise zu geben?
    `einladung` und `information` sind die Ergebnisse von `einladungsPflicht` und `informationsPflicht`.
    Angenommen ist für `nenntErhaeltlich` und `nenntStelle`, dass es eine Werbung gibt (§ 3 Abs 1); bei einer
    Veranstaltung ohne Werbung sind beide `true` zu setzen.

    @key 20007145/p18/abs1/z1 -/
def tatbestandZ1 (tag : Datum) (nenntErhaeltlich nenntStelle : Bool) (einladung information : Pflichtstand) :
    Option Wertung :=
  if inGeltung tag then
    some (oder (ofBool (!nenntErhaeltlich || !nenntStelle)) (oder einladung.unterlassen information.unterlassen))
  else none

example : tatbestandZ1 ⟨2027, 6, 1⟩ true true .keinePflicht .keinePflicht = some .nein ∧
    tatbestandZ1 ⟨2027, 6, 1⟩ true false .keinePflicht .keinePflicht = some .ja ∧
    tatbestandZ1 ⟨2027, 6, 1⟩ false true .keinePflicht .keinePflicht = some .ja ∧
    tatbestandZ1 ⟨2027, 6, 1⟩ true true (.erfuellt .nein) (.erfuellt .ja) = some .ja ∧
    tatbestandZ1 ⟨2027, 6, 1⟩ true true (.erfuellt .ja) (.erfuellt .nein) = some .ja ∧
    tatbestandZ1 ⟨2027, 6, 1⟩ true true .nichtGeregelt (.erfuellt .ja) = some .offen ∧
    tatbestandZ1 ⟨2011, 2, 22⟩ false false .vorGeltung .vorGeltung = none := by decide

/-- § 18 Abs 1 Schlussteil: Ist die Tat nach § 18 strafbar? Nur wenn der Tatbestand erfüllt ist, die Tat keine gerichtlich
    strafbare Handlung ist und keine andere Verwaltungsvorschrift sie strenger bestraft. Die Tatbestände des Abs 2 haben
    denselben Vorbehalt, stehen aber nicht in diesem Modul.

    @key 20007145/p18/abs1/satz1
    @key 20007145/p18/abs1/s1
    @nicht-modelliert 20007145/p18/abs2: Höchstbetrag in `TNG/Zahlung.lean`; die Tatbestände knüpfen an §§ 11 und 12 und
    werden nicht gerechnet. -/
def strafbarAbs1 (tatbestand gerichtlichStrafbar strengerBedroht : Wertung) : Wertung :=
  und tatbestand (und (nicht gerichtlichStrafbar) (nicht strengerBedroht))

/-- **Subsidiarität:** Ist die Tat gerichtlich strafbar oder anderswo strenger bedroht, ist sie nach § 18 nicht strafbar,
    gleich wie der Tatbestand des § 18 steht. -/
theorem strafe_subsidiaer (t x : Wertung) :
    strafbarAbs1 t .ja x = .nein ∧ strafbarAbs1 t x .ja = .nein := by
  cases t <;> cases x <;> decide

/-- Die Strafbarkeit ist monoton in den drei Wertungen: Wird eine offene Wertung entschieden, ändert sich ein schon
    bestimmtes Ergebnis nicht. -/
theorem strafbar_monoton_tng {t t' g g' s s' : Wertung} (ht : t ⊑ t') (hg : g ⊑ g') (hs : s ⊑ s') :
    strafbarAbs1 t g s ⊑ strafbarAbs1 t' g' s' :=
  und_mono ht (und_mono (nicht_mono hg) (nicht_mono hs))

/-- Höchststrafe für Verstöße gegen §§ 3 und 4: der Rahmen des § 18 Abs 1. -/
theorem hoechststrafe_werbung : hoechststrafeEuro .informationspflicht = 1450 := hoechststrafe_wortlaut.1

/-- Werbung ohne Stelle, keine andere Strafnorm: strafbar; bei gerichtlicher Strafbarkeit nicht. -/
example : strafbarAbs1 .ja .nein .nein = .ja ∧ strafbarAbs1 .ja .ja .nein = .nein ∧
    strafbarAbs1 .ja .offen .nein = .offen := by decide

example : (tatbestandZ2 ⟨2027, 3, 1⟩ .teilzeitnutzung ⟨true, true, false⟩).map (strafbarAbs1 · .nein .nein) =
    some .ja := by decide

end AustrianLawLean.TNG.Werbung
