import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.GmbHG.Liquidation89
import AustrianLawLean.Grundlagen.Fristende

/-!
# Aktiengesellschaft: Verteilung, Gläubigerschutz und Schluss der Abwicklung (§§ 212 bis 214 AktG)

Was nach den Schulden übrig bleibt, geht an die Aktionäre (§ 212). Vorher müssen die Gläubiger geschützt sein: Ein Jahr Wartezeit nach dem dritten Aufruf, Hinterlegung und
Sicherheit (§ 213). Am Ende steht der Schluss der Abwicklung mit Löschung (§ 214). Das Modul rechnet die Verteilung in Cent und weist Rundungsreste aus. Jede Funktion bekommt den Tag,
für den sie antworten soll; vor dem 1. August 2009 ist die Antwort `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 212 (`NOR40109354`), § 213 (`NOR40109355`), § 214 (`NOR40109356`), alle seit 1. August 2009.
Die Vorfassungen (§ 212 vom 1. Jänner 1999, § 213 vom 1. Jänner 1966, § 214 vom 1. Jänner 1991, je bis 31. Juli 2009) werden nicht gerechnet.

Zitate:
* **§ 212 AktG:**
  * § 212 Abs 1 AktG: „Das nach der Berichtigung der Schulden verbleibende Vermögen der Gesellschaft wird unter die Aktionäre verteilt.“
  * § 212 Abs 2 AktG: „Die Verteilung geschieht nach den Anteilen am Grundkapital, wenn nicht mehrere Gattungen von Aktien mit verschiedenen Rechten bei der Verteilung des Gesellschaftsvermögens vorhanden sind.“
  * § 212 Abs 3 Satz 1 AktG: „Sind die Einlagen nicht auf alle Aktien in demselben Verhältnis geleistet, so werden die auf Grundkapital geleisteten Einlagen erstattet und ein Überschuß nach den Anteilen am Grundkapital verteilt.“
  * § 212 Abs 3 Satz 2 AktG: „Reicht das Vermögen zur Erstattung der Einlagen nicht aus, so haben die Aktionäre den Verlust nach ihren Anteilen am Grundkapital zu tragen; die noch ausstehenden Einlagen sind, soweit nötig, einzuziehen.“
* **§ 213 AktG:**
  * § 213 Abs 1 AktG: „Das Vermögen darf nur verteilt werden, wenn ein Jahr seit dem Tag verstrichen ist, an dem der Aufruf der Gläubiger (§ 208) zum drittenmal veröffentlicht worden ist.“
  * § 213 Abs 2 AktG: „Meldet sich ein bekannter Gläubiger nicht, so ist der geschuldete Betrag für ihn zu hinterlegen, wenn ein Recht zur Hinterlegung besteht.“
  * § 213 Abs 3 AktG: „Kann eine Verbindlichkeit zurzeit nicht berichtigt werden oder ist sie streitig, so darf das Vermögen nur verteilt werden, wenn dem Gläubiger Sicherheit geleistet ist.“
* **§ 214 AktG:**
  * § 214 Abs 1 Satz 1 AktG: „Ist die Abwicklung beendet und die Schlußrechnung gelegt, so haben die Abwickler den Schluß der Abwicklung zum Firmenbuch anzumelden.“
  * § 214 Abs 1 Satz 2 AktG: „Der Schluß der Abwicklung ist einzutragen, die Gesellschaft ist zu löschen.“
  * § 214 Abs 2 AktG: „Die Bücher und Schriften der Gesellschaft sind an einem vom Gericht bestimmten sicheren Ort zur Aufbewahrung auf sieben Jahre zu hinterlegen.“
  * § 214 Abs 3 AktG: „Das Gericht hat auf Antrag eines Aktionärs oder eines Gläubigers diesem aus wichtigem Grund die Einsicht der Bücher und Schriften zu gestatten.“
  * § 214 Abs 4 AktG: „Stellt sich nachträglich heraus, daß weitere Abwicklungsmaßnahmen nötig sind, so hat auf Antrag eines Beteiligten das Gericht die bisherigen Abwickler neu zu bestellen oder andere Abwickler zu berufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: Rechtssätze ‚AktG §212‘ keine Treffer, ‚AktG §213‘ einer, ‚AktG §214‘ zwei; Suche ‚Vollbeendigung UND Aktiengesellschaft UND Löschung‘ ein Rechtssatz (RS0049388), acht
Entscheidungstexte; Suche ‚Nachtragsliquidation UND Aktiengesellschaft‘ kein Rechtssatz, sechs Entscheidungstexte. Gelesen sind die vier genannten Rechtssätze und 6Ob178/14s in Auszügen; die übrigen Entscheidungstexte nicht.

* **OGH RS0049468** (1Ob548/23, `ECLI:AT:OGH0002:1923:RS0049468`, 25. September 1923, noch zum AHGB, also früheres Recht), zu § 213: »Wurde mit der Verteilung des Gesellschaftsvermögens einer Aktiengesellschaft bereits begonnen, so kann dieser auf Antrag eines Gläubigers nur mehr der Erlag des Forderungsbetrages oder die angemessene Sicherstellung der Forderung aufgetragen werden.«
  Nicht gerechnet: Antrag und Gerichtsentscheidung nach verbotener Verteilung.
* **OGH RS0049388** (8Ob605/90, `ECLI:AT:OGH0002:1990:RS0049388`, zu §§ 203 und 205 AktG): »Es ist ein allgemeiner Grundsatz des Gesellschaftsrechtes und sonstigen Körperschaftsrechtes, dass rechtlich selbständige Organisationen, die nach Auflösung ins Liquidationsstadium treten, damit noch nicht ihre rechtliche Selbständigkeit verlieren, sondern bis zu ihrer Vollbeendigung beibehalten.«
  Ob die Gesellschaft nach der Löschung noch besteht, rechnet `GmbHG.Liquidation89.fortbestand93` (bis zur Löschung ja; danach, solange Aktivvermögen da ist). Diese Rechtsprechung betrifft Körperschaften allgemein.
* **OGH RS0049400** (6Ob19/84, `ECLI:AT:OGH0002:1985:RS0049400`, zu § 214 Abs 4): »Solange die Löschung der Gesellschaft im Handelsregister für die Rechtspersönlichkeit bloß als deklaratorisch angesehen wird, besteht keine Notwendigkeit zwecks nachträglicher Liquidation die Wiedereintragung der Gesellschaft in das Handelsregister als unumgänglich anzunehmen.«
  Deshalb verlangt `nachtragsabwicklung214` keine Wiedereintragung.
* **OGH RS0049390** (1Ob290/50, `ECLI:AT:OGH0002:1950:RS0049390`, 31. Mai 1950, früheres Recht), zu § 214 Abs 4: »§ 214 Abs 4 AktG ist auf den Fall nicht anwendbar, daß das hervorgekommene Vermögen ausschließlich aus Rückstellungsansprüchen besteht.«
  Betrifft Rückstellungsansprüche der Nachkriegszeit; nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gattungen (§ 212 Abs 2):** Die Verteilung ‚nach den Anteilen am Grundkapital‘ gilt nur, ‚wenn nicht‘ Gattungen mit verschiedenen Rechten bei der Verteilung vorhanden sind. Was dann gilt, sagt § 212 nicht (die Satzung, § 11): ‚nicht geregelt‘.
* **Beginn der sieben Jahre (§ 214 Abs 2):** Der Text nennt keinen Anfang; gerechnet wird ab der Hinterlegung. § 93 Abs 3 GmbHG beginnt mit dem Schluss des Kalenderjahres.
* **Freier Tag am Ende des Jahres (§ 213 Abs 1):** Fällt der Jahrestag auf ein Wochenende oder einen Feiertag, kommen die Verschiebung auf den nächsten Werktag und der bloße Zeitablauf in Betracht.
  Die Tage nach dem Jahrestag bis einschließlich dieses Werktags sind `offen`, gleich wie bei der Sperrfrist der GmbH (`GmbHG.Liquidation89.sperrfristEnde91`).

## Befunde

* **Die Aktionäre bekommen nach Anteilen am Grundkapital (`verteilung212_gleiche_quote`), nie mehr als vorhanden ist (`summe212_nach_anteilen_hoechstens_vermoegen`).** Cent, die beim Teilen übrig bleiben, sind der ausgewiesene Rest.
* **Haben die Aktionäre ungleich viel eingezahlt, bekommt zuerst jeder seine Einlage zurück; der Verlust trifft alle nach Anteilen (`ausgleich212_beispiel`):** Wer noch nicht voll bezahlt hat, muss dann nachzahlen, damit die anderen nicht mehr als ihren Anteil verlieren.
* **Ein Aufgeld wird nicht wie eine Einlage auf das Grundkapital zurückgezahlt (`aufgeld212_unerheblich`).**
* **Ein Jahr nach dem dritten Aufruf, bei der GmbH drei Monate nach einer Veröffentlichung (`jahr213_ag_gegen_gmbh`).**
* **Streitige oder noch nicht fällige Schulden sperren die Verteilung, bis Sicherheit geleistet ist (`sicherheit213_beispiele`).**
* **Die Löschung folgt erst auf den Schluss der Abwicklung; kommt später noch Arbeit dazu, bestellt das Gericht wieder Abwickler (`schluss214_beispiele`).**

**Annahmen:** (1) Kodierung: `besteht` = Pflicht, Befugnis oder Rechtsfolge, `ausgeschlossen` = eine notwendige Bedingung fehlt oder die Folge ist ausgeschlossen, `nichtGeregelt` = der Text sagt nichts, `offen` = eine Wertung fehlt.
(2) Beträge in Cent. Die Schulden sind bereits berichtigt; `vermoegen` ist der Rest (§ 212 Abs 1). (3) Jede Aktionärin und jeder Aktionär zählt mit dem Anteil am Grundkapital und den darauf geleisteten Einlagen; geleistet ist nie mehr als der Anteil.
(4) Rundung: Auszahlungen werden abgerundet, Nachzahlungen aufgerundet; der Rest ist ausgewiesen.

## Nicht modelliert

* Der Gläubigeraufruf selbst (§ 208) und die Bekanntmachung (§ 18).
* @nicht-modelliert 10002070/p212/abs1: Verweist nur auf die Verteilung nach den folgenden Absätzen unter die Aktionäre; der Rest nach den Schulden ist die Eingabe von `verteilung212`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 212, 213, 214 AktG, OGH RS0049468, RS0049388, RS0049400 | `verteilung212_gleiche_quote`, `ausgleich212_beispiel`, `jahr213_ag_gegen_gmbh`, `schluss214_beispiele`

namespace AustrianLawLean.AktG.Verteilung212

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)

/-- Erster Tag der gelesenen Fassungen der §§ 212 bis 214. -/
def ab212 : Datum := ⟨2009, 8, 1⟩

/-! ## Verteilung (§ 212) -/

/-- Eine Aktionärin oder ein Aktionär: Anteil am Grundkapital und darauf geleistete Einlagen, in Cent; ein Aufgeld ist keine Einlage auf das Grundkapital. -/
structure Aktionaer212 where
  /-- Anteil am Grundkapital. -/
  anteil : Nat
  /-- Auf diesen Anteil geleistete Einlagen. -/
  geleistet : Nat
  /-- Darüber hinaus gezahltes Aufgeld. -/
  aufgeld : Nat
  deriving DecidableEq, Repr

/-- Summe der Anteile (das Grundkapital). -/
def grundkapital212 (as : List Aktionaer212) : Nat := (as.map (·.anteil)).sum

/-- Summe der auf das Grundkapital geleisteten Einlagen. -/
def geleistet212 (as : List Aktionaer212) : Nat := (as.map (·.geleistet)).sum

/-- Sind die Einlagen auf alle Aktien in demselben Verhältnis geleistet (Kreuzmultiplikation)? -/
def gleicheQuote212 (as : List Aktionaer212) : Bool :=
  as.all fun a => as.all fun b => a.geleistet * b.anteil == b.geleistet * a.anteil

/-- Was die Verteilung ergibt: Auszahlung und Nachzahlung je Aktionär (in der Reihenfolge der Eingabe) und der Rest aus der Rundung. -/
structure Ergebnis212 where
  auszahlung : List Nat
  nachzahlung : List Nat
  rest : Nat
  deriving DecidableEq, Repr

/-- Das Ergebnis der Verteilung. -/
inductive Verteilung212 where
  /-- Die Verteilung steht fest. -/
  | verteilt (e : Ergebnis212)
  /-- Gattungen mit verschiedenen Rechten: § 212 sagt nicht, wie verteilt wird. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Auszahlungen und Nachzahlungen bei Verteilung nach den Anteilen am Grundkapital (Abs 2). -/
def nachAnteilen212 (vermoegen : Nat) (as : List Aktionaer212) : Ergebnis212 :=
  let aus := as.map fun a => vermoegen * a.anteil / grundkapital212 as
  ⟨aus, as.map fun _ => 0, vermoegen - aus.sum⟩

/-- Verteilung mit Erstattung der Einlagen und Überschuss nach Anteilen (Abs 3 Satz 1): Vermögen mindestens so groß wie die Einlagen. -/
def mitUeberschuss212 (vermoegen : Nat) (as : List Aktionaer212) : Ergebnis212 :=
  let s := geleistet212 as
  let aus := as.map fun a => a.geleistet + (vermoegen - s) * a.anteil / grundkapital212 as
  ⟨aus, as.map fun _ => 0, vermoegen - aus.sum⟩

/-- Verlust nach Anteilen (Abs 3 Satz 2): Jede Aktionärin und jeder Aktionär trägt vom Fehlbetrag den Anteil am Grundkapital. Wer mehr zu tragen hat, als er geleistet hat,
    muss die Differenz nachzahlen (nie mehr als die ausstehende Einlage); die übrigen erhalten ihre Einlage abzüglich des Anteils am Verlust. -/
def mitVerlust212 (vermoegen : Nat) (as : List Aktionaer212) : Ergebnis212 :=
  let g := grundkapital212 as
  let v := geleistet212 as - vermoegen
  let aus := as.map fun a => (a.geleistet * g - v * a.anteil) / g
  let nach := as.map fun a => (v * a.anteil - a.geleistet * g + (g - 1)) / g
  ⟨aus, nach, vermoegen + nach.sum - aus.sum⟩

/-- **§ 212 Abs 2 und 3:** Die Verteilung des nach den Schulden verbleibenden Vermögens. Bei Gattungen mit verschiedenen Rechten ‚nicht geregelt‘. Sind alle Einlagen in demselben
    Verhältnis geleistet, nach Anteilen am Grundkapital; sonst zuerst Erstattung der Einlagen, dann Überschuss oder Verlust nach Anteilen. Kein Grundkapital oder mehr geleistet als der
    Anteil: `none`.
    * @key 10002070/p212/abs2
    * @key 10002070/p212/abs3/satz1
    * @key 10002070/p212/abs3/satz2 -/
def verteilung212 (tag : Datum) (verschiedeneGattungsrechte : Bool) (vermoegen : Nat) (as : List Aktionaer212) : Option Verteilung212 :=
  if grundkapital212 as = 0 || as.any (fun a => a.anteil < a.geleistet) then none
  else giltAb ab212 tag (
    if verschiedeneGattungsrechte then .nichtGeregelt
    else if gleicheQuote212 as then .verteilt (nachAnteilen212 vermoegen as)
    else if geleistet212 as ≤ vermoegen then .verteilt (mitUeberschuss212 vermoegen as)
    else .verteilt (mitVerlust212 vermoegen as))

/-! ## Gläubigerschutz (§ 213) -/

/-- **§ 213 Abs 1:** Ende des Jahres seit der dritten Veröffentlichung des Aufrufs. Ein freier Jahrestag lässt offen, ob es auf den nächsten Werktag rückt (wie
    `GmbHG.Liquidation89.sperrfristEnde91`).
    * @key 10002070/p213/abs1 -/
def jahresEnde213 (k : Fristkalender) (dritteVeroeffentlichung : KalenderTag) : Ende :=
  AustrianLawLean.GmbHG.Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (Datum.plusJahre dritteVeroeffentlichung.val 1).toTag

/-- **§ 213 Abs 1:** Ist das Jahr am Tag `tag` verstrichen? Bis zum Jahrestag `nein`, danach `ja`; bei freiem Jahrestag bis zum nächsten Werktag `offen`.
    Ohne dritte Veröffentlichung läuft nichts.
    * @key 10002070/p213/abs1 -/
def jahrVerstrichen213 (k : Fristkalender) (dritteVeroeffentlichung : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  match dritteVeroeffentlichung with
  | none => .nein
  | some v => Wertung.nicht ((jahresEnde213 k v).rechtzeitig tag.val.toTag)

/-- **§ 213 Abs 1 und 3:** Darf das Vermögen am Tag `tag` verteilt werden? Vor Ablauf des Jahres `ausgeschlossen`. Ist eine Verbindlichkeit zurzeit nicht zu berichtigen oder streitig,
    ist zusätzlich die Sicherheit für den Gläubiger eine notwendige Bedingung. Sind die Bedingungen erfüllt, ‚nicht geregelt‘ (nur notwendige Bedingungen). Ist offen, ob das
    Jahr abgelaufen ist, und steht keine andere Bedingung entgegen: `offen`.
    * @key 10002070/p213/abs1
    * @key 10002070/p213/abs3 -/
def verteilungZulaessig213 (k : Fristkalender) (dritteVeroeffentlichung : Option KalenderTag) (tag : KalenderTag) (nichtZuBerichtigen streitig : Wertung) (sicherheitGeleistet : Bool) : Option Ausgang :=
  let sicher : Ausgang := notwendigeBedingung (Wertung.oder (Wertung.nicht (Wertung.oder nichtZuBerichtigen streitig)) (Wertung.ofBool sicherheitGeleistet))
  giltAb ab212 tag.val (match jahrVerstrichen213 k dritteVeroeffentlichung tag with
    | .nein => .ausgeschlossen
    | .ja => sicher
    | .offen => if sicher = .ausgeschlossen then .ausgeschlossen else .offen)

/-- **§ 213 Abs 2:** Ist der Betrag für einen bekannten Gläubiger, der sich nicht meldet, zu hinterlegen? ‚wenn ein Recht zur Hinterlegung besteht‘ (§ 1425 ABGB; Wertung): sonst sagt der Absatz nichts.
    * @key 10002070/p213/abs2 -/
def hinterlegung213 (tag : Datum) (bekannt meldetSich : Bool) (rechtZurHinterlegung : Wertung) : Option Ausgang :=
  giltAb ab212 tag (if bekannt && !meldetSich then folgeWenn rechtZurHinterlegung else .nichtGeregelt)

/-! ## Schluss (§ 214) -/

/-- **§ 214 Abs 1 Satz 1:** Müssen die Abwickler den Schluss der Abwicklung anmelden? Wenn die Abwicklung beendet und die Schlussrechnung gelegt ist.
    * @key 10002070/p214/abs1/satz1 -/
def schlussAnmeldung214 (tag : Datum) (beendet schlussrechnung : Wertung) : Option Ausgang :=
  giltAb ab212 tag (folgeWenn (Wertung.und beendet schlussrechnung))

/-- **§ 214 Abs 1 Satz 2:** Ist die Gesellschaft zu löschen? Auf die Anmeldung des Schlusses hin ist er einzutragen und die Gesellschaft zu löschen.
    * @key 10002070/p214/abs1/satz2 -/
def loeschung214 (tag : Datum) (beendet schlussrechnung : Wertung) (angemeldet : Bool) : Option Ausgang :=
  giltAb ab212 tag (folgeWenn (Wertung.und (Wertung.und beendet schlussrechnung) (Wertung.ofBool angemeldet)))

/-- **§ 214 Abs 2:** Sind die Bücher am Tag `tag` noch aufzubewahren? Sieben Jahre ab der Hinterlegung an dem vom Gericht bestimmten Ort: bis zum Jahrestag `besteht`, danach
    ‚nicht geregelt‘. Ein Tag vor der Hinterlegung: `none`.
    * @key 10002070/p214/abs2 -/
def aufbewahrung214 (hinterlegt tag : KalenderTag) : Option Ausgang :=
  if Datum.lt tag.val hinterlegt.val then none
  else giltAb ab212 tag.val (if Datum.lt (Datum.plusJahre hinterlegt.val 7) tag.val then .nichtGeregelt else .besteht)

/-- Wer die Einsicht verlangt. -/
inductive Person214 where
  | aktionaer
  | glaeubiger
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 214 Abs 3:** Muss das Gericht die Einsicht gestatten? Aktionärinnen, Aktionären und Gläubigern auf Antrag aus wichtigem Grund; andere nennt der Absatz nicht.
    * @key 10002070/p214/abs3 -/
def einsicht214 (tag : Datum) (p : Person214) (antrag : Bool) (wichtigerGrund : Wertung) : Option Ausgang :=
  giltAb ab212 tag (match p with
    | .sonstiger => .nichtGeregelt
    | _ => if antrag then folgeWenn wichtigerGrund else .nichtGeregelt)

/-- **§ 214 Abs 4:** Muss das Gericht Abwickler neu bestellen oder andere berufen? Auf Antrag eines Beteiligten, wenn weitere Abwicklungsmaßnahmen nötig sind.
    * @key 10002070/p214/abs4 -/
def nachtragsabwicklung214 (tag : Datum) (antragEinesBeteiligten : Bool) (massnahmenNoetig : Wertung) : Option Ausgang :=
  giltAb ab212 tag (if antragEinesBeteiligten then folgeWenn massnahmenNoetig else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 212 Abs 2:** 900 Cent Vermögen auf Anteile 100, 200 und 300 gehen als 150, 300 und 450; 100 Cent auf drei gleiche Anteile lassen 1 Cent Rest. -/
theorem verteilung212_gleiche_quote :
    verteilung212 ⟨2026, 12, 24⟩ false 900 [⟨100, 100, 0⟩, ⟨200, 200, 0⟩, ⟨300, 300, 0⟩] = some (.verteilt ⟨[150, 300, 450], [0, 0, 0], 0⟩) ∧
    verteilung212 ⟨2026, 12, 24⟩ false 100 [⟨100, 100, 0⟩, ⟨100, 100, 0⟩, ⟨100, 100, 0⟩] = some (.verteilt ⟨[33, 33, 33], [0, 0, 0], 1⟩) ∧
    verteilung212 ⟨2026, 12, 24⟩ false 0 [⟨100, 50, 0⟩, ⟨300, 150, 0⟩] = some (.verteilt ⟨[0, 0], [0, 0], 0⟩) ∧
    verteilung212 ⟨2026, 12, 24⟩ true 900 [⟨100, 100, 0⟩] = some .nichtGeregelt ∧
    verteilung212 ⟨2026, 12, 24⟩ false 900 [⟨100, 101, 0⟩] = none ∧ verteilung212 ⟨2026, 12, 24⟩ false 900 [] = none ∧
    verteilung212 ⟨2009, 7, 31⟩ false 900 [⟨100, 100, 0⟩] = none := by decide

/-- **§ 212 Abs 3:** A hat 50 voll, B von 50 nur 25 eingezahlt. Bei 25 Vermögen trägt jeder 25 Verlust: A bekommt 25, B nichts. Bei 15 Vermögen trägt jeder 30: A bekommt 20, B zahlt
    5 nach. Bei 85 Vermögen bekommt jeder die Einlage zurück und die Hälfte des Überschusses. -/
theorem ausgleich212_beispiel :
    verteilung212 ⟨2026, 12, 24⟩ false 25 [⟨50, 50, 0⟩, ⟨50, 25, 0⟩] = some (.verteilt ⟨[25, 0], [0, 0], 0⟩) ∧
    verteilung212 ⟨2026, 12, 24⟩ false 15 [⟨50, 50, 0⟩, ⟨50, 25, 0⟩] = some (.verteilt ⟨[20, 0], [0, 5], 0⟩) ∧
    verteilung212 ⟨2026, 12, 24⟩ false 85 [⟨50, 50, 0⟩, ⟨50, 25, 0⟩] = some (.verteilt ⟨[55, 30], [0, 0], 0⟩) ∧
    verteilung212 ⟨2026, 12, 24⟩ false 0 [⟨50, 50, 0⟩, ⟨50, 25, 0⟩] = some (.verteilt ⟨[12, 0], [0, 13], 1⟩) := by decide

/-- **§ 212 Abs 3 Satz 1 (‚auf Grundkapital geleisteten Einlagen‘):** Ein Aufgeld ändert an der Verteilung nichts, für jede Gesellschaft. -/
theorem aufgeld212_unerheblich (tag : Datum) (gattungen : Bool) (vermoegen : Nat) (as : List Aktionaer212) :
    verteilung212 tag gattungen vermoegen (as.map fun a => { a with aufgeld := 0 }) = verteilung212 tag gattungen vermoegen as := by
  have hg : grundkapital212 (as.map fun a => { a with aufgeld := 0 }) = grundkapital212 as := by
    simp [grundkapital212, List.map_map, Function.comp_def]
  have hl : geleistet212 (as.map fun a => { a with aufgeld := 0 }) = geleistet212 as := by
    simp [geleistet212, List.map_map, Function.comp_def]
  have hq : gleicheQuote212 (as.map fun a => { a with aufgeld := 0 }) = gleicheQuote212 as := by
    simp [gleicheQuote212, List.all_map, Function.comp_def]
  have ha : ((as.map fun a => { a with aufgeld := 0 }).any fun a => decide (a.anteil < a.geleistet)) = as.any fun a => decide (a.anteil < a.geleistet) := by
    simp [List.any_map, Function.comp_def]
  have hn : nachAnteilen212 vermoegen (as.map fun a => { a with aufgeld := 0 }) = nachAnteilen212 vermoegen as := by
    simp only [nachAnteilen212, hg, List.map_map, Function.comp_def]
  have hu : mitUeberschuss212 vermoegen (as.map fun a => { a with aufgeld := 0 }) = mitUeberschuss212 vermoegen as := by
    simp only [mitUeberschuss212, hg, hl, List.map_map, Function.comp_def]
  have hv : mitVerlust212 vermoegen (as.map fun a => { a with aufgeld := 0 }) = mitVerlust212 vermoegen as := by
    simp only [mitVerlust212, hg, hl, List.map_map, Function.comp_def]
  simp only [verteilung212, hg, hl, hq, ha, hn, hu, hv]

/-- Zwei abgerundete Quotienten sind zusammen nie mehr als der abgerundete Quotient der Summe. -/
theorem div_add_div_le212 (a b g : Nat) : a / g + b / g ≤ (a + b) / g := by
  rcases Nat.eq_zero_or_pos g with h | h
  · subst h; simp
  · rw [Nat.le_div_iff_mul_le h, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)

/-- Die Summe der abgerundeten Anteile ist nie größer als der abgerundete Anteil der Summe. -/
theorem summe_div_le212 (v g : Nat) (l : List Nat) : (l.map fun a => v * a / g).sum ≤ v * l.sum / g := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.le_trans (Nat.add_le_add_left ih _) (div_add_div_le212 _ _ _)

/-- **§ 212 Abs 2:** Die Auszahlungen nach Anteilen übersteigen das Vermögen nie; zusammen mit dem Rest ergeben sie genau das Vermögen. -/
theorem summe212_nach_anteilen_hoechstens_vermoegen (vermoegen : Nat) (as : List Aktionaer212) (h : 0 < grundkapital212 as) :
    (nachAnteilen212 vermoegen as).auszahlung.sum ≤ vermoegen ∧
    (nachAnteilen212 vermoegen as).auszahlung.sum + (nachAnteilen212 vermoegen as).rest = vermoegen := by
  have hle : (nachAnteilen212 vermoegen as).auszahlung.sum ≤ vermoegen := by
    have e : (nachAnteilen212 vermoegen as).auszahlung = ((as.map (·.anteil)).map fun a => vermoegen * a / grundkapital212 as) := by
      simp [nachAnteilen212, List.map_map, Function.comp_def]
    rw [e]
    refine Nat.le_trans (summe_div_le212 _ _ _) ?_
    change vermoegen * grundkapital212 as / grundkapital212 as ≤ vermoegen
    rw [Nat.mul_div_cancel _ h]
    exact Nat.le_refl _
  refine ⟨hle, ?_⟩
  have r : (nachAnteilen212 vermoegen as).rest = vermoegen - (nachAnteilen212 vermoegen as).auszahlung.sum := rfl
  omega

/-- **§ 213 Abs 1:** Dritte Veröffentlichung am 15. Jänner 2026: Am Jahrestag noch nicht, ab 16. Jänner 2027 darf verteilt werden. Bei der GmbH (eine Veröffentlichung, drei
    Monate) endet die Sperrfrist schon am 15. April 2026. Dritte Veröffentlichung am 16. Jänner 2026: Der Jahrestag ist ein Samstag, der 17. und 18. Jänner 2027 sind offen,
    ab 19. Jänner steht der Ablauf fest. -/
theorem jahr213_ag_gegen_gmbh :
    jahrVerstrichen213 argKalender (some (kt 2026 1 15)) (kt 2027 1 15) = .nein ∧
    jahrVerstrichen213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) = .ja ∧
    jahrVerstrichen213 argKalender none (kt 2030 1 1) = .nein ∧
    jahrVerstrichen213 argKalender (some (kt 2026 1 16)) (kt 2027 1 16) = .nein ∧
    jahrVerstrichen213 argKalender (some (kt 2026 1 16)) (kt 2027 1 17) = .offen ∧
    jahrVerstrichen213 argKalender (some (kt 2026 1 16)) (kt 2027 1 18) = .offen ∧
    jahrVerstrichen213 argKalender (some (kt 2026 1 16)) (kt 2027 1 19) = .ja ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 16)) (kt 2027 1 18) .nein .nein false = some .offen ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 16)) (kt 2027 1 18) .nein .ja false = some .ausgeschlossen ∧
    AustrianLawLean.GmbHG.Liquidation89.verteilung91 argKalender (some (kt 2026 1 15)) (kt 2026 4 16) .ja = some .nichtGeregelt ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2026 4 16) .nein .nein false = some .ausgeschlossen := by decide +kernel

/-- **§ 213 Abs 3:** Nach Ablauf des Jahres sperrt eine streitige oder noch nicht fällige Schuld, bis Sicherheit geleistet ist; ohne Ablauf hilft die Sicherheit nicht. -/
theorem sicherheit213_beispiele :
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) .nein .nein false = some .nichtGeregelt ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) .nein .ja false = some .ausgeschlossen ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) .ja .nein false = some .ausgeschlossen ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) .nein .ja true = some .nichtGeregelt ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) .offen .nein false = some .offen ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 15) .nein .nein true = some .ausgeschlossen ∧
    verteilungZulaessig213 argKalender (some (kt 2008 1 15)) (kt 2009 7 31) .nein .nein true = none ∧
    hinterlegung213 ⟨2026, 12, 24⟩ true false .ja = some .besteht ∧ hinterlegung213 ⟨2026, 12, 24⟩ true false .nein = some .nichtGeregelt ∧
    hinterlegung213 ⟨2026, 12, 24⟩ true false .offen = some .offen ∧ hinterlegung213 ⟨2026, 12, 24⟩ true true .ja = some .nichtGeregelt ∧
    hinterlegung213 ⟨2026, 12, 24⟩ false false .ja = some .nichtGeregelt := by decide +kernel

/-- **§ 214:** Schluss, Löschung, sieben Jahre, Einsicht aus wichtigem Grund und Nachtragsabwicklung. Bei der GmbH behält ein Gesellschafter das Einsichtsrecht ohne Grund. -/
theorem schluss214_beispiele :
    schlussAnmeldung214 ⟨2026, 12, 24⟩ .ja .ja = some .besteht ∧ schlussAnmeldung214 ⟨2026, 12, 24⟩ .ja .nein = some .nichtGeregelt ∧
    schlussAnmeldung214 ⟨2026, 12, 24⟩ .nein .ja = some .nichtGeregelt ∧
    loeschung214 ⟨2026, 12, 24⟩ .ja .ja true = some .besteht ∧ loeschung214 ⟨2026, 12, 24⟩ .ja .ja false = some .nichtGeregelt ∧
    aufbewahrung214 (kt 2026 3 10) (kt 2033 3 10) = some .besteht ∧ aufbewahrung214 (kt 2026 3 10) (kt 2033 3 11) = some .nichtGeregelt ∧
    aufbewahrung214 (kt 2026 3 10) (kt 2026 3 9) = none ∧
    einsicht214 ⟨2026, 12, 24⟩ .aktionaer true .ja = some .besteht ∧ einsicht214 ⟨2026, 12, 24⟩ .glaeubiger true .nein = some .nichtGeregelt ∧
    einsicht214 ⟨2026, 12, 24⟩ .aktionaer false .ja = some .nichtGeregelt ∧ einsicht214 ⟨2026, 12, 24⟩ .sonstiger true .ja = some .nichtGeregelt ∧
    AustrianLawLean.GmbHG.Liquidation89.einsicht93 .gesellschafter false = .besteht ∧
    nachtragsabwicklung214 ⟨2026, 12, 24⟩ true .ja = some .besteht ∧ nachtragsabwicklung214 ⟨2026, 12, 24⟩ true .offen = some .offen ∧
    nachtragsabwicklung214 ⟨2026, 12, 24⟩ false .ja = some .nichtGeregelt ∧ nachtragsabwicklung214 ⟨2009, 7, 31⟩ true .ja = none := by decide +kernel

/-- **Fassungsgrenzen (§§ 212 bis 214):** Am Tag vor dem Beginn der Fassung keine Antwort, am ersten Tag eine. -/
theorem fassung212_grenzen :
    (verteilung212 ⟨2009, 7, 31⟩ false 100 [⟨100, 100, 0⟩]).isNone ∧ (verteilung212 ⟨2009, 8, 1⟩ false 100 [⟨100, 100, 0⟩]).isSome ∧
    verteilungZulaessig213 argKalender none (kt 2009 7 31) .nein .nein false = none ∧ verteilungZulaessig213 argKalender none (kt 2009 8 1) .nein .nein false = some .ausgeschlossen ∧
    hinterlegung213 ⟨2009, 7, 31⟩ true false .ja = none ∧ hinterlegung213 ⟨2009, 8, 1⟩ true false .ja = some .besteht ∧
    schlussAnmeldung214 ⟨2009, 7, 31⟩ .ja .ja = none ∧ schlussAnmeldung214 ⟨2009, 8, 1⟩ .ja .ja = some .besteht ∧
    loeschung214 ⟨2009, 7, 31⟩ .ja .ja true = none ∧ loeschung214 ⟨2009, 8, 1⟩ .ja .ja true = some .besteht ∧
    loeschung214 ⟨2009, 8, 1⟩ .ja .nein true = some .nichtGeregelt ∧ loeschung214 ⟨2009, 8, 1⟩ .nein .ja true = some .nichtGeregelt ∧
    aufbewahrung214 (kt 2009 7 31) (kt 2009 7 31) = none ∧ aufbewahrung214 (kt 2009 8 1) (kt 2009 8 1) = some .besteht ∧
    einsicht214 ⟨2009, 7, 31⟩ .aktionaer true .ja = none ∧ einsicht214 ⟨2009, 8, 1⟩ .aktionaer true .ja = some .besteht ∧
    nachtragsabwicklung214 ⟨2009, 7, 31⟩ true .ja = none ∧ nachtragsabwicklung214 ⟨2009, 8, 1⟩ true .ja = some .besteht := by decide +kernel

/-- **§ 212:** Gleiche Einzahlungsquote heißt gleiches Verhältnis von geleistet zu Anteil. -/
theorem quote212_beispiele :
    gleicheQuote212 [⟨200, 100, 0⟩, ⟨400, 200, 0⟩] = true ∧ gleicheQuote212 [⟨200, 100, 0⟩, ⟨400, 100, 0⟩] = false ∧
    gleicheQuote212 [⟨200, 200, 0⟩, ⟨400, 400, 0⟩] = true ∧
    verteilung212 ⟨2026, 12, 24⟩ false 1 [⟨1, 0, 0⟩, ⟨1, 1, 0⟩, ⟨1, 1, 0⟩] = some (.verteilt (mitVerlust212 1 [⟨1, 0, 0⟩, ⟨1, 1, 0⟩, ⟨1, 1, 0⟩])) ∧
    (mitVerlust212 1 [⟨1, 0, 0⟩, ⟨1, 1, 0⟩, ⟨1, 1, 0⟩]).nachzahlung = [1, 0, 0] ∧
    (verteilung212 ⟨2026, 12, 24⟩ false 0 [⟨10, 0, 0⟩]).isSome := by decide

end AustrianLawLean.AktG.Verteilung212
