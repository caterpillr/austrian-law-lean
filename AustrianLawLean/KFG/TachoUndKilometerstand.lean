import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KFG.Fahrzeugarten

/-!
# Tacho, Kilometerstand, Fahrtschreiber und Tempobegrenzer (§§ 24, 24a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 24 (`NOR40279607`), § 24a (`NOR40279582`). Was der Lenker mit dem Fahrtschreiber tun muss, steht in `KFG.Fahrtschreiber`.

* **Kilometerstand:** Zurückdrehen und jedes andere Verfälschen ist verboten. Wird ein elektronischer Zähler getauscht, ist der bisherige Stand einzustellen.
* **Tacho:** Pflicht bei Fahrzeugen über 40 km/h und bei jedem Moped.
* **Fahrtschreiber:** Pflicht bei Omnibussen und bei Lkw über 3.500 kg Eigengewicht. Er ist mindestens alle zwei Jahre zu prüfen, außerdem nach Einbau, Reparatur oder anderem Reifenumfang.
* **Tempobegrenzer:** Busse höchstens 100 km/h, Lkw über 3.500 kg Gesamtgewicht höchstens 90 km/h. Er darf nicht abschaltbar sein.
* **Bauern:** Fahrten für den eigenen Betrieb bis 100 km im Umkreis sind von den EU-Regeln für Lenkzeiten ganz ausgenommen.
* **Werkstätten** müssen die Prüfnachweise fünf Jahre aufheben.
* **Seit wann:** Die fünf Jahre für Prüfnachweise gelten seit 1. Dezember 2026. Die übrigen Regeln des § 24 galten auch am 30. November 2026 schon, die des § 24a auch am 29. Juli 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §24` 6 Treffer, `§24a` 0, OGH 2 und 0, VfGH 0, alle gelesen.

* **VwGH Ra 2020/02/0164, 12. 2. 2021** (`ECLI:AT:VWGH:2021:RA2020020164.L06`): Der Winterdienst ist nur von der Regel über Pausen befreit, nicht von den übrigen EU-Regeln.
* **OGH RS0065832, 21. 12. 1982** (`ECLI:AT:OGH0002:1982:RS0065832`): Der Fahrtschreiber soll zeigen, wie schnell jemand gefahren ist. Er schützt nicht einzelne Unfallopfer, auf die Vorschrift lässt sich also kein Schadenersatz stützen.

## Zweifel

* **Zweijahresfrist:** Das Gesetz sagt „mindestens einmal innerhalb von zwei Jahren seit der letzten Prüfung“. Das Modell rechnet den letzten Tag als denselben Kalendertag zwei Jahre später.
* **Prüfung nach Einbau, Reparatur oder anderem Reifenumfang:** Wie schnell sie sein muss, sagt § 24 Abs 4 nicht. Das Modell nimmt den Tag des Anlasses als letzten Tag, also ohne Aufschub.
* **Mechanischer Kilometerzähler:** Den Satz über das Einstellen beim Tausch hat nur der elektronische. Für mechanische gibt das Modell `offen` an; Verfälschen ist auch dort verboten.
* **Sonstige Ausnahmen der EU-Verordnung** (Art 3 der VO 561/2006) prüft das Modell nicht.

## Nicht modelliert

* @nicht-modelliert 10011384/p24/abs2/s1/satz2: Fahrtschreiber nur zur Kontrolle der Geschwindigkeit bei den ausgenommenen Fahrzeugen.
* @nicht-modelliert 10011384/p24/abs2/s1/satz3: Schaublatt ohne Namen in diesem Fall.
* @nicht-modelliert 10011384/p24/abs2a: Kontrollgerät im Linienverkehr mit Bussen und Erleichterungen im Ortslinienverkehr.
* @nicht-modelliert 10011384/p24/abs3: Der Minister entscheidet über EU-Bauartgenehmigungen für Kontrollgeräte.
* @nicht-modelliert 10011384/p24/abs4/satz4: Weitergabe der gespeicherten Daten.
* @nicht-modelliert 10011384/p24/abs4/satz5: Nachweis bei der Überprüfung oder Begutachtung.
* @nicht-modelliert 10011384/p24/abs4/satz6: Verweis auf §§ 57 und 57a.
* @nicht-modelliert 10011384/p24/abs5: Ermächtigung von Prüfstellen und ihre Plomben.
* @nicht-modelliert 10011384/p24/abs5a: Kontrolle der Prüfstellen durch den Landeshauptmann.
* @nicht-modelliert 10011384/p24/abs5b/satz2: Welche Daten der Prüfnachweis enthalten darf.
* @nicht-modelliert 10011384/p24/abs5b/z1: Name des Zulassungsbesitzers als solches Datum.
* @nicht-modelliert 10011384/p24/abs5b/z2: Kennzeichen und Fahrgestellnummer als solche Daten.
* @nicht-modelliert 10011384/p24/abs5b/z3: Name der Prüfstelle als solches Datum.
* @nicht-modelliert 10011384/p24/abs5b/z4: Nummer der Werkstattkarte als solches Datum.
* @nicht-modelliert 10011384/p24/abs5b/z5: Name des Prüfers als solches Datum.
* @nicht-modelliert 10011384/p24/abs5b/s1: Zugang des Landeshauptmanns zu den Daten.
* @nicht-modelliert 10011384/p24/abs6/satz3: Gegenstände, die wie Plomben aussehen, sind verboten.
* @nicht-modelliert 10011384/p24/abs7: Dieselben Regeln für Kontrollgeräte und Umfang alter Ermächtigungen.
* @nicht-modelliert 10011384/p24/abs8: Antrag und Ausstellung von Werkstattkarten.
* @nicht-modelliert 10011384/p24/abs9: Sorgfalt mit Werkstattkarte und PIN.
* @nicht-modelliert 10011384/p24/abs10/satz1: Einziehen der Werkstattkarte.
* @nicht-modelliert 10011384/p24/abs10/satz2: Rückgabe beim Ausscheiden des Mitarbeiters.
* @nicht-modelliert 10011384/p24/abs10/satz3: Rückgabe bei geänderten Daten.
* @nicht-modelliert 10011384/p24/abs10/satz4: Eintrag im Register.
* @nicht-modelliert 10011384/p24/abs11/satz3: Anmerkung des RIS.
* @nicht-modelliert 10011384/p24a/abs2/satz1: Einleitung der Ausnahmen.
* @nicht-modelliert 10011384/p24a/abs4: Der Begrenzer gilt als Teil der Fahrtschreiberanlage.
* @nicht-modelliert 10011384/p24a/abs5: Ermächtigung zur Prüfung von Begrenzern.
* @nicht-modelliert 10011384/p24a/abs6: Nachträglicher Einbau durch ermächtigte Stellen.
* @nicht-modelliert 10011384/p24a/abs6a: Widerruf und Kontrolle dieser Ermächtigungen.
* @nicht-modelliert 10011384/p24a/abs7: Ermächtigung für eine Verordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 24, 24a KFG: Kilometerstand nicht verfälschen, Tacho, Fahrtschreiber samt Prüfung alle zwei Jahre, Ausnahmen von den Lenkzeiten, Tempobegrenzer 90 und 100 km/h | `kilometerstand_verfaelschen`, `tacho_pflicht`, `fahrtschreiber_pruefung`, `tempobegrenzer`

namespace AustrianLawLean.KFG.TachoUndKilometerstand

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)
open Fahrzeugarten (KlasseM KlasseN)

/-! ### Tacho und Kilometerzähler -/

/-- § 24 Abs 1: Braucht das Fahrzeug einen Tacho? Über 40 km/h Bauartgeschwindigkeit und jedes Moped.
    * @key 10011384/p24/abs1 -/
def tachoPflicht (kmh : Nat) (moped : Bool) : Bool := moped || decide (40 < kmh)

/-- Was am Kilometerzähler geschieht. -/
inductive Eingriff where
  /-- Zurückdrehen oder anders verfälschen. -/
  | verfaelschen
  /-- Reparieren oder tauschen; danach zeigt er `neu` statt des bisherigen Stands `bisher`. -/
  | reparaturOderTausch (elektronisch : Bool) (bisher neu : Nat)
  deriving DecidableEq, Repr

/-- § 24 Abs 11: Ist der Eingriff am Kilometerzähler erlaubt? Verfälschen nie. Nach Tausch oder Reparatur eines elektronischen Zählers muss er den bisherigen Stand zeigen.
    * @key 10011384/p24/abs11/satz1
    * @key 10011384/p24/abs11/satz2 -/
def eingriffErlaubt : Eingriff → Wertung
  | .verfaelschen => .nein
  | .reparaturOderTausch elektronisch bisher neu => if neu == bisher then .ja else if elektronisch then .nein else .offen

/-! ### Fahrtschreiber -/

/-- Fahrzeug, soweit es für den Fahrtschreiber zählt. -/
inductive Fahrzeug where
  | omnibus
  /-- Lkw oder Sattelzugfahrzeug mit Eigengewicht in kg. -/
  | lkw (eigengewicht : Nat)
  | anderes
  deriving DecidableEq, Repr

/-- § 24 Abs 2: Muss ein Fahrtschreiber (oder das EU-Kontrollgerät) eingebaut sein? `ausgenommen`: Fahrzeug von Polizei, Bundesheer oder Feuerwehr nach Z 1 bis 3.
    * @key 10011384/p24/abs2/satz1
    * @key 10011384/p24/abs2/z1
    * @key 10011384/p24/abs2/z2
    * @key 10011384/p24/abs2/z3
    * @key 10011384/p24/abs2/s1/satz1 -/
def fahrtschreiberPflicht (f : Fahrzeug) (ausgenommen : Bool) : Bool := !ausgenommen && (match f with | .omnibus => true | .lkw e => decide (3500 < e) | .anderes => false)

/-- § 24 Abs 4: Bis wann ist der Fahrtschreiber zu prüfen? Binnen zwei Jahren ab der letzten Prüfung, nach Einbau, Reparatur oder anderem Reifenumfang (`anlass`) erneut. Liegt ein Anlass nach der letzten Prüfung, zählt der frühere der beiden Tage; eine schon versäumte Frist verschiebt er nicht. Ein Anlass bis zum Tag der letzten Prüfung ist mit ihr erledigt.
    * @key 10011384/p24/abs4/satz1
    * @key 10011384/p24/abs4/satz2 -/
def pruefungBis (letzte : Datum) (anlass : Option Datum) : Datum :=
  match anlass with
  | none => letzte.plusJahre 2
  | some a => if letzte.lt a && a.lt (letzte.plusJahre 2) then a else letzte.plusJahre 2

/-- § 24 Abs 4 Satz 3 und Abs 10 Satz 5: Bis wann sind gesicherte Daten des Kontrollgeräts oder der Werkstattkarte mindestens aufzuheben? Zwei Jahre.
    * @key 10011384/p24/abs4/satz3
    * @key 10011384/p24/abs10/satz5 -/
def geraetedatenBis (gespeichert : Datum) : Datum := gespeichert.plusJahre 2

/-- Seit diesem Tag gilt die Aufbewahrung der Prüfnachweise. -/
def pruefnachweisNeu : Datum := ⟨2026, 12, 1⟩

/-- § 24 Abs 5b Satz 1 (seit 1. Dezember 2026): Bis wann muss die Prüfstelle den Prüfnachweis aufheben? Fünf Jahre. Für Prüfungen davor enthält dieser Absatz keine Angabe.
    * @key 10011384/p24/abs5b/satz1 -/
def pruefnachweisBis (pruefung : Datum) : Option Datum := if pruefnachweisNeu.le pruefung then some (pruefung.plusJahre 5) else none

/-- § 24 Abs 6: Wer darf die Plombe öffnen? Nur die Behörde und berechtigte Prüfer bei der Arbeit an der Anlage.
    * @key 10011384/p24/abs6/satz1
    * @key 10011384/p24/abs6/satz2 -/
def plombeOeffnen (behoerdeOderPruefer beiArbeitAnAnlage : Bool) : Bool := behoerdeOderPruefer && beiArbeitAnAnlage

/-! ### Ausnahmen von den EU-Regeln für Lenkzeiten (Abs 2b) -/

/-- Fahrten, die Österreich von den EU-Verordnungen 561/2006 und 165/2014 freistellt. -/
inductive Einsatz where
  /-- Z 1 lit a: Fahrzeug einer Behörde ohne Wettbewerb mit Unternehmen. -/
  | behoerde
  /-- Z 1 lit b: Güter des eigenen land- oder forstwirtschaftlichen Betriebs. Umkreis in km. -/
  | eigenerBetriebLandwirtschaft (km : Nat)
  /-- Z 1 lit c: Traktor bei der Land- oder Forstarbeit. Umkreis in km. -/
  | traktor (km : Nat)
  /-- Z 1 lit d: Straßenbauamt mit eigenem Personal. -/
  | strassenbauamt
  /-- Z 1 lit e: Zirkus oder Schausteller. -/
  | zirkus
  /-- Z 1 lit f: Projektfahrzeug für den Unterricht im Stand. -/
  | lehrprojekt
  /-- Z 1 lit g: nur auf Straßen in Hafen oder Umschlagplatz. -/
  | gueterverteilzentrum
  /-- Z 1 lit h: lebende Tiere vom Betrieb zu lokalen Märkten und zurück und von den Märkten zu lokalen Schlachthäusern. Die Fahrt direkt vom Betrieb zum Schlachthaus nennt das Gesetz nicht. Umkreis in km. -/
  | tiertransport (km : Nat)
  /-- Z 1 lit i: nicht gewerbliche Fahrt mit so vielen Sitzen. -/
  | vereinsbus (sitze : Nat)
  /-- Z 1 lit j: Elektro-Lkw: höchstes zulässiges Gesamtgewicht in kg, Umkreis in km. -/
  | elektroLkw (kg km : Nat)
  /-- Z 2: Kanal, Wasser, Strom, Gas, Telefon, Rundfunk. `haupttaetigkeit`: Der Mitarbeiter ist vor allem Lenker. -/
  | versorgung (haupttaetigkeit : Bool)
  /-- Z 3: Rohmilch, Geldtransport, Müllabfuhr, Winterdienst durch den Straßenerhalter oder in seinem Auftrag, Transportbeton. -/
  | milchGeldMuellWinterBeton
  | anderer
  deriving DecidableEq, Repr

/-- Wie weit die Fahrt freigestellt ist. -/
inductive Freistellung where
  | ganz
  /-- Nur von der Regel über Pausen (Art 7 der VO 561/2006). -/
  | nurPausen
  | keine
  deriving DecidableEq, Repr

/-- § 24 Abs 2b: Ist die Fahrt von den EU-Regeln für Lenk- und Ruhezeiten freigestellt? Ausnahmen, die schon in der EU-Verordnung selbst stehen, prüft das Modell nicht.
    * @key 10011384/p24/abs2b/satz1
    * @key 10011384/p24/abs2b/z1/satz1
    * @key 10011384/p24/abs2b/z1/lita
    * @key 10011384/p24/abs2b/z1/litb
    * @key 10011384/p24/abs2b/z1/litc
    * @key 10011384/p24/abs2b/z1/litd
    * @key 10011384/p24/abs2b/z1/lite
    * @key 10011384/p24/abs2b/z1/litf
    * @key 10011384/p24/abs2b/z1/litg
    * @key 10011384/p24/abs2b/z1/lith
    * @key 10011384/p24/abs2b/z1/liti
    * @key 10011384/p24/abs2b/z1/litj
    * @key 10011384/p24/abs2b/z2
    * @key 10011384/p24/abs2b/z3/satz1
    * @key 10011384/p24/abs2b/z3/lita
    * @key 10011384/p24/abs2b/z3/litb
    * @key 10011384/p24/abs2b/z3/litc
    * @key 10011384/p24/abs2b/z3/litd
    * @key 10011384/p24/abs2b/z3/lite -/
def freigestellt : Einsatz → Freistellung
  | .behoerde | .strassenbauamt | .zirkus | .lehrprojekt | .gueterverteilzentrum => .ganz
  | .eigenerBetriebLandwirtschaft km | .traktor km | .tiertransport km => if km ≤ 100 then .ganz else .keine
  | .vereinsbus s => if 10 ≤ s && s ≤ 17 then .ganz else .keine
  | .elektroLkw kg km => if kg ≤ 4250 && km ≤ 100 then .ganz else .keine
  | .versorgung h => if h then .keine else .ganz
  | .milchGeldMuellWinterBeton => .nurPausen
  | .anderer => .keine

/-! ### Tempobegrenzer (§ 24a) -/

/-- Bus oder Lkw für den Tempobegrenzer. -/
inductive Schwerfahrzeug where
  | person (k : KlasseM)
  | gueter (k : KlasseN)
  deriving DecidableEq, Repr

/-- Sonderfälle ohne Tempobegrenzer (§ 24a Abs 2 lit a bis e). -/
inductive Sonderfall where
  | keiner
  | heer
  | sicherheitsdienstOderFinanz
  | feuerwehrOderBlaulicht
  | versuch
  | dienstNurImOrtsgebiet
  deriving DecidableEq, Repr

/-- § 24a Abs 1 und 2: Auf welche Geschwindigkeit ist der Tempobegrenzer höchstens einzustellen? `none`: Es ist keiner vorgeschrieben. Busse 100 km/h, Lkw über 3.500 kg 90 km/h. Fahrzeuge, die von sich aus nicht schneller sind, brauchen keinen.
    * @key 10011384/p24a/abs1/satz1
    * @key 10011384/p24a/abs1/satz2
    * @key 10011384/p24a/abs1/satz3
    * @key 10011384/p24a/abs2/lita
    * @key 10011384/p24a/abs2/litb
    * @key 10011384/p24a/abs2/litc
    * @key 10011384/p24a/abs2/litd
    * @key 10011384/p24a/abs2/lite
    * @key 10011384/p24a/abs2/litf
    * @key 10011384/p24a/abs2/litg -/
def begrenzerKmh (f : Schwerfahrzeug) (bauartKmh : Nat) (s : Sonderfall) : Option Nat :=
  if s != .keiner then none else
  match f with
  | .person .m1 | .gueter .n1 => none
  | .person _ => if bauartKmh ≤ 100 then none else some 100
  | .gueter _ => if bauartKmh ≤ 90 then none else some 90

/-- § 24a Abs 3: Ist der Begrenzer vorschriftsgemäß? Nicht abschaltbar, gegen Abnützung und Eingriffe geschützt und ohne Einfluss auf die Betriebsbremse.
    * @key 10011384/p24a/abs3/satz1
    * @key 10011384/p24a/abs3/satz2 -/
def begrenzerRichtig (abschaltbar geschuetzt beeinflusstBremse : Bool) : Bool := !abschaltbar && geschuetzt && !beeinflusstBremse

/-! ### Sätze -/

/-- **Kilometerstand:** Verfälschen ist immer verboten. Nach dem Tausch muss der bisherige Stand wieder da sein, auch ein höherer ist falsch. -/
theorem kilometerstand_verfaelschen :
    eingriffErlaubt .verfaelschen = .nein ∧ eingriffErlaubt (.reparaturOderTausch true 184000 184000) = .ja ∧ eingriffErlaubt (.reparaturOderTausch true 184000 0) = .nein ∧ eingriffErlaubt (.reparaturOderTausch true 184000 190000) = .nein ∧ eingriffErlaubt (.reparaturOderTausch false 184000 0) = .offen := by decide

/-- **Tacho:** über 40 km/h und an jedem Moped. -/
theorem tacho_pflicht : tachoPflicht 40 false = false ∧ tachoPflicht 41 false = true ∧ tachoPflicht 25 true = true := by decide

/-- **Fahrtschreiber:** im Bus immer, im Lkw über 3.500 kg Eigengewicht. Prüfung alle zwei Jahre und nach einer Reparatur erneut. Wer die zwei Jahre versäumt hat, gewinnt durch eine spätere Reparatur keine Zeit. -/
theorem fahrtschreiber_pruefung :
    fahrtschreiberPflicht .omnibus false = true ∧ fahrtschreiberPflicht (.lkw 3501) false = true ∧ fahrtschreiberPflicht (.lkw 3500) false = false ∧ fahrtschreiberPflicht .anderes false = false ∧ fahrtschreiberPflicht .omnibus true = false ∧
    pruefungBis ⟨2025, 3, 10⟩ none = ⟨2027, 3, 10⟩ ∧ pruefungBis ⟨2025, 3, 10⟩ (some ⟨2026, 1, 5⟩) = ⟨2026, 1, 5⟩ ∧ pruefungBis ⟨2025, 3, 10⟩ (some ⟨2026, 10, 1⟩) = ⟨2026, 10, 1⟩ ∧ pruefungBis ⟨2025, 3, 10⟩ (some ⟨2027, 10, 1⟩) = ⟨2027, 3, 10⟩ ∧ pruefungBis ⟨2020, 1, 1⟩ (some ⟨2026, 5, 5⟩) = ⟨2022, 1, 1⟩ ∧ pruefungBis ⟨2025, 3, 10⟩ (some ⟨2025, 3, 10⟩) = ⟨2027, 3, 10⟩ ∧ pruefungBis ⟨2025, 3, 10⟩ (some ⟨2025, 3, 11⟩) = ⟨2025, 3, 11⟩ ∧ pruefungBis ⟨2025, 3, 10⟩ (some ⟨2024, 6, 1⟩) = ⟨2027, 3, 10⟩ ∧ plombeOeffnen true true = true ∧ plombeOeffnen true false = false ∧ plombeOeffnen false true = false := by decide +kernel

/-- **Aufbewahren:** Gerätedaten zwei Jahre, Prüfnachweise seit 1. Dezember 2026 fünf Jahre. -/
theorem fahrtschreiber_aufbewahrung :
    geraetedatenBis ⟨2026, 12, 15⟩ = ⟨2028, 12, 15⟩ ∧ pruefnachweisBis ⟨2026, 12, 1⟩ = some ⟨2031, 12, 1⟩ ∧ pruefnachweisBis ⟨2026, 11, 30⟩ = none := by decide +kernel

/-- **Lenkzeiten:** Bauern bis 100 km, Vereinsbusse mit 10 bis 17 Sitzen und E-Lkw bis 4.250 kg sind ganz frei. Winterdienst, Milch und Müllabfuhr nur von den Pausen. -/
theorem lenkzeiten_freistellung :
    freigestellt (.eigenerBetriebLandwirtschaft 100) = .ganz ∧ freigestellt (.eigenerBetriebLandwirtschaft 101) = .keine ∧ freigestellt (.traktor 100) = .ganz ∧ freigestellt (.tiertransport 101) = .keine ∧
    freigestellt (.vereinsbus 10) = .ganz ∧ freigestellt (.vereinsbus 17) = .ganz ∧ freigestellt (.vereinsbus 9) = .keine ∧ freigestellt (.vereinsbus 18) = .keine ∧ freigestellt (.elektroLkw 4250 100) = .ganz ∧ freigestellt (.elektroLkw 4251 100) = .keine ∧ freigestellt (.elektroLkw 4250 101) = .keine ∧
    freigestellt (.versorgung false) = .ganz ∧ freigestellt (.versorgung true) = .keine ∧ freigestellt .milchGeldMuellWinterBeton = .nurPausen ∧ freigestellt .anderer = .keine ∧ [Einsatz.behoerde, .strassenbauamt, .zirkus, .lehrprojekt, .gueterverteilzentrum].all (fun e => freigestellt e == .ganz) = true := by decide

/-- **Tempobegrenzer:** Bus 100, Lkw über 3.500 kg 90 km/h. Feuerwehr und Heer brauchen keinen. -/
theorem tempobegrenzer :
    begrenzerKmh (.person .m3) 120 .keiner = some 100 ∧ begrenzerKmh (.person .m2) 101 .keiner = some 100 ∧ begrenzerKmh (.person .m2) 100 .keiner = none ∧ begrenzerKmh (.gueter .n2) 91 .keiner = some 90 ∧ begrenzerKmh (.gueter .n3) 90 .keiner = none ∧
    begrenzerKmh (.gueter .n1) 160 .keiner = none ∧ begrenzerKmh (.person .m1) 200 .keiner = none ∧ [Sonderfall.heer, .sicherheitsdienstOderFinanz, .feuerwehrOderBlaulicht, .versuch, .dienstNurImOrtsgebiet].all (fun s => begrenzerKmh (.gueter .n3) 120 s == none) = true ∧
    begrenzerRichtig false true false = true ∧ begrenzerRichtig true true false = false ∧ begrenzerRichtig false false false = false ∧ begrenzerRichtig false true true = false := by decide

end AustrianLawLean.KFG.TachoUndKilometerstand
