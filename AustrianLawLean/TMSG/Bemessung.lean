import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Tiroler Mindestsicherung: Höhe der Grundleistungen (§§ 5 bis 5e MSG Tir)

Fassung: RIS, Stand 24. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern (alle seit 1. Juli 2026): § 2 `LTI40054541`, § 5 `LTI40054544`, § 5a `LTI40054560`, § 5b `LTI40054561`,
§ 5c `LTI40054562`, § 5d `LTI40054563`, § 5e `LTI40054564`.

Verordnungen dazu (RIS, Fassung vom 25. Dezember 2026): Höchstbeträge für den Wohnbedarf, LGBl. Nr. 45/2026 (Gesetzesnummer
20001061, § 1 `LTI40055014`, Anlage `LTI40055016`, seit 1. Juli 2026); Ausgangsbetrag 2026, LGBl. Nr. 98/2025, Anlage geändert
durch LGBl. Nr. 46/2026 (Gesetzesnummer 20001042, § 1 `LTI40053621`); Ausgangsbetrag 2027, LGBl. Nr. 105/2026 (Gesetzesnummer
20001083, § 1 `LTI40056578`, ab 1. Jänner 2027).

Zitate (wörtlich, Auszüge):
* **§ 5a Abs 1 lit b:** „Die Summe dieser Geldleistungen ist rechnerisch gleichmäßig auf alle in der Haushaltsgemeinschaft
  lebenden volljährigen Personen aufzuteilen“
* **§ 5a Abs 1 lit c:** „Vollendet eine minderjährige Person innerhalb eines Monats das 18. Lebensjahr, so gilt sie für dieses
  Monat weiterhin als minderjährig.“
* **§ 5b Abs 1:** „Die Höhe der Leistungen zur Sicherung des allgemeinen Lebensunterhaltes beträgt 60 v.H. der
  Bemessungsgrundlage (§ 5a Abs. 1).“
* **§ 5c Abs 2 Satz 1:** „Die Leistungen zur Befriedigung des Wohnbedarfs betragen unter Einbeziehung des Pauschales nach Abs. 6
  höchstens 70 v.H. der Bemessungsgrundlage nach § 5a Abs. 1.“
* **§ 5c Abs 5 lit b:** „Der dabei zugeteilte Anteil darf den individuellen Höchstanspruch eines Hilfesuchenden nach Abs. 2 und 3
  nicht überschreiten und ist rechnerisch gleichmäßig auf die Hilfesuchenden aufzuteilen.“
* **§ 5d Abs 2:** „Wird aufgrund der Hinzuzählung von Zuschlägen nach Abs. 1 zur Summe der Bemessungsgrundlagen (§ 5a Abs. 1)
  die Deckelung nach § 5e überschritten, gebühren insoweit keine Zuschläge.“
* **§ 5e:** „Im Fall einer anteiligen Kürzung muss jedem volljährigen Mindestsicherungsbezieher zur Unterstützung des
  allgemeinen Lebensunterhaltes 20 v.H. des Ausgangbetrages nach der Ausgangsbetragsverordnung (§ 5a Abs. 2) als Geldleistung
  verbleiben.“

Die Verordnung über die Höchstbeträge lautet in § 1 Abs 2: „Der Höchstbetrag für Leistungen zur Befriedigung des
Wohnbedarfes für alleinstehende Personen darf höchstens 825,- Euro betragen.“ Alleinstehend ist, wer nicht in einer
Haushaltsgemeinschaft lebt (§ 2 Abs 2 MSG Tir); Alleinerziehende leben in einer Haushaltsgemeinschaft (§ 2 Abs 3).

Der Ausgangsbetrag beträgt 2026 1.229,89 Euro und 2027 1.270,48 Euro (`ausgangsbetrag`). Anteile werden ohne Rundung
gerechnet: Prozentsätze in Promille (`‰`), Beträge in Cent mal 1000 („Millicent“), Aufteilungen auf mehrere Personen als
Vielfaches der Personenzahl. Wo eine Funktion durch 100 oder 1000 teilt, wird abgerundet (Rundung ist nicht geregelt; die
Anlagen zu den Ausgangsbetragsverordnungen runden kaufmännisch). Nur `verordnungsHoechstbetrag` rundet kaufmännisch auf Cent
(Lesart, wie in LVwG-2026/21/2215-10: 68,71 v.H. von 1.229,89 ergeben 845,06 Euro).

## Geltungsbeginn

§§ 5 bis 5e gelten in dieser Fassung seit 1. Juli 2026. Am 30. Juni 2026 gab es §§ 5a bis 5e nicht (RIS, Fassung vom
30. 6. 2026). Ansprüche sind für jeden Leistungszeitraum gesondert nach der dann geltenden Fassung zu beurteilen: LVwG
Tirol, 27. 10. 2026, LVwG-2026/21/2215-10, wendet bei einem im Mai 2026 gestellten Antrag für Mai und Juni die bis 30. Juni
geltende Fassung an und ab 1. Juli die durch LGBl. Nr. 38/2026 geänderte. Der `stichtag` der Funktionen ist daher der
Leistungstag, nicht der Tag des Antrags.

Die Novelle LGBl. Nr. 38/2026 (RIS `LGBLA_TI_20260522_38`, gelesen am 24. 12. 2026) enthält keine Übergangsbestimmung:
Art II ordnet nur an, dass sie mit 1. Juli 2026 in Kraft tritt. Ob und wie ein schon zuerkannter, laufender Bezug neu zu
bemessen ist, ist nicht geprüft; die Funktionen mit `stichtag` rechnen nur die neue Fassung für die Leistungstage ab 1. Juli
2026.

## Rechtsprechung

Abgefragt am 24. 12. 2026 (RIS): `judikatur "MSG Tir §5a"`, `§5c`, `§5e` beim `Vwgh` (je 0 Treffer) und beim `Lvwg` (10, 15
und 1 Treffer). Erkenntnisse des LVwG Tirol sind keine Rechtssätze und binden nur im Einzelfall.

* LVwG Tirol, 2. 11. 2026, LVwG-2026/47/2699-1: teilt den Wohnaufwand einer Haushaltsgemeinschaft im Verhältnis der
  Höchstansprüche. Es schreibt »70% der Bemessungsgrundlage«, die Beträge 777,41 und 233,23 Euro sind aber 63,21 v.H.
  (Bezirk Kufstein nach LGBl. Nr. 45/2026).
* LVwG Tirol, 2. 12. 2026, LVwG-2026/47/3128-3: teilt bei zwei gleichen Ansprüchen den Aufwand je zur Hälfte.
* Zum Grundsatzgesetz: Die Höhe nach §§ 5a bis 5e setzt das Sozialhilfe-Grundsatzgesetz (SH-GG) um. Der VfGH hat mit
  25. 6. 2024, G 55/2024, Teile der §§ 1, 15 und 17 MSG Tir mit Ablauf des 31. März 2025 aufgehoben; die §§ 5a bis 5e gibt es
  erst seit 2026.

## Befunde

* **Die Deckelung von 175 v.H. greift ab drei volljährigen Bezugsberechtigten (`deckelung_ab_drei`):** Zwei bekommen zusammen
  140 v.H., drei zusammen 185 v.H. und damit nur je ein Drittel von 175 v.H.
* **Die Mindestbelassung von 20 v.H. wirkt ab sechs Volljährigen (`mindestbelassung_ab_sechs`):** Bis fünf bleibt der Anteil von
  60 v.H. an der gekürzten Bemessungsgrundlage darüber.
* **Ab neun Volljährigen lassen sich die beiden Sätze des § 5e nicht mehr zugleich erfüllen (`mindestbelassung_ueber_deckel`):**
  Neunmal 20 v.H. sind 180 v.H. und übersteigen die 175 v.H., auf die gekürzt werden soll. Das Modell entscheidet nicht, was vorgeht.
* **Höchstbetrag für den Wohnbedarf nach Bezirk (`wohnHoechstTirol_beispiele`):** In Innsbruck sind es 70 v.H. der
  Bemessungsgrundlage, für Alleinstehende höchstens 825 Euro; in Kufstein 63,21 v.H.

## Spannungen

### Wohnbedarf in der Haushaltsgemeinschaft: ‚aliquot‘ und ‚gleichmäßig‘ im Gesetz, im Verhältnis der Höchstansprüche beim Landesverwaltungsgericht
**Art:** Ergänzung

**Wortlaut:** § 5c Abs 5 lit b: „so gebührt jedem Hilfesuchenden ein aliquoter Anteil des tatsächlichen Wohnaufwandes unter
Berücksichtigung des Pauschales nach Abs. 6. Der dabei zugeteilte Anteil darf den individuellen Höchstanspruch eines Hilfesuchenden nach
Abs. 2 und 3 nicht überschreiten und ist rechnerisch gleichmäßig auf die Hilfesuchenden aufzuteilen.“ (`LTI40054562`)

**Rechtsprechung:** LVwG Tirol, 2. 11. 2026, LVwG-2026/47/2699-1: bei Höchstansprüchen von 777,41 und 233,23 Euro und einem
Aufwand von 372,95 Euro entfallen 286,88 und 86,07 Euro.

**Modell:** Satz 1 („aliquoter Anteil“) passt zur Rechnung des Erkenntnisses, Satz 2 („rechnerisch gleichmäßig“) zu gleichen
Teilen. `wohnanteilGleich` rechnet nach Satz 2, `wohnanteilVerhaeltnis` nach dem Erkenntnis; `wohnanteil` gibt nur
bei Übereinstimmung einen Wert (`wohnanteil_lesarten_verschieden`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 5c Abs 5 nennt für die Summe der Höchstansprüche einer Haushaltsgemeinschaft und § 5c Abs 6 für den höheren Heizaufwand nur
  Abs 3, der nach seinem eigenen Wortlaut Personen ohne Haushaltsgemeinschaft betrifft; § 5c Abs 5 lit a und b nennen Abs 2 und 3.
  Der individuelle Höchstanspruch ist deshalb eine Eingabe (`wohnanteil`), oder er wird mit dem Satz gerechnet, den der Aufrufer
  nennt (`HoechstAbsatz`).
* § 5d Abs 2 sagt nicht, ob zur Summe der Bemessungsgrundlagen auch die der Minderjährigen zählen, obwohl § 5e nur die der
  Volljährigen begrenzt. `zuschlaegeUnterDeckel` rechnet beide Lesarten und gibt bei Abweichung `none`.

## Nicht modelliert

* Die Ausgangsbeträge vor 2026 und nach 2027 und die Rundung der Ergebnisse außer beim Höchstbetrag.
* Die Anrechnung von Sachleistungen (§ 5 Abs 1 Satz 2), die Auszahlung an Dritte (§ 5c Abs 7) und die höheren Leistungen
  für Menschen mit Behinderungen nach anderen Landesgesetzen (§ 5d Abs 1 lit b, als Tatsache übergeben).
* Die Fassungen vor dem 1. Juli 2026: Alle Funktionen mit `stichtag` sagen dort `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a bis 5e MSG Tir und Höchstbeträge LGBl. Nr. 45/2026 (Bemessungsgrundlage, Lebensunterhalt, Wohnbedarf nach Bezirk, Zuschläge, Deckelung) | `deckelung_ab_drei`, `mindestbelassung_ab_sechs`, `wohnHoechstTirol_beispiele`

namespace AustrianLawLean.TMSG.Bemessung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der modellierten Fassung der §§ 5 bis 5e. -/
def inKraft : Datum := ⟨2026, 7, 1⟩

/-- Gilt die modellierte Fassung am Stichtag? -/
def fassungGilt (stichtag : Datum) : Bool := Datum.le inKraft stichtag

/-- § 5a Abs 1 lit a und b: wie eine volljährige Person lebt. -/
inductive Lebensform where
  /-- Alleinstehend oder alleinerziehend (lit a). -/
  | allein
  /-- In Haushaltsgemeinschaft (lit b); `weitere` ist die Zahl der übrigen bezugsberechtigten, `ohneBezug` die Zahl der nicht
      bezugsberechtigten volljährigen Personen. -/
  | gemeinschaft (weitere ohneBezug : Nat)
  deriving DecidableEq, Repr

/-- § 5a Abs 1 lit b: Summe der Bemessungsgrundlagen von `n` bezugsberechtigten Volljährigen in Haushaltsgemeinschaft, in Promille
    des Ausgangsbetrages: 700 je Person, ab der dritten 450. -/
def summeVolljaehrige (n : Nat) : Nat := 700 * min n 2 + 450 * (n - 2)

/-- § 5a Abs 1 lit a und b: die Summe in Promille und die Zahl der Personen, auf die sie gleichmäßig aufzuteilen ist. Gezählt
    wird die Summe „je bezugsberechtigter Person“, geteilt wird nach dem Wortlaut auf „alle in der Haushaltsgemeinschaft
    lebenden volljährigen Personen“, also auch auf die nicht bezugsberechtigten (`teiler_zaehlungen` zeigt den Unterschied zu
    einer Teilung nur auf die bezugsberechtigten). -/
def volljaehrig : Lebensform → Nat × Nat
  | .allein => (1000, 1)
  | .gemeinschaft w o => (summeVolljaehrige (w + 1), w + 1 + o)

/-- § 5a Abs 1 lit c: Promille je minderjähriger Person bei `k` Minderjährigen in der Haushaltsgemeinschaft (auch solchen ohne
    Notlage). `none` für `k = 0`. -/
def minderjaehrigSatz : Nat → Option Nat
  | 0 => none
  | 1 => some 300
  | 2 => some 250
  | 3 => some 210
  | 4 => some 170
  | 5 => some 140
  | _ => some 120

/-- § 5a Abs 1 lit c letzter Satz: Gilt die Person im Monat (`jahr`, `monat`) als minderjährig? `ja`, wenn sie das 18. Lebensjahr
    erst in diesem Monat oder später vollendet. Gerechnet werden beide Lesarten aus `Grundlagen.Vollendung` (Ablauf des Vortags
    oder Geburtstag); liegt der 18. Geburtstag auf dem Monatsersten, gehen sie auseinander (`offen`). -/
def minderjaehrigImMonat (geburt : Datum) (jahr monat : Nat) : Wertung :=
  AustrianLawLean.Grundlagen.Vollendung.einig fun l =>
    let vollendungstag := AustrianLawLean.Grundlagen.Vollendung.tag l geburt 18
    decide (jahr < vollendungstag.jahr) || (vollendungstag.jahr == jahr && decide (monat ≤ vollendungstag.monat))

/-- § 5a Abs 1 und 2: Bemessungsgrundlage in Millicent aus dem Ausgangsbetrag (Cent) und dem Satz in Promille. -/
def millicent (ausgangsbetrag promille : Nat) : Nat := ausgangsbetrag * promille

/-- § 5b Abs 1 und 2: Unterstützung des allgemeinen Lebensunterhaltes in Promille der Bemessungsgrundlage: 600, in einer
    Krankenanstalt, stationären Therapieeinrichtung, einem Heim, einer stationären Teilhabeeinrichtung oder vergleichbaren
    Einrichtung 180. -/
def lebensunterhaltSatz (stationaer : Bool) : Nat := if stationaer then 180 else 600

/-- § 5b: die Leistung in Millicent aus der Bemessungsgrundlage in Millicent. -/
def lebensunterhalt (stichtag : Datum) (bemessung : Nat) (stationaer : Bool) : Option Nat :=
  if fassungGilt stichtag then some (bemessung * lebensunterhaltSatz stationaer / 1000) else none

/-- § 5a Abs 2 mit LGBl. Nr. 98/2025 und 105/2026: der Ausgangsbetrag in Cent im Kalenderjahr des Stichtags. `none` vor 2026
    (nicht gelesen) und ab 2028 (nicht kundgemacht gelesen). -/
def ausgangsbetrag (stichtag : Datum) : Option Nat :=
  if stichtag.jahr = 2026 then some 122989 else if stichtag.jahr = 2027 then some 127048 else none

/-- Die Bezirke der Anlage zur Verordnung LGBl. Nr. 45/2026. -/
inductive Bezirk where
  | imst
  | innsbruckLand
  | innsbruckStadt
  | kitzbuehel
  | kufstein
  | landeck
  | lienz
  | reutte
  | schwaz
  deriving DecidableEq, Repr

/-- Anlage zu § 1 Abs 1 LGBl. Nr. 45/2026: Hundertsatz des Bezirks in Hundertstel Prozent (6321 sind 63,21 v.H.). -/
def bezirkssatz : Bezirk → Nat
  | .imst => 5961
  | .innsbruckLand => 6494
  | .innsbruckStadt => 7000
  | .kitzbuehel => 6871
  | .kufstein => 6321
  | .landeck => 5812
  | .lienz => 5544
  | .reutte => 5700
  | .schwaz => 6148

/-- § 1 LGBl. Nr. 45/2026: Höchstbetrag in Cent aus der Bemessungsgrundlage (Millicent) und dem Bezirk, für Alleinstehende
    (§ 2 Abs 2 MSG Tir) höchstens 825 Euro. Rundung kaufmännisch auf Cent (Lesart). `none` vor dem 1. Juli 2026. -/
def verordnungsHoechstbetrag (stichtag : Datum) (bezirk : Bezirk) (bemessung : Nat) (alleinstehend : Bool) : Option Nat :=
  if fassungGilt stichtag then
    let betrag := (bemessung * bezirkssatz bezirk + 5000000) / 10000000
    some (if alleinstehend then min betrag 82500 else betrag)
  else none

/-- Welcher Satz für den individuellen Höchstanspruch gilt: § 5c Abs 2 (70 v.H.) oder Abs 3 (40 v.H.). -/
inductive HoechstAbsatz where
  | abs2
  | abs3
  deriving DecidableEq, Repr

/-- § 5c Abs 2 und 3: Höchstanspruch für den Wohnbedarf in Millicent: 700 oder 400 Promille der Bemessungsgrundlage
    (Millicent), höchstens der Betrag nach der Verordnung (Cent). Das Pauschale nach Abs 6 ist darin enthalten. -/
def wohnHoechst (stichtag : Datum) (absatz : HoechstAbsatz) (bemessung verordnung : Nat) : Option Nat :=
  if fassungGilt stichtag then
    some (min (bemessung * (match absatz with | .abs2 => 700 | .abs3 => 400) / 1000) (verordnung * 1000))
  else none

/-- § 5c Abs 2 und 3 mit der Verordnung: der Höchstanspruch in Millicent im Bezirk. Die Grenze der Verordnung wird durch
    `wohnHoechst` angewendet. `none` vor dem 1. Juli 2026. -/
def wohnHoechstTirol (stichtag : Datum) (absatz : HoechstAbsatz) (bezirk : Bezirk) (bemessung : Nat) (alleinstehend : Bool) :
    Option Nat :=
  (verordnungsHoechstbetrag stichtag bezirk bemessung alleinstehend).bind (wohnHoechst stichtag absatz bemessung)

/-- § 5c Abs 2 („unter Einbeziehung des Pauschales“): Leistung in Millicent für eine Person ohne Haushaltsgemeinschaft. Aufwand
    und Pauschale zusammen gebühren höchstens bis zum Höchstanspruch. -/
def wohnLeistung (aufwand pauschalbetrag hoechst : Nat) : Nat := min (aufwand + pauschalbetrag) hoechst

/-- § 5c Abs 5, erste Lesart (Satz 2 der lit b, ‚rechnerisch gleichmäßig auf die Hilfesuchenden‘): Anteil einer von `n` Hilfesuchenden, als
    `n`-Faches (ohne Rundung). Reicht der Wohnaufwand samt Pauschale für die Summe der Höchstansprüche, so gebührt der eigene
    Höchstanspruch (lit a), sonst der gleiche Anteil am Aufwand, höchstens der eigene Höchstanspruch (lit b). `none`, wenn
    `eigen` nicht in der Liste `alle` steht. -/
def wohnanteilGleich (aufwand : Nat) (alle : List Nat) (eigen : Nat) : Option Nat :=
  if !alle.contains eigen then none
  else if alle.sum ≤ aufwand then some (alle.length * eigen)
  else some (min aufwand (alle.length * eigen))

/-- § 5c Abs 5, zweite Lesart (LVwG Tirol, LVwG-2026/47/2699-1): aliquot im Verhältnis der Höchstansprüche, als
    `alle.sum`-Faches. Reicht der Aufwand, der eigene Höchstanspruch. -/
def wohnanteilVerhaeltnis (aufwand : Nat) (alle : List Nat) (eigen : Nat) : Option Nat :=
  if !alle.contains eigen then none
  else if alle.sum ≤ aufwand then some (alle.sum * eigen)
  else some (aufwand * eigen)

/-- § 5c Abs 5: Stimmen beide Lesarten überein, so der Anteil als Bruch (Zähler, Nenner), sonst `none`. -/
def wohnanteil (aufwand : Nat) (alle : List Nat) (eigen : Nat) : Option (Nat × Nat) :=
  match wohnanteilGleich aufwand alle eigen, wohnanteilVerhaeltnis aufwand alle eigen with
  | some g, some v => if g * alle.sum = v * alle.length then some (v, alle.sum) else none
  | _, _ => none

/-- § 5c Abs 6: die Leistung für Hausrat, Heizung, Strom, Betriebskosten und Abgaben in Millicent. Pauschal 150 Promille der
    Bemessungsgrundlage; ein höherer nachgewiesener Aufwand (Cent) gebührt. Beides höchstens bis zum Höchstanspruch
    `hoechst`, denn § 5c Abs 2 und 3 begrenzen die Leistungen „unter Einbeziehung des Pauschales“. Nichts, wenn kein Aufwand
    anfällt oder gesonderte bedarfsdeckende Leistungen erbracht werden. -/
def pauschale (bemessung : Nat) (nachgewiesen : Option Nat) (hoechst : Nat) (faelltAn gesondert : Bool) : Nat :=
  if !faelltAn || gesondert then 0
  else match nachgewiesen with
    | none => min (bemessung * 150 / 1000) hoechst
    | some n => min (max (bemessung * 150 / 1000) (n * 1000)) hoechst

/-- § 5d Abs 1 lit a: Zuschlag für die `i`-te minderjährige Person (ab 1) in Promille des Ausgangsbetrages. -/
def zuschlagKind : Nat → Nat
  | 0 => 0
  | 1 => 100
  | 2 => 75
  | 3 => 50
  | _ => 30

/-- § 5d Abs 1 lit a: die Voraussetzungen. -/
structure Alleinerziehung where
  /-- Lebt nur mit Personen in Haushaltsgemeinschaft, denen gegenüber sie obsorgeberechtigt ist oder war. -/
  nurObsorgeKinder : Bool
  /-- Mindestens eine davon ist minderjährig und lebt überwiegend in der gleichen Wohneinheit. -/
  einesMinderjaehrigUeberwiegend : Bool
  /-- Zahl der minderjährigen Personen. -/
  minderjaehrige : Nat
  deriving DecidableEq, Repr

/-- § 5d Abs 1 lit a: Summe der Zuschläge in Promille. -/
def zuschlagAlleinerziehende (a : Alleinerziehung) : Nat :=
  if a.nurObsorgeKinder && a.einesMinderjaehrigUeberwiegend then
    ((List.range a.minderjaehrige).map (fun i => zuschlagKind (i + 1))).sum
  else 0

/-- § 5d Abs 1 lit b: Zuschlag je Person mit Behinderung (Behindertenpass oder erhöhte Familienbeihilfe, § 2 Abs 8), 180
    Promille, sofern nicht besondere landesgesetzliche Bestimmungen höhere Leistungen vorsehen. Nur für „bezugsberechtigte“
    Personen (`bezugsberechtigt`, Eingabe). Wie dieser Begriff auszulegen ist, hält LVwG Tirol, 3. 11. 2026,
    LVwG-2026/21/2427-9 (ECLI:AT:LVWGTI:2026:LVwG.2026.21.2427.9) für höchstgerichtlich ungeklärt (Revision zugelassen). Dasselbe
    Erkenntnis entschied, dass der Zuschlag schon zum Bedarf zählt, bevor Einkommen angerechnet wird. -/
def zuschlagBehinderung (bezugsberechtigt behindert hoehereLandesleistung : Bool) : Nat :=
  if bezugsberechtigt && behindert && !hoehereLandesleistung then 180 else 0

/-- § 5e: die Grenze für die Summe der Bemessungsgrundlagen der Volljährigen, in Promille. -/
def deckel : Nat := 1750

/-- § 5e: Summe der Bemessungsgrundlagen der `n` Volljährigen nach der Deckelung, in Promille. -/
def summeGedeckelt (n : Nat) : Nat := min (summeVolljaehrige n) deckel

/-- § 5d Abs 2: die Zuschläge `zuschlag`, soweit die Summe den Deckel nicht überschreitet. `summeErwachsene` und
    `summeMinderjaehrige` sind die Bemessungsgrundlagen in Promille. Lesart mit und ohne Minderjährige; gleich, so steht das
    Ergebnis fest, sonst `none`. -/
def zuschlaegeUnterDeckel (summeErwachsene summeMinderjaehrige zuschlag : Nat) : Option Nat :=
  let ohne := min zuschlag (deckel - summeErwachsene)
  let mit_ := min zuschlag (deckel - (summeErwachsene + summeMinderjaehrige))
  if ohne = mit_ then some ohne else none

/-- § 5e Satz 3: die Mindestbelassung je volljähriger Person, in Promille des Ausgangsbetrages. -/
def mindestbelassung : Nat := 200

/-- § 5e: die Unterstützung des Lebensunterhaltes je volljähriger Person bei `n` Personen in Haushaltsgemeinschaft, als
    `10 n`-Faches in Promille: 60 v.H. des Anteils an der gedeckelten Summe, bei anteiliger Kürzung mindestens 20 v.H.
    `none`, wenn die Mindestbelassung aller zusammen den Deckel übersteigt (ab neun Volljährigen): Dann lassen sich die
    beiden Sätze des § 5e nicht zugleich erfüllen. Vorausgesetzt ist, dass alle `n` Volljährigen Hilfesuchende sind. -/
def unterhaltJeVolljaehrige (n : Nat) : Option Nat :=
  if deckel < n * mindestbelassung then none
  else if summeVolljaehrige n ≤ deckel then some (6 * summeGedeckelt n)
  else some (max (6 * summeGedeckelt n) (10 * n * mindestbelassung))

/-- Ausgewiesen: § 5a Abs 1 lit a und b für eins bis vier bezugsberechtigte Volljährige. -/
theorem summen_bis_vier :
    volljaehrig .allein = (1000, 1) ∧ volljaehrig (.gemeinschaft 0 0) = (700, 1) ∧
    volljaehrig (.gemeinschaft 1 0) = (1400, 2) ∧ volljaehrig (.gemeinschaft 2 0) = (1850, 3) ∧
    volljaehrig (.gemeinschaft 3 0) = (2300, 4) ∧ volljaehrig (.gemeinschaft 1 1) = (1400, 3) := by
  decide

/-- § 5a Abs 1 lit b: Teilt man die Summe auf alle Volljährigen (Modell) oder nur auf die Bezugsberechtigten, ergibt sich bei
    einer bezugsberechtigten und einer nicht bezugsberechtigten Person 35 statt 70 v.H. -/
theorem teiler_zaehlungen :
    volljaehrig (.gemeinschaft 0 1) = (700, 2) ∧ volljaehrig (.gemeinschaft 0 0) = (700, 1) ∧
    700 / (volljaehrig (.gemeinschaft 0 1)).2 = 350 := by
  decide

/-- § 5a Abs 2 mit den Ausgangsbetragsverordnungen: 2026 und 2027, sonst keine Antwort. -/
theorem ausgangsbetrag_jahre :
    ausgangsbetrag ⟨2026, 12, 31⟩ = some 122989 ∧ ausgangsbetrag ⟨2027, 1, 1⟩ = some 127048 ∧
    ausgangsbetrag ⟨2025, 12, 31⟩ = none ∧ ausgangsbetrag ⟨2028, 1, 1⟩ = none := by
  decide

/-- § 1 LGBl. Nr. 45/2026: Innsbruck allein 825 statt 860,92 Euro, in Haushaltsgemeinschaft ohne diese Grenze; Kufstein 777,41
    Euro; Kitzbühel 845,06 Euro (die Alleinerzieherin in LVwG-2026/21/2215-10 lebt nicht allein); vor dem 1. Juli 2026 keine Antwort. -/
theorem wohnHoechstTirol_beispiele :
    wohnHoechstTirol ⟨2026, 7, 1⟩ .abs2 .innsbruckStadt 122989000 true = some 82500000 ∧
    wohnHoechstTirol ⟨2026, 7, 1⟩ .abs2 .innsbruckStadt 122989000 false = some 86092000 ∧
    wohnHoechstTirol ⟨2026, 7, 1⟩ .abs2 .kufstein 122989000 true = some 77741000 ∧
    wohnHoechstTirol ⟨2026, 7, 1⟩ .abs2 .kitzbuehel 122989000 false = some 84506000 ∧
    wohnHoechstTirol ⟨2026, 7, 1⟩ .abs3 .innsbruckStadt 122989000 false = some 49195600 ∧
    wohnHoechstTirol ⟨2026, 6, 30⟩ .abs2 .kufstein 122989000 true = none := by
  decide +kernel

/-- Anlage LGBl. Nr. 45/2026: Höchstbeträge aller Bezirke für 1.000 Euro Bemessungsgrundlage. -/
theorem bezirkssaetze :
    [Bezirk.imst, .innsbruckLand, .innsbruckStadt, .kitzbuehel, .kufstein, .landeck, .lienz, .reutte, .schwaz].map
      (fun b => verordnungsHoechstbetrag ⟨2026, 7, 1⟩ b 100000000 false) =
    [some 59610, some 64940, some 70000, some 68710, some 63210, some 58120, some 55440, some 57000, some 61480] := by
  decide +kernel

/-- § 5c Abs 2: Aufwand und Pauschale zusammen nie über dem Höchstanspruch, auch wenn jedes für sich darunter liegt. -/
theorem wohnLeistung_grenze (a p h : Nat) : wohnLeistung a p h ≤ h ∧ (a + p ≤ h → wohnLeistung a p h = a + p) := by
  unfold wohnLeistung; omega

example : pauschale 100000 none 70000 true false = 15000 ∧ wohnLeistung 70000 15000 70000 = 70000 := by decide

/-- § 5a Abs 1 lit c: mehr Minderjährige, nie ein höherer Satz je Person. -/
theorem minderjaehrigSatz_faellt (k : Nat) (a b : Nat) (ha : minderjaehrigSatz (k + 1) = some a)
    (hb : minderjaehrigSatz (k + 2) = some b) : b ≤ a := by
  match k, ha, hb with
  | 0, ha, hb | 1, ha, hb | 2, ha, hb | 3, ha, hb | 4, ha, hb =>
    simp only [minderjaehrigSatz, Option.some.injEq] at ha hb; omega
  | n + 5, ha, hb =>
    simp only [minderjaehrigSatz, Option.some.injEq] at ha hb; omega

/-- § 5a Abs 1 lit c: Die Summe aller Minderjährigen wächst trotzdem mit jeder weiteren Person. -/
theorem minderjaehrige_summe_waechst (k a b : Nat) (ha : minderjaehrigSatz (k + 1) = some a)
    (hb : minderjaehrigSatz (k + 2) = some b) : (k + 1) * a < (k + 2) * b := by
  match k, ha, hb with
  | 0, ha, hb | 1, ha, hb | 2, ha, hb | 3, ha, hb | 4, ha, hb =>
    simp only [minderjaehrigSatz, Option.some.injEq] at ha hb; omega
  | n + 5, ha, hb =>
    simp only [minderjaehrigSatz, Option.some.injEq] at ha hb
    subst ha hb; omega

/-- § 5a Abs 1 lit c: Geburtstag am 18. im Monatsinneren, am Ersten und im Vormonat. -/
theorem minderjaehrig_grenzen :
    minderjaehrigImMonat ⟨2009, 3, 15⟩ 2027 3 = ja ∧ minderjaehrigImMonat ⟨2009, 3, 15⟩ 2027 4 = nein ∧
    minderjaehrigImMonat ⟨2009, 3, 1⟩ 2027 3 = offen ∧ minderjaehrigImMonat ⟨2009, 3, 1⟩ 2027 2 = ja ∧
    minderjaehrigImMonat ⟨2009, 3, 2⟩ 2027 3 = ja ∧ minderjaehrigImMonat ⟨2009, 2, 28⟩ 2027 3 = nein := by
  decide

/-- § 5e: Der Deckel wird genau ab drei bezugsberechtigten Volljährigen überschritten; drei bekommen zusammen 175 v.H. -/
theorem deckelung_ab_drei (n : Nat) : (deckel < summeVolljaehrige n ↔ 3 ≤ n) ∧ summeGedeckelt 3 = 1750 ∧
    summeGedeckelt 2 = 1400 := by
  refine ⟨?_, by decide, by decide⟩
  unfold deckel summeVolljaehrige; omega

/-- § 5e: Die Summe nach Deckelung übersteigt 175 v.H. für keine Personenzahl. -/
theorem summeGedeckelt_le (n : Nat) : summeGedeckelt n ≤ deckel := Nat.min_le_right _ _

/-- § 5e Satz 3: Bei anteiliger Kürzung (ab drei) liegt der gekürzte Lebensunterhalt genau ab sechs Volljährigen unter der
    Mindestbelassung von 20 v.H. -/
theorem mindestbelassung_ab_sechs (n : Nat) (h : 3 ≤ n) :
    6 * summeGedeckelt n < 10 * n * mindestbelassung ↔ 6 ≤ n := by
  unfold summeGedeckelt deckel summeVolljaehrige mindestbelassung; omega

/-- § 5e Satz 3: Fünf Volljährige behalten 21 v.H., sechs bekommen die Mindestbelassung (je als `10 n`-Faches). -/
theorem unterhalt_fuenf_sechs : unterhaltJeVolljaehrige 5 = some 10500 ∧ unterhaltJeVolljaehrige 6 = some 12000 ∧
    unterhaltJeVolljaehrige 9 = none := by decide

/-- § 5e Satz 2 und 3: Ab neun Volljährigen übersteigt allein die Mindestbelassung die 175 v.H., auf die gekürzt werden soll. -/
theorem mindestbelassung_ueber_deckel (n : Nat) (h : 9 ≤ n) : deckel < n * mindestbelassung := by
  unfold deckel mindestbelassung; omega

/-- § 5b: 600 und 180 Promille, vor dem 1. Juli 2026 keine Antwort. -/
theorem lebensunterhalt_beispiel :
    lebensunterhalt ⟨2026, 7, 1⟩ 100000 false = some 60000 ∧ lebensunterhalt ⟨2026, 7, 1⟩ 100000 true = some 18000 ∧
    lebensunterhalt ⟨2026, 6, 30⟩ 100000 false = none := by
  decide

/-- § 5c Abs 2 und 3: Der Verordnungsbetrag deckelt den Prozentsatz; die beiden Absätze geben verschiedene Höchstansprüche. -/
theorem wohnHoechst_beispiel :
    wohnHoechst ⟨2026, 7, 1⟩ .abs2 100000000 60000 = some 60000000 ∧
    wohnHoechst ⟨2026, 7, 1⟩ .abs2 100000000 90000 = some 70000000 ∧
    wohnHoechst ⟨2026, 7, 1⟩ .abs3 100000000 90000 = some 40000000 ∧
    wohnHoechst ⟨2026, 6, 30⟩ .abs2 100000000 90000 = none := by
  decide

/-- § 5c Abs 5: Bei gleichen Höchstansprüchen stimmen die Lesarten überein (je die Hälfte). -/
theorem wohnanteil_gleiche_hoechstansprueche :
    wohnanteil 36549 [60264, 60264] 60264 = some (36549 * 60264, 120528) ∧
    wohnanteilGleich 36549 [60264, 60264] 60264 = some 36549 ∧ wohnanteil 100 [80, 80] 50 = none := by
  decide

/-- § 5c Abs 5: Bei ungleichen Höchstansprüchen (777,41 und 233,23 Euro, Aufwand 372,95 Euro, Zahlen aus
    LVwG-2026/47/2699-1) teilen die Lesarten verschieden: gleich je 186,48 Euro, im Verhältnis 286,88 Euro für den höheren Anspruch; das Modell gibt dann `none`. -/
theorem wohnanteil_lesarten_verschieden :
    wohnanteilGleich 37295 [77741, 23323] 77741 = some 37295 ∧
    wohnanteilVerhaeltnis 37295 [77741, 23323] 77741 = some (37295 * 77741) ∧
    28688 * 101064 < 37295 * 77741 ∧ 37295 * 77741 < 28689 * 101064 ∧
    wohnanteil 37295 [77741, 23323] 77741 = none := by
  decide

/-- § 5c Abs 5 lit b, Lesart des LVwG: Reicht der Aufwand nicht für die Summe der Höchstansprüche, ergeben die Anteile aller
    zusammen genau den Aufwand (als `Summe`-Faches). -/
theorem verhaeltnis_summe (aufwand : Nat) (alle : List Nat) (h : aufwand < alle.sum) :
    (alle.map (fun e => (wohnanteilVerhaeltnis aufwand alle e).getD 0)).sum = aufwand * alle.sum := by
  have hmap : alle.map (fun e => (wohnanteilVerhaeltnis aufwand alle e).getD 0) = alle.map (fun e => aufwand * e) := by
    apply List.map_congr_left
    intro e he
    have hc : alle.contains e = true := List.contains_iff_mem.mpr he
    simp [wohnanteilVerhaeltnis, he, Nat.not_le.mpr h]
  have hsum : ∀ l : List Nat, (l.map (fun e => aufwand * e)).sum = aufwand * l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons x t ih => simp [ih, Nat.mul_add]
  rw [hmap, hsum]

/-- § 5c Abs 6: Pauschale, höherer Nachweis bis zur Grenze, kein Aufwand, gesonderte Leistung. -/
theorem pauschale_beispiel :
    pauschale 100000 none 70000 true false = 15000 ∧ pauschale 100000 (some 20) 70000 true false = 20000 ∧
    pauschale 100000 (some 90) 70000 true false = 70000 ∧ pauschale 100000 (some 10) 70000 true false = 15000 ∧
    pauschale 100000 (some 90) 70000 false false = 0 ∧ pauschale 100000 none 70000 true true = 0 ∧
    pauschale 100000 none 10000 true false = 10000 := by
  decide

/-- § 5d Abs 1 lit a: Zuschläge für ein bis fünf Kinder; ohne minderjähriges Kind in der Wohnung keine. -/
theorem zuschlag_beispiel :
    (List.range 6).map (fun k => zuschlagAlleinerziehende ⟨true, true, k⟩) = [0, 100, 175, 225, 255, 285] ∧
    zuschlagAlleinerziehende ⟨true, false, 2⟩ = 0 ∧ zuschlagAlleinerziehende ⟨false, true, 2⟩ = 0 ∧
    zuschlagBehinderung true true false = 180 ∧ zuschlagBehinderung true true true = 0 ∧
    zuschlagBehinderung true false false = 0 ∧ zuschlagBehinderung false true false = 0 := by
  decide

/-- § 5d Abs 2 und § 5e: Ohne Überschreitung steht der Zuschlag fest; führt nur die Summe mit Minderjährigen über den Deckel,
    sagt das Modell nichts. -/
theorem zuschlaege_unter_deckel_beispiel :
    zuschlaegeUnterDeckel 700 0 180 = some 180 ∧ zuschlaegeUnterDeckel 1750 0 180 = some 0 ∧
    zuschlaegeUnterDeckel 1400 0 500 = some 350 ∧ zuschlaegeUnterDeckel 1400 600 180 = none := by
  decide

/-- § 5d Abs 2: Ein gewährter Zuschlag führt die Summe der Volljährigen nie über den Deckel, wenn sie ihn vorher einhielt. -/
theorem zuschlag_haelt_deckel (e m z a : Nat) (he : e ≤ deckel) (h : zuschlaegeUnterDeckel e m z = some a) :
    e + a ≤ deckel := by
  unfold zuschlaegeUnterDeckel at h
  dsimp only at h
  split at h
  · simp only [Option.some.injEq] at h
    omega
  · contradiction

example : verordnungsHoechstbetrag ⟨2026, 7, 1⟩ .imst 5000000 false = some 2981 := by decide +kernel

end AustrianLawLean.TMSG.Bemessung
