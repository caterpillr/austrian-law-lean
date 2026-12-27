import AustrianLawLean.BgldLBG.Grab

/-!
# NÖ Bestattungsgesetz 2007: Enterdigung, Benützungsrecht an Grabstellen, Eintritt und Entzug

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, LGBl. 9480, Gesetzesnummer 20000968, Fassung vom 25. Dezember 2026, CC BY 4.0.
§ 11 (`LNO40014724`), § 19 (`LNO40014732`), § 27 (`LNO40014740`), § 28 (`LNO40014741`), § 29 (`LNO40014742`),
§ 33 (`LNO40014746`), alle in dieser Fassung in Kraft seit 7. Juli 2015; § 24 (`LNO40014737`); § 30 (`LNO40009951`), in Kraft seit 1. Jänner 2015.

**§ 19 Abs 2:** „Eine Enterdigung, ausgenommen die Enterdigung einer Urne oder Aschenkapsel ist erst nach Ablauf der
Mindestruhefrist möglich. Liegen wichtige Gründe vor, kann eine Enterdigung auch vor Ablauf der Mindestruhefrist erfolgen.“
Abs 3: „Die Mindestruhefrist beträgt zehn Jahre.“

**§ 24 Abs 3:** „Der Rechtsträger der Bestattungsanlage kann nach Maßgabe der Bodenverhältnisse die Mindestruhefrist
(§ 19 Abs. 3) in der Friedhofsordnung verlängern.“

**§ 27 Abs 5:** „Das Benützungsrecht endet bei Erdgrabstellen nach Ablauf von zehn Kalenderjahren, bei sonstigen Grabstellen
nach Ablauf von mindestens zehn und höchstens dreißig Kalenderjahren nach der Begründung.“ Abs 6: „Mit jeder Belegung wird das
Benützungsrecht auf zehn Jahre verlängert.“ Abs 8: „Die Fristen für die Begründung, die Übertragung, die Zuerkennung und
Verlängerung des Benützungsrechts sind von dem dem maßgebenden Ereignis nächstfolgenden Jahresbeginn an zu rechnen.“

**§ 28 Abs 2:** „Nach dem Tod der benützungsberechtigten Person können die nahen Angehörigen des oder der Verstorbenen den
Eintritt in das Benützungsrecht binnen dreier Monate beantragen. Die Gemeinde hat entsprechend der in § 11 Abs. 3 genannten
Reihenfolge das Benützungsrecht zuzuerkennen.“

Die §§ 27 bis 30 regeln das Benützungsrecht an Grabstellen der Gemeinde (§ 27 Abs 1: ‚zwischen der Gemeinde und der
benützungsberechtigten Person‘); für andere Friedhöfe gelten die Funktionen dazu nicht.

**§ 30 Abs 1:** Ehrengräber „auf Friedhofsdauer oder für einen bestimmten, jedoch mindestens vierzigjährigen Zeitraum“, Abs 3
„die Zustimmung von drei Viertel der anwesenden Mitglieder des Gemeinderates“.

**§ 33 Abs 1:** „in angemessener Frist, längstens jedoch binnen vier Monaten, die Anlage in Stand zu setzen. Die Frist kann in
begründeten Fällen um weitere zwei Monate verlängert werden.“ Abs 5: „so ist die Grabstellengebühr nachweislich zur Zahlung
binnen 2 Wochen einzumahnen. Das Benützungsrecht gilt mit Ablauf des Jahres, in welchem die Mahnfrist ungenützt verstrichen
ist, als entzogen.“

## Geltungsbeginn

Die Fassung der §§ 19, 27, 28, 29 und 33 gilt seit 7. Juli 2015. Davor galt etwa nach § 27 Abs 5 (`LNO40009948`) für
Erdgräber und Urnengrabstellen zehn, für gemauerte Grabstellen dreißig Kalenderjahre, und § 19 Abs 2 (`LNO40009940`) nannte die
Urne nicht. Die Funktionen sagen für Tage davor nichts (`none`); ob ein vorher begründetes Recht die neue Dauer bekommt, ist
nicht modelliert. § 30 gilt seit 1. Jänner 2015. § 44 Abs 2 führt die Rechte nach dem NÖ Friedhofsbenützungs- und
-gebührengesetz 1974 fort; sie sind nicht modelliert.

## Rechnung (Lesarten)

* ‚Mindestens sechs Monate vor dem Zeitablauf‘: `BgldLBG.Grab.mindestensMonateVor`, mit offenem Bereich, wenn das
  zurückgerechnete Ende auf einen Werktag rücken könnte.
* Zehn Jahre Mindestruhefrist: Die Frist endet mit dem Ablauf des Jahrestags der Beisetzung; die Friedhofsordnung kann sie
  verlängern (§ 24 Abs 3), nie verkürzen (`ruhejahre`).
* Die Dauer zählt ab dem nächstfolgenden 1. Jänner in Kalenderjahren (§ 27 Abs 8): Das Recht endet mit dem 31. Dezember des
  Jahres `Jahr der Begründung + Dauer`.
* § 27 Abs 6: Eine Belegung verlängert „auf zehn Jahre“; ein längeres laufendes Recht wird nicht verkürzt (Lesart).
* § 28 Abs 2: „binnen dreier Monate“, Ende nach § 33 Abs 2 AVG verschoben. Für die Gebühren (§ 27 Abs 7, § 33 Abs 5), die
  Gemeindeabgaben sind, gilt § 108 Abs 3 BAO (`Regel.bao108`); er nennt dieselben Tage wie § 33 Abs 2 AVG, den 24. Dezember aber auch vor 2013.
* Die Frist des § 28 Abs 2 ist eine Antragsfrist. Fiele sie in die Zeit vom 22. März bis 30. April 2020, wird sie nach § 2 Abs 1
  Z 1 Verwaltungsrechtliches COVID-19-Begleitgesetz (`NOR40222503`) nicht eingerechnet; dieser Fall ist nicht gerechnet
  (`none`).

## Rechtsprechung

* **LVwG Niederösterreich, 11. 1. 2019, LVwG-AV-1073/001-2018** (ECLI:AT:LVWGNI:2019:LVwG.AV.1073.001.2018): Der Tod der
  berechtigten Person lässt das Benützungsrecht nicht erlöschen (§ 29 Abs 1 zählt die Gründe auf). Der Antrag nach § 28 Abs 2 ist
  an eine Frist gebunden und daher nach § 13 Abs 1 AVG schriftlich einzubringen. Wird niemandem zuerkannt, geht das verlängerte
  Recht mangels abweichender Regelung auf die Verlassenschaft und im Regelfall auf die Erben über. Das Modell verlangt für den
  Eintritt einen schriftlichen Antrag (`antragWirksam`) und nennt ohne wirksamen Antrag den, der die geschuldete Gebühr
  entrichtet hat, ohne Gebührenschuld die Verlassenschaft, und bleibt bei offener Schuld `offen`.
* **VwGH 22. 8. 2017, Ra 2017/11/0056** (ECLI:AT:VWGH:2017:RA2017110056.L00), Rz 13, 16, 17, 20: Der Tod beendet das Recht nicht.
  Wer die Gebühr entrichtet hat, kommt nur zum Zug, wenn sie geschuldet und unbezahlt war; ein naher Angehöriger, der
  gezahlt hat, erhält das Recht auch ohne rechtzeitigen Antrag; sonst geht es an die Verlassenschaft oder die Erben. § 28 ist
  seit der Stammfassung unverändert (Rz 5).
* **LVwG Niederösterreich, 3. 3. 2020, LVwG-AV-1410/001-2019** (ECLI:AT:LVWGNI:2020:LVwG.AV.1410.001.2019): Stellen mehrere
  gleichrangige Angehörige rechtzeitig einen Antrag, kann jedem das Recht zuerkannt werden (§ 27 Abs 2). `eintritt` gibt
  darum alle wirksamen Anträge des ersten Rangs zurück.
* LVwG Niederösterreich, 14. 8. 2023, LVwG-AV-1805/002-2023 (ECLI:AT:LVWGNI:2023:LVwG.AV.1805.002.2023): betrifft die
  Gebührenhöhe nach Übernahme eines Pfarrfriedhofs; nicht modelliert.
* Abfragen am 25. 12. 2026 bei Vwgh, Vfgh, Lvwg und Justiz nach dem Gesetzesnamen (keine Rechtssätze) sowie nach
  ‚Enterdigung‘ und ‚Benützungsrecht AND Grabstelle‘.

## Nicht modelliert

* § 27 Abs 7 letzter Satz (bei Auflassung Verlängerung nur bis dahin) und § 29 Abs 2 Satz 2 (unbekannter Aufenthalt: Anschlag
  statt Zustellung). `verlaengert` setzt eine bestehende Anlage und eine zustellbare Person voraus.
* § 30 Abs 3 Satz 2 (Einvernehmen mit Angehörigen und Berechtigten vor der Erklärung zum Ehrengrab).
* § 29 Abs 1: die übrigen Erlöschensgründe des Benützungsrechts.
* § 33 Abs 3 AVG (Tage des Postlaufs): `eingang` ist der Tag, der nach dem AVG zählt.
* §§ 1 bis 10 (`NOeBestG.Totenbeschau`), §§ 13 bis 18 (`NOeBestG.Ueberfuehrung`), § 12 und § 17 Abs 2 (`NOeBestG.Bestimmung`).
* § 11 Abs 1, 2 und 4 (Bestattungsfristen in `NOeBestG/Fristen.lean`; Rangfolge hier nur für den Eintritt).
* § 19 Abs 5 und 7 (Auflagen, Bestattungsunternehmen), § 27 Abs 2 bis 4 (Mitbenützung). §§ 20 bis 25 stehen in
  `NOeBestG.Anlagen`, § 26, § 29 Abs 3 bis 5, §§ 31 und 32 und § 33 Abs 3 und 4 in `NOeBestG.Grabstellen`, §§ 34 bis 39 in
  `NOeBestG.Gebuehren`.
-/

-- Modultabelle: §§ 19, 27, 28, 29, 30, 33 NÖ Bestattungsgesetz 2007 (Grabrecht) | `erdgrab_ende`, `eintritt_frist`, `mahnung_jahreswechsel`

namespace AustrianLawLean.NOeBestG.Grab

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten der heutigen Fassung der §§ 19, 27, 28, 29 und 33. -/
def inKraft : Datum := ⟨2015, 7, 7⟩

/-- Ergebnis nur für Tage ab dem Inkrafttreten. -/
def abInKraft {α : Type} (stichtag : Datum) (f : α) : Option α :=
  if Datum.le inKraft stichtag then some f else none

/-- Was enterdigt wird. -/
inductive Gegenstand where
  /-- Leiche. -/
  | leiche
  /-- Gebeine oder sonstige Gewebereste. -/
  | gebeine
  /-- Urne oder Aschenkapsel: keine Mindestruhefrist (§ 19 Abs 2). -/
  | urne
  deriving DecidableEq, Repr

/-- Wer enterdigt oder beantragt (§ 19 Abs 4 und 6). -/
inductive Anlass where
  /-- Behördlich oder gerichtlich angeordnet. -/
  | angeordnet
  /-- Friedhofsverwaltung zur Umbettung oder Zusammenlegung innerhalb der Anlage. -/
  | friedhofsverwaltung
  /-- Antrag der benützungsberechtigten Person. -/
  | berechtigte
  /-- Antrag naher Angehöriger mit (oder ohne) Zustimmung der berechtigten Person. -/
  | angehoerige (zustimmung : Bool)
  deriving DecidableEq, Repr

/-- Die Mindestruhefrist in Jahren (§ 19 Abs 3, § 24 Abs 3): zehn, die Friedhofsordnung kann verlängern. -/
def ruhejahre (friedhofsordnung : Nat) : Nat := max 10 friedhofsordnung

/-- Ergebnis für eine Enterdigung. -/
inductive Enterdigung where
  /-- Keine Bewilligung nötig (§ 19 Abs 6). -/
  | ohneBewilligung
  /-- Nahe Angehörige ohne Zustimmung der berechtigten Person (§ 19 Abs 4). -/
  | keinAntragsrecht
  /-- Friedhofsverwaltung vor Ablauf der Mindestruhefrist, ohne dass § 19 Abs 2 die Enterdigung schon ausschließt: Abs 4 und 6
  regeln diesen Fall nicht. -/
  | nichtGeregelt
  /-- Vor Ablauf der Mindestruhefrist ohne wichtige Gründe. -/
  | ruhefrist
  /-- Ob wichtige Gründe vorliegen, ist offen. -/
  | offen
  /-- Die Bewilligung ist möglich; die Bewilligung selbst bleibt nötig (§ 19 Abs 1). -/
  | bewilligungMoeglich
  deriving DecidableEq, Repr

/-- § 19 Abs 1 bis 6. `ordnungJahre`: Mindestruhefrist der Friedhofsordnung; `wichtig`: wichtige Gründe. -/
def enterdigung (stichtag beisetzung : Datum) (ordnungJahre : Nat) (g : Gegenstand) (a : Anlass) (wichtig : Wertung) :
    Option Enterdigung :=
  abInKraft stichtag <|
    let abgelaufen := Datum.lt (beisetzung.plusJahre (ruhejahre ordnungJahre)) stichtag
    match a with
    | .angeordnet => .ohneBewilligung
    | .friedhofsverwaltung =>
      if abgelaufen then .ohneBewilligung
      else if g ≠ .urne ∧ wichtig = .nein then .ruhefrist else .nichtGeregelt
    | .angehoerige false => .keinAntragsrecht
    | _ =>
      if abgelaufen || g = .urne then .bewilligungMoeglich
      else match wichtig with
        | .ja => .bewilligungMoeglich
        | .nein => .ruhefrist
        | .offen => .offen

/-- § 19 Abs 7: Vor Ablauf der Mindestruhefrist darf eine Leiche nur ein befugtes Bestattungsunternehmen enterdigen. -/
def nurBestattungsunternehmen (stichtag beisetzung : Datum) (ordnungJahre : Nat) (g : Gegenstand) : Option Bool :=
  if g != .leiche then none  -- § 19 Abs 7 nennt nur die Leiche
  else abInKraft stichtag (!Datum.lt (beisetzung.plusJahre (ruhejahre ordnungJahre)) stichtag)

/-- Art der Grabstelle (§ 27 Abs 5). -/
inductive Grabart where
  | erdgrab
  /-- Sonstige Grabstelle mit der Dauer der Gebührenordnung in Kalenderjahren. -/
  | sonstige (jahre : Nat)
  deriving DecidableEq, Repr

/-- § 27 Abs 5: die Dauer in Kalenderjahren; `none`, wenn die Gebührenordnung außerhalb von zehn bis dreißig Jahren liegt. -/
def dauerJahre : Grabart → Option Nat
  | .erdgrab => some 10
  | .sonstige n => if 10 ≤ n ∧ n ≤ 30 then some n else none

/-- § 27 Abs 5 und 8: das letzte Jahr des Rechts; es endet mit dessen 31. Dezember. -/
def endeJahr (begruendung : Datum) (g : Grabart) : Option Nat :=
  if Datum.le inKraft begruendung then (dauerJahre g).map (begruendung.jahr + ·) else none

/-- § 27 Abs 6 und 8: Jede Belegung verlängert auf zehn Jahre, ohne ein längeres Recht zu kürzen (Lesart). `none`: nach dem
Endjahr gibt es kein Recht mehr, das verlängert werden könnte, oder die Belegung liegt vor dem Inkrafttreten. -/
def nachBelegung (bisherEndeJahr : Nat) (belegung : Datum) : Option Nat :=
  if belegung.jahr ≤ bisherEndeJahr then abInKraft belegung (max bisherEndeJahr (belegung.jahr + 10)) else none

/-- § 29 Abs 2: Die Gemeinde verständigt mindestens sechs Monate vor dem Zeitablauf (31. Dezember des Endjahres). -/
def verstaendigungRechtzeitig (stichtag zustellung : Datum) (ende : Nat) : Option Wertung :=
  abInKraft stichtag (BgldLBG.Grab.mindestensMonateVor 6 zustellung ⟨ende, 12, 31⟩)

/-- § 27 Abs 7 und § 29 Abs 2: Ist das Recht verlängert? `zahlung`: Tag der Entrichtung der Verlängerungsgebühr; `mahnung`: Tag
der nachweislichen Zustellung des Hinweises. Zahlung bis zum 31. Dezember des Endjahres verlängert. Bis dahin ist ohne Zahlung
nichts verloren (`offen`). Danach zählt der Monat ab der Zustellung; der Hinweis folgt erst auf die versäumte Jahresfrist,
eine frühere Zustellung zählt nicht. Ohne Zustellung hat die Monatsfrist nicht begonnen: `offen`. -/
def verlaengert (stichtag : Datum) (ende : Nat) (zahlung mahnung : Option Datum) : Option Wertung :=
  if ende < 2000 then none else
  abInKraft stichtag <|
    match zahlung with
    | some z =>
      if Datum.le z ⟨ende, 12, 31⟩ then .ja
      else match mahnung with
        | some m =>
          if Datum.lt ⟨ende, 12, 31⟩ m then (Regel.avg33.ende (argKalender .offen) (m.plusMonate 1).toTag).rechtzeitig z.toTag
          else .offen
        | none => .offen
    | none =>
      match mahnung with
      | some m =>
        if Datum.lt ⟨ende, 12, 31⟩ m &&
            decide ((Regel.avg33.ende (argKalender .offen) (m.plusMonate 1).toTag).spaet < stichtag.toTag) then .nein
        else .offen
      | none => .offen

/-- Die nahen Angehörigen des § 11 Abs 3 in der Reihenfolge des Gesetzes. -/
inductive Angehoeriger where
  | ehegatte
  | lebensgefaehrte
  | kind
  | elternteil
  | nachkomme
  | grosselternteil
  | geschwister
  deriving DecidableEq, Repr

/-- Die Reihenfolge des § 11 Abs 3. -/
def reihenfolge : List Angehoeriger :=
  [.ehegatte, .lebensgefaehrte, .kind, .elternteil, .nachkomme, .grosselternteil, .geschwister]

/-- Ein Antrag auf Eintritt in das Benützungsrecht. -/
structure Antrag where
  wer : Angehoeriger
  eingang : Datum
  schriftlich : Bool
  deriving DecidableEq

/-- Fällt das (verschobene) Ende der Antragsfrist in oder nach den 22. März 2020 und beginnt sie bis zum 30. April 2020? -/
def covidBetroffen (tod : Datum) : Bool :=
  BgldLBG.Grab.zaehlbar tod && decide ((⟨2020, 3, 22⟩ : Datum).toTag ≤ (Regel.avg33.ende (argKalender .offen) (tod.plusMonate 3).toTag).spaet) &&
    Datum.le tod ⟨2020, 4, 30⟩

/-- § 28 Abs 2 Satz 1 und § 13 Abs 1 AVG (LVwG-AV-1073/001-2018): schriftlich und binnen dreier Monate nach dem Tod.
`none` bei einem Antrag vor dem Tod. `offen` bei einem Tod vor dem 7. Juli 2015 (frühere Fassung) und wenn die Frist in die
COVID-19-Zeit fällt (`covidBetroffen`). -/
def antragWirksam (tod : Datum) (a : Antrag) : Option Wertung :=
  if Datum.lt a.eingang tod then none
  else some <|
    if !Datum.le inKraft tod || covidBetroffen tod || !BgldLBG.Grab.zaehlbar a.eingang then .offen
    else if !a.schriftlich then .nein
    else (Regel.avg33.ende (argKalender .offen) (tod.plusMonate 3).toTag).rechtzeitig a.eingang.toTag

/-- Wem das Benützungsrecht nach dem Tod zuzuerkennen ist. -/
inductive Eintritt where
  /-- Alle wirksamen Anträge des ersten Rangs; bei mehreren kann jedem zuerkannt werden. -/
  | angehoerige (antraege : List Antrag)
  /-- Die Antragsfrist läuft noch: Ein Angehöriger höheren Rangs kann noch beantragen. -/
  | fristLaeuft
  /-- Kein wirksamer Antrag: wer die geschuldete Gebühr entrichtet hat (§ 28 Abs 2 Satz 3). -/
  | gebuehrenzahler
  /-- Kein wirksamer Antrag, die Gebühr hat niemand zu entrichten: Verlassenschaft, im Regelfall die Erben (LVwG). -/
  | verlassenschaft
  /-- Die geschuldete Gebühr ist noch nicht entrichtet. -/
  | offen
  deriving DecidableEq

/-- Stand der Gebührenschuld (§ 28 Abs 2 Satz 3, LVwG-AV-1073/001-2018). -/
inductive Gebuehr where
  | entrichtet
  | geschuldetOffen
  /-- Es besteht keine Gebührenschuld. -/
  | keineSchuld
  deriving DecidableEq, Repr

/-- § 28 Abs 2 am Tag `stichtag`. `gebuehr`: Stand der Grabstellen- oder Verlängerungsgebühr. `none` bei einem Tod vor dem
7. Juli 2015 oder in der COVID-19-Zeit und bei unmöglichen Daten (Stichtag vor dem Tod; Antrag vor dem Tod oder nach dem
Stichtag). -/
def eintritt (stichtag tod : Datum) (antraege : List Antrag) (gebuehr : Gebuehr) : Option Eintritt :=
  if !Datum.le inKraft tod || covidBetroffen tod || Datum.lt stichtag tod ||
      antraege.any (fun a => Datum.lt a.eingang tod || Datum.lt stichtag a.eingang) then none
  else some <|
    if decide (stichtag.toTag ≤ (Regel.avg33.ende (argKalender .offen) (tod.plusMonate 3).toTag).spaet) then .fristLaeuft
    else
      let wirksam := antraege.filter fun a => antragWirksam tod a == some .ja
      match reihenfolge.find? (fun k => wirksam.any (·.wer == k)) with
      | some k => .angehoerige (wirksam.filter (·.wer == k))
      | none =>
        match gebuehr with
        | .entrichtet => .gebuehrenzahler
        | .geschuldetOffen => .offen
        | .keineSchuld => .verlassenschaft

/-- § 30 Abs 1: Zulässige Dauer eines Ehrengrabs in Jahren (`none`: auf Friedhofsdauer). -/
def ehrengrabDauer (stichtag : Datum) (dauer : Option Nat) : Option Bool :=
  if !Datum.le ⟨2015, 1, 1⟩ stichtag then none
  else some (dauer.all (fun n => decide (40 ≤ n)))

/-- § 30 Abs 3 und 5: Zustimmung von drei Vierteln der anwesenden Mitglieder des Gemeinderates. -/
def ehrengrabBeschluss (stichtag : Datum) (dafuer anwesend : Nat) : Option Bool :=
  if !Datum.le ⟨2015, 1, 1⟩ stichtag then none
  else some (decide (0 < anwesend) && decide (dafuer ≤ anwesend) && decide (3 * anwesend ≤ 4 * dafuer))

/-- § 33 Abs 1: Hält die Instandsetzungsfrist die Höchstdauer ein (vier Monate, in begründeten Fällen sechs)? Ob sie
angemessen ist, prüft die Funktion nicht. -/
def instandsetzungsfristZulaessig (stichtag : Datum) (monate : Nat) (begruendet : Bool) : Option Bool :=
  abInKraft stichtag (decide (monate ≤ 4) || (begruendet && decide (monate ≤ 6)))

/-- § 33 Abs 5: Das Jahr, mit dessen Ablauf das Recht als entzogen gilt, wenn die Gebühr nach der nachweislichen Mahnung am
Tag `mahnung` nicht binnen zwei Wochen bezahlt wird (Ende nach § 108 Abs 3 BAO, die Gebühr ist eine Gemeindeabgabe). -/
def entzugMitEndeVon (mahnung : Datum) : Option Nat :=
  if !BgldLBG.Grab.zaehlbar mahnung then none else
  abInKraft mahnung
    (Datum.ofTag (Regel.bao108.ende (argKalender .offen) (mahnung.plusTage 14).toTag).spaet).jahr

/-! ## Sätze -/

/-- Ein am 1. Mai 2020 begründetes Erdgrab endet mit dem 31. Dezember 2030, ein am 31. Dezember 2020 begründetes ebenfalls, ein
am 1. Jänner 2021 begründetes erst mit dem 31. Dezember 2031. Eine sonstige Grabstelle mit 31 Jahren gibt es nicht. -/
theorem erdgrab_ende :
    endeJahr ⟨2020, 5, 1⟩ .erdgrab = some 2030 ∧ endeJahr ⟨2020, 12, 31⟩ .erdgrab = some 2030 ∧
    endeJahr ⟨2021, 1, 1⟩ .erdgrab = some 2031 ∧ endeJahr ⟨2021, 1, 1⟩ (.sonstige 30) = some 2051 ∧
    endeJahr ⟨2021, 1, 1⟩ (.sonstige 31) = none ∧ endeJahr ⟨2021, 1, 1⟩ (.sonstige 9) = none ∧
    endeJahr ⟨2015, 7, 6⟩ .erdgrab = none := by decide

/-- Jedes zulässige Recht ab dem Inkrafttreten läuft mindestens zehn und höchstens dreißig Kalenderjahre nach dem Jahr der
Begründung. -/
theorem ende_zwischen_zehn_und_dreissig (d : Datum) (g : Grabart) (j : Nat) (h : endeJahr d g = some j) :
    d.jahr + 10 ≤ j ∧ j ≤ d.jahr + 30 := by
  unfold endeJahr at h
  split at h
  · cases g with
    | erdgrab => simp [dauerJahre] at h; omega
    | sonstige n =>
      simp only [dauerJahre] at h
      split at h
      · simp at h; omega
      · simp at h
  · simp at h

/-- Anwendung: ein 2021 begründetes Erdgrab. -/
example : 2021 + 10 ≤ 2031 ∧ 2031 ≤ 2021 + 30 := ende_zwischen_zehn_und_dreissig ⟨2021, 1, 1⟩ .erdgrab 2031 (by decide)

/-- Eine Belegung im Jahr 2028 verlängert ein 2030 endendes Recht bis 2038; ein bis 2051 laufendes bleibt. -/
theorem belegung_verlaengert :
    nachBelegung 2030 ⟨2028, 4, 1⟩ = some 2038 ∧ nachBelegung 2051 ⟨2028, 4, 1⟩ = some 2051 ∧
    nachBelegung 2030 ⟨2035, 4, 1⟩ = none := by decide

/-- Vor Ablauf der Mindestruhefrist braucht eine Leiche wichtige Gründe, eine Urne nicht; nach Ablauf braucht auch die Leiche
keine. Eine verlängerte Frist der Friedhofsordnung gilt, eine kürzere nicht. -/
theorem enterdigung_faelle_noe :
    enterdigung ⟨2026, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche .berechtigte .nein = some .ruhefrist ∧
    enterdigung ⟨2026, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche .berechtigte .ja = some .bewilligungMoeglich ∧
    enterdigung ⟨2026, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche .berechtigte .offen = some .offen ∧
    enterdigung ⟨2026, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .urne .berechtigte .nein = some .bewilligungMoeglich ∧
    enterdigung ⟨2030, 5, 3⟩ ⟨2020, 5, 3⟩ 10 .leiche .berechtigte .nein = some .ruhefrist ∧
    enterdigung ⟨2030, 5, 4⟩ ⟨2020, 5, 3⟩ 10 .leiche .berechtigte .nein = some .bewilligungMoeglich ∧
    enterdigung ⟨2031, 5, 4⟩ ⟨2020, 5, 3⟩ 15 .leiche .berechtigte .nein = some .ruhefrist ∧
    enterdigung ⟨2030, 5, 4⟩ ⟨2020, 5, 3⟩ 5 .leiche .berechtigte .nein = some .bewilligungMoeglich := by decide

/-- Nahe Angehörige brauchen die Zustimmung der berechtigten Person; die Friedhofsverwaltung darf nach Ablauf ohne Bewilligung
umbetten, davor ist der Fall nicht geregelt, soweit nicht schon § 19 Abs 2 ausschließt; angeordnete Enterdigungen brauchen nie eine. -/
theorem enterdigung_antrag :
    enterdigung ⟨2035, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche (.angehoerige false) .ja = some .keinAntragsrecht ∧
    enterdigung ⟨2035, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche (.angehoerige true) .nein = some .bewilligungMoeglich ∧
    enterdigung ⟨2035, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche .friedhofsverwaltung .nein = some .ohneBewilligung ∧
    enterdigung ⟨2025, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche .friedhofsverwaltung .ja = some .nichtGeregelt ∧
    enterdigung ⟨2025, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche .friedhofsverwaltung .nein = some .ruhefrist ∧
    enterdigung ⟨2025, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .urne .friedhofsverwaltung .nein = some .nichtGeregelt ∧
    enterdigung ⟨2025, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche .angeordnet .nein = some .ohneBewilligung ∧
    enterdigung ⟨2015, 7, 6⟩ ⟨2000, 5, 3⟩ 10 .urne .berechtigte .ja = none ∧
    nurBestattungsunternehmen ⟨2025, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche = some true ∧
    nurBestattungsunternehmen ⟨2031, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .leiche = some false ∧
    nurBestattungsunternehmen ⟨2025, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .urne = none ∧
    nurBestattungsunternehmen ⟨2025, 1, 2⟩ ⟨2020, 5, 3⟩ 10 .gebeine = none := by decide

/-- Die Verständigung sechs Monate vor dem 31. Dezember: am 30. Juni 2030 (einem Sonntag) rechtzeitig, am 1. Juli
offen (das Ende könnte auf den Montag rücken), am 2. Juli nicht. -/
theorem verstaendigung_grenze_noe :
    verstaendigungRechtzeitig ⟨2030, 6, 30⟩ ⟨2030, 6, 30⟩ 2030 = some .ja ∧
    verstaendigungRechtzeitig ⟨2030, 7, 1⟩ ⟨2030, 7, 1⟩ 2030 = some .offen ∧
    verstaendigungRechtzeitig ⟨2030, 7, 2⟩ ⟨2030, 7, 2⟩ 2030 = some .nein := by decide +kernel

/-- Zahlung bis zum 31. Dezember verlängert, und vorher ist auch nach einer Zustellung nichts verloren; nach Zustellung am 10. Februar 2031 reicht sie bis zum 10. März 2031, am 11. März
nicht mehr. Ohne Zustellung bleibt es offen. -/
theorem verlaengerung_faelle_noe :
    verlaengert ⟨2030, 12, 31⟩ 2030 (some ⟨2030, 12, 31⟩) none = some .ja ∧
    verlaengert ⟨2031, 3, 10⟩ 2030 (some ⟨2031, 3, 10⟩) (some ⟨2031, 2, 10⟩) = some .ja ∧
    verlaengert ⟨2031, 3, 11⟩ 2030 (some ⟨2031, 3, 11⟩) (some ⟨2031, 2, 10⟩) = some .nein ∧
    verlaengert ⟨2031, 3, 11⟩ 2030 none (some ⟨2031, 2, 10⟩) = some .nein ∧
    verlaengert ⟨2031, 3, 1⟩ 2030 none (some ⟨2031, 2, 10⟩) = some .offen ∧
    verlaengert ⟨2031, 3, 1⟩ 2030 (some ⟨2031, 3, 1⟩) none = some .offen ∧
    verlaengert ⟨2030, 7, 15⟩ 2030 none (some ⟨2030, 6, 1⟩) = some .offen ∧
    verlaengert ⟨2030, 12, 31⟩ 2030 none none = some .offen := by decide +kernel

/-- Tod am 10. Februar 2026: Die drei Monate enden am Sonntag, dem 10. Mai, also am Montag, dem 11. Mai. Bis dahin läuft die Frist.
Danach geht ein schriftlicher Antrag des Kindes dem früheren der Geschwister vor, zwei Kinder erhalten beide, ein mündlicher zählt
nicht. Nach dem Tod am 21. Dezember 2019 endete die Frist erst am 23. März 2020 und ist darum nicht gerechnet. -/
theorem eintritt_frist :
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [⟨.geschwister, ⟨2026, 3, 1⟩, true⟩, ⟨.kind, ⟨2026, 5, 11⟩, true⟩] .entrichtet =
      some (.angehoerige [⟨.kind, ⟨2026, 5, 11⟩, true⟩]) ∧
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [⟨.geschwister, ⟨2026, 3, 1⟩, true⟩, ⟨.kind, ⟨2026, 5, 12⟩, true⟩] .entrichtet =
      some (.angehoerige [⟨.geschwister, ⟨2026, 3, 1⟩, true⟩]) ∧
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [⟨.kind, ⟨2026, 3, 1⟩, true⟩, ⟨.kind, ⟨2026, 4, 1⟩, true⟩] .keineSchuld =
      some (.angehoerige [⟨.kind, ⟨2026, 3, 1⟩, true⟩, ⟨.kind, ⟨2026, 4, 1⟩, true⟩]) ∧
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [⟨.ehegatte, ⟨2026, 3, 1⟩, false⟩] .entrichtet = some .gebuehrenzahler ∧
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [] .keineSchuld = some .verlassenschaft ∧
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [] .geschuldetOffen = some .offen ∧
    eintritt ⟨2026, 5, 11⟩ ⟨2026, 2, 10⟩ [] .entrichtet = some .fristLaeuft ∧
    eintritt ⟨2026, 5, 12⟩ ⟨2026, 2, 10⟩ [] .entrichtet = some .gebuehrenzahler ∧
    eintritt ⟨2026, 2, 9⟩ ⟨2026, 2, 10⟩ [] .entrichtet = none ∧
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [⟨.kind, ⟨2026, 2, 9⟩, true⟩] .entrichtet = none ∧
    eintritt ⟨2026, 3, 1⟩ ⟨2026, 2, 10⟩ [⟨.kind, ⟨2026, 3, 2⟩, true⟩] .entrichtet = none ∧
    eintritt ⟨2020, 6, 1⟩ ⟨2020, 2, 10⟩ [] .entrichtet = none ∧ eintritt ⟨2020, 6, 1⟩ ⟨2019, 12, 21⟩ [] .entrichtet = none ∧
    eintritt ⟨2015, 6, 1⟩ ⟨2014, 2, 10⟩ [] .entrichtet = none := by decide +kernel

/-- Tod am 10. Februar 2020 (COVID-19-Zeit) und am 6. Juli 2015 (frühere Fassung): Ob ein Antrag rechtzeitig ist, bleibt offen,
auch ein mündlicher. Beim Tod am 7. Juli 2015 ist er am 7. Oktober rechtzeitig, am 8. nicht. Vor dem Tod gibt es keinen. -/
theorem antrag_offen :
    antragWirksam ⟨2020, 2, 10⟩ ⟨.kind, ⟨2020, 6, 2⟩, true⟩ = some .offen ∧
    antragWirksam ⟨2015, 7, 6⟩ ⟨.kind, ⟨2015, 8, 3⟩, false⟩ = some .offen ∧
    antragWirksam ⟨2015, 7, 7⟩ ⟨.kind, ⟨2015, 10, 7⟩, true⟩ = some .ja ∧
    antragWirksam ⟨2015, 7, 7⟩ ⟨.kind, ⟨2015, 10, 8⟩, true⟩ = some .nein ∧
    antragWirksam ⟨2026, 2, 10⟩ ⟨.kind, ⟨2026, 2, 9⟩, true⟩ = none := by
  decide +kernel

/-- Ein mündlicher Antrag ist nie wirksam (bei Tod in der geltenden Fassung, außerhalb der COVID-19-Zeit). -/
theorem muendlich_nie (tod : Datum) (a : Antrag) (h : a.schriftlich = false) (hd : Datum.lt a.eingang tod = false)
    (hi : Datum.le inKraft tod = true) (hc : covidBetroffen tod = false) (hz : BgldLBG.Grab.zaehlbar a.eingang = true) :
    antragWirksam tod a = some .nein := by
  simp [antragWirksam, h, hd, hi, hc, hz]

/-- Anwendung: mündlich am Tag nach dem Tod. -/
example : antragWirksam ⟨2026, 2, 10⟩ ⟨.ehegatte, ⟨2026, 2, 11⟩, false⟩ = some .nein :=
  muendlich_nie _ _ rfl (by decide) (by decide) (by decide +kernel) (by decide)

/-- Ehrengrab: 40 Jahre ja, 39 nein; bei 20 Anwesenden reichen 15 Stimmen, 14 nicht. Instandsetzung: vier Monate, mit
Begründung sechs. -/
theorem ehrengrab_und_instandsetzung :
    ehrengrabDauer ⟨2026, 1, 1⟩ (some 40) = some true ∧ ehrengrabDauer ⟨2026, 1, 1⟩ (some 39) = some false ∧ ehrengrabDauer ⟨2026, 1, 1⟩ none = some true ∧
    ehrengrabBeschluss ⟨2026, 1, 1⟩ 15 20 = some true ∧ ehrengrabBeschluss ⟨2026, 1, 1⟩ 14 20 = some false ∧ ehrengrabBeschluss ⟨2026, 1, 1⟩ 0 0 = some false ∧
    ehrengrabBeschluss ⟨2026, 1, 1⟩ 21 20 = some false ∧
    instandsetzungsfristZulaessig ⟨2026, 1, 1⟩ 4 false = some true ∧
    instandsetzungsfristZulaessig ⟨2026, 1, 1⟩ 5 false = some false ∧
    instandsetzungsfristZulaessig ⟨2026, 1, 1⟩ 6 true = some true ∧
    instandsetzungsfristZulaessig ⟨2026, 1, 1⟩ 7 true = some false := by decide

/-- Eine am 18. Dezember 2026 zugestellte Mahnung: Die zwei Wochen enden am Neujahrstag, also erst 2027; das Recht gilt erst mit
Ablauf des Jahres 2027 als entzogen. Eine Zustellung am 17. Dezember endet am 31. Dezember 2026 (ein Donnerstag). -/
theorem mahnung_jahreswechsel :
    entzugMitEndeVon ⟨2026, 12, 18⟩ = some 2027 ∧ entzugMitEndeVon ⟨2026, 12, 17⟩ = some 2026 := by decide +kernel

/-- Grenztage: Am letzten Tag der Ruhefrist noch nur befugte Unternehmen; Tod am Tag des Inkrafttretens zählt; am Todestag
läuft die Frist; ein Antrag am Todestag oder am Stichtag ist möglich. -/
example : nurBestattungsunternehmen ⟨2030, 5, 3⟩ ⟨2020, 5, 3⟩ 10 .leiche = some true ∧
    nurBestattungsunternehmen ⟨2030, 5, 4⟩ ⟨2020, 5, 3⟩ 10 .leiche = some false ∧
    eintritt ⟨2015, 12, 1⟩ ⟨2015, 7, 7⟩ [] .entrichtet = some .gebuehrenzahler ∧
    eintritt ⟨2026, 2, 10⟩ ⟨2026, 2, 10⟩ [] .entrichtet = some .fristLaeuft ∧
    eintritt ⟨2026, 6, 1⟩ ⟨2026, 2, 10⟩ [⟨.kind, ⟨2026, 2, 10⟩, true⟩] .entrichtet =
      some (.angehoerige [⟨.kind, ⟨2026, 2, 10⟩, true⟩]) ∧
    eintritt ⟨2026, 2, 20⟩ ⟨2026, 2, 10⟩ [⟨.kind, ⟨2026, 2, 20⟩, true⟩] .entrichtet = some .fristLaeuft := by
  decide +kernel

end AustrianLawLean.NOeBestG.Grab
