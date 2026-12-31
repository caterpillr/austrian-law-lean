import AustrianLawLean.MarkSchG.Schutzdauer
import AustrianLawLean.MarkSchG.Anmeldung
import AustrianLawLean.MarkSchG.Kollektivmarken
import AustrianLawLean.MarkSchG.Umwandlung
import AustrianLawLean.MarkSchG.Verfall

/-!
# Marke: Übergangs- und Schlussbestimmungen (§§ 73 bis 83 MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 73 (`NOR12041125`), § 74 (`NOR12041126`), § 75 (`NOR12041127`), § 76 (`NOR12041128`), § 77 (`NOR12041129`), § 77a (`NOR40059573`), § 77b (`NOR40113530`), § 77c (`NOR40208707`), § 77e (`NOR40194876`), § 77f (`NOR40209601`), § 77g (`NOR40252867`), § 81 (`NOR40071372`), § 81a (`NOR40175752`), § 81b (`NOR40203788`), § 81c (`NOR40252866`), Art. 3 (`NOR12160217`), Art. 3 (`NOR12160218`).

Zitate:
* **§ 73 MSchG:** „Auf vor dem 1. Jänner 1996 gutgläubig angemeldete Marken ist die Bestimmung des § 4 Abs. 1 Z 9 weder in der Gesetzmäßigkeitsprüfung (§ 20) noch im Löschungsverfahren gemäß § 33 anzuwenden.“
* **§ 76 MSchG:** „Auf Anträge nach § 33a ist für die Beurteilung der bis zum 1. Jänner 1994 erfolgten Benutzung einer Marke § 33a in der vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 111/1999 geltenden Fassung weiter anzuwenden.“
* **§ 77b Abs 1 MSchG:** „Widerspruch kann nur gegen Marken erhoben werden, deren Veröffentlichung (§ 29a Abs. 1 oder Abs. 2) nicht vor dem 1. Juli 2010 erfolgt ist.“
* **§ 81 Abs 6 MSchG (Auszug):** „treten mit Beginn des siebenten auf die Kundmachung des genannten Bundesgesetzes folgenden Monats in Kraft.“

Quelle aller Zitate: RIS, CC BY 4.0.

## Inkrafttreten, nachgerechnet

Aus dem Wortlaut und den Inkrafttretensdaten im RIS folgen die Grenzen der Module: BGBl. I Nr. 111/1999 am 23. Juli 1999; BGBl. I Nr. 149/2004 (Kundmachung im Dezember 2004) am 1. Juli 2005; BGBl. I Nr. 124/2017 (Kundmachung im August 2017) mit dem ersten, siebten und dreizehnten folgenden Monat am 1. September 2017, 1. März 2018 und 1. September 2018; BGBl. I Nr. 51/2023 (Kundmachung im Mai 2023) am 1. Juni 2023. `marke_inkrafttreten_stimmt` gleicht sie mit den Daten in den Modulen aus den Paketen 1 bis 3 ab; keine Abweichung.

## § 77d

Die Ermäßigung der Erneuerungsgebühr (§ 77d) rechnet `MarkSchG.Schutzdauer.ermaessigungProzent`; hier steht nur der Grenztest jeder Stufe.

## Rechtsprechung

Abfragen `ris.py judikatur "MSchG §N"` mit `--gericht Justiz` (31. Dezember 2026) für §§ 73 bis 83: nur § 77 ein Rechtssatz, sonst keiner unter der Norm; die Übergangsbestimmungen in Art 2 und 3 wurden nicht abgefragt.

* RS0113083 (OGH 4 Ob 325/99v, 2000): »Auf vor Inkrafttreten der Markenrechts-Nov 1999 (23. 7. 1999) eingebrachte Klagen sind die Bestimmungen des III. Abschnitts in der bisherigen Fassung weiter anzuwenden. Bei allen übrigen Bestimmungen ist auch in bereits anhängigen Verfahren die nunmehr geltende Fassung maßgebend.« Zu § 77 Abs 1; der Tag stimmt mit dem RIS überein.

## Nicht modelliert

* @nicht-modelliert 10002180/p77/abs2/satz2: eine bereits eingetretene Verjährung bleibt unberührt; Verweis auf die Rechtslage vor 1999
* @nicht-modelliert 10002180/p77c/abs1: § 176b PatG ist anzuwenden, Verweisung ohne eigene Regel
* @nicht-modelliert 10002180/p78/t1: Gleichbehandlungsklausel
* @nicht-modelliert 10002180/p79/t1: Verweisungen auf andere Gesetze in der jeweils geltenden Fassung
* @nicht-modelliert 10002180/p79a/t1: Umbenennung der Begriffe Gemeinschaftsmarke und Harmonisierungsamt
* @nicht-modelliert 10002180/p80/t1/satz1: Vollziehungsklausel
* @nicht-modelliert 10002180/p80/z1: Vollziehungsklausel
* @nicht-modelliert 10002180/p80/z2: Vollziehungsklausel
* @nicht-modelliert 10002180/p80/z3: Vollziehungsklausel
* @nicht-modelliert 10002180/p80/z4: Vollziehungsklausel
* @nicht-modelliert 10002180/p81/abs1/satz1: Inkrafttreten der Novelle 1992 vor mehr als drei Jahrzehnten, ohne Bedeutung für heutige Fälle
* @nicht-modelliert 10002180/p81/abs1/satz2: wie Satz 1, derselbe Satz
* @nicht-modelliert 10002180/p81/abs2: Inkrafttreten mit dem EWR-Abkommen, ohne Bedeutung für heutige Fälle
* @nicht-modelliert 10002180/p81/abs3/satz1: rückwirkendes Inkrafttreten zum 1. Jänner 1996, ohne Bedeutung für heutige Fälle
* @nicht-modelliert 10002180/p81/abs3/satz2: wie Satz 1, derselbe Satz
* @nicht-modelliert 10002180/p81/abs4/satz1: Inkrafttreten mit dem Madrider Protokoll, ohne Bedeutung für heutige Fälle
* @nicht-modelliert 10002180/p81/abs4/satz2: wie Satz 1, derselbe Satz
* @nicht-modelliert 10002180/p81/abs5: festes Datum 1. Jänner 2002; die Bestimmungen rechnen die betroffenen Module
* @nicht-modelliert 10002180/p81/abs7: Inkrafttreten des § 39 Abs 2 am Tag nach der Kundmachung 2004, durch spätere Fassung überholt
* @nicht-modelliert 10002180/p81/abs8: festes Datum 1. Jänner 2006 für §§ 60 Abs 4 und 68h Abs 4
* @nicht-modelliert 10002180/p81a/abs1: festes Datum 1. Jänner 2006
* @nicht-modelliert 10002180/p81a/abs2: Inkrafttreten am Tag nach der Kundmachung von BGBl. I Nr. 96/2006
* @nicht-modelliert 10002180/p81a/abs3/satz1: Inkrafttreten am Tag nach der Kundmachung von BGBl. I Nr. 81/2007
* @nicht-modelliert 10002180/p81a/abs3/satz2: wie Satz 1, derselbe Satz
* @nicht-modelliert 10002180/p81a/abs4/satz1: festes Datum 1. Jänner 2010
* @nicht-modelliert 10002180/p81a/abs4/satz2: Außerkrafttreten zum selben Tag
* @nicht-modelliert 10002180/p81a/abs5: festes Datum 1. Juli 2010, in `beschwerdeAltesRecht` und `widerspruchNach77b` berücksichtigt
* @nicht-modelliert 10002180/p81a/abs6/satz1: festes Datum 1. Jänner 2014, in den Modulen als Grenze verwendet
* @nicht-modelliert 10002180/p81a/abs6/satz2: wie Satz 1, derselbe Satz
* @nicht-modelliert 10002180/p81a/abs7: festes Datum 1. Jänner 2016
* @nicht-modelliert 10002180/p81b/abs2: § 28 ab dem Tag nach der Kundmachung von BGBl. I Nr. 124/2017
* @nicht-modelliert 10002180/p81b/abs7: festes Datum 25. Mai 2018 (Datenschutz-Anpassung)
* @nicht-modelliert 10002180/p81c/abs1/satz1: festes Datum 14. Jänner 2019, in den Modulen als Grenze verwendet
* @nicht-modelliert 10002180/p81c/abs1/satz2: Außerkrafttreten der alten Bestimmungen zum selben Tag
* @nicht-modelliert 10002180/p81c/abs2: Inkrafttreten am Tag nach der Kundmachung (im RIS 20. Mai 2023), siehe `MarkSchG.Herkunftsverfahren`
* @nicht-modelliert 10002180/p82/t1: Verordnungen dürfen vorab erlassen werden
* @nicht-modelliert 10002180/p83/abs1/satz1: Umsetzung der Richtlinie 2004/48/EG, Vermerk
* @nicht-modelliert 10002180/p83/abs1/satz2: wie Satz 1, derselbe Satz
* @nicht-modelliert 10002180/p83/abs2: Umsetzung der Richtlinie (EU) 2015/2436, Vermerk
* @nicht-modelliert 10002180/p83/abs3: Umsetzung der Richtlinie (EU) 2015/2436, Vermerk
* @nicht-modelliert 10002180/art2/abs1: Inkrafttreten der Novelle BGBl. Nr. 350/1977, ohne Bedeutung für heutige Fälle
* @nicht-modelliert 10002180/art2/abs2: fünfjährige Schonfrist für 1977 registrierte Marken, lange abgelaufen
* @nicht-modelliert 10002180/art2/abs3: Umschreibungen vor 1977, ohne Bedeutung für heutige Fälle
* @nicht-modelliert 10002180/art3@NOR12160217/t1: Gebührenübergang 1977, durch das Patentamtsgebührengesetz überholt
* @nicht-modelliert 10002180/art3@NOR12160218/abs1: Gebührenübergang 1987, durch das Patentamtsgebührengesetz überholt
* @nicht-modelliert 10002180/art3@NOR12160218/abs2: Jahresgebühren für Patente, nicht Markenrecht und überholt
* @nicht-modelliert 10002180/art3@NOR12160218/abs3: gestundete Gebühren von 1987, überholt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73 bis 77g, 81, 81b, 81c MSchG 1970, OGH RS0113083 | `marke_inkrafttreten_stimmt`, `marke_uebergang_loeschung_beispiele`, `marke_ermaessigung_stufen`

namespace AustrianLawLean.MarkSchG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-- Inkrafttreten von BGBl. I Nr. 111/1999. -/
def novelle1999Ab : Datum := ⟨1999, 7, 23⟩

/-- Mit Beginn des `n`-ten auf die Kundmachung folgenden Monats: erster Tag des Monats, `n` Monate nach dem der Kundmachung.
    @key 10002180/p81/abs6/satz1
    @key 10002180/p81/abs6/satz2
    @key 10002180/p81/abs6/satz3
    @key 10002180/p81/abs6/satz4
    @key 10002180/p81b/abs1
    @key 10002180/p81b/abs3/satz1
    @key 10002180/p81b/abs3/satz2
    @key 10002180/p81b/abs3/satz3
    @key 10002180/p81b/abs4
    @key 10002180/p81b/abs5
    @key 10002180/p81c/abs3/satz1
    @key 10002180/p81c/abs3/satz2 -/
def monatsbeginnNach (kundmachung : Datum) (n : Nat) : Datum :=
  Datum.plusMonate ⟨kundmachung.jahr, kundmachung.monat, 1⟩ n

/-! ## Materielles Übergangsrecht (§§ 73 bis 76) -/

/-- § 73: Ist § 4 Abs 1 Z 9 auf diese Marke anzuwenden? Nicht bei vor dem 1. Jänner 1996 gutgläubig angemeldeten.
    @key 10002180/p73/t1 -/
def z9Anzuwenden (anmeldung : Datum) (gutglaeubig : Wertung) : Wertung :=
  if Datum.lt anmeldung ⟨1996, 1, 1⟩ then nicht gutglaeubig else .ja

/-- § 74 und § 77 Abs 2 Satz 1: Beginnt die Fünfjahresfrist (§ 32 Abs 2 oder § 58) für einen am 23. Juli 1999 bestehenden Anspruch
    mit diesem Tag? `vorher` ist der Tag, an dem die angegriffene Marke registriert oder das Kennzeichen erstmals benutzt wurde.
    `none`: diese Regel greift nicht.
    @key 10002180/p74/t1
    @key 10002180/p77/abs2/satz1 -/
def fuenfjahresfristBeginnAlt (vorher : Datum) (anspruchBestandAm1999 : Bool) : Option Datum :=
  if Datum.lt vorher novelle1999Ab && anspruchBestandAm1999 then some novelle1999Ab else none

/-- Auf welche Bestimmung ein Löschungsantrag nach § 33 gestützt ist. -/
inductive Stuetze where
  | paragraf1
  | paragraf3
  | paragraf4
  | paragraf7
  | paragraf60
  | paragraf66
  deriving DecidableEq, Repr

inductive Fassungswahl where
  /-- Die Fassung vor der Novelle 1999. -/
  | alt
  /-- Die geltende Fassung. -/
  | neu
  /-- Darauf kann der Antrag nicht gestützt werden. -/
  | nichtStuetzbar
  deriving DecidableEq, Repr

/-- § 75: Welche Fassung gilt für einen Antrag nach § 33? Vor dem 23. Juli 1999 eingereicht: die alte. Später gegen eine vorher
    registrierte Marke: nur die neuen §§ 4, 7 oder 66. Spätere Marken: die geltende Fassung. Spätere Novellen (§ 77f) sind nicht
    mitgerechnet, siehe `MarkSchG.Loeschung`.
    @key 10002180/p75/abs1
    @key 10002180/p75/abs2 -/
def loeschungsFassung1999 (antrag registriert : Datum) (s : Stuetze) : Fassungswahl :=
  if Datum.lt antrag novelle1999Ab then .alt
  else if Datum.lt registriert novelle1999Ab then
    match s with
    | .paragraf4 | .paragraf7 | .paragraf66 => .neu
    | _ => .nichtStuetzbar
  else .neu

/-- § 76: Ist eine Benutzung nach § 33a in der alten Fassung zu beurteilen? Die bis zum 1. Jänner 1994 erfolgte.
    @key 10002180/p76/t1 -/
def benutzungAltesRecht (benutzung : Datum) : Bool := Datum.le benutzung ⟨1994, 1, 1⟩

/-- § 77 Abs 1 mit § 77f Abs 4: In welcher Fassung ist der III. Abschnitt auf eine Klage anzuwenden? -/
inductive Abschnitt3 where
  | vor1999
  | vor2019
  | geltend
  deriving DecidableEq, Repr

/-- @key 10002180/p77/abs1/satz1
    @key 10002180/p77/abs1/satz2
    @key 10002180/p77f/abs4/satz1
    @key 10002180/p77f/abs4/satz2 -/
def abschnitt3Fassung (klage : Datum) : Abschnitt3 :=
  if Datum.lt klage novelle1999Ab then .vor1999 else if Datum.lt klage ⟨2019, 1, 14⟩ then .vor2019 else .geltend

/-- § 77f Abs 1 und 2: Löschungsanträge (§§ 30 bis 32, 33 mit §§ 1 oder 4, §§ 33a bis 34) und die §§ 34a und 39: Vor dem 14. Jänner 2019
    eingereicht gilt die alte Fassung; danach, auch gegen vorher registrierte Marken, nur die neue. Die alte Fassung selbst rechnet
    `MarkSchG.Loeschung` nicht (offen). § 77f Abs 3 rechnet `MarkSchG.Verfall.schonfristBeginn`.
    @key 10002180/p77f/abs1/satz1
    @key 10002180/p77f/abs1/satz2
    @key 10002180/p77f/abs2 -/
def loeschungsFassung2019 (antrag : Datum) : Fassungswahl :=
  if Datum.lt antrag ⟨2019, 1, 14⟩ then .alt else .neu

/-! ## § 77a: Novelle 2004 -/

/-- Inkrafttreten von BGBl. I Nr. 149/2004. -/
def novelle2004Ab : Datum := ⟨2005, 7, 1⟩

/-- Worauf § 77a ein altes Recht anwendet. -/
inductive Altfall2004 where
  /-- Abs 1: Beschluss ermächtigter Bediensteter. -/
  | beschluss (gefasst : Datum)
  /-- Abs 2 Satz 1: Anmeldung oder als Anmeldung zu behandelnder Antrag. -/
  | anmeldung (eingereicht : Datum)
  /-- Abs 2 Satz 2: Schutzdauergebühr oder Druckkostenbeitrag, nach der Aufforderung. -/
  | gebuehr (aufgefordert : Datum)
  /-- Abs 3 Satz 1: anderer Antrag zu den dort genannten Paragraphen. -/
  | antrag (eingereicht : Datum)
  /-- Abs 3 Satz 2: Wiedereinsetzungsantrag. -/
  | wiedereinsetzung (eingereicht : Datum)
  /-- Abs 4: Schutzdauer; `gezahlt`: Tag, an dem die Erneuerungsgebühr ordnungsgemäß gezahlt wurde. -/
  | schutzdauer (ende : Datum) (gezahlt : Option Datum)
  deriving DecidableEq, Repr

/-- § 77a: Ist noch das Recht vor der Novelle 2004 anzuwenden?
    @key 10002180/p77a/abs1
    @key 10002180/p77a/abs2/satz1
    @key 10002180/p77a/abs2/satz2
    @key 10002180/p77a/abs3/satz1
    @key 10002180/p77a/abs3/satz2
    @key 10002180/p77a/abs4/satz1
    @key 10002180/p77a/abs4/satz2 -/
def altesRecht2004 : Altfall2004 → Bool
  | .beschluss d | .anmeldung d | .gebuehr d | .antrag d | .wiedereinsetzung d => Datum.lt d novelle2004Ab
  | .schutzdauer ende gezahlt =>
    Datum.lt ende novelle2004Ab || (match gezahlt with | some z => Datum.lt z novelle2004Ab | none => false)

/-! ## §§ 77b, 77c, 77e, 77g -/

/-- § 77b Abs 1: Widerspruch nur gegen seit dem 1. Juli 2010 veröffentlichte Marken. `nichtAusDieser`: § 77b steht nicht entgegen.
    @key 10002180/p77b/abs1 -/
def widerspruchNach77b (veroeffentlicht : Datum) : Anspruchsfolge :=
  if Datum.lt veroeffentlicht ⟨2010, 7, 1⟩ then .ausgeschlossen else .nichtAusDieser

/-- § 77b Abs 2: Ist auf eine bis zum 1. Jänner 2010 bei der Beschwerdeabteilung anhängige Beschwerde § 36 alt anzuwenden?
    @key 10002180/p77b/abs2 -/
def beschwerdeAltesRecht (anhaengigSeit : Datum) : Bool := Datum.le anhaengigSeit ⟨2010, 1, 1⟩

/-- § 77c Abs 2: Bestimmt sich das Ende einer Einspruchsfrist nach § 68a Abs 1 nach der alten Fassung? Wenn sie am 1. Jänner 2014
    lief.
    @key 10002180/p77c/abs2 -/
def alteEinspruchsfrist68a (beginn ende : Datum) : Bool :=
  Datum.lt beginn ⟨2014, 1, 1⟩ && Datum.le ⟨2014, 1, 1⟩ ende

/-- § 77e Abs 1: Ist auf einen Antrag nach § 23 Abs 2 die alte Fassung anzuwenden? Vor dem 1. September 2017 eingereicht. § 77e Abs 2
    und 3 (§ 66) rechnet `MarkSchG.Kollektivmarken.kollektivLoeschung`.
    @key 10002180/p77e/abs1 -/
def antrag23AltesRecht (eingereicht : Datum) : Bool := Datum.lt eingereicht Kollektivmarken.fassung2017

/-- § 77g: Ist auf einen mit der Markenanmeldung gestellten Antrag auf Ähnlichkeitsrecherche § 21 alt anzuwenden? Vor dem 1. Juni
    2023 eingebracht; sonst gibt es § 21 nicht mehr (§ 81c Abs 3).
    @key 10002180/p77g/t1 -/
def recherche21AltesRecht (anmeldungMitAntrag : Datum) : Bool := Datum.lt anmeldungMitAntrag Anmeldung.fassung2023

/-! ## Sätze -/

/-- Die Daten in den Modulen aus den früheren Paketen folgen aus Wortlaut und Kundmachung. -/
theorem marke_inkrafttreten_stimmt :
    monatsbeginnNach ⟨2004, 12, 30⟩ 7 = novelle2004Ab ∧ monatsbeginnNach ⟨2017, 8, 1⟩ 1 = Kollektivmarken.fassung2017 ∧
    monatsbeginnNach ⟨2017, 8, 1⟩ 1 = Anmeldung.fassung2017 ∧ monatsbeginnNach ⟨2017, 8, 1⟩ 7 = ⟨2018, 3, 1⟩ ∧
    monatsbeginnNach ⟨2017, 8, 1⟩ 13 = Schutzdauer.neueSchutzdauerAb ∧ monatsbeginnNach ⟨2023, 5, 19⟩ 1 = Anmeldung.fassung2023 ∧
    monatsbeginnNach ⟨2017, 12, 31⟩ 1 = ⟨2018, 1, 1⟩ ∧ Verfall.neueLoeschungAb = ⟨2019, 1, 14⟩ := by decide +kernel

theorem marke_uebergang_loeschung_beispiele :
    loeschungsFassung1999 ⟨1999, 7, 22⟩ ⟨1990, 1, 1⟩ .paragraf1 = .alt ∧
    loeschungsFassung1999 ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf1 = .nichtStuetzbar ∧
    loeschungsFassung1999 ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf3 = .nichtStuetzbar ∧
    loeschungsFassung1999 ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf60 = .nichtStuetzbar ∧
    loeschungsFassung1999 ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf4 = .neu ∧
    loeschungsFassung1999 ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf7 = .neu ∧
    loeschungsFassung1999 ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf66 = .neu ∧
    loeschungsFassung1999 ⟨2005, 1, 1⟩ ⟨1999, 7, 23⟩ .paragraf1 = .neu ∧
    z9Anzuwenden ⟨1995, 12, 31⟩ .ja = .nein ∧ z9Anzuwenden ⟨1996, 1, 1⟩ .ja = .ja ∧ z9Anzuwenden ⟨1995, 12, 31⟩ .nein = .ja ∧
    z9Anzuwenden ⟨1995, 12, 31⟩ .offen = .offen ∧
    fuenfjahresfristBeginnAlt ⟨1999, 7, 22⟩ true = some ⟨1999, 7, 23⟩ ∧ fuenfjahresfristBeginnAlt ⟨1999, 7, 23⟩ true = none ∧
    fuenfjahresfristBeginnAlt ⟨1999, 7, 22⟩ false = none ∧
    benutzungAltesRecht ⟨1994, 1, 1⟩ = true ∧ benutzungAltesRecht ⟨1994, 1, 2⟩ = false ∧
    loeschungsFassung2019 ⟨2019, 1, 13⟩ = .alt ∧ loeschungsFassung2019 ⟨2019, 1, 14⟩ = .neu := by decide

theorem marke_uebergang_verfahren_beispiele :
    abschnitt3Fassung ⟨1999, 7, 22⟩ = .vor1999 ∧ abschnitt3Fassung ⟨1999, 7, 23⟩ = .vor2019 ∧
    abschnitt3Fassung ⟨2019, 1, 13⟩ = .vor2019 ∧ abschnitt3Fassung ⟨2019, 1, 14⟩ = .geltend ∧
    altesRecht2004 (.beschluss ⟨2005, 6, 30⟩) = true ∧ altesRecht2004 (.anmeldung ⟨2005, 7, 1⟩) = false ∧
    altesRecht2004 (.gebuehr ⟨2005, 6, 30⟩) = true ∧ altesRecht2004 (.antrag ⟨2005, 7, 1⟩) = false ∧
    altesRecht2004 (.wiedereinsetzung ⟨2005, 6, 30⟩) = true ∧
    altesRecht2004 (.schutzdauer ⟨2005, 6, 30⟩ none) = true ∧ altesRecht2004 (.schutzdauer ⟨2005, 7, 1⟩ none) = false ∧
    altesRecht2004 (.schutzdauer ⟨2006, 1, 1⟩ (some ⟨2005, 6, 30⟩)) = true ∧
    altesRecht2004 (.schutzdauer ⟨2006, 1, 1⟩ (some ⟨2005, 7, 1⟩)) = false ∧
    widerspruchNach77b ⟨2010, 6, 30⟩ = .ausgeschlossen ∧ widerspruchNach77b ⟨2010, 7, 1⟩ = .nichtAusDieser ∧
    beschwerdeAltesRecht ⟨2010, 1, 1⟩ = true ∧ beschwerdeAltesRecht ⟨2010, 1, 2⟩ = false ∧
    alteEinspruchsfrist68a ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ = true ∧ alteEinspruchsfrist68a ⟨2013, 12, 31⟩ ⟨2013, 12, 31⟩ = false ∧
    alteEinspruchsfrist68a ⟨2014, 1, 1⟩ ⟨2014, 4, 1⟩ = false ∧
    antrag23AltesRecht ⟨2017, 8, 31⟩ = true ∧ antrag23AltesRecht ⟨2017, 9, 1⟩ = false ∧
    recherche21AltesRecht ⟨2023, 5, 31⟩ = true ∧ recherche21AltesRecht ⟨2023, 6, 1⟩ = false := by decide

/-- § 77d Abs 2: jede Stufe genau am Jahrestag und einen Tag davor. -/
theorem marke_ermaessigung_stufen :
    (List.range 9).map (fun j => (Schutzdauer.ermaessigungProzent ⟨2027, 7, 31⟩ ⟨2028 + j, 7, 31⟩,
      Schutzdauer.ermaessigungProzent ⟨2027, 7, 31⟩ ⟨2028 + j, 7, 30⟩)) =
      [(80, 90), (70, 80), (60, 70), (50, 60), (40, 50), (30, 40), (20, 30), (10, 20), (0, 10)] := by decide +kernel

end AustrianLawLean.MarkSchG.Uebergang
