import AustrianLawLean.ErbStG.Rest

/-!
# Erbschaftssteuer nach altem Recht: Erwerbe von Todes wegen bis 31. Juli 2008 (ErbStG 1955 §§ 7, 8, 12, 14, 28)

Fassung: RIS, Erbschafts- und Schenkungssteuergesetz 1955 (BGBl. Nr. 141/1955, Gesetzesnummer 10003850),
abgefragt mit `--datum 2008-07-31` (letzter Tag des alten Rechts) und am 6. Dezember 2026. Die Paragraphen
§ 2 (`NOR12042593`), § 7 (`NOR12050549`), § 8 (`NOR40024932`, seit 19. 12. 2001), § 12 (`NOR12042602`),
§ 14 (`NOR40019031`, seit 27. 6. 2001), § 15 (`NOR40072276`, seit 31. 12. 2005), § 19 (`NOR40062373`),
§ 20 (`NOR12044900`) und § 28 (`NOR40019034`) haben am 31. 7. 2008 und heute dieselbe Dokumentnummer: nur
der Grundtatbestand des § 1 ist geändert. Die Fassung von § 1, die bis zum 31. 7. 2008 galt, ist
`NOR12042592` (RIS: Gültigkeit ab 1955-07-15 bis 2008-07-31); die heutige ist `NOR40088538` (siehe `ErbStG/Rest`).
Dazu BAO § 204 (`NOR40246305`, Rundung auf Cent).

Zitate (alle wörtlich):
* **§ 1 Abs 1 ErbStG (bis 31. 7. 2008, `NOR12042592`):** „Der Steuer nach diesem Bundesgesetz unterliegen 1.
  der Erwerb von Todes wegen, 2. Schenkungen unter Lebenden, 3. Zweckzuwendungen.“
* **§ 2 Abs 1 Z 1 ErbStG:** „Als Erwerb von Todes wegen gilt 1. der Erwerb durch Erbanfall, durch Vermächtnis
  oder auf Grund eines geltend gemachten Pflichtteilsanspruches;“
* **§ 7 Abs 1 ErbStG:** „Nach dem persönlichen Verhältnis des Erwerbers zum Erblasser werden die folgenden fünf
  Steuerklassen unterschieden: I. Steuerklasse I. 1. Der Ehegatte, 2. die Kinder; als solche gelten auch a) die
  an Kindes Statt angenommenen Personen, b) die Stiefkinder. II. Steuerklasse II. Die Abkömmlinge der in der
  Steuerklasse I Z. 2 Genannten, […] III. Steuerklasse III. 1. Die Eltern, Großeltern und weiteren Voreltern,
  2. die Stiefeltern, 3. die voll- und halbbürtigen Geschwister. IV. Steuerklasse IV. 1. Die Schwiegerkinder, 2.
  die Schwiegereltern, 3. die Abkömmlinge ersten Grades von Geschwistern. V. Steuerklasse V. Alle übrigen
  Erwerber und die Zweckzuwendungen.“
* **§ 8 Abs 1 und 2 ErbStG:** „(1) Die Steuer beträgt bei Erwerben bis einschließlich in der Steuerklasse Euro I
  II III IV V 7 300 2 4 6 8 14 14 600 2.5 5 7.5 10 16 29 200 3 6 9 12 18 43 800 3.5 7 10.5 14 20 58 400 4 8 12 16
  22 73 000 5 10 15 20 26 109 500 6 12 18 24 30 146 000 7 14 21 28 34 219 000 8 16 24 32 38 365 000 9 18 27 36 42
  730 000 10 20 30 40 46 1 095 000 11 21 32 42 48 1 460 000 12 22 34 44 51 2 920 000 13 23 36 46 54 4 380 000 14
  24 38 48 57 und darüber 15 25 40 50 60 v. H. des Erwerbes. (2) Die Steuer nach Abs. 1 ist in der Weise zu
  berechnen, daß von dem Wertbetrag des Erwerbes nach Abzug der Steuer nicht weniger erübrigt wird, als von dem
  höchsten Wertbetrage der nächstniedrigeren Stufe des Tarifes nach Abzug der nach dieser entfallenden Steuer.“
* **§ 8 Abs 3 lit a und b ErbStG:** „(3) Die Steuer beträgt ohne Rücksicht auf die Höhe der Zuwendungen: a) von
  Zuwendungen an solche inländische juristische Personen, die gemeinnützige, mildtätige oder kirchliche Zwecke
  verfolgen, sowie an inländische Institutionen gesetzlich anerkannter Kirchen und Religionsgesellschaften 2,5
  vH und b) von Zuwendungen an nicht unter lit. a fallende Privatstiftungen durch den Stifter selbst 5 vH, ist
  der Stifter eine Privatstiftung 2,5 vH.“ Lit c: „abweichend von lit. b kann für Zuwendungen des Stifters an eine
  Familienstiftung (§ 7 Abs. 2) nach Wahl eines Steuerschuldners die Steuer stattdessen nach dem maßgeblichen
  Steuersatz des § 8 Abs. 1 berechnet werden.“
* **§ 8 Abs 4 und 5 ErbStG:** „(4) Die sich nach den Abs. 1 und 2 oder nach dem Abs. 3 ergebende Steuer erhöht
  sich bei Zuwendungen a) an den Ehegatten, einen Elternteil, ein Kind, ein Enkelkind, ein Stiefkind, ein
  Wahlkind oder ein Schwiegerkind des Zuwendenden um 2 vH b) an andere Personen um 3,5 vH des Wertes der durch die
  Zuwendung erworbenen Grundstücke. (5) Die sich nach den Abs. 1, 2 und 4 oder nach den Abs. 3 und 4 ergebende
  Steuer darf im Falle des Abs. 4 lit. a nicht weniger als 2 vH, im Falle des Abs. 4 lit. b nicht weniger als 3,5
  vH des Wertes der erworbenen Grundstücke betragen.“
* **§ 12 Abs 1 Z 1 ErbStG:** „Die Steuerschuld entsteht 1. bei Erwerben von Todes wegen mit dem Tode des
  Erblassers, jedoch a) für den Erwerb des unter einer aufschiebenden Bedingung oder unter einer Befristung
  Bedachten mit dem Zeitpunkt des Eintrittes der Bedingung oder des Ereignisses; b) für den Erwerb eines geltend
  gemachten Pflichtteilsanspruches mit dem Zeitpunkt der Geltendmachung;“ und „h) für den Erwerb des Nacherben
  mit dem Zeitpunkt des Eintrittes der Nacherbfolge;“
* **§ 14 Abs 1 ErbStG:** „Bei der Berechnung der Steuer nach § 8 Abs. 1 oder § 8 Abs. 3 bleibt bei jedem Erwerb
  steuerfrei: 1. für Personen der Steuerklasse I oder II ein Betrag von 2 200 Euro, 2. für Personen der
  Steuerklasse III oder IV ein Betrag von 440 Euro, 3. für Personen der Steuerklasse V ein Betrag von 110 Euro.“
* **§ 15 Abs 1 Z 1 lit a ErbStG:** „Steuerfrei bleiben außerdem 1. a) Hausrat (einschließlich Wäsche und
  Kleidungsstücke) beim Erwerb durch Personen der Steuerklasse I oder II ohne Rücksicht auf den Wert, der
  Steuerklasse III oder IV, soweit der Wert 1 460 Euro nicht übersteigt,“
* **§ 19 Abs 2 Satz 1 ErbStG:** „Für inländisches land- und forstwirtschaftliches Vermögen, für inländisches
  Grundvermögen und für inländische Betriebsgrundstücke ist das Dreifache des Einheitswertes maßgebend,“
* **§ 20 Abs 1 und 4 Z 1 ErbStG:** „Als Erwerb gilt, soweit nichts anderes vorgeschrieben ist, der gesamte
  Vermögensanfall an den Erwerber.“ „Von dem Erwerbe sind insbesondere abzuziehen 1. die Kosten der Bestattung des
  Erblassers einschließlich der Kosten der landesüblichen kirchlichen und bürgerlichen Leichenfeierlichkeiten und
  der Kosten eines angemessenen Grabdenkmales;“
* **§ 28 ErbStG:** „Für die Berechnung der Steuer nach § 8 und bei der Anwendung des § 14 und des § 15 Abs. 1 Z.
  5 wird der Erwerb auf volle 1 Euro abgerundet.“
* **§ 204 Abs 1 BAO:** „Der festgesetzte Abgabenbetrag oder die Summe der in einem Bescheid festgesetzten
  Abgabenbeträge ist auf volle Cent abzurunden oder aufzurunden. Hiebei sind Beträge unter 0,5 Cent abzurunden,
  Beträge ab 0,5 Cent aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ErbStG §8" --gericht Vwgh` (38 Treffer), „ErbStG §14“ (5), „ErbStG §12 Abs1 Z1
lit b“ (8), `"ErbStG 1955 §1" --gericht Vfgh` (4). Die Spruchtexte von G54/06 und G23/07 wurden im RIS selbst
gelesen (Entscheidungstexte `JFT_09929693_06G00054_00` und `JFT_09929385_07G00023_00`).
* **VfGH G54/06 ua vom 7. 3. 2007** (VfSlg 18093/2007, ECLI:AT:VFGH:2007:G54.2006), Spruch: „§1 Abs1 Z1 des
  Bundesgesetzes vom 30. Juni 1955, betreffend die Erhebung einer Erbschafts- und Schenkungssteuer
  (Erbschafts- und Schenkungssteuergesetz 1955), BGBl. Nr. 141, wird als verfassungswidrig aufgehoben.“ „Die
  verfassungswidrige Bestimmung ist auch in den zu Zl. 2004/16/0143, Zl. 2005/16/0065, Zl. 2006/16/0081, 0082 und
  Zl. 2006/16/0209 beim Verwaltungsgerichtshof anhängigen Verfahren nicht mehr anzuwenden.“ „Die Aufhebung tritt
  mit Ablauf des 31. Juli 2008 in Kraft.“ „Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft.“
  Begründung: „pauschale Vervielfachung von historischen Einheitswerten“ (§ 19 Abs 2) sei „als eine taugliche
  Grundlage für eine sachgerechte Erbschaftsbesteuerung nicht in Frage kommt“ (Rechtssatz); die Länge der Frist
  trage dem Umstand Rechnung, dass die Bewertung von Grundbesitz neu geregelt werden müsse.
* **VfGH G23/07 ua vom 15. 6. 2007** (ECLI:AT:VFGH:2007:G23.2007), Spruch: „§1 Abs1 Z2 des Bundesgesetzes vom
  30. Juni 1955 […] wird als verfassungswidrig aufgehoben. […] Die Aufhebung tritt mit Ablauf des 31. Juli 2008 in
  Kraft. Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft.“ (Die Auslassung steht für den
  Titel des Gesetzes und für die Verpflichtung zur Kundmachung.) Der Spruch nennt anders als G54/06 keine
  VwGH-Verfahren; Anlassfall war B1983/06 (Bescheid aufgehoben, Rechtssatz).
* **VfGH G119/08 vom 2. 12. 2008** (Rechtssatz, ECLI:AT:VFGH:2008:G119.2008): Im Fall einer Fristsetzung ist das
  aufgehobene Gesetz „auf alle bis zum Ablauf dieser Frist verwirklichten Tatbestände (mit Ausnahme des
  Anlassfalles) anzuwenden“.
* **VwGH 2008/16/0121 vom 26. 5. 2011** (Rechtssätze X04 bis X06): § 8 Abs 1 und 2 seien „die nach Steuerklassen
  und Höhe der Erwerbe progressiven Tarifstufen und ein entsprechender Härteausgleich“; Abs 4 lit a stelle „nicht
  auf Steuerklassen, sondern auf ein davon unabhängiges familienrechtliches Naheverhältnis ab“; Abs 4 sei als
  Ersatz für die nach § 3 Abs 1 Z 2 GrEStG entgehende Grunderwerbsteuer zu sehen. Im Erkenntnis steht der Wortlaut
  von § 8 Abs 3 lit a „2,5 vH“ und lit b „5 vH“; die Klammer im Rechtssatz X04 („5 % bei gemeinnützigen
  Körperschaften und 2,5 % bei Privatstiftungen“) vertauscht die beiden Sätze gegenüber diesem Wortlaut. Das
  Modell folgt dem Gesetzestext (siehe `hinweise` der Übergabe).
* **VwGH 2010/16/0155 vom 21. 10. 2010** (Rechtssatz X02): „der im Abs. 4 umschriebene Erhöhungsbetrag“ sei
  nach § 8 Abs 5 „Mindeststeuer, die unter allen Umständen einzuheben ist, auch wenn der Nachlass infolge
  Überschuldung zu keiner Erbschaftssteuer führen könnte, wenn zum Nachlass Liegenschaften nicht gehörten“
  (`ueberschuldet_trotzdem_zuschlag`).
* **VwGH 2009/16/0261 vom 29. 9. 2011** (Rechtssatz X01, Stammrechtssatz VwGH 88/16/0163): „Der Steuergesetzgeber hat
  das Entstehen der Steuerschuld an die Geltendmachung des Pflichtteilsanspruches und nicht an den Zeitpunkt des
  Entstehens, der Fälligkeit, der wirklichen Zuteilung oder der Auszahlung angeknüpft.“ Das trägt
  `Anknuepfung.pflichtteilGeltendGemacht`.
* Zum Tarif des § 8 Abs 1 und zu § 28 gibt es keinen Rechtssatz des VwGH (Abfragen „ErbStG §8“, „ErbStG §28“;
  zu § 8 betreffen die Treffer Abs 3 und 4).

## Befunde

* **Härteausgleich (`haerteausgleich`, `haerteausgleich_greift`):** Wer knapp über einer Stufengrenze liegt, zahlt
  nicht den höheren Satz vom ganzen Erwerb: Nach § 8 Abs 2 bleibt ihm nach Steuer mindestens so viel wie dem, der
  genau an der Grenze liegt. Beispiel Steuerklasse I, 7 301 Euro: 147 Euro statt 182,53 Euro nach dem Satz der
  zweiten Stufe (`haerteausgleich_beispiel`).
* **Mit dem Erwerb steigt auch der Nettoerwerb (`netto_an_grenzen_steigt`):** An den 15 Stufengrenzen steigt der
  Betrag, der nach Steuer übrig bleibt, in jeder Steuerklasse von Grenze zu Grenze. Die Tarifrechnung ist damit
  keine Treppe, bei der ein Euro mehr Erwerb zu weniger Nettoerwerb führt (nur an den Grenzen geprüft, nicht für
  jeden Betrag dazwischen).
* **Steuerklasse entscheidet (`nichte_zahlt_mehr_als_kind`):** Bei gleichem Erwerb zahlt die Nichte (Klasse IV)
  nie weniger als das Kind (Klasse I) (geprüft für die Beträge der Beispiele, nicht für alle).
* **Mindeststeuer auf Grundstücke (`ueberschuldet_trotzdem_zuschlag`):** Gehört eine Liegenschaft zum Nachlass,
  fallen 2 oder 3,5 vH des Grundstückswerts auch dann an, wenn der Nachlass überschuldet ist (VwGH 2010/16/0155).
* **Anlassfall (`anlassfall_keine_steuer`):** Der Spruch von G54/06 nimmt die genannten VwGH-Verfahren vom alten
  Recht aus, obwohl die Steuerschuld vor dem 1. 8. 2008 entstand; § 34 Abs 1 Z 13 ErbStG (`NOR40105860`) sagt
  zu Z 1 und Z 2 nichts. Für Erwerbe mit Steuerschuld bis 31. 7. 2008 rechnet `beurteile` die Steuer, es sei
  denn, der Fall ist ein Anlassfall (Parameter `anlassfall`): dann `Ergebnis.anlassfall`, kein Betrag. Wer
  Anlassfall ist, sagt der Spruch des VfGH, nicht das Modell. Keine Spannung zwischen Wortlaut und
  Rechtsprechung, sondern die Folge von Art 140 Abs 7 B-VG (G119/08).
* **Stichtag (`pflichtteil_nach_stichtag_keine_steuer`):** Die Steuerschuld entsteht beim Pflichtteil mit der
  Geltendmachung (§ 12 Abs 1 Z 1 lit b). Wird ein Pflichtteil für einen Todesfall von 2007 erst nach dem 31. Juli
  2008 geltend gemacht, entsteht die Steuerschuld nach dem Stichtag; das Modell (`ErbStG/Rest`) behandelt sie
  dann als aufgehoben, obwohl der Erblasser vor 2008 starb. Das folgt aus dem Wortlaut des § 12 und der
  Fristsetzung, nicht aus einer Entscheidung zu dieser Konstellation (keine gefunden).
* **Stiftung (`stiftung_halber_satz`):** Zuwendungen des Stifters an eine Privatstiftung kosteten 5 vH, war der
  Stifter selbst eine Privatstiftung die Hälfte (§ 8 Abs 3 lit b). Ab 1. 8. 2008 gilt das StiftEG (`StiftEG/Fassungen`).

**Annahmen:** Zeiten und Beträge sind Eingaben. Der Grundstückswert nach § 19 Abs 2 (dreifacher Einheitswert
oder nachgewiesener niedrigerer gemeiner Wert) ist Eingabe. Rundung: Der Erwerb wird nach § 28 auf volle Euro
abgerundet, die Steuer nach § 204 BAO kaufmännisch auf Cent gerundet (unter 0,5 Cent ab-, ab 0,5 Cent
aufgerundet). Der Zuschlag nach § 8 Abs 4 wird nicht auf Euro abgerundet (§ 28 nennt ihn nicht).

## Nicht modelliert

Schenkungen unter Lebenden außer dem Stichtag (§ 14 Abs 3, § 15 Abs 1 Z 1 lit c und Z 19), die übrigen
Befreiungen des § 15 außer Hausrat und Kapitalvermögen (Z 17 nur als Betrag), Vorerwerbe und Zusammenrechnung
innerhalb von zehn Jahren (§ 11), land- und forstwirtschaftliches Vermögen (§ 8 Abs 6: Ermäßigung um 110 Euro
anteilig), beschränkte Steuerpflicht (§ 6), Abkömmlinge Adoptierter (§ 7 Abs 1 Klasse II), Familienstiftung
nach § 7 Abs 2 (nur der Parameter für den Tarif nach lit c), Nacherhebung bei unentgeltlicher Veräußerung
(§ 8 Abs 3 lit b), Nutzungsrechte (§ 30), die Bewertung selbst (§ 19, Eingabe), Steuererklärung und Fälligkeit.
Das Modell schätzt nicht, ob der Fall ein Anlassfall ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ErbStG.Altrecht

open Grundlagen

/-- Die fünf Steuerklassen nach § 7 Abs 1 ErbStG. -/
inductive Steuerklasse where
  | eins | zwei | drei | vier | fuenf
  deriving DecidableEq, Repr

/-- Persönliches Verhältnis des Erwerbers zum Erblasser (§ 7 Abs 1 ErbStG); die Zuordnung steht in
    `klasse`. -/
inductive Verhaeltnis where
  /-- Ehegatte (Klasse I Z 1). -/
  | ehegatte
  /-- Kind (Klasse I Z 2). -/
  | kind
  /-- Stiefkind (Klasse I Z 2 lit b). -/
  | stiefkind
  /-- An Kindes Statt angenommene Person (Klasse I Z 2 lit a). -/
  | wahlkind
  /-- Enkelkind (Klasse II). -/
  | enkel
  /-- Weitere Abkömmlinge der Kinder, etwa Urenkel (Klasse II). -/
  | weitererAbkoemmling
  /-- Elternteil (Klasse III Z 1). -/
  | elternteil
  /-- Großeltern und weitere Voreltern (Klasse III Z 1). -/
  | grosseltern
  /-- Stiefeltern (Klasse III Z 2). -/
  | stiefeltern
  /-- Voll- und halbbürtige Geschwister (Klasse III Z 3). -/
  | geschwister
  /-- Schwiegerkind (Klasse IV Z 1). -/
  | schwiegerkind
  /-- Schwiegereltern (Klasse IV Z 2). -/
  | schwiegereltern
  /-- Abkömmlinge ersten Grades von Geschwistern: Nichte, Neffe (Klasse IV Z 3). -/
  | nichteNeffe
  /-- Alle übrigen Erwerber (Klasse V). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 7 Abs 1: die Steuerklasse nach dem Verhältnis zum Erblasser. -/
def klasse : Verhaeltnis → Steuerklasse
  | .ehegatte | .kind | .stiefkind | .wahlkind => .eins
  | .enkel | .weitererAbkoemmling => .zwei
  | .elternteil | .grosseltern | .stiefeltern | .geschwister => .drei
  | .schwiegerkind | .schwiegereltern | .nichteNeffe => .vier
  | .sonstige => .fuenf

/-- § 14 Abs 1: Freibetrag in Euro je Steuerklasse (2 200, 440 oder 110). -/
def freibetragEuro : Steuerklasse → Nat
  | .eins | .zwei => 2200
  | .drei | .vier => 440
  | .fuenf => 110

/-- § 8 Abs 1: die 15 Stufengrenzen in Euro (die sechzehnte Stufe heißt „und darüber“). -/
def grenzenEuro : List Nat :=
  [7300, 14600, 29200, 43800, 58400, 73000, 109500, 146000, 219000, 365000, 730000, 1095000,
   1460000, 2920000, 4380000]

/-- § 8 Abs 1: die 16 Sätze je Steuerklasse in Promille (Tabelle des Gesetzes mal 10, damit 2,5 vH
    ganzzahlig 25 Promille sind). Der Index 0 gilt bis 7 300 Euro, der Index 15 über 4 380 000 Euro. -/
def saetzePromille : Steuerklasse → List Nat
  | .eins => [20, 25, 30, 35, 40, 50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150]
  | .zwei => [40, 50, 60, 70, 80, 100, 120, 140, 160, 180, 200, 210, 220, 230, 240, 250]
  | .drei => [60, 75, 90, 105, 120, 150, 180, 210, 240, 270, 300, 320, 340, 360, 380, 400]
  | .vier => [80, 100, 120, 140, 160, 200, 240, 280, 320, 360, 400, 420, 440, 460, 480, 500]
  | .fuenf => [140, 160, 180, 200, 220, 260, 300, 340, 380, 420, 460, 480, 510, 540, 570, 600]

/-- Satz der Stufe `i` in Promille (0, wenn es die Stufe nicht gibt). -/
def satz (k : Steuerklasse) (i : Nat) : Nat := (saetzePromille k).getD i 0

/-- § 8 Abs 1: Stufe eines Erwerbs von `e` Euro: die Zahl der Stufengrenzen unter `e` („bis einschließlich“
    heißt: genau an der Grenze gilt noch die niedrigere Stufe). -/
def stufe (e : Nat) : Nat := (grenzenEuro.filter (fun g => g < e)).length

/-- § 8 Abs 2: Was an der `i`-ten Stufengrenze nach Steuer übrig bleibt, in Tausendsteln Euro (die Steuer
    an der Grenze ist selbst nach Abs 2 begrenzt, daher die Rekursion). -/
def nettoAnGrenze (k : Steuerklasse) : Nat → Nat
  | 0 => (grenzenEuro.getD 0 0) * 1000 - (grenzenEuro.getD 0 0) * satz k 0
  | i + 1 =>
      (grenzenEuro.getD (i + 1) 0) * 1000 -
        min ((grenzenEuro.getD (i + 1) 0) * satz k (i + 1))
            ((grenzenEuro.getD (i + 1) 0) * 1000 - nettoAnGrenze k i)

/-- § 8 Abs 1 und 2: Steuer für einen Erwerb von `e` Euro (nach § 28 abgerundet und nach § 14 gekürzt), in
    Tausendsteln Euro: der Satz der Stufe mal Erwerb, höchstens aber so viel, dass nach Steuer mindestens der
    Nettobetrag an der Grenze der nächstniedrigeren Stufe übrig bleibt. -/
def steuerMilli (k : Steuerklasse) (e : Nat) : Nat :=
  match stufe e with
  | 0 => e * satz k 0
  | j + 1 => min (e * satz k (j + 1)) (e * 1000 - nettoAnGrenze k j)

/-- § 204 Abs 1 BAO: Tausendstel Euro auf Cent runden (ab 0,5 Cent auf). -/
def milliZuCent (m : Nat) : Nat := (m + 5) / 10

/-- § 8 Abs 1 und 2 mit § 14 Abs 1 und § 28: Steuer in Cent für einen Erwerb in Cent: erst auf volle Euro
    abgerundet, dann der Freibetrag abgezogen, dann der Tarif. -/
def tarifCent (k : Steuerklasse) (erwerbCent : Nat) : Nat :=
  milliZuCent (steuerMilli k (erwerbCent / 100 - freibetragEuro k))

/-- § 8 Abs 4: wahr, wenn der Zuwendende dem Erwerber so nahesteht, dass lit a (2 vH) gilt:
    Ehegatte, Elternteil, Kind, Enkelkind, Stiefkind, Wahlkind oder Schwiegerkind. Das hängt nicht von der
    Steuerklasse ab (VwGH 2008/16/0121, X06). -/
def nahe : Verhaeltnis → Bool
  | .ehegatte | .kind | .stiefkind | .wahlkind | .enkel | .elternteil | .schwiegerkind => true
  | _ => false

/-- § 8 Abs 4: Erhöhung in Tausendsteln Cent, ungerundet: 2 vH (lit a) oder 3,5 vH (lit b) des
    Grundstückswerts. -/
def zuschlagTausendstelCent (v : Verhaeltnis) (grundstueckswertCent : Nat) : Nat :=
  if nahe v then grundstueckswertCent * 20 else grundstueckswertCent * 35

/-- § 8 Abs 4: Erhöhung in Cent: 2 vH (lit a) oder 3,5 vH (lit b) des Grundstückswerts, kaufmännisch gerundet
    (§ 204 BAO). -/
def zuschlagCent (v : Verhaeltnis) (grundstueckswertCent : Nat) : Nat :=
  (zuschlagTausendstelCent v grundstueckswertCent + 500) / 1000

/-- Der Anfall bei einem Erwerb von Todes wegen (Beträge in Cent). -/
structure Anfall where
  /-- § 7: Verhältnis des Erwerbers zum Erblasser. -/
  verhaeltnis : Verhaeltnis
  /-- § 19 Abs 2: Wert der Grundstücke (dreifacher Einheitswert oder nachgewiesener niedrigerer gemeiner
      Wert; Eingabe). -/
  grundstueckswertCent : Nat := 0
  /-- Übriges steuerpflichtiges Vermögen (Geld, Bankguthaben, Fahrzeuge, …). -/
  sonstigesCent : Nat := 0
  /-- Hausrat einschließlich Wäsche und Kleidung (§ 15 Abs 1 Z 1 lit a). -/
  hausratCent : Nat := 0
  /-- Kapitalvermögen, das nach § 15 Abs 1 Z 17 steuerfrei ist (Eingabe, ob die Voraussetzungen vorliegen). -/
  steuerfreiesKapitalCent : Nat := 0
  /-- § 20 Abs 4: abzugsfähige Schulden, Lasten und Kosten (Bestattung, Verlassenschaftsverfahren). -/
  abzuegeCent : Nat := 0
  deriving DecidableEq, Repr

/-- § 15 Abs 1 Z 1 lit a: der steuerfreie Teil des Hausrats: in Klasse I und II alles, in Klasse III und IV bis
    1 460 Euro, in Klasse V nichts. -/
def hausratFrei (k : Steuerklasse) (hausratCent : Nat) : Nat :=
  match k with
  | .eins | .zwei => hausratCent
  | .drei | .vier => min hausratCent 146000
  | .fuenf => 0

/-- § 20 Abs 1 mit § 15 und § 19: der steuerpflichtige Erwerb in Cent (gesamter Anfall ohne die befreiten
    Teile, abzüglich der Abzüge; nie negativ). -/
def erwerbCent (a : Anfall) : Nat :=
  (a.grundstueckswertCent + a.sonstigesCent + a.hausratCent + a.steuerfreiesKapitalCent)
    - (hausratFrei (klasse a.verhaeltnis) a.hausratCent + a.steuerfreiesKapitalCent) - a.abzuegeCent

/-- § 8 Abs 1, 2, 4 und 5 mit § 14 und § 28: die Erbschaftssteuer in Cent (Tarif plus Erhöhung für
    Grundstücke; die Mindeststeuer des Abs 5 ist darin enthalten, siehe `mindeststeuer`). Tarif und
    Erhöhung werden zuerst ungerundet addiert und der festgesetzte Betrag einmal gerundet (§ 204 BAO);
    getrennt gerundet wäre die Steuer bis zu 1 Cent zu hoch (`steuer_einmal_gerundet`). -/
def steuerCent (a : Anfall) : Nat :=
  (steuerMilli (klasse a.verhaeltnis) (erwerbCent a / 100 - freibetragEuro (klasse a.verhaeltnis)) * 100
    + zuschlagTausendstelCent a.verhaeltnis a.grundstueckswertCent + 500) / 1000

/-- § 8 Abs 3 lit a: Satz in Promille bei Zuwendungen an gemeinnützige Körperschaften: 2,5 vH. -/
def gemeinnuetzigPromille : Nat := 25

/-- § 8 Abs 3 lit b: Satz in Promille bei Zuwendungen an eine Privatstiftung durch den Stifter selbst: 5 vH;
    ist der Stifter eine Privatstiftung, 2,5 vH. -/
def stiftungPromille (stifterIstPrivatstiftung : Bool) : Nat :=
  if stifterIstPrivatstiftung then 25 else 50

/-- § 8 Abs 3 lit b mit § 14 Abs 1 Z 3 und § 28: Steuer in Cent für eine Zuwendung an eine Privatstiftung
    durch den Stifter (Steuerklasse V: Freibetrag 110 Euro), ohne Wahl nach lit c. -/
def stiftungSteuerCent (zuwendungCent : Nat) (stifterIstPrivatstiftung : Bool) : Nat :=
  milliZuCent ((zuwendungCent / 100 - freibetragEuro .fuenf) * stiftungPromille stifterIstPrivatstiftung)

/-- § 12 Abs 1: Anknüpfung der Steuerschuld (mit dem Datum, an dem sie entsteht). -/
inductive Anknuepfung where
  /-- Z 1 erster Halbsatz: der Tod des Erblassers. -/
  | tod (d : Datum)
  /-- Z 1 lit a: Eintritt der Bedingung oder des Ereignisses. -/
  | bedingungOderBefristung (d : Datum)
  /-- Z 1 lit b: Geltendmachung des Pflichtteilsanspruchs. -/
  | pflichtteilGeltendGemacht (d : Datum)
  /-- Z 1 lit h: Eintritt der Nacherbfolge. -/
  | nacherbfolge (d : Datum)
  deriving DecidableEq, Repr

/-- Der Tag, an dem die Steuerschuld entsteht (§ 12 Abs 1 Z 1). -/
def stichtag : Anknuepfung → Datum
  | .tod d | .bedingungOderBefristung d | .pflichtteilGeltendGemacht d | .nacherbfolge d => d

/-- Ergebnis für einen Erwerb von Todes wegen. -/
inductive Ergebnis where
  /-- Altes Recht, Steuer in Cent. -/
  | steuer (cent : Nat)
  /-- Steuerschuld nach dem 31. Juli 2008: Ergebnis nach `ErbStG/Rest` (aufgehoben). -/
  | nachNeuemRecht (e : Rest.Ergebnis)
  /-- Anlassfall der Aufhebung (VfGH G54/06, Spruch): das aufgehobene Gesetz ist nicht mehr anzuwenden;
      das Modell nennt keinen Betrag. -/
  | anlassfall
  deriving DecidableEq, Repr

/-- Erwerb von Todes wegen mit Stichtag nach § 12 Abs 1 Z 1: bis 31. Juli 2008 die Steuer nach altem Recht
    (außer im Anlassfall), danach das Ergebnis nach `Rest.beurteile`. -/
def beurteile (a : Anfall) (an : Anknuepfung) (anlassfall : Bool := false) : Ergebnis :=
  match Rest.beurteile .erwerbVonTodesWegen (stichtag an) with
  | .altrecht => if anlassfall then .anlassfall else .steuer (steuerCent a)
  | e => .nachNeuemRecht e

/-! ## Sätze -/

/-- Befund (§ 8 Abs 2): Liegt der Erwerb über der Grenze `j` (Stufe `j + 1`), bleibt nach Steuer mindestens
    der Nettobetrag an der Grenze `j` übrig: Die Steuer ist höchstens Erwerb minus dieser Betrag. -/
theorem haerteausgleich (k : Steuerklasse) (e j : Nat) (h : stufe e = j + 1) :
    steuerMilli k e ≤ e * 1000 - nettoAnGrenze k j := by
  unfold steuerMilli
  rw [h]
  exact Nat.min_le_right _ _

/-- Befund (§ 8 Abs 1): Der Härteausgleich macht die Steuer nie höher als der Satz der Stufe mal Erwerb. -/
theorem steuer_hoechstens_regelsatz (k : Steuerklasse) (e : Nat) :
    steuerMilli k e ≤ e * satz k (stufe e) := by
  unfold steuerMilli
  cases h : stufe e with
  | zero => simp
  | succ j => exact Nat.min_le_left _ _

/-- Befund (§ 8 Abs 2): An den 15 Stufengrenzen steigt der Betrag, der nach Steuer übrig bleibt, in jeder
    Steuerklasse von Grenze zu Grenze. -/
theorem netto_an_grenzen_steigt :
    ∀ k : Steuerklasse, ∀ i, i < 14 → nettoAnGrenze k i ≤ nettoAnGrenze k (i + 1) := by
  intro k
  cases k <;> decide

/-- Zahlenbeispiel zum Härteausgleich (Steuerklasse I, Erwerb 7 301 Euro nach Freibetrag): Der Satz der
    zweiten Stufe (2,5 vH) ergäbe 182 525 Tausendstel Euro; nach Abs 2 sind es nur 147 000, weil an der
    Grenze 7 300 Euro nach 2 vH Steuer (146 Euro) 7 154 Euro übrig bleiben und 7 301 minus 7 154 genau
    147 sind. Direkt an der Grenze: 146 Euro. -/
theorem haerteausgleich_beispiel :
    steuerMilli .eins 7301 = 147000 ∧ 7301 * satz .eins 1 = 182525 ∧ steuerMilli .eins 7300 = 146000 ∧
    nettoAnGrenze .eins 0 = 7154000 := by
  decide

/-- Der Härteausgleich greift wirklich: Es gibt einen Erwerb, bei dem er die Steuer senkt. -/
theorem haerteausgleich_greift : steuerMilli .eins 7301 < 7301 * satz .eins (stufe 7301) := by
  decide

/-- Befund (§ 8 Abs 4 und 5, VwGH 2010/16/0155): Auch wenn der Nachlass überschuldet ist (steuerpflichtiger
    Erwerb null), fällt der Zuschlag auf Grundstücke an: Mindestens 2 vH (Nahestehende) oder 3,5 vH des
    Grundstückswerts. Beispiel: Grundstückswert 30 000 Euro, Kind: 600 Euro; Nichte: 1 050 Euro. -/
theorem ueberschuldet_trotzdem_zuschlag :
    steuerCent { verhaeltnis := .kind, grundstueckswertCent := 3000000, abzuegeCent := 10000000 }
      = 60000 ∧
    steuerCent { verhaeltnis := .nichteNeffe, grundstueckswertCent := 3000000, abzuegeCent := 10000000 }
      = 105000 ∧
    erwerbCent { verhaeltnis := .kind, grundstueckswertCent := 3000000, abzuegeCent := 10000000 } = 0 := by
  decide

/-- Befund (§ 8 Abs 5): Die Steuer ist nie kleiner als der Zuschlag (die Mindeststeuer). -/
theorem mindeststeuer (a : Anfall) : zuschlagCent a.verhaeltnis a.grundstueckswertCent ≤ steuerCent a := by
  unfold steuerCent zuschlagCent
  omega

/-- Befund (§ 204 BAO): Einmal gerundet. Klasse III, 10 001 Euro über dem Freibetrag ergeben 750 075
    Tausendstel Euro Tarif (7,5 vH), also 75 007,5 Cent; dazu 1 Euro Grundstückswert mit 3,5 vH Erhöhung =
    3,5 Cent. Zusammen 75 011 Cent; getrennt gerundet (75 008 + 4) wären es 75 012. -/
theorem steuer_einmal_gerundet :
    steuerCent { verhaeltnis := .geschwister, grundstueckswertCent := 100,
                 sonstigesCent := (10001 + freibetragEuro .drei) * 100 - 100 } = 75011 ∧
    tarifCent .drei ((10001 + freibetragEuro .drei) * 100) + zuschlagCent .geschwister 100 = 75012 := by
  decide

/-- Befund (§ 8 Abs 4 lit a): Der Zuschlag hängt nicht an der Steuerklasse, sondern am Naheverhältnis:
    Das Schwiegerkind (Klasse IV) und das Kind (Klasse I) zahlen 2 vH, die Schwiegereltern (auch Klasse IV)
    und die Großeltern (Klasse III) 3,5 vH. -/
theorem zuschlag_nach_naheverhaeltnis :
    nahe .schwiegerkind = true ∧ klasse .schwiegerkind = .vier ∧ nahe .kind = true ∧
    nahe .schwiegereltern = false ∧ klasse .schwiegereltern = .vier ∧
    nahe .grosseltern = false ∧ klasse .grosseltern = .drei := by
  decide

/-- Befund (§ 7, § 8 Abs 1): Bei gleichem Erwerb (hier 100 000 Euro) zahlt die Nichte nicht weniger als das
    Kind, der Fremde nicht weniger als die Nichte. -/
theorem nichte_zahlt_mehr_als_kind :
    tarifCent .eins 10000000 ≤ tarifCent .vier 10000000 ∧
    tarifCent .vier 10000000 ≤ tarifCent .fuenf 10000000 ∧
    tarifCent .eins 10000000 = 586800 ∧ tarifCent .vier 10000000 = 2389440 := by
  decide

/-- Befund (§ 12 Abs 1 Z 1 lit b): Wird ein Pflichtteil für einen Todesfall im Jahr 2007 erst am 1. September
    2008 geltend gemacht, entsteht die Steuerschuld nach dem 31. Juli 2008: kein Betrag, `aufgehoben`. Bei
    Geltendmachung am 31. Juli 2008 gilt noch das alte Recht. Der Todestag allein entscheidet nicht. -/
theorem pflichtteil_nach_stichtag_keine_steuer :
    beurteile { verhaeltnis := .kind, sonstigesCent := 5000000 }
        (.pflichtteilGeltendGemacht ⟨2008, 9, 1⟩) = .nachNeuemRecht .aufgehoben ∧
    beurteile { verhaeltnis := .kind, sonstigesCent := 5000000 }
        (.pflichtteilGeltendGemacht ⟨2008, 7, 31⟩) = .steuer (steuerCent { verhaeltnis := .kind, sonstigesCent := 5000000 }) ∧
    beurteile { verhaeltnis := .kind, sonstigesCent := 5000000 } (.tod ⟨2007, 5, 10⟩)
      = .steuer (steuerCent { verhaeltnis := .kind, sonstigesCent := 5000000 }) := by
  decide

/-- Befund (VfGH G54/06, Spruch): Im Anlassfall ist das aufgehobene Gesetz nicht mehr anzuwenden,
    auch wenn die Steuerschuld vor dem 1. August 2008 entstand: kein Betrag, nicht `steuer`. -/
theorem anlassfall_keine_steuer (a : Anfall) (d : Datum) (h : Datum.lt Rest.letzterTag d = false) :
    beurteile a (.tod d) true = .anlassfall := by
  unfold beurteile Rest.beurteile stichtag
  rw [h]
  rfl

/-- Befund (§ 1, `ErbStG/Rest`): Nach dem Stichtag gibt es keinen Betrag mehr, gleichgültig wie hoch der
    Anfall ist. -/
theorem nach_stichtag_nie_steuer (a : Anfall) (an : Anknuepfung)
    (h : Datum.lt Rest.letzterTag (stichtag an) = true) (b : Bool) :
    beurteile a an b = .nachNeuemRecht .aufgehoben := by
  unfold beurteile Rest.beurteile
  rw [h]
  rfl

/-- Befund (§ 8 Abs 3 lit b): Ist der Stifter selbst eine Privatstiftung, ist der Satz halb so hoch (2,5 statt
    5 vH). -/
theorem stiftung_halber_satz : 2 * stiftungPromille true = stiftungPromille false := by decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Der Onkel stirbt am 10. Mai 2007. Die Nichte erbt eine Wohnung (dreifacher Einheitswert 24 000 Euro),
    Bargeld und Bankguthaben von 60 000 Euro, Hausrat von 3 000 Euro und Wertpapiere von 150 000 Euro
    (steuerfrei nach § 15 Abs 1 Z 17); abzugsfähig sind 6 000 Euro. -/
def nichteErbt : Anfall :=
  { verhaeltnis := .nichteNeffe, grundstueckswertCent := 2400000, sonstigesCent := 6000000,
    hausratCent := 300000, steuerfreiesKapitalCent := 15000000, abzuegeCent := 600000 }

/-- Nicht-Leerheit: Der steuerpflichtige Erwerb ist 79 540 Euro (Hausrat 1 460 Euro frei in Klasse IV),
    nach Freibetrag (440 Euro) 79 100 Euro, Stufe 7 (24 vH): 18 984 Euro; dazu 3,5 vH von 24 000 Euro
    Grundstückswert: 840 Euro; zusammen 19 824 Euro. Tod 2007: Steuer; Tod am 1. August 2008: aufgehoben;
    Anlassfall: kein Betrag; Zweckzuwendung gibt es hier nicht. Das Kind desselben Anfalls zahlte nach
    Klasse I weniger. -/
theorem nichte_beispiel :
    erwerbCent nichteErbt = 7954000 ∧
    tarifCent .vier 7954000 = 1898400 ∧ zuschlagCent .nichteNeffe 2400000 = 84000 ∧
    steuerCent nichteErbt = 1982400 ∧
    beurteile nichteErbt (.tod ⟨2007, 5, 10⟩) = .steuer 1982400 ∧
    beurteile nichteErbt (.tod ⟨2008, 8, 1⟩) = .nachNeuemRecht .aufgehoben ∧
    beurteile nichteErbt (.tod ⟨2007, 5, 10⟩) true = .anlassfall ∧
    steuerCent { nichteErbt with verhaeltnis := .kind } < steuerCent nichteErbt := by
  decide

/-- Nicht-Leerheit der Zusätze: Hausrat in Klasse I frei in voller Höhe, in Klasse III bis 1 460 Euro, in
    Klasse V nichts. Die Stiftung zahlte beim Stifter 5 vH (1 000 000 Euro Zuwendung: 49 994,50 Euro nach dem
    Freibetrag von 110 Euro), ist der Stifter selbst eine Privatstiftung 2,5 vH. -/
theorem zusaetze_beispiele :
    hausratFrei .eins 500000 = 500000 ∧ hausratFrei .drei 500000 = 146000 ∧ hausratFrei .fuenf 500000 = 0 ∧
    stiftungSteuerCent 100000000 false = 4999450 ∧ stiftungSteuerCent 100000000 true = 2499725 := by
  decide

end AustrianLawLean.ErbStG.Altrecht
