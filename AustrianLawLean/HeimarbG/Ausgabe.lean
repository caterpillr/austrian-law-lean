import AustrianLawLean.HeimarbG.Nachweise

/-!
# Heimarbeitsgesetz 1960: Arbeitsmenge, Lieferfristen, Betriebsangehörige, Verbote und Ausgabeverbot (§§ 14, 15, 17, 65 HeimarbG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Heimarbeitsgesetz 1960 (HeimarbG, BGBl. Nr. 105/1961, Gesetzesnummer `10008186`), CC BY 4.0:
§ 14 (`NOR40108512`, seit 1. 8. 2009), § 15 (`NOR40108513`, seit 1. 8. 2009), § 17 (`NOR40108515`, seit 1. 8. 2009), § 65 (`NOR40181309`, seit
1. 1. 2017).

Zitate:
* **§ 14 Abs 2 HeimarbG:** „Der Auftraggeber darf für einen bestimmten, einen Monat keinesfalls überschreitenden Zeitraum keine größere Arbeitsmenge an einen Heimarbeiter ausgeben, als im Betrieb
  von einer vollwertigen vergleichbaren Arbeitskraft ohne Hilfskräfte bei gleicher maschineller Ausstattung des Arbeitsplatzes oder, wenn keine vergleichbare Betriebsarbeit besteht, von einem
  vollbeschäftigten durchschnittlichen Heimarbeiter bei Einhaltung der jeweils geltenden gesetzlichen Normalarbeitszeit bewältigt werden kann.“ „Bei Lösung des Heimarbeitsverhältnisses durch den
  Heimarbeiter ist unabhängig vom Ausmaß der ausgegebenen Arbeitsmenge lediglich das in Arbeit befindliche Stück fertigzustellen.“
* **§ 14 Abs 3 HeimarbG:** „Die Lieferfristen sind so zu bemessen, daß die Aufträge bei Einhaltung der jeweils geltenden gesetzlichen Normalarbeitszeit und ohne Sonn- und Feiertagsarbeit ausgeführt
  werden können. Für Frauen und Jugendliche sind die Lieferfristen überdies so zu bemessen, daß die Aufträge ohne Nachtarbeit und unter Beobachtung der für diese Personen geltenden besonderen
  Arbeitnehmerschutzvorschriften ausgeführt werden können.“
* **§ 15 HeimarbG:** „Der Auftraggeber darf an die in seinem Betrieb beschäftigten Dienstnehmer (Lehrlinge) Heimarbeit nur insoweit ausgeben, als durch die dafür aufzuwendende Zeit zuzüglich der
  Arbeitszeit im Betrieb die gesetzliche Normalarbeitszeit nicht überschritten wird.“
* **§ 17 Abs 1 Satz 1 HeimarbG:** „Die Herstellung, Bearbeitung, Verarbeitung oder Verpackung von Lebens- und Genußmitteln, von Heilmitteln sowie von kosmetischen Mitteln in Heimarbeit ist verboten,
  wobei unter Verpackung das Anbringen der mit diesen Waren unmittelbar in Berührung stehenden Hülle zu verstehen ist.“
* **§ 17 Abs 2 HeimarbG:** „Wurde Heimarbeit bereits vor der Erlassung solcher Vorschriften vergeben, so ist binnen einer Woche nach Inkrafttreten dieser Vorschriften eine neue Anzeige nach § 5 zu
  erstatten.“
* **§ 17 Abs 4 HeimarbG:** „In Erzeugungszweigen, für die Vorschriften gemäß Abs. 1 nicht erlassen sind, kann das Arbeitsinspektorat im Einzelfalle die Vergebung bestimmter Heimarbeiten untersagen
  oder für die Durchführung von Heimarbeit Bedingungen vorschreiben, wenn infolge der besonderen Art der Heimarbeit das Leben, die Gesundheit oder die Sittlichkeit der mit Heimarbeit Beschäftigten
  gefährdet erscheint.“
* **§ 65 HeimarbG:** „Auf Antrag des Trägers der Krankenversicherung kann die zuständige Verwaltungsbehörde Personen, die mehr als einmal wegen Zuwiderhandlungen nach § 64 bestraft oder nur deshalb
  nicht nach dieser Bestimmung bestraft wurde, weil die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht ist, die Ausgabe oder Weitergabe von Heimarbeit dauernd oder für bestimmte
  Zeit verbieten.“

## Geltungsbeginn

§ 74 Abs 5 (Fassung BGBl. I Nr. 74/2009) lässt §§ 14, 15 und 17 Abs 1 und 3 am 1. August 2009 in Kraft treten, Abs 7 den § 65 in der Fassung
BGBl. I Nr. 44/2016 am 1. Jänner 2017 (bis dahin stellte das Arbeitsinspektorat den Antrag). Die Funktionen mit Stichtag geben vor diesen Tagen `none` (die Funktionen
zu §§ 14 Abs 2 Satz 2 und 17 Abs 2 Satz 1, 3 und 4 haben ebenfalls einen Stichtag);
§ 17 Abs 2 und 4 wird mit demselben Beginn gerechnet (Lesart: die Fassung `NOR40108515` gilt seit dem 1. 8. 2009).

## Annahmen und Lesarten

1. **Arbeitsmenge:** Die Vergleichsmenge (was in dem Zeitraum in Normalarbeitszeit bewältigt werden kann) ist Eingabe. Ist der gewählte Zeitraum
   länger als ein Monat, sagt der Text nicht, wie zu messen ist (`offen`).
2. **Betriebsangehörige (§ 15):** „nur insoweit“: die Summe aus Heimarbeitszeit und Betriebsarbeitszeit darf die Normalarbeitszeit nicht
   übersteigen; die Normalarbeitszeit selbst ist Eingabe. Gerechnet wird die Summe eines Zeitraums (etwa einer Woche); die
   Grenze je Tag, die die gesetzliche Normalarbeitszeit auch kennt, ist als eigene Eingabe `taeglich` (bekannt oder nicht) geführt.
3. **§ 65:** „mehr als einmal“ wird auf beide Gruppen getrennt gelesen; je einmal bestraft und einmal nur wegen der strengeren Vorschrift nicht
   bestraft, ist `offen`. Ob getilgte Strafen (§ 55 VStG) mitzählen, ist nicht geprüft: die Zahl der Bestrafungen ist Eingabe. „kann … verbieten“
   ist eine Befugnis, keine Pflicht.

4. **Anwendungsbereich (§ 1):** vorausgesetzt wird Heimarbeit außerhalb der land- und forstwirtschaftlichen Produktion.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "HeimarbG" --gericht Justiz` (23 Rechtssätze) und `--gericht Vwgh` (0). Zu §§ 14, 15, 17 und 65 keine
(RS0062888 betrifft § 52 einer früheren Fassung: Nichterfüllung führt nicht zur Nichtigkeit, sondern allenfalls zum Einschreiten des
Arbeitsinspektorates). **Keine Entscheidung zu den hier gerechneten Regeln gefunden.**

VfGH (`ris.py judikatur "Heimarbeitsgesetz" --gericht Vfgh`, 25. 12. 2026): fünf Rechtssätze (B77/58, G46/58, B67/64, B309/66, V2/74), alle zu den früheren
Heimarbeitskommissionen oder Gleichstellungen. V 2/74 (Verfallsklausel im Tarif) betrifft den zulässigen Inhalt eines
Tarifs, siehe `HeimarbG.Tarif`; die hier gerechneten Regeln berührt keiner.

## Befunde

* **Nur die Verpackung, die die Ware berührt, ist verboten (`umkarton_nicht_verboten`):** Beim Verpacken trifft das Verbot des § 17 Abs 1 Satz 1
  nur die berührende Hülle; ob der Versandkarton erlaubt ist, sagt das Modell nicht (Verordnungen nach Satz 2 und das Arbeitsinspektorat
  nach Abs 4 können verbieten).
* **§ 14 Abs 2 misst an der Betriebsarbeit, erst ersatzweise an der Heimarbeit (`menge_vorrang_betriebsarbeit`).**
* **§ 65 braucht mehr als einen Fall (`verbot_braucht_zwei`):** zwei Bestrafungen oder zwei Fälle, in denen wegen strengerer Strafbarkeit
  nicht nach § 64 bestraft wurde.

## Nicht modelliert

* Verordnungen nach § 17 Abs 1 Satz 2 (Verbote und besondere Vorschriften) und Bescheide nach Abs 4; die Räume nach § 16 (eine Wertung;
  ein Verstoß ist nach § 64 strafbar, `HeimarbG.Pflichten`); § 14 Abs 1 (Vorleistungen) steht mit seiner Strafe in `HeimarbG.Pflichten`.
* Ob eine Ware Lebens-, Genuss-, Heil- oder kosmetisches Mittel ist: Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 Abs 2 und 3, 15, 17, 65 HeimarbG | `menge_vorrang_betriebsarbeit`, `umkarton_nicht_verboten`, `betriebsangehoerige_grenze`, `verbot_braucht_zwei`

namespace AustrianLawLean.HeimarbG.Ausgabe

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.HeimarbG.Nachweise (gilt seit2009 seit2017 zaehlbar)

/-! ## Arbeitsmenge (§ 14 Abs 2) -/

/-- § 14 Abs 2 Satz 1: Die Vergleichsmenge: die der vergleichbaren Betriebsarbeitskraft, wenn es vergleichbare Betriebsarbeit gibt, sonst die
    des vollbeschäftigten durchschnittlichen Heimarbeiters. -/
def vergleichsmenge (betrieb : Option Nat) (durchschnittHeim : Nat) : Nat := betrieb.getD durchschnittHeim

/-- § 14 Abs 2 Satz 1: Hält `menge` für den Zeitraum `von` bis `bis` (einschließlich) die Mengengrenze ein? Andere
    Verbote (§§ 17, 57) bleiben. `none` vor dem 1. 8. 2009
    (Lesart 1). -/
def mengeEingehalten (stichtag von bis_ : Datum) (menge : Nat) (betrieb : Option Nat) (durchschnittHeim : Nat) : Option Wertung :=
  if !gilt seit2009 stichtag then none
  else some (
    if Datum.lt (Datum.plusMonate von 1) (Datum.folgetag bis_) then .offen
    else Wertung.ofBool (decide (menge ≤ vergleichsmenge betrieb durchschnittHeim)))

/-- Vergleichbare Betriebsarbeit geht vor: Schafft die Betriebskraft 100, darf nicht mehr als 100 ausgegeben werden, auch wenn der
    durchschnittliche Heimarbeiter 120 schafft; ohne Betriebsarbeit gilt dessen Wert. -/
theorem menge_vorrang_betriebsarbeit :
    mengeEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ 100 (some 100) 120 = some .ja ∧
    mengeEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ 101 (some 100) 120 = some .nein ∧
    mengeEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ 120 none 120 = some .ja ∧
    mengeEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 101 (some 100) 120 = some .offen ∧
    mengeEingehalten ⟨2009, 7, 31⟩ ⟨2009, 7, 1⟩ ⟨2009, 7, 31⟩ 1 none 1 = none := by decide +kernel

/-- § 14 Abs 2 Satz 2: Wie viel ist fertigzustellen, wenn das Verhältnis gelöst wird? `durchHeimarbeiter`: nur das Stück in Arbeit; bei Lösung
    durch den Auftraggeber sagt der Satz nichts (`none`, ebenso vor dem 1. 8. 2009). -/
def fertigzustellen (stichtag : Datum) (durchHeimarbeiter : Bool) (inArbeit : Nat) : Option Nat :=
  if gilt seit2009 stichtag && durchHeimarbeiter then some inArbeit else none

/-- § 14 Abs 2 Satz 2 am Beispiel: nur das Stück in Arbeit, gleich wie viel ausgegeben ist (die ausgegebene Menge ist darum keine
    Eingabe); bei Lösung durch den Auftraggeber keine Aussage. -/
theorem fertigstellen_nur_bei_selbstloesung :
    fertigzustellen ⟨2027, 1, 1⟩ true 1 = some 1 ∧ fertigzustellen ⟨2027, 1, 1⟩ false 1 = none := by decide

/-! ## Lieferfristen (§ 14 Abs 3) -/

/-- Die Umstände einer Lieferfrist als Wertungen (können die Aufträge so ausgeführt werden?). -/
structure Lieferfrist where
  normalarbeitszeit : Wertung := .offen
  ohneSonnFeiertag : Wertung := .offen
  ohneNachtarbeit : Wertung := .offen
  schutzvorschriften : Wertung := .offen

/-- § 14 Abs 3: Ist die Lieferfrist richtig bemessen? Für Frauen und Jugendliche zusätzlich ohne Nachtarbeit und mit den besonderen
    Schutzvorschriften. `none` vor dem 1. 8. 2009. -/
def lieferfristAngemessen (stichtag : Datum) (frauOderJugendlich : Bool) (l : Lieferfrist) : Option Wertung :=
  if !gilt seit2009 stichtag then none
  else
    let grund := l.normalarbeitszeit.und l.ohneSonnFeiertag
    some (if frauOderJugendlich then grund.und (l.ohneNachtarbeit.und l.schutzvorschriften) else grund)

/-- Ein Beispiel: Alles ja, außer Nachtarbeit nötig; für Erwachsene (Männer) reicht das, für eine Frau oder Jugendliche nicht. -/
theorem nachtarbeit_nur_fuer_frauen_und_jugendliche :
    lieferfristAngemessen ⟨2027, 1, 1⟩ false ⟨.ja, .ja, .nein, .ja⟩ = some .ja ∧
    lieferfristAngemessen ⟨2027, 1, 1⟩ true ⟨.ja, .ja, .nein, .ja⟩ = some .nein ∧
    lieferfristAngemessen ⟨2027, 1, 1⟩ true ⟨.ja, .ja, .ja, .ja⟩ = some .ja ∧
    lieferfristAngemessen ⟨2027, 1, 1⟩ false ⟨.nein, .offen, .ja, .ja⟩ = some .nein := by decide

/-! ## Heimarbeit an Betriebsangehörige (§ 15) -/

/-- § 15: Ist die Grenze für die Ausgabe an eigene Dienstnehmer (Lehrlinge) eingehalten? „nur insoweit“ ist eine
    notwendige Bedingung. Heimarbeitszeit plus Betriebsarbeitszeit (in Minuten, je Woche oder sonstigem Zeitraum) höchstens
    die Normalarbeitszeit dieses Zeitraums. `taeglich`: Ist auch an jedem Tag die Normalarbeitszeit des Tages nicht
    überschritten (`none`: nicht bekannt, dann `offen`)? `none` vor dem 1. 8. 2009. -/
def betriebszeitEingehalten (stichtag : Datum) (heimMin betriebMin normalMin : Nat) (taeglich : Option Bool) : Option Wertung :=
  if !gilt seit2009 stichtag then none
  else some (if normalMin < heimMin + betriebMin then .nein
    else match taeglich with
      | some b => Wertung.ofBool b
      | none => .offen)

/-- Bei 40 Stunden Normalarbeitszeit und 38 Stunden im Betrieb passen zwei Stunden in die Woche, eine Minute mehr nicht; ob sie
    zulässig sind, hängt noch an der Grenze je Tag. -/
theorem betriebsangehoerige_grenze :
    betriebszeitEingehalten ⟨2027, 1, 1⟩ 120 2280 2400 (some true) = some .ja ∧
    betriebszeitEingehalten ⟨2027, 1, 1⟩ 120 2280 2400 none = some .offen ∧
    betriebszeitEingehalten ⟨2027, 1, 1⟩ 120 2280 2400 (some false) = some .nein ∧
    betriebszeitEingehalten ⟨2027, 1, 1⟩ 121 2280 2400 (some true) = some .nein ∧
    betriebszeitEingehalten ⟨2027, 1, 1⟩ 121 2280 2400 none = some .nein ∧
    betriebszeitEingehalten ⟨2009, 7, 31⟩ 0 0 0 none = none := by decide

/-! ## Verbote und Anzeigen (§ 17) -/

/-- Die Waren des § 17 Abs 1 Satz 1. -/
inductive Ware where
  | lebensmittel | genussmittel | heilmittel | kosmetik | sonstige
  deriving DecidableEq, Repr

/-- Die Tätigkeit; bei der Verpackung zählt nur das Anbringen der unmittelbar berührenden Hülle. -/
inductive Taetigkeit where
  | herstellung | bearbeitung | verarbeitung
  | verpackung (beruehrendeHuelle : Bool)
  deriving DecidableEq, Repr

/-- Die Antwort nach § 17 Abs 1 Satz 1. `nichtGeregelt` heißt nicht „erlaubt“: Verordnungen (Satz 2) und Abs 4 können verbieten. -/
inductive Verbot where
  | verboten | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 17 Abs 1 Satz 1. `none` vor dem 1. 8. 2009. -/
def verbotNachAbs1 (stichtag : Datum) (w : Ware) (t : Taetigkeit) : Option Verbot :=
  if !gilt seit2009 stichtag then none
  else some (match w, t with
    | .sonstige, _ => .nichtGeregelt
    | _, .verpackung false => .nichtGeregelt
    | _, _ => .verboten)

/-- Die Außenverpackung (ohne Berührung) ist nicht vom Verbot erfasst, die Hülle um die Ware schon; alle vier Warengruppen. -/
theorem umkarton_nicht_verboten :
    verbotNachAbs1 ⟨2027, 1, 1⟩ .genussmittel (.verpackung false) = some .nichtGeregelt ∧
    verbotNachAbs1 ⟨2027, 1, 1⟩ .genussmittel (.verpackung true) = some .verboten ∧
    verbotNachAbs1 ⟨2027, 1, 1⟩ .lebensmittel .herstellung = some .verboten ∧
    verbotNachAbs1 ⟨2027, 1, 1⟩ .heilmittel .bearbeitung = some .verboten ∧
    verbotNachAbs1 ⟨2027, 1, 1⟩ .kosmetik .verarbeitung = some .verboten ∧
    verbotNachAbs1 ⟨2027, 1, 1⟩ .sonstige .herstellung = some .nichtGeregelt := by decide

/-- § 17 Abs 2 Satz 1: Bei der ersten Vergabe von Heimarbeit mit besonderen Vorschriften muss die Anzeige ausdrücklich darauf hinweisen. `none`
    vor dem 1. 8. 2009. -/
def anzeigeHinweisPflicht (stichtag : Datum) (besondereVorschriften erstmalig : Bool) : Option Bool :=
  if !gilt seit2009 stichtag then none else some (besondereVorschriften && erstmalig)

/-- Nur bei erstmaliger Vergabe mit besonderen Vorschriften ist der Hinweis verlangt. -/
theorem hinweis_nur_erstmalig :
    anzeigeHinweisPflicht ⟨2027, 1, 1⟩ true true = some true ∧ anzeigeHinweisPflicht ⟨2027, 1, 1⟩ true false = some false ∧
    anzeigeHinweisPflicht ⟨2027, 1, 1⟩ false true = some false := by decide

/-- § 17 Abs 2 Satz 2: Wurde schon vorher vergeben, ist binnen einer Woche nach Inkrafttreten der Vorschriften neu anzuzeigen (Ende nach der
    Regel `r`). `none` vor dem 1. 8. 2009. -/
def neueAnzeigeRechtzeitig (r : Regel) (k : Fristkalender) (inkraft anzeige : Datum) : Option Wertung :=
  if !gilt seit2009 inkraft || !zaehlbar anzeige then none
  else some ((r.ende k (Datum.toTag (Datum.plusTage inkraft 7))).rechtzeitig (Datum.toTag anzeige))

/-- Vorschriften in Kraft am Freitag, 1. 1. 2027: Die Woche endet am Freitag, 8. 1.; am 9. nicht mehr. -/
theorem neue_anzeige_grenze :
    neueAnzeigeRechtzeitig Regel.zivilrecht (argKalender .offen) ⟨2027, 1, 1⟩ ⟨2027, 1, 8⟩ = some .ja ∧
    neueAnzeigeRechtzeitig Regel.zivilrecht (argKalender .offen) ⟨2027, 1, 1⟩ ⟨2027, 1, 9⟩ = some .nein := by decide +kernel

/-- § 17 Abs 3: Anzeige an das Arbeitsinspektorat bei erstmaliger Vergabe gefährlich erscheinender Heimarbeit ohne besondere Vorschriften. `none`
    vor dem 1. 8. 2009. -/
def anzeigeArbeitsinspektorat (stichtag : Datum) (erstmalig ohneBesondereVorschriften : Bool) (gefaehrdend : Wertung) : Option Wertung :=
  if !gilt seit2009 stichtag then none
  else some (if erstmalig && ohneBesondereVorschriften then gefaehrdend else .nein)

/-- Ohne Gefährdung keine Anzeige; die Gefährdung ist eine Wertung. -/
theorem anzeige_ai_wertung :
    anzeigeArbeitsinspektorat ⟨2027, 1, 1⟩ true true .ja = some .ja ∧ anzeigeArbeitsinspektorat ⟨2027, 1, 1⟩ true true .offen = some .offen ∧
    anzeigeArbeitsinspektorat ⟨2027, 1, 1⟩ false true .ja = some .nein ∧ anzeigeArbeitsinspektorat ⟨2027, 1, 1⟩ true false .ja = some .nein := by
  decide

/-- Befugnis des Arbeitsinspektorats oder der Behörde: ist sie eröffnet („kann“)? -/
inductive Befugnis where
  | eroeffnet | nicht | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 4: Untersagung oder Bedingungen im Einzelfall, wenn keine Vorschriften nach Abs 1 erlassen sind und Leben, Gesundheit oder
    Sittlichkeit gefährdet erscheinen. `none` vor dem 1. 8. 2009. -/
def untersagungNachAbs4 (stichtag : Datum) (vorschriftenErlassen : Bool) (gefaehrdet : Wertung) : Option Befugnis :=
  if !gilt seit2009 stichtag then none
  else some (if vorschriftenErlassen then .nicht
    else match gefaehrdet with | .ja => .eroeffnet | .nein => .nicht | .offen => .offen)

/-- Mit erlassenen Vorschriften kommt Abs 4 nie in Betracht. -/
theorem keine_einzeluntersagung_bei_vorschriften (g : Wertung) : untersagungNachAbs4 ⟨2027, 1, 1⟩ true g = some .nicht := by
  have h : gilt seit2009 ⟨2027, 1, 1⟩ = true := by decide
  simp [untersagungNachAbs4, h]

/-- § 17 Abs 4 am Beispiel. -/
theorem untersagung_einzelfall :
    untersagungNachAbs4 ⟨2027, 1, 1⟩ false .ja = some .eroeffnet ∧ untersagungNachAbs4 ⟨2027, 1, 1⟩ false .offen = some .offen ∧
    untersagungNachAbs4 ⟨2027, 1, 1⟩ false .nein = some .nicht := by decide

/-! ## Verbot der Ausgabe (§ 65) -/

/-- § 65: Ist das Verbot der Ausgabe eröffnet? `bestraft`: Bestrafungen nach § 64; `nurStrenger`: Fälle, in denen nur wegen einer strengeren
    Vorschrift nicht nach § 64 bestraft wurde (Lesart 3). `none` vor dem 1. 1. 2017. -/
def ausgabeVerbietbar (stichtag : Datum) (antragKrankenversicherung : Bool) (bestraft nurStrenger : Nat) : Option Befugnis :=
  if !gilt seit2017 stichtag then none
  else some (
    if !antragKrankenversicherung then .nicht
    else if 2 ≤ bestraft ∨ 2 ≤ nurStrenger then .eroeffnet
    else if bestraft + nurStrenger ≤ 1 then .nicht
    else .offen)

/-- Eine Bestrafung genügt nie, ohne Antrag nichts; je eine von beiden Arten ist offen. -/
theorem verbot_braucht_zwei :
    ausgabeVerbietbar ⟨2027, 1, 1⟩ true 1 0 = some .nicht ∧ ausgabeVerbietbar ⟨2027, 1, 1⟩ true 2 0 = some .eroeffnet ∧
    ausgabeVerbietbar ⟨2027, 1, 1⟩ true 0 2 = some .eroeffnet ∧ ausgabeVerbietbar ⟨2027, 1, 1⟩ true 1 1 = some .offen ∧
    ausgabeVerbietbar ⟨2027, 1, 1⟩ false 5 0 = some .nicht ∧ ausgabeVerbietbar ⟨2016, 12, 31⟩ true 5 0 = none := by decide

/-- § 65: Höchstens eine Bestrafung oder Nichtbestrafung eröffnet die Befugnis nie. -/
theorem nie_bei_hoechstens_einem (s : Datum) (a : Bool) (b n : Nat) (h : b + n ≤ 1) :
    ausgabeVerbietbar s a b n ≠ some .eroeffnet := by
  unfold ausgabeVerbietbar
  split
  · simp
  · cases a
    · simp
    · have h2 : ¬(2 ≤ b ∨ 2 ≤ n) := by omega
      simp [h2]

end AustrianLawLean.HeimarbG.Ausgabe
