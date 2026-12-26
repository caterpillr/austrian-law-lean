import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wo die StVO gilt und was ein Fahrzeug ist (§§ 1, 2, 6 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 1 (`NOR12146590`) in Kraft ab
1. Jänner 1961, § 2 (`NOR40276985`) in Kraft ab 1. Oktober 2026, § 6 (`NOR12146595`) in Kraft ab 1. Jänner 1961.

* **Wo die StVO gilt:** auf jeder Straße, die alle unter den gleichen Bedingungen benützen können, auch wenn sie einem Privaten gehört. Eine Tafel „Privatstraße“ oder „nur für Anrainer“ ändert daran nichts.
* **Auf abgesperrtem Gelände** gilt sie ebenfalls, soweit der Betreiber oder ein anderes Gesetz nichts anderes bestimmt. Die Straßenpolizei hat dort aber keine Befugnisse nach der StVO.
* **Am Bahnübergang** richtet sich das Annähern und Überqueren nach dem Eisenbahnrecht. Die übrigen Verkehrsregeln gelten auch dort.
* **Kein Fahrzeug** sind Rollstuhl, Kinderwagen, Schubkarren, Rodel, kleine Kinderräder und Tretroller. E-Scooter (ausdrücklich seit 1. Mai 2026) und E-Bikes sind Fahrzeuge.
* **E-Scooter** ist nur, was höchstens 600 Watt und 25 km/h schafft, höchstens 300 mm große Felgen und keinen Sitz hat.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §1“, „StVO §6“ und einzeln nach § 2 Abs 1 Z 19, 22, 22a und 25; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **VwGH Ra 2026/02/0020** (`ECLI:AT:VWGH:2026:RA2026020020.L01`): Maßgeblich sind »nicht die Besitz- und Eigentumsverhältnisse am Straßengrund, sondern die tatsächliche Benützbarkeit der Verkehrsfläche«. Es genügt, dass die Straße nach dem äußeren Anschein allen freisteht.
* **VwGH Ra 2025/02/0209** (`ECLI:AT:VWGH:2025:RA2025020209.L01`, `ECLI:AT:VWGH:2025:RA2025020209.L02`, `ECLI:AT:VWGH:2025:RA2025020209.L03`): Dass nur Anrainer fahren dürfen, dass »Parken nur für Gäste« angeschrieben ist oder dass die Straße als Privatstraße beschildert oder als Forststraße errichtet ist, macht sie nicht zur Straße ohne öffentlichen Verkehr.
* **OGH RS0073102** (Dokumentnummer `JJR_19821006_OGH0002_0060OB00503_8200000_005`): Ist eine Straße »weder abgeschrankt noch als Privatstraße gekennzeichnet« und weisen keine Tafeln auf eine Beschränkung hin, ist öffentlicher Verkehr anzunehmen. Was bei einer Tafel gilt, sagt der Satz nicht.
* **OGH RS0054366** (Dokumentnummer `JJR_19630919_OGH0002_0110OS00092_6300000_001`) und **RS0073144** (Dokumentnummer `JJR_19640409_OGH0002_0110OS00004_6400000_001`): Die StVO gilt auch in Betrieben und auf Privatwegen, wenn nichts anderes bestimmt ist. **OGH RS0073083** (`ECLI:AT:OGH0002:1992:RS0073083`): Der Betreiber kann sie auch selbst vorschreiben, etwa für eine Rennstrecke.
* **VfGH B 206/64** (`ECLI:AT:VFGH:1965:B206.1965`): Die eisenbahnrechtlichen Vorschriften »dienen nur der Abwehr der speziellen Gefahr, die sich aus der Querung der Eisenbahnlinie« ergibt; die Gebote und Verbote der StVO gelten auch am Bahnübergang. Ebenso **OGH RS0058397** (Dokumentnummer `JJR_19861028_OGH0002_0020OB00053_8600000_001`).

## Befunde

* **Die Tafel „Privatstraße“ hilft wenig** (`privatstrasse_beispiele`): Wer eine frei befahrbare Straße so beschildert, bekommt trotzdem Verkehrsregeln, Polizeikontrollen und Strafen nach der StVO.
* **E-Scooter mit genauen Grenzen** (`miniroller_grenzen`): Ein Watt, ein km/h oder ein Millimeter mehr, und das Gerät ist keiner mehr.
* **Offene Grenze beim Kinderrad** (`fahrzeugbegriff_beispiele`): Das Gesetz nennt 300 mm Felge und 5 km/h nur als Beispiel. Was für ein etwas größeres Rad gilt, sagt es nicht.
* **Lastenrad** (`begriffe_beispiele`): Es ist nur dann ein Lastfahrzeug, wenn es ausschließlich Güter befördern soll. Mit Kindersitz ist es keines.

## Auslegung

* **Schild und Schranke:** Nach dem VwGH genügt die Tafel „Privatstraße“ allein nicht, um den öffentlichen Verkehr auszuschließen. Dem folgt das Modell. Der OGH nennt nur einen Fall, in dem öffentlicher Verkehr jedenfalls anzunehmen ist (keine Schranke, keine Tafel); das widerspricht dem nicht. Bei einer Absperrung bleibt das Ergebnis `offen`.
* **Ist offen, ob die Straße öffentlich ist,** gilt die Verkehrsregel trotzdem, solange der Betreiber nichts anderes bestimmt hat; nur die Befugnisse der Behörde bleiben offen.
* **Elektrischer Miniroller:** Die Ausnahme für Kleinfahrzeuge nennt als Beispiel nur Roller ohne elektrischen Antrieb. Das Modell liest daraus, dass der E-Scooter ein Fahrzeug ist; dafür spricht auch, dass das Gesetz ihn eigens als Fahrzeug beschreibt.
* **Skateboard und Ähnliches:** Kleinfahrzeuge, die ähnlich und vorwiegend für Flächen außerhalb der Fahrbahn bestimmt sind, sind keine Fahrzeuge. Ob das auf ein Gerät zutrifft, ist Eingabe.
* **Elektroantrieb des Fahrrads:** Die Grenzen stehen im Kraftfahrgesetz (§ 1 Abs 2a KFG) und sind Eingabe.

## Zeitlicher Bereich

* **E-Scooter seit 1. Mai 2026:** Bis dahin zählte das Gesetz Miniroller zu den Kleinfahrzeugen, ohne den Zusatz „ohne elektrischen Antrieb“, und beschrieb den elektrischen Roller nicht eigens. `istFahrzeug` und `istEScooter` rechnen mit dem Tag.
* **E-Mopeds seit 1. Oktober 2026:** Fahrzeuge der Klasse L1e-B sind seither keine Fahrräder mehr. Auch das rechnet `istFahrrad` mit dem Tag.
* Die §§ 1 und 6 sind seit 1961 unverändert. Eine künftige Fassung der drei Paragraphen enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p2/abs1/satz1: Einleitung der Begriffe.
* @nicht-modelliert p2/abs1/z1: Beschreibung der Straße.
* @nicht-modelliert p2/abs1/z1a: Beschreibung der Wohnstraße; die Regeln stehen in § 76b.
* @nicht-modelliert p2/abs1/z2: Beschreibung der Fahrbahn.
* @nicht-modelliert p2/abs1/z2a: Beschreibung der Begegnungszone; die Regeln stehen in § 76c.
* @nicht-modelliert p2/abs1/z3: Beschreibung der Hauptfahrbahn.
* @nicht-modelliert p2/abs1/z3a: Beschreibung der Richtungsfahrbahn.
* @nicht-modelliert p2/abs1/z3b: Beschreibung der Einbahnstraße.
* @nicht-modelliert p2/abs1/z3c: Beschreibung des Kreisverkehrs.
* @nicht-modelliert p2/abs1/z4: Beschreibung der Nebenfahrbahn.
* @nicht-modelliert p2/abs1/z5: Beschreibung des Fahrstreifens.
* @nicht-modelliert p2/abs1/z6: Beschreibung des Straßenbanketts.
* @nicht-modelliert p2/abs1/z6a: Beschreibung des Pannenstreifens.
* @nicht-modelliert p2/abs1/z6b: Beschreibung des Verzögerungsstreifens.
* @nicht-modelliert p2/abs1/z6c: Beschreibung des Beschleunigungsstreifens.
* @nicht-modelliert p2/abs1/z7: Beschreibung des Radfahrstreifens.
* @nicht-modelliert p2/abs1/z7a: Beschreibung des Mehrzweckstreifens; die Regeln stehen in `StVO.BesondereAnlagen`.
* @nicht-modelliert p2/abs1/z8: Beschreibung des Radwegs.
* @nicht-modelliert p2/abs1/z9: Beschreibung des Reitwegs.
* @nicht-modelliert p2/abs1/z10: Beschreibung des Gehsteigs; zur Rechtsprechung siehe `StVO.BesondereAnlagen`.
* @nicht-modelliert p2/abs1/z11: Beschreibung des Gehwegs.
* @nicht-modelliert p2/abs1/z11a: Beschreibung des Geh- und Radwegs.
* @nicht-modelliert p2/abs1/z11b: Beschreibung der Radfahranlage; siehe `StVO.BesondereAnlagen.Anlage.radfahranlage`.
* @nicht-modelliert p2/abs1/z12: Beschreibung des Schutzwegs.
* @nicht-modelliert p2/abs1/z12a: Beschreibung der Radfahrerüberfahrt.
* @nicht-modelliert p2/abs1/z13: Beschreibung der Schutzinsel.
* @nicht-modelliert p2/abs1/z14: Beschreibung des selbständigen Gleiskörpers.
* @nicht-modelliert p2/abs1/z15: Beschreibung des Ortsgebiets nach den Ortstafeln; in den Funktionen eine Eingabe.
* @nicht-modelliert p2/abs1/z16: Beschreibung der Freilandstraße.
* @nicht-modelliert p2/abs1/z17: Beschreibung der Kreuzung.
* @nicht-modelliert p2/abs2: Verweis auf die Begriffe des Kraftfahrrechts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 6 StVO | `privatstrasse_beispiele`, `fahrrad_beispiele`, `miniroller_grenzen`, `ueberholen_oder_vorbeifahren`

namespace AustrianLawLean.StVO.Geltungsbereich

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Straßen mit und ohne öffentlichen Verkehr (§ 1) -/

/-- Was jemand gegen den öffentlichen Verkehr einer Straße einwendet. -/
inductive Merkmal where
  /-- Der Grund gehört einem Privaten. -/
  | privateigentum
  /-- Tafel „Privatstraße“. -/
  | tafelPrivatstrasse
  /-- Tafel, die die Straße Anrainern, Lieferanten oder Gästen vorbehält. -/
  | nurFuerBestimmteGruppen
  /-- Als Forststraße errichtet. -/
  | forststrasse
  /-- Schranke oder andere Absperrung. -/
  | absperrung
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Schließt das Merkmal den öffentlichen Verkehr aus? Eigentum, Tafeln und die Errichtung als Forststraße für sich allein nicht (siehe
    Rechtsprechung im Kopf); eine Absperrung kann es, das hängt vom Einzelfall ab. -/
def Merkmal.schliesstAus : Merkmal → Wertung
  | .absperrung => offen
  | _ => nein

/-- § 1 Abs 1: Ist die Straße eine mit öffentlichem Verkehr? Wenn sie nach dem äußeren Anschein von jedermann unter den gleichen Bedingungen benützt werden kann
    (`freiNachAnschein`, Wertung) und keines der Merkmale das ausschließt.
    * @key p1/abs1/satz1
    * @key p1/abs1/satz2 -/
def oeffentlicherVerkehr (freiNachAnschein : Wertung) (merkmale : List Merkmal) : Wertung :=
  merkmale.foldl (fun w m => und w (nicht m.schliesstAus)) freiNachAnschein

/-- Wie die StVO auf einer Straße gilt. -/
inductive Geltung where
  /-- Unmittelbar (Abs 1). -/
  | unmittelbar
  /-- Nur, soweit andere Rechtsvorschriften oder der Straßenerhalter nichts anderes bestimmen (Abs 2 Satz 1). -/
  | soweitNichtsAnderes
  /-- Der Straßenerhalter oder eine andere Vorschrift hat für diese Frage etwas anderes bestimmt (Abs 2 Satz 1). -/
  | verdraengt
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 1 und Abs 2 Satz 1: Gilt eine Regel der StVO auf dieser Straße? `andersBestimmt`: Eine andere Rechtsvorschrift oder der Straßenerhalter hat für diese Frage
    etwas anderes bestimmt; das zählt nur auf Straßen ohne öffentlichen Verkehr. Ist die Öffentlichkeit offen und nichts anderes bestimmt, gilt die Regel jedenfalls.
    * @key p1/abs2/satz1 -/
def geltung (oeffentlich : Wertung) (andersBestimmt : Bool) : Geltung :=
  match oeffentlich with
  | .ja => .unmittelbar
  | .nein => if andersBestimmt then .verdraengt else .soweitNichtsAnderes
  | .offen => if andersBestimmt then .offen else .soweitNichtsAnderes

/-- § 1 Abs 2 Satz 2: Haben Behörden und Organe der Straßenaufsicht ihre Befugnisse nach der StVO auf dieser Straße? Nur auf Straßen mit öffentlichem Verkehr.
    Befugnisse, die ein anderes Gesetz unabhängig davon einräumt (etwa die Strafprozessordnung), bleiben (`andereGrundlage`).
    * @key p1/abs2/satz2 -/
def behoerdenbefugnis (oeffentlich : Wertung) (andereGrundlage : Bool) : Wertung := oder oeffentlich (ofBool andereGrundlage)

/-- Befund: Die Tafel „Privatstraße“ oder „Nur für Anrainer“ macht aus einer frei befahrbaren Straße keine private im Sinn der StVO. Auf dem abgesperrten Werksgelände gelten die
    Verkehrsregeln, soweit der Betrieb nichts anderes bestimmt; die Befugnisse der Straßenpolizei nach der StVO gelten dort nicht. -/
theorem privatstrasse_beispiele :
    oeffentlicherVerkehr ja [.privateigentum, .tafelPrivatstrasse] = ja ∧ oeffentlicherVerkehr ja [.nurFuerBestimmteGruppen] = ja ∧
    oeffentlicherVerkehr ja [.forststrasse] = ja ∧ oeffentlicherVerkehr ja [.absperrung] = offen ∧ oeffentlicherVerkehr nein [] = nein ∧
    oeffentlicherVerkehr ja [] = ja ∧
    geltung ja true = .unmittelbar ∧ geltung nein false = .soweitNichtsAnderes ∧ geltung nein true = .verdraengt ∧ geltung offen true = .offen ∧
    geltung offen false = .soweitNichtsAnderes ∧
    behoerdenbefugnis ja false = ja ∧ behoerdenbefugnis nein false = nein ∧ behoerdenbefugnis nein true = ja ∧ behoerdenbefugnis offen false = offen := by
  decide

/-! ## Bahnübergang (§ 6) -/

/-- Regeln, die am schienengleichen Bahnübergang in Betracht kommen. -/
inductive Bahnregel where
  /-- Verhalten beim Annähern und Überqueren und die Beachtung der Zeichen, die den Übergang sichern. -/
  | annaehernUeberquerenSicherungszeichen
  /-- Jede andere Regel der StVO (etwa Alkohol, Geschwindigkeit, Überholen). -/
  | andere
  deriving DecidableEq, Repr

/-- § 6, § 14 Abs 4 und § 24 Abs 6: Welches Recht gilt am Bahnübergang? Für das Annähern, das Überqueren, die Sicherungszeichen (§ 6), das Umkehren (§ 14 Abs 4)
    und das Halten und Parken (§ 24 Abs 6) das Eisenbahnrecht (`true`); im Übrigen bleibt die StVO anwendbar (VfGH B206/64, OGH 2 Ob 53/86).
    * @key p6/t1
    * @key p14/abs4
    * @key p24/abs6 -/
def eisenbahnrechtGilt (r : Bahnregel) (umkehrenOderHalten : Bool) : Bool := r == .annaehernUeberquerenSicherungszeichen || umkehrenOderHalten

/-- Befund: Die StVO verschwindet am Bahnübergang nicht; nur das Verhalten gegenüber der Bahn richtet sich nach dem Eisenbahnrecht. -/
theorem bahnuebergang_beispiele :
    eisenbahnrechtGilt .annaehernUeberquerenSicherungszeichen false = true ∧ eisenbahnrechtGilt .andere false = false ∧
    eisenbahnrechtGilt .andere true = true := by
  decide

/-! ## Fahrzeug oder nicht (§ 2 Abs 1 Z 19) -/

/-- Fortbewegungsmittel, die keine Fahrzeuge sein können (Z 19 lit a bis f). -/
inductive Geraet where
  | rollstuhl
  | kinderwagen
  | schubkarren
  | wintersportgeraet
  /-- Fahrzeugähnliches Spielzeug: äußerer Felgendurchmesser in Millimetern, erreichbare Geschwindigkeit in km/h. -/
  | spielzeug (felgeMm kmh : Nat)
  /-- Einspuriger Klein- oder Miniroller mit Lenkstange und Trittbrett. -/
  | miniroller (felgeMm : Nat) (elektrisch sitz : Bool)
  /-- Anderes Kleinfahrzeug, etwa ein Skateboard; `aehnlichUndAusserhalbDerFahrbahn`: Es ist den übrigen Ausnahmen ähnlich und vorwiegend für Flächen außerhalb der Fahrbahn bestimmt. -/
  | kleinfahrzeug (aehnlichUndAusserhalbDerFahrbahn : Wertung)
  /-- Anderes, das kein Kleinfahrzeug nach lit f und auch sonst nicht ausgenommen ist: zur Verwendung auf Straßen bestimmtes oder dort verwendetes Beförderungsmittel, auch eine fahrbare Arbeitsmaschine. -/
  | anderes
  deriving DecidableEq, Repr

/-- Seit diesem Tag gelten Z 19 in der neuen Fassung und Z 22a (E-Scooter). -/
def eScooterNeu : Datum := ⟨2026, 5, 1⟩

/-- Seit diesem Tag nimmt Z 22 Fahrzeuge der Klasse L1e-B ausdrücklich vom Begriff des Fahrrads aus. -/
def l1eBAusgenommen : Datum := ⟨2026, 10, 1⟩

/-- § 2 Abs 1 Z 19: Ist das Gerät ein Fahrzeug? Rollstühle, Kinderwagen, Schubkarren und Wintersportgeräte nie. Beim Kinderrad und beim Miniroller nennt das Gesetz
    Beispiele („etwa“) mit Maßen: Wer darin bleibt, hat kein Fahrzeug; darüber ist es offen, ob es noch ähnlich genug ist. Seit 1. Mai 2026 (`eScooterNeu`) nennt das Beispiel nur
    noch Roller **ohne** elektrischen Antrieb, und Z 22a beschreibt den elektrischen als Fahrzeug; er ist daher eines. Davor fiel auch er unter das Beispiel.
    Für andere Kleinfahrzeuge (Skateboard) hängt es davon ab, ob sie ähnlich und vorwiegend für Flächen außerhalb der Fahrbahn bestimmt sind (Eingabe).
    * @key p2/abs1/z19/satz1
    * @key p2/abs1/z19/satz2
    * @key p2/abs1/z19/lita
    * @key p2/abs1/z19/litb
    * @key p2/abs1/z19/litc
    * @key p2/abs1/z19/litd
    * @key p2/abs1/z19/lite
    * @key p2/abs1/z19/litf -/
def istFahrzeug (amTag : Datum) : Geraet → Wertung
  | .rollstuhl | .kinderwagen | .schubkarren | .wintersportgeraet => nein
  | .spielzeug f v => if f ≤ 300 && v ≤ 5 then nein else offen
  | .miniroller f elektrisch sitz => if elektrisch && eScooterNeu.le amTag then ja else if f ≤ 300 && !sitz then nein else offen
  | .kleinfahrzeug w => nicht w
  | .anderes => ja

/-- Befund (Grenzen beidseitig): Das Laufrad mit 300 mm Felge und 5 km/h ist Spielzeug; darüber ist es offen. Der Tretroller des Kindes ist kein Fahrzeug, der
    E-Scooter seit 1. Mai 2026 schon. Beim Skateboard kommt es darauf an, wofür es vorwiegend bestimmt ist. -/
theorem fahrzeugbegriff_beispiele :
    istFahrzeug ⟨2026, 12, 26⟩ .rollstuhl = nein ∧ istFahrzeug ⟨2026, 12, 26⟩ .kinderwagen = nein ∧ istFahrzeug ⟨2026, 12, 26⟩ .schubkarren = nein ∧
    istFahrzeug ⟨2026, 12, 26⟩ .wintersportgeraet = nein ∧ istFahrzeug ⟨2026, 12, 26⟩ (.spielzeug 300 5) = nein ∧
    istFahrzeug ⟨2026, 12, 26⟩ (.spielzeug 301 5) = offen ∧ istFahrzeug ⟨2026, 12, 26⟩ (.spielzeug 300 6) = offen ∧
    istFahrzeug ⟨2026, 12, 26⟩ (.miniroller 300 false false) = nein ∧ istFahrzeug ⟨2026, 12, 26⟩ (.miniroller 301 false false) = offen ∧
    istFahrzeug ⟨2026, 12, 26⟩ (.miniroller 300 false true) = offen ∧ istFahrzeug ⟨2026, 12, 26⟩ .anderes = ja ∧
    istFahrzeug ⟨2026, 12, 26⟩ (.kleinfahrzeug ja) = nein ∧ istFahrzeug ⟨2026, 12, 26⟩ (.kleinfahrzeug nein) = ja ∧ istFahrzeug ⟨2026, 12, 26⟩ (.kleinfahrzeug offen) = offen ∧
    istFahrzeug ⟨2026, 5, 1⟩ (.miniroller 200 true false) = ja ∧ istFahrzeug ⟨2026, 4, 30⟩ (.miniroller 200 true false) = nein ∧
    istFahrzeug ⟨2026, 4, 30⟩ (.miniroller 200 true true) = offen := by
  decide

/-! ## Fahrrad und E-Scooter (§ 2 Abs 1 Z 22 und 22a) -/

/-- Antrieb eines Fahrzeugs. -/
inductive Antrieb where
  /-- Pedale oder eine andere Übertragung der menschlichen Kraft auf die Antriebsräder (Z 22 lit a). -/
  | menschlicheKraft
  /-- Pedale und zusätzlich ein elektrischer Antrieb (lit b). -/
  | menschlicheKraftUndElektro
  /-- Zweirädriger Roller, unmittelbar durch menschliche Kraft (lit c). -/
  | rollerMenschlicheKraft
  /-- Nur elektrisch (lit d). -/
  | nurElektro
  /-- Anderer Motor. -/
  | andererMotor
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 22: Ist das Fahrzeug ein Fahrrad? Mit Elektroantrieb nur, wenn dieser § 1 Abs 2a KFG entspricht (`antriebNachKfg`, Eingabe) und das Fahrzeug, seit
    1. Oktober 2026, nicht zur Klasse L1e-B (zweirädriges Kleinkraftrad) gehört. Dass es ein Fahrzeug und kein Spielzeug oder Miniroller ist, setzt die Funktion voraus.
    * @key p2/abs1/z22/satz1
    * @key p2/abs1/z22/lita
    * @key p2/abs1/z22/litb
    * @key p2/abs1/z22/litc
    * @key p2/abs1/z22/litd -/
def istFahrrad (amTag : Datum) (a : Antrieb) (antriebNachKfg klasseL1eB : Bool) : Bool :=
  match a with
  | .menschlicheKraft | .rollerMenschlicheKraft => true
  | .menschlicheKraftUndElektro | .nurElektro => antriebNachKfg && !(klasseL1eB && l1eBAusgenommen.le amTag)
  | .andererMotor => false

/-- Befund: Ein Rad mit Hilfsmotor ist nur dann ein Fahrrad, wenn der Antrieb in den Grenzen des Kraftfahrgesetzes bleibt und es kein Moped der Klasse L1e-B ist. -/
theorem fahrrad_beispiele :
    istFahrrad ⟨2026, 12, 26⟩ .menschlicheKraft false false = true ∧ istFahrrad ⟨2026, 12, 26⟩ .menschlicheKraftUndElektro true false = true ∧
    istFahrrad ⟨2026, 12, 26⟩ .menschlicheKraftUndElektro false false = false ∧ istFahrrad ⟨2026, 10, 1⟩ .menschlicheKraftUndElektro true true = false ∧
    istFahrrad ⟨2026, 9, 30⟩ .menschlicheKraftUndElektro true true = true ∧ istFahrrad ⟨2026, 9, 30⟩ .nurElektro true true = true ∧
    istFahrrad ⟨2026, 12, 26⟩ .nurElektro true false = true ∧ istFahrrad ⟨2026, 10, 1⟩ .nurElektro true true = false ∧ istFahrrad ⟨2026, 12, 26⟩ .nurElektro false false = false ∧
    istFahrrad ⟨2026, 12, 26⟩ .rollerMenschlicheKraft false false = true ∧ istFahrrad ⟨2026, 12, 26⟩ .andererMotor true false = false := by
  decide

/-- Ein elektrischer Roller mit seinen technischen Daten. -/
structure ERoller where
  einspurig : Bool
  hoechstleistungWatt : Nat
  bauartgeschwindigkeitKmh : Nat
  lenkstangeUndTrittbrett : Bool
  felgeMm : Nat
  sitz : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 22a (seit 1. Mai 2026): Ist der E-Roller ein elektrisch betriebener Klein- oder Miniroller (E-Scooter)? Höchstens 600 Watt, 25 km/h, 300 mm Felge, ohne Sitz. Vor diesem Tag
    kannte das Gesetz den Begriff nicht.
    * @key p2/abs1/z22a -/
def istEScooter (amTag : Datum) (r : ERoller) : Bool :=
  eScooterNeu.le amTag && r.einspurig && r.hoechstleistungWatt ≤ 600 && r.bauartgeschwindigkeitKmh ≤ 25 && r.lenkstangeUndTrittbrett && r.felgeMm ≤ 300 && !r.sitz

/-- E-Scooter an allen drei Grenzen: 600 Watt, 25 km/h, 300 mm. -/
def grenzRoller : ERoller :=
  { einspurig := true, hoechstleistungWatt := 600, bauartgeschwindigkeitKmh := 25, lenkstangeUndTrittbrett := true, felgeMm := 300, sitz := false }

/-- Befund (Grenzen beidseitig): 600 Watt, 25 km/h und 300 mm sind noch ein E-Scooter; ein Watt, ein km/h oder ein Millimeter mehr, ein Sitz oder ein zweites Rad
    daneben nicht. Den Begriff gibt es seit 1. Mai 2026. -/
theorem miniroller_grenzen :
    grenzRoller = ⟨true, 600, 25, true, 300, false⟩ ∧ istEScooter ⟨2026, 12, 26⟩ grenzRoller = true ∧ istEScooter ⟨2026, 12, 26⟩ { grenzRoller with hoechstleistungWatt := 601 } = false ∧
    istEScooter ⟨2026, 12, 26⟩ { grenzRoller with bauartgeschwindigkeitKmh := 26 } = false ∧ istEScooter ⟨2026, 12, 26⟩ { grenzRoller with felgeMm := 301 } = false ∧
    istEScooter ⟨2026, 12, 26⟩ { grenzRoller with sitz := true } = false ∧ istEScooter ⟨2026, 12, 26⟩ { grenzRoller with einspurig := false } = false ∧
    istEScooter ⟨2026, 12, 26⟩ { grenzRoller with lenkstangeUndTrittbrett := false } = false ∧
    istEScooter ⟨2026, 5, 1⟩ grenzRoller = true ∧ istEScooter ⟨2026, 4, 30⟩ grenzRoller = false := by
  decide

/-! ## Weitere Begriffe mit Rechtsfolge (§ 2 Abs 1 Z 18, 20, 21, 23, 24, 29, 30, Abs 3) -/

/-- Was an einer Kreuzung den Verkehr regelt. -/
inductive Regelung where
  | keine
  /-- Lichtzeichen im gewöhnlichen Betrieb. -/
  | lichtzeichen
  /-- Nur blinkendes gelbes Licht. -/
  | gelbBlinkend
  /-- Verkehrsposten mit Armzeichen. -/
  | verkehrsposten
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 18: Ist die Kreuzung geregelt? Blinkendes gelbes Licht gilt nicht als Regelung.
    * @key p2/abs1/z18 -/
def geregelteKreuzung (r : Regelung) : Bool := r == .lichtzeichen || r == .verkehrsposten

/-- § 2 Abs 1 Z 20: Gesamtgewicht in Kilogramm: Fahrzeug samt Ladung, Lenker und allen beförderten Personen. Es ist das tatsächliche Gewicht, nicht das höchste
    zulässige.
    * @key p2/abs1/z20 -/
def gesamtgewicht (fahrzeugFahrbereitKg ladungKg lenkerKg personenKg : Nat) : Nat := fahrzeugFahrbereitKg + ladungKg + lenkerKg + personenKg

/-- § 2 Abs 1 Z 21: Ist es ein Fuhrwerk? Fahrzeuge, die durch Menschen oder Tiere fortbewegt werden, und Kraftfahrzeuge bis 10 km/h Bauartgeschwindigkeit.
    * @key p2/abs1/z21 -/
def istFuhrwerk (durchMenschenOderTiere kraftfahrzeug : Bool) (bauartgeschwindigkeitKmh : Nat) : Bool :=
  durchMenschenOderTiere || (kraftfahrzeug && bauartgeschwindigkeitKmh ≤ 10)

/-- § 2 Abs 1 Z 23: Ist es ein Lastfahrzeug? Kraftfahrzeug oder Fuhrwerk zur Güterbeförderung; ein Fahrrad nur, wenn es **ausschließlich** dazu bestimmt ist.
    * @key p2/abs1/z23 -/
def istLastfahrzeug (fahrrad zurGueterbefoerderung ausschliesslich : Bool) : Bool := zurGueterbefoerderung && (!fahrrad || ausschliesslich)

/-- § 2 Abs 1 Z 24 und 24a: Ist es ein Schienenfahrzeug? Nur, was an Gleise gebunden ist; der Oberleitungsbus nicht.
    * @key p2/abs1/z24
    * @key p2/abs1/z24a -/
def istSchienenfahrzeug (anGleiseGebunden oberleitungsbus : Bool) : Bool := anGleiseGebunden && !oberleitungsbus

/-- § 2 Abs 3: Gelten die Regeln der StVO über den Kraftfahrlinienverkehr (etwa Busspur und Haltestelle)? Für Linienbusse und auch für Oberleitungsbusse.
    * @key p2/abs3 -/
def regelnUeberLinienverkehrGelten (kraftfahrlinienverkehr oberleitungsbus : Bool) : Bool := kraftfahrlinienverkehr || oberleitungsbus

/-- Wie sich das andere verhält, an dem man sich vorbeibewegt. -/
inductive Gegenueber where
  /-- Es bewegt sich nicht (haltend, parkend, anhaltend, auch eine Person oder Sache auf der Fahrbahn). -/
  | steht
  /-- Es fährt auf derselben Fahrbahn in der gleichen Richtung. -/
  | faehrtGleicheRichtung
  /-- Es kommt entgegen, fährt auf einer anderen Fahrbahn oder dergleichen. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ausnahmen vom Überholen in Z 29. -/
inductive KeinUeberholen where
  /-- Das andere fährt auf einem Verzögerungs- oder Beschleunigungsstreifen. -/
  | verzoegerungOderBeschleunigung
  /-- Ein Radfahrer fährt auf einem Radfahrstreifen. -/
  | radfahrerAufRadfahrstreifen
  /-- Fahrzeugreihen nebeneinander bei mehr als einem Fahrstreifen für die Fahrtrichtung. -/
  | fahrzeugreihen
  /-- Nebeneinanderfahren bei freier Fahrstreifenwahl im Ortsgebiet (§ 7 Abs 3a). -/
  | freieFahrstreifenwahl
  deriving DecidableEq, Repr

/-- Was das Vorbeibewegen rechtlich ist. -/
inductive Vorgang where
  | ueberholen
  | vorbeifahren
  | keinesVonBeiden
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 29 und 30: Überholen, Vorbeifahren oder keines von beiden?
    * @key p2/abs1/z29
    * @key p2/abs1/z30 -/
def vorgang (g : Gegenueber) (ausnahme : Option KeinUeberholen) : Vorgang :=
  match g, ausnahme with
  | .steht, _ => .vorbeifahren
  | .faehrtGleicheRichtung, none => .ueberholen
  | .faehrtGleicheRichtung, some _ => .keinesVonBeiden
  | .anderes, _ => .keinesVonBeiden

/-- Befund: An einem stehenden Bus fährt man vorbei, einen fahrenden überholt man. Den Radfahrer auf dem Radfahrstreifen überholt ein Auto rechtlich nicht. -/
theorem ueberholen_oder_vorbeifahren :
    vorgang .steht none = .vorbeifahren ∧ vorgang .faehrtGleicheRichtung none = .ueberholen ∧
    vorgang .faehrtGleicheRichtung (some .radfahrerAufRadfahrstreifen) = .keinesVonBeiden ∧
    vorgang .faehrtGleicheRichtung (some .freieFahrstreifenwahl) = .keinesVonBeiden ∧ vorgang .anderes none = .keinesVonBeiden := by
  decide

/-- Befund: Eine gelb blinkende Ampel macht die Kreuzung nicht zur geregelten. Ein Traktor mit höchstens 10 km/h ist ein Fuhrwerk. Das Lastenrad ist nur ein
    Lastfahrzeug, wenn es ausschließlich Güter befördern soll. Der Obus ist kein Schienenfahrzeug; für ihn gelten die Regeln über Linienbusse. -/
theorem begriffe_beispiele :
    geregelteKreuzung .gelbBlinkend = false ∧ geregelteKreuzung .lichtzeichen = true ∧ geregelteKreuzung .verkehrsposten = true ∧ geregelteKreuzung .keine = false ∧
    istFuhrwerk false true 10 = true ∧ istFuhrwerk false true 11 = false ∧ istFuhrwerk true false 20 = true ∧ istFuhrwerk false false 5 = false ∧
    istLastfahrzeug true true false = false ∧ istLastfahrzeug true true true = true ∧ istLastfahrzeug false true false = true ∧ istLastfahrzeug false false false = false ∧
    istSchienenfahrzeug true false = true ∧ istSchienenfahrzeug false true = false ∧ istSchienenfahrzeug true true = false ∧
    regelnUeberLinienverkehrGelten false true = true ∧ regelnUeberLinienverkehrGelten true false = true ∧ regelnUeberLinienverkehrGelten false false = false ∧
    gesamtgewicht 1200 300 80 150 = 1730 := by
  decide

end AustrianLawLean.StVO.Geltungsbereich
