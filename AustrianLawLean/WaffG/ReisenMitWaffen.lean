import AustrianLawLean.WaffG.Besitzverbot
import AustrianLawLean.Grundlagen.Fristende

/-!
# Mit Waffen über die Grenze (§§ 36 bis 40 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 36 (`NOR40271918`), § 38 (`NOR40271919`), § 39 (`NOR40271920`) in Kraft ab 28. April 2026. § 37 (`NOR40211500`) in Kraft ab 1. Jänner 2019. § 40 (`NOR40119247`) in Kraft ab 1. Oktober 2012.

* **Europäischer Feuerwaffenpass:** Damit nimmt man eingetragene Waffen auf Reisen in andere EU-Staaten mit. Ob das Zielland noch etwas verlangt, regelt dessen Recht.
* **Aus der EU nach Österreich:** Die Waffen müssen im Pass stehen, und die Behörde muss das Mitbringen bewilligen. Ohne Bewilligung geht es für bis zu fünf Waffen, wenn man den Anlass nachweist: Jäger und Nachsteller historischer Ereignisse nur mit Gewehren der Kategorie C, Sportschützen auch mit Pistolen.
* **Auf Dauer in einen anderen EU-Staat:** Man braucht vorher einen Erlaubnisschein, für den Weg nach Österreich in der Regel eine Einwilligung.
* **Von außerhalb der EU:** Man braucht einen österreichischen Waffenpass, eine Waffenbesitzkarte oder eine Bescheinigung der Botschaft. Wer nicht in der EU wohnt, darf für eine bestimmte Jagd oder einen Bewerb auch ohne diese Papiere Gewehre der Kategorie C einführen, die er zu Hause besitzen darf.

* **Unter 18 und bei einem Waffenverbot** ist auch auf Reisen der Besitz verboten; siehe `WaffG.Besitzverbot`.

Die Schweiz und Liechtenstein zählen hier wie EU-Staaten (§ 9 Abs 2, siehe `WaffG.Drittstaatsangehoerige`).

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 36 bis 40 WaffG. Die meisten Treffer des OGH zu §§ 36, 39 und 40 betreffen Strafbestimmungen der Waffengesetze 1967 und 1986 und sind hier nicht einschlägig.

* **VwGH Ra 2021/03/0039** (`ECLI:AT:VWGH:2021:RA2021030039.L02`): »Ein Europäischer Feuerwaffenpass berechtigt nicht zum Erwerb und zum Führen von Schusswaffen«. Die Verlässlichkeit wird beim Ausstellen nicht geprüft.
* **VwGH 2010/03/0156** (Dokumentnummer `JWR_2010030156_20111021X01`): Eine Waffe ohne Erlaubnis in einen anderen EU-Staat zu bringen, macht »allein« noch nicht unverlässlich. Mit anderen Umständen zusammen kann es die Waffenbesitzkarte kosten.
* **VwGH Ra 2017/03/0082** (Dokumentnummer `JWR_2017030082_20171122L08`): Für das Führen nach § 40 zählt »nur auf einen in Österreich gegebenen waffenrechtlichen Bedarf«.
* **LVwG Tirol LVwG-2025/24/0274-2** (`ECLI:AT:LVWGTI:2025:LVwG.2025.24.0274.2`): Jemand brachte sechs Waffen der Kategorie C ohne Erlaubnisschein nach Österreich. Eine allfällige Registrierung hätte ihn »nicht von der Einholung eines Erlaubnisscheines befreit«.
* **VwGH Ra 2024/03/0036** (`ECLI:AT:VWGH:2025:RA2024030036.L04`): Betrifft Waffen mit großem Magazin (§ 17 Abs 1 Z 7 und 8) und nennt auch § 38 Abs 3 Z 2. Ob sie bei den fünf mitzählen, sagt die Entscheidung nicht.

## Befunde

* **Jäger aus der EU: Gewehre ja, Pistole nein** (`waffg_jaeger_aus_eu`). Für eine Pistole brauchen sie vorher eine Bewilligung.
* **Sportschützen aus der EU** (`waffg_sport_aus_eu`) dürfen auch Pistolen mitbringen.
* **Jäger von außerhalb der EU** (`waffg_reise_aus_drittstaat`) dürfen seit 28. April 2026 für eine bestimmte Jagd Gewehre der Kategorie C ohne Bewilligung einführen. Sie dürfen sie nur während der Reise besitzen.
* **Die österreichische Jagdkarte fehlt in § 39 Abs 1** (`waffg_einfuhr_nur_jagdkarte`): Sie genügt, um ein Gewehr der Kategorie C zu besitzen. Zum Einführen aus einem Drittstaat nennt das Gesetz sie nicht. Eine Bescheinigung gibt es nur für Menschen ohne Wohnsitz in Österreich. Nach dem Wortlaut darf eine Jägerin aus Österreich ihr Gewehr nach einer Jagd in Serbien also nicht einführen, wenn sie nur die Jagdkarte hat.

## Auslegung

* **Bis zu fünf Waffen:** Sportschützen dürfen „bis zu fünf Schusswaffen der Kategorie B oder C“ mitbringen. Das Modell zählt beide Kategorien zusammen. Für halbautomatische Waffen mit großem Magazin (§ 17 Abs 1 Z 7 und 8) nennt § 38 Abs 3 keine eigene Zahl. Ob sie bei den fünf mitzählen, ist unklar. Kommt jemand nur mit ihnen auf mehr als fünf, sagt das Modell `offen`.
* **Bewilligung und verbotene Waffen:** § 38 Abs 2 erlaubt das Mitbringen von Schusswaffen mit Bewilligung. Ob das auch das Verbot der §§ 17 und 18 für andere verbotene Waffen und Kriegsmaterial aufhebt, sagt das Gesetz nicht. Das Modell sagt `offen`.
* **Zwei Tage vorher:** Wer am Mittwoch liefert, zeigt es spätestens am Montag an. Das Modell zählt Kalendertage. Ob an einem Wochenende oder Feiertag schon der Werktag davor zählt, sagt das Gesetz nicht; dann ist es `offen`.
* **Durch die EU nach Österreich:** Bringt jemand eine Waffe aus einem Drittstaat durch einen anderen EU-Staat nach Österreich, gilt nach der Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) § 39 und nicht § 37.
* **Einladung als Nachweis:** Dieselbe Vorlage nennt für den Anlass der Reise ‚insbesondere Einladungen zu Sport- oder Jagdveranstaltungen‘.
* **Jagdkarte und Einfuhr:** Ob § 39 Abs 1 auch gilt, wenn man die eigene Waffe von einer Reise zurückbringt, sagt das Gesetz nicht. Entscheidungen dazu wurden nicht gefunden. Das Modell folgt dem Wortlaut und verneint die Einfuhr.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Neu sind die Ausnahme für Reisen aus Drittstaaten (§ 39 Abs 1a) und dass Jäger aus der EU nur noch Waffen der Kategorie C ohne Bewilligung mitbringen.

## Nicht modelliert

* Was andere Staaten verlangen, wenn jemand mit einer Waffe aus Österreich dorthin reist (§ 36 Abs 1).
* Führen auf der Reise: Der Pass erlaubt es nicht. Für Kategorie C siehe `WaffG.GewehreKategorieC`, für den Transport `WaffG.BesitzUndFuehren`.
* Das Verfahren bei der Botschaft (§ 39 Abs 2a), Zoll, Formulare und die Verordnung nach § 37 Abs 4.
* Die Ausnahmen des § 47 für Behörden, Dienstwaffen und das Waffengewerbe.
* Die Strafen (§§ 50, 51); siehe `WaffG.Strafen`.

@nicht-modelliert p36/abs1: richtet sich nach dem Recht des Ziellandes
@nicht-modelliert p36/abs4: Verordnung über die Gestaltung
@nicht-modelliert p37/abs1/satz2: örtliche Zuständigkeit
@nicht-modelliert p37/abs4/satz1: Verordnungsermächtigung
@nicht-modelliert p37/abs4/satz2: Verordnungsermächtigung
@nicht-modelliert p37/abs5: Begleitpapiere beim Transport
@nicht-modelliert p37/abs7/satz1: Kontrolle beim Händler
@nicht-modelliert p37/abs7/satz2: Kontrolle beim Händler
@nicht-modelliert p37/abs7/satz3: Mitteilung zwischen Behörden
@nicht-modelliert p37/abs8: Verordnung über die Gestaltung
@nicht-modelliert p38/abs1: Begriff des Mitbringens
@nicht-modelliert p38/abs2/satz2: Einbringen des Antrags bei der Botschaft
@nicht-modelliert p38/abs5/satz2: Zuständigkeit an Binnengrenzen
@nicht-modelliert p39/abs1/satz2: Zollverfahren
@nicht-modelliert p39/abs1/satz3: Verweis auf § 38
@nicht-modelliert p39/abs2a/satz1: Verfahren bei der Botschaft
@nicht-modelliert p39/abs2a/z1: Verfahren bei der Botschaft
@nicht-modelliert p39/abs2a/z2: Verfahren bei der Botschaft
@nicht-modelliert p39/abs2a/z3: Verfahren bei der Botschaft
@nicht-modelliert p39/abs3/satz2: Zuständigkeit an Binnengrenzen
@nicht-modelliert p39/abs5: Verordnung über die Gestaltung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 40 WaffG, VwGH Ra 2021/03/0039, 2010/03/0156, Ra 2017/03/0082, Ra 2024/03/0036, LVwG Tirol 2025/24/0274-2 | `waffg_feuerwaffenpass`, `waffg_verbringen`, `waffg_verbringen_fristen`, `waffg_verbringen_dauer`, `waffg_jaeger_aus_eu`, `waffg_sport_aus_eu`, `waffg_mitbringen_papiere`, `waffg_reise_aus_drittstaat`, `waffg_einfuhr_nur_jagdkarte`, `waffg_bescheinigung`, `waffg_fuehren_auf_reisen`, `waffg_staatsgast`

namespace AustrianLawLean.WaffG.ReisenMitWaffen

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Kategorien (Kategorie)
open Besitzverbot (Mensch erwachsen)
open Grundlagen (Datum)
open Grundlagen.Fristende (Ende argKalender vorangehenderTagAvg)

/-! ### Europäischer Feuerwaffenpass (§ 36) -/

/-- § 36 Abs 2: Bekommt man in Österreich auf Antrag einen Europäischen Feuerwaffenpass?
    * @key p36/abs2/satz1 -/
def feuerwaffenpass (wohnsitzInOesterreich antrag : Bool) : Bool := wohnsitzInOesterreich && antrag

/-- § 36 Abs 2: So viele Jahre gilt er höchstens, je nachdem, ob er verlängert wurde. Verlängert wird nur einmal.
    * @key p36/abs2/satz2 -/
def feuerwaffenpassJahre (verlaengert : Bool) : Nat := if verlaengert then 10 else 5

/-- Was die Behörde mit einer Waffe im Pass tut. -/
inductive Eintrag where
  | eintragen
  /-- Den Pass einschränken oder entziehen. -/
  | streichen
  | unveraendert
  deriving DecidableEq, Repr

/-- § 36 Abs 3: Trägt die Behörde die Waffe ein, oder streicht sie sie? `stehtImPass`: Sie ist schon eingetragen.
    * @key p36/abs3/satz1
    * @key p36/abs3/satz3 -/
def passEintrag (antrag darfBesitzen stehtImPass : Bool) : Eintrag :=
  if stehtImPass then (if darfBesitzen then .unveraendert else .streichen) else if antrag && darfBesitzen then .eintragen else .unveraendert

/-- § 36 Abs 3 Satz 2: Registriert die Behörde beim Eintragen gleich mit?
    * @key p36/abs3/satz2 -/
def registriertVonAmtsWegen (kategorie : Kategorie) (schonRegistriert : Bool) : Bool := kategorie == .c && !schonRegistriert

/-! ### Dauerhaft in einen anderen EU-Staat oder von dort (§ 37) -/

/-- Wohin die Waffe kommt. -/
inductive Richtung where
  /-- Aus Österreich in einen anderen EU-Staat. `einwilligungFehlt`: Der andere Staat müsste vorher zustimmen und hat es nicht. -/
  | hinaus (einwilligungFehlt : Bool)
  /-- Aus einem anderen EU-Staat nach Österreich. `durchVerordnungFrei`: Eine Verordnung erlaubt es ohne Einwilligung (Abs 4). -/
  | herein (durchVerordnungFrei : Bool)
  deriving DecidableEq, Repr

/-- § 37 Abs 1, 3 und 6: Darf die Behörde den Schein oder die Einwilligung ausstellen? `darfInOesterreichBesitzen`: Der Inhaber darf die Waffe hier haben.
    `gefahr`: Tatsachen lassen eine Gefahr für Ruhe, Ordnung und Sicherheit befürchten.
    * @key p37/abs1/satz1
    * @key p37/abs1/satz3
    * @key p37/abs3/satz1
    * @key p37/abs6 -/
def Richtung.darfAusstellen (r : Richtung) (darfInOesterreichBesitzen : Bool) (gefahr : Wertung) : Wertung :=
  match r with
  | .hinaus einwilligungFehlt => und (ofBool (darfInOesterreichBesitzen && !einwilligungFehlt)) (nicht gefahr)
  | .herein _ => und (ofBool darfInOesterreichBesitzen) (nicht gefahr)

/-- § 37 Abs 1, 3 und 4: Braucht man in Österreich ein solches Papier?
    * @key p37/abs4/satz3 -/
def Richtung.brauchtPapier : Richtung → Bool
  | .hinaus _ => true
  | .herein durchVerordnungFrei => !durchVerordnungFrei

/-- § 37 Abs 3: Darf die Behörde die Einwilligung für so viele Monate ausstellen?
    * @key p37/abs3/satz2 -/
def einwilligungDauer (monate : Nat) : Bool := monate ≤ 12

/-- § 37 Abs 2: Kann die Behörde einem Waffenhändler für so viele Jahre genehmigen, an Händler in einem anderen EU-Staat zu liefern?
    * @key p37/abs2/satz1
    * @key p37/abs2/satz2 -/
def haendlerGenehmigung (antrag beideSindHaendler : Bool) (jahre : Nat) : Bool := antrag && beideSindHaendler && decide (jahre ≤ 3)

/-- § 37 Abs 2 Satz 3: Hat der Händler den Transport spätestens zwei Tage vorher angezeigt? Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, ist `offen`, ob die Anzeige am Tag davor nötig ist, der kein freier Tag ist.
    * @key p37/abs2/satz3 -/
def transportRechtzeitig (anzeige transport : Datum) : Wertung :=
  let letzter := transport.toTag - 2
  (Ende.aus (vorangehenderTagAvg argKalender letzter) letzter).rechtzeitig anzeige.toTag

/-! ### Auf Reisen nach Österreich: aus der EU (§ 38) -/

/-- Wozu jemand mit Waffen nach Österreich kommt. -/
inductive Reisezweck where
  | jagd
  | historischeNachstellung
  | schiesssport
  | anderer
  deriving DecidableEq, Repr

/-- Was jemand mitbringt. -/
structure Gepaeck where
  kategorieB : Nat
  kategorieC : Nat
  /-- Halbautomatische Waffen mit großem Magazin (§ 17 Abs 1 Z 7 und 8). -/
  verbotenGrossesMagazin : Nat
  /-- Andere verbotene Waffen oder Kriegsmaterial. -/
  andereKategorieA : Nat
  deriving DecidableEq, Repr

/-- § 38 Abs 3: Darf man das zu diesem Zweck ohne Bewilligung mitbringen, wenn alles im Pass steht und der Anlass nachgewiesen ist? Kommen Sportschützen erst mit Waffen mit großem Magazin auf mehr als fünf, ist es `offen` (siehe „Auslegung“).
    * @key p38/abs3/satz1
    * @key p38/abs3/z1
    * @key p38/abs3/z2 -/
def Reisezweck.bewilligungsfrei (z : Reisezweck) (g : Gepaeck) : Wertung :=
  match z with
  | .jagd | .historischeNachstellung => ofBool (decide (g.kategorieC ≤ 5) && g.kategorieB == 0 && g.verbotenGrossesMagazin == 0 && g.andereKategorieA == 0)
  | .schiesssport =>
    if 5 < g.kategorieB + g.kategorieC || g.andereKategorieA != 0 then nein
    else if 5 < g.kategorieB + g.kategorieC + g.verbotenGrossesMagazin then offen else ja
  | .anderer => nein

/-- Besuch mit Waffen von jemandem, der in einem anderen EU-Staat wohnt, auch in der Schweiz oder in Liechtenstein. -/
structure EuBesuch extends Mensch where
  zweck : Reisezweck
  gepaeck : Gepaeck
  /-- Alle Waffen stehen in seinem Europäischen Feuerwaffenpass. -/
  imFeuerwaffenpass : Bool
  /-- Er weist die Jagd, den Bewerb oder die Nachstellung nach. -/
  anlassNachgewiesen : Bool
  /-- Eine österreichische Behörde hat das Mitbringen bewilligt und im Pass eingetragen. -/
  bewilligt : Bool
  deriving DecidableEq, Repr

/-- Trifft ihn für eine der Waffen im Gepäck ein Besitzverbot (§§ 11, 11a, 12)? Mit einer Ausnahme unter 18 kommen nur Gewehre der Kategorie C in Frage. -/
def EuBesuch.verboten (b : EuBesuch) : Wertung :=
  b.toMensch.verboten (.schusswaffe (if b.gepaeck.kategorieB == 0 && b.gepaeck.verbotenGrossesMagazin == 0 && b.gepaeck.andereKategorieA == 0 then .c else .b))

/-- § 38 Abs 2 und 3 mit §§ 11, 11a, 12: Darf er die Waffen mitbringen? Ob eine Bewilligung auch für verbotene Waffen und Kriegsmaterial genügt, ist `offen`.
    * @key p38/abs2/satz1
    * @key p38/abs3/s1 -/
def EuBesuch.darfMitbringen (b : EuBesuch) : Wertung :=
  und (und (nicht b.verboten) (ofBool b.imFeuerwaffenpass))
    (oder (und (ofBool b.bewilligt) (if b.gepaeck.andereKategorieA == 0 then ja else offen)) (und (ofBool b.anlassNachgewiesen) (b.zweck.bewilligungsfrei b.gepaeck)))

/-- § 38 Abs 2: Kann die Behörde bewilligen? Nicht, wenn Tatsachen für eine Gefahr sprechen.
    * @key p38/abs2/satz3 -/
def mitbringenBewilligbar (imFeuerwaffenpass : Bool) (gefahr : Wertung) : Wertung := und (ofBool imFeuerwaffenpass) (nicht gefahr)

/-- § 38 Abs 2: Darf die Behörde das Mitbringen für so viele Monate bewilligen? Für jede Verlängerung gilt dieselbe Grenze.
    * @key p38/abs2/satz4 -/
def mitbringenDauer (monate : Nat) : Bool := monate ≤ 12

/-- § 38 Abs 4: Hat er alle Papiere dabei? Den Nachweis für den Anlass braucht nur, wer ohne Bewilligung reist.
    * @key p38/abs4 -/
def EuBesuch.papiereDabei (b : EuBesuch) (passDabei nachweisDabei : Bool) : Bool := passDabei && (b.bewilligt || nachweisDabei)

/-! ### Aus einem Drittstaat (§§ 39, 40) -/

/-- Wer Waffen aus einem Drittstaat einführt. -/
structure Einfuhr extends Mensch where
  /-- Kategorie der Schusswaffe oder der Waffe, zu der die Munition gehört; A ist von § 39 nicht erfasst. -/
  kategorie : Kategorie
  /-- Österreichischer Waffenpass oder passende Waffenbesitzkarte. Eine Jagdkarte zählt hier nicht, § 39 Abs 1 nennt sie nicht. -/
  oesterreichischesPapier : Bool
  /-- Gültige Bescheinigung einer österreichischen Vertretungsbehörde (Abs 2). -/
  bescheinigung : Bool
  /-- Wohnt in einem EU-Staat, auch in Österreich. Die Schweiz und Liechtenstein zählen dazu. -/
  wohntInEu : Bool
  /-- Darf die Waffe dort besitzen, wo er wohnt. -/
  zuHauseErlaubt : Bool
  zweck : Reisezweck
  anlassNachgewiesen : Bool
  deriving DecidableEq, Repr

/-- § 39 Abs 1a: Geht es ohne österreichisches Papier?
    * @key p39/abs1a/satz1 -/
def Einfuhr.freieReise (e : Einfuhr) : Bool := e.kategorie == .c && !e.wohntInEu && e.zuHauseErlaubt && e.anlassNachgewiesen && e.zweck != .anderer

/-- § 39 Abs 1 und 1a mit §§ 11, 11a, 12: Darf er die Schusswaffe oder die Munition dafür einführen?
    * @key p39/abs1/satz1 -/
def Einfuhr.erlaubt (e : Einfuhr) : Wertung := und (nicht (e.toMensch.verboten (.schusswaffe e.kategorie))) (ofBool (e.kategorie != .a && (e.oesterreichischesPapier || e.bescheinigung || e.freieReise)))

/-- § 39 Abs 1a Satz 2, Abs 4 Satz 1: Darf er sie danach in Österreich besitzen?
    * @key p39/abs1a/satz2
    * @key p39/abs4 -/
def Einfuhr.besitzErlaubt (e : Einfuhr) (reiseDauertAn : Bool) : Wertung :=
  und (nicht (e.toMensch.verboten (.schusswaffe e.kategorie))) (ofBool (e.kategorie != .a && (e.oesterreichischesPapier || e.bescheinigung || (e.freieReise && reiseDauertAn))))

/-- § 39 Abs 2: Kann die Vertretungsbehörde eine Bescheinigung ausstellen? `wirktMit`: Er hilft ausreichend mit, den Sachverhalt zu klären.
    * @key p39/abs2/satz1
    * @key p39/abs2/satz2 -/
def bescheinigungMoeglich (wohnsitzInOesterreich persoenlicherBedarf zuHauseErlaubt : Bool) (gefahr wirktMit : Wertung) : Wertung :=
  und (ofBool (!wohnsitzInOesterreich && persoenlicherBedarf && zuHauseErlaubt)) (und (nicht gefahr) wirktMit)

/-- § 39 Abs 2 und 4: Höchstdauer der Bescheinigung in Monaten, vor und nach einer Verlängerung im Inland.
    * @key p39/abs2/satz3
    * @key p39/abs4 -/
def bescheinigungMonate (verlaengert : Bool) : Nat := if verlaengert then 24 else 3

/-- § 40 Abs 1: Kann die Behörde auch das Führen bewilligen? Nur bei nachgewiesenem Bedarf.
    * @key p40/abs1 -/
def fuehrenBewilligbar (rechtmaessigMitgebracht : Bool) (bedarf : Wertung) : Wertung := und (ofBool rechtmaessigMitgebracht) bedarf

/-- § 40 Abs 2: Höchstdauer der Bewilligung zum Führen in Monaten. Sie endet nie nach der zum Besitz.
    * @key p40/abs2/satz1
    * @key p40/abs2/satz2 -/
def fuehrenMonate (bedarfMonate besitzMonate : Nat) : Nat := min (min bedarfMonate 24) besitzMonate

/-! ### Staatsgäste (§ 38 Abs 5, § 39 Abs 3, § 40 Abs 3) -/

/-- Was ein Staatsgast mit seiner Schusswaffe tun will. -/
inductive Gastwunsch where
  | besitzen
  | fuehren
  deriving DecidableEq, Repr

/-- Darf die Grenzübergangsstelle oder beauftragte Waffenbehörde Staatsgästen und ihren Begleitern von sich aus eine Bewilligung erteilen? Nur mit Zustimmung des Innenministers.
    `ausDrittstaat`: Dann muss der Gast die Waffen zu Hause besitzen dürfen; für das Führen immer. Das Führen nennt das Gesetz nur für Kategorie B.
    * @key p38/abs5/satz1
    * @key p39/abs3/satz1
    * @key p40/abs3 -/
def staatsgast (ministerStimmtZu ausDrittstaat zuHauseErlaubt : Bool) (wunsch : Gastwunsch) (kategorie : Kategorie) : Bool :=
  ministerStimmtZu && match wunsch with
    | .besitzen => zuHauseErlaubt || !ausDrittstaat
    | .fuehren => zuHauseErlaubt && kategorie == .b

/-! ### Sätze -/

/-- Zwei Jagdgewehre. -/
def zweiGewehre : Gepaeck := { kategorieB := 0, kategorieC := 2, verbotenGrossesMagazin := 0, andereKategorieA := 0 }

/-- Jäger aus Bayern mit zwei Gewehren im Feuerwaffenpass und einer Jagdeinladung. -/
def jaegerAusBayern : EuBesuch := { erwachsen with zweck := .jagd, gepaeck := zweiGewehre, imFeuerwaffenpass := true, anlassNachgewiesen := true, bewilligt := false }

/-- Jägerin aus der Türkei mit einem Gewehr und einer Einladung zur Jagd. -/
def jaegerinAusDrittstaat : Einfuhr := { erwachsen with kategorie := .c, oesterreichischesPapier := false, bescheinigung := false, wohntInEu := false, zuHauseErlaubt := true, zweck := .jagd, anlassNachgewiesen := true }

/-- Jägerin aus Österreich ohne Waffenpass und Waffenbesitzkarte. Sie kommt mit dem eigenen Gewehr von einer Jagd in Serbien zurück. -/
def jaegerinAusOesterreich : Einfuhr := { jaegerinAusDrittstaat with wohntInEu := true }

/-- § 36: Den Pass gibt es nur mit Wohnsitz in Österreich. Er gilt fünf, nach einer Verlängerung insgesamt zehn Jahre. -/
theorem waffg_feuerwaffenpass :
    feuerwaffenpass true true = true ∧ feuerwaffenpass false true = false ∧ feuerwaffenpass true false = false ∧ feuerwaffenpassJahre false = 5 ∧ feuerwaffenpassJahre true = 10 ∧
    passEintrag true true false = .eintragen ∧ passEintrag false true false = .unveraendert ∧ passEintrag true false false = .unveraendert ∧ passEintrag false true true = .unveraendert ∧ passEintrag true false true = .streichen ∧
    registriertVonAmtsWegen .c false = true ∧ registriertVonAmtsWegen .c true = false ∧ registriertVonAmtsWegen .b false = false := by
  decide

/-- § 37: Hinaus braucht es einen Erlaubnisschein, herein eine Einwilligung, außer eine Verordnung verzichtet darauf. -/
theorem waffg_verbringen :
    (Richtung.hinaus false).darfAusstellen true nein = ja ∧ (Richtung.hinaus true).darfAusstellen true nein = nein ∧ (Richtung.hinaus false).darfAusstellen false nein = nein ∧ (Richtung.hinaus false).darfAusstellen true ja = nein ∧
    (Richtung.herein false).darfAusstellen true nein = ja ∧ (Richtung.herein false).darfAusstellen false nein = nein ∧ (Richtung.herein false).darfAusstellen true ja = nein ∧ (Richtung.herein false).darfAusstellen true offen = offen ∧
    (Richtung.hinaus false).brauchtPapier = true ∧ (Richtung.herein false).brauchtPapier = true ∧ (Richtung.herein true).brauchtPapier = false := by
  decide

/-- § 37 Abs 2: Der Händler zeigt den Transport am Mittwoch spätestens am Montag an. Fällt der letzte Tag auf einen Sonntag, ist der Samstag und Sonntag `offen`. -/
theorem waffg_verbringen_fristen :
    transportRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ = ja ∧ transportRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 3⟩ = nein ∧ transportRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 3, 9⟩ = ja ∧ transportRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 3, 9⟩ = offen ∧ transportRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 9⟩ = nein := by
  decide +kernel

/-- § 37 Abs 2 und 3, § 38 Abs 2: Höchstdauer der Bewilligungen. -/
theorem waffg_verbringen_dauer :
    einwilligungDauer 12 = true ∧ einwilligungDauer 13 = false ∧ haendlerGenehmigung true true 3 = true ∧ haendlerGenehmigung true true 4 = false ∧ haendlerGenehmigung true false 1 = false ∧ haendlerGenehmigung false true 1 = false ∧
    mitbringenDauer 12 = true ∧ mitbringenDauer 13 = false := by
  decide

/-- Befund: Jäger aus der EU dürfen bis zu fünf Gewehre der Kategorie C ohne Bewilligung mitbringen, aber keine Pistole. -/
theorem waffg_jaeger_aus_eu :
    jaegerAusBayern.darfMitbringen = ja ∧ { jaegerAusBayern with gepaeck := { zweiGewehre with kategorieC := 5 } }.darfMitbringen = ja ∧ { jaegerAusBayern with gepaeck := { zweiGewehre with kategorieC := 6 } }.darfMitbringen = nein ∧
    { jaegerAusBayern with gepaeck := { zweiGewehre with kategorieB := 1 } }.darfMitbringen = nein ∧ { jaegerAusBayern with gepaeck := { zweiGewehre with verbotenGrossesMagazin := 1 } }.darfMitbringen = nein ∧
    { jaegerAusBayern with gepaeck := { zweiGewehre with andereKategorieA := 1 } }.darfMitbringen = nein ∧ { jaegerAusBayern with imFeuerwaffenpass := false }.darfMitbringen = nein ∧ { jaegerAusBayern with anlassNachgewiesen := false }.darfMitbringen = nein ∧
    { jaegerAusBayern with zweck := .historischeNachstellung }.darfMitbringen = ja ∧ { jaegerAusBayern with zweck := .anderer }.darfMitbringen = nein ∧ { jaegerAusBayern with zweck := .anderer, bewilligt := true }.darfMitbringen = ja ∧
    { jaegerAusBayern with alter := 17 }.darfMitbringen = nein ∧ { jaegerAusBayern with alter := 17, ausnahme := some .jagd }.darfMitbringen = ja ∧ { jaegerAusBayern with waffenverbot := true, bewilligt := true }.darfMitbringen = nein ∧
    { jaegerAusBayern with gepaeck := { zweiGewehre with andereKategorieA := 1 }, bewilligt := true }.darfMitbringen = offen ∧ { jaegerAusBayern with gepaeck := { zweiGewehre with verbotenGrossesMagazin := 1 }, bewilligt := true }.darfMitbringen = ja ∧
    { jaegerAusBayern with alter := 17, ausnahme := some .jagd, gepaeck := { zweiGewehre with kategorieB := 1 }, bewilligt := true }.darfMitbringen = nein := by
  decide

/-- Befund: Sportschützen aus der EU dürfen auch Pistolen mitbringen, zusammen mit Gewehren höchstens fünf. Ob Waffen mit großem Magazin dabei mitzählen, ist offen. -/
theorem waffg_sport_aus_eu :
    Reisezweck.schiesssport.bewilligungsfrei { zweiGewehre with kategorieB := 3 } = ja ∧ Reisezweck.schiesssport.bewilligungsfrei { zweiGewehre with kategorieB := 4 } = nein ∧
    Reisezweck.schiesssport.bewilligungsfrei { zweiGewehre with verbotenGrossesMagazin := 1 } = ja ∧ Reisezweck.schiesssport.bewilligungsfrei { zweiGewehre with andereKategorieA := 1 } = nein ∧
    Reisezweck.schiesssport.bewilligungsfrei { zweiGewehre with verbotenGrossesMagazin := 3 } = ja ∧ Reisezweck.schiesssport.bewilligungsfrei { zweiGewehre with verbotenGrossesMagazin := 4 } = offen := by
  decide

/-- § 38 Abs 2 und 4: Bewilligung und mitzuführende Papiere. -/
theorem waffg_mitbringen_papiere :
    mitbringenBewilligbar true nein = ja ∧ mitbringenBewilligbar false nein = nein ∧ mitbringenBewilligbar true ja = nein ∧ mitbringenBewilligbar true offen = offen ∧
    jaegerAusBayern.papiereDabei true true = true ∧ jaegerAusBayern.papiereDabei true false = false ∧ jaegerAusBayern.papiereDabei false true = false ∧ { jaegerAusBayern with bewilligt := true }.papiereDabei true false = true := by
  decide

/-- Befund: Auch Jäger von außerhalb der EU dürfen Gewehre der Kategorie C für eine bestimmte Jagd ohne Papier aus Österreich einführen und während der Reise besitzen. Für Pistolen brauchen sie eine Bescheinigung. -/
theorem waffg_reise_aus_drittstaat :
    jaegerinAusDrittstaat.erlaubt = ja ∧ jaegerinAusDrittstaat.besitzErlaubt true = ja ∧ jaegerinAusDrittstaat.besitzErlaubt false = nein ∧ { jaegerinAusDrittstaat with kategorie := .b }.erlaubt = nein ∧
    { jaegerinAusDrittstaat with kategorie := .b, bescheinigung := true }.erlaubt = ja ∧ { jaegerinAusDrittstaat with kategorie := .b, bescheinigung := true }.besitzErlaubt false = ja ∧
    { jaegerinAusDrittstaat with zuHauseErlaubt := false }.erlaubt = nein ∧ { jaegerinAusDrittstaat with zweck := .anderer }.erlaubt = nein ∧ { jaegerinAusDrittstaat with anlassNachgewiesen := false }.erlaubt = nein ∧
    { jaegerinAusDrittstaat with wohntInEu := true }.erlaubt = nein ∧ { jaegerinAusDrittstaat with wohntInEu := true, oesterreichischesPapier := true }.erlaubt = ja ∧ { jaegerinAusDrittstaat with wohntInEu := true, oesterreichischesPapier := true }.besitzErlaubt false = ja ∧
    { jaegerinAusDrittstaat with kategorie := .a, oesterreichischesPapier := true }.erlaubt = nein ∧ { jaegerinAusDrittstaat with kategorie := .a, bescheinigung := true }.besitzErlaubt true = nein ∧
    { jaegerinAusDrittstaat with alter := 17 }.erlaubt = nein ∧ { jaegerinAusDrittstaat with waffenverbot := true, bescheinigung := true }.erlaubt = nein ∧ { jaegerinAusDrittstaat with waffenverbot := true }.besitzErlaubt true = nein := by
  decide

/-- Befund: Wer in Österreich lebt und nur eine Jagdkarte hat, darf sein Gewehr nach dem Wortlaut nicht aus einem Drittstaat einführen. Mit Waffenbesitzkarte geht es. -/
theorem waffg_einfuhr_nur_jagdkarte :
    jaegerinAusOesterreich.erlaubt = nein ∧ { jaegerinAusOesterreich with oesterreichischesPapier := true }.erlaubt = ja ∧ bescheinigungMoeglich true true true nein ja = nein := by
  decide

/-- § 39 Abs 2 und 4: Die Bescheinigung gilt höchstens drei Monate, nach einer Verlängerung höchstens zwei Jahre. -/
theorem waffg_bescheinigung :
    bescheinigungMoeglich false true true nein ja = ja ∧ bescheinigungMoeglich true true true nein ja = nein ∧ bescheinigungMoeglich false false true nein ja = nein ∧ bescheinigungMoeglich false true false nein ja = nein ∧
    bescheinigungMoeglich false true true ja ja = nein ∧ bescheinigungMoeglich false true true nein nein = nein ∧ bescheinigungMoeglich false true true offen ja = offen ∧ bescheinigungMonate false = 3 ∧ bescheinigungMonate true = 24 := by
  decide

/-- § 40: Führen geht nur mit eigener Bewilligung und nie länger als der Besitz oder zwei Jahre. -/
theorem waffg_fuehren_auf_reisen (bedarf besitz : Nat) :
    fuehrenBewilligbar true ja = ja ∧ fuehrenBewilligbar false ja = nein ∧ fuehrenBewilligbar true nein = nein ∧ fuehrenBewilligbar true offen = offen ∧
    fuehrenMonate bedarf besitz ≤ 24 ∧ fuehrenMonate bedarf besitz ≤ besitz ∧ fuehrenMonate bedarf besitz ≤ bedarf ∧ fuehrenMonate 30 36 = 24 ∧ fuehrenMonate 2 3 = 2 := by
  refine ⟨by decide, by decide, by decide, by decide, ?_, ?_, ?_, by decide, by decide⟩ <;> simp only [fuehrenMonate] <;> omega

/-- Staatsgäste: Ohne Zustimmung des Innenministers geht nichts. Das Führen kann so nur für Kategorie B bewilligt werden. -/
theorem waffg_staatsgast :
    staatsgast true false false .besitzen .b = true ∧ staatsgast false false true .besitzen .b = false ∧ staatsgast true true false .besitzen .b = false ∧ staatsgast true true true .besitzen .c = true ∧
    staatsgast true false true .fuehren .b = true ∧ staatsgast true false false .fuehren .b = false ∧ staatsgast true false true .fuehren .c = false ∧ staatsgast false false true .fuehren .b = false := by
  decide

end AustrianLawLean.WaffG.ReisenMitWaffen
