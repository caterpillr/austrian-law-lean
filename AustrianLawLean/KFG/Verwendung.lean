import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mit welchem Auto darf man auf die Straße? Vorübergehende und eingeschränkte Zulassung (§§ 36, 38, 39 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 36 (`NOR12157774`), § 38 (`NOR12155312`), § 39 (`NOR40147613`).

* **Auf öffentlichen Straßen** braucht ein Kraftfahrzeug fünf Dinge: Zulassung oder bewilligte Probe- oder Überstellungsfahrt, Kennzeichen, erfüllte Auflagen, Haftpflichtversicherung und, soweit vorgeschrieben, ein gültiges Pickerl.
* **Auch Parken zählt.** Ein abgemeldetes Auto darf nicht auf der Straße stehen.
* **Vorübergehende Zulassung:** höchstens ein Jahr, für Antragsteller ohne Hauptwohnsitz oder Sitz in Österreich.
* **Übergroße Fahrzeuge** werden nur für bestimmte Strecken zugelassen und tragen Tafeln mit einem „R“.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `KFG 1967 §36` und `§38`, nur Rechtssätze): § 36 beim VwGH 113 Treffer (die 50 neuesten gelesen), OGH 4, VfGH 1; § 38 keine. § 39 ist nicht gesucht. Tragend:

* **VwGH Ra 2016/02/0212, 25. 10. 2016** (`ECLI:AT:VWGH:2016:RA2016020212.L01`): Ein Fahrzeug wird auch verwendet, »wenn es auf einer Straße mit öffentlichem Verkehr zum Halten oder Parken abgestellt wird und dies nicht nur für den Abstellvorgang als solchen, sondern für die gesamte Dauer des Abstellens zutrifft«.
* **VwGH Ra 2025/02/0050, 6. 5. 2025** (`ECLI:AT:VWGH:2025:RA2025020050.L02` und `L03`): Dasselbe gilt für das Pickerl. Ob eine Fläche eine Straße mit öffentlichem Verkehr ist, hängt vom Einzelfall ab.

## Zweifel

* **Ausländische Kennzeichen und nicht zugelassene Anhänger** (§§ 82, 83, 104 Abs 7) haben eigene Regeln. Das Ergebnis ist `offen`.
* **Private Flächen mit öffentlichem Verkehr,** etwa ein Kundenparkplatz: `offen`. Es kommt darauf an, ob sie jeder unter den gleichen Bedingungen benützen kann.
* **Höchstens ein Jahr (§ 38):** Ob der Jahrestag noch dazugehört, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10011384/p38/abs2: Nachweise für eingebrachte Fahrzeuge aus dem Ausland.
* @nicht-modelliert 10011384/p39/abs1/satz2: Dasselbe für zu große Fahrzeuge mit EG-Betriebserlaubnis.
* @nicht-modelliert 10011384/p39/abs3: Antrag durch andere mit Zustimmung des Berechtigten.
* Das Pickerl selbst (`KFG.Begutachtung`), die Strafen (`KFG.Strafrahmen`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 36, 38, 39 KFG: Voraussetzungen für die Straße, auch beim Parken, vorübergehende Zulassung, Strecken und R-Tafeln für übergroße Fahrzeuge | `abgemeldet_nicht_parken`, `strasse_braucht_alles`, `voruebergehend_hoechstens_ein_jahr`, `r_tafel_beispiele`

namespace AustrianLawLean.KFG.Verwendung

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Was mit dem Fahrzeug geschieht. -/
inductive Nutzung where
  | fahren
  | halten
  | parken
  deriving DecidableEq, Repr

/-- Wo das Fahrzeug ist. -/
inductive Ort where
  | oeffentlicheStrasse
  /-- Garage, Hof oder abgesperrtes Grundstück ohne öffentlichen Verkehr. -/
  | abgeschlossenerPrivatgrund
  /-- Private Fläche, bei der nicht feststeht, ob dort öffentlicher Verkehr ist. -/
  | unklar
  deriving DecidableEq, Repr

/-- Ist das eine Verwendung auf einer Straße mit öffentlichem Verkehr? Fahren, Halten und Parken zählen gleich. -/
def verwendung (_ : Nutzung) : Ort → Wertung
  | .oeffentlicheStrasse => .ja
  | .abgeschlossenerPrivatgrund => .nein
  | .unklar => .offen

/-- Zulassung des Fahrzeugs. -/
inductive Status where
  | zugelassen
  /-- Bewilligte Probe- oder Überstellungsfahrt. `autoZugelassen`: Das Fahrzeug selbst ist zugelassen, etwa ein Kundenauto der Werkstatt oder ein Auto mit gestohlenen Tafeln. -/
  | probeOderUeberstellung (autoZugelassen : Bool)
  /-- Ausländisches Kennzeichen oder nicht zugelassener Anhänger mit eigenen Regeln (§§ 82, 83, 104 Abs 7). -/
  | sonderregel
  | keine
  deriving DecidableEq, Repr

/-- Ein Kraftfahrzeug oder ein Anhänger. -/
structure Fahrzeug where
  /-- Anhänger, der mit einem Moped gezogen wird. -/
  mopedanhaenger : Bool
  status : Status
  kennzeichen : Bool
  auflagenErfuellt : Bool
  /-- Die vorgeschriebene Haftpflichtversicherung oder Haftung nach § 62 besteht, oder keine ist vorgeschrieben (§ 59 Abs 2). -/
  versichert : Bool
  /-- Das Fahrzeug unterliegt der Begutachtung nach § 57a und fällt nicht unter dessen Abs 1b. -/
  pickerlpflichtig : Bool
  /-- Ein gültiges Pickerl ist am Fahrzeug angebracht. -/
  pickerlAngebracht : Bool
  deriving DecidableEq, Repr

/-- Ist das Fahrzeug selbst zugelassen? Davon hängt das Pickerl ab, nicht von der Art der Fahrt (lit e). -/
def selbstZugelassen : Status → Bool
  | .zugelassen | .probeOderUeberstellung true => true
  | _ => false

/-- Sind lit b bis e erfüllt? -/
def uebrigesErfuellt (f : Fahrzeug) : Bool :=
  f.kennzeichen && f.auflagenErfuellt && f.versichert && (!f.pickerlpflichtig || !selbstZugelassen f.status || f.pickerlAngebracht)

/-- § 36: Darf das Fahrzeug auf einer öffentlichen Straße verwendet werden? Für Anhänger am Moped gilt § 36 nicht; daraus folgt keine Erlaubnis, daher `offen`.
    * @key 10011384/p36/t1/satz1
    * @key 10011384/p36/lita
    * @key 10011384/p36/litb
    * @key 10011384/p36/litc
    * @key 10011384/p36/litd
    * @key 10011384/p36/lite -/
def aufDieStrasse (f : Fahrzeug) : Wertung :=
  if f.mopedanhaenger then .offen else match f.status with
    | .sonderregel => .offen
    | .keine => .nein
    | _ => if uebrigesErfuellt f then .ja else .nein

/-- Ist die Nutzung nach § 36 erlaubt? Auf Privatgrund ohne öffentlichen Verkehr gilt § 36 nicht. -/
def erlaubt (n : Nutzung) (o : Ort) (f : Fahrzeug) : Wertung := (verwendung n o).nicht.oder (aufDieStrasse f)

/-! ### Vorübergehende Zulassung (§ 38) -/

/-- § 38 Abs 1: Kann vorübergehend zugelassen werden? `imInland`: Hauptwohnsitz, Hauptniederlassung oder Sitz in Österreich; `nachweise`: Unterlagen nach § 37 Abs 2 erbracht.
    * @key 10011384/p38/abs1 -/
def voruebergehendZulassen (imInland nachweise : Bool) (von bis : Datum) : Wertung :=
  if imInland || !nachweise || Datum.lt bis von then .nein
  else if Datum.lt bis (von.plusJahre 1) then .ja else if bis = von.plusJahre 1 then .offen else .nein

/-- § 38 Abs 3: Darf das Fahrzeug zur gewerbsmäßigen Beförderung verwendet werden? Vorübergehend zugelassene nicht. Für andere sagt Abs 3 nichts, daher `offen`.
    * @key 10011384/p38/abs3 -/
def gewerbsmaessigBefoerdern (voruebergehendZugelassen : Bool) : Wertung := if voruebergehendZugelassen then .nein else .offen

/-! ### Eingeschränkte Zulassung (§ 39) -/

/-- Warum ein Fahrzeug besondere Strecken braucht. -/
inductive Uebermass where
  | keines
  /-- Nur unter der Bedingung genehmigt, dass es auf bestimmten Arten von Straßen fährt, etwa weil es zu breit ist. -/
  | nurBestimmteStrassen
  /-- Lkw, bei dem nur Gesamtgewicht oder Achslasten über den Grenzen liegen; `ueberschritten`: Mit der Ladung sind sie gerade überschritten. -/
  | nurGewicht (ueberschritten : Bool)
  /-- Lkw für den Vorlauf- und Nachlaufverkehr; `geradeDafuer`: Er wird gerade dafür verwendet. -/
  | vorlaufNachlauf (geradeDafuer : Bool)
  /-- Fahrzeug, das nur mit angebrachtem Streu- oder Schneeräumgerät zu breit ist. -/
  | schneeraeumgeraet (angebracht : Bool)
  deriving DecidableEq, Repr

/-- § 39 Abs 1: Darf das Fahrzeug derzeit nur auf den zugelassenen Strecken fahren?
    * @key 10011384/p39/abs1/satz1
    * @key 10011384/p39/abs1/satz3 -/
def nurZugelasseneStrecken : Uebermass → Bool
  | .keines => false
  | .nurBestimmteStrassen => true
  | .nurGewicht jetzt | .vorlaufNachlauf jetzt | .schneeraeumgeraet jetzt => jetzt

/-- Wie die Tafel mit dem „R“ zu behandeln ist. -/
inductive RTafel where
  /-- Je eine vorne und hinten, vollständig sichtbar. -/
  | anbringen
  /-- Entfernen oder abdecken. -/
  | abdecken
  | keine
  deriving DecidableEq, Repr

/-- § 39 Abs 2: Braucht das Fahrzeug R-Tafeln? `streugeraet`: Fahrzeug für Streu- oder Schneeräumgeräte; `geradeEingeschraenkt`: Die Verwendung unterliegt gerade der eingeschränkten Zulassung.
    * @key 10011384/p39/abs2/satz1
    * @key 10011384/p39/abs2/satz2 -/
def rTafel (eingeschraenktZugelassen streugeraet geradeEingeschraenkt : Bool) : RTafel :=
  if !eingeschraenktZugelassen then .keine else if streugeraet && !geradeEingeschraenkt then .abdecken else .anbringen

/-! ### Sätze -/

/-- Ein gewöhnliches zugelassenes Auto mit Pickerl. -/
def meinAuto : Fahrzeug := ⟨false, .zugelassen, true, true, true, true, true⟩

/-- **Abgemeldetes Auto:** Es darf auf der Straße weder fahren noch parken, in der Garage darf es stehen. -/
theorem abgemeldet_nicht_parken :
    (∀ n, erlaubt n .oeffentlicheStrasse { meinAuto with status := .keine } = .nein) ∧ (∀ n, erlaubt n .abgeschlossenerPrivatgrund { meinAuto with status := .keine } = .ja) ∧
    erlaubt .parken .unklar { meinAuto with status := .keine } = .offen ∧ erlaubt .fahren .oeffentlicheStrasse meinAuto = .ja := by
  refine ⟨?_, ?_, by decide, by decide⟩ <;> intro n <;> cases n <;> decide

/-- **Alles muss stimmen:** Fehlt Kennzeichen, Auflage, Versicherung oder Pickerl, darf das Auto nicht auf die Straße. -/
theorem strasse_braucht_alles :
    aufDieStrasse { meinAuto with kennzeichen := false } = .nein ∧ aufDieStrasse { meinAuto with auflagenErfuellt := false } = .nein ∧ aufDieStrasse { meinAuto with versichert := false } = .nein ∧
    aufDieStrasse { meinAuto with pickerlAngebracht := false } = .nein ∧ aufDieStrasse { meinAuto with pickerlAngebracht := false, pickerlpflichtig := false } = .ja := by decide

/-- **Probefahrt und Pickerl:** Ein nicht zugelassenes Auto braucht bei einer bewilligten Probe- oder Überstellungsfahrt kein Pickerl. Ein zugelassenes braucht es auch dann. Kennzeichen und Versicherung sind immer nötig. -/
theorem probefahrt_pickerl_nach_zulassung :
    aufDieStrasse { meinAuto with status := .probeOderUeberstellung false, pickerlAngebracht := false } = .ja ∧ aufDieStrasse { meinAuto with status := .probeOderUeberstellung true, pickerlAngebracht := false } = .nein ∧
    aufDieStrasse { meinAuto with status := .probeOderUeberstellung true } = .ja ∧ aufDieStrasse { meinAuto with status := .probeOderUeberstellung false, versichert := false } = .nein := by decide

/-- **Nicht aus § 36 zu beantworten:** Anhänger am Moped und ausländische Kennzeichen. Für sie gelten eigene Regeln. -/
theorem strasse_ausnahmen : aufDieStrasse ⟨true, .keine, false, false, false, false, false⟩ = .offen ∧ aufDieStrasse { meinAuto with status := .sonderregel } = .offen := by decide

/-- **Vorübergehend:** ab 1. Februar 2027 sicher bis 31. Jänner 2028, für den 1. Februar offen, länger nicht. Wer in Österreich wohnt, bekommt sie nicht. -/
theorem voruebergehend_hoechstens_ein_jahr :
    voruebergehendZulassen false true ⟨2027, 2, 1⟩ ⟨2028, 1, 31⟩ = .ja ∧ voruebergehendZulassen false true ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ = .offen ∧ voruebergehendZulassen false true ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ = .nein ∧
    voruebergehendZulassen true true ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .nein ∧ voruebergehendZulassen false false ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .nein ∧
    voruebergehendZulassen false true ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = .nein ∧ voruebergehendZulassen false true ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧
    gewerbsmaessigBefoerdern true = .nein ∧ gewerbsmaessigBefoerdern false = .offen := by decide +kernel

/-- **Strecken:** Ein nur beladen zu schwerer Lkw ist leer nicht an die Strecken gebunden, ein zu breites Fahrzeug immer. -/
theorem strecken_beispiele :
    nurZugelasseneStrecken .nurBestimmteStrassen = true ∧ nurZugelasseneStrecken (.nurGewicht true) = true ∧ nurZugelasseneStrecken (.nurGewicht false) = false ∧ nurZugelasseneStrecken .keines = false ∧
    nurZugelasseneStrecken (.vorlaufNachlauf true) = true ∧ nurZugelasseneStrecken (.vorlaufNachlauf false) = false ∧ nurZugelasseneStrecken (.schneeraeumgeraet true) = true ∧ nurZugelasseneStrecken (.schneeraeumgeraet false) = false := by decide

/-- **R-Tafel:** Streufahrzeuge decken sie ab, wenn die Einschränkung gerade nicht gilt. -/
theorem r_tafel_beispiele :
    rTafel true false true = .anbringen ∧ rTafel true false false = .anbringen ∧ rTafel true true false = .abdecken ∧ rTafel true true true = .anbringen ∧ rTafel false true true = .keine := by decide

end AustrianLawLean.KFG.Verwendung
