import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.UrhG.Geldansprueche
import AustrianLawLean.UrhG.Unterlassung
import AustrianLawLean.MarkSchG.Strafen

/-!
# Urheberrecht: Strafbestimmungen, Vernichtung und Beschlagnahme (§§ 91 bis 93 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 91 (`NOR40041656`), § 92 (`NOR40041657`),
§ 93 (`NOR40041658`).

Ergänzend gelesen: § 116 Abs 18 Satz 2.

Zitate:
* **§ 91 Abs 1 Satz 1 UrhG:** „Wer einen Eingriff der im § 86 Abs. 1, § 90b, § 90c Abs. 1 oder § 90d Abs. 1 bezeichneten Art begeht, ist mit Freiheitsstrafe bis zu
  sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 91 Abs 1 Satz 2 UrhG:** „Der Eingriff ist jedoch dann nicht strafbar, wenn es sich nur um eine unbefugte Vervielfältigung oder um ein unbefugtes Festhalten eines
  Vortrags oder einer Aufführung jeweils zum eigenen Gebrauch oder unentgeltlich auf Bestellung zum eigenen Gebrauch eines anderen handelt.“
* **§ 91 Abs 2a UrhG:** „Wer eine nach den Abs. 1, 1a oder 2 strafbare Handlung gewerbsmäßig begeht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 91 Abs 3 UrhG:** „Der Täter ist nur auf Verlangen des in seinem Recht Verletzten zu verfolgen.“
* **§ 93 Abs 4 UrhG:** „Gegen Beschlüsse, betreffend die Anordnung, Einschränkung oder Aufhebung der Beschlagnahme, kann binnen 14 Tagen Beschwerde erhoben werden“.
* **§ 116 Abs 18 Satz 2 UrhG** (sinngemäß): § 91 gilt für Nutzungshandlungen nach dem 31. März 2022.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Die §§ 91 bis 93 stehen seit 1. Juli 2003 in dieser Fassung. § 116 Abs 18 Satz 2 wendet § 91 auf Nutzungshandlungen nach dem 31. März 2022 an; für frühere
antwortet `strafbar` offen. Vorsatz: § 7 Abs 1 StGB (`StGB.AllgemeinerTeil`), nur vorsätzliches Handeln ist strafbar.

## Rechtsprechung

Abfrage `ris.py judikatur "UrhG §91" --gericht Justiz` (26 Rechtssätze, alle geholt), `§92` (2), `§93` (keine).
* **RS0077954 (OGH 13Os84/75, 4Ob406/81):** »Das "Recht am eigenen Bild" im Sinne des § 78 UrhG genießt keinen strafrechtlichen Schutz nach § 91 UrhG; ein Verstoß
  gegen § 78 UrhG kann daher nicht strafrechtlich geahndet werden, sondern nur zivilrechtliche Ansprüche (§§ 81, 82, allenfalls 87 UrhG) begründen.«
* **RS0077125 (OGH 3Os63/50):** Der Titelschutz gibt nur Unterlassung und Beseitigung; die Verwendung eines Titels ist kein Vergehen nach § 91.
* **RS0077043 (OGH):** »Bedingter böser Vorsatz genügt für das Vergehen nach § 91 UrhG.«
* **RS0126294 (OGH 11Os99/10h):** Zwangsmaßnahmen durch Privatankläger nur gegen bekannte Angeklagte oder Betroffene.
* **RS0125499, RS0125500 (OGH 11Os184/09g):** Feilhalten über eine Website und Zustellung im Inland verwirklichen Verbreitung in Österreich.

## Spannungen

### § 116 Abs 18 Satz 2: Anwendung des § 91 erst ab April 2022
**Art:** Wortlaut.
**Wortlaut:** § 91 gilt nach dem RIS seit 2003; § 116 Abs 18 Satz 2 wendet ihn auf Handlungen nach dem 31. März 2022 an.
**Rechtsprechung:** zu diesem Satz keine gelesen.
**Modell:** `strafbar` antwortet für frühere Handlungen offen.

**Annahmen:** Ob ein Eingriff vorliegt (§ 86 Abs 1, §§ 90b bis 90d), vorsätzlich oder gewerbsmäßig (§ 70 StGB) gehandelt wurde und ob eine Sicherheit angemessen ist, sind
Wertungen.

## Nicht modelliert

* @nicht-modelliert 10001848/p92/abs3/satz5: Die Rechtsmittelfrist der Eigentümer beginnt mit der Verkündung, auch bei Abwesenheit; die Dauer regelt die StPO.
* @nicht-modelliert 10001848/p92/abs3/satz6: Eigentümer haben gegen ein Abwesenheitsurteil keinen Einspruch.
* @nicht-modelliert 10001848/p91/abs1/satz3: Anmerkung zur Aufhebung des Abs 1a ohne Rechtsfolge.
* @nicht-modelliert 10001848/p91/abs5: Zuständigkeit des Einzelrichters beim Gerichtshof erster Instanz; Organisation.
* @nicht-modelliert 10001848/p92/abs2/satz2: Zuständigkeit und Verfahren im selbständigen Verfahren.
* @nicht-modelliert 10001848/p92/abs2/satz3: Verweisung auf die Vorschriften über den Strafanspruch.
* @nicht-modelliert 10001848/p92/abs2/satz4: Kostenersatz nach den allgemeinen Vorschriften des Strafverfahrens.
* @nicht-modelliert 10001848/p92/abs3/satz4: Vertretung der Eigentümer.
* @nicht-modelliert 10001848/p93/abs2/satz1: Sofortige Entscheidung ohne rechenbare Dauer.
* @nicht-modelliert 10001848/p93/abs2/satz3: Beschränkung auf das unbedingt notwendige Maß, Ermessen.
* @nicht-modelliert 10001848/p93/abs6: Rechtsweg für den Ersatzanspruch.
* Privatanklage im Einzelnen (§ 71 StPO), Fristen und Kosten; Diversion.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92, 93 UrhG, OGH RS0077954, RS0077043, RS0077125 | `strafbar_beispiele`, `strafrahmen_beispiele`, `beschlagnahme_frist`, `vernichtung_beispiele`

namespace AustrianLawLean.UrhG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool ja nein offen)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn)
open AustrianLawLean.UrhG.Geldansprueche (Eingriff)

/-- Welche Art von Eingriff (§ 91 Abs 1 Satz 1). -/
inductive Tatart where
  /-- Ein Eingriff der in § 86 Abs 1 bezeichneten Art (`Geldansprueche.Eingriff`). Bildnis und Titel gehören nicht dazu. -/
  | verwertungsrecht (e : Eingriff)
  /-- § 90b, § 90c Abs 1 oder § 90d Abs 1. -/
  | technischerSchutz
  deriving DecidableEq, Repr

def Tatart.erfasst : Tatart → Bool
  | .verwertungsrecht e => e.inParagraf86
  | .technischerSchutz => true

/-- Was benutzt wurde, für die Ausnahme des Satz 2. -/
inductive Nutzungsart where
  /-- Nur eine unbefugte Vervielfältigung. -/
  | nurVervielfaeltigen
  /-- Nur ein unbefugtes Festhalten eines Vortrags oder einer Aufführung. -/
  | nurFesthalten
  /-- Anderes, etwa Hochladen, Verbreiten oder öffentliche Wiedergabe. -/
  | auchAnderes
  deriving DecidableEq, Repr

/-- § 91 Abs 1 Satz 2: Bloßes Vervielfältigen oder Festhalten zum eigenen Gebrauch oder unentgeltlich auf Bestellung für den eigenen Gebrauch eines anderen.
    @key 10001848/p91/abs1/satz2 -/
def eigengebrauch (n : Nutzungsart) (zumEigenenGebrauch unentgeltlichAufBestellungFuerEigenGebrauch : Wertung) : Wertung :=
  match n with
  | .auchAnderes => nein
  | _ => oder zumEigenenGebrauch unentgeltlichAufBestellungFuerEigenGebrauch

/-- Die Tat. -/
structure Tat where
  art : Tatart
  /-- Liegt der Eingriff vor (unbefugt, Schutz läuft)? -/
  eingriff : Wertung
  vorsaetzlich : Wertung
  gewerbsmaessig : Wertung
  nutzung : Nutzungsart
  zumEigenenGebrauch : Wertung
  unentgeltlichAufBestellung : Wertung
  tag : Datum
  deriving DecidableEq, Repr

def Tat.ausnahme (t : Tat) : Wertung := eigengebrauch t.nutzung t.zumEigenenGebrauch t.unentgeltlichAufBestellung

/-- § 91 Abs 1 Satz 1 und 2 mit § 7 StGB: Strafbar? Für Handlungen vor dem 1. April 2022 offen (§ 116 Abs 18 Satz 2).
    @key 10001848/p91/abs1/satz1 -/
def Tat.strafbar (t : Tat) : Wertung :=
  if !t.art.erfasst then nein
  else if t.tag.lt ⟨2022, 4, 1⟩ then offen
  else und t.eingriff (und t.vorsaetzlich (nicht t.ausnahme))

/-- Höchststrafe. -/
inductive Hoechststrafe where
  | keine
  /-- Freiheitsstrafe bis sechs Monate oder Geldstrafe bis 360 Tagessätze. -/
  | freiheitBisSechsMonateOderGeld
  /-- Freiheitsstrafe bis zwei Jahre. -/
  | freiheitBisZweiJahre
  | offen
  deriving DecidableEq, Repr

/-- § 91 Abs 1 und 2a: Strafrahmen.
    @key 10001848/p91/abs2a -/
def Tat.hoechststrafe (t : Tat) : Hoechststrafe :=
  match t.strafbar, t.gewerbsmaessig with
  | .nein, _ => .keine
  | .ja, .nein => .freiheitBisSechsMonateOderGeld
  | .ja, .ja => .freiheitBisZweiJahre
  | _, _ => .offen

/-- § 57 StGB: Verjährungsfrist der Strafbarkeit. `none`: nicht bestimmt. -/
def Tat.verjaehrung (t : Tat) : Option AustrianLawLean.StGB.AllgemeinerTeil.Verjaehrung :=
  match t.hoechststrafe with
  | .freiheitBisSechsMonateOderGeld => AustrianLawLean.StGB.AllgemeinerTeil.verjaehrungsfrist false (.freiheitsstrafeMonate 0 6)
  | .freiheitBisZweiJahre => AustrianLawLean.StGB.AllgemeinerTeil.verjaehrungsfrist false (.freiheitsstrafeMonate 0 24)
  | _ => none

/-- § 91 Abs 2: Wird der Inhaber oder Leiter bestraft? Eingriff im Betrieb durch Bedienstete oder Beauftragte, den er vorsätzlich nicht verhindert.
    @key 10001848/p91/abs2 -/
def leiterStrafbar (inhaberOderLeiter eingriffImBetriebDurchHilfsperson nichtVerhindert vorsaetzlich : Wertung) : Wertung :=
  und inhaberOderLeiter (und eingriffImBetriebDurchHilfsperson (und nichtVerhindert vorsaetzlich))

/-- § 91 Abs 3: Nur auf Verlangen des Verletzten (Privatanklage); Verzicht und Verzeihung schließen aus.
    @key 10001848/p91/abs3 -/
def verfolgungAusgeschlossen (verlangenDesVerletzten verzichtet verziehen : Bool) : Anspruchsfolge :=
  AustrianLawLean.MarkSchG.Strafen.verfolgungAusgeschlossen verlangenDesVerletzten verzichtet verziehen

/-- § 91 Abs 4 mit § 85: Urteilsveröffentlichung entsprechend: Schuldspruch, Antrag, berechtigtes Interesse.
    @key 10001848/p91/abs4 -/
def veroeffentlichungImStrafurteil (schuldspruch antrag : Bool) (berechtigtesInteresse : Wertung) : Anspruchsfolge :=
  folgtWenn (und (ofBool (schuldspruch && antrag)) berechtigtesInteresse)

/-- Eingriffsgegenstände und -mittel des § 92. -/
inductive Sache92 where
  /-- Zur widerrechtlichen Verbreitung bestimmte Eingriffsgegenstände. -/
  | gegenstand (zurWiderrechtlichenVerbreitungBestimmt : Wertung)
  /-- Ausschließlich oder überwiegend zur widerrechtlichen Vervielfältigung bestimmte Mittel sowie die in § 90b und § 90c Abs 3 bezeichneten. -/
  | mittel (ausschliesslichOderUeberwiegend odernach90 : Wertung)
  deriving DecidableEq, Repr

/-- § 92 Abs 1: Ordnet das Urteil Vernichtung oder Unbrauchbarmachung an? Auf Antrag des Privatanklägers bei Schuldspruch nach § 91, ohne Rücksicht auf das Eigentum,
    nicht bei Bauten.
    @key 10001848/p92/abs1/satz1
    @key 10001848/p92/abs1/satz2
    @key 10001848/p92/abs1/satz3 -/
def vernichtungImUrteil (schuldspruch antrag bauwerk : Bool) (s : Sache92) : Anspruchsfolge :=
  if bauwerk then .ausgeschlossen
  else folgtWenn (und (ofBool (schuldspruch && antrag))
    (match s with | .gegenstand w => w | .mittel a b => oder a b))

/-- § 92 Abs 1 Satz 4 mit § 82 Abs 3: unverletzende Teile werden im Urteil bezeichnet.
    @key 10001848/p92/abs1/satz4 -/
def teileImStrafurteil (teileUnverletzend : Wertung) (anordnung : Bool) : Anspruchsfolge :=
  AustrianLawLean.UrhG.Unterlassung.teileImUrteil teileUnverletzend anordnung

/-- § 92 Abs 2 Satz 1: Selbständiges Verfahren, wenn niemand verfolgt oder verurteilt werden kann, auf Antrag des Verletzten, bei sonst erfüllten Voraussetzungen.
    @key 10001848/p92/abs2/satz1 -/
def objektivesVerfahren (niemandVerfolgbarOderVerurteilbar antragDesVerletzten uebrigeVoraussetzungen : Wertung) : Anspruchsfolge :=
  folgtWenn (und niemandVerfolgbarOderVerurteilbar (und antragDesVerletzten uebrigeVoraussetzungen))

/-- § 92 Abs 3 Satz 1 und 2: Eigentümer sind, soweit möglich, zu laden und können zu den Voraussetzungen der Maßnahmen Tatsachen vorbringen, Anträge stellen und
    Rechtsmittel ergreifen.
    @key 10001848/p92/abs3/satz1
    @key 10001848/p92/abs3/satz2 -/
def eigentuemerBeteiligt (istEigentuemer ladungMoeglich : Wertung) : Anspruchsfolge := folgtWenn (und istEigentuemer ladungMoeglich)

/-- § 92 Abs 3 Satz 3: Nichtigkeit auch, wenn das Gericht die Befugnisse der Abs 1 und 2 überschritten hat.
    @key 10001848/p92/abs3/satz3 -/
def eigentuemerNichtigkeit (istEigentuemer befugnisseUeberschritten : Wertung) : Anspruchsfolge := folgtWenn (und istEigentuemer befugnisseUeberschritten)

/-- § 93 Abs 1: Beschlagnahme auf Antrag des Privatanklägers zur Sicherung beantragter Maßnahmen.
    @key 10001848/p93/abs1 -/
def beschlagnahme (antragPrivatanklaeger unterliegtDenMassnahmen : Wertung) : Anspruchsfolge := folgtWenn (und antragPrivatanklaeger unterliegtDenMassnahmen)

/-- § 93 Abs 2 Satz 2 und 4: Sicherheit: Die Bewilligung kann von einer Sicherstellung abhängen; sie ist aufzuheben, wenn angemessene Sicherheit geleistet wird.
    @key 10001848/p93/abs2/satz2
    @key 10001848/p93/abs2/satz4 -/
def aufzuheben (beschlagnahmeBewilligt angemesseneSicherheitGeleistet : Wertung) : Anspruchsfolge := folgtWenn (und beschlagnahmeBewilligt angemesseneSicherheitGeleistet)

/-- § 93 Abs 3: Dauer der Beschlagnahme, wenn sie nicht früher aufgehoben wird: bis zur rechtskräftigen Erledigung des Vernichtungsantrags und bei Anordnung bis zur
    Vollstreckung.
    @key 10001848/p93/abs3 -/
def beschlagnahmeAufrecht (frueherAufgehoben antragRechtskraeftigErledigt massnahmeAngeordnet vollstreckt : Bool) : Bool :=
  !frueherAufgehoben && (!antragRechtskraeftigErledigt || (massnahmeAngeordnet && !vollstreckt))

/-- § 93 Abs 4: Beschwerde binnen 14 Tagen ab Bekanntmachung (StPO-Zählweise; der Beginn steht nicht in § 93, Lesart). `true` = rechtzeitig.
    @key 10001848/p93/abs4 -/
def beschwerdeRechtzeitig (bekanntmachung beschwerde : Datum) : Bool :=
  AustrianLawLean.StPO.Fristberechnung84.tagesfristRechtzeitig (argKalender .offen) bekanntmachung.toTag 14 beschwerde.toTag

/-- Welcher Beschluss über die Beschlagnahme bekämpft wird (§ 93 Abs 4). -/
inductive Beschlagnahmebeschluss where
  | anordnung
  | einschraenkung
  | aufhebung
  deriving DecidableEq, Repr

/-- § 93 Abs 4: Aufschiebende Wirkung nur gegen die Aufhebung oder Beschränkung der Beschlagnahme.
    @key 10001848/p93/abs4 -/
def beschwerdeAufschiebend : Beschlagnahmebeschluss → Bool
  | .anordnung => false
  | .einschraenkung | .aufhebung => true

/-- § 93 Abs 5: Ersatz der Vermögensnachteile, wenn das Gericht nicht auf Vernichtung erkennt. Beendet eine Vereinbarung das Verfahren ohne Entscheidung, nur bei
    Vorbehalt in der Vereinbarung.
    @key 10001848/p93/abs5/satz1
    @key 10001848/p93/abs5/satz2 -/
def beschlagnahmeErsatz (aufVernichtungErkannt vereinbarungOhneEntscheidung vorbehalten : Bool) : Anspruchsfolge :=
  if aufVernichtungErkannt then .nichtAusDieser
  else if vereinbarungOhneEntscheidung && !vorbehalten then .ausgeschlossen
  else .besteht

/-! ## Sätze -/

/-- Ein vorsätzliches Hochladen eines fremden Fotos ist eine Tat. -/
def hochladen : Tat := ⟨.verwertungsrecht .lichtbildOderSchalltraeger, ja, ja, nein, .auchAnderes, nein, nein, ⟨2027, 1, 1⟩⟩

theorem strafbar_beispiele :
    hochladen.strafbar = ja ∧ ({ hochladen with vorsaetzlich := nein } : Tat).strafbar = nein ∧ ({ hochladen with eingriff := offen } : Tat).strafbar = offen ∧
    ({ hochladen with art := .verwertungsrecht .persoenlichkeitOderTitel } : Tat).strafbar = nein ∧
    ({ hochladen with art := .technischerSchutz } : Tat).strafbar = ja ∧ ({ hochladen with tag := ⟨2022, 3, 31⟩ } : Tat).strafbar = offen ∧
    ({ hochladen with tag := ⟨2022, 4, 1⟩ } : Tat).strafbar = ja ∧
    ({ hochladen with nutzung := .nurVervielfaeltigen, zumEigenenGebrauch := ja } : Tat).strafbar = nein ∧
    ({ hochladen with nutzung := .nurFesthalten, unentgeltlichAufBestellung := ja } : Tat).strafbar = nein ∧
    ({ hochladen with nutzung := .auchAnderes, zumEigenenGebrauch := ja } : Tat).strafbar = ja ∧
    ({ hochladen with nutzung := .nurVervielfaeltigen } : Tat).strafbar = ja := by decide

theorem strafrahmen_beispiele :
    hochladen.hoechststrafe = .freiheitBisSechsMonateOderGeld ∧ ({ hochladen with gewerbsmaessig := ja } : Tat).hoechststrafe = .freiheitBisZweiJahre ∧
    ({ hochladen with gewerbsmaessig := offen } : Tat).hoechststrafe = .offen ∧ ({ hochladen with vorsaetzlich := nein } : Tat).hoechststrafe = .keine ∧
    ({ hochladen with vorsaetzlich := offen } : Tat).hoechststrafe = .offen ∧
    hochladen.verjaehrung = some (.jahre 1) ∧ ({ hochladen with gewerbsmaessig := ja } : Tat).verjaehrung = some (.jahre 5) ∧
    ({ hochladen with vorsaetzlich := nein } : Tat).verjaehrung = none ∧
    leiterStrafbar ja ja ja ja = ja ∧ leiterStrafbar nein ja ja ja = nein ∧ leiterStrafbar ja nein ja ja = nein ∧ leiterStrafbar ja ja nein ja = nein ∧
    leiterStrafbar ja ja ja nein = nein ∧ verfolgungAusgeschlossen true false false = .nichtAusDieser ∧
    verfolgungAusgeschlossen false false false = .ausgeschlossen ∧ veroeffentlichungImStrafurteil true true ja = .besteht ∧
    veroeffentlichungImStrafurteil false true ja = .nichtAusDieser ∧ veroeffentlichungImStrafurteil true false ja = .nichtAusDieser := by decide

theorem vernichtung_beispiele :
    vernichtungImUrteil true true false (.gegenstand ja) = .besteht ∧ vernichtungImUrteil true true false (.gegenstand nein) = .nichtAusDieser ∧
    vernichtungImUrteil true true false (.mittel ja nein) = .besteht ∧ vernichtungImUrteil true true false (.mittel nein ja) = .besteht ∧
    vernichtungImUrteil true true false (.mittel nein nein) = .nichtAusDieser ∧ vernichtungImUrteil true true true (.gegenstand ja) = .ausgeschlossen ∧
    vernichtungImUrteil false true false (.gegenstand ja) = .nichtAusDieser ∧ vernichtungImUrteil true false false (.gegenstand ja) = .nichtAusDieser ∧
    objektivesVerfahren ja ja ja = .besteht ∧ objektivesVerfahren nein ja ja = .nichtAusDieser ∧ objektivesVerfahren ja nein ja = .nichtAusDieser ∧
    objektivesVerfahren ja ja nein = .nichtAusDieser ∧ teileImStrafurteil ja true = .besteht ∧ teileImStrafurteil ja false = .nichtAusDieser ∧ eigentuemerBeteiligt ja ja = .besteht ∧
    eigentuemerBeteiligt ja nein = .nichtAusDieser ∧ eigentuemerNichtigkeit ja ja = .besteht ∧ eigentuemerNichtigkeit nein ja = .nichtAusDieser ∧ eigentuemerNichtigkeit ja nein = .nichtAusDieser ∧ beschlagnahme ja ja = .besteht ∧ beschlagnahme nein ja = .nichtAusDieser ∧
    aufzuheben ja ja = .besteht ∧ aufzuheben ja nein = .nichtAusDieser ∧ aufzuheben nein ja = .nichtAusDieser := by decide

theorem beschlagnahme_dauer :
    beschlagnahmeAufrecht false false false false = true ∧ beschlagnahmeAufrecht true false false false = false ∧
    beschlagnahmeAufrecht false true false false = false ∧ beschlagnahmeAufrecht false true true false = true ∧
    beschlagnahmeAufrecht false true true true = false ∧ beschlagnahmeErsatz false false false = .besteht ∧
    beschlagnahmeErsatz true false false = .nichtAusDieser ∧ beschlagnahmeErsatz false true false = .ausgeschlossen ∧
    beschlagnahmeErsatz false true true = .besteht ∧ beschwerdeAufschiebend .anordnung = false ∧ beschwerdeAufschiebend .einschraenkung = true ∧
    beschwerdeAufschiebend .aufhebung = true := by decide

/-- Bekanntmachung am 1. März 2027: der 15. März ist der letzte Tag. -/
theorem beschlagnahme_frist :
    beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧ beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = false ∧
    beschwerdeRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = true := by decide +kernel

end AustrianLawLean.UrhG.Strafen
