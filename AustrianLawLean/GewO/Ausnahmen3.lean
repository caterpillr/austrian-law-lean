import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewerbeordnung: Erfinder, Garagen und Postdienste (§§ 3, 4 und 34 GewO 1994)

Wer seine eigene Erfindung ausübt, braucht viele Vorschriften der Gewerbeordnung nicht. Ein Parkplatzbetreiber fällt nur unter die Gewerbeordnung, wenn er mehr tut als
Räume zu vermieten. Postdienstleistungen dürfen Gewerbetreibende ohne eigene Erlaubnis erbringen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 3 (`NOR40140937`) seit 14. September 2012, § 4 (`NOR40032547`) seit 1. August 2002,
§ 34 (`NOR40032575`) seit 1. August 2002. Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 3 GewO** (`NOR40140937`):
  * § 3 Abs 1 Satz 1: „Auf die im § 31 des Patentgesetzes 1970, BGBl. Nr. 259, genannten Personen sind hinsichtlich der Ausübung der Erfindung folgende Vorschriften dieses Bundesgesetzes nicht anzuwenden:“
  * § 3 Abs 1 Z 1: „die Vorschriften über die Gewerbeanmeldung sowie die Vorschriften über die für die Gewerbeausübung erforderliche Befähigung;“
  * § 3 Abs 1 Z 2: „die Vorschriften des § 8 Abs. 1 bis 4, des § 9 Abs. 3 bis 5, der §§ 10 bis 14, des § 29, des § 30, des § 41 Abs. 1 Z 2 und 3, des § 43, des § 46, des § 48, des § 52 Abs. 1 hinsichtlich der Verpflichtung zur Anzeige, der §§ 85 bis 90, des § 91 Abs. 2 und des § 93.“
  * § 3 Abs 2: „Andere als im Abs. 1 angeführte Vorschriften dieses Bundesgesetzes sind auf die im § 31 des Patentgesetzes 1970 genannten Personen sinngemäß anzuwenden.“
  * § 3 Abs 3 Satz 1: „Wenn die in § 85 Z 2, § 87 Abs. 1 oder in § 91 Abs. 2 angeführten Voraussetzungen auf die im § 31 des Patentgesetzes 1970 genannten Personen zutreffen, so ist die Ausübung der Erfindung zu untersagen, und zwar auch dann, wenn diese Voraussetzungen schon vor der Anzeige der Ausübung der Erfindung eingetreten sind.“
  * § 3 Abs 3 Satz 2: „§ 87 Abs. 2 bis 6 sind sinngemäß anzuwenden.“
  * § 3 Abs 4: „Wenn die Voraussetzungen gemäß § 26 oder § 27 sinngemäß zutreffen, so hat die Behörde die Nachsicht von der Untersagung der Ausübung zu erteilen.“
* **§ 4 GewO** (`NOR40032547`):
  * § 4 Abs 1 Satz 1: „Auf das Halten von Räumen und Flächen zum Abstellen von Kraftfahrzeugen ist dieses Bundesgesetz nur dann anzuwenden, wenn“
  * § 4 Abs 1 Z 1: „es sich nicht um eine bloße Raumvermietung handelt, sondern auch Dienstleistungen übernommen werden; oder“
  * § 4 Abs 1 Z 2: „Mehr als 50 Kraftfahrzeuge von hausfremden Personen abgestellt werden; Mieter oder Untermieter einer Wohnung oder eines Geschäftsraumes in dem Gebäude, in dem sich der Einstellraum befindet oder zu dem die Abstellfläche gehört, oder in einem dazugehörigen Gebäude gelten nicht als hausfremde Absteller; die Betriebsanlage eines Garagierungsbetriebes, welche nach In-Kraft-Treten der Gewerberechtsnovelle 1997, BGBl. I Nr. 63/1997, nicht den Bestimmungen der §§ 74 ff unterlag, weil nur Kraftfahrzeuge von höchstens 50 hausfremden Personen eingestellt wurden, gilt im Umfang einer zum 1. Juli 1997 vorhandenen Betriebsanlagengenehmigung oder im Umfang einer nach diesem Zeitpunkt auf Grund landesrechtlicher Vorschriften erteilten Bau- und Betriebsbewilligung als gemäß § 74 Abs. 2 genehmigte Betriebsanlage; oder“
  * § 4 Abs 1 Z 3: „mit den Abstellern eine über die Haftung des Bestandgebers nach dem allgemeinen bürgerlichen Gesetzbuch hinausgehende Haftung vereinbart wird.“
  * § 4 Abs 2: „Abs. 1 Z 2 gilt nicht für die Vermietung an Personen, die die vermieteten Räume oder Flächen selbst zum Halten von Räumen oder Flächen zum Abstellen von Kraftfahrzeugen benützen.“
  * § 4 Abs 3 Satz 1: „Als Dienstleistungen im Sinne des Abs. 1 Z 1 sind nicht anzusehen:“
  * § 4 Abs 3 Z 1: „das Öffnen und Schließen der Haustore, des Einstellraumes oder einer Abschrankung bei der Zu- und Ausfahrt;“
  * § 4 Abs 3 Z 2: „das Beistellen von Wasser, Licht und zentraler Beheizung;“
  * § 4 Abs 3 Z 3: „die bauliche Instandhaltung der Einstellräume oder Abstellflächen sowie der Abflußkanäle.“
  * § 4 Abs 4: „Die Bestimmungen dieses Bundesgesetzes sind nicht anzuwenden, wenn Arbeitgeber Einstellräume oder Abstellflächen lediglich an ihre Arbeitnehmer vermieten oder lediglich deren Kraftfahrzeuge abstellen.“
* **§ 34 GewO** (`NOR40032575`):
  * § 34: „Keiner besonderen gesetzlichen Ermächtigung bedarf es für die Erbringung von Dienstleistungen auf dem Gebiet des Postwesens mit Ausnahme des Geld- und Zahlungsverkehrs (§ 1 Abs. 1 BWG), wenn diese von Gewerbetreibenden erbracht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026): `ris.py judikatur "GewO 1994 §4" --gericht Vwgh` (3 Treffer); zu §§ 3 und 34 nicht abgefragt.

* **VwGH Ra 2017/04/0056** (`ECLI:AT:VWGH:2019:RA2017040056.L00`): § 4 Abs 4 nimmt Arbeitgeber, die lediglich die Kraftfahrzeuge ihrer Arbeitnehmer abstellen, vom Anwendungsbereich
  aus: »Damit wird eine Ausnahme vom Anwendungsbereich der GewO 1994 normiert.«
* **VwGH 2006/04/0131** (`ECLI:AT:VWGH:2007:2006040131.X01`): Ein Parkplatz mit 95 Stellplätzen ist nicht schlechthin bereits eine genehmigungspflichtige Betriebsanlage; das ist er »nur dann, wenn mehr als
  50 Kraftfahrzeuge von hausfremden Personen abgestellt werden«. Entspricht § 4 Abs 1 Z 2 (hausfremde Fahrzeuge, nicht Stellplätze).

## Befunde

* **Mehr als 50 heißt ab 51 (`garage_grenze`).** Fahrzeuge von Mietern und Untermietern im Haus zählen nicht.
* **Tore öffnen, Wasser, Licht, Heizung und bauliche Instandhaltung sind keine Dienstleistungen (`hausservice_keine_dienstleistung`).**
* **Der Arbeitgeberausnahme geht alles andere nach (`arbeitgeber_vor`).**

## Annahmen

* **Lesart zu § 4 Abs 2:** Fahrzeuge, die ein Mieter nur abstellt, um selbst eine Garage zu betreiben, werden bei der Zahl 50 nicht mitgezählt (`hausfremdZahl`).
  Die andere Lesart (Z 2 gilt dann für die ganze Vermietung nicht) ist nicht gerechnet.

## Nicht modelliert

* Die Fortgeltung einer Betriebsanlagengenehmigung aus der Zeit vor der Gewerberechtsnovelle 1997 (§ 4 Abs 1 Z 2, zweiter Halbsatz): Übergangsrecht ohne eigene Prüffrage hier.
* Die Frage, welche Bestimmungen des § 87 Abs 2 bis 6 im Untersagungsverfahren sinngemäß gelten (§ 3 Abs 3 Satz 2): Paket zu den §§ 85 bis 91.
* @nicht-modelliert 10007517/p3/abs3/satz2: Verweis auf § 87 Abs 2 bis 6, die erst mit den §§ 85 bis 91 modelliert werden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 34 GewO, VwGH Ra 2017/04/0056, 2006/04/0131 | `garage_grenze`, `arbeitgeber_vor`, `erfinder_ausnahmen`

namespace AustrianLawLean.GewO.Ausnahmen3

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Antwort einer Regel, die erst seit `beginn` gelesen ist: vorher keine Antwort. -/
def seit {α : Type} (beginn tag : Datum) (x : α) : Option α := if Datum.le beginn tag then some x else none

/-- Beginn der gelesenen Fassung des § 3. -/
def fassung3 : Datum := ⟨2012, 9, 14⟩
/-- Beginn der gelesenen Fassung des § 4. -/
def fassung4 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 34. -/
def fassung34 : Datum := ⟨2002, 8, 1⟩

/-! ## § 3: die Ausübung einer Erfindung -/

/-- Ein Gegenstand, nach dem § 3 Abs 1 fragt. -/
inductive Gegenstand where
  /-- Die Vorschriften über die Gewerbeanmeldung. -/
  | anmeldung
  /-- Die Vorschriften über die erforderliche Befähigung. -/
  | befaehigung
  /-- Ein Paragraph, gegebenenfalls mit Absatz und Ziffer. -/
  | paragraph (nr : Nat) (absatz : Option Nat) (ziffer : Option Nat)
  /-- § 52 Abs 1 hinsichtlich der Verpflichtung zur Anzeige. -/
  | anzeigepflicht52
  deriving DecidableEq, Repr

/-- Wie die Vorschrift auf den Erfinder wirkt. -/
inductive Wirkung3 where
  /-- § 3 Abs 1: nicht anzuwenden. -/
  | nichtAnzuwenden
  /-- § 3 Abs 2: sinngemäß anzuwenden. -/
  | sinngemaess
  /-- Der angefragte Paragraph oder Absatz ist nur zum Teil ausgenommen. -/
  | teilweise
  /-- Die Nummer allein entscheidet nicht: Die Vorschriften über Anmeldung oder Befähigung stehen auch in diesem Paragraphen; zu fragen ist mit `.anmeldung` oder `.befaehigung`. -/
  | nachInhalt
  /-- § 3 gilt nur für die im § 31 des Patentgesetzes genannten Personen hinsichtlich der Ausübung der Erfindung. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 2: die Paragraphen, die ohne Einschränkung auf Absätze ausgenommen sind. -/
def ganzAusgenommen (nr : Nat) : Bool :=
  decide (10 ≤ nr ∧ nr ≤ 14) || decide (85 ≤ nr ∧ nr ≤ 90) || [29, 30, 43, 46, 48, 93].contains nr

/-- § 3 Abs 1 Z 1: die Paragraphen, die nur die Gewerbeanmeldung (§ 339) oder den Befähigungsnachweis (§ 16) regeln. -/
def z1Ausgenommen (nr : Nat) : Bool := nr = 339 || nr = 16

/-- § 3 Abs 1 Z 1: Paragraphen, in denen (auch) Vorschriften über Anmeldung oder Befähigung stehen: §§ 5, 17 bis 25, 31 und 340. **Lesart:** Die Liste ist eine Auswahl der naheliegenden Stellen, nicht abschließend. -/
def z1Nach (nr : Nat) : Bool := nr = 5 || decide (17 ≤ nr ∧ nr ≤ 25) || nr = 31 || nr = 340

/-- § 3 Abs 1 Z 2 zu den Paragraphen, die nur teilweise ausgenommen sind (§§ 8, 9, 41, 91). -/
def teilAusgenommen (nr : Nat) (absatz ziffer : Option Nat) : Wirkung3 :=
  match nr, absatz with
  | 8, some a => if 1 ≤ a ∧ a ≤ 4 then .nichtAnzuwenden else .sinngemaess
  | 9, some a => if 3 ≤ a ∧ a ≤ 5 then .nichtAnzuwenden else .sinngemaess
  | 41, some 1 => match ziffer with
    | some z => if z = 2 ∨ z = 3 then .nichtAnzuwenden else .sinngemaess
    | none => .teilweise
  | 41, some _ => .sinngemaess
  | 91, some a => if a = 2 then .nichtAnzuwenden else .sinngemaess
  | 52, some a => if a = 1 then .teilweise else .sinngemaess
  | 52, none => .teilweise
  | 8, none | 9, none | 41, none | 91, none => .teilweise
  | _, _ => .sinngemaess

/-- **§ 3 Abs 1 und 2:** Ist die Vorschrift auf eine im § 31 des Patentgesetzes genannte Person bei der Ausübung ihrer Erfindung anzuwenden? Ausgenommen sind die aufgezählten
    Vorschriften, alle anderen gelten sinngemäß.
    * @key 10007517/p3/abs1/satz1
    * @key 10007517/p3/abs1/z1
    * @key 10007517/p3/abs1/z2
    * @key 10007517/p3/abs2 -/
def wirkung3 (tag : Datum) (erfinderUebtAus : Bool) (g : Gegenstand) : Option Wirkung3 :=
  seit fassung3 tag (
    if !erfinderUebtAus then .nichtErfasst
    else match g with
      | .anmeldung | .befaehigung | .anzeigepflicht52 => .nichtAnzuwenden
      | .paragraph nr a z =>
        if ganzAusgenommen nr || z1Ausgenommen nr then .nichtAnzuwenden else if z1Nach nr then .nachInhalt else teilAusgenommen nr a z)

/-- Das Ergebnis der Untersagung. -/
inductive Untersagung3 where
  /-- Die Ausübung der Erfindung ist zu untersagen. -/
  | zuUntersagen
  /-- Keine der drei Voraussetzungen trifft zu: dieser Satz verpflichtet nicht. -/
  | keinGrundNachAbs3
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 3 Abs 3 Satz 1:** Treffen die Voraussetzungen des § 85 Z 2, des § 87 Abs 1 oder des § 91 Abs 2 zu, ist die Ausübung zu untersagen, »auch dann, wenn diese Voraussetzungen schon vor der
    Anzeige« eingetreten sind. Der Zeitpunkt des Eintritts ändert darum nichts (`untersagung_auch_frueher`).
    * @key 10007517/p3/abs3/satz1 -/
def untersagung3 (tag : Datum) (v85Z2 v87Abs1 v91Abs2 : Wertung) (_vorDerAnzeige : Bool) : Option Untersagung3 :=
  seit fassung3 tag (
    match Wertung.oder (Wertung.oder v85Z2 v87Abs1) v91Abs2 with
    | .ja => .zuUntersagen
    | .nein => .keinGrundNachAbs3
    | .offen => .offen)

/-- Die Pflicht zur Nachsicht von der Untersagung. -/
inductive Nachsichtspflicht3 where
  /-- Die Behörde hat die Nachsicht zu erteilen. -/
  | pflicht
  /-- Dieser Satz verpflichtet nicht. -/
  | keinePflicht
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 3 Abs 4:** Treffen die Voraussetzungen des § 26 oder des § 27 sinngemäß zu, hat die Behörde die Nachsicht von der Untersagung zu erteilen.
    * @key 10007517/p3/abs4 -/
def nachsichtVonUntersagung (tag : Datum) (wie26 wie27 : Wertung) : Option Nachsichtspflicht3 :=
  seit fassung3 tag (
    match Wertung.oder wie26 wie27 with
    | .ja => .pflicht
    | .nein => .keinePflicht
    | .offen => .offen)

/-! ## § 4: Garagen -/

/-- Eine übernommene Leistung eines Garagenbetriebs. -/
inductive Leistung4 where
  /-- § 4 Abs 3 Z 1: Öffnen und Schließen der Haustore, des Einstellraums oder einer Abschrankung bei Zu- und Ausfahrt. -/
  | torOeffnen
  /-- § 4 Abs 3 Z 2: Wasser, Licht und zentrale Beheizung. -/
  | wasserLichtHeizung
  /-- § 4 Abs 3 Z 3: bauliche Instandhaltung der Einstellräume, Abstellflächen und Abflußkanäle. -/
  | instandhaltung
  /-- Jede andere Leistung (etwa Waschen der Fahrzeuge oder Bewachen). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 4 Abs 3:** Diese Leistungen sind keine Dienstleistungen im Sinn des Abs 1 Z 1.
    * @key 10007517/p4/abs3/satz1
    * @key 10007517/p4/abs3/z1
    * @key 10007517/p4/abs3/z2
    * @key 10007517/p4/abs3/z3 -/
def istDienstleistung : Leistung4 → Bool
  | .torOeffnen | .wasserLichtHeizung | .instandhaltung => false
  | .andere => true

/-- Ein Abstellender mit seinen Fahrzeugen. -/
structure Absteller where
  /-- Mieter oder Untermieter einer Wohnung oder eines Geschäftsraums im Gebäude der Garage oder in einem dazugehörigen Gebäude. -/
  mieterImHaus : Bool
  /-- § 4 Abs 2: Benützt die vermieteten Räume selbst zum Halten von Räumen oder Flächen zum Abstellen von Kraftfahrzeugen. -/
  betreibtSelbstGarage : Bool
  /-- Zahl seiner abgestellten Kraftfahrzeuge. -/
  fahrzeuge : Nat
  deriving DecidableEq, Repr

/-- Die für Z 2 zählenden Fahrzeuge: die von hausfremden Personen, ohne die Vermietung an einen Garagenbetreiber (Abs 2). -/
def hausfremdZahl (l : List Absteller) : Nat :=
  (l.filter fun a => !a.mieterImHaus && !a.betreibtSelbstGarage).foldl (fun s a => s + a.fahrzeuge) 0

/-- Ob das Halten von Abstellraum unter die GewO fällt. -/
inductive Garage4 where
  /-- Nicht anzuwenden. -/
  | nichtAnwendbar
  /-- § 4 steht der Anwendung nicht entgegen (die übrigen Voraussetzungen des § 1 sind gesondert zu prüfen). -/
  | nichtAusgeschlossen
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1, 2 und 4:** Die GewO ist nur dann anzuwenden, wenn Dienstleistungen übernommen werden (Z 1), mehr als 50 Kraftfahrzeuge hausfremder Personen abgestellt werden (Z 2, ohne die
    Vermietung an Garagenbetreiber) oder eine weiter gehende Haftung vereinbart wird (Z 3). Nach Abs 4 gilt sie nicht für Arbeitgeber, die lediglich an ihre Arbeitnehmer vermieten oder
    deren Fahrzeuge abstellen.
    * @key 10007517/p4/abs1/satz1
    * @key 10007517/p4/abs1/z1
    * @key 10007517/p4/abs1/z2
    * @key 10007517/p4/abs1/z3
    * @key 10007517/p4/abs2
    * @key 10007517/p4/abs4 -/
def garage4 (tag : Datum) (nurArbeitnehmer : Bool) (leistungen : List Leistung4) (absteller : List Absteller) (haftungUeberAbgb : Bool) : Option Garage4 :=
  seit fassung4 tag (
    if nurArbeitnehmer then .nichtAnwendbar
    else if leistungen.any istDienstleistung || decide (50 < hausfremdZahl absteller) || haftungUeberAbgb then .nichtAusgeschlossen
    else .nichtAnwendbar)

/-! ## § 34: Postdienstleistungen -/

/-- Ob eine besondere Ermächtigung nötig ist. -/
inductive Post34 where
  /-- Keine besondere gesetzliche Ermächtigung nötig. -/
  | keineBesondereErmaechtigung
  /-- § 34 regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 34:** Gewerbetreibende brauchen für Dienstleistungen auf dem Gebiet des Postwesens keine besondere gesetzliche Ermächtigung; ausgenommen ist der Geld- und Zahlungsverkehr.
    * @key 10007517/p34/t1 -/
def postDienstleistung (tag : Datum) (geldUndZahlungsverkehr vonGewerbetreibenden : Bool) : Option Post34 :=
  seit fassung34 tag (
    if vonGewerbetreibenden && !geldUndZahlungsverkehr then .keineBesondereErmaechtigung else .nichtGeregelt)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **§ 3:** Anmeldung, Befähigung, §§ 10 bis 14 und 85 bis 90 sind ausgenommen, § 15 und § 94 gelten sinngemäß; wer keine Erfindung ausübt, ist nicht erfasst. -/
theorem erfinder_ausnahmen :
    wirkung3 heute true .anmeldung = some .nichtAnzuwenden ∧ wirkung3 heute true .befaehigung = some .nichtAnzuwenden ∧
    wirkung3 heute true (.paragraph 10 none none) = some .nichtAnzuwenden ∧ wirkung3 heute true (.paragraph 14 (some 1) none) = some .nichtAnzuwenden ∧
    wirkung3 heute true (.paragraph 15 none none) = some .sinngemaess ∧ wirkung3 heute true (.paragraph 9 (some 2) none) = some .sinngemaess ∧
    wirkung3 heute true (.paragraph 9 (some 5) none) = some .nichtAnzuwenden ∧ wirkung3 heute true (.paragraph 9 none none) = some .teilweise ∧
    wirkung3 heute true (.paragraph 41 (some 1) (some 2)) = some .nichtAnzuwenden ∧ wirkung3 heute true (.paragraph 41 (some 1) (some 1)) = some .sinngemaess ∧
    wirkung3 heute true (.paragraph 91 (some 2) none) = some .nichtAnzuwenden ∧ wirkung3 heute true (.paragraph 91 (some 1) none) = some .sinngemaess ∧
    wirkung3 heute true .anzeigepflicht52 = some .nichtAnzuwenden ∧ wirkung3 heute true (.paragraph 8 (some 5) none) = some .sinngemaess ∧
    wirkung3 heute false .anmeldung = some .nichtErfasst := by decide

/-- **§ 3 Abs 1:** Keine Nummer einer ausgenommenen Vorschrift wird als sinngemäß anzuwenden beantwortet: die ganz ausgenommenen §§ 10 bis 14, 29, 30, 43, 46, 48, 85 bis 90 und 93, die §§ 16 und 339 (Befähigung und
    Anmeldung) als nicht anzuwenden, die §§ 5, 17 bis 25, 31 und 340 als nach dem Inhalt zu fragen. Die Nachbarnummern 15, 26, 28, 84, 92, 94, 338 und 341 gelten sinngemäß. -/
theorem nummern_nie_sinngemaess :
    ([10, 11, 12, 13, 14, 29, 30, 43, 46, 48, 85, 86, 87, 88, 89, 90, 93, 16, 339].all fun n => wirkung3 heute true (.paragraph n none none) = some .nichtAnzuwenden) = true ∧
    ([5, 17, 18, 19, 20, 21, 22, 23, 24, 25, 31, 340].all fun n => wirkung3 heute true (.paragraph n (some 1) none) = some .nachInhalt) = true ∧
    ([15, 26, 28, 84, 92, 94, 338, 341].all fun n => wirkung3 heute true (.paragraph n none none) = some .sinngemaess) = true ∧
    wirkung3 heute true (.paragraph 52 (some 1) none) = some .teilweise ∧ wirkung3 heute true (.paragraph 52 none none) = some .teilweise ∧
    wirkung3 heute true (.paragraph 52 (some 2) none) = some .sinngemaess := by decide

/-- Vor dem 14. September 2012 keine Antwort (§ 3), vor dem 1. August 2002 keine (§§ 4 und 34). -/
theorem vor_beginn_keine_antwort :
    wirkung3 ⟨2012, 9, 13⟩ true .anmeldung = none ∧ wirkung3 ⟨2012, 9, 14⟩ true .anmeldung = some .nichtAnzuwenden ∧
    garage4 ⟨2002, 7, 31⟩ false [] [] true = none ∧ garage4 ⟨2002, 8, 1⟩ false [] [] true = some .nichtAusgeschlossen ∧
    postDienstleistung ⟨2002, 7, 31⟩ false true = none := by decide

/-- **§ 3 Abs 3:** Ob die Voraussetzung vor der Anzeige eingetreten ist, ändert das Ergebnis nicht. -/
theorem untersagung_auch_frueher (tag : Datum) (a b c : Wertung) :
    untersagung3 tag a b c true = untersagung3 tag a b c false := rfl

/-- Eine der drei Voraussetzungen genügt; keine verpflichtet nicht; eine offene bleibt offen, solange keine andere feststeht. -/
theorem untersagung_beispiele :
    untersagung3 heute .ja .nein .nein true = some .zuUntersagen ∧ untersagung3 heute .nein .ja .offen false = some .zuUntersagen ∧
    untersagung3 heute .nein .nein .ja false = some .zuUntersagen ∧ untersagung3 heute .nein .nein .nein false = some .keinGrundNachAbs3 ∧
    untersagung3 heute .offen .nein .nein false = some .offen ∧
    nachsichtVonUntersagung heute .ja .nein = some .pflicht ∧ nachsichtVonUntersagung heute .nein .ja = some .pflicht ∧
    nachsichtVonUntersagung heute .nein .nein = some .keinePflicht ∧ nachsichtVonUntersagung heute .offen .nein = some .offen := by decide

/-- **§ 4 Abs 1 Z 2:** Genau 50 hausfremde Fahrzeuge genügen nicht, 51 genügen; Mieter im Haus und Garagenbetreiber zählen nicht. -/
theorem garage_grenze :
    garage4 heute false [] [⟨false, false, 50⟩] false = some .nichtAnwendbar ∧
    garage4 heute false [] [⟨false, false, 51⟩] false = some .nichtAusgeschlossen ∧
    garage4 heute false [] [⟨false, false, 50⟩, ⟨true, false, 30⟩] false = some .nichtAnwendbar ∧
    garage4 heute false [] [⟨false, false, 50⟩, ⟨false, true, 30⟩] false = some .nichtAnwendbar ∧
    hausfremdZahl [⟨false, false, 20⟩, ⟨false, false, 31⟩] = 51 := by decide

/-- **§ 4 Abs 3:** Tore, Wasser, Licht, Heizung und bauliche Instandhaltung allein sind keine Dienstleistungen; eine andere Leistung genügt. -/
theorem hausservice_keine_dienstleistung :
    garage4 heute false [.torOeffnen, .wasserLichtHeizung, .instandhaltung] [] false = some .nichtAnwendbar ∧
    garage4 heute false [.torOeffnen, .andere] [] false = some .nichtAusgeschlossen ∧
    garage4 heute false [] [] true = some .nichtAusgeschlossen ∧ garage4 heute false [] [] false = some .nichtAnwendbar := by decide

/-- **§ 4 Abs 4:** Die Arbeitgeberausnahme gilt auch dann, wenn Dienstleistungen, viele Fahrzeuge und eine weiter gehende Haftung zusammenkommen. -/
theorem arbeitgeber_vor (leistungen : List Leistung4) (l : List Absteller) (h : Bool) :
    garage4 heute true leistungen l h = some .nichtAnwendbar := by
  have h4 : Datum.le fassung4 heute = true := by decide
  simp [garage4, seit, h4]

/-- **§ 34:** Gewerbetreibende außerhalb des Geld- und Zahlungsverkehrs brauchen keine Ermächtigung; sonst regelt § 34 nichts. -/
theorem postdienst_gewerbetreibende :
    postDienstleistung heute false true = some .keineBesondereErmaechtigung ∧
    postDienstleistung heute true true = some .nichtGeregelt ∧ postDienstleistung heute false false = some .nichtGeregelt := by decide

/-- Jede Funktion antwortet erst ab dem Beginn der gelesenen Fassung: beide Grenztage. -/
theorem stichtage_ausnahmen3 :
    (((wirkung3 ⟨2012, 9, 13⟩ true .anmeldung).isNone && (wirkung3 ⟨2012, 9, 14⟩ true .anmeldung).isSome) &&
    ((untersagung3 ⟨2012, 9, 13⟩ .ja .ja .ja true).isNone && (untersagung3 ⟨2012, 9, 14⟩ .ja .ja .ja true).isSome) &&
    ((nachsichtVonUntersagung ⟨2012, 9, 13⟩ .ja .ja).isNone && (nachsichtVonUntersagung ⟨2012, 9, 14⟩ .ja .ja).isSome) &&
    ((garage4 ⟨2002, 7, 31⟩ true [] [] false).isNone && (garage4 ⟨2002, 8, 1⟩ true [] [] false).isSome) &&
    ((postDienstleistung ⟨2002, 7, 31⟩ false true).isNone && (postDienstleistung ⟨2002, 8, 1⟩ false true).isSome)) = true := by decide

/-- **§ 3 Abs 1 Z 2:** Genau diese Paragraphen sind ganz ausgenommen. -/
theorem ausgenommene_paragraphen_genau :
    (List.range 120).filter ganzAusgenommen = [10, 11, 12, 13, 14, 29, 30, 43, 46, 48, 85, 86, 87, 88, 89, 90, 93] := by decide

/-- **§ 3 Abs 1 Z 2:** Bei den §§ 8, 9, 41 und 91 nur die genannten Absätze und Ziffern; ohne Angabe des Absatzes nur teilweise. -/
theorem ausgenommene_absaetze_genau :
    (List.range 8).filter (fun a => teilAusgenommen 8 (some a) none == .nichtAnzuwenden) = [1, 2, 3, 4] ∧
    (List.range 8).filter (fun a => teilAusgenommen 9 (some a) none == .nichtAnzuwenden) = [3, 4, 5] ∧
    (List.range 8).filter (fun a => teilAusgenommen 91 (some a) none == .nichtAnzuwenden) = [2] ∧
    (List.range 8).filter (fun z => teilAusgenommen 41 (some 1) (some z) == .nichtAnzuwenden) = [2, 3] ∧
    teilAusgenommen 41 (some 1) none = .teilweise ∧ teilAusgenommen 41 (some 2) none = .sinngemaess ∧
    teilAusgenommen 8 none none = .teilweise ∧ teilAusgenommen 8 (some 5) none = .sinngemaess := by decide

end AustrianLawLean.GewO.Ausnahmen3
