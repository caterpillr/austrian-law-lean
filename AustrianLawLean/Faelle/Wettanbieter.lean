import AustrianLawLean.GSpG.Abgabenschuld
import AustrianLawLean.GSpG.Gluecksspielabgabe
import AustrianLawLean.GSpG.Landesabgaben
import AustrianLawLean.GebG.Wettgebuehr

/-!
# Fall: Das Wettbüro und der Automatenaufsteller

## Sachverhalt

Jonas wettet am 5. Mai 2026 in einem Wettbüro in Wien 100 Euro auf den Ausgang eines Fußballspiels (Sportwette, kein Glücksspiel nach dem Glücksspielgesetz; die Gegenseite hält 250 Euro dagegen, das sind die
Quote und der Gegeneinsatz des Wettbüros; fiktive Zahlen). Das Wettbüro (ein Unternehmen, das nachhaltig Wetten abschließt) nimmt im selben Monat noch zwei weitere Wetten an (50 Euro gegen 50 Euro und 20 Euro gegen 20 Euro).
Das Wettbüro hat in der Filiale zwei Wettterminals aufgestellt. Ein Kreditinstitut führt für das Wettbüro das Geschäftskonto und leitet Zahlungen weiter.

In Tirol betreibt ein Aufsteller in einem Monat des Jahres 2026 einen Glücksspielautomaten auf Grund einer (fiktiven) landesrechtlichen Bewilligung nach § 5 GSpG; die Spieler werfen 50 000 Euro ein, 38 000 Euro werden ausgezahlt
(Umsatzsteuer 20 vH). Ein Wirt stellt daneben ohne Bewilligung einen gleichartigen Automaten auf, mit denselben Zahlen. Ein Gasthaus veranstaltet ein Kartenturnier (10 Euro Einsatz, 40 Spieler, 400 Euro Gewinne).

Wer schuldet welche Abgabe, und wie viel? Zahlt Jonas etwas selbst? Was bedeutet der Zuschlag des Landes?

## Was der Fall zeigt

Der Fall führt durch mehrere Module: Wettgebühr (`GebG.Wettgebuehr`), Glücksspielabgabe (`GSpG.Gluecksspielabgabe`), Schuldner (`GSpG.Abgabenschuld`) und Landesabgaben (`GSpG.Landesabgaben`).

* **Jonas' Wette (`jonas_wette`):** Das Wettbüro schuldet die Wettgebühr, nicht Jonas: 5 vH vom höheren Wetteinsatz (250 Euro), das sind 12,50 Euro, fällig am 20. Juni 2026. Das Kreditinstitut schuldet sie nicht, obwohl es
  Beträge weiterleitet (VwGH Ro 2022/16/0002). Umsatzsteuer fällt auf die Wette nicht an.
* **Die Monatsabrechnung (`monatsabrechnung`):** Die drei Wetten des Monats ergeben 12,50 Euro, 2,50 Euro und 1 Euro, zusammen 16 Euro, aus der Summe gerundet.
* **Die Wettterminals (`wettterminals`):** Wien erhebt 525 Euro je Wettterminal und begonnenem Kalendermonat, bei zwei Terminals 1 050 Euro im Monat.
* **Der bewilligte Automat in Tirol (`automat_tirol`):** 11 vH der um die Umsatzsteuer verminderten Jahresbruttospieleinnahmen (12 000 Euro brutto, 10 000 Euro netto), das sind 1 100 Euro Bundesautomaten- und VLT-Abgabe; Tirol erhebt
  150 vH Zuschlag, das sind 1 650 Euro, aufgeteilt 75 zu 25 zwischen Land (1 237,50 Euro) und Gemeinden (412,50 Euro); zusammen 2 750 Euro.
* **Der Automat ohne Bewilligung (`automat_ohne_bewilligung`):** 30 vH, das sind 3 000 Euro; ein Landeszuschlag fällt nicht an (nur zur Abgabe nach Abs 4). Schuldner sind der Wirt und der wirtschaftliche Eigentümer
  zur ungeteilten Hand; es ist eine verbotene Ausspielung, die dennoch der Abgabe unterliegt.
* **Das Kartenturnier (`kartenturnier`):** Als Ausnahme aus dem Monopol (§ 4 Abs 6 GSpG) von der Glücksspielabgabe befreit.

## Verwendete Normen

RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GebG 1957 § 33 TP 17 (`NOR40273691`), § 16 Abs 5 (`NOR40124242`), § 28 Abs 3 (`NOR40130701`); GSpG § 57 (`NOR40282765`), § 59 (`NOR40282766`);
FAG 2024 § 15 (`NOR40258543`); Tiroler Zuschlagsabgabegesetz § 1 und § 2 (`LTI40039464`, `LTI40039465`); Wiener Wettterminalabgabegesetz § 3 (`LWI40018000`).

## Nicht modelliert

* Die Einkommensteuer der Wettenden und Spielenden, die Gewinnauszahlung und die Quote; die Preise und Zahlen sind erfunden.
* Ob die Wette im Wettbüro dem Glücksspielgesetz unterliegt (die Abgrenzung der Sportwette von der Glücksspielwette ist eine Lesart, siehe `GebG.Wettgebuehr`) und die Landeswettgesetze, die Konzession des Wettbüros, die Wiener Valorisierung der Wettterminalabgabe.
* Die Bewilligung nach § 5 GSpG und ihr Bestand im Land Tirol (fiktiv angenommen); die Umlegung der Jahresbruttospieleinnahmen auf den Monat; Haftung des Aufstellers und des Wirts nach § 59 Abs 4 GSpG, die Gemeindeabgaben auf Automaten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall: Das Wettbüro und der Automatenaufsteller (Wette von 100 Euro, Monatsabrechnung, Wettterminals, Automat in Tirol, Automat ohne Bewilligung, Kartenturnier; erfundene Zahlen) | `jonas_wette`, `monatsabrechnung`, `wettterminals`, `automat_tirol`, `automat_ohne_bewilligung`, `kartenturnier`

namespace AustrianLawLean.Faelle.Wettanbieter

open AustrianLawLean.GebG.Wettgebuehr
open AustrianLawLean.GSpG.Gluecksspielabgabe
open AustrianLawLean.GSpG.Abgabenschuld
open AustrianLawLean.GSpG.Landesabgaben
open AustrianLawLean.GSpG.Begriffe

/-- Jonas' Wette: 100 Euro gegen 250 Euro. -/
def jonasWette : AustrianLawLean.GebG.Wettgebuehr.Wette :=
  { sportwette with spiel := { sportwette.spiel with einsatzCent := 10000 }, gegeneinsatzCent := 25000 }

/-- Jonas' Wette: Gebühr 12,50 Euro, fällig im Juni 2026; Jonas schuldet nichts, das Wettbüro schon, das Kreditinstitut nicht. -/
theorem jonas_wette :
    monatsgebuehr (monat 2026 5) [jonasWette] = 1250 ∧ faelligMonat (monat 2026 5) = monat 2026 6 ∧
    schuldnerWette .wettkunde = false ∧ schuldnerWette .gewerbsmaessigAbschliessend = true ∧
    schuldnerWette (.vermittler true kreditinstitut) = false := by
  decide

/-- Die drei Wetten des Wettbüros im Mai 2026: 12,50 + 2,50 + 1 Euro gleich 16 Euro, aus der Summe gerundet. -/
theorem monatsabrechnung :
    monatsgebuehr (monat 2026 5)
      [jonasWette,
       { sportwette with spiel := { sportwette.spiel with einsatzCent := 5000 }, gegeneinsatzCent := 5000 },
       { sportwette with spiel := { sportwette.spiel with einsatzCent := 2000 }, gegeneinsatzCent := 2000 }] = 1600 := by
  decide

/-- Zwei Wettterminals in Wien: 1 050 Euro im Monat. -/
theorem wettterminals : pauschale satzWienWettterminal 2 1 = 105000 := by
  decide

/-- Der bewilligte Automat in Tirol: 1 100 Euro Stammabgabe, 1 650 Euro Zuschlag (150 vH), davon Land 1 237,50 Euro und Gemeinden 412,50 Euro, zusammen 2 750 Euro. -/
theorem automat_tirol :
    stammabgabeCent .ab2026 5000000 3800000 20 = 110000 ∧ landeszuschlagCent .tirol 110000 = some 165000 ∧
    landAnteilCent 165000 75 = 123750 ∧ gemeindenAnteilCent 165000 75 = 41250 ∧
    stammabgabeCent .ab2026 5000000 3800000 20 + 165000 = 275000 ∧ teilung .tirol = .landGemeinden 75 := by
  decide

/-- Der Automat des Wirts ohne Bewilligung: 3 000 Euro Glücksspielabgabe (Abs 3), verbotene Ausspielung, die der Abgabe unterliegt; der Wirt und der wirtschaftliche Eigentümer schulden sie. -/
theorem automat_ohne_bewilligung :
    ergebnis .ab2026 { art := .automatOderVltOhneBerechtigung, einsaetzeCent := 5000000, gewinneCent := 3800000 } 20 = .abgabe 300000 ∧
    automatImWirtshaus.einordnung = .verboteneAusspielung ∧ gegenstand automatImWirtshaus.einordnung = .ausspielung ∧
    schuldner .para57 false true .vertragspartner = true ∧ schuldner .para57 false true .wirtschaftlicherEigentuemer = true := by
  decide

/-- Das Kartenturnier im Gasthaus: Ausnahme aus dem Monopol, von der Glücksspielabgabe befreit. -/
theorem kartenturnier : gegenstand AustrianLawLean.GSpG.Begriffe.kartenturnier.einordnung = .befreitAbs6Z3 := by
  decide

end AustrianLawLean.Faelle.Wettanbieter
