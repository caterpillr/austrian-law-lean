import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.UrhG.Geldansprueche
import AustrianLawLean.UrhG.Unterlassung
import AustrianLawLean.MarkSchG.Strafen

/-!
# Urheberrecht: Strafbestimmungen, Vernichtung und Beschlagnahme (§§ 91 bis 93 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 91 (`NOR40041656`), § 92 (`NOR40041657`),
§ 93 (`NOR40041658`).

Ergänzend gelesen: § 116 Abs 18 Satz 2, § 88 Abs 1 StPO (`StPO.Beschluesse`). Materialien zu BGBl I 244/2021: Regierungsvorlage 1178 BlgNR und Bericht des
Justizausschusses 1257 BlgNR XXVII. GP.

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

Die §§ 91 bis 93 stehen seit 1. Juli 2003 in dieser Fassung. § 116 Abs 18 Satz 2 betrifft nach den Materialien nur das neue Leistungsschutzrecht der
Presseverleger: Eingriffe in dieses Recht vor dem 1. April 2022 sind nicht strafbar. Für Handlungen vor dem 1. Juli 2003 antwortet `strafbar` offen. Vorsatz: § 7 Abs 1 StGB (`StGB.AllgemeinerTeil`), nur vorsätzliches Handeln ist strafbar.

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
**Wortlaut:** § 116 Abs 18 Satz 2 wendet § 91 auf Nutzungshandlungen nach dem 31. März 2022 an, ohne die Presseveröffentlichung zu nennen.
**Rechtsprechung:** zu diesem Satz keine gelesen.
**Modell:** Der Satz kam im Justizausschuss dazu (1257 BlgNR), um für die Strafbarkeit wegen eines Eingriffs in das neue Leistungsschutzrecht eine Legisvakanz von etwa
drei Monaten vorzusehen. `strafbar` wendet ihn daher nur auf die Presseveröffentlichung an; in jeder Lesart ist ein Eingriff in dieses Recht vor dem 1. April 2022 nicht
strafbar.

### § 91 Abs 4 mit § 85 Abs 1: Urteilsveröffentlichung nach Freispruch
**Art:** Wortlaut.
**Wortlaut:** § 85 Abs 1 spricht die Befugnis der obsiegenden Partei zu, § 91 Abs 4 wendet ihn nur entsprechend an.
**Rechtsprechung:** Suche nach § 91 Abs 4 und § 85 in Strafsachen ohne Treffer zum Freispruch.
**Modell:** Nach einem Schuldspruch folgt die Befugnis, wenn Antrag und berechtigtes Interesse da sind. Nach einem Freispruch bleibt sie offen: Der Freigesprochene kann
als obsiegende Partei gemeint sein, oder die Verweisung gilt nur zugunsten des Verletzten. § 85 Abs 2 zählt § 91 Abs 4 nicht auf.

**Annahmen:** Ob ein Eingriff vorliegt (§ 86 Abs 1, §§ 90b bis 90d), vorsätzlich oder gewerbsmäßig (§ 70 StGB) gehandelt wurde und ob eine Sicherheit angemessen ist, sind
Wertungen. Der Täter ist mindestens 14 Jahre alt (Unmündige sind nicht strafbar, § 4 Abs 1 JGG).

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
* @nicht-modelliert 10001848/p93/abs2/satz2: Das Strafgericht kann die Bewilligung von einer Sicherstellung abhängig machen; Ermessen.
* @nicht-modelliert 10001848/p93/abs2/satz3: Beschränkung auf das unbedingt notwendige Maß, Ermessen.
* @nicht-modelliert 10001848/p93/abs6: Rechtsweg für den Ersatzanspruch.
* Privatanklage im Einzelnen (§ 71 StPO), Fristen und Kosten; Diversion.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92, 93 UrhG, OGH RS0077954, RS0077043, RS0077125 | `strafbar_beispiele`, `urhg_strafrahmen_beispiele`, `beschlagnahme_frist`, `vernichtung_beispiele`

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

/-- § 91 Abs 1 Satz 1 und 2 mit § 7 StGB: Strafbar? Eingriffe in das Recht an Presseveröffentlichungen vor dem 1. April 2022 sind nicht strafbar (§ 116 Abs 18 Satz 2),
    für Handlungen vor dem 1. Juli 2003 offen.
    @key 10001848/p91/abs1/satz1
    * @key 10001848/p116/abs18/satz2 -/
def Tat.strafbar (t : Tat) : Wertung :=
  if !t.art.erfasst then nein
  else if t.art = .verwertungsrecht .presseveroeffentlichung && t.tag.lt ⟨2022, 4, 1⟩ then nein
  else if t.tag.lt ⟨2003, 7, 1⟩ then offen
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

/-- § 91 Abs 2: Wird der Inhaber oder Leiter bestraft? Ein Eingriff dieser Art, den ein Bediensteter oder Beauftragter im Betrieb begeht und den er vorsätzlich (§ 7 StGB)
    nicht verhindert. Ob der Handelnde selbst vorsätzlich handelt, verlangt der Wortlaut nicht (Lesart); Art, Eingriff, Ausnahme und Zeit richten sich nach der Tat.
    @key 10001848/p91/abs2 -/
def leiterStrafbar (t : Tat) (inhaberOderLeiter imBetriebDurchHilfsperson nichtVerhindert vorsaetzlich : Wertung) : Wertung :=
  und ({ t with vorsaetzlich := ja } : Tat).strafbar (und inhaberOderLeiter (und imBetriebDurchHilfsperson (und nichtVerhindert vorsaetzlich)))

/-- § 91 Abs 3: Nur auf Verlangen des Verletzten (Privatanklage); Verzicht und Verzeihung schließen aus.
    @key 10001848/p91/abs3 -/
def verfolgungAusgeschlossen (verlangenDesVerletzten verzichtet verziehen : Bool) : Anspruchsfolge :=
  AustrianLawLean.MarkSchG.Strafen.verfolgungAusgeschlossen verlangenDesVerletzten verzichtet verziehen

/-- § 91 Abs 4 mit § 85: Urteilsveröffentlichung entsprechend: Antrag, berechtigtes Interesse; nach einem Freispruch offen.
    @key 10001848/p91/abs4 -/
def veroeffentlichungImStrafurteil (schuldspruch antrag : Bool) (berechtigtesInteresse : Wertung) : Anspruchsfolge :=
  if !antrag then .nichtAusDieser
  else if schuldspruch then folgtWenn berechtigtesInteresse
  else if berechtigtesInteresse = nein then .nichtAusDieser
  else .offen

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

/-- § 92 Abs 3 Satz 1: Eigentümer der betroffenen Gegenstände sind, soweit möglich, zur Verhandlung zu laden.
    @key 10001848/p92/abs3/satz1 -/
def eigentuemerZuLaden (istEigentuemer ladungMoeglich : Wertung) : Wertung := und istEigentuemer ladungMoeglich

/-- § 92 Abs 3 Satz 2: Eigentümer können zu den Voraussetzungen der Maßnahmen Tatsachen vorbringen, Anträge stellen und Rechtsmittel ergreifen; die Ladung ist dafür nicht
    Voraussetzung.
    @key 10001848/p92/abs3/satz2 -/
def eigentuemerBefugnisse (istEigentuemer betrifftVoraussetzungenDerMassnahmen : Wertung) : Anspruchsfolge :=
  folgtWenn (und istEigentuemer betrifftVoraussetzungenDerMassnahmen)

/-- § 92 Abs 3 Satz 3: Nichtigkeit auch, wenn das Gericht die Befugnisse der Abs 1 und 2 überschritten hat.
    @key 10001848/p92/abs3/satz3 -/
def eigentuemerNichtigkeit (istEigentuemer befugnisseUeberschritten : Wertung) : Anspruchsfolge := folgtWenn (und istEigentuemer befugnisseUeberschritten)

/-- § 93 Abs 1: Zulässig ist die Beschlagnahme zur Sicherung beantragter Maßnahmen, auf Antrag des Privatanklägers, an Gegenständen, die ihnen unterliegen. Ob sie angeordnet
    wird, entscheidet das Gericht („können“).
    @key 10001848/p93/abs1 -/
def beschlagnahmeZulaessig (antragPrivatanklaeger massnahmeBeantragt unterliegtDenMassnahmen : Wertung) : Wertung :=
  und antragPrivatanklaeger (und massnahmeBeantragt unterliegtDenMassnahmen)

/-- § 93 Abs 2 Satz 4: Die Beschlagnahme ist aufzuheben, wenn angemessene Sicherheit geleistet wird.
    @key 10001848/p93/abs2/satz4 -/
def aufzuheben (beschlagnahmeBewilligt angemesseneSicherheitGeleistet : Wertung) : Anspruchsfolge := folgtWenn (und beschlagnahmeBewilligt angemesseneSicherheitGeleistet)

/-- § 93 Abs 3: Dauer der Beschlagnahme, wenn sie nicht früher aufgehoben wird: bis zur rechtskräftigen Erledigung des Vernichtungsantrags und bei Anordnung bis zur
    Vollstreckung.
    @key 10001848/p93/abs3 -/
def beschlagnahmeAufrecht (frueherAufgehoben antragRechtskraeftigErledigt massnahmeAngeordnet vollstreckt : Bool) : Bool :=
  !frueherAufgehoben && (!antragRechtskraeftigErledigt || (massnahmeAngeordnet && !vollstreckt))

/-- § 93 Abs 4: Beschwerde binnen 14 Tagen ab Bekanntmachung. Ob die Frist läuft, richtet sich nach § 88 Abs 1 StPO (Lesart, § 93 nennt den Beginn nicht): zugestellt ohne
    Rechtsmittelbelehrung läuft sie nicht, bei mündlicher Verkündung offen. `ja` = rechtzeitig.
    @key 10001848/p93/abs4 -/
def beschwerdeRechtzeitig (zugestellt mitBelehrung : Bool) (bekanntmachung beschwerde : Datum) : Wertung :=
  match AustrianLawLean.StPO.Beschluesse.bekanntmachungLoestFristAus zugestellt mitBelehrung false with
  | .besteht => ofBool (AustrianLawLean.StPO.Fristberechnung84.tagesfristRechtzeitig (argKalender .offen) bekanntmachung.toTag 14 beschwerde.toTag)
  | .ausgeschlossen => ja
  | _ => offen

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

/-- Wie der Antrag auf Vernichtung oder Unbrauchbarmachung ausgegangen ist. -/
inductive Vernichtungsausgang where
  | nochNichtEntschieden
  | erkannt
  | nichtErkannt
  /-- Eine Vereinbarung der Parteien beendet die Sache ohne Entscheidung über den Antrag; `vorbehalten`: Der Ersatz ist darin vorbehalten. -/
  | vereinbarung (vorbehalten : Bool)
  deriving DecidableEq, Repr

/-- § 93 Abs 5: Ersatz der durch die Beschlagnahme verursachten Vermögensnachteile, wenn das Gericht nicht auf Vernichtung erkennt. Beendet eine Vereinbarung die Sache ohne
    Entscheidung, nur bei Vorbehalt in der Vereinbarung.
    @key 10001848/p93/abs5/satz1
    @key 10001848/p93/abs5/satz2 -/
def beschlagnahmeErsatz (beschlagnahmt : Bool) (nachteilVerursacht : Wertung) (a : Vernichtungsausgang) : Anspruchsfolge :=
  if !beschlagnahmt || nachteilVerursacht = nein then .nichtAusDieser
  else match a with
    | .erkannt => .nichtAusDieser
    | .nochNichtEntschieden => .offen
    | .vereinbarung false => .ausgeschlossen
    | .vereinbarung true | .nichtErkannt => folgtWenn nachteilVerursacht

/-! ## Sätze -/

/-- Ein vorsätzliches Hochladen eines fremden Fotos ist eine Tat. -/
def hochladen : Tat := ⟨.verwertungsrecht .lichtbildOderSchalltraeger, ja, ja, nein, .auchAnderes, nein, nein, ⟨2027, 1, 1⟩⟩

theorem strafbar_beispiele :
    hochladen.strafbar = ja ∧ ({ hochladen with vorsaetzlich := nein } : Tat).strafbar = nein ∧ ({ hochladen with eingriff := offen } : Tat).strafbar = offen ∧
    ({ hochladen with art := .verwertungsrecht .persoenlichkeitOderTitel } : Tat).strafbar = nein ∧
    ({ hochladen with art := .technischerSchutz } : Tat).strafbar = ja ∧ ({ hochladen with tag := ⟨2022, 3, 31⟩ } : Tat).strafbar = ja ∧
    ({ hochladen with art := .verwertungsrecht .presseveroeffentlichung, tag := ⟨2022, 3, 31⟩ } : Tat).strafbar = nein ∧
    ({ hochladen with art := .verwertungsrecht .presseveroeffentlichung, tag := ⟨2022, 4, 1⟩ } : Tat).strafbar = ja ∧
    ({ hochladen with tag := ⟨2003, 6, 30⟩ } : Tat).strafbar = offen ∧ ({ hochladen with tag := ⟨2003, 7, 1⟩ } : Tat).strafbar = ja ∧
    ({ hochladen with nutzung := .nurVervielfaeltigen, zumEigenenGebrauch := ja } : Tat).strafbar = nein ∧
    ({ hochladen with nutzung := .nurFesthalten, unentgeltlichAufBestellung := ja } : Tat).strafbar = nein ∧
    ({ hochladen with nutzung := .auchAnderes, zumEigenenGebrauch := ja } : Tat).strafbar = ja ∧
    ({ hochladen with nutzung := .nurVervielfaeltigen } : Tat).strafbar = ja := by decide

theorem urhg_strafrahmen_beispiele :
    hochladen.hoechststrafe = .freiheitBisSechsMonateOderGeld ∧ ({ hochladen with gewerbsmaessig := ja } : Tat).hoechststrafe = .freiheitBisZweiJahre ∧
    ({ hochladen with gewerbsmaessig := offen } : Tat).hoechststrafe = .offen ∧ ({ hochladen with vorsaetzlich := nein } : Tat).hoechststrafe = .keine ∧
    ({ hochladen with vorsaetzlich := offen } : Tat).hoechststrafe = .offen ∧
    hochladen.verjaehrung = some (.jahre 1) ∧ ({ hochladen with gewerbsmaessig := ja } : Tat).verjaehrung = some (.jahre 5) ∧
    ({ hochladen with vorsaetzlich := nein } : Tat).verjaehrung = none ∧
    leiterStrafbar hochladen ja ja ja ja = ja ∧ leiterStrafbar ({ hochladen with vorsaetzlich := nein } : Tat) ja ja ja ja = ja ∧
    leiterStrafbar ({ hochladen with eingriff := nein } : Tat) ja ja ja ja = nein ∧
    leiterStrafbar ({ hochladen with nutzung := .nurVervielfaeltigen, zumEigenenGebrauch := ja } : Tat) ja ja ja ja = nein ∧
    leiterStrafbar ({ hochladen with art := .verwertungsrecht .persoenlichkeitOderTitel } : Tat) ja ja ja ja = nein ∧
    leiterStrafbar hochladen nein ja ja ja = nein ∧ leiterStrafbar hochladen ja nein ja ja = nein ∧ leiterStrafbar hochladen ja ja nein ja = nein ∧
    leiterStrafbar hochladen ja ja ja nein = nein ∧ verfolgungAusgeschlossen true false false = .nichtAusDieser ∧
    verfolgungAusgeschlossen false false false = .ausgeschlossen ∧ veroeffentlichungImStrafurteil true true ja = .besteht ∧
    veroeffentlichungImStrafurteil false true ja = .offen ∧ veroeffentlichungImStrafurteil false true offen = .offen ∧
    veroeffentlichungImStrafurteil false true nein = .nichtAusDieser ∧ veroeffentlichungImStrafurteil false false ja = .nichtAusDieser ∧
    veroeffentlichungImStrafurteil true false ja = .nichtAusDieser ∧ veroeffentlichungImStrafurteil true true nein = .nichtAusDieser := by decide

theorem vernichtung_beispiele :
    vernichtungImUrteil true true false (.gegenstand ja) = .besteht ∧ vernichtungImUrteil true true false (.gegenstand nein) = .nichtAusDieser ∧
    vernichtungImUrteil true true false (.mittel ja nein) = .besteht ∧ vernichtungImUrteil true true false (.mittel nein ja) = .besteht ∧
    vernichtungImUrteil true true false (.mittel nein nein) = .nichtAusDieser ∧ vernichtungImUrteil true true true (.gegenstand ja) = .ausgeschlossen ∧
    vernichtungImUrteil false true false (.gegenstand ja) = .nichtAusDieser ∧ vernichtungImUrteil true false false (.gegenstand ja) = .nichtAusDieser ∧
    objektivesVerfahren ja ja ja = .besteht ∧ objektivesVerfahren nein ja ja = .nichtAusDieser ∧ objektivesVerfahren ja nein ja = .nichtAusDieser ∧
    objektivesVerfahren ja ja nein = .nichtAusDieser ∧ teileImStrafurteil ja true = .besteht ∧ teileImStrafurteil ja false = .nichtAusDieser ∧
    eigentuemerZuLaden ja ja = ja ∧ eigentuemerZuLaden ja nein = nein ∧ eigentuemerZuLaden nein ja = nein ∧ eigentuemerBefugnisse ja ja = .besteht ∧
    eigentuemerBefugnisse ja nein = .nichtAusDieser ∧ eigentuemerBefugnisse nein ja = .nichtAusDieser ∧ eigentuemerNichtigkeit ja ja = .besteht ∧
    eigentuemerNichtigkeit nein ja = .nichtAusDieser ∧ eigentuemerNichtigkeit ja nein = .nichtAusDieser ∧ beschlagnahmeZulaessig ja ja ja = ja ∧
    beschlagnahmeZulaessig nein ja ja = nein ∧ beschlagnahmeZulaessig ja nein ja = nein ∧ beschlagnahmeZulaessig ja ja nein = nein ∧
    aufzuheben ja ja = .besteht ∧ aufzuheben ja nein = .nichtAusDieser ∧ aufzuheben nein ja = .nichtAusDieser := by decide

theorem beschlagnahme_dauer :
    beschlagnahmeAufrecht false false false false = true ∧ beschlagnahmeAufrecht true false false false = false ∧
    beschlagnahmeAufrecht false true false false = false ∧ beschlagnahmeAufrecht false true true false = true ∧
    beschlagnahmeAufrecht false true true true = false ∧ beschlagnahmeErsatz true ja .nichtErkannt = .besteht ∧
    beschlagnahmeErsatz true ja .erkannt = .nichtAusDieser ∧ beschlagnahmeErsatz true ja .nochNichtEntschieden = .offen ∧
    beschlagnahmeErsatz true ja (.vereinbarung false) = .ausgeschlossen ∧ beschlagnahmeErsatz true ja (.vereinbarung true) = .besteht ∧
    beschlagnahmeErsatz false ja .nichtErkannt = .nichtAusDieser ∧ beschlagnahmeErsatz true nein .nichtErkannt = .nichtAusDieser ∧
    beschlagnahmeErsatz true offen .nichtErkannt = .offen ∧ beschwerdeAufschiebend .anordnung = false ∧ beschwerdeAufschiebend .einschraenkung = true ∧
    beschwerdeAufschiebend .aufhebung = true := by decide

/-- Zustellung samt Belehrung am 1. März 2027: Der 15. März ist der letzte Tag; ohne Belehrung läuft die Frist nicht. -/
theorem beschlagnahme_frist :
    beschwerdeRechtzeitig true true ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = ja ∧ beschwerdeRechtzeitig true true ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = nein ∧
    beschwerdeRechtzeitig true true ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = ja ∧ beschwerdeRechtzeitig true false ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = ja ∧
    beschwerdeRechtzeitig false false ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = offen := by decide +kernel

end AustrianLawLean.UrhG.Strafen
