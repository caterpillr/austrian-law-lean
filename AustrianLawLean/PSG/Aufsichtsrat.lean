import AustrianLawLean.AktG.AufsichtsratAufgaben
import AustrianLawLean.AktG.AufsichtsratSitzungen
import AustrianLawLean.GmbHG.Aufsichtsrat29
import AustrianLawLean.PSG.Stiftungsvorstand

/-!
# Aufsichtsrat der Privatstiftung: Wann es ihn braucht, wer hineindarf und was er tut (§§ 22 bis 26 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 22 (`NOR12037028`), § 23 (`NOR40124538`), § 24 (`NOR12037030`), § 25 (`NOR12037031`), § 26 (`NOR12037032`).

* **Die meisten Privatstiftungen brauchen keinen Aufsichtsrat.** Pflicht ist er bei mehr als 300 Arbeitnehmern im Durchschnitt des Vorjahrs: in der Privatstiftung selbst oder in den Unternehmen, die sie leitet oder an denen sie mehr als die Hälfte hält.
* **Der Stifter kann freiwillig einen vorsehen.**
* **Begünstigte und ihre Angehörigen** dürfen darin sitzen, aber nicht die Mehrheit haben.
* **Das Gericht bestellt die Mitglieder,** nur den ersten Aufsichtsrat bestellt der Stifter.
* **Er kontrolliert den Vorstand,** muss großen Geschäften zustimmen und schließt für die Privatstiftung die Verträge mit Mitgliedern des Vorstands.

Zum Vergleich mit früher dient § 23 (`NOR12037029`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 22 bis 26 (Justiz). 6 Ob 217/05p und 6 Ob 139/13d sind in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0120356** (6 Ob 217/05p): Für die einheitliche Leitung reicht »schon eine wenig intensive Einflussnahme in einem wichtigen Leitungsbereich«, etwa bei den Finanzen. Auch Enkelgesellschaften zählen, wenn sie über die Tochter geleitet werden. Bei der Beherrschung zählt nur die unmittelbare Beteiligung.
* **OGH RS0123562:** Dass Begünstigte nicht die Mehrheit haben dürfen, ist zwingend. Es muss nicht in der Stiftungsurkunde stehen.
* **OGH RS0123560:** Zustimmungsrechte dürfen nie so weit gehen, dass sie den Vorstand »faktisch lahm legen«.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 22 bis 26, ErläutRV 981 BlgNR XXIV. GP zu Art. 28.

## Befunde

* **Genau 300 Arbeitnehmer sind noch zu wenig** (`psg_aufsichtsrat_300`), genau 50 Prozent auch (`psg_aufsichtsrat_beteiligung`).
* **Einmal über 300 heißt drei Jahre Pflicht** (`psg_aufsichtsrat_feststellung`, `psg_aufsichtsrat_drei_jahre`), auch wenn die Zahl gleich wieder sinkt.
* **Die Hälfte ist keine Mehrheit** (`psg_aufsichtsrat_mehrheit`): Drei von sechs Mitgliedern dürfen Begünstigte sein.
* **§ 26 weicht von § 19 ab** (`psg_verguetung_aufsichtsrat`): Beim Vorstand entscheidet das Gericht nicht, wenn die Stiftungserklärung die Höhe regelt. Beim Aufsichtsrat fehlt dieser Vorbehalt; ob das Gericht auch dann entscheiden muss, ist offen.

## Auslegung

* **§ 22 Abs 1 Z 2:** Die Arbeitnehmer aller geleiteten und beherrschten Gesellschaften sind zusammengezählt, die der Privatstiftung selbst nicht. § 29 Abs 1 Z 3 GmbHG zählt sie dagegen mit.
* **§ 22 Abs 1 Z 2, bloße Verwaltung von Anteilen:** Wer nur Anteile verwaltet, leitet nicht (6 Ob 217/05p). Diese Eingabe entscheidet deshalb für beide Fälle.
* **§ 22 Abs 3 Satz 3:** Nur eine Änderung der Arbeitnehmerzahl ist drei Jahre lang gleichgültig. Fällt in dieser Zeit die letzte geleitete oder beherrschte Gesellschaft weg, ist offen, ob die Pflicht bleibt.
* **§ 23 Abs 2 Satz 3:** Zusammen über der Hälfte, getrennt aber nicht: Ob Begünstigte und ihre Beauftragten zusammenzuzählen sind, sagt Satz 3 anders als § 14 Abs 4 nicht. Das Ergebnis ist offen.
* **§ 24 Abs 2:** Sieht die Stiftungserklärung weiter einen Aufsichtsrat vor, bleibt er auch ohne gesetzliche Pflicht. So lesen es die Erläuterungen.
* **§ 24 Abs 3:** Mit wichtigem Grund kann ein Mitglied vielleicht auch sofort gehen; das sagt Abs 3 nicht ausdrücklich.
* **§ 24 Abs 3, vier Wochen:** Das Amt endet, weil die Zeit abläuft, nicht weil jemand etwas tut. Gerechnet ist deshalb der 28. Tag nach dem Zugang, auch wenn er auf einen Sonntag oder Feiertag fällt. Wer die Regeln für Fristen heranzieht, an deren Ende etwas zu tun ist, käme auf den nächsten Werktag. Das Mitglied kann auch einen späteren Tag nennen.
* **§ 25 Abs 1:** § 95 Abs 5 Z 3 AktG (Zweigniederlassungen) und alles ab Z 7 gelten nicht.

## Zeitlicher Bereich

§§ 22 und 24 bis 26 gelten unverändert seit 1. September 1993. Beauftragte erfasst § 23 seit 31. Dezember 2010. Die Verweise auf das AktG rechnen erst ab dem Beginn der dort gelesenen Fassung (`AktG.AufsichtsratAufgaben`, `AktG.AufsichtsratSitzungen`), davor kommt `none`.

## Nicht modelliert

* @nicht-modelliert p22/abs4: Arbeitnehmervertreter im Aufsichtsrat nach § 110 ArbVG.
* Zustimmungsrechte eines Beirats (`PSG.Organe`).
* Die Vergütung nach § 98 AktG, auf die nur die Erläuterungen verweisen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 26 PSG mit §§ 94 und 95 AktG, OGH RS0120356, RS0123562 (Aufsichtsratspflicht, Feststellung der Arbeitnehmerzahl, Zusammensetzung, Bestellung und Ende, Aufgaben, Vergütung) | `psg_aufsichtsrat_300`, `psg_aufsichtsrat_beteiligung`, `psg_aufsichtsrat_leitung`, `psg_aufsichtsrat_feststellung`, `psg_aufsichtsrat_drei_jahre`, `psg_aufsichtsrat_besetzung`, `psg_aufsichtsrat_mehrheit`, `psg_aufsichtsrat_bestellung`, `psg_aufsichtsrat_ruecktritt`, `psg_aufsichtsrat_zustimmung`, `psg_aufsichtsrat_einberufung`, `psg_verguetung_aufsichtsrat`

namespace AustrianLawLean.PSG.Aufsichtsrat

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Aufsichtsrat29 (Tochter29 erfasst29 durchschnittUebersteigt29 z3_29 naechsteFeststellung29 feststellungFaellig29 uebersteigtNachFeststellung29)
open AustrianLawLean.GmbHG.Aufsichtsrat30h (Geschaeft30j Grenzen30j Verlangender30j Gegenstand30j)
open AustrianLawLean.AktG.AufsichtsratAufgaben (Einsehender95)
open AustrianLawLean.AktG.AufsichtsratSitzungen (Verlangende94)
open AustrianLawLean.PSG.Stiftungsvorstand (Verguetungsregel Antragsteller)

/-! ## Wann es einen Aufsichtsrat braucht (§ 22) -/

/-- Eine Gesellschaft, an der die Privatstiftung beteiligt ist oder die sie leitet. -/
structure Tochter where
  /-- Inländische Kapitalgesellschaft oder inländische Genossenschaft? -/
  inlaendischeKapitalgesellschaftOderGenossenschaft : Bool
  /-- Leitet die Privatstiftung sie einheitlich, auch über eine Zwischengesellschaft? -/
  einheitlichGeleitet : Wertung
  /-- Unmittelbare Beteiligung (Cent). -/
  anteil : Nat
  /-- Kapital der Gesellschaft (Cent). -/
  kapital : Nat
  /-- Arbeitnehmer an den zwölf Monatsletzten des vorangegangenen Kalenderjahrs. -/
  monatsletzte : List Nat
  deriving DecidableEq, Repr

/-- Für die Zählung nach § 29 GmbHG, der dieselben Merkmale hat. -/
def Tochter.wieGmbH (t : Tochter) : Tochter29 :=
  ⟨if t.inlaendischeKapitalgesellschaftOderGenossenschaft then .aktiengesellschaft else .andere, t.einheitlichGeleitet, t.anteil, t.kapital, t.monatsletzte⟩

/-- Was die letzte Feststellung zum 1. Jänner ergeben hat (§ 22 Abs 3). -/
inductive LetzteFeststellung where
  /-- Nicht mehr als 300, oder es gab noch keine. Dann zählen die Zahlen des Vorjahrs. -/
  | nichtUeber300
  /-- Mehr als 300 eigene Arbeitnehmer (Abs 1 Z 1), und die drei Jahre laufen noch. -/
  | eigeneUeber300
  /-- Mehr als 300 in geleiteten oder beherrschten Gesellschaften (Abs 1 Z 2), und die drei Jahre laufen noch. -/
  | konzernUeber300
  deriving DecidableEq, Repr

/-- **§ 22 Abs 1, 2 und 3 Satz 3:** Muss es am Tag `tag` einen Aufsichtsrat geben? Z 1: mehr als 300 eigene Arbeitnehmer im Durchschnitt. Z 2: mehr als 300 in den inländischen
    Gesellschaften, die sie leitet oder mit mehr als 50 Prozent beherrscht, außer sie verwaltet nur ihre Anteile. Hat die letzte
    Feststellung mehr als 300 ergeben, ist die Zahl drei Jahre lang gleichgültig. `none` vor dem 1. September 1993 und bei unmöglichen Eingaben, etwa wenn nicht
    zwölf Monatszahlen vorliegen oder wenn sie eine Gesellschaft leitet und zugleich nur Anteile verwaltet.
    * @key p22/abs1/satz1
    * @key p22/abs1/z1
    * @key p22/abs1/z2
    * @key p22/abs2
    * @key p22/abs3/satz3 -/
def aufsichtsratspflicht (tag : KalenderTag) (letzte : LetzteFeststellung) (eigene : List Nat) (toechter : List Tochter) (verwaltetNurAnteile : Wertung) :
    Option Wertung :=
  if Datum.lt tag.1 ⟨1993, 9, 1⟩ || (verwaltetNurAnteile = .ja && toechter.any (·.einheitlichGeleitet = .ja)) then none
  else do
    let z1 ← durchschnittUebersteigt29 eigene 300
    let z2 ← z3_29 (List.replicate 12 0) (toechter.map Tochter.wieGmbH)
    let erfasst ← toechter.mapM fun t => erfasst29 t.wieGmbH
    let konzern := match letzte with
      | .konzernUeber300 => oder .offen (erfasst.foldl oder .nein)
      | _ => z2
    pure (oder (ofBool (z1 || letzte = .eigeneUeber300)) (und konzern (nicht verwaltetNurAnteile)))

/-- **§ 22 Abs 3 Satz 1, 2 und 4:** Muss der Vorstand zum 1. Jänner dieses Jahres die Arbeitnehmerzahl feststellen? Nach einer Zahl über 300 erst wieder nach drei
    Jahren, sonst jedes Jahr. `ueber300`: je Jahr, ob der Durchschnitt des Vorjahrs 300 übersteigt. Vor der ersten Feststellung `none`.
    * @key p22/abs3/satz1
    * @key p22/abs3/satz2
    * @key p22/abs3/satz4 -/
def feststellungFaellig (erste : Nat) (ueber300 : Nat → Bool) (jahr : Nat) : Option Bool :=
  (feststellungFaellig29 true erste ueber300 jahr).map (· = .besteht)

/-- **§ 22 Abs 3 Satz 2 und 3:** Gilt die Privatstiftung in diesem Jahr als über 300? Es zählt die letzte Feststellung; ergab sie mehr als 300, muss der Vorstand es
    dem Gericht mitteilen, und Änderungen in den drei Jahren zählen nicht.
    * @key p22/abs3/satz2
    * @key p22/abs3/satz3 -/
def giltAlsUeber300 (erste : Nat) (ueber300 : Nat → Bool) (jahr : Nat) : Option Bool := uebersteigtNachFeststellung29 erste ueber300 jahr

/-- **§ 22 Abs 3 Satz 5:** Müssen die Organe der Tochter dem Vorstand Auskunft geben? Auf Verlangen, wenn sie eine Gesellschaft nach Abs 1 Z 2 ist.
    * @key p22/abs3/satz5 -/
def auskunftspflicht (t : Tochter) (verlangt : Bool) : Option Ausgang :=
  (erfasst29 t.wieGmbH).map fun w => folgeWenn (und w (ofBool verlangt))

/-! ## Wer hineindarf (§ 23) -/

/-- Wie ein Mitglied zu den Begünstigten steht. -/
inductive Lager where
  /-- Begünstigter oder dessen Angehöriger nach § 15 Abs 2. -/
  | begunstigterOderAngehoeriger
  /-- Von ihnen beauftragt, ihre Interessen im Aufsichtsrat wahrzunehmen. -/
  | beauftragter
  | unabhaengig
  deriving DecidableEq, Repr

/-- Ein Mitglied des Aufsichtsrats. -/
structure Mitglied where
  natuerlichePerson : Bool
  /-- Gehört das Mitglied oder ein Angehöriger dem Vorstand an oder ist Stiftungsprüfer? -/
  selbstOderAngehoerigerInVorstandOderPruefer : Bool
  lager : Lager
  /-- In wie vielen anderen Privatstiftungen sitzt es im Aufsichtsrat oder in einem vergleichbaren Organ? -/
  andereMandate : Nat
  deriving DecidableEq, Repr

/-- **§ 23 Abs 1, Abs 2 Satz 1 und Abs 3:** Kann diese Person Mitglied sein?
    * @key p23/abs1
    * @key p23/abs2/satz1
    * @key p23/abs3 -/
def Mitglied.zulaessig (m : Mitglied) : Bool :=
  m.natuerlichePerson && !m.selbstOderAngehoerigerInVorstandOderPruefer && decide (m.andereMandate < 10)

/-- Stellen `n` von `mitglieder` die Mehrheit? -/
def istMehrheit (n mitglieder : Nat) : Bool := decide (mitglieder < 2 * n)

/-- **§ 23 Abs 2 Satz 2 und 3:** Haben die Begünstigten eine unzulässige Mehrheit? Beauftragte sind seit 31. Dezember 2010 genannt.
    * @key p23/abs2/satz2
    * @key p23/abs2/satz3 -/
def mehrheitDerBegunstigten (tag : KalenderTag) (ms : List Mitglied) : Wertung :=
  let b := (ms.filter (·.lager = .begunstigterOderAngehoeriger)).length
  let a := (ms.filter (·.lager = .beauftragter)).length
  if istMehrheit b ms.length || (istMehrheit a ms.length && Datum.le ⟨2010, 12, 31⟩ tag.1) then .ja
  else if istMehrheit (a + b) ms.length then .offen
  else .nein

/-- **§ 23:** Ist der Aufsichtsrat richtig besetzt? Vor dem 1. September 1993 `none`.
    * @key p23/abs1 -/
def richtigBesetzt (tag : KalenderTag) (ms : List Mitglied) : Option Wertung :=
  if Datum.lt tag.1 ⟨1993, 9, 1⟩ then none
  else some (und (ofBool (decide (3 ≤ ms.length) && ms.all Mitglied.zulaessig)) (nicht (mehrheitDerBegunstigten tag ms)))

/-! ## Bestellung und Ende (§ 24) -/

/-- Wer den Aufsichtsrat bestellt. -/
inductive Besteller where
  | gericht
  | stifter
  | stiftungskurator
  /-- Etwa ein Beirat. -/
  | andereStelle
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1:** Kann er den Aufsichtsrat bestellen? Den ersten bei der Errichtung der Stifter oder der Stiftungskurator, jeden anderen nur das Gericht.
    Fehlen im ersten Aufsichtsrat Mitglieder, bestellt sie das Gericht nach § 27 Abs 1 (`PSG.Organe.gerichtMussBestellen`); § 24 Abs 1 regelt das nicht.
    * @key p24/abs1 -/
def Besteller.kannBestellen (b : Besteller) (ersterBeiErrichtung : Bool) : Ausgang :=
  match b with
  | .gericht => if ersterBeiErrichtung then .nichtGeregelt else .besteht
  | .stifter | .stiftungskurator => if ersterBeiErrichtung then .besteht else .ausgeschlossen
  | .andereStelle => .ausgeschlossen

/-- **§ 24 Abs 2:** Muss das Gericht den Aufsichtsrat abberufen? Wenn ihn weder das Gesetz noch die Stiftungserklärung weiter verlangt.
    * @key p24/abs2 -/
def gerichtMussAbberufen (gesetzlichePflicht : Wertung) (stiftungserklaerungVerlangtIhn : Bool) : Ausgang :=
  folgeWenn (nicht (oder gesetzlichePflicht (ofBool stiftungserklaerungVerlangtIhn)))

/-- **§ 24 Abs 3:** Der früheste Tag, an dem ein Rücktritt ohne wichtigen Grund wirkt: vier Wochen, nachdem die schriftliche Anzeige bei der Privatstiftung und beim
    Gericht ist. Lesart: Das Amt endet durch Zeitablauf, der Tag verschiebt sich an Wochenenden und Feiertagen nicht. `none`, solange sie bei einem von beiden fehlt.
    * @key p24/abs3 -/
def ruecktrittWirktAb (beiDerPrivatstiftung beimGericht : Option KalenderTag) : Option Datum := do
  let p ← beiDerPrivatstiftung
  let g ← beimGericht
  pure ((if Datum.lt p.1 g.1 then g.1 else p.1).plusTage 28)

/-! ## Aufgaben (§ 25) -/

/-- Warum es den Aufsichtsrat gibt. -/
inductive Grund where
  /-- § 22 Abs 1 Z 1: über 300 eigene Arbeitnehmer. -/
  | eigeneArbeitnehmer
  /-- § 22 Abs 1 Z 2: über 300 Arbeitnehmer in geleiteten oder beherrschten Gesellschaften. -/
  | konzern
  /-- Nur, weil ihn die Stiftungserklärung vorsieht. -/
  | freiwillig
  deriving DecidableEq, Repr

/-- **§ 25 Abs 1 Satz 1, Abs 2 und 4:** Fällt die Angelegenheit in seine Aufgaben? Im Fall der Z 2 nur, was die Leitung oder Beherrschung der Gesellschaften
    betrifft, außer die Stiftungserklärung hat seine Aufgaben erweitert und die Erweiterung erfasst diese Angelegenheit (`erweiterungErfasstSie`).
    * @key p25/abs1/satz1
    * @key p25/abs2
    * @key p25/abs4 -/
def Grund.zustaendig (g : Grund) (betrifftLeitungDerGesellschaften : Wertung) (erweiterungErfasstSie : Bool) : Wertung :=
  if g = .konzern && !erweiterungErfasstSie then betrifftLeitungDerGesellschaften else .ja

/-- § 25 Abs 1 Satz 2: Fällt das Geschäft unter § 95 Abs 5 Z 1, 2, 4, 5 oder 6 AktG? -/
def genannt25 : Geschaeft30j → Bool
  | .beteiligung .. | .unternehmenOderBetrieb _ | .liegenschaft .. | .investition .. | .kreditaufnahme .. | .kreditgewaehrung .. => true
  | _ => false

/-- **§ 25 Abs 1 Satz 2 mit § 95 Abs 5 AktG:** Soll der Vorstand das Geschäft nur mit Zustimmung des Aufsichtsrats machen? `grenzen`: Beträge, unter denen keine
    Zustimmung nötig ist. Die Betragsgrenzen rechnet `AktG.AufsichtsratAufgaben.zustimmungspflichtig95`.
    * @key p25/abs1/satz2
    * @key p25/abs2 -/
def zustimmungNoetig (g : Grund) (betrifftLeitungDerGesellschaften : Wertung) (erweiterungErfasstSie : Bool) (tag : KalenderTag) (grenzen : Grenzen30j)
    (geschaeft : Geschaeft30j) : Option Ausgang :=
  if !genannt25 geschaeft then some .nichtGeregelt
  else (AktG.AufsichtsratAufgaben.zustimmungspflichtig95 tag.1 grenzen (.wieGmbH geschaeft)).map fun a =>
    match g.zustaendig betrifftLeitungDerGesellschaften erweiterungErfasstSie, a with
    | .nein, _ => .nichtGeregelt
    | .ja, a => a
    | .offen, .nichtGeregelt => .nichtGeregelt
    | .offen, _ => .offen

/-- **§ 25 Abs 1 Satz 2 mit § 95 Abs 2 und 3 AktG:** Kann er Bericht oder Einsicht verlangen? Wie in der Aktiengesellschaft.
    * @key p25/abs1/satz2 -/
def berichtUndEinsicht (tag : KalenderTag) (wer : Verlangender30j) (g : Gegenstand30j) (anDenAufsichtsratAlsSolchen abgelehnt : Bool)
    (mitglieder unterstuetzende : Nat) (einsicht : Einsehender95) : Option (Ausgang × Ausgang) := do
  let b ← AktG.AufsichtsratAufgaben.berichtsverlangen95 tag.1 wer g anDenAufsichtsratAlsSolchen abgelehnt mitglieder unterstuetzende
  let e ← AktG.AufsichtsratAufgaben.einsichtsrecht95 tag.1 einsicht
  pure (b, e)

/-- Mit wem die Privatstiftung zu tun hat. -/
inductive Gegenueber where
  /-- Ein Rechtsgeschäft mit einem Mitglied des Vorstands. -/
  | geschaeftMitVorstandsmitglied
  /-- Ein Prozess gegen ein Mitglied des Vorstands. -/
  | prozessGegenVorstandsmitglied
  | sonst
  deriving DecidableEq, Repr

/-- **§ 25 Abs 3 und 4:** Vertritt der Aufsichtsrat die Privatstiftung? Bei Geschäften mit Mitgliedern des Vorstands immer, sonst nur, wenn die Stiftungserklärung
    seine Aufgaben um gerade diese Vertretung erweitert (`erweiterungErfasstDieseVertretung`). Im Prozess gegen den Vorstand bestellt nach den Erläuterungen das Gericht einen Kurator.
    * @key p25/abs3
    * @key p25/abs4 -/
def Gegenueber.vertrittAufsichtsrat (g : Gegenueber) (erweiterungErfasstDieseVertretung : Bool) : Ausgang :=
  if g = .geschaeftMitVorstandsmitglied || erweiterungErfasstDieseVertretung then .besteht else .nichtGeregelt

/-- **§ 25 Abs 5 mit § 94 Abs 1 AktG:** Muss der Vorsitzende auf Verlangen einberufen? Nur beim Aufsichtsrat, den das Gesetz verlangt.
    * @key p25/abs5 -/
def Grund.einberufungspflicht (g : Grund) (tag : KalenderTag) (v : Verlangende94) (mitglieder : Nat) (zweckUndGruendeAngegeben : Bool) : Option Ausgang :=
  if g = .freiwillig then some .nichtGeregelt
  else AktG.AufsichtsratSitzungen.einberufungspflicht94 tag.1 v mitglieder zweckUndGruendeAngegeben

/-! ## Vergütung (§ 26) -/

/-- **§ 26 Abs 1 und 2:** Kann er beim Gericht beantragen, die Vergütung zu bestimmen? Stiftungsorgane und Organmitglieder können es. Ist das Amt unbezahlt, gibt es
    nichts zu bestimmen. Regelt die Stiftungserklärung die Höhe, ist es offen. Ob auch frühere Mitglieder dürfen, hat der OGH nur für den Vorstand entschieden.
    * @key p26/abs1
    * @key p26/abs2 -/
def gerichtBestimmtVerguetung (a : Antragsteller) (r : Verguetungsregel) : Ausgang :=
  match a, r with
  | .andere, _ | _, .unentgeltlich => .ausgeschlossen
  | .ehemaligesMitglied, _ => .offen
  | _, .keine => .besteht
  | _, _ => .offen

/-! ## Sätze und Beispiele -/

private def jahr (n : Nat) : List Nat := List.replicate 12 n

/-- **§ 22 Abs 1 Z 1 und Abs 2:** 300 Arbeitnehmer im Durchschnitt sind zu wenig. Ein einziger mehr in einem Monat reicht. -/
theorem psg_aufsichtsrat_300 :
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 300) [] .nein = some .nein ∧ aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (301 :: List.replicate 11 300) [] .nein = some .ja ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [] .nein = some .nein ∧ aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 [301] [] .nein = none := by
  decide

/-- **§ 22 Abs 1 Z 2:** Eine GmbH mit 400 Arbeitnehmern: Bei genau der Hälfte der Anteile keine Pflicht, darüber schon, außer die Privatstiftung verwaltet nur die
    Anteile. Eine ausländische Gesellschaft zählt nicht. Leiten und zugleich nur Anteile verwalten geht nicht zusammen. -/
theorem psg_aufsichtsrat_beteiligung :
    let t : Tochter := ⟨true, .nein, 5001, 10000, jahr 400⟩
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [t] .nein = some .ja ∧ aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [{ t with anteil := 5000 }] .nein = some .nein ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [t] .ja = some .nein ∧ aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [t] .offen = some .offen ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [{ t with inlaendischeKapitalgesellschaftOderGenossenschaft := false }] .nein = some .nein ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [{ t with monatsletzte := jahr 300 }] .nein = some .nein ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [{ t with anteil := 10001 }] .nein = none ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [{ t with einheitlichGeleitet := .ja }] .ja = none ∧ aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [{ t with einheitlichGeleitet := .offen }] .ja = some .nein := by
  decide

/-- **§ 22 Abs 1 Z 2, OGH RS0120356:** Zwei geleitete Gesellschaften mit 160 und 150 Arbeitnehmern zählen zusammen. Die eigenen Arbeitnehmer kommen nicht dazu. -/
theorem psg_aufsichtsrat_leitung :
    let a : Tochter := ⟨true, .ja, 0, 10000, jahr 160⟩
    let b : Tochter := ⟨true, .ja, 0, 10000, jahr 150⟩
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [a, b] .nein = some .ja ∧ aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 200) [a] .nein = some .nein ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [a, { b with einheitlichGeleitet := .offen }] .nein = some .offen ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [a, { b with einheitlichGeleitet := .nein }] .nein = some .nein ∧
    auskunftspflicht a true = some .besteht ∧ auskunftspflicht a false = some .nichtGeregelt ∧
    auskunftspflicht { a with einheitlichGeleitet := .nein } true = some .nichtGeregelt := by
  decide

/-- **§ 22 Abs 3:** Am 1. Jänner 2026 waren es mehr als 300, danach weniger. Nächste Feststellung ist 2029; bis dahin bleibt die Pflicht. Ab 2029 wird jedes Jahr
    festgestellt. -/
theorem psg_aufsichtsrat_feststellung :
    let u : Nat → Bool := fun j => j == 2026
    feststellungFaellig 2026 u 2026 = some true ∧ feststellungFaellig 2026 u 2027 = some false ∧ feststellungFaellig 2026 u 2028 = some false ∧
    feststellungFaellig 2026 u 2029 = some true ∧ feststellungFaellig 2026 u 2030 = some true ∧ feststellungFaellig 2026 u 2025 = none ∧
    giltAlsUeber300 2026 u 2028 = some true ∧ giltAlsUeber300 2026 u 2029 = some false := by
  decide

/-- **§ 22 Abs 3 Satz 3:** Hat die letzte Feststellung mehr als 300 ergeben, bleibt die Pflicht, auch wenn es nur noch 200 sind. Ist die GmbH inzwischen ganz verkauft, ist
    es offen. Vor dem 1. September 1993 gab es das Gesetz nicht. -/
theorem psg_aufsichtsrat_drei_jahre :
    let t : Tochter := ⟨true, .nein, 5001, 10000, jahr 200⟩
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 200) [] .nein = some .nein ∧ aufsichtsratspflicht (kt 2026 3 2) .eigeneUeber300 (jahr 200) [] .nein = some .ja ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (jahr 0) [t] .nein = some .nein ∧ aufsichtsratspflicht (kt 2026 3 2) .konzernUeber300 (jahr 0) [t] .nein = some .ja ∧
    aufsichtsratspflicht (kt 2026 3 2) .konzernUeber300 (jahr 0) [] .nein = some .offen ∧ aufsichtsratspflicht (kt 2026 3 2) .konzernUeber300 (jahr 0) [t] .ja = some .nein ∧
    aufsichtsratspflicht (kt 1993 9 1) .nichtUeber300 (jahr 301) [] .nein = some .ja ∧ aufsichtsratspflicht (kt 1993 8 31) .nichtUeber300 (jahr 301) [] .nein = none := by
  decide

private def frei : Mitglied := ⟨true, false, .unabhaengig, 0⟩

/-- **§ 23 Abs 1, Abs 2 Satz 1 und Abs 3:** Mindestens drei Menschen. Wer im Vorstand sitzt, einen Angehörigen dort hat oder schon zehn andere Mandate hat, darf nicht. -/
theorem psg_aufsichtsrat_besetzung :
    richtigBesetzt (kt 2026 3 2) [frei, frei, frei] = some .ja ∧ richtigBesetzt (kt 2026 3 2) [frei, frei] = some .nein ∧
    richtigBesetzt (kt 2026 3 2) [frei, frei, { frei with natuerlichePerson := false }] = some .nein ∧
    richtigBesetzt (kt 2026 3 2) [frei, frei, { frei with selbstOderAngehoerigerInVorstandOderPruefer := true }] = some .nein ∧
    richtigBesetzt (kt 2026 3 2) [frei, frei, { frei with andereMandate := 9 }] = some .ja ∧
    richtigBesetzt (kt 2026 3 2) [frei, frei, { frei with andereMandate := 10 }] = some .nein ∧
    richtigBesetzt (kt 1993 9 1) [frei, frei, frei] = some .ja ∧ richtigBesetzt (kt 1993 8 31) [frei, frei, frei] = none := by
  decide

/-- **§ 23 Abs 2 Satz 2 und 3:** Drei Begünstigte von sechs gehen, zwei von drei nicht. Für Beauftragte gilt das seit 31. Dezember 2010. Ein Begünstigter und ein
    Beauftragter unter dreien: offen. -/
theorem psg_aufsichtsrat_mehrheit :
    let b : Mitglied := { frei with lager := .begunstigterOderAngehoeriger }
    let a : Mitglied := { frei with lager := .beauftragter }
    richtigBesetzt (kt 2026 3 2) [b, b, b, frei, frei, frei] = some .ja ∧ richtigBesetzt (kt 2026 3 2) [b, b, frei] = some .nein ∧
    richtigBesetzt (kt 2010 12 31) [a, a, frei] = some .nein ∧ richtigBesetzt (kt 2010 12 30) [a, a, frei] = some .offen ∧
    richtigBesetzt (kt 2026 3 2) [a, b, frei] = some .offen ∧ richtigBesetzt (kt 2026 3 2) [a, frei, frei] = some .ja := by
  decide

/-- **§ 24 Abs 1 und 2:** Den ersten Aufsichtsrat bestellt der Stifter, die späteren das Gericht. Fällt die Pflicht weg, geht der Aufsichtsrat, außer die
    Stiftungserklärung sieht ihn vor. -/
theorem psg_aufsichtsrat_bestellung :
    Besteller.stifter.kannBestellen true = .besteht ∧ Besteller.stiftungskurator.kannBestellen true = .besteht ∧
    Besteller.gericht.kannBestellen true = .nichtGeregelt ∧ Besteller.gericht.kannBestellen false = .besteht ∧
    Besteller.stifter.kannBestellen false = .ausgeschlossen ∧ Besteller.stiftungskurator.kannBestellen false = .ausgeschlossen ∧
    Besteller.andereStelle.kannBestellen true = .ausgeschlossen ∧ Besteller.andereStelle.kannBestellen false = .ausgeschlossen ∧
    gerichtMussAbberufen .nein false = .besteht ∧ gerichtMussAbberufen .nein true = .nichtGeregelt ∧ gerichtMussAbberufen .ja false = .nichtGeregelt ∧
    gerichtMussAbberufen .offen false = .offen := by
  decide

/-- **§ 24 Abs 3:** Anzeige am 2. März 2026 bei der Privatstiftung, am 4. März beim Gericht: Das Amt endet frühestens am 1. April. Ohne Anzeige beim Gericht gar nicht. -/
theorem psg_aufsichtsrat_ruecktritt :
    ruecktrittWirktAb (some (kt 2026 3 2)) (some (kt 2026 3 4)) = some ⟨2026, 4, 1⟩ ∧
    ruecktrittWirktAb (some (kt 2026 3 4)) (some (kt 2026 3 2)) = some ⟨2026, 4, 1⟩ ∧
    ruecktrittWirktAb (some (kt 2026 3 2)) none = none ∧ ruecktrittWirktAb none (some (kt 2026 3 2)) = none := by
  decide +kernel

private def ohneGrenzen : Grenzen30j := ⟨none, none, none, none, none, none, none⟩

/-- **§ 25 Abs 1, 2 und 4:** Verkauft die Privatstiftung ein Grundstück, muss der Aufsichtsrat zustimmen. Gibt es ihn nur wegen des Konzerns, muss er das nicht, wenn das
    Grundstück mit den Gesellschaften nichts zu tun hat. Eine neue Zweigniederlassung geht ohne ihn, ein Kredit unter der festgelegten Grenze auch. -/
theorem psg_aufsichtsrat_zustimmung :
    zustimmungNoetig .eigeneArbeitnehmer .nein false (kt 2026 3 2) ohneGrenzen (.liegenschaft .nein 50000000) = some .besteht ∧
    zustimmungNoetig .konzern .nein false (kt 2026 3 2) ohneGrenzen (.liegenschaft .nein 50000000) = some .nichtGeregelt ∧
    zustimmungNoetig .konzern .ja false (kt 2026 3 2) ohneGrenzen (.liegenschaft .nein 50000000) = some .besteht ∧
    zustimmungNoetig .konzern .offen false (kt 2026 3 2) ohneGrenzen (.liegenschaft .nein 50000000) = some .offen ∧
    zustimmungNoetig .konzern .offen false (kt 2026 3 2) ohneGrenzen (.liegenschaft .ja 50000000) = some .nichtGeregelt ∧
    zustimmungNoetig .konzern .nein true (kt 2026 3 2) ohneGrenzen (.liegenschaft .nein 50000000) = some .besteht ∧
    zustimmungNoetig .eigeneArbeitnehmer .ja false (kt 2026 3 2) ohneGrenzen .zweigniederlassung = some .nichtGeregelt ∧
    zustimmungNoetig .eigeneArbeitnehmer .ja false (kt 2026 3 2) { ohneGrenzen with z5einzeln := some 99, z5insgesamt := some 99 } (.kreditaufnahme 100 100) = some .besteht ∧
    zustimmungNoetig .eigeneArbeitnehmer .ja false (kt 2026 3 2) { ohneGrenzen with z5einzeln := some 100, z5insgesamt := some 100 } (.kreditaufnahme 100 100) = some .nichtGeregelt ∧
    Gegenueber.geschaeftMitVorstandsmitglied.vertrittAufsichtsrat false = .besteht ∧ Gegenueber.prozessGegenVorstandsmitglied.vertrittAufsichtsrat false = .nichtGeregelt ∧
    Gegenueber.prozessGegenVorstandsmitglied.vertrittAufsichtsrat true = .besteht ∧ Gegenueber.sonst.vertrittAufsichtsrat false = .nichtGeregelt := by
  decide

/-- **§ 25 Abs 1 und 5:** Jedes Mitglied kann eine Sitzung verlangen, wenn das Gesetz den Aufsichtsrat vorschreibt. Der Aufsichtsrat bekommt Berichte und Einsicht, ein
    einzelnes Mitglied ohne Auftrag keine Einsicht. -/
theorem psg_aufsichtsrat_einberufung :
    Grund.konzern.einberufungspflicht (kt 2026 3 2) (.mitglieder 1) 3 true = some .besteht ∧
    Grund.eigeneArbeitnehmer.einberufungspflicht (kt 2026 3 2) .vorstand 3 true = some .besteht ∧
    Grund.freiwillig.einberufungspflicht (kt 2026 3 2) (.mitglieder 1) 3 true = some .nichtGeregelt ∧
    berichtUndEinsicht (kt 2026 3 2) .aufsichtsrat .angelegenheitDerGesellschaft true false 3 0 .aufsichtsrat = some (.besteht, .besteht) ∧
    berichtUndEinsicht (kt 2026 3 2) .einzelnesMitglied .angelegenheitDerGesellschaft true false 3 0 .mitgliedOhneAuftrag = some (.besteht, .nichtGeregelt) ∧
    berichtUndEinsicht (kt 2026 3 2) .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 0 .mitgliedOhneAuftrag = some (.ausgeschlossen, .nichtGeregelt) := by
  decide

/-- **§ 26:** Schweigt die Stiftungserklärung, bestimmt das Gericht die Vergütung auf Antrag. Nennt sie einen Betrag, ist offen, ob das Gericht noch entscheiden muss; beim
    Vorstand steht fest, dass es das nicht muss. -/
theorem psg_verguetung_aufsichtsrat :
    gerichtBestimmtVerguetung .organmitglied .keine = .besteht ∧ gerichtBestimmtVerguetung .stiftungsorgan .keine = .besteht ∧
    gerichtBestimmtVerguetung .andere .keine = .ausgeschlossen ∧ gerichtBestimmtVerguetung .organmitglied .unentgeltlich = .ausgeschlossen ∧
    gerichtBestimmtVerguetung .organmitglied (.konkret 500000) = .offen ∧ gerichtBestimmtVerguetung .ehemaligesMitglied .keine = .offen ∧
    gerichtBestimmtVerguetung .organmitglied (.durchStelle none) = .offen ∧ Antragsteller.organmitglied.kannBeantragen (.konkret 500000) = .ausgeschlossen := by
  decide

end AustrianLawLean.PSG.Aufsichtsrat
