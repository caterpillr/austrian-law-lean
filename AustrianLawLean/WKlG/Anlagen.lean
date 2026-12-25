import AustrianLawLean.WKlG.Bebauung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Kleingartengesetz 1996: Lichtschacht, Kellerabgang, Keller unter der Terrasse, Abstände zu Wegen, Ausstattung (§§ 12, 14, 15)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Wiener Kleingartengesetz 1996 (WKlG 1996), LGBl. für Wien
Nr. 57/1996, Gesetzesnummer `20000061`: § 12 (`LWI40016494`, Fassung ab 14. 12. 2023), § 14 (`LWI40001411`, ab 1. 1. 2014),
§ 15 (`LWI40013152`, ab 22. 12. 2018).

## Geltungsbeginn

Jede Funktion nimmt den Tag der Bauführung bzw. der Vorlage (`stichtag`) und gibt für frühere Tage `none`: § 12 ab 14. 12. 2023, § 15 ab 22. 12. 2018, § 14 ab 1. 1. 2014 (früher führt das RIS keine
Fassung). Die früheren Fassungen des § 12 Abs 5 (`LWI40001409`, `LWI40013151`) nannten weder Lichtschächte noch eine Breite
der Kellerabgänge: Nicht überdachte Kellerabgänge waren ganz frei. § 15 Abs 2 erfasste vor dem 22. 12. 2018 Nebengebäude
gar nicht. Maßgeblich ist bei einer Bauführung mit Bewilligung die Rechtslage bei Vorlage der vollständigen
Unterlagen (§ 8 Abs 10 Satz 2).
Die Schlussbestimmung § 25 ist gelesen (Abs 3 betrifft Verfahren, die am 1. Jänner 1997 anhängig waren); Übergangsbestimmungen
in den Änderungsgesetzen (LGBl.) selbst sind nicht gelesen.

Zitate:
* **§ 12 Abs 5:** „Vordächer und Dachvorsprünge bis zu einer Ausladung von höchstens 70 cm, Lichtschächte in der Größe der
  unmittelbar vorhandenen Fensteröffnungen und höchstens 1,0 m vor die Kelleraußenwand ragend, Balkone bis zu einer
  Ausladung von höchstens 1,20 m und Kellerabgänge bis zu einer Breite von höchstens 1,20 m werden der bebauten Fläche des
  Kleingartens nicht zugerechnet; Überdachungen von Kellerabgängen sind bis zu einer Ausladung von höchstens 1,20 m sowie
  auf einer Fläche von bis zu 7 m² zulässig und werden der bebauten Fläche des Kleingartens dann nicht zugerechnet, wenn sie
  höchstens zur Hälfte ihres Umfanges von Wänden umschlossen sind. Werden diese Maße überschritten, sind diese Bauteile im
  Ausmaß der Überschreitung der bebauten Fläche des Kleingartens zuzurechnen. Erker sind der bebauten Fläche zuzurechnen.“
* **§ 14 Abs 1:** „Kleingartenhäuser und Kleingartenwohnhäuser haben, soweit im Bebauungsplan durch Baufluchtlinien nicht
  anderes festgesetzt ist, von öffentlichen Verkehrsflächen einen Abstand von mindestens 2 m einzuhalten.“
* **§ 14 Abs 2:** „Kleingartenhäuser und Kleingartenwohnhäuser haben, soweit im Bebauungsplan durch Baufluchtlinien nicht
  anderes festgesetzt ist, von der Achse befahrbarer Aufschließungswege einen Abstand von mindestens 3,50 m, von der Achse
  sonstiger Aufschließungswege einen Abstand von mindestens 2,50 m einzuhalten. Ist der Aufschließungsweg breiter als 3 m,
  hat der Abstand vom Aufschließungsweg mindestens 1 m zu betragen.“
* **§ 15 Abs 1 (Satz 3):** „Balkone dürfen nur an einer Front des Kleingartenhauses oder des Kleingartenwohnhauses errichtet
  werden.“
* **§ 15 Abs 2:** „Kleingartenhäuser, Kleingartenwohnhäuser, Nebengebäude und Gebäude auf Gemeinschaftsflächen dürfen, wenn
  sie an Nachbargrenzen angebaut werden, an diesen keine Öffnungen aufweisen. Diese Wände sind, mit Ausnahme jener von
  Nebengebäuden, zumindest feuerhemmend herzustellen.“
* **§ 15 Abs 6:** „Keller von Kleingartenhäusern und Kleingartenwohnhäusern dürfen sich über das Kleingartenhaus und das
  Kleingartenwohnhaus hinaus auch unter die mit diesem verbundene Terrasse erstrecken. Sofern sie im Bereich der Terrasse
  geländebedingt über das anschließende Gelände ragen und die Terrasse beim Anschluss an das Kleingartenhaus oder
  Kleingartenwohnhaus an keiner Stelle mehr als 10 cm über dem anschließenden Gelände liegt, sind sie nicht auf die bebaute
  Fläche und die Gesamtkubatur anzurechnen.“
* **§ 15 Abs 7 (Satz 1 und 2):** „Die Errichtung von Abgasanlagen für feste oder flüssige Brennstoffe ist verboten.
  Abgasanlagen für gasförmige Brennstoffe sind zulässig.“
* **§ 15 Abs 8:** „Kleingartenhäuser und Kleingartenwohnhäuser haben eine Toilette zu enthalten, die auch von außen
  zugänglich sein kann.“
* **§ 15 Abs 9:** „Senkgruben müssen einen Fassungsraum von mindestens 3 m3, bei Kleingartenwohnhäusern von mindestens 6 m3,
  haben und dürfen auch an Nachbargrenzen errichtet werden. Sie dürfen vom Aufstellplatz für Räumfahrzeuge nicht weiter als
  35 m entfernt sein. Ortsfeste Saugleitungen sind in diese Entfernung nicht einzurechnen.“

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur` mit den Normen „KlGG Wr 1996 §12“ (14 Treffer), „§14“ (keiner), „§15“ (25 Treffer, alle
abgerufen und zu den Absätzen 2 und 6 bis 9 durchsucht), 25. 12. 2026). Übernommen:

* **VwGH 27. 8. 2014, 2013/05/0169** (`ECLI:AT:VWGH:2014:2013050169.X07`): »§ 15 Abs. 6 Wr KlGG 1996 stellt auf das
  anschließende Gelände beim Anschluss der Terrasse an das Kleingartenwohnhaus ab.« Darum ist `terrasseUeberGelaende` die
  Höhe der Terrasse über dem Gelände an diesem Anschluss (ihr höchster Wert, „an keiner Stelle“).
* **VwGH 27. 8. 2014, 2013/05/0169** (`ECLI:AT:VWGH:2014:2013050169.X08`): »Nach den Materialien des Wr KlGG 1996 zur
  Novelle LGBl. Nr. 13/2006 ist der begünstigende Tatbestand des § 15 Abs. 6 Wr KlGG 1996 schon bei Ausgraben des Kellers
  auch nur an einer Front nicht erfüllt«. Eingabe `ausgegraben`.
* **VwGH 4. 3. 2008, 2005/05/0316** (`ECLI:AT:VWGH:2008:2005050316.X02`): Die erlaubte Erstreckung unter die Terrasse
  betrifft »selbstverständlich nur genehmigte Terrassen«. Eingabe `terrasseGenehmigt`.

Beim LVwG („KlGG Wr 1996 §12“, „§15“, 25. 12. 2026, Texte abgerufen) zu § 14 nicht abgefragt. **LVwG Wien 17. 6. 2022,
VGW-112/093/13283/2021** (`ECLI:AT:LVWGWI:2022:VGW.112.093.13283.2021`): Ragt die Terrasse beim Anschluss an das Haus um
mehr als 10 cm aus dem Gelände, sind Fläche und Kubatur des Kellerzubaus dem Haus zuzurechnen. `kellerOhneAnrechnung` gibt
dort `offen` und ist insoweit zurückhaltender als diese Entscheidung.

## Befunde

* **Die Breite der Wege entscheidet, was gilt (`wegabstand_breit_lesarten`):** Bei einem Aufschließungsweg über 3 m Breite
  sagt § 14 Abs 2 Satz 2 „vom Aufschließungsweg mindestens 1 m“, ohne zu sagen, ob das den Achsabstand des Satzes 1
  ersetzt oder dazutritt. Bei 4 m Breite und 3,20 m zur Achse (1,20 m zum Weg) reicht es nach der ersten Lesart, nach der
  zweiten nicht; das Modell gibt `offen`.
* **Überdachter Kellerabgang mit Wänden (`dach_waende_grenzen`):** Ist die Überdachung zu mehr als der Hälfte ihres Umfangs
  von Wänden umschlossen, sagt § 12 Abs 5 nur, dass die Nichtzurechnung nicht greift, und nennt kein Maß der Zurechnung;
  Ergebnis `ungeregelt`.

## Nicht modelliert

* Ob eine Lichtschachtöffnung die Größe der unmittelbar vorhandenen Fensteröffnung hat: Eingabe.
* Die Rechnung nach § 16 (Terrasse, Wasserbecken) steht in `WKlG.Bebauung`; § 15 Abs 1 Satz 1, 2 und 4 (Aussehen,
  Höhenlage) sind Wertungen; § 15 Abs 3 bis 5 (Ausnahmen von der Bauordnung), § 15 Abs 7 Satz 3 (Wiener Gasgesetz).
* Die Verpflichtung, die Zurechnung in die 25 vH und die Höchstfläche einzurechnen: `WKlG.Bebauung`, hier werden nur die
  Zurechnungen je Bauteil berechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12 Abs 5, 14 Abs 1 und 2, 15 Wiener Kleingartengesetz 1996, VwGH 2013/05/0169 | `dach_waende_grenzen`, `wegabstand_breit_lesarten`, `senkgrube_grenzen`

namespace AustrianLawLean.WKlG.Anlagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (le)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WKlG.Bebauung (quadratmeter)

/-- Beginn der modellierten Fassung des § 12 (`LWI40016494`). -/
def abPar12 : Datum := ⟨2023, 12, 14⟩
/-- Beginn der Fassung des § 14 im RIS (`LWI40001411`). -/
def abPar14 : Datum := ⟨2014, 1, 1⟩
/-- Beginn der modellierten Fassung des § 15 (`LWI40013152`). -/
def abPar15 : Datum := ⟨2018, 12, 22⟩

/-! ## Zurechnung zur bebauten Fläche (§ 12 Abs 5) -/

/-- Ergebnis der Zurechnung eines Bauteils zur bebauten Fläche (Flächen in cm²). -/
inductive Zurechnung
  /-- Es wird nichts zugerechnet. -/
  | nichts
  /-- Zugerechnet wird diese Fläche. -/
  | flaeche (cm2 : Nat)
  /-- Offen: Über den Maßen ist die Überdachung nach Satz 1 nicht mehr „zulässig“, Satz 2 rechnet die Überschreitung aber
      der bebauten Fläche zu. -/
  | offen
  /-- Der Text nennt kein Maß. -/
  | ungeregelt
  /-- Das Modell hat keine Eingabe, mit der das Maß zu rechnen wäre. -/
  | nichtBerechnet
  deriving DecidableEq, Repr

/-- Lichtschacht (Maße in cm): `vorKellerwand` die Ausladung vor die Kelleraußenwand, `breite` entlang der Wand,
    `inFenstergroesse` die Größe der unmittelbar vorhandenen Fensteröffnungen. -/
structure Lichtschacht where
  vorKellerwand : Nat
  breite : Nat
  inFenstergroesse : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 5 Satz 1 und 2: Ein Lichtschacht in der Größe der Fensteröffnung bis 1,0 m Ausladung zählt nicht; darüber zählt
    die Ausladung über 1,0 m mal Breite (**Lesart** für „im Ausmaß der Überschreitung“, wie beim Balkon in `WKlG.Bebauung`).
    Ist er größer als die Fensteröffnung, wäre der Überschuss über deren Größe zuzurechnen; dafür hat das Modell keine Maße
    (`nichtBerechnet`). -/
def lichtschacht (stichtag : Datum) (l : Lichtschacht) : Option Zurechnung :=
  if le abPar12 stichtag then
    some (if l.inFenstergroesse then
      (if l.vorKellerwand ≤ 100 then .nichts else .flaeche ((l.vorKellerwand - 100) * l.breite))
    else .nichtBerechnet)
  else none

/-- § 12 Abs 5: Kellerabgang bis 1,20 m Breite zählt nicht, darüber die Breite über 1,20 m mal Länge (**Lesart** wie oben). -/
def kellerabgang (stichtag : Datum) (breite laenge : Nat) : Option Zurechnung :=
  if le abPar12 stichtag then
    some (if breite ≤ 120 then .nichts else .flaeche ((breite - 120) * laenge))
  else none

/-- Überdachung eines Kellerabgangs: Ausladung (cm), Fläche (cm²), Umfang (cm) und davon von Wänden umschlossene Länge (cm). -/
structure Dach where
  ausladung : Nat
  flaeche : Nat
  umfang : Nat
  wand : Nat
  deriving DecidableEq, Repr

/-- § 12 Abs 5 Satz 1 zweiter Halbsatz: zulässig bis 1,20 m Ausladung und 7 m² Fläche; nicht zugerechnet, wenn höchstens die
    Hälfte des Umfangs von Wänden umschlossen ist. Mehr als die Hälfte: keine Regel zum Maß (`ungeregelt`). Über 1,20 m oder
    7 m²: `offen`. Mehr umschlossen als umfangen (`wand` über `umfang`) gibt es nicht: `none`. Über den Maßen `offen`, denn „sind bis zu … zulässig“ spricht für die Unzulässigkeit, Satz 2 („im Ausmaß der Überschreitung …
    zuzurechnen“) für die bloße Zurechnung (`dachNachSatz2`, `dach_ueber_maß_lesarten`). -/
def dach (stichtag : Datum) (d : Dach) : Option Zurechnung :=
  if le abPar12 stichtag && d.wand ≤ d.umfang then
    some (if 120 < d.ausladung || quadratmeter 7 < d.flaeche then .offen
          else if 2 * d.wand ≤ d.umfang then .nichts else .ungeregelt)
  else none

/-- Die Gegenlesart zu `dach`: Auch beim Dach wird nach Satz 2 die Überschreitung zugerechnet; gerechnet wird nur die über
    7 m². Lädt das Dach weiter als 1,20 m aus, fehlen die Maße für den Überschuss (`nichtBerechnet`). -/
def dachNachSatz2 (stichtag : Datum) (d : Dach) : Option Zurechnung :=
  if le abPar12 stichtag && d.wand ≤ d.umfang then
    some (if 2 * d.wand ≤ d.umfang then
            (if 120 < d.ausladung then .nichtBerechnet
             else if d.flaeche ≤ quadratmeter 7 then .nichts else .flaeche (d.flaeche - quadratmeter 7))
          else .ungeregelt)
  else none

/-- § 12 Abs 5 letzter Satz: Ein Erker wird mit seiner ganzen Fläche zugerechnet. -/
def erker (stichtag : Datum) (flaeche : Nat) : Option Zurechnung :=
  if le abPar12 stichtag then some (.flaeche flaeche) else none

/-- **Grenzen des Lichtschachts** beidseitig: 1,00 m zählt nicht, 1,01 m bei 80 cm Breite mit 1 cm mal 80 cm; vor dem
    14. 12. 2023 nichts entschieden. -/
theorem lichtschacht_grenzen :
    lichtschacht ⟨2027, 3, 1⟩ ⟨100, 80, true⟩ = some .nichts ∧
    lichtschacht ⟨2027, 3, 1⟩ ⟨101, 80, true⟩ = some (.flaeche 80) ∧
    lichtschacht ⟨2027, 3, 1⟩ ⟨90, 80, false⟩ = some .nichtBerechnet ∧
    lichtschacht ⟨2023, 12, 14⟩ ⟨100, 80, true⟩ = some .nichts ∧
    lichtschacht ⟨2023, 12, 13⟩ ⟨100, 80, true⟩ = none := by decide

/-- **Grenzen des Kellerabgangs und des Erkers:** 1,20 m Breite nichts, 1,21 m ein Zentimeter mal Länge; ein Erker von 1 m²
    zählt ganz. -/
theorem kellerabgang_grenzen :
    kellerabgang ⟨2027, 3, 1⟩ 120 300 = some .nichts ∧
    kellerabgang ⟨2027, 3, 1⟩ 121 300 = some (.flaeche 300) ∧
    kellerabgang ⟨2023, 12, 13⟩ 100 300 = none ∧
    erker ⟨2027, 3, 1⟩ (quadratmeter 1) = some (.flaeche 10000) ∧
    erker ⟨2023, 12, 13⟩ (quadratmeter 1) = none := by decide

/-- **Grenzen der Überdachung:** 1,20 m Ausladung und 7 m² gehen, je 1 cm bzw. 1 cm² mehr sind offen;
    Wände genau bis zur Hälfte des Umfangs zählen nicht, 1 cm mehr ist ungeregelt. -/
theorem dach_waende_grenzen :
    dach ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7, 1000, 500⟩ = some .nichts ∧
    dach ⟨2027, 3, 1⟩ ⟨121, quadratmeter 7, 1000, 500⟩ = some .offen ∧
    dach ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7 + 1, 1000, 500⟩ = some .offen ∧
    dach ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7, 1000, 501⟩ = some .ungeregelt ∧
    dach ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7, 1000, 1000⟩ = some .ungeregelt ∧
    dach ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7, 1000, 1001⟩ = none ∧
    dachNachSatz2 ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7, 1000, 1001⟩ = none ∧
    dach ⟨2023, 12, 13⟩ ⟨100, 100, 100, 0⟩ = none := by decide

/-- Die Gegenlesart an ihren Grenzen: 7 m² nichts, darüber die Überschreitung; mehr als 1,20 m Ausladung nicht berechnet. -/
theorem dachNachSatz2_grenzen :
    dachNachSatz2 ⟨2023, 12, 14⟩ ⟨120, quadratmeter 7, 1000, 500⟩ = some .nichts ∧
    dachNachSatz2 ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7 + 1, 1000, 500⟩ = some (.flaeche 1) ∧
    dachNachSatz2 ⟨2027, 3, 1⟩ ⟨121, quadratmeter 7, 1000, 500⟩ = some .nichtBerechnet ∧
    dachNachSatz2 ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7, 1000, 501⟩ = some .ungeregelt ∧
    dachNachSatz2 ⟨2027, 3, 1⟩ ⟨120, quadratmeter 7, 1000, 1000⟩ = some .ungeregelt ∧
    dachNachSatz2 ⟨2023, 12, 13⟩ ⟨100, 100, 100, 0⟩ = none := by decide

/-- Bei 7,5 m² Überdachung ist das Ergebnis offen; nach der Lesart zu Satz 2 wären 0,5 m² zugerechnet. -/
theorem dach_ueber_maß_lesarten :
    dach ⟨2027, 3, 1⟩ ⟨120, 75000, 1000, 500⟩ = some .offen ∧
    dachNachSatz2 ⟨2027, 3, 1⟩ ⟨120, 75000, 1000, 500⟩ = some (.flaeche 5000) ∧
    dachNachSatz2 ⟨2027, 3, 1⟩ ⟨200, 70000, 1000, 500⟩ = some .nichtBerechnet := by decide

/-! ## Keller unter der Terrasse (§ 15 Abs 6) -/

/-- § 15 Abs 6: `terrasseGenehmigt`: die Terrasse ist genehmigt (VwGH 2005/05/0316); `ausgegraben`: der Keller ist an
    zumindest einer Front ausgegraben (VwGH 2013/05/0169 nach den Materialien: dann ist der Tatbestand nicht erfüllt);
    `ragtGelaendebedingt`: er ragt im Bereich der Terrasse geländebedingt über das anschließende Gelände;
    `terrasseUeberGelaende`: höchste Höhe der Terrasse über dem Gelände beim Anschluss an das Haus (cm). Ergebnis: Ist der
    Kellerteil nach Abs 6 von der bebauten Fläche und der Gesamtkubatur ausgenommen? `offen`, wenn der Keller ragt und die
    Terrasse höher liegt (der Text sagt dann nicht „anzurechnen“; das LVwG Wien, VGW-112/093/13283/2021, rechnet an) oder
    wenn er nicht ragt (dazu sagt Satz 2 nichts). -/
def kellerOhneAnrechnung (stichtag : Datum) (terrasseGenehmigt ausgegraben ragtGelaendebedingt : Bool)
    (terrasseUeberGelaende : Nat) : Option Wertung :=
  if le abPar15 stichtag then
    some (if !terrasseGenehmigt || ausgegraben then .nein
          else if ragtGelaendebedingt && decide (terrasseUeberGelaende ≤ 10) then .ja else .offen)
  else none

theorem keller_grenzen :
    kellerOhneAnrechnung ⟨2027, 3, 1⟩ true false true 10 = some .ja ∧
    kellerOhneAnrechnung ⟨2027, 3, 1⟩ true false true 11 = some .offen ∧
    kellerOhneAnrechnung ⟨2027, 3, 1⟩ true false false 0 = some .offen ∧
    kellerOhneAnrechnung ⟨2027, 3, 1⟩ false false true 0 = some .nein ∧
    kellerOhneAnrechnung ⟨2027, 3, 1⟩ true true true 0 = some .nein ∧
    kellerOhneAnrechnung ⟨2018, 12, 21⟩ true false true 0 = none := by decide

/-! ## Abstände zu Verkehrsflächen und Wegen (§ 14 Abs 1 und 2) -/

/-- § 14 Abs 1: mindestens 2 m zu öffentlichen Verkehrsflächen (Abstand in cm). `baufluchtlinie`: der Bebauungsplan setzt
    durch Baufluchtlinien anderes fest; dann entscheidet der Plan (`offen`). Befreiungen für den Altbestand (§ 23) sind nicht berücksichtigt, siehe `WKlG.Altbestand`. -/
def abstandStrasse (stichtag : Datum) (baufluchtlinie : Bool) (abstand : Nat) : Option Wertung :=
  if le abPar14 stichtag then
    some (if baufluchtlinie then .offen else Wertung.ofBool (decide (200 ≤ abstand)))
  else none

/-- § 14 Abs 2 Satz 1: Mindestabstand zur Achse eines Aufschließungswegs (cm). -/
def achsabstand (befahrbar : Bool) : Nat := if befahrbar then 350 else 250

/-- § 14 Abs 2: Abstand des Hauses zur Wegachse (`zurAchse`, cm) bei Wegbreite `breite` (cm). Bis 3 m Breite gilt Satz 1.
    Darüber sagt Satz 2 „vom Aufschließungsweg mindestens 1 m“; offen ist, ob das Satz 1 ersetzt (**Lesart** A) oder dazutritt
    (**Lesart** B). Der Abstand zum Weg ist der Abstand zur Achse weniger die halbe Breite (**Lesart**: Weg symmetrisch zur
    Achse). `ja`/`nein`, wo beide Lesarten dasselbe sagen. Befreiungen für den Altbestand (§ 23) sind nicht berücksichtigt, siehe `WKlG.Altbestand`. -/
def abstandWeg (stichtag : Datum) (baufluchtlinie befahrbar : Bool) (breite zurAchse : Nat) : Option Wertung :=
  if le abPar14 stichtag then
    some (if baufluchtlinie then .offen
      else
        let satz1 := decide (achsabstand befahrbar ≤ zurAchse)
        let rand := decide (breite + 200 ≤ 2 * zurAchse)
        if breite ≤ 300 then Wertung.ofBool satz1
        else if rand && satz1 then .ja else if !rand then .nein else .offen)
  else none

theorem abstandStrasse_grenzen :
    abstandStrasse ⟨2027, 3, 1⟩ false 200 = some .ja ∧ abstandStrasse ⟨2027, 3, 1⟩ false 199 = some .nein ∧
    abstandStrasse ⟨2027, 3, 1⟩ true 0 = some .offen ∧ abstandStrasse ⟨2013, 12, 31⟩ false 500 = none := by decide

/-- Schmale Wege (bis 3 m): 3,50 m zur Achse bei befahrbaren, 2,50 m bei sonstigen, je 1 cm darunter nicht. -/
theorem wegabstand_schmal :
    abstandWeg ⟨2027, 3, 1⟩ false true 300 350 = some .ja ∧ abstandWeg ⟨2027, 3, 1⟩ false true 300 349 = some .nein ∧
    abstandWeg ⟨2027, 3, 1⟩ false false 300 250 = some .ja ∧ abstandWeg ⟨2027, 3, 1⟩ false false 300 249 = some .nein ∧
    abstandWeg ⟨2013, 12, 31⟩ false true 300 500 = none := by decide

/-- Breiter Weg (4 m): 1 m vom Wegrand sind 3 m zur Achse; darunter nach keiner Lesart, ab 3,50 m zur Achse nach beiden,
    dazwischen `offen`. -/
theorem wegabstand_breit_lesarten :
    abstandWeg ⟨2027, 3, 1⟩ false true 400 299 = some .nein ∧
    abstandWeg ⟨2027, 3, 1⟩ false true 400 300 = some .offen ∧
    abstandWeg ⟨2027, 3, 1⟩ false true 400 320 = some .offen ∧
    abstandWeg ⟨2027, 3, 1⟩ false true 400 350 = some .ja := by decide

/-! ## Balkone, Wände an der Grenze, Toilette, Heizung, Senkgrube (§ 15) -/

/-- § 15 Abs 1 Satz 3: Balkone an höchstens einer Front. `true` heißt nur, dass diese Grenze eingehalten ist. -/
def balkoneEingehalten (stichtag : Datum) (frontenMitBalkon : Nat) : Option Bool :=
  if le abPar15 stichtag then some (decide (frontenMitBalkon ≤ 1)) else none

/-- § 15 Abs 2: eine an die Nachbargrenze angebaute Wand: keine Öffnungen, und feuerhemmend außer bei Nebengebäuden. `true` heißt nur, dass die Anforderungen an die Wand eingehalten sind; ob an der Grenze gebaut werden darf, sagt die Funktion nicht. -/
def grenzwandEingehalten (stichtag : Datum) (nebengebaeude hatOeffnung feuerhemmend : Bool) : Option Bool :=
  if le abPar15 stichtag then some (!hatOeffnung && (nebengebaeude || feuerhemmend)) else none

/-- Brennstoffart einer Abgasanlage. -/
inductive Brennstoff
  | fest
  | fluessig
  | gasfoermig
  deriving DecidableEq, Repr

/-- § 15 Abs 7 Satz 1 und 2: Abgasanlagen nur für gasförmige Brennstoffe. -/
def abgasanlageZulaessig (stichtag : Datum) (b : Brennstoff) : Option Bool :=
  if le abPar15 stichtag then some (b == .gasfoermig) else none

/-- § 15 Abs 8: Kleingartenhaus und Kleingartenwohnhaus brauchen eine Toilette. -/
def toiletteErfuellt (stichtag : Datum) (hatToilette : Bool) : Option Bool :=
  if le abPar15 stichtag then some hatToilette else none

/-- § 15 Abs 9: Senkgrube mit Fassungsraum in dm³ (3 m³, beim Kleingartenwohnhaus 6 m³) und Entfernung zum Aufstellplatz der
    Räumfahrzeuge in cm, ortsfeste Saugleitungen schon abgezogen (höchstens 35 m). `true` heißt nur: Fassung und Entfernung halten die Grenzen ein; ob eine Senkgrube überhaupt zulässig ist (§ 6 Abs 4), sagt die Funktion nicht. -/
def senkgrubeEingehalten (stichtag : Datum) (wohnhaus : Bool) (fassung entfernung : Nat) : Option Bool :=
  if le abPar15 stichtag then
    some (decide ((if wohnhaus then 6000 else 3000) ≤ fassung) && decide (entfernung ≤ 3500))
  else none

theorem senkgrube_grenzen :
    senkgrubeEingehalten ⟨2027, 3, 1⟩ false 3000 3500 = some true ∧
    senkgrubeEingehalten ⟨2027, 3, 1⟩ false 2999 3500 = some false ∧
    senkgrubeEingehalten ⟨2027, 3, 1⟩ false 3000 3501 = some false ∧
    senkgrubeEingehalten ⟨2027, 3, 1⟩ true 6000 100 = some true ∧
    senkgrubeEingehalten ⟨2027, 3, 1⟩ true 5999 100 = some false ∧
    senkgrubeEingehalten ⟨2018, 12, 21⟩ true 6000 100 = none := by decide

theorem ausstattung_beispiele :
    balkoneEingehalten ⟨2027, 3, 1⟩ 1 = some true ∧ balkoneEingehalten ⟨2027, 3, 1⟩ 2 = some false ∧
    grenzwandEingehalten ⟨2027, 3, 1⟩ false false true = some true ∧
    grenzwandEingehalten ⟨2027, 3, 1⟩ false true true = some false ∧
    grenzwandEingehalten ⟨2027, 3, 1⟩ false false false = some false ∧
    grenzwandEingehalten ⟨2027, 3, 1⟩ true false false = some true ∧
    abgasanlageZulaessig ⟨2027, 3, 1⟩ .fest = some false ∧ abgasanlageZulaessig ⟨2027, 3, 1⟩ .fluessig = some false ∧
    abgasanlageZulaessig ⟨2027, 3, 1⟩ .gasfoermig = some true ∧
    toiletteErfuellt ⟨2027, 3, 1⟩ false = some false ∧ toiletteErfuellt ⟨2027, 3, 1⟩ true = some true ∧
    balkoneEingehalten ⟨2018, 12, 21⟩ 1 = none := by decide

end AustrianLawLean.WKlG.Anlagen
