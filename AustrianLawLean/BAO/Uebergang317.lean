import AustrianLawLean.BAO.Fristen

/-!
# Übergangsrecht der BAO: Schlussbestimmungen und Artikel der Novellen (§§ 317 bis 324 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 317 (`NOR12044092`),
§ 318 (`NOR12044093`), § 319 (`NOR12044094`), § 320 (`NOR12044095`), § 321 (`NOR12044096`), § 322 (`NOR12044097`), § 324
(`NOR40032057`). Übergangsartikel: Art. 1 (`NOR40196813`) und Art. 1 (`NOR40230873`) aus BGBl. I Nr. 136/2017 und
25/2021; Art. 2 (`NOR12160475`), Art. 2 (`NOR12160476`), Art. 2 (`NOR12160472`), Art. 2 (`NOR12160479`), Art. 2
(`NOR12160480`), Art. 2 (`NOR12160481`), Art. 2 (`NOR12160473`), Art. 2 (`NOR12160474`), Art. 2 (`NOR12160607`) aus
BGBl. Nr. 787/1974, 667/1976, 320/1977, 620/1981, 587/1983, 557/1985, 312/1987, 412/1988, 660/1989; Art. 3
(`NOR12160477`) (667/1976), Art. 5 (`NOR12160478`) (151/1980), Art. 8 (`NOR12160711`) (681/1994), Art. 12 (`NOR12160646`)
(695/1991), Art. 24 (`NOR12160689`) (818/1993), Art. 79 (`NOR40112946`) (BGBl. I Nr. 135/2009).

Zitate:
* **§ 317 BAO:** Durch Bescheid zuerkannte Begünstigungen, Berechtigungen oder Befreiungen „bleiben aufrecht, sofern sie
  nicht mangels Vorliegens der nach diesem Bundesgesetz erforderlichen Voraussetzungen durch Bescheid widerrufen werden.“
* **§ 318 BAO:** „Die Fristen dieses Bundesgesetzes gelten auch für jene Fälle, in denen die Fristen des bisherigen Rechtes
  im Zeitpunkt des Wirksamkeitsbeginnes dieses Bundesgesetzes noch nicht abgelaufen waren.“
* **Art 5 Abs 2 BAO** (Fassung BGBl. Nr. 151/1980, § 217 Abs 2 alt): Wird ein Ansuchen um Zahlungserleichterungen
  „spätestens eine Woche vor dem Fälligkeitstag, bei Eingangs- oder Ausgangsabgaben innerhalb einer vorgesehenen
  Zahlungsfrist, eingebracht und wird diesem Ansuchen stattgegeben, so tritt die Verpflichtung zur Entrichtung des
  Säumniszuschlages erst dann ein, wenn infolge eines Terminverlustes (§ 230 Abs. 5) ein Rückstandsausweis (§ 229)
  ausgestellt wird.“
* **Art 12 Z 1:** Die 1992 durchzuführende Personenstands- und Betriebsaufnahme „verschiebt sich um ein Jahr.“
* **Art 24 Z 16:** „Die §§ 117 und 118, ausgenommen § 118 Abs. 2 letzter Satz, sind ab 1. Jänner 1993 nicht mehr
  anzuwenden.“
* **Art 79 Abs 2:** „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in
  denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“ „Nach Aufhebung eines Urteils infolge
  Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist
  jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: §§ 317 bis 324 und die Artikel sind historisches Übergangsrecht.

## Befunde

* **Die verschobene Aufnahme findet nie statt (`personenstandsaufnahme_findet_nie_statt`):** Art 12 Z 1 (1991) schiebt
  die Aufnahme 1992 auf 1993; Art 24 Z 16 (1993) wendet §§ 117 und 118 ab 1. Jänner 1993 nicht mehr an.

**Annahmen:** ‚Wirksamkeitsbeginn‘ der BAO ist der 1. Jänner 1962 (§ 323 Abs 1). Der Tag des EU-Beitritts ist Eingabe;
Art 8 nennt ihn nicht. Auch die Inkrafttretens- und Kundmachungstage der Artikel 5 (1980) und 2 (1988) sind Eingaben.

## Nicht modelliert

Die §§ 319 bis 322 und 324 sowie die reinen Verweise, Vollzugs- und Einleitungssätze (siehe die Marken). Wo der Text
das Inkrafttreten einer Ziffer des Art I nicht nennt, ist der Tag Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 317 bis 324 BAO samt Übergangsartikeln | `personenstandsaufnahme_findet_nie_statt`, `begruendung_und_fristen_beispiele`, `bao317_uebergang_grenztage`, `bao317_artikel5_grenzen`

-- @nicht-modelliert p319: Fortbestand der Berufungskommissionen von 1961, ohne Voraussetzungen und historisch
-- @nicht-modelliert p320: Aufhebungsliste der Vorschriften von 1931 bis 1954
-- @nicht-modelliert p321/abs1: Verweisungen auf Aufgehobenes treten sinngemäß an die Stelle (ohne Voraussetzung)
-- @nicht-modelliert p321/abs2: Befugnisse der Wirtschaftstreuhänder bleiben unverändert
-- @nicht-modelliert p322/t1: Anmerkung zur Änderung des Finanzstrafgesetzes von 1958
-- @nicht-modelliert p324/t1: Vollziehungsklausel (ab 2027 neu gefasst, BGBl. I Nr. 129/2026, Art 13 Z 24: mit § 158 Abs 4h beim
-- Bundesminister für Justiz und Abs 4i beim für Wirtschaft zuständigen Bundesminister)
-- @nicht-modelliert art1@NOR40196813: Hinweis auf die Umsetzung von EU-Richtlinien
-- @nicht-modelliert art1@NOR40230873: Hinweis auf die Umsetzung von EU-Richtlinien
-- @nicht-modelliert art2@NOR12160476/t1: Fiktion, dass Verordnungen als auf neuer Grundlage erlassen gelten
-- @nicht-modelliert art2@NOR12160473/z2: Art I Z 4 gilt auch für früher hergestellte Ausfertigungen; die Regel hat keine Voraussetzung und keine Zeitgrenze, es gibt nichts zu rechnen
-- @nicht-modelliert art5/z13: bloße Ersetzung eines Zitats bis Ende 1981
-- @nicht-modelliert art5/z22: Gerichtsgebühr bei Vormerkungen, Gerichtsgebührenrecht
-- @nicht-modelliert art5/abs2/z22/s1: Schluss der Gerichtsgebührenregel
-- @nicht-modelliert art8/t1/satz1: Einleitungssatz der Änderungsanordnungen
-- @nicht-modelliert art12/z1/satz2: Anmerkung zur Vollziehungsklausel
-- @nicht-modelliert art24/t1/satz1: Einleitungssatz der Änderungsanordnungen
-- @nicht-modelliert art79/abs1: Sammelbestimmung für das Inkrafttreten vieler Gesetze am 1. Jänner 2010 (`erfasst`)

namespace AustrianLawLean.BAO.Uebergang317

open AustrianLawLean.Grundlagen (Datum)

/-- § 317 BAO: Bleibt eine vor dem Wirksamkeitsbeginn durch Bescheid zuerkannte Begünstigung aufrecht? `none`, wenn sie
    nicht durch Bescheid zuerkannt war.
    @key p317/t1 -/
def bleibtAufrecht (durchBescheidZuerkannt widerrufenMangelsVoraussetzungen : Bool) : Option Bool :=
  if durchBescheidZuerkannt then some (!widerrufenMangelsVoraussetzungen) else none

/-- § 318 BAO: Gelten die neuen Fristen? Sie gelten, wenn die alte Frist am 1. Jänner 1962 noch nicht abgelaufen war.
    @key p318/t1 -/
def neueFristGilt (altesEnde : Datum) : Bool := Datum.le ⟨1962, 1, 1⟩ altesEnde

/-- Die Artikel-Regeln, deren Stichtag der Text nennt. Der Tag ist jeweils der, auf den die Regel abstellt. -/
inductive Regel where
  /-- 1974: Zahlungsaufschub betrifft den Tag. -/
  | zahlungsaufschub1974
  /-- 1977: Art I des BGBl. Nr. 667/1976. -/
  | art3_1976
  /-- 1977: BGBl. Nr. 320/1977. -/
  | art1977
  /-- 1981 Z 1: Ende des Abrechnungszeitraums eines Dauerschuldverhältnisses. -/
  | dauerschuld1981
  /-- 1981 Z 2: Erbringung der übrigen Lieferung oder Leistung. -/
  | leistung1981
  /-- 1983: Verwirklichung des Tatbestands. -/
  | tatbestand1983
  /-- 1985 Z 1: Inkrafttreten. -/
  | inkraft1985
  /-- 1985 Z 2: letzter Tag der alten Frist nach § 210. -/
  | frist210_1985
  /-- 1985 Z 3: Zahlungsaufschub betrifft den Tag. -/
  | aufschub1985
  /-- 1987 Z 1: Inkrafttreten. -/
  | inkraft1987
  /-- 1987 Z 3: Tag der Tilgung. -/
  | tilgung1987
  /-- 1987 Z 4: Entstehen der Verpflichtung zum Säumniszuschlag. -/
  | zuschlag1987
  /-- 1988 Z 1: Entstehen des Abgabenanspruchs. -/
  | anspruch1988
  /-- 1988 Z 2: Zahlungsaufschub betrifft den Tag. -/
  | aufschub1988
  /-- 1988 Z 3: Inkrafttreten. -/
  | inkraft1988
  /-- 1989 Z 1: Inkrafttreten. -/
  | inkraft1989
  /-- 1989 Z 2: Ende des Wirtschaftsjahres. -/
  | wirtschaftsjahr1989
  /-- 1993 Z 15 Satz 1: Inkrafttreten. -/
  | inkraft1993
  /-- 1993 Z 15 Satz 2: Beginn der Bauausführung. -/
  | bauausfuehrung1993
  /-- 1993 Z 17: Beginn des Wirtschaftsjahres. -/
  | wirtschaftsjahr1993
  /-- 1993 Z 18 bis 21: Zeitraum, den die Vorschrift betrifft. -/
  | zeitraum1993
  /-- 1993 Z 22: Fälligkeit. -/
  | faelligkeit1993
  /-- 1993 Z 23: Zeitraum, den die Berufung betrifft. -/
  | berufung1993
  /-- 1994 Z 30: Inkrafttreten. -/
  | inkraft1994
  /-- 2009 Art 79 Abs 1: Inkrafttreten. -/
  | inkraft2009
  deriving DecidableEq, Repr

/-- Ist der Tag von der Regel erfasst? ‚ab‘ zählt den Stichtag mit, ‚nach‘ nicht.
    @key art2@NOR12160475/t1
    @key art3/t1
    @key art2@NOR12160472/t1
    @key art2@NOR12160479/t1/satz1
    @key art2@NOR12160479/z1
    @key art2@NOR12160479/z2
    @key art2@NOR12160480/t1
    @key art2@NOR12160481/z1
    @key art2@NOR12160481/z2
    @key art2@NOR12160481/z3
    @key art2@NOR12160473/z1
    @key art2@NOR12160473/z3
    @key art2@NOR12160473/z4
    @key art2@NOR12160474/z1
    @key art2@NOR12160474/z2
    @key art2@NOR12160474/z3
    @key art2@NOR12160607/z1
    @key art2@NOR12160607/z2
    @key art8/z30
    @key art24/z15/satz1
    @key art24/z15/satz2
    @key art24/z17
    @key art24/z18
    @key art24/z19
    @key art24/z20
    @key art24/z21
    @key art24/z22
    @key art24/z23 -/
def erfasst (r : Regel) (tag : Datum) : Bool :=
  match r with
  | .zahlungsaufschub1974 => Datum.lt ⟨1974, 12, 31⟩ tag
  | .art3_1976 => Datum.le ⟨1977, 1, 1⟩ tag
  | .art1977 => Datum.le ⟨1977, 12, 1⟩ tag
  | .dauerschuld1981 | .leistung1981 => Datum.lt ⟨1981, 12, 31⟩ tag
  | .tatbestand1983 => Datum.lt ⟨1983, 12, 31⟩ tag
  | .inkraft1985 | .frist210_1985 => Datum.le ⟨1986, 1, 1⟩ tag
  | .aufschub1985 => Datum.lt ⟨1985, 12, 31⟩ tag
  | .inkraft1987 | .tilgung1987 => Datum.le ⟨1987, 12, 1⟩ tag
  | .zuschlag1987 => Datum.lt ⟨1987, 6, 30⟩ tag
  | .anspruch1988 | .aufschub1988 => Datum.lt ⟨1988, 12, 31⟩ tag
  | .inkraft1988 => Datum.le ⟨1989, 1, 1⟩ tag
  | .inkraft1989 => Datum.le ⟨1990, 1, 1⟩ tag
  | .wirtschaftsjahr1989 => Datum.le ⟨1990, 1, 1⟩ tag
  | .inkraft1993 => Datum.le ⟨1994, 1, 1⟩ tag
  | .bauausfuehrung1993 | .wirtschaftsjahr1993 | .zeitraum1993 | .berufung1993 => Datum.lt ⟨1993, 12, 31⟩ tag
  | .faelligkeit1993 => Datum.lt ⟨1994, 2, 20⟩ tag
  | .inkraft1994 => Datum.le ⟨1995, 1, 1⟩ tag
  | .inkraft2009 => Datum.le ⟨2010, 1, 1⟩ tag

/-- Art 2 Z 4 (BGBl. Nr. 412/1988): § 240 Abs 6 neu für Anträge, die das Jahr 1989 oder spätere betreffen
    (nicht: im Jahr 1989 gestellte).
    @key art2@NOR12160474/z4 -/
def antrag240Abs6 (betrifftJahr : Nat) : Bool := decide (1989 ≤ betrifftJahr)

/-- Art 2 Z 3 (BGBl. Nr. 660/1989): Ist im Bescheid nach § 128 Abs 4 eine kürzere als die gesetzliche Frist
    angeführt, gilt die gesetzliche (Längen in Tagen).
    @key art2@NOR12160607/z3 -/
def fristAus128 (imBescheid gesetzlich : Nat) : Nat := max imBescheid gesetzlich

/-! ## Art 5 (BGBl. Nr. 151/1980) -/

/-- Art 5 Z 2: Ging ein Anbringen bis 31. Dezember 1980 bei der nur wegen der Novelle unzuständigen Behörde ein, läuft
    die Weiterleitung nicht auf Gefahr des Einschreiters, außer er war vorher über die Änderung informiert. `none`:
    nicht erfasst.
    @key art5/z2 -/
def weiterleitungAufGefahr (eingebracht : Datum) (nurWegenZustaendigkeitsaenderung vorherInformiert : Bool) :
    Option Bool :=
  if Datum.le eingebracht ⟨1980, 12, 31⟩ && nurWegenZustaendigkeitsaenderung then some vorherInformiert else none

/-- Art 5 Z 3, 5 und 14: erstmals auf Anträge bzw. Unterlagen, die das Jahr 1979 bzw. 1975 betreffen.
    @key art5/z3
    @key art5/z5
    @key art5/z14 -/
def abJahr (betrifftJahr : Nat) (unterlagenOderRueckzahlung : Bool) : Bool :=
  if unterlagenOderRueckzahlung then decide (1975 ≤ betrifftJahr) else decide (1979 ≤ betrifftJahr)

/-- Art 5 Z 9: Gelten die §§ 210 Abs 4 bis 6, 217, 218, 228 und die Nachfrist des § 210 Abs 2 neu?
    @key art5/z9 -/
def neueSaeumnisregeln (tag : Datum) : Bool := Datum.le ⟨1982, 1, 1⟩ tag

/-- Art 5 Z 10 und Abs 2 (alter § 217 Abs 2): Entsteht die Verpflichtung zum Säumniszuschlag erst bei Ausstellung eines
    Rückstandsausweises nach Terminverlust? Nur, wenn das Ansuchen rechtzeitig eingebracht (bei Eingangs- und
    Ausgangsabgaben innerhalb der Zahlungsfrist, sonst eine Woche vor Fälligkeit) und stattgegeben wurde. `beginn`: Tag,
    ab dem diese Fassung gilt (der Text nennt ihn nicht); sie endet am 31. Dezember 1981. `none`: vor `beginn` sagt die
    Regel nichts.
    @key art5/z10
    @key art5/abs2/satz1
    @key art5/abs2/satz2 -/
def zuschlagErstBeiRueckstandsausweis (beginn tag : Datum) (ansuchenRechtzeitig stattgegeben : Bool) : Option Bool :=
  if Datum.lt tag beginn then none
  else some (!neueSaeumnisregeln tag && ansuchenRechtzeitig && stattgegeben)

/-! ## Art 5 (BGBl. Nr. 151/1980): Regeln mit unbenanntem Inkrafttreten

Die folgenden Ziffern knüpfen an das Inkrafttreten einer Ziffer des Art I oder an die Kundmachung an; der Text nennt den
Tag nicht, er ist Eingabe (`inkraft`, `kundmachung`). -/

/-- Art 5 Z 1: Ist eine Personenvereinigung vor dem Inkrafttreten beendigt worden, tritt an die Stelle der Beendigung das
    Inkrafttreten.
    @key art5/z1 -/
def beendigungszeitpunkt (inkraft beendet : Datum) : Datum := if Datum.lt beendet inkraft then inkraft else beendet

/-- Art 5 Z 4 und Z 6: Ist die frühere Fassung (§ 112 Abs 2 bzw. §§ 143 Abs 4, 173 Abs 2, 176) weiter anzuwenden? Die
    Störung bzw. der Vernehmungstermin liegt vor dem Inkrafttreten.
    @key art5/z4
    @key art5/z6 -/
def altrechtVorfall (inkraft vorfall : Datum) : Bool := Datum.lt vorfall inkraft

/-- Art 5 Z 7: Ist die neue Verjährungsfrist des § 207 Abs 2 anzuwenden? Nicht, soweit sie für Zölle und sonstige
    Eingangs- und Ausgangsabgaben länger als ein Jahr ist und beim Inkrafttreten schon verjährt war.
    @key art5/z7 -/
def verjaehrung207Neu (eingangsOderAusgangsabgabe fristLaengerAlsEinJahr schonVerjaehrt : Bool) : Bool :=
  !(eingangsOderAusgangsabgabe && fristLaengerAlsEinJahr && schonVerjaehrt)

/-- Art 5 Z 8: § 209 Abs 3 neu nicht, wenn die Erbschafts- und Schenkungssteuer beim Inkrafttreten schon verjährt war.
    @key art5/z8 -/
def paragraf209Abs3Neu (erbschaftsSteuerSchonVerjaehrt : Bool) : Bool := !erbschaftsSteuerSchonVerjaehrt

/-- Art 5 Z 11 und Z 18: Ist die neue Fassung (§ 221; § 260 Abs 2 lit b und d) anzuwenden? Die Fälligkeit bzw. die
    Berufungsentscheidung liegt nach dem Inkrafttreten.
    @key art5/z11
    @key art5/z18 -/
def neuNachInkrafttreten (inkraft stichtag : Datum) : Bool := Datum.lt inkraft stichtag

/-- Art 5 Z 12: § 228 alter Fassung letztmalig für Mahnungen bis zum Tag der Kundmachung.
    @key art5/z12 -/
def mahnungAltrecht (kundmachung mahnung : Datum) : Bool := Datum.le mahnung kundmachung

/-- Art 5 Z 15, 17, 19 und 21 sowie Art 2 Z 5 (BGBl. Nr. 412/1988): frühere Fassung (§ 242, § 245 Abs 4, § 276,
    § 315 Abs 2) weiter, wenn der Antrag bzw. die Berufungsvorentscheidung vor dem Inkrafttreten liegt.
    @key art5/z15
    @key art5/z17
    @key art5/z19
    @key art5/z21
    @key art2@NOR12160474/z5 -/
def altrechtVorAntrag (inkraft antragOderErlassung : Datum) : Bool := Datum.lt antragOderErlassung inkraft

/-- Art 5 Z 16: § 245 Abs 1 neu, soweit die Rechtskraft eines Bescheides nicht entgegensteht.
    @key art5/z16 -/
def paragraf245Neu (rechtskraftStehtEntgegen : Bool) : Bool := !rechtskraftStehtEntgegen

/-- Art 5 Z 20: § 303 Abs 2 neu, wenn beim Inkrafttreten die bisherige Monatsfrist (`altesEnde`: ihr letzter Tag) noch
    nicht abgelaufen ist.
    @key art5/z20 -/
def paragraf303Neu (inkraft altesEnde : Datum) : Bool := Datum.le inkraft altesEnde

/-! ## Art 8 (BGBl. Nr. 681/1994) -/

/-- Art 8 Z 28 und Z 29: Die Ziffern 1 bis 7, 11 bis 14, 17 und 23 bis 27 gelten ab dem EU-Beitritt, § 207 Abs 2 in
    der Fassung der Z 15 (`festsetzungsverjaehrung`) für Abgabenansprüche, die danach entstanden sind.
    @key art8/z28
    @key art8/z29 -/
def abBeitritt (beitritt tag : Datum) (festsetzungsverjaehrung : Bool) : Bool :=
  if festsetzungsverjaehrung then Datum.lt beitritt tag else Datum.le beitritt tag

/-- Art 8 Z 31: Ist § 245 Abs 1 Satz 1 (neu) auf einen zollrechtlichen Bescheid anzuwenden?
    @key art8/z31 -/
def zollbescheidNeu (beitritt bekanntgabe : Datum) (gemeinschaftsZollrecht : Bool) : Bool :=
  gemeinschaftsZollrecht && Datum.lt beitritt bekanntgabe

/-! ## Art 12 und Art 24: die Personenstands- und Betriebsaufnahme -/

/-- Art 12 Z 1: Jahr der Aufnahme, die 1992 fällig war.
    @key art12/z1/satz1 -/
def aufnahmeJahr1992 : Nat := 1992 + 1

/-- Art 24 Z 16: Sind die §§ 117 und 118 noch anzuwenden (ohne § 118 Abs 2 letzter Satz)?
    @key art24/z16 -/
def aufnahmeRegelnAnzuwenden (jahr : Nat) : Bool := decide (jahr < 1993)

/-! ## Art 79 (BGBl. I Nr. 135/2009) -/

/-- Welches Strafrecht gilt. -/
inductive Strafrecht where
  /-- Die geänderten Bestimmungen sind nicht anzuwenden. -/
  | bisheriges
  /-- Vorgehen nach §§ 1 und 61 StGB. -/
  | nachStGB
  /-- Art 79 sagt nichts. -/
  | keineSonderregel
  deriving DecidableEq, Repr

/-- Art 79 Abs 2: Urteil erster Instanz vor dem 1. Jänner 2010; `aufgehoben`: Urteil infolge Rechtsmittels,
    Wiederaufnahme, Erneuerung oder Einspruchs aufgehoben.
    @key art79/abs2/satz1
    @key art79/abs2/satz2 -/
def strafrecht (urteilErsteInstanz : Option Datum) (aufgehoben : Bool) : Strafrecht :=
  match urteilErsteInstanz with
  | some u =>
    if !erfasst .inkraft2009 u then (if aufgehoben then .nachStGB else .bisheriges) else .keineSonderregel
  | none => .keineSonderregel

/-! ## Sätze -/

/-- Befund: Die auf 1993 verschobene Aufnahme fällt nicht mehr unter §§ 117 und 118. -/
theorem personenstandsaufnahme_findet_nie_statt :
    aufnahmeJahr1992 = 1993 ∧ aufnahmeRegelnAnzuwenden aufnahmeJahr1992 = false ∧
    aufnahmeRegelnAnzuwenden 1992 = true := by
  decide

/-- §§ 317 und 318 an den Grenzen. -/
theorem begruendung_und_fristen_beispiele :
    bleibtAufrecht true false = some true ∧ bleibtAufrecht true true = some false ∧ bleibtAufrecht false false = none ∧
    neueFristGilt ⟨1961, 12, 31⟩ = false ∧ neueFristGilt ⟨1962, 1, 1⟩ = true := by
  decide

/-- Die Stichtage der Artikel, je ein Tag davor und danach. -/
theorem bao317_uebergang_grenztage :
    erfasst .zahlungsaufschub1974 ⟨1974, 12, 31⟩ = false ∧ erfasst .zahlungsaufschub1974 ⟨1975, 1, 1⟩ = true ∧
    erfasst .art3_1976 ⟨1976, 12, 31⟩ = false ∧ erfasst .art3_1976 ⟨1977, 1, 1⟩ = true ∧
    erfasst .art1977 ⟨1977, 11, 30⟩ = false ∧ erfasst .art1977 ⟨1977, 12, 1⟩ = true ∧
    erfasst .dauerschuld1981 ⟨1981, 12, 31⟩ = false ∧ erfasst .leistung1981 ⟨1982, 1, 1⟩ = true ∧
    erfasst .tatbestand1983 ⟨1983, 12, 31⟩ = false ∧ erfasst .tatbestand1983 ⟨1984, 1, 1⟩ = true ∧
    erfasst .inkraft1985 ⟨1985, 12, 31⟩ = false ∧ erfasst .frist210_1985 ⟨1986, 1, 1⟩ = true ∧
    erfasst .aufschub1985 ⟨1985, 12, 31⟩ = false ∧ erfasst .inkraft1987 ⟨1987, 11, 30⟩ = false ∧
    erfasst .tilgung1987 ⟨1987, 12, 1⟩ = true ∧ erfasst .zuschlag1987 ⟨1987, 6, 30⟩ = false ∧
    erfasst .zuschlag1987 ⟨1987, 7, 1⟩ = true ∧ erfasst .anspruch1988 ⟨1988, 12, 31⟩ = false ∧
    erfasst .aufschub1988 ⟨1989, 1, 1⟩ = true ∧ erfasst .inkraft1988 ⟨1988, 12, 31⟩ = false ∧
    antrag240Abs6 1988 = false ∧ antrag240Abs6 1989 = true ∧ erfasst .inkraft1989 ⟨1989, 12, 31⟩ = false ∧
    erfasst .wirtschaftsjahr1989 ⟨1990, 6, 30⟩ = true ∧ erfasst .inkraft1993 ⟨1993, 12, 31⟩ = false ∧
    erfasst .bauausfuehrung1993 ⟨1993, 12, 31⟩ = false ∧ erfasst .bauausfuehrung1993 ⟨1994, 1, 1⟩ = true ∧
    erfasst .wirtschaftsjahr1993 ⟨1994, 1, 1⟩ = true ∧ erfasst .zeitraum1993 ⟨1994, 1, 1⟩ = true ∧
    erfasst .berufung1993 ⟨1993, 12, 31⟩ = false ∧ erfasst .faelligkeit1993 ⟨1994, 2, 20⟩ = false ∧
    erfasst .faelligkeit1993 ⟨1994, 2, 21⟩ = true ∧ erfasst .inkraft1994 ⟨1994, 12, 31⟩ = false ∧
    erfasst .inkraft1994 ⟨1995, 1, 1⟩ = true ∧ erfasst .inkraft2009 ⟨2009, 12, 31⟩ = false ∧
    erfasst .inkraft2009 ⟨2010, 1, 1⟩ = true := by
  decide

/-- Art 2 (1989) Z 3, Art 5, Art 8 und Art 79 an den Grenzen. -/
theorem bao317_sonderregeln_beispiele :
    fristAus128 10 20 = 20 ∧ fristAus128 30 20 = 30 ∧
    weiterleitungAufGefahr ⟨1980, 12, 31⟩ true false = some false ∧
    weiterleitungAufGefahr ⟨1980, 12, 31⟩ true true = some true ∧
    weiterleitungAufGefahr ⟨1981, 1, 1⟩ true false = none ∧ weiterleitungAufGefahr ⟨1980, 12, 31⟩ false false = none ∧
    abJahr 1979 false = true ∧ abJahr 1978 false = false ∧ abJahr 1975 true = true ∧ abJahr 1974 true = false ∧
    neueSaeumnisregeln ⟨1981, 12, 31⟩ = false ∧ neueSaeumnisregeln ⟨1982, 1, 1⟩ = true ∧
    zuschlagErstBeiRueckstandsausweis ⟨1980, 6, 1⟩ ⟨1981, 12, 31⟩ true true = some true ∧
    zuschlagErstBeiRueckstandsausweis ⟨1980, 6, 1⟩ ⟨1982, 1, 1⟩ true true = some false ∧
    zuschlagErstBeiRueckstandsausweis ⟨1980, 6, 1⟩ ⟨1981, 12, 31⟩ false true = some false ∧
    zuschlagErstBeiRueckstandsausweis ⟨1980, 6, 1⟩ ⟨1981, 12, 31⟩ true false = some false ∧
    zuschlagErstBeiRueckstandsausweis ⟨1980, 6, 1⟩ ⟨1980, 5, 31⟩ true true = none ∧
    zuschlagErstBeiRueckstandsausweis ⟨1980, 6, 1⟩ ⟨1980, 6, 1⟩ true true = some true ∧
    abBeitritt ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ false = true ∧ abBeitritt ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ true = false ∧
    zollbescheidNeu ⟨1995, 1, 1⟩ ⟨1995, 1, 2⟩ true = true ∧ zollbescheidNeu ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ true = false ∧
    zollbescheidNeu ⟨1995, 1, 1⟩ ⟨1995, 1, 2⟩ false = false ∧
    strafrecht (some ⟨2009, 12, 31⟩) false = .bisheriges ∧ strafrecht (some ⟨2009, 12, 31⟩) true = .nachStGB ∧
    strafrecht (some ⟨2010, 1, 1⟩) false = .keineSonderregel ∧ strafrecht none false = .keineSonderregel := by
  decide

/-- Jeder Stichtag von beiden Seiten: je Regel der letzte nicht erfasste und der erste erfasste Tag. -/
theorem jeder_stichtag_317 :
    ([(.zahlungsaufschub1974, ⟨1974, 12, 31⟩, ⟨1975, 1, 1⟩),
   (.art3_1976, ⟨1976, 12, 31⟩, ⟨1977, 1, 1⟩),
   (.art1977, ⟨1977, 11, 30⟩, ⟨1977, 12, 1⟩),
   (.dauerschuld1981, ⟨1981, 12, 31⟩, ⟨1982, 1, 1⟩),
   (.leistung1981, ⟨1981, 12, 31⟩, ⟨1982, 1, 1⟩),
   (.tatbestand1983, ⟨1983, 12, 31⟩, ⟨1984, 1, 1⟩),
   (.inkraft1985, ⟨1985, 12, 31⟩, ⟨1986, 1, 1⟩),
   (.frist210_1985, ⟨1985, 12, 31⟩, ⟨1986, 1, 1⟩),
   (.aufschub1985, ⟨1985, 12, 31⟩, ⟨1986, 1, 1⟩),
   (.inkraft1987, ⟨1987, 11, 30⟩, ⟨1987, 12, 1⟩),
   (.tilgung1987, ⟨1987, 11, 30⟩, ⟨1987, 12, 1⟩),
   (.zuschlag1987, ⟨1987, 6, 30⟩, ⟨1987, 7, 1⟩),
   (.anspruch1988, ⟨1988, 12, 31⟩, ⟨1989, 1, 1⟩),
   (.aufschub1988, ⟨1988, 12, 31⟩, ⟨1989, 1, 1⟩),
   (.inkraft1988, ⟨1988, 12, 31⟩, ⟨1989, 1, 1⟩),
   (.inkraft1989, ⟨1989, 12, 31⟩, ⟨1990, 1, 1⟩),
   (.wirtschaftsjahr1989, ⟨1989, 12, 31⟩, ⟨1990, 1, 1⟩),
   (.inkraft1993, ⟨1993, 12, 31⟩, ⟨1994, 1, 1⟩),
   (.bauausfuehrung1993, ⟨1993, 12, 31⟩, ⟨1994, 1, 1⟩),
   (.wirtschaftsjahr1993, ⟨1993, 12, 31⟩, ⟨1994, 1, 1⟩),
   (.zeitraum1993, ⟨1993, 12, 31⟩, ⟨1994, 1, 1⟩),
   (.berufung1993, ⟨1993, 12, 31⟩, ⟨1994, 1, 1⟩),
   (.faelligkeit1993, ⟨1994, 2, 20⟩, ⟨1994, 2, 21⟩),
   (.inkraft1994, ⟨1994, 12, 31⟩, ⟨1995, 1, 1⟩),
   (.inkraft2009, ⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩)] : List (Regel × Datum × Datum)).all
      (fun (r, aus, ein) => !erfasst r aus && erfasst r ein) = true := by
  decide +kernel

/-- Art 5: die Ziffern mit unbenanntem Inkrafttreten, je am Tag des Inkrafttretens und daneben. -/
theorem bao317_artikel5_grenzen :
    let i : Datum := ⟨1980, 6, 1⟩
    beendigungszeitpunkt i ⟨1980, 5, 31⟩ = i ∧ beendigungszeitpunkt i ⟨1980, 6, 2⟩ = ⟨1980, 6, 2⟩ ∧
    altrechtVorfall i ⟨1980, 5, 31⟩ = true ∧ altrechtVorfall i i = false ∧
    verjaehrung207Neu true true true = false ∧ verjaehrung207Neu true false true = true ∧
    verjaehrung207Neu false true true = true ∧ verjaehrung207Neu true true false = true ∧
    paragraf209Abs3Neu true = false ∧ paragraf209Abs3Neu false = true ∧
    neuNachInkrafttreten i i = false ∧ neuNachInkrafttreten i ⟨1980, 6, 2⟩ = true ∧
    mahnungAltrecht i i = true ∧ mahnungAltrecht i ⟨1980, 6, 2⟩ = false ∧
    altrechtVorAntrag i ⟨1980, 5, 31⟩ = true ∧ altrechtVorAntrag i i = false ∧
    paragraf245Neu false = true ∧ paragraf245Neu true = false ∧
    paragraf303Neu i i = true ∧ paragraf303Neu i ⟨1980, 5, 31⟩ = false := by
  decide

/-- Art 8: vor und nach dem Beitrittstag, in beiden Fassungen der Frage. -/
theorem beitritt_grenztage :
    abBeitritt ⟨1995, 1, 1⟩ ⟨1994, 12, 31⟩ false = false ∧
    abBeitritt ⟨1995, 1, 1⟩ ⟨1994, 12, 31⟩ true = false ∧
    abBeitritt ⟨1995, 1, 1⟩ ⟨1995, 1, 2⟩ false = true ∧
    abBeitritt ⟨1995, 1, 1⟩ ⟨1995, 1, 2⟩ true = true := by
  decide

end AustrianLawLean.BAO.Uebergang317
