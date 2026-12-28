import AustrianLawLean.SbgLBG.Bestimmung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Totenbeschau und Obduktion (§§ 1 bis 13)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 28. Dezember 2026, CC BY 4.0:
§ 1 (`LSB40010901`), § 2 (`LSB40020414`), § 3 (`LSB40006754`), § 4 (`LSB40005713`), § 5 (`LSB40026408`), § 7 (`LSB40010903`),
§ 8 (`LSB40010904`), § 9 (`LSB40009070`), § 10 (`LSB12005871`), § 11 (`LSB40027106`), § 13 (`LSB12005874`).
Frühere Fassungen, gelesen: § 5 am 30. November 2022 (`LSB12005866`), § 11 am 31. Mai 2018 (`LSB40010905`) und am 31. März 2023
(`LSB40021523`), § 2 am 31. Dezember 2017 (`LSB40017229`).

* **§ 2 Abs 2:** „Eine zur Feststellung der Todesursache erforderliche Leichenöffnung (Obduktion, § 8) ist in allen Gemeinden vom Amtsarzt
  der Bezirksverwaltungsbehörde oder von dem von dieser Behörde gemäß § 52 Abs 2 AVG herangezogenen Arzt vorzunehmen.“
* **§ 3 Abs 1:** „die Anzeigepflicht besteht für jede dieser Personen nur insoweit, als eine in der Reihenfolge früher genannte Person
  nicht vorhanden ist“
* **§ 5 Abs 1:** „Bis zur Vornahme der Totenbeschau ist der Verstorbene am Sterbe- oder Fundort zu belassen.“ und „Der Transport vor der
  Totenbeschau darf nur zur nächstgelegenen verfügbaren und entsprechend ausgestatteten Leichenhalle (Leichenkammer) gemäß § 17
  vorgenommen werden.“
* **§ 9 Abs 2:** „In den Fällen, in denen eine Leiche aus strafverfahrensrechtlichen oder sanitätspolizeilichen Gründen behördlich
  sichergestellt wurde, darf der Totenbeschaubefund erst ausgestellt werden, wenn die in Betracht kommende Behörde die Leiche zur
  Bestattung freigegeben hat.“
* **§ 11:** „durch einen von der Gemeinde gemäß § 2 Abs 1 bestellten Arzt eine Vergütung in der Höhe des 2-fachen der gemäß Z 1
  geltenden Höhe.“
* **§ 13 Abs 1:** „Eine nicht von der Behörde angeordnete Leichenöffnung (Obduktion) außerhalb einer öffentlichen Krankenanstalt darf nur
  von einem zur Berufsausübung berechtigten Arzt und nur dann vorgenommen werden, wenn eine diesbezügliche Willenserklärung des
  Verstorbenen vorliegt; § 15 Abs. 1 zweiter Satz findet sinngemäß Anwendung.“

## Geltungsbeginn

Jede Funktion führt den Beginn der geprüften Fassung und gibt davor `none`: § 2 und § 5 ab 2018 bzw. 1. Dezember 2022, § 3 ab
1. Juli 2005, § 4 ab 1. Jänner 2004, §§ 7 und 8 ab 1. September 2009, § 9 ab 29. Dezember 2007, §§ 10 und 13 ab 1. Oktober 1986.
Vor dem 1. Dezember 2022 war ein Transport nur mit Zustimmung des Totenbeschauers erlaubt. § 11 lit a Z 2 kennt zwei Faktoren:
das 3,5-fache ab 1. Juni 2018 (§ 49 Abs 6), das 2-fache ab 1. April 2023 (§ 49 Abs 9).

## Rechtsprechung

Keine: Die Abfragen der RIS-Rechtssätze zum Gesetz (VwGH, LVwG, VfGH, Justiz, 28. Dezember 2026) ergaben je 0 Treffer.

## Lesarten

* „innerhalb eines Monats vor Eintritt des Todes“ (§ 4 Abs 1): ab dem Tag einen Kalendermonat vor dem Todestag einschließlich; der
  Text nennt keine Zählweise.
* Das Jahr, in dem die Aufbewahrungsfrist des § 10 Abs 3 beginnt, nennt der Text nur mit „jährlich abzuschließen“: gezählt wird ab
  dem Ablauf des Kalenderjahres.
* § 13 Abs 1: Ist der Wille nicht ausdrücklich erklärt, aber eindeutig erkennbar, ist offen, ob das eine „Willenserklärung“ ist;
  die Angehörigen entscheiden dann nach der sinngemäßen Anwendung nicht (der zweite Satz des § 15 Abs 1 setzt voraus, dass der
  Wille nicht eindeutig erkennbar ist).

## Nicht modelliert

* Verfahren und Vordrucke: Auskünfte und Behandlungsschein über § 4 Abs 1 hinaus, § 6 Abs 2 und 3, Formulare (§ 9 Abs 1), § 12.
* § 8 Abs 3, 4 und 6 (Niederschrift, Reinigung, Teilöffnung), § 13 Abs 2 und 3 über die Verweisung hinaus.
* Die Höhe der Gebührensätze nach dem Gemeindesanitätsgesetz und für gerichtliche Obduktionen (Eingaben).
-/

-- Modultabelle: §§ 1 bis 13 Salzburger Leichen- und Bestattungsgesetz 1986, Totenbeschau und Obduktion | `anzeige_reihenfolge`, `verguetung_bestellter_arzt`

namespace AustrianLawLean.SbgLBG.Totenbeschau

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung Wertung

/-- Gibt `f` nur für Stichtage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

def inKraft1986 : Datum := ⟨1986, 10, 1⟩
def inKraft2 : Datum := ⟨2018, 1, 1⟩
def inKraft3 : Datum := ⟨2005, 7, 1⟩
def inKraft4 : Datum := ⟨2004, 1, 1⟩
def inKraft5 : Datum := ⟨2022, 12, 1⟩
def inKraft7 : Datum := ⟨2009, 9, 1⟩
def inKraft9 : Datum := ⟨2007, 12, 29⟩
def inKraft11a : Datum := ⟨2018, 6, 1⟩
def inKraft11b : Datum := ⟨2023, 4, 1⟩

/-! ## § 2: Wer beschaut und obduziert -/

/-- Wer zur Totenbeschau berufen ist. -/
inductive Beschauer where
  /-- Öffentliche Krankenanstalt: der nach der Organisation betraute Arzt (Abs 3). -/
  | krankenanstaltsarzt
  /-- Stadt Salzburg: Amtsarzt oder von der Stadt bestellter Arzt (Abs 1 lit a). -/
  | stadtAmtsarztOderBestellt
  /-- Andere Gemeinden: Sprengelarzt oder von der Gemeinde bestellter Arzt (Abs 1 lit b). -/
  | sprengelarztOderBestellt
  /-- Obduktion zur Feststellung der Todesursache: Amtsarzt der Bezirksverwaltungsbehörde oder deren Arzt (Abs 2). -/
  | amtsarztBvb
  /-- Kein natürlicher Tod steht fest: Abs 1 nennt dafür niemanden. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 2: `obduktion` heißt die zur Feststellung der Todesursache erforderliche Leichenöffnung. -/
def beschauer (stichtag : Datum) (obduktion oeffentlicheKrankenanstalt natuerlichFeststeht stadtSalzburg : Bool) : Option Beschauer :=
  ab inKraft2 stichtag <|
    if obduktion then .amtsarztBvb
    else if oeffentlicheKrankenanstalt then .krankenanstaltsarzt
    else if !natuerlichFeststeht then .nichtGeregelt
    else if stadtSalzburg then .stadtAmtsarztOderBestellt
    else .sprengelarztOderBestellt

/-! ## § 3: Anzeige des Todesfalles -/

/-- Wo der Tod eingetreten ist (§ 3 Abs 1 lit a bis c). -/
inductive Sterbeort where
  | wohnung
  | anstalt
  | sonst
  deriving DecidableEq, Repr

/-- Die Personen des § 3 Abs 1 lit a in der Reihenfolge des Gesetzes. -/
inductive Anzeiger where
  | angehoerigeImHaushalt
  | wohnungsgenossenOderPfleger
  | wohnungsinhaber
  | hausbesitzerOderVerwalter
  | anstaltsleiter
  | finder
  deriving DecidableEq, Repr

def wohnungsReihe : List Anzeiger :=
  [.angehoerigeImHaushalt, .wohnungsgenossenOderPfleger, .wohnungsinhaber, .hausbesitzerOderVerwalter]

/-- § 3 Abs 1: Wen trifft die Anzeigepflicht? Außerhalb öffentlicher Krankenanstalten; `vorhanden` nennt die vorhandenen Personen.
    `none` im Ergebnis innen heißt: keine der Gruppen ist vorhanden, darüber sagt der Text nichts. -/
def anzeigepflichtig (stichtag : Datum) (oeffentlicheKrankenanstalt : Bool) (ort : Sterbeort) (vorhanden : Anzeiger → Bool) :
    Option (Option Anzeiger) :=
  ab inKraft3 stichtag <|
    if oeffentlicheKrankenanstalt then none else
    match ort with
    | .wohnung => wohnungsReihe.find? vorhanden
    | .anstalt => some .anstaltsleiter
    | .sonst => some .finder

/-- § 3 Abs 3: Bei Totgeburten und Fehlgeburten sind beigezogener Arzt und beigezogene Hebamme anzeigepflichtig, unabhängig davon, ob
    ein anderer schon angezeigt hat. -/
def totgeburtAnzeige (stichtag : Datum) (beigezogen bereitsAngezeigt : Bool) : Option Bool :=
  ab inKraft3 stichtag (let _ := bereitsAngezeigt; beigezogen)

/-- **§ 3 Abs 3:** Ob schon ein anderer angezeigt hat, ändert an der Pflicht nichts. -/
theorem totgeburt_unabhaengig (d : Datum) (b : Bool) : totgeburtAnzeige d b true = totgeburtAnzeige d b false := rfl

/-! ## § 4: Behandelnder Arzt -/

/-- § 4 Abs 1: War der Arzt „innerhalb eines Monats vor Eintritt des Todes“ behandelnd (Lesart der Zählweise im Kopf)? -/
def behandelnderArzt (stichtag behandlung tod : Datum) : Option Bool :=
  ab inKraft4 stichtag (Datum.le tod (behandlung.plusMonate 1) && Datum.le behandlung tod)

/-! ## § 5: Transport vor der Totenbeschau -/

/-- Die ärztliche Bestätigung nach § 5 Abs 1 Satz 2. -/
structure Bestaetigung where
  schriftlich : Bool
  todFestgestellt : Bool
  keineZweifelNatuerlich : Bool
  keineMeldepflichtigeKrankheit : Bool

def Bestaetigung.vollstaendig (b : Bestaetigung) : Bool :=
  b.schriftlich && b.todFestgestellt && b.keineZweifelNatuerlich && b.keineMeldepflichtigeKrankheit

/-- § 5 Abs 1: Darf der Verstorbene vor der Totenbeschau befördert werden? Nur mit vollständiger Bestätigung und nur zur
    nächstgelegenen verfügbaren und ausgestatteten Leichenhalle. -/
def transportVorBeschau (stichtag : Datum) (b : Bestaetigung) (zielNaechsteHalle : Bool) : Option Bool :=
  ab inKraft5 stichtag (b.vollstaendig && zielNaechsteHalle)

/-- § 5 Abs 2: Bei plötzlichem, gewaltsamem oder verdächtigem Tod ist die Lage zu belassen, außer bei Wiederbelebung oder sonstigen
    wichtigen Gründen. `none` innen: kein Fall des Abs 2. -/
def lageBelassen (stichtag : Datum) (verdaechtig wiederbelebung : Bool) (andererWichtigerGrund : Wertung) : Option (Option Wertung) :=
  ab inKraft5 stichtag <|
    if !verdaechtig then none else
    some (nicht (oder (ofBool wiederbelebung) andererWichtigerGrund))

/-! ## §§ 7 und 8: Anzeige an die Bezirksverwaltungsbehörde und Obduktion -/

/-- Was nach der Totenbeschau zu geschehen hat. -/
inductive Schritt where
  /-- Todesursache einwandfrei festgestellt. -/
  | befund
  /-- Der Totenbeschauer zeigt an (§ 7 Abs 1). -/
  | anzeigeAnBvb
  /-- Der Totenbeschauer ist selbst Amtsarzt: er prüft weiter nach § 8. -/
  | selbstAmtsarzt
  /-- Ob die Ursache einwandfrei feststeht, ist offen. -/
  | offen
  deriving DecidableEq, Repr

def nachBeschau (stichtag : Datum) (ursacheKlar : Wertung) (istAmtsarzt : Bool) : Option Schritt :=
  ab inKraft7 stichtag <|
    match ursacheKlar with
    | .ja => .befund
    | .offen => .offen
    | .nein => if istAmtsarzt then .selbstAmtsarzt else .anzeigeAnBvb

/-- § 8 Abs 1: Der Amtsarzt veranlasst die Obduktion, wenn sich die Ursache auch nach Überprüfung und allfälligen Ermittlungen nicht
    einwandfrei feststellen lässt. -/
def obduktionVeranlassen (stichtag : Datum) (klarNachUeberpruefung : Wertung) : Option Wertung :=
  ab inKraft7 stichtag (nicht klarNachUeberpruefung)

/-- § 8 Abs 5: Die Obduktion ist zu unterbrechen, wenn sich Gründe für eine gerichtliche oder sanitätspolizeiliche Obduktion zeigen. -/
def obduktionUnterbrechen (stichtag : Datum) (gerichtlichGeboten sanitaetsGeboten : Wertung) : Option Wertung :=
  ab inKraft7 stichtag (oder gerichtlichGeboten sanitaetsGeboten)

/-- § 8 Abs 2: Die Gemeinde des Sterbeortes stellt den Raum unentgeltlich bei, „sofern die Gemeinde über einen solchen verfügt“. -/
def raumBeistellen (stichtag : Datum) (gemeindeHatRaum : Bool) : Option Bool :=
  ab inKraft7 stichtag gemeindeHatRaum

/-! ## § 9: Totenbeschaubefund -/

/-- § 9 Abs 2: Darf der Befund ausgestellt werden? -/
def befundAusstellen (stichtag : Datum) (sichergestellt freigegeben : Bool) : Option Bool :=
  ab inKraft9 stichtag (!sichergestellt || freigegeben)

/-- Empfänger einer Ausfertigung (§ 9 Abs 1). -/
inductive Empfaenger where
  | bestattungssorge
  | amtsarzt
  | anzeigenderTotenbeschauer
  deriving DecidableEq, Repr

def befundEmpfaenger (stichtag : Datum) (obduktion : Bool) : Option (List Empfaenger) :=
  ab inKraft9 stichtag <|
    if obduktion then [.bestattungssorge, .amtsarzt, .anzeigenderTotenbeschauer] else [.bestattungssorge, .amtsarzt]

/-! ## § 10: Aufbewahrung -/

/-- § 10 Abs 3: letzter Tag der zehnjährigen Aufbewahrung für die Sammlung eines Jahres (Lesart im Kopf). -/
def aufbewahrenBis (stichtag : Datum) (jahr : Nat) : Option Datum :=
  ab inKraft1986 stichtag ⟨jahr + 10, 12, 31⟩

/-! ## § 11: Vergütung -/

/-- Wer die Totenbeschau ohne Obduktion vornimmt. -/
inductive Arzt where
  | amtsOderSprengelarzt
  | gemeindebestellt
  deriving DecidableEq, Repr

/-- § 11 lit a: Vergütung in Cent. `tarif` ist die Höhe nach § 5 Abs 4 Gemeindesanitätsgesetz am Tag der Leistung. `none` vor dem
    1. Juni 2018. -/
def verguetung (leistung : Datum) (a : Arzt) (tarif : Nat) : Option Rat :=
  ab inKraft11a leistung <|
    match a with
    | .amtsOderSprengelarzt => (tarif : Rat)
    | .gemeindebestellt => if Datum.le inKraft11b leistung then 2 * (tarif : Rat) else 7 * (tarif : Rat) / 2

/-- § 49 Abs 9: Die Stadt Salzburg darf Leistungen des § 11 lit a Z 2 ab 1. Jänner 2023 mit bis zu 120 Euro abgelten, bis eine
    geänderte Gebührenvorschrift wirksam wird. `nein` sagt nichts über die reguläre Vergütung. -/
def stadtAbgeltungZulaessig (leistung : Datum) (betragCent : Nat) (neueVorschriftWirksam : Bool) : Bool :=
  Datum.le ⟨2023, 1, 1⟩ leistung && !neueVorschriftWirksam && decide (betragCent ≤ 12000)

/-! ## § 13: Nicht behördlich angeordnete Obduktion -/

/-- Der Wille des Verstorbenen zur Obduktion. -/
inductive Wille where
  | erklaertDafuer
  | erklaertDagegen
  /-- Nicht erklärt, aber eindeutig erkennbar. -/
  | erkennbarDafuer
  | erkennbarDagegen
  | nichtErkennbar
  deriving DecidableEq, Repr

/-- § 13 Abs 1: Darf obduziert werden (außerhalb öffentlicher Krankenanstalten)? `angehoerige` ist das Ergebnis der sinngemäßen
    Anwendung des § 15 Abs 1 zweiter Satz (`Bestimmung.bestimmung` mit der Zustimmung der berufenen Gruppe): `ja` = sie stimmt zu. -/
def privatObduktion (stichtag : Datum) (arztBerechtigt : Bool) (wille : Wille) (angehoerige : Wertung) : Option Wertung :=
  ab inKraft1986 stichtag <|
    if !arztBerechtigt then .nein else
    match wille with
    | .erklaertDafuer => .ja
    | .erklaertDagegen => .nein
    | .erkennbarDafuer => .offen
    | .erkennbarDagegen => .nein
    | .nichtErkennbar => angehoerige

/-! ## Sätze und Beispiele -/

/-- **§ 3 Abs 1:** In der Wohnung trifft die Pflicht die früheste vorhandene Gruppe: Sind Angehörige des gemeinsamen Haushalts da,
    trifft sie diese, gleich wer sonst da ist. -/
theorem anzeige_reihenfolge (d : Datum) (v : Anzeiger → Bool) (hd : Datum.le inKraft3 d = true)
    (h : v .angehoerigeImHaushalt = true) :
    anzeigepflichtig d false .wohnung v = some (some .angehoerigeImHaushalt) := by
  simp [anzeigepflichtig, ab, hd, wohnungsReihe, h]

/-- Anwendung: ein Fall im Jahr 2026. -/
example : anzeigepflichtig ⟨2026, 5, 1⟩ false .wohnung (fun _ => true) = some (some .angehoerigeImHaushalt) :=
  anzeige_reihenfolge _ _ (by decide) rfl

theorem anzeige_faelle :
    anzeigepflichtig ⟨2005, 7, 1⟩ false .wohnung (fun a => a == .wohnungsinhaber || a == .hausbesitzerOderVerwalter)
      = some (some .wohnungsinhaber) ∧
    anzeigepflichtig ⟨2005, 6, 30⟩ false .wohnung (fun _ => true) = none ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false .anstalt (fun _ => false) = some (some .anstaltsleiter) ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false .sonst (fun _ => false) = some (some .finder) ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false .wohnung (fun _ => false) = some none ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ true .wohnung (fun _ => true) = some none ∧
    totgeburtAnzeige ⟨2026, 1, 1⟩ true true = some true ∧ totgeburtAnzeige ⟨2026, 1, 1⟩ false false = some false := by decide

theorem beschauer_faelle :
    beschauer ⟨2026, 1, 1⟩ true false false false = some .amtsarztBvb ∧
    beschauer ⟨2026, 1, 1⟩ false true false true = some .krankenanstaltsarzt ∧
    beschauer ⟨2026, 1, 1⟩ false false true true = some .stadtAmtsarztOderBestellt ∧
    beschauer ⟨2026, 1, 1⟩ false false true false = some .sprengelarztOderBestellt ∧
    beschauer ⟨2026, 1, 1⟩ false false false false = some .nichtGeregelt ∧
    beschauer ⟨2018, 1, 1⟩ false false true false = some .sprengelarztOderBestellt ∧
    beschauer ⟨2017, 12, 31⟩ false false true false = none := by decide

/-- **§ 4 Abs 1:** Grenze des Monats (Todestag 15. März): behandelt am 15. Februar zählt, am 14. Februar nicht; nach dem Tod nicht. -/
theorem behandelnder_grenze :
    behandelnderArzt ⟨2026, 3, 15⟩ ⟨2026, 2, 15⟩ ⟨2026, 3, 15⟩ = some true ∧
    behandelnderArzt ⟨2026, 3, 15⟩ ⟨2026, 2, 14⟩ ⟨2026, 3, 15⟩ = some false ∧
    behandelnderArzt ⟨2026, 3, 15⟩ ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ = some false ∧
    behandelnderArzt ⟨2003, 12, 31⟩ ⟨2003, 12, 30⟩ ⟨2003, 12, 31⟩ = none := by decide

/-- **§ 5 Abs 1:** Fehlt eines der vier Merkmale der Bestätigung oder das richtige Ziel, ist der Transport unzulässig. -/
theorem transport_faelle :
    transportVorBeschau ⟨2022, 12, 1⟩ ⟨true, true, true, true⟩ true = some true ∧
    transportVorBeschau ⟨2022, 11, 30⟩ ⟨true, true, true, true⟩ true = none ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨false, true, true, true⟩ true = some false ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, false, true, true⟩ true = some false ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, false, true⟩ true = some false ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, true, false⟩ true = some false ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ false = some false ∧
    lageBelassen ⟨2026, 1, 1⟩ true false .nein = some (some .ja) ∧
    lageBelassen ⟨2026, 1, 1⟩ true true .nein = some (some .nein) ∧
    lageBelassen ⟨2026, 1, 1⟩ true false .ja = some (some .nein) ∧
    lageBelassen ⟨2026, 1, 1⟩ false false .nein = some none := by decide

theorem obduktion_faelle :
    nachBeschau ⟨2026, 1, 1⟩ .ja false = some .befund ∧
    nachBeschau ⟨2026, 1, 1⟩ .nein false = some .anzeigeAnBvb ∧
    nachBeschau ⟨2026, 1, 1⟩ .nein true = some .selbstAmtsarzt ∧
    nachBeschau ⟨2026, 1, 1⟩ .offen false = some .offen ∧
    nachBeschau ⟨2009, 8, 31⟩ .nein false = none ∧
    obduktionVeranlassen ⟨2026, 1, 1⟩ .nein = some .ja ∧ obduktionVeranlassen ⟨2026, 1, 1⟩ .ja = some .nein ∧
    obduktionUnterbrechen ⟨2026, 1, 1⟩ .ja .nein = some .ja ∧ obduktionUnterbrechen ⟨2026, 1, 1⟩ .nein .nein = some .nein ∧
    raumBeistellen ⟨2026, 1, 1⟩ false = some false ∧
    befundAusstellen ⟨2026, 1, 1⟩ true false = some false ∧ befundAusstellen ⟨2026, 1, 1⟩ true true = some true ∧
    befundAusstellen ⟨2026, 1, 1⟩ false false = some true ∧
    befundEmpfaenger ⟨2026, 1, 1⟩ false = some [.bestattungssorge, .amtsarzt] ∧
    befundEmpfaenger ⟨2026, 1, 1⟩ true = some [.bestattungssorge, .amtsarzt, .anzeigenderTotenbeschauer] ∧
    aufbewahrenBis ⟨2026, 1, 1⟩ 2026 = some ⟨2036, 12, 31⟩ := by decide

/-- **§ 11:** Für den von der Gemeinde bestellten Arzt gilt ab 1. April 2023 das Doppelte, davor das 3,5-fache des Tarifs, für
    Amts- und Sprengelärzte stets der einfache Tarif. -/
theorem verguetung_bestellter_arzt (d : Datum) (t : Nat) (h : Datum.le inKraft11b d = true) (h' : Datum.le inKraft11a d = true) :
    verguetung d .gemeindebestellt t = some (2 * (t : Rat)) ∧ verguetung d .amtsOderSprengelarzt t = some (t : Rat) := by
  simp [verguetung, ab, h, h']

/-- Anwendung: Leistung im Jahr 2026 mit einem Tarif von 40 Euro. -/
example : verguetung ⟨2026, 1, 1⟩ .gemeindebestellt 4000 = some 8000 := by
  have := (verguetung_bestellter_arzt ⟨2026, 1, 1⟩ 4000 (by decide) (by decide)).1
  rw [this]; decide +kernel

theorem verguetung_grenzen :
    verguetung ⟨2023, 3, 31⟩ .gemeindebestellt 4000 = some 14000 ∧
    verguetung ⟨2023, 4, 1⟩ .gemeindebestellt 4000 = some 8000 ∧
    verguetung ⟨2018, 6, 1⟩ .amtsOderSprengelarzt 4000 = some 4000 ∧
    verguetung ⟨2018, 5, 31⟩ .amtsOderSprengelarzt 4000 = none := by decide +kernel

theorem stadt_abgeltung :
    stadtAbgeltungZulaessig ⟨2023, 1, 1⟩ 12000 false = true ∧ stadtAbgeltungZulaessig ⟨2023, 1, 1⟩ 12001 false = false ∧
    stadtAbgeltungZulaessig ⟨2022, 12, 31⟩ 12000 false = false ∧ stadtAbgeltungZulaessig ⟨2024, 1, 1⟩ 12000 true = false := by
  decide

/-- **§ 13 Abs 1:** Ohne berechtigten Arzt oder gegen den erklärten Willen ist die Obduktion nie zulässig, gleich was die
    Angehörigen sagen. -/
theorem obduktion_gegen_willen (d : Datum) (arzt : Bool) (a w : Wertung) (hd : Datum.le inKraft1986 d = true) :
    privatObduktion d arzt .erklaertDagegen a = some .nein ∧ privatObduktion d false .erklaertDafuer w = some .nein := by
  cases arzt <;> simp [privatObduktion, ab, hd]

example : privatObduktion ⟨2026, 1, 1⟩ true .erklaertDagegen .ja = some .nein :=
  (obduktion_gegen_willen _ _ _ .ja (by decide)).1

theorem obduktion_wille_faelle :
    privatObduktion ⟨2026, 1, 1⟩ true .erklaertDafuer .nein = some .ja ∧
    privatObduktion ⟨2026, 1, 1⟩ true .erkennbarDafuer .ja = some .offen ∧
    privatObduktion ⟨2026, 1, 1⟩ true .erkennbarDagegen .ja = some .nein ∧
    privatObduktion ⟨2026, 1, 1⟩ true .nichtErkennbar .ja = some .ja ∧
    privatObduktion ⟨2026, 1, 1⟩ true .nichtErkennbar .nein = some .nein ∧
    privatObduktion ⟨1986, 9, 30⟩ true .erklaertDafuer .ja = none := by decide

end AustrianLawLean.SbgLBG.Totenbeschau
