import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Treppelwege: Zweck, Benützung und Kundmachung (§ 36 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 29. Dezember 2026. § 36 (`NOR40125618`).
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 36 Abs 1:** „sie dienen nicht dem öffentlichen Verkehr.“
* **§ 36 Abs 2:** „Durch Verordnung kann die Benützung für andere als die in Abs. 1 bestimmten Zwecke gestattet werden, soweit dadurch
  die Benützung für diese Zwecke nicht beeinträchtigt wird.“
* **§ 36 Abs 3:** „Treppelwege dürfen nur auf Flächen festgelegt werden, die in der Verfügungsberechtigung des Bundes stehen.“
* **§ 36 Abs 4:** „treten mit der Anbringung dieser Zeichen in Kraft und mit deren Entfernung außer Kraft.“

## Geltungsbeginn

Die Funktionen rechnen ab `gueltigAb` (Beginn der zitierten Fassung) und geben davor `none`.

## Rechtsprechung

* **OGH 16. April 2004, 1 Ob 50/04s** (RS0118969, ECLI:AT:OGH0002:2004:RS0118969): »Treppelwege sind "Schiffahrtsanlagen" im Sinne
  des § 2 Z 19 SchiffahrtsG.« Die Entscheidung (ECLI:AT:OGH0002:2004:0010OB00050.04S.0416.000) leitet daraus ab, dass ein Treppelweg
  in der Verfügungsberechtigung des Bundes schon kraft Gesetzes nicht dem öffentlichen Verkehr dienen kann, auch wenn Fußgänger ihn
  benützen dürfen. Die erlaubte Benützung durch Fußgänger ist den Zwecken des Treppelweges untergeordnet.

Abgefragt am 29. Dezember 2026 (Rechtssätze zur Norm ‚SchFG § 36‘: VwGH keine, Justiz nur RS0118969); Suchwort ‚Treppelweg‘
(VwGH 13 Treffer, OGH 9): die Liste gesehen, die nicht zum Schifffahrtsgesetz gehören nicht gelesen.

**Begriff (§ 2 Z 26):** Treppelwege sind nur Wege an Wasserstraßen, „soweit sie in der Verfügungsberechtigung des Bundes stehen“; das
ist Voraussetzung aller Funktionen.

## Befunde

* **Radfahren und Spazieren am Treppelweg stehen nicht im Gesetz:** Die Zwecke des Abs 1 sind Schifffahrt, Besatzungen, Rettung,
  Verwaltung und Kraftwerke. Alles andere braucht eine Verordnung nach Abs 2; ohne Angabe zur Verordnung bleibt die Antwort offen.
* **Die Fläche allein macht keinen Treppelweg (§ 36 Abs 3 und 4):** Ohne Verfügungsberechtigung des Bundes geht es nicht, und
  die Verordnung gilt erst mit den Tafelzeichen.

* **Ein Treppelweg ist eine Schifffahrtsanlage (RS0118969), keine öffentliche Straße:** Ein Anspruch auf Benützung folgt aus § 36
  nicht.

**Annahmen und Lesarten:** (1) Ein Zweck wird durch eine Verordnung nach Abs 2 nur gedeckt, wenn sie ihn gestattet und die Benützung
für die Zwecke des Abs 1 dadurch nicht beeinträchtigt; die Verordnung selbst ist nicht gelesen, ihr Inhalt ist Eingabe. (2) Am Tag
der Anbringung und am Tag der Entfernung der Tafeln ist die Uhrzeit nicht bekannt: `offen`.

## Nicht modelliert

* @nicht-modelliert 10012703/p36/abs5: Verordnungsermächtigung zur Benützung und zu den Tafelzeichen.
* @nicht-modelliert 10012703/p36/abs6: Tragung der Kosten der Tafelzeichen durch die Bundeswasserstraßenverwaltung.
* ‚Sie dienen nicht dem öffentlichen Verkehr‘ (§ 36 Abs 1): die Folgen nach StVO und Haftung sind nicht modelliert.
* Die Treppelwege-Verordnungen und ihr Inhalt (etwa Radwege), die Strafbarkeit nach § 42 Abs 2 (in `SchFG/Strafen.lean` nur die
  Strafsätze).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36 Abs 1 bis 4 SchFG | `bestimmungszweck_immer`, `schfg_kundmachung_grenzen`

namespace AustrianLawLean.SchFG.Treppelwege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Ab hier gilt die zitierte Fassung des § 36. -/
def gueltigAb : Datum := ⟨2010, 12, 31⟩

/-- Wozu ein Treppelweg benützt wird. -/
inductive Zweck where
  /-- § 36 Abs 1 Z 1: Zwecke der Schifffahrt (Hilfe bei Havarien, Versorgung von Fahrzeugen, Treideln). -/
  | schifffahrt
  /-- Z 2: Zu- und Abfahrt der Schiffsbesatzungen und ihrer Angehörigen. -/
  | besatzungZufahrt
  /-- Z 3: Rettungs- und Feuerlöschzwecke. -/
  | rettungFeuer
  /-- Z 4: Schifffahrts- und Bundeswasserstraßenverwaltung, öffentlicher Sicherheitsdienst, Fernmeldeverwaltung,
  Gewässeraufsicht. -/
  | verwaltung
  /-- Z 5: Zwecke der Kraftwerksunternehmen. -/
  | kraftwerk
  /-- Jeder andere Zweck, etwa Radfahren, Spazierengehen oder eine private Zufahrt. -/
  | anderer
  deriving DecidableEq, Repr

/-- Zu den Zwecken des Abs 1 gehört alles außer dem anderen Zweck. -/
def Zweck.bestimmt : Zweck → Bool
  | .anderer => false
  | _ => true

/-- § 36 Abs 1 und 2 SchFG: Ist die Benützung des Treppelweges für diesen Zweck vorgesehen? `verordnungGestattet`: Gestattet eine
Verordnung nach Abs 2 diesen anderen Zweck? `beeintraechtigt`: Beeinträchtigt das die Benützung für die Zwecke des Abs 1? Für die
Zwecke des Abs 1 sind beide Eingaben ohne Bedeutung. `none` vor der zitierten Fassung.
@key 10012703/p36/abs1
@key 10012703/p36/abs2 -/
def benuetzungVorgesehen (stichtag : Datum) (z : Zweck) (verordnungGestattet beeintraechtigt : Wertung) : Option Wertung :=
  if Datum.lt stichtag gueltigAb then none
  else if z.bestimmt then some .ja
  else some (Wertung.und verordnungGestattet (Wertung.nicht beeintraechtigt))

/-- § 36 Abs 1: Für die Zwecke, die das Gesetz nennt, ist der Treppelweg bestimmt, gleich was eine Verordnung sagt. -/
theorem bestimmungszweck_immer (s : Datum) (z : Zweck) (v b : Wertung) (h : Datum.lt s gueltigAb = false)
    (hz : z.bestimmt = true) : benuetzungVorgesehen s z v b = some .ja := by
  simp [benuetzungVorgesehen, h, hz]

/-- Beispiel zum Satz. -/
example : benuetzungVorgesehen ⟨2026, 7, 1⟩ .rettungFeuer .nein .ja = some .ja :=
  bestimmungszweck_immer _ _ _ _ (by decide) rfl

/-- § 36 Abs 2: Ein anderer Zweck ist ohne Angabe zur Verordnung offen, ohne Gestattung nicht vorgesehen, mit Gestattung und ohne
Beeinträchtigung vorgesehen, mit Beeinträchtigung nicht. -/
theorem anderer_zweck :
    benuetzungVorgesehen ⟨2026, 7, 1⟩ .anderer .offen .nein = some .offen ∧
    benuetzungVorgesehen ⟨2026, 7, 1⟩ .anderer .nein .nein = some .nein ∧
    benuetzungVorgesehen ⟨2026, 7, 1⟩ .anderer .ja .nein = some .ja ∧
    benuetzungVorgesehen ⟨2026, 7, 1⟩ .anderer .ja .ja = some .nein ∧
    benuetzungVorgesehen ⟨2026, 7, 1⟩ .anderer .ja .offen = some .offen := by decide

/-- § 36 Abs 3 SchFG: Darf ein Treppelweg auf einer Fläche festgelegt werden? Nur auf Flächen, über die der Bund verfügen darf; eine
notwendige Bedingung, keine hinreichende (die Verordnung nach Abs 4 muss dazukommen). `.nein`: nicht zulässig; `.offen`: dieser
Absatz steht nicht entgegen.
@key 10012703/p36/abs3 -/
def festlegungNichtAusgeschlossen (stichtag : Datum) (verfuegungDesBundes : Bool) : Option Wertung :=
  if Datum.lt stichtag gueltigAb then none
  else some (if verfuegungDesBundes then .offen else .nein)

/-- Die Stellen, an denen § 36 Abs 3 entscheidet. -/
example : festlegungNichtAusgeschlossen ⟨2026, 7, 1⟩ false = some .nein ∧
    festlegungNichtAusgeschlossen ⟨2026, 7, 1⟩ true = some .offen := by decide

/-- § 36 Abs 4 SchFG: Gilt die Verordnung über den Treppelweg an diesem Tag? Sie tritt mit der Anbringung der Tafelzeichen in Kraft
und mit deren Entfernung außer Kraft. `entfernt := none`: die Tafeln stehen noch. An den beiden Tagen der Anbringung und
Entfernung ist die Uhrzeit nicht bekannt (`offen`).
@key 10012703/p36/abs4 -/
def verordnungGilt (stichtag angebracht : Datum) (entfernt : Option Datum) : Option Wertung :=
  if Datum.lt stichtag gueltigAb then none
  else if Datum.lt stichtag angebracht then some .nein
  else if stichtag = angebracht then some .offen
  else match entfernt with
    | none => some .ja
    | some e => some (if Datum.lt stichtag e then .ja else if stichtag = e then .offen else .nein)

/-- § 36 Abs 4: Vor der Anbringung gilt sie nicht, am Tag der Anbringung offen, danach ja; am Tag der Entfernung offen, danach
nicht. -/
theorem schfg_kundmachung_grenzen :
    verordnungGilt ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩ none = some .nein ∧
    verordnungGilt ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ none = some .offen ∧
    verordnungGilt ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ none = some .ja ∧
    verordnungGilt ⟨2026, 9, 29⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 9, 30⟩) = some .ja ∧
    verordnungGilt ⟨2026, 9, 30⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 9, 30⟩) = some .offen ∧
    verordnungGilt ⟨2026, 10, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 9, 30⟩) = some .nein := by decide

end AustrianLawLean.SchFG.Treppelwege
