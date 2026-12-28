import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sozialrechtssachen: Gegenstand, Klage gegen den Bescheid, Säumnisklage (§§ 64 bis 70, 73, 84 ASGG)

Wann Sie in einer Sozialrechtssache (Pension, Pflegegeld, Krankengeld, Unfallrente, Kinderbetreuungsgeld, Insolvenz-Entgelt) vor das
Arbeits- und Sozialgericht gehen können und wie lange dafür Zeit ist.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 64 (`NOR12011324`), § 65
(`NOR40257215`), § 66 (`NOR40099720`), § 67 (`NOR40150743`), § 68 (`NOR12014379`), § 69 (`NOR12011329`), § 70 (`NOR12011330`),
§ 73 (`NOR12011333`), § 84 (`NOR12011344`).

Übergang: § 65 Abs 1 Z 1 und 2 über den Angehörigenbonus seit 23. Dezember 2023 (§ 98 Abs 33, RIS `NOR40279873`), § 67 Abs 1 Z 3 seit
1. Jänner 2014 (§ 98 Abs 29).

Zitate:
* **§ 65 Abs 1 ASGG** (`NOR40257215`): „Sozialrechtssachen sind Rechtsstreitigkeiten über“ … „soweit hiebei nicht die Versicherungszugehörigkeit, die Versicherungszuständigkeit, die Leistungszugehörigkeit oder die Leistungszuständigkeit in Frage stehen“.
* **§ 65 Abs 2 ASGG** (`NOR40257215`): „Unter den Abs. 1 fallen auch Klagen auf Feststellung.“
* **§ 67 Abs 1 ASGG** (`NOR40150743`): „den Bescheid nicht innerhalb von sechs Monaten – handelt es sich um Leistungen aus der Krankenversicherung nicht innerhalb von drei Monaten – erlassen hat“.
* **§ 67 Abs 2 ASGG** (`NOR40150743`): „bei sonstigem Verlust der Möglichkeit der gerichtlichen Geltendmachung des Anspruchs innerhalb der unerstreckbaren Frist von vier Wochen – handelt es sich um Leistungen der Pensionsversicherung oder nach dem Bundespflegegeldgesetz von drei Monaten – ab Zustellung des Bescheides erhoben werden. Die Tage des Postenlaufs werden in die Frist nicht eingerechnet.“
* **§ 68 Abs 1 ASGG** (`NOR12014379`): „eine wesentliche Änderung des zuletzt festgestellten Gesundheitszustandes glaubhaft zu machen“.
* **§ 70 Abs 2 ASGG** (`NOR12011330`): „innerhalb der unerstreckbaren Frist von vier Wochen nach Zustellung der Ablehnung“.
* **§ 73 ASGG** (`NOR12011333`): „so ist die Klage in jeder Lage des Verfahrens zurückzuweisen.“
* **§ 84 ASGG** (`NOR12011344`): „Die Klage gilt als beim zuständigen Gericht eingebracht.“
* **§ 98 Abs 33 ASGG** (`NOR40279873`): „nach dem Tag der Kundmachung erlassen wurde, oder eine Klage nach § 67 Abs. 1 Z 2 nach dem Tag der Kundmachung eingebracht wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §67" --gericht Justiz`, 57 Treffer, nur Rechtssätze; alle durchgesehen).

* **RS0085647** (`ECLI:AT:OGH0002:1989:RS0085647`, 9ObA289/89; 1989-12-06): »Bei der Klagefrist des § 67 Abs 2 ASGG handelt es sich um eine prozessuale Frist.«
* **RS0036524** (`ECLI:AT:OGH0002:1993:RS0036524`; 2020-11-24): »Bei der gesetzlichen Frist für die Klage gegen einen Bescheid des Versicherungsträgers handelt es sich um eine prozessuale Frist, gegen deren Versäumung die Wiedereinsetzung in den vorigen Stand zulässig ist.«
  Folge: Das Fristende verschiebt sich nach § 126 Abs 2 ZPO, Monate zählen nach § 125 Abs 2 ZPO.
* **RS0116165** (`ECLI:AT:OGH0002:2002:RS0116165`; 2002-01-29): »Enthält die Rechtsmittelbelehrung im Bescheid eine längere als die gesetzlich vorgesehene Klagefrist und bringt der Kläger die Klage innerhalb der angegebenen (längeren) Frist ein, so gilt sie als rechtzeitig«
* **RS0085636** (`ECLI:AT:OGH0002:1991:RS0085636`; 2026-03-25): Eine zu frühe Säumnisklage kann nur dann als unzulässig behandelt werden, wenn die Säumnis zum Schluss der Verhandlung erster Instanz noch immer fehlt.
* **RS0085633** (`ECLI:AT:OGH0002:1995:RS0085633`; 2017-04-25): »Säumnis im Sinn des § 67 Abs 1 Z 2 ASGG liegt nur dann nicht vor, wenn der Versicherungsträger die Sachentscheidung binnen sechs Monaten erlassen hat.«
* **RS0085668** (`ECLI:AT:OGH0002:1990:RS0085668`; 2025-03-18): »Gelingt dem Versicherten die Glaubhaftmachung nämlich nicht, ist seine Klage gemäß § 73 ASGG wegen Unzulässigkeit des Rechtswegs zurückzuweisen.«
* **RW0000353** (`ECLI:AT:OLG0009:2006:RW0000353`; OLG Wien; 2006-08-23): »Die Bestimmung des § 73 Abs 2 ZPO ist sinngemäß auch auf die Klagefrist des § 67 Abs 2 ASGG anzuwenden.«
  Ein Antrag auf Verfahrenshilfe innerhalb der Frist wirkt auf die Klagefrist (`ZPO/VerfahrenshilfeFristlauf.lean`).

## Befunde

* **Bei Pension und Pflegegeld drei Monate, sonst vier Wochen (`asgg_klagefrist_beispiele`).**
* **Die Säumnisklage hat keine Frist, aber eine Wartezeit (`asgg_saeumnis_beispiele`).** Der Sommer verlängert nichts (§ 39 Abs 4 ASGG,
  `ASGG/Fristen.lean`); der Säumniszeitraum des Versicherungsträgers endet ohne Verschiebung auf einen Werktag.

## Annahmen

* Die Wartezeit nach § 67 Abs 1 Z 2 ist reiner Zeitablauf; eine Klage ist erst nach dem Tag zulässig, an dem sie abgelaufen ist.
* Die Jahresfrist nach § 67 Abs 1 Z 3 läuft ab dem Eingang des Widerspruchs; die Aussetzung verlängert sie um die Tage der Aussetzung.
* Die Klagefrist wird mit dem Tag der Aufgabe zur Post gewahrt (§ 67 Abs 2 letzter Satz); andere Einbringungswege regelt das Modul nicht.
* Überschneidet sich eine Frist mit der Unterbrechung im Frühjahr 2020, ist das Ergebnis `offen`, soweit es nicht ohnehin rechtzeitig ist.

## Nicht modelliert

* Fassungen vor der angegebenen Geltung (§ 65 vor dem 23. Dezember 2023, § 67 Abs 1 Z 3 vor 2014, § 67 Abs 2 vor dem 1. Juli 1993):
  `offen`.
* Eine kürzere oder fehlende Rechtsmittelbelehrung im Bescheid; die Sperrfrist nach § 362 ASVG; die Säumnis nach § 27 Abs 4 KBGG selbst
  (`KBGG/WahlLeistungsart.lean`).
* Ob die zu frühe Säumnisklage durch einen späteren abweisenden Bescheid heilt (OGH RS0110573).
* @nicht-modelliert 10000813/p64/t1: Verweis auf den I. Abschnitt ohne eigene Rechtsfolge.
* @nicht-modelliert 10000813/p66/abs2: Gleichstellung der BPGG-Leistungen; die Funktionen führen das Pflegegeld als Leistung mit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64 bis 70, 73, 84 ASGG, OGH RS0036524, RS0085647, RS0116165, RS0085668 | `asgg_klagefrist_beispiele`, `asgg_saeumnis_beispiele`, `asgg_gegenstand`

namespace AustrianLawLean.ASGG.Sozialklage67

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel Ende)
open AustrianLawLean.ZPO.Fristberechnung125 (Kalendertag)

/-- Worum gestritten wird, nach der Aufzählung des § 65 Abs 1. Versicherungspflicht und Arbeitslosengeld stehen nicht darin. -/
inductive Gegenstand where
  /-- Z 1: Anspruch auf Versicherungs- oder Pflegegeldleistung (Pension, Krankengeld, Unfallrente, Pflegegeld). -/
  | leistungsanspruch
  /-- Z 1: Angehörigenbonus. -/
  | angehoerigenbonus
  /-- Z 2: Pflicht zum Rückersatz. -/
  | rueckersatz
  /-- Z 3: Ersatzanspruch eines Trägers der Sozialhilfe. -/
  | sozialhilfeErsatz
  /-- Z 4: Versicherungszeiten der Pensionsversicherung. -/
  | versicherungszeiten
  /-- Z 4: Kontoerstgutschrift und Ergänzungsgutschrift. -/
  | kontoerstgutschrift
  /-- Z 5: Kostenersatzpflicht eines Versicherungsträgers. -/
  | kostenersatzTraeger
  /-- Z 5: Kostenersatzpflicht eines Versicherten. -/
  | kostenersatzVersicherter
  /-- Z 6: Sonderunterstützung. -/
  | sonderunterstuetzung
  /-- Z 7: Insolvenz-Entgelt. -/
  | insolvenzEntgelt
  /-- Z 8: Sonderruhegeld. -/
  | sonderruhegeld
  /-- Z 8: Kinderbetreuungsgeld. -/
  | kinderbetreuungsgeld
  /-- Z 8: Beihilfe zum pauschalen Kinderbetreuungsgeld. -/
  | beihilfeKbg
  /-- Z 8: Familienzeitbonus. -/
  | familienzeitbonus
  /-- Versicherungspflicht, Beiträge: nicht in § 65. -/
  | versicherungspflicht
  /-- Arbeitslosengeld: nicht in § 65. -/
  | arbeitslosengeld
  deriving DecidableEq, Repr

/-- Die Ziffer des § 65 Abs 1, unter die der Gegenstand fällt (`none`: keine). -/
def ziffer : Gegenstand → Option Nat
  | .leistungsanspruch | .angehoerigenbonus => some 1
  | .rueckersatz => some 2
  | .sozialhilfeErsatz => some 3
  | .versicherungszeiten | .kontoerstgutschrift => some 4
  | .kostenersatzTraeger | .kostenersatzVersicherter => some 5
  | .sonderunterstuetzung => some 6
  | .insolvenzEntgelt => some 7
  | .sonderruhegeld | .kinderbetreuungsgeld | .beihilfeKbg | .familienzeitbonus => some 8
  | .versicherungspflicht | .arbeitslosengeld => none

/-- § 65 Abs 1: Ist der Streit eine Sozialrechtssache? `offen` für Fälle vor der Fassung vom 23. Dezember 2023. In Z 1 ist der Streit
    ausgenommen, soweit die Versicherungs- oder Leistungszugehörigkeit oder -zuständigkeit in Frage steht. Abs 2: auch
    Feststellungsklagen.
    * @key 10000813/p65/abs1/satz1
    * @key 10000813/p65/abs1/z1
    * @key 10000813/p65/abs1/z2
    * @key 10000813/p65/abs1/z3
    * @key 10000813/p65/abs1/z4
    * @key 10000813/p65/abs1/z5
    * @key 10000813/p65/abs1/z6
    * @key 10000813/p65/abs1/z7
    * @key 10000813/p65/abs1/z8
    * @key 10000813/p65/abs2/satz1
    * @key 10000813/p65/abs2/satz2 -/
def istSozialrechtssache (stichtag : Datum) (zustaendigkeitStrittig : Bool) (g : Gegenstand) : Wertung :=
  if Datum.lt stichtag ⟨2023, 12, 23⟩ then .offen
  else match ziffer g with
    | none => .nein
    | some 1 => Wertung.ofBool (!zustaendigkeitStrittig)
    | some _ => .ja

/-- Die Parteien einer Sozialrechtssache (§ 66 Abs 1). -/
inductive Partei where
  | sozialversicherungstraeger
  | sozialhilfetraeger
  | iefGeschaeftsstelle
  | entscheidungstraegerBPGG
  | andere
  deriving DecidableEq, Repr

/-- § 66 Abs 1: Gelten die Bestimmungen über Versicherungsträger für diese Partei? Sonst gelten die über Versicherte.
    * @key 10000813/p66/abs1 -/
def giltWieVersicherungstraeger : Partei → Bool
  | .andere => false
  | _ => true

/-! ## § 67 Abs 2: die Klagefrist -/

/-- Wonach sich die Dauer der Klagefrist richtet. -/
inductive Leistungsgruppe where
  /-- Leistungen der Pensionsversicherung. -/
  | pension
  /-- Leistungen nach dem Bundespflegegeldgesetz. -/
  | pflegegeld
  /-- Alles andere (Kranken-, Unfallversicherung, Kinderbetreuungsgeld, Insolvenz-Entgelt usw). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Dauer der Klagefrist, in Wochen oder in Monaten. -/
inductive Dauer where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 67 Abs 2: drei Monate bei Pension oder Pflegegeld, sonst vier Wochen.
    * @key 10000813/p67/abs2/satz1 -/
def klagefrist : Leistungsgruppe → Dauer
  | .pension | .pflegegeld => .monate 3
  | .sonstige => .wochen 4

/-- Das Ende der Klagefrist ab der Zustellung: Monate nach § 125 Abs 2 ZPO, Wochen als Tage, verschoben nach § 126 Abs 2 ZPO.
    * @key 10000813/p67/abs2/satz1 -/
def fristEndeKlage (zustellung : Kalendertag) (g : Leistungsgruppe) : Ende :=
  let rechnerisch := match klagefrist g with
    | .monate n => (Datum.plusMonate zustellung.1 n).toTag
    | .wochen n => zustellung.1.toTag + 7 * n
  Regel.zpo126.ende (argKalender .offen) rechnerisch

/-- Überschneidet sich eine Frist, die am Tag `beginn` beginnt und spätestens am Tag `ende` endet, mit der Unterbrechung im Frühjahr
    2020 (16. März bis 30. April 2020)? -/
def ueberFruehjahr2020 (beginn ende : Nat) : Bool :=
  beginn ≤ (⟨2020, 4, 30⟩ : Datum).toTag && (⟨2020, 3, 16⟩ : Datum).toTag ≤ ende

/-- § 67 Abs 2: Ist die am Tag `aufgegeben` zur Post gegebene Klage rechtzeitig? `belehrtBis` ist das Ende einer längeren Frist, die
    die Rechtsmittelbelehrung des Bescheides nennt (OGH RS0116165). Der Postenlauf zählt nicht.
    * @key 10000813/p67/abs2/satz1
    * @key 10000813/p67/abs2/satz2 -/
def klageRechtzeitig (zustellung : Kalendertag) (g : Leistungsgruppe) (aufgegeben : Datum) (belehrtBis : Option Datum) : Wertung :=
  if Datum.lt zustellung.1 ⟨1993, 7, 1⟩ then .offen
  else if belehrtBis.any (Datum.le aufgegeben) then .ja
  else
    let e := fristEndeKlage zustellung g
    let w := e.rechtzeitig aufgegeben.toTag
    if w = .ja then .ja
    else if ueberFruehjahr2020 zustellung.1.toTag e.spaet then .offen
    else w

/-! ## § 67 Abs 1: erst Bescheid oder Säumnis -/

/-- § 67 Abs 1 Z 2: die Wartezeit in Monaten, drei bei der Krankenversicherung, sonst sechs.
    * @key 10000813/p67/abs1/z2/satz1 -/
def wartezeitMonate (krankenversicherung : Bool) : Nat := if krankenversicherung then 3 else 6

/-- § 67 Abs 1 Z 2: Ist der Versicherungsträger am `stichtag` (Schluss der Verhandlung erster Instanz) säumig? Ohne Bescheid nach Ablauf
    der Wartezeit ab Eingang des Antrags (auf Bescheid: lit a; sonst auf die Leistung: lit b). Die Wartezeit verschiebt sich nicht.
    * @key 10000813/p67/abs1/z2/satz1
    * @key 10000813/p67/abs1/z2/lita
    * @key 10000813/p67/abs1/z2/litb -/
def saeumig (antragEingang : Kalendertag) (krankenversicherung bescheidErlassen : Bool) (stichtag : Datum) : Wertung :=
  if bescheidErlassen then .nein
  else if Datum.lt antragEingang.1 ⟨1993, 7, 1⟩ then .offen
  else
    let ende := (Datum.plusMonate antragEingang.1 (wartezeitMonate krankenversicherung)).toTag
    if ueberFruehjahr2020 antragEingang.1.toTag ende then .offen
    else Wertung.ofBool (ende < stichtag.toTag)

/-- § 67 Abs 1 Z 3: Säumnis beim Widerspruch gegen die Kontoerstgutschrift: ein Jahr ab Eingang, verlängert um die Tage der Aussetzung.
    * @key 10000813/p67/abs1/z3 -/
def widerspruchSaeumig (widerspruchEingang : Kalendertag) (aussetzungTage : Nat) (stichtag : Datum) : Wertung :=
  if Datum.lt widerspruchEingang.1 ⟨2014, 1, 1⟩ then .offen
  else Wertung.ofBool ((Datum.plusJahre widerspruchEingang.1 1).toTag + aussetzungTage < stichtag.toTag)

/-- Darf der Versicherte klagen? Z 1, 4, 6 bis 8 und der Kostenersatz des Trägers: Bescheid oder Säumnis (§ 67 Abs 1); Rückersatz
    und Kostenersatz des Versicherten: nur mit Bescheid (§ 69 Satz 1); Sozialhilfeersatz: § 70 (hier `offen`); was keine Sozialrechtssache
    ist, führt nicht vor diese Gerichte. `saeumnis` ist `saeumig`, bei der Kontoerstgutschrift `widerspruchSaeumig`.
    * @key 10000813/p67/abs1/satz1
    * @key 10000813/p67/abs1/z1
    * @key 10000813/p69/t1/satz1 -/
def klageErlaubt (g : Gegenstand) (bescheidErlassen : Bool) (saeumnis : Wertung) : Wertung :=
  match ziffer g with
  | none => .nein
  | some 3 => .offen
  | some _ =>
    match g with
    | .rueckersatz | .kostenersatzVersicherter => Wertung.ofBool bescheidErlassen
    | _ => if bescheidErlassen then .ja else saeumnis

/-- § 73: Die Klage ist zurückzuweisen, wenn die Voraussetzungen nicht vorliegen (hier §§ 67 und 69; für § 70 siehe
    `sozialhilfeKlageErlaubt`, für § 72 Z 2 lit d `Klagewirkung71.neueKlageNachRuecknahme`).
    * @key 10000813/p73/t1 -/
def klageZurueckzuweisen (g : Gegenstand) (bescheidErlassen : Bool) (saeumnis : Wertung) : Wertung :=
  (klageErlaubt g bescheidErlassen saeumnis).nicht

/-! ## § 68: trotz Zurückweisung in die Sache -/

/-- Welche Zurückweisung vorliegt. -/
inductive Zurueckweisung where
  /-- Des Antrags in den Fällen des § 362 ASVG. -/
  | asvg362
  /-- Des Antrags in den Fällen des § 25 Abs 2 BPGG. -/
  | bpgg25Abs2
  /-- Eine andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 68: Entscheidet das Gericht trotz Zurückweisung in der Sache? Wenn die wesentliche Änderung (Gesundheitszustand, beim
    Pflegegeld: Anspruchsvoraussetzungen) glaubhaft gemacht wird. Die Klagefrist nach § 67 Abs 2 gilt sinngemäß.
    * @key 10000813/p68/abs1/satz1
    * @key 10000813/p68/abs2 -/
def gerichtEntscheidetInDerSache (z : Zurueckweisung) (aenderungGlaubhaft : Wertung) : Wertung :=
  match z with
  | .andere => .nein
  | _ => aenderungGlaubhaft

/-! ## § 69 Satz 2 und § 70 -/

/-- § 70 Abs 1: Darf der Träger der Sozialhilfe seinen Ersatzanspruch einklagen? Bei schriftlicher Ablehnung oder ohne schriftliche
    Stellungnahme innerhalb von sechs Monaten nach der Anmeldung.
    * @key 10000813/p70/abs1/satz1
    * @key 10000813/p70/abs1/z1
    * @key 10000813/p70/abs1/z2 -/
def sozialhilfeKlageErlaubt (schriftlichAbgelehnt stellungnahmeInDerFrist : Bool) (anmeldung : Kalendertag) (stichtag : Datum) : Wertung :=
  Wertung.ofBool (schriftlichAbgelehnt ||
    (!stellungnahmeInDerFrist && decide ((Datum.plusMonate anmeldung.1 6).toTag < stichtag.toTag)))

/-- § 70 Abs 2: Die Klage nach einer Ablehnung: vier Wochen ab Zustellung, unerstreckbar; Postenlauf zählt nicht.
    * @key 10000813/p70/abs2/satz1
    * @key 10000813/p70/abs2/satz2 -/
def fristEndeSozialhilfe (zustellung : Kalendertag) : Ende :=
  fristEndeKlage zustellung .sonstige

/-- § 68 Abs 1 Satz 2 und § 69 Satz 2: Die Klage in diesen Fällen hat dieselbe Frist wie nach § 67 Abs 2.
    * @key 10000813/p68/abs1/satz2
    * @key 10000813/p69/t1/satz2 -/
def fristEndeSinngemaess (zustellung : Kalendertag) (g : Leistungsgruppe) : Ende :=
  fristEndeKlage zustellung g

/-! ## § 84: beim Versicherungsträger einbringen -/

/-- § 84: Gilt eine beim Versicherungsträger eingebrachte Klage als beim zuständigen Gericht eingebracht? Ja beim Träger, der den
    Bescheid erlassen hat, außer in Sozialhilfesachen (Z 3) und bei Gegenständen ohne Ziffer; sonst regelt § 84 nichts (`offen`).
    * @key 10000813/p84/t1/satz1
    * @key 10000813/p84/t1/satz2 -/
def giltAlsBeiGericht (g : Gegenstand) (beimBescheidtraeger : Bool) : Wertung :=
  match ziffer g with
  | none | some 3 => .offen
  | some _ => if beimBescheidtraeger then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- **Satz (Aufzählung):** Arbeitslosengeld und Versicherungspflicht sind keine Sozialrechtssachen nach § 65; Insolvenz-Entgelt ist es. -/
theorem asgg_gegenstand :
    istSozialrechtssache ⟨2026, 12, 28⟩ false .arbeitslosengeld = .nein ∧
    istSozialrechtssache ⟨2026, 12, 28⟩ false .versicherungspflicht = .nein ∧
    istSozialrechtssache ⟨2026, 12, 28⟩ false .insolvenzEntgelt = .ja ∧
    istSozialrechtssache ⟨2026, 12, 28⟩ true .leistungsanspruch = .nein ∧
    istSozialrechtssache ⟨2023, 1, 1⟩ false .leistungsanspruch = .offen := by
  decide +kernel

/-- **Satz (Dauer):** Pension und Pflegegeld drei Monate, alles andere vier Wochen. -/
theorem asgg_klagefrist_dauer :
    klagefrist .pension = .monate 3 ∧ klagefrist .pflegegeld = .monate 3 ∧ klagefrist .sonstige = .wochen 4 := by
  decide

/-- **Satz (Beispiele):** Bescheid zugestellt am 10. September 2026: beim Pflegegeld endet die Frist am 10. Dezember 2026, sonst am
    8. Oktober 2026. Eine am Tag danach aufgegebene Klage ist zu spät, außer die Belehrung nannte eine längere Frist. -/
theorem asgg_klagefrist_beispiele :
    fristEndeKlage ⟨⟨2026, 9, 10⟩, by decide⟩ .pflegegeld = .am (⟨2026, 12, 10⟩ : Datum).toTag ∧
    fristEndeKlage ⟨⟨2026, 9, 10⟩, by decide⟩ .sonstige = .am (⟨2026, 10, 8⟩ : Datum).toTag ∧
    klageRechtzeitig ⟨⟨2026, 9, 10⟩, by decide⟩ .sonstige ⟨2026, 10, 9⟩ none = .nein ∧
    klageRechtzeitig ⟨⟨2026, 9, 10⟩, by decide⟩ .sonstige ⟨2026, 10, 9⟩ (some ⟨2026, 10, 15⟩) = .ja ∧
    klageRechtzeitig ⟨⟨2026, 9, 10⟩, by decide⟩ .sonstige ⟨2026, 10, 15⟩ (some ⟨2026, 10, 15⟩) = .ja ∧
    klageRechtzeitig ⟨⟨2020, 3, 10⟩, by decide⟩ .sonstige ⟨2020, 6, 1⟩ none = .offen := by
  decide +kernel

/-- **Satz (Wochenende):** Vier Wochen ab dem 31. Oktober 2026 enden rechnerisch am Samstag, dem 28. November; letzter Tag ist Montag,
    der 30. November. -/
theorem asgg_klagefrist_wochenende :
    fristEndeKlage ⟨⟨2026, 10, 31⟩, by decide⟩ .sonstige = .am (⟨2026, 11, 30⟩ : Datum).toTag := by
  decide +kernel

/-- **Satz (Säumnis):** Antrag am 1. Juni 2026: in der Krankenversicherung ist der Träger am 1. September 2026 noch nicht säumig, am
    2. September schon; sonst erst ab 2. Dezember 2026. -/
theorem asgg_saeumnis_beispiele :
    saeumig ⟨⟨2026, 6, 1⟩, by decide⟩ true false ⟨2026, 9, 1⟩ = .nein ∧
    saeumig ⟨⟨2026, 6, 1⟩, by decide⟩ true false ⟨2026, 9, 2⟩ = .ja ∧
    saeumig ⟨⟨2026, 6, 1⟩, by decide⟩ false false ⟨2026, 12, 1⟩ = .nein ∧
    saeumig ⟨⟨2026, 6, 1⟩, by decide⟩ false false ⟨2026, 12, 2⟩ = .ja ∧
    klageErlaubt .leistungsanspruch false (saeumig ⟨⟨2026, 6, 1⟩, by decide⟩ false false ⟨2026, 12, 2⟩) = .ja ∧
    klageErlaubt .rueckersatz false .ja = .nein := by
  decide +kernel

/-- Alle Gegenstände in der Reihenfolge des Typs (für die Tabellensätze). -/
def musterAlleGegenstaende : List Gegenstand :=
  [.leistungsanspruch, .angehoerigenbonus, .rueckersatz, .sozialhilfeErsatz, .versicherungszeiten, .kontoerstgutschrift,
    .kostenersatzTraeger, .kostenersatzVersicherter, .sonderunterstuetzung, .insolvenzEntgelt, .sonderruhegeld, .kinderbetreuungsgeld,
    .beihilfeKbg, .familienzeitbonus, .versicherungspflicht, .arbeitslosengeld]

/-- **Satz (Ziffern und Klage):** die Ziffer je Gegenstand, ob geklagt werden darf und ob die Klage beim Träger als bei Gericht
    eingebracht gilt. -/
theorem asgg_ziffern_tabelle :
    musterAlleGegenstaende.map ziffer =
      [some 1, some 1, some 2, some 3, some 4, some 4, some 5, some 5, some 6, some 7, some 8, some 8, some 8, some 8, none, none] ∧
    musterAlleGegenstaende.map (klageErlaubt · true .nein) =
      [.ja, .ja, .ja, .offen, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .nein, .nein] ∧
    musterAlleGegenstaende.map (klageErlaubt · false .ja) =
      [.ja, .ja, .nein, .offen, .ja, .ja, .ja, .nein, .ja, .ja, .ja, .ja, .ja, .ja, .nein, .nein] ∧
    musterAlleGegenstaende.map (klageErlaubt · false .offen) =
      [.offen, .offen, .nein, .offen, .offen, .offen, .offen, .nein, .offen, .offen, .offen, .offen, .offen, .offen, .nein, .nein] ∧
    musterAlleGegenstaende.map (giltAlsBeiGericht · true) =
      [.ja, .ja, .ja, .offen, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .offen, .offen] ∧
    giltAlsBeiGericht .leistungsanspruch false = .offen ∧
    klageZurueckzuweisen .leistungsanspruch false .nein = .ja ∧ klageZurueckzuweisen .leistungsanspruch true .nein = .nein := by
  decide

/-- **Satz (Stichtage und Parteien):** Die Daten, ab denen die Regeln gelten, und die Gleichstellungen. -/
theorem asgg_stichtage67 :
    istSozialrechtssache ⟨2023, 12, 22⟩ false .insolvenzEntgelt = .offen ∧
    istSozialrechtssache ⟨2023, 12, 23⟩ false .insolvenzEntgelt = .ja ∧
    [Partei.sozialversicherungstraeger, .sozialhilfetraeger, .iefGeschaeftsstelle, .entscheidungstraegerBPGG, .andere].map
      giltWieVersicherungstraeger = [true, true, true, true, false] ∧
    klageRechtzeitig ⟨⟨1993, 6, 30⟩, by decide⟩ .sonstige ⟨1993, 7, 1⟩ none = .offen ∧
    klageRechtzeitig ⟨⟨1993, 7, 1⟩, by decide⟩ .sonstige ⟨1993, 7, 2⟩ none = .ja ∧
    ueberFruehjahr2020 (⟨2020, 4, 30⟩ : Datum).toTag (⟨2020, 6, 1⟩ : Datum).toTag = true ∧
    ueberFruehjahr2020 (⟨2020, 5, 1⟩ : Datum).toTag (⟨2020, 6, 1⟩ : Datum).toTag = false ∧
    ueberFruehjahr2020 (⟨2020, 1, 1⟩ : Datum).toTag (⟨2020, 3, 16⟩ : Datum).toTag = true ∧
    ueberFruehjahr2020 (⟨2020, 1, 1⟩ : Datum).toTag (⟨2020, 3, 15⟩ : Datum).toTag = false := by
  decide +kernel

/-- **Satz (Säumnis, Grenzen):** vor dem 1. Juli 1993 offen; die Frühjahrsunterbrechung 2020 offen; der Widerspruch erst seit 2014,
    ein Jahr und die Aussetzung. -/
theorem asgg_saeumnis_grenzen :
    saeumig ⟨⟨1993, 6, 30⟩, by decide⟩ false false ⟨2000, 1, 1⟩ = .offen ∧
    saeumig ⟨⟨1993, 7, 1⟩, by decide⟩ false false ⟨2000, 1, 1⟩ = .ja ∧
    saeumig ⟨⟨2020, 1, 1⟩, by decide⟩ true false ⟨2021, 1, 1⟩ = .offen ∧
    saeumig ⟨⟨2026, 6, 1⟩, by decide⟩ false true ⟨2027, 6, 1⟩ = .nein ∧
    widerspruchSaeumig ⟨⟨2013, 12, 31⟩, by decide⟩ 0 ⟨2020, 1, 1⟩ = .offen ∧
    widerspruchSaeumig ⟨⟨2014, 1, 1⟩, by decide⟩ 0 ⟨2015, 1, 1⟩ = .nein ∧
    widerspruchSaeumig ⟨⟨2014, 1, 1⟩, by decide⟩ 0 ⟨2015, 1, 2⟩ = .ja ∧
    widerspruchSaeumig ⟨⟨2014, 1, 1⟩, by decide⟩ 1 ⟨2015, 1, 2⟩ = .nein := by
  decide +kernel

/-- **Satz (§§ 68 und 70):** die drei Arten der Zurückweisung; der Träger der Sozialhilfe klagt nach Ablehnung oder ohne Stellungnahme
    nach Ablauf von sechs Monaten; die Fristen nach § 69 und § 70 laufen wie nach § 67. -/
theorem asgg_p68_p70 :
    [Zurueckweisung.asvg362, .bpgg25Abs2, .andere].map (gerichtEntscheidetInDerSache · .ja) = [.ja, .ja, .nein] ∧
    gerichtEntscheidetInDerSache .asvg362 .offen = .offen ∧
    sozialhilfeKlageErlaubt true true ⟨⟨2026, 1, 1⟩, by decide⟩ ⟨2026, 1, 2⟩ = .ja ∧
    sozialhilfeKlageErlaubt false true ⟨⟨2026, 1, 1⟩, by decide⟩ ⟨2027, 1, 1⟩ = .nein ∧
    sozialhilfeKlageErlaubt false false ⟨⟨2026, 1, 1⟩, by decide⟩ ⟨2026, 7, 1⟩ = .nein ∧
    sozialhilfeKlageErlaubt false false ⟨⟨2026, 1, 1⟩, by decide⟩ ⟨2026, 7, 2⟩ = .ja ∧
    fristEndeSozialhilfe ⟨⟨2026, 9, 10⟩, by decide⟩ = .am (⟨2026, 10, 8⟩ : Datum).toTag ∧
    fristEndeSinngemaess ⟨⟨2026, 9, 10⟩, by decide⟩ .pension = .am (⟨2026, 12, 10⟩ : Datum).toTag := by
  decide +kernel

end AustrianLawLean.ASGG.Sozialklage67
