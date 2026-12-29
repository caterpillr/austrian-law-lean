import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gebarung, Veranlagung, Genehmigungen und Fonds (§§ 443 bis 447i ASVG, ohne § 447f)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 443 (`NOR40259102`), § 444 (`NOR40261469`), § 446 (`NOR40211171`), § 446a (`NOR40276450`), § 447 (`NOR40264369`), § 447a (`NOR40211661`), § 447g (`NOR40259078`), § 447h (`NOR40211175`), § 447i (`NOR40264371`).

Zitate:
* **§ 447 Abs 2 Z 1 ASVG:** „wenn dem Beschluß ein Betrag zugrunde liegt, der das Dreitausendfache der Höchstbeitragsgrundlage gemäß § 45 Abs. 1 nicht übersteigt“
* **§ 446 Abs 1 Satz 3 ASVG:** „Anlagesicherheit und Liquidität haben Vorrang gegenüber der Erzielung eines angemessenen Ertrages.“
* **§ 446 Abs 1 Schlussteil Satz 2 ASVG:** „Veranlagungen in nachrangige Schuldverschreibungen (nachrangige Wertpapiere) sind nicht zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz, unter der Norm: § 446 zwei, § 447 zwei Rechtssätze; VwGH und VfGH zu diesen Paragraphen nicht abgefragt).
* OGH RS0127326 (`ECLI:AT:OGH0002:2011:RS0127326`, 8 Ob 11/11t, zu einem Swap-Geschäft): »§ 446 Abs 3 ASVG normiert keine bloße interne Ordnungsvorschrift.« Eine durch die erforderlichen Genehmigungen nicht gedeckte Willenserklärung bindet den Versicherungsträger nicht (`vertragBindetDenTraeger`). Die Entscheidung wendet die zu § 447 Abs 1 entwickelten Grundsätze auf § 446 Abs 3 an. Der Vertrag ist schwebend unwirksam; die juristische Person muss die Genehmigung beantragen (mit Verweis auf 1 Ob 13/93). Beides ist nicht gerechnet: `.nein` heißt, dass die Erklärung ohne Genehmigung nicht bindet, nicht, dass sie endgültig unwirksam ist.
* OGH RS0014712 (`ECLI:AT:OGH0002:1993:RS0014712`): dasselbe zu § 447 Abs 1 in der Stammfassung; auf die geltende Fassung mit demselben Wirksamkeitsvorbehalt angewendet (in 8 Ob 11/11t mitzitiert). Für Bestandverträge (§ 447 Abs 1a) ist es **Analogie**.
* OGH RS0014574 (`ECLI:AT:OGH0002:1993:RS0014574`): Schweigt ein Vertreter der Aufsichtsbehörde bei einer Sitzung, ist das keine Zustimmung. Die Genehmigung ist im Modell eine ausdrückliche Eingabe.
* OGH RS0127327 (`ECLI:AT:OGH0002:2011:RS0127327`) betrifft den Schadenersatz aus dem unwirksamen Geschäft und ist nicht modelliert.

## Befunde

* **Die Freigrenzen wachsen mit der Höchstbeitragsgrundlage (`asvg_vm_freigrenzen`):** 2026 braucht ein Liegenschaftsbeschluss bis 693 000 Euro und 2027 bis 741 000 Euro keine Genehmigung.
* **Dachverband und Pensionsinstitut brauchen die Genehmigung (`asvg_vm_dachverband_genehmigung`):** Eine in § 446 Abs 1 und 2 nicht erwähnte Veranlagung ist bei ihnen wie bei Gesundheitskasse, Unfall- und Pensionsversicherungsanstalt genehmigungspflichtig.

## Spannungen

* **§ 446 Abs 1 Z 1, 2 und 4: Schuldverschreibungen in fremder Währung.** **Art** Ergänzung (Wortlaut). **Wortlaut:** Z 1 und 2 verlangen Schuldverschreibungen „in Euro“, Z 4 nennt verzinsliche Schuldverschreibungen von Emittenten mit Sitz im EWR ohne Währung. **Rechtsprechung:** keine gefunden. **Modell:** Eine nicht auf Euro lautende verzinsliche Schuldverschreibung eines Staates oder Kreditinstituts aus dem EWR bleibt offen, ob als Z 1, 2 oder 4 angegeben, solange die Bonität nicht verneint ist; ist sie verneint, passt keine Ziffer (Abs 3).

## Annahmen und Lesarten

* Höchstbeitragsgrundlage nach § 45 Abs 1 ist die tägliche des Jahres, in dem der Beschluss gefasst wird (2026: 231 Euro, 2027: 247 Euro).
* Nachrangige Wertpapiere nennt Abs 1 ausdrücklich als unzulässig; Abs 3 (Genehmigung anderer Veranlagungen) heilt das nicht.
* Die Frist des § 444 Abs 6 ist ohne Verfahrensrahmen; Verschiebung nach AVG oder Art 5 EuFrÜb bleibt bei Unterschied offen.
* „Vorletzter Bankarbeitstag“ rechnet mit einer Eingabe, welche Tage keine Bankarbeitstage sind.

## Geltung

Laut RIS gelten §§ 446, 447a, 447h, 447i seit 1. Jänner 2020, § 444 seit 3. Jänner 2020, §§ 443 und 447g seit 1. Jänner 2024, § 447 seit 20. Juli 2024, § 446a seit 1. April 2026. Frühere Fassungen sind nicht gelesen; die Funktionen rechnen die geltende Fassung (§ 446a vor dem 1. April 2026 offen).

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert 10008147/p443/abs1/satz2: Sicherstellungsauftrag zur regionalen Mittelverteilung ohne Rechenregel.
* @nicht-modelliert 10008147/p446/abs1/satz1: Verweis auf die Grundsätze des § 2a Bundesfinanzierungsgesetz.
* @nicht-modelliert 10008147/p446/abs1/satz2: Grundsatz zinsbringender Anlage.
* @nicht-modelliert 10008147/p446/abs1/satz3: Vorrang von Sicherheit und Liquidität, Abwägung.
* @nicht-modelliert 10008147/p446/abs1/s1/satz1: Ratings als Hilfsmittel der Bonitätsbeurteilung.
* @nicht-modelliert 10008147/p446/abs3/satz2: Kriterien des Genehmigungsermessens.
* @nicht-modelliert 10008147/p446/abs3/satz4: Gegenstand der Beschlüsse.
* @nicht-modelliert 10008147/p447a/abs2/s1/satz1: Verweis auf die Geschäftsordnung.
* @nicht-modelliert 10008147/p447h/abs4/satz2: Einleitung der Inhaltsliste.
* @nicht-modelliert 10008147/p447h/abs4/z1: Berichtsinhalt.
* @nicht-modelliert 10008147/p447h/abs4/z2: Berichtsinhalt.
* @nicht-modelliert 10008147/p447h/abs4/z3: Berichtsinhalt.
* @nicht-modelliert 10008147/p447h/abs4/z4: Berichtsinhalt.
* @nicht-modelliert 10008147/p447h/abs4/z5: Berichtsinhalt.
* @nicht-modelliert 10008147/p447i/abs4/satz2: Verweis auf § 80c Abs 4 (endgültiger Aufwand).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 443 bis 447i ASVG, OGH RS0127326, RS0014712 | `asvg_vm_freigrenzen`, `asvg_vm_nachrang_nie`, `asvg_vm_dachverband_genehmigung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Vermoegen446

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Ende rechtzeitigAvgOderArt5)

/-! ## §§ 443, 444: Voranschlag und Rechnungsabschluss -/

/-- § 443 Abs 1 Satz 1 und Abs 2 Satz 1: Geschäftsjahr ist das Kalenderjahr; je Jahr ein Voranschlag, vierteljährlich eine Gebarungsvorschau für
    Kranken-, Unfall- und Pensionsversicherung.
    @key 10008147/p443/abs1/satz1
    @key 10008147/p443/abs2/satz1 -/
def gebarungsvorschauen (quartale : Nat) : Bool := decide (quartale = 4)

/-- § 443 Abs 2 Satz 2: Der Planungszeitraum sind die vier nächstfolgenden Geschäftsjahre.
    @key 10008147/p443/abs2/satz2 -/
def planungsjahre (geschaeftsjahr : Nat) : List Nat := [geschaeftsjahr + 1, geschaeftsjahr + 2, geschaeftsjahr + 3, geschaeftsjahr + 4]

/-- § 444 Abs 1: Der Rechnungsabschluss besteht mindestens aus Erfolgsrechnung und Schlussbilanz und ist geprüft; er ist mit dem Geschäftsbericht
    vorzulegen.
    @key 10008147/p444/abs1 -/
def abschlussVollstaendig (erfolgsrechnung schlussbilanz geprueft geschaeftsbericht vorgelegt : Bool) : Bool :=
  erfolgsrechnung && schlussbilanz && geprueft && geschaeftsbericht && vorgelegt

/-- § 444 Abs 2 bis 4: statistische Nachweisungen, jährliche Evaluierung der Ziele nach § 441f und Jahresbericht.
    @key 10008147/p444/abs2
    @key 10008147/p444/abs3
    @key 10008147/p444/abs4 -/
def berichtsPflichten : List String := ["statistische Nachweisungen", "Evaluierung der Ziele", "Jahresbericht"]

/-- § 444 Abs 5: Wer erlässt die Weisungen, nach welcher Beteiligung? Der Sozialminister nach Anhörung des Dachverbandes und Abstimmung mit dem
    Finanzminister, für Rechnungswesen und Statistik.
    @key 10008147/p444/abs5/satz1
    @key 10008147/p444/abs5/z1
    @key 10008147/p444/abs5/z2 -/
def weisungOrdnungsgemaess (dachverbandGehoert mitFinanzministerAbgestimmt : Bool) : Bool := dachverbandGehoert && mitFinanzministerAbgestimmt

/-- § 444 Abs 6: Der Jahresbericht ist im Internet zu veröffentlichen; die beschlossene Erfolgsrechnung jedenfalls binnen vier Monaten nach der
    Beschlussfassung. Ob rechtzeitig verlautbart wurde (`tag`).
    @key 10008147/p444/abs6/satz1
    @key 10008147/p444/abs6/satz2 -/
def erfolgsrechnungRechtzeitig (beschluss tag : Datum) : Wertung := rechtzeitigAvgOderArt5 (beschluss.plusMonate 4) tag

/-! ## § 446: Veranlagung -/

/-- Eine Vermögensveranlagung. -/
structure Anlage where
  /-- Z 1: verzinsliche Schuldverschreibungen von EWR-Staaten oder deren Teilstaaten; Z 2: von EWR-Kreditinstituten; Z 3: Einlagen; Z 4:
      verzinsliche Schuldverschreibungen von Emittenten mit Sitz im EWR (nach dem Wortlaut auch Staaten und Kreditinstitute); Z 5:
      Unternehmensanleihen; Z 6: Fonds nach InvFG 2011. -/
  art : Nat
  /-- Z 1, 2 und 4 verlangen Verzinslichkeit. -/
  verzinslich : Bool
  /-- Emittent ist Staat (oder Teilstaat) oder Kreditinstitut, also ein Fall der Z 1 oder 2. -/
  emittentStaatOderKreditinstitut : Bool
  inEuro : Bool
  ewrSitz : Bool
  bonitaetZweifelsfrei : Wertung
  nachrangig : Bool
  /-- Nur bei Fonds (Z 6): der Fonds erfüllt die Kriterien der Z 1 bis 5. -/
  fondsKriterien : Bool

/-- Das Ergebnis für eine Veranlagung. -/
inductive Zulaessigkeit where
  /-- Ohne Genehmigung zulässig (Abs 1 Z 1 bis 6). -/
  | frei
  /-- Nur mit Genehmigung wirksam (Abs 3). -/
  | genehmigungNoetig
  /-- Unzulässig (nachrangig). -/
  | unzulaessig
  /-- Für diesen Träger nennt Abs 3 keine Genehmigung (andere Normen sind damit nicht beurteilt). -/
  | nichtGeregelt
  /-- Bonität nicht beurteilt. -/
  | offen
  deriving DecidableEq, Repr

/-- Für wen veranlagt wird: die in § 446 Abs 3 Satz 1 Genannten, sonst `anderer`. -/
inductive Anleger where
  | oegk
  | auva
  | pva
  | pensionsinstitut
  | dachverband
  | anderer
  deriving DecidableEq, Repr

/-- § 446 Abs 1 Z 1 bis 6: Erfüllt die Anlage eine Art der Aufzählung? Z 1 bis 3 verlangen Euro und den EWR-Sitz, Z 4 und 5 nur den EWR-Sitz, Z 1, 2 und 4
    zudem Verzinslichkeit; die Bonität prüft `veranlagung`.
    @key 10008147/p446/abs1/satz4
    @key 10008147/p446/abs1/z1
    @key 10008147/p446/abs1/z2
    @key 10008147/p446/abs1/z3
    @key 10008147/p446/abs1/z4
    @key 10008147/p446/abs1/z5
    @key 10008147/p446/abs1/z6 -/
def artErfuellt (a : Anlage) : Bool :=
  match a.art with
  | 1 | 2 => a.verzinslich && a.inEuro && a.ewrSitz
  | 3 => a.inEuro && a.ewrSitz
  | 4 => a.verzinslich && a.ewrSitz
  | 5 => a.ewrSitz
  | 6 => a.fondsKriterien
  | _ => false

/-- § 446 Abs 1 bis 3: Ist die Veranlagung zulässig? Nachrangige nie; die Arten der Z 1 bis 6 mit zweifelsfreier Bonität frei; andere nur mit
    Genehmigung, die für Gesundheitskasse, Unfall- und Pensionsversicherungsanstalt, Pensionsinstitut und Dachverband vorgeschrieben ist. Eine nicht auf Euro
    lautende verzinsliche Schuldverschreibung eines EWR-Staates oder -Kreditinstituts bleibt offen (Spannung), solange die Bonität nicht verneint ist.
    @key 10008147/p446/abs1/s1/satz2
    @key 10008147/p446/abs3/satz1 -/
def veranlagung (t : Anleger) (a : Anlage) : Zulaessigkeit :=
  if a.nachrangig then .unzulaessig
  else if (a.art == 1 || a.art == 2 || (a.art == 4 && a.emittentStaatOderKreditinstitut)) && a.verzinslich && !a.inEuro && a.ewrSitz
      && a.bonitaetZweifelsfrei != .nein then .offen
  else if artErfuellt a then
    match a.bonitaetZweifelsfrei with
    | .ja => .frei
    | .offen => .offen
    | .nein => if t = .anderer then .nichtGeregelt else .genehmigungNoetig
  else if t = .anderer then .nichtGeregelt else .genehmigungNoetig

/-- **Nachrangige Wertpapiere sind nie zulässig**, unabhängig von Art, Bonität und Träger. -/
theorem asvg_vm_nachrang_nie (t : Anleger) (a : Anlage) (h : a.nachrangig = true) : veranlagung t a = .unzulaessig := by
  simp [veranlagung, h]

/-- § 446 Abs 2: Derivate (Anhang II CRR) nur, wenn sie nachweislich zur Absicherung bestehender Positionen nach Abs 1 dienen.
    @key 10008147/p446/abs2 -/
def derivat (t : Anleger) (dientNachweislichDerAbsicherung : Bool) : Zulaessigkeit :=
  if dientNachweislichDerAbsicherung then .frei else if t = .anderer then .nichtGeregelt else .genehmigungNoetig

/-- § 446 Abs 3 Satz 3: Einvernehmen mit dem Finanzminister für die Genehmigung.
    @key 10008147/p446/abs3/satz3 -/
def genehmigungErteilt (sozialressort einvernehmenBmf : Bool) : Bool := sozialressort && einvernehmenBmf

/-- § 446 Abs 4: fachlich geeignete und berufserfahrene Personen, begleitendes Risikomanagement, Funktionstrennung.
    @key 10008147/p446/abs4/satz1
    @key 10008147/p446/abs4/satz2
    @key 10008147/p446/abs4/satz3 -/
def veranlagungOrganisiert (geeignetUndErfahren risikomanagement funktionstrennung : Bool) : Bool :=
  geeignetUndErfahren && risikomanagement && funktionstrennung

/-- **Rechtsprechung (OGH RS0127326, RS0014712):** Braucht ein Beschluss die Genehmigung und fehlt sie, bindet die Erklärung des zuständigen Organs den
    Träger nicht. Sonst sagt der Satz nichts (offen). -/
def vertragBindetDenTraeger (genehmigungNoetig genehmigt : Bool) : Wertung := if genehmigungNoetig && !genehmigt then nein else offen

/-! ## §§ 446a, 447: Genehmigungen -/

/-- § 446a: Beschlüsse über Beteiligungen an fremden Einrichtungen (§§ 23 Abs 3, 24 Abs 3, 25 Abs 3) und über Finanzierungs- und Betreibermodelle
    (§ 81 Abs 2) samt Tochtergesellschaften brauchen zur Wirksamkeit die Genehmigung im Einvernehmen mit dem Finanzminister; vor dem 1. April 2026 offen.
    @key 10008147/p446a/t1/satz1
    @key 10008147/p446a/t1/satz2 -/
def beteiligungGenehmigungNoetig (tag : Datum) (beteiligungOderModell : Bool) : Wertung :=
  if tag.lt ⟨2026, 4, 1⟩ then offen else ofBool beteiligungOderModell

/-- Höchstbeitragsgrundlage je Kalendertag in Cent (§ 45 Abs 1); `none` für andere Jahre. -/
def hoechstTag (jahr : Nat) : Option Nat :=
  if jahr = 2026 then some Beitragsgrundlage.hbgTag2026
  else if jahr = 2027 then some Beitragsgrundlage.hbgTag2027
  else none

/-- § 447 Abs 1, 2: Braucht ein Beschluss über Liegenschaften, Errichtung, Erweiterung oder Umbau mit Änderung des Zwecks die Genehmigung?
    Nicht, wenn der Betrag das Dreitausendfache der Höchstbeitragsgrundlage nicht übersteigt, oder bei Erhaltungs- oder Instandsetzungsarbeiten ohne
    Zusammenhang mit genehmigungspflichtigen Vorhaben. `none`: Höchstbeitragsgrundlage des Jahres nicht bekannt.
    @key 10008147/p447/abs1/satz1
    @key 10008147/p447/abs1/satz2
    @key 10008147/p447/abs2/satz1
    @key 10008147/p447/abs2/z1
    @key 10008147/p447/abs2/z2 -/
def liegenschaftGenehmigungNoetig (jahr betragCent : Nat) (erhaltungOhneZusammenhang : Bool) : Option Bool :=
  (hoechstTag jahr).map (fun h => !(decide (betragCent ≤ 3000 * h) || erhaltungOhneZusammenhang))

/-- § 447 Abs 1a und 2a: Braucht ein Bestandvertrag die Genehmigung? Nicht, wenn alle drei Bedingungen erfüllt sind: Fläche unter 500 m², Jahresbruttozins
    höchstens das Tausendfache der Höchstbeitragsgrundlage, Kündigungsverzicht höchstens zehn Jahre.
    @key 10008147/p447/abs1a
    @key 10008147/p447/abs2a/satz1
    @key 10008147/p447/abs2a/z1
    @key 10008147/p447/abs2a/z2
    @key 10008147/p447/abs2a/z3 -/
def bestandGenehmigungNoetig (jahr flaecheQm jahresbruttozinsCent kuendigungsverzichtMonate : Nat) : Option Bool :=
  (hoechstTag jahr).map (fun h =>
    !(decide (flaecheQm < 500) && decide (jahresbruttozinsCent ≤ 1000 * h) && decide (kuendigungsverzichtMonate ≤ 120)))

/-- **Die Freigrenze des § 447 Abs 2 Z 1:** 2026 693 000 Euro, 2027 741 000 Euro; ein Cent mehr braucht die Genehmigung. -/
theorem asvg_vm_freigrenzen :
    liegenschaftGenehmigungNoetig 2026 69300000 false = some false ∧ liegenschaftGenehmigungNoetig 2026 69300001 false = some true ∧
    liegenschaftGenehmigungNoetig 2027 74100000 false = some false ∧ liegenschaftGenehmigungNoetig 2027 74100001 false = some true := by
  decide +kernel

/-! ## §§ 447a, 447g bis 447i: Fonds und Beiträge -/

/-- § 447a Abs 1 und 2: Mittel des Innovations- und Zielsteuerungsfonds der Gesundheitskasse: 0,8 % der Beitragseinnahmen und 100 Millionen Euro, in
    Tausendstel Cent (die Rundung ist nicht geregelt).
    @key 10008147/p447a/abs1
    @key 10008147/p447a/abs2/satz1
    @key 10008147/p447a/abs2/z1
    @key 10008147/p447a/abs2/z2 -/
def innovationsfondsMittel (beitragseinnahmenCent : Nat) : Nat := 8 * beitragseinnahmenCent + 10000000000 * 1000

/-- § 447a Abs 2 Schlussteil Satz 2: Berichtsadressaten im Rahmen der Zielsteuerung Gesundheit.
    @key 10008147/p447a/abs2/s1/satz2 -/
def innovationsfondsBericht : List String := ["Sozialministerium", "Finanzministerium"]

/-- § 447g Abs 1: Die Krankenversicherungsträger bringen die Beiträge nach dem G-ZG im Verhältnis der Versichertenzahlen des zweitvorangegangenen Jahres
    auf; Anteil als Bruch (Zähler, Nenner). Die Konferenz stellt das Verhältnis fest (Abs 1 Satz 2).
    @key 10008147/p447g/abs1/satz1
    @key 10008147/p447g/abs1/satz2 -/
def gzgAnteil (mittelCent versicherteTraeger versicherteGesamt : Nat) : Option (Nat × Nat) :=
  if versicherteTraeger ≤ versicherteGesamt ∧ 0 < versicherteGesamt then some (mittelCent * versicherteTraeger, versicherteGesamt) else none

/-- § 447g Abs 1: das Zahlenjahr.
    @key 10008147/p447g/abs1/satz1 -/
def zahlenJahr (beitragsjahr : Nat) : Nat := beitragsjahr - 2

/-- § 447g Abs 2: Die Aufbringung der Beiträge nach § 9a Abs 2 G-ZG legt die Konferenz fest.
    @key 10008147/p447g/abs2 -/
def gzg9aFestlegung : String := "Konferenz"

/-- § 447g Abs 3: Die Beiträge sind am 20. April über den Dachverband zu überweisen.
    @key 10008147/p447g/abs3/satz1 -/
def gzgStichtag (jahr : Nat) : Datum := ⟨jahr, 4, 20⟩

/-- § 447g Abs 3 Satz 2: Beim Dachverband müssen die Beträge am vorletzten Bankarbeitstag vor dem Termin eingetroffen sein; `bankfrei` sagt, welche Tage
    keine Bankarbeitstage sind.
    @key 10008147/p447g/abs3/satz2 -/
def gzgEingang (bankfrei : Datum → Bool) (jahr : Nat) : Option Datum :=
  ((List.range 19).filterMap (fun i => let d : Datum := ⟨jahr, 4, 19 - i⟩; if !bankfrei d then some d else none))[1]?

/-- § 447h Abs 1: getrennte Verwaltung des Vorsorgefonds; jährlich Erfolgsrechnung, Schlussbilanz und Geschäftsbericht.
    @key 10008147/p447h/abs1/satz1
    @key 10008147/p447h/abs1/satz2
    @key 10008147/p447h/abs1/satz3
    @key 10008147/p447h/abs1/satz4 -/
def fondsAbschlussVollstaendig (getrenntVerwaltet erfolgsrechnung schlussbilanz geschaeftsbericht : Bool) : Bool :=
  getrenntVerwaltet && erfolgsrechnung && schlussbilanz && geschaeftsbericht

/-- § 447h Abs 1a und 2: Der Finanzminister überweist jedes Jahr ab 2020 im September 4 141 253,03 Euro; dazu sonstige Einnahmen. Vor 2020 offen.
    @key 10008147/p447h/abs1a
    @key 10008147/p447h/abs2/satz1
    @key 10008147/p447h/abs2/z1
    @key 10008147/p447h/abs2/z2 -/
def vorsorgefondsMittel (jahr sonstigeCent : Nat) : Option Nat := if 2020 ≤ jahr then some (414125303 + sonstigeCent) else none

/-- § 447h Abs 3 Satz 2: mindestens 10 % der Mittel für bundesweite Maßnahmen (in Cent).
    @key 10008147/p447h/abs3/satz1
    @key 10008147/p447h/abs3/satz2 -/
def bundesweiteMassnahmenGenuegen (mittelCent bundesweitCent : Nat) : Bool := decide (mittelCent ≤ 10 * bundesweitCent)

/-- § 447h Abs 3 Satz 3: Die übrigen Mittel gehen durch Beschluss der Konferenz an die Gesundheitskasse, die Selbständigenanstalt und die BVAEB.
    @key 10008147/p447h/abs3/satz3 -/
def vorsorgefondsEmpfaenger : List String := ["ÖGK", "SVS", "BVAEB"]

/-- § 447h Abs 4 Satz 1: Der Bericht über das Vorjahr ist bis 30. Juni vorzulegen; die bundesweiten Maßnahmen sind bis 31. August zu planen.
    @key 10008147/p447h/abs4/satz1 -/
def vorsorgeBerichtBis (jahr : Nat) : Datum := ⟨jahr, 6, 30⟩

/-- § 447i Abs 1 bis 2: Zahngesundheitsfonds beim Dachverband, gespeist aus Bundesmitteln nach § 80c und sonstigen Einnahmen.
    @key 10008147/p447i/abs1/satz1
    @key 10008147/p447i/abs1/satz2
    @key 10008147/p447i/abs1/satz3
    @key 10008147/p447i/abs1/satz4
    @key 10008147/p447i/abs2/satz1
    @key 10008147/p447i/abs2/z1
    @key 10008147/p447i/abs2/z2 -/
def zahnfondsMittel (bundesmittelCent sonstigeCent : Nat) : Nat := bundesmittelCent + sonstigeCent

/-- § 447i Abs 3: 80 Millionen Euro jährlich für Kieferregulierungen für Kinder und Jugendliche, der Rest für weitere Zahnleistungen; reichen die Mittel
    nicht, ist die Aufteilung offen.
    @key 10008147/p447i/abs3/satz1
    @key 10008147/p447i/abs3/satz2 -/
def zahnfondsAufteilung (mittelCent : Nat) : Option (Nat × Nat) :=
  if 8000000000 ≤ mittelCent then some (8000000000, mittelCent - 8000000000) else none

/-- § 447i Abs 4 Satz 1 und Abs 5: Der Dachverband teilt nach den Aufwendungen für Kieferregulierungen angemessen auf; überwiesen wird halbjährlich durch
    Beschluss der Konferenz.
    @key 10008147/p447i/abs4/satz1
    @key 10008147/p447i/abs5 -/
def zahnueberweisungenGenuegen (imJahr : Nat) : Bool := decide (2 ≤ imJahr)

/-! ## Beispiele -/

/-- **Dachverband und Pensionsinstitut brauchen die Genehmigung** für eine in Abs 1 und 2 nicht erwähnte Veranlagung (§ 446 Abs 3 Satz 1); eine Anlage
    der Aufzählung mit zweifelsfreier Bonität bleibt auch für sie frei. -/
theorem asvg_vm_dachverband_genehmigung :
    let andereArt : Anlage := ⟨7, true, false, true, true, .ja, false, false⟩
    let einlage : Anlage := ⟨3, false, false, false, true, .ja, false, false⟩
    veranlagung .dachverband andereArt = .genehmigungNoetig ∧ veranlagung .pensionsinstitut andereArt = .genehmigungNoetig ∧
    veranlagung .anderer andereArt = .nichtGeregelt ∧ veranlagung .dachverband einlage = .genehmigungNoetig ∧
    veranlagung .dachverband { einlage with inEuro := true } = .frei ∧ derivat .pensionsinstitut false = .genehmigungNoetig := by
  decide

private def musterAnlage : Anlage :=
  { art := 1, verzinslich := true, emittentStaatOderKreditinstitut := true, inEuro := true, ewrSitz := true, bonitaetZweifelsfrei := .ja,
    nachrangig := false, fondsKriterien := false }

theorem asvg_vm_veranlagung_beispiele :
    veranlagung .oegk musterAnlage = .frei ∧ veranlagung .oegk { musterAnlage with art := 2 } = .frei ∧
    veranlagung .auva { musterAnlage with art := 3 } = .frei ∧ veranlagung .pva { musterAnlage with art := 4, inEuro := false, emittentStaatOderKreditinstitut := false } = .frei ∧
    veranlagung .pva { musterAnlage with art := 5, inEuro := false } = .frei ∧ veranlagung .oegk { musterAnlage with art := 5, ewrSitz := false } = .genehmigungNoetig ∧
    veranlagung .oegk { musterAnlage with inEuro := false } = .offen ∧ veranlagung .oegk { musterAnlage with art := 2, inEuro := false } = .offen ∧
    veranlagung .oegk { musterAnlage with art := 3, inEuro := false } = .genehmigungNoetig ∧
    veranlagung .anderer { musterAnlage with art := 3, inEuro := false } = .nichtGeregelt ∧
    veranlagung .oegk { musterAnlage with inEuro := false, ewrSitz := false } = .genehmigungNoetig ∧
    veranlagung .oegk { musterAnlage with art := 4, inEuro := false, emittentStaatOderKreditinstitut := true } = .offen ∧
    veranlagung .oegk { musterAnlage with art := 4, inEuro := false, emittentStaatOderKreditinstitut := false } = .frei ∧
    veranlagung .oegk { musterAnlage with inEuro := false, bonitaetZweifelsfrei := .nein } = .genehmigungNoetig ∧
    veranlagung .oegk { musterAnlage with inEuro := false, bonitaetZweifelsfrei := .offen } = .offen ∧
    veranlagung .oegk { musterAnlage with verzinslich := false } = .genehmigungNoetig ∧
    veranlagung .oegk { musterAnlage with art := 2, verzinslich := false, inEuro := false } = .genehmigungNoetig ∧
    veranlagung .oegk { musterAnlage with art := 4, verzinslich := false } = .genehmigungNoetig ∧
    veranlagung .oegk { musterAnlage with art := 3, verzinslich := false } = .frei ∧
    veranlagung .oegk { musterAnlage with art := 6, fondsKriterien := true } = .frei ∧
    veranlagung .oegk { musterAnlage with art := 6 } = .genehmigungNoetig ∧ veranlagung .oegk { musterAnlage with art := 7 } = .genehmigungNoetig ∧
    veranlagung .oegk { musterAnlage with bonitaetZweifelsfrei := .offen } = .offen ∧
    veranlagung .oegk { musterAnlage with bonitaetZweifelsfrei := .nein } = .genehmigungNoetig ∧
    veranlagung .anderer { musterAnlage with bonitaetZweifelsfrei := .nein } = .nichtGeregelt ∧
    veranlagung .oegk { musterAnlage with nachrangig := true } = .unzulaessig ∧
    vertragBindetDenTraeger true false = .nein ∧ vertragBindetDenTraeger true true = .offen ∧ vertragBindetDenTraeger false false = .offen ∧
    derivat .oegk true = .frei ∧ derivat .oegk false = .genehmigungNoetig ∧ derivat .anderer false = .nichtGeregelt ∧ genehmigungErteilt true true = true ∧ genehmigungErteilt true false = false ∧
    genehmigungErteilt false true = false ∧ veranlagungOrganisiert true true true = true ∧ veranlagungOrganisiert false true true = false ∧
    veranlagungOrganisiert true false true = false ∧ veranlagungOrganisiert true true false = false := by decide

theorem asvg_vm_genehmigung_beispiele :
    beteiligungGenehmigungNoetig ⟨2026, 4, 1⟩ true = .ja ∧ beteiligungGenehmigungNoetig ⟨2026, 4, 1⟩ false = .nein ∧
    beteiligungGenehmigungNoetig ⟨2026, 3, 31⟩ true = .offen ∧ hoechstTag 2025 = none ∧ hoechstTag 2026 = some 23100 ∧ hoechstTag 2027 = some 24700 ∧
    liegenschaftGenehmigungNoetig 2026 100000000 true = some false ∧ liegenschaftGenehmigungNoetig 2025 1 false = none ∧
    bestandGenehmigungNoetig 2026 499 23100000 120 = some false ∧ bestandGenehmigungNoetig 2026 500 23100000 120 = some true ∧
    bestandGenehmigungNoetig 2026 499 23100001 120 = some true ∧ bestandGenehmigungNoetig 2026 499 23100000 121 = some true ∧
    bestandGenehmigungNoetig 2027 499 24700000 120 = some false := by decide +kernel

theorem asvg_vm_gebarung_beispiele :
    gebarungsvorschauen 4 = true ∧ gebarungsvorschauen 3 = false ∧ planungsjahre 2027 = [2028, 2029, 2030, 2031] ∧
    abschlussVollstaendig true true true true true = true ∧ abschlussVollstaendig false true true true true = false ∧
    abschlussVollstaendig true false true true true = false ∧ abschlussVollstaendig true true false true true = false ∧
    abschlussVollstaendig true true true false true = false ∧ abschlussVollstaendig true true true true false = false ∧
    berichtsPflichten.length = 3 ∧ weisungOrdnungsgemaess true true = true ∧ weisungOrdnungsgemaess true false = false ∧
    weisungOrdnungsgemaess false true = false ∧ erfolgsrechnungRechtzeitig ⟨2027, 2, 5⟩ ⟨2027, 6, 7⟩ = .ja ∧
    erfolgsrechnungRechtzeitig ⟨2027, 2, 5⟩ ⟨2027, 6, 4⟩ = .ja ∧ erfolgsrechnungRechtzeitig ⟨2027, 2, 5⟩ ⟨2027, 6, 8⟩ = .nein := by decide +kernel

theorem asvg_vm_fonds_beispiele :
    innovationsfondsMittel 125 = 10000000001000 ∧ innovationsfondsBericht.length = 2 ∧
    gzgAnteil 1000 2 8 = some (2000, 8) ∧ gzgAnteil 1000 9 8 = none ∧ gzgAnteil 1000 0 0 = none ∧ gzgAnteil 1000 8 8 = some (8000, 8) ∧
    zahlenJahr 2027 = 2025 ∧ gzg9aFestlegung = "Konferenz" ∧ gzgStichtag 2027 = ⟨2027, 4, 20⟩ ∧
    gzgEingang (fun _ => false) 2027 = some ⟨2027, 4, 18⟩ ∧ gzgEingang (fun d => d.tag == 18 || d.tag == 17) 2027 = some ⟨2027, 4, 16⟩ ∧
    gzgEingang (fun _ => true) 2027 = none ∧
    gzgEingang (fun d => decide (2 < d.tag)) 2027 = some ⟨2027, 4, 1⟩ ∧ gzgEingang (fun d => decide (1 < d.tag)) 2027 = none ∧
    gzgAnteil 1000 1 1 = some (1000, 1) ∧
    fondsAbschlussVollstaendig true true true true = true ∧ fondsAbschlussVollstaendig false true true true = false ∧
    fondsAbschlussVollstaendig true false true true = false ∧ fondsAbschlussVollstaendig true true false true = false ∧
    fondsAbschlussVollstaendig true true true false = false ∧
    vorsorgefondsMittel 2020 0 = some 414125303 ∧ vorsorgefondsMittel 2019 0 = none ∧ vorsorgefondsMittel 2027 100 = some 414125403 ∧
    bundesweiteMassnahmenGenuegen 1000 100 = true ∧ bundesweiteMassnahmenGenuegen 1000 99 = false ∧
    vorsorgefondsEmpfaenger.length = 3 ∧ vorsorgeBerichtBis 2028 = ⟨2028, 6, 30⟩ ∧ zahnfondsMittel 3 4 = 7 ∧
    zahnfondsAufteilung 8000000000 = some (8000000000, 0) ∧ zahnfondsAufteilung 7999999999 = none ∧
    zahnfondsAufteilung 9000000000 = some (8000000000, 1000000000) ∧
    zahnueberweisungenGenuegen 2 = true ∧ zahnueberweisungenGenuegen 1 = false := by decide +kernel

end AustrianLawLean.ASVG.Vermoegen446
