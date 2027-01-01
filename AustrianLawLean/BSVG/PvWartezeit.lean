import AustrianLawLean.GSVG.PvWartezeit

/-!
# BSVG: Versicherungsfall, Stichtag, Versicherungsmonate, Wartezeit und neutrale Zeiten (§§ 102 bis 104, 110 bis 112)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 102 (`NOR40006133`), § 103 (`NOR40125270`), § 104 (`NOR40006135`), § 110 (`NOR40060113`),
§ 110a (`NOR40060114`), § 111 (`NOR40228045`), § 112 (`NOR40006149`). BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht
(§ 424 betrifft nur § 24 Abs 6).

**Personenkreis:** §§ 102 bis 112 gelten für alle Versicherten. Für die Alterspension ab Jahrgang 1955 bestimmt das APG die
Wartezeit (`alterspensionWartezeit`); die Wartezeit nach § 111 ist dann nur noch bei Erwerbsunfähigkeit und Tod und für
den Weg des § 16 Abs 3 APG maßgeblich.

**Verhältnis zu GSVG §§ 112, 113 und 119 bis 121** (`GSVG.PvWartezeit`): §§ 103, 104, 110a und 111 stimmen im Wortlaut
überein und rechnen mit denselben Funktionen. Abweichungen des BSVG, am Text gelesen:
* § 110 Z 4 nennt nur den Fall Z 1 neben Z 3 (lit a). Für das Zusammentreffen von Z 2 (Schulzeit ohne Beitrag) und Z 3
  (Kindererziehung) regelt das BSVG, anders als § 119 Z 4 lit b GSVG, nichts.
* § 112 hat eigene neutrale Zeiten nach der Übergabe oder Aufgabe des Betriebes (Z 3) und keine Z für verpachtete
  Berechtigung oder Ruhen einer Saisontätigkeit (§ 121 Z 3 bis 5 GSVG).

Zitate:
* **§ 104 Abs 2 BSVG:** „der Tag der Antragstellung, wenn dieser auf einen Monatsersten fällt, sonst der dem Tag der
  Antragstellung folgende Monatserste.“
* **§ 111 Abs 3 Z 2 lit a BSVG:** „für die Alterspension 180 Monate;“
* **§ 111 Abs 7 BSVG:** „im Ausmaß von höchstens 24 Kalendermonaten je Kind zu berücksichtigen“.
* **§ 112 Z 3 BSVG:** „zwischen der Vollendung des 55. und des 65. Lebensjahres, bei Frauen zwischen der Vollendung des 50.
  und des 60. Lebensjahres“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, erste 10 Treffer je Paragraph): §§ 102, 110, 110a, 112 je 0 Treffer; § 103 1, § 104 6,
§ 111 7 Treffer, alle gelesen. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0084524** (`ECLI:AT:OGH0002:1989:RS0084524`): »Die Frage, ob eine Leistung der Pensionsversicherung gebührt, ist nach
  den Verhältnissen an dem durch den Versicherungsfall ausgelösten Stichtag zu prüfen.«
* **OGH RS0110083** (`ECLI:AT:OGH0002:1998:RS0110083`): »Beim Versicherungsfall handelt es sich um eine (primäre)
  Leistungsvoraussetzung der Pensionsversicherung«, beim Stichtag »hingegen um den Beurteilungszeitpunkt« für die
  sekundären Voraussetzungen (gekürzt).
* **OGH RS0107674** (`ECLI:AT:OGH0002:1997:RS0107674`): »der Versicherungsfall des Alters kann nach allen Systemen nur einmal
  eintreten.« Nicht gerechnet.
* **OGH RS0108507** (`ECLI:AT:OGH0002:1997:RS0108507`) und RS0085866 betreffen außer Kraft getretene Fassungen (§ 122c,
  nach Geschlecht verschiedene Altersgrenzen).
* **OGH RS0056550** (`ECLI:AT:OGH0002:1992:RS0056550`): »Verfassungsmäßige Bedenken dagegen, dass der Gesetzgeber
  Pensionsansprüche von der Erfüllung der Wartezeit abhängig macht, bestehen nicht.«

## Spannungen

### § 111 Abs 7 verweist auf eine aufgehobene Ziffer
**Art:** Novelle
**Wortlaut:** Der Schlussteil zählt Präsenz- und Zivildienst „für die Erfüllung der Wartezeit nach Abs. 6 Z 2“ als
Beitragsmonate. § 111 Abs 6 Z 2 ist nach der Anmerkung des RIS durch BGBl. I Nr. 71/2003 aufgehoben.
**Rechtsprechung:** Keine gelesen.
**Modell:** Die Regel wird nicht gerechnet; ob Abs 6 Z 1 gemeint sein könnte, ist offen.

**Annahmen:** (1) Monats- und Altersangaben sind Eingaben. (2) Das Zusammentreffen von Z 2 und Z 3 nach § 110 ist offen.
(3) „Vollendung“ eines Lebensjahres zählt ab dem Geburtstag.

## Nicht modelliert

@nicht-modelliert p102/t1: Aufgaben der Pensionsversicherung, eine Beschreibung ohne eigene Rechtsfolge
@nicht-modelliert p103/abs2: Maßnahmen der Rehabilitation und Gesundheitsvorsorge nach §§ 150a und 161, dort geregelt und hier nicht gelesen
@nicht-modelliert p111/abs7/s1: Präsenz- und Zivildienst als Beitragsmonate für eine Ziffer 2 des Abs 6, die es nicht gibt; ob Z 1 gemeint sein könnte, ist offen (siehe Spannungen)
@nicht-modelliert p111/abs3/z2/s1: Anmerkung des RIS zu aufgehobenen Teilen, kein Normtext
@nicht-modelliert p111/abs4/z2/satz2: Anmerkung des RIS zur aufgehobenen Z 3, kein Normtext
@nicht-modelliert p111/abs6/z1/s1: Anmerkung des RIS zur aufgehobenen Z 2, kein Normtext

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`, ein Prozess). Verbliebene Überlebende sind gleichwertig: Vertauschen der beiden Monate in
`gezaehlt` (die Rangfolge entscheidet) und Datums-, Zahl- und Wertungsänderungen an den Testdaten `bsp`, die das Ergebnis nicht
ändern. Die übrigen Funktionen ohne Mutanten reichen nur an die GSVG-Funktion weiter.
-/

-- Modultabelle: §§ 102 bis 104, 110 bis 112 BSVG, OGH RS0084524 | `bsvg_schule_und_kind_offen`, `neutral_nach_uebergabe`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvWartezeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG.PvWartezeit (Versicherungsfall Leistungsart Leistung120 Fall120 Monat119a Neutral121 Zeit119)
open AustrianLawLean.ASVG.VersicherungsfallPension223 (Anlass Fall)
open AustrianLawLean.ASVG.VersicherungsmonatPension231 (Zweck233 Monatsart233)
open AustrianLawLean.ASVG.NeutraleZeiten234 (Anspruch234)

/-! ## §§ 103 und 104 -/

/-- § 103 Abs 1: die Leistungen je Versicherungsfall (wortgleich im Ergebnis mit § 112 Abs 1 GSVG).
    @key p103/abs1/satz1
    @key p103/abs1/z1
    @key p103/abs1/z2/satz1
    @key p103/abs1/z2/lita
    @key p103/abs1/z2/litb
    @key p103/abs1/z3/satz1
    @key p103/abs1/z3/lita
    @key p103/abs1/z3/litb -/
def leistungen (v : Versicherungsfall) : List Leistungsart := GSVG.PvWartezeit.leistungen v

/-- § 104 Abs 1: Tag des Versicherungsfalls: Anfallsalter, Eintritt der Erwerbsunfähigkeit (sonst Antrag) oder Tod.
    @key p104/abs1/satz1
    @key p104/abs1/z1
    @key p104/abs1/z2
    @key p104/abs1/z3 -/
def versicherungsfall (f : Fall) : Option Datum := GSVG.PvWartezeit.versicherungsfall f

/-- § 104 Abs 2: der Stichtag (Monatserste ab Antrag oder Tod). Gerechnet ab 2011, davor `none`.
    @key p104/abs2/satz1
    @key p104/abs2/satz2 -/
def stichtag (a : Anlass) : Option Datum := GSVG.PvWartezeit.stichtag a

/-! ## §§ 110 und 110a: Versicherungsmonate -/

/-- § 110 Z 1 Satz 2: Rang sich deckender Zeiten (kleiner geht vor).
    @key p110/t1/satz1
    @key p110/z1/satz1
    @key p110/z1/satz2 -/
def rang (z : Zeit119) : Nat := GSVG.PvWartezeit.rang119 z

/-- § 110 Z 2, 3 und 4 lit a: Versicherungsmonate, die ein Kalendermonat ergibt. `z1`: sonstige Zeit; `z2`: Schul- oder
Studienzeit ohne Beitrag; `z3`: Kindererziehung. Treffen nur Z 2 und Z 3 zusammen, regelt das BSVG nichts (`none`).
    @key p110/z2
    @key p110/z4/satz1
    @key p110/z4/lita -/
def monateImKalendermonat (z1 z2 z3 : Bool) : Option Nat :=
  if z2 && z3 && !z1 then none else some (GSVG.PvWartezeit.monateImKalendermonat z1 z2 z3)

/-- § 110 Z 3: Monate der Kindererziehung vom ersten vollen Kalendermonat bis zum Monat des Wegfalls.
    @key p110/z3/satz1
    @key p110/z3/satz2 -/
def kindermonate (beginn wegfall : Datum) (ersterZaehlt : Wertung) : Option Nat :=
  GSVG.PvWartezeit.kindermonate beginn wegfall ersterZaehlt

/-- § 110a Abs 1 und 2: Welcher von zwei sich deckenden Monaten zählt (Bemessung oder Wartezeit).
    @key p110a/abs1
    @key p110a/abs2 -/
def gezaehlt (z : Zweck233) (a b : Monat119a) : Monatsart233 := GSVG.PvWartezeit.gezaehlt z a b

/-- § 110a Abs 3: Ein leistungsunwirksamer Ersatzmonat mit freiwilligen Beiträgen (nicht Höherversicherung) zählt für die
Höhe als leistungswirksam.
    @key p110a/abs3 -/
def wirksamDurchFreiwillige (vollerUnwirksamerErsatzmonat freiwilligeBeitraege nurHoeherversicherung : Bool) : Bool :=
  GSVG.PvWartezeit.wirksamDurchFreiwillige vollerUnwirksamerErsatzmonat freiwilligeBeitraege nurHoeherversicherung

/-! ## § 111: Wartezeit -/

/-- § 111 Abs 1: zu zählende Versicherungsmonate (Selbstversicherung nach § 16a ASVG nur bis zwölf).
    @key p111/abs1 -/
def zaehlendeMonate (alle davonSelbst16a : Nat) : Nat := GSVG.PvWartezeit.zaehlendeMonate alle davonSelbst16a

/-- § 111 Abs 3: Mindestzahl der Versicherungsmonate.
    @key p111/abs3/satz1
    @key p111/abs3/z1/satz1
    @key p111/abs3/z1/lita
    @key p111/abs3/z1/litb
    @key p111/abs3/z2/satz1
    @key p111/abs3/z2/lita -/
def mindestmonate (l : Leistung120) (lebensmonate : Nat) : Nat := GSVG.PvWartezeit.mindestmonate l lebensmonate

/-- § 111 Abs 4 und 5: Länge des Rahmenzeitraums vor dem Stichtag, um die neutralen Monate verlängert.
    @key p111/abs4/satz1
    @key p111/abs4/z1
    @key p111/abs4/z2/satz1
    @key p111/abs5 -/
def rahmenmonate (l : Leistung120) (lebensmonate neutraleImRahmen : Nat) : Nat :=
  GSVG.PvWartezeit.rahmenmonate l lebensmonate neutraleImRahmen

/-- § 111 Abs 7: Erziehungsmonate eines Kindes, die wie Beitragsmonate zählen (höchstens 24, mit Anspruch auf
Kinderbetreuungsgeld oder Ruhen, ohne doppelte Monate). Unter demselben Schlüssel steht im RIS auch die Anmerkung zum
aufgehobenen Abs 8.
    @key p111/abs7/satz1
    @key p111/abs7/z1
    @key p111/abs7/z2 -/
def kinderBeitragsmonate (ersatzmonate davonMitBeitragsmonatGedeckt : Nat) (kbgAnspruchOderRuhen6 : Bool) : Nat :=
  GSVG.PvWartezeit.kinderBeitragsmonate ersatzmonate davonMitBeitragsmonatGedeckt kbgAnspruchOderRuhen6

/-- § 111 Abs 1, 2, 3, 4 und 6: Ist die Wartezeit erfüllt oder entfallen? Alterspension ab Jahrgang 1955 `offen` (dafür
`alterspensionWartezeit`), Abfindung ohne Wartezeit `offen`, Stichtag vor 2022 `offen`. Wortgleich mit § 120 GSVG.
    @key p111/abs2/satz1
    @key p111/abs2/lita
    @key p111/abs2/litc
    @key p111/abs6/satz1
    @key p111/abs6/z1/satz1
    @key p111/abs6/z1/lita
    @key p111/abs6/z1/litb
    @key p111/abs6/z3 -/
def wartezeit (f : Fall120) : Wertung := GSVG.PvWartezeit.wartezeit f

/-- Wartezeit der Regelpension: vor 1955 Geborene nach § 111, ab 1955 Geborene nach § 4 APG, sonst mit einem Monat vor
2005 auch nach dem BSVG (§ 16 Abs 3 APG). -/
def alterspensionWartezeit (f : Fall120) (apg : APG.Pension.Zeiten) (monatVor2005 : Bool) : Wertung :=
  GSVG.PvWartezeit.alterspensionWartezeit f apg monatVor2005

/-! ## § 112: neutrale Zeiten -/

/-- § 112 Z 1 bis 7. -/
inductive Neutral112 where
  /-- Z 1: durch Kriegseinwirkung vor 1950 gehindert. -/
  | kriegseinwirkung
  /-- Z 2: durch eine Besatzungsmacht vor 1956 gehindert. -/
  | besatzung
  /-- Z 3: nach Übergabe oder Aufgabe des Betriebes (`nachUebergabe`), zwischen 55 und 65 (Frauen 50 und 60), ohne
  Pensionspflichtversicherung nach diesem oder einem anderen Bundesgesetz, der Unterhalt überwiegend aus den Leistungen der
  Übergabe. -/
  | uebergabe (nachUebergabe weiblich : Bool) (alter : Nat) (pensionsPflichtversichert : Bool)
    (unterhaltAusUebergabe : Wertung)
  /-- Z 4: bescheidmäßiger Anspruch auf Pension, Betriebs- oder Versehrtenrente oder Beschädigtenrente; bei Haft ruht er. -/
  | anspruch (a : Anspruch234) (ruhteWegenHaft : Bool)
  /-- Z 5: zwischen Erfüllung der Voraussetzungen der Alterspension und dem Antrag. -/
  | wartenBisAntrag
  /-- Z 7: Untersuchungs- oder Strafhaft mit Einstellung oder Freispruch. -/
  | haft (freispruchOderEinstellung : Wertung)

/-- Alter zwischen der Vollendung der beiden Lebensjahre des § 112 Z 3; `alter` in vollendeten Jahren. -/
def imUebergabealter (weiblich : Bool) (alter : Nat) : Bool :=
  if weiblich then decide (50 ≤ alter ∧ alter < 60) else decide (55 ≤ alter ∧ alter < 65)

/-- § 112 Z 1 bis 5 und 7: Ist die Zeit am Tag `zeit` neutral? Versicherungszeiten sind nie neutral.
    @key p112/t1/satz1
    @key p112/z1
    @key p112/z2
    @key p112/z3/satz1
    @key p112/z3/lita
    @key p112/z3/litb
    @key p112/z4/satz1
    @key p112/z4/lita
    @key p112/z4/litb
    @key p112/z4/litc
    @key p112/z4/s1
    @key p112/z5
    @key p112/z7 -/
def neutral (zeit : Datum) (art : Neutral112) (versicherungszeit : Bool) : Wertung :=
  if versicherungszeit then nein
  else match art with
    | .kriegseinwirkung => GSVG.PvWartezeit.neutral zeit .kriegseinwirkung false
    | .besatzung => GSVG.PvWartezeit.neutral zeit .besatzung false
    | .uebergabe nach w a pflicht unterhalt =>
      if !nach || !imUebergabealter w a || pflicht then nein else unterhalt
    | .anspruch a haft => GSVG.PvWartezeit.neutral zeit (.anspruch a haft) false
    | .wartenBisAntrag => GSVG.PvWartezeit.neutral zeit .wartenBisAntrag false
    | .haft x => GSVG.PvWartezeit.neutral zeit (.haft x) false

/-- § 112 Z 6: Zeitraum vom Versicherungsfall (bei Alter und Erwerbsunfähigkeit mit späterem Antrag: vom Antrag) bis zum
Stichtag.
    @key p112/z6 -/
def neutralerZeitraum (antragsleistung : Bool) (fall antrag stichtag : Datum) : Datum × Datum :=
  GSVG.PvWartezeit.neutralerZeitraum antragsleistung fall antrag stichtag

/-! ## Sätze -/

theorem leistungen_und_stichtag :
    leistungen .alter = [.alterspension] ∧
    leistungen .erwerbsunfaehigkeit = [.beruflicheRehabilitation, .erwerbsunfaehigkeitspension] ∧
    leistungen .tod = [.hinterbliebenenpension, .abfindung] ∧
    stichtag (.antragAlterOderMinderung ⟨2027, 4, 1⟩) = some ⟨2027, 4, 1⟩ ∧
    stichtag (.antragAlterOderMinderung ⟨2027, 4, 2⟩) = some ⟨2027, 5, 1⟩ ∧
    stichtag (.tod ⟨2027, 4, 17⟩) = some ⟨2027, 5, 1⟩ ∧
    versicherungsfall (.tod ⟨2026, 1, 5⟩) = some ⟨2026, 1, 5⟩ ∧
    versicherungsfall (.geminderteArbeitsfaehigkeit .nichtFeststellbar ⟨2026, 2, 3⟩) = some ⟨2026, 2, 3⟩ := by decide

/-- Nur Z 2 und Z 3 in einem Monat: offen, anders als nach § 119 Z 4 lit b GSVG. -/
theorem bsvg_schule_und_kind_offen :
    monateImKalendermonat false true true = none ∧ GSVG.PvWartezeit.monateImKalendermonat false true true = 2 ∧
    monateImKalendermonat true true true = some 2 ∧ monateImKalendermonat true false true = some 2 ∧
    monateImKalendermonat true true false = some 1 ∧ monateImKalendermonat false true false = some 1 ∧
    monateImKalendermonat false false true = some 1 ∧ monateImKalendermonat false false false = some 0 := by decide

theorem bsvg_monate_beispiele :
    rang .pflichtErwerb < rang .ersatz ∧ rang .ersatz < rang .freiwillig ∧
    kindermonate ⟨2001, 3, 2⟩ ⟨2002, 3, 5⟩ .offen = some 12 ∧
    gezaehlt .wartezeit .freiwillig .erziehungAlsBeitrag = .erziehungAlsBeitragsmonat ∧
    gezaehlt .bemessung .erziehungAlsBeitrag .freiwillig = .freiwillig ∧
    wirksamDurchFreiwillige true true false = true ∧ wirksamDurchFreiwillige true true true = false ∧
    zaehlendeMonate 100 13 = 99 ∧ zaehlendeMonate 100 12 = 100 := by decide

theorem wartezeit_mindestmonate :
    mindestmonate .erwerbsunfaehigkeit 599 = 60 ∧ mindestmonate .erwerbsunfaehigkeit 601 = 61 ∧
    mindestmonate .erwerbsunfaehigkeit 721 = 180 ∧ mindestmonate .alterspension 800 = 180 ∧
    rahmenmonate .erwerbsunfaehigkeit 600 0 = 120 ∧ rahmenmonate .erwerbsunfaehigkeit 601 5 = 127 ∧
    rahmenmonate .alterspension 600 2 = 362 ∧ kinderBeitragsmonate 30 0 true = 24 ∧
    kinderBeitragsmonate 30 4 true = 20 ∧ kinderBeitragsmonate 30 0 false = 0 := by decide

private def bsp (l : Leistung120) (geburt : Datum) (imRahmen beitrag nach1955 : Nat) : Fall120 :=
  { leistung := l, geburt, stichtag := ⟨2027, 4, 1⟩, versicherungsfall := ⟨2027, 3, 10⟩, folgeUnfallOderBK := nein,
    versichertBeimUnfall := nein, dienstbeschaedigung := nein, lebensmonate := 660, monateImRahmen := imRahmen,
    beitragsmonate := beitrag, versicherungsmonateNach1955 := nach1955, monateBisVersicherungsfallOhne16a := 0 }

/-- 180 Beitragsmonate erfüllen die Wartezeit ohne Rahmen; ab 1955 Geborene: Alterspension offen. -/
theorem bsvg_wartezeit_beispiele :
    wartezeit (bsp .erwerbsunfaehigkeit ⟨1972, 4, 1⟩ 20 180 180) = ja ∧
    wartezeit (bsp .erwerbsunfaehigkeit ⟨1972, 4, 1⟩ 20 100 100) = nein ∧
    wartezeit (bsp .alterspension ⟨1962, 4, 1⟩ 200 200 200) = offen ∧
    alterspensionWartezeit (bsp .alterspension ⟨1962, 4, 1⟩ 200 200 200)
      { versicherungsmonate := 200, erwerbsmonate := 100 } false = ja := by decide +kernel

theorem alterspension_apg_und_bsvg :
    alterspensionWartezeit (bsp .alterspension ⟨1962, 4, 1⟩ 200 200 200) { versicherungsmonate := 50, erwerbsmonate := 10 } false
      = nein ∧
    alterspensionWartezeit (bsp .alterspension ⟨1962, 4, 1⟩ 200 200 200) { versicherungsmonate := 50, erwerbsmonate := 10 } true
      = ja ∧ imUebergabealter true 59 = true := by decide +kernel

/-- Nach der Übergabe sind die Jahre zwischen 55 und 65 (Frauen 50 und 60) neutral, mit Pensionspflichtversicherung nicht. -/
theorem neutral_nach_uebergabe :
    neutral ⟨2000, 1, 1⟩ (.uebergabe true false 55 false ja) false = ja ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe true false 54 false ja) false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe true false 65 false ja) false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe true true 50 false ja) false = ja ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe true true 60 false ja) false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe true false 60 true ja) false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe false false 60 false ja) false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe true false 60 false offen) false = offen ∧
    neutral ⟨2000, 1, 1⟩ (.uebergabe true false 60 false ja) true = nein ∧
    imUebergabealter false 64 = true ∧ imUebergabealter true 49 = false := by decide

theorem neutral_uebrige :
    neutral ⟨1949, 12, 31⟩ .kriegseinwirkung false = ja ∧ neutral ⟨1950, 1, 1⟩ .kriegseinwirkung false = nein ∧
    neutral ⟨1955, 12, 31⟩ .besatzung false = ja ∧ neutral ⟨1956, 1, 1⟩ .besatzung false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.anspruch .pension false) false = ja ∧ neutral ⟨2000, 1, 1⟩ (.anspruch .pension true) false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.anspruch (.versehrtenrente 49) false) false = nein ∧
    neutral ⟨2000, 1, 1⟩ (.anspruch (.beschaedigtenrente 70) true) false = ja ∧
    neutral ⟨2000, 1, 1⟩ .wartenBisAntrag false = ja ∧ neutral ⟨2000, 1, 1⟩ (.haft ja) false = ja ∧
    neutral ⟨2000, 1, 1⟩ (.haft nein) false = nein ∧
    neutralerZeitraum true ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = (⟨2027, 2, 1⟩, ⟨2027, 3, 1⟩) ∧
    neutralerZeitraum false ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = (⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩) := by decide

end AustrianLawLean.BSVG.PvWartezeit
