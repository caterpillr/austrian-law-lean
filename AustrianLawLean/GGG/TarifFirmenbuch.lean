import AustrianLawLean.GGG.TarifBetraege
import AustrianLawLean.GGG.TarifGrundbuch

/-!
# Tarifpost 10: Firmenbuch und Schiffsregister (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Zitate:
* **TP 10 Z I lit a Anm 3 GGG:** „bei Anträgen zur erstmaligen Eintragung nach der beantragten Rechtsform des Rechtsträgers, dessen
  Eintragung begehrt wird.“
* **TP 10 Anm 1a GGG:** „Wenn nicht die Eingabe und sämtliche Urkunden im elektronischen Rechtsverkehr übermittelt werden, erhöht
  sich die Eingabengebühr um 19 Euro“.
* **TP 10 Anm 8 GGG:** „Die Gebühren für die Eintragungen, die unmittelbar im Zusammenhang mit der Neugründung eines Betriebs
  anfallen, samt der damit im Zusammenhang stehenden Eingabengebühren, sind auch dann nicht zu erheben, wenn der amtliche Vordruck
  nach § 4 Abs. 1 und 3 NeuFöG bis spätestens 14 Tage nach dem Antrag auf Eintragung beim zuständigen Gericht einlangt“.

## Befunde

**Befund:** Werden zwei Verschmelzungen eingetragen, kostet das nur einmal 479 Euro, zwei Satzungsänderungen dagegen zweimal
(`ggg32_tp10_verschmelzung_einmal`).

## Lesarten

* Anm 8 verlangt die ausdrückliche Inanspruchnahme der Befreiung „in diesem Antrag“ für den Fall, dass der Vordruck noch fehlt;
  ob sie auch verlangt ist, wenn er schon vorliegt, sagt der Text nicht. Das Modell verlangt sie immer.
* Die Befreiung nach Anm 8 setzt den amtlichen Vordruck (§ 4 NeuFöG) voraus: liegt er vor oder langt er binnen 14 Tagen ein und
  ist die Befreiung im Antrag ausdrücklich in Anspruch genommen und die Nachreichung erklärt, fällt nichts an (`befreitNeuFoeg`).

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP10` beim VwGH 35 Treffer, die ersten 10 im Volltext gelesen.

* VwGH 21. März 2012, 2009/16/0259, überholt (alte Fassung): Die Gebühr nach der damaligen TP 10 I lit c fiel für jede Änderung
  oder Löschung einer Eintragung zu einer Person oder Funktion an, auch für die Änderung der Stammeinlage; die Namensänderung war
  nur nach der damaligen Anm 11 frei. Solche Personen- und Funktionseintragungen kennt die heutige lit c nicht.
* VwGH 22. Februar 2012, 2009/16/0138: Der Eingabengebühr unterliegen nur Eingaben mit Anträgen nach Anm 1.

## Nicht modelliert

* Welche Eingaben Anm 1 erfasst; Anm 6 (Kosten von Veröffentlichungen im Amtsblatt der EU).
* Anm 18 und 19 (Schiffsregisterauszüge und händisch geführtes Firmenbuch): nur der Betrag je Seite.
* Anm 22 (Zuschlag der Übermittlungsstellen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifpost 10 | `ggg32_tp10_eingabe_und_eintragung_gmbh`, `ggg32_tp10_verschmelzung_einmal`

namespace AustrianLawLean.GGG.TarifFirmenbuch

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- Die Rechtsform nach Z I lit a und b. -/
inductive Rechtsform where
  | einzelunternehmen
  | og
  | kg
  | ag
  | gmbh
  | genossenschaft
  | versicherungsverein
  | sparkasse
  | privatstiftung
  | ewiv
  | sonstige
  /-- Zweigniederlassung einer Gesellschaft nach Anhang I der Gesellschaftsrechts-Richtlinie oder aus einem Drittstaat. -/
  | zweigAnhangOderDrittstaat
  /-- Zweigniederlassung sonstiger Rechtsträger mit Sitz in der EU. -/
  | zweigSonstigeEU
  deriving DecidableEq, Repr

/-- Eingabengebühr nach lit a.
    @key 10002667/art1p32/z1/satz1, art1p32/z2, art1p32/z3, art1p32/z4, art1p32/z5, art1p32/z6, art1p32/z7, art1p32/z10, art1p32/z11/satz1, art1p32/z12, art1p32/z13
    @key 10002667/art1p32/lita/z4, art1p32/lita/z5, art1p32/lita/z6, art1p32/lita/z7, art1p32/lita/z8, art1p32/lita/z9, art1p32/lita/z10, art1p32/lita/z11, art1p32/lita/z12, art1p32/lita/z13 -/
def eingabeBetrag : Rechtsform → Betrag
  | .einzelunternehmen => ⟨1900, 2300, 2400⟩
  | .og => ⟨3600, 4400, 4700⟩
  | .kg => ⟨3600, 4400, 4700⟩
  | .ag => ⟨10000, 12300, 13000⟩
  | .gmbh => ⟨3600, 4400, 4700⟩
  | .genossenschaft => ⟨3600, 4400, 4700⟩
  | .versicherungsverein => ⟨5000, 6200, 6600⟩
  | .sparkasse => ⟨10000, 12300, 13000⟩
  | .privatstiftung => ⟨20000, 24600, 26000⟩
  | .ewiv => ⟨20000, 24600, 26000⟩
  | .sonstige => ⟨10000, 12300, 13000⟩
  | .zweigAnhangOderDrittstaat => ⟨10000, 12300, 13000⟩
  | .zweigSonstigeEU => ⟨3600, 4400, 4700⟩

/-- Eintragungsgebühr nach lit b.
    @key 10002667/art1p32/z14, art1p32/z15, art1p32/z16, art1p32/z17
    @key 10002667/art1p32/litb/z1, art1p32/litb/z2, art1p32/litb/z3, art1p32/litb/z4, art1p32/litb/z5, art1p32/litb/z6, art1p32/litb/z7, art1p32/litb/z8, art1p32/litb/z9, art1p32/litb/z10, art1p32/litb/z11, art1p32/litb/z12, art1p32/litb/z13 -/
def eintragungBetrag : Rechtsform → Betrag
  | .einzelunternehmen => ⟨6000, 7400, 7800⟩
  | .og => ⟨13000, 16000, 16900⟩
  | .kg => ⟨13000, 16000, 16900⟩
  | .ag => ⟨60000, 73800, 78000⟩
  | .gmbh => ⟨36500, 44900, 47500⟩
  | .genossenschaft => ⟨40000, 49200, 52000⟩
  | .versicherungsverein => ⟨40000, 49200, 52000⟩
  | .sparkasse => ⟨40000, 49200, 52000⟩
  | .privatstiftung => ⟨26500, 32600, 34500⟩
  | .ewiv => ⟨40000, 49200, 52000⟩
  | .sonstige => ⟨40000, 49200, 52000⟩
  | .zweigAnhangOderDrittstaat => ⟨60000, 73800, 78000⟩
  | .zweigSonstigeEU => ⟨36500, 44900, 47500⟩

/-- lit c: Eintragungen. -/
inductive Aenderung where
  | kapital
  | vermoegensuebertragung
  | betriebsuebernahme
  | umwandlungUmwG
  | umwandlungAktGSEG
  | spaltung
  | verschmelzung
  | realteilung
  | squeezeOut
  | satzungsaenderung
  | grenzueberschreitend
  | sitzverlegungSE
  deriving DecidableEq, Repr

/-- @key 10002667/art1p32/litc/z1, art1p32/litc/z2, art1p32/litc/z3, art1p32/litc/z4, art1p32/litc/z5, art1p32/litc/z6, art1p32/litc/z7, art1p32/litc/z8, art1p32/litc/z9, art1p32/litc/z10, art1p32/litc/z11, art1p32/litc/z12 -/
def aenderungBetrag : Aenderung → Betrag
  | .kapital => ⟨17100, 21000, 22200⟩
  | .vermoegensuebertragung => ⟨10100, 12400, 13100⟩
  | .betriebsuebernahme => ⟨10100, 12400, 13100⟩
  | .umwandlungUmwG => ⟨10100, 12400, 13100⟩
  | .umwandlungAktGSEG => ⟨36800, 45300, 47900⟩
  | .spaltung => ⟨36800, 45300, 47900⟩
  | .verschmelzung => ⟨36800, 45300, 47900⟩
  | .realteilung => ⟨10100, 12400, 13100⟩
  | .squeezeOut => ⟨36800, 45300, 47900⟩
  | .satzungsaenderung => ⟨5400, 6600, 7000⟩
  | .grenzueberschreitend => ⟨17100, 21000, 22200⟩
  | .sitzverlegungSE => ⟨17100, 21000, 22200⟩

/-- Ein Antrag beim Firmenbuch: Eingabe (Anm 2: eine Gebühr je Eingabe, auch mit mehreren Anträgen; Anm 3: die bestehende oder
    bei Neueintragung die beantragte Rechtsform). Anm 1a: 19 Euro (Fußnoten 23, 24) mehr ohne vollständigen elektronischen
    Rechtsverkehr. Anm 5: Eingaben des Revisionsverbands sind frei.
    @key 10002667/art1p32/t1/satz2, art1p32/t1/satz4 -/
def eingabengebuehr (r : Rechtsform) (vollstaendigImErv revisionsverband : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if revisionsverband then some 0
  else match (eingabeBetrag r).am tag, (⟨1900, 2300, 2400⟩ : Betrag).am tag with
    | some g, some z => some (if vollstaendigImErv then g else g + z)
    | _, _ => none

/-- lit b: Eintragung eines neuen Rechtsträgers. -/
def eintragung (r : Rechtsform) (tag : Datum) : Option Nat := (eintragungBetrag r).am tag

/-- Anm 9: Die Tatbestände der Z 2 bis 8 kosten auch bei mehrfacher Eintragung nur einmal. -/
def nurEinmal : Aenderung → Bool
  | .vermoegensuebertragung | .betriebsuebernahme | .umwandlungUmwG | .umwandlungAktGSEG | .spaltung | .verschmelzung
  | .realteilung => true
  | _ => false

/-- Die Eintragungen, für die je eine Gebühr anfällt. -/
def gebuehrenpflichtige (l : List Aenderung) : List Aenderung :=
  l.foldr (fun a acc => if nurEinmal a && acc.contains a then acc else a :: acc) []

/-- lit c mit Anm 7 (mehrere Tatbestände: jeder einzeln) und Anm 9 (Z 2 bis 8 auch bei mehrfacher Eintragung nur einmal): Summe
    der Gebühren. -/
def aenderungen (l : List Aenderung) (tag : Datum) : Option Nat :=
  (gebuehrenpflichtige l).foldr (fun a s => match (aenderungBetrag a).am tag, s with
    | some x, some y => some (x + y)
    | _, _ => none) (if Datum.lt tag beginn then none else some 0)

/-- Anm 8: Neugründung nach NeuFöG. `vordruck`: liegt vor oder langt binnen 14 Tagen ein; `inAnspruchGenommen`: die Befreiung
    im Antrag ausdrücklich begehrt (mit Erklärung der Nachreichung, wenn der Vordruck noch fehlt). -/
def befreitNeuFoeg (neugruendung vordruck inAnspruchGenommen : Bool) : Bool := neugruendung && vordruck && inAnspruchGenommen

/-- Anm 8: die Eingaben- und Eintragungsgebühr eines Antrags, die bei der befreiten Neugründung nicht zu erheben sind. -/
def gebuehrNeugruendung (neugruendung vordruck inAnspruchGenommen : Bool) (eingabe eintragung : Nat) : Nat :=
  if befreitNeuFoeg neugruendung vordruck inAnspruchGenommen then 0 else eingabe + eintragung

/-- Z II lit a (auch die Vormerkung einer Schiffshypothek, Anm 10) und lit b. -/
inductive Schiffseintragung where
  | hypothek
  | vormerkungHypothek
  | sonstige
  deriving DecidableEq, Repr

/-- Z II: Schiffshypothek 1,2 vH vom Wert (lit a), sonstige Eintragungen 68 Euro (lit b). Mehrere Schiffe für dieselbe Forderung:
    `TarifGrundbuch.simultanGebuehr` (Anm 10).
    @key 10002667/art1p32/lita/satz1, art1p32/litb/satz1 -/
def schiffsregister (e : Schiffseintragung) (wert : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else match e with
    | .hypothek | .vormerkungHypothek => some (anteil wert 12 1000)
    | .sonstige => (⟨6800, 8400, 8900⟩ : Betrag).am tag

/-- Z III: Auszüge auf Verlangen. -/
inductive Auszug where
  /-- lit a und b: Hauptbuchauszug, Unterlage der Rechnungslegung und Unternehmensberichterstattung. -/
  | hauptbuchOderRechnungslegung
  /-- lit c: Schiffsregister, je angefangene Seite. -/
  | schiffsregister (seiten : Nat)
  deriving DecidableEq, Repr

def auszug (a : Auszug) (tag : Datum) : Option Nat :=
  match a with
  | .hauptbuchOderRechnungslegung => (⟨1500, 1800, 1900⟩ : Betrag).am tag
  | .schiffsregister s => ((⟨353, 434, 459⟩ : Betrag).am tag).map (· * s)

/-- Z IV: Firmenbuchabfragen. -/
inductive Abfrage where
  | aktuellerAuszug
  | auszugMitHistorie
  /-- Z 6 bis 8, 12, 15 bis 17. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Z IV mit Anm 21 (Körperschaften öffentlichen Rechts zum Amtsgebrauch ohne Weitergabe an Dritte frei, wenn über die
    Bundesrechenzentrum GmbH abgefragt wird) und Anm 23.
    @key 10002667/art1p32/z6/satz1, art1p32/z6/satz2
    @key 10002667/art1p32/lita/z15, art1p32/lita/z16, art1p32/lita/z17 -/
def abfrage (a : Abfrage) (amtsgebrauchOhneWeitergabe ueberBrz : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if amtsgebrauchOhneWeitergabe && ueberBrz then some 0
  else (match a with
    | .aktuellerAuszug => (⟨376, 463, 489⟩ : Betrag)
    | .auszugMitHistorie => ⟨630, 780, 820⟩
    | .sonstige => ⟨117, 144, 152⟩).am tag

theorem ggg32_tp10_verschmelzung_einmal :
    aenderungen [.verschmelzung, .verschmelzung] ⟨2026, 12, 24⟩ = some 47900 ∧
      aenderungen [.satzungsaenderung, .satzungsaenderung] ⟨2026, 12, 24⟩ = some 14000 := by decide

theorem ggg32_tp10_eingabe_und_eintragung_gmbh :
    eingabengebuehr .gmbh true false ⟨2026, 12, 24⟩ = some 4700 ∧ eintragung .gmbh ⟨2026, 12, 24⟩ = some 47500 := by decide

example : (eingabeBetrag .einzelunternehmen).am ⟨2023, 8, 1⟩ = some 1900 := by decide
example : (eingabeBetrag .einzelunternehmen).am ⟨2025, 4, 1⟩ = some 2300 := by decide
example : (eingabeBetrag .einzelunternehmen).am ⟨2026, 12, 24⟩ = some 2400 := by decide
example : (eingabeBetrag .og).am ⟨2023, 8, 1⟩ = some 3600 := by decide
example : (eingabeBetrag .og).am ⟨2025, 4, 1⟩ = some 4400 := by decide
example : (eingabeBetrag .og).am ⟨2026, 12, 24⟩ = some 4700 := by decide
example : (eingabeBetrag .kg).am ⟨2023, 8, 1⟩ = some 3600 := by decide
example : (eingabeBetrag .kg).am ⟨2025, 4, 1⟩ = some 4400 := by decide
example : (eingabeBetrag .kg).am ⟨2026, 12, 24⟩ = some 4700 := by decide
example : (eingabeBetrag .ag).am ⟨2023, 8, 1⟩ = some 10000 := by decide
example : (eingabeBetrag .ag).am ⟨2025, 4, 1⟩ = some 12300 := by decide
example : (eingabeBetrag .ag).am ⟨2026, 12, 24⟩ = some 13000 := by decide
example : (eingabeBetrag .gmbh).am ⟨2023, 8, 1⟩ = some 3600 := by decide
example : (eingabeBetrag .gmbh).am ⟨2025, 4, 1⟩ = some 4400 := by decide
example : (eingabeBetrag .gmbh).am ⟨2026, 12, 24⟩ = some 4700 := by decide
example : (eingabeBetrag .genossenschaft).am ⟨2023, 8, 1⟩ = some 3600 := by decide
example : (eingabeBetrag .genossenschaft).am ⟨2025, 4, 1⟩ = some 4400 := by decide
example : (eingabeBetrag .genossenschaft).am ⟨2026, 12, 24⟩ = some 4700 := by decide
example : (eingabeBetrag .versicherungsverein).am ⟨2023, 8, 1⟩ = some 5000 := by decide
example : (eingabeBetrag .versicherungsverein).am ⟨2025, 4, 1⟩ = some 6200 := by decide
example : (eingabeBetrag .versicherungsverein).am ⟨2026, 12, 24⟩ = some 6600 := by decide
example : (eingabeBetrag .sparkasse).am ⟨2023, 8, 1⟩ = some 10000 := by decide
example : (eingabeBetrag .sparkasse).am ⟨2025, 4, 1⟩ = some 12300 := by decide
example : (eingabeBetrag .sparkasse).am ⟨2026, 12, 24⟩ = some 13000 := by decide
example : (eingabeBetrag .privatstiftung).am ⟨2023, 8, 1⟩ = some 20000 := by decide
example : (eingabeBetrag .privatstiftung).am ⟨2025, 4, 1⟩ = some 24600 := by decide
example : (eingabeBetrag .privatstiftung).am ⟨2026, 12, 24⟩ = some 26000 := by decide
example : (eingabeBetrag .ewiv).am ⟨2023, 8, 1⟩ = some 20000 := by decide
example : (eingabeBetrag .ewiv).am ⟨2025, 4, 1⟩ = some 24600 := by decide
example : (eingabeBetrag .ewiv).am ⟨2026, 12, 24⟩ = some 26000 := by decide
example : (eingabeBetrag .sonstige).am ⟨2023, 8, 1⟩ = some 10000 := by decide
example : (eingabeBetrag .sonstige).am ⟨2025, 4, 1⟩ = some 12300 := by decide
example : (eingabeBetrag .sonstige).am ⟨2026, 12, 24⟩ = some 13000 := by decide
example : (eingabeBetrag .zweigAnhangOderDrittstaat).am ⟨2023, 8, 1⟩ = some 10000 := by decide
example : (eingabeBetrag .zweigAnhangOderDrittstaat).am ⟨2025, 4, 1⟩ = some 12300 := by decide
example : (eingabeBetrag .zweigAnhangOderDrittstaat).am ⟨2026, 12, 24⟩ = some 13000 := by decide
example : (eingabeBetrag .zweigSonstigeEU).am ⟨2023, 8, 1⟩ = some 3600 := by decide
example : (eingabeBetrag .zweigSonstigeEU).am ⟨2025, 4, 1⟩ = some 4400 := by decide
example : (eingabeBetrag .zweigSonstigeEU).am ⟨2026, 12, 24⟩ = some 4700 := by decide
example : (eintragungBetrag .einzelunternehmen).am ⟨2023, 8, 1⟩ = some 6000 := by decide
example : (eintragungBetrag .einzelunternehmen).am ⟨2025, 4, 1⟩ = some 7400 := by decide
example : (eintragungBetrag .einzelunternehmen).am ⟨2026, 12, 24⟩ = some 7800 := by decide
example : (eintragungBetrag .og).am ⟨2023, 8, 1⟩ = some 13000 := by decide
example : (eintragungBetrag .og).am ⟨2025, 4, 1⟩ = some 16000 := by decide
example : (eintragungBetrag .og).am ⟨2026, 12, 24⟩ = some 16900 := by decide
example : (eintragungBetrag .kg).am ⟨2023, 8, 1⟩ = some 13000 := by decide
example : (eintragungBetrag .kg).am ⟨2025, 4, 1⟩ = some 16000 := by decide
example : (eintragungBetrag .kg).am ⟨2026, 12, 24⟩ = some 16900 := by decide
example : (eintragungBetrag .ag).am ⟨2023, 8, 1⟩ = some 60000 := by decide
example : (eintragungBetrag .ag).am ⟨2025, 4, 1⟩ = some 73800 := by decide
example : (eintragungBetrag .ag).am ⟨2026, 12, 24⟩ = some 78000 := by decide
example : (eintragungBetrag .gmbh).am ⟨2023, 8, 1⟩ = some 36500 := by decide
example : (eintragungBetrag .gmbh).am ⟨2025, 4, 1⟩ = some 44900 := by decide
example : (eintragungBetrag .gmbh).am ⟨2026, 12, 24⟩ = some 47500 := by decide
example : (eintragungBetrag .genossenschaft).am ⟨2023, 8, 1⟩ = some 40000 := by decide
example : (eintragungBetrag .genossenschaft).am ⟨2025, 4, 1⟩ = some 49200 := by decide
example : (eintragungBetrag .genossenschaft).am ⟨2026, 12, 24⟩ = some 52000 := by decide
example : (eintragungBetrag .versicherungsverein).am ⟨2023, 8, 1⟩ = some 40000 := by decide
example : (eintragungBetrag .versicherungsverein).am ⟨2025, 4, 1⟩ = some 49200 := by decide
example : (eintragungBetrag .versicherungsverein).am ⟨2026, 12, 24⟩ = some 52000 := by decide
example : (eintragungBetrag .sparkasse).am ⟨2023, 8, 1⟩ = some 40000 := by decide
example : (eintragungBetrag .sparkasse).am ⟨2025, 4, 1⟩ = some 49200 := by decide
example : (eintragungBetrag .sparkasse).am ⟨2026, 12, 24⟩ = some 52000 := by decide
example : (eintragungBetrag .privatstiftung).am ⟨2023, 8, 1⟩ = some 26500 := by decide
example : (eintragungBetrag .privatstiftung).am ⟨2025, 4, 1⟩ = some 32600 := by decide
example : (eintragungBetrag .privatstiftung).am ⟨2026, 12, 24⟩ = some 34500 := by decide
example : (eintragungBetrag .ewiv).am ⟨2023, 8, 1⟩ = some 40000 := by decide
example : (eintragungBetrag .ewiv).am ⟨2025, 4, 1⟩ = some 49200 := by decide
example : (eintragungBetrag .ewiv).am ⟨2026, 12, 24⟩ = some 52000 := by decide
example : (eintragungBetrag .sonstige).am ⟨2023, 8, 1⟩ = some 40000 := by decide
example : (eintragungBetrag .sonstige).am ⟨2025, 4, 1⟩ = some 49200 := by decide
example : (eintragungBetrag .sonstige).am ⟨2026, 12, 24⟩ = some 52000 := by decide
example : (eintragungBetrag .zweigAnhangOderDrittstaat).am ⟨2023, 8, 1⟩ = some 60000 := by decide
example : (eintragungBetrag .zweigAnhangOderDrittstaat).am ⟨2025, 4, 1⟩ = some 73800 := by decide
example : (eintragungBetrag .zweigAnhangOderDrittstaat).am ⟨2026, 12, 24⟩ = some 78000 := by decide
example : (eintragungBetrag .zweigSonstigeEU).am ⟨2023, 8, 1⟩ = some 36500 := by decide
example : (eintragungBetrag .zweigSonstigeEU).am ⟨2025, 4, 1⟩ = some 44900 := by decide
example : (eintragungBetrag .zweigSonstigeEU).am ⟨2026, 12, 24⟩ = some 47500 := by decide
example : (aenderungBetrag .kapital).am ⟨2023, 8, 1⟩ = some 17100 := by decide
example : (aenderungBetrag .kapital).am ⟨2025, 4, 1⟩ = some 21000 := by decide
example : (aenderungBetrag .kapital).am ⟨2026, 12, 24⟩ = some 22200 := by decide
example : (aenderungBetrag .vermoegensuebertragung).am ⟨2023, 8, 1⟩ = some 10100 := by decide
example : (aenderungBetrag .vermoegensuebertragung).am ⟨2025, 4, 1⟩ = some 12400 := by decide
example : (aenderungBetrag .vermoegensuebertragung).am ⟨2026, 12, 24⟩ = some 13100 := by decide
example : (aenderungBetrag .betriebsuebernahme).am ⟨2023, 8, 1⟩ = some 10100 := by decide
example : (aenderungBetrag .betriebsuebernahme).am ⟨2025, 4, 1⟩ = some 12400 := by decide
example : (aenderungBetrag .betriebsuebernahme).am ⟨2026, 12, 24⟩ = some 13100 := by decide
example : (aenderungBetrag .umwandlungUmwG).am ⟨2023, 8, 1⟩ = some 10100 := by decide
example : (aenderungBetrag .umwandlungUmwG).am ⟨2025, 4, 1⟩ = some 12400 := by decide
example : (aenderungBetrag .umwandlungUmwG).am ⟨2026, 12, 24⟩ = some 13100 := by decide
example : (aenderungBetrag .umwandlungAktGSEG).am ⟨2023, 8, 1⟩ = some 36800 := by decide
example : (aenderungBetrag .umwandlungAktGSEG).am ⟨2025, 4, 1⟩ = some 45300 := by decide
example : (aenderungBetrag .umwandlungAktGSEG).am ⟨2026, 12, 24⟩ = some 47900 := by decide
example : (aenderungBetrag .spaltung).am ⟨2023, 8, 1⟩ = some 36800 := by decide
example : (aenderungBetrag .spaltung).am ⟨2025, 4, 1⟩ = some 45300 := by decide
example : (aenderungBetrag .spaltung).am ⟨2026, 12, 24⟩ = some 47900 := by decide
example : (aenderungBetrag .verschmelzung).am ⟨2023, 8, 1⟩ = some 36800 := by decide
example : (aenderungBetrag .verschmelzung).am ⟨2025, 4, 1⟩ = some 45300 := by decide
example : (aenderungBetrag .verschmelzung).am ⟨2026, 12, 24⟩ = some 47900 := by decide
example : (aenderungBetrag .realteilung).am ⟨2023, 8, 1⟩ = some 10100 := by decide
example : (aenderungBetrag .realteilung).am ⟨2025, 4, 1⟩ = some 12400 := by decide
example : (aenderungBetrag .realteilung).am ⟨2026, 12, 24⟩ = some 13100 := by decide
example : (aenderungBetrag .squeezeOut).am ⟨2023, 8, 1⟩ = some 36800 := by decide
example : (aenderungBetrag .squeezeOut).am ⟨2025, 4, 1⟩ = some 45300 := by decide
example : (aenderungBetrag .squeezeOut).am ⟨2026, 12, 24⟩ = some 47900 := by decide
example : (aenderungBetrag .satzungsaenderung).am ⟨2023, 8, 1⟩ = some 5400 := by decide
example : (aenderungBetrag .satzungsaenderung).am ⟨2025, 4, 1⟩ = some 6600 := by decide
example : (aenderungBetrag .satzungsaenderung).am ⟨2026, 12, 24⟩ = some 7000 := by decide
example : (aenderungBetrag .grenzueberschreitend).am ⟨2023, 8, 1⟩ = some 17100 := by decide
example : (aenderungBetrag .grenzueberschreitend).am ⟨2025, 4, 1⟩ = some 21000 := by decide
example : (aenderungBetrag .grenzueberschreitend).am ⟨2026, 12, 24⟩ = some 22200 := by decide
example : (aenderungBetrag .sitzverlegungSE).am ⟨2023, 8, 1⟩ = some 17100 := by decide
example : (aenderungBetrag .sitzverlegungSE).am ⟨2025, 4, 1⟩ = some 21000 := by decide
example : (aenderungBetrag .sitzverlegungSE).am ⟨2026, 12, 24⟩ = some 22200 := by decide
example : eingabengebuehr .gmbh false false ⟨2026, 12, 24⟩ = some 7100 := by decide
example : eingabengebuehr .gmbh false false ⟨2024, 1, 1⟩ = some 5500 := by decide
example : eingabengebuehr .gmbh false false ⟨2025, 4, 1⟩ = some 6700 := by decide
example : eingabengebuehr .gmbh true true ⟨2026, 12, 24⟩ = some 0 := by decide
example : eingabengebuehr .gmbh true false ⟨2023, 7, 31⟩ = none := by decide
example : aenderungen [.kapital, .satzungsaenderung] ⟨2026, 12, 24⟩ = some 29200 := by decide
example : aenderungen [] ⟨2026, 12, 24⟩ = some 0 := by decide
example : aenderungen [] ⟨2023, 7, 31⟩ = none := by decide
example : aenderungen [.kapital] ⟨2023, 7, 31⟩ = none := by decide
example : befreitNeuFoeg true true true = true := by decide
example : befreitNeuFoeg false true true = false := by decide
example : befreitNeuFoeg true false true = false := by decide
example : befreitNeuFoeg true true false = false := by decide
example : gebuehrNeugruendung true true true 4700 47500 = 0 := by decide
example : gebuehrNeugruendung true true false 4700 47500 = 52200 := by decide
example : aenderungen [.kapital, .kapital] ⟨2026, 12, 24⟩ = some 44400 := by decide
example : aenderungen [.spaltung, .verschmelzung, .spaltung] ⟨2026, 12, 24⟩ = some 95800 := by decide
example : schiffsregister .vormerkungHypothek 1000000 ⟨2026, 12, 24⟩ = some 12000 := by decide
example : TarifGrundbuch.simultanGebuehr 12000 3 true false = 12000 := by decide
example : schiffsregister .hypothek 1000000 ⟨2026, 12, 24⟩ = some 12000 := by decide
example : schiffsregister .sonstige 0 ⟨2026, 12, 24⟩ = some 8900 := by decide
example : schiffsregister .sonstige 0 ⟨2024, 1, 1⟩ = some 6800 := by decide
example : schiffsregister .sonstige 0 ⟨2025, 4, 1⟩ = some 8400 := by decide
example : schiffsregister .hypothek 0 ⟨2023, 7, 31⟩ = none := by decide
example : auszug .hauptbuchOderRechnungslegung ⟨2023, 8, 1⟩ = some 1500 := by decide
example : auszug .hauptbuchOderRechnungslegung ⟨2025, 4, 1⟩ = some 1800 := by decide
example : auszug .hauptbuchOderRechnungslegung ⟨2026, 12, 24⟩ = some 1900 := by decide
example : auszug (.schiffsregister 1) ⟨2023, 8, 1⟩ = some 353 := by decide
example : auszug (.schiffsregister 1) ⟨2025, 4, 1⟩ = some 434 := by decide
example : auszug (.schiffsregister 1) ⟨2026, 12, 24⟩ = some 459 := by decide
example : auszug (.schiffsregister 3) ⟨2026, 12, 24⟩ = some 1377 := by decide
example : abfrage .aktuellerAuszug false false ⟨2023, 8, 1⟩ = some 376 := by decide
example : abfrage .aktuellerAuszug false false ⟨2025, 4, 1⟩ = some 463 := by decide
example : abfrage .aktuellerAuszug false false ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .auszugMitHistorie false false ⟨2023, 8, 1⟩ = some 630 := by decide
example : abfrage .auszugMitHistorie false false ⟨2025, 4, 1⟩ = some 780 := by decide
example : abfrage .auszugMitHistorie false false ⟨2026, 12, 24⟩ = some 820 := by decide
example : abfrage .sonstige false false ⟨2023, 8, 1⟩ = some 117 := by decide
example : abfrage .sonstige false false ⟨2025, 4, 1⟩ = some 144 := by decide
example : abfrage .sonstige false false ⟨2026, 12, 24⟩ = some 152 := by decide
example : abfrage .aktuellerAuszug true true ⟨2026, 12, 24⟩ = some 0 := by decide
example : abfrage .aktuellerAuszug true false ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .aktuellerAuszug false true ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .aktuellerAuszug false false ⟨2023, 7, 31⟩ = none := by decide

/-! ### Grenzfälle -/

example : aenderungen [] ⟨2023, 8, 1⟩ = some 0 := by decide
example : schiffsregister .sonstige 0 ⟨2023, 8, 1⟩ = some 6800 := by decide
example : schiffsregister .hypothek 100000000 ⟨2026, 12, 24⟩ = some 1200000 := by decide
example (r : Rechtsform) : eingabengebuehr r false true ⟨2023, 8, 1⟩ = some 0 := by cases r <;> decide

end AustrianLawLean.GGG.TarifFirmenbuch
