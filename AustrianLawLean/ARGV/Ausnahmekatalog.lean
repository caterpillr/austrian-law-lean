import AustrianLawLean.ARGV.HandelUndErzeugung
import AustrianLawLean.ARGV.VerkehrUndDienste

/-!
# Der Ausnahmenkatalog: alle 239 Ziffern und die Zeiten der Industrie (ARG-VO, Anlage)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Arbeitsruhegesetz-Verordnung (ARG-VO, Gesetzesnummer `10008556`):
Anlage 1 (`NOR40272174`). Verglichen mit der Fassung vom 16. April 2019 bis 17. Oktober 2025 (`NOR40213905`): neu ist
Abschnitt IX Z 58.

Zitate:
* **Anlage, Überschrift:** ‚Ausnahmen von der Wochenend- und Feiertagsruhe (Ausnahmekatalog)‘
* **Anlage, Abschnitt IX Z 27:** „Witterungsabhängige Arbeiten bei der Rohtorfgewinnung in der Zeit vom 1. April bis 31. Oktober an maximal fünf Sonn- bzw. Feiertagen im Jahr.“
* **Anlage, Abschnitt III Z 1 lit d:** „das Putzen und Markieren der gegossenen Blöcke an Sonn- und Feiertagen ab 18 Uhr;“
* **Anlage, Abschnitt VII Z 3:** „bei eingetretenem Wassermangel an 15 Sonntagen im Kalenderjahr.“
* **Anlage, Abschnitt VIII Z 15:** „juni bis 15. Dezember.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Rechtsprechung steht in `ARGV.Grundregel`.

## Spannungen

### Verweis auf die Kongresse

**Art:** Redaktion.

XVII Z 2 lit d nennt für Kongresse ‚(XIII/11)‘. Im Abschnitt XIII steht unter Z 11 aber die Zeile über die Ausspielungen,
die Kongresse stehen unter Z 12. Gemeint ist nach dem Wortlaut der Stelle die Zeile über die Kongresse.

### Verarbeitung von Obst zu Säften: Beginn der Jahreszeit

**Art:** Redaktion.

VIII Z 15 steht im RIS als Ziffer ‚1.‘ mit dem Text ‚juni bis 15. Dezember‘. Gemeint ist offenbar ‚1. Juni bis
15. Dezember‘; so rechnet das Modell.

## Befunde

* **Alle Ziffern (`katalog_je_abschnitt`, `katalog_ohne_doppelte`):** 239 Ziffern in 17 Abschnitten; die Zählung hat zwei
  Lücken: XI Z 8 ist aufgehoben (BGBl. II Nr. 27/2011), XVII Z 1 ebenfalls (BGBl. I Nr. 5/1997).
* **Jede Ziffer mit Zeitregel ist gerechnet (`zeitzeilen_gerechnet`):** Zu jeder Ziffer, die eine Jahreszeit, Uhrzeit,
  Tageszahl oder bestimmte Tage nennt, gibt es mindestens eine gerechnete Zeile.
* **Jahreszeiten auf den Tag (`industrie_saisonen`):** Der erste und der letzte Tag zählen mit, der Tag davor und danach nicht.

## Annahmen

* In den Abschnitten der Industrie sind die Fertigungsschritte nicht einzeln nachgebaut; der Aufrufer sagt, ob die Arbeit
  unter die Beschreibung fällt (`faellt`).
* ‚Spätestens Samstag um 18 Uhr‘ (II Z 10 lit c) schließt 18.00 Uhr ein.

## Nicht modelliert

* Die Beschreibung der einzelnen Fertigungsschritte in den Abschnitten II bis VII, VIII (außer Zustelldienste und
  Konditoreien), IX und X.
* @nicht-modelliert anl1/z8/satz2: Der Satz ‚9. Ammoniak,‘ ist die Überschrift der nächsten Ziffer, die im RIS unter
  IX Z 8 steht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage ARG-VO, Abschnitte I bis XVII (Übersicht), II bis X (Zeiten) | `katalog_je_abschnitt`, `katalog_ohne_doppelte`, `zeitzeilen_gerechnet`, `industrie_saisonen`

set_option autoImplicit false

namespace AustrianLawLean.ARGV

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Welche Zeitangabe eine Ziffer nennt. -/
inductive Zeitart where
  /-- Keine Zeitangabe. -/
  | ohne
  /-- Eine Jahreszeit. -/
  | saison
  /-- Eine Uhrzeit. -/
  | uhrzeit
  /-- Eine Zahl von Tagen oder Wochenenden. -/
  | anzahl
  /-- Bestimmte Tage (Feiertage, Sonntage, Samstage). -/
  | tage
  deriving DecidableEq, Repr

/-- Eine Ziffer der Anlage mit ihrer Überschrift. -/
structure Eintrag where
  /-- Abschnitt I bis XVII. -/
  abschnitt : Nat
  /-- Ziffer mal 10, mit 1 für den Zusatz ‚a‘. -/
  code : Nat
  /-- Überschrift nach dem RIS-Text. -/
  ueberschrift : String
  /-- Art der Zeitangabe. -/
  zeit : Zeitart

/-- Alle Ziffern der Anlage in der Reihenfolge des Textes. Die hier genannten Stellen der Industrie sind nur als Ziffer
    erfasst; ob eine Arbeit unter ihre Beschreibung fällt, sagt der Aufrufer (`faellt`).
    @key anl1/z3/lite, anl1/z5a, anl1/z9/litd, anl1/z9/lite, anl1/z11/lita, anl1/z11/litb, anl1/z18/satz2, anl1/z18/lita, anl1/z22/lita/satz1, anl1/z22/lita/litaa, anl1/z22/litc, anl1/z22/litd, anl1/z22/lite, anl1/z23/lita, anl1/z25/lita, anl1/z25/litb, anl1/z25/litc, anl1/z26/lita, anl1/z26/litb, anl1/z29/satz2, anl1/z31, anl1/z32, anl1/z32/satz1, anl1/z32/lita, anl1/z32/litb, anl1/z33, anl1/z34, anl1/z35, anl1/z35/satz1, anl1/z35/lita, anl1/z35/litb, anl1/z36, anl1/z37, anl1/z38, anl1/z39, anl1/z40a, anl1/z43, anl1/z44, anl1/z45, anl1/z47, anl1/z47/satz1, anl1/z47/lita, anl1/z47/litb, anl1/z47/litc, anl1/z48, anl1/z49, anl1/z50, anl1/z51, anl1/z52, anl1/z53, anl1/z54, anl1/z55, anl1/z56, anl1/z57 -/
def katalog : List Eintrag := [
  ⟨1, 10, "Bergbau", .ohne⟩,
  ⟨1, 20, "Blumen und Pflanzen (einschließlich Champignonzucht)", .tage⟩,
  ⟨1, 30, "Klenganstalten", .saison⟩,
  ⟨1, 40, "Hopfendarren und Hopfenschwefeleien", .saison⟩,
  ⟨1, 50, "Anbau von Feldfrüchten in landwirtschaftlichen Betrieben", .uhrzeit⟩,
  ⟨1, 60, "Erntearbeiten", .ohne⟩,
  ⟨1, 70, "Forstaufsicht, Forst-, Jagd- und Fischereibetriebs- und -schutzdienst", .ohne⟩,
  ⟨1, 80, "Forstarbeiten auf Truppenübungsplätzen", .uhrzeit⟩,
  ⟨2, 10, "Steinbrüche", .ohne⟩,
  ⟨2, 20, "Stahlsandgatter und Stahlsandtrennsägen für Granit und Marmorsorten, die nicht auf Diamantgatter gesägt werden können", .ohne⟩,
  ⟨2, 30, "Kalkbrennereien", .ohne⟩,
  ⟨2, 40, "Quarzbrennereien", .ohne⟩,
  ⟨2, 50, "Gipsbrennereien", .ohne⟩,
  ⟨2, 51, "Gipskartonplattenerzeugung", .ohne⟩,
  ⟨2, 60, "Magnesitbrennereien", .ohne⟩,
  ⟨2, 70, "Magnesit-Dolomitbrennereien", .ohne⟩,
  ⟨2, 80, "Zementerzeugung", .ohne⟩,
  ⟨2, 90, "Feuerfeste Steine; gebrannte Karborundum- und Schmirgelscheiben", .ohne⟩,
  ⟨2, 100, "Ziegeleien", .uhrzeit⟩,
  ⟨2, 110, "Tonwaren und Porzellan", .ohne⟩,
  ⟨2, 120, "Glaserzeugung, Glasbe- und Glasverarbeitung, Erzeugung von Steinwolle", .ohne⟩,
  ⟨2, 130, "Doppelwände und Elementdecken aus Beton im durchgehend vernetzten CAD/CIM-Verfahren auf Basis individuellen Plottens, Bewehrens und Betonierens", .ohne⟩,
  ⟨2, 140, "Faserzementplattenerzeugung", .ohne⟩,
  ⟨3, 10, "Eisenhüttenwerke", .uhrzeit⟩,
  ⟨3, 20, "Glüh-, Verzinn-, Verzink- und Vergüteanlagen; Massegalvanik", .ohne⟩,
  ⟨3, 30, "Metallurgische Produkte", .ohne⟩,
  ⟨3, 40, "Gießereien", .uhrzeit⟩,
  ⟨3, 50, "Emaillieren", .ohne⟩,
  ⟨3, 60, "Halbfabrikate aus Eisen, Stahl und anderen metallischen Werkstoffen im Warmbetrieb", .ohne⟩,
  ⟨3, 70, "Kabel", .ohne⟩,
  ⟨3, 80, "Lackdrahterzeugung", .ohne⟩,
  ⟨3, 90, "Akkumulatoren", .ohne⟩,
  ⟨3, 100, "Elektrische Großmaschinen und Großtransformatoren", .ohne⟩,
  ⟨3, 110, "Präparation von Stahlflaschen", .ohne⟩,
  ⟨3, 120, "Stahlcorderzeugung", .ohne⟩,
  ⟨3, 130, "Gemüse- und Obstkonservendosenerzeugung", .saison⟩,
  ⟨3, 140, "Fertigung von Antriebselementen und Zahnrädern", .ohne⟩,
  ⟨3, 150, "Integrierte Schaltungen", .ohne⟩,
  ⟨3, 160, "Bimetallbandfertigung", .ohne⟩,
  ⟨3, 170, "Herstellung von Farbbildröhren", .ohne⟩,
  ⟨3, 180, "Herstellung keramischer Vielschichtbauelemente und von Elektrokeramik-Bauelementen", .ohne⟩,
  ⟨3, 190, "Herstellung von Leiterplatten in Feinstleitertechnologie", .ohne⟩,
  ⟨3, 200, "Herstellung von Aluminium-Getränkedosen", .ohne⟩,
  ⟨3, 210, "Beschichtung von Preßwalzen für Papiermaschinen mit Granitersatz-Keramikbezügen", .ohne⟩,
  ⟨3, 220, "Bestücken von Printplatten", .ohne⟩,
  ⟨3, 230, "Edelstahlröhrchen mit integrierter Glasfaser mit Längen von mindestens 50 km", .ohne⟩,
  ⟨4, 10, "Spanplattenerzeugung", .ohne⟩,
  ⟨4, 20, "Faserplattenerzeugung", .ohne⟩,
  ⟨4, 30, "Holztrockenkammern", .ohne⟩,
  ⟨4, 40, "Brettschichtholzerzeugung im Durchlaufpressverfahren", .ohne⟩,
  ⟨5, 10, "Vermessungen", .ohne⟩,
  ⟨5, 20, "Bauarbeiten, die im öffentlichen Interesse liegen", .ohne⟩,
  ⟨5, 30, "Transportbeton", .ohne⟩,
  ⟨5, 40, "Gleitbauarbeiten", .ohne⟩,
  ⟨6, 10, "Gerberei", .uhrzeit⟩,
  ⟨6, 20, "Herstellung von hochgedrehten Garnen und Zwirnen aus synthetischen Spinnstoffen", .ohne⟩,
  ⟨6, 30, "Spinnerei", .ohne⟩,
  ⟨6, 40, "Weberei", .ohne⟩,
  ⟨6, 50, "Strickerei", .ohne⟩,
  ⟨6, 60, "Textilveredlung", .anzahl⟩,
  ⟨7, 10, "Zellstofferzeugung", .ohne⟩,
  ⟨7, 20, "Papier- und Kartonerzeugung", .ohne⟩,
  ⟨7, 30, "Holzschleifereien", .anzahl⟩,
  ⟨8, 10, "Getreide", .ohne⟩,
  ⟨8, 20, "Kartoffelstärke", .ohne⟩,
  ⟨8, 30, "Getreidestärken (Mais-, Reis- und Weizenstärke)", .ohne⟩,
  ⟨8, 40, "Dextrin und andere abgebaute und modifizierte Stärken", .ohne⟩,
  ⟨8, 50, "Stärkeverzuckerungsprodukte", .ohne⟩,
  ⟨8, 60, "Kartoffeldauerprodukte in Stücken, in Flocken-, Grieß- oder Pulverform", .ohne⟩,
  ⟨8, 70, "Chips und Minifrittes", .saison⟩,
  ⟨8, 80, "Frittaten und Backerbsen", .anzahl⟩,
  ⟨8, 90, "Zuckererzeugung", .ohne⟩,
  ⟨8, 100, "Milch und Milchprodukte", .uhrzeit⟩,
  ⟨8, 110, "Frische Fische", .ohne⟩,
  ⟨8, 120, "Rohwürste", .ohne⟩,
  ⟨8, 130, "Tiefgefrierwaren (Gemüse und Obst)", .saison⟩,
  ⟨8, 140, "Gemüse- und Obstkonserven", .saison⟩,
  ⟨8, 150, "Verarbeitung von Beeren-, Stein- und Kernobst sowie Gemüse zu Säften und anderen Produkten der gärungslosen Obst- und Gemüseverwertung", .saison⟩,
  ⟨8, 160, "Kaffeemittel- und Instantkaffee-Erzeugung", .saison⟩,
  ⟨8, 170, "Mälzerei", .ohne⟩,
  ⟨8, 180, "Bierbrauerei", .uhrzeit⟩,
  ⟨8, 190, "Zustelldienst von alkoholfreien Getränken", .saison⟩,
  ⟨8, 200, "Zustelldienst von Speiseeis", .saison⟩,
  ⟨8, 210, "Zustelldienst von Tiefkühlkost", .saison⟩,
  ⟨8, 220, "Äthylalkoholerzeugung", .anzahl⟩,
  ⟨8, 230, "Backhefeerzeugung", .anzahl⟩,
  ⟨8, 240, "Erzeugung von Gärungsessig", .ohne⟩,
  ⟨8, 250, "Weinkellereien, Winzergenossenschaften", .ohne⟩,
  ⟨8, 260, "Gewinnung von Quellwässern", .saison⟩,
  ⟨8, 270, "Konditoren (Zuckerbäcker) im Sinne des § 94 Z 40 GewO 1994 und Speiseeiserzeuger", .ohne⟩,
  ⟨8, 280, "Bandtabak", .ohne⟩,
  ⟨8, 290, "Industrielle Gewinnung von Pflanzenrohölen", .ohne⟩,
  ⟨8, 300, "Vollkontinuierliche industrielle Herstellung von Flach- und Rollwaffeln", .ohne⟩,
  ⟨9, 10, "Schwefelsäure, schwefelige Säure, deren Anhydride und Salze", .ohne⟩,
  ⟨9, 20, "Salpetersäure, Nitrate und Nitrite", .ohne⟩,
  ⟨9, 30, "Salzsäure", .ohne⟩,
  ⟨9, 40, "Phosphorsäure, phosphorsaure Salze, Superphosphat, Komplex- und Mischdünger sowie Nebenprodukte der Phosphorsäureerzeugung", .ohne⟩,
  ⟨9, 50, "Kieselfluorwasserstoffsäure, Silicofluoride und Fluoride", .ohne⟩,
  ⟨9, 60, "Soda und deren Nebenprodukte; kohlensaurer Kalk", .ohne⟩,
  ⟨9, 70, "Ätzalkalien (Ätznatron und Ätzkali); Chlor und Chlorprodukte, erzeugt auf elektrolytischem Weg", .ohne⟩,
  ⟨9, 80, "Wasserglas", .ohne⟩,
  ⟨9, 90, "Ammoniak, Ammoniaklösungen, Ammonsalze", .ohne⟩,
  ⟨9, 100, "Natriumperborat", .ohne⟩,
  ⟨9, 110, "Natriumchlorid und dessen Nebenprodukte", .ohne⟩,
  ⟨9, 120, "Karbiderzeugung auf elektrothermischem Weg", .ohne⟩,
  ⟨9, 130, "Korunderzeugung auf elektrothermischem Weg", .ohne⟩,
  ⟨9, 140, "Email und Emailtrübungsmittel", .ohne⟩,
  ⟨9, 150, "Bor, Molybdän, Nickel, Niob, Vanadium, Wolfram, Tantal, Titan und seltene Erdmetalle sowie deren Oxyde, Salze und Karbide", .ohne⟩,
  ⟨9, 160, "Ultramarin", .ohne⟩,
  ⟨9, 170, "Zinkweiß und Zinkgrau", .ohne⟩,
  ⟨9, 180, "Minium und Bleiglätte", .ohne⟩,
  ⟨9, 190, "Extrakte aus Farb- und Gerbmaterialien", .ohne⟩,
  ⟨9, 200, "Kohle- und Graphitelektroden sowie andere Gegenstände, die aus amorphem Kohlenstoff, Elektrographit oder Sondergraphit hergestellt werden", .ohne⟩,
  ⟨9, 210, "Wasserstoffperoxyd", .ohne⟩,
  ⟨9, 220, "Verdichtete oder verflüssigte Gase", .saison⟩,
  ⟨9, 230, "Methanol, Formaldehyd und Methylal", .ohne⟩,
  ⟨9, 240, "Organische Säuren, deren Anhydride, Ester und Salze", .ohne⟩,
  ⟨9, 250, "Fructose-Glucose", .ohne⟩,
  ⟨9, 260, "Harnstoff und Harnstoffderivate", .ohne⟩,
  ⟨9, 270, "Düngemittel auf Torfbasis", .anzahl⟩,
  ⟨9, 280, "Pflanzenschutz- und Schädlingsbekämpfungsmittel", .ohne⟩,
  ⟨9, 290, "Pharmazeutische Produkte", .ohne⟩,
  ⟨9, 300, "Sonstige organische Chemikalien, die in speziellen Mehrzweckanlagen hergestellt werden", .ohne⟩,
  ⟨9, 310, "Humane Blutderivate und Impfstoffe", .ohne⟩,
  ⟨9, 320, "Petrochemische Produkte", .ohne⟩,
  ⟨9, 330, "Bitumenverarbeitung", .ohne⟩,
  ⟨9, 340, "Kunstseide", .ohne⟩,
  ⟨9, 350, "Synthetische Spinnstoffe, Kunststoffvliese und Splitfasern", .ohne⟩,
  ⟨9, 360, "Acrylnitril und Folgeprodukte", .ohne⟩,
  ⟨9, 370, "Zellwolle", .ohne⟩,
  ⟨9, 380, "Kunstharze und Kunststoffe", .ohne⟩,
  ⟨9, 390, "Stabilisatoren für die Kunststoffindustrie", .ohne⟩,
  ⟨9, 400, "Be- und Verarbeitung von Thermoplasten, Duroplasten, Elastomeren und Silikonen sowie deren Materialkombinationen", .ohne⟩,
  ⟨9, 401, "Arbeiten mit Werkstoffen aus Kunststoff beim Auftraggeber (ohne eigene Überschrift)", .ohne⟩,
  ⟨9, 410, "Be- und Verarbeitung von Polycarbonat und Polycarbonatcompounds", .anzahl⟩,
  ⟨9, 420, "Imprägnieren mit Kunstharzen", .ohne⟩,
  ⟨9, 430, "Kunststoffschichtplatten", .ohne⟩,
  ⟨9, 440, "Knochenverarbeitung", .ohne⟩,
  ⟨9, 450, "Sprengstofferzeugung", .ohne⟩,
  ⟨9, 460, "Holzverkohlung in Meilern und Haufen", .ohne⟩,
  ⟨9, 470, "Verarbeitung von Erdöl, Erdölprodukten und Erdgas", .ohne⟩,
  ⟨9, 480, "Erzeugung von Vermiculite-(Glimmer-, Brandschutz-)Platten", .ohne⟩,
  ⟨9, 490, "Herstellung von elastomeren Hochleistungsindustriewalzenbezügen", .ohne⟩,
  ⟨9, 500, "Herstellen von Compact-Discs", .ohne⟩,
  ⟨9, 510, "Hochtemperatur-Isoliermaterial (Isolierplatten und Formkörper)", .ohne⟩,
  ⟨9, 520, "Herstellung von hochelastischen medizinischen Handschuhen aus Latex", .ohne⟩,
  ⟨9, 530, "Herstellung von Printrelais", .ohne⟩,
  ⟨9, 540, "Herstellung von Papiermaschinensieben", .ohne⟩,
  ⟨9, 550, "Erzeugung von Fettsäure-Methylester sowie Bioethanol und der dabei anfallenden Zwischenprodukte", .ohne⟩,
  ⟨9, 560, "Herstellung von Waschmitteln und Waschmittelkonzentraten im Dampftrocknungsverfahren", .ohne⟩,
  ⟨9, 570, "Herstellung von Additiven für Reibbeläge", .ohne⟩,
  ⟨9, 580, "Herstellung von medizinischen Probenentnahmesystemen insbesondere für Blut, Urin, Nasensekret und Speichel sowie von Venenverweilkanülen, Invitrodiagnostika und Laborartikeln aus Kunststoff, bei denen eine hohe Maßhaltigkeit und hohe Hygieneanforderungen notwendig sind, sowie deren Komponenten im Spritzgussverfahren und bei daran anschließenden Montageprozessen", .ohne⟩,
  ⟨10, 10, "Anlagen zur Erzeugung, Fortleitung oder Verteilung von elektrischer Energie", .ohne⟩,
  ⟨10, 20, "Fernleitungssysteme zum Transport von Erdöl, Erdölprodukten", .ohne⟩,
  ⟨10, 30, "Müllabfuhr", .ohne⟩,
  ⟨10, 40, "Kläranlagen, Kanalräumung", .ohne⟩,
  ⟨11, 10, "Verkehrsbetriebe (ohne eigene Überschrift)", .ohne⟩,
  ⟨11, 20, "Straßenbetriebsunternehmungen", .ohne⟩,
  ⟨11, 30, "Tankstellen sowie der Einzelhandel mit flüssigen und gasförmigen Brenn-, Treib- und Schmierstoffen über öffentliche Zapfstellen", .ohne⟩,
  ⟨11, 40, "Güterbeförderung", .ohne⟩,
  ⟨11, 50, "Spedition", .ohne⟩,
  ⟨11, 60, "Kraftfahrschulen", .uhrzeit⟩,
  ⟨11, 70, "Schiffsführerschulen (Motorbootfahrschulen und Segelschulen) im Sinne des Schifffahrtsgesetzes 1997, BGBl. I Nr. 62", .uhrzeit⟩,
  ⟨11, 90, "Zustelldienste der Mineralölwirtschaft", .uhrzeit⟩,
  ⟨12, 10, "Herstellung und Vertrieb von Tageszeitungen, tagesaktuellen Sonntagszeitungen und Montagfrühblättern", .ohne⟩,
  ⟨12, 20, "Fernmeldewesen, Nachrichtenagenturen, Zeitungs- und Zeitschriftenredaktionen", .ohne⟩,
  ⟨12, 30, "Rundfunkwesen", .ohne⟩,
  ⟨12, 40, "Kabel-TV-Unternehmen", .ohne⟩,
  ⟨12, 50, "Automationsunterstützte Datenverarbeitung und Informationstechnik", .ohne⟩,
  ⟨12, 60, "Herstellung und Auslieferung von Gesetz- und Verordnungsblättern, parlamentarischen Materialien sowie von Verlautbarungsblättern für die Dienststellen des Bundes und der Länder", .ohne⟩,
  ⟨13, 10, "Betriebe des Gastgewerbes", .ohne⟩,
  ⟨13, 20, "Reisebüros", .tage⟩,
  ⟨13, 30, "Touristeninformation und Zimmervermittlung durch Reisebüros und befugte Fremdenverkehrsstellen", .ohne⟩,
  ⟨13, 40, "Einrichtungen der Kraftfahrerorganisationen an Grenzübergängen", .ohne⟩,
  ⟨13, 50, "Wechselstuben", .ohne⟩,
  ⟨13, 60, "Freibäder, Hallenbäder, Saunabetriebe, Wannen- und Brausebäder, sanitäre Anlagen; Erholungszentren", .uhrzeit⟩,
  ⟨13, 70, "Betriebe des Freizeit- oder Fremdenverkehrsbereiches", .ohne⟩,
  ⟨13, 80, "Veranstaltungen im öffentlichen Interesse zur Förderung der Verkehrssicherheit und des Umweltschutzes", .ohne⟩,
  ⟨13, 90, "Öffentliche Schaustellungen, Belustigungen, Darbietungen, sportliche Veranstaltungen, Vergnügungsunternehmungen pratermäßiger Art", .ohne⟩,
  ⟨13, 100, "Spielbanken, Buchmacher", .ohne⟩,
  ⟨13, 110, "Ausspielungen nach dem Glücksspielgesetz - GSpG", .ohne⟩,
  ⟨13, 120, "Kongresse, kongreßähnliche Veranstaltungen, Konferenzen, Seminare und Tagungen", .ohne⟩,
  ⟨14, 10, "Veranstaltungen und Museen (ohne eigene Überschrift)", .uhrzeit⟩,
  ⟨14, 20, "Film", .ohne⟩,
  ⟨14, 30, "Lichtspieltheater", .ohne⟩,
  ⟨14, 40, "Berufsbegleitende Studiengänge von Fachhochschulen und Privatuniversitäten", .uhrzeit⟩,
  ⟨15, 10, "Heil- und Pflegeanstalten (Krankenanstalten), Kuranstalten", .ohne⟩,
  ⟨15, 20, "Apotheken", .ohne⟩,
  ⟨15, 30, "Blutspendedienste", .ohne⟩,
  ⟨15, 40, "Zahntechniker", .ohne⟩,
  ⟨15, 50, "Wäschereien für den Gesundheitsdienst", .tage⟩,
  ⟨15, 60, "Bestatter", .ohne⟩,
  ⟨15, 70, "Tierkörperverwertung", .ohne⟩,
  ⟨15, 80, "Abdecker", .ohne⟩,
  ⟨15, 90, "Schädlingsbekämpfung (Desinfektion)", .ohne⟩,
  ⟨15, 100, "Ärzte für Allgemeinmedizin, Zahnärzte und Dentisten", .ohne⟩,
  ⟨15, 101, "Gruppenpraxen von Ärzten, Zahnärzten und Dentisten im Sinne des § 52a des Ärztegesetzes 1998 bzw. des § 26 des Zahnärztegesetzes", .ohne⟩,
  ⟨15, 110, "Aufbereitung von Medizinprodukten für den Operationsbereich", .ohne⟩,
  ⟨16, 10, "Pastorale Dienste in Einrichtungen der gesetzlich anerkannten Religionsgesellschaften", .ohne⟩,
  ⟨16, 20, "Sozialdienste gemeinnütziger Einrichtungen", .ohne⟩,
  ⟨16, 30, "Fotografen", .ohne⟩,
  ⟨16, 40, "Rauchfangkehrer", .ohne⟩,
  ⟨16, 50, "Berufsdetektive, Bewachungsgewerbe", .ohne⟩,
  ⟨16, 60, "Friseure", .uhrzeit⟩,
  ⟨16, 70, "Immobilientreuhänder (§ 117 GewO 1994)", .anzahl⟩,
  ⟨16, 80, "Wirtschaftsprüfer und Steuerberater sowie Buchprüfer und Steuerberater", .saison⟩,
  ⟨16, 90, "Ziviltechniker/innen, Ingenieurbüros gemäß § 134 Gewerbeordnung, BGBl. Nr. 194/1994, und akkreditierte Prüf- und Inspektionsstellen nach dem Akkreditierungsgesetz, BGBl. I Nr. 28/2012", .tage⟩,
  ⟨16, 100, "Reparaturen", .ohne⟩,
  ⟨16, 110, "Reinigung, Schneeräumung", .ohne⟩,
  ⟨16, 120, "Umstellung öffentlicher Uhren", .tage⟩,
  ⟨16, 130, "Weihnachtsbeleuchtung", .anzahl⟩,
  ⟨16, 140, "Notare", .ohne⟩,
  ⟨16, 150, "Oesterreichische Nationalbank", .anzahl⟩,
  ⟨16, 160, "Wahlen", .ohne⟩,
  ⟨16, 170, "Überwachungstätigkeiten der gesetzlichen Interessenvertretungen", .ohne⟩,
  ⟨16, 171, "Bauarbeiter-Urlaubs- und Abfertigungskasse", .ohne⟩,
  ⟨16, 180, "Kreditunternehmungen und deren Rechenzentren", .tage⟩,
  ⟨16, 190, "Banken im Internationalen Zentrum Wien", .tage⟩,
  ⟨16, 200, "Kreditkartenunternehmen", .ohne⟩,
  ⟨16, 210, "Verwertungsgesellschaften im Sinne des Verwertungsgesellschaftengesetzes 2006, BGBl. I Nr. 9", .ohne⟩,
  ⟨16, 220, "Vereine zur Förderung der Verkehrssicherheit, die gemäß § 130 Abs. 2 Z II Z 6 Kraftfahrgesetz 1967 im Kraftfahrbeirat vertreten sind", .tage⟩,
  ⟨16, 230, "Betrieb eines Call Centers", .ohne⟩,
  ⟨16, 240, "Bank- und Börsegeschäfte", .tage⟩,
  ⟨16, 241, "Bankgeschäfte", .tage⟩,
  ⟨16, 250, "Betrieb eines Call-Shops", .ohne⟩,
  ⟨16, 260, "Fußpfleger, Kosmetiker und Masseure", .ohne⟩,
  ⟨16, 270, "Betrieb eines Wetterdienstes", .ohne⟩,
  ⟨16, 280, "Besuchsmittlung und Erhebungen im Rahmen der Familiengerichtshilfe", .ohne⟩,
  ⟨16, 290, "Sozialpädagogische Betreuung von Insass/innen in Einrichtungen des Straf- und Maß-nahmenvollzuges (Jugendliche und junge Erwachsene) durch Sozialpädagog/innen", .ohne⟩,
  ⟨16, 300, "Expert/innen in der Justiz gemäß § 2 Abs. 5a des Justizbetreuungsagentur-Gesetzes, BGBl. I Nr. 101/2008, deren spezifische Fachkenntnis innerhalb der Justiz nicht verfügbar, aber für die Bearbeitung komplexer oder besonders umfangreicher Ermittlungsverfahren oder gerichtlicher Verfahren zweckmäßig ist", .ohne⟩,
  ⟨17, 11, "Inventurarbeiten an Samstagen", .uhrzeit⟩,
  ⟨17, 20, "Verkaufstätigkeiten an Sonn- und Feiertagen", .tage⟩,
  ⟨17, 30, "Blumengroßhandel", .ohne⟩,
  ⟨17, 40, "Christbaumverkauf", .uhrzeit⟩,
  ⟨17, 50, "Lebensmittelhandel", .ohne⟩,
  ⟨17, 60, "Kraftfahrzeughandel", .uhrzeit⟩,
  ⟨17, 70, "Mineralölgroßhandel", .ohne⟩,
  ⟨17, 80, "Antiquitätenmessen", .ohne⟩,
  ⟨17, 90, "Vorführung von Großmaschinen und Fertigungsstraßen", .ohne⟩]

/-! ## Zeilen der Abschnitte II bis X mit Zeit, Zahl oder Schwelle -/

/-- II Z 2: Sägen mit Schnitt von voraussichtlich mehr als 144 Stunden. @key anl1/z2/satz1 -/
def saegegatter : Posten := { abschnitt := 2, code := 20, mehrAls := some 144 }
/-- II Z 10 lit c: Unterzünden der Öfen mit ununterbrochener Feuerung spätestens Samstag um 18 Uhr.
    @key anl1/z10/litc/satz1 -/
def ziegelofenAnzuenden : Posten :=
  { abschnitt := 2, code := 100, fenster := [{ tag := .samstag, bis := 18 * 60 + 1 }] }
/-- III Z 1 lit d: Putzen und Markieren der Blöcke an Sonn- und Feiertagen ab 18 Uhr. @key anl1/z1/litd -/
def bloeckePutzen : Posten := { abschnitt := 3, code := 10, fenster := [{ tag := .sonnFeiertag, von := 18 * 60 }] }
/-- III Z 1 lit i: Schweißen und Schneiden an Gussstücken mit Anwärm- und Abkühlzeit von mehr als 24 Stunden.
    @key anl1/z1/liti -/
def gussSchweissen : Posten := { abschnitt := 3, code := 10, mehrAls := some 24 }
/-- III Z 4 lit a, b: Anwärmen der Formen und Kokillen an Sonn- und Feiertagen ab 18 Uhr. @key anl1/z4/lita, anl1/z4/litb -/
def formenAnwaermen : Posten := { abschnitt := 3, code := 40, fenster := [{ tag := .sonnFeiertag, von := 18 * 60 }] }
/-- III Z 10 lit c: Prüfung von Großmaschinen und Großtransformatoren ab 20 MVA. @key anl1/z10/litc/satz1 -/
def grosstrafoPruefung : Posten := { abschnitt := 3, code := 100, mindestens := some 20 }
/-- III Z 13: Konservendosen, 1. Juni bis 31. Oktober und an zwei Samstagen im November. @key anl1/z13/satz1 -/
def konservendosen : Posten :=
  { abschnitt := 3, code := 130,
    fenster := [{ tag := .jeder, saison := some ⟨6, 1, 10, 31⟩ },
      { tag := .samstag, saison := some ⟨11, 1, 11, 30⟩, hoechstens := some 2 }],
    forderungen := [[.vorratReichtNicht]] }
/-- III Z 23: Edelstahlröhrchen mit mindestens 50 km Länge. @key anl1/z23/satz1 -/
def edelstahlroehrchen : Posten := { abschnitt := 3, code := 230, mindestens := some 50 }

/-- VI Z 1 lit a Sublit aa: frische Häute an Vormittagen bis 12 Uhr, 1. Mai bis 30. September. @key anl1/z1/lita/litaa -/
def haeuteAufsalzen : Posten :=
  { abschnitt := 6, code := 10, fenster := [{ tag := .jeder, bis := 12 * 60, saison := some ⟨5, 1, 9, 30⟩ }] }
/-- VI Z 1 lit a Sublit bb: übrige Arbeiten der Gerberei an Vormittagen bis 12 Uhr. @key anl1/z1/lita/litbb, anl1/z1/lita/satz1 -/
def gerbereiVormittag : Posten := { abschnitt := 6, code := 10, fenster := [{ tag := .jeder, bis := 12 * 60 }] }
/-- VI Z 6 lit a: an Feiertagen am Dienstag, Mittwoch oder Donnerstag. @key anl1/z6/lita -/
def textilFeiertag : Posten :=
  { abschnitt := 6, code := 60, fenster := [{ tag := .feiertagDiBisDo }], forderungen := [[.unbedingt]] }
/-- VI Z 6 lit b: an zwölf Wochenenden im Kalenderjahr. @key anl1/z6/litb -/
def textilWochenende : Posten :=
  { abschnitt := 6, code := 60, fenster := [{ tag := .wochenende, hoechstens := some 12 }],
    forderungen := [[.unbedingt], [.chargenFortfuehrung]] }
/-- VII Z 3: Holzschleifereien bei Wassermangel an 15 Sonntagen. @key anl1/z3/satz1 -/
def holzschleiferei : Posten :=
  { abschnitt := 7, code := 30, fenster := [{ tag := .sonntag, hoechstens := some 15 }],
    forderungen := [[.wassermangel], [.wasserkraft]] }

/-- VIII Z 2 lit a, Z 6, Z 9: Kartoffelstärke, Kartoffeldauerprodukte, Zucker während der Kampagne.
    @key anl1/z2/lita, anl1/z6/satz1, anl1/z9/satz1 -/
def kampagne : Posten := { abschnitt := 8, code := 90, forderungen := [[.kampagne]] }
/-- VIII Z 7: Chips und Minifrittes, 1. Juni bis 31. Juli. @key anl1/z7/satz1, anl1/z7/satz2 -/
def chips : Posten := { abschnitt := 8, code := 70, fenster := [{ tag := .jeder, saison := some ⟨6, 1, 7, 31⟩ }] }
/-- VIII Z 8: Frittaten und Backerbsen an jedem zweiten Wochenende. @key anl1/z8 -/
def frittaten : Posten :=
  { abschnitt := 8, code := 80, fenster := [{ tag := .wochenende }], forderungen := [[.jedesZweiteWochenende]] }
/-- VIII Z 10 lit b: Belieferung des Handels an Sonn- und Feiertagen vor Werktagen ab 18 Uhr. @key anl1/z10/litb/satz2 -/
def milchVorabend : Posten := { abschnitt := 8, code := 100, fenster := [{ tag := .sonnFeiertagVorWerktag, von := 18 * 60 }] }
/-- VIII Z 10 lit c, d, e: an zwölf Wochenenden oder Feiertagen. @key anl1/z10/litc/satz1, anl1/z10/litd/litaa, anl1/z10/litd/litbb, anl1/z10/lite/litcc -/
def milchZwoelf : Posten := { abschnitt := 8, code := 100, fenster := [{ tag := .wochenendeOderFeiertag, hoechstens := some 12 }] }

/-- Eine Jahreszeit ohne weitere Bedingung. -/
private def saisonZeile (code vm vt bm bt : Nat) : Posten :=
  { abschnitt := 8, code := code, fenster := [{ tag := .jeder, saison := some ⟨vm, vt, bm, bt⟩ }] }

/-- VIII Z 13 lit a: Kochsalat. @key anl1/z13/lita, anl1/z13/satz1 -/
def tkKochsalat : Posten := saisonZeile 130 6 1 8 15
/-- VIII Z 13 lit b: Erdbeeren. @key anl1/z13/litb -/
def tkErdbeeren : Posten := saisonZeile 130 6 1 7 15
/-- VIII Z 13 lit c: Erbsen. @key anl1/z13/litc -/
def tkErbsen : Posten := saisonZeile 130 6 1 7 31
/-- VIII Z 13 lit d: Bohnen, vier Wochenenden während der Ernte und 15. August. @key anl1/z13/litd -/
def tkBohnen : Posten :=
  { abschnitt := 8, code := 130,
    fenster := [{ tag := .wochenende, hoechstens := some 4 }, { tag := .jeder, saison := some ⟨8, 15, 8, 15⟩ }],
    forderungen := [[.erntezeit]] }
/-- VIII Z 13 lit e: Blattspinat, 10. April bis 15. Juni und 16. August bis 15. November. @key anl1/z13/lite -/
def tkSpinat : Posten :=
  { abschnitt := 8, code := 130,
    fenster := [{ tag := .jeder, saison := some ⟨4, 10, 6, 15⟩ }, { tag := .jeder, saison := some ⟨8, 16, 11, 15⟩ }] }
/-- VIII Z 13 lit f: Tomatenmark, ein Wochenende und ein Feiertag im August. @key anl1/z13/litf -/
def tkTomatenmark : Posten :=
  { abschnitt := 8, code := 130,
    fenster := [{ tag := .wochenende, saison := some ⟨8, 1, 8, 31⟩, hoechstens := some 1 },
      { tag := .feiertag, saison := some ⟨8, 1, 8, 31⟩, hoechstens := some 1 }] }
/-- VIII Z 13 lit g: sonstige Tiefgefrierwaren, fünf Wochenenden und ein Feiertag während der Ernte.
    @key anl1/z13/litg -/
def tkSonstige : Posten :=
  { abschnitt := 8, code := 130,
    fenster := [{ tag := .wochenende, hoechstens := some 5 }, { tag := .feiertag, hoechstens := some 1 }],
    forderungen := [[.erntezeit]] }

/-- VIII Z 14 lit a: Erbsenkonserven. @key anl1/z14/lita/satz1, anl1/z14/lita/s1, anl1/z14/satz1 -/
def konserveErbsen : Posten := saisonZeile 140 6 1 7 31
/-- VIII Z 14: Bohnenkonserven. @key anl1/z14/lita/litbb -/
def konserveBohnen : Posten :=
  { abschnitt := 8, code := 140,
    fenster := [{ tag := .wochenende, hoechstens := some 4 }, { tag := .jeder, saison := some ⟨8, 15, 8, 15⟩ }],
    forderungen := [[.erntezeit]] }
/-- VIII Z 14: Tomatenmark. @key anl1/z14/lita/litcc -/
def konserveTomaten : Posten := saisonZeile 140 8 15 9 30
/-- VIII Z 14: Gurken. @key anl1/z14/lita/litdd -/
def konserveGurken : Posten := saisonZeile 140 7 10 9 10
/-- VIII Z 14: Zuckermais. @key anl1/z14/lita/litee -/
def konserveMais : Posten := saisonZeile 140 8 15 9 30
/-- VIII Z 14: Kirschen. @key anl1/z14/lita/litff -/
def konserveKirschen : Posten := saisonZeile 140 6 15 7 30
/-- VIII Z 14: Pflaumen. @key anl1/z14/lita/litgg -/
def konservePflaumen : Posten := saisonZeile 140 9 1 9 30
/-- VIII Z 14: Sauerprodukte, Überwachung der Gärung. @key anl1/z14/lita/litb -/
def konserveSauer : Posten := { abschnitt := 8, code := 140 }
/-- VIII Z 14: Erdbeeren. @key anl1/z14/lita/litbb -/
def verarbeitungErdbeeren : Posten := saisonZeile 140 6 1 7 15
/-- VIII Z 14: Marillen. @key anl1/z14/lita/litcc -/
def verarbeitungMarillen : Posten := saisonZeile 140 7 15 8 15
/-- VIII Z 14: Waldpilze. @key anl1/z14/lita/litdd -/
def verarbeitungPilze : Posten := saisonZeile 140 7 1 9 30
/-- VIII Z 14: sonstiges leicht verderbliches Obst und Gemüse. @key anl1/z14/lita/litee -/
def verarbeitungSonstiges : Posten := saisonZeile 140 5 15 10 31
/-- VIII Z 15: Säfte, 1. Juni bis 15. Dezember. @key anl1/z15/satz1, anl1/z15/z1 -/
def saefte : Posten := saisonZeile 150 6 1 12 15
/-- VIII Z 16 lit a Sublit aa: Zichorie, 1. September bis 15. Dezember. @key anl1/z16/lita/litaa, anl1/z16/lita/satz1, anl1/z16/satz1 -/
def zichorie : Posten := saisonZeile 160 9 1 12 15
/-- VIII Z 16 lit a Sublit bb: Rohfeigen, 1. November bis 30. Juni. @key anl1/z16/lita/litbb -/
def rohfeigen : Posten := saisonZeile 160 11 1 6 30
/-- VIII Z 16 lit b: Extrahieren von Kaffee. @key anl1/z16/litb -/
def kaffeeExtrakt : Posten := { abschnitt := 8, code := 160 }
/-- VIII Z 18 lit b: Brauen im Sudhaus am Sonntag ab 20 Uhr. @key anl1/z18/litb -/
def sudhaus : Posten := { abschnitt := 8, code := 180, fenster := [{ tag := .sonntag, von := 20 * 60 }] }
/-- VIII Z 18 lit c: Bier in Ausflugsgebiete und zu Bädern, 15. Mai bis 31. August. @key anl1/z18/litc -/
def bierAusflug : Posten :=
  { abschnitt := 8, code := 180, fenster := [{ tag := .jeder, saison := some ⟨5, 15, 8, 31⟩ }],
    forderungen := [[.ausflugsgebietOderBad]] }
/-- VIII Z 18 lit c: Bier zu behördlich genehmigten Veranstaltungen. @key anl1/z18/litc -/
def bierVeranstaltung : Posten := { abschnitt := 8, code := 180, forderungen := [[.genehmigteVeranstaltung]] }
/-- VIII Z 22 lit a Sublit bb: Maischen an Feiertagen und drei Wochenenden. @key anl1/z22/lita/litbb -/
def alkoholMaischen : Posten :=
  { abschnitt := 8, code := 220, fenster := [{ tag := .feiertag }, { tag := .wochenende, hoechstens := some 3 }] }
/-- VIII Z 23 lit b: Hefegärung an Feiertagen und drei Wochenenden. @key anl1/z23/litb -/
def hefeGaerung : Posten :=
  { abschnitt := 8, code := 230, fenster := [{ tag := .feiertag }, { tag := .wochenende, hoechstens := some 3 }] }
/-- VIII Z 23 lit c: Hefeverpackung an drei Wochenenden. @key anl1/z23/litc -/
def hefeVerpackung : Posten := { abschnitt := 8, code := 230, fenster := [{ tag := .wochenende, hoechstens := some 3 }] }
/-- VIII Z 26: Quellwässer, 15. Mai bis 31. August. @key anl1/z26/satz1, anl1/z26/satz2 -/
def quellwasser : Posten := saisonZeile 260 5 15 8 31

/-- IX Z 22 lit b: Kohlensäure, 15. Mai bis einschließlich 15. August. @key anl1/z22/litb -/
def kohlensaeure : Posten :=
  { abschnitt := 9, code := 220, fenster := [{ tag := .jeder, saison := some ⟨5, 15, 8, 15⟩ }] }
/-- IX Z 27: Rohtorfgewinnung, 1. April bis 31. Oktober an höchstens fünf Sonn- oder Feiertagen. @key anl1/z27 -/
def rohtorf : Posten :=
  { abschnitt := 9, code := 270, fenster := [{ tag := .sonnFeiertag, saison := some ⟨4, 1, 10, 31⟩, hoechstens := some 5 }],
    forderungen := [[.witterung]] }
/-- IX Z 40: Kunststoffverarbeitung mit mehr als 50 kg je Stunde oder mehr als vier Stunden Anlaufzeit.
    @key anl1/z40/satz1, anl1/z40/lita, anl1/z40/litb, anl1/z40/s1/satz1, anl1/z40/s1/satz2, anl1/z40/s1/satz3 -/
def kunststoffAnlagen : Posten := { abschnitt := 9, code := 400, forderungen := [[.durchsatzOderAnheizzeit]] }
/-- IX Z 41: Polycarbonat an höchstens 14 Wochenenden oder Feiertagen, je zwei hintereinander. @key anl1/z41 -/
def polycarbonat : Posten :=
  { abschnitt := 9, code := 410, fenster := [{ tag := .wochenendeOderFeiertag, hoechstens := some 14 }],
    forderungen := [[.massgenauigkeit], [.zweiAufeinanderfolgend]] }
/-- IX Z 42: Imprägnieren mit Anlaufzeit von mehr als vier Stunden. @key anl1/z42 -/
def impraegnieren : Posten := { abschnitt := 9, code := 420, mehrAls := some 4 }
/-- IX Z 46: Überwachen der vor Beginn der Wochenendruhe angezündeten Meiler. @key anl1/z46 -/
def meiler : Posten := { abschnitt := 9, code := 460, forderungen := [[.vorRuheAngezuendet]] }
/-- IX Z 58: medizinische Probenentnahmesysteme, seit 18. Oktober 2025. @key anl1/z58/satz1, anl1/z58/lita, anl1/z58/litb, anl1/z58/s1, anl1/z58/s2 -/
def probenentnahme : Posten := { abschnitt := 9, code := 580, seit := novelle2025 }
/-- X Z 1 lit a: unbedingt erforderliche Arbeiten an Energie- und Wasseranlagen. @key anl1/z1/lita/satz1 -/
def energieBetrieb : Posten := { abschnitt := 10, code := 10, forderungen := [[.unbedingt]] }
/-- X Z 1 lit b: Arbeiten, die nur bei Einschränkung oder Abschaltung gehen. @key anl1/z1/litb/satz1 -/
def energieAbschaltung : Posten := { abschnitt := 10, code := 10, forderungen := [[.nurBeiEinschraenkung]] }
/-- X Z 3: Müllabfuhr, soweit sie in der Ruhe durchgeführt werden muss. @key anl1/z3/satz1 -/
def muellabfuhr : Posten := { abschnitt := 10, code := 30, forderungen := [[.mussInRuhe]] }
/-- X Z 4: unaufschiebbare Störungsbehebung an Kanälen. @key anl1/z4/satz1 -/
def kanalStoerung : Posten := { abschnitt := 10, code := 40, forderungen := [[.unaufschiebbar]] }
/-- X Z 4: Bedienen und Überwachen der Kläranlagen. @key anl1/z4/satz1 -/
def klaeranlage : Posten := { abschnitt := 10, code := 40 }

/-- Alle gerechneten Zeilen der Abschnitte II bis X. -/
def postenIndustrie : List Posten :=
  [saegegatter, ziegelofenAnzuenden, bloeckePutzen, gussSchweissen, formenAnwaermen, grosstrafoPruefung, konservendosen,
   edelstahlroehrchen, haeuteAufsalzen, gerbereiVormittag, textilFeiertag, textilWochenende, holzschleiferei, kampagne,
   chips, frittaten, milchVorabend, milchZwoelf, tkKochsalat, tkErdbeeren, tkErbsen, tkBohnen, tkSpinat, tkTomatenmark,
   tkSonstige, konserveErbsen, konserveBohnen, konserveTomaten, konserveGurken, konserveMais, konserveKirschen,
   konservePflaumen, konserveSauer, verarbeitungErdbeeren, verarbeitungMarillen, verarbeitungPilze, verarbeitungSonstiges,
   saefte, zichorie, rohfeigen, kaffeeExtrakt, sudhaus, bierAusflug, bierVeranstaltung, alkoholMaischen, hefeGaerung,
   hefeVerpackung, quellwasser, kohlensaeure, rohtorf, kunststoffAnlagen, polycarbonat, impraegnieren, meiler,
   probenentnahme, energieBetrieb, energieAbschaltung, muellabfuhr, kanalStoerung, klaeranlage]

/-- Alle gerechneten Zeilen. -/
def allePosten : List Posten := postenHandel ++ postenDienste ++ postenIndustrie

/-- Die Zeile zu einer Ziffer ohne Zeitangabe und ohne eigene gerechnete Zeile; sonst `none` (dann ist die gerechnete Zeile
    zu nehmen). -/
def allgemeinerPosten (abschnitt code : Nat) : Option Posten :=
  if katalog.any (fun e => e.abschnitt == abschnitt && e.code == code && e.zeit == .ohne)
      && !allePosten.any (fun p => p.abschnitt == abschnitt && p.code == code) then
    some { abschnitt := abschnitt, code := code }
  else none

/-- **Satz (alle Ziffern):** Die Abschnitte I bis XVII haben so viele Ziffern wie der Text. -/
theorem katalog_je_abschnitt :
    (List.range 17).map (fun i => (katalog.filter (fun e => e.abschnitt == i + 1)).length)
      = [8, 15, 23, 4, 4, 6, 3, 30, 59, 4, 8, 6, 12, 4, 12, 32, 9] := by decide

/-- Ist die Folge streng steigend? -/
def steigend : List Nat → Bool
  | a :: b :: r => decide (a < b) && steigend (b :: r)
  | _ => true

/-- **Satz (keine Ziffer doppelt):** Abschnitt und Ziffer steigen durchgehend. -/
theorem katalog_ohne_doppelte : steigend (katalog.map (fun e => e.abschnitt * 1000 + e.code)) = true := by decide

/-- **Satz (Zeitangaben gerechnet):** Zu jeder Ziffer mit Zeitangabe gibt es eine gerechnete Zeile. -/
theorem zeitzeilen_gerechnet :
    (katalog.filter (fun e => e.zeit != .ohne)).all
      (fun e => allePosten.any (fun p => p.abschnitt == e.abschnitt && p.code == e.code)) = true := by decide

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

/-- **Satz (Zeilen und Bedingungen):** Jede gerechnete Zeile der Abschnitte II bis X mit Abschnitt, Ziffer und ihren Bedingungen
    (außen müssen alle vorliegen, innen genügt eine). Die Tabelle hält die Kodierung fest; dass sie zum Text passt,
    prüft sie nicht. -/
theorem zeilen_industrie :
    postenIndustrie.map Posten.zeile
      =
     [(2020, []), (2100, []), (3010, []), (3010, []), (3040, []), (3100, []), (3130, [[.vorratReichtNicht]]), (3230, []),
      (6010, []), (6010, []), (6060, [[.unbedingt]]), (6060, [[.unbedingt], [.chargenFortfuehrung]]), (7030,
      [[.wassermangel], [.wasserkraft]]), (8090, [[.kampagne]]), (8070, []), (8080, [[.jedesZweiteWochenende]]), (8100,
      []), (8100, []), (8130, []), (8130, []), (8130, []), (8130, [[.erntezeit]]), (8130, []), (8130, []), (8130,
      [[.erntezeit]]), (8140, []), (8140, [[.erntezeit]]), (8140, []), (8140, []), (8140, []), (8140, []), (8140, []),
      (8140, []), (8140, []), (8140, []), (8140, []), (8140, []), (8150, []), (8160, []), (8160, []), (8160, []), (8180,
      []), (8180, [[.ausflugsgebietOderBad]]), (8180, [[.genehmigteVeranstaltung]]), (8220, []), (8230, []), (8230, []),
      (8260, []), (9220, []), (9270, [[.witterung]]), (9400, [[.durchsatzOderAnheizzeit]]), (9410, [[.massgenauigkeit],
      [.zweiAufeinanderfolgend]]), (9420, []), (9460, [[.vorRuheAngezuendet]]), (9580, []), (10010, [[.unbedingt]]),
      (10010, [[.nurBeiEinschraenkung]]), (10030, [[.mussInRuhe]]), (10040, [[.unaufschiebbar]]), (10040, [])] := by decide +kernel

set_option synthInstance.maxSize 1024 in
/-- **Satz (Zeitangaben):** Alle Fenster, Jahreszeiten, Uhrzeiten, Höchstzahlen und Schwellen der Abschnitte II bis X; Zeilen, die hier
    fehlen, haben keine. -/
theorem zeiten_industrie :
    (postenIndustrie.filter Posten.hatZeit).map Posten.zeit
      =
     [(2020, [], [], some 144, none, { jahr := 2019, monat := 4, tag := 16 }), (2100,
      [{ tag := .samstag, von := 0, bis := 1081, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (3010,
      [{ tag := .sonnFeiertag, von := 1080, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (3010, [], [], some 24, none, { jahr := 2019, monat := 4, tag := 16 }),
      (3040, [{ tag := .sonnFeiertag, von := 1080, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (3100, [], [], none, some 20, { jahr := 2019, monat := 4, tag := 16 }),
      (3130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 10, bt := 31 }, hoechstens := none },
      { tag := .samstag, von := 0, bis := 1440, saison := some { vm := 11, vt := 1, bm := 11, bt := 30 }, hoechstens := some 2 }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (3230, [], [], none, some 50,
      { jahr := 2019, monat := 4, tag := 16 }), (6010,
      [{ tag := .jeder, von := 0, bis := 720, saison := some { vm := 5, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (6010,
      [{ tag := .jeder, von := 0, bis := 720, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (6060,
      [{ tag := .feiertagDiBisDo, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (6060,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 12 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (7030,
      [{ tag := .sonntag, von := 0, bis := 1440, saison := none, hoechstens := some 15 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8070,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8080,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8100,
      [{ tag := .sonnFeiertagVorWerktag, von := 1080, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8100,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 12 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8130,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 4 },
      { tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8130,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 4, vt := 10, bm := 6, bt := 15 }, hoechstens := none },
      { tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 16, bm := 11, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8130,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := some { vm := 8, vt := 1, bm := 8, bt := 31 }, hoechstens := some 1 },
      { tag := .feiertag, von := 0, bis := 1440, saison := some { vm := 8, vt := 1, bm := 8, bt := 31 }, hoechstens := some 1 }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8130,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 5 },
      { tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := some 1 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 4 },
      { tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 7, vt := 10, bm := 9, bt := 10 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 8, vt := 15, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 15, bm := 7, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 9, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 7, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 7, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 7, vt := 1, bm := 9, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8140,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 10, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8150,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 6, vt := 1, bm := 12, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8160,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 9, vt := 1, bm := 12, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8160,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 11, vt := 1, bm := 6, bt := 30 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8180,
      [{ tag := .sonntag, von := 1200, bis := 1440, saison := none, hoechstens := none }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8180,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 8, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (8220,
      [{ tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := none },
      { tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 3 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8230,
      [{ tag := .feiertag, von := 0, bis := 1440, saison := none, hoechstens := none },
      { tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 3 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8230,
      [{ tag := .wochenende, von := 0, bis := 1440, saison := none, hoechstens := some 3 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (8260,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 8, bt := 31 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (9220,
      [{ tag := .jeder, von := 0, bis := 1440, saison := some { vm := 5, vt := 15, bm := 8, bt := 15 }, hoechstens := none }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (9270,
      [{ tag := .sonnFeiertag, von := 0, bis := 1440, saison := some { vm := 4, vt := 1, bm := 10, bt := 31 }, hoechstens := some 5 }],
      [], none, none, { jahr := 2019, monat := 4, tag := 16 }), (9410,
      [{ tag := .wochenendeOderFeiertag, von := 0, bis := 1440, saison := none, hoechstens := some 14 }], [], none, none,
      { jahr := 2019, monat := 4, tag := 16 }), (9420, [], [], some 4, none, { jahr := 2019, monat := 4, tag := 16 }),
      (9580, [], [], none, none, { jahr := 2025, monat := 10, tag := 18 })] := by decide +kernel

/-- **Satz (allgemeine Zeile):** Nur für eine Ziffer ohne Zeitangabe und ohne eigene Zeile (II Z 1); keine für eine Ziffer
    mit Zeitangabe (I Z 3), eine mit eigener Zeile (I Z 1) oder eine, die es nicht gibt. Der Ordnungstest verlangt strenges
    Steigen. -/
theorem allgemeine_zeile_raender :
    ([(2, 10), (1, 30), (1, 10), (18, 10), (1, 999)].map (fun p => (allgemeinerPosten p.1 p.2).isSome)
      = [true, false, false, false, false])
    ∧ ([[1, 2, 3], [1, 1], [2, 1], [1, 3, 2]].map steigend = [true, false, false, false]) := by decide +kernel

end AustrianLawLean.ARGV
