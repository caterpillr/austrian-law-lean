import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Dürfen Drittstaatsangehörige Waffen haben? (§§ 9, 11a WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 9 (`NOR40211234`) in Kraft ab 1. Jänner 2019. § 11a (`NOR40239126`) in Kraft ab 1. Jänner 2022.

Herangezogen: § 2 Abs 4 Z 10 Fremdenpolizeigesetz 2005 (`NOR40278221`).

* **Verboten** sind Erwerb, Besitz und Führen von Waffen und Munition drei Gruppen aus Drittstaaten: Menschen ohne Aufenthaltsrecht, Asylwerbern und allen, die hier leben und keinen der vier genannten Aufenthaltstitel haben.
* **Die vier Titel** sind ‚Daueraufenthalt – EU‘, ‚Artikel 50 EUV‘, die Aufenthaltskarte für Angehörige eines EWR-Bürgers und die Daueraufenthaltskarte.
* **Nicht betroffen** sind Österreicher, andere EWR-Bürger und Schweizer.
* Das Verbot gilt **ohne Bescheid**.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 9 und 11a WaffG. Vom OGH, vom VwGH und vom VfGH gab es zu § 11a keinen Treffer.

* **LVwG Niederösterreich LVwG-AV-1129/001-2021** (`ECLI:AT:LVWGNI:2021:LVwG.AV.1129.001.2021`): Ein anerkannter Flüchtling, seit vielen Jahren im Land, fällt »als asylberechtigter Drittstaatsangehöriger« unter das Verbot. Es endet, wenn er den ‚Daueraufenthalt – EU‘ bekommt. Verfassungsrechtliche Bedenken hatte das Gericht nicht.
* **LVwG Niederösterreich LVwG-AV-552/001-2025** (`ECLI:AT:LVWGNI:2025:LVwG.AV.552.001.2025`): Ein Ukrainer mit befristeter Niederlassungsbewilligung verliert wegen des Verbots auch die Jagdkarte.
* **VwG Wien VGW-103/048/10655/2017** (`ECLI:AT:LVWGWI:2017:VGW.103.048.10655.2017`): Wer hier mit Hauptwohnsitz gemeldet ist, hat »jedenfalls seinen Lebensmittelpunkt im Bundesgebiet«.

## Befunde

* **Auch anerkannte Flüchtlinge** (`waffg_11a_wohnhaft`): Asyl oder subsidiärer Schutz nimmt nicht vom Verbot aus, eine Rot-Weiß-Rot – Karte auch nicht.
* **Auch Pfefferspray:** Seit 2019 gilt das Verbot für alle Waffen, nicht nur für Schusswaffen.
* **Touristen** trifft § 11a nicht (`waffg_11a_besuch_und_meldung`). Die übrigen Regeln des Waffengesetzes gelten auch für sie.
* **Schweizer** sind keine EWR-Bürger, aber auch keine Drittstaatsangehörigen (`waffg_ewr_und_schweiz`).

## Auslegung

* **Asylberechtigte:** Das Gesetz nennt sie nicht. Nach der Regierungsvorlage 2016 (ErläutRV 1345 BlgNR XXV. GP) gilt Z 2 für sie und für subsidiär Schutzberechtigte ‚gleichermaßen‘ wie für andere mit Lebensmittelpunkt in Österreich.
* **Geduldete** halten sich nach derselben Vorlage nicht rechtmäßig auf und fallen unter Z 1.
* **Mehrere Staatsangehörigkeiten:** Wer auch Österreicher, EWR-Bürger oder Schweizer ist, ist kein Drittstaatsangehöriger.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 1. Jänner 2022 wieder. § 11a gilt seit 1. März 2017, zuerst nur für Schusswaffen und Munition und seit 1. Jänner 2019 für alle Waffen.

## Nicht modelliert

* Wann man die Aufenthaltstitel bekommt (Niederlassungs- und Aufenthaltsgesetz) und wann ein Aufenthalt rechtmäßig ist (§ 31 FPG).
* Ausnahmen für bestimmte Personen (§ 47), etwa für Dienstwaffen, für Waffen nach völkerrechtlichen Vereinbarungen und für Beschäftigte im Waffengewerbe.
* Ob § 11a auch auf Schießstätten gilt (offen); siehe `WaffG.SportschuetzeUndSchiessstaette`.
* Regeln für Reisende mit Waffen (§§ 36 bis 40) und die Strafen (§§ 50, 51; siehe `WaffG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 11a WaffG, LVwG NÖ AV-1129/001-2021, AV-552/001-2025, VwG Wien 103/048/10655/2017 | `waffg_11a_nur_drittstaat`, `waffg_ewr_und_schweiz`, `waffg_11a_wohnhaft`, `waffg_11a_besuch_und_meldung`, `waffg_11a_asyl`

namespace AustrianLawLean.WaffG.Drittstaatsangehoerige

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Wer ist was? (§ 9) -/

/-- Staatsangehörigkeit. Bei mehreren zählt die, die weiter oben steht. -/
inductive Staat where
  | oesterreich
  /-- Anderer Staat des Europäischen Wirtschaftsraums. -/
  | ewr
  | schweiz
  /-- Jeder andere Staat oder staatenlos. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Ist jemand EWR-Bürger?
    * @key p9/abs1 -/
def Staat.ewrBuerger : Staat → Bool
  | .oesterreich | .ewr => true
  | _ => false

/-- § 9 Abs 3, § 2 Abs 4 Z 10 FPG: Ist jemand Drittstaatsangehöriger? Schweizer sind es nicht.
    * @key p9/abs3 -/
def Staat.drittstaat : Staat → Bool
  | .anderer => true
  | _ => false

/-- Ein Land, das als ‚Mitgliedstaat der Europäischen Union‘ in Frage kommt. -/
inductive Land where
  | euMitglied | schweiz | liechtenstein
  /-- Norwegen und Island: im EWR, aber nicht in der EU. -/
  | norwegenIsland
  | sonstiges
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Gelten für das Land die Regeln des Waffengesetzes über EU-Staaten?
    * @key p9/abs2 -/
def Land.wieEuStaat : Land → Bool
  | .euMitglied | .schweiz | .liechtenstein => true
  | _ => false

/-! ### Waffenverbot kraft Gesetzes (§ 11a) -/

/-- Aufenthaltsrecht eines rechtmäßig aufhältigen Drittstaatsangehörigen. -/
inductive Titel where
  | daueraufenthaltEu
  /-- Für Briten nach dem Austritt aus der EU. -/
  | artikel50Euv
  /-- Aufenthaltskarte für Angehörige eines EWR-Bürgers. -/
  | aufenthaltskarteAngehoerige
  | daueraufenthaltskarte
  /-- Rot-Weiß-Rot – Karte, Rot-Weiß-Rot – Karte plus, Familienangehöriger, Studierende, Blaue Karte EU und andere. -/
  | andererTitel
  | asylberechtigt
  | subsidiaerSchutzberechtigt
  /-- Visum oder visumfreier Aufenthalt. -/
  | besuch
  deriving DecidableEq, Repr

/-- § 11a Z 2: Nimmt dieser Titel vom Verbot aus? -/
def Titel.befreit : Titel → Bool
  | .daueraufenthaltEu | .artikel50Euv | .aufenthaltskarteAngehoerige | .daueraufenthaltskarte => true
  | _ => false

/-- Wie sich jemand in Österreich aufhält. -/
inductive Aufenthalt where
  /-- Auch wer nur geduldet ist. -/
  | unrechtmaessig
  /-- Das Asylverfahren läuft noch. -/
  | asylwerber
  /-- `mittelpunkt`: Mittelpunkt der Lebensbeziehungen in Österreich. `hauptwohnsitz`: hier mit Hauptwohnsitz gemeldet. -/
  | rechtmaessig (mittelpunkt : Wertung) (hauptwohnsitz : Bool) (titel : Titel)
  deriving DecidableEq, Repr

/-- § 11a: Sind Waffen und Munition verboten, ohne dass eine Behörde das ausspricht?
    * @key p11a/t1/satz1
    * @key p11a/z1
    * @key p11a/z2
    * @key p11a/z3 -/
def waffenVerboten (s : Staat) : Aufenthalt → Wertung
  | .unrechtmaessig => ofBool s.drittstaat
  | .asylwerber => ofBool s.drittstaat
  | .rechtmaessig mittelpunkt hauptwohnsitz titel => und (ofBool (s.drittstaat && !titel.befreit)) (oder (ofBool hauptwohnsitz) mittelpunkt)

/-- Befund: Österreicher, EWR-Bürger und Schweizer trifft das Verbot nie. -/
theorem waffg_11a_nur_drittstaat (s : Staat) (a : Aufenthalt) (h : s.drittstaat = false) : waffenVerboten s a = nein := by
  cases a <;> simp [waffenVerboten, h, ofBool, und]

/-- § 9: Schweizer sind weder EWR-Bürger noch Drittstaatsangehörige. Norwegen und Island gelten nicht als EU-Staat, ihre Bürger sind aber EWR-Bürger. -/
theorem waffg_ewr_und_schweiz :
    Staat.schweiz.ewrBuerger = false ∧ Staat.schweiz.drittstaat = false ∧ Staat.oesterreich.ewrBuerger = true ∧ Staat.ewr.ewrBuerger = true ∧ Staat.anderer.ewrBuerger = false ∧ Staat.anderer.drittstaat = true ∧
    Land.schweiz.wieEuStaat = true ∧ Land.liechtenstein.wieEuStaat = true ∧ Land.euMitglied.wieEuStaat = true ∧ Land.norwegenIsland.wieEuStaat = false ∧ Land.sonstiges.wieEuStaat = false := by
  decide

/-- Befund: Wer aus einem Drittstaat kommt und hier lebt, darf erst mit einem der vier genannten Titel Waffen haben. Auch Asylberechtigte sind bis dahin ausgeschlossen. -/
theorem waffg_11a_wohnhaft (t : Titel) :
    waffenVerboten .anderer (.rechtmaessig ja true t) = ofBool (!t.befreit) ∧ Titel.asylberechtigt.befreit = false ∧ Titel.subsidiaerSchutzberechtigt.befreit = false ∧ Titel.andererTitel.befreit = false ∧
    Titel.daueraufenthaltEu.befreit = true ∧ Titel.artikel50Euv.befreit = true ∧ Titel.aufenthaltskarteAngehoerige.befreit = true ∧ Titel.daueraufenthaltskarte.befreit = true := by
  cases t <;> decide

/-- Befund: Ein Tourist fällt nicht unter das Verbot. Wer hier mit Hauptwohnsitz gemeldet ist, hat jedenfalls seinen Lebensmittelpunkt hier. -/
theorem waffg_11a_besuch_und_meldung :
    waffenVerboten .anderer (.rechtmaessig nein false .besuch) = nein ∧ waffenVerboten .anderer (.rechtmaessig nein true .andererTitel) = ja ∧
    waffenVerboten .anderer (.rechtmaessig ja false .andererTitel) = ja ∧ waffenVerboten .anderer (.rechtmaessig offen false .andererTitel) = offen := by
  decide

/-- Asylwerber und Menschen ohne Aufenthaltsrecht aus Drittstaaten: immer verboten. -/
theorem waffg_11a_asyl : waffenVerboten .anderer .asylwerber = ja ∧ waffenVerboten .anderer .unrechtmaessig = ja := by
  decide

end AustrianLawLean.WaffG.Drittstaatsangehoerige
