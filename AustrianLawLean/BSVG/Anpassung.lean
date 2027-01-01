import AustrianLawLean.ASVG.Pensionsanpassung2027
import AustrianLawLean.ASVG.BemessungUnfall
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# BSVG: Anpassung der Pensionen und festen Beträge (§§ 45 bis 49a, § 421)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 45 (`NOR40060108`), § 46
(`NOR40269760`), § 47 (`NOR40022058`), § 48 (`NOR40006066`), § 49a (`NOR40006068`), § 421 (`NOR40280109`).

Zitate:
* **§ 45 BSVG:** „gelten auch für die Pensionsversicherung nach diesem Bundesgesetz“; „Für die Anpassung der Renten aus der
  Unfallversicherung gilt § 108g ASVG sinngemäß.“
* **§ 46 Abs 1 BSVG:** „Mit Wirksamkeit ab 1. Jänner eines jeden Jahres sind“; „Lit. b ist nicht anzuwenden, wenn der Stichtag
  für die Pension des Verstorbenen gleichfalls am 1. Jänner dieses Jahres liegt.“
* **§ 47 BSVG:** „Der vervielfachte Betrag ist auf Cent zu runden.“
* **§ 421 Abs 1 BSVG:** „Abweichend von § 46 Abs. 1 erster Satz sowie Abs. 2 und 2a ist die Pensionserhöhung für das bzw. im
  Kalenderjahr 2027 nicht mit dem Anpassungsfaktor, sondern wie folgt vorzunehmen:“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Kundmachungen (über die ASVG-Module übernommen):** Anpassungsfaktor 2027: 1,034 (BGBl. II Nr. 308/2026,
`ASVG.BemessungUnfall.anpassungsfaktor2027`). Aufwertungszahl 2027: 1,046 (BGBl. II Nr. 386/2026,
`ASVG.Beitragsgrundlage.aufwertungszahl2027`). Für die Pensionen des Jahres 2027 gilt nicht der Faktor, sondern § 421.

**BGBl. I Nr. 147/2026** fügt mit 1. Jänner 2028 einen *§ 49b* (Bildung des Gesamtpensionseinkommens) ein; er ist nicht
gerechnet.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (OGH, Rechtssätze): „BSVG §45“, „§46“, „§48“: je 0 Treffer. §§ 47, 49a, 421, VwGH, VfGH und
BVwG nicht abgefragt.

## Annahmen und Lesarten

* „auf Cent zu runden“ (§ 47) wird kaufmännisch gelesen; der Wortlaut nennt die Richtung nicht.
* § 46 Abs 4: Die Faktoren werden nacheinander auf den ungerundeten Betrag des Vorjahres angewandt (`Rat`); ob der Betrag je
  Jahr gerundet wird, sagt der Absatz nicht.
* § 421 Abs 1 weicht nur von § 46 Abs 1 erster Satz und den Abs 2 und 2a ab. § 46 Abs 1 letzter Satz und Abs 1a zweiter Satz
  bleiben unberührt; ob der zweite Satz des Abs 1a neben § 421 gilt, sagt der Text nicht ausdrücklich
  (`ASVG.Pensionsanpassung2027` hält dieselbe Frage fest). Den maßgebenden Stichtag gibt man als Eingabe.

Mutationstest: 90 Mutanten, 85 gültig, alle getötet.

## Nicht modelliert

@nicht-modelliert p46/abs1a/satz2: Maßgebender Stichtag bei abgeleiteten Hinterbliebenenpensionen; er ist Eingabe von `haelfteBeiErsterAnpassung`
@nicht-modelliert p46/abs5: Entsprechende Anwendung des Abs 4 bei § 139; Folge ist, dass dort dieselbe Rechnung gilt
@nicht-modelliert p48/t1: Anpassung von Amts wegen; Folge ist, dass kein Antrag nötig ist
@nicht-modelliert p47/t1/satz3: Kundmachung der Beträge, ohne eigene Rechnung
@nicht-modelliert p421/abs1/satz1: Einleitung der Sonderregel 2027, gerechnet in `erhoehung2027`
@nicht-modelliert p421/abs2/satz1: Bestimmung des Gesamtpensionseinkommens, die Summe ist Eingabe
@nicht-modelliert p421/abs2/satz2: Ausnahmen (Kinderzuschüsse, Ausgleichszulage, Bonus, befristete Pensionen, Hinterbliebene ohne Auszahlung); die Summe ist Eingabe
@nicht-modelliert p421/abs2/satz3: Sonderpensionen zählen mit; die Summe ist Eingabe
@nicht-modelliert p421/abs2/satz4: Einleitung der Z 1 bis 3
@nicht-modelliert p421/abs2/z1: Höhe der Hinterbliebenenpension im Gesamtpensionseinkommen, Eingabe
@nicht-modelliert p421/abs2/z2: Höhe der Erwerbsunfähigkeitspension mit Anteilspension, Eingabe
@nicht-modelliert p421/abs2/z3: Hochrechnung der Teilpension, Eingabe
@nicht-modelliert p421/abs2/s1: Ruhe- und Versorgungsbezüge zählen mit, die Summe ist Eingabe
@nicht-modelliert p421/abs5: Richtsätze der Ausgleichszulage 2027 mit dem Faktor 1,033, § 141 ist nicht in diesem Paket
@nicht-modelliert p421/abs6: Beträge nach § 147a 2027 mit dem Faktor 1,0295, § 147a ist nicht in diesem Paket
@nicht-modelliert p421/abs7/satz1: Meldungen zwischen Rechtsträgern und Versicherungsträger
@nicht-modelliert p421/abs7/satz2: Mitteilung des Gesamtpensionseinkommens an die Rechtsträger

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45 bis 49a und § 421 BSVG (Anpassung der Pensionen und festen Beträge, Pensionsanpassung 2027) | `bsvg_pensionsanpassung2027_beispiele`, `bsvg_anpassung_grundsatz`, `bsvg_erhoehung2027_hoechstens`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Anpassung

open AustrianLawLean.Grundlagen (Datum)

/-! ## §§ 45 und 49a: Aufwertungszahl und Anpassungsfaktor -/

/-- § 45 Satz 1: Für die Pensionsversicherung gelten die Aufwertungszahl und der Anpassungsfaktor des ASVG. Kundgemacht sind
    hier die Werte für 2027 (Tausendstel); für andere Jahre `none` (hier nicht gelesen).
    @key p45/t1/satz1 -/
def faktorenDesAsvg (jahr : Nat) : Option (Nat × Nat) :=
  if jahr = 2027 then some (ASVG.Beitragsgrundlage.aufwertungszahl2027, ASVG.BemessungUnfall.anpassungsfaktor2027) else none

/-- § 45 Satz 2: Renten aus der Unfallversicherung werden sinngemäß nach § 108g ASVG angepasst. Der Faktor ist der
    Anpassungsfaktor des Jahres (Eingabe in Tausendsteln), das Ergebnis in Cent kaufmännisch gerundet.
    @key p45/t1/satz2 -/
def rentenAnpassung (renteCent faktorTausendstel : Nat) : Nat := (renteCent * faktorTausendstel + 500) / 1000

/-- § 49a: Die Aufwertungszahl für 1992 beträgt 1,055 (Tausendstel); für andere Jahre nennt der Paragraf keine.
    @key p49a/t1 -/
def aufwertungszahl49a (jahr : Nat) : Option Nat := if jahr = 1992 then some 1055 else none

/-! ## § 46: Anpassung der Pensionen -/

/-- Pensionsart für die Anpassung. -/
inductive Pensionsart where
  /-- Pensionen nach § 46 Abs 1 lit a (auch Hinterbliebenenpensionen mit früherem Stichtag). -/
  | allgemein
  /-- Hinterbliebenenpension, bemessen von der Pension, auf die der Verstorbene am Todestag Anspruch hatte (lit b). -/
  | hinterbliebenAusAnspruch
  /-- Andere Hinterbliebenenpension. -/
  | hinterblieben
  deriving DecidableEq, Repr

/-- § 46 Abs 1: Wird die Pension zum 1. Jänner `jahr` angepasst? Nach lit a liegt der Stichtag davor; nach lit b ist es der
    1. Jänner selbst, außer der Verstorbene hatte denselben Stichtag (`stichtagVerstorbene`).
    @key p46/abs1/satz1
    @key p46/abs1/lita
    @key p46/abs1/litb
    @key p46/abs1/s1/satz2 -/
def wirdAngepasst (art : Pensionsart) (stichtag : Datum) (stichtagVerstorbene : Option Datum) (jahr : Nat) : Bool :=
  let ersterJaenner : Datum := ⟨jahr, 1, 1⟩
  decide (stichtag.lt ersterJaenner) ||
    (art == .hinterbliebenAusAnspruch && stichtag == ersterJaenner && stichtagVerstorbene != some ersterJaenner)

/-- § 46 Abs 1 Schlussteil Satz 1: Regelfall: die Pension mit dem Anpassungsfaktor (Tausendstel) vervielfachen. Ergebnis in Cent,
    kaufmännisch gerundet.
    @key p46/abs1/s1/satz1 -/
def angepasst (basisCent faktorTausendstel : Nat) : Nat := (basisCent * faktorTausendstel + 500) / 1000

/-- § 46 Abs 1a Satz 1: Die erstmalige Anpassung (Stichtag im Vorjahr) erhöht nur um 50 % des Erhöhungsbetrags, sonst um den
    vollen. Ergebnis: die Erhöhung in Cent (Hälfte aufgerundet, Annahme).
    @key p46/abs1a/satz1 -/
def haelfteBeiErsterAnpassung (stichtagImVorjahr : Bool) (erhoehungCent : Nat) : Nat :=
  if stichtagImVorjahr then (erhoehungCent + 1) / 2 else erhoehungCent

/-- § 46 Abs 2 Satz 1: Basis der Anpassung: die Pension samt allen Bestandteilen, aber ohne Kinderzuschüsse, Ausgleichszulage
    und Bonus (§ 147a), vor Anwendung von Ruhen und Wegfall. `gesamt` in Cent vor Ruhen.
    @key p46/abs2/satz1
    @key p46/abs2/satz2 -/
def anpassungsbasis (gesamt kinderzuschuss ausgleichszulage bonus : Nat) : Nat := gesamt - kinderzuschuss - ausgleichszulage - bonus

/-- § 46 Abs 2a: Ergibt eine Hinterbliebenenpension am 31. Dezember keinen Auszahlungsbetrag (§ 136 Abs 2 oder 6a), wird die
    mit 60 % bemessene Pension angepasst (`pension60`), sonst die Basis nach Abs 2.
    @key p46/abs2a -/
def basisHinterbliebene (keinAuszahlungsbetrag : Bool) (basis pension60 : Nat) : Nat :=
  if keinAuszahlungsbetrag then pension60 else basis

/-- § 46 Abs 3: Zur angepassten Pension treten Kinderzuschüsse, Ausgleichszulage und Bonus nach ihren Vorschriften.
    @key p46/abs3 -/
def pensionMitZuschuessen (angepasstePension kinderzuschuss ausgleichszulage bonus : Nat) : Nat :=
  angepasstePension + kinderzuschuss + ausgleichszulage + bonus

/-- § 46 Abs 4 Satz 1 und 2: Bemessungsgrundlage aus einem früheren Versicherungsfall, mit den Faktoren (Tausendstel) nacheinander
    jeweils auf den Vorjahresbetrag angewandt.
    @key p46/abs4/satz1
    @key p46/abs4/satz2 -/
def bemessungsgrundlageAngepasst (grundlage : Rat) (faktorenTausendstel : List Nat) : Rat :=
  faktorenTausendstel.foldl (fun (b : Rat) (f : Nat) => b * (f : Rat) / 1000) grundlage

/-- § 46 Abs 4 Satz 3: Der Faktor für 1990 ist das Produkt von 1,030 und 1,010 (in Zehntausendsteln 10403).
    @key p46/abs4/satz3 -/
def faktor1990Zehntausendstel : Nat := 1030 * 1010 / 100

/-! ## § 47: Feste Beträge -/

/-- § 47 Satz 1 und 2: Zu vervielfachen ist der am 31. Dezember des Vorjahres geltende feste Betrag, außer der Betrag wird mit
    1. Jänner neu in Geltung gesetzt (`neuAb1Jaenner`); Ergebnis auf Cent gerundet (kaufmännisch, Annahme).
    @key p47/t1/satz1
    @key p47/t1/satz2 -/
def festerBetragAngepasst (vorjahr : Nat) (neuAb1Jaenner : Option Nat) (faktorTausendstel : Nat) : Nat :=
  (neuAb1Jaenner.getD vorjahr * faktorTausendstel + 500) / 1000

/-! ## § 421: Pensionsanpassung 2027 -/

/-- § 421 Abs 1: Erhöhung 2027 in Cent nach dem Gesamtpensionseinkommen: bis 6 930 Euro 2,95 %, darüber 204,44 Euro; mit
    Stichtag im Jahr 2026 (maßgebender Stichtag) die Hälfte. Wortgleich mit § 823 Abs 1 ASVG (`ASVG.Pensionsanpassung2027`).
    @key p421/abs1/z1
    @key p421/abs1/z2
    @key p421/abs1/s1 -/
def erhoehung2027 (stichtag2026 : Bool) (gesamtpensionseinkommen : Nat) : Nat :=
  ASVG.Pensionsanpassung2027.erhoehungMitStichtag stichtag2026 gesamtpensionseinkommen

/-- § 421 Abs 3: Bei mehreren Pensionen wird jede mit 2,95 % erhöht, über der Grenze mit dem Anteil von 204,44 Euro am
    Gesamtpensionseinkommen. Ergebnis für eine Einzelpension in Cent (ungerundet). Die Halbierung nach Abs 1 Schlussteil ist hier
    nicht angewandt. `gesamt` ist größer als 0.
    @key p421/abs3 -/
def erhoehungEinzelpension (gesamt pension : Nat) : Rat :=
  if gesamt ≤ ASVG.Pensionsanpassung2027.grenze then (pension : Rat) * ASVG.Pensionsanpassung2027.satzHundertstelProzent / 10000
  else (pension : Rat) * ASVG.Pensionsanpassung2027.fixbetrag / gesamt

/-- § 421 Abs 4: Hinterbliebenenpension ohne Auszahlungsbetrag: die mit 60 % bemessene Pension mal 1,0295 (ungerundet, Cent).
    @key p421/abs4 -/
def hinterbliebene2027OhneAuszahlung (pension60 : Nat) : Rat := (pension60 : Rat) * 10295 / 10000

theorem bsvg_anpassung_grundsatz :
    faktorenDesAsvg 2027 = some (1046, 1034) ∧ faktorenDesAsvg 2026 = none ∧ rentenAnpassung 100000 1034 = 103400 ∧
    rentenAnpassung 1 1500 = 2 ∧ aufwertungszahl49a 1992 = some 1055 ∧ aufwertungszahl49a 1993 = none ∧
    wirdAngepasst .allgemein ⟨2026, 12, 31⟩ none 2027 = true ∧ wirdAngepasst .allgemein ⟨2027, 1, 1⟩ none 2027 = false ∧
    wirdAngepasst .hinterbliebenAusAnspruch ⟨2027, 1, 1⟩ (some ⟨2015, 5, 1⟩) 2027 = true ∧
    wirdAngepasst .hinterbliebenAusAnspruch ⟨2027, 1, 1⟩ (some ⟨2027, 1, 1⟩) 2027 = false ∧
    wirdAngepasst .hinterbliebenAusAnspruch ⟨2027, 2, 1⟩ none 2027 = false ∧
    wirdAngepasst .hinterblieben ⟨2027, 1, 1⟩ none 2027 = false ∧ angepasst 100000 1034 = 103400 ∧ angepasst 1 1500 = 2 ∧
    rentenAnpassung 1 1499 = 1 ∧ angepasst 1 1499 = 1 ∧ festerBetragAngepasst 1 none 1499 = 1 ∧ haelfteBeiErsterAnpassung true 100 = 50 := by
  decide +kernel

theorem bsvg_anpassung_basis :
    haelfteBeiErsterAnpassung true 101 = 51 ∧ haelfteBeiErsterAnpassung false 101 = 101 ∧
    anpassungsbasis 200000 10000 5000 1000 = 184000 ∧ basisHinterbliebene true 100 60 = 60 ∧ basisHinterbliebene false 100 60 = 100 ∧
    pensionMitZuschuessen 100 10 5 1 = 116 ∧ faktor1990Zehntausendstel = 10403 ∧
    festerBetragAngepasst 10000 none 1034 = 10340 ∧ festerBetragAngepasst 10000 (some 20000) 1034 = 20680 ∧
    festerBetragAngepasst 1 none 1500 = 2 := by
  decide +kernel

theorem bsvg_bemessungsgrundlage_nacheinander :
    bemessungsgrundlageAngepasst 100000 [1030, 1010] = 104030 ∧ bemessungsgrundlageAngepasst 100000 [] = 100000 := by
  decide +kernel

theorem bsvg_pensionsanpassung2027_beispiele :
    erhoehung2027 false 150000 = 4425 ∧ erhoehung2027 true 150000 = 2213 ∧ erhoehung2027 false 693000 = 20444 ∧
    erhoehung2027 false 693100 = 20444 ∧ erhoehung2027 true 1000000 = 10222 ∧
    erhoehungEinzelpension 693000 100000 = 2950 ∧ erhoehungEinzelpension 1022200 511100 = 10222 ∧
    hinterbliebene2027OhneAuszahlung 100000 = 102950 := by
  decide +kernel

/-- Die Erhöhung 2027 ist nie größer als 204,44 Euro, für jedes Gesamtpensionseinkommen. -/
theorem bsvg_erhoehung2027_hoechstens (g : Nat) : erhoehung2027 false g ≤ 20444 := by
  show ASVG.Pensionsanpassung2027.erhoehungMitStichtag false g ≤ 20444
  unfold ASVG.Pensionsanpassung2027.erhoehungMitStichtag
  exact ASVG.Pensionsanpassung2027.hoechstens_204_44 g

end AustrianLawLean.BSVG.Anpassung
