import AustrianLawLean.GSVG.Leistungsrecht
import AustrianLawLean.ASVG.Ruhen89

/-!
# BSVG: Ruhen der Leistungen, Erwerbseinkommen, Zusammentreffen und Wirksamkeit von Änderungen (§§ 54 bis 60)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 54 (`NOR40281489`), § 55
(`NOR40125266`), § 56 (`NOR40130042`), § 57 (`NOR40275088`), § 57a (`NOR40275089`), § 58 (`NOR40006079`), § 59 (`NOR40006080`),
§ 60 (`NOR40178514`).

Zitate:
* **§ 54 Abs 1 Z 3 BSVG:** „in der Unfallversicherung hinsichtlich der Geldleistungen mit Ausnahme der Betriebsrenten (§§ 149d
  bis 149f und 149l) und der Hinterbliebenenrenten (§§ 149o bis 149t), solange sich die anspruchsberechtigte Person im Ausland
  aufhält.“
* **§ 54 Abs 2 BSVG:** „wenn die Freiheitsstrafe oder die Anhaltung nicht länger als einen Monat währt.“
* **§ 57a BSVG:** „so ruht der Pensionsanspruch für die weitere Dauer des Krankengeldanspruches mit dem Betrag des
  Krankengeldes.“
* **§ 60 Abs 1 BSVG:** „wird mit dem Zeitpunkt der Anmeldung des Anspruches bzw. der Einleitung des amtswegigen Verfahrens
  wirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 54 folgt § 89 ASVG (`ASVG.Ruhen89`), nicht § 58 GSVG: Er kennt das Ruhen in der Unfallversicherung bei Auslandsaufenthalt und
die Angehörigen nach § 78. §§ 55, 59 sind wortgleich mit dem GSVG (§§ 59, 63), §§ 57 und 57a mit den §§ 92 und 90 ASVG.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (OGH, Rechtssätze): „BSVG §54“, „§57a“: je 0 Treffer. §§ 55 bis 57, 58 bis 60, VwGH, VfGH und
BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**§ 56 Abs 1 Z 2, Anmerkung:** Das RIS setzt in Abs 1 Teile in eckige Klammern und vermerkt, der zweite (gemeint ist der
letzte) Satz entfalle. Welche Folgen das für die eingeklammerte Verweisung auf § 140 Abs 5 und 6 hat, ist nicht gerechnet.

## Annahmen und Lesarten

* Die Frist eines Monats (§ 54 Abs 2) zählt mit dem letzten Hafttag (`ASVG.Ruhen89.laengerAlsEinenMonat`).
* Die Unterbrechung des Strafvollzugs (`unterbrochen`) ist ein Merkmal der Rechtsprechung zum ASVG, kein Wortlaut.
* § 57a: Die Pension ruht bei verwirktem oder versagtem Krankengeld nur, wenn sie während dieser Zeit anfällt oder wieder
  auflebt (Satz 2). **Abweichung zu § 61a GSVG-Modell:** `GSVG.Leistungsrecht.krankengeldGiltAlsBezogen` fragt nicht, ob die
  Pension dabei anfällt oder auflebt; hier folgt das Modell dem Wortlaut.
* § 57a nennt die Teilpension nach § 4a APG nicht (§ 90 ASVG nennt sie): Für sie bleibt das Ergebnis offen (`none`).
* Geldbeträge in Cent.

Mutationstest: 45 Mutanten, 40 gültig, 35 getötet. Die fünf Überlebenden sind gleichwertig: vertauschte Summanden,
Abzüge oder Glieder eines Minimums und Pensionsarten, die beide nicht ruhen.

## Nicht modelliert

@nicht-modelliert p54/abs1/satz1: Einleitungssatz der Aufzählung
@nicht-modelliert p54/abs3/satz1: Einleitungssatz der Ausnahmen
@nicht-modelliert p54/abs7/satz1: Mitteilungspflicht der Vollzugsbehörde an den Dachverband, kein Anspruch
@nicht-modelliert p54/abs7/satz2: Einleitungssatz der Mitteilungspflicht
@nicht-modelliert p54/abs7/z1: Mitteilung über elektronisch überwachten Hausarrest
@nicht-modelliert p54/abs7/z2: Mitteilung über Unterbringung nach § 21 Abs 1 StGB
@nicht-modelliert p54/abs7/s1: Schlusswort der Aufzählung
@nicht-modelliert p56/abs1/satz1: Einleitungssatz der Aufzählung
@nicht-modelliert p56/abs1/s1/satz1: Anmerkung des RIS zur Gleichhaltung von Bezügen
@nicht-modelliert p56/abs1/s1/satz2: Anmerkung des RIS zum Materialienhinweis
@nicht-modelliert p58/abs2/satz2: Anmerkung zum aufgehobenen Abs 3

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54 bis 60 BSVG (Ruhen bei Haft, Ausland und Präsenzdienst, Erwerbseinkommen, Zusammentreffen, Änderungen) | `bsvg_ruhen_haft_beispiele`, `bsvg_ausland_nur_unfallversicherung`, `bsvg_zusammentreffen_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Ruhen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 54: Ruhen bei Haft und im Ausland -/

/-- § 54 Abs 1 Z 1 und 2, Abs 2 und 2a: Ruht der Anspruch wegen der Haft des Anspruchsberechtigten oder des Angehörigen, für den
    die Leistung gewährt wird? Strafhaft oder Unterbringung nach den §§ 21 Abs 2, 22 oder 23 StGB in allen Zweigen,
    Untersuchungshaft nur in der Krankenversicherung; Renten und Pensionen nicht bei höchstens einem Monat; nicht beim
    elektronisch überwachten Hausarrest.
    @key p54/abs1/z1
    @key p54/abs1/z2
    @key p54/abs2
    @key p54/abs2a -/
def haftRuht (sparte : ASVG.Ruhen89.Sparte) (laufendeRente : Bool) (haft : ASVG.Ruhen89.Haft) (hausarrest unterbrochen : Bool)
    (beginn letzterTag : Datum) : Bool :=
  ASVG.Ruhen89.haftRuht sparte laufendeRente haft hausarrest unterbrochen beginn letzterTag

/-- § 54 Abs 1 Z 3 und Abs 3: Ruht eine Geldleistung wegen des Auslandsaufenthalts? Nur in der Unfallversicherung, außer
    Betriebs- und Hinterbliebenenrenten; nicht, wenn Übereinkommen oder Verordnung anderes bestimmen, der Träger zugestimmt hat
    oder die berechtigte Person zwischen 4. März 1933 und 9. Mai 1945 aus politischen, religiösen oder Abstammungsgründen
    ausgewandert ist. Die Kranken- und Pensionsversicherung sind in Z 3 nicht genannt. `art` ist `.versehrtenrente` für die
    Betriebsrente.
    @key p54/abs1/z3
    @key p54/abs3/z1
    @key p54/abs3/z2
    @key p54/abs3/z3 -/
def auslandRuht (sparte : ASVG.Ruhen89.Sparte) (art : ASVG.Ruhen89.Auslandsart) (imAusland : Bool) (andereRegel : Wertung)
    (zustimmung ausgewandert1933bis1945 : Bool) : Wertung :=
  if sparte != .uv || ausgewandert1933bis1945 then nein
  else ASVG.Ruhen89.auslandRuht sparte art imAusland andereRegel zustimmung

/-- § 54 Abs 4 und 6: Ruht die Krankenversicherung des Versicherten, sind die Leistungen für inländische Angehörige (§ 78) zu
    gewähren, außer ihre Beteiligung an der Tat ist rechtskräftig festgestellt.
    @key p54/abs4
    @key p54/abs6/satz1
    @key p54/abs6/satz2 -/
def angehoerigenLeistungKv (ruhtKv angehoerigeImInland beteiligungFestgestellt : Bool) : Bool :=
  ASVG.Ruhen89.angehoerigenLeistungKv ruhtKv angehoerigeImInland beteiligungFestgestellt

/-- § 54 Abs 5 Satz 1 und 6: Ruht die Rente oder Pension (Unfall- oder Pensionsversicherung), gebührt im Inland befindlichen
    Angehörigen mit Hinterbliebenenanspruch im Todesfall eine halbe Rente, wenn ihre Beteiligung nicht festgestellt ist.
    @key p54/abs5/satz1
    @key p54/abs6/satz1 -/
def angehoerigenRenteBerechtigt (imInland hinterbliebenenAnspruchImTodesfall beteiligungFestgestellt : Bool) : Bool :=
  ASVG.Ruhen89.angehoerigenRenteBerechtigt imInland hinterbliebenenAnspruchImTodesfall beteiligungFestgestellt

/-- § 54 Abs 5 Satz 1 und 2: Halbe ruhende Rente ohne Kinderzuschüsse, dazu die Kinderzuschüsse voll (Cent).
    @key p54/abs5/satz2 -/
def angehoerigenRenteHoehe (ruhendeRenteOhneKz kinderzuschuesse : Nat) : Rat :=
  ASVG.Ruhen89.angehoerigenRenteHoehe ruhendeRenteOhneKz kinderzuschuesse

/-- § 54 Abs 5 Satz 3: Reihenfolge Ehegatte oder eingetragener Partner, Kinder, Eltern, Geschwister.
    @key p54/abs5/satz3 -/
def vorrangig (berechtigt : ASVG.Ruhen89.Angehoeriger → Bool) : Option ASVG.Ruhen89.Angehoeriger :=
  ASVG.Ruhen89.vorrangig berechtigt

/-- § 55: Während Präsenz- oder Ausbildungsdienst ruht die Krankenversicherung für die eigene Person, nicht für nach § 8 Abs 1
    Z 1 lit e ASVG Teilversicherte.
    @key p55/t1/satz1
    @key p55/t1/satz2 -/
def ruhtImDienst (praesenzOderAusbildungsdienst eigenePerson teilversichert : Bool) : Bool :=
  GSVG.Leistungsrecht.ruhtImDienst praesenzOderAusbildungsdienst eigenePerson teilversichert

theorem bsvg_ruhen_haft_beispiele :
    haftRuht .pv true .freiheitsstrafe false false ⟨2026, 1, 10⟩ ⟨2026, 2, 9⟩ = false ∧
    haftRuht .pv true .freiheitsstrafe false false ⟨2026, 1, 10⟩ ⟨2026, 2, 10⟩ = true ∧
    haftRuht .pv true .untersuchungshaft false false ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ = false ∧
    haftRuht .kv false .untersuchungshaft false false ⟨2026, 1, 10⟩ ⟨2026, 1, 11⟩ = true ∧
    haftRuht .uv true .freiheitsstrafe true false ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ = false ∧
    haftRuht .kv false .anstaltNachAbs1 false false ⟨2026, 1, 10⟩ ⟨2026, 1, 11⟩ = true ∧
    haftRuht .pv true .forensisch21Abs1 false false ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ = false ∧
    angehoerigenLeistungKv true true false = true ∧ angehoerigenLeistungKv true true true = false ∧
    angehoerigenRenteBerechtigt true true false = true ∧ angehoerigenRenteBerechtigt false true false = false ∧
    angehoerigenRenteHoehe 100001 8000 = (116001 : Rat) / 2 ∧
    vorrangig (fun a => a == .kinder || a == .eltern) = some .kinder ∧
    ruhtImDienst true true false = true ∧ ruhtImDienst true true true = false ∧ ruhtImDienst true false false = false := by
  decide +kernel

theorem bsvg_ausland_nur_unfallversicherung :
    auslandRuht .uv .geld true nein false false = ja ∧ auslandRuht .uv .versehrtenrente true nein false false = nein ∧
    auslandRuht .uv .hinterbliebenenrente true nein false false = nein ∧ auslandRuht .uv .geld true ja false false = nein ∧
    auslandRuht .uv .geld true nein true false = nein ∧ auslandRuht .uv .geld true nein false true = nein ∧
    auslandRuht .uv .geld false nein false false = nein ∧ auslandRuht .pv .geld true nein false false = nein ∧
    auslandRuht .kv .geld true nein false false = nein ∧ auslandRuht .uv .geld true offen false false = offen := by decide

/-! ## § 56: Erwerbseinkommen -/

/-- § 56 Abs 1: Monatliches Erwerbseinkommen: bei unselbständiger Tätigkeit das Entgelt, bei selbständiger der Monatsanteil der
    nachgewiesenen Einkünfte.
    @key p56/abs1/z1
    @key p56/abs1/z2 -/
def erwerbseinkommen (unselbstaendigEntgelt selbstaendigMonatsanteil : Nat) : Nat :=
  ASVG.Ruhen89.erwerbseinkommen unselbstaendigEntgelt selbstaendigMonatsanteil

/-- § 56 Abs 1a: Bezüge öffentlicher Funktionäre zählen nur, wenn sie 49 % des Ausgangsbetrags übersteigen.
    @key p56/abs1a/satz1
    @key p56/abs1a/z1
    @key p56/abs1a/z2
    @key p56/abs1a/z3
    @key p56/abs1a/z4 -/
def funktionaersbezugZaehlt (bezug ausgangsbetrag : Nat) : Bool := ASVG.Ruhen89.bezugZaehlt bezug ausgangsbetrag

/-- § 56 Abs 2: Bei § 123 Abs 5 bis 7 steht anschließendes Krankengeld dem früheren Entgelt gleich; Sonderzahlungen zählen nicht.
    @key p56/abs2 -/
def einkommenNebenPension (kgImAnschluss : Bool) (vorherigesEntgelt entgeltGesamt sonderzahlungen : Nat) : Nat :=
  ASVG.Ruhen89.einkommen254 kgImAnschluss vorherigesEntgelt entgeltGesamt sonderzahlungen

/-! ## § 57: Jahresausgleich -/

/-- § 57 Abs 1: Besteht in einem Kalenderjahr Anspruch auf Anteilspension und war das Erwerbseinkommen in diesen Monaten
    unterschiedlich hoch, ist von Amts wegen neu zu ermitteln, mit dem Durchschnitt dieser Monate.
    @key p57/abs1/satz1
    @key p57/abs1/satz2 -/
def neuZuErmittelnMit (monatseinkommen : List Nat) : Option Rat :=
  if ASVG.Ruhen89.neuZuErmitteln monatseinkommen then ASVG.Ruhen89.durchschnittseinkommen monatseinkommen else none

/-- § 57 Abs 2: Höher als ausgezahlt: erstatten; niedriger: aufrechnen (§ 67 Abs 1 Z 5).
    @key p57/abs2 -/
def jahresausgleich (neu ausgezahlt : Nat) : ASVG.Ruhen89.Ausgleich := ASVG.Ruhen89.jahresausgleich neu ausgezahlt

/-! ## §§ 57a und 58: Zusammentreffen mit Krankengeld -/

/-- Art des Pensionsanspruchs im Sinne des § 57a. -/
inductive Pensionsart where
  | eigenpension
  | anteilspension
  | alterspension
  | teilpension4a
  | hinterbliebenenpension
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Basis des Ruhens: Pension ohne Höherversicherung und Kinderzuschüsse.
    @key p58/abs1 -/
def ruhensbasis (gesamt hoeherversicherung kinderzuschuss : Nat) : Nat :=
  ASVG.Ruhen89.ruhensbasis gesamt hoeherversicherung kinderzuschuss

/-- § 57a und § 58: Ruhender Betrag (Cent) der Pension beim Zusammentreffen mit Krankengeld: eigene Pension außer Anteils- und
    Alterspension; das Krankengeld zählt nur, soweit es die nach § 90a ASVG ruhende Unfallrente übersteigt; bei verwirktem oder
    versagtem Krankengeld nur, wenn die Pension währenddessen anfällt oder wieder auflebt. `none` für die Teilpension nach § 4a
    APG (der Text nennt sie nicht).
    @key p57a/t1/satz1
    @key p57a/t1/satz2
    @key p58/abs2/satz1 -/
def ruhtWegenKrankengeld (art : Pensionsart) (gesamt hoeherversicherung kinderzuschuss krankengeld ruhendeUnfallrente : Nat)
    (verwirktOderVersagt faelltDabeiAnOderLebtAuf : Bool) : Option Nat :=
  let rechnen := fun (a : ASVG.Ruhen89.Pensionsart) =>
    ASVG.Ruhen89.pensionRuht a (ruhensbasis gesamt hoeherversicherung kinderzuschuss) (krankengeld - ruhendeUnfallrente)
      verwirktOderVersagt faelltDabeiAnOderLebtAuf
  match art with
  | .eigenpension => some (rechnen .eigenpension)
  | .anteilspension => some (rechnen .anteilspension)
  | .alterspension => some (rechnen .alterspension)
  | .hinterbliebenenpension => some (rechnen .hinterbliebenenpension)
  | .teilpension4a => none

/-! ## §§ 59 und 60: Beginn, Ende und Wirksamkeit von Änderungen -/

/-- § 59: Das Ruhen wirkt ab dem Tag des Ruhensgrunds; ab dem Tag seines Wegfalls ist wieder zu gewähren.
    @key p59/t1/satz1
    @key p59/t1/satz2 -/
def ruhtAm (eintritt : Datum) (wegfall : Option Datum) (tag : Datum) : Bool :=
  GSVG.Leistungsrecht.ruhtAm eintritt wegfall tag

/-- § 60 Abs 1 und 2: Ab wann wirkt eine Erhöhung (bzw. Wiederzuerkennung)? Ab der Anmeldung oder Einleitung; Waisenrenten und
    -pensionen und Kinderzuschüsse auch davor, längstens drei Monate vor der Anmeldung (`voraussetzungenSeit`: seit wann die
    Voraussetzungen bestehen).
    @key p60/abs1
    @key p60/abs2 -/
def erhoehungAb (waiseOderKinderzuschuss : Bool) (voraussetzungenSeit anmeldung : Datum) : Datum :=
  GSVG.Leistungsrecht.erhoehungAb waiseOderKinderzuschuss voraussetzungenSeit anmeldung

/-- § 60 Abs 3: Herabsetzung wegen Besserung (des Rentners oder seines Kindes): mit Ablauf des Monats nach Zustellung des
    Bescheids, sonst mit Ende des Monats des Herabsetzungsgrunds. Ergebnis: letzter Tag der alten Höhe.
    @key p60/abs3 -/
def herabsetzungBis (wegenBesserung : Bool) (zustellung grund : Datum) : Datum :=
  GSVG.Leistungsrecht.herabsetzungBis wegenBesserung zustellung grund

theorem bsvg_zusammentreffen_beispiele :
    erwerbseinkommen 100000 20000 = 120000 ∧ funktionaersbezugZaehlt 4901 10000 = true ∧
    funktionaersbezugZaehlt 4900 10000 = false ∧ einkommenNebenPension true 900 100 50 = 850 ∧
    einkommenNebenPension false 900 100 50 = 50 ∧ neuZuErmittelnMit [100, 200, 300] = some 200 ∧
    neuZuErmittelnMit [100, 100] = none ∧ neuZuErmittelnMit [] = none ∧
    jahresausgleich 500 300 = .erstatten 200 ∧ jahresausgleich 300 500 = .aufrechnen 200 ∧ jahresausgleich 300 300 = .keiner ∧
    ruhensbasis 1000 100 200 = 700 ∧
    ruhtWegenKrankengeld .eigenpension 1000 100 200 900 0 false false = some 700 ∧
    ruhtWegenKrankengeld .eigenpension 1000 100 200 500 0 false false = some 500 ∧
    ruhtWegenKrankengeld .eigenpension 1000 0 0 500 200 false false = some 300 ∧
    ruhtWegenKrankengeld .eigenpension 1000 0 0 500 0 true false = some 0 ∧
    ruhtWegenKrankengeld .eigenpension 1000 0 0 500 0 true true = some 500 ∧
    ruhtWegenKrankengeld .alterspension 1000 0 0 500 0 false false = some 0 ∧
    ruhtWegenKrankengeld .anteilspension 1000 0 0 500 0 false false = some 0 ∧
    ruhtWegenKrankengeld .hinterbliebenenpension 1000 0 0 500 0 false false = some 0 ∧
    ruhtWegenKrankengeld .teilpension4a 1000 0 0 500 0 false false = none := by decide +kernel

theorem bsvg_wirksamkeit_beispiele :
    ruhtAm ⟨2026, 3, 5⟩ (some ⟨2026, 4, 5⟩) ⟨2026, 3, 5⟩ = true ∧ ruhtAm ⟨2026, 3, 5⟩ (some ⟨2026, 4, 5⟩) ⟨2026, 4, 5⟩ = false ∧
    ruhtAm ⟨2026, 3, 5⟩ none ⟨2026, 3, 4⟩ = false ∧ erhoehungAb false ⟨2026, 1, 1⟩ ⟨2026, 8, 1⟩ = ⟨2026, 8, 1⟩ ∧
    erhoehungAb true ⟨2026, 1, 1⟩ ⟨2026, 8, 1⟩ = ⟨2026, 5, 1⟩ ∧ erhoehungAb true ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ = ⟨2026, 7, 1⟩ ∧
    herabsetzungBis true ⟨2026, 1, 10⟩ ⟨2026, 1, 1⟩ = ⟨2026, 2, 28⟩ ∧
    herabsetzungBis false ⟨2026, 1, 10⟩ ⟨2026, 4, 3⟩ = ⟨2026, 4, 30⟩ := by decide +kernel

end AustrianLawLean.BSVG.Ruhen
