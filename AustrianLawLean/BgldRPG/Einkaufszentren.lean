import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Supermärkte und Einkaufszentren (§§ 22b, 22c Bgld. RPG 2019)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der am 31. Dezember 2026 geltenden Fassung, CC BY 4.0. Burgenländisches Raumplanungsgesetz 2019,
Gesetzesnummer `20001224`: § 22b (`LBG40027600`, seit 7. Jänner 2025, davor `LBG40027526` seit 20. Dezember 2024), § 22c
(`LBG40027527`, seit 20. Dezember 2024).

Zitate (wörtlich):
* **§ 22b Abs 2 Satz 1:** „Supermärkte sind Handelsbetriebe für Lebensmittel und andere Waren des täglichen Bedarfs mit einer Verkaufsfläche von 80 m² bis zu 500 m².“
* **§ 22b Abs 2 Z 1, 2:** „ab 500 m², Güter verschiedener Warengruppen oder“ und „ab 500 m², Lebensmittel und andere Waren des täglichen Bedarfes“
* **§ 22b Abs 6 Satz 2:** „Die Verkaufsfläche des bestehenden Supermarkts kann um die Fläche des zusätzlich betriebenen Supermarkts, jedoch maximal um 300 m², erweitert werden.“
* **§ 22b Abs 7 Z 2 lit. b bis d:** „je fünf Parkplätze ist mindestens ein Baum zu pflanzen und dauerhaft zu erhalten“, „die Zahl der oberirdischen Stellplätze ist mit maximal einem Stellplatz je 30 m² Verkaufsfläche zu begrenzen“ und „zehn Prozent der Stellplätze für PKW und Fahrräder, jedoch jeweils mindestens zwei, sind als E-Ladestellen auszuführen“
* **§ 22b Abs 14 Z 1, 2:** „das Bauvorhaben nicht binnen zwei Jahren nach Rechtskraft der Bewilligung begonnen wird oder“ und „das Vorhaben nicht innerhalb von fünf Jahren nach Beginn der Durchführung fertiggestellt wird.“

## Geltungsbeginn

§ 22b Abs 6a und damit die heutige Fassung gelten seit 7. Jänner 2025 (§ 59 Abs 14 Z 1 lit b), § 22c seit 20. Dezember 2024
(§ 59 Abs 13). `pruefeArt` und `strafe` nehmen einen Stichtag und antworten davor `none`; die Fristen des Abs 14 sind für
Bewilligungen mit Rechtskraft vor dem 20. Dezember 2024 `offen`. Die übrigen Funktionen beschreiben den Text der Fassung seit
7. Jänner 2025 und setzen ein Verfahren nach dieser Fassung voraus. Die Fassung vom 20. Dezember 2024 bis 6. Jänner 2025 (ohne
Abs 6a) und der frühere § 37 sind nicht modelliert. § 56 Abs 14: Für Verfahren, die bis 30. Juni 2023 anhängig gemacht wurden und für die
erhebliche Investitionen getätigt waren, gilt der frühere § 37 weiter; `pruefeArt` nimmt das als Eingabe `altverfahren`.

## Rechtsprechung

Im RIS (nächtliche Sammlung, 31. Dezember 2026) nur Rechtssätze zum Gesetz von 1969, keine zu §§ 22b, 22c.

## Befunde

* **Genau 500 m² sind beides (`genau500_beides`):** Ein Supermarkt reicht „bis zu 500 m²“, ein Einkaufszentrum für Waren des
  täglichen Bedarfs beginnt „ab 500 m²“. Bei genau 500 m² (und überörtlicher Bestimmung) treffen beide Begriffe zu; das Modell
  nennt beide.
* **Fristende am Wochenende (`baubeginn_wochenende`):** Ob sich die Fristen des Abs 14 von einem freien Tag auf den nächsten Werktag
  verschieben, sagt der Text nicht (Lesart § 903 Satz 3 ABGB gegen keine Verschiebung); dazwischen antwortet das Modell `offen`.

## Annahmen (Lesarten)

(0) Abs 14 Schlusssatz ‚Unterbrechung‘: nach der Entscheidung neue Frist oder Rest, beide Lesarten; nur Übereinstimmung entscheidet. (1) ‚je fünf Parkplätze‘: ein Baum je volle fünf Plätze ist sicher verlangt, für den Rest offen. (2) ‚zehn Prozent, mindestens zwei‘:
aufgerundet. (3) ‚je 30 m² Verkaufsfläche‘: höchstens ein Stellplatz je volle 30 m², ein angefangener Rest zählt nicht. (4) ‚je 50 m²
mindestens zwei‘ Fahrradplätze: je volle 50 m² zwei sicher verlangt, für den Rest offen. (5) Flächen in dm². (6) Abs 9 zweiter
Halbsatz (Abs 7 Z 1 bis 4 nicht anzuwenden) gilt für jeden Supermarkt mit 80 bis 300 m², nicht nur im Einzelfall des ersten
Halbsatzes. (7) Die sechs Wochen des Abs 13 sind eine Frist nach § 33 Abs 2 AVG.

## Nicht modelliert

Die Verkaufsfläche und die Zusammenrechnung mehrerer Gebäude zu einem Einkaufszentrum (Abs 3; `flaecheDm2` ist die so ermittelte
Fläche), die Ausnahme von der Ortskernlage bei Nutzung eines Leerstands (Abs 6a: `ortskernlage = .nein` ist deshalb allein noch kein
Hindernis), die Ziele (Abs 1), die Verordnung über die Standortorte (Abs 4, die „Orte“ sind Eingabe `Zentrum`), Klimaschutz, Oberflächen,
Dach-Photovoltaik und Ortsbild (Abs 7 Z 2 lit. a, e, f, Z 3 bis 6), Nachnutzung und Bankgarantie (Abs 8), Unterlagen (Abs 10),
die Prüfung der Wertungen in Abs 11 (Verkehr, Ortsbild, Energie, § 28 Abs 3; nur ihre Verknüpfung), Parteistellung (Abs 12), Verwaltungsstrafe nach § 22c Z 3 (Seveso).
-/

-- Modultabelle: Supermarkt und Einkaufszentrum (§§ 22b, 22c Bgld. RPG 2019): Begriffe 80 bis 500 m², Ortskernlage, Stellplätze, Flächengrenzen, Erlöschen, Strafe | `genau500_beides`, `baubeginn_wochenende`

namespace AustrianLawLean.BgldRPG.Einkaufszentren

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der erste Tag der Fassung LGBl. Nr. 108/2024. -/
def geltungsbeginn : Datum := ⟨2025, 1, 7⟩

/-! ## Begriffe (Abs 2) -/

/-- Welche Begriffe des Abs 2 treffen zu? -/
structure Art where
  supermarkt : Wertung
  einkaufszentrum : Wertung
  deriving DecidableEq, Repr

/-- Abs 2: Supermarkt (täglicher Bedarf, 80 bis 500 m²), Einkaufszentrum (überörtlicher Bedarf, ab 500 m², verschiedene Warengruppen
    oder täglicher Bedarf). `none` vor dem 7. Jänner 2025 oder für Altverfahren nach § 56 Abs 14.
    @key 20001224/p22b/abs2
    @nicht-modelliert 20001224/p22b/abs1: Ziele ohne eigene Rechtsfolge.
    @nicht-modelliert 20001224/p22b/abs3: Verkaufsfläche und Zusammenrechnung; die Fläche ist Eingabe.
    @nicht-modelliert 20001224/p22b/abs4: Standortorte durch Verordnung; Eingabe `Zentrum`.
    @nicht-modelliert 20001224/p22b/abs6a: Ausnahme von der Ortskernlage bei Leerstand (Wertungen).
    @nicht-modelliert 20001224/p22b/abs8: Nachnutzung und Bankgarantie.
    @nicht-modelliert 20001224/p22b/abs10: Bewilligungspflicht und Unterlagen.
    @nicht-modelliert 20001224/p22b/abs12: Parteistellung.
    @nicht-modelliert 20001224/p22b/abs7/satz1, 20001224/p22b/abs7/z2/satz1, 20001224/p22b/abs7/z2/satz2: Einleitende Sätze; die Kriterien stehen in den einzelnen Stellen.
    @nicht-modelliert 20001224/p22b/abs7/z2/lita, 20001224/p22b/abs7/z2/lite, 20001224/p22b/abs7/z2/litf: Gestaltung ohne Zahl (Versickerung, Vorrang für Fuß und Rad, Anbindung); Prüfung im Einzelfall.
    @nicht-modelliert 20001224/p22b/abs7/z4, 20001224/p22b/abs7/z5, 20001224/p22b/abs7/z6: Ortsbild, Mehrfachnutzung der Parkplätze und Niedrigstenergie-Standard ohne eigene Rechnung; Eingabe `ortsbild`. -/
def pruefeArt (stichtag : Datum) (altverfahren : Bool) (flaecheDm2 : Nat) (taeglicherBedarf verschiedeneWarengruppen : Bool)
    (ueberoertlich : Wertung) : Option Art :=
  if Datum.lt stichtag geltungsbeginn || altverfahren then none
  else
    some {
      supermarkt := if taeglicherBedarf && decide (8000 ≤ flaecheDm2) && decide (flaecheDm2 ≤ 50000) then .ja else .nein
      einkaufszentrum :=
        Wertung.und (if decide (50000 ≤ flaecheDm2) && (verschiedeneWarengruppen || taeglicherBedarf) then .ja else .nein) ueberoertlich }

/-! ## Ortskernlage (Abs 5, 9) -/

/-- Die zentrumsbildenden Einrichtungen des Abs 5 Z 3. -/
inductive Einrichtung where
  | gemeindeamt | kirche | schule | kindergarten | gastronomie | arzt
  deriving DecidableEq, Repr

/-- Alle sechs Arten. -/
def alleEinrichtungen : List Einrichtung := [.gemeindeamt, .kirche, .schule, .kindergarten, .gastronomie, .arzt]

/-- Wie viele verschiedene Arten liegen höchstens `500` m entfernt (Grundgrenze zu Grundgrenze)? -/
def artenIn500 (l : List (Einrichtung × Nat)) : Nat :=
  (alleEinrichtungen.filter fun e => l.any fun x => x.1 == e && decide (x.2 ≤ 500)).length

/-- Die Angaben zum Standort. -/
structure Standort where
  /-- Ist in einem verordneten örtlichen Entwicklungskonzept ein Ortskern abgegrenzt? -/
  ortskernAbgegrenzt : Bool
  /-- Liegt der Standort in diesem Ortskern? (nur bei Abgrenzung maßgeblich) -/
  imOrtskern : Bool
  /-- Wie viele der vier Seiten sind von ortskernrelevanten Widmungen (BW, BD, BG, BM, BfW) umgeben? -/
  seitenUmgeben : Nat
  /-- An wie vielen Seiten steht in diesen Widmungen ein Hauptgebäude? -/
  seitenMitHauptgebaeude : Nat
  einrichtungen : List (Einrichtung × Nat)
  /-- Z 4: charakteristisches Ortszentrum (Wertung). -/
  charakteristischesZentrum : Wertung

/-- Abs 5: Ortskernlage. Mit abgegrenztem Ortskern entscheidet dieser, sonst müssen alle vier Kriterien erfüllt sein.
    @key 20001224/p22b/abs5 -/
def ortskernlage (s : Standort) : Wertung :=
  if s.ortskernAbgegrenzt then (if s.imOrtskern then .ja else .nein)
  else Wertung.und (if decide (s.seitenUmgeben = 4) && decide (3 ≤ s.seitenMitHauptgebaeude) && decide (3 ≤ artenIn500 s.einrichtungen)
      then .ja else .nein) s.charakteristischesZentrum

/-- Abs 9: Für Supermärkte mit 80 bis 300 m² kann in berücksichtigungswürdigen Einzelfällen von Entfernung und drei Einrichtungen
    (Abs 5 Z 3) abgesehen werden. `ausnahme` ist die Ermessensentscheidung.
    @key 20001224/p22b/abs9 -/
def ortskernlageKlein (s : Standort) (supermarkt : Bool) (flaecheDm2 : Nat) (ausnahme : Wertung) : Wertung :=
  if s.ortskernAbgegrenzt then ortskernlage s
  else
    let ohneZ3 : Wertung := Wertung.und (if decide (s.seitenUmgeben = 4) && decide (3 ≤ s.seitenMitHauptgebaeude) then .ja else .nein)
      s.charakteristischesZentrum
    let kleinerMarkt : Wertung := if supermarkt && decide (8000 ≤ flaecheDm2) && decide (flaecheDm2 ≤ 30000) then .ja else .nein
    Wertung.oder (ortskernlage s) (Wertung.und kleinerMarkt (Wertung.und ausnahme ohneZ3))

/-- Abs 6: höchste Erweiterung eines bestehenden Supermarkts außerhalb der Ortskernlage, wenn zugleich ein neuer in
    Ortskernlage betrieben wird: dessen Verkaufsfläche, höchstens 300 m². `none`, wenn kein zusätzlicher Markt betrieben wird.
    @key 20001224/p22b/abs6/satz2 -/
def erweiterungMaxDm2 (zusatzFlaecheDm2 : Option Nat) : Option Nat :=
  zusatzFlaecheDm2.map fun f => min f 30000

/-- Abs 6 Satz 1 und 3: Eine wesentliche Erweiterung oder Änderung eines Supermarkts außerhalb der Ortskernlage ist ausnahmsweise
    zulässig, wenn gleichzeitig ein Supermarkt in Ortskernlage errichtet oder ein Gebäude als Supermarkt genutzt wird und der Betrieb
    des zusätzlichen Markts langfristig gesichert ist. `neuerMarkt`: es geschieht gleichzeitig (Tatsache); `inOrtskern`: der neue
    Standort liegt in Ortskernlage; `gesichert`: langfristig sichergestellt (Wertung).
    @key 20001224/p22b/abs6/satz1, 20001224/p22b/abs6/satz3 -/
def erweiterungAusnahme (neuerMarkt : Bool) (inOrtskern gesichert : Wertung) : Wertung :=
  Wertung.und (if neuerMarkt then .ja else .nein) (Wertung.und inOrtskern gesichert)

/-! ## Gestaltungskriterien (Abs 7) -/

/-- Abs 9: Für Supermärkte mit 80 bis 300 m² sind die Regelungen des Abs 7 Z 1 bis 4 nicht anzuwenden.
    @key 20001224/p22b/abs9 -/
def kleinerSupermarkt (supermarkt : Bool) (flaecheDm2 : Nat) : Bool :=
  supermarkt && decide (8000 ≤ flaecheDm2) && decide (flaecheDm2 ≤ 30000)

/-- Abs 7 Z 2 lit. c: höchstens ein oberirdischer Stellplatz je volle 30 m² Verkaufsfläche. `none`: Z 2 gilt nicht (Abs 9).
    @key 20001224/p22b/abs7/z2/litc -/
def stellplaetzeMax (supermarkt : Bool) (flaecheDm2 : Nat) : Option Nat :=
  if kleinerSupermarkt supermarkt flaecheDm2 then none else some (flaecheDm2 / 3000)

/-- Abs 7 Z 2 lit. b: je fünf Parkplätze mindestens ein Baum. `ja` ab einem je angefangene fünf, `nein` unter einem je volle fünf,
    dazwischen `offen`. `none`: Z 2 gilt nicht (Abs 9).
    @key 20001224/p22b/abs7/z2/litb -/
def baeumeReichen (supermarkt : Bool) (flaecheDm2 parkplaetze baeume : Nat) : Option Wertung :=
  if kleinerSupermarkt supermarkt flaecheDm2 then none
  else some (if (parkplaetze + 4) / 5 ≤ baeume then .ja else if baeume < parkplaetze / 5 then .nein else .offen)

/-- Abs 7 Z 2 lit. d: zehn Prozent der Stellplätze, aufgerundet, mindestens zwei, als E-Ladestellen (je für Pkw und Fahrräder).
    `none`: Z 2 gilt nicht (Abs 9).
    @key 20001224/p22b/abs7/z2/litd -/
def eLadestellenMin (supermarkt : Bool) (flaecheDm2 stellplaetze : Nat) : Option Nat :=
  if kleinerSupermarkt supermarkt flaecheDm2 then none else some (max 2 ((stellplaetze + 9) / 10))

/-- Abs 7 Z 2 lit. g: je 50 m² Verkaufsfläche mindestens zwei überdachte Fahrradplätze. `ja` ab zwei je angefangene 50 m²,
    `nein` unter zwei je volle 50 m², dazwischen `offen`. `none`: Z 2 gilt nicht (Abs 9).
    @key 20001224/p22b/abs7/z2/litg -/
def radplaetzeReichen (supermarkt : Bool) (flaecheDm2 vorhanden : Nat) : Option Wertung :=
  if kleinerSupermarkt supermarkt flaecheDm2 then none
  else some (if 2 * ((flaecheDm2 + 4999) / 5000) ≤ vorhanden then .ja
    else if vorhanden < 2 * (flaecheDm2 / 5000) then .nein
    else .offen)

/-- Abs 7 Z 1: Neubau oder Umbau mit Vergrößerung: mindestens zwei oberirdische Geschoße. `none`: Z 1 gilt nicht.
    @key 20001224/p22b/abs7/z1 -/
def geschosseReichen (supermarkt : Bool) (flaecheDm2 : Nat) (neubauOderVergroesserung : Bool) (geschosse : Nat) : Option Bool :=
  if kleinerSupermarkt supermarkt flaecheDm2 || !neubauOderVergroesserung then none
  else some (decide (2 ≤ geschosse))

/-- Ergebnis für die Dachflächen nach Abs 7 Z 3. -/
inductive Dach where
  | photovoltaik | begruenung | ausgenommen | offen
  deriving DecidableEq, Repr

/-- Abs 7 Z 3: Dachflächen sind mit PV auszustatten; wo das nicht möglich ist, zu begrünen; ausgenommen sind Flächen, bei denen dies
    technisch bedingt nicht möglich ist. `none`: Z 3 gilt nicht (Abs 9).
    @key 20001224/p22b/abs7/z3/satz1, 20001224/p22b/abs7/z3/satz2, 20001224/p22b/abs7/z3/satz3 -/
def dachflaeche (supermarkt : Bool) (flaecheDm2 : Nat) (pvMoeglich begruenungMoeglich : Wertung) : Option Dach :=
  if kleinerSupermarkt supermarkt flaecheDm2 then none
  else some (match pvMoeglich with
    | .ja => .photovoltaik
    | .offen => .offen
    | .nein => match begruenungMoeglich with
      | .ja => .begruenung
      | .nein => .ausgenommen
      | .offen => .offen)

/-! ## Flächengrenzen für Lebensmittel-Einkaufszentren (Abs 11 Z 7) -/

/-- Die Einordnung des Ortes (Verordnung nach § 13, Abs 4). -/
inductive Zentrum where
  | ueberregional
  /-- Regionales Zentrum oder Ort nach Abs 4 Z 2. -/
  | regional
  /-- Kleinregionales Zentrum oder Einkaufsort nach Abs 4 Z 3. -/
  | kleinregionalOderEinkaufsort
  | keines
  deriving DecidableEq, Repr

/-- Abs 11 Z 7: Höchstfläche für Lebensmittel und Waren des täglichen Bedarfs in dm²; `none` an einem Ort ohne Zentrumsfunktion.
    @key 20001224/p22b/abs11/z7 -/
def hoechstflaecheDm2 : Zentrum → Option Nat
  | .ueberregional => some 130000
  | .regional => some 110000
  | .kleinregionalOderEinkaufsort => some 80000
  | .keines => none

/-- Erfüllt ein Einkaufszentrum nach Abs 2 Z 2 die Lage- und Flächenbedingung des Abs 11 Z 7? (Die übrigen Ziffern bleiben zu prüfen.) -/
def flaecheErlaubt (z : Zentrum) (flaecheDm2 : Nat) : Bool :=
  match hoechstflaecheDm2 z with
  | some m => decide (flaecheDm2 ≤ m)
  | none => false

/-! ## Bewilligung (Abs 11) -/

/-- Die beiden Arten des Einkaufszentrums in Abs 2: Z 1 (verschiedene Warengruppen) und Z 2 (täglicher Bedarf). -/
inductive Typ where
  | warengruppen | taeglicherBedarf
  deriving DecidableEq, Repr

/-- Die für Abs 11 Z 1 und 2 maßgebliche Widmung. -/
inductive Bauland where
  | geschaeftsgebiet | betriebsgebiet | dorfgebiet | gemischtesBaugebiet | andere
  deriving DecidableEq, Repr

/-- Abs 11 Z 1 bzw. Z 2: Widmung und Standort. Für Z 1 Geschäfts- oder Betriebsgebiet und ein Standort nach Abs 4; für Z 2 auch
    Dorf- oder gemischtes Baugebiet und ein Standort in Ortskernlage nach Abs 5 (`standortPasst`: die jeweils passende Lage).
    @key 20001224/p22b/abs11/z1, 20001224/p22b/abs11/z2 -/
def widmungUndStandort (typ : Typ) (widmung : Bauland) (standortPasst : Wertung) : Wertung :=
  let passt : Bool := match typ, widmung with
    | _, .geschaeftsgebiet | _, .betriebsgebiet => true
    | .taeglicherBedarf, .dorfgebiet | .taeglicherBedarf, .gemischtesBaugebiet => true
    | _, _ => false
  Wertung.und (if passt then .ja else .nein) standortPasst

/-- Abs 11: Die Bewilligung ist zu erteilen, wenn alle Voraussetzungen vorliegen. Z 3 Verkehr, Z 4 Ortsbild samt Abs 7, Z 5
    Energie, Z 6 sonstige Raumplanung, Z 7 Fläche (nur Z 2-Zentren, `flaeche` sonst unerheblich), Z 8 Nachnutzung, Z 9 kein
    Widerspruch zur Gemeinde.
    @key 20001224/p22b/abs11/satz1, 20001224/p22b/abs11/z3, 20001224/p22b/abs11/z4, 20001224/p22b/abs11/z5, 20001224/p22b/abs11/z6, 20001224/p22b/abs11/z8, 20001224/p22b/abs11/z9 -/
def bewilligungNachAbs11 (typ : Typ) (widmung : Bauland) (standortPasst verkehr ortsbild energie raumplanung flaeche nachnutzung
    gemeinde : Wertung) : Wertung :=
  let fl : Wertung := match typ with | .warengruppen => .ja | .taeglicherBedarf => flaeche
  [verkehr, ortsbild, energie, raumplanung, fl, nachnutzung, gemeinde].foldl Wertung.und
    (widmungUndStandort typ widmung standortPasst)

/-! ## Fristen (Abs 13, 14) -/

/-- Eine Beschwerde gegen die Bewilligung an den Verwaltungsgerichtshof oder den Verfassungsgerichtshof: Tag der Erhebung und,
    falls schon ergangen, Tag der Entscheidung. -/
structure Beschwerde where
  erhoben : Datum
  entschieden : Option Datum
  deriving DecidableEq

/-- Abs 14 Schlussteil Satz 1: Eine Fristverlängerung in begründeten Fällen verschiebt das Ende auf das bewilligte Datum, verkürzt
    die Frist aber nie.
    @key 20001224/p22b/abs14/s1/satz1 -/
def verlaengertesEnde (roh : Datum) (verlaengertBis : Option Datum) : Datum :=
  match verlaengertBis with
  | some v => if Datum.lt roh v then v else roh
  | none => roh

/-- Ist eine Handlung am `tag` noch innerhalb der Frist mit dem rechnerischen Ende `roh`? `ja` bis zu diesem Tag, `nein` nach dem auf
    den Werktag verschobenen Ende, dazwischen `offen` (keine Anordnung der Verschiebung). -/
def bisEnde (roh tag : Datum) : Wertung :=
  if roh.jahr < 2000 || tag.jahr < 2000 then .offen
  else
    let e := roh.toTag
    let s := Regel.abgb903.verschiebe (argKalender .offen) true e
    if tag.toTag ≤ e then .ja else if tag.toTag ≤ s then .offen else .nein

/-- Abs 14 mit dem Schlussteil: Frist von `jahre` Jahren ab `start`, mit bewilligter Verlängerung und Beschwerde an VwGH oder VfGH.
    Eine während der Frist erhobene Beschwerde unterbricht den Fristenlauf bis zur Entscheidung: Solange nicht entschieden ist,
    läuft nichts ab (`ja`). Nach der Entscheidung sagt der Text nicht, ob die Frist neu beginnt oder mit dem Rest weiterläuft;
    das Modell rechnet beide Lesarten und gibt nur bei Übereinstimmung deren Ergebnis, sonst `offen`.
    @key 20001224/p22b/abs14/s1/satz2 -/
def rechtzeitig (start : Datum) (jahre : Nat) (tag : Datum) (verlaengertBis : Option Datum) (beschwerde : Option Beschwerde) :
    Wertung :=
  let roh := verlaengertesEnde (start.plusJahre jahre) verlaengertBis
  match beschwerde with
  | none => bisEnde roh tag
  | some b =>
    if Datum.lt roh b.erhoben then bisEnde roh tag
    else match b.entschieden with
      | none => if Datum.lt tag b.erhoben then bisEnde roh tag else .ja
      | some e =>
        let abUnterbrechung := if Datum.lt b.erhoben start then start else b.erhoben
        if Datum.lt e abUnterbrechung then bisEnde roh tag
        else
          let neu := bisEnde (verlaengertesEnde (e.plusJahre jahre) verlaengertBis) tag
          let rest := bisEnde (verlaengertesEnde (Datum.ofTag (roh.toTag + (e.toTag - abUnterbrechung.toTag))) verlaengertBis) tag
          if neu = rest then neu else .offen

/-- Abs 14 Z 1: Baubeginn binnen zwei Jahren nach Rechtskraft. Bewilligungen mit Rechtskraft vor dem 20. Dezember 2024 sind `offen`.
    @key 20001224/p22b/abs14/z1 -/
def baubeginnRechtzeitig (rechtskraft beginn : Datum) (verlaengertBis : Option Datum) (beschwerde : Option Beschwerde) : Wertung :=
  if Datum.lt rechtskraft ⟨2024, 12, 20⟩ then .offen
  else rechtzeitig rechtskraft 2 beginn verlaengertBis beschwerde

/-- Abs 14 Z 2: Fertigstellung binnen fünf Jahren nach Beginn der Durchführung. Bewilligungen mit Rechtskraft vor dem 20. Dezember
    2024 sind `offen`.
    @key 20001224/p22b/abs14/z2 -/
def fertigstellungRechtzeitig (rechtskraft beginn fertig : Datum) (verlaengertBis : Option Datum)
    (beschwerde : Option Beschwerde) : Wertung :=
  if Datum.lt rechtskraft ⟨2024, 12, 20⟩ then .offen
  else rechtzeitig beginn 5 fertig verlaengertBis beschwerde

/-- Abs 14 Satz 1: Die Bewilligung erlischt, wenn der Baubeginn oder die Fertigstellung nicht rechtzeitig war. Die Eingaben sind die
    Ergebnisse von `baubeginnRechtzeitig` und `fertigstellungRechtzeitig`; eine noch nicht fällige Handlung zählt als rechtzeitig.
    @key 20001224/p22b/abs14/satz1 -/
def erloschen (beginnRechtzeitig fertigRechtzeitig : Wertung) : Wertung :=
  Wertung.nicht (Wertung.und beginnRechtzeitig fertigRechtzeitig)

/-- Abs 13: Die Standortgemeinde hat sechs Wochen (42 Tage) Gelegenheit zur Stellungnahme. Letzter Tag nach § 33 Abs 2 AVG. `none` für eine
    Übermittlung vor dem 20. Dezember 2024.
    @key 20001224/p22b/abs13 -/
def stellungnahmeEnde (uebermittlung : Datum) : Option Datum :=
  if uebermittlung.jahr < 2000 || Datum.lt uebermittlung ⟨2024, 12, 20⟩ then none
  else some (fristendeAvg33 (Datum.ofTag (uebermittlung.toTag + 42)))

/-! ## Strafe (§ 22c Z 1, 2) -/

/-- § 22c: Höchststrafe in Cent. -/
def strafeMaxCent : Nat := 730000

/-- Die Tat nach § 22c Z 1 (Einkaufszentrum ohne Bewilligung errichtet, erweitert, geändert oder verwendet und aufrechterhalten; Supermärkte
    nennt Z 1 nicht) und Z 2 (Auflagen nicht erfüllt oder abgewichen und aufrechterhalten). Ergebnis: höchste Geldstrafe; `none`, wenn die
    Tatsachen keine der Ziffern ergeben oder die Norm noch nicht galt.
    @key 20001224/p22c
    @nicht-modelliert 20001224/p22c/z3: Informationspflicht für Seveso-Betriebe. -/
def strafe (stichtag : Datum) (einkaufszentrum ohneBewilligung abweichung aufrechterhalten : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2024, 12, 20⟩ then none
  else if (einkaufszentrum && ohneBewilligung || abweichung) && aufrechterhalten then some strafeMaxCent else none

/-! ## Befunde und Beispiele -/

/-- Ein Muster: Standort ohne abgegrenzten Ortskern, der alle vier Kriterien erfüllt. -/
def musterStandort : Standort :=
  { ortskernAbgegrenzt := false, imOrtskern := false, seitenUmgeben := 4, seitenMitHauptgebaeude := 3,
    einrichtungen := [(.gemeindeamt, 100), (.kirche, 500), (.arzt, 300)], charakteristischesZentrum := .ja }

/-- Bei genau 500 m² (50000 dm²) treffen Supermarkt und Einkaufszentrum zu, darunter nur der Supermarkt, darüber nur das Zentrum. -/
theorem genau500_beides :
    pruefeArt ⟨2027, 1, 1⟩ false 50000 true false .ja = some ⟨.ja, .ja⟩
      ∧ pruefeArt ⟨2027, 1, 1⟩ false 49999 true false .ja = some ⟨.ja, .nein⟩
      ∧ pruefeArt ⟨2027, 1, 1⟩ false 50001 true false .ja = some ⟨.nein, .ja⟩ := by decide +kernel

/-- Die untere Grenze: 80 m² sind ein Supermarkt, 79,99 m² nicht. Vor dem 7. Jänner 2025 und in Altverfahren weiß das Modell nichts. -/
theorem untergrenze_und_stichtag :
    pruefeArt ⟨2027, 1, 1⟩ false 8000 true false .nein = some ⟨.ja, .nein⟩
      ∧ pruefeArt ⟨2027, 1, 1⟩ false 7999 true false .nein = some ⟨.nein, .nein⟩
      ∧ pruefeArt ⟨2025, 1, 7⟩ false 8000 true false .nein ≠ none
      ∧ pruefeArt ⟨2025, 1, 6⟩ false 8000 true false .nein = none
      ∧ pruefeArt ⟨2027, 1, 1⟩ true 8000 true false .nein = none := by decide +kernel

/-- Die drei Einrichtungen: 500 m sind noch nah genug, 501 m nicht; die gleiche Art zählt nur einmal. -/
theorem einrichtungen_grenze :
    ortskernlage musterStandort = .ja
      ∧ ortskernlage { musterStandort with einrichtungen := [(.gemeindeamt, 100), (.kirche, 501), (.arzt, 300)] } = .nein
      ∧ ortskernlage { musterStandort with einrichtungen := [(.arzt, 100), (.arzt, 100), (.arzt, 300)] } = .nein
      ∧ ortskernlage { musterStandort with seitenUmgeben := 3 } = .nein
      ∧ ortskernlage { musterStandort with seitenMitHauptgebaeude := 2 } = .nein := by decide +kernel

/-- Ein abgegrenzter Ortskern geht den vier Kriterien vor. -/
theorem abgegrenzter_ortskern :
    ortskernlage { musterStandort with ortskernAbgegrenzt := true, imOrtskern := false } = .nein
      ∧ ortskernlage { musterStandort with ortskernAbgegrenzt := true, imOrtskern := true, einrichtungen := [] } = .ja := by
  decide +kernel

/-- Die Ausnahme des Abs 9 gilt bis 300 m²: nur dort hilft sie, wenn die Einrichtungen fehlen. -/
theorem kleiner_markt_ausnahme :
    ortskernlageKlein { musterStandort with einrichtungen := [] } true 30000 .ja = .ja
      ∧ ortskernlageKlein { musterStandort with einrichtungen := [] } false 30000 .ja = .nein
      ∧ ortskernlageKlein { musterStandort with einrichtungen := [] } true 30001 .ja = .nein
      ∧ ortskernlageKlein { musterStandort with einrichtungen := [] } true 30000 .offen = .offen := by decide +kernel

/-- Die Erweiterung folgt der Fläche des neuen Marktes und endet bei 300 m². -/
theorem erweiterung_deckel :
    erweiterungMaxDm2 (some 20000) = some 20000 ∧ erweiterungMaxDm2 (some 40000) = some 30000 ∧ erweiterungMaxDm2 none = none := by
  decide +kernel

/-- Stellplätze, Bäume, Ladestellen und Fahrradplätze für 600 m² mit 20 Parkplätzen. -/
theorem stellplaetze_beispiel :
    stellplaetzeMax true 60000 = some 20 ∧ stellplaetzeMax false 59999 = some 19
      ∧ baeumeReichen false 60000 20 4 = some .ja ∧ baeumeReichen false 60000 20 3 = some .nein
      ∧ baeumeReichen false 60000 19 3 = some .offen ∧ baeumeReichen false 60000 19 4 = some .ja
      ∧ eLadestellenMin false 60000 20 = some 2 ∧ eLadestellenMin false 60000 21 = some 3 ∧ eLadestellenMin false 60000 5 = some 2
      ∧ radplaetzeReichen true 60000 24 = some .ja ∧ radplaetzeReichen true 60000 23 = some .nein
      ∧ radplaetzeReichen true 62000 25 = some .offen ∧ radplaetzeReichen true 62000 26 = some .ja := by decide +kernel

/-- Bis 300 m² gelten die Vorgaben für Stellplätze, Bäume, Ladestellen und Fahrradplätze für Supermärkte nicht (Abs 9). -/
theorem kleiner_markt_ohne_parkvorgaben :
    stellplaetzeMax true 30000 = none ∧ baeumeReichen true 20000 20 0 = none ∧ eLadestellenMin true 20000 20 = none
      ∧ radplaetzeReichen true 20000 0 = none ∧ stellplaetzeMax true 30001 = some 10
      ∧ stellplaetzeMax false 20000 = some 6 := by decide +kernel

/-- Zwei Geschoße; für kleine Supermärkte gilt Z 1 nicht. -/
theorem geschosse_beispiel :
    geschosseReichen true 40000 true 1 = some false ∧ geschosseReichen true 40000 true 2 = some true
      ∧ geschosseReichen true 30000 true 1 = none ∧ geschosseReichen false 30000 true 1 = some false
      ∧ geschosseReichen true 40000 false 1 = none := by decide +kernel

/-- Die Flächengrenzen der drei Zentrumstypen sind inklusiv; an einem Ort ohne Zentrumsfunktion nie. -/
theorem bgldrpg_flaechengrenzen :
    flaecheErlaubt .ueberregional 130000 = true ∧ flaecheErlaubt .ueberregional 130001 = false
      ∧ flaecheErlaubt .regional 110000 = true ∧ flaecheErlaubt .regional 110001 = false
      ∧ flaecheErlaubt .kleinregionalOderEinkaufsort 80000 = true ∧ flaecheErlaubt .kleinregionalOderEinkaufsort 80001 = false
      ∧ flaecheErlaubt .keines 1 = false := by decide +kernel

/-- Rechtskraft am 4. März 2027: zwei Jahre enden rechnerisch am Sonntag, 4. März 2029; der Montag danach ist offen. Eine
    Verlängerung verschiebt, verkürzt aber nie; alte Bewilligungen sind offen. -/
theorem baubeginn_wochenende :
    baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 4⟩ none none = .ja
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 5⟩ none none = .offen
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 6⟩ none none = .nein
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 6⟩ (some ⟨2029, 6, 1⟩) none = .ja
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 1⟩ (some ⟨2028, 1, 1⟩) none = .ja
      ∧ baubeginnRechtzeitig ⟨2020, 1, 1⟩ ⟨2022, 6, 1⟩ none none = .offen := by decide +kernel

/-- **Unterbrechung (Abs 14 Schlusssatz):** Solange über die Beschwerde nicht entschieden ist, läuft nichts ab. Nach der
    Entscheidung sind die Lesarten ‚neue Frist‘ und ‚Restfrist‘ nur bei Übereinstimmung entschieden. Eine Beschwerde nach Ablauf
    unterbricht nichts. -/
theorem beschwerde_unterbricht :
    baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2035, 3, 6⟩ none (some ⟨⟨2027, 4, 1⟩, none⟩) = .ja
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 6⟩ none (some ⟨⟨2027, 4, 1⟩, some ⟨2028, 4, 1⟩⟩) = .ja
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2030, 3, 29⟩ none (some ⟨⟨2027, 4, 1⟩, some ⟨2028, 4, 1⟩⟩) = .offen
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2030, 4, 2⟩ none (some ⟨⟨2027, 4, 1⟩, some ⟨2028, 4, 1⟩⟩) = .nein
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 6⟩ none (some ⟨⟨2029, 3, 5⟩, none⟩) = .nein
      ∧ fertigstellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2030, 1, 1⟩ ⟨2035, 6, 1⟩ none (some ⟨⟨2027, 2, 1⟩, some ⟨2028, 2, 1⟩⟩) = .nein
      ∧ fertigstellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 3⟩ ⟨2032, 3, 4⟩ none (some ⟨⟨2027, 2, 1⟩, some ⟨2027, 3, 1⟩⟩) = .nein := by
  decide +kernel

/-- Die Bewilligung erlischt, wenn eine der beiden Fristen versäumt ist. -/
theorem erloschen_beispiel :
    erloschen .ja .ja = .nein ∧ erloschen .nein .ja = .ja ∧ erloschen .ja .nein = .ja ∧ erloschen .ja .offen = .offen := by decide

/-- Fertigstellung binnen fünf Jahren; die Stellungnahmefrist, die rechnerisch am Samstag endet, läuft bis Montag. -/
example : fertigstellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 3⟩ ⟨2032, 3, 3⟩ none none = .ja
    ∧ fertigstellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 3⟩ ⟨2032, 3, 4⟩ none none = .nein
    ∧ stellungnahmeEnde ⟨2027, 1, 2⟩ = some ⟨2027, 2, 15⟩
    ∧ stellungnahmeEnde ⟨2024, 12, 19⟩ = none := by decide +kernel

/-- Abs 6: Ausnahme nur mit neuem Markt in Ortskernlage und langfristiger Sicherung. -/
theorem erweiterung_ausnahme_beispiel :
    erweiterungAusnahme true .ja .ja = .ja ∧ erweiterungAusnahme false .ja .ja = .nein ∧ erweiterungAusnahme true .nein .ja = .nein
      ∧ erweiterungAusnahme true .ja .nein = .nein ∧ erweiterungAusnahme true .ja .offen = .offen := by decide

/-- Abs 7 Z 3: PV, sonst Begrünung, sonst ausgenommen; kleine Supermärkte sind nicht erfasst. -/
theorem dachflaeche_beispiel :
    dachflaeche true 40000 .ja .ja = some .photovoltaik ∧ dachflaeche true 40000 .nein .ja = some .begruenung
      ∧ dachflaeche true 40000 .nein .nein = some .ausgenommen ∧ dachflaeche true 40000 .offen .ja = some .offen
      ∧ dachflaeche true 40000 .nein .offen = some .offen ∧ dachflaeche true 30000 .ja .ja = none := by decide +kernel

/-- Abs 11: alle Voraussetzungen; Dorfgebiet nur für Zentren des täglichen Bedarfs; die Fläche nach Z 7 bindet nur diese. -/
theorem bewilligung_abs11_beispiel :
    bewilligungNachAbs11 .taeglicherBedarf .dorfgebiet .ja .ja .ja .ja .ja .ja .ja .ja = .ja
      ∧ bewilligungNachAbs11 .warengruppen .dorfgebiet .ja .ja .ja .ja .ja .ja .ja .ja = .nein
      ∧ bewilligungNachAbs11 .warengruppen .betriebsgebiet .ja .ja .ja .ja .ja .nein .ja .ja = .ja
      ∧ bewilligungNachAbs11 .taeglicherBedarf .betriebsgebiet .ja .ja .ja .ja .ja .nein .ja .ja = .nein
      ∧ bewilligungNachAbs11 .warengruppen .geschaeftsgebiet .ja .ja .ja .ja .ja .ja .nein .ja = .nein
      ∧ bewilligungNachAbs11 .warengruppen .geschaeftsgebiet .ja .offen .ja .ja .ja .ja .ja .ja = .offen
      ∧ bewilligungNachAbs11 .warengruppen .andere .ja .ja .ja .ja .ja .ja .ja .ja = .nein := by decide +kernel

/-- Die Strafe setzt das Aufrechterhalten voraus; ohne Bewilligung trifft Z 1 nur das Einkaufszentrum, die Abweichung beide. -/
theorem strafe_supermarkt :
    strafe ⟨2027, 1, 1⟩ true true false true = some 730000 ∧ strafe ⟨2027, 1, 1⟩ false true false true = none
      ∧ strafe ⟨2027, 1, 1⟩ false false true true = some 730000 ∧ strafe ⟨2027, 1, 1⟩ true true false false = none
      ∧ strafe ⟨2024, 1, 1⟩ true true false true = none := by decide +kernel

/-- Die Fertigstellungsfrist gilt erst für Bewilligungen mit Rechtskraft ab dem 20. Dezember 2024. -/
example : fertigstellungRechtzeitig ⟨2024, 12, 19⟩ ⟨2025, 1, 2⟩ ⟨2025, 3, 1⟩ none none = .offen ∧
    fertigstellungRechtzeitig ⟨2024, 12, 20⟩ ⟨2025, 1, 2⟩ ⟨2025, 3, 1⟩ none none = .ja := by decide +kernel

/-- Ohne die Stellungnahme der Gemeinde in der verlangten Form keine Bewilligung. -/
example : bewilligungNachAbs11 .warengruppen .geschaeftsgebiet .ja .ja .ja .ja .ja .ja .ja .nein = .nein := by decide +kernel

/-- Baubeginnfrist erst für Bewilligungen mit Rechtskraft ab dem 20. Dezember 2024. -/
example : baubeginnRechtzeitig ⟨2024, 12, 19⟩ ⟨2025, 3, 1⟩ none none = .offen ∧
    baubeginnRechtzeitig ⟨2024, 12, 20⟩ ⟨2025, 3, 1⟩ none none = .ja := by decide +kernel

/-- Rechnungen vor dem Jahr 2000 oder nach einem Ende vor 2000 sind offen, ab 2000 gerechnet. -/
example : bisEnde ⟨1999, 12, 30⟩ ⟨2000, 1, 3⟩ = .offen ∧ bisEnde ⟨2000, 3, 1⟩ ⟨1999, 3, 1⟩ = .offen ∧
    bisEnde ⟨2000, 3, 1⟩ ⟨2000, 3, 1⟩ = .ja := by decide +kernel

/-- Endet die Frist am Sonntag, dem 7. März 2027, ist der Montag danach offen, der Dienstag zu spät. -/
example : bisEnde ⟨2027, 3, 7⟩ ⟨2027, 3, 8⟩ = .offen ∧ bisEnde ⟨2027, 3, 7⟩ ⟨2027, 3, 9⟩ = .nein := by decide +kernel

/-- Beschwerde am letzten Tag der Frist unterbricht; vor ihrer Erhebung zählt nur die Frist; eine Entscheidung am selben Tag
    lässt Neubeginn und Restfrist auseinandergehen. -/
example :
    rechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2029, 6, 1⟩ none (some ⟨⟨2029, 3, 1⟩, none⟩) = .ja ∧
    rechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2027, 6, 1⟩ none (some ⟨⟨2028, 1, 1⟩, none⟩) = .ja ∧
    rechtzeitig ⟨2027, 3, 1⟩ 2 ⟨2029, 6, 1⟩ none (some ⟨⟨2028, 1, 3⟩, some ⟨2028, 1, 3⟩⟩) = .offen := by decide +kernel

end AustrianLawLean.BgldRPG.Einkaufszentren
