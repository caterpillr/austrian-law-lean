import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Schulerhaltungsgesetz: Schulerhaltungsbeiträge (§ 20 Abs 3 bis 7, § 21 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Fassung: § 20 (`LVB40042046`, seit 1. September 2021, LGBl. Nr. 2/2022 mit § 40), § 21 (`LVB40036089`, seit 1. Jänner 2019). Gesetz:
RIS, Landesrecht Vorarlberg, Schulerhaltungsgesetz, Gesetzesnummer `20000206`. Das Beitragsverfahren (§ 22) steht in
`VlbgSchulerhaltungsG/Verfahren.lean`.

**Beträge in Cent (`Nat`), Anteile als Bruch** (`Anteil`). Das Gesetz schreibt keine Rundung vor; ein Bruch verwirft keinen
Cent. `none` heißt ‚nicht berechenbar‘ oder ‚nicht nach diesem Modell zu bestimmen‘, nie null.

## Geltungsbeginn

Gerechnet wird ab dem Abrechnungsjahr 2019. Die Fassungen ab 1. Jänner 2019 unterscheiden sich in den hier modellierten Regeln
nur bei der Zustimmung nach § 20 Abs 5 lit b: Die Fassung bis 31. August 2021 (`LVB40036088`) verlangt eine „Zustimmung der
Bildungsdirektion“, die seit 1. September 2021 „bescheidmäßig erteilter“ sein muss (`zustimmungGenuegt`).
Ältere Fassungen sind nicht gelesen (`none`). § 36 Abs 1 ordnet für Aufwand, der vor dem 1. Jänner 1998 entstanden ist, für den
Investitionsaufwand die Fassung vom 31. Dezember 1997 an; `investitionsanteil` gibt dafür `none`.

## Abgrenzung

* **§ 20 Abs 5 lit a (Sprengel):** Ob eine Gemeinde in den Pflicht- oder Berechtigungssprengel einbezogen ist, ist Eingabe.
* **§ 20 Abs 6 (Vereinbarung):** Die Schriftform ist eine notwendige Bedingung; ob die schriftliche Vereinbarung sonst
  rechtsgültig ist, ist eine Wertung.
* **§ 21 gilt nur** für Schulen, die von Gemeinden oder Gemeindeverbänden erhalten werden (Abs 1). Für Schulen des Landes
  (Berufsschulen, Landes-Sonderschulen, § 2 Abs 2 lit b) rechnet das Modell keinen Anteil (`none`).
* **§§ 20 und 22 gelten sinngemäß für Schülerheime** (§ 32 Abs 2); § 21 gilt dort nicht. Für Schülerheime rechnet
  das Modell nichts.
* **Stichtag (§ 21 Abs 2 letzter Satz):** Die Schülerzahl am 1. Februar „des Abrechnungsjahres“ ist Eingabe; Lesart: gemeint ist
  das Kalenderjahr, für das abgerechnet wird.

## Lesarten

* **Jahresraten (offene Lesart):** § 21 Abs 3 Satz 2 verteilt die Raten „in den ersten 15 Jahren nach Entstehung des
  Investitionsaufwandes“. Ob das Entstehungsjahr als erstes Jahr zählt, sagt der Text nicht. Für das Entstehungsjahr und für das
  fünfzehnte Jahr danach gibt `rateFaellt` `offen`; in den Jahren dazwischen `ja`, vorher und später `nein`.
* **Kopfquote für die Raten (Anwendung):** § 21 Abs 3 Satz 2 verweist für die Verteilung auf „den Schlüssel des Abs. 2“.
* **Zustimmung vor dem 1. September 2021 (Lesart):** Für das Abrechnungsjahr 2021 und später ist offen, ob eine früher ohne
  Bescheid erteilte Zustimmung weiter genügt; eine Übergangsregel gibt es nicht. Die Novelle (LGBl. Nr. 2/2022) ist am
  18. Jänner 2022 kundgemacht und gilt nach § 40 rückwirkend ab 1. September 2021. Ob eine in der Zwischenzeit ohne Bescheid
  erteilte Zustimmung genügt, ist deshalb ebenfalls `offen`; eine später ohne Bescheid erteilte genügt nach dem Wortlaut nicht.

## Rechtsprechung

* LVwG Vorarlberg 19. Oktober 2020, LVwG-339-1/2020-R9 (ECLI:AT:LVWGVO:2020:LVwG.339.1.2020.R9), Rechtssatz: »Eine konkludente
  Zustimmung der Landesregierung bzw Bildungsdirektion (jahrelange behördlich „gelebte Praxis“ des Nichterteilens einer expliziten
  Zustimmung) ist nicht ausreichend.« Die Revision wurde zugelassen. Eine Entscheidung des VwGH dazu hat die Suche nach der Norm
  nicht ergeben.
* Suche im RIS nach der Norm bei OGH, VwGH und VfGH: 0 Rechtssätze (1. Jänner 2027).

## Befunde

* Nach dem Rechtssatz des LVwG ersetzt eine jahrelange Praxis der Behörde, nicht ausdrücklich zuzustimmen, die Zustimmung
  nicht (`konkludente_zustimmung_genuegt_nicht`); dass die Gemeinde früher einmal gezahlt hatte, änderte nach der Begründung
  nichts.
* Gibt es eine rechtsgültige schriftliche Vereinbarung, gelten die Rechenregeln der §§ 21 und 22 nicht; eine mündliche ändert nichts (§ 20 Abs 6, 7).

## Nicht modelliert

@nicht-modelliert 20000206/p20/t1: Überschrift des § 20, kein Normsatz.
@nicht-modelliert 20000206/p21/t1: Überschrift des § 21, kein Normsatz.
@nicht-modelliert 20000206/p20/abs1: Anspruchsgrundsatz; die Deckung durch Einnahmen steckt in den Nettobeträgen.
@nicht-modelliert 20000206/p20/abs2: Einteilung der Beiträge in zwei Arten, ohne eigene Rechtsfolge.
@nicht-modelliert 20000206/p20/abs8: Schulen außerhalb des Landes; das Gesetz findet keine Anwendung.
@nicht-modelliert 20000206/p21/abs4: Härteausgleich im Einzelfall, Ermessen der Bildungsdirektion.

* Die Zuordnung eines Aufwandes zum Investitions- oder Betriebsaufwand (§ 20 Abs 3 und 4) ist Eingabe, ebenso die Deckelung
  leasingfinanzierter Investitionen auf die Herstellungs- oder Anschaffungskosten.
* § 12 (was zur Erhaltung gehört) und § 2 (wer Schulerhalter ist): Eingaben.
-/

-- Modultabelle: Vorarlberger Schulerhaltungsgesetz: Beitragspflicht der Gemeinden (§ 20 Abs 5), Vorrang der Vereinbarung (Abs 6, 7), Betriebs- und Investitionsanteil (§ 21), exakt als Bruch in Cent | `beitragspflichtig`, `betriebsanteil`, `investitionsanteil`, `rateFaellt`

namespace AustrianLawLean.VlbgSchulerhaltungsG.Beitraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Anteil in Cent als Bruch `zaehler / nenner` (nicht gekürzt, exakt). -/
structure Anteil where
  /-- Zähler in Cent. -/
  zaehler : Nat
  /-- Nenner: Gesamtzahl der Schüler, bei Jahresraten das 45-Fache dieser Zahl. -/
  nenner : Nat
  deriving DecidableEq, Repr

/-! ## Nettobeträge (§ 20 Abs 3 und 4) -/

/-- @key p20/abs3 — „Einnahmen bzw. Zuwendungen von anderer Seite reduzieren in jedem Fall den verumlagungsfähigen
    Investitionsaufwand.“ (Cent, nicht unter null.) Bei Leasing gibt der Aufrufer nur die Herstellungs- oder
    Anschaffungskosten ein. -/
def investitionsaufwandNetto (herstellungskosten einnahmenUndZuwendungen : Nat) : Nat :=
  herstellungskosten - einnahmenUndZuwendungen

/-- @key p20/abs4 — Einnahmen und Zuwendungen mindern den verumlagungsfähigen Betriebsaufwand; Abschreibungen vom Anlagewert
    sind nicht verumlagbar und werden hier abgezogen. Schuldzinsen zählen zu den Kosten. -/
def betriebsaufwandNetto (kostenMitAbschreibungen abschreibungen einnahmenUndZuwendungen : Nat) : Nat :=
  kostenMitAbschreibungen - abschreibungen - einnahmenUndZuwendungen

/-! ## Beitragspflicht (§ 20 Abs 5) -/

/-- Die Zustimmung der Bildungsdirektion (früher Landesregierung) zum sprengelfremden Schulbesuch. -/
inductive Zustimmung where
  /-- Keine Zustimmung. -/
  | keine
  /-- Nur aus einer Praxis oder einem Verhalten geschlossen (LVwG-339-1/2020-R9). -/
  | konkludent
  /-- Ausdrücklich, aber nicht mit Bescheid, erteilt am `tag`. -/
  | ausdruecklich (tag : Datum)
  /-- Mit Bescheid erteilt. -/
  | bescheid
  deriving DecidableEq, Repr

/-- @key p20/abs5 — Genügt die Zustimmung für das Abrechnungsjahr `jahr`? Seit 1. September 2021 verlangt § 20 Abs 5 lit b eine
    bescheidmäßig erteilte Zustimmung; vorher genügte eine ausdrückliche, nie eine bloß konkludente (Rechtssatz des LVwG). Die
    Novelle wurde erst am 18. Jänner 2022 kundgemacht und wirkt zurück: Eine von 1. September 2021 bis dahin ohne Bescheid
    erteilte Zustimmung ist `offen`. -/
def zustimmungGenuegt (jahr : Nat) : Zustimmung → Wertung
  | .keine => .nein
  | .konkludent => .nein
  | .bescheid => .ja
  | .ausdruecklich tag =>
    if Datum.lt tag ⟨2021, 9, 1⟩ then (if jahr ≤ 2020 then .ja else .offen)
    else if Datum.le tag ⟨2022, 1, 18⟩ then .offen else .nein

/-- Warum eine Gemeinde außerhalb des Sprengels beitragspflichtig sein kann (§ 20 Abs 5 lit b). -/
inductive Sprengelfremd where
  /-- Kein Schulbesuch nach lit b. -/
  | kein
  /-- Z 1: Schüler mit sonderpädagogischem Förderbedarf, anstelle einer Sonderschule. `nichtErfuellbar`: Die zuständige Schule
      (oder eine andere desselben Erhalters) kann dem Förderbedarf nicht oder nicht in gleicher Weise entsprechen. -/
  | foerderbedarf (hauptwohnsitz anstelleSonderschule : Bool) (nichtErfuellbar : Wertung) (zustimmung : Zustimmung)
  /-- Z 2: allgemein schulpflichtige Schüler, die von der zuständigen Schule ausgeschlossen wurden. -/
  | ausgeschlossen (hauptwohnsitz schulpflichtig : Bool) (zustimmung : Zustimmung)
  deriving DecidableEq, Repr

/-- Die Lage einer Gemeinde zu einer Schule. -/
structure Lage where
  /-- Das Gebiet liegt ganz oder teilweise im Pflicht- oder Berechtigungssprengel. -/
  imSprengel : Bool
  /-- Die Gemeinde ist selbst gesetzlicher Schulerhalter. -/
  istSchulerhalter : Bool
  /-- Schulerhalter ist ein Gemeindeverband, dem die Gemeinde angehört. -/
  verbandsangehoerig : Bool
  /-- Der sprengelfremde Besuch nach lit b. -/
  sprengelfremd : Sprengelfremd
  deriving DecidableEq, Repr

/-- @key p20/abs5 — § 20 Abs 5 für das Abrechnungsjahr `jahr` (vor 2019 `offen`). lit a: im Sprengel, nicht Schulerhalter und
    nicht verbandsangehörig bei einer Verbandsschule. lit b: außerhalb des Sprengels, Schulbesuch nach Z 1 oder 2. Vorausgesetzt ist
    eine Schule in Vorarlberg (§ 20 Abs 8). -/
def beitragspflichtig (jahr : Nat) (l : Lage) : Wertung :=
  if l.istSchulerhalter then .nein
  else if jahr < 2019 then .offen
  else if l.imSprengel then Wertung.ofBool (!l.verbandsangehoerig)
  else match l.sprengelfremd with
    | .kein => .nein
    | .foerderbedarf hws anstelle grund z =>
      Wertung.und (Wertung.ofBool (hws && anstelle)) (Wertung.und grund (zustimmungGenuegt jahr z))
    | .ausgeschlossen hws pflicht z => Wertung.und (Wertung.ofBool (hws && pflicht)) (zustimmungGenuegt jahr z)

/-! ## Vereinbarung (§ 20 Abs 6 und 7) -/

/-- Eine Vereinbarung über die Aufteilung des Schulerhaltungsaufwandes. -/
inductive Vereinbarung where
  /-- Keine. -/
  | keine
  /-- Nur mündlich oder aus dem Verhalten geschlossen. -/
  | muendlich
  /-- Schriftlich; `sonstGueltig`: auch sonst rechtsgültig. -/
  | schriftlich (sonstGueltig : Wertung)
  deriving DecidableEq, Repr

/-- @key p20/abs6 — „bedürfen zu ihrer Rechtsgültigkeit der Schriftform“. -/
def rechtsgueltig : Vereinbarung → Wertung
  | .keine => .nein
  | .muendlich => .nein
  | .schriftlich w => w

/-- @key p20/abs7 — `ja`: die Beiträge richten sich nach §§ 21 und 22; `nein`: maßgebend ist die Vereinbarung. -/
def nachGesetz (v : Vereinbarung) : Wertung := Wertung.nicht (rechtsgueltig v)

/-! ## Anteile (§ 21) -/

/-- Wer die Schule erhält (§ 2 Abs 2, § 3). -/
inductive Erhalter where
  | gemeinde
  | gemeindeverband
  | land
  deriving DecidableEq, Repr

/-- Die Eingaben für eine Gemeinde und ein Abrechnungsjahr. -/
structure Abrechnung where
  /-- Kalenderjahr, für das abgerechnet wird. -/
  jahr : Nat
  /-- Wer die Schule erhält. -/
  erhalter : Erhalter
  /-- Vereinbarung nach § 20 Abs 6. -/
  vereinbarung : Vereinbarung
  /-- Beitragspflicht nach § 20 Abs 5 (`beitragspflichtig`). -/
  pflicht : Wertung
  /-- Gesamtzahl der Schüler am 1. Februar. -/
  gesamtSchueler : Nat
  /-- Davon mit Hauptwohnsitz in der Gemeinde. -/
  schuelerGemeinde : Nat
  deriving DecidableEq, Repr

/-- Die Kopfquote mal Schüler der Gemeinde für `betrag` Cent. `none` bei unmöglichen Zahlen (keine Schüler, mehr Schüler der
    Gemeinde als insgesamt), bei einer Schule des Landes, vor 2019, bei maßgebender oder offener Vereinbarung und bei offener
    Beitragspflicht; `some ⟨0, 1⟩` ohne Beitragspflicht. -/
def kopfquote (betrag : Nat) (a : Abrechnung) : Option Anteil :=
  if a.jahr < 2019 || a.erhalter == .land then none
  else if a.gesamtSchueler = 0 || decide (a.gesamtSchueler < a.schuelerGemeinde) then none
  else match nachGesetz a.vereinbarung, a.pflicht with
    | .ja, .ja => some ⟨betrag * a.schuelerGemeinde, a.gesamtSchueler⟩
    | .ja, .nein => some ⟨0, 1⟩
    | _, _ => none

/-- @key p21/abs1 — Beitragspflichtige Gemeinden leisten Beiträge zum Betriebs- und Investitionsaufwand von Schulen, die von
    Gemeinden oder Gemeindeverbänden erhalten werden.
    @key p21/abs2 — Betriebsaufwand (netto) durch die Gesamtzahl der Schüler mal Schüler der Gemeinde. -/
def betriebsanteil (betriebsaufwand : Nat) (a : Abrechnung) : Option Anteil := kopfquote betriebsaufwand a

/-- @key p21/abs3 — Fällt im Abrechnungsjahr `jahr` eine Jahresrate des im Jahr `entstehung` entstandenen Aufwandes an?
    „in den ersten 15 Jahren nach Entstehung“; Entstehungsjahr und fünfzehntes Jahr danach sind offen (siehe Kopf), ebenso
    alles für Aufwand vor 1998 (§ 36 Abs 1: alte Fassung, nicht gelesen). -/
def rateFaellt (entstehung jahr : Nat) : Wertung :=
  if entstehung < 1998 then .offen
  else if jahr < entstehung || entstehung + 15 < jahr then .nein
  else if jahr = entstehung || jahr = entstehung + 15 then .offen
  else .ja

/-- @key p21/abs3 — Anteil an der Jahresrate: zwei Drittel des Investitionsaufwandes (netto) in 15 Raten (Nenner 45), nach der
    Kopfquote des Abs 2. `none` für Aufwand vor 1998 (§ 36 Abs 1), vor 2019, für Schulen des Landes, bei maßgebender oder offener
    Vereinbarung (§ 20 Abs 7) und für die offenen Randjahre. -/
def investitionsanteil (investitionsaufwand entstehung : Nat) (a : Abrechnung) : Option Anteil :=
  if entstehung < 1998 then none
  else if a.jahr < 2019 || a.erhalter == .land || nachGesetz a.vereinbarung != .ja then none
  else match rateFaellt entstehung a.jahr with
    | .offen => none
    | .nein => some ⟨0, 1⟩
    | .ja => (kopfquote (2 * investitionsaufwand) a).map fun b =>
        if b.zaehler = 0 then ⟨0, 1⟩ else ⟨b.zaehler, b.nenner * 45⟩

/-! ## Sätze -/

/-- Eine bloß konkludente Zustimmung trägt in keinem Jahr (Rechtssatz des LVwG, ECLI:AT:LVWGVO:2020:LVwG.339.1.2020.R9). Ausgewiesen: folgt aus der Definition. -/
theorem konkludente_zustimmung_genuegt_nicht (jahr : Nat) : zustimmungGenuegt jahr .konkludent = .nein := rfl

/-- Ein Schulerhalter ist nie beitragspflichtig gegenüber seiner eigenen Schule. Ausgewiesen: folgt aus der Definition. -/
theorem schulerhalter_zahlt_keinen_beitrag (jahr : Nat) (s v : Bool) (f : Sprengelfremd) :
    beitragspflichtig jahr ⟨s, true, v, f⟩ = .nein := by
  simp [beitragspflichtig]

/-- Eine mündliche Vereinbarung ändert nichts: Es bleibt bei §§ 21 und 22. Ausgewiesen: folgt aus der Definition. -/
theorem muendliche_vereinbarung_ohne_wirkung : nachGesetz .muendlich = nachGesetz .keine := rfl

/-- Nach dem fünfzehnten Jahr fällt keine Rate mehr an, für jedes Entstehungsjahr. -/
theorem keine_rate_nach_fuenfzehn_jahren (entstehung jahr : Nat) (h0 : 1998 ≤ entstehung) (h : entstehung + 15 < jahr) :
    rateFaellt entstehung jahr = .nein := by
  have : ¬ entstehung < 1998 := by omega
  simp [rateFaellt, h, this]

example : rateFaellt 2010 2026 = .nein := keine_rate_nach_fuenfzehn_jahren 2010 2026 (by decide) (by decide)

/-! ## Beispiele -/

/-- Muster: Gemeindeschule, keine Vereinbarung, beitragspflichtig, 100 von 400 Schülern, Abrechnungsjahr 2026. -/
def muster : Abrechnung := ⟨2026, .gemeinde, .keine, .ja, 400, 100⟩

example : betriebsanteil 1000000 muster = some ⟨100000000, 400⟩ := by decide
example : betriebsanteil 1000000 { muster with jahr := 2019 } = some ⟨100000000, 400⟩ := by decide
example : betriebsanteil 1000000 { muster with jahr := 2018 } = none := by decide
example : betriebsanteil 1000000 { muster with erhalter := .gemeindeverband } = some ⟨100000000, 400⟩ := by decide
example : betriebsanteil 1000000 { muster with erhalter := .land } = none := by decide
example : betriebsanteil 1000000 { muster with vereinbarung := .schriftlich .ja } = none := by decide
example : betriebsanteil 1000000 { muster with vereinbarung := .schriftlich .nein } = some ⟨100000000, 400⟩ := by decide
example : betriebsanteil 1000000 { muster with vereinbarung := .schriftlich .offen } = none := by decide
example : betriebsanteil 1000000 { muster with vereinbarung := .muendlich } = some ⟨100000000, 400⟩ := by decide
example : betriebsanteil 1000000 { muster with pflicht := .nein } = some ⟨0, 1⟩ := by decide
example : betriebsanteil 1000000 { muster with pflicht := .offen } = none := by decide
example : betriebsanteil 1000000 { muster with gesamtSchueler := 0, schuelerGemeinde := 0 } = none := by decide
example : betriebsanteil 1000000 { muster with schuelerGemeinde := 401 } = none := by decide
example : betriebsanteil 1000000 { muster with schuelerGemeinde := 400 } = some ⟨400000000, 400⟩ := by decide
/-- Ohne Rundung: 1 000 Cent auf 3 Schüler. -/
example : betriebsanteil 1000 { muster with gesamtSchueler := 3, schuelerGemeinde := 1 } = some ⟨1000, 3⟩ := by decide

example : rateFaellt 2010 2009 = .nein := by decide
example : rateFaellt 2010 2010 = .offen := by decide
example : rateFaellt 2010 2011 = .ja := by decide
example : rateFaellt 2010 2024 = .ja := by decide
example : rateFaellt 2010 2025 = .offen := by decide
example : rateFaellt 2010 2026 = .nein := by decide

/-- Aufwand 30 000 Euro, entstanden 2015: zwei Drittel durch 15, davon ein Viertel. -/
example : investitionsanteil 3000000 2015 muster = some ⟨600000000, 18000⟩ := by decide
example : investitionsanteil 3000000 2010 muster = some ⟨0, 1⟩ := by decide
example : investitionsanteil 3000000 2010 { muster with vereinbarung := .schriftlich .ja } = none := by decide
example : investitionsanteil 3000000 2010 { muster with erhalter := .land } = none := by decide
example : investitionsanteil 3000000 2011 muster = none := by decide
example : investitionsanteil 3000000 1997 muster = none := by decide
example : investitionsanteil 3000000 2015 { muster with pflicht := .nein } = some ⟨0, 1⟩ := by decide

example : investitionsaufwandNetto 3000000 500000 = 2500000 := by decide
example : betriebsaufwandNetto 100000 10000 30000 = 60000 := by decide
example : betriebsaufwandNetto 100000 10000 95000 = 0 := by decide

/-- Gemeinde im Sprengel, nicht Erhalterin. -/
example : beitragspflichtig 2026 ⟨true, false, false, .kein⟩ = .ja := by decide
/-- Verbandsangehörige Gemeinde bei einer Verbandsschule. -/
example : beitragspflichtig 2026 ⟨true, false, true, .kein⟩ = .nein := by decide
example : beitragspflichtig 2018 ⟨true, false, false, .kein⟩ = .offen := by decide
example : beitragspflichtig 2026 ⟨false, false, false, .kein⟩ = .nein := by decide
example : beitragspflichtig 2026 ⟨false, false, false, .foerderbedarf true true .ja .bescheid⟩ = .ja := by decide
example : beitragspflichtig 2026 ⟨false, false, false, .foerderbedarf true true .offen .bescheid⟩ = .offen := by decide
example : beitragspflichtig 2026 ⟨false, false, false, .foerderbedarf true false .ja .bescheid⟩ = .nein := by decide
example : beitragspflichtig 2026 ⟨false, false, false, .foerderbedarf false true .ja .bescheid⟩ = .nein := by decide
/-- Feststehend schlägt offen: ohne Zustimmung nein, auch wenn der Förderbedarf strittig ist. -/
example : beitragspflichtig 2026 ⟨false, false, false, .foerderbedarf true true .offen .keine⟩ = .nein := by decide
example : beitragspflichtig 2026 ⟨false, false, false, .ausgeschlossen true true .bescheid⟩ = .ja := by decide
example : beitragspflichtig 2026 ⟨false, false, false, .ausgeschlossen true false .bescheid⟩ = .nein := by decide

example : zustimmungGenuegt 2020 (.ausdruecklich ⟨2019, 9, 1⟩) = .ja := by decide
example : zustimmungGenuegt 2021 (.ausdruecklich ⟨2019, 9, 1⟩) = .offen := by decide
example : zustimmungGenuegt 2022 (.ausdruecklich ⟨2021, 8, 31⟩) = .offen := by decide
example : zustimmungGenuegt 2022 (.ausdruecklich ⟨2021, 9, 1⟩) = .offen := by decide
example : zustimmungGenuegt 2022 (.ausdruecklich ⟨2022, 1, 18⟩) = .offen := by decide
example : zustimmungGenuegt 2022 (.ausdruecklich ⟨2022, 1, 19⟩) = .nein := by decide

end AustrianLawLean.VlbgSchulerhaltungsG.Beitraege
