import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Befähigungen: medizinische Tauglichkeit, Zulassung zur Prüfung und Verlängerung (§§ 131, 133, 137, 147 und 152 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 29. Dezember 2026. § 131 (`NOR40240209`),
§ 133 (`NOR40240211`), § 137 (`NOR40270572`), § 147 (`NOR40240232`), § 152 (`NOR40270575`). CC BY 4.0, Quelle:
Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 131 Abs 3:** „sind sachverständige Ärztinnen bzw. sachverständige Ärzte auf die Dauer von höchstens fünf Jahren zu
  bestellen.“
* **§ 133 Abs 3:** „ein Anspruch auf Zulassung zur Prüfung für Befähigungszeugnisse, ausgenommen Befähigungszeugnisse für
  Sachkundige, nur dann, wenn die Person, die sich darum bewirbt, noch kein entsprechendes Befähigungszeugnis besitzt.“
* **§ 137 Abs 2:** „Die Gültigkeit von Befähigungszeugnissen, die durch Zeitablauf ihre Gültigkeit verloren haben, kann ebenso
  unter den Voraussetzungen des Abs. 1 in Form der Ausstellung von neuen Zeugnissen verlängert werden.“
* **§ 152 Abs 1:** „über Antrag durch Vorlage des in § 147 Abs. 2 Z 2 genannten Nachweises verlängert werden. Dies gilt auch für
  Befähigungsausweise, die ihre Gültigkeit durch Zeitablauf verloren haben.“

## Geltungsbeginn

Jede Funktion rechnet ab dem Beginn der zitierten Fassung (`gueltigAb131`, `gueltigAb133`, `gueltigAb137`, `gueltigAb147`,
`gueltigAb152`) und gibt davor `none`.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (RIS-Rechtssätze, Norm ‚SchFG § 137‘ und ‚SchFG § 152‘, VwGH und Justiz): keine Treffer. Zu §§ 131, 133 und 147
ebenso keine Treffer.

## Frühere Fassungen

Bis 23. Juli 2025 hatte § 137 keinen Absatz über abgelaufene Zeugnisse, und § 152 Abs 1 verlangte einen ‚rechtzeitig vor Ablauf
der Gültigkeit gestellten Antrag‘. Für Anträge aus dieser Zeit sagt das Modell nichts (`none`).

**Räumlich:** Der 7. Teil gilt nach Maßgabe des § 116; für den Bodensee und den Alten Rhein gilt von ihm nur, was § 1 Abs 4 nennt. Die
Funktionen setzen ein erfasstes Gewässer voraus.

## Befunde

* **Für sonstige Befähigungsausweise genügt der Nachweis der geistigen und körperlichen Eignung** (§ 152 Abs 1), für
  Sachkundige dagegen Fahrpraxis und Befähigung statt der medizinischen Tauglichkeit (§ 137 Abs 1 Z 2).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Die besondere Berechtigung zum Führen von Fahrzeugen mit Flüssigerdgas (§ 120 Abs 1 Z 4) nimmt § 137 Abs 1 Z 1 aus; Z 2 nennt die
  Unionsbefähigungszeugnisse für Sachkundige für Flüssigerdgas, die nach § 130 Abs 1 Z 2 auch zum Führen eines solchen Fahrzeugs
  qualifizieren. Ob die besondere Berechtigung über Z 2 verlängert wird oder ob dafür nichts gesagt ist, lässt der Text offen: Das
  Modell sagt `offen`.

**Annahmen und Lesarten:** (1) Ob ein Anspruch auf Zulassung zur Prüfung besteht, hängt außer von den geprüften Voraussetzungen
von den näheren Bestimmungen der Verordnung ab; sind alle genannten Voraussetzungen erfüllt, sagt das Modell daher
`nichtsImWegNachDiesenAbsaetzen`, nicht „Anspruch“. (2) Die Zeugnisart ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10012703/p131/abs1: Pflicht zum Nachweis bei der Beantragung; das Zeugnis ist Eingabe
  (`Voraussetzungen.tauglichkeit`), eine Rechtsfolge eigener Art rechnet das Modell nicht.
* @nicht-modelliert 10012703/p131/abs4: Voraussetzungen für die Bestellung sachverständiger Ärztinnen und Ärzte (Kriterien nach
  Verordnung); `widerrufBestellung` rechnet nur den Widerruf.
* @nicht-modelliert 10012703/p131/abs6: Verordnungsermächtigung.
* @nicht-modelliert 10012703/p152/abs2: Die Verlängerung erfolgt durch einen neuen Ausweis gegen Rückgabe des befristeten; dabei wird
  nichts gerechnet.
* @nicht-modelliert 10012703/p133/abs1: Antragsform.
* @nicht-modelliert 10012703/p147/abs1: Antragsform.
* Die Prüfung selbst (§§ 134, 148), die Zulassung von Ausbildungsprogrammen (§ 132), die Prüfungsorgane (§§ 135, 150) und die
  Verzeichnisse (§§ 138, 153).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 131, 133 Abs 3 und 4, 137, 147 Abs 3 und 4, 152 SchFG | `verlaengerung_nachweise`, `zulassung_nur_ohne_zeugnis`

namespace AustrianLawLean.SchFG.Tauglichkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Ab hier gilt die zitierte Fassung des § 131. -/
def gueltigAb131 : Datum := ⟨2022, 1, 17⟩

/-- Ab hier gilt die zitierte Fassung des § 133. -/
def gueltigAb133 : Datum := ⟨2022, 1, 17⟩

/-- Ab hier gilt die zitierte Fassung des § 137. -/
def gueltigAb137 : Datum := ⟨2025, 7, 24⟩

/-- Ab hier gilt die zitierte Fassung des § 147. -/
def gueltigAb147 : Datum := ⟨2022, 1, 17⟩

/-- Ab hier gilt die zitierte Fassung des § 152. -/
def gueltigAb152 : Datum := ⟨2025, 7, 24⟩

/-! ## Medizinische Tauglichkeit (§ 131) -/

/-- Wer nach § 131 Abs 2 eine neuerliche Tauglichkeitsprüfung verlangen kann. -/
inductive Auffordernde where
  | arbeitgeber
  | schiffsfuehrer
  | behoerde
  | sonst
  deriving DecidableEq, Repr

/-- § 131 Abs 1 und 2 SchFG: Muss ein Mitglied der Decksmannschaft seine medizinische Tauglichkeit erneut durch ein ärztliches
Zeugnis nachweisen? Arbeitgeber, Schiffsführer und Behörde können dazu auffordern, wenn objektive Gründe auf fehlende
Tauglichkeit hindeuten. `objektiveGruende` ist eine Wertung. `some .ja`: die Aufforderung ist gedeckt. `none` vor der zitierten
Fassung.
@key 10012703/p131/abs2 -/
def aufforderungGedeckt (stichtag : Datum) (wer : Auffordernde) (objektiveGruende : Wertung) : Option Wertung :=
  if Datum.lt stichtag gueltigAb131 then none
  else some (Wertung.und (Wertung.ofBool (decide (wer ≠ .sonst))) objektiveGruende)

/-- § 131 Abs 2: Nur die drei genannten Stellen, und nur mit objektiven Gründen. -/
theorem aufforderung_grenzen :
    aufforderungGedeckt ⟨2026, 7, 1⟩ .arbeitgeber .ja = some .ja ∧
    aufforderungGedeckt ⟨2026, 7, 1⟩ .schiffsfuehrer .ja = some .ja ∧
    aufforderungGedeckt ⟨2026, 7, 1⟩ .behoerde .nein = some .nein ∧
    aufforderungGedeckt ⟨2026, 7, 1⟩ .behoerde .offen = some .offen ∧
    aufforderungGedeckt ⟨2026, 7, 1⟩ .sonst .ja = some .nein := by decide

/-- § 131 Abs 3 SchFG: Darf eine sachverständige Ärztin oder ein sachverständiger Arzt für diese Dauer bestellt werden? Höchstens
fünf Jahre, gerechnet vom Bestelltag (Lesart: bis zum fünften Jahrestag). `none` vor der zitierten Fassung.
@key 10012703/p131/abs3 -/
def bestellungZulaessig (von bis : Datum) : Option Bool :=
  if Datum.lt von gueltigAb131 then none else some (Datum.le bis (von.plusJahre 5))

/-- § 131 Abs 3: Fünf Jahre sind zulässig, ein Tag mehr nicht. -/
theorem schfg_bestellung_grenzen :
    bestellungZulaessig ⟨2026, 7, 1⟩ ⟨2031, 7, 1⟩ = some true ∧
    bestellungZulaessig ⟨2026, 7, 1⟩ ⟨2031, 7, 2⟩ = some false := by decide

/-- § 131 Abs 5 SchFG: Die Bestellung ist zu widerrufen, wenn eines der Kriterien des Abs 4 wegfällt (vertrauenswürdig,
EWR-Staatsangehörigkeit, Anforderungskriterien). Lesart: ‚Kriterien des Abs 4‘ umfasst alle drei; die Gegenlesart meint nur die
Anforderungskriterien.
@key 10012703/p131/abs5 -/
def widerrufBestellung (stichtag : Datum) (vertrauenswuerdig : Wertung) (ewrStaatsangehoerig : Bool) (kriterienErfuellt : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag gueltigAb131 then none
  else some (Wertung.nicht (Wertung.und vertrauenswuerdig (Wertung.und (Wertung.ofBool ewrStaatsangehoerig) kriterienErfuellt)))

/-- § 131 Abs 5: Jeder Wegfall genügt. -/
theorem widerruf_bestellung :
    widerrufBestellung ⟨2026, 7, 1⟩ .ja true .ja = some .nein ∧
    widerrufBestellung ⟨2026, 7, 1⟩ .nein true .ja = some .ja ∧
    widerrufBestellung ⟨2026, 7, 1⟩ .ja false .ja = some .ja ∧
    widerrufBestellung ⟨2026, 7, 1⟩ .ja true .nein = some .ja ∧
    widerrufBestellung ⟨2026, 7, 1⟩ .offen true .ja = some .offen := by decide

/-! ## Zulassung zur Prüfung (§ 133 Abs 2 bis 4, § 147 Abs 2 bis 4) -/

/-- Die Voraussetzungen nach § 133 Abs 2 (Unionsbefähigungszeugnisse) bzw. § 147 Abs 2 (sonstige Ausweise). Die
Mindestalter, die Fahrpraxis und die Ausbildung bestimmt die Verordnung. -/
structure Voraussetzungen where
  mindestalter : Bool
  /-- § 133: medizinische Tauglichkeit; § 147: geistige und körperliche Eignung. -/
  tauglichkeit : Wertung
  fahrpraxis : Bool
  ersteHilfe : Bool
  /-- Nur § 133 Abs 2 Z 5: die erforderliche Befähigung; bei § 147 ohne Bedeutung. -/
  befaehigung : Bool
  deriving DecidableEq, Repr

/-- Die Art des angestrebten Zeugnisses. -/
inductive Ziel where
  | zeugnis
  /-- Befähigungszeugnis für Sachkundige (§ 133 Abs 3 nimmt es aus). -/
  | sachkundige
  /-- Berechtigung für Binnenwasserstraßenabschnitte mit besonderen Risiken oder Streckenzeugnis (§ 133 Abs 4, § 147 Abs 4). -/
  | strecke
  deriving DecidableEq, Repr

/-- Ergebnis zum Anspruch auf Zulassung zur Prüfung. -/
inductive Anspruch where
  | keinAnspruch
  | nichtsImWegNachDiesenAbsaetzen
  | offen
  deriving DecidableEq, Repr

/-- Wertet Voraussetzungen und das Fehlen eines gleichen Zeugnisses aus: Feststehendes Fehlen schlägt eine offene Eignung. -/
def anspruchAus (erfuellt : Wertung) : Anspruch :=
  match erfuellt with
  | .ja => .nichtsImWegNachDiesenAbsaetzen
  | .nein => .keinAnspruch
  | .offen => .offen

/-- § 133 Abs 2 bis 4 SchFG: Zulassung zur Prüfung für ein Unionsbefähigungszeugnis. `besitztEntsprechendes`: ein
entsprechendes Zeugnis, bzw. bei der Streckenberechtigung ein für die Abschnitte anerkanntes. Bei Sachkundigen schadet es
nicht. Die Voraussetzungen des Abs 2 gelten für die Zeugnisse, nicht für die besondere Berechtigung (`.strecke`): dort ist
nach Abs 4 nur das vorhandene Zeugnis ein Ausschluss, sonst `offen`. `none` vor der zitierten Fassung.
@key 10012703/p133/abs2
@key 10012703/p133/abs3
@key 10012703/p133/abs4 -/
def zulassungUnion (stichtag : Datum) (ziel : Ziel) (v : Voraussetzungen) (besitztEntsprechendes : Bool) : Option Anspruch :=
  if Datum.lt stichtag gueltigAb133 then none
  else
    let fehlt := besitztEntsprechendes && decide (ziel ≠ .sachkundige)
    some (if ziel = .strecke then (if besitztEntsprechendes then .keinAnspruch else .offen)
      else anspruchAus (Wertung.und (Wertung.ofBool (v.mindestalter && v.fahrpraxis && v.ersteHilfe && v.befaehigung && !fehlt))
        v.tauglichkeit))

/-- § 147 Abs 2 bis 4 SchFG: Zulassung zur Prüfung für einen sonstigen Befähigungsausweis oder ein Streckenzeugnis.
`besitztEntsprechendes`: ein Ausweis mit demselben Berechtigungsumfang bzw. ein für die Abschnitte anerkannter. `none` vor der
zitierten Fassung.
@key 10012703/p147/abs2
@key 10012703/p147/abs3
@key 10012703/p147/abs4 -/
def zulassungSonstige (stichtag : Datum) (v : Voraussetzungen) (besitztEntsprechendes : Bool) : Option Anspruch :=
  if Datum.lt stichtag gueltigAb147 then none
  else some (anspruchAus (Wertung.und (Wertung.ofBool (v.mindestalter && v.fahrpraxis && v.ersteHilfe && !besitztEntsprechendes))
    v.tauglichkeit))

/-- Alle Voraussetzungen erfüllt. -/
def musterVoraussetzungen : Voraussetzungen :=
  { mindestalter := true, tauglichkeit := .ja, fahrpraxis := true, ersteHilfe := true, befaehigung := true }

/-- § 133 Abs 3 und § 147 Abs 3: Wer ein entsprechendes Zeugnis besitzt, hat keinen Anspruch, außer für die
Sachkundigen-Zeugnisse. -/
theorem zulassung_nur_ohne_zeugnis :
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis musterVoraussetzungen true = some .keinAnspruch ∧
    zulassungUnion ⟨2026, 7, 1⟩ .strecke musterVoraussetzungen true = some .keinAnspruch ∧
    zulassungUnion ⟨2026, 7, 1⟩ .strecke { musterVoraussetzungen with ersteHilfe := false } false = some .offen ∧
    zulassungUnion ⟨2026, 7, 1⟩ .sachkundige musterVoraussetzungen true = some .nichtsImWegNachDiesenAbsaetzen ∧
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis musterVoraussetzungen false = some .nichtsImWegNachDiesenAbsaetzen ∧
    zulassungSonstige ⟨2026, 7, 1⟩ musterVoraussetzungen true = some .keinAnspruch ∧
    zulassungSonstige ⟨2026, 7, 1⟩ musterVoraussetzungen false = some .nichtsImWegNachDiesenAbsaetzen := by decide

/-- § 133 Abs 2: Jede fehlende Voraussetzung schließt den Anspruch aus, auch bei offener Tauglichkeit; sonst bleibt die offene
Tauglichkeit offen. -/
theorem zulassung_voraussetzungen :
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis { musterVoraussetzungen with mindestalter := false, tauglichkeit := .offen } false
      = some .keinAnspruch ∧
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis { musterVoraussetzungen with fahrpraxis := false } false = some .keinAnspruch ∧
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis { musterVoraussetzungen with ersteHilfe := false } false = some .keinAnspruch ∧
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis { musterVoraussetzungen with befaehigung := false } false = some .keinAnspruch ∧
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis { musterVoraussetzungen with tauglichkeit := .offen } false = some .offen ∧
    zulassungSonstige ⟨2026, 7, 1⟩ { musterVoraussetzungen with befaehigung := false } false
      = some .nichtsImWegNachDiesenAbsaetzen := by decide

/-! ## Verlängerung befristeter Zeugnisse (§ 137 und § 152) -/

/-- Welches befristete Zeugnis verlängert werden soll. -/
inductive Zeugnisart where
  /-- Unionsbefähigungszeugnis für ein Mitglied einer Decksmannschaft. -/
  | decksmannschaft
  /-- Besondere Berechtigung nach § 120 Abs 1 außer Z 4. -/
  | besondereBerechtigung
  /-- Besondere Berechtigung nach § 120 Abs 1 Z 4 (Fahrzeuge mit Flüssigerdgas). -/
  | berechtigungFluessigerdgas
  /-- Sachkundige für die Fahrgastschifffahrt oder für Flüssigerdgas. -/
  | sachkundige
  /-- Befähigungsausweis des 3. Hauptstücks (§ 152). -/
  | sonstigerAusweis
  deriving DecidableEq, Repr

/-- Welche Nachweise der Antrag braucht. -/
inductive Nachweis where
  /-- Medizinische Tauglichkeit (§ 133 Abs 2 Z 2). -/
  | medizinischeTauglichkeit
  /-- Fahrpraxis und Befähigung (§ 133 Abs 2 Z 3 und 5). -/
  | fahrpraxisUndBefaehigung
  /-- Geistige und körperliche Eignung (§ 147 Abs 2 Z 2). -/
  | eignung
  /-- Der Text sagt es nicht eindeutig. -/
  | offen
  deriving DecidableEq, Repr

/-- § 137 Abs 1 und § 152 Abs 1 SchFG: Welchen Nachweis braucht die Verlängerung? Ob das Zeugnis noch gilt oder schon
abgelaufen ist, ändert nichts (§ 137 Abs 2, § 152 Abs 1 Satz 2); deshalb hat die Funktion dafür keine Eingabe. Die
Übergangsvorschriften des § 156 bleiben unberührt. `none` vor der zitierten Fassung.
@key 10012703/p137/abs1
@key 10012703/p137/abs2
@key 10012703/p152/abs1 -/
def verlaengerungsnachweis (antragstag : Datum) : Zeugnisart → Option Nachweis :=
  fun z =>
    if Datum.lt antragstag (match z with | .sonstigerAusweis => gueltigAb152 | _ => gueltigAb137) then none
    else some (match z with
      | .decksmannschaft | .besondereBerechtigung => .medizinischeTauglichkeit
      | .sachkundige => .fahrpraxisUndBefaehigung
      | .sonstigerAusweis => .eignung
      | .berechtigungFluessigerdgas => .offen)

/-- § 137 Abs 1 und § 152 Abs 1: Die Nachweise je Zeugnisart. -/
theorem verlaengerung_nachweise :
    verlaengerungsnachweis ⟨2026, 7, 1⟩ .decksmannschaft = some .medizinischeTauglichkeit ∧
    verlaengerungsnachweis ⟨2026, 7, 1⟩ .besondereBerechtigung = some .medizinischeTauglichkeit ∧
    verlaengerungsnachweis ⟨2026, 7, 1⟩ .berechtigungFluessigerdgas = some .offen ∧
    verlaengerungsnachweis ⟨2026, 7, 1⟩ .sachkundige = some .fahrpraxisUndBefaehigung ∧
    verlaengerungsnachweis ⟨2026, 7, 1⟩ .sonstigerAusweis = some .eignung := by decide

end AustrianLawLean.SchFG.Tauglichkeit
