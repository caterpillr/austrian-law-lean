import AustrianLawLean.SbgLBG.Bestimmung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Totenbeschau und Obduktion (§§ 1 bis 13)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 28. Dezember 2026, CC BY 4.0:
§ 1 (`LSB40010901`), § 2 (`LSB40020414`), § 3 (`LSB40006754`), § 4 (`LSB40005713`), § 5 (`LSB40026408`), § 6 (`LSB12005867`), § 7 (`LSB40010903`),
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
* **§ 6 Abs 2:** „Hievon kann nur dann abgesehen werden, wenn keinerlei Zweifel am Eintritt des Todes und an der Todesursache bestehen.“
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
1. Juli 2005, § 4 ab 1. Jänner 2004, § 6 ab 1. Oktober 1986, §§ 7 und 8 ab 1. September 2009, § 9 ab 29. Dezember 2007, §§ 10 und 13 ab 1. Oktober 1986.
Vor dem 1. Dezember 2022 war ein Transport nur mit Zustimmung des Totenbeschauers erlaubt. § 11 lit a Z 2 kennt zwei Faktoren:
das 3,5-fache ab 1. Juni 2018 (§ 49 Abs 6), das 2-fache ab 1. April 2023 (§ 49 Abs 9).

## Rechtsprechung

Abfrage der Rechtssätze unter ‚LeichenbestattungsG Slbg 1986‘ (28. 12. 2026; VwGH 7, alle zu § 27 und §§ 29 bis 32; LVwG, VfGH,
Justiz 0): keine Entscheidung zu den hier modellierten Bestimmungen.

## Lesarten

* § 3 Abs 1 lit c, „in allen übrigen Fällen“: Gemeint sein können nur Sterbeorte außerhalb von Wohnung und Anstalt oder auch der Fall,
  dass in der Wohnung keine Person der lit a vorhanden ist. Bei der zweiten Lesart trifft die Pflicht den Finder, bei der ersten nennt der
  Text niemanden; das Modell führt den Finder als offene Lesart (`finderNachLesart`).
* „innerhalb eines Monats vor Eintritt des Todes“ (§ 4 Abs 1): ab dem Tag mit derselben Zahl im Monat vor dem Todestag einschließlich,
  fehlt diese Zahl, ab dem Monatsletzten; der Text nennt keine Zählweise. An diesem
  Tag ist nichts zu tun (bloßer Zeitraum), er rückt daher im Modell an keinen Werktag.
* § 5: Ein Transport verändert die Lage. In den Fällen des Abs 2 setzt er daher einen wichtigen Grund voraus (Anwendung).
* Das Jahr, in dem die Aufbewahrungsfrist des § 10 Abs 3 beginnt, nennt der Text nur mit „jährlich abzuschließen“: gezählt wird ab
  dem Ablauf des Kalenderjahres.
* § 13 Abs 1: Ist der Wille nicht ausdrücklich erklärt, aber eindeutig erkennbar, ist offen, ob das eine „Willenserklärung“ ist;
  die Angehörigen entscheiden dann nach der sinngemäßen Anwendung nicht (der zweite Satz des § 15 Abs 1 setzt voraus, dass der
  Wille nicht eindeutig erkennbar ist).

## Nicht modelliert

* § 1 (Totenbeschau vor jeder Bestattung; Abs 4: auch bei Totgeburten und Fehlgeburten).
* § 3 Abs 2 und 4, § 7 Abs 2 (Anzeigepflicht nach § 78 StPO).
* Verfahren und Vordrucke: Auskünfte und Behandlungsschein über § 4 Abs 1 hinaus, § 6 Abs 3, Formulare (§ 9 Abs 1), § 12.
* § 13 Abs 1 Sätze 2 bis 4: Verständigung des Amtsarztes, sein Anwesenheitsrecht und die zeitliche Vorsorge (Ordnungspflichten ohne
  im Text genannte Rechtsfolge).
* § 8 Abs 3, 4 und 6 (Niederschrift, Reinigung, Teilöffnung). Aus der Verweisung des § 13 Abs 2 ist nur der geeignete Raum
  (§ 8 Abs 2) abgebildet; § 8 Abs 3 bis 5 (Niederschrift an die Bezirksverwaltungsbehörde, Unterbrechung) und § 13 Abs 3 nicht.
* Die Höhe des Gebührensatzes nach dem Gemeindesanitätsgesetz ist eine Eingabe; die Vergütung für gerichtliche Obduktionen
  (§ 11 lit b) ist nicht modelliert.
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

/-- Ergebnis des § 3 Abs 1. -/
inductive Anzeigepflicht where
  | trifft (a : Anzeiger)
  /-- Tod in der Wohnung, keine Person der lit a vorhanden: Ob lit c („in allen übrigen Fällen“) dann den Finder trifft, ist offen. -/
  | finderNachLesart
  /-- Tod in einer öffentlichen Krankenanstalt: § 3 Abs 1 erfasst ihn nicht. -/
  | nichtNachAbs1
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Wen trifft die Anzeigepflicht? `vorhanden` nennt die vorhandenen Personen. -/
def anzeigepflichtig (stichtag : Datum) (oeffentlicheKrankenanstalt : Bool) (ort : Sterbeort) (vorhanden : Anzeiger → Bool) :
    Option Anzeigepflicht :=
  ab inKraft3 stichtag <|
    if oeffentlicheKrankenanstalt then .nichtNachAbs1 else
    match ort with
    | .wohnung => (wohnungsReihe.find? vorhanden).elim .finderNachLesart .trifft
    | .anstalt => .trifft .anstaltsleiter
    | .sonst => .trifft .finder

/-- Die nach § 3 Abs 3 Beigezogenen. -/
inductive Beigezogen where
  | arzt
  | hebamme
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Wer muss eine Totgeburt oder Fehlgeburt anzeigen? Der beigezogene Arzt und die beigezogene Hebamme, „ohne Rücksicht
    darauf, ob die Anzeige bereits von einer anderen Person erstattet wurde oder hätte erstattet werden sollen“; eine frühere
    Anzeige ist deshalb keine Eingabe. -/
def totgeburtAnzeigepflichtige (stichtag : Datum) (arztBeigezogen hebammeBeigezogen : Bool) : Option (List Beigezogen) :=
  ab inKraft3 stichtag ((if arztBeigezogen then [.arzt] else []) ++ (if hebammeBeigezogen then [.hebamme] else []))

/-! ## § 4: Behandelnder Arzt -/

/-- Der Tag einen Monat vor `d`; fehlt die Tageszahl in diesem Monat, der Monatsletzte (Lesart im Kopf). -/
def monatVorher (d : Datum) : Datum :=
  let jahr := if d.monat = 1 then d.jahr - 1 else d.jahr
  let monat := if d.monat = 1 then 12 else d.monat - 1
  ⟨jahr, monat, min d.tag (Datum.tageImMonat jahr monat)⟩

/-- § 4 Abs 1: War der Arzt „innerhalb eines Monats vor Eintritt des Todes“ behandelnd (Lesart der Zählweise im Kopf)? -/
def behandelnderArzt (stichtag behandlung tod : Datum) : Option Bool :=
  ab inKraft4 stichtag (Datum.le (monatVorher tod) behandlung && Datum.le behandlung tod)

/-! ## § 5: Transport vor der Totenbeschau -/

/-- Die ärztliche Bestätigung nach § 5 Abs 1 Satz 2. -/
structure Bestaetigung where
  schriftlich : Bool
  todFestgestellt : Bool
  keineZweifelNatuerlich : Bool
  keineMeldepflichtigeKrankheit : Bool

def Bestaetigung.vollstaendig (b : Bestaetigung) : Bool :=
  b.schriftlich && b.todFestgestellt && b.keineZweifelNatuerlich && b.keineMeldepflichtigeKrankheit

/-- § 5: Darf der Verstorbene vor der Totenbeschau befördert werden? Nur mit vollständiger Bestätigung und nur zur nächstgelegenen
    verfügbaren und ausgestatteten Leichenhalle (Abs 1); bei plötzlichem, gewaltsamem oder verdächtigem Tod außerdem nur bei einem
    wichtigen Grund (Abs 2). Sind diese Bedingungen erfüllt, ist das Ergebnis `offen`: „nur zulässig, wenn“ nennt notwendige,
    nicht hinreichende Bedingungen. -/
def transportVorBeschau (stichtag : Datum) (b : Bestaetigung) (zielNaechsteHalle ploetzlichGewaltsamVerdaechtig : Bool)
    (wichtigerGrund : Wertung) : Option Wertung :=
  ab inKraft5 stichtag
    (und (und (ofBool (b.vollstaendig && zielNaechsteHalle)) (if ploetzlichGewaltsamVerdaechtig then wichtigerGrund else .ja))
      .offen)

/-- § 5 Abs 2: Bei plötzlichem, gewaltsamem oder verdächtigem Tod ist die Lage zu belassen, außer bei Wiederbelebung oder sonstigen
    wichtigen Gründen. `none` innen: kein Fall des Abs 2. -/
def lageBelassen (stichtag : Datum) (ploetzlichGewaltsamVerdaechtig wiederbelebung : Bool) (andererWichtigerGrund : Wertung) :
    Option (Option Wertung) :=
  ab inKraft5 stichtag <|
    if !ploetzlichGewaltsamVerdaechtig then none else
    some (nicht (oder (ofBool wiederbelebung) andererWichtigerGrund))

/-! ## § 6 Abs 2: Beschau am entkleideten Verstorbenen -/

/-- § 6 Abs 2: Darf davon abgesehen werden? „nur dann … wenn“: Bei Zweifeln nein; ohne Zweifel sagt „kann“ nicht, dass abzusehen
    ist (`offen`). -/
def entkleidenEntbehrlich (stichtag : Datum) (zweifelTod zweifelUrsache : Wertung) : Option Wertung :=
  ab inKraft1986 stichtag (und (und (nicht zweifelTod) (nicht zweifelUrsache)) .offen)

theorem entkleiden_faelle :
    entkleidenEntbehrlich ⟨2026, 1, 1⟩ .ja .nein = some .nein ∧ entkleidenEntbehrlich ⟨2026, 1, 1⟩ .nein .ja = some .nein ∧
    entkleidenEntbehrlich ⟨2026, 1, 1⟩ .nein .nein = some .offen ∧ entkleidenEntbehrlich ⟨1986, 9, 30⟩ .nein .nein = none := by
  decide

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

/-- § 9 Abs 1: Wer bekommt eine Ausfertigung? `anzeigeErstattet`: ein Totenbeschauer hat die Anzeige nach § 7 Abs 1 erstattet. -/
def befundEmpfaenger (stichtag : Datum) (obduktion anzeigeErstattet : Bool) : Option (List Empfaenger) :=
  ab inKraft9 stichtag <|
    if obduktion && anzeigeErstattet then [.bestattungssorge, .amtsarzt, .anzeigenderTotenbeschauer] else [.bestattungssorge, .amtsarzt]

/-! ## § 10: Aufbewahrung -/

/-- § 10 Abs 3: Ist die Sammlung des Jahres `jahr`, abgeschlossen am `abschluss`, am `tag` noch aufzubewahren? Zehn Jahre ab dem
    Ende des Kalenderjahres: `ja`; ob erst ab dem späteren Abschluss zu zählen ist, sagt der Text nicht (dazwischen `offen`). -/
def aufzubewahren (stichtag abschluss tag : Datum) (jahr : Nat) : Option Wertung :=
  ab inKraft1986 stichtag <|
    if Datum.le tag ⟨jahr + 10, 12, 31⟩ then .ja
    else if Datum.le tag (abschluss.plusJahre 10) then .offen
    else .nein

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
    geänderte Gebührenvorschrift wirksam wird. `false` heißt nur: die Ermächtigung deckt den Betrag nicht; sie sagt nichts
    über die reguläre Vergütung. -/
def stadtErmaechtigungDeckt (leistung : Datum) (betragCent : Nat) (neueVorschriftWirksam : Bool) : Bool :=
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

/-- § 13 Abs 1 und Abs 2 mit § 8 Abs 2 Satz 1: Darf obduziert werden (außerhalb öffentlicher Krankenanstalten)? Ohne hiefür
    geeigneten Raum nicht. `angehoerige` ist das Ergebnis der sinngemäßen Anwendung des § 15 Abs 1 zweiter Satz
    (`Bestimmung.bestimmung` mit der Zustimmung der berufenen Gruppe): `ja` = sie stimmt zu. Ein `ja` gibt die Funktion nie:
    „darf nur … wenn“ nennt notwendige Bedingungen. -/
def privatObduktion (stichtag : Datum) (arztBerechtigt geeigneterRaum : Bool) (wille : Wille) (angehoerige : Wertung) : Option Wertung :=
  ab inKraft1986 stichtag <|
    if !arztBerechtigt || !geeigneterRaum then .nein else
    match wille with
    | .erklaertDafuer => .offen
    | .erklaertDagegen => .nein
    | .erkennbarDafuer => .offen
    | .erkennbarDagegen => .nein
    | .nichtErkennbar => und angehoerige .offen

/-! ## Sätze und Beispiele -/

/-- **§ 3 Abs 1:** In der Wohnung trifft die Pflicht die früheste vorhandene Gruppe: Sind Angehörige des gemeinsamen Haushalts da,
    trifft sie diese, gleich wer sonst da ist. -/
theorem anzeige_reihenfolge (d : Datum) (v : Anzeiger → Bool) (hd : Datum.le inKraft3 d = true)
    (h : v .angehoerigeImHaushalt = true) :
    anzeigepflichtig d false .wohnung v = some (.trifft .angehoerigeImHaushalt) := by
  simp [anzeigepflichtig, ab, hd, wohnungsReihe, h]

/-- Anwendung: ein Fall im Jahr 2026. -/
example : anzeigepflichtig ⟨2026, 5, 1⟩ false .wohnung (fun _ => true) = some (.trifft .angehoerigeImHaushalt) :=
  anzeige_reihenfolge _ _ (by decide) rfl

theorem todesfallanzeige_faelle :
    anzeigepflichtig ⟨2005, 7, 1⟩ false .wohnung (fun a => a == .wohnungsinhaber || a == .hausbesitzerOderVerwalter)
      = some (.trifft .wohnungsinhaber) ∧
    anzeigepflichtig ⟨2005, 6, 30⟩ false .wohnung (fun _ => true) = none ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false .anstalt (fun _ => false) = some (.trifft .anstaltsleiter) ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false .sonst (fun _ => false) = some (.trifft .finder) ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false .wohnung (fun _ => false) = some .finderNachLesart ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ true .wohnung (fun _ => true) = some .nichtNachAbs1 ∧
    totgeburtAnzeigepflichtige ⟨2026, 1, 1⟩ true true = some [.arzt, .hebamme] ∧
    totgeburtAnzeigepflichtige ⟨2026, 1, 1⟩ false true = some [.hebamme] ∧
    totgeburtAnzeigepflichtige ⟨2026, 1, 1⟩ true false = some [.arzt] ∧ totgeburtAnzeigepflichtige ⟨2005, 6, 30⟩ true true = none := by decide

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
    behandelnderArzt ⟨2026, 3, 31⟩ ⟨2026, 2, 28⟩ ⟨2026, 3, 31⟩ = some true ∧
    behandelnderArzt ⟨2026, 3, 31⟩ ⟨2026, 2, 27⟩ ⟨2026, 3, 31⟩ = some false ∧
    behandelnderArzt ⟨2026, 5, 31⟩ ⟨2026, 4, 30⟩ ⟨2026, 5, 31⟩ = some true ∧
    behandelnderArzt ⟨2026, 1, 15⟩ ⟨2025, 12, 15⟩ ⟨2026, 1, 15⟩ = some true ∧
    behandelnderArzt ⟨2003, 12, 31⟩ ⟨2003, 12, 30⟩ ⟨2003, 12, 31⟩ = none := by decide

/-- **§ 5 Abs 1:** Fehlt eines der vier Merkmale der Bestätigung oder das richtige Ziel, ist der Transport unzulässig. -/
theorem transport_faelle :
    transportVorBeschau ⟨2022, 12, 1⟩ ⟨true, true, true, true⟩ true false .nein = some .offen ∧
    transportVorBeschau ⟨2022, 11, 30⟩ ⟨true, true, true, true⟩ true false .nein = none ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨false, true, true, true⟩ true false .ja = some .nein ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, false, true, true⟩ true false .ja = some .nein ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, false, true⟩ true false .ja = some .nein ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, true, false⟩ true false .ja = some .nein ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ false false .ja = some .nein ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ true true .nein = some .nein ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ true true .ja = some .offen ∧
    transportVorBeschau ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ true true .offen = some .offen ∧
    lageBelassen ⟨2026, 1, 1⟩ true false .nein = some (some .ja) ∧
    lageBelassen ⟨2026, 1, 1⟩ true true .nein = some (some .nein) ∧
    lageBelassen ⟨2026, 1, 1⟩ true false .ja = some (some .nein) ∧
    lageBelassen ⟨2026, 1, 1⟩ false false .nein = some none := by decide

theorem totenbeschau_obduktion_faelle :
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
    befundEmpfaenger ⟨2026, 1, 1⟩ false true = some [.bestattungssorge, .amtsarzt] ∧
    befundEmpfaenger ⟨2026, 1, 1⟩ true false = some [.bestattungssorge, .amtsarzt] ∧
    befundEmpfaenger ⟨2026, 1, 1⟩ true true = some [.bestattungssorge, .amtsarzt, .anzeigenderTotenbeschauer] ∧
    aufzubewahren ⟨2026, 1, 1⟩ ⟨2027, 1, 31⟩ ⟨2036, 12, 31⟩ 2026 = some .ja ∧
    aufzubewahren ⟨2026, 1, 1⟩ ⟨2027, 1, 31⟩ ⟨2037, 1, 31⟩ 2026 = some .offen ∧
    aufzubewahren ⟨2026, 1, 1⟩ ⟨2027, 1, 31⟩ ⟨2037, 2, 1⟩ 2026 = some .nein := by decide

/-- **§ 11:** Ab 1. April 2023 bekommt der von der Gemeinde bestellte Arzt das Doppelte des Tarifs, der Amts- oder Sprengelarzt den
    einfachen (die Zeit davor: `totenbeschau_verguetung_grenzen`). -/
theorem verguetung_bestellter_arzt (d : Datum) (t : Nat) (h : Datum.le inKraft11b d = true) (h' : Datum.le inKraft11a d = true) :
    verguetung d .gemeindebestellt t = some (2 * (t : Rat)) ∧ verguetung d .amtsOderSprengelarzt t = some (t : Rat) := by
  simp [verguetung, ab, h, h']

/-- Anwendung: Leistung im Jahr 2026 mit einem Tarif von 40 Euro. -/
example : verguetung ⟨2026, 1, 1⟩ .gemeindebestellt 4000 = some 8000 := by
  have := (verguetung_bestellter_arzt ⟨2026, 1, 1⟩ 4000 (by decide) (by decide)).1
  rw [this]; decide +kernel

theorem totenbeschau_verguetung_grenzen :
    verguetung ⟨2023, 3, 31⟩ .gemeindebestellt 4000 = some 14000 ∧
    verguetung ⟨2023, 4, 1⟩ .gemeindebestellt 4000 = some 8000 ∧
    verguetung ⟨2018, 6, 1⟩ .amtsOderSprengelarzt 4000 = some 4000 ∧
    verguetung ⟨2018, 5, 31⟩ .amtsOderSprengelarzt 4000 = none := by decide +kernel

theorem stadt_abgeltung :
    stadtErmaechtigungDeckt ⟨2023, 1, 1⟩ 12000 false = true ∧ stadtErmaechtigungDeckt ⟨2023, 1, 1⟩ 12001 false = false ∧
    stadtErmaechtigungDeckt ⟨2022, 12, 31⟩ 12000 false = false ∧ stadtErmaechtigungDeckt ⟨2024, 1, 1⟩ 12000 true = false := by
  decide

/-- **§ 13 Abs 1:** Ohne berechtigten Arzt oder gegen den erklärten Willen ist die Obduktion nie zulässig, gleich was die
    Angehörigen sagen. -/
theorem obduktion_gegen_willen (d : Datum) (arzt : Bool) (a w : Wertung) (hd : Datum.le inKraft1986 d = true) :
    privatObduktion d arzt true .erklaertDagegen a = some .nein ∧ privatObduktion d false true .erklaertDafuer w = some .nein := by
  cases arzt <;> simp [privatObduktion, ab, hd]

example : privatObduktion ⟨2026, 1, 1⟩ true true .erklaertDagegen .ja = some .nein :=
  (obduktion_gegen_willen _ _ _ .ja (by decide)).1

theorem obduktion_wille_faelle :
    privatObduktion ⟨2026, 1, 1⟩ true true .erklaertDafuer .nein = some .offen ∧
    privatObduktion ⟨2026, 1, 1⟩ true false .erklaertDafuer .ja = some .nein ∧
    privatObduktion ⟨2026, 1, 1⟩ true true .erkennbarDafuer .ja = some .offen ∧
    privatObduktion ⟨2026, 1, 1⟩ true true .erkennbarDagegen .ja = some .nein ∧
    privatObduktion ⟨2026, 1, 1⟩ true true .nichtErkennbar .ja = some .offen ∧
    privatObduktion ⟨2026, 1, 1⟩ true true .nichtErkennbar .nein = some .nein ∧
    privatObduktion ⟨1986, 9, 30⟩ true true .erklaertDafuer .ja = none := by decide

end AustrianLawLean.SbgLBG.Totenbeschau
