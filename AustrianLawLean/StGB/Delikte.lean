import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Strafgesetzbuch — Alltagsdelikte (§§ 83, 84, 88, 105, 107, 125–129, 141, 142, 146, 147 StGB)

Fassung: RIS, geltende Fassung am 3. Dezember 2026.
* §§ 83 (`NOR40217848`), 84 (`NOR40177255`), 88 (`NOR40177257`): Körperverletzung, schwere und
  fahrlässige Körperverletzung (vertieft in `StGB/Koerperverletzung`)
* §§ 105 (`NOR40173627`), 107 (`NOR40173629`): Nötigung und gefährliche Drohung
* §§ 125 (`NOR12029668`), 126 (`NOR40177259`): Sachbeschädigung und schwere Sachbeschädigung
* §§ 127 (`NOR12029671`), 128 (`NOR40177261`), 129 (`NOR40177262`), 141 (`NOR40114222`):
  Diebstahl, schwerer Diebstahl, Einbruchsdiebstahl, Entwendung
* § 142 (`NOR12029686`): Raub
* §§ 146 (`NOR12029690`), 147 (`NOR40239799`): Betrug und schwerer Betrug

Zitate (gekürzt, vollständiger Text im RIS):
* § 83 Abs 1: Körperverletzung (bis 1 Jahr oder 720 Tagessätze); Abs 2: Misshandlung mit fahrlässiger
  Verletzung (ebenso); Abs 3: an bestimmten Berufsgruppen wie Rettung/Verkehr/Gesundheit (bis 2 Jahre).
* § 84 Abs 1: Misshandlung mit fahrlässiger schwerer Folge (> 24 Tage Gesundheitsschädigung oder
  Berufsunfähigkeit oder an sich schwere Verletzung: bis 3 Jahre); Abs 4: Verletzungsvorsatz mit
  schwerer Folge (6 Monate bis 5 Jahre); Abs 5: u. a. Lebensgefahr oder verabredete Verbindung
  (6 Monate bis 5 Jahre).
* § 88 Abs 1: Fahrlässige Körperverletzung (bis 3 Monate oder 180 Tagessätze); Abs 2: Straflosigkeit
  bei nicht grober Fahrlässigkeit, wenn (Z 1) Angehöriger, (Z 2) Gesundheitsschädigung/Berufsunfähigkeit
  nicht mehr als 14 Tage oder (Z 3) Gesundheitsberuf in Berufsausübung; Abs 3: grobe Fahrlässigkeit
  (bis 6 Monate); Abs 4: schwere Körperverletzung (bis 6 Monate bzw. bei grober Fahrlässigkeit bis
  2 Jahre, größere Zahl von Menschen bis 3 Jahre).
* § 105 Abs 1: Nötigung (bis 1 Jahr; Abs 2: nicht rechtswidrig, wenn Mittel-Zweck-Relation nicht
  sittenwidrig). § 107 Abs 1: Gefährliche Drohung (bis 1 Jahr; Abs 2: qualifiziert bis 3 Jahre).
* § 125: Sachbeschädigung (bis 6 Monate); § 126 Abs 1 Z 7: Schaden > 5 000 € (bis 2 Jahre);
  Abs 2: Schaden > 300 000 € (6 Monate bis 5 Jahre).
* § 127: Diebstahl (bis 6 Monate); § 128 Abs 1 Z 5: Wert > 5 000 € (bis 3 Jahre); Abs 2: Wert
  > 300 000 € (1 bis 10 Jahre); § 129 Abs 1: Einbruch in Gebäude/Transportmittel/Behältnis/Sperre
  (bis 3 Jahre); Abs 2: Einbruch in Wohnstätte oder mit Waffe (6 Monate bis 5 Jahre).
* § 141 Abs 1: Entwendung geringwertiger Sachen aus Not, Unbesonnenheit oder Gelüste (bis 1 Monat,
  Ermächtigungsdelikt; ausgeschlossen u. a. bei § 129); Abs 3: Straflosigkeit zum Nachteil von
  Ehegatte, eingetragenem Partner, Verwandten in gerader Linie, Bruder oder Schwester (ohne
  Hausgemeinschaft) sowie anderer Angehöriger, sofern Hausgemeinschaft besteht; Abs 4: rechtswidrige
  Aneignung von Bodenerzeugnissen/Bodenbestandteilen geringen Wertes ist gerichtlich nicht strafbar.
* § 142 Abs 1: Raub (1 bis 10 Jahre); Abs 2: minder schwerer Raub (6 Monate bis 5 Jahre).
* § 146: Betrug (bis 6 Monate); § 147 Abs 1 Z 1/3 oder Abs 2 (Schaden > 5 000 €): bis 3 Jahre;
  Abs 3 (Schaden > 300 000 €): 1 bis 10 Jahre.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0143749** (`15Os23/26k`, 6. Mai 2026, `ECLI:AT:OGH0002:2026:RS0143749`): Eine Haftung nach
  § 88 Abs 1 StGB infolge *Putativ*notwehrexzesses nach § 3 Abs 2 analog (iVm § 8) StGB setzt voraus,
  dass keiner der Strafausschließungsgründe nach § 88 Abs 2 StGB vorliegt (Quelle für das
  Zusammenspiel von § 3 Abs 2 und § 88 Abs 2 in `Faelle/EinbruchUndNotwehr.lean`).
* **OGH RS0093492** (`ECLI:AT:OGH0002:1975:RS0093492`): Diebstahl (§ 127 StGB) setzt den Bruch fremden
  Gewahrsams voraus; befand sich die Sache bereits zulässigerweise im ausschließlichen Gewahrsam des
  Täters, liegt kein Diebstahl (sondern ggf. Veruntreuung nach § 133) vor (`ohne_gewahrsamsbruch_kein_diebstahl`).
* **OGH RS0118720** (`ECLI:AT:OGH0002:2004:RS0118720`): Bei einer tatbestandlichen Handlungseinheit
  werden die Werte aller in einem einzigen diebischen Angriff weggenommenen Sachen zusammengerechnet
  (`diebstahl_zusammenrechnung`).

* **OGH RS0092408** (`ECLI:AT:OGH0002:1987:RS0092408`): „Als Gesundheitsschädigung ist jede nicht ganz
  unerhebliche Beeinträchtigung des körperlichen oder seelischen Wohlbefindens einer Person anzusehen,
  wobei das Andauern diese Zustandes nicht mit der Heilungsdauer identisch sein muß. Sie liegt ua auch
  vor, so lange ein Körperteil einen Gipsverband benötigt.“ Für § 84 Abs 1 und § 88 Abs 2 Z 2 zählt also
  die **Dauer der Gesundheitsschädigung oder Berufsunfähigkeit**, nicht die Heilungsdauer; das Feld
  `gesundheitsschaedigungTage` der `Koerperverletzung` (bis 6. 12. 2026 `heilungsdauerTage`) meint genau
  das (siehe `StGB/Koerperverletzung`, `gips_laenger_als_heilung`).

## Zusammenhang mit `StGB/Koerperverletzung`

`StGB/Koerperverletzung` vertieft §§ 83 bis 88 (zusätzlich § 84 Abs 3, §§ 85 bis 87, Fassungen vor 2020).
Wo beide dasselbe regeln, geben sie dieselbe Strafdrohung (`stimmt_mit_delikte`). Sie gehen verschieden
aus: (1) bei leichter Fahrlässigkeit und schwerer Körperverletzung gibt `strafrahmenKv` stets bis
6 Monate (§ 88 Abs 4 Satz 1). Das stimmt bei Angehörigen (Z 1) und Gesundheitsberuf (Z 3) mit den
Materialien überein (Bericht des Justizausschusses 929 BlgNR XXV. GP, Zu Z 12; Issue #95); nur bei
höchstens 14 Tagen Dauer einer „an sich schweren“ Verletzung (Z 2) lässt das vertiefte Modul offen, ob
Abs 2 auch Abs 4 erfasst (`unterschied_zu_delikte`); (2) schwere Dauerfolgen, Todesfolge, Absicht und § 84 Abs 3 kennt `strafrahmenKv`
nicht (bei Dauerfolge gäbe es dort bis 5 statt bis 10 Jahre). Für diese Fälle `beurteile` verwenden.

## Befunde

* **Kellereinbruch = Vergehen, Wohnungseinbruch = Verbrechen
  (`kellereinbruch_vergehen_wohnungseinbruch_verbrechen`):** Ein Einbruch in ein Kellerabteil oder
  Auto (§ 129 Abs 1: bis 3 Jahre) ist nach § 17 ein **Vergehen**; derselbe Einbruch in eine
  **Wohnstätte** (§ 129 Abs 2 Z 1: 6 Monate bis 5 Jahre) ist bereits ein **Verbrechen** — mit
  unmittelbaren Folgen etwa für das Jugendprivileg des § 4 Abs 2 Z 2 JGG.
* **Misshandlungs- vs. Verletzungsvorsatz kippt die Verbrechensgrenze
  (`kv_misshandlung_vs_verletzungsvorsatz`):** Führt eine Körperverletzung zu einer schweren Folge
  (> 24 Tage), entscheidet die Vorsatzform über Vergehen vs. Verbrechen: bloßer Misshandlungsvorsatz
  (§ 84 Abs 1: bis 3 Jahre) bleibt Vergehen, Verletzungsvorsatz (§ 84 Abs 4: 6 Monate bis 5 Jahre)
  wird Verbrechen.
* **14-Tage-Kante bei fahrlässiger Körperverletzung (`fahrlaessige_kv_14_vs_15_tage`):** Bei leichter
  Fahrlässigkeit (ohne Angehörigeneigenschaft/Gesundheitsberuf) ist eine 14-tägige Gesundheitsschädigung
  nach § 88 Abs 2 Z 2 straflos, eine 15-tägige strafbar — bei grober Fahrlässigkeit greift Abs 2 nie.
* **Einbruch schließt Entwendung nach § 141 Abs 1 immer aus (`entwendung_ausgeschlossen_bei_einbruch`),
  nicht aber den Wortlaut des Abs 4 (`bodenerzeugnisse_abs4_wortlaut`):** Bei § 141 Abs 1 (Not,
  Unbesonnenheit oder Gelüste) schließt ein Einbruch (§ 129) die Privilegierung ausdrücklich aus.
  In § 141 Abs 3 gilt die Hausgemeinschaft nur für „andere Angehörige“, nicht für Ehegatten,
  eingetragene Partner, Verwandte in gerader Linie oder Geschwister
  (`entwendung_angehoerige_abs3`). In Abs 4 (Bodenerzeugnisse geringen
  Wertes) steht im Wortlaut keine Einbruchsausnahme; die Abgrenzung bei Einbruch ist Auslegung.
* **Raub ist immer ein Verbrechen (`raub_immer_verbrechen`):** Selbst der minder schwere Raub
  (§ 142 Abs 2: 6 Monate bis 5 Jahre) überschreitet die 3-Jahres-Grenze des § 17 Abs 1 StGB.
* **Wertgrenzen-Symmetrie (5 000 € / 300 000 €, `wertgrenzen_symmetrie`):** Sachbeschädigung
  (§ 126), Diebstahl (§ 128) und Betrug (§ 147) verwenden dieselben zwei Wertgrenzen — ab > 300 000 €
  sind alle drei Verbrechen, zwischen 5 000 € und 300 000 € bleiben alle drei Vergehen (mit 5 Jahren
  Verjährung).

## Nicht modelliert

* Gewerbsmäßige Begehung (§ 70, § 130, § 148), kriminelle Vereinigung, räuberischer Diebstahl (§ 131),
  schwerer Raub (§ 143), Veruntreuung (§ 133), Unterschlagung (§ 134), Untreue (§ 153) und
  Datenverarbeitungsbetrug (§ 148a).
* Konkrete Strafzumessung innerhalb des Strafrahmens, Tagessatzhöhe (§ 19), bedingte Nachsicht (§ 43)
  und Diversion (§§ 198 ff StPO).
* § 81 Abs 2 (Berauschung bei § 88 Abs 3) und genaue Abgrenzung von „geringem Wert“ im § 141
  (Rechtsprechung: Richtwert ca. 100 €, hier als Parameter modelliert).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Delikte

open AllgemeinerTeil

/-! ## Gemeinsame Wertgrenzen der Vermögensdelikte (in Cent) -/

/-- Erste Wertgrenze in §§ 126, 128, 147 StGB: 5 000 Euro (in Cent). -/
def wertgrenzeKleinCent : Nat := 500000

/-- Zweite Wertgrenze in §§ 126, 128, 147 StGB: 300 000 Euro (in Cent). -/
def wertgrenzeGrossCent : Nat := 30000000

/-! ## Körperverletzungsdelikte (§§ 83, 84, 88 StGB) -/

/-- Vorsatz- bzw. Fahrlässigkeitsform bei einer Körperverletzung. -/
inductive KvSchuldform where
  | verletzungsvorsatz
  | misshandlungsvorsatz
  | leichteFahrlaessigkeit
  | grobeFahrlaessigkeit
  deriving DecidableEq, Repr

/-- Sachverhalt einer Körperverletzung (§§ 83, 84, 88 StGB). Das Modell kennt weder schwere Dauerfolgen
    (§ 85), Todesfolge (§ 86), Absicht (§ 87) noch § 84 Abs 3; dafür `StGB.Koerperverletzung.Tat`. -/
structure Koerperverletzung where
  schuld : KvSchuldform
  /-- Dauer der Gesundheitsschädigung oder Berufsunfähigkeit in Tagen (§ 84 Abs 1, § 88 Abs 2 Z 2). Nach
      OGH RS0092408 zählt die Dauer des Zustands, nicht die Heilungsdauer (bei Gips bis zur Abnahme). -/
  gesundheitsschaedigungTage : Nat
  /-- An sich schwere Verletzung oder Gesundheitsschädigung (§ 84 Abs 1). -/
  anSichSchwer : Bool
  /-- § 83 Abs 3: Rettung, Feuerwehr, Gesundheitsberuf, öffentlicher Verkehr im Dienst. -/
  geschuetzteBerufsgruppe : Bool
  /-- § 84 Abs 2: Beamter, Zeuge oder Sachverständiger in Ausübung. -/
  beamterZeugeSachverstaendiger : Bool
  /-- § 84 Abs 5: Lebensgefahr, verabredete Verbindung (≥ 3 Täter), besondere Qualen. -/
  qualifikation84Abs5 : Bool
  /-- § 88 Abs 2 Z 1: Angehöriger im Sinn der Z 1. -/
  opferAngehoeriger : Bool
  /-- § 88 Abs 2 Z 3: Täter in gesetzlich geregeltem Gesundheitsberuf bei Berufsausübung. -/
  taeterGesundheitsberuf : Bool
  /-- § 88 Abs 4 letzter Fall: schwere Körperverletzung einer größeren Zahl von Menschen. -/
  groessereZahlMenschen : Bool
  deriving DecidableEq, Repr

/-- Liegt eine schwere Körperverletzung im Sinn des § 84 Abs 1 StGB vor (> 24 Tage oder an sich schwer)? -/
def istSchwereKv (k : Koerperverletzung) : Bool :=
  24 < k.gesundheitsschaedigungTage || k.anSichSchwer

/-- Strafdrohung einer Körperverletzung nach §§ 83, 84, 88 StGB. Bei leichter Fahrlässigkeit, schwerer
    Körperverletzung gibt sie bis 6 Monate (§ 88 Abs 4 Satz 1), auch bei einem Grund des § 88 Abs 2 Z 1
    oder 3 (Materialien: Bericht des Justizausschusses 929 BlgNR XXV. GP, Zu Z 12). Nur ob Abs 2 Z 2 bei
    einer „an sich schweren“ Verletzung von höchstens 14 Tagen auch Abs 4 ausschließt, ist offen und in
    `StGB.Koerperverletzung.beurteile` als `offenAbs2Abs4` abgebildet. -/
def strafrahmenKv (k : Koerperverletzung) : Strafdrohung :=
  match k.schuld with
  | .verletzungsvorsatz =>
    if istSchwereKv k || k.qualifikation84Abs5 then
      .freiheitsstrafeMonate 6 60       -- § 84 Abs 4 / Abs 5: 6 Monate bis 5 Jahre
    else if k.beamterZeugeSachverstaendiger then
      .freiheitsstrafeMonate 0 36       -- § 84 Abs 2: bis 3 Jahre
    else if k.geschuetzteBerufsgruppe then
      .freiheitsstrafeMonate 0 24       -- § 83 Abs 3: bis 2 Jahre
    else
      .freiheitsstrafeMonate 0 12       -- § 83 Abs 1: bis 1 Jahr
  | .misshandlungsvorsatz =>
    if k.qualifikation84Abs5 then
      .freiheitsstrafeMonate 6 60       -- § 84 Abs 5: 6 Monate bis 5 Jahre
    else if istSchwereKv k || k.beamterZeugeSachverstaendiger then
      .freiheitsstrafeMonate 0 36       -- § 84 Abs 1 / Abs 2: bis 3 Jahre
    else if k.geschuetzteBerufsgruppe then
      .freiheitsstrafeMonate 0 24       -- § 83 Abs 3: bis 2 Jahre
    else
      .freiheitsstrafeMonate 0 12       -- § 83 Abs 2: bis 1 Jahr
  | .leichteFahrlaessigkeit =>
    if istSchwereKv k then
      .freiheitsstrafeMonate 0 6        -- § 88 Abs 4 Satz 1: bis 6 Monate
    else if k.opferAngehoeriger || k.gesundheitsschaedigungTage ≤ 14 || k.taeterGesundheitsberuf then
      .straflos                         -- § 88 Abs 2 Z 1–3: straflos!
    else
      .freiheitsstrafeMonate 0 3        -- § 88 Abs 1: bis 3 Monate
  | .grobeFahrlaessigkeit =>
    if istSchwereKv k then
      if k.groessereZahlMenschen then
        .freiheitsstrafeMonate 0 36     -- § 88 Abs 4 letzter Fall: bis 3 Jahre
      else
        .freiheitsstrafeMonate 0 24     -- § 88 Abs 4 Satz 2: bis 2 Jahre
    else
      .freiheitsstrafeMonate 0 6        -- § 88 Abs 3: bis 6 Monate

/-- Befund (§ 84 Abs 1 vs. Abs 4): Dieselbe schwere Verletzungsfolge (30 Tage) ist bei
    Misshandlungsvorsatz ein Vergehen (§ 84 Abs 1: bis 3 Jahre), bei Verletzungsvorsatz hingegen ein
    Verbrechen (§ 84 Abs 4: 6 Monate bis 5 Jahre). -/
theorem kv_misshandlung_vs_verletzungsvorsatz :
    let basis : Koerperverletzung :=
      { schuld := .misshandlungsvorsatz, gesundheitsschaedigungTage := 30, anSichSchwer := false,
        geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
        qualifikation84Abs5 := false, opferAngehoeriger := false,
        taeterGesundheitsberuf := false, groessereZahlMenschen := false }
    deliktsart true (strafrahmenKv basis) = .vergehen ∧
    deliktsart true (strafrahmenKv { basis with schuld := .verletzungsvorsatz }) = .verbrechen := by
  decide

/-- Befund (§ 88 Abs 2 Z 2): Bei leichter Fahrlässigkeit ist eine 14-tägige Verletzung straflos, eine
    15-tägige strafbar (bis 3 Monate). Bei grober Fahrlässigkeit schützt § 88 Abs 2 nie. -/
theorem fahrlaessige_kv_14_vs_15_tage :
    let basis : Koerperverletzung :=
      { schuld := .leichteFahrlaessigkeit, gesundheitsschaedigungTage := 14, anSichSchwer := false,
        geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
        qualifikation84Abs5 := false, opferAngehoeriger := false,
        taeterGesundheitsberuf := false, groessereZahlMenschen := false }
    strafrahmenKv basis = .straflos ∧
    strafrahmenKv { basis with gesundheitsschaedigungTage := 15 } = .freiheitsstrafeMonate 0 3 ∧
    strafrahmenKv { basis with schuld := .grobeFahrlaessigkeit } = .freiheitsstrafeMonate 0 6 := by
  decide

/-- Gesetzessatz zu § 88 Abs 2 Z 2 StGB: Bei leichter Fahrlässigkeit ohne schwere Körperverletzung
    (§ 84 Abs 1) führt eine Gesundheitsschädigung bis höchstens 14 Tage zur Straflosigkeit (was nach
    OGH RS0143749 auch im Rahmen eines Putativnotwehrexzesses nach § 3 Abs 2 analog zu beachten ist). -/
theorem leichte_fahrlaessige_kv_bis_14_tage_straflos (k : Koerperverletzung)
    (hl : k.schuld = .leichteFahrlaessigkeit) (hns : istSchwereKv k = false)
    (h14 : k.gesundheitsschaedigungTage ≤ 14) :
    strafrahmenKv k = .straflos := by
  simp [strafrahmenKv, hl, hns, h14]

/-! ## Nötigung (§ 105) und gefährliche Drohung (§ 107) -/

/-- § 105 StGB: Nötigung (nicht rechtswidrig, wenn Mittel-Zweck-Relation nicht sittenwidrig, Abs 2). -/
def strafrahmenNoetigung (sittenwidrig : Bool) : Strafdrohung :=
  if sittenwidrig then .freiheitsstrafeMonate 0 12 else .straflos

/-- § 107 StGB: Gefährliche Drohung (Abs 1: bis 1 Jahr; Abs 2 qualifiziert, etwa Drohung mit dem Tod:
    bis 3 Jahre). -/
def strafrahmenDrohung (qualifiziertAbs2 : Bool) : Strafdrohung :=
  if qualifiziertAbs2 then .freiheitsstrafeMonate 0 36 else .freiheitsstrafeMonate 0 12

/-! ## Sachbeschädigung (§§ 125, 126 StGB) -/

/-- §§ 125, 126 StGB: Sachbeschädigung (Schaden in Cent; `qualifiziertObjekt` für § 126 Abs 1 Z 1–5). -/
def strafrahmenSachbeschaedigung (schadenCent : Nat) (qualifiziertObjekt : Bool) : Strafdrohung :=
  if wertgrenzeGrossCent < schadenCent then
    .freiheitsstrafeMonate 6 60         -- § 126 Abs 2: > 300 000 € → 6 Monate bis 5 Jahre
  else if wertgrenzeKleinCent < schadenCent || qualifiziertObjekt then
    .freiheitsstrafeMonate 0 24         -- § 126 Abs 1: > 5 000 € oder Z 1–5 → bis 2 Jahre
  else
    .freiheitsstrafeMonate 0 6          -- § 125: bis 6 Monate

/-! ## Diebstahl, Einbruch, Entwendung und Raub (§§ 127, 128, 129, 141, 142 StGB) -/

/-- Art eines Einbruchs oder Waffendiebstahls (§ 129 StGB). -/
inductive EinbruchsArt where
  | keinEinbruch
  /-- § 129 Abs 1: Gebäude, Transportmittel, Keller, Behältnis, Sperrvorrichtung, elektronische Sperre. -/
  | einfach
  /-- § 129 Abs 2 Z 1: Wohnstätte. -/
  | wohnstaette
  /-- § 129 Abs 2 Z 2: Mitführen einer Waffe zur Widerstandsüberwindung. -/
  | mitWaffe
  deriving DecidableEq, Repr

/-- Sachverhalt einer Wegnahme fremder beweglicher Sachen (§§ 127, 128, 129, 141 StGB). -/
structure DiebstahlSachverhalt where
  /-- OGH RS0093492: Bricht der Täter fremden Gewahrsam? (Sonst kein Diebstahl, sondern ggf. § 133.) -/
  gewahrsamsbruch : Bool
  /-- Bereicherungsvorsatz (§ 127 StGB). -/
  bereicherungsvorsatz : Bool
  /-- Werte aller in einer Tat weggenommenen Sachen in Cent (Zusammenrechnung, OGH RS0118720). -/
  sachenWerteCent : List Nat
  /-- § 128 Abs 1 Z 1–4 (Bedrängnis, Kirche, Denkmal, kritische Infrastruktur). -/
  sonstigeQualifikation128 : Bool
  einbruch : EinbruchsArt
  /-- § 141 Abs 1: Handeln aus Not, Unbesonnenheit oder zur Befriedigung eines Gelüstes an einer
      Sache geringen Wertes. -/
  entwendungMotivUndGeringerWert : Bool
  /-- § 141 Abs 3 Fall 1: Ehegatte, eingetragener Partner, Verwandter in gerader Linie, Bruder oder
      Schwester (keine Hausgemeinschaft erforderlich). -/
  naherAngehoeriger : Bool
  /-- § 141 Abs 3 Fall 2: Anderer Angehöriger, mit dem der Täter in Hausgemeinschaft lebt. -/
  andererAngehoerigerInHausgemeinschaft : Bool
  /-- § 141 Abs 4: Bodenerzeugnisse/Bodenbestandteile geringen Wertes (→ gerichtlich straflos). -/
  bodenerzeugnisGeringerWert : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Diebstahlsprüfung (§§ 127–129, 141 StGB): unterscheidet ausdrücklich zwischen
    „kein Diebstahl“ (andere Delikte wie §§ 133, 134, 136 bleiben offen), gerichtlicher
    Straflosigkeit nach § 141 Abs 3 oder 4 und einer Diebstahls- oder Entwendungsstrafdrohung. -/
inductive DiebstahlErgebnis where
  | keinDiebstahl
  | straflosNach141
  | strafbar (rahmen : Strafdrohung)
  deriving DecidableEq, Repr

/-- Gesamtwert aller in einer tatbestandlichen Handlungseinheit gestohlenen Sachen (OGH RS0118720). -/
def gesamtWertCent (d : DiebstahlSachverhalt) : Nat :=
  d.sachenWerteCent.sum

/-- Prüfung nach §§ 127, 128, 129, 141 StGB (ohne gewerbsmäßige Qualifikation § 130). -/
def pruefeDiebstahl (d : DiebstahlSachverhalt) : DiebstahlErgebnis :=
  if !d.gewahrsamsbruch || !d.bereicherungsvorsatz then
    .keinDiebstahl
  else if d.bodenerzeugnisGeringerWert then
    .straflosNach141                          -- § 141 Abs 4: gerichtlich nicht strafbar (Wortlaut)
  else if d.entwendungMotivUndGeringerWert && d.einbruch == .keinEinbruch then
    if d.naherAngehoeriger || d.andererAngehoerigerInHausgemeinschaft then
      .straflosNach141                        -- § 141 Abs 3: nicht zu bestrafen
    else
      .strafbar (.freiheitsstrafeMonate 0 1)  -- § 141 Abs 1: bis 1 Monat (Ermächtigungsdelikt)
  else if wertgrenzeGrossCent < gesamtWertCent d then
    .strafbar (.freiheitsstrafeMonate 12 120) -- § 128 Abs 2: > 300 000 € → 1 bis 10 Jahre
  else if d.einbruch == .wohnstaette || d.einbruch == .mitWaffe then
    .strafbar (.freiheitsstrafeMonate 6 60)   -- § 129 Abs 2: 6 Monate bis 5 Jahre
  else if d.einbruch == .einfach || wertgrenzeKleinCent < gesamtWertCent d || d.sonstigeQualifikation128 then
    .strafbar (.freiheitsstrafeMonate 0 36)   -- § 128 Abs 1 / § 129 Abs 1: bis 3 Jahre
  else
    .strafbar (.freiheitsstrafeMonate 0 6)    -- § 127: bis 6 Monate

/-- Rechtsprechung (OGH RS0093492, `ECLI:AT:OGH0002:1975:RS0093492`): Ohne Bruch fremden Gewahrsams
    liegt kein Diebstahl vor (andere Delikte wie Veruntreuung § 133 bleiben unberührt). -/
theorem ohne_gewahrsamsbruch_kein_diebstahl (d : DiebstahlSachverhalt)
    (h : d.gewahrsamsbruch = false) :
    pruefeDiebstahl d = .keinDiebstahl := by
  simp [pruefeDiebstahl, h]

/-- Rechtsprechung (OGH RS0118720, `ECLI:AT:OGH0002:2004:RS0118720`): Zwei in einer Tat gestohlene
    Gegenstände zu je 3 000 € überschreiten zusammengerechnet die 5 000-€-Grenze (schwerer Diebstahl
    nach § 128 Abs 1 Z 5: bis 3 Jahre statt 6 Monate). -/
theorem diebstahl_zusammenrechnung :
    let d : DiebstahlSachverhalt :=
      { gewahrsamsbruch := true, bereicherungsvorsatz := true,
        sachenWerteCent := [300000, 300000], sonstigeQualifikation128 := false,
        einbruch := .keinEinbruch, entwendungMotivUndGeringerWert := false,
        naherAngehoeriger := false, andererAngehoerigerInHausgemeinschaft := false,
        bodenerzeugnisGeringerWert := false }
    gesamtWertCent d = 600000 ∧
    pruefeDiebstahl d = .strafbar (.freiheitsstrafeMonate 0 36) := by
  decide

/-- Befund (§ 129 Abs 1 vs. Abs 2 und § 17): Einbruch in ein Kellerabteil oder Auto ist ein Vergehen
    (bis 3 Jahre); derselbe Einbruch in eine Wohnstätte (oder mit Waffe) ist ein Verbrechen
    (6 Monate bis 5 Jahre). -/
theorem kellereinbruch_vergehen_wohnungseinbruch_verbrechen :
    let basis : DiebstahlSachverhalt :=
      { gewahrsamsbruch := true, bereicherungsvorsatz := true,
        sachenWerteCent := [250000], sonstigeQualifikation128 := false,
        einbruch := .einfach, entwendungMotivUndGeringerWert := false,
        naherAngehoeriger := false, andererAngehoerigerInHausgemeinschaft := false,
        bodenerzeugnisGeringerWert := false }
    pruefeDiebstahl basis = .strafbar (.freiheitsstrafeMonate 0 36) ∧
    deliktsart true (.freiheitsstrafeMonate 0 36) = .vergehen ∧
    pruefeDiebstahl { basis with einbruch := .wohnstaette } = .strafbar (.freiheitsstrafeMonate 6 60) ∧
    deliktsart true (.freiheitsstrafeMonate 6 60) = .verbrechen := by
  decide

/-- Wortlaut von § 141 Abs 3 StGB: Bei Ehegatten, eingetragenen Partnern, Verwandten in gerader
    Linie, Bruder oder Schwester ist Entwendung auch *ohne* Hausgemeinschaft straflos; bei anderen
    Angehörigen ist Hausgemeinschaft erforderlich. -/
theorem entwendung_angehoerige_abs3 :
    let basis : DiebstahlSachverhalt :=
      { gewahrsamsbruch := true, bereicherungsvorsatz := true,
        sachenWerteCent := [2000], sonstigeQualifikation128 := false,
        einbruch := .keinEinbruch, entwendungMotivUndGeringerWert := true,
        naherAngehoeriger := false, andererAngehoerigerInHausgemeinschaft := false,
        bodenerzeugnisGeringerWert := false }
    pruefeDiebstahl { basis with naherAngehoeriger := true } = .straflosNach141 ∧
    pruefeDiebstahl { basis with andererAngehoerigerInHausgemeinschaft := true } = .straflosNach141 ∧
    pruefeDiebstahl basis = .strafbar (.freiheitsstrafeMonate 0 1) := by
  decide

/-- Wortlaut von § 141 Abs 4 StGB: Die rechtswidrige Aneignung von Bodenerzeugnissen geringen
    Wertes ist nach dem Gesetzestext ohne Einbruchsvorbehalt gerichtlich nicht strafbar. -/
theorem bodenerzeugnisse_abs4_wortlaut (d : DiebstahlSachverhalt)
    (hg : d.gewahrsamsbruch = true) (hb : d.bereicherungsvorsatz = true)
    (hbo : d.bodenerzeugnisGeringerWert = true) :
    pruefeDiebstahl d = .straflosNach141 := by
  simp [pruefeDiebstahl, hg, hb, hbo]

/-- Befund (§ 141 Abs 1 iVm § 129): Außerhalb von Abs 4 schließt ein Einbruch (§ 129) die
    Entwendungsprivilegierung des § 141 Abs 1 und Abs 3 aus — es drohen mindestens bis zu 3 Jahre. -/
theorem entwendung_ausgeschlossen_bei_einbruch (d : DiebstahlSachverhalt)
    (hg : d.gewahrsamsbruch = true) (hb : d.bereicherungsvorsatz = true)
    (hbo : d.bodenerzeugnisGeringerWert = false) (he : d.einbruch ≠ .keinEinbruch) :
    pruefeDiebstahl d ≠ .keinDiebstahl ∧
    pruefeDiebstahl d ≠ .straflosNach141 ∧
    pruefeDiebstahl d ≠ .strafbar (.freiheitsstrafeMonate 0 1) := by
  cases h : d.einbruch
  · exact absurd h he
  · simp [pruefeDiebstahl, hg, hb, hbo, h]; split <;> decide
  · simp [pruefeDiebstahl, hg, hb, hbo, h]; split <;> decide
  · simp [pruefeDiebstahl, hg, hb, hbo, h]; split <;> decide

/-- § 142 StGB: Raub (Abs 1: 1 bis 10 Jahre; Abs 2 minder schwerer Raub: 6 Monate bis 5 Jahre). -/
def strafrahmenRaub (minderSchwerAbs2 : Bool) : Strafdrohung :=
  if minderSchwerAbs2 then .freiheitsstrafeMonate 6 60 else .freiheitsstrafeMonate 12 120

/-- Befund (§ 142 iVm § 17): Selbst der minder schwere Raub (§ 142 Abs 2) ist immer ein Verbrechen. -/
theorem raub_immer_verbrechen (minderSchwer : Bool) :
    deliktsart true (strafrahmenRaub minderSchwer) = .verbrechen := by
  cases minderSchwer <;> decide

/-! ## Betrug (§§ 146, 147 StGB) -/

/-- §§ 146, 147 StGB: Betrug (Schaden in Cent; `qualifiziertAbs1` für falsche Urkunde / Daten /
    Amtsanmaßung nach § 147 Abs 1). -/
def strafrahmenBetrug (schadenCent : Nat) (qualifiziertAbs1 : Bool) : Strafdrohung :=
  if wertgrenzeGrossCent < schadenCent then
    .freiheitsstrafeMonate 12 120             -- § 147 Abs 3: > 300 000 € → 1 bis 10 Jahre
  else if wertgrenzeKleinCent < schadenCent || qualifiziertAbs1 then
    .freiheitsstrafeMonate 0 36               -- § 147 Abs 1 / Abs 2: bis 3 Jahre
  else
    .freiheitsstrafeMonate 0 6                -- § 146: bis 6 Monate

/-- Ein einfacher Diebstahl einer einzigen Sache im Wert von `wert` Cent, ohne Einbruch, ohne
    sonstige Qualifikation und ohne Privilegierung (für `wertgrenzen_symmetrie`). -/
def einfacherDiebstahl (wert : Nat) : DiebstahlSachverhalt :=
  { gewahrsamsbruch := true, bereicherungsvorsatz := true, sachenWerteCent := [wert],
    sonstigeQualifikation128 := false, einbruch := .keinEinbruch,
    entwendungMotivUndGeringerWert := false, naherAngehoeriger := false,
    andererAngehoerigerInHausgemeinschaft := false, bodenerzeugnisGeringerWert := false }

/-- Befund (Wertgrenzen-Symmetrie in §§ 126, 128, 147): Bei exakt 5 000 € Schaden gilt bei
    Sachbeschädigung (§ 125), Diebstahl (§ 127) und Betrug (§ 146) noch der Grundtatbestand
    (Vergehen, 1 Jahr Verjährung); ab 5 000,01 € greift jeweils die erste Qualifikation (§ 126 Abs 1
    Z 7, § 128 Abs 1 Z 5, § 147 Abs 2; weiterhin Vergehen, aber 5 Jahre Verjährung); ab 300 000,01 €
    werden alle drei Delikte zu Verbrechen (§ 126 Abs 2, § 128 Abs 2, § 147 Abs 3). -/
theorem wertgrenzen_symmetrie :
    strafrahmenSachbeschaedigung 500000 false = .freiheitsstrafeMonate 0 6 ∧
    verjaehrungsfrist false (strafrahmenSachbeschaedigung 500000 false) = some (.jahre 1) ∧
    strafrahmenSachbeschaedigung 500001 false = .freiheitsstrafeMonate 0 24 ∧
    deliktsart true (strafrahmenSachbeschaedigung 500001 false) = .vergehen ∧
    verjaehrungsfrist false (strafrahmenSachbeschaedigung 500001 false) = some (.jahre 5) ∧
    deliktsart true (strafrahmenSachbeschaedigung 30000000 false) = .vergehen ∧
    deliktsart true (strafrahmenSachbeschaedigung 30000001 false) = .verbrechen ∧
    pruefeDiebstahl (einfacherDiebstahl 500000) = .strafbar (.freiheitsstrafeMonate 0 6) ∧
    verjaehrungsfrist false (.freiheitsstrafeMonate 0 6) = some (.jahre 1) ∧
    pruefeDiebstahl (einfacherDiebstahl 500001) = .strafbar (.freiheitsstrafeMonate 0 36) ∧
    deliktsart true (.freiheitsstrafeMonate 0 36) = .vergehen ∧
    verjaehrungsfrist false (.freiheitsstrafeMonate 0 36) = some (.jahre 5) ∧
    pruefeDiebstahl (einfacherDiebstahl 30000000) = .strafbar (.freiheitsstrafeMonate 0 36) ∧
    pruefeDiebstahl (einfacherDiebstahl 30000001) = .strafbar (.freiheitsstrafeMonate 12 120) ∧
    deliktsart true (.freiheitsstrafeMonate 12 120) = .verbrechen ∧
    strafrahmenBetrug 500000 false = .freiheitsstrafeMonate 0 6 ∧
    strafrahmenBetrug 500001 false = .freiheitsstrafeMonate 0 36 ∧
    deliktsart true (strafrahmenBetrug 500001 false) = .vergehen ∧
    deliktsart true (strafrahmenBetrug 30000000 false) = .vergehen ∧
    deliktsart true (strafrahmenBetrug 30000001 false) = .verbrechen ∧
    verjaehrungsfrist false (strafrahmenBetrug 500000 false) = some (.jahre 1) ∧
    verjaehrungsfrist false (strafrahmenBetrug 500001 false) = some (.jahre 5) ∧
    verjaehrungsfrist false (strafrahmenBetrug 30000001 false) = some (.jahre 10) := by
  decide

end AustrianLawLean.StGB.Delikte
