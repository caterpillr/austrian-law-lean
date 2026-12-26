import AustrianLawLean.StVO.Bodenmarkierungen
import AustrianLawLean.StVO.Verkehrseinrichtungen

/-!
# Was Verkehrszeichen und Zusatztafeln verbieten und erlauben (§§ 50, 52, 53, 54 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 50 (`NOR40081328`) in Kraft ab
27. September 2006, § 52 (`NOR40261453`) in Kraft ab 1. Juli 2024, § 53 (`NOR40261454`) in Kraft ab 1. Juli 2024, § 54 (`NOR40276987`) in Kraft ab 1. Mai 2026.

* **Fahrverbot:** Ein Fahrrad darf man trotzdem schieben, auch an der Tafel „Fahrverbot für Fahrräder“. Ein Moped darf man bei Mopedverbot nur mit abgestelltem Motor schieben.
* **Gewicht auf der Tafel:** Beim Lkw-Verbot zählt, wie schwer der Lkw laut Zulassung höchstens sein darf. Bei der Tafel „über … t Gesamtgewicht“ zählt, wie schwer er gerade ist.
* **Überholverbot:** Es verbietet nur das Überholen mehrspuriger Kraftfahrzeuge. Radfahrende und Motorräder darf man nach dieser Tafel überholen.
* **Halten verboten mit Zusatztafel:** Je nach Tafel dürfen Zustelldienste, Ladetätigkeit, Menschen mit Parkausweis oder ladende Elektroautos stehen. Ist das Auto fertig geladen, muss es weg.
* **„Einfahrt verboten“, Einbiege- und Umkehrverbote** verbieten genau diese Bewegung. Beim „Umkehrgebot“ darf man nur umkehren.
* **„Halt Zoll“** und ähnliche Tafeln, etwa vor der Mautstelle, verlangen anzuhalten.
* **„Halt“ und „Vorrang geben“** verlangen beide, den Vorrang zu geben. Bei „Halt“ muss man außerdem immer stehen bleiben.
* **Busspur:** Erlaubt sind Linienbusse, Taxis und Krankentransporte, auf Arbeitsfahrten auch Straßendienst und Müllabfuhr. Andere nur, wenn es die Tafel sagt.
* **Radweg:** Bei der runden Tafel gilt die Benützungspflicht, bei der eckigen nicht.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §50“, „§52“, „§53“ und „§54“ und nach § 52 Abs 1, § 53 Abs 1, § 54 Abs 1 und 5; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **OGH RS0074333** (`ECLI:AT:OGH0002:1980:RS0074333`): Auch bei „Halt“ und „Vorrang geben“ haben »sowohl die von rechts als auch von links kommenden Fahrzeuge« Vorrang. **RS0112507** (`ECLI:AT:OGH0002:1999:RS0112507`): Den Vorrang muss man »erst nach Passieren dieses Vorschriftszeichens« beachten.
* **OGH RS0073375** (`ECLI:AT:OGH0002:1974:RS0073375`): Wer fährt, wo man »überhaupt nicht« fahren darf, kann sich nicht auf seinen Vorrang berufen.
* **OGH 2 Ob 57/68** (Dokumentnummer `JJR_19680325_OGH0002_0020OB00057_6800000_001`): Wer bei „Wartepflicht bei Gegenverkehr“ berechtigt eingefahren ist, weil kein Gegenverkehr zu sehen war, darf ausfahren; »dann hat der Gegenverkehr dessen Ausfahrt anzuwarten«.
* **VwGH Ra 2022/02/0112** (`ECLI:AT:VWGH:2023:RA2022020112.L01`): Die Ausnahme für Elektroautos gilt nur während des Ladens; »nach Beendigung des Ladevorgangs« ist sie vorbei.
* **VwGH Ra 2025/02/0028** (`ECLI:AT:VWGH:2025:RA2025020028.L02`): Lässt eine Zusatztafel eine »"mehrfache Deutung"« zu, trifft den Lenker kein Verschulden.
* **VwGH 2001/02/0273** (Dokumentnummer `JWR_2001020273_20021106X01`): Die Tafel „Feuerwehrzufahrt“ erläutert das Halteverbot nur. Fehlt sie, »hindert« das die Gültigkeit des Verbots nicht.
* **OGH 8 Ob 71/87** (Dokumentnummer `JJR_19871105_OGH0002_0080OB00071_8700000_001`): Wer verbotenerweise auf der Busspur fährt, haftet für »alle Gefahren«, die das mit sich bringt. Quert der andere zulässig die Busspur und verletzt dabei den Vorrang, teilte der OGH das Verschulden gleich auf (2 Ob 46/94, Dokumentnummer
  `JJR_19940630_OGH0002_0020OB00046_9400000_001`).
* **VwGH Ra 2019/02/0118** (`ECLI:AT:VWGH:2020:RA2019020118.L01`): Die Tafel „Parken“ erlaubt das Parken »auf jener Straßenseite und auf jenem Straßenstück, wo es angebracht ist«.

## Befunde

* **Zwei Gewichte** (`gewichtsangaben_beispiele`): Ein leerer Lkw, der höchstens 12 t schwer sein darf und gerade 6 t wiegt, darf an der Tafel „Lkw über 7,5 t“ nicht vorbei, an der Tafel „über 7,5 t Gesamtgewicht“ schon.
* **Sattelzug** (`lkw_verbote_beispiele`): Vom Verbot für Lkw mit Anhänger ist er ausgenommen, vom allgemeinen Lkw-Verbot nicht.
* **Moped beim allgemeinen Fahrverbot** (`schieben_beispiele`): Das Gesetz erlaubt dort nur das Schieben eines Fahrrades. Ob man ein Moped schieben darf, bleibt `offen`.
* **Voll geladenes Elektroauto** (`halteverbot_zusatztafeln`): Die Ausnahme endet mit dem Ladevorgang, nicht mit dem Wegfahren.
* **Wechselseitiges Parkverbot am Monatsersten** (`parkverbot_zeiten_beispiele`): Nach einem 31. folgen zwei ungerade Tage aufeinander. Das Verbot an ungeraden Tagen dauert dann 48 Stunden.

## Auslegung

* **„Gesamtgewicht“ ohne „höchstes zulässiges“** (§ 52 lit a Z 7b und 9c) ist das tatsächliche Gewicht samt Ladung. Die StVO unterscheidet die beiden Ausdrücke; bei Z 6d, 7a und 7f steht das höchste zulässige.
* **Lkw mit Anhänger an der Tafel „über … t Gesamtgewicht“:** Das Modell prüft Lkw und Anhänger einzeln. Überschreiten sie die Grenze nur zusammen, bleibt es `offen`.
* **Sattelkraftfahrzeug als Lastkraftfahrzeug:** Das Modell zählt es dazu, wie in `Lkwfahrverbot`. Dafür spricht, dass Z 7b es eigens ausnimmt. Z 7b nimmt auch die Zugmaschine mit Anhänger aus; ob
  sie bei den anderen Zeichen als Lastkraftfahrzeug gilt, bleibt `offen`.
* **Gewicht und Länge auf derselben Tafel:** Das Verbot gilt dann nur, wenn beide überschritten sind, weil jede Angabe das Verbot nur einschränkt.
* **Schieben eines Kraftfahrzeugs** bei den übrigen Fahrverboten ist nicht geregelt; das Ergebnis ist `offen`.

## Zeitlicher Bereich

* **Seit 1. Juli 2024:** Fußgängerunterführungen kennzeichnet ein Hinweiszeichen (§ 53 Abs 1 Z 2d); das frühere Gebotszeichen (§ 52 lit b Z 18) ist aufgehoben. **Seit 1. Mai 2026:** Zusatztafel für die automatische Zufahrtskontrolle (§ 54 Abs 5 lit o).
* Ältere Fassungen rechnet das Modell nicht. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Reine Beschreibungen, was ein Zeichen zeigt oder wie es aussieht (Katalog nach `AGENTS.md`): die meisten Gefahrenzeichen des § 50, Wegweiser, Umleitungen, Autobahntafeln, Tankstelle, Telefon und Ähnliches in § 53.
* @nicht-modelliert p50/s1: Beschreibung des Zeichens „Fahrbahnverengung“.
* @nicht-modelliert p53/abs2: Schreibweise ausländischer Ortsnamen.
* @nicht-modelliert p54/abs3: Form der Zusatztafeln.
* Zeichen, deren Folgen an anderer Stelle stehen: Kurzparkzone (`Kurzparkzone`), Hupverbot (`Verkehrsverordnung`), Vorrangstraße (`Vorrang`), Ende von Tempolimit und Überholverbot (`Verkehrseinrichtungen`), Tunnel (`BesondereAnlagen`), Einbahnstraße (`Fahrordnung`), Ortstafel (`Geschwindigkeit`),
  Fußgängerzone, Wohnstraße, Begegnungszone, Fahrradstraße und Schulstraße (§§ 67, 76a bis 76d).
* Gehweg und Reitweg (§ 52 lit b Z 17 und 17b): Das Zeichen zeigt nur den Weg an. Wer ihn benützen muss, regeln § 76 Abs 1 (Fußgänger) und § 79 Abs 2 (Reiter).
* Abschleppzone (§ 54 Abs 5 lit j): Ob ein Fahrzeug dort entfernt werden darf, regelt § 89a Abs 2 lit b; siehe `Abschleppen`.
* „Spital“ (§ 53 Abs 1 Z 2): Dort ist jeder Lärm zu vermeiden. Eine weitere Voraussetzung nennt das Gesetz nicht; was vermeidbar ist, bleibt eine Wertung. Hupen vor Krankenhäusern: `Fahrmanoever.zuLangGehupt`.
* Automatische Zufahrtskontrolle (§ 54 Abs 5 lit o): Die Tafel zeigt nur an, dass überwacht wird; gerechnet ist, ab wann es sie gibt. Was sie überwachen darf: `Kameraueberwachung`.
* Ob hinter dem Zeichen eine Verordnung steht (`Verkehrsverordnung.regelungGilt`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50, 52, 53, 54 StVO | `schieben_beispiele`, `wegzeichen_beispiele`, `gewichtsangaben_beispiele`, `lkw_verbote_beispiele`, `halteverbot_zusatztafeln`, `parkverbot_zeiten_beispiele`, `busspur_beispiele`

namespace AustrianLawLean.StVO.Verkehrszeichen

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Fahrverbote (§ 52 lit a Z 1 und 6a bis 9d) -/

/-- Art des Fahrzeugs. -/
inductive Fahrzeugart where
  /-- Personenkraftwagen und andere mehrspurige Kraftfahrzeuge ohne eigenes Zeichen. -/
  | pkw
  /-- Einspuriges Kraftfahrzeug, das kein Moped ist. -/
  | motorrad
  /-- Motorfahrrad. -/
  | moped
  /-- Fahrrad. Dazu zählen nach § 2 Abs 1 Z 22 auch E-Bikes und Elektro-Roller (E-Scooter) in den Grenzen des Kraftfahrgesetzes, seit 1. Oktober 2026 aber keine E-Mopeds der Klasse L1e-B (siehe `Geltungsbereich.istFahrrad`). -/
  | fahrrad
  | lkw
  | sattelkraftfahrzeug
  | zugmaschine
  | omnibus
  | fuhrwerk
  deriving DecidableEq, Repr

/-- Ist es ein mehrspuriges Kraftfahrzeug? -/
def Fahrzeugart.mehrspurigesKfz : Fahrzeugart → Bool
  | .pkw | .lkw | .sattelkraftfahrzeug | .zugmaschine | .omnibus => true
  | .motorrad | .moped | .fahrrad | .fuhrwerk => false

/-- Ist es ein einspuriges Kraftfahrzeug? -/
def Fahrzeugart.einspurigesKfz : Fahrzeugart → Bool
  | .motorrad | .moped => true
  | _ => false

/-- Ist es ein Lastkraftfahrzeug? Lesart: auch das Sattelkraftfahrzeug, wie in `Lkwfahrverbot`; bei der Zugmaschine ist es wie dort `offen`. -/
def Fahrzeugart.lastkraftfahrzeug : Fahrzeugart → Wertung
  | .lkw | .sattelkraftfahrzeug => ja
  | .zugmaschine => offen
  | .pkw | .motorrad | .moped | .fahrrad | .omnibus | .fuhrwerk => nein

/-- Ein Anhänger. -/
structure Anhaenger where
  /-- Höchstes zulässiges Gesamtgewicht. -/
  hoechstesKg : Nat
  /-- Tatsächliches Gesamtgewicht mit Ladung. -/
  gesamtKg : Nat
  laengeCm : Nat
  /-- Länge des ganzen Zuges. -/
  zugLaengeCm : Nat
  deriving DecidableEq, Repr

/-- Ein Fahrzeug mit seinen Maßen. -/
structure Fahrzeug where
  art : Fahrzeugart
  /-- Höchstes zulässiges Gesamtgewicht. -/
  hoechstesKg : Nat
  /-- Tatsächliches Gesamtgewicht mit Ladung. -/
  gesamtKg : Nat
  /-- Größte Achslast, auch die eines Anhängers. -/
  achslastKg : Nat
  laengeCm : Nat
  breiteCm : Nat
  hoeheCm : Nat
  /-- Es befördert gefährliche Güter und braucht dafür orangefarbene Tafeln. -/
  gefahrguttafel : Bool
  anhaenger : Option Anhaenger
  deriving DecidableEq, Repr

/-- Eine Angabe auf dem Zeichen; `none`, wenn sie fehlt. -/
structure Grenze where
  kg : Option Nat
  cm : Option Nat
  deriving DecidableEq, Repr

/-- Überschreitet ein Wert die Angabe? Ohne Angabe gilt das Verbot immer. -/
def ueber (werte : List Nat) : Option Nat → Bool
  | none => true
  | some g => werte.any (g < ·)

/-- Ein Zeichen, das das Fahren verbietet. -/
inductive Fahrverbot where
  /-- Z 1: allgemeines Fahrverbot. -/
  | allgemein
  /-- Z 6a: Kraftfahrzeuge außer einspurigen Motorrädern. -/
  | mehrspurigeKfz
  /-- Z 6b: Motorräder. -/
  | motorraeder
  /-- Z 6c: alle Kraftfahrzeuge. -/
  | alleKfz
  /-- Z 6d: Kraftfahrzeuge mit Anhänger. -/
  | kfzMitAnhaenger (g : Grenze)
  /-- Z 7a: Lastkraftfahrzeuge. -/
  | lkw (g : Grenze)
  /-- Z 7b: Lastkraftfahrzeuge mit Anhänger. -/
  | lkwMitAnhaenger (kg : Option Nat)
  /-- Z 7c: Fuhrwerke. -/
  | fuhrwerke
  /-- Z 7e: gefährliche Güter; `ladungImTunnelZugelassen`: Die Tafel nennt eine Tunnelkategorie, und die Ladung ist dort zugelassen. -/
  | gefahrgut (ladungImTunnelZugelassen : Bool)
  /-- Z 7f: Omnibusse. -/
  | omnibusse (g : Grenze)
  /-- Z 8a: Fahrräder und Mopeds. -/
  | fahrraederUndMopeds
  /-- Z 8b: Mopeds. -/
  | mopeds
  /-- Z 8c: Fahrräder. -/
  | fahrraeder
  /-- Z 9a: Breite. -/
  | breite (cm : Nat)
  /-- Z 9b: Höhe. -/
  | hoehe (cm : Nat)
  /-- Z 9c: tatsächliches Gesamtgewicht. -/
  | gesamtgewicht (kg : Nat)
  /-- Z 9d: Achslast. -/
  | achslast (kg : Nat)
  deriving DecidableEq, Repr

/-- § 52 lit a Z 1 und 6a bis 9d: Verbietet das Zeichen, mit diesem Fahrzeug zu fahren? Ausnahmen auf Zusatztafeln, Ausnahmebewilligungen (§ 45) und Einsatzfahrzeuge sind nicht berücksichtigt.
    * @key p52/t1
    * @key p52/lita -/
def fahrenVerboten (z : Fahrverbot) (f : Fahrzeug) : Wertung :=
  let anh := f.anhaenger.toList
  match z with
  | .allgemein => ja
  | .mehrspurigeKfz => ofBool f.art.mehrspurigesKfz
  | .motorraeder => ofBool f.art.einspurigesKfz
  | .alleKfz => ofBool (f.art.mehrspurigesKfz || f.art.einspurigesKfz)
  | .kfzMitAnhaenger g => ofBool ((f.art.mehrspurigesKfz || f.art.einspurigesKfz) && f.anhaenger.isSome && ueber (anh.map (·.hoechstesKg)) g.kg && ueber (anh.map (·.laengeCm)) g.cm)
  | .lkw g => und f.art.lastkraftfahrzeug (ofBool (ueber (f.hoechstesKg :: anh.map (·.hoechstesKg)) g.kg && ueber (f.laengeCm :: anh.map (·.laengeCm) ++ anh.map (·.zugLaengeCm)) g.cm))
  | .lkwMitAnhaenger kg => ofBool (f.art == .lkw && f.anhaenger.isSome && ueber (anh.map (·.gesamtKg)) kg)
  | .fuhrwerke => ofBool (f.art == .fuhrwerk)
  | .gefahrgut zugelassen => ofBool (f.gefahrguttafel && !zugelassen)
  | .omnibusse g => ofBool (f.art == .omnibus && ueber [f.hoechstesKg] g.kg && ueber [f.laengeCm] g.cm)
  | .fahrraederUndMopeds => ofBool (f.art == .fahrrad || f.art == .moped)
  | .mopeds => ofBool (f.art == .moped)
  | .fahrraeder => ofBool (f.art == .fahrrad)
  | .breite cm => ofBool (decide (cm < f.breiteCm))
  | .hoehe cm => ofBool (decide (cm < f.hoeheCm))
  | .gesamtgewicht kg =>
    if ueber (f.gesamtKg :: anh.map (·.gesamtKg)) (some kg) then ja else if kg < f.gesamtKg + (anh.map (·.gesamtKg)).sum then offen else nein
  | .achslast kg => ofBool (decide (kg < f.achslastKg))

/-- Was man mit dem Fahrzeug tut. -/
inductive Bewegung where
  | fahren
  | schieben (motorLaeuft : Bool)
  /-- Stehen und den Motor laufen lassen. -/
  | motorImStand
  deriving DecidableEq, Repr

/-- § 52 lit a Z 1, 8a, 8b und 8c: Verbietet das Zeichen auch das Schieben oder den laufenden Motor im Stand? Ein Fahrrad darf man schieben. Ein Moped bei Z 8a und 8b nur mit abgestelltem Motor; dort ist auch der laufende Motor im Stand verboten. Sonst regelt § 52 das Schieben nicht (`offen`).
    * @key p52/lita -/
def zeichenVerbietet (z : Fahrverbot) (f : Fahrzeug) (b : Bewegung) : Wertung :=
  let mopedzeichen := (z == .fahrraederUndMopeds || z == .mopeds) && f.art == .moped
  match b with
  | .fahren => fahrenVerboten z f
  | .schieben motorLaeuft => if f.art == .fahrrad then nein else if mopedzeichen then ofBool motorLaeuft else und (fahrenVerboten z f) offen
  | .motorImStand => ofBool mopedzeichen

/-- Ein Pkw mit 1,8 t. -/
def einPkw : Fahrzeug := ⟨.pkw, 1800, 1500, 900, 450, 180, 150, false, none⟩
/-- Ein Fahrrad. -/
def einFahrrad : Fahrzeug := ⟨.fahrrad, 150, 95, 60, 180, 60, 180, false, none⟩
/-- Ein Moped. -/
def einMoped : Fahrzeug := ⟨.moped, 260, 170, 100, 180, 70, 180, false, none⟩
/-- Ein Lkw, der höchstens 12 t schwer sein darf und fast leer 6 t wiegt. -/
def einLkw : Fahrzeug := ⟨.lkw, 12000, 6000, 4000, 850, 250, 350, false, none⟩
/-- Derselbe Lkw mit einem Anhänger, der höchstens 8 t schwer sein darf und 3 t wiegt. -/
def einLkwZug : Fahrzeug := { einLkw with anhaenger := some ⟨8000, 3000, 700, 1600⟩ }

/-- Befund: Ein Fahrrad darf man an jeder dieser Tafeln vorbeischieben. Ein Moped darf man beim Mopedverbot nur mit abgestelltem Motor schieben; beim allgemeinen Fahrverbot ist das Schieben eines Mopeds `offen`. -/
theorem schieben_beispiele :
    zeichenVerbietet .allgemein einFahrrad .fahren = ja ∧ zeichenVerbietet .allgemein einFahrrad (.schieben false) = nein ∧ zeichenVerbietet .fahrraeder einFahrrad (.schieben false) = nein ∧ zeichenVerbietet .fahrraeder einFahrrad .fahren = ja ∧
    zeichenVerbietet .fahrraeder einMoped .fahren = nein ∧ zeichenVerbietet .fahrraederUndMopeds einMoped .fahren = ja ∧ zeichenVerbietet .fahrraederUndMopeds einFahrrad .fahren = ja ∧
    zeichenVerbietet .mopeds einMoped (.schieben false) = nein ∧ zeichenVerbietet .mopeds einMoped (.schieben true) = ja ∧ zeichenVerbietet .fahrraederUndMopeds einMoped (.schieben true) = ja ∧
    zeichenVerbietet .mopeds einMoped .motorImStand = ja ∧ zeichenVerbietet .allgemein einMoped .motorImStand = nein ∧ zeichenVerbietet .mopeds einPkw .motorImStand = nein ∧
    zeichenVerbietet .allgemein einMoped (.schieben false) = offen ∧ zeichenVerbietet .fahrraeder einMoped (.schieben false) = nein ∧ zeichenVerbietet .mopeds einFahrrad .fahren = nein := by
  decide

/-- Befund (Grenzen beidseitig): Beim Lkw-Verbot zählt das höchste zulässige Gewicht, bei „über … t Gesamtgewicht“ das tatsächliche. Erreicht das Fahrzeug die Angabe genau, darf es fahren. -/
theorem gewichtsangaben_beispiele :
    fahrenVerboten (.lkw ⟨some 7500, none⟩) einLkw = ja ∧ fahrenVerboten (.gesamtgewicht 7500) einLkw = nein ∧ fahrenVerboten (.lkw ⟨some 12000, none⟩) einLkw = nein ∧ fahrenVerboten (.lkw ⟨some 11999, none⟩) einLkw = ja ∧
    fahrenVerboten (.gesamtgewicht 6000) einLkw = nein ∧ fahrenVerboten (.gesamtgewicht 5999) einLkw = ja ∧ fahrenVerboten (.gesamtgewicht 7500) einLkwZug = offen ∧ fahrenVerboten (.gesamtgewicht 9000) einLkwZug = nein ∧
    fahrenVerboten (.gesamtgewicht 6000) { einPkw with anhaenger := some ⟨7000, 6001, 500, 950⟩ } = ja ∧
    fahrenVerboten (.breite 250) einLkw = nein ∧ fahrenVerboten (.breite 249) einLkw = ja ∧ fahrenVerboten (.hoehe 350) einLkw = nein ∧ fahrenVerboten (.hoehe 349) einLkw = ja ∧
    fahrenVerboten (.achslast 4000) einLkw = nein ∧ fahrenVerboten (.achslast 3999) einLkw = ja := by
  decide

/-- Befund: Der Sattelzug ist vom Verbot für Lkw mit Anhänger ausgenommen, vom Lkw-Verbot nicht. Bei der Länge zählt beim Lkw auch der ganze Zug. Ein Autobus fällt nicht unter das Lkw-Verbot. -/
theorem lkw_verbote_beispiele :
    fahrenVerboten (.lkwMitAnhaenger none) einLkwZug = ja ∧ fahrenVerboten (.lkwMitAnhaenger none) einLkw = nein ∧ fahrenVerboten (.lkwMitAnhaenger none) { einLkwZug with art := .sattelkraftfahrzeug } = nein ∧
    fahrenVerboten (.lkwMitAnhaenger none) { einLkwZug with art := .zugmaschine } = nein ∧ fahrenVerboten (.lkwMitAnhaenger (some 3000)) einLkwZug = nein ∧ fahrenVerboten (.lkwMitAnhaenger (some 2999)) einLkwZug = ja ∧
    fahrenVerboten (.lkw ⟨none, none⟩) { einLkw with art := .sattelkraftfahrzeug } = ja ∧ fahrenVerboten (.lkw ⟨none, none⟩) { einLkw with art := .omnibus } = nein ∧ fahrenVerboten (.lkw ⟨none, none⟩) einPkw = nein ∧
    fahrenVerboten (.lkw ⟨none, some 1000⟩) einLkw = nein ∧ fahrenVerboten (.lkw ⟨none, some 1000⟩) einLkwZug = ja ∧ fahrenVerboten (.lkw ⟨none, some 1600⟩) einLkwZug = nein ∧ fahrenVerboten (.lkw ⟨some 7500, some 1600⟩) einLkwZug = nein ∧
    fahrenVerboten (.lkw ⟨none, none⟩) { einLkw with art := .zugmaschine } = offen ∧ fahrenVerboten (.lkw ⟨some 12000, none⟩) { einLkw with art := .zugmaschine } = nein ∧
    fahrenVerboten (.lkw ⟨some 7500, none⟩) { einLkwZug with hoechstesKg := 7500 } = ja ∧ fahrenVerboten (.lkw ⟨none, some 600⟩) { einLkwZug with laengeCm := 600 } = ja := by
  decide

/-- Befund: Die übrigen Fahrverbote nach Fahrzeugart. Das Zeichen gegen Motorräder erfasst auch Mopeds, nicht aber Autos. Bei Anhängern und Autobussen gelten Gewicht und Länge nur, wenn sie auf der Tafel stehen. -/
theorem fahrverbote_nach_art_beispiele :
    fahrenVerboten .mehrspurigeKfz einPkw = ja ∧ fahrenVerboten .mehrspurigeKfz einMoped = nein ∧ fahrenVerboten .mehrspurigeKfz { einLkw with art := .fuhrwerk } = nein ∧ fahrenVerboten .motorraeder einMoped = ja ∧
    fahrenVerboten .motorraeder { einMoped with art := .motorrad } = ja ∧ fahrenVerboten .motorraeder einPkw = nein ∧ fahrenVerboten .motorraeder einFahrrad = nein ∧
    fahrenVerboten .alleKfz einPkw = ja ∧ fahrenVerboten .alleKfz einMoped = ja ∧ fahrenVerboten .alleKfz einFahrrad = nein ∧ fahrenVerboten .mehrspurigeKfz { einLkw with art := .zugmaschine } = ja ∧ fahrenVerboten .mehrspurigeKfz { einLkw with art := .omnibus } = ja ∧
    fahrenVerboten .mehrspurigeKfz { einLkw with art := .sattelkraftfahrzeug } = ja ∧
    fahrenVerboten (.kfzMitAnhaenger ⟨none, none⟩) einLkwZug = ja ∧ fahrenVerboten (.kfzMitAnhaenger ⟨none, none⟩) einLkw = nein ∧ fahrenVerboten (.kfzMitAnhaenger ⟨some 8000, none⟩) einLkwZug = nein ∧ fahrenVerboten (.kfzMitAnhaenger ⟨some 7999, none⟩) einLkwZug = ja ∧
    fahrenVerboten (.kfzMitAnhaenger ⟨none, some 700⟩) einLkwZug = nein ∧ fahrenVerboten (.kfzMitAnhaenger ⟨none, some 699⟩) einLkwZug = ja ∧ fahrenVerboten (.kfzMitAnhaenger ⟨none, none⟩) { einLkwZug with art := .motorrad } = ja ∧
    fahrenVerboten (.kfzMitAnhaenger ⟨none, none⟩) { einLkwZug with art := .fahrrad } = nein ∧
    fahrenVerboten .fuhrwerke { einPkw with art := .fuhrwerk } = ja ∧ fahrenVerboten .fuhrwerke einPkw = nein ∧
    fahrenVerboten (.gefahrgut false) { einLkw with gefahrguttafel := true } = ja ∧ fahrenVerboten (.gefahrgut true) { einLkw with gefahrguttafel := true } = nein ∧ fahrenVerboten (.gefahrgut false) einLkw = nein ∧
    fahrenVerboten (.omnibusse ⟨none, none⟩) { einLkw with art := .omnibus } = ja ∧ fahrenVerboten (.omnibusse ⟨none, none⟩) einLkw = nein ∧ fahrenVerboten (.omnibusse ⟨some 12000, none⟩) { einLkw with art := .omnibus } = nein ∧
    fahrenVerboten (.omnibusse ⟨some 11999, none⟩) { einLkw with art := .omnibus } = ja ∧ fahrenVerboten (.omnibusse ⟨none, some 850⟩) { einLkw with art := .omnibus } = nein ∧ fahrenVerboten (.omnibusse ⟨none, some 849⟩) { einLkw with art := .omnibus } = ja := by
  decide

/-! ## Überholverbot und Gegenverkehr (§ 52 lit a Z 4a, 4c, 5; § 54 Abs 5 lit i) -/

/-- Wer überholt wird. -/
inductive Ueberholter where
  /-- Fahrrad, Moped, Motorrad oder ein anderes Fahrzeug, das kein mehrspuriges Kraftfahrzeug ist. -/
  | keinMehrspurigesKfz
  /-- Zugmaschine, Motorkarren, selbstfahrende Arbeitsmaschine oder vierrädriges Leichtkraftfahrzeug. -/
  | langsamesKfz
  | anderesMehrspurigesKfz
  deriving DecidableEq, Repr

/-- Welches Überholverbot die Tafel anzeigt. -/
inductive Ueberholverbot where
  /-- Z 4a: für alle. -/
  | fuerAlle
  /-- Z 4c: nur für Lastkraftfahrzeuge über 3,5 t. -/
  | fuerLkw
  deriving DecidableEq, Repr

/-- § 52 lit a Z 4a und 4c, § 54 Abs 5 lit i: Verbietet die Tafel dieses Überholen? Nur mehrspurige Kraftfahrzeuge darf man nicht überholen. Mit der Zusatztafel darf man auch die langsamen überholen (nur unter „Überholen verboten“, Z 4a). Andere Überholverbote (§ 16) bleiben.
    * @key p52/lita
    * @key p54/abs5 -/
def ueberholenVerbotenDurchTafel (z : Ueberholverbot) (eigenesFahrzeug : Fahrzeug) (u : Ueberholter) (zusatztafelLangsame : Bool) : Wertung :=
  und (match z with | .fuerAlle => ja | .fuerLkw => und eigenesFahrzeug.art.lastkraftfahrzeug (ofBool (decide (3500 < eigenesFahrzeug.hoechstesKg))))
  (match u with | .keinMehrspurigesKfz => nein | .langsamesKfz => ofBool (!(zusatztafelLangsame && z == .fuerAlle)) | .anderesMehrspurigesKfz => ja)

/-- Lage an einer Engstelle mit „Wartepflicht bei Gegenverkehr“. -/
structure Engstelle where
  /-- Gegenverkehr ist da. -/
  gegenverkehr : Wertung
  /-- Man ist schon eingefahren, als kein Gegenverkehr zu sehen war. -/
  berechtigtEingefahren : Bool
  deriving DecidableEq, Repr

/-- § 52 lit a Z 5: Muss warten, wer den roten Pfeil vor sich hat? Bei Gegenverkehr ja, außer er ist schon berechtigt eingefahren (OGH 2 Ob 57/68).
    * @key p52/lita -/
def Engstelle.mussWarten (e : Engstelle) : Wertung := und e.gegenverkehr (ofBool (!e.berechtigtEingefahren))

/-- Befund (Grenze beidseitig): Bei „Überholen verboten“ darf man Radfahrende überholen und mit der Zusatztafel auch einen Traktor. Das Überholverbot für Lkw gilt ab mehr als 3,5 t. -/
theorem ueberholverbot_tafel_beispiele :
    ueberholenVerbotenDurchTafel .fuerAlle einPkw .anderesMehrspurigesKfz false = ja ∧ ueberholenVerbotenDurchTafel .fuerAlle einPkw .keinMehrspurigesKfz false = nein ∧ ueberholenVerbotenDurchTafel .fuerAlle einPkw .langsamesKfz true = nein ∧
    ueberholenVerbotenDurchTafel .fuerAlle einPkw .langsamesKfz false = ja ∧ ueberholenVerbotenDurchTafel .fuerAlle einPkw .anderesMehrspurigesKfz true = ja ∧ ueberholenVerbotenDurchTafel .fuerLkw einPkw .anderesMehrspurigesKfz false = nein ∧
    ueberholenVerbotenDurchTafel .fuerLkw einLkw .anderesMehrspurigesKfz false = ja ∧ ueberholenVerbotenDurchTafel .fuerLkw { einLkw with hoechstesKg := 3500 } .anderesMehrspurigesKfz false = nein ∧
    ueberholenVerbotenDurchTafel .fuerLkw { einLkw with hoechstesKg := 3501 } .anderesMehrspurigesKfz false = ja ∧ ueberholenVerbotenDurchTafel .fuerLkw einLkw .langsamesKfz true = ja ∧
    ueberholenVerbotenDurchTafel .fuerLkw { einPkw with hoechstesKg := 4000 } .anderesMehrspurigesKfz false = nein ∧
    Engstelle.mussWarten ⟨ja, false⟩ = ja ∧ Engstelle.mussWarten ⟨ja, true⟩ = nein ∧ Engstelle.mussWarten ⟨nein, false⟩ = nein ∧
    ueberholenVerbotenDurchTafel .fuerLkw { einLkw with art := .zugmaschine } .anderesMehrspurigesKfz false = offen := by
  decide

/-! ## Einfahrt, Einbiegen, Umkehren, Halt Zoll, Reiten, Betreten (§ 52 lit a Z 2, 3a bis 3c, 12, 14a, 14b; lit b Z 21) -/

/-- Ein Zeichen, das eine Bewegung an dieser Stelle verbietet oder vorschreibt. -/
inductive Wegzeichen where
  /-- Z 2: „Einfahrt verboten“. -/
  | einfahrtVerboten
  /-- Z 3a. -/
  | einbiegenLinksVerboten
  /-- Z 3b. -/
  | einbiegenRechtsVerboten
  /-- Z 3c. -/
  | umkehrenVerboten
  /-- lit b Z 21: „Umkehrgebot“. -/
  | umkehrgebot
  deriving DecidableEq, Repr

/-- Was der Lenker beim Zeichen tut. -/
inductive Fahrbewegung where
  /-- Am Zeichen vorbei weiterfahren, bei „Einfahrt verboten“ also in die Straße einfahren. -/
  | weiterfahren
  /-- In die nächste Querstraße nach links einbiegen. -/
  | einbiegenLinks
  /-- In die nächste Querstraße nach rechts einbiegen. -/
  | einbiegenRechts
  | umkehren
  deriving DecidableEq, Repr

/-- § 52 lit a Z 2, 3a bis 3c und lit b Z 21: Verbietet das Zeichen diese Bewegung? `false` heißt nur, dass dieses Zeichen sie nicht verbietet. Ausnahmen auf Zusatztafeln sind nicht berücksichtigt. Umkehren ist nach § 14 Abs 2 lit a auch im Bereich von
    „Einbiegen nach links verboten“ untersagt (`StVO.Fahrmanoever`).
    * @key p52/lita
    * @key p52/litb -/
def Wegzeichen.verbietet : Wegzeichen → Fahrbewegung → Bool
  | .einfahrtVerboten, b => b == .weiterfahren
  | .einbiegenLinksVerboten, b => b == .einbiegenLinks
  | .einbiegenRechtsVerboten, b => b == .einbiegenRechts
  | .umkehrenVerboten, b => b == .umkehren
  | .umkehrgebot, b => b != .umkehren

/-- Aufschrift auf dem Zeichen „Halt Zoll“. -/
inductive Haltaufschrift where
  | zoll
  /-- Geänderte Aufschrift, etwa „Maut“: Man muss auch bestimmte Bedingungen erfüllen. -/
  | andereStelle
  deriving DecidableEq, Repr

/-- § 52 lit a Z 12: Hat der Lenker das Zeichen befolgt? Bei „Halt Zoll“ muss er anhalten, bei anderer Aufschrift außerdem die Bedingungen erfüllen, etwa Maut zahlen. Was das Zollrecht sonst verlangt, ist nicht geprüft.
    * @key p52/lita -/
def Haltaufschrift.befolgt (a : Haltaufschrift) (angehalten bedingungenErfuellt : Bool) : Bool := angehalten && (a == .zoll || bedingungenErfuellt)

/-- Wer zu Fuß oder zu Pferd kommt. -/
inductive ZuFussOderPferd where
  | fussgaenger
  /-- `bundespolizei`: Organ der Bundespolizei auf einem Dienstpferd. -/
  | reiter (bundespolizei : Bool)
  deriving DecidableEq, Repr

/-- § 52 lit a Z 14a und 14b: Trifft das Zeichen „Reitverbot“ (`reitverbot = true`) oder „Verbot für Fußgänger“ (`false`) diese Person?
    * @key p52/lita -/
def reitOderGehverbotTrifft (reitverbot : Bool) : ZuFussOderPferd → Bool
  | .fussgaenger => !reitverbot
  | .reiter bundespolizei => reitverbot && !bundespolizei

/-- Befund: Beim Umkehrgebot darf man weder weiterfahren noch abbiegen. Das Verbot, rechts einzubiegen, sagt nichts über links. Vor der Mautstelle genügt es nicht, bloß anzuhalten. Die berittene Polizei trifft das Reitverbot nicht. -/
theorem wegzeichen_beispiele :
    Wegzeichen.einfahrtVerboten.verbietet .weiterfahren = true ∧ Wegzeichen.einfahrtVerboten.verbietet .umkehren = false ∧ Wegzeichen.einbiegenLinksVerboten.verbietet .einbiegenLinks = true ∧
    Wegzeichen.einbiegenLinksVerboten.verbietet .weiterfahren = false ∧ Wegzeichen.einbiegenRechtsVerboten.verbietet .einbiegenRechts = true ∧ Wegzeichen.einbiegenRechtsVerboten.verbietet .einbiegenLinks = false ∧
    Wegzeichen.umkehrenVerboten.verbietet .umkehren = true ∧ Wegzeichen.umkehrenVerboten.verbietet .weiterfahren = false ∧ Wegzeichen.umkehrgebot.verbietet .weiterfahren = true ∧ Wegzeichen.umkehrgebot.verbietet .umkehren = false ∧
    Haltaufschrift.zoll.befolgt true false = true ∧ Haltaufschrift.zoll.befolgt false true = false ∧ Haltaufschrift.andereStelle.befolgt true false = false ∧ Haltaufschrift.andereStelle.befolgt true true = true ∧
    reitOderGehverbotTrifft true (.reiter false) = true ∧ reitOderGehverbotTrifft true (.reiter true) = false ∧ reitOderGehverbotTrifft true .fussgaenger = false ∧ reitOderGehverbotTrifft false .fussgaenger = true ∧
    reitOderGehverbotTrifft false (.reiter false) = false := by
  decide

/-! ## Halte- und Parkverbote (§ 52 lit a Z 13a bis 13c; § 54 Abs 5 lit h und m) -/

/-- Zusatztafel unter „Halten und Parken verboten“. -/
inductive Halteausnahme where
  | keine
  /-- „Ausgenommen Zustelldienste“. -/
  | zustelldienste
  /-- „Ausgenommen Ladetätigkeit“: Ladezone. -/
  | ladetaetigkeit
  /-- Rollstuhlsymbol (§ 54 Abs 5 lit h). -/
  | behindertenausweis
  /-- Elektrofahrzeuge während des Ladens (§ 54 Abs 5 lit m). -/
  | elektroauto
  deriving DecidableEq, Repr

/-- Warum das Fahrzeug steht. -/
inductive Stehgrund where
  /-- Halten oder Parken ohne einen der folgenden Gründe. -/
  | gewoehnlich
  /-- Nur kurz, damit jemand ein- oder aussteigt. -/
  | einOderAussteigen
  /-- Rasches Auf- oder Abladen geringer Warenmengen. -/
  | raschZustellen
  /-- Andere Ladetätigkeit. -/
  | laden
  /-- Mit gültigem Parkausweis nach § 29b gekennzeichnet. -/
  | mitBehindertenausweis
  /-- Von außen aufladbares Elektroauto; `laedt`: Der Ladevorgang läuft. -/
  | elektroauto (laedt : Bool)
  deriving DecidableEq, Repr

/-- § 52 lit a Z 13b und § 54 Abs 5 lit h und m: Verbietet „Halten und Parken verboten“ mit dieser Zusatztafel das Stehen? In der Ladezone darf man auch kurz halten, damit jemand ein- oder aussteigt (§ 24 Abs 2a). Weitere Rechte mit dem Parkausweis stehen in `StVO.Behindertenausweis`.
    * @key p52/lita
    * @key p54/abs5 -/
def stehenVerboten (a : Halteausnahme) (s : Stehgrund) : Bool :=
  match a, s with
  | .zustelldienste, .raschZustellen | .ladetaetigkeit, .raschZustellen | .ladetaetigkeit, .laden | .ladetaetigkeit, .einOderAussteigen | .behindertenausweis, .mitBehindertenausweis | .elektroauto, .elektroauto true => false
  | _, _ => true

/-- Befund: In der Ladezone darf man laden und kurz jemanden aussteigen lassen, bei „Ausgenommen Zustelldienste“ nur rasch und nur geringe Mengen. Am Ladeplatz darf das Elektroauto nur stehen, solange es lädt. -/
theorem halteverbot_zusatztafeln :
    stehenVerboten .keine .gewoehnlich = true ∧ stehenVerboten .keine .raschZustellen = true ∧ stehenVerboten .zustelldienste .raschZustellen = false ∧ stehenVerboten .zustelldienste .laden = true ∧ stehenVerboten .ladetaetigkeit .laden = false ∧
    stehenVerboten .ladetaetigkeit .raschZustellen = false ∧ stehenVerboten .ladetaetigkeit .gewoehnlich = true ∧ stehenVerboten .ladetaetigkeit .einOderAussteigen = false ∧ stehenVerboten .keine .einOderAussteigen = true ∧ stehenVerboten .behindertenausweis .mitBehindertenausweis = false ∧ stehenVerboten .behindertenausweis .gewoehnlich = true ∧
    stehenVerboten .elektroauto (.elektroauto true) = false ∧ stehenVerboten .elektroauto (.elektroauto false) = true ∧ stehenVerboten .elektroauto .gewoehnlich = true ∧ stehenVerboten .keine (.elektroauto true) = true := by
  decide

/-- Angaben unter dem Halte- oder Parkverbot. Zeiten in Minuten ab Mitternacht. -/
structure Verbotszeit where
  /-- Von und bis; `none`: rund um die Uhr. -/
  stunden : Option (Nat × Nat)
  /-- Wochentage, 0 = Montag; `none`: jeden Tag. -/
  tage : Option (List Nat)
  deriving DecidableEq, Repr

/-- § 52 lit a Z 13a lit a und b: Gilt das Verbot jetzt? Reicht die Zeit über Mitternacht, gehören die Stunden nach Mitternacht zum Tag, an dem sie begann (Lesart). Ab der Endminute gilt es nicht mehr. Sind Beginn und Ende gleich, dauert das Verbot 24 Stunden (Lesart).
    * @key p52/lita -/
def Verbotszeit.gilt (z : Verbotszeit) (amTag : Datum) (minute : Nat) : Bool :=
  let tagPasst (d : Datum) : Bool := match z.tage with | none => true | some l => l.contains d.wochentag
  match z.stunden with
  | none => tagPasst amTag
  | some (von, bis) => if von < bis then tagPasst amTag && von ≤ minute && minute < bis else (tagPasst amTag && von ≤ minute) || (tagPasst amTag.vortag && minute < bis)

/-- § 52 lit a Z 13a und 13b: Gilt das Verbot an dieser Stelle? Nur auf der Straßenseite des Zeichens und nur zwischen „Anfang“ und „Ende“.
    * @key p52/lita -/
def verbotAnDerStelle (gleicheStrassenseite zwischenAnfangUndEnde : Bool) : Bool := gleicheStrassenseite && zwischenAnfangUndEnde

/-- § 52 lit a Z 13c: Verbietet das wechselseitige Parkverbot jetzt das Parken? Je nach Zeichen an ungeraden oder geraden Tagen. Beginnt es nicht um 0 Uhr, gilt es ab dem angegebenen Zeitpunkt 24 Stunden.
    * @key p52/lita -/
def wechselseitigVerboten (anUngeradenTagen : Bool) (beginnMinute : Nat) (amTag : Datum) (minute : Nat) : Bool :=
  let tag := if beginnMinute ≤ minute then amTag.tag else amTag.vortag.tag
  (tag % 2 == 1) == anUngeradenTagen

/-- Befund (Grenzen beidseitig): Ein Parkverbot „Mo bis Fr, 8 bis 18 Uhr“ endet um 18.00 Uhr. Ein Verbot von 22 bis 6 Uhr am Freitag gilt auch Samstag früh. Beim wechselseitigen Verbot an ungeraden Tagen folgt auf den 31. der 1. des nächsten Monats: Das Verbot läuft durch. -/
theorem parkverbot_zeiten_beispiele :
    Verbotszeit.gilt ⟨some (480, 1080), some [0, 1, 2, 3, 4]⟩ ⟨2026, 12, 21⟩ 1079 = true ∧ Verbotszeit.gilt ⟨some (480, 1080), some [0, 1, 2, 3, 4]⟩ ⟨2026, 12, 21⟩ 1080 = false ∧
    Verbotszeit.gilt ⟨some (480, 1080), some [0, 1, 2, 3, 4]⟩ ⟨2026, 12, 21⟩ 479 = false ∧ Verbotszeit.gilt ⟨some (480, 1080), some [0, 1, 2, 3, 4]⟩ ⟨2026, 12, 21⟩ 480 = true ∧
    Verbotszeit.gilt ⟨some (480, 1080), some [0, 1, 2, 3, 4]⟩ ⟨2026, 12, 26⟩ 600 = false ∧
    Verbotszeit.gilt ⟨some (1320, 360), some [4]⟩ ⟨2026, 12, 26⟩ 359 = true ∧ Verbotszeit.gilt ⟨some (1320, 360), some [4]⟩ ⟨2026, 12, 26⟩ 360 = false ∧ Verbotszeit.gilt ⟨some (1320, 360), some [4]⟩ ⟨2026, 12, 25⟩ 1320 = true ∧
    Verbotszeit.gilt ⟨some (1320, 360), some [4]⟩ ⟨2026, 12, 25⟩ 1319 = false ∧ Verbotszeit.gilt ⟨some (1320, 360), some [4]⟩ ⟨2026, 12, 26⟩ 1330 = false ∧
    Verbotszeit.gilt ⟨none, none⟩ ⟨2026, 12, 26⟩ 0 = true ∧ Verbotszeit.gilt ⟨none, some [6]⟩ ⟨2026, 12, 26⟩ 600 = false ∧
    wechselseitigVerboten true 0 ⟨2026, 12, 31⟩ 600 = true ∧ wechselseitigVerboten true 0 ⟨2027, 1, 1⟩ 600 = true ∧ wechselseitigVerboten true 0 ⟨2027, 1, 2⟩ 600 = false ∧ wechselseitigVerboten false 0 ⟨2027, 1, 2⟩ 600 = true ∧
    Verbotszeit.gilt ⟨some (480, 480), some [0]⟩ ⟨2026, 12, 21⟩ 480 = true ∧ Verbotszeit.gilt ⟨some (480, 480), some [0]⟩ ⟨2026, 12, 21⟩ 479 = false ∧ Verbotszeit.gilt ⟨some (480, 480), some [0]⟩ ⟨2026, 12, 22⟩ 479 = true ∧
    wechselseitigVerboten true 0 ⟨2027, 1, 3⟩ 600 = true ∧ wechselseitigVerboten true 480 ⟨2027, 1, 2⟩ 479 = true ∧ wechselseitigVerboten true 480 ⟨2027, 1, 2⟩ 480 = false ∧
    verbotAnDerStelle true true = true ∧ verbotAnDerStelle false true = false ∧ verbotAnDerStelle true false = false := by
  decide +kernel

/-! ## Gebots- und Vorrangzeichen (§ 52 lit b und c) -/

/-- § 52 lit b Z 15 und 15a: Darf der Lenker in diese Richtung fahren? Nur in Pfeilrichtung, wenn ihn das Gebot trifft (`betroffen`: Die Tafel gilt für alle oder nennt seine Gruppe).
    * @key p52/litb -/
def richtungErlaubt (pfeile : List Bodenmarkierungen.Richtung) (betroffen : Bool) (r : Bodenmarkierungen.Richtung) : Bool := !betroffen || pfeile.contains r

/-- § 52 lit b Z 19: Fährt der Lenker zu langsam? Langsamer als die Tafel vorschreibt darf er nur fahren, wenn § 20 es verlangt, etwa bei schlechter Sicht.
    * @key p52/litb -/
def mindesttempoUnterschritten (vorgeschriebenKmh gefahrenKmh : Nat) (paragraph20VerlangtLangsamer : Wertung) : Wertung := und (ofBool (decide (gefahrenKmh < vorgeschriebenKmh))) (nicht paragraph20VerlangtLangsamer)

/-- § 52 lit b Z 22: Darf der Kraftwagen bei „Schneeketten vorgeschrieben“ weiterfahren? Nur mit Ketten auf mindestens zwei Antriebsrädern; andere Fahrzeuge trifft das Gebot nicht.
    * @key p52/litb -/
def schneekettenGenuegen (kraftwagen : Bool) (antriebsraederMitKetten : Nat) : Bool := !kraftwagen || 2 ≤ antriebsraederMitKetten

/-- Ein Zeichen für einen Radweg oder Geh- und Radweg. -/
inductive Radwegzeichen where
  /-- „Radweg“ (§ 52 lit b Z 16). -/
  | radweg
  /-- „Geh- und Radweg“ (§ 52 lit b Z 17a). -/
  | gehUndRadweg
  /-- „Radweg ohne Benützungspflicht“ (§ 53 Abs 1 Z 27). -/
  | radwegOhnePflicht
  /-- „Geh- und Radweg ohne Benützungspflicht“ (§ 53 Abs 1 Z 28). -/
  | gehUndRadwegOhnePflicht
  deriving DecidableEq, Repr

/-- § 52 lit b Z 16 und 17a, § 53 Abs 1 Z 27 und 28: Zeigt die Tafel einen Weg an, den Radfahrende benützen müssen? Für wen genau und welche Ausnahmen gelten, regelt § 68.
    * @key p52/litb
    * @key p53/abs1 -/
def Radwegzeichen.pflicht : Radwegzeichen → Bool
  | .radweg | .gehUndRadweg => true
  | .radwegOhnePflicht | .gehUndRadwegOhnePflicht => false

/-- Vorrangzeichen vor der Kreuzung. -/
inductive Vorrangtafel where
  | vorrangGeben
  /-- `markierungSichtbar`: Eine Haltelinie ist da und sichtbar. -/
  | halt (markierungSichtbar : Bool)
  deriving DecidableEq, Repr

/-- Wo man anhalten muss. -/
inductive Anhaltestelle where
  /-- Es gibt keine Pflicht, immer anzuhalten; Vorrang ist trotzdem zu geben. -/
  | nurWennNoetig
  /-- An der Haltelinie (siehe `StVO.Bodenmarkierungen`). -/
  | haltelinie
  /-- An einer Stelle mit guter Übersicht. -/
  | stelleMitGuterUebersicht
  deriving DecidableEq, Repr

/-- § 52 lit c Z 23 und 24: Wo muss man anhalten? Vorrang geben muss man bei beiden Zeichen (OGH RS0074333); anhalten muss man in jedem Fall nur bei „Halt“.
    * @key p52/litc -/
def Vorrangtafel.anhalten : Vorrangtafel → Anhaltestelle
  | .vorrangGeben => .nurWennNoetig
  | .halt markierungSichtbar => if markierungSichtbar then .haltelinie else .stelleMitGuterUebersicht

/-- Befund (Grenzen beidseitig): Bei „Halt“ ohne sichtbare Haltelinie hält man dort, wo man gut sieht. Schneeketten braucht es auf zwei Antriebsrädern. Die eckige Radwegtafel verpflichtet nicht. -/
theorem gebotszeichen_beispiele :
    Vorrangtafel.vorrangGeben.anhalten = .nurWennNoetig ∧ (Vorrangtafel.halt true).anhalten = .haltelinie ∧ (Vorrangtafel.halt false).anhalten = .stelleMitGuterUebersicht ∧
    schneekettenGenuegen true 2 = true ∧ schneekettenGenuegen true 1 = false ∧ schneekettenGenuegen false 0 = true ∧
    mindesttempoUnterschritten 60 59 nein = ja ∧ mindesttempoUnterschritten 60 60 nein = nein ∧ mindesttempoUnterschritten 60 40 ja = nein ∧
    Radwegzeichen.radweg.pflicht = true ∧ Radwegzeichen.gehUndRadweg.pflicht = true ∧ Radwegzeichen.radwegOhnePflicht.pflicht = false ∧ Radwegzeichen.gehUndRadwegOhnePflicht.pflicht = false ∧
    richtungErlaubt [.rechts] true .rechts = true ∧ richtungErlaubt [.rechts] true .geradeaus = false ∧ richtungErlaubt [.rechts] false .links = true ∧ richtungErlaubt [.geradeaus, .rechts] true .geradeaus = true := by
  decide

/-! ## Bahnübergang, Kurven, Kreuzung (§ 50) -/

/-- § 50 Z 6c: In welcher Entfernung (Meter, ungefähr) vor dem Bahnübergang steht die Bake mit so vielen Balken? `none`: So eine Bake gibt es nicht.
    * @key p50/t1 -/
def bakenabstand : Nat → Option Nat
  | 3 => some 240
  | 2 => some 160
  | 1 => some 80
  | _ => none

/-- § 50 Z 6c: Müssen Baken stehen? An Straßen, die für den Durchzugsverkehr von Bedeutung sind, vor Haupt- und Nebenbahnen; sonst, wenn die Verkehrssicherheit es erfordert.
    * @key p50/t1 -/
def bakenNoetig (durchzugsstrasse : Wertung) (hauptOderNebenbahn : Bool) (sicherheitErfordert : Wertung) : Wertung := oder (und durchzugsstrasse (ofBool hauptOderNebenbahn)) sicherheitErfordert

/-- Ein Bahnübergang. -/
inductive Bahnuebergang where
  | mitSchranken
  /-- `strassenbahnImOrtsgebiet`: Dort braucht es kein Zeichen. `behoerdeErlassen`: Bei einer bewachten Anschluss- oder Materialbahn hat die Behörde darauf verzichtet. -/
  | ohneSchranken (strassenbahnImOrtsgebiet behoerdeErlassen : Bool)
  deriving DecidableEq, Repr

/-- § 50 Z 6a und 6b: Muss ein Gefahrenzeichen den Bahnübergang ankündigen?
    * @key p50/t1 -/
def Bahnuebergang.zeichenNoetig : Bahnuebergang → Bool
  | .mitSchranken => true
  | .ohneSchranken strassenbahn erlassen => !strassenbahn && !erlassen

/-- § 50 Z 2: Genügt für die kurvenreiche Strecke ein einziges Zeichen mit der Länge der Strecke? Wenn keine zwei Kurven mehr als 240 m voneinander entfernt sind.
    * @key p50/t1
    * @key p50/lita
    * @key p50/litb
    * @key p50/litc
    * @key p50/litd -/
def einKurvenzeichenGenuegt (abstaendeM : List Nat) : Bool := abstaendeM.all (· ≤ 240)

/-- Ein Gefahrenzeichen, das nur unter besonderen Umständen anzubringen ist. -/
inductive Ausnahmezeichen where
  /-- „Kreuzung“ (Z 3, 3a); `besondersNoetig`: Die Verkehrssicherheit erfordert es im besonderen Maße. -/
  | kreuzung (ortsgebiet : Bool) (besondersNoetig : Wertung)
  /-- „Vorankündigung eines Lichtzeichens“ (Z 15): ob man mit der Ampel üblicherweise nicht rechnen muss und ob sie schlecht zu sehen ist. -/
  | ampel (nichtZuErwarten schlechtWahrnehmbar : Wertung)
  deriving DecidableEq, Repr

/-- § 50 Z 3, 3a und 15: Ist das Zeichen anzubringen? „Kreuzung“ im Ortsgebiet nur, wenn es die Sicherheit im besonderen Maße erfordert; im Freiland gilt diese Einschränkung nicht, ob es nötig ist, richtet sich dort nach § 43 Abs 6 (`offen`). Für die Ampel macht Z 15 keinen
    Unterschied zwischen Ort und Freiland.
    * @key p50/t1 -/
def Ausnahmezeichen.anzubringen : Ausnahmezeichen → Wertung
  | .kreuzung ortsgebiet besonders => if ortsgebiet then besonders else offen
  | .ampel nichtZuErwarten schlecht => oder nichtZuErwarten schlecht

/-- Befund (Grenze beidseitig): Die drei Baken stehen etwa 240, 160 und 80 m vor dem Bahnübergang. Für Kurven im Abstand von höchstens 240 m reicht ein Zeichen. -/
theorem bahnuebergang_tafeln_beispiele :
    bakenabstand 3 = some 240 ∧ bakenabstand 2 = some 160 ∧ bakenabstand 1 = some 80 ∧ bakenabstand 4 = none ∧
    bakenNoetig ja true nein = ja ∧ bakenNoetig ja false nein = nein ∧ bakenNoetig nein true nein = nein ∧ bakenNoetig nein false ja = ja ∧
    Bahnuebergang.mitSchranken.zeichenNoetig = true ∧ (Bahnuebergang.ohneSchranken false false).zeichenNoetig = true ∧ (Bahnuebergang.ohneSchranken true false).zeichenNoetig = false ∧ (Bahnuebergang.ohneSchranken false true).zeichenNoetig = false ∧
    einKurvenzeichenGenuegt [240, 100] = true ∧ einKurvenzeichenGenuegt [100, 241] = false ∧
    (Ausnahmezeichen.kreuzung true nein).anzubringen = nein ∧ (Ausnahmezeichen.kreuzung true ja).anzubringen = ja ∧ (Ausnahmezeichen.kreuzung false nein).anzubringen = offen ∧
    (Ausnahmezeichen.ampel nein ja).anzubringen = ja ∧ (Ausnahmezeichen.ampel ja nein).anzubringen = ja ∧ (Ausnahmezeichen.ampel nein nein).anzubringen = nein := by
  decide

/-! ## Hinweiszeichen mit Rechtsfolge (§ 53) -/

/-- Wer die Busspur oder die Straße für Omnibusse benützen will. -/
inductive Busspurnutzer where
  | linienbus
  | taxi
  | krankentransport
  /-- Fahrzeug von Straßendienst oder Müllabfuhr; `arbeitsfahrt`: Es ist auf Arbeitsfahrt. -/
  | dienst (d : BesondereBenuetzer.Dienst) (arbeitsfahrt : Bool)
  /-- Jedes andere Fahrzeug; `tafelNenntArt`: Die Tafel oder Zusatztafel erlaubt es, etwa für Fahrräder. -/
  | andere (tafelNenntArt : Bool)
  deriving DecidableEq, Repr

/-- § 53 Abs 1 Z 24 und 25: Darf dieses Fahrzeug die Straße oder den Fahrstreifen für Omnibusse benützen? Das bloße Queren ist nicht erfasst.
    * @key p53/abs1 -/
def Busspurnutzer.erlaubt : Busspurnutzer → Bool
  | .linienbus | .taxi | .krankentransport => true
  | .dienst d arbeitsfahrt => (d == .strassendienst || d == .muellabfuhr) && arbeitsfahrt
  | .andere tafel => tafel

/-- Warum jemand in einer Pannenbucht steht. -/
inductive Pannenbuchtgrund where
  | panneNotfallOderGefahr
  /-- Fahrzeug des Straßendienstes, der Straßenaufsicht oder des Pannendienstes. -/
  | dienstfahrzeug
  /-- Etwa Telefonieren oder Rast. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 53 Abs 1 Z 1c: Darf das Fahrzeug in der Pannenbucht abgestellt werden?
    * @key p53/abs1/satz2 -/
def Pannenbuchtgrund.erlaubt : Pannenbuchtgrund → Bool
  | .panneNotfallOderGefahr | .dienstfahrzeug => true
  | .andererGrund => false

/-- Ein Hinweiszeichen mit eigener Regel für den Ort der Aufstellung. -/
inductive Aufstellregel where
  /-- „Tunnel“ (Z 9g); `laengeM`: Länge des Tunnels. -/
  | tunnel (laengeM : Nat)
  /-- „Ortstafel“ (Z 17a); `verbaut`: Hier beginnt das verbaute Gebiet. `autobahn`: Autobahn, aber nicht das Ende einer Ausfahrtsstraße. -/
  | ortstafel (verbaut : Wertung) (autobahn : Bool)
  /-- „Gottesdienste“ (Z 3a); `ortsgebiet`: Die Stelle liegt im Ortsgebiet. -/
  | gottesdienste (ortsgebiet : Bool)
  /-- „Tankstelle“ oder „E-Ladestelle“ (Z 6, 6b): Abstand in Metern zum vorigen gleichen Zeichen in derselben Fahrtrichtung. -/
  | tankOderLadestelle (abstandM : Nat)
  /-- „Vorwegweiser“ (Z 13a, 14a): Abstand zur Kreuzung in Metern. -/
  | vorwegweiser (abstandM : Nat)
  /-- „Vorwegweiser Fahrradverkehr“ (Z 13e): Abstand zur Kreuzung in Metern. -/
  | vorwegweiserRad (abstandM : Nat)
  deriving DecidableEq, Repr

/-- § 53 Abs 1: Gehört das Zeichen hierher? Beim Tunnel heißt `ja`, dass es vorgeschrieben ist, und `nein` nur, dass es nicht vorgeschrieben ist; aufstellen darf man es trotzdem. Bei den anderen heißt `ja`, dass es hier stehen darf.
    * @key p53/abs1 -/
def Aufstellregel.richtig : Aufstellregel → Wertung
  | .tunnel laenge => ofBool (decide (500 < laenge))
  | .ortstafel verbaut autobahn => und verbaut (ofBool (!autobahn))
  | .gottesdienste ortsgebiet => ofBool ortsgebiet
  | .tankOderLadestelle m => ofBool (decide (1000 ≤ m))
  | .vorwegweiser m => ofBool (150 ≤ m && m ≤ 250)
  | .vorwegweiserRad m => ofBool (50 ≤ m && m ≤ 150)

/-- § 53 Abs 1 Z 10a: Muss man damit rechnen, dass die Straßenbahn bei „Gelb“ oder „Rot“ einbiegt? Nur auf geregelten Kreuzungen, wo das Zeichen am Draht der Oberleitung hängt, und nur in Richtung der Spitze.
    * @key p53/abs1 -/
def strassenbahnBiegtEin (zeichenAmDraht geregelteKreuzung inPfeilrichtung : Bool) : Bool := zeichenAmDraht && geregelteKreuzung && inPfeilrichtung

/-- Befund: Auf der Busspur dürfen Taxis fahren, das Müllauto nur auf Arbeitsfahrt und das Fahrrad nur, wenn die Tafel es sagt. -/
theorem busspur_beispiele :
    Busspurnutzer.linienbus.erlaubt = true ∧ Busspurnutzer.taxi.erlaubt = true ∧ Busspurnutzer.krankentransport.erlaubt = true ∧ (Busspurnutzer.dienst .muellabfuhr true).erlaubt = true ∧ (Busspurnutzer.dienst .strassendienst true).erlaubt = true ∧
    (Busspurnutzer.dienst .muellabfuhr false).erlaubt = false ∧ (Busspurnutzer.dienst .kanalwartung true).erlaubt = false ∧ (Busspurnutzer.andere true).erlaubt = true ∧ (Busspurnutzer.andere false).erlaubt = false ∧
    Pannenbuchtgrund.panneNotfallOderGefahr.erlaubt = true ∧ Pannenbuchtgrund.dienstfahrzeug.erlaubt = true ∧ Pannenbuchtgrund.andererGrund.erlaubt = false ∧
    strassenbahnBiegtEin true true true = true ∧ strassenbahnBiegtEin false true true = false ∧ strassenbahnBiegtEin true false true = false ∧ strassenbahnBiegtEin true true false = false := by
  decide

/-- Befund (Grenzen beidseitig): Die Tunneltafel ist bei mehr als 500 m Pflicht. Tankstellentafeln stehen mindestens 1000 m auseinander. -/
theorem hinweiszeichen_grenzen :
    (Aufstellregel.tunnel 501).richtig = ja ∧ (Aufstellregel.tunnel 500).richtig = nein ∧ (Aufstellregel.ortstafel ja false).richtig = ja ∧ (Aufstellregel.ortstafel ja true).richtig = nein ∧ (Aufstellregel.ortstafel nein false).richtig = nein ∧
    (Aufstellregel.gottesdienste true).richtig = ja ∧ (Aufstellregel.gottesdienste false).richtig = nein ∧ (Aufstellregel.tankOderLadestelle 1000).richtig = ja ∧ (Aufstellregel.tankOderLadestelle 999).richtig = nein ∧
    (Aufstellregel.vorwegweiser 150).richtig = ja ∧ (Aufstellregel.vorwegweiser 149).richtig = nein ∧ (Aufstellregel.vorwegweiser 250).richtig = ja ∧ (Aufstellregel.vorwegweiser 251).richtig = nein ∧
    (Aufstellregel.vorwegweiserRad 50).richtig = ja ∧ (Aufstellregel.vorwegweiserRad 49).richtig = nein ∧ (Aufstellregel.vorwegweiserRad 150).richtig = ja ∧ (Aufstellregel.vorwegweiserRad 151).richtig = nein := by
  decide

/-! ## Zusatztafeln (§ 54) -/

/-- § 54 Abs 1, 2 und 4: Ist die Zusatztafel zulässig? Sie muss das Zeichen erläutern, erweitern, einschränken oder sonst dem Verkehr dienen, leicht verständlich sein und darf nicht sagen, was ein anderes Verkehrszeichen ausdrücken kann.
    * @key p54/abs1
    * @key p54/abs2
    * @key p54/abs4 -/
def zusatztafelZulaessig (dientZeichenOderVerkehr leichtVerstaendlich anderesZeichenGenuegt : Wertung) : Wertung := und (und dientZeichenOderVerkehr leichtVerstaendlich) (nicht anderesZeichenGenuegt)

/-- Zustand der Fahrbahn. -/
inductive Fahrbahn where
  | trocken
  | nass
  | schneeOderEis
  deriving DecidableEq, Repr

/-- § 54 Abs 5 lit f und g: Gilt das Zeichen bei diesem Zustand der Fahrbahn? Die Schneetafel beschränkt es auf Schnee und Eis, die Nässetafel auf nasse Fahrbahn; sind beide da, auf beides.
    * @key p54/abs5 -/
def giltBeiFahrbahn (schneetafel naessetafel : Bool) (f : Fahrbahn) : Bool := (!schneetafel && !naessetafel) || (schneetafel && f == .schneeOderEis) || (naessetafel && f == .nass)

/-- Welche Zusatztafel den Fahrstreifen nennt. -/
inductive Fahrstreifentafel where
  | keine
  /-- lit k: Das Zeichen hängt über einem Fahrstreifen. -/
  | nurDieserFahrstreifen
  /-- lit l: Das Zeichen steht auf einer Verkehrsinsel oder einem Fahrbahnteiler. -/
  | linksDerInsel
  deriving DecidableEq, Repr

/-- § 54 Abs 5 lit k und l: Gilt das Zeichen für diesen Fahrstreifen? `aufDemFahrstreifen`: Der Lenker fährt auf dem Fahrstreifen unter dem Zeichen. `linksVorbei`: Er fährt links an der Insel vorbei.
    * @key p54/abs5 -/
def Fahrstreifentafel.gilt (t : Fahrstreifentafel) (aufDemFahrstreifen linksVorbei : Bool) : Bool :=
  match t with | .keine => true | .nurDieserFahrstreifen => aufDemFahrstreifen | .linksDerInsel => linksVorbei

/-- § 54 Abs 5 lit o: Gab es die Tafel, die eine automatische Zufahrtskontrolle anzeigt, an diesem Tag schon im Gesetz? Seit 1. Mai 2026. Lit n (Rechtsabbiegen mit dem Rad bei Rot) steht in `StVO.Lichtzeichen`. -/
def zufahrtskontrolleTafelBekannt (amTag : Datum) : Bool := (⟨2026, 5, 1⟩ : Datum).le amTag

/-- Befund (Stichtag beidseitig): Ein Tempolimit mit der Tafel für Nässe gilt nur auf nasser Fahrbahn. Die Tafel für die automatische Zufahrtskontrolle gibt es seit 1. Mai 2026. -/
theorem zusatztafel_wetter_beispiele :
    giltBeiFahrbahn false true .nass = true ∧ giltBeiFahrbahn false true .trocken = false ∧ giltBeiFahrbahn false true .schneeOderEis = false ∧ giltBeiFahrbahn true false .schneeOderEis = true ∧ giltBeiFahrbahn true false .nass = false ∧
    giltBeiFahrbahn true true .nass = true ∧ giltBeiFahrbahn true true .trocken = false ∧ giltBeiFahrbahn false false .trocken = true ∧
    Fahrstreifentafel.keine.gilt false false = true ∧ Fahrstreifentafel.nurDieserFahrstreifen.gilt true false = true ∧ Fahrstreifentafel.nurDieserFahrstreifen.gilt false true = false ∧ Fahrstreifentafel.linksDerInsel.gilt false true = true ∧
    Fahrstreifentafel.linksDerInsel.gilt true false = false ∧
    zusatztafelZulaessig ja ja nein = ja ∧ zusatztafelZulaessig nein ja nein = nein ∧ zusatztafelZulaessig ja nein nein = nein ∧ zusatztafelZulaessig ja ja ja = nein ∧
    zufahrtskontrolleTafelBekannt ⟨2026, 5, 1⟩ = true ∧ zufahrtskontrolleTafelBekannt ⟨2026, 4, 30⟩ = false := by
  decide

end AustrianLawLean.StVO.Verkehrszeichen
