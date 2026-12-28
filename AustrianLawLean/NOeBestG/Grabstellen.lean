import AustrianLawLean.NOeBestG.Totenbeschau

/-!
# NÖ Bestattungsgesetz 2007: Zuweisung von Grabstellen, Heimfall, Bestattung, Grabdenkmal und Instandsetzung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, LGBl. 9480, Gesetzesnummer 20000968, Fassung vom 27. Dezember 2026, CC BY 4.0.
§ 26 (`LNO40014739`), § 29 (`LNO40014742`), § 31 (`LNO40009952`), § 32 (`LNO40009953`), § 33 (`LNO40014746`).

**§ 26 Abs 4:** „Der Antrag auf Zuweisung einer Grabstelle darf nicht abgelehnt werden, wenn es sich bei dem oder der
Verstorbenen um ein Gemeindemitglied oder ein langjähriges ehemaliges Gemeindemitglied handelt oder der Todesfall im
Gemeindegebiet eingetreten ist oder in der Gemeinde des oder der Verstorbenen kein Friedhof vorhanden ist. Darüber hinaus
dürfen Anträge nur abgelehnt werden, wenn der Gemeinderat wegen der begrenzten Belagsmöglichkeit der Friedhöfe und im Hinblick
auf den eigenen Bedarf der Gemeinde die Sperre der Gemeindefriedhöfe für Gemeindefremde generell beschlossen hat und dieser
Beschluss ortsüblich kundgemacht worden ist.“

**§ 29 Abs 3:** Die Gemeinde kennzeichnet die Grabstelle auf vier Monate als „Heimgefallen!“ und macht den Heimfall kund.
Abs 4: Denkmäler, Einfassungen und Baubestandteile sind „innerhalb der Kundmachungsfrist des Abs. 3 durch die bisherige
benützungsberechtigte Person zu entfernen, sofern nicht eine nachweisliche Eigentumsübertragung an eine neue
benützungsberechtigte Person dieser Grabstelle erfolgt. Andernfalls geht das Eigentum auf die Gemeinde über“. Abs 5: Nach
Ablauf kann die Gemeinde Leichenreste und Urnen in einer gemeindeeigenen Grabstelle beisetzen.

**§ 31 Abs 1:** „Die beabsichtigte Bestattung von Leichen und Urnen auf Friedhöfen ist der Gemeinde von der
benützungsberechtigten Person der Grabstelle anzuzeigen. Bei Tod der benützungsberechtigten Person ist die Anzeige von den nahen
Angehörigen (§ 11 Abs. 3) zu erstatten.“

**§ 31 Abs 2:** „Die Bestattung einer Leiche in einer Grabstelle ist nur bis zur Höchstbelagszahl zulässig, soferne nicht eine
Zusammenlegung von Leichenresten möglich ist (§ 27 Abs. 4).“ Abs 3: „Ist eine Bestattung nach Abs. 2 nicht möglich, hat die
Gemeinde der anzeigenden Person eine freie Grabstelle anzubieten.“

**§ 32 Abs 2:** „Die Errichtung von Grabdenkmälern ist innerhalb einer Frist von vier Wochen nach Einlangen der Anzeige mit
Bescheid zu untersagen, wenn: 1. das geplante Grabdenkmal oder dessen Inschrift nicht der Würde und Pietät der Friedhofsanlage
entspricht, 2. das Grabdenkmal andere Grabstellen beeinträchtigen würde oder 3. das Grabdenkmal der Friedhofsordnung nicht
entspricht.“

**§ 33 Abs 3:** Bei unbekanntem Aufenthalt wird die Aufforderung vier Monate kundgemacht; „In diesem Fall beginnt die
Instandsetzungsfrist mit dem ersten Tag des Monates, der dem Tage des Anschlages an der Gemeindetafel folgt.“ Abs 4: Kommt die
berechtigte Person der Instandsetzung nicht nach, gilt das Recht „mit Ablauf des Jahres, in dem die Frist abgelaufen ist, als
entzogen“.

Die §§ 26 bis 33 stehen im Abschnitt über Bestattungsanlagen von Gemeinden (§ 26 Abs 1: ‚in Bestattungsanlagen von
Gemeinden (kommunalen Bestattungsanlagen)‘; §§ 31 und 32 über Friedhöfe).

## Geltungsbeginn

§§ 26, 29 und 33 gelten in der verwendeten Fassung seit 7. Juli 2015, §§ 31 und 32 seit 1. Jänner 2015. Für Tage davor sagen
die Funktionen nichts (`none`); vor dem 7. Juli 2015 sprach § 26 von anderen Grabarten.

## Lesarten

* § 26 Abs 5 Satz 2 (‚Ein solches Ansuchen‘) knüpft an das Ansuchen um eine Grabstelle in einem bestimmten Friedhof bei
  mehreren Friedhöfen an; bei nur einem Friedhof sagt Abs 5 nichts.
* § 29 Abs 3 und 4, § 32 Abs 2: Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG), ordnet das
  Gesetz hier nicht an; beide Enden werden gerechnet, dazwischen `offen`
  (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). Die Kundmachungsfrist des § 29 Abs 3 beginnt mit dem
  Tag der Kundmachung; der Text nennt keine eigene Zählweise.
* § 29 Abs 3 und § 32 Abs 2 im Jahr 2020: Ob die COVID-19-Unterbrechung (22. März bis 30. April 2020) diese Fristen erfasst, ist
  nicht geprüft. Was bis zum rechnerischen Ende geschieht, ist davon unberührt; danach bleibt es ohne obere Grenze `offen`.
  Ein gar nicht entferntes Denkmal geht in jedem Fall auf die Gemeinde über.
* § 33 Abs 3: Der Monatserste, mit dem die Frist beginnt, ist der erste Tag des Monats nach dem Tag des Anschlags an der
  Gemeindetafel.

## Rechtsprechung

LVwG Niederösterreich, 11. 1. 2019, LVwG-AV-1073/001-2018 (ECLI:AT:LVWGNI:2019:LVwG.AV.1073.001.2018): Solange ein
Benützungsrecht nicht erloschen ist, geht es nach dem Tod im Weg der Übertragung (§ 28) weiter und wird nicht neu nach § 26
verliehen; eine Eintragung im Grabstellenverzeichnis hat keine konstitutive Wirkung. Zu §§ 31 und 32 und zu § 29 Abs 3 bis 5
ergab die Suche (27. Dezember 2026) keine Entscheidung.

## Nicht modelliert

* § 26 Abs 1 bis 3 (Grabarten, Inhalt des Ansuchens und des Bescheids).
* § 31 Abs 1: modelliert ist nur, wer anzeigt (`bestattungAnzeigenVon`); welcher nahe Angehörige das bei mehreren tut, sagt der
  Absatz nicht. Die Strafe steht in `NOeBestG.Strafen`.
* § 32 Abs 1 (Beilagen), Abs 3 (Gestattung vor Fristablauf), Abs 4 (Pflanzen und Bäume).
* § 33 Abs 1 (Höchstfrist: `NOeBestG.Grab.instandsetzungsfristZulaessig`), Abs 2 (Sofortmaßnahmen) und Abs 5 (Mahnung:
  `NOeBestG.Grab.entzugMitEndeVon`).
-/

-- Modultabelle: §§ 26, 29 Abs 3 bis 5, 31, 32, 33 NÖ Bestattungsgesetz 2007 (Grabstellen) | `sperre_wirkt_nicht_bei_bindung`, `denkmal_bleibt_bei_rechtzeitiger_entfernung`

namespace AustrianLawLean.NOeBestG.Grabstellen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open NOeBestG.Totenbeschau (seit fassung2015 fassungJuli2015)

/-! ## Zuweisung (§ 26) -/

/-- Umstände, unter denen der Antrag nach § 26 Abs 4 Satz 1 nicht abgelehnt werden darf. -/
structure Bindung where
  gemeindemitglied : Bool
  langjaehrigEhemalig : Bool
  todImGemeindegebiet : Bool
  keinFriedhofInDerGemeindeDesVerstorbenen : Bool
  deriving DecidableEq

/-- Liegt einer der vier Gründe vor? -/
def Bindung.irgendeine (b : Bindung) : Bool :=
  b.gemeindemitglied || b.langjaehrigEhemalig || b.todImGemeindegebiet || b.keinFriedhofInDerGemeindeDesVerstorbenen

/-- § 26 Abs 4: Darf der Antrag abgelehnt werden? `sperreBeschlossen`: Sperre der Gemeindefriedhöfe für Gemeindefremde generell
beschlossen; `kundgemacht`: ortsüblich; `ausBelagsgrund`: wegen begrenzter Belagsmöglichkeit und eigenen Bedarfs. -/
def ablehnbar (stichtag : Datum) (b : Bindung) (sperreBeschlossen kundgemacht ausBelagsgrund : Bool) : Option Bool :=
  seit fassungJuli2015 stichtag (!b.irgendeine && sperreBeschlossen && kundgemacht && ausBelagsgrund)

/-- § 26 Abs 5: Darf das Ansuchen um eine Grabstelle in einem bestimmten Friedhof abgelehnt werden? Bei nur einem Friedhof
`none`. `false` heißt nur: Abs 5 gibt keinen Ablehnungsgrund; die Sperre nach Abs 4 (`ablehnbar`) bleibt daneben. `teilgebietVorbehalten` und `ausTeilgebiet`: die Friedhofsordnung behält die Benützung der Bevölkerung eines Teilgebiets
vor, die Person kommt (nicht) daraus. -/
def friedhofAblehnbarNachAbs5 (stichtag : Datum) (mehrereFriedhoefe aufgelassen raummangelGesperrt teilgebietVorbehalten
    ausTeilgebiet : Bool) : Option Bool :=
  if !mehrereFriedhoefe then none
  else seit fassungJuli2015 stichtag (aufgelassen || raummangelGesperrt || (teilgebietVorbehalten && !ausTeilgebiet))

/-! ## Heimfall (§ 29 Abs 3 bis 5) -/

/-- Berührt der Zeitraum die COVID-19-Unterbrechung von Verfahrensfristen (22. März bis 30. April 2020)? Ob sie diese Fristen
erfasst, ist nicht geprüft; die Funktionen mit Frist geben dann `offen`. -/
def covidZeit (beginn ende : Datum) : Bool := Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- § 29 Abs 3: Rechnerischer letzter Tag der viermonatigen Kennzeichnung und Kundmachung. -/
def kundmachungEnde (kundmachung : Datum) : Datum := kundmachung.plusMonate 4

/-- Wem das Grabdenkmal gehört. -/
inductive Denkmal where
  /-- Die bisherige berechtigte Person behält es (rechtzeitig entfernt). -/
  | bleibtDerPerson
  /-- Das Eigentum ist nachweislich an die neue berechtigte Person der Grabstelle übertragen. -/
  | neueBerechtigtePerson
  /-- Das Eigentum geht auf die Gemeinde über; sie kann die Abtragungskosten vorschreiben. -/
  | gemeinde
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 4. `entfernt`: Tag der Entfernung (`none`: nicht entfernt); `uebertragen`: innerhalb der Frist des Abs 3 nachweislich an eine
neue berechtigte Person der Grabstelle übertragen. `none` vor dem 7. Juli 2015 oder bei Entfernung vor der Kundmachung. -/
def denkmalEigentum (kundmachung : Datum) (entfernt : Option Datum) (uebertragen : Bool) : Option Denkmal :=
  if (entfernt.any (fun t => Datum.lt t kundmachung)) then none
  else seit fassungJuli2015 kundmachung <|
    if uebertragen then .neueBerechtigtePerson
    else match entfernt with
      | some t =>
        match rechtzeitigMitOderOhneVerschiebung (kundmachungEnde kundmachung) t with
        | .ja => .bleibtDerPerson
        | r =>
          if covidZeit kundmachung (kundmachungEnde kundmachung) then .offen
          else if r = .nein then .gemeinde else .offen
      | none => .gemeinde

/-- § 29 Abs 5: Darf die Gemeinde Leichenreste und Urnen in einer gemeindeeigenen Grabstelle beisetzen (nach Ablauf der
Kundmachungsfrist)? -/
def umbettungZulaessig (kundmachung tag : Datum) : Option Wertung :=
  seit fassungJuli2015 kundmachung
    (match rechtzeitigMitOderOhneVerschiebung (kundmachungEnde kundmachung) tag with
     | .ja => .nein
     | r => if covidZeit kundmachung (kundmachungEnde kundmachung) then .offen else Wertung.nicht r)

/-! ## Bestattung in der Grabstelle (§ 31) -/

/-- Wer die beabsichtigte Bestattung bei der Gemeinde anzeigt (§ 31 Abs 1). -/
inductive BestattungsAnzeiger where
  | benuetzungsberechtigte
  /-- Nahe Angehörige (§ 11 Abs 3). -/
  | naheAngehoerige
  deriving DecidableEq, Repr

/-- § 31 Abs 1: Wer zeigt die beabsichtigte Bestattung von Leichen und Urnen auf einem Friedhof der Gemeinde an? -/
def bestattungAnzeigenVon (stichtag : Datum) (berechtigteVerstorben : Bool) : Option BestattungsAnzeiger :=
  seit fassung2015 stichtag (if berechtigteVerstorben then .naheAngehoerige else .benuetzungsberechtigte)

/-- Ergebnis für eine weitere Leiche in der Grabstelle. -/
inductive Belegung where
  /-- Der Höchstbelag steht nicht entgegen (§ 31 Abs 2). Anspruch oder Gestattung (§ 27 Abs 3, bei mehreren Berechtigten
  Zustimmung aller) und die Anzeige der Bestattung (§ 31 Abs 1) sind damit nicht geprüft. -/
  | hoechstbelagNichtEntgegen
  /-- § 31 Abs 3: Die Gemeinde hat eine freie Grabstelle anzubieten. -/
  | freieGrabstelleAnbieten
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 2 und 3. `belegt`: Leichen in der Grabstelle; `hoechst`: Höchstbelagszahl; `zusammenlegung`: Zusammenlegung von
Leichenresten möglich (nach Ablauf der Mindestruhefrist, § 27 Abs 4). Für Urnen regelt der Absatz nichts. -/
def belegung (stichtag : Datum) (belegt hoechst : Nat) (zusammenlegung : Wertung) : Option Belegung :=
  seit fassung2015 stichtag <|
    if belegt < hoechst then .hoechstbelagNichtEntgegen
    else match zusammenlegung with
      | .ja => .hoechstbelagNichtEntgegen
      | .nein => .freieGrabstelleAnbieten
      | .offen => .offen

/-! ## Grabdenkmal (§ 32 Abs 2) -/

/-- § 32 Abs 2: Ist zu untersagen? `unwuerdig`, `beeintraechtigt`, `ordnungswidrig`: die drei Gründe der Z 1 bis 3. -/
def untersagungsgrund (stichtag : Datum) (unwuerdig beeintraechtigt ordnungswidrig : Wertung) : Option Wertung :=
  seit fassung2015 stichtag (Wertung.oder unwuerdig (Wertung.oder beeintraechtigt ordnungswidrig))

/-- § 32 Abs 2: Kommt der Untersagungsbescheid innerhalb der vier Wochen nach Einlangen? -/
def untersagungRechtzeitig (einlangen bescheid : Datum) : Option Wertung :=
  if Datum.lt bescheid einlangen then none
  else seit fassung2015 einlangen <|
    match rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 28) bescheid with
    | .ja => .ja
    | r => if covidZeit einlangen (einlangen.plusTage 28) then .offen else r

/-! ## Instandsetzung bei unbekanntem Aufenthalt (§ 33 Abs 3 und 4) -/

/-- § 33 Abs 3: Die Instandsetzungsfrist beginnt mit dem Ersten des Monats nach dem Anschlag. -/
def instandsetzungsBeginn (anschlag : Datum) : Option Datum :=
  seit fassungJuli2015 anschlag
    (if anschlag.monat = 12 then ⟨anschlag.jahr + 1, 1, 1⟩ else ⟨anschlag.jahr, anschlag.monat + 1, 1⟩)

/-- § 33 Abs 4: Das Jahr, mit dessen Ablauf das Recht als entzogen gilt, wenn die Frist an `fristEnde` abgelaufen und die
Instandsetzung unterblieben ist. -/
def entzugsJahr (fristEnde : Datum) (instandgesetzt : Bool) : Option Nat :=
  if instandgesetzt then none else seit fassungJuli2015 fristEnde fristEnde.jahr

/-! ## Sätze -/

/-- Berührt die Frist die COVID-19-Zeit 2020, steht nur fest, was bis zum rechnerischen Ende geschieht; danach `offen`. -/
theorem covid_offen :
    denkmalEigentum ⟨2020, 3, 1⟩ (some ⟨2020, 6, 1⟩) false = some .bleibtDerPerson ∧
    denkmalEigentum ⟨2020, 3, 1⟩ (some ⟨2020, 8, 1⟩) false = some .offen ∧
    denkmalEigentum ⟨2020, 3, 1⟩ none false = some .gemeinde ∧
    umbettungZulaessig ⟨2020, 1, 1⟩ ⟨2020, 4, 1⟩ = some .nein ∧
    umbettungZulaessig ⟨2020, 1, 1⟩ ⟨2020, 6, 1⟩ = some .offen ∧
    untersagungRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 3, 20⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 4, 10⟩ = some .offen ∧
    untersagungRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 3, 2⟩ = some .ja ∧
    covidZeit ⟨2020, 4, 30⟩ ⟨2020, 8, 30⟩ = true ∧ covidZeit ⟨2020, 5, 1⟩ ⟨2020, 9, 1⟩ = false ∧
    covidZeit ⟨2019, 11, 21⟩ ⟨2020, 3, 22⟩ = true ∧ covidZeit ⟨2019, 11, 21⟩ ⟨2020, 3, 21⟩ = false := by decide +kernel

/-- Ein Gemeindemitglied, ein Todesfall im Gemeindegebiet oder eine Gemeinde ohne Friedhof: Wegen der Sperre darf der Antrag nicht
abgelehnt werden (für einen bestimmten Friedhof kann Abs 5 greifen). -/
theorem sperre_wirkt_nicht_bei_bindung (stichtag : Datum) (b : Bindung) (s k a : Bool) (h : b.irgendeine = true)
    (hd : Datum.le fassungJuli2015 stichtag = true) : ablehnbar stichtag b s k a = some false := by
  simp [ablehnbar, seit, h, hd]

/-- Anwendung: Tod im Gemeindegebiet trotz beschlossener Sperre. -/
example : ablehnbar ⟨2026, 3, 1⟩ ⟨false, false, true, false⟩ true true true = some false :=
  sperre_wirkt_nicht_bei_bindung _ _ _ _ _ rfl (by decide)

/-- Wer das Denkmal vor dem rechnerischen Ende der vier Monate entfernt, behält es. -/
theorem denkmal_bleibt_bei_rechtzeitiger_entfernung :
    denkmalEigentum ⟨2026, 3, 2⟩ (some ⟨2026, 7, 2⟩) false = some .bleibtDerPerson ∧
    denkmalEigentum ⟨2026, 3, 2⟩ (some ⟨2026, 7, 3⟩) false = some .gemeinde ∧
    denkmalEigentum ⟨2026, 3, 2⟩ none false = some .gemeinde ∧
    denkmalEigentum ⟨2026, 3, 2⟩ none true = some .neueBerechtigtePerson ∧
    denkmalEigentum ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) false = none ∧
    denkmalEigentum ⟨2015, 7, 6⟩ none false = none := by decide +kernel

/-- Kundmachung am 15. April 2026: Das rechnerische Ende, der 15. August, ist ein Samstag und Feiertag. Eine Entfernung bis
dahin ist rechtzeitig, am Montag, dem 17. August, offen, am 18. August zu spät. -/
theorem denkmal_grenze :
    denkmalEigentum ⟨2026, 4, 15⟩ (some ⟨2026, 8, 17⟩) false = some .offen ∧
    denkmalEigentum ⟨2026, 4, 15⟩ (some ⟨2026, 8, 15⟩) false = some .bleibtDerPerson ∧
    denkmalEigentum ⟨2026, 4, 15⟩ (some ⟨2026, 8, 18⟩) false = some .gemeinde ∧
    umbettungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .nein ∧
    umbettungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ = some .ja ∧
    umbettungZulaessig ⟨2026, 4, 15⟩ ⟨2026, 8, 17⟩ = some .offen := by decide +kernel

/-- § 26: Sperre nur mit Beschluss, Kundmachung und Belagsgrund; bestimmter Friedhof nur bei mehreren Friedhöfen. -/
theorem noe_zuweisung_faelle :
    ablehnbar ⟨2026, 3, 1⟩ ⟨false, false, false, false⟩ true true true = some true ∧
    ablehnbar ⟨2026, 3, 1⟩ ⟨false, false, false, false⟩ false true true = some false ∧
    ablehnbar ⟨2026, 3, 1⟩ ⟨false, false, false, false⟩ true false true = some false ∧
    ablehnbar ⟨2026, 3, 1⟩ ⟨false, false, false, false⟩ true true false = some false ∧
    ablehnbar ⟨2026, 3, 1⟩ ⟨true, false, false, false⟩ true true true = some false ∧
    ablehnbar ⟨2026, 3, 1⟩ ⟨false, true, false, false⟩ true true true = some false ∧
    ablehnbar ⟨2026, 3, 1⟩ ⟨false, false, false, true⟩ true true true = some false ∧
    friedhofAblehnbarNachAbs5 ⟨2026, 3, 1⟩ false true true true false = none ∧
    friedhofAblehnbarNachAbs5 ⟨2026, 3, 1⟩ true true false false false = some true ∧
    friedhofAblehnbarNachAbs5 ⟨2026, 3, 1⟩ true false true false false = some true ∧
    friedhofAblehnbarNachAbs5 ⟨2026, 3, 1⟩ true false false true false = some true ∧
    friedhofAblehnbarNachAbs5 ⟨2026, 3, 1⟩ true false false true true = some false ∧
    friedhofAblehnbarNachAbs5 ⟨2026, 3, 1⟩ true false false false false = some false := by decide

/-- § 31 Abs 1: die benützungsberechtigte Person, nach ihrem Tod die nahen Angehörigen. -/
theorem noe_bestattungsanzeige_faelle :
    bestattungAnzeigenVon ⟨2026, 3, 1⟩ false = some .benuetzungsberechtigte ∧
    bestattungAnzeigenVon ⟨2026, 3, 1⟩ true = some .naheAngehoerige ∧
    bestattungAnzeigenVon ⟨2014, 12, 31⟩ false = none := by decide

/-- § 31: Höchstbelag, Zusammenlegung, freie Grabstelle. -/
theorem belegung_faelle :
    belegung ⟨2026, 3, 1⟩ 1 2 .nein = some .hoechstbelagNichtEntgegen ∧ belegung ⟨2026, 3, 1⟩ 2 2 .nein = some .freieGrabstelleAnbieten ∧
    belegung ⟨2026, 3, 1⟩ 2 2 .ja = some .hoechstbelagNichtEntgegen ∧ belegung ⟨2026, 3, 1⟩ 2 2 .offen = some .offen ∧
    belegung ⟨2026, 3, 1⟩ 3 2 .nein = some .freieGrabstelleAnbieten ∧ belegung ⟨2014, 12, 31⟩ 0 2 .ja = none := by decide

/-- § 32 Abs 2: Jeder der drei Gründe genügt. Vier Wochen nach dem 2. März 2026 ist der 30. März. -/
theorem denkmal_untersagung_faelle :
    untersagungsgrund ⟨2026, 3, 1⟩ .ja .nein .nein = some .ja ∧ untersagungsgrund ⟨2026, 3, 1⟩ .nein .ja .nein = some .ja ∧
    untersagungsgrund ⟨2026, 3, 1⟩ .nein .nein .ja = some .ja ∧ untersagungsgrund ⟨2026, 3, 1⟩ .nein .nein .nein = some .nein ∧
    untersagungsgrund ⟨2026, 3, 1⟩ .offen .nein .nein = some .offen ∧
    untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    untersagungRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 4, 4⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 4, 7⟩ = some .offen := by decide +kernel

/-- § 33 Abs 3 und 4: Beginn am Monatsersten nach dem Anschlag, Entzug mit dem Jahr des Fristablaufs. -/
theorem instandsetzung_faelle :
    instandsetzungsBeginn ⟨2026, 3, 1⟩ = some ⟨2026, 4, 1⟩ ∧ instandsetzungsBeginn ⟨2026, 12, 31⟩ = some ⟨2027, 1, 1⟩ ∧
    instandsetzungsBeginn ⟨2015, 7, 6⟩ = none ∧
    entzugsJahr ⟨2026, 8, 1⟩ false = some 2026 ∧ entzugsJahr ⟨2026, 8, 1⟩ true = none := by decide

end AustrianLawLean.NOeBestG.Grabstellen
