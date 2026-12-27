import AustrianLawLean.ARGV.Zeitfenster

/-!
# Die Zeilen der Industrie, je Buchstabe (ARG-VO, Anlage Abschnitte II bis X)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Arbeitsruhegesetz-Verordnung (ARG-VO, Gesetzesnummer `10008556`):
Anlage 1 (`NOR40272174`).

Zitate:
* **Anlage, Abschnitt IX Z 27:** „Witterungsabhängige Arbeiten bei der Rohtorfgewinnung in der Zeit vom 1. April bis 31. Oktober an maximal fünf Sonn- bzw. Feiertagen im Jahr.“
* **Anlage, Abschnitt III Z 1 lit d:** „das Putzen und Markieren der gegossenen Blöcke an Sonn- und Feiertagen ab 18 Uhr;“
* **Anlage, Abschnitt VII Z 3:** „bei eingetretenem Wassermangel an 15 Sonntagen im Kalenderjahr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Rechtsprechung zur Verordnung steht in `ARGV.Grundregel`.

## Spannungen

Keine.

## Befunde

* **Grenzen beim Polycarbonat (`polycarbonat_grenzen`):** Zwei Wochenenden hintereinander und höchstens 14 im Jahr sind
  zwei verschiedene Grenzen.
* **Bedingungen je Buchstabe (`bedingungen_je_buchstabe`):** Was der Text bei einem Buchstaben verlangt, verlangt auch die
  Zeile.
* **Jahreszeiten auf den Tag (`industrie_saisonen`):** Der erste und der letzte Tag zählen mit, der Tag davor und danach nicht.
* **Kampagne (`kampagne_und_witterung`):** Die Kartoffelzeilen und die Rübenverladung gelten nur in der Kampagne.

## Annahmen

* In den Zeilen sind die Fertigungsschritte nicht einzeln nachgebaut; der Aufrufer sagt, ob die Arbeit unter die
  Beschreibung fällt (`faellt`).
* ‚Spätestens Samstag um 18 Uhr‘ (II Z 10 lit c) schließt 18.00 Uhr ein.
* Bei Polycarbonat (IX Z 41) ist das Maß die wievielte Wochenende hintereinander, die Zahl die wievielte im Jahr; bei
  Alkohol aus Knollen und Körnern (VIII Z 22 lit b) ist die Zahl der wievielte Monat im Jahr.

## Nicht modelliert

* Die Beschreibung der einzelnen Fertigungsschritte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage ARG-VO, Abschnitte II bis X (Zeilen je Buchstabe) | `polycarbonat_grenzen`, `bedingungen_je_buchstabe`, `industrie_saisonen`, `zeilen_industrie`, `zeiten_industrie`, `kampagne_und_witterung`

set_option autoImplicit false

namespace AustrianLawLean.ARGV

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- II Z 2: Sägen mit Schnitt von voraussichtlich mehr als 144 Stunden.
    @key anl1/z2/satz1 -/
def saegegatter : Posten :=
  { abschnitt := 2, code := 20, mehrAls := some 144 }
/-- II Z 9 lit a, c: Trocknung; Tränken des gebrannten Steines.
    @key anl1/z9/lita, anl1/z9/litc -/
def steinTrocknen : Posten :=
  { abschnitt := 2, code := 90, lits := [10, 30] }
/-- II Z 9 lit b: Brennen in Tunnel- oder Kanalöfen.
    @key anl1/z9/litb -/
def steinTunnelofen : Posten :=
  { abschnitt := 2, code := 90, lits := [20], forderungen := [[.tunnelofen]] }
/-- II Z 10 lit a: Formungsprozesse, die nicht unterbrochen werden können.
    @key anl1/z10/lita/satz1 -/
def ziegelFormen : Posten :=
  { abschnitt := 2, code := 100, lits := [10], forderungen := [[.kontinuitaet]] }
/-- II Z 10 lit b: Trocknung der Ziegel.
    @key anl1/z10/litb -/
def ziegelTrocknen : Posten :=
  { abschnitt := 2, code := 100, lits := [20] }
/-- II Z 10 lit c: Brennen in Tunnel- oder Kanalöfen, ohne das Unterzünden.
    @key anl1/z10/litc/satz1 -/
def ziegelBrennen : Posten :=
  { abschnitt := 2, code := 100, lits := [30], forderungen := [[.tunnelofen]] }
/-- II Z 10 lit c: Unterzünden der Öfen mit ununterbrochener Feuerung spätestens Samstag um 18 Uhr.
    @key anl1/z10/litc/satz1 -/
def ziegelofenAnzuenden : Posten :=
  { abschnitt := 2, code := 100, lits := [30], fenster := [{ tag := .samstag, bis := 18 * 60 + 1 }], forderungen := [[.tunnelofen]] }
/-- II Z 11: Trocknung und Öfen bei Tonwaren und Porzellan.
    @key anl1/z11/lita, anl1/z11/litb -/
def tonwaren : Posten :=
  { abschnitt := 2, code := 110, lits := [10, 20] }
/-- III Z 1 lit a, b, c, e: Kokereien, Hochöfen, Stahlwerke, Umschmelzanlagen.
    @key anl1/z1/lita/satz1, anl1/z1/litb/satz1, anl1/z1/litc, anl1/z1/lite -/
def eisenhuette : Posten :=
  { abschnitt := 3, code := 10, lits := [10, 20, 30, 50] }
/-- III Z 1 lit d: Ofenanlagen ohne Hochofenverbindung, ohne das Putzen und Markieren.
    @key anl1/z1/litd -/
def eisenhuetteElektro : Posten :=
  { abschnitt := 3, code := 10, lits := [40] }
/-- III Z 1 lit d: Putzen und Markieren der Blöcke an Sonn- und Feiertagen ab 18 Uhr.
    @key anl1/z1/litd -/
def bloeckePutzen : Posten :=
  { abschnitt := 3, code := 10, lits := [40], fenster := [{ tag := .sonnFeiertag, von := 18 * 60 }] }
/-- III Z 1 lit f: Walzwerke mit notwendiger Kontinuität oder Belieferung einer vollkontinuierlichen Wärmebehandlung.
    @key anl1/z1/litf -/
def walzwerk : Posten :=
  { abschnitt := 3, code := 10, lits := [60], forderungen := [[.kontinuitaet, .kontinuierlicheWaermebehandlung]] }
/-- III Z 1 lit g: Glühöfen, wenn eine Warmbehandlung unmittelbar anschließen muss.
    @key anl1/z1/litg -/
def gluehofenVerformung : Posten :=
  { abschnitt := 3, code := 10, lits := [70], forderungen := [[.warmbehandlungNoetig]] }
/-- III Z 1 lit g: Glühöfen mit mehr als 24 Stunden Verweildauer.
    @key anl1/z1/litg -/
def gluehofenLang : Posten :=
  { abschnitt := 3, code := 10, lits := [70], mehrAls := some 24 }
/-- III Z 1 lit h: Glüheinrichtungen, die wegen Explosionsgefahr dauernde Aufsicht brauchen.
    @key anl1/z1/lith -/
def gluehExplosion : Posten :=
  { abschnitt := 3, code := 10, lits := [80] }
/-- III Z 1 lit i: Schweißen an Gussstücken mit mehr als 24 Stunden Anwärmen und Abkühlen.
    @key anl1/z1/liti -/
def gussSchweissen : Posten :=
  { abschnitt := 3, code := 10, lits := [90], mehrAls := some 24 }
/-- III Z 2 lit a: Beschicken und Bedienen von Glüh- und Verzinkanlagen.
    @key anl1/z2/lita -/
def gluehanlagen : Posten :=
  { abschnitt := 3, code := 20, lits := [10] }
/-- III Z 2 lit a: die unbedingt notwendige Prüfung des Produktes.
    @key anl1/z2/lita -/
def gluehanlagenPruefung : Posten :=
  { abschnitt := 3, code := 20, lits := [10], forderungen := [[.unbedingt]] }
/-- III Z 2 lit b: Massegalvanik mit automatischer Abwasserkontrolle.
    @key anl1/z2/litb -/
def massegalvanik : Posten :=
  { abschnitt := 3, code := 20, lits := [20] }
/-- III Z 3 lit a, b, e: Gewinnung metallurgischer Produkte und Metallpulver.
    @key anl1/z3/lita, anl1/z3/litb, anl1/z3/lite -/
def metallGewinnung : Posten :=
  { abschnitt := 3, code := 30, lits := [10, 20, 50] }
/-- III Z 3 lit c: Walz- und Presswerke mit notwendiger Kontinuität.
    @key anl1/z3/litc -/
def metallWalzwerk : Posten :=
  { abschnitt := 3, code := 30, lits := [30], forderungen := [[.kontinuitaet]] }
/-- III Z 3 lit d: Fertigschliff von Pressblechen bei konstanter Temperatur.
    @key anl1/z3/litd -/
def pressblech : Posten :=
  { abschnitt := 3, code := 30, lits := [40], forderungen := [[.konstanteTemperatur]] }
/-- III Z 4 lit a: Schmelzen und Warmhalten in Eisen- und Stahlgießereien.
    @key anl1/z4/lita -/
def giessereiEisen : Posten :=
  { abschnitt := 3, code := 40, lits := [10], forderungen := [[.automatikOderGrossguss]] }
/-- III Z 4 lit b: Schmelzen und Warmhalten in Nichteisengießereien.
    @key anl1/z4/litb -/
def giessereiNichteisen : Posten :=
  { abschnitt := 3, code := 40, lits := [20] }
/-- III Z 4 lit a: Anwärmen der Formen an Sonn- und Feiertagen ab 18 Uhr.
    @key anl1/z4/lita -/
def formenAnwaermenEisen : Posten :=
  { abschnitt := 3, code := 40, lits := [10], fenster := [{ tag := .sonnFeiertag, von := 18 * 60 }], forderungen := [[.automatikOderGrossguss]] }
/-- III Z 4 lit b: Anwärmen der Formen an Sonn- und Feiertagen ab 18 Uhr.
    @key anl1/z4/litb -/
def formenAnwaermenNichteisen : Posten :=
  { abschnitt := 3, code := 40, lits := [20], fenster := [{ tag := .sonnFeiertag, von := 18 * 60 }] }
/-- III Z 4 lit a: Großguss mit mehr als acht Stunden Auskühlzeit warmhalten.
    @key anl1/z4/lita -/
def grossgussEisen : Posten :=
  { abschnitt := 3, code := 40, lits := [10], forderungen := [[.automatikOderGrossguss]], mehrAls := some 8 }
/-- III Z 4 lit b: Großguss mit mehr als acht Stunden Auskühlzeit warmhalten.
    @key anl1/z4/litb -/
def grossgussNichteisen : Posten :=
  { abschnitt := 3, code := 40, lits := [20], mehrAls := some 8 }
/-- III Z 4 lit a: Formen trocknen bei mehr als fünfeinhalb Tagen (132 Stunden).
    @key anl1/z4/lita -/
def formenTrocknenEisen : Posten :=
  { abschnitt := 3, code := 40, lits := [10], forderungen := [[.automatikOderGrossguss]], mehrAls := some 132 }
/-- III Z 4 lit b: Formen trocknen bei mehr als fünfeinhalb Tagen (132 Stunden).
    @key anl1/z4/litb -/
def formenTrocknenNichteisen : Posten :=
  { abschnitt := 3, code := 40, lits := [20], mehrAls := some 132 }
/-- III Z 4 lit c: Umschmelzen verunreinigter Aluminiumschrotte.
    @key anl1/z4/litc -/
def aluschrott : Posten :=
  { abschnitt := 3, code := 40, lits := [30] }
/-- III Z 7: Öfen und Trocknen der Kabel.
    @key anl1/z7/lita, anl1/z7/litb -/
def kabel : Posten :=
  { abschnitt := 3, code := 70, lits := [10, 20] }
/-- III Z 10 lit a, b: Trocknen und Ölfüllen.
    @key anl1/z10/lita/satz1, anl1/z10/litb -/
def grossmaschinenTrocknen : Posten :=
  { abschnitt := 3, code := 100, lits := [10, 20] }
/-- III Z 10 lit c: Prüfung von Großmaschinen und Großtransformatoren ab 20 MVA.
    @key anl1/z10/litc/satz1 -/
def grosstrafoPruefung : Posten :=
  { abschnitt := 3, code := 100, lits := [30], mindestens := some 20 }
/-- III Z 13: Konservendosen, 1. Juni bis 31. Oktober und an zwei Samstagen im November.
    @key anl1/z13/satz1 -/
def konservendosen : Posten :=
  { abschnitt := 3, code := 130, fenster := [{ tag := .jeder, saison := some ⟨6, 1, 10, 31⟩ },
      { tag := .samstag, saison := some ⟨11, 1, 11, 30⟩, hoechstens := some 2 }], forderungen := [[.vorratReichtNicht]] }
/-- III Z 14: Antriebselemente und Zahnräder, soweit vollkontinuierlich nötig.
    @key anl1/z14/satz1 -/
def antriebselemente : Posten :=
  { abschnitt := 3, code := 140, forderungen := [[.vollkontinuierlich]] }
/-- III Z 15: integrierte Schaltungen, soweit vollkontinuierlich nötig.
    @key anl1/z15/satz1 -/
def schaltungen : Posten :=
  { abschnitt := 3, code := 150, forderungen := [[.vollkontinuierlich]] }
/-- III Z 16: Bimetallbänder, wenn konstante Temperatur nötig ist.
    @key anl1/z16/satz1 -/
def bimetall : Posten :=
  { abschnitt := 3, code := 160, forderungen := [[.konstanteTemperatur]] }
/-- III Z 18: keramische Bauelemente, soweit thermische Prozesse nötig sind.
    @key anl1/z18/satz1 -/
def vielschichtFertigung : Posten :=
  { abschnitt := 3, code := 180, forderungen := [[.thermischeProzesse]] }
/-- III Z 18: Messungen an den Bauteilen.
    @key anl1/z18/satz2 -/
def vielschichtMessung : Posten :=
  { abschnitt := 3, code := 180 }
/-- III Z 23 lit a, b, c: Edelstahlröhrchen mit mindestens 50 km Länge.
    @key anl1/z23/satz1, anl1/z23/lita, anl1/z23/litb, anl1/z23/litc -/
def edelstahlroehrchen : Posten :=
  { abschnitt := 3, code := 230, lits := [10, 20, 30], mindestens := some 50 }
/-- IV Z 1 lit a: Vormaterialien der Spanplatten, die eine Kontinuität bedingen.
    @key anl1/z1/lita/satz1 -/
def vormaterialSpanplatte : Posten :=
  { abschnitt := 4, code := 10, lits := [10], forderungen := [[.kontinuitaet]] }
/-- IV Z 1 lit b: Erzeugung der Spanplatten.
    @key anl1/z1/litb/satz1 -/
def spanplatte : Posten :=
  { abschnitt := 4, code := 10, lits := [20] }
/-- IV Z 2 lit a: Vormaterialien der Faserplatten, die eine Kontinuität bedingen.
    @key anl1/z2/lita -/
def vormaterialFaserplatte : Posten :=
  { abschnitt := 4, code := 20, lits := [10], forderungen := [[.kontinuitaet]] }
/-- IV Z 2 lit b: Erzeugung der Faserplatten.
    @key anl1/z2/litb -/
def faserplatte : Posten :=
  { abschnitt := 4, code := 20, lits := [20] }
/-- IV Z 3: die unbedingt erforderlichen Arbeiten an Holztrockenkammern.
    @key anl1/z3/satz1 -/
def trockenkammern : Posten :=
  { abschnitt := 4, code := 30, forderungen := [[.unbedingt]] }
/-- VI Z 1 lit a Sublit aa: frische Häute an Vormittagen bis 12 Uhr, 1. Mai bis 30. September.
    @key anl1/z1/lita/litaa -/
def haeuteAufsalzen : Posten :=
  { abschnitt := 6, code := 10, lits := [11], fenster := [{ tag := .jeder, bis := 12 * 60, saison := some ⟨5, 1, 9, 30⟩ }] }
/-- VI Z 1 lit a Sublit bb: übrige Arbeiten der Gerberei an Vormittagen bis 12 Uhr.
    @key anl1/z1/lita/litbb, anl1/z1/lita/satz1 -/
def gerbereiVormittag : Posten :=
  { abschnitt := 6, code := 10, lits := [12], fenster := [{ tag := .jeder, bis := 12 * 60 }] }
/-- VI Z 1 lit b Sublit aa: Häute entnehmen, Anlagen bedienen, Qualitätskontrolle.
    @key anl1/z1/litb/litaa -/
def wetWhiteEntnahme : Posten :=
  { abschnitt := 6, code := 10, lits := [21] }
/-- VI Z 1 lit b Sublit bb: Kontroll- und Steuertätigkeiten.
    @key anl1/z1/litb/litbb -/
def wetWhiteSteuerung : Posten :=
  { abschnitt := 6, code := 10, lits := [22] }
/-- VI Z 1 lit b Sublit bb: Weiterführung von Prozessen, die einen ununterbrochenen Fortgang erfordern.
    @key anl1/z1/litb/litbb -/
def wetWhiteWeiterfuehrung : Posten :=
  { abschnitt := 6, code := 10, lits := [22], forderungen := [[.kontinuitaet]] }
/-- VI Z 1 lit b Sublit cc: Verarbeitung von Leimleder mit notwendiger Kontinuität.
    @key anl1/z1/litb/litcc -/
def leimleder : Posten :=
  { abschnitt := 6, code := 10, lits := [23], forderungen := [[.kontinuitaet]] }
/-- VI Z 3: Spinnverfahren.
    @key anl1/z3/satz1, anl1/z3/lita, anl1/z3/litb, anl1/z3/litc, anl1/z3/litd, anl1/z3/lite -/
def spinnerei : Posten :=
  { abschnitt := 6, code := 30, lits := [10, 20, 30, 40, 50] }
/-- VI Z 5: Strickerei.
    @key anl1/z5/satz1, anl1/z5/lita, anl1/z5/litb, anl1/z5/litc, anl1/z5/litd, anl1/z5/lite -/
def strickerei : Posten :=
  { abschnitt := 6, code := 50, lits := [10, 20, 30, 40, 50] }
/-- VI Z 6 lit a: an Feiertagen am Dienstag, Mittwoch oder Donnerstag.
    @key anl1/z6/lita -/
def textilFeiertag : Posten :=
  { abschnitt := 6, code := 60, lits := [10], fenster := [{ tag := .feiertagDiBisDo }], forderungen := [[.unbedingt]] }
/-- VI Z 6 lit b: an zwölf Wochenenden im Kalenderjahr.
    @key anl1/z6/litb -/
def textilWochenende : Posten :=
  { abschnitt := 6, code := 60, lits := [20], fenster := [{ tag := .wochenende, hoechstens := some 12 }], forderungen := [[.unbedingt], [.chargenFortfuehrung]] }
/-- VII Z 1 lit a, b, c: Holzvorbereitung, Kocher, Bleicherei.
    @key anl1/z1/lita/satz1, anl1/z1/litb/satz1, anl1/z1/litc -/
def zellstoff : Posten :=
  { abschnitt := 7, code := 10, lits := [10, 20, 30] }
/-- VII Z 1 lit b: Nebenprodukte, soweit die Fortführung unbedingt notwendig ist.
    @key anl1/z1/litb/satz1 -/
def zellstoffNebenprodukte : Posten :=
  { abschnitt := 7, code := 10, lits := [20], forderungen := [[.kontinuitaet]] }
/-- VII Z 2: Papiererzeugung, soweit im ununterbrochenen Fluss erforderlich.
    @key anl1/z2/satz1 -/
def papier : Posten :=
  { abschnitt := 7, code := 20, forderungen := [[.kontinuitaet]] }
/-- VII Z 3: Holzschleifereien bei Wassermangel an 15 Sonntagen.
    @key anl1/z3/satz1 -/
def holzschleiferei : Posten :=
  { abschnitt := 7, code := 30, fenster := [{ tag := .sonntag, hoechstens := some 15 }], forderungen := [[.wassermangel], [.wasserkraft]] }
/-- VIII Z 1: Getreide in der Erntezeit.
    @key anl1/z1/satz1 -/
def getreide : Posten :=
  { abschnitt := 8, code := 10, forderungen := [[.erntezeit]] }
/-- VIII Z 2 lit a: Kartoffelstärke während der Kampagne.
    @key anl1/z2/lita -/
def kartoffelstaerke : Posten :=
  { abschnitt := 8, code := 20, lits := [10], forderungen := [[.kartoffelkampagne]] }
/-- VIII Z 2 lit b: Abwässer ganzjährig.
    @key anl1/z2/litb -/
def kartoffelAbwasser : Posten :=
  { abschnitt := 8, code := 20, lits := [20] }
/-- VIII Z 6: Kartoffeldauerprodukte während der Kampagne.
    @key anl1/z6/satz1 -/
def kartoffeldauer : Posten :=
  { abschnitt := 8, code := 60, forderungen := [[.kartoffelkampagne]] }
/-- VIII Z 7: Chips und Minifrittes, 1. Juni bis 31. Juli.
    @key anl1/z7/satz1, anl1/z7/satz2 -/
def chips : Posten :=
  { abschnitt := 8, code := 70, fenster := [{ tag := .jeder, saison := some ⟨6, 1, 7, 31⟩ }] }
/-- VIII Z 8: Frittaten und Backerbsen an jedem zweiten Wochenende.
    @key anl1/z8 -/
def frittaten : Posten :=
  { abschnitt := 8, code := 80, fenster := [{ tag := .wochenende }], forderungen := [[.jedesZweiteWochenende]] }
/-- VIII Z 9 lit a, c, d, e: Zucker während der Kampagne.
    @key anl1/z9/satz1, anl1/z9/lita, anl1/z9/litc, anl1/z9/litd, anl1/z9/lite -/
def zucker : Posten :=
  { abschnitt := 8, code := 90, lits := [10, 30, 40, 50], forderungen := [[.kampagne]] }
/-- VIII Z 9 lit b: Verladen der Rüben, soweit aus Witterungsgründen nötig.
    @key anl1/z9/litb -/
def zuckerVerladung : Posten :=
  { abschnitt := 8, code := 90, lits := [20], forderungen := [[.witterung], [.kampagne]] }
/-- VIII Z 10 lit a: Rohmilch und Rohrahm.
    @key anl1/z10/lita/satz1 -/
def rohmilch : Posten :=
  { abschnitt := 8, code := 100, lits := [10] }
/-- VIII Z 10 lit b: Belieferung von Veranstaltungen, Bädern und Eissalons.
    @key anl1/z10/litb/satz1 -/
def milchVeranstaltung : Posten :=
  { abschnitt := 8, code := 100, lits := [20] }
/-- VIII Z 10 lit b: Vorarbeiten und Belieferung des Handels an Sonn- und Feiertagen vor Werktagen ab 18 Uhr.
    @key anl1/z10/litb/satz2 -/
def milchVorabend : Posten :=
  { abschnitt := 8, code := 100, lits := [20], fenster := [{ tag := .sonnFeiertagVorWerktag, von := 18 * 60 }] }
/-- VIII Z 10 lit b: Abfüllen am letzten von mehreren Ruhetagen.
    @key anl1/z10/litb/satz2 -/
def milchAbfuellen : Posten :=
  { abschnitt := 8, code := 100, lits := [20], fenster := [{ tag := .sonnFeiertagVorWerktag }], forderungen := [[.mehrereRuhetage]] }
/-- VIII Z 10 lit c: Butter aus Käsereirahm.
    @key anl1/z10/litc/satz1 -/
def butterKaeserei : Posten :=
  { abschnitt := 8, code := 100, lits := [30] }
/-- VIII Z 10 lit c: Butter aus Molkereirahm an zwölf Wochenenden oder Feiertagen.
    @key anl1/z10/litc/satz1 -/
def butterMolkerei : Posten :=
  { abschnitt := 8, code := 100, lits := [30], fenster := [{ tag := .wochenendeOderFeiertag, hoechstens := some 12 }] }
/-- VIII Z 10 lit d Sublit aa: Fertiger füllen, Fettgehalt, Kesselmilch.
    @key anl1/z10/litd/litaa -/
def frischkaese : Posten :=
  { abschnitt := 8, code := 100, lits := [41] }
/-- VIII Z 10 lit d Sublit aa: Topfen an zwölf Wochenenden oder Feiertagen.
    @key anl1/z10/litd/litaa -/
def topfen : Posten :=
  { abschnitt := 8, code := 100, lits := [41], fenster := [{ tag := .wochenendeOderFeiertag, hoechstens := some 12 }] }
/-- VIII Z 10 lit d Sublit bb: Fertiger füllen und Käsebruch verarbeiten.
    @key anl1/z10/litd/litbb -/
def hartkaese : Posten :=
  { abschnitt := 8, code := 100, lits := [42] }
/-- VIII Z 10 lit d Sublit bb: unbedingt notwendige Arbeiten am Salzbad und in den Lagerräumen.
    @key anl1/z10/litd/litbb -/
def salzbad : Posten :=
  { abschnitt := 8, code := 100, lits := [42], forderungen := [[.unbedingt]] }
/-- VIII Z 10 lit d Sublit bb: Abpacken bei Gefahr des Verderbens an zwölf Wochenenden oder Feiertagen.
    @key anl1/z10/litd/litbb -/
def kaeseAbpacken : Posten :=
  { abschnitt := 8, code := 100, lits := [42], fenster := [{ tag := .wochenendeOderFeiertag, hoechstens := some 12 }], forderungen := [[.gegenVerderb]] }
/-- VIII Z 10 lit e Sublit aa, bb: Milch- und Kaseintrocknung.
    @key anl1/z10/lite/litaa, anl1/z10/lite/litbb -/
def milchtrocknung : Posten :=
  { abschnitt := 8, code := 100, lits := [51, 52] }
/-- VIII Z 10 lit e Sublit cc: Nasskasein an zwölf Wochenenden oder Feiertagen.
    @key anl1/z10/lite/litcc -/
def nasskasein : Posten :=
  { abschnitt := 8, code := 100, lits := [53], fenster := [{ tag := .wochenendeOderFeiertag, hoechstens := some 12 }] }
/-- VIII Z 13 lit a: Kochsalat.
    @key anl1/z13/lita, anl1/z13/satz1 -/
def tkKochsalat : Posten :=
  { abschnitt := 8, code := 130, lits := [10], fenster := [{ tag := .jeder, saison := some ⟨6, 1, 8, 15⟩ }] }
/-- VIII Z 13 lit b: Erdbeeren.
    @key anl1/z13/litb -/
def tkErdbeeren : Posten :=
  { abschnitt := 8, code := 130, lits := [20], fenster := [{ tag := .jeder, saison := some ⟨6, 1, 7, 15⟩ }] }
/-- VIII Z 13 lit c: Erbsen.
    @key anl1/z13/litc -/
def tkErbsen : Posten :=
  { abschnitt := 8, code := 130, lits := [30], fenster := [{ tag := .jeder, saison := some ⟨6, 1, 7, 31⟩ }] }
/-- VIII Z 13 lit d: Bohnen, vier Wochenenden während der Ernte und 15. August.
    @key anl1/z13/litd -/
def tkBohnen : Posten :=
  { abschnitt := 8, code := 130, lits := [40], fenster := [{ tag := .wochenende, hoechstens := some 4 },
      { tag := .jeder, saison := some ⟨8, 15, 8, 15⟩ }], forderungen := [[.erntezeit]] }
/-- VIII Z 13 lit e: Blattspinat, 10. April bis 15. Juni und 16. August bis 15. November.
    @key anl1/z13/lite -/
def tkSpinat : Posten :=
  { abschnitt := 8, code := 130, lits := [50], fenster := [{ tag := .jeder, saison := some ⟨4, 10, 6, 15⟩ },
      { tag := .jeder, saison := some ⟨8, 16, 11, 15⟩ }] }
/-- VIII Z 13 lit f: Tomatenmark, ein Wochenende und ein Feiertag im August.
    @key anl1/z13/litf -/
def tkTomatenmark : Posten :=
  { abschnitt := 8, code := 130, lits := [60], fenster := [{ tag := .wochenende, saison := some ⟨8, 1, 8, 31⟩, hoechstens := some 1 },
      { tag := .feiertag, saison := some ⟨8, 1, 8, 31⟩, hoechstens := some 1 }] }
/-- VIII Z 13 lit g: sonstige Tiefgefrierwaren, fünf Wochenenden und ein Feiertag während der Ernte.
    @key anl1/z13/litg -/
def tkSonstige : Posten :=
  { abschnitt := 8, code := 130, lits := [70], fenster := [{ tag := .wochenende, hoechstens := some 5 },
      { tag := .feiertag, hoechstens := some 1 }], forderungen := [[.erntezeit]] }
/-- VIII Z 14 lit a Sublit aa: Erbsenkonserven.
    @key anl1/z14/lita/satz1, anl1/z14/lita/s1, anl1/z14/satz1 -/
def konserveErbsen : Posten :=
  { abschnitt := 8, code := 140, lits := [11], fenster := [{ tag := .jeder, saison := some ⟨6, 1, 7, 31⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]] }
/-- VIII Z 14 lit a Sublit bb: Bohnenkonserven.
    @key anl1/z14/lita/litbb -/
def konserveBohnen : Posten :=
  { abschnitt := 8, code := 140, lits := [12], fenster := [{ tag := .wochenende, hoechstens := some 4 },
      { tag := .jeder, saison := some ⟨8, 15, 8, 15⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss], [.erntezeit]] }
/-- VIII Z 14 lit a Sublit cc: Tomatenmark.
    @key anl1/z14/lita/litcc -/
def konserveTomaten : Posten :=
  { abschnitt := 8, code := 140, lits := [13], fenster := [{ tag := .jeder, saison := some ⟨8, 15, 9, 30⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]] }
/-- VIII Z 14 lit a Sublit dd: Gurken.
    @key anl1/z14/lita/litdd -/
def konserveGurken : Posten :=
  { abschnitt := 8, code := 140, lits := [14], fenster := [{ tag := .jeder, saison := some ⟨7, 10, 9, 10⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]] }
/-- VIII Z 14 lit a Sublit ee: Zuckermais.
    @key anl1/z14/lita/litee -/
def konserveMais : Posten :=
  { abschnitt := 8, code := 140, lits := [15], fenster := [{ tag := .jeder, saison := some ⟨8, 15, 9, 30⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]] }
/-- VIII Z 14 lit a Sublit ff: Kirschen.
    @key anl1/z14/lita/litff -/
def konserveKirschen : Posten :=
  { abschnitt := 8, code := 140, lits := [16], fenster := [{ tag := .jeder, saison := some ⟨6, 15, 7, 30⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]] }
/-- VIII Z 14 lit a Sublit gg: Pflaumen.
    @key anl1/z14/lita/litgg -/
def konservePflaumen : Posten :=
  { abschnitt := 8, code := 140, lits := [17], fenster := [{ tag := .jeder, saison := some ⟨9, 1, 9, 30⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]] }
/-- VIII Z 14 lit b Sublit aa: Sauerprodukte, Überwachung der Gärung.
    @key anl1/z14/lita/litb -/
def konserveSauer : Posten :=
  { abschnitt := 8, code := 140, lits := [21] }
/-- VIII Z 14 lit b Sublit bb: Erdbeeren.
    @key anl1/z14/lita/litbb -/
def verarbeitungErdbeeren : Posten :=
  { abschnitt := 8, code := 140, lits := [22], fenster := [{ tag := .jeder, saison := some ⟨6, 1, 7, 15⟩ }] }
/-- VIII Z 14 lit b Sublit cc: Marillen.
    @key anl1/z14/lita/litcc -/
def verarbeitungMarillen : Posten :=
  { abschnitt := 8, code := 140, lits := [23], fenster := [{ tag := .jeder, saison := some ⟨7, 15, 8, 15⟩ }] }
/-- VIII Z 14 lit b Sublit dd: Waldpilze.
    @key anl1/z14/lita/litdd -/
def verarbeitungPilze : Posten :=
  { abschnitt := 8, code := 140, lits := [24], fenster := [{ tag := .jeder, saison := some ⟨7, 1, 9, 30⟩ }], forderungen := [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]] }
/-- VIII Z 14 lit b Sublit ee: sonstiges leicht verderbliches Obst und Gemüse.
    @key anl1/z14/lita/litee -/
def verarbeitungSonstiges : Posten :=
  { abschnitt := 8, code := 140, lits := [25], fenster := [{ tag := .jeder, saison := some ⟨5, 15, 10, 31⟩ }] }
/-- VIII Z 15: Säfte, 1. Juni bis 15. Dezember.
    @key anl1/z15/satz1, anl1/z15/z1 -/
def saefte : Posten :=
  { abschnitt := 8, code := 150, fenster := [{ tag := .jeder, saison := some ⟨6, 1, 12, 15⟩ }] }
/-- VIII Z 16 lit a Sublit aa: Zichorie, 1. September bis 15. Dezember.
    @key anl1/z16/lita/litaa, anl1/z16/lita/satz1, anl1/z16/satz1 -/
def zichorie : Posten :=
  { abschnitt := 8, code := 160, lits := [11], fenster := [{ tag := .jeder, saison := some ⟨9, 1, 12, 15⟩ }] }
/-- VIII Z 16 lit a Sublit bb: Rohfeigen, 1. November bis 30. Juni.
    @key anl1/z16/lita/litbb -/
def rohfeigen : Posten :=
  { abschnitt := 8, code := 160, lits := [12], fenster := [{ tag := .jeder, saison := some ⟨11, 1, 6, 30⟩ }] }
/-- VIII Z 16 lit b: Extrahieren von Kaffee.
    @key anl1/z16/litb -/
def kaffeeExtrakt : Posten :=
  { abschnitt := 8, code := 160, lits := [20] }
/-- VIII Z 18 lit a: Führung der Gärung.
    @key anl1/z18/lita -/
def biergaerung : Posten :=
  { abschnitt := 8, code := 180, lits := [10] }
/-- VIII Z 18 lit b: Brauen im Sudhaus am Sonntag ab 20 Uhr.
    @key anl1/z18/litb -/
def sudhaus : Posten :=
  { abschnitt := 8, code := 180, lits := [20], fenster := [{ tag := .sonntag, von := 20 * 60 }] }
/-- VIII Z 18 lit c: Bier in Ausflugsgebiete und zu Bädern, 15. Mai bis 31. August.
    @key anl1/z18/litc -/
def bierAusflug : Posten :=
  { abschnitt := 8, code := 180, lits := [30], fenster := [{ tag := .jeder, saison := some ⟨5, 15, 8, 31⟩ }], forderungen := [[.ausflugsgebietOderBad]] }
/-- VIII Z 18 lit c: Bier zu behördlich genehmigten Veranstaltungen.
    @key anl1/z18/litc -/
def bierVeranstaltung : Posten :=
  { abschnitt := 8, code := 180, lits := [30], forderungen := [[.genehmigteVeranstaltung]] }
/-- VIII Z 22 lit a Sublit aa: Übernahme der Melasse während der Kampagne.
    @key anl1/z22/lita/litaa -/
def melasseUebernahme : Posten :=
  { abschnitt := 8, code := 220, lits := [11], forderungen := [[.kampagne]] }
/-- VIII Z 22 lit a Sublit bb: Maischen an Feiertagen und drei Wochenenden.
    @key anl1/z22/lita/litbb -/
def alkoholMaischen : Posten :=
  { abschnitt := 8, code := 220, lits := [12], fenster := [{ tag := .feiertag },
      { tag := .wochenende, hoechstens := some 3 }] }
/-- VIII Z 22 lit b: Alkohol aus Knollen- und Körnerfrüchten durch zehn Monate im Jahr; die Zahl ist der wievielte Monat.
    @key anl1/z22/litb -/
def alkoholKnollen : Posten :=
  { abschnitt := 8, code := 220, lits := [20], fenster := [{ tag := .jeder, hoechstens := some 10 }] }
/-- VIII Z 23 lit a: Übernahme der Melasse während der Kampagne.
    @key anl1/z23/lita -/
def hefeUebernahme : Posten :=
  { abschnitt := 8, code := 230, lits := [10], forderungen := [[.kampagne]] }
/-- VIII Z 23 lit b: Hefegärung an Feiertagen und drei Wochenenden.
    @key anl1/z23/litb -/
def hefeGaerung : Posten :=
  { abschnitt := 8, code := 230, lits := [20], fenster := [{ tag := .feiertag },
      { tag := .wochenende, hoechstens := some 3 }] }
/-- VIII Z 23 lit c: Hefeverpackung an drei Wochenenden.
    @key anl1/z23/litc -/
def hefeVerpackung : Posten :=
  { abschnitt := 8, code := 230, lits := [30], fenster := [{ tag := .wochenende, hoechstens := some 3 }] }
/-- VIII Z 25: Trauben übernehmen, abpressen, Gärung überwachen.
    @key anl1/z25/lita, anl1/z25/litb, anl1/z25/litc -/
def weinkellerei : Posten :=
  { abschnitt := 8, code := 250, lits := [10, 20, 30] }
/-- VIII Z 26: Quellwässer, 15. Mai bis 31. August.
    @key anl1/z26/satz1, anl1/z26/satz2 -/
def quellwasser : Posten :=
  { abschnitt := 8, code := 260, fenster := [{ tag := .jeder, saison := some ⟨5, 15, 8, 31⟩ }] }
/-- VIII Z 28: Bandtabak, soweit im kontinuierlichen Fluss erforderlich.
    @key anl1/z28/satz1 -/
def bandtabak : Posten :=
  { abschnitt := 8, code := 280, forderungen := [[.kontinuitaet]] }
/-- IX Z 1: Schwefelsäure und ihre Salze.
    @key anl1/z1/lita/satz1, anl1/z1/litb/satz1, anl1/z1/litc, anl1/z1/litd -/
def schwefel : Posten :=
  { abschnitt := 9, code := 10, lits := [10, 20, 30, 40] }
/-- IX Z 2: Salpetersäure und Nitrate.
    @key anl1/z2/lita, anl1/z2/litb -/
def salpeter : Posten :=
  { abschnitt := 9, code := 20, lits := [10, 20] }
/-- IX Z 7: Ätzalkalien und Chlor.
    @key anl1/z7/lita, anl1/z7/litb -/
def aetzalkalien : Posten :=
  { abschnitt := 9, code := 70, lits := [10, 20] }
/-- IX Z 9: Ammoniak und Ammonsalze.
    @key anl1/z9/lita, anl1/z9/litb, anl1/z9/litc, anl1/z9/litd -/
def ammoniak : Posten :=
  { abschnitt := 9, code := 90, lits := [10, 20, 30, 40] }
/-- IX Z 15: Aufschluss-, Extraktions- und Reduktionsanlagen für Bor, Molybdän, Nickel und seltene Erden.
    @key anl1/z15/satz1 -/
def seltenmetalle : Posten :=
  { abschnitt := 9, code := 150 }
/-- IX Z 15: Sinteranlagen, soweit sie mit Reduktionsöfen in Verbindung stehen. @key anl1/z15/satz1 -/
def sinteranlagen : Posten :=
  { abschnitt := 9, code := 150, forderungen := [[.reduktionsofenVerbunden]] }
/-- IX Z 57: Aufschwefeln und Schmelzen der Reaktionsgemische für Reibbelag-Additive. @key anl1/z57 -/
def reibbelagAdditive : Posten :=
  { abschnitt := 9, code := 570 }
/-- IX Z 57: vor- und nachgeschaltete Prozesse, die unbedingt notwendig sind. @key anl1/z57 -/
def reibbelagNebenprozesse : Posten :=
  { abschnitt := 9, code := 570, forderungen := [[.unbedingt]] }
/-- IX Z 22 lit a, c, d, e: verdichtete oder verflüssigte Gase.
    @key anl1/z22/lita/satz1, anl1/z22/litc, anl1/z22/litd, anl1/z22/lite -/
def gaseGase : Posten :=
  { abschnitt := 9, code := 220, lits := [10, 30, 40, 50] }
/-- IX Z 22 lit b: Kohlensäure, 15. Mai bis einschließlich 15. August.
    @key anl1/z22/litb -/
def kohlensaeure : Posten :=
  { abschnitt := 9, code := 220, lits := [20], fenster := [{ tag := .jeder, saison := some ⟨5, 15, 8, 15⟩ }] }
/-- IX Z 24 lit a, b, c, e: organische Säuren.
    @key anl1/z24/lita, anl1/z24/litb, anl1/z24/litc, anl1/z24/lite -/
def organischeSaeuren : Posten :=
  { abschnitt := 9, code := 240, lits := [10, 20, 30, 50] }
/-- IX Z 24 lit d: andere organische Säuren mit notwendiger Kontinuität.
    @key anl1/z24/litd -/
def andereSaeuren : Posten :=
  { abschnitt := 9, code := 240, lits := [40], forderungen := [[.kontinuitaet]] }
/-- IX Z 26: Harnstoff und Derivate.
    @key anl1/z26/lita, anl1/z26/litb -/
def harnstoff : Posten :=
  { abschnitt := 9, code := 260, lits := [10, 20] }
/-- IX Z 27: Rohtorfgewinnung, 1. April bis 31. Oktober an höchstens fünf Sonn- oder Feiertagen.
    @key anl1/z27 -/
def rohtorf : Posten :=
  { abschnitt := 9, code := 270, fenster := [{ tag := .sonnFeiertag, saison := some ⟨4, 1, 10, 31⟩, hoechstens := some 5 }], forderungen := [[.witterung]] }
/-- IX Z 30: Mehrzweckanlagen mit notwendiger Kontinuität.
    @key anl1/z30/satz1 -/
def mehrzweckanlagen : Posten :=
  { abschnitt := 9, code := 300, forderungen := [[.kontinuitaet]] }
/-- IX Z 31: Blutderivate und Impfstoffe, wenn nicht verhinderbar und aus biologischen oder chemischen Gründen nötig.
    @key anl1/z31 -/
def blutderivate : Posten :=
  { abschnitt := 9, code := 310, forderungen := [[.nichtVerhinderbar], [.biologischOderChemischNotwendig]] }
/-- IX Z 32: Olefine und Alkohole.
    @key anl1/z32/lita, anl1/z32/litb -/
def petrochemie : Posten :=
  { abschnitt := 9, code := 320, lits := [10, 20] }
/-- IX Z 35: synthetische Spinnstoffe und Splitfasern.
    @key anl1/z35/lita, anl1/z35/litb -/
def spinnstoffe : Posten :=
  { abschnitt := 9, code := 350, lits := [10, 20] }
/-- IX Z 40: Kunststoffverarbeitung mit mehr als 50 kg je Stunde oder mehr als vier Stunden Anlaufzeit.
    @key anl1/z40/satz1, anl1/z40/lita, anl1/z40/litb, anl1/z40/s1/satz1, anl1/z40/s1/satz2, anl1/z40/s1/satz3 -/
def kunststoffAnlagen : Posten :=
  { abschnitt := 9, code := 400, lits := [10, 20], forderungen := [[.durchsatzOderAnheizzeit]] }
/-- IX Z 40: Recyceln ausgeschiedener Kunststoffe im kontinuierlichen Anschluss.
    @key anl1/z40/s1/satz1 -/
def kunststoffRecycling : Posten :=
  { abschnitt := 9, code := 400, lits := [10, 20], forderungen := [[.durchsatzOderAnheizzeit], [.kontinuierlicherStofffluss]] }
/-- IX Z 40a: Arbeiten, die nur beim Betriebsstillstand des Auftraggebers möglich sind.
    @key anl1/z40a -/
def kunststoffStillstand : Posten :=
  { abschnitt := 9, code := 401, forderungen := [[.betriebsstillstandAuftraggeber]] }
/-- IX Z 41: Polycarbonat, höchstens zwei Wochenenden hintereinander (Maß) und 14 im Jahr (Zahl).
    @key anl1/z41 -/
def polycarbonat : Posten :=
  { abschnitt := 9, code := 410, fenster := [{ tag := .wochenendeOderFeiertag, hoechstens := some 14 }], forderungen := [[.massgenauigkeit]], maximal := some 2 }
/-- IX Z 42: Imprägnieren mit Anlaufzeit von mehr als vier Stunden.
    @key anl1/z42 -/
def impraegnieren : Posten :=
  { abschnitt := 9, code := 420, mehrAls := some 4 }
/-- IX Z 46: Überwachen der vor Beginn der Wochenendruhe angezündeten Meiler.
    @key anl1/z46 -/
def meiler : Posten :=
  { abschnitt := 9, code := 460, forderungen := [[.vorRuheAngezuendet]] }
/-- IX Z 47 lit a, c: Entladen, Lagern, Ableiten.
    @key anl1/z47/lita, anl1/z47/litc -/
def erdoelLager : Posten :=
  { abschnitt := 9, code := 470, lits := [10, 30] }
/-- IX Z 47 lit b: Verarbeitungsanlagen mit notwendiger Kontinuität.
    @key anl1/z47/litb -/
def erdoelAnlagen : Posten :=
  { abschnitt := 9, code := 470, lits := [20], forderungen := [[.kontinuitaet]] }
/-- IX Z 51: Trockenöfen, wenn die Trocknung sofort anschließen muss.
    @key anl1/z51 -/
def isoliermaterial : Posten :=
  { abschnitt := 9, code := 510, forderungen := [[.sofortigerAnschluss]] }
/-- IX Z 58: medizinische Probenentnahmesysteme, seit 18. Oktober 2025.
    @key anl1/z58/satz1, anl1/z58/lita, anl1/z58/litb, anl1/z58/s1, anl1/z58/s2 -/
def probenentnahme : Posten :=
  { abschnitt := 9, code := 580, lits := [10, 20], seit := novelle2025 }
/-- X Z 1 lit a: unbedingt erforderliche Arbeiten an Energie- und Wasseranlagen.
    @key anl1/z1/lita/satz1 -/
def energieBetrieb : Posten :=
  { abschnitt := 10, code := 10, lits := [10], forderungen := [[.unbedingt]] }
/-- X Z 1 lit b: Arbeiten, die nur bei Einschränkung oder Abschaltung gehen.
    @key anl1/z1/litb/satz1 -/
def energieAbschaltung : Posten :=
  { abschnitt := 10, code := 10, lits := [20], forderungen := [[.nurBeiEinschraenkung]] }
/-- X Z 3: Müllabfuhr, sofern sie in der Ruhe durchgeführt werden muss.
    @key anl1/z3/satz1 -/
def muellabfuhr : Posten :=
  { abschnitt := 10, code := 30, forderungen := [[.mussInRuhe]] }
/-- X Z 4: unaufschiebbare Störungsbehebung an Kanälen.
    @key anl1/z4/satz1 -/
def kanalStoerung : Posten :=
  { abschnitt := 10, code := 40, forderungen := [[.unaufschiebbar]] }
/-- X Z 4: Bedienen und Überwachen der Kläranlagen.
    @key anl1/z4/satz1 -/
def klaeranlage : Posten :=
  { abschnitt := 10, code := 40 }

/-- Alle gerechneten Zeilen der Abschnitte II bis X. -/
def postenIndustrie : List Posten :=
  [saegegatter, steinTrocknen, steinTunnelofen, ziegelFormen, ziegelTrocknen, ziegelBrennen, ziegelofenAnzuenden,
   tonwaren, eisenhuette, eisenhuetteElektro, bloeckePutzen, walzwerk, gluehofenVerformung, gluehofenLang,
   gluehExplosion, gussSchweissen, gluehanlagen, gluehanlagenPruefung, massegalvanik, metallGewinnung,
   metallWalzwerk, pressblech, giessereiEisen, giessereiNichteisen, formenAnwaermenEisen,
   formenAnwaermenNichteisen, grossgussEisen, grossgussNichteisen, formenTrocknenEisen,
   formenTrocknenNichteisen, aluschrott, kabel, grossmaschinenTrocknen, grosstrafoPruefung, konservendosen,
   antriebselemente, schaltungen, bimetall, vielschichtFertigung, vielschichtMessung, edelstahlroehrchen,
   vormaterialSpanplatte, spanplatte, vormaterialFaserplatte, faserplatte, trockenkammern, haeuteAufsalzen,
   gerbereiVormittag, wetWhiteEntnahme, wetWhiteSteuerung, wetWhiteWeiterfuehrung, leimleder, spinnerei,
   strickerei, textilFeiertag, textilWochenende, zellstoff, zellstoffNebenprodukte, papier, holzschleiferei,
   getreide, kartoffelstaerke, kartoffelAbwasser, kartoffeldauer, chips, frittaten, zucker, zuckerVerladung,
   rohmilch, milchVeranstaltung, milchVorabend, milchAbfuellen, butterKaeserei, butterMolkerei, frischkaese,
   topfen, hartkaese, salzbad, kaeseAbpacken, milchtrocknung, nasskasein, tkKochsalat, tkErdbeeren, tkErbsen,
   tkBohnen, tkSpinat, tkTomatenmark, tkSonstige, konserveErbsen, konserveBohnen, konserveTomaten,
   konserveGurken, konserveMais, konserveKirschen, konservePflaumen, konserveSauer, verarbeitungErdbeeren,
   verarbeitungMarillen, verarbeitungPilze, verarbeitungSonstiges, saefte, zichorie, rohfeigen, kaffeeExtrakt,
   biergaerung, sudhaus, bierAusflug, bierVeranstaltung, melasseUebernahme, alkoholMaischen, alkoholKnollen,
   hefeUebernahme, hefeGaerung, hefeVerpackung, weinkellerei, quellwasser, bandtabak, schwefel, salpeter,
   aetzalkalien, ammoniak, seltenmetalle, sinteranlagen, reibbelagAdditive, reibbelagNebenprozesse, gaseGase, kohlensaeure, organischeSaeuren, andereSaeuren, harnstoff, rohtorf,
   mehrzweckanlagen, blutderivate, petrochemie, spinnstoffe, kunststoffAnlagen, kunststoffRecycling,
   kunststoffStillstand, polycarbonat, impraegnieren, meiler, erdoelLager, erdoelAnlagen, isoliermaterial,
   probenentnahme, energieBetrieb, energieAbschaltung, muellabfuhr, kanalStoerung, klaeranlage]

/-- Gilt die Zeile an dem Tag nach ihrer Jahreszeit (irgendein Fenster)? -/
private def inJahreszeit (p : Posten) (d : Datum) : Bool := p.fenster.any (fun f => f.saison.all (inSaison · d))

/-- **Satz (Jahreszeiten):** Je Zeile zählen der erste und der letzte Tag mit, der Tag davor und danach nicht. -/
theorem industrie_saisonen :
    [(konserveErbsen, (5, 31), (6, 1), (7, 31), (8, 1)), (tkKochsalat, (5, 31), (6, 1), (8, 15), (8, 16)),
     (tkErdbeeren, (5, 31), (6, 1), (7, 15), (7, 16)), (tkErbsen, (5, 31), (6, 1), (7, 31), (8, 1)),
     (chips, (5, 31), (6, 1), (7, 31), (8, 1)), (konserveTomaten, (8, 14), (8, 15), (9, 30), (10, 1)),
     (konserveGurken, (7, 9), (7, 10), (9, 10), (9, 11)), (konserveMais, (8, 14), (8, 15), (9, 30), (10, 1)),
     (konserveKirschen, (6, 14), (6, 15), (7, 30), (7, 31)), (konservePflaumen, (8, 31), (9, 1), (9, 30), (10, 1)),
     (verarbeitungErdbeeren, (5, 31), (6, 1), (7, 15), (7, 16)), (verarbeitungMarillen, (7, 14), (7, 15), (8, 15), (8, 16)),
     (verarbeitungPilze, (6, 30), (7, 1), (9, 30), (10, 1)), (verarbeitungSonstiges, (5, 14), (5, 15), (10, 31), (11, 1)),
     (saefte, (5, 31), (6, 1), (12, 15), (12, 16)), (zichorie, (8, 31), (9, 1), (12, 15), (12, 16)),
     (rohfeigen, (10, 31), (11, 1), (6, 30), (7, 1)), (quellwasser, (5, 14), (5, 15), (8, 31), (9, 1)),
     (bierAusflug, (5, 14), (5, 15), (8, 31), (9, 1)), (kohlensaeure, (5, 14), (5, 15), (8, 15), (8, 16)),
     (haeuteAufsalzen, (4, 30), (5, 1), (9, 30), (10, 1)), (rohtorf, (3, 31), (4, 1), (10, 31), (11, 1))].all
      (fun (p, v, a, e, n) =>
        !inJahreszeit p ⟨2027, v.1, v.2⟩ && inJahreszeit p ⟨2027, a.1, a.2⟩ && inJahreszeit p ⟨2027, e.1, e.2⟩
          && !inJahreszeit p ⟨2027, n.1, n.2⟩) = true := by decide

/-- **Satz (Polycarbonat):** Zwei Wochenenden hintereinander und höchstens 14 im Jahr: Das dritte hintereinander und das
    15. im Jahr deckt die Zeile nicht (Sonntag, 3. Jänner 2027). -/
theorem polycarbonat_grenzen :
    [(some 2, some 14), (some 3, some 14), (some 2, some 15), (none, some 1)].map
        (fun z => zulaessig polycarbonat .ja (fun _ => .ja) z.1 ⟨2027, 1, 3⟩ 600 z.2)
      = [some .ja, some .nein, some .nein, some .offen] := by decide +kernel

/-- **Satz (Bedingungen der Buchstaben):** Ohne Tunnelofen deckt die Zeile zum Brennen nichts; ohne Angabe bleibt es offen.
    Die Gießereien brauchen automatische Anlagen oder Großguss, die Nichteisengießereien nicht. -/
theorem bedingungen_je_buchstabe :
    [Wertung.ja, .nein, .offen].map (fun w => zulaessig ziegelBrennen .ja (fun _ => w) none ⟨2027, 1, 3⟩ 600 none)
      = [some .ja, some .nein, some .offen]
    ∧ (zulaessig giessereiEisen .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none,
       zulaessig giessereiNichteisen .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none) = (some .nein, some .ja) := by decide +kernel

/-- **Satz (Zeilen und Bedingungen):** Jede gerechnete Zeile dieses Moduls mit Abschnitt, Ziffer und ihren Bedingungen
    (außen müssen alle vorliegen, innen genügt eine). Die Tabelle hält die Kodierung fest; dass sie zum Text passt,
    prüft sie nicht. -/
theorem zeilen_industrie :
    postenIndustrie.map Posten.zeile
      =
     [(2020, []), (2090, []), (2090, [[.tunnelofen]]), (2100, [[.kontinuitaet]]), (2100, []), (2100,
      [[.tunnelofen]]), (2100, [[.tunnelofen]]), (2110, []), (3010, []), (3010, []), (3010, []), (3010,
      [[.kontinuitaet, .kontinuierlicheWaermebehandlung]]), (3010, [[.warmbehandlungNoetig]]), (3010, []), (3010,
      []), (3010, []), (3020, []), (3020, [[.unbedingt]]), (3020, []), (3030, []), (3030, [[.kontinuitaet]]), (3030,
      [[.konstanteTemperatur]]), (3040, [[.automatikOderGrossguss]]), (3040, []), (3040,
      [[.automatikOderGrossguss]]), (3040, []), (3040, [[.automatikOderGrossguss]]), (3040, []), (3040,
      [[.automatikOderGrossguss]]), (3040, []), (3040, []), (3070, []), (3100, []), (3100, []), (3130,
      [[.vorratReichtNicht]]), (3140, [[.vollkontinuierlich]]), (3150, [[.vollkontinuierlich]]), (3160,
      [[.konstanteTemperatur]]), (3180, [[.thermischeProzesse]]), (3180, []), (3230, []), (4010, [[.kontinuitaet]]),
      (4010, []), (4020, [[.kontinuitaet]]), (4020, []), (4030, [[.unbedingt]]), (6010, []), (6010, []), (6010, []),
      (6010, []), (6010, [[.kontinuitaet]]), (6010, [[.kontinuitaet]]), (6030, []), (6050, []), (6060,
      [[.unbedingt]]), (6060, [[.unbedingt], [.chargenFortfuehrung]]), (7010, []), (7010, [[.kontinuitaet]]), (7020,
      [[.kontinuitaet]]), (7030, [[.wassermangel], [.wasserkraft]]), (8010, [[.erntezeit]]), (8020,
      [[.kartoffelkampagne]]), (8020, []), (8060, [[.kartoffelkampagne]]), (8070, []), (8080,
      [[.jedesZweiteWochenende]]), (8090, [[.kampagne]]), (8090, [[.witterung], [.kampagne]]), (8100, []), (8100,
      []), (8100, []), (8100, [[.mehrereRuhetage]]), (8100, []), (8100, []), (8100, []), (8100, []), (8100, []),
      (8100, [[.unbedingt]]), (8100, [[.gegenVerderb]]), (8100, []), (8100, []), (8130, []), (8130, []), (8130, []),
      (8130, [[.erntezeit]]), (8130, []), (8130, []), (8130, [[.erntezeit]]), (8140, [[.nurUebernahmeOderLagern,
      .kontinuierlicherStofffluss]]), (8140, [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss],
      [.erntezeit]]), (8140, [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]]), (8140,
      [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]]), (8140, [[.nurUebernahmeOderLagern,
      .kontinuierlicherStofffluss]]), (8140, [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]]), (8140,
      [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]]), (8140, []), (8140, []), (8140, []), (8140,
      [[.nurUebernahmeOderLagern, .kontinuierlicherStofffluss]]), (8140, []), (8150, []), (8160, []), (8160, []),
      (8160, []), (8180, []), (8180, []), (8180, [[.ausflugsgebietOderBad]]), (8180, [[.genehmigteVeranstaltung]]),
      (8220, [[.kampagne]]), (8220, []), (8220, []), (8230, [[.kampagne]]), (8230, []), (8230, []), (8250, []),
      (8260, []), (8280, [[.kontinuitaet]]), (9010, []), (9020, []), (9070, []), (9090, []), (9150, []), (9150,
      [[.reduktionsofenVerbunden]]), (9570, []), (9570, [[.unbedingt]]), (9220, []), (9220, []), (9240, []), (9240,
      [[.kontinuitaet]]), (9260, []), (9270, [[.witterung]]), (9300, [[.kontinuitaet]]), (9310,
      [[.nichtVerhinderbar], [.biologischOderChemischNotwendig]]), (9320, []), (9350, []), (9400,
      [[.durchsatzOderAnheizzeit]]), (9400, [[.durchsatzOderAnheizzeit], [.kontinuierlicherStofffluss]]), (9401,
      [[.betriebsstillstandAuftraggeber]]), (9410, [[.massgenauigkeit]]), (9420, []), (9460,
      [[.vorRuheAngezuendet]]), (9470, []), (9470, [[.kontinuitaet]]), (9510, [[.sofortigerAnschluss]]), (9580, []),
      (10010, [[.unbedingt]]), (10010, [[.nurBeiEinschraenkung]]), (10030, [[.mussInRuhe]]), (10040,
      [[.unaufschiebbar]]), (10040, [])] := by decide +kernel

set_option synthInstance.maxSize 1024 in
/-- **Satz (Zeitangaben):** Alle Fenster, Jahreszeiten, Uhrzeiten, Höchstzahlen und Schwellen dieses Moduls; Zeilen, die hier
    fehlen, haben keine. -/
theorem zeiten_industrie :
    (postenIndustrie.filter Posten.hatZeit).map Posten.zeit
      =
     [(2020, [], [], some 144, none, { jahr := 2019, monat := 4, tag := 16 }, none), (2100,
      [{ tag := .samstag, von := 0, bis := 1081, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3010,
      [{ tag := .sonnFeiertag, von := 1080, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3010, [], [], some 24, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3010, [], [], some 24, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3040,
      [{ tag := .sonnFeiertag, von := 1080, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3040,
      [{ tag := .sonnFeiertag, von := 1080, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3040, [], [], some 8, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3040, [], [], some 8, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3040, [], [], some 132, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3040, [], [], some 132, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3100, [], [], none, some 20,
      { jahr := 2019, monat := 4, tag := 16 }, none), (3130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 10, bt := 31 }, hoechstens := none },
      { tag := .samstag, von := 0, bis := 1440, saison := some { vm := 11, vt := 1, bm := 11, bt := 30 }, hoechstens := some 2 }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (3230, [], [], none, some 50,
      { jahr := 2019, monat := 4, tag := 16 }, none), (6010,
      [{ tag := .jeder, von := 0, bis := 720, saison := some { vm := 5, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (6010,
      [{ tag := .jeder, von := 0, bis := 720, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (6060,
      [{ tag := .feiertagDiBisDo, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (6060,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 12 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (7030,
      [{ tag := .sonntag, von := 0, bis := 1440, saison := none, hoechstens := some 15 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8070,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8080,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8100,
      [{ tag := .sonnFeiertagVorWerktag, von := 1080, bis := 1440, saison := none, hoechstens := none }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (8100,
      [{ tag := .sonnFeiertagVorWerktag, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (8100,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 12 }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (8100,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 12 }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (8100,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 12 }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (8100,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 12 }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, none), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8130,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 4 },
      { tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 4, vt := 10, bm := 6, bt := 15 }, hoechstens := none },
      { tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 16, bm := 11, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8130,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := some { vm := 8, vt := 1, bm := 8, bt := 31 }, hoechstens := some 1 },
      { tag := .feiertag, von := 0, bis := 1440, saison := some { vm := 8, vt := 1, bm := 8, bt := 31 }, hoechstens := some 1 }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8130,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 5 },
      { tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := some 1 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 4 },
      { tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 7, vt := 10, bm := 9, bt := 10 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 15, bm := 7, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 9, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 7, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 7, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 10, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8150,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 12, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8160,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 9, vt := 1, bm := 12, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8160,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 11, vt := 1, bm := 6, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8180,
      [{ tag := .sonntag, von := 1200, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8180,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 8, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (8220,
      [{ tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := none },
      { tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 3 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8220,
      [{ tag := .jeder, von := 0, bis := 1440, saison := none, hoechstens := some 10 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8230,
      [{ tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := none },
      { tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 3 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8230,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 3 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (8260,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 8, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (9220,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (9270,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := some { vm := 4, vt := 1, bm := 10, bt := 31 }, hoechstens := some 5 }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }, none), (9410,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 14 }], [], none,
      none, { jahr := 2019, monat := 4, tag := 16 }, some 2), (9420, [], [], some 4, none,
      { jahr := 2019, monat := 4, tag := 16 }, none), (9580, [], [], none, none,
      { jahr := 2025, monat := 10, tag := 18 }, none)] := by decide +kernel

/-- **Satz (Kampagne):** Kartoffelstärke nur während der Kartoffelkampagne, Abwasser ganzjährig; das Verladen der Rüben
    braucht Witterung und Kampagne. -/
theorem kampagne_und_witterung :
    [kartoffelstaerke, kartoffeldauer, kartoffelAbwasser].map
        (fun p => zulaessig p .ja (fun _ => .nein) none ⟨2027, 1, 3⟩ 600 none) = [some .nein, some .nein, some .ja]
    ∧ zulaessig zuckerVerladung .ja (fun k => if k = .witterung then .nein else .ja) none ⟨2027, 1, 3⟩ 600 none = some .nein := by
  decide +kernel

end AustrianLawLean.ARGV
