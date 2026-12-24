import AustrianLawLean.UGB.SeeversicherungUnfall
import AustrianLawLean.UGB.SeeversicherungPraemieGefahr

/-!
# Seeversicherung: Dauer der Gefahr (§§ 823 bis 829 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 823 (`NOR12022360`), § 824 (`NOR12022361`), § 825 (`NOR12022362`), § 826 (`NOR12022363`), § 827 (`NOR12022364`), § 828 (`NOR12022365`), § 829 (`NOR12022366`).

Weiter zitiert (nicht Gegenstand dieses Moduls): § 814 (`NOR12022351`), § 816 (`NOR12022353`), § 821 (`NOR12022358`). Bodmerei (§§ 679 bis 699) ist außer Kraft (Ablauf des 31. Dezember 2006) und wird nicht nachgebaut; § 826 nennt ‚Bodmerei- und Havereigelder‘.

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt, Fünfter Titel. Laut RIS in Kraft seit 1. März 1939 (je eine Fassung). **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Eine Zeitfunktion.** Zeitpunkte sind Zahlen (nur ihre Reihenfolge zählt, etwa Minuten). Ein fehlendes Ereignis heißt ‚noch nicht eingetreten‘. Die Gefahr beginnt ‚mit dem Zeitpunkt‘ (er ist mitgezählt); ob der Augenblick des Endes noch dazugehört, sagt der Text nicht (offen).

**Lesarten.**
* Treffen Verzug beim Löschen (§ 823 Abs 2) und neue Ladung (Abs 3) zusammen, endet die Gefahr mit dem früheren Zeitpunkt: Sie kann nicht wieder aufleben.
* § 825 Abs 1: Für Unfälle der Güter gelten bei der Fracht die Regeln der Güterversicherung.
* § 828 Abs 2: Werden die Güter trotz aufgegebener Reise nach dem Bestimmungshafen weiterbefördert, bleibt dieser maßgebend.
* § 827: Maßgebend ist der Endhafen der versicherten Reise (Eingabe `endhafen`), bei Versicherung für Hin- und Rückreise also der Hafen, in dem die Rückreise endet. Löschung und Landung in anderen Häfen, auch im Bestimmungshafen der Hinreise, beenden die Gefahr nicht; `neueEinnahmeBeginn` meint nur die Einnahme für eine nicht mitversicherte Reise.
* § 816 (über § 829): Satz 1 spricht von der ‚Versicherung von Gütern‘. Bei Schiff, Fracht, Überfahrtsgeldern und Geldern greift er nicht. Ob er auch für die Versicherung von imaginärem Gewinn und Provision gilt, die § 824 Abs 1 neben den Gütern eigens nennt, ist offen (`gilt816`).

Zitate:
* **§ 823 UGB:**
  * § 823 Abs 1 Satz 1: „Bei der Versicherung des Schiffes für eine Reise beginnt die Gefahr für den Versicherer mit dem Zeitpunkt, in welchem mit der Einnahme der Ladung oder des Ballastes angefangen wird, oder, wenn weder Ladung noch Ballast einzunehmen ist, mit dem Zeitpunkte der Abfahrt des Schiffes.“
  * § 823 Abs 1 Satz 2: „Sie endet mit dem Zeitpunkt, in welchem die Löschung der Ladung oder des Ballastes im Bestimmungshafen beendigt ist.“
  * § 823 Abs 2: „Wird die Löschung von dem Versicherten ungebührlich verzögert, so endet die Gefahr mit dem Zeitpunkt, in welchem die Löschung beendigt sein würde, falls ein solcher Verzug nicht stattgefunden hätte.“
  * § 823 Abs 3: „Wird vor der Beendigung der Löschung für eine neue Reise Ladung oder Ballast eingenommen, so endet die Gefahr mit dem Zeitpunkt, in welchem mit der Einnahme der Ladung oder des Ballastes begonnen wird.“
* **§ 824 UGB:**
  * § 824 Abs 1: „Sind Güter, imaginärer Gewinn oder die von verschifften Gütern zu verdienende Provision versichert, so beginnt die Gefahr mit dem Zeitpunkt, in welchem die Güter zum Zwecke der Einladung in das Schiff oder in die Leichterfahrzeuge vom Lande scheiden; sie endet mit dem Zeitpunkt, in welchem die Güter im Bestimmungshafen wieder an das Land gelangen.“
  * § 824 Abs 2: „Wird die Löschung von dem Versicherten oder bei der Versicherung von Gütern oder imaginärem Gewinne von dem Versicherten oder von einer der im § 821, Nr. 5, bezeichneten Personen ungebührlich verzögert, so endet die Gefahr mit dem Zeitpunkte, in welchem die Löschung beendigt sein würde, falls ein solcher Verzug nicht stattgefunden hätte.“
  * § 824 Abs 3: „Bei der Einladung und Ausladung trägt der Versicherer die Gefahr der ortsgebräuchlichen Benutzung von Leichterfahrzeugen.“
* **§ 825 UGB:**
  * § 825 Abs 1: „Bei der Versicherung der Fracht beginnt und endet die Gefahr in Ansehung der Unfälle, denen das Schiff und dadurch die Fracht ausgesetzt ist, mit demselben Zeitpunkt, in welchem die Gefahr bei der Versicherung des Schiffes für dieselbe Reise beginnen und enden würde, in Ansehung der Unfälle, denen die Güter und dadurch die Fracht ausgesetzt sind, mit demselben Zeitpunkt, in welchem die Gefahr bei der Versicherung der Güter für dieselbe Reise beginnen und enden würde.“
  * § 825 Abs 2: „Bei der Versicherung von Überfahrtsgeldern beginnt und endet die Gefahr mit demselben Zeitpunkt, in welchem die Gefahr bei der Versicherung des Schiffes beginnen und enden würde.“
  * § 825 Abs 3: „Der Versicherer von Fracht- und Überfahrtsgeldern haftet für einen Unfall, von dem das Schiff betroffen wird, nur insoweit, als Fracht- oder Überfahrtsverträge bereits abgeschlossen sind, und wenn der Reeder Güter für seine Rechnung verschifft, nur insoweit, als diese zum Zwecke der Einladung in das Schiff oder in die Leichterfahrzeuge bereits vom Lande geschieden sind.“
* **§ 826 UGB:**
  * § 826: „Bei der Versicherung von Bodmerei- und Havereigeldern beginnt die Gefahr mit dem Zeitpunkt, in welchem die Gelder vorgeschossen sind, oder, wenn der Versicherte selbst die Havereigelder verausgabt hat, mit dem Zeitpunkt, in welchem sie verwendet sind; sie endet mit dem Zeitpunkt, in welchem sie bei einer Versicherung der Gegenstände, welche verbodmet oder auf welche die Havereigelder verwendet sind, enden würde.“
* **§ 827 UGB:**
  * § 827 Abs 1 Satz 1: „Die begonnene Gefahr läuft für den Versicherer während der bedungenen Zeit oder der versicherten Reise ununterbrochen fort.“
  * § 827 Abs 1 Satz 2: „Der Versicherer trägt insbesondere die Gefahr auch während des Aufenthalts in einem Not- oder Zwischenhafen und im Falle der Versicherung für die Hinreise und Rückreise während des Aufenthalts des Schiffes in dem Bestimmungshafen der Hinreise.“
  * § 827 Abs 2: „Müssen die Güter einstweilen gelöscht werden oder wird das Schiff zur Ausbesserung an das Land gebracht, so trägt der Versicherer die Gefahr auch für die Zeit, während welcher sich die Güter oder das Schiff am Lande befinden.“
* **§ 828 UGB:**
  * § 828 Abs 1: „Wird nach dem Beginne der Gefahr die versicherte Reise freiwillig oder gezwungen aufgegeben, so tritt in Ansehung der Beendigung der Gefahr der Hafen, in welchem die Reise beendigt wird, an die Stelle des Bestimmungshafens.“
  * § 828 Abs 2 Satz 1: „Werden die Güter, nachdem die Reise des Schiffes aufgegeben ist, in anderer Art als mit dem zur Beförderung bestimmten Schiffe nach dem Bestimmungshafen weiterbefördert, so läuft in betreff der Güter die begonnene Gefahr fort, auch wenn die Weiterbeförderung ganz oder zu einem Teile zu Lande geschieht.“
  * § 828 Abs 2 Satz 2: „Der Versicherer trägt in solchen Fällen zugleich die Kosten der früheren Löschung, die Kosten der einstweiligen Lagerung und die Mehrkosten der Weiterbeförderung, auch wenn diese zu Lande erfolgt.“
* **§ 829 UGB:**
  * § 829: „Die Vorschriften der §§ 827, 828 gelten nur unbeschadet der Vorschriften der §§ 814, 816.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): Justiz-Rechtssätze je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen 815 bis 849; Treffer nur zu ‚HGB §821‘ (zwei Rechtssätze aus 7Ob16/91). Wortsuchen in Rechtssätzen und Entscheidungstexten von Justiz, VwGH und VfGH: ‚Seeversicherung‘ (Justiz 0 Rechtssätze, 2 Entscheidungstexte: 6Ob590/88 und 1Ob517/52), ‚Transportversicherung Seegefahr‘ (1 Entscheidungstext, 7Ob116/17k), ‚Dispache‘ (1 Entscheidungstext, 7Ob42/88), ‚Kriegsklausel‘ (3 Justiz-Rechtssätze, 2 Entscheidungstexte); ‚große Haverei‘, ‚besondere Haverei‘, ‚Haverei UND Versicherer‘, ‚Franchise UND Seeversicherung‘, ‚Abandon UND Versicherung‘, ‚Kriegsmolest‘, ‚frei von Kriegsmolest‘ und ‚nur für Seegefahr‘: keine Treffer. VwGH und VfGH zu keinem dieser Suchworte.

Zu den Paragraphen dieses Moduls ergab sich nichts Einschlägiges; 7Ob116/17k (20. April 2018) betrifft die Haftung des Verfrachters und kein Versicherungsrecht.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 824 Abs 1 nennt ‚vom Lande scheiden‘ und ‚an das Land gelangen‘; wo genau das geschieht, sagt der Satz nicht.
* § 828 Abs 1 spricht vom Aufgeben ‚nach dem Beginne der Gefahr‘; für ein Aufgeben davor sagt der Absatz nichts.

## Befunde

* **Befund:** Beim Schiff beginnt die Gefahr mit dem Ladebeginn (ohne Ladung mit der Abfahrt) und endet, wenn die Ladung gelöscht ist; wer das Löschen ohne guten Grund verzögert oder schon neu lädt, verliert den Schutz früher (`schiff_823`).
* **Befund:** Bei Gütern beginnt sie, wenn die Güter das Land verlassen, und endet, wenn sie im Endhafen der versicherten Reise wieder an Land sind; Zwischenlager ändern daran nichts. Wer aber die Reise ändert, vom Weg abweicht oder die Güter auf ein anderes Schiff bringt, kann den Schutz verlieren, §§ 814, 816 (`gueter_824`, `hin_und_rueck_827`, `vorbehalt_829`).
* **Befund:** Fracht und Überfahrtsgeld folgen Schiff oder Gütern, geliehene oder verauslagte Gelder dem Gegenstand, für den sie verwendet wurden (`fracht_825`, `gelder_826`).

## Nicht modelliert

* Ob eine Verzögerung ungebührlich ist und wann ohne sie fertig gelöscht gewesen wäre (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 823 bis 829 UGB (Seeversicherung: Beginn und Ende der Gefahr) | `schiff_823`, `gueter_824`, `fracht_825`, `gelder_826`, `hin_und_rueck_827`, `aufgegeben_828`

namespace AustrianLawLean.UGB.SeeversicherungDauer

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Zeitpunkt; nur die Reihenfolge zählt. -/
abbrev Zeit := Nat

/-- Welche Güterversicherung (§ 824 Abs 1). -/
inductive Gueterart where
  | gueter
  | imaginaererGewinn
  | provision
  deriving DecidableEq, Repr

/-- Was versichert ist (außer den Geldern des § 826). `ladungEinzunehmen`: es ist Ladung oder Ballast einzunehmen. -/
inductive Grund where
  | schiff (ladungEinzunehmen : Bool)
  | gueterArt (a : Gueterart)
  /-- Fracht in Ansehung der Unfälle des Schiffes (§ 825 Abs 1). -/
  | frachtSchiff (ladungEinzunehmen : Bool)
  /-- Fracht in Ansehung der Unfälle der Güter (§ 825 Abs 1). -/
  | frachtGueter
  | ueberfahrtsgelder (ladungEinzunehmen : Bool)
  deriving DecidableEq, Repr

/-- Gegenstand der Versicherung. -/
inductive Gegenstand where
  | grund (g : Grund)
  /-- § 826: Bodmerei- und Havereigelder, für den Gegenstand, der verbodmet oder auf den sie verwendet sind. `selbstVerausgabt`: der Versicherte hat die Havereigelder selbst verausgabt. -/
  | gelder (selbstVerausgabt : Bool) (bezogenAuf : Grund)
  deriving DecidableEq, Repr

/-- Die in § 821 Z 5 genannten Personen neben dem Versicherten. -/
inductive Person where
  | versicherter
  | ablader
  | empfaenger
  | kargadeur
  | andere
  deriving DecidableEq, Repr

/-- Eine Verzögerung der Löschung. -/
structure Verzug where
  wer : Person
  ungebuehrlich : Wertung
  /-- Wann die Löschung ohne den Verzug beendigt gewesen wäre (‚none‘: nicht festgestellt). -/
  ohneVerzugBeendet : Option Zeit
  deriving DecidableEq, Repr

/-- Die Ereignisse der Reise. Ein fehlender Zeitpunkt: noch nicht eingetreten. -/
structure Reise where
  /-- Endhafen der versicherten Reise; bei Hin- und Rückreise der Hafen, in dem die Rückreise endet, nicht der Bestimmungshafen der Hinreise (§ 827 Abs 1 Satz 2). -/
  endhafen : Nat
  /-- § 828 Abs 1: aufgegebene Reise, mit dem Hafen, in dem sie beendigt wird, und dem Zeitpunkt. -/
  aufgegeben : Option (Nat × Zeit)
  /-- § 828 Abs 2: die Güter werden anders nach dem Bestimmungshafen weiterbefördert. -/
  weiterbefoerdertZumZiel : Bool
  ladungEinnahmeBeginn : Option Zeit
  abfahrt : Option Zeit
  gueterVomLand : Option Zeit
  /-- Ende der Löschung der Ladung oder des Ballastes je Hafen. -/
  loeschungEnde : List (Nat × Zeit)
  /-- Güter wieder an Land, je Hafen (Zwischenhäfen zählen nicht). -/
  anLand : List (Nat × Zeit)
  /-- Beginn der Einnahme für eine neue, nicht mitversicherte Reise (§ 823 Abs 3). -/
  neueEinnahmeBeginn : Option Zeit
  verzugSchiff : Option Verzug
  verzugGueter : Option Verzug
  geldVorgeschossen : Option Zeit
  geldVerwendet : Option Zeit
  deriving DecidableEq, Repr

/-- Das Ende der Gefahr. -/
inductive Ende where
  | nochNicht
  | am (t : Zeit)
  /-- Frühestens `frueh`, spätestens `spaet` (‚none‘: nach oben offen). -/
  | zwischen (frueh : Zeit) (spaet : Option Zeit)
  | unbestimmt
  deriving DecidableEq, Repr

/-- Das Ende einer Ladung oder eines Ballastes nach dem Verzug (§§ 823 Abs 2, 824 Abs 2): `tatsaechlich` ist das Ende, wie es eintrat. Nur ungebührlicher Verzug einer genannten Person (`zaehlt`) zieht das Ende vor auf den Zeitpunkt ohne Verzug.

@key 10001702/p823/abs2
@key 10001702/p824/abs2 -/
def mitVerzug (tatsaechlich : Option Zeit) (v : Option Verzug) (zaehlt : Person → Bool) : Ende :=
  let echt := match tatsaechlich with | some t => Ende.am t | none => Ende.nochNicht
  match v with
  | none => echt
  | some v =>
    if !zaehlt v.wer then echt
    else match v.ungebuehrlich, v.ohneVerzugBeendet with
      | .nein, _ => echt
      | .ja, some h => .am (match tatsaechlich with | some t => min h t | none => h)
      | .ja, none => .unbestimmt
      | .offen, some h =>
        if tatsaechlich = some h then echt
        else .zwischen (match tatsaechlich with | some t => min h t | none => h) (tatsaechlich.map (max h))
      | .offen, none => .unbestimmt

/-- § 823 Abs 3: Wird vor Ende der Löschung für eine neue Reise geladen, endet die Gefahr mit dem Beginn dieser Einnahme.

@key 10001702/p823/abs3 -/
def mitNeuerLadung (ende : Ende) (tatsaechlich neu : Option Zeit) : Ende :=
  match neu with
  | none => ende
  | some n =>
    if tatsaechlich.any (fun t => decide (t ≤ n)) then ende
    else match ende with
      | .nochNicht => .am n
      | .am e => .am (min e n)
      | .zwischen f s => .zwischen (min f n) (some (match s with | some s => min s n | none => n))
      | .unbestimmt => .zwischen 0 (some n)

/-- § 828 Abs 1: Der Hafen, an dem die Löschung zählt: bei aufgegebener Reise der Hafen, in dem sie beendigt wird, außer die Güter werden weiter zum Bestimmungshafen gebracht (Abs 2). ‚none‘: die Reise wurde vor dem Gefahrbeginn aufgegeben, was § 828 nicht regelt.

@key 10001702/p828/abs1
@key 10001702/p828/abs2/satz1 -/
def massgebenderHafen (r : Reise) (beginn : Option Zeit) (gueter : Bool) : Option Nat :=
  match r.aufgegeben with
  | none => some r.endhafen
  | some (h, t) =>
    if gueter && r.weiterbefoerdertZumZiel then some r.endhafen
    else match beginn with
      | some b => if b < t then some h else none
      | none => none

/-- § 823 Abs 1, § 824 Abs 1, § 825 Abs 1, 2: Der Beginn.

@key 10001702/p823/abs1/satz1
@key 10001702/p825/abs1
@key 10001702/p825/abs2 -/
def beginnGrund (r : Reise) : Grund → Option Zeit
  | .schiff l | .frachtSchiff l | .ueberfahrtsgelder l => if l then r.ladungEinnahmeBeginn else r.abfahrt
  | .gueterArt _ | .frachtGueter => r.gueterVomLand

/-- Das Ende beim Schiff (§ 823). Nur die Löschung im maßgebenden Hafen zählt: Aufenthalte und Löschungen in Not- und Zwischenhäfen und im Bestimmungshafen der Hinreise beenden die Gefahr nicht (§ 827 Abs 1 Satz 2).

@key 10001702/p827/abs1/satz2 -/
def endeSchiff (r : Reise) (beginn : Option Zeit) : Ende :=
  match massgebenderHafen r beginn false with
  | none => .unbestimmt
  | some h =>
    let t := r.loeschungEnde.lookup h
    mitNeuerLadung (mitVerzug t r.verzugSchiff (· == .versicherter)) t r.neueEinnahmeBeginn

/-- Das Ende bei Gütern (§ 824 Abs 1, 2): wieder an Land im maßgebenden Hafen; der Verzug der Personen des § 821 Z 5 zählt nur bei Gütern und imaginärem Gewinn. Ein einstweiliges Löschen oder Liegen an Land außerhalb dieses Hafens beendet die Gefahr nicht (§ 827 Abs 2).

@key 10001702/p827/abs2 -/
def endeGueter (r : Reise) (beginn : Option Zeit) (a : Gueterart) : Ende :=
  match massgebenderHafen r beginn true with
  | none => .unbestimmt
  | some h =>
    mitVerzug (r.anLand.lookup h) r.verzugGueter fun p =>
      p == .versicherter || (a != .provision && (p == .ablader || p == .empfaenger || p == .kargadeur))

/-- Das Ende je Grundgegenstand (§ 825 Abs 1, 2: Fracht und Überfahrtsgelder wie Schiff oder Güter). -/
def endeGrund (r : Reise) (g : Grund) : Ende :=
  let b := beginnGrund r g
  match g with
  | .schiff _ | .frachtSchiff _ | .ueberfahrtsgelder _ => endeSchiff r b
  | .gueterArt a => endeGueter r b a
  | .frachtGueter => endeGueter r b .gueter

/-- Der Beginn der Gefahr (§§ 823 bis 826): bei Geldern mit dem Vorschuss, bei selbst verausgabten Havereigeldern mit der Verwendung.

@key 10001702/p823/abs1/satz1
@key 10001702/p824/abs1
@key 10001702/p826/t1 -/
def beginn (r : Reise) : Gegenstand → Option Zeit
  | .grund g => beginnGrund r g
  | .gelder selbst _ => if selbst then r.geldVerwendet else r.geldVorgeschossen

/-- Das Ende der Gefahr (§§ 823 bis 826, 828 Abs 1).

@key 10001702/p823/abs1/satz2
@key 10001702/p824/abs1
@key 10001702/p826/t1 -/
def ende (r : Reise) : Gegenstand → Ende
  | .grund g => endeGrund r g
  | .gelder _ g => endeGrund r g

/-- Läuft die Gefahr zur Zeit `t`? Vor dem Beginn nein, am Beginn ja; der Augenblick des Endes ist offen. -/
def laeuft (b : Option Zeit) (e : Ende) (t : Zeit) : Wertung :=
  match b with
  | none => .nein
  | some b =>
    if t < b then .nein
    else match e with
      | .nochNicht => .ja
      | .am e => if t < e then .ja else if e < t then .nein else .offen
      | .zwischen f s =>
        if t < f then .ja
        else match s with
          | some s => if s < t then .nein else .offen
          | none => .offen
      | .unbestimmt => .offen

/-- § 816 Satz 1: Gilt die Beschränkung auf das bestimmte Schiff für diese Versicherung? Der Satz nennt die Versicherung von Gütern; bei imaginärem Gewinn und Provision ist es offen (Lesart im Kopf).

@key 10001702/p816/t1/satz1 -/
def gilt816 : Gegenstand → Wertung
  | .grund (.gueterArt .gueter) => .ja
  | .grund (.gueterArt .imaginaererGewinn) | .grund (.gueterArt .provision) => .offen
  | _ => .nein

/-- § 827 Abs 1 Satz 1 mit § 829: Die begonnene Gefahr läuft ununterbrochen fort, vom Beginn bis zum Ende, vorbehaltlich der §§ 814, 816. `befreit814`: Ergebnis von `SeeversicherungPraemieGefahr.befreitNach814`; `andersBefoerdert` und `ausnahme816`: § 816, nur soweit `gilt816`.

@key 10001702/p827/abs1/satz1
@key 10001702/p829/t1 -/
def traegtGefahr (r : Reise) (g : Gegenstand) (t : Zeit) (befreit814 andersBefoerdert ausnahme816 : Wertung) : Wertung :=
  Wertung.und (laeuft (beginn r g) (ende r g) t)
    (Wertung.und befreit814.nicht (Wertung.und (gilt816 g) (Wertung.und andersBefoerdert ausnahme816.nicht)).nicht)

/-- § 824 Abs 3: Bei Einladung und Ausladung trägt der Versicherer die Gefahr der ortsgebräuchlichen Benutzung von Leichterfahrzeugen.

@key 10001702/p824/abs3 -/
def leichter824 (beiEinOderAusladung : Bool) (ortsgebraeuchlich : Wertung) : Wertung :=
  if beiEinOderAusladung && decide (ortsgebraeuchlich = .ja) then .ja else .offen

/-- § 825 Abs 3: Der Versicherer von Fracht und Überfahrtsgeldern haftet für einen Unfall des Schiffes nur, soweit Verträge abgeschlossen sind, und bei eigenen Gütern des Reeders, soweit sie vom Land geschieden sind. Andere Unfälle begrenzt der Absatz nicht.

@key 10001702/p825/abs3 -/
def haftungFrachtCent (schiffBetroffen : Bool) (schadenCent vertraegeCent eigeneGueterVomLandCent : Nat) : Nat :=
  if schiffBetroffen then min schadenCent (vertraegeCent + eigeneGueterVomLandCent) else schadenCent

/-- § 828 Abs 2 Satz 2: Bei Weiterbeförderung der Güter nach aufgegebener Reise trägt der Versicherer zugleich die Kosten der früheren Löschung, der einstweiligen Lagerung und die Mehrkosten der Weiterbeförderung (auch zu Lande). ‚none‘: keine solche Lage.

@key 10001702/p828/abs2/satz2 -/
def weiterbefoerderungsKostenCent (r : Reise) (gueterversicherung : Bool) (loeschungCent lagerungCent mehrkostenCent : Nat) : Option Nat :=
  if gueterversicherung && r.aufgegeben.isSome && r.weiterbefoerdertZumZiel then some (loeschungCent + lagerungCent + mehrkostenCent) else none

/-! ## Sätze -/

/-- Muster: Ladung ab 10, Abfahrt 20, Güter vom Land 12, Löschung in Hafen 1 bei 50, Güter an Land 48. -/
def musterReise : Reise :=
  ⟨1, none, false, some 10, some 20, some 12, [(1, 50)], [(1, 48)], none, none, none, some 5, some 8⟩

/-- **Befund (§ 823):** Beginn und Ende beim Schiff, Verzug und neue Ladung ziehen das Ende vor. -/
theorem schiff_823 :
    beginn musterReise (.grund (.schiff true)) = some 10 ∧ beginn musterReise (.grund (.schiff false)) = some 20 ∧
      ende musterReise (.grund (.schiff true)) = .am 50 ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .ja, some 40⟩ } (.grund (.schiff true)) = .am 40 ∧
      ende { musterReise with verzugSchiff := some ⟨.ablader, .ja, some 40⟩ } (.grund (.schiff true)) = .am 50 ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .nein, some 40⟩ } (.grund (.schiff true)) = .am 50 ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .offen, some 40⟩ } (.grund (.schiff true)) = .zwischen 40 (some 50) ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .ja, none⟩ } (.grund (.schiff true)) = .unbestimmt ∧
      ende { musterReise with neueEinnahmeBeginn := some 45 } (.grund (.schiff true)) = .am 45 ∧
      ende { musterReise with neueEinnahmeBeginn := some 55 } (.grund (.schiff true)) = .am 50 ∧
      ende { musterReise with neueEinnahmeBeginn := some 45, verzugSchiff := some ⟨.versicherter, .ja, some 40⟩ } (.grund (.schiff true)) = .am 40 ∧
      ende { musterReise with loeschungEnde := [] } (.grund (.schiff true)) = .nochNicht := by decide

/-- **Befund (§ 824):** Güter vom Land bis an Land; Verzug durch Ablader zählt bei Gütern, nicht bei Provision. -/
theorem gueter_824 :
    beginn musterReise (.grund (.gueterArt .gueter)) = some 12 ∧ ende musterReise (.grund (.gueterArt .gueter)) = .am 48 ∧
      ende { musterReise with verzugGueter := some ⟨.ablader, .ja, some 40⟩ } (.grund (.gueterArt .gueter)) = .am 40 ∧
      ende { musterReise with verzugGueter := some ⟨.empfaenger, .ja, some 40⟩ } (.grund (.gueterArt .imaginaererGewinn)) = .am 40 ∧
      ende { musterReise with verzugGueter := some ⟨.kargadeur, .ja, some 40⟩ } (.grund (.gueterArt .provision)) = .am 48 ∧
      ende { musterReise with verzugGueter := some ⟨.versicherter, .ja, some 40⟩ } (.grund (.gueterArt .provision)) = .am 40 ∧
      ende { musterReise with verzugGueter := some ⟨.andere, .ja, some 40⟩ } (.grund (.gueterArt .gueter)) = .am 48 ∧
      leichter824 true .ja = .ja ∧ leichter824 false .ja = .offen ∧ leichter824 true .nein = .offen := by decide

/-- **Befund (§ 825):** Fracht und Überfahrtsgeld folgen Schiff bzw. Gütern; Haftung beim Schiffsunfall nur für abgeschlossene Verträge und verschiffte eigene Güter. -/
theorem fracht_825 :
    beginn musterReise (.grund (.frachtSchiff true)) = some 10 ∧ ende musterReise (.grund (.frachtSchiff true)) = .am 50 ∧
      beginn musterReise (.grund .frachtGueter) = some 12 ∧ ende musterReise (.grund .frachtGueter) = .am 48 ∧
      beginn musterReise (.grund (.ueberfahrtsgelder false)) = some 20 ∧ ende musterReise (.grund (.ueberfahrtsgelder false)) = .am 50 ∧
      haftungFrachtCent true 1000 600 300 = 900 ∧ haftungFrachtCent true 500 600 300 = 500 ∧
      haftungFrachtCent false 1000 600 300 = 1000 := by decide

/-- **Befund (§ 826):** Gelder ab Vorschuss bzw. Verwendung bis zum Ende des Gegenstands. -/
theorem gelder_826 :
    beginn musterReise (.gelder false (.schiff true)) = some 5 ∧ beginn musterReise (.gelder true (.schiff true)) = some 8 ∧
      ende musterReise (.gelder false (.schiff true)) = .am 50 ∧ ende musterReise (.gelder true (.gueterArt .gueter)) = .am 48 := by decide

/-- **Befund (§§ 823, 824):** Grenzen: am Beginn ja, davor nein, danach nein, am Ende offen. -/
theorem grenzen_823 :
    laeuft (some 10) (.am 50) 9 = .nein ∧ laeuft (some 10) (.am 50) 10 = .ja ∧ laeuft (some 10) (.am 50) 49 = .ja ∧
      laeuft (some 10) (.am 50) 50 = .offen ∧ laeuft (some 10) (.am 50) 51 = .nein ∧ laeuft none .nochNicht 50 = .nein ∧
      laeuft (some 10) (.zwischen 40 (some 50)) 39 = .ja ∧ laeuft (some 10) (.zwischen 40 (some 50)) 45 = .offen ∧
      laeuft (some 10) (.zwischen 40 (some 50)) 51 = .nein ∧ laeuft (some 10) .unbestimmt 11 = .offen ∧
      laeuft (some 10) .nochNicht 1000 = .ja ∧ laeuft (some 10) (.zwischen 40 (some 50)) 40 = .offen ∧
      laeuft (some 10) (.zwischen 40 (some 50)) 50 = .offen ∧ laeuft (some 10) (.zwischen 40 none) 45 = .offen := by decide

/-- **Befund (§§ 823 Abs 2, 3):** Verzug und neue Ladung bei noch offenem oder nicht festgestelltem Zeitpunkt: die Spanne. -/
theorem spanne_823 :
    ende { musterReise with loeschungEnde := [], verzugSchiff := some ⟨.versicherter, .offen, some 40⟩ } (.grund (.schiff true)) = .zwischen 40 none ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .offen, some 50⟩ } (.grund (.schiff true)) = .am 50 ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .offen, none⟩ } (.grund (.schiff true)) = .unbestimmt ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .offen, some 40⟩, neueEinnahmeBeginn := some 45 } (.grund (.schiff true)) = .zwischen 40 (some 45) ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .ja, none⟩, neueEinnahmeBeginn := some 45 } (.grund (.schiff true)) = .zwischen 0 (some 45) ∧
      ende { musterReise with verzugSchiff := some ⟨.versicherter, .ja, none⟩, neueEinnahmeBeginn := some 50 } (.grund (.schiff true)) = .unbestimmt ∧
      ende { musterReise with aufgegeben := some (2, 30), weiterbefoerdertZumZiel := true, loeschungEnde := [(2, 35), (1, 60)] } (.grund (.schiff true)) = .am 35 ∧
      ende { musterReise with aufgegeben := some (2, 5) } (.grund (.gueterArt .gueter)) = .unbestimmt ∧
      ende { musterReise with verzugGueter := some ⟨.ablader, .ja, some 40⟩ } (.grund .frachtGueter) = .am 40 := by decide

/-- Muster: Hin- und Rückreise, Endhafen 0 (Heimathafen), Bestimmungshafen der Hinreise 1. -/
def musterHinUndZurueck : Reise :=
  { musterReise with endhafen := 0, loeschungEnde := [(1, 30), (0, 80)], anLand := [(1, 28), (0, 78)] }

/-- **Befund (§ 827):** Der Aufenthalt im Zielhafen der Hinreise und ein Zwischenlager beenden die Gefahr nicht; erst der Endhafen der versicherten Reise zählt. -/
theorem hin_und_rueck_827 :
    ende musterHinUndZurueck (.grund (.schiff true)) = .am 80 ∧ ende musterHinUndZurueck (.grund (.gueterArt .gueter)) = .am 78 ∧
      traegtGefahr musterHinUndZurueck (.grund (.schiff true)) 40 .nein .nein .nein = .ja ∧
      traegtGefahr musterHinUndZurueck (.grund (.gueterArt .gueter)) 90 .nein .nein .nein = .nein ∧
      ende { musterReise with anLand := [(3, 30), (1, 48)] } (.grund (.gueterArt .gueter)) = .am 48 ∧
      ende { musterReise with anLand := [(3, 30)] } (.grund (.gueterArt .gueter)) = .nochNicht := by decide

/-- **Befund (§ 829):** Die §§ 814, 816 gehen vor; § 816 trifft nur die Güterversicherung, bei imaginärem Gewinn und Provision ist das offen. -/
theorem vorbehalt_829 :
    traegtGefahr musterReise (.grund (.gueterArt .gueter)) 30 .nein .nein .nein = .ja ∧
      traegtGefahr musterReise (.grund (.gueterArt .gueter)) 30 .ja .nein .nein = .nein ∧
      traegtGefahr musterReise (.grund (.gueterArt .gueter)) 30 .nein .ja .nein = .nein ∧
      traegtGefahr musterReise (.grund (.gueterArt .gueter)) 30 .nein .ja .ja = .ja ∧
      traegtGefahr musterReise (.grund (.schiff true)) 30 .nein .ja .nein = .ja ∧
      traegtGefahr musterReise (.grund .frachtGueter) 30 .nein .ja .nein = .ja ∧
      traegtGefahr musterReise (.gelder false (.gueterArt .gueter)) 30 .nein .ja .nein = .ja ∧
      traegtGefahr musterReise (.grund (.gueterArt .imaginaererGewinn)) 30 .nein .ja .nein = .offen ∧
      traegtGefahr musterReise (.grund (.gueterArt .provision)) 30 .nein .ja .nein = .offen ∧
      traegtGefahr musterReise (.grund (.gueterArt .imaginaererGewinn)) 30 .nein .ja .ja = .ja ∧
      traegtGefahr musterReise (.grund (.gueterArt .gueter)) 30
        (SeeversicherungPraemieGefahr.befreitNach814 .abweichung .ja true SeeversicherungPraemieGefahr.musterAusnahmen)
        .nein .nein = .nein ∧
      traegtGefahr musterReise (.grund (.gueterArt .gueter)) 30 .nein .ja
        (SeeversicherungUnfall.ausnahme816 SeeversicherungUnfall.musterUmladung) = .ja := by decide

/-- **Befund (§ 828):** Aufgegebene Reise: der Endhafen zählt, außer die Güter gehen weiter zum Ziel. -/
theorem aufgegeben_828 :
    ende { musterReise with aufgegeben := some (2, 30), loeschungEnde := [(2, 35)] } (.grund (.schiff true)) = .am 35 ∧
      ende { musterReise with aufgegeben := some (2, 30), anLand := [(2, 35), (1, 60)] } (.grund (.gueterArt .gueter)) = .am 35 ∧
      ende { musterReise with aufgegeben := some (2, 30), anLand := [(2, 35), (1, 60)], weiterbefoerdertZumZiel := true } (.grund (.gueterArt .gueter)) = .am 60 ∧
      ende { musterReise with aufgegeben := some (2, 5), loeschungEnde := [(2, 35)] } (.grund (.schiff true)) = .unbestimmt ∧
      weiterbefoerderungsKostenCent { musterReise with aufgegeben := some (2, 30), weiterbefoerdertZumZiel := true } true 100 200 300 = some 600 ∧
      weiterbefoerderungsKostenCent { musterReise with aufgegeben := some (2, 30), weiterbefoerdertZumZiel := true } false 100 200 300 = none ∧
      weiterbefoerderungsKostenCent musterReise true 100 200 300 = none ∧
      ende { musterReise with aufgegeben := some (2, 10), loeschungEnde := [(2, 35)] } (.grund (.schiff true)) = .unbestimmt := by decide

end AustrianLawLean.UGB.SeeversicherungDauer
