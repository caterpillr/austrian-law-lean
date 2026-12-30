import AustrianLawLean.GSpG.Begriffe
import AustrianLawLean.GSpG.Spielbank
import AustrianLawLean.GSpG.Strafen
import AustrianLawLean.WrJSchG.Verbote

/-!
# Fall 6.12: Automaten im Wirtshaus, Kartenturnier und Pokerabend

## Sachverhalt

Franz führt in Wien das Gasthaus „Zum Anker“. Seit dem Frühjahr stehen im Extrazimmer zwei
Spielautomaten, die gegen 1 Euro Einsatz eine Gewinnchance in Geld bieten; eine Bewilligung nach dem
Glücksspielgesetz hat er nicht, den Aufsteller hat er gegen Beteiligung an den Einnahmen zugelassen.
Außerdem veranstaltet er ein Kartenturnier: Einsatz 10 Euro, 40 Teilnehmer, ausgeschüttet werden 400 Euro,
im Gasthaus, einmal im Quartal. Im Dezember findet wegen großer Nachfrage ein zweites Turnier im
selben Monat am selben Ort statt. Seine Nichte Lena (17) fragt, ob sie mit dem Taufgeld in die Spielbank
darf, und ob sie beim Automaten im Extrazimmer mitspielen dürfte. Schließlich lädt Franz nach Lokalschluss
Freunde zu einer Pokerrunde mit je 20 Euro Einsatz in sein Wohnzimmer ein; er hat kein Interesse an
einem Gewinn und niemand verdient am Spiel.

Was droht Franz? Ist das Turnier erlaubt? Darf Lena? Und die Pokerrunde?

## Was der Fall zeigt

Der Fall hält vier Module nebeneinander: Begriffe und Ausnahmen (§§ 1 bis 4 GSpG), Strafen (§ 52
GSpG, § 168 StGB), Spielbank (§ 25 GSpG) und Jugendschutz (§ 9 WrJSchG).

* **Die Automaten sind verbotene Ausspielungen:** Franz ist als selbstständig nachhaltig Einnahmen
  Erzielender Unternehmer; Einsatz und Gewinn liegen vor; eine Konzession oder Bewilligung fehlt; keine
  Ausnahme des § 4 passt. Das ist eine verbotene Ausspielung nach § 2 Abs 4 und eine Verwaltungsübertretung
  nach § 52 Abs 1 Z 1, mit zwei Geräten erstmalig 1 000 bis 10 000 Euro je Gerät (§ 52 Abs 2), also
  nach der Summe je Gerät 2 000 bis 20 000 Euro. Den Aufsteller beteiligt die Rechtsprechung
  unternehmerisch (VwGH Ra 2024/12/0057), wenn er subjektiv vorwerfbar handelt
  (`automaten_und_strafen`).
* **Ein Turnier ja, zwei im Monat nein:** Das einzelne Kartenturnier erfüllt alle Bedingungen des § 4
  Abs 6 und ist vom Monopol ausgenommen. Das zweite Turnier im selben Monat am selben Ort verletzt zugleich
  die Quartalsgrenze (Z 4: höchstens einmal im Quartal pro Gastgewerbeberechtigung) und die Monatsgrenze
  (Satz 2); dann entfällt die Ausnahme, und es ist wie die Automaten eine verbotene Ausspielung
  (`turnier_und_zweites_turnier`).
* **Lena darf nirgends:** Der Besuch der Spielbank ist nur Volljährigen gestattet (§ 25 Abs 1 GSpG),
  und für junge Menschen sind Ausspielungen nach § 9 WrJSchG verboten (Anschluss: `WrJSchG.Verbote`) (`lena`).
* **Die Pokerrunde ist ein Glücksspiel, aber keine Ausspielung, und nicht ohne weiteres strafbar:**
  Ohne Unternehmer keine Ausspielung (`GSpG.Begriffe.ohne_unternehmer_keine_verbotene_ausspielung`),
  also kein § 52. Eine gerichtliche Strafbarkeit nach § 168 StGB setzt voraus, dass Franz als
  Veranstalter die Absicht hat, sich oder anderen einen Vermögensvorteil zuzuwenden; ohne diese Absicht
  (hier angenommen) und überdies bei Zeitvertreib mit geringen Beträgen entfällt sie. Hätte Franz
  Gewinnabsicht, käme § 168 StGB in Betracht, nicht § 52 (`pokerabend`). Ob 20 Euro „geringe Beträge“
  sind, ist eine Wertung, die das Modell offenlässt.

## Verwendete Normen

RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
GSpG §§ 1 bis 4 (`NOR40161340`, `NOR40282719`, `NOR12050525`, `NOR40282720`), § 25 (`NOR40282738`),
§§ 52 bis 54 (`NOR40282754`, `NOR40124347`, `NOR40282760`); StGB § 168 (`NOR12029714`); WrJSchG 2002 § 9
(im Modul `WrJSchG.Verbote`).

## Nicht modelliert

* Täterschaft und Verschulden (§§ 5, 7, 9 VStG), ob Franz zugleich Veranstalter oder nur Überlasser der
  Räume ist (beides ist bei § 52 Abs 1 Z 1 strafbar, die Rechtsprechung verlangt Feststellungen zur
  subjektiven Seite), Beschlagnahme und Einziehung der Automaten (§§ 53, 54; im Modul als Folge
  `gegenstandsfolge`), Verfall, Verjährung (`VStG.Verjaehrung`), das Verfahren.
* Gewerberechtliche Folgen (Entziehung der Gewerbeberechtigung, `GewO`), Landesrecht der Spielapparate
  (Wiener Spielapparategesetz), die Anzeige des Turniers nach § 4 Abs 6 (fehlt der Anzeige: § 52 Abs 1
  Z 5), Zivilrecht (Spielschulden, § 1174 ABGB).
* Ob die Automaten Glücksspielautomaten sind (§ 2 Abs 3) und das Spiel überwiegend vom Zufall abhängt
  (hier angenommen); die steuerliche Behandlung von Gewinnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.12: Automaten im Wirtshaus, Kartenturnier, Pokerabend (GSpG, StGB § 168, WrJSchG § 9) | `automaten_und_strafen`, `turnier_und_zweites_turnier`, `lena`, `pokerabend`

namespace AustrianLawLean.Faelle.Wirtshausautomat

open GSpG GSpG.Begriffe

/-- Die zwei Automaten im Extrazimmer: Franz ist Unternehmer, Einsatz 1 Euro, Gewinn in Geld, keine
    Bewilligung. -/
def automat : Spiel :=
  { spielAm := ⟨2026, 12, 30⟩, zufallVorwiegend := true, anbieter := { selbststaendigNachhaltig := true }, einsatzCent := 100,
    gewinnInAussicht := true }

/-- Teil 1: verbotene Ausspielung, Verwaltungsübertretung nach § 52 Abs 1 Z 1 GSpG; Rahmen je Gerät
    1 000 bis 10 000 Euro (erstmals, höchstens drei Geräte), bei zwei Geräten 2 000 bis 20 000 Euro.
    Der Aufsteller ist unternehmerisch beteiligt; die Strafbarkeit hängt von seiner subjektiven
    Vorwerfbarkeit ab. Die gerichtliche Strafbarkeit nach § 168 StGB tritt dahinter zurück. -/
theorem automaten_und_strafen :
    automat.einordnung = .verboteneAusspielung ∧
    Strafen.z1Erfuellt automat.einordnung true .veranstaltenOderZugaenglichMachen false = true ∧
    Strafen.rahmenProGeraet 2 false = (1000, 10000) ∧
    Strafen.rahmenGesamt 2 false = (2000, 20000) ∧
    Strafen.z1Erfuellt automat.einordnung true .unternehmerischeBeteiligung true = true ∧
    Strafen.z1Erfuellt automat.einordnung true .unternehmerischeBeteiligung false = false ∧
    Strafen.folge true true = .nurVerwaltungsstrafe := by
  decide

/-- Das Kartenturnier im Gasthaus, einmal im Quartal und einmal im Monat. -/
def turnier : Spiel := kartenturnier

/-- Das zweite Turnier im selben Monat am selben Ort (und damit im selben Quartal wie das erste). -/
def zweitesTurnier : Spiel :=
  { turnier with angaben := { (turnier.angaben) with hoechstensEinmalImQuartal := false,
                                                      hoechstensEineImMonatAmOrt := false } }

/-- Teil 2: Das erste Turnier ist nach § 4 Abs 6 vom Monopol ausgenommen; das zweite im selben Monat
    am selben Ort ist es nicht mehr und damit eine verbotene Ausspielung. -/
theorem turnier_und_zweites_turnier :
    turnier.einordnung = .vomMonopolAusgenommen .kartenturnier ∧
    zweitesTurnier.einordnung = .verboteneAusspielung ∧
    Strafen.z1Erfuellt zweitesTurnier.einordnung true .veranstaltenOderZugaenglichMachen true = true := by
  decide

/-- Teil 3: Lena (17) darf nach § 25 Abs 1 GSpG nicht in die Spielbank; nach § 9 WrJSchG sind ihr auch
    Ausspielungen verboten (ein Wirtshausautomat ist ein Spielapparat mit Gewinn). Mit 18 stünde der
    Spielbank § 25 Abs 1 nicht mehr entgegen. -/
theorem lena :
    Spielbank.zutritt { alter := 17 } = .verwehrtMinderjaehrig ∧
    Spielbank.zutritt { alter := 18 } = .keinHindernisNachAbs1Bis5 ∧
    WrJSchG.spielVerboten 17 .spielapparat true = true ∧
    WrJSchG.spielVerboten 18 .spielapparat true = false := by
  decide

/-- Die Pokerrunde im Wohnzimmer: niemand ist Unternehmer. -/
def pokerSpiel : Spiel := Begriffe.pokerrunde

/-- Teil 4: Die Pokerrunde ist ein Glücksspiel (benanntes Spiel), aber keine Ausspielung und daher keine
    verbotene Ausspielung und kein § 52. Ohne Vermögensvorteilsabsicht ist § 168 StGB nicht erfüllt;
    mit Absicht (Variante) wäre es erfüllt, und die Folge wäre gerichtlich, nicht verwaltungsstrafrechtlich. -/
theorem pokerabend :
    pokerSpiel.istGluecksspiel = true ∧
    pokerSpiel.istAusspielung = false ∧
    pokerSpiel.einordnung = .monopolOhneAusspielung ∧
    Strafen.z1Erfuellt pokerSpiel.einordnung true .veranstaltenOderZugaenglichMachen true = false ∧
    ({ zufallOderVerboten := true, veranstaltetOderFoerdert := true, vermoegensvorteil := false }
      : Strafen.Veranstaltung168).erfuellt = false ∧
    ({ zufallOderVerboten := true, veranstaltetOderFoerdert := true, vermoegensvorteil := true }
      : Strafen.Veranstaltung168).erfuellt = true ∧
    Strafen.folge false true = .nurGerichtlich := by
  decide

end AustrianLawLean.Faelle.Wirtshausautomat
