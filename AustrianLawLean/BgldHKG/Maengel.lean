import AustrianLawLean.BgldHKG.Ueberpruefung

/-!
# Burgenländisches Heizungs- und Klimaanlagengesetz: Behebung von Mängeln an Feuerungsanlagen (§ 32)

Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20001217). Dokumentnummern in Klammern.

Zitate (wörtlich, gekürzt mit […]):
* **§ 32 Abs 1** (`LBG40023957`, seit 29. September 2021): „[…] ist diese Feuerungsanlage oder das BHKW innerhalb von längstens acht Wochen ab dem Zeitpunkt der Feststellung dieses Mangels zu sanieren.“, „Von der Setzung einer Frist kann abgesehen werden, wenn die Betreiberin oder der Betreiber die Mängelbehebung ausdrücklich verweigert.“
* **§ 32 Abs 2**: „Andere als unter Abs. 1 fallende Mängel sind bei Feuerungsanlagen unter 1 MW Brennstoffwärmeleistung und Blockheizkraftwerken im Prüfbericht zu vermerken und innerhalb einer acht Wochen nicht überschreitenden Frist zu beheben.“
* **§ 32 Abs 4**: „der Betreiberin oder dem Betreiber eine Nachfrist von bis zu vier Wochen zur Behebung des Mangels zu setzen“.
* **§ 32 Abs 5a**: „Wurde der Mangel nicht binnen einer Frist von zwölf Wochen ab Einlangen der Verständigung gemäß Abs. 4 bei der Behörde behoben“, „wobei eine allfällige Nachfrist gemäß Abs. 4 Z 2 auf diese Frist anzurechnen ist“, „binnen einer Frist von höchstens acht Wochen aufzutragen.“, Z 1: „auf höchstens ein Jahr“, Z 2: „auf höchstens drei Jahre“, lit a: „die Emissionsgrenzwerte um nicht mehr als 100% und die Abgasverluste um nicht mehr als 20% überschritten werden oder“.
* **§ 32 Abs 5b**: „Abweichend von Abs. 1 und 5a sind bei Anlagen mit einer Brennstoffwärmeleistung ab 100 kW die erforderlichen Maßnahmen so rasch zu setzen, dass die Emissionsgrenzwerte ohne vermeidbare Verzögerungen wieder eingehalten werden.“
* **§ 32 Abs 6**: „Ein Benützungsverbot ist hingegen - abgesehen von Fällen von Gefahr in Verzug - solange nicht auszusprechen, als die Heizsaison andauert.“
* **§ 32 Abs 9**: „darf die Anlage erst wieder in Betrieb genommen werden, nachdem die Behebung des Mangels oder der Mängel durch eine Prüfberechtigte oder einen Prüfberechtigten überprüft und bestätigt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung des Gesetzes LGBl. Nr. 70/2021, laut RIS seit 29. September 2021. Davor (`LBG40020921`) gab § 32 Abs 1 bei nicht durch Wartung oder Reparatur behebbaren Mängeln bis zu zwei Jahre (Erneuerung der Anlage oder eines wesentlichen Bauteils) bzw. fünf Jahre (bei Überschreitungen bis 100% und 20% **und** Erneuerung); Abs 3 bis 5 lauteten anders, Abs 2 und 9 waren gleich, es gab weder Abs 5a noch Abs 5b, und Abs 6 kannte keinen Aufschub in der Heizsaison. Funktionen mit einem Datum geben für Sachverhalte vor dem 29. September 2021 `offen` oder `none`; `nachfristZulaessig`, `gesetzteFristZulaessig` und `wiederinbetriebnahmeStehtNichtImWeg` haben keines.

Die Unterbrechung und Verlängerung von Fristen im Frühjahr 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) berührt keine dieser Regeln: Das Modell beantwortet keinen Sachverhalt vor dem 29. September 2021.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt wie im Modul `Ueberpruefung`, dazu `ris.py judikatur --suchworte "Burgenland Feuerungsanlage Mangel nicht saniert Rauchfangkehrer Geldstrafe" --gericht Lvwg --entscheidungstexte`: 0 Treffer. Keine Rechtsprechungsaussage.

## Wortlautfragen ohne eigenen Rechtssatz

**Nicht als Spannung geführt:**
* **Beginn der Frist für andere Mängel.** § 32 Abs 2 nennt nur ‚eine acht Wochen nicht überschreitende Frist‘, keinen Beginn; ‚ab dem Zeitpunkt der Feststellung‘ steht in Abs 1. Das Modell rechnet als **Lesart** auch bei Abs 2 ab der Feststellung: Eine erst später gesetzte Frist, die nach dem 56. Tag endet, gilt dann als unzulässig, obwohl der Wortlaut des Abs 2 auch eine Zählung ab der Setzung trägt.
* **Fristen an freien Tagen.** Ob die acht und zwölf Wochen an einem freien Tag rücken, sagt das Gesetz nicht: bis zum rechnerischen Tag `ja`, nach dem verschobenen `nein`, dazwischen `offen`.
* **Verweigerung ohne gesetzte Frist.** § 32 Abs 4 Z 1 (Aufforderung binnen bis zu acht Wochen) und Z 3 (Verständigung der Behörde ohne Frist) treffen beide zu; welcher Schritt gilt, bleibt `offen`.
* **Abs 5b nennt nur die Emissionsgrenzwerte.** Sind bei einer Anlage ab 100 kW nur die Abgasverluste überschritten, sagt das Modell `offen`.
* **Weitere Verweigerung vor Ablauf der zwölf Wochen.** Abs 5a nennt die Verweigerung als eigenen Grund, aber auch ‚innerhalb dieses Zeitraums‘ für den fehlenden Konsens; vor Ablauf der Frist sagt das Modell bei Verweigerung `offen`.

## Befunde

* **Ab 100 kW Brennstoffwärmeleistung gilt bei Überschreitung der Emissionsgrenzwerte keine feste Frist**, sondern ‚so rasch … ohne vermeidbare Verzögerungen‘ (`ab_100kw_keine_frist`).
* **Die Nachfrist der Überwachungsstelle verkürzt die Zwölfwochenfrist der Behörde** (`nachfrist_verkuerzt`).
* **In der Heizsaison gibt es ohne Gefahr in Verzug kein Benützungsverbot** (`kein_verbot_in_der_heizsaison`). Was die Heizsaison ist, sagt das Gesetz nicht; das Modell nimmt sie als Eingabe.

## Reichweite

Das Gesetz erfasst Heizungsanlagen und Blockheizkraftwerke, die Räume (oder Räume und Warmwasser) beheizen (§ 2 Abs 2). Anlagen, die nach gewerbe-, abfall- oder elektrizitätsrechtlichen Vorschriften des Bundes genehmigt werden müssen, unterliegen nur dem Inverkehrbringen und der Überprüfung (§ 2 Abs 3). Beides setzt das Modell als gegeben voraus. Für mittelgroße Feuerungsanlagen (§ 3 Z 35: 1 MW bis unter 50 MW) gelten nach § 47 bei anderen Mängeln eine angemessene Frist statt der Fristen des § 32 (§ 47 Abs 2: § 32 Abs 3, 4 und 6 bis 9 sinngemäß).

## Nicht modelliert

* § 32 Abs 3 (Nachweis der Behebung gegenüber der oder dem Prüfberechtigten, neuerliche Überprüfung), Abs 4 Satz 1 und 2 (Vermerk und Verständigung der Überwachungsstelle).
* § 32 Abs 5 (Bemühungen der Behörde und deren Dokumentation), Abs 7 (Entfernung unzulässiger Brennstoffe), Abs 8 (Maßnahmen bei Gefahr im Verzug, außer dass er im Abs 6 das Verbot nicht aufschiebt).
* § 47 Abs 4 (Aussetzen des Betriebs bei Verstoß gegen § 46 Abs 7), § 44 (Zusammenrechnung mehrerer mittelgroßer Anlagen).
* Die Bescheide selbst, Zustellung (HKVO § 34 Abs 3) und das Verfahren nach dem AVG; § 36 (Mängel an Klimaanlagen und Wärmepumpen).

@nicht-modelliert 20001217/p32@LBG40023957/abs1/satz3: Vermerk der Frist im Prüfbericht und in der Datenbank.
@nicht-modelliert 20001217/p32@LBG40023957/abs1/satz4: Von der Fristsetzung kann abgesehen werden; ob eine Frist gesetzt wurde, ist Eingabe.
@nicht-modelliert 20001217/p32@LBG40023957/abs3: Nachweis, Vermerk, Aufbewahrung und Auskunft; die Aufbewahrungspflicht rechnet das Modul `Ueberpruefung`.
@nicht-modelliert 20001217/p32@LBG40023957/abs4/satz1-3: Vermerk, Verständigung und Hinweis ohne eigene Rechenregel.
@nicht-modelliert 20001217/p32@LBG40023957/abs4/z1: Aufforderung bei Verweigerung ohne Frist; daneben passt Z 3, deshalb `offen` in `ueberwachungsstelle`.
@nicht-modelliert 20001217/p32@LBG40023957/abs4/s1: Eintragungen.
@nicht-modelliert 20001217/p32@LBG40023957/abs5: Bemühungen der Behörde und deren Dokumentation.
@nicht-modelliert 20001217/p32@LBG40023957/abs5a/s1: Sinngemäße Geltung des Abs 3 und Zustellung des Bescheids.
@nicht-modelliert 20001217/p32@LBG40023957/abs7: Entfernung unzulässiger Brennstoffe durch Bescheid.
@nicht-modelliert 20001217/p32@LBG40023957/abs8: Maßnahmen bei Gefahr im Verzug nach Ermessen; das Benützungsverbot rechnet `benuetzungsverbot` mit.
@nicht-modelliert 20001217/p32@LBG40023957/abs9/satz2: Eintragung des Prüfergebnisses.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 32 Bgld. HKG | `ab_100kw_keine_frist`, `nachfrist_verkuerzt`, `kein_verbot_in_der_heizsaison`

namespace AustrianLawLean.BgldHKG.Maengel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.BgldHKG.Ueberpruefung (stichtag2021)

/-- Art des Mangels: Überschreitung der Grenzwerte nach der Verordnung oder ein anderer Mangel. -/
inductive Mangel where
  /-- Überschreitung der Emissionsgrenzwerte (mit oder ohne Abgasverluste). -/
  | emissionen
  /-- Nur die Abgasverluste sind überschritten. -/
  | nurAbgasverlust
  /-- Anderer Mangel. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Frist, innerhalb der zu sanieren ist. -/
inductive Sanierung where
  /-- Spätestens am genannten Tag (die gesetzte Frist darf kürzer sein). -/
  | hoechstensBis (tag : Datum)
  /-- § 32 Abs 5b: so rasch, ohne vermeidbare Verzögerungen. -/
  | soRasch
  /-- § 47 Abs 1: andere Mängel an mittelgroßen Feuerungsanlagen: ohne vermeidbare Verzögerungen innerhalb einer angemessenen Frist. -/
  | angemesseneFrist
  /-- Ab 50 MW nennt weder § 32 Abs 2 noch § 47 eine Frist für andere Mängel. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 32 Abs 1, 2 und 5b: Welche Frist hat die Betreiberin oder der Betreiber? `brennW` ist die Brennstoffwärmeleistung in Watt,
`bhkw` sagt, ob es ein Blockheizkraftwerk ist. Acht Wochen sind 56 Tage. Dass auch die Frist für andere Mängel (Abs 2) ab der Feststellung
läuft, ist eine **Lesart** (siehe Wortlautfragen).
@key 20001217/p32@LBG40023957/abs1/satz1
@key 20001217/p32@LBG40023957/abs1/satz2
@key 20001217/p32@LBG40023957/abs2
@key 20001217/p32@LBG40023957/abs5b -/
def sanierungsfrist (m : Mangel) (brennW : Nat) (bhkw : Bool) (festgestellt : Datum) : Sanierung :=
  if Datum.lt festgestellt stichtag2021 then .offen
  else match m with
    | .emissionen => if 100000 ≤ brennW then .soRasch else .hoechstensBis (festgestellt.plusTage 56)
    | .nurAbgasverlust => if 100000 ≤ brennW then .offen else .hoechstensBis (festgestellt.plusTage 56)
    | .sonstiger => if bhkw || decide (brennW < 1000000) then .hoechstensBis (festgestellt.plusTage 56)
      else if brennW < 50000000 then .angemesseneFrist else .nichtGeregelt

/-- Die Lesart zu Abs 2 am Beispiel: Feststellung am 4. Jänner 2027, eine Frist bis 2. März gilt als unzulässig (ab Feststellung gezählt). -/
example : sanierungsfrist .sonstiger 20000 false ⟨2027, 1, 4⟩ = .hoechstensBis ⟨2027, 3, 1⟩ := by decide +kernel

/-- Ist die Frist, die die oder der Prüfberechtigte setzt, zulässig? Höchstens 56 Tage ab Feststellung, bei den in Abs 1 und 2
erfassten Fällen (Abs 1 Satz 1, Abs 2). `none`, wo keine feste Höchstfrist gilt.
@key 20001217/p32@LBG40023957/abs1/satz1
@key 20001217/p32@LBG40023957/abs1/satz2
@key 20001217/p32@LBG40023957/abs2 -/
def gesetzteFristZulaessig (f : Sanierung) (ende : Datum) : Option Wertung :=
  match f with
  | .hoechstensBis bis => some (rechtzeitigMitOderOhneVerschiebung bis ende)
  | _ => none

/-- § 32 Abs 4: Was tut die Überwachungsstelle, nachdem sie vom nicht behobenen Mangel verständigt wurde? -/
inductive Schritt where
  /-- Z 2: Nachfrist bis zu vier Wochen. -/
  | nachfristBisVierWochen
  /-- Z 3: Verständigung der Behörde ohne Frist. -/
  | behoerdeVerstaendigen
  | offen
  deriving DecidableEq, Repr

/-- § 32 Abs 4 Z 1 bis 3. `fristGesetzt`: eine Frist nach Abs 1 wurde gesetzt (sonst im Fall der Verweigerung, Abs 1 Satz 3);
`verweigert`: die Behebung wird ausdrücklich verweigert; `am`: Tag der Verständigung. Ohne gesetzte Frist und ohne Verweigerung liegt kein Fall des Abs 1 Satz 3
vor und das Modell sagt `offen`. Die Aufforderung nach Z 1 (bis acht Wochen, Fall der Verweigerung ohne Frist) steht neben Z 3, die
dort ebenfalls passt; welcher Schritt gilt, ist offen, deshalb hat das Ergebnis keinen eigenen Wert für Z 1.
@key 20001217/p32@LBG40023957/abs4/z2
@key 20001217/p32@LBG40023957/abs4/z3
@key 20001217/p32@LBG40023957/abs1/satz5 -/
def ueberwachungsstelle (fristGesetzt verweigert : Bool) (am : Datum) : Schritt :=
  if Datum.lt am stichtag2021 then .offen else
  match fristGesetzt, verweigert with
  | true, false => .nachfristBisVierWochen
  | true, true => .behoerdeVerstaendigen
  | false, true => .offen
  | false, false => .offen

/-- § 32 Abs 4 Z 2: Die Nachfrist dauert höchstens 28 Tage.
@key 20001217/p32@LBG40023957/abs4/z2 -/
def nachfristZulaessig (tage : Nat) : Bool := decide (tage ≤ 28)

/-- § 32 Abs 5a: der letzte Tag der Zwölfwochenfrist der Behörde: 84 Tage ab Einlangen der Verständigung, gekürzt um die
Nachfrist nach Abs 4 Z 2. `none`, wenn die Nachfrist über vier Wochen liegt (kein Fall des Abs 4 Z 2) oder vor dem 29. September 2021.
@key 20001217/p32@LBG40023957/abs5a/satz1 -/
def behoerdenfristEnde (einlangen : Datum) (nachfristTage : Nat) : Option Datum :=
  if Datum.lt einlangen stichtag2021 || !nachfristZulaessig nachfristTage then none
  else some (einlangen.plusTage (84 - nachfristTage))

/-- § 32 Abs 5a Satz 1: Muss die Behörde am `tag` die Behebung mit Bescheid auftragen?
Für andere Mängel an Feuerungsanlagen ab 1 MW gilt diese Regel nicht (bis unter 50 MW: § 47 Abs 3), dort `none`. Ob die Zwölfwochenfrist
bei Grenzwertüberschreitungen ab 100 kW neben Abs 5b gilt, ist `offen`. `rechtzeitigBehoben`: innerhalb der Frist ordnungsgemäß behoben.
@key 20001217/p32@LBG40023957/abs5a/satz1 -/
def bescheidFaellig (mangel : Mangel) (brennW : Nat) (bhkw : Bool) (einlangen : Datum) (nachfristTage : Nat)
    (rechtzeitigBehoben verweigert : Bool) (tag : Datum) : Option Wertung :=
  if mangel = .sonstiger && !bhkw && 1000000 ≤ brennW then none else
  (behoerdenfristEnde einlangen nachfristTage).map fun ende =>
    if rechtzeitigBehoben then .nein
    else if mangel != .sonstiger && 100000 ≤ brennW then .offen
    else match rechtzeitigMitOderOhneVerschiebung ende tag with
      | .ja => if verweigert then .offen else .nein
      | .nein => .ja
      | .offen => .offen

/-- Höchstfrist, die der Bescheid nach Abs 5a setzen darf. -/
inductive Hoechstfrist where
  | achtWochen
  /-- Z 1: höchstens ein Jahr. -/
  | einJahr
  /-- Z 2: höchstens drei Jahre; bei lit b nach Ermessen der Behörde, ohne Anspruch darauf. -/
  | dreiJahre
  | soRasch
  /-- § 47 Abs 3: angemessene Frist (mittelgroße Feuerungsanlage, anderer Mangel). -/
  | angemesseneFrist
  | offen
  deriving DecidableEq, Repr

/-- Die Umstände eines Bescheids nach § 32 Abs 5a. -/
structure Umstaende where
  mangel : Mangel
  brennW : Nat
  /-- Blockheizkraftwerk (§ 47 nennt nur Feuerungsanlagen). -/
  bhkw : Bool
  /-- Kann der Mangel durch Wartung oder Reparatur behoben werden? -/
  wartungOderReparaturReicht : Wertung
  /-- Muss die Anlage oder ein wesentlicher Bauteil erneuert werden? -/
  erneuerungNoetig : Wertung
  /-- Überschreitung der Emissionsgrenzwerte in Prozent des Grenzwerts. -/
  emissionenUeberschritten : Nat
  /-- Überschreitung der Abgasverluste in Prozent. -/
  abgasverlustUeberschritten : Nat
  /-- Z 2 lit b: nachgewiesene, besonders berücksichtigungswürdige Gründe in der Person. -/
  besondereGruende : Wertung
  /-- Tag des Bescheids. -/
  am : Datum
  deriving DecidableEq, Repr

/-- § 32 Abs 5a Z 1 und 2 mit Abs 5b: Wie lang darf die Frist höchstens sein? Ab 100 kW Brennstoffwärmeleistung gilt bei
Überschreitung der Emissionsgrenzwerte Abs 5b; sind nur die Abgasverluste betroffen, `offen`. Unter 100 kW verlängert sich die
Achtwochenfrist nur, wenn Wartung oder Reparatur nicht genügen und erneuert werden muss: auf höchstens drei Jahre, wenn die
Überschreitungen in den Grenzen der lit a liegen **beide** oder lit b zutrifft, sonst auf höchstens ein Jahr.
@key 20001217/p32@LBG40023957/abs5a/satz2
@key 20001217/p32@LBG40023957/abs5a/z1
@key 20001217/p32@LBG40023957/abs5a/z2
@key 20001217/p32@LBG40023957/abs5b -/
def hoechstfrist (u : Umstaende) : Hoechstfrist :=
  if Datum.lt u.am stichtag2021 then .offen
  else if 100000 ≤ u.brennW && u.mangel = .emissionen then .soRasch
  else if 100000 ≤ u.brennW && u.mangel = .nurAbgasverlust then .offen
  else if u.mangel = .sonstiger && !u.bhkw && 1000000 ≤ u.brennW then
    (if u.brennW < 50000000 then .angemesseneFrist else .offen)
  else if 100000 ≤ u.brennW then .achtWochen
  else match u.wartungOderReparaturReicht, u.erneuerungNoetig with
    | .ja, _ => .achtWochen
    | _, .nein => .achtWochen
    | .nein, .ja =>
      if u.mangel = .sonstiger then (if u.besondereGruende = .ja then .dreiJahre else .offen)
      else if (decide (u.emissionenUeberschritten ≤ 100) && decide (u.abgasverlustUeberschritten ≤ 20)) then .dreiJahre
      else match u.besondereGruende with
        | .ja => .dreiJahre
        | .nein => .einJahr
        | .offen => .offen
    | _, _ => .offen

/-- § 32 Abs 6: Ergebnis zum Benützungsverbot. -/
inductive Verbot where
  /-- Die Behörde hat es auszusprechen. -/
  | auszusprechen
  /-- Erst nach Ende der Heizsaison. -/
  | aufgeschoben
  /-- Die Voraussetzungen des Abs 6 liegen nicht vor. -/
  | keines
  | offen
  deriving DecidableEq, Repr

/-- § 32 Abs 6: Benützungsverbot, wenn der Mangel nach Abs 5a nicht oder nicht ordnungsgemäß innerhalb der Frist beseitigt wurde;
in der Heizsaison nur bei Gefahr in Verzug. `rechtzeitigBehoben`: innerhalb der Frist ordnungsgemäß behoben. Läuft die Frist noch
und besteht Gefahr in Verzug, kann die Behörde nach Abs 8 Z 2 verbieten (Ermessen): `offen`.
@key 20001217/p32@LBG40023957/abs6/satz1
@key 20001217/p32@LBG40023957/abs6/satz2 -/
def benuetzungsverbot (rechtzeitigBehoben fristAbgelaufen gefahrInVerzug : Bool) (heizsaison : Wertung) (am : Datum) : Verbot :=
  if Datum.lt am stichtag2021 then .offen
  else if rechtzeitigBehoben then .keines
  else if !fristAbgelaufen then (if gefahrInVerzug then .offen else .keines)
  else if gefahrInVerzug then .auszusprechen
  else match heizsaison with
    | .ja => .aufgeschoben
    | .nein => .auszusprechen
    | .offen => .offen

/-- § 32 Abs 9: Steht der Wiederinbetriebnahme nichts aus diesem Absatz entgegen? `false`, solange nach einem Verbot die Behebung
nicht von einer oder einem Prüfberechtigten überprüft und bestätigt ist. `true` heißt nicht, dass die Anlage in Betrieb gehen darf.
@key 20001217/p32@LBG40023957/abs9/satz1 -/
def wiederinbetriebnahmeStehtNichtImWeg (verbotAusgesprochen geprueftUndBestaetigt : Bool) : Bool :=
  !verbotAusgesprochen || geprueftUndBestaetigt

/-! ## Sätze -/

/-- Ab 100 000 W bei Emissionsgrenzwerten keine feste Frist, darunter 56 Tage. -/
theorem ab_100kw_keine_frist (d : Datum) (h : Datum.lt d stichtag2021 = false) (w : Nat) (bhkw : Bool) :
    (100000 ≤ w → sanierungsfrist .emissionen w bhkw d = .soRasch) ∧
    (w < 100000 → sanierungsfrist .emissionen w bhkw d = .hoechstensBis (d.plusTage 56)) := by
  constructor
  · intro hw
    simp [sanierungsfrist, h, hw]
  · intro hw
    have : ¬ 100000 ≤ w := by omega
    simp [sanierungsfrist, h, this]

example : sanierungsfrist .emissionen 100000 false ⟨2027, 1, 4⟩ = .soRasch ∧
    sanierungsfrist .emissionen 99999 false ⟨2027, 1, 4⟩ = .hoechstensBis ⟨2027, 3, 1⟩ := by decide +kernel

/-- Die Arten des Mangels und die Grenzen: andere Mängel bei Anlagen ab 1 MW sind nicht geregelt, bei BHKW wohl. -/
theorem sanierung_arten :
    sanierungsfrist .sonstiger 999999 false ⟨2027, 1, 4⟩ = .hoechstensBis ⟨2027, 3, 1⟩ ∧
    sanierungsfrist .sonstiger 1000000 false ⟨2027, 1, 4⟩ = .angemesseneFrist ∧
    sanierungsfrist .sonstiger 49999999 false ⟨2027, 1, 4⟩ = .angemesseneFrist ∧
    sanierungsfrist .sonstiger 50000000 false ⟨2027, 1, 4⟩ = .nichtGeregelt ∧
    sanierungsfrist .sonstiger 5000000 true ⟨2027, 1, 4⟩ = .hoechstensBis ⟨2027, 3, 1⟩ ∧
    sanierungsfrist .nurAbgasverlust 100000 false ⟨2027, 1, 4⟩ = .offen ∧
    sanierungsfrist .nurAbgasverlust 99999 false ⟨2027, 1, 4⟩ = .hoechstensBis ⟨2027, 3, 1⟩ ∧
    sanierungsfrist .emissionen 20000 false ⟨2021, 9, 28⟩ = .offen := by
  decide +kernel

/-- Feststellung am 4. Jänner 2027: Die gesetzte Frist darf höchstens bis 1. März reichen. -/
example : gesetzteFristZulaessig (sanierungsfrist .emissionen 20000 false ⟨2027, 1, 4⟩) ⟨2027, 3, 1⟩ = some .ja ∧
    gesetzteFristZulaessig (sanierungsfrist .emissionen 20000 false ⟨2027, 1, 4⟩) ⟨2027, 3, 2⟩ = some .nein ∧
    gesetzteFristZulaessig (sanierungsfrist .emissionen 100000 false ⟨2027, 1, 4⟩) ⟨2027, 3, 1⟩ = none := by decide +kernel

theorem bgldhkg_schritte :
    ueberwachungsstelle true false ⟨2027, 1, 4⟩ = .nachfristBisVierWochen ∧ ueberwachungsstelle true true ⟨2027, 1, 4⟩ = .behoerdeVerstaendigen ∧
    ueberwachungsstelle false true ⟨2027, 1, 4⟩ = .offen ∧ ueberwachungsstelle false false ⟨2027, 1, 4⟩ = .offen ∧
    ueberwachungsstelle true false ⟨2021, 9, 28⟩ = .offen ∧
    nachfristZulaessig 28 = true ∧ nachfristZulaessig 29 = false := by
  decide

/-- Die Nachfrist zählt auf die zwölf Wochen: Vier Wochen Nachfrist verkürzt die Frist der Behörde um 28 Tage. -/
theorem nachfrist_verkuerzt :
    behoerdenfristEnde ⟨2027, 1, 4⟩ 0 = some ⟨2027, 3, 29⟩ ∧
    behoerdenfristEnde ⟨2027, 1, 4⟩ 28 = some ⟨2027, 3, 1⟩ ∧
    behoerdenfristEnde ⟨2027, 1, 4⟩ 29 = none ∧
    behoerdenfristEnde ⟨2021, 9, 28⟩ 0 = none := by
  decide +kernel

/-- Einlangen am 11. Jänner 2027 ohne Nachfrist: Die 84 Tage enden am 5. April. Am 5. April noch nicht, am 6. April muss der Bescheid. -/
theorem bgldhkg_bescheid_grenze :
    bescheidFaellig .emissionen 20000 false ⟨2027, 1, 11⟩ 0 false false ⟨2027, 4, 5⟩ = some .nein ∧
    bescheidFaellig .emissionen 20000 false ⟨2027, 1, 11⟩ 0 false false ⟨2027, 4, 6⟩ = some .ja ∧
    bescheidFaellig .emissionen 20000 false ⟨2027, 1, 11⟩ 0 false true ⟨2027, 4, 5⟩ = some .offen ∧
    bescheidFaellig .emissionen 20000 false ⟨2027, 1, 11⟩ 0 true true ⟨2027, 4, 6⟩ = some .nein ∧
    bescheidFaellig .emissionen 100000 false ⟨2027, 1, 11⟩ 0 false false ⟨2027, 4, 6⟩ = some .offen ∧
    bescheidFaellig .sonstiger 1000000 false ⟨2027, 1, 11⟩ 0 false false ⟨2027, 4, 6⟩ = none := by
  decide +kernel

/-- Fällt das Ende auf den Ostermontag (29. März 2027), ist der Tag danach offen. -/
example : bescheidFaellig .emissionen 20000 false ⟨2027, 1, 4⟩ 0 false false ⟨2027, 3, 30⟩ = some .offen ∧
    bescheidFaellig .emissionen 20000 false ⟨2027, 1, 4⟩ 0 false false ⟨2027, 3, 31⟩ = some .ja := by decide +kernel

/-- Gastherme mit 20 kW, Erneuerung nötig, Überschreitung innerhalb der Grenzen. -/
def musterUmstaende : Umstaende := ⟨.emissionen, 20000, false, .nein, .ja, 100, 20, .nein, ⟨2027, 1, 4⟩⟩

/-- Die Verlängerung auf drei Jahre braucht beide Grenzen der lit a oder lit b. -/
theorem hoechstfrist_grenzen :
    hoechstfrist musterUmstaende = .dreiJahre ∧
    hoechstfrist { musterUmstaende with emissionenUeberschritten := 101 } = .einJahr ∧
    hoechstfrist { musterUmstaende with abgasverlustUeberschritten := 21 } = .einJahr ∧
    hoechstfrist { musterUmstaende with emissionenUeberschritten := 101, besondereGruende := .ja } = .dreiJahre ∧
    hoechstfrist { musterUmstaende with emissionenUeberschritten := 101, besondereGruende := .offen } = .offen ∧
    hoechstfrist { musterUmstaende with wartungOderReparaturReicht := .ja } = .achtWochen ∧
    hoechstfrist { musterUmstaende with erneuerungNoetig := .nein } = .achtWochen ∧
    hoechstfrist { musterUmstaende with wartungOderReparaturReicht := .offen } = .offen ∧
    hoechstfrist { musterUmstaende with erneuerungNoetig := .offen } = .offen ∧
    hoechstfrist { musterUmstaende with brennW := 99999 } = .dreiJahre ∧
    hoechstfrist { musterUmstaende with brennW := 100000 } = .soRasch ∧
    hoechstfrist { musterUmstaende with brennW := 100000, mangel := .nurAbgasverlust } = .offen ∧
    hoechstfrist { musterUmstaende with brennW := 100000, mangel := .sonstiger } = .achtWochen ∧
    hoechstfrist { musterUmstaende with mangel := .sonstiger } = .offen ∧
    hoechstfrist { musterUmstaende with am := ⟨2021, 9, 28⟩ } = .offen ∧
    hoechstfrist { musterUmstaende with brennW := 1000000, mangel := .sonstiger } = .angemesseneFrist ∧
    hoechstfrist { musterUmstaende with brennW := 1000000, mangel := .sonstiger, bhkw := true } = .achtWochen ∧
    hoechstfrist { musterUmstaende with brennW := 50000000, mangel := .sonstiger } = .offen := by
  decide

/-- In der Heizsaison ohne Gefahr in Verzug wird kein Benützungsverbot ausgesprochen. -/
theorem kein_verbot_in_der_heizsaison (behoben abgelaufen : Bool) :
    benuetzungsverbot behoben abgelaufen false .ja ⟨2027, 1, 4⟩ ≠ .auszusprechen := by
  cases behoben <;> cases abgelaufen <;> decide

example : benuetzungsverbot false true false .ja ⟨2027, 1, 4⟩ = .aufgeschoben := by decide
example : benuetzungsverbot false true false .nein ⟨2027, 1, 4⟩ = .auszusprechen := by decide
example : benuetzungsverbot false true false .offen ⟨2027, 1, 4⟩ = .offen := by decide
example : benuetzungsverbot false true true .ja ⟨2027, 1, 4⟩ = .auszusprechen := by decide
example : benuetzungsverbot true true true .nein ⟨2027, 1, 4⟩ = .keines := by decide
example : benuetzungsverbot false false false .nein ⟨2027, 1, 4⟩ = .keines := by decide
example : benuetzungsverbot false false true .nein ⟨2027, 1, 4⟩ = .offen := by decide
example : benuetzungsverbot false true false .nein ⟨2021, 9, 28⟩ = .offen := by decide
example : benuetzungsverbot false true false .ja ⟨2027, 1, 4⟩ ≠ .auszusprechen := kein_verbot_in_der_heizsaison false true

theorem wiederinbetriebnahme :
    wiederinbetriebnahmeStehtNichtImWeg true false = false ∧ wiederinbetriebnahmeStehtNichtImWeg true true = true ∧
    wiederinbetriebnahmeStehtNichtImWeg false false = true := by
  decide

end AustrianLawLean.BgldHKG.Maengel
