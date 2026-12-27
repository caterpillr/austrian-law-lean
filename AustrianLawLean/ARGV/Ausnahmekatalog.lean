import AustrianLawLean.ARGV.HandelUndErzeugung
import AustrianLawLean.ARGV.Industrie
import AustrianLawLean.ARGV.VerkehrUndDienste

/-!
# Der Ausnahmenkatalog: alle 239 Ziffern und ihre Buchstaben (ARG-VO, Anlage)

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

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Verweis auf die Kongresse. XVII Z 2 lit d nennt für Kongresse ‚(XIII/11)‘. Im Abschnitt XIII steht unter Z 11 aber die Zeile über die Ausspielungen,
  die Kongresse stehen unter Z 12. Gemeint ist nach dem Wortlaut der Stelle die Zeile über die Kongresse.
* Verarbeitung von Obst zu Säften: Beginn der Jahreszeit. VIII Z 15 steht im RIS als Ziffer ‚1.‘ mit dem Text ‚juni bis 15. Dezember‘. Gemeint ist offenbar ‚1. Juni bis
  15. Dezember‘; so rechnet das Modell.

## Befunde

* **Keine Antwort „Nein“, nur weil ein Buchstabe fehlt (`jeder_buchstabe_hat_zeile`):** Zu jedem Buchstaben jeder Ziffer
  gibt es eine Zeile.
* **Alle Ziffern (`katalog_je_abschnitt`, `katalog_ohne_doppelte`):** 239 Ziffern in 17 Abschnitten; die Zählung hat zwei
  Lücken: XI Z 8 ist aufgehoben (BGBl. II Nr. 27/2011), XVII Z 1 ebenfalls (BGBl. I Nr. 5/1997).
* **Jede Ziffer mit Zeitregel ist gerechnet (`zeitzeilen_gerechnet`):** Zu jeder Ziffer, die eine Jahreszeit, Uhrzeit,
  Tageszahl oder bestimmte Tage nennt, gibt es mindestens eine gerechnete Zeile.

## Annahmen

* Der Aufrufer sagt, ob die Arbeit unter die Beschreibung der Ziffer fällt (`faellt`).

## Nicht modelliert

* Die Beschreibung der Tätigkeiten selbst; sie ist eine Angabe des Aufrufers.
* @nicht-modelliert anl1/z5a, anl1/z29/satz2, anl1/z32/satz1, anl1/z33, anl1/z34, anl1/z35/satz1, anl1/z36, anl1/z37, anl1/z38, anl1/z39, anl1/z43, anl1/z44, anl1/z45, anl1/z47/satz1, anl1/z48, anl1/z49, anl1/z50, anl1/z52, anl1/z53, anl1/z54, anl1/z55, anl1/z56: Diese Ziffern haben weder Buchstaben noch eine Zeitangabe oder
  Bedingung (bei anderen Schlüsseln nur die Überschrift). Sie stehen nur im Katalog; ob eine Arbeit unter die Beschreibung
  fällt, ist eine Angabe des Aufrufers.
* @nicht-modelliert anl1/z8/satz2: Der Satz ‚9. Ammoniak,‘ ist die Überschrift der nächsten Ziffer, die im RIS unter
  IX Z 8 steht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage ARG-VO, Abschnitte I bis XVII (Übersicht), II bis X (Zeiten) | `katalog_je_abschnitt`, `katalog_ohne_doppelte`, `zeitzeilen_gerechnet`, `jeder_buchstabe_hat_zeile`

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
    erfasst; ob eine Arbeit unter ihre Beschreibung fällt, sagt der Aufrufer (`faellt`). -/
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
      (fun e => allePosten.any (fun p => p.abschnitt == e.abschnitt && p.code == e.code)) = true := by decide +kernel

/-- Alle Buchstaben der Anlage: Abschnitt, Code der Ziffer, Buchstabe (a = 10, b = 20, Unterbuchstaben aa = +1, bb = +2).
    Verglichen mit dem RIS-Text in `verify/test_argv_anlage.py`. -/
def buchstabenListe : List (Nat × Nat × Nat) :=
  [(1, 10, 10), (1, 10, 20), (1, 10, 30), (1, 20, 10), (1, 20, 20), (1, 20, 31), (1, 20, 32), (2, 90, 10), (2,
   90, 20), (2, 90, 30), (2, 100, 10), (2, 100, 20), (2, 100, 30), (2, 110, 10), (2, 110, 20), (3, 10, 10),
   (3, 10, 20), (3, 10, 30), (3, 10, 40), (3, 10, 50), (3, 10, 60), (3, 10, 70), (3, 10, 80), (3, 10, 90), (3,
   20, 10), (3, 20, 20), (3, 30, 10), (3, 30, 20), (3, 30, 30), (3, 30, 40), (3, 30, 50), (3, 40, 10), (3, 40,
   20), (3, 40, 30), (3, 70, 10), (3, 70, 20), (3, 100, 10), (3, 100, 20), (3, 100, 30), (3, 230, 10), (3,
   230, 20), (3, 230, 30), (4, 10, 10), (4, 10, 20), (4, 20, 10), (4, 20, 20), (5, 20, 10), (5, 20, 20), (5,
   20, 30), (5, 20, 40), (5, 20, 50), (5, 20, 60), (6, 10, 11), (6, 10, 12), (6, 10, 21), (6, 10, 22), (6, 10,
   23), (6, 30, 10), (6, 30, 20), (6, 30, 30), (6, 30, 40), (6, 30, 50), (6, 50, 10), (6, 50, 20), (6, 50,
   30), (6, 50, 40), (6, 50, 50), (6, 60, 10), (6, 60, 20), (7, 10, 10), (7, 10, 20), (7, 10, 30), (8, 20,
   10), (8, 20, 20), (8, 90, 10), (8, 90, 20), (8, 90, 30), (8, 90, 40), (8, 90, 50), (8, 100, 10), (8, 100,
   20), (8, 100, 30), (8, 100, 41), (8, 100, 42), (8, 100, 51), (8, 100, 52), (8, 100, 53), (8, 130, 10), (8,
   130, 20), (8, 130, 30), (8, 130, 40), (8, 130, 50), (8, 130, 60), (8, 130, 70), (8, 140, 11), (8, 140, 12),
   (8, 140, 13), (8, 140, 14), (8, 140, 15), (8, 140, 16), (8, 140, 17), (8, 140, 21), (8, 140, 22), (8, 140,
   23), (8, 140, 24), (8, 140, 25), (8, 160, 11), (8, 160, 12), (8, 160, 20), (8, 180, 10), (8, 180, 20), (8,
   180, 30), (8, 210, 10), (8, 210, 20), (8, 220, 11), (8, 220, 12), (8, 220, 20), (8, 230, 10), (8, 230, 20),
   (8, 230, 30), (8, 250, 10), (8, 250, 20), (8, 250, 30), (9, 10, 10), (9, 10, 20), (9, 10, 30), (9, 10, 40),
   (9, 20, 10), (9, 20, 20), (9, 70, 10), (9, 70, 20), (9, 90, 10), (9, 90, 20), (9, 90, 30), (9, 90, 40), (9,
   220, 10), (9, 220, 20), (9, 220, 30), (9, 220, 40), (9, 220, 50), (9, 240, 10), (9, 240, 20), (9, 240, 30),
   (9, 240, 40), (9, 240, 50), (9, 260, 10), (9, 260, 20), (9, 320, 10), (9, 320, 20), (9, 350, 10), (9, 350,
   20), (9, 400, 10), (9, 400, 20), (9, 470, 10), (9, 470, 20), (9, 470, 30), (9, 580, 10), (9, 580, 20), (10,
   10, 10), (10, 10, 20), (11, 10, 10), (11, 10, 20), (11, 10, 30), (11, 10, 40), (11, 10, 50), (11, 10, 60),
   (11, 10, 70), (11, 10, 80), (11, 10, 90), (11, 10, 100), (11, 10, 110), (11, 30, 10), (11, 30, 20), (11,
   30, 30), (11, 30, 40), (11, 40, 10), (11, 40, 20), (11, 40, 30), (11, 40, 40), (11, 40, 50), (11, 40, 60),
   (11, 40, 71), (11, 40, 72), (11, 50, 10), (11, 50, 20), (11, 50, 30), (11, 90, 10), (11, 90, 20), (11, 90,
   30), (12, 50, 10), (12, 50, 20), (12, 50, 30), (13, 50, 10), (13, 50, 20), (13, 50, 30), (13, 50, 40), (13,
   50, 50), (13, 50, 60), (14, 10, 10), (14, 10, 20), (14, 10, 30), (14, 10, 40), (14, 20, 10), (14, 20, 20),
   (16, 40, 10), (16, 40, 20), (16, 60, 10), (16, 60, 20), (16, 70, 10), (16, 70, 20), (16, 70, 30), (16, 90,
   10), (16, 90, 20), (16, 100, 11), (16, 100, 12), (16, 100, 20), (16, 100, 31), (16, 100, 32), (16, 100,
   33), (16, 100, 40), (16, 100, 50), (16, 100, 60), (16, 130, 10), (16, 130, 20), (16, 140, 10), (16, 140,
   20), (16, 150, 10), (16, 150, 20), (16, 150, 31), (16, 150, 32), (16, 240, 10), (16, 240, 20), (16, 240,
   30), (16, 240, 40), (16, 240, 50), (16, 280, 10), (16, 280, 20), (16, 280, 30), (16, 280, 40), (16, 280,
   50), (16, 290, 10), (16, 290, 20), (16, 290, 30), (16, 290, 40), (16, 300, 10), (16, 300, 20), (17, 11,
   10), (17, 11, 20), (17, 11, 30), (17, 11, 40), (17, 20, 10), (17, 20, 20), (17, 20, 30), (17, 20, 40), (17,
   20, 50), (17, 20, 60), (17, 20, 70), (17, 20, 80), (17, 20, 90), (17, 20, 100), (17, 20, 110), (17, 20,
   120), (17, 20, 130), (17, 50, 10), (17, 50, 20)]

/-- **Satz (jeder Buchstabe):** Zu jedem Buchstaben jeder Ziffer gibt es eine Zeile, die ihn deckt. -/
theorem jeder_buchstabe_hat_zeile :
    buchstabenListe.all (fun e => allePosten.any (fun p => p.abschnitt == e.1 && p.code == e.2.1 && p.lits.contains e.2.2))
      = true := by decide +kernel

/-- **Satz (allgemeine Zeile):** Nur für eine Ziffer ohne Zeitangabe und ohne eigene Zeile (II Z 1); keine für eine Ziffer
    mit Zeitangabe (I Z 3), eine mit eigener Zeile (I Z 1) oder eine, die es nicht gibt. Der Ordnungstest verlangt strenges
    Steigen. -/
theorem allgemeine_zeile_raender :
    ([(2, 10), (1, 30), (1, 10), (18, 10), (1, 999)].map (fun p => (allgemeinerPosten p.1 p.2).isSome)
      = [true, false, false, false, false])
    ∧ ([[1, 2, 3], [1, 1], [2, 1], [1, 3, 2]].map steigend = [true, false, false, false]) := by decide +kernel

end AustrianLawLean.ARGV
