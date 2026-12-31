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

## Löschungsanträge: welche Fassung

`loeschungsFassung` führt §§ 75, 77e Abs 2 und 3 und 77f Abs 1 und 2 nach Antragstag, Registrierungstag und Stütze zusammen. § 77f Abs 1
nennt § 33 nur mit §§ 1 oder 4; § 7 oder § 3 sind davon nicht erfasst. Ein Satz (`marke_uebergang_paragraf66_offen`) verbindet die
Funktion mit `MarkSchG.Kollektivmarken.kollektivLoeschung`; was `MarkSchG.Loeschung` rechnet, ist die heutige Fassung.

## Spannungen

### Zwei Beschränkungen für alte Marken

**Art:** Widerspruch. **Wortlaut:** § 75 Abs 2 lässt gegen vor 1999 registrierte Marken aus § 33 nur §§ 4, 7 oder 66 zu, § 77f Abs 2 gegen vor 2019 registrierte nur §§ 1 oder 4. **Rechtsprechung:** keine gefunden. **Modell:** Beide gelten zusammen: nur § 4. Für § 1 nach dem 14. Jänner 2019 offen; § 66 gegen eine vor 2019 registrierte Marke offen (§ 77e Abs 3 und § 77f Abs 2).

## Inkrafttreten, nachgerechnet

Aus dem Wortlaut und den Inkrafttretensdaten im RIS folgen die Grenzen der Module: BGBl. I Nr. 111/1999 am 23. Juli 1999; BGBl. I Nr. 149/2004 (kundgemacht am 30. Dezember 2004) am 1. Juli 2005; BGBl. I Nr. 124/2017 (kundgemacht am 1. August 2017) mit dem ersten, siebten und dreizehnten folgenden Monat am 1. September 2017, 1. März 2018 und 1. September 2018; BGBl. I Nr. 51/2023 (kundgemacht am 19. Mai 2023) am 1. Juni 2023. `marke_inkrafttreten_stimmt` gleicht sie mit den Daten in den Modulen aus den Paketen 1 bis 3 ab; keine Abweichung.

## § 77d

Die Ermäßigung der Erneuerungsgebühr (§ 77d) rechnet `MarkSchG.Schutzdauer.ermaessigungProzent`; hier steht nur der Grenztest jeder Stufe.

## Rechtsprechung

Abfragen `ris.py judikatur "MSchG §N"` mit `--gericht Justiz` (31. Dezember 2026) für §§ 73 bis 83: nur § 77 ein Rechtssatz, sonst keiner unter der Norm; die Übergangsbestimmungen in Art 2 und 3 wurden nicht abgefragt.

* RS0113083 (OGH 4 Ob 325/99v, 2000): »Auf vor Inkrafttreten der Markenrechts-Nov 1999 (23. 7. 1999) eingebrachte Klagen sind die Bestimmungen des III. Abschnitts in der bisherigen Fassung weiter anzuwenden. Bei allen übrigen Bestimmungen ist auch in bereits anhängigen Verfahren die nunmehr geltende Fassung maßgebend.« Zu § 77 Abs 1; der Tag stimmt mit dem RIS überein.

## Nicht modelliert

* @nicht-modelliert 10002180/p77c/abs1: § 176b PatG ist anzuwenden, Verweisung ohne eigene Regel
* @nicht-modelliert 10002180/p78/t1: Gleichbehandlungsklausel
* @nicht-modelliert 10002180/p79/t1: Verweisungen auf andere Gesetze in der jeweils geltenden Fassung
* @nicht-modelliert 10002180/p79a/t1: Umbenennung der Begriffe Gemeinschaftsmarke und Harmonisierungsamt
* @nicht-modelliert 10002180/p81/abs6/satz1: gestaffeltes Inkrafttreten mit Verweis auf die Kundmachung; `monatsbeginnNach` rechnet nur den Tag, die Bestimmungen rechnen die Module
* @nicht-modelliert 10002180/p81/abs6/satz2: wie Satz 1
* @nicht-modelliert 10002180/p81/abs6/satz3: wie Satz 1
* @nicht-modelliert 10002180/p81/abs6/satz4: wie Satz 1
* @nicht-modelliert 10002180/p81b/abs1: gestaffeltes Inkrafttreten von BGBl. I Nr. 124/2017; die Tage stehen in den Modulen (etwa `Kollektivmarken.fassung2017`)
* @nicht-modelliert 10002180/p81b/abs3/satz1: wie Abs 1
* @nicht-modelliert 10002180/p81b/abs3/satz2: wie Abs 1
* @nicht-modelliert 10002180/p81b/abs3/satz3: wie Abs 1
* @nicht-modelliert 10002180/p81b/abs4: wie Abs 1
* @nicht-modelliert 10002180/p81b/abs5: wie Abs 1
* @nicht-modelliert 10002180/p81c/abs3/satz1: Tag in `MarkSchG.Anmeldung.fassung2023`
* @nicht-modelliert 10002180/p81c/abs3/satz2: Außerkrafttreten des § 21, siehe `recherche21AltesRecht`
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

-- Modultabelle: §§ 73 bis 77g, 81, 81b, 81c MSchG 1970, OGH RS0113083 | `marke_inkrafttreten_stimmt`, `marke_uebergang_loeschung_beispiele`, `marke_uebergang_paragraf66_offen`, `marke_ermaessigung_stufen`

namespace AustrianLawLean.MarkSchG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-- Inkrafttreten von BGBl. I Nr. 111/1999. -/
def novelle1999Ab : Datum := ⟨1999, 7, 23⟩

/-- Erster Tag des Monats, `n` Monate nach dem Monat der Kundmachung: die Rechnung der Staffelungen in §§ 81, 81b und 81c (Beginn des
    `n`-ten auf die Kundmachung folgenden Monats). Sie sagt nicht, welche Bestimmungen an dem Tag in oder außer Kraft treten. -/
def monatsbeginnNach (kundmachung : Datum) (n : Nat) : Datum :=
  Datum.plusMonate ⟨kundmachung.jahr, kundmachung.monat, 1⟩ n

/-! ## Materielles Übergangsrecht (§§ 73 bis 76) -/

/-- § 73: Ist § 4 Abs 1 Z 9 auf diese Marke anzuwenden? Nicht bei vor dem 1. Jänner 1996 gutgläubig angemeldeten.
    @key 10002180/p73/t1 -/
def z9Anzuwenden (anmeldung : Datum) (gutglaeubig : Wertung) : Wertung :=
  if Datum.lt anmeldung ⟨1996, 1, 1⟩ then nicht gutglaeubig else .ja

/-- Seit diesem Tag gilt die Novelle BGBl. I Nr. 91/2018 (§ 81c Abs 1). -/
def novelle2018Ab : Datum := ⟨2019, 1, 14⟩

/-- Worauf ein Löschungsantrag gestützt ist. -/
inductive Stuetze where
  /-- §§ 30 bis 32. -/
  | paragraf30bis32
  /-- § 33 in Verbindung mit § 1. -/
  | paragraf1
  /-- § 33 in Verbindung mit § 3. -/
  | paragraf3
  /-- § 33 in Verbindung mit § 4. -/
  | paragraf4
  /-- § 33 in Verbindung mit § 7. -/
  | paragraf7
  /-- § 33 in Verbindung mit § 60. -/
  | paragraf60
  /-- § 66 (auch in Verbindung mit § 33). -/
  | paragraf66
  /-- §§ 33a bis 34, ohne § 33 mit §§ 1, 3, 4, 7, 60 oder 66. -/
  | paragraf33a34
  /-- §§ 34a und 39. -/
  | paragraf34a39
  deriving DecidableEq, Repr

inductive Fassungswahl where
  /-- Die Fassung vor der Novelle 1999. -/
  | vor1999
  /-- § 66 in der Fassung vor der Novelle 2017. -/
  | vor2017
  /-- Die Fassung vor der Novelle 2018. -/
  | vor2019
  /-- Die heutige Fassung. -/
  | geltend
  /-- Darauf kann der Antrag nicht gestützt werden. -/
  | nichtStuetzbar
  | offen
  deriving DecidableEq, Repr

/-- §§ 75, 77e Abs 2 und 3, 77f Abs 1 und 2: Welche Fassung gilt für einen Löschungsantrag, je nach Antragstag, Registrierungstag
    der angegriffenen Marke und Stütze?
    * Vor dem 23. Juli 1999: §§ 1, 3, 4, 7, 60, 66 in Verbindung mit § 33 in der alten Fassung (§ 75 Abs 1); für die anderen Stützen
      ist der Zeitraum nicht gerechnet (offen).
    * § 66: vor dem 1. September 2017 die Fassung davor (§ 77e Abs 2). Später gegen eine vorher registrierte Marke nur die neue (§ 77e
      Abs 3); ab dem 14. Jänner 2019 gegen eine davor registrierte Marke ist das Verhältnis zu § 77f Abs 2 offen.
    * §§ 1 und 4: vor dem 14. Jänner 2019 die Fassung vor 2019 (§ 77f Abs 1), mit § 75 Abs 2: gegen vor 1999 registrierte Marken nicht
      auf § 1. Danach die heutige; § 1 gegen eine vor 1999 registrierte Marke ist offen (§ 75 Abs 2 und § 77f Abs 2).
    * §§ 3, 7 und 60: § 77f Abs 1 nennt sie nicht. Gegen vor 1999 registrierte Marken: nur § 7 (§ 75 Abs 2); gegen vor 2019
      registrierte Marken ab dem 14. Jänner 2019: nicht (§ 77f Abs 2).
    * §§ 30 bis 32, 33a bis 34, 34a und 39: vor dem 14. Jänner 2019 die Fassung davor (§ 77f Abs 1 Sätze 1 und 2), danach die heutige,
      auch gegen früher registrierte Marken.
    @key 10002180/p75/abs1
    @key 10002180/p75/abs2
    @key 10002180/p77e/abs3
    @key 10002180/p77f/abs1/satz1
    @key 10002180/p77f/abs1/satz2
    @key 10002180/p77f/abs2 -/
def loeschungsFassung (antrag registriert : Datum) (s : Stuetze) : Fassungswahl :=
  let vor99 := Datum.lt registriert novelle1999Ab
  let vor19 := Datum.lt registriert novelle2018Ab
  let alterAntrag := Datum.lt antrag novelle2018Ab
  match s with
  | .paragraf30bis32 | .paragraf33a34 | .paragraf34a39 =>
    if Datum.lt antrag novelle1999Ab then .offen else if alterAntrag then .vor2019 else .geltend
  | .paragraf66 =>
    if Datum.lt antrag novelle1999Ab then .vor1999
    else if Datum.lt antrag Kollektivmarken.fassung2017 then .vor2017
    else if !alterAntrag && vor19 then .offen
    else .geltend
  | .paragraf1 | .paragraf4 =>
    if Datum.lt antrag novelle1999Ab then .vor1999
    else if alterAntrag then (if vor99 && s == .paragraf1 then .nichtStuetzbar else .vor2019)
    else if vor99 && s == .paragraf1 then .offen else .geltend
  | .paragraf3 | .paragraf7 | .paragraf60 =>
    if Datum.lt antrag novelle1999Ab then .vor1999
    else if vor99 && s != .paragraf7 then .nichtStuetzbar
    else if !alterAntrag && vor19 then .nichtStuetzbar
    else .geltend

/-- § 74 und § 77 Abs 2 Satz 1: Beginnt für einen am 23. Juli 1999 bestehenden Anspruch die Fünfjahresfrist mit diesem Tag? -/
inductive Fuenfjahresfrist where
  /-- § 32 Abs 2 (Antrag auf Löschung wegen eines Unternehmenskennzeichens): nur registrierte Marken (§ 74). -/
  | paragraf32
  /-- § 58 (Ansprüche wegen Verletzung): registrierte Marken und benutzte Kennzeichen (§ 77 Abs 2). -/
  | paragraf58
  deriving DecidableEq, Repr

/-- Woran die alte Benutzung anknüpft. -/
inductive Altrecht where
  | registriert (am : Datum)
  | kennzeichenBenutzt (seit : Datum)
  deriving DecidableEq, Repr

/-- § 74 und § 77 Abs 2: Tag, mit dem die Fünfjahresfrist für einen am 23. Juli 1999 bestehenden Anspruch beginnt; `none`, wenn diese
    Regel nicht greift. Eine bereits eingetretene Verjährung bleibt nach § 77 Abs 2 Satz 2 bestehen (`verjaehrtVorher` ja: `none`).
    @key 10002180/p74/t1
    @key 10002180/p77/abs2/satz1
    @key 10002180/p77/abs2/satz2 -/
def fuenfjahresfristBeginnAlt (frist : Fuenfjahresfrist) (grundlage : Altrecht) (anspruchBestandAm1999 verjaehrtVorher : Bool) :
    Option Datum :=
  let erfasst := match grundlage with
    | .registriert d => Datum.lt d novelle1999Ab
    | .kennzeichenBenutzt d => frist == .paragraf58 && Datum.lt d novelle1999Ab
  if erfasst && anspruchBestandAm1999 && !verjaehrtVorher then some novelle1999Ab else none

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
    loeschungsFassung ⟨1999, 7, 22⟩ ⟨1990, 1, 1⟩ .paragraf1 = .vor1999 ∧ loeschungsFassung ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf1 = .nichtStuetzbar ∧
    loeschungsFassung ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf3 = .nichtStuetzbar ∧ loeschungsFassung ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf60 = .nichtStuetzbar ∧
    loeschungsFassung ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf4 = .vor2019 ∧ loeschungsFassung ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf7 = .geltend ∧
    loeschungsFassung ⟨2005, 1, 1⟩ ⟨1999, 7, 23⟩ .paragraf1 = .vor2019 ∧ loeschungsFassung ⟨2005, 1, 1⟩ ⟨1999, 7, 22⟩ .paragraf1 = .nichtStuetzbar ∧
    loeschungsFassung ⟨2005, 1, 1⟩ ⟨1999, 7, 23⟩ .paragraf3 = .geltend ∧ loeschungsFassung ⟨1999, 7, 22⟩ ⟨1990, 1, 1⟩ .paragraf7 = .vor1999 ∧
    loeschungsFassung ⟨2019, 1, 13⟩ ⟨2010, 1, 1⟩ .paragraf4 = .vor2019 ∧ loeschungsFassung ⟨2019, 1, 14⟩ ⟨2010, 1, 1⟩ .paragraf4 = .geltend ∧
    loeschungsFassung ⟨2019, 1, 14⟩ ⟨1990, 1, 1⟩ .paragraf1 = .offen ∧ loeschungsFassung ⟨2019, 1, 14⟩ ⟨2010, 1, 1⟩ .paragraf1 = .geltend ∧
    loeschungsFassung ⟨2026, 1, 5⟩ ⟨1990, 1, 1⟩ .paragraf7 = .nichtStuetzbar ∧ loeschungsFassung ⟨2026, 1, 5⟩ ⟨2019, 1, 13⟩ .paragraf7 = .nichtStuetzbar ∧
    loeschungsFassung ⟨2026, 1, 5⟩ ⟨2019, 1, 14⟩ .paragraf7 = .geltend ∧ loeschungsFassung ⟨2019, 1, 13⟩ ⟨1990, 1, 1⟩ .paragraf7 = .geltend ∧
    loeschungsFassung ⟨1999, 7, 22⟩ ⟨1990, 1, 1⟩ .paragraf30bis32 = .offen ∧ loeschungsFassung ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf30bis32 = .vor2019 ∧
    loeschungsFassung ⟨2019, 1, 13⟩ ⟨1990, 1, 1⟩ .paragraf33a34 = .vor2019 ∧ loeschungsFassung ⟨2019, 1, 14⟩ ⟨1990, 1, 1⟩ .paragraf33a34 = .geltend ∧
    loeschungsFassung ⟨2019, 1, 13⟩ ⟨2010, 1, 1⟩ .paragraf34a39 = .vor2019 ∧ loeschungsFassung ⟨2019, 1, 14⟩ ⟨2019, 1, 14⟩ .paragraf34a39 = .geltend := by
  decide +kernel

theorem marke_uebergang_paragraf66_beispiele :
    loeschungsFassung ⟨1999, 7, 22⟩ ⟨1990, 1, 1⟩ .paragraf66 = .vor1999 ∧ loeschungsFassung ⟨1999, 7, 23⟩ ⟨1990, 1, 1⟩ .paragraf66 = .vor2017 ∧
    loeschungsFassung ⟨2017, 8, 31⟩ ⟨2010, 1, 1⟩ .paragraf66 = .vor2017 ∧ loeschungsFassung ⟨2017, 9, 1⟩ ⟨2010, 1, 1⟩ .paragraf66 = .geltend ∧
    loeschungsFassung ⟨2019, 1, 13⟩ ⟨2010, 1, 1⟩ .paragraf66 = .geltend ∧ loeschungsFassung ⟨2019, 1, 14⟩ ⟨2019, 1, 13⟩ .paragraf66 = .offen ∧
    loeschungsFassung ⟨2019, 1, 14⟩ ⟨2019, 1, 14⟩ .paragraf66 = .geltend := by decide +kernel

/-- Dieselbe Grenze an beiden Stellen: Wo `loeschungsFassung` für § 66 die alte Fassung anwendet, antwortet `kollektivLoeschung`
    offen. -/
theorem marke_uebergang_paragraf66_offen (antrag registriert : Datum) (art : Kollektivmarken.Art) (g : Kollektivmarken.Grund)
    (b : Bool) (w : Wertung) (h : loeschungsFassung antrag registriert .paragraf66 = .vor2017) :
    Kollektivmarken.kollektivLoeschung art (some antrag) g b w = .offen := by
  have hlt : Datum.lt antrag Kollektivmarken.fassung2017 = true := by
    unfold loeschungsFassung at h
    simp only at h
    split at h
    · simp at h
    · split at h
      · assumption
      · split at h <;> simp at h
  simp [Kollektivmarken.kollektivLoeschung, hlt]

theorem marke_uebergang_sonstige_beispiele :
    z9Anzuwenden ⟨1995, 12, 31⟩ .ja = .nein ∧ z9Anzuwenden ⟨1996, 1, 1⟩ .ja = .ja ∧ z9Anzuwenden ⟨1995, 12, 31⟩ .nein = .ja ∧
    z9Anzuwenden ⟨1995, 12, 31⟩ .offen = .offen ∧
    fuenfjahresfristBeginnAlt .paragraf32 (.registriert ⟨1999, 7, 22⟩) true false = some ⟨1999, 7, 23⟩ ∧
    fuenfjahresfristBeginnAlt .paragraf32 (.registriert ⟨1999, 7, 23⟩) true false = none ∧
    fuenfjahresfristBeginnAlt .paragraf32 (.registriert ⟨1999, 7, 22⟩) false false = none ∧
    fuenfjahresfristBeginnAlt .paragraf32 (.kennzeichenBenutzt ⟨1999, 7, 22⟩) true false = none ∧
    fuenfjahresfristBeginnAlt .paragraf58 (.kennzeichenBenutzt ⟨1999, 7, 22⟩) true false = some ⟨1999, 7, 23⟩ ∧
    fuenfjahresfristBeginnAlt .paragraf58 (.kennzeichenBenutzt ⟨1999, 7, 23⟩) true false = none ∧
    fuenfjahresfristBeginnAlt .paragraf58 (.registriert ⟨1999, 7, 22⟩) true true = none ∧
    benutzungAltesRecht ⟨1994, 1, 1⟩ = true ∧ benutzungAltesRecht ⟨1994, 1, 2⟩ = false := by decide +kernel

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
