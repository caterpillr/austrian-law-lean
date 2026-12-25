import AustrianLawLean.WKlG.Verfahren

/-!
# Wiener Kleingartengesetz 1996: Aufschließung, Stellplätze, Gemeinschaftsanlagen, Öffnungszeiten (§§ 6, 7, 13, 17, 22)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Wiener Kleingartengesetz 1996 (WKlG 1996), LGBl. für Wien
Nr. 57/1996, Gesetzesnummer `20000061`: § 6 (`LWI40001403`, Fassung ab 1. 1. 2014), § 7 (`LWI40001404`, ab 1. 1. 2014),
§ 13 (`LWI40001410`, ab 1. 1. 2014), § 17 (`LWI40001414`, ab 1. 1. 2014), § 22 (`LWI40013215`, ab 1. 1. 2019).

## Geltungsbeginn

Die Funktionen nehmen den Tag (`stichtag`) und geben für frühere Tage als die Fassung im RIS (1. 1. 2014, § 22
ab 1. 1. 2019) `none`. Das Gesetz selbst gilt seit 1. Jänner 1997 (§ 25 Abs 1); Fassungen vor 2014 führt das RIS nicht.
Die Schlussbestimmung § 25 ist gelesen (Abs 3 betrifft Verfahren, die am 1. Jänner 1997 anhängig waren); Übergangsbestimmungen
in den Änderungsgesetzen (LGBl.) selbst sind nicht gelesen.

Zitate:
* **§ 6 Abs 1 (Satz 1 und 2):** „Aufschließungswege sollen mindestens 1,20 m breit sein. Befahrbare Aufschließungswege müssen
  mindestens 3 m breit sein und bei Richtungsänderungen einen äußeren Radius von 10 m zulassen.“
* **§ 6 Abs 2:** „Von Baulichkeiten im „Grünland - Erholungsgebiet - Kleingartengebiet“ sowie „Grünland - Erholungsgebiet -
  Kleingartengebiet für ganzjähriges Wohnen“ müssen alle Schmutzwässer unterhalb der Verkehrsflächen in den Kanal geleitet
  werden, wenn ein einzelner Kleingarten oder eine Kleingartenanlage von einem bei der Bauführung bereits bestehenden
  Straßenkanal ohne Verbindung über eine andere Liegenschaft nicht mehr als 30 m entfernt ist. Liegenschaften in derselben
  Kleingartenanlage gelten nicht als andere Liegenschaften und werden in das Maß von 30 m nicht eingerechnet. Dieselbe
  Verpflichtung zur Einmündung tritt ein, wenn der Straßenkanal nach Errichtung der Baulichkeit hergestellt wird.“
* **§ 6 Abs 4 (Satz 1):** „Besteht keine Verpflichtung zur Einleitung der Schmutzwässer in einen öffentlichen Straßenkanal,
  sind die Schmutzwässer in einer Senkgrube zu sammeln.“
* **§ 6 Abs 5:** „Kleingartenwohnhäuser müssen eine frostsichere Trinkwasserversorgung haben.“
* **§ 7 Abs 3 (Satz 1, 2, 6 und 7):** „Stellplätze dürfen nur in Gemeinschaftsanlagen errichtet werden. Auf anderen Flächen
  können Stellplätze auf Antrag des Grundeigentümers (aller Miteigentümer) vom Bauausschuss der örtlich zuständigen
  Bezirksvertretung mit Bescheid bewilligt werden, wenn für den Nutzungsberechtigten des Kleingartens auf Grund seiner
  persönlichen Verhältnisse, insbesondere einer Behinderung, das Erreichen des Kleingartens nicht anders zumutbar ist.“
  „Der Stellplatz muss über einen befahrbaren Aufschließungsweg oder direkt von der öffentlichen Verkehrsfläche mit einem
  mehrspurigen Kraftfahrzeug bis zu einem höchstzulässigen Gesamtgewicht von 3.500 kg erreichbar sein. Dem Antrag ist eine
  Stellungnahme der Bezirks-Kleingartenkommission anzuschließen.“
* **§ 7 Abs 4:** „Eine Überdachung von Stellplätzen ist nur im „Grünland – Erholungsgebiet – Kleingartengebiet für
  ganzjähriges Wohnen“ zulässig und darf nur mit höchstens 2,50 m hohen Flugdächern erfolgen.“
* **§ 13 Abs 4:** „Bei Gebäuden auf Gemeinschaftsflächen darf die Summe der Flächeninhalte aller Gebäudefronten nicht größer
  als das Produkt aus der Summe der Längen aller Gebäudefronten und der zulässigen Gebäudehöhe von 5,50 m sein; hiebei darf
  die Gebäudehöhe an keiner Stelle mehr als 7,50 m über dem tiefsten Punkt des anschließenden Geländes liegen. Der oberste
  Abschluss der Gemeinschaftsanlagen darf nicht höher als 1,50 m über der tatsächlichen Gebäudehöhe liegen.“
* **§ 17:** „Eingänge von Kleingartenanlagen sind von Anfang Mai bis Ende September zumindest in der Zeit von 9.00 bis
  19.00 Uhr offen zu halten. Gewidmete öffentliche Durchgänge sind ständig offen zu halten.“
* **§ 22 Abs 2:** „§ 33a Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991, in der Fassung BGBl. I Nr. 57/2018, findet
  nur auf Übertretungen des § 17 dieses Gesetzes in Verbindung mit § 135 Bauordnung für Wien Anwendung.“

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur` mit den Normen „KlGG Wr 1996 §6“ (3 Treffer), „§7“ (7 Treffer), „§17“ (keiner),
25. 12. 2026). Übernommen:

* **VwGH 15. 6. 2011, 2011/05/0086** (`ECLI:AT:VWGH:2011:2011050086.X01`): »Ob der Straßenkanal zum Zeitpunkt der Bauführung
  bereits bestanden hat oder erst nach Errichtung des Kleingartenhauses hergestellt worden war, ist unerheblich.« Satz:
  `spaeterer_kanal_unerheblich`.
* **VwGH 26. 9. 2017, Ra 2017/05/0228** (`ECLI:AT:VWGH:2017:RA2017050228.L04`): »Bei einer Bewilligung iSd § 7 Abs. 3
  zweiter Satz Wr KlGG 1996 handelt es sich um keine Baubewilligung nach der Wr BauO«. Darum läuft die
  Stellplatzbewilligung nicht über `Verfahren`.
* **VwGH 13. 4. 2010, 2008/05/0133** (`ECLI:AT:VWGH:2010:2008050133.X02`): Aus § 7 Abs 3 und 4 »kann nicht der Schluss
  gezogen werden, dass alle Überdachungen ("Flugdächer") in der genannten Größenordnung in Kleingärten zulässig und in die
  maximal bebaubare Fläche des § 12 Abs. 1 dieses Gesetzes nicht einzuberechnen wären.« Darum beurteilt `flugdachEingehalten`
  nur ein Flugdach über einem bewilligten oder zulässigen Stellplatz.

Beim LVwG („KlGG Wr 1996 §6“, „§7“, „§13“, 25. 12. 2026, Texte abgerufen): **LVwG Wien 23. 7. 2018, VGW-111/072/4061/2018**
(`ECLI:AT:LVWGWI:2018:VGW.111.072.4061.2018`) misst die 30 m von der Liegenschaft bzw. dem Kleingartengebiet zum
Grundstück mit dem Kanal, nicht von der Baulichkeit; nur sporadische Nutzung befreit nicht. Darum ist `kanal` diese
Entfernung. **LVwG Wien 2. 6. 2017, VGW-211/005/2454/2017/VOR** (`ECLI:AT:LVWGWI:2017:VGW.211.005.2454.2017.VOR`): Ein Stellplatz
im eigenen Kleingarten ohne Bewilligung ist vorschriftswidrig; ob eine Gemeinschaftsanlage vorliegt, prüft das Gericht im
Bauauftragsverfahren nicht. Zu § 13 Abs 4 keine Regel gefunden.

## Befunde

* **Ein Kanal nach dem Haus zählt auch (ausgewiesen, `spaeterer_kanal_unerheblich`):** Liegt der neue Kanal bis 30 m entfernt, entsteht
  die Einmündungspflicht auch für längst bestehende Häuser.
* **Beratung statt Strafe nur für die Tore (`beratung_nur_par17`):** § 33a VStG gilt nach § 22 Abs 2 nur für § 17 (offene
  Eingänge), nicht für Überschreitungen der Bauvorschriften.

## Nicht modelliert

* § 6 Abs 1 Satz 3 und 4 (wer die Wege herstellt und erhält), Abs 3 (die Behörde kann aus öffentlichen Rücksichten die
  Einleitung verlangen; nur als Eingabe `verlangt`), Abs 4 Satz 2 (Auflassen alter Anlagen nach dem Anschluss), Abs 6
  (Anliegerbeitrag).
* § 5 (Anforderungen an Kleingärten: Verbindung zur öffentlichen Verkehrsfläche, Versagung der Abteilungsbewilligung,
  Gestalt und Größe) und § 21 Abs 2 (Beschwerde an das Verwaltungsgericht Wien).
* § 7 Abs 2 und 5 (Ort der Gemeinschaftsanlagen und Baulichkeiten auf Weggrundstücken); § 7 Abs 3 Satz 3 bis 5 (Dauer,
  Widerruf, Meldung; Widerruf und Dauer stehen in `AustrianLawLean.WKlG.Fristen`), Satz 8 (nicht auf die Stellplatzpflicht
  anzurechnen).
* Was ein Stellplatz ist (Wr. Garagengesetz 2008, VwGH Ra 2017/05/0228), Anwendbarkeit des § 33a VStG im Einzelnen, die
  Strafe selbst (§ 135 Bauordnung für Wien), §§ 18 bis 21 (Beirat, Kommissionen, Wirkungsbereich).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7 Abs 3 und 4, 13 Abs 4, 17, 22 Wiener Kleingartengesetz 1996, VwGH 2011/05/0086, Ra 2017/05/0228, 2008/05/0133 | `kanal_grenzen`, `gemeinschaftsanlage_grenzen`, `oeffnung_grenzen`

namespace AustrianLawLean.WKlG.Gemeinschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (le)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WKlG.Bebauung (Gebiet)

/-- Beginn der Fassungen der §§ 6, 7, 13 und 17 im RIS. -/
def ab2014 : Datum := ⟨2014, 1, 1⟩
/-- Beginn der Fassung des § 22 (`LWI40013215`). -/
def abPar22 : Datum := ⟨2019, 1, 1⟩

/-! ## Wege (§ 6 Abs 1) -/

/-- § 6 Abs 1 Satz 2: Ein befahrbarer Aufschließungsweg muss mindestens 3 m breit sein und einen äußeren Radius von 10 m
    zulassen (cm). Für sonstige Wege sagt Satz 1 nur „sollen“ (1,20 m): kein Muss, `none`. `true` heißt nur, dass Breite und Radius eingehalten sind. -/
def befahrbarEingehalten (stichtag : Datum) (befahrbar : Bool) (breite radius : Nat) : Option Bool :=
  if le ab2014 stichtag && befahrbar then some (decide (300 ≤ breite) && decide (1000 ≤ radius)) else none

theorem wege_grenzen :
    befahrbarEingehalten ⟨2027, 3, 1⟩ true 300 1000 = some true ∧
    befahrbarEingehalten ⟨2027, 3, 1⟩ true 299 1000 = some false ∧
    befahrbarEingehalten ⟨2027, 3, 1⟩ true 300 999 = some false ∧
    befahrbarEingehalten ⟨2027, 3, 1⟩ false 100 0 = none ∧
    befahrbarEingehalten ⟨2013, 12, 31⟩ true 400 2000 = none := by decide

/-! ## Schmutzwasser (§ 6 Abs 2 bis 4) -/

/-- Wie die Schmutzwässer zu beseitigen sind. -/
inductive Entsorgung
  | kanal
  | senkgrube
  deriving DecidableEq, Repr

/-- Die Lage zum Straßenkanal. `kanal`: die Entfernung in cm ohne die Liegenschaften derselben Anlage (Satz 2) oder `none`,
    wenn es keinen Straßenkanal gibt; `ueberAndereLiegenschaft`: die Verbindung liefe über eine Liegenschaft außerhalb der
    Anlage; `nachBauErrichtet`: der Kanal entstand erst nach der Baulichkeit; `verlangt`: die Behörde verlangt die
    Einleitung nach Abs 3. -/
structure Kanallage where
  kanal : Option Nat
  ueberAndereLiegenschaft : Bool
  nachBauErrichtet : Bool
  verlangt : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und 4: Einmündungspflicht, wenn ein Straßenkanal ohne Verbindung über eine andere Liegenschaft höchstens 30 m
    entfernt ist (auch ein später errichteter, Satz 3) oder die Behörde die Einleitung in einen vorhandenen Straßenkanal
    verlangt (Abs 3); sonst Senkgrube. Nur in den beiden Kleingartengebieten: für vorübergehend genutzte Flächen `none`,
    weil Abs 2 sie nicht nennt und § 6 von Kleingärten handelt (ob Abs 3 und 4 dort gelten, entscheidet das Modell nicht). -/
def entsorgung (stichtag : Datum) (g : Gebiet) (l : Kanallage) : Option Entsorgung :=
  if le ab2014 stichtag && g.istKleingarten then
    some (if (match l.kanal with
              | some d => (!l.ueberAndereLiegenschaft && decide (d ≤ 3000)) || l.verlangt
              | none => false) then .kanal else .senkgrube)
  else none

/-- **Grenzen** der 30 m beidseitig, der Anlagenvorbehalt und die vorübergehend genutzten Flächen. -/
theorem kanal_grenzen :
    entsorgung ⟨2027, 3, 1⟩ .kleingartengebiet ⟨some 3000, false, false, false⟩ = some .kanal ∧
    entsorgung ⟨2027, 3, 1⟩ .kleingartengebiet ⟨some 3001, false, false, false⟩ = some .senkgrube ∧
    entsorgung ⟨2027, 3, 1⟩ .ganzjaehrigesWohnen ⟨some 100, true, false, false⟩ = some .senkgrube ∧
    entsorgung ⟨2027, 3, 1⟩ .kleingartengebiet ⟨none, false, false, false⟩ = some .senkgrube ∧
    entsorgung ⟨2027, 3, 1⟩ .kleingartengebiet ⟨some 9000, false, false, true⟩ = some .kanal ∧
    entsorgung ⟨2027, 3, 1⟩ .kleingartengebiet ⟨none, false, false, true⟩ = some .senkgrube ∧
    entsorgung ⟨2027, 3, 1⟩ .voruebergehend ⟨some 100, false, false, false⟩ = none ∧
    entsorgung ⟨2013, 12, 31⟩ .kleingartengebiet ⟨some 100, false, false, false⟩ = none := by decide

/-- *Ausgewiesen:* `entsorgung` liest `nachBauErrichtet` nicht (§ 6 Abs 2 Satz 3, VwGH 2011/05/0086). -/
theorem spaeterer_kanal_unerheblich (s : Datum) (g : Gebiet) (l : Kanallage) (b : Bool) :
    entsorgung s g { l with nachBauErrichtet := b } = entsorgung s g l := rfl

example : entsorgung ⟨2027, 3, 1⟩ .kleingartengebiet ⟨some 2500, false, true, false⟩ = some .kanal := by decide

/-- § 6 Abs 5: Ein Kleingartenwohnhaus braucht eine frostsichere Trinkwasserversorgung; für Kleingartenhäuser nennt Abs 5
    nichts (`none`). -/
def trinkwasserErfuellt (stichtag : Datum) (wohnhaus frostsicher : Bool) : Option Bool :=
  if le ab2014 stichtag && wohnhaus then some frostsicher else none

theorem trinkwasser_beispiele :
    trinkwasserErfuellt ⟨2027, 3, 1⟩ true false = some false ∧ trinkwasserErfuellt ⟨2027, 3, 1⟩ true true = some true ∧
    trinkwasserErfuellt ⟨2027, 3, 1⟩ false false = none := by decide

/-! ## Stellplätze (§ 7 Abs 3 und 4) -/

/-- Antrag auf einen Stellplatz außerhalb der Gemeinschaftsanlagen. `alleEigentuemer`: Antrag des Grundeigentümers bzw. aller
    Miteigentümer; `zumutbarkeit`: steht fest, dass das Erreichen anders nicht zumutbar ist (persönliche Verhältnisse,
    Wertung); `erreichbarBis3500`: über befahrbaren Weg oder direkt von der Straße mit einem mehrspurigen Kfz bis 3.500 kg;
    `stellungnahme`: die der Bezirks-Kleingartenkommission liegt bei. -/
structure Stellplatzantrag where
  alleEigentuemer : Bool
  andersUnzumutbar : Wertung
  erreichbarBis3500 : Bool
  stellungnahme : Bool
  deriving Repr

/-- § 7 Abs 3: Ergebnis für einen Stellplatz außerhalb der Gemeinschaftsanlagen. `nein`: Antragsrecht, Erreichbarkeit oder
    Unzumutbarkeit fehlen fest (der Stellplatz ist dann nur in Gemeinschaftsanlagen möglich, Satz 1). `offen`: die
    Zumutbarkeit ist offen, oder die Stellungnahme fehlt: „ist … anzuschließen“ nennt keine Rechtsfolge. `ja`: Die
    Voraussetzungen sind erfüllt; die Behörde „kann“ dann bewilligen (**kein** Anspruch daraus). -/
def stellplatzBewilligbar (stichtag : Datum) (a : Stellplatzantrag) : Option Wertung :=
  if le ab2014 stichtag then
    some (((Wertung.ofBool (a.alleEigentuemer && a.erreichbarBis3500)).und a.andersUnzumutbar).und
      (if a.stellungnahme then .ja else .offen))
  else none

theorem stellplatz_beispiele :
    stellplatzBewilligbar ⟨2027, 3, 1⟩ ⟨true, .ja, true, true⟩ = some .ja ∧
    stellplatzBewilligbar ⟨2027, 3, 1⟩ ⟨true, .offen, true, true⟩ = some .offen ∧
    stellplatzBewilligbar ⟨2027, 3, 1⟩ ⟨true, .ja, true, false⟩ = some .offen ∧
    stellplatzBewilligbar ⟨2027, 3, 1⟩ ⟨false, .ja, true, true⟩ = some .nein ∧
    stellplatzBewilligbar ⟨2027, 3, 1⟩ ⟨true, .nein, true, true⟩ = some .nein := by decide

/-- § 7 Abs 4: ein Flugdach über einem (zulässigen) Stellplatz: nur im Gebiet für ganzjähriges Wohnen und bis 2,50 m Höhe
    (cm). `true` heißt nur: Gebiet und Höhe passen; dass der Stellplatz selbst zulässig ist (§ 7 Abs 3), ist vorausgesetzt. -/
def flugdachEingehalten (stichtag : Datum) (g : Gebiet) (hoehe : Nat) : Option Bool :=
  if le ab2014 stichtag then some (g == .ganzjaehrigesWohnen && decide (hoehe ≤ 250)) else none

theorem flugdach_grenzen :
    flugdachEingehalten ⟨2027, 3, 1⟩ .ganzjaehrigesWohnen 250 = some true ∧
    flugdachEingehalten ⟨2027, 3, 1⟩ .ganzjaehrigesWohnen 251 = some false ∧
    flugdachEingehalten ⟨2027, 3, 1⟩ .kleingartengebiet 200 = some false ∧
    flugdachEingehalten ⟨2013, 12, 31⟩ .ganzjaehrigesWohnen 200 = none := by decide

/-! ## Gebäude auf Gemeinschaftsflächen (§ 13 Abs 4) -/

/-- Maße eines Gebäudes auf einer Gemeinschaftsfläche: Summe der Frontflächen (cm²), Summe der Frontlängen (cm), größte
    Gebäudehöhe über dem tiefsten Punkt des anschließenden Geländes (cm), oberster Abschluss über der tatsächlichen
    Gebäudehöhe (cm). -/
structure Gemeinschaftsgebaeude where
  frontflaeche : Nat
  frontlaenge : Nat
  hoeheUeberTiefstpunkt : Nat
  abschlussUeberGebaeudehoehe : Nat
  deriving DecidableEq, Repr

/-- § 13 Abs 4: mittlere Fronthöhe höchstens 5,50 m, nirgends mehr als 7,50 m, der oberste Abschluss höchstens 1,50 m über
    der tatsächlichen Gebäudehöhe. -/
def gemeinschaftsmasseEingehalten (stichtag : Datum) (g : Gemeinschaftsgebaeude) : Option Bool :=
  if le ab2014 stichtag then
    some (decide (g.frontflaeche ≤ g.frontlaenge * 550) && decide (g.hoeheUeberTiefstpunkt ≤ 750)
      && decide (g.abschlussUeberGebaeudehoehe ≤ 150))
  else none

theorem gemeinschaftsanlage_grenzen :
    gemeinschaftsmasseEingehalten ⟨2027, 3, 1⟩ ⟨2200000, 4000, 750, 150⟩ = some true ∧
    gemeinschaftsmasseEingehalten ⟨2027, 3, 1⟩ ⟨2200001, 4000, 750, 150⟩ = some false ∧
    gemeinschaftsmasseEingehalten ⟨2027, 3, 1⟩ ⟨2200000, 4000, 751, 150⟩ = some false ∧
    gemeinschaftsmasseEingehalten ⟨2027, 3, 1⟩ ⟨2200000, 4000, 750, 151⟩ = some false ∧
    gemeinschaftsmasseEingehalten ⟨2013, 12, 31⟩ ⟨0, 0, 0, 0⟩ = none := by decide

/-! ## Offene Eingänge (§ 17) und § 33a VStG (§ 22 Abs 2) -/

/-- § 17: Muss ein Eingang zu dieser Zeit offen sein? `monat` 1 bis 12, `minute` seit Mitternacht. Gewidmete öffentliche
    Durchgänge ständig; sonst Mai bis September 9.00 bis 19.00 (**Lesart**: beide Uhrzeiten eingeschlossen). `false` heißt
    nur, dass § 17 nichts verlangt. Einen Monat außerhalb 1 bis 12 oder eine Minute ab 24.00 Uhr gibt es nicht: `none`. -/
def offenZuHalten (stichtag : Datum) (oeffentlicherDurchgang : Bool) (monat minute : Nat) : Option Bool :=
  if le ab2014 stichtag && decide (1 ≤ monat) && decide (monat ≤ 12) && decide (minute < 1440) then
    some (oeffentlicherDurchgang ||
      (decide (5 ≤ monat) && decide (monat ≤ 9) && decide (540 ≤ minute) && decide (minute ≤ 1140)))
  else none

theorem oeffnung_grenzen :
    offenZuHalten ⟨2027, 3, 1⟩ false 5 540 = some true ∧ offenZuHalten ⟨2027, 3, 1⟩ false 4 720 = some false ∧
    offenZuHalten ⟨2027, 3, 1⟩ false 9 1140 = some true ∧ offenZuHalten ⟨2027, 3, 1⟩ false 10 720 = some false ∧
    offenZuHalten ⟨2027, 3, 1⟩ false 7 539 = some false ∧ offenZuHalten ⟨2027, 3, 1⟩ false 7 1141 = some false ∧
    offenZuHalten ⟨2027, 3, 1⟩ true 1 0 = some true ∧ offenZuHalten ⟨2027, 3, 1⟩ true 12 1439 = some true ∧
    offenZuHalten ⟨2027, 3, 1⟩ true 0 0 = none ∧ offenZuHalten ⟨2027, 3, 1⟩ true 13 0 = none ∧
    offenZuHalten ⟨2027, 3, 1⟩ true 1 1440 = none ∧ offenZuHalten ⟨2014, 1, 1⟩ true 1 0 = some true ∧
    offenZuHalten ⟨2013, 12, 31⟩ true 1 0 = none := by decide

/-- § 22 Abs 2: § 33a VStG kommt nur für Übertretungen des § 17 in Betracht. Ob seine eigenen Voraussetzungen vorliegen,
    prüft das Modell nicht. -/
def beratungInBetracht (stichtag : Datum) (paragraph : Nat) : Option Bool :=
  if le abPar22 stichtag then some (paragraph == 17) else none

/-- **§ 33a VStG nur bei § 17**, für jede andere Bestimmung nicht. -/
theorem beratung_nur_par17 (s : Datum) (hs : le abPar22 s = true) (p : Nat) :
    beratungInBetracht s p = some true ↔ p = 17 := by
  simp [beratungInBetracht, hs]

example : beratungInBetracht ⟨2027, 3, 1⟩ 17 = some true ∧ beratungInBetracht ⟨2027, 3, 1⟩ 12 = some false ∧
    beratungInBetracht ⟨2018, 12, 31⟩ 17 = none := by decide

end AustrianLawLean.WKlG.Gemeinschaft
