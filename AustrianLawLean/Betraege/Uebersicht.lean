import AustrianLawLean.KOVG.Rehabilitation
import AustrianLawLean.ASVG.Heilbehelfe137
import AustrianLawLean.ASVG.RehaKur154a
import AustrianLawLean.HG.Beitrag
import AustrianLawLean.HGG.Bezuege
import AustrianLawLean.BgldSHG.Anspruch
import AustrianLawLean.UG.Studienbeitrag
import AustrianLawLean.KFG.Zulassungskosten
import AustrianLawLean.KFG.Autoimport
import AustrianLawLean.KFG.Einzelgenehmigung
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ASVG.Entgelt49
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASVG.Pensionsanpassung2027
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.ASVG.RezeptgebuehrAufwertung
import AustrianLawLean.ASVG.Schutzfrist122
import AustrianLawLean.ASVG.Wochengeld
import AustrianLawLean.AZG.Teilzeit19d
import AustrianLawLean.BPGG.Angehoerigenbonus
import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.EStG.Kinderzuschlag
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.FLAG.Dienstgeberbeitrag
import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.FLAG.Mehrkindzuschlag
import AustrianLawLean.FLAG.Lehrlingsfahrten
import AustrianLawLean.FLAG.Schulfahrtbeihilfe
import AustrianLawLean.FLAG.Schuelerfreifahrt
import AustrianLawLean.FSGGV.AerzteKosten22
import AustrianLawLean.FSGPV.Pruefungsgebuehr15
import AustrianLawLean.FSGDV.Codes2
import AustrianLawLean.FSGDV.Verkehrscoaching14
import AustrianLawLean.FamZeitbG.Hoehe
import AustrianLawLean.GebG.Reisedokumente
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.VVG.Zwangsmittel
import AustrianLawLean.FeZGV.Hoehe
import AustrianLawLean.SbgSHG.Heim
import AustrianLawLean.SchBG.Hoehe

/-!
# Übersicht: Beträge des Jahres 2026 und 2027

Grundlage der Seite `site/betraege.md`. Das Modul rechnet nichts neu: Jede Zeile der Tabellen ist der
Aufruf einer Funktion oder Konstante eines Fachmoduls, und je Zeile hält ein Satz (`zeile…`) die Werte für
2026 und 2027 in Cent fest. Die Quellen (Paragrafen, Verordnungen und ihre Dokumentnummern) stehen in den
Fachmodulen. Eine leere Liste heißt: am 1. Jänner 2027 noch nicht kundgemacht. Stichtag der jährlich
wechselnden Werte ist der 1. Juli des Jahres.

Warum 2027 bei manchen Zeilen wie 2026 ist:
* Familienbeihilfe, Mehrkindzuschlag, Kinderabsetzbetrag, Kinderbetreuungsgeld und Familienzeitbonus:
  Die jährliche Anpassung ist für 2026 bis 2028 ausgesetzt (§ 55 Abs 68 FLAG, § 124b Z 475 EStG, § 51
  Abs 1 KBGG, § 12 Abs 10 FamZeitbG).
* Geringfügigkeitsgrenze: § 824 Abs 2a ASVG.
* Familienbonus Plus, Pendlereuro, Passgebühren, ORF-Beitrag, Zwangsgeld nach § 5 VVG: keine Änderung
  kundgemacht; der Familienbonus und der Pendlereuro werden nicht jährlich angepasst.

Die Fachfunktionen mit Jahr (`…ImJahr…`) geben für Jahre außerhalb des belegten Zeitraums `none`: Die Zeile
»unverändert« folgt aus den zwei Aufrufen mit 2026 und 2027.

Die Schülerbeihilfen gelten je Schuljahr: `j2026` ist das Schuljahr, das am 1. September 2026 beginnt.

Die Pensionserhöhung 2027 steht in `ASVG.Pensionsanpassung2027`.

## Annahmen

Die Höchstbeitragsgrundlage je Monat ist die eines vollen Monats mit 30 Tagen (§ 45 Abs 1 Satz 3 ASVG).
`sehrViel` ist ein Eingabewert weit über jeder Grenze; er macht die Höchstbeträge der Fachfunktionen
sichtbar.

## Mutationstest

`tools/mutiere.py` (26. Dezember 2026): Überlebende Mutanten sind gleichwertig: Sie rufen dieselbe
Fachfunktion für ein anderes Jahr, einen anderen Tag oder ein anderes Alter derselben Stufe auf, wo der Wert
gleich ist (Aussetzung der Anpassung 2026 bis 2028), oder ändern `sehrViel` um einen Cent. Sätze ohne
brechenden Mutanten sind Zeilen, deren Definition eine Konstante eines Fachmoduls nur weiterreicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Jahreswerte 2026 und 2027 aus den Fachmodulen (ASVG, BPGG, EStG, EO, FLAG, KBGG, GebG, BStMG, ORF) | `zeileHoechstbeitragsgrundlage`, `zeileRichtsatzAlleinstehend`, `zeileExistenzminimumOhneSonderzahlung`

namespace AustrianLawLean.Betraege.Uebersicht

open AustrianLawLean
open AustrianLawLean.ASVG.Beitragsgrundlage
open AustrianLawLean.EO.Existenzminimum (allgemeinerGrundbetrag unterhaltsgrundbetrag hoechstgrundlage richtsatz2026 richtsatz2027)

/-- Die zwei Jahre der Übersicht. -/
inductive Jahr where
  | j2026
  | j2027
  deriving DecidableEq, Repr

/-- Dienstgeberbeitrag (§ 41 Abs 4 letzter Satz FLAG der Vorfassung): die Lohnsumme eines Monats, bis zu der abgezogen wird, und der
    Abzug, in Cent. 2027 ist der Abzug abgeschafft (die leere Liste steht hier für „entfällt“, nicht für „nicht kundgemacht“). -/
def dienstgeberFreibetrag : Jahr → List Nat
  | .j2026 => [146000, 146000 - FLAG.Dienstgeberbeitrag.grundlage 2026 146000]
  | .j2027 => []

/-- Schadenersatz bei unterbliebener Information über eine Stelle mit mehr Stunden (§ 19d Abs 2b AZG), in Cent. -/
def teilzeitStellen : Jahr → List Nat
  | j => match AZG.Teilzeit19d.schadenersatz ⟨match j with | .j2026 => 2026 | .j2027 => 2027, 1, 1⟩ AZG.Dienstplan19b.muster 1 false with
    | .cent c => [c]
    | .offen => []

/-- Ein Betrag weit über jeder Grenze, in Cent (10 Millionen Euro). -/
def sehrViel : Entgelt := { laufend := 1000000000 }

/-- Geringfügigkeitsgrenze je Monat, in Cent. -/
def geringfuegigkeit : Jahr → List Nat
  | .j2026 => [ASVG.Pflichtversicherung.grenze2026]
  | .j2027 => [ASVG.Pflichtversicherung.grenze2027]

/-- Höchstbeitragsgrundlage für laufendes Entgelt je vollem Monat (30 Tage), in Cent. -/
def hoechstbeitragsgrundlage : Jahr → List Nat
  | .j2026 => [beitragsgrundlageMonat hbgTag2026 sehrViel]
  | .j2027 => [beitragsgrundlageMonat hbgTag2027 sehrViel]

/-- Rezeptgebühr je Packung, in Cent. -/
def rezeptgebuehr : Jahr → List Nat
  | .j2026 => (ASVG.RezeptgebuehrAufwertung.kundgemacht 2026).toList
  | .j2027 => (ASVG.RezeptgebuehrAufwertung.kundgemacht 2027).toList

/-- Wochengeld je Tag für Selbstversicherte nach § 19a ASVG, in Cent. -/
def wochengeldSelbstversichert : Jahr → List Nat
  | .j2026 => [ASVG.Wochengeld.selbstversichertTag2026]
  | .j2027 => [ASVG.Wochengeld.selbstversichertTag2027]

/-- Beitrag je Monat zur Selbstversicherung bei geringfügiger Beschäftigung, in Cent. -/
def selbstversicherung : Jahr → List Nat
  | .j2026 => [ASVG.Pflichtversicherung.selbstversicherungBeitrag2026]
  | .j2027 => [ASVG.Pflichtversicherung.selbstversicherungBeitrag2027]

/-- Service-Entgelt für die e-card, das ab 1. Jänner des Jahres gilt, in Cent. -/
def serviceEntgelt : Jahr → List Nat
  | .j2026 => (ASVG.RezeptgebuehrAufwertung.serviceEntgeltCent 2026).toList
  | .j2027 => (ASVG.RezeptgebuehrAufwertung.serviceEntgeltCent 2027).toList

/-- Mindest-Kostenanteil bei Heilbehelfen und bei Brillen (§ 137 Abs 2 und 2a ASVG), in Cent: erst Heilbehelfe (20 % der
    Höchstbeitragsgrundlage), dann Brillen (60 %). -/
def selbstbehaltBehelfe : Jahr → List Nat
  | .j2026 => (ASVG.Heilbehelfe137.anteil 20 2026).toList ++ (ASVG.Heilbehelfe137.anteil 60 2026).toList
  | .j2027 => (ASVG.Heilbehelfe137.anteil 20 2027).toList ++ (ASVG.Heilbehelfe137.anteil 60 2027).toList

theorem zeileSelbstbehaltBehelfe : selbstbehaltBehelfe .j2026 = [4620, 13860] ∧ selbstbehaltBehelfe .j2027 = [4940, 14820] := by decide

/-- Zuzahlung je Verpflegstag bei Rehabilitation (§ 154a Abs 7 ASVG), niedrigste und höchste Stufe, in Cent. -/
def rehaZuzahlung : Jahr → List Nat
  | .j2026 => (ASVG.RehaKur154a.zuzahlungTag 2026 1).toList ++ (ASVG.RehaKur154a.zuzahlungTag 2026 3).toList
  | .j2027 => (ASVG.RehaKur154a.zuzahlungTag 2027 1).toList ++ (ASVG.RehaKur154a.zuzahlungTag 2027 3).toList

theorem zeileRehaZuzahlung : rehaZuzahlung .j2026 = [1106, 2687] ∧ rehaZuzahlung .j2027 = [1157, 2811] := by decide

/-- Höchstzuschüsse der Kriegsopferversorgung (§§ 22a, 22b KOVG), ohne Rechtsanspruch: Lenkerberechtigung, Wohnungsadaptierung,
Gründung, in Cent. -/
def kovgZuschuss : Jahr → List Nat
  | _ => [(KOVG.Rehabilitation.hoechstbetragCent .lenkerberechtigung).getD 0,
      (KOVG.Rehabilitation.hoechstbetragCent .wohnung).getD 0, (KOVG.Rehabilitation.hoechstbetragCent .gruendung).getD 0]

theorem zeileKovgZuschuss : kovgZuschuss .j2026 = [50871, 1090093, 726728] ∧ kovgZuschuss .j2027 = [50871, 1090093, 726728] := by decide

/-- Essensgutschein (§ 49 Abs 3 Z 12 ASVG), in Cent je Arbeitstag: erst Gaststätte, dann Lebensmittel. -/
def essensgutschein : Jahr → List Nat
  | _ => [(ASVG.Entgelt49.freierBetrag ⟨2026, 1, 1⟩ (.gutscheinGaststaette 100000)).getD 0,
      (ASVG.Entgelt49.freierBetrag ⟨2026, 1, 1⟩ (.gutscheinLebensmittel 100000)).getD 0]

theorem zeileEssensgutschein : essensgutschein .j2026 = [800, 200] ∧ essensgutschein .j2027 = [800, 200] := by decide

/-- Betriebsveranstaltung, Sachzuwendungen dabei und zum Jubiläum (§ 49 Abs 3 Z 17 ASVG), in Cent im Jahr. -/
def betriebsveranstaltung : Jahr → List Nat
  | _ => [(ASVG.Entgelt49.freierBetrag ⟨2026, 1, 1⟩ (.veranstaltung 1000000)).getD 0,
      (ASVG.Entgelt49.freierBetrag ⟨2026, 1, 1⟩ (.sachzuwendung 1000000)).getD 0,
      (ASVG.Entgelt49.freierBetrag ⟨2026, 1, 1⟩ (.jubilaeumsSachzuwendung 1000000)).getD 0]

theorem zeileBetriebsveranstaltung : betriebsveranstaltung .j2026 = [36500, 18600, 18600] ∧ betriebsveranstaltung .j2027 = [36500, 18600, 18600] := by decide

/-- Zuverdienstgrenze im Monat für den Schutz nach dem Ende eines von mehreren Arbeitsverhältnissen (§ 122 Abs 4 ASVG), in Cent. -/
def zuverdienstSchutzfrist : Jahr → List Nat
  | .j2026 => (ASVG.Schutzfrist122.zuverdienstgrenze 2026).toList
  | .j2027 => (ASVG.Schutzfrist122.zuverdienstgrenze 2027).toList

/-- Familienbeihilfe je Kind und Monat: unter 3, ab 3, ab 10, ab 19 Jahren, in Cent. -/
def familienbeihilfe : Jahr → List Nat
  | .j2026 => [0, 3, 10, 19].filterMap (FLAG.Familienbeihilfe.grundbetragImJahrCent 2026)
  | .j2027 => [0, 3, 10, 19].filterMap (FLAG.Familienbeihilfe.grundbetragImJahrCent 2027)

/-- Kinderabsetzbetrag je Kind und Monat, in Cent. -/
def kinderabsetzbetrag : Jahr → List Nat
  | .j2026 => (EStG.Absetzbetraege.kabMonatCent 2026).toList
  | .j2027 => (EStG.Absetzbetraege.kabMonatCent 2027).toList

/-- Zuschlag im August je Kind von 6 bis 15 Jahren, in Cent. -/
def schulstartgeld : Jahr → List Nat
  | .j2026 => (FLAG.Familienbeihilfe.augustzuschlagImJahrCent 2026).toList
  | .j2027 => (FLAG.Familienbeihilfe.augustzuschlagImJahrCent 2027).toList

/-- Zuschlag zur Familienbeihilfe bei erheblicher Behinderung je Kind und Monat, in Cent. -/
def behinderungszuschlag : Jahr → List Nat
  | .j2026 => (FLAG.Familienbeihilfe.behinderungszuschlagImJahrCent 2026).toList
  | .j2027 => (FLAG.Familienbeihilfe.behinderungszuschlagImJahrCent 2027).toList

/-- Mehrkindzuschlag je Monat für das dritte und jedes weitere Kind, in Cent. -/
def mehrkindzuschlag : Jahr → List Nat
  | .j2026 => (FLAG.Mehrkindzuschlag.betragCent ⟨2026, 7, 1⟩).toList
  | .j2027 => (FLAG.Mehrkindzuschlag.betragCent ⟨2027, 7, 1⟩).toList

/-- Kinderbetreuungsgeld-Konto je Tag bei 365 Tagen Bezug, in Cent. -/
def kinderbetreuungsgeldKonto : Jahr → List Nat
  | .j2026 => (KBGG.Kinderbetreuungsgeld.kontoTagesbetrag365ImJahrCent 2026).toList
  | .j2027 => (KBGG.Kinderbetreuungsgeld.kontoTagesbetrag365ImJahrCent 2027).toList

/-- Einkommensabhängiges Kinderbetreuungsgeld: höchster Tagesbetrag, in Cent. -/
def kinderbetreuungsgeldEinkommen : Jahr → List Nat
  | .j2026 => (KBGG.Kinderbetreuungsgeld.eaeTagesbetragImJahrCent 2026 sehrViel.laufend).toList
  | .j2027 => (KBGG.Kinderbetreuungsgeld.eaeTagesbetragImJahrCent 2027 sehrViel.laufend).toList

/-- Eigenes zu versteuerndes Einkommen eines Kindes oder einer Vollwaise im Kalenderjahr, bis zu dem die Familienbeihilfe
    ungekürzt bleibt (§ 5 Abs 1, § 6 Abs 3 FLAG), in Cent; 2027 gleich, weil die Anpassung ausgesetzt ist (§ 55 Abs 68 FLAG). -/
def familienbeihilfeEinkommensgrenze : Jahr → List Nat
  | _ => [100 * FLAG.Familienbeihilfe.einkommensgrenzeEuro]

/-- Familienzeitbonus je Tag, in Cent. -/
def familienzeitbonus : Jahr → List Nat
  | .j2026 => (FamZeitbG.Hoehe.tagesbetrag true 2026).toList
  | .j2027 => (FamZeitbG.Hoehe.tagesbetrag true 2027).toList

/-- Schulbeihilfe je Schuljahr, das im genannten Jahr beginnt: Grundbetrag in Cent. -/
def schulbeihilfe : Jahr → List Nat
  | .j2026 => ((SchBG.Hoehe.betraegeFuerSchuljahr 2026).map (·.grundSchul * 100)).toList
  | .j2027 => ((SchBG.Hoehe.betraegeFuerSchuljahr 2027).map (·.grundSchul * 100)).toList

/-- Eigenanteil für die Freifahrt von Schülern und Lehrlingen im Schuljahr oder Lehrjahr, in Cent; für 2026 ab dem Schuljahr 2026/27. -/
def freifahrtEigenanteil : Jahr → List Nat
  | .j2026 | .j2027 => [FLAG.Schuelerfreifahrt.eigenanteilCent]

/-- Schulfahrtbeihilfe je Monat bei fünf Schultagen in der Woche: bis 10 km, darüber, in Cent; für 2026 im November. -/
def schulfahrtbeihilfe : Jahr → List Nat
  | .j2026 => [10000, 10001].filterMap (FLAG.Schulfahrtbeihilfe.pauschbetragCent ⟨2026, 11, 1⟩ · 5)
  | .j2027 => [10000, 10001].filterMap (FLAG.Schulfahrtbeihilfe.pauschbetragCent ⟨2027, 11, 1⟩ · 5)

/-- Fahrtenbeihilfe für Lehrlinge je Monat ab drei Fahrten in der Woche: bis 10 km, darüber, in Cent. -/
def lehrlingsfahrten : Jahr → List Nat
  | .j2026 => [10000, 10001].filterMap (FLAG.Lehrlingsfahrten.lehrbetriebCent ⟨2026, 7, 1⟩ · 3)
  | .j2027 => [10000, 10001].filterMap (FLAG.Lehrlingsfahrten.lehrbetriebCent ⟨2027, 7, 1⟩ · 3)

/-- Studienbeitrag je Semester an Pädagogischen Hochschulen und Universitäten in Cent: der Regelbetrag und der Betrag für Studierende aus
    Drittstaaten mit Aufenthaltsberechtigung für Studierende (§ 69 HG, § 91 UG). -/
def studienbeitrag : Jahr → List Nat
  | _ => [HG.Beitrag.beitragCent, HG.Beitrag.beitragDrittstaatCent]

/-- **Satz:** An der Universität gelten dieselben Beträge wie an der Pädagogischen Hochschule. -/
theorem studienbeitrag_universitaet_wie_hochschule :
    UG.Studienbeitrag.beitragStandardCent = HG.Beitrag.beitragCent ∧
    UG.Studienbeitrag.beitragDrittstaatCent = HG.Beitrag.beitragDrittstaatCent := by decide

/-- Heimbeihilfe je Schuljahr, das im genannten Jahr beginnt: Grundbetrag in Cent. -/
def heimbeihilfe : Jahr → List Nat
  | .j2026 => ((SchBG.Hoehe.betraegeFuerSchuljahr 2026).map (·.grundHeim * 100)).toList
  | .j2027 => ((SchBG.Hoehe.betraegeFuerSchuljahr 2027).map (·.grundHeim * 100)).toList

/-- Grundwehrdienst, Monatsbezug ohne Prämien in Cent (§§ 3, 5 HGG 2001) für alle, die bis 2026 erstmals für tauglich befunden
    wurden (§ 61 Abs 21). 2027: unverändert nach BGBl. II Nr. 220/2026, das bis 31. Juli 2027 gilt. -/
def grundwehrdienst : Jahr → List Nat
  | .j2026 => (HGG.Bezuege.monatsbezug ⟨2026, 3, 2⟩ HGG.Bezuege.feststellung2026 false .keine).toList
  | .j2027 => (HGG.Bezuege.monatsbezug ⟨2026, 3, 2⟩ HGG.Bezuege.feststellung2026 false .keine).toList

/-- Ausgleichszulagenrichtsatz je Monat, alleinstehend, in Cent. -/
def richtsatzAlleinstehend : Jahr → List Nat
  | .j2026 => [richtsatzAlleinstehend2026]
  | .j2027 => [richtsatzAlleinstehend2027]

/-- Richtsatz je Monat für Paare im gemeinsamen Haushalt, in Cent. -/
def richtsatzPaar : Jahr → List Nat
  | .j2026 => [richtsatzPaar2026]
  | .j2027 => [richtsatzPaar2027]

/-- Erhöhung des Richtsatzes je Kind und Monat, in Cent. -/
def richtsatzKind : Jahr → List Nat
  | .j2026 => [richtsatzKind2026]
  | .j2027 => [richtsatzKind2027]

/-- Anteilspension (§ 254 Abs 7 ASVG): Gesamteinkommen aus Pension und Erwerb im Monat, bis zu dem nichts angerechnet wird, in Cent. -/
def anteilspensionFrei : Jahr → List Nat
  | .j2026 => (ASVG.Invaliditaetspension254.grenzen 2026).toList.map (·.erste)
  | .j2027 => (ASVG.Invaliditaetspension254.grenzen 2027).toList.map (·.erste)

/-- Pflegegeld Stufe 1 je Monat, in Cent. -/
def pflegegeldStufe1 : Jahr → List Nat
  | .j2026 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2026 .s1]
  | .j2027 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2027 .s1]

/-- Pflegegeld Stufe 2 je Monat, in Cent. -/
def pflegegeldStufe2 : Jahr → List Nat
  | .j2026 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2026 .s2]
  | .j2027 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2027 .s2]

/-- Pflegegeld Stufe 3 je Monat, in Cent. -/
def pflegegeldStufe3 : Jahr → List Nat
  | .j2026 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2026 .s3]
  | .j2027 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2027 .s3]

/-- Pflegegeld Stufe 4 je Monat, in Cent. -/
def pflegegeldStufe4 : Jahr → List Nat
  | .j2026 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2026 .s4]
  | .j2027 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2027 .s4]

/-- Pflegegeld Stufe 5 je Monat, in Cent. -/
def pflegegeldStufe5 : Jahr → List Nat
  | .j2026 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2026 .s5]
  | .j2027 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2027 .s5]

/-- Pflegegeld Stufe 6 je Monat, in Cent. -/
def pflegegeldStufe6 : Jahr → List Nat
  | .j2026 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2026 .s6]
  | .j2027 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2027 .s6]

/-- Pflegegeld Stufe 7 je Monat, in Cent. -/
def pflegegeldStufe7 : Jahr → List Nat
  | .j2026 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2026 .s7]
  | .j2027 => [BPGG.Pflegegeld.betrag BPGG.Pflegegeld.betraege2027 .s7]

/-- Angehörigenbonus je Monat, in Cent. -/
def angehoerigenbonus : Jahr → List Nat
  | .j2026 => (BPGG.Angehoerigenbonus.bonusBetrag 2026).toList
  | .j2027 => (BPGG.Angehoerigenbonus.bonusBetrag 2027).toList

/-- Salzburg: Geld für persönliche Bedürfnisse im Heim je Monat und in den Sonderzahlungsmonaten, in Cent (§ 2 der Verordnung
    ‚Einsatz der eigenen Mittel‘; die Richtsätze aus LGBl Nr. 124/2025 und 124/2026). -/
def heimgeldSalzburg : Jahr → List Nat
  | .j2026 => (SbgSHG.Heim.heimgeld ⟨2026, 1, 1⟩ 122989 3 0 0).toList ++ (SbgSHG.Heim.heimgeld ⟨2026, 3, 1⟩ 122989 3 0 0).toList
  | .j2027 => (SbgSHG.Heim.heimgeld ⟨2027, 1, 1⟩ 127048 3 0 0).toList ++ (SbgSHG.Heim.heimgeld ⟨2027, 3, 1⟩ 127048 3 0 0).toList

/-- Einkommensteuer: Stufengrenze 1 des Jahreseinkommens (bis hierher 0 %), in Cent. -/
def tarifgrenze1 : Jahr → List Nat
  | .j2026 => [100 * EStG.Tarif.tarif2026.g1]
  | .j2027 => [100 * EStG.Tarif.tarif2027.g1]

/-- Einkommensteuer: Stufengrenze 2 des Jahreseinkommens (bis hierher 20 %), in Cent. -/
def tarifgrenze2 : Jahr → List Nat
  | .j2026 => [100 * EStG.Tarif.tarif2026.g2]
  | .j2027 => [100 * EStG.Tarif.tarif2027.g2]

/-- Einkommensteuer: Stufengrenze 3 des Jahreseinkommens (bis hierher 30 %), in Cent. -/
def tarifgrenze3 : Jahr → List Nat
  | .j2026 => [100 * EStG.Tarif.tarif2026.g3]
  | .j2027 => [100 * EStG.Tarif.tarif2027.g3]

/-- Einkommensteuer: Stufengrenze 4 des Jahreseinkommens (bis hierher 40 %), in Cent. -/
def tarifgrenze4 : Jahr → List Nat
  | .j2026 => [100 * EStG.Tarif.tarif2026.g4]
  | .j2027 => [100 * EStG.Tarif.tarif2027.g4]

/-- Einkommensteuer: Stufengrenze 5 des Jahreseinkommens (bis hierher 48 %), in Cent. -/
def tarifgrenze5 : Jahr → List Nat
  | .j2026 => [100 * EStG.Tarif.tarif2026.g5]
  | .j2027 => [100 * EStG.Tarif.tarif2027.g5]

/-- Verkehrsabsetzbetrag je Jahr, in Cent. -/
def verkehrsabsetzbetrag : Jahr → List Nat
  | .j2026 => [100 * EStG.Absetzbetraege.betraege2026.vab]
  | .j2027 => [100 * EStG.Absetzbetraege.betraege2027.vab]

/-- Alleinverdiener- und Alleinerzieherabsetzbetrag je Jahr bei einem Kind, in Cent. -/
def alleinverdiener : Jahr → List Nat
  | .j2026 => [100 * EStG.Absetzbetraege.betraege2026.avab1]
  | .j2027 => [100 * EStG.Absetzbetraege.betraege2027.avab1]

/-- Pensionistenabsetzbetrag je Jahr: gewöhnlich, erhöht, in Cent (jeweils der Höchstbetrag vor dem Einschleifen). -/
def pensionistenabsetzbetrag : Jahr → List Nat
  | .j2026 => [100 * EStG.Absetzbetraege.betraege2026.pab, 100 * EStG.Absetzbetraege.betraege2026.pabErhoeht]
  | .j2027 => [100 * EStG.Absetzbetraege.betraege2027.pab, 100 * EStG.Absetzbetraege.betraege2027.pabErhoeht]

/-- Pendlereuro je Kilometer einfacher Strecke und Jahr, in Cent. -/
def pendlereuro : Jahr → List Nat
  | .j2026 => (EStG.Absetzbetraege.pendlereuroImJahrCent 2026 true true 1).toList
  | .j2027 => (EStG.Absetzbetraege.pendlereuroImJahrCent 2027 true true 1).toList

/-- Familienbonus Plus je Kind und Monat: bis 18, ab 18, in Cent. -/
def familienbonus : Jahr → List Nat
  | .j2026 => [false, true].filterMap (EStG.Absetzbetraege.fbpMonatImJahrCent 2026)
  | .j2027 => [false, true].filterMap (EStG.Absetzbetraege.fbpMonatImJahrCent 2027)

/-- Kinderzuschlag je Kind und Monat (Juli des Jahres), in Cent. -/
def kinderzuschlag : Jahr → List Nat
  | .j2026 => (EStG.Kinderzuschlag.kinderzuschlagBetrag 2026 7).toList
  | .j2027 => (EStG.Kinderzuschlag.kinderzuschlagBetrag 2027 7).toList

/-- Unpfändbarer Grundbetrag je Monat für Personen mit Urlaubs- und Weihnachtsgeld, in Cent. -/
def existenzminimumMitSonderzahlung : Jahr → List Nat
  | .j2026 => [allgemeinerGrundbetrag richtsatz2026 true]
  | .j2027 => [allgemeinerGrundbetrag richtsatz2027 true]

/-- Unpfändbarer Grundbetrag je Monat ohne Sonderzahlungen, in Cent. -/
def existenzminimumOhneSonderzahlung : Jahr → List Nat
  | .j2026 => [allgemeinerGrundbetrag richtsatz2026 false]
  | .j2027 => [allgemeinerGrundbetrag richtsatz2027 false]

/-- Zuschlag zum unpfändbaren Grundbetrag je unterhaltsberechtigter Person und Monat, in Cent. -/
def unterhaltsZuschlag : Jahr → List Nat
  | .j2026 => [unterhaltsgrundbetrag richtsatz2026 1]
  | .j2027 => [unterhaltsgrundbetrag richtsatz2027 1]

/-- Höchstberechnungsgrundlage je Monat, in Cent. -/
def hoechstberechnungsgrundlage : Jahr → List Nat
  | .j2026 => [hoechstgrundlage 2000 richtsatz2026]
  | .j2027 => [hoechstgrundlage 2000 richtsatz2027]

/-- Jahresvignette für Pkw, in Cent. -/
def vignettePkwJahr : Jahr → List Nat
  | .j2026 => [BStMG.Vignette.preis BStMG.Vignette.preise2025 .mehrspurig .jahres]
  | .j2027 => [BStMG.Vignette.preis BStMG.Vignette.preise2027 .mehrspurig .jahres]

/-- Jahresvignette für Motorräder, in Cent. -/
def vignetteMotorradJahr : Jahr → List Nat
  | .j2026 => [BStMG.Vignette.preis BStMG.Vignette.preise2025 .einspurig .jahres]
  | .j2027 => [BStMG.Vignette.preis BStMG.Vignette.preise2027 .einspurig .jahres]

/-- Zehntagesvignette für Pkw, in Cent. -/
def vignettePkwZehnTage : Jahr → List Nat
  | .j2026 => [BStMG.Vignette.preis BStMG.Vignette.preise2025 .mehrspurig .zehntages]
  | .j2027 => [BStMG.Vignette.preis BStMG.Vignette.preise2027 .mehrspurig .zehntages]

/-- Eintagesvignette für Pkw, in Cent. -/
def vignettePkwEinTag : Jahr → List Nat
  | .j2026 => [BStMG.Vignette.preis BStMG.Vignette.preise2025 .mehrspurig .eintages]
  | .j2027 => [BStMG.Vignette.preis BStMG.Vignette.preise2027 .mehrspurig .eintages]

/-- Zulassung eines Autos: höchster Kostenersatz der Zulassungsstelle, in Cent. Er ändert sich mit einer Kundmachung während des Jahres. -/
def zulassungKostenersatz : Jahr → List Nat
  | .j2026 => (KFG.Zulassungskosten.kostenersatzCent .zulassung ⟨2026, 12, 27⟩).toList
  | .j2027 => []

/-- Auto aus einem anderen EU-Staat: höchster Kostenersatz des Vertreters für die Eintragung in die Genehmigungsdatenbank, in Cent. Er steht fest im Gesetz. -/
def importEintragung : Jahr → List Nat
  | .j2026 | .j2027 => [KFG.Autoimport.entgeltHoechstensCent]

/-- Einzelnes Fahrzeug einer auslaufenden Serie: Verwaltungsabgabe beim Landeshauptmann, in Cent. Sie steht fest im Gesetz. -/
def auslaufmodellAusnahme : Jahr → List Nat
  | .j2026 | .j2027 => [100 * KFG.Einzelgenehmigung.abgabeEuro .landeshauptmann 1]

/-- Reisepass: Gebühr ab 12 Jahren, unter 12 Jahren, in Cent. -/
def reisepass : Jahr → List Nat
  | .j2026 => [GebG.Reisedokumente.Dokument.reisepass .normal false, .reisepass .normal true].filterMap (GebG.Reisedokumente.gebuehrImJahrCent 2026)
  | .j2027 => [GebG.Reisedokumente.Dokument.reisepass .normal false, .reisepass .normal true].filterMap (GebG.Reisedokumente.gebuehrImJahrCent 2027)

/-- Personalausweis: Gebühr ab 16 Jahren, unter 16 Jahren, in Cent. -/
def personalausweis : Jahr → List Nat
  | .j2026 => [GebG.Reisedokumente.Dokument.personalausweis false, .personalausweis true].filterMap (GebG.Reisedokumente.gebuehrImJahrCent 2026)
  | .j2027 => [GebG.Reisedokumente.Dokument.personalausweis false, .personalausweis true].filterMap (GebG.Reisedokumente.gebuehrImJahrCent 2027)

/-- ORF-Beitrag je Monat, in Cent. -/
def orfBeitrag : Jahr → List Nat
  | .j2026 => (ORFBeitrG.Beitragspflicht.beitragMonatImJahr 2026).toList
  | .j2027 => (ORFBeitrG.Beitragspflicht.beitragMonatImJahr 2027).toList

/-- Zuschuss zum Fernsprechentgelt je Monat (§ 1 FeZGV), in Cent; seit 2017 unverändert. -/
def telefonzuschuss : Jahr → List Nat
  | .j2026 => [FeZGV.monatlichCent]
  | .j2027 => [FeZGV.monatlichCent]

/-- Ärztliches Gutachten für den Führerschein beim sachverständigen Arzt (§ 23 Abs 1 FSG-GV): Gruppe 1 und Gruppe 2, in Cent. -/
def fuehrerscheinGutachten : Jahr → List Nat
  | .j2026 => [FSGGV.Eignung.Gruppe.eins, .zwei].filterMap (FSGGV.AerzteKosten22.honorarArzt ⟨2026, 7, 1⟩ · false false)
  | .j2027 => [FSGGV.Eignung.Gruppe.eins, .zwei].filterMap (FSGGV.AerzteKosten22.honorarArzt ⟨2027, 7, 1⟩ · false false)

/-- Volle verkehrspsychologische Untersuchung ohne Umsatzsteuer (§ 23 Abs 3 FSG-GV), in Cent. -/
def verkehrspsychologie : Jahr → List Nat
  | .j2026 => (FSGGV.AerzteKosten22.kostenPsychologie ⟨2026, 7, 1⟩ .voll).toList
  | .j2027 => (FSGGV.AerzteKosten22.kostenPsychologie ⟨2027, 7, 1⟩ .voll).toList

/-- Prüfungsgebühr der Behörde für den Führerschein (§ 15 Abs 1 FSG-PV): Theorie je Modul, praktisch Auto und Motorrad, Lkw und Bus, Lkw und Bus mit Grundqualifikation, in Cent. -/
def fuehrerscheinPruefung : Jahr → List Nat
  | .j2026 => [FSGPV.Pruefungsgebuehr15.Tarif.theorie, .pkw, .lkwBus, .grundqualifikation].filterMap (FSGPV.Pruefungsgebuehr15.tarifCent ⟨2026, 7, 1⟩)
  | .j2027 => [FSGPV.Pruefungsgebuehr15.Tarif.theorie, .pkw, .lkwBus, .grundqualifikation].filterMap (FSGPV.Pruefungsgebuehr15.tarifCent ⟨2027, 7, 1⟩)

/-- Kostenbeitrag an die Behörde bei Verlängerung der Lenkberechtigung (§ 4 FSG-DV), in Cent. -/
def fuehrerscheinVerlaengerung : Jahr → List Nat
  | .j2026 => (FSGDV.Codes2.kostenbeitragCent ⟨2026, 7, 1⟩ true false).toList
  | .j2027 => (FSGDV.Codes2.kostenbeitragCent ⟨2027, 7, 1⟩ true false).toList

/-- Höchstbetrag eines Zwangsgelds je Fall (§ 5 Abs 3 VVG), in Cent. -/
def zwangsgeld : Jahr → List Nat
  | .j2026 => (VVG.Zwangsmittel.zwangsgeldHoechstCent ⟨2026, 7, 1⟩).toList
  | .j2027 => (VVG.Zwangsmittel.zwangsgeldHoechstCent ⟨2027, 7, 1⟩).toList

/-- Gebühr je Kurseinheit beim Verkehrscoaching (§ 15 Abs 6 FSG-DV): Gruppe und Einzelkurs, in Cent. -/
def verkehrscoaching : Jahr → List Nat
  | .j2026 => [false, true].filterMap (fun einzeln => (FSGDV.Verkehrscoaching14.gebuehr ⟨2026, 7, 1⟩ einzeln 1).map (· * 100))
  | .j2027 => [false, true].filterMap (fun einzeln => (FSGDV.Verkehrscoaching14.gebuehr ⟨2027, 7, 1⟩ einzeln 1).map (· * 100))

theorem zeileGeringfuegigkeit : geringfuegigkeit .j2026 = [55110] ∧ geringfuegigkeit .j2027 = [55110] := by decide
theorem zeileHoechstbeitragsgrundlage : hoechstbeitragsgrundlage .j2026 = [693000] ∧ hoechstbeitragsgrundlage .j2027 = [741000] := by decide
theorem zeileRezeptgebuehr : rezeptgebuehr .j2026 = [755] ∧ rezeptgebuehr .j2027 = [790] := by decide
theorem zeileWochengeldSelbstversichert : wochengeldSelbstversichert .j2026 = [1219] ∧ wochengeldSelbstversichert .j2027 = [1260] := by decide
theorem zeileSelbstversicherung : selbstversicherung .j2026 = [8349] ∧ selbstversicherung .j2027 = [8733] := by decide
theorem zeileServiceEntgelt : serviceEntgelt .j2026 = [2685] ∧ serviceEntgelt .j2027 = [2810] := by decide
theorem zeileZuverdienstSchutzfrist : zuverdienstSchutzfrist .j2026 = [70874] ∧ zuverdienstSchutzfrist .j2027 = [74134] := by decide
theorem zeileDienstgeberFreibetrag : dienstgeberFreibetrag .j2026 = [146000, 109500] ∧ dienstgeberFreibetrag .j2027 = [] := by decide
theorem zeileTeilzeitStellen : teilzeitStellen .j2026 = [10000] ∧ teilzeitStellen .j2027 = [10000] := by decide
theorem zeileFamilienbeihilfe : familienbeihilfe .j2026 = [13840, 14800, 17180, 20040] ∧ familienbeihilfe .j2027 = [13840, 14800, 17180, 20040] := by decide
theorem zeileKinderabsetzbetrag : kinderabsetzbetrag .j2026 = [7090] ∧ kinderabsetzbetrag .j2027 = [7090] := by decide
theorem zeileSchulstartgeld : schulstartgeld .j2026 = [12140] ∧ schulstartgeld .j2027 = [12140] := by decide
theorem zeileBehinderungszuschlag : behinderungszuschlag .j2026 = [18920] ∧ behinderungszuschlag .j2027 = [18920] := by decide
theorem zeileMehrkindzuschlag : mehrkindzuschlag .j2026 = [2440] ∧ mehrkindzuschlag .j2027 = [2440] := by decide
theorem zeileKinderbetreuungsgeldKonto : kinderbetreuungsgeldKonto .j2026 = [4114] ∧ kinderbetreuungsgeldKonto .j2027 = [4114] := by decide
theorem zeileKinderbetreuungsgeldEinkommen : kinderbetreuungsgeldEinkommen .j2026 = [8012] ∧ kinderbetreuungsgeldEinkommen .j2027 = [8012] := by decide
theorem zeileFamilienbeihilfeEinkommensgrenze : familienbeihilfeEinkommensgrenze .j2026 = [1721200] ∧ familienbeihilfeEinkommensgrenze .j2027 = [1721200] := by decide

theorem zeileFamilienzeitbonus : familienzeitbonus .j2026 = [5487] ∧ familienzeitbonus .j2027 = [5487] := by decide
theorem zeileSchulbeihilfe : schulbeihilfe .j2026 = [189500] ∧ schulbeihilfe .j2027 = [] := by decide
theorem zeileHeimbeihilfe : heimbeihilfe .j2026 = [231500] ∧ heimbeihilfe .j2027 = [] := by decide
theorem zeileFreifahrtEigenanteil : freifahrtEigenanteil .j2026 = [2960] ∧ freifahrtEigenanteil .j2027 = [2960] := by decide
theorem zeileSchulfahrtbeihilfe : schulfahrtbeihilfe .j2026 = [3000, 4500] ∧ schulfahrtbeihilfe .j2027 = [3000, 4500] := by decide
theorem zeileLehrlingsfahrten : lehrlingsfahrten .j2026 = [2400, 3600] ∧ lehrlingsfahrten .j2027 = [2400, 3600] := by decide
theorem zeileStudienbeitrag : studienbeitrag .j2026 = [36336, 72672] ∧ studienbeitrag .j2027 = [36336, 72672] := by decide
theorem zeileGrundwehrdienst : grundwehrdienst .j2026 = [62557] ∧ grundwehrdienst .j2027 = [62557] := by decide
theorem zeileRichtsatzAlleinstehend : richtsatzAlleinstehend .j2026 = [130839] ∧ richtsatzAlleinstehend .j2027 = [135157] := by decide
theorem zeileRichtsatzPaar : richtsatzPaar .j2026 = [206412] ∧ richtsatzPaar .j2027 = [213224] := by decide
theorem zeileRichtsatzKind : richtsatzKind .j2026 = [20188] ∧ richtsatzKind .j2027 = [20854] := by decide
theorem zeileAnteilspensionFrei : anteilspensionFrei .j2026 = [159999] ∧ anteilspensionFrei .j2027 = [165439] := by decide
theorem zeilePflegegeldStufe1 : pflegegeldStufe1 .j2026 = [20620] ∧ pflegegeldStufe1 .j2027 = [21320] := by decide
theorem zeilePflegegeldStufe2 : pflegegeldStufe2 .j2026 = [38030] ∧ pflegegeldStufe2 .j2027 = [39320] := by decide
theorem zeilePflegegeldStufe3 : pflegegeldStufe3 .j2026 = [59260] ∧ pflegegeldStufe3 .j2027 = [61270] := by decide
theorem zeilePflegegeldStufe4 : pflegegeldStufe4 .j2026 = [88850] ∧ pflegegeldStufe4 .j2027 = [91870] := by decide
theorem zeilePflegegeldStufe5 : pflegegeldStufe5 .j2026 = [120690] ∧ pflegegeldStufe5 .j2027 = [124790] := by decide
theorem zeilePflegegeldStufe6 : pflegegeldStufe6 .j2026 = [168540] ∧ pflegegeldStufe6 .j2027 = [174270] := by decide
theorem zeilePflegegeldStufe7 : pflegegeldStufe7 .j2026 = [221480] ∧ pflegegeldStufe7 .j2027 = [229010] := by decide
theorem zeileAngehoerigenbonus : angehoerigenbonus .j2026 = [13430] ∧ angehoerigenbonus .j2027 = [13890] := by decide
theorem zeileHeimgeldSalzburg : heimgeldSalzburg .j2026 = [24598, 36897] ∧ heimgeldSalzburg .j2027 = [25410, 38115] := by decide
theorem zeileTarifgrenze1 : tarifgrenze1 .j2026 = [1353900] ∧ tarifgrenze1 .j2027 = [1384600] := by decide
theorem zeileTarifgrenze2 : tarifgrenze2 .j2026 = [2199200] ∧ tarifgrenze2 .j2027 = [2249100] := by decide
theorem zeileTarifgrenze3 : tarifgrenze3 .j2026 = [3645800] ∧ tarifgrenze3 .j2027 = [3728500] := by decide
theorem zeileTarifgrenze4 : tarifgrenze4 .j2026 = [7036500] ∧ tarifgrenze4 .j2027 = [7196000] := by decide
theorem zeileTarifgrenze5 : tarifgrenze5 .j2026 = [10485900] ∧ tarifgrenze5 .j2027 = [10723600] := by decide
theorem zeileVerkehrsabsetzbetrag : verkehrsabsetzbetrag .j2026 = [49600] ∧ verkehrsabsetzbetrag .j2027 = [50800] := by decide
theorem zeileAlleinverdiener : alleinverdiener .j2026 = [61200] ∧ alleinverdiener .j2027 = [62600] := by decide
theorem zeilePensionistenabsetzbetrag : pensionistenabsetzbetrag .j2026 = [102000, 150200] ∧ pensionistenabsetzbetrag .j2027 = [104400, 153700] := by decide
theorem zeilePendlereuro : pendlereuro .j2026 = [600] ∧ pendlereuro .j2027 = [600] := by decide
theorem zeileFamilienbonus : familienbonus .j2026 = [16668, 5834] ∧ familienbonus .j2027 = [16668, 5834] := by decide
theorem zeileKinderzuschlag : kinderzuschlag .j2026 = [6160] ∧ kinderzuschlag .j2027 = [6370] := by decide
theorem zeileExistenzminimumMitSonderzahlung : existenzminimumMitSonderzahlung .j2026 = [130800] ∧ existenzminimumMitSonderzahlung .j2027 = [135100] := by decide
theorem zeileExistenzminimumOhneSonderzahlung : existenzminimumOhneSonderzahlung .j2026 = [152600] ∧ existenzminimumOhneSonderzahlung .j2027 = [157600] := by decide
theorem zeileUnterhaltsZuschlag : unterhaltsZuschlag .j2026 = [26100] ∧ unterhaltsZuschlag .j2027 = [27000] := by decide
theorem zeileHoechstberechnungsgrundlage : hoechstberechnungsgrundlage .j2026 = [522000] ∧ hoechstberechnungsgrundlage .j2027 = [540000] := by decide
theorem zeileVignettePkwJahr : vignettePkwJahr .j2026 = [10680] ∧ vignettePkwJahr .j2027 = [10890] := by decide
theorem zeileVignetteMotorradJahr : vignetteMotorradJahr .j2026 = [4270] ∧ vignetteMotorradJahr .j2027 = [4350] := by decide
theorem zeileVignettePkwZehnTage : vignettePkwZehnTage .j2026 = [1280] ∧ vignettePkwZehnTage .j2027 = [1300] := by decide
theorem zeileVignettePkwEinTag : vignettePkwEinTag .j2026 = [960] ∧ vignettePkwEinTag .j2027 = [980] := by decide
theorem zeileZulassungKostenersatz : zulassungKostenersatz .j2026 = [6560] ∧ zulassungKostenersatz .j2027 = [] := by decide
theorem zeileImportEintragung : importEintragung .j2026 = [18000] ∧ importEintragung .j2027 = [18000] := by decide
theorem zeileAuslaufmodellAusnahme : auslaufmodellAusnahme .j2026 = [5000] ∧ auslaufmodellAusnahme .j2027 = [5000] := by decide
theorem zeileReisepass : reisepass .j2026 = [11200, 4400] ∧ reisepass .j2027 = [11200, 4400] := by decide
theorem zeilePersonalausweis : personalausweis .j2026 = [9100, 3900] ∧ personalausweis .j2027 = [9100, 3900] := by decide
theorem zeileOrfBeitrag : orfBeitrag .j2026 = [1530] ∧ orfBeitrag .j2027 = [1530] := by decide
theorem zeileTelefonzuschuss : telefonzuschuss .j2026 = [1000] ∧ telefonzuschuss .j2027 = [1000] := by decide
theorem zeileFuehrerscheinGutachten : fuehrerscheinGutachten .j2026 = [3500, 5000] ∧ fuehrerscheinGutachten .j2027 = [3500, 5000] := by decide
theorem zeileVerkehrspsychologie : verkehrspsychologie .j2026 = [48000] ∧ verkehrspsychologie .j2027 = [48000] := by decide
theorem zeileFuehrerscheinPruefung : fuehrerscheinPruefung .j2026 = [550, 6000, 9000, 18000] ∧ fuehrerscheinPruefung .j2027 = [550, 6000, 9000, 18000] := by decide
theorem zeileFuehrerscheinVerlaengerung : fuehrerscheinVerlaengerung .j2026 = [1600] ∧ fuehrerscheinVerlaengerung .j2027 = [1600] := by decide
theorem zeileVerkehrscoaching : verkehrscoaching .j2026 = [3300, 6600] ∧ verkehrscoaching .j2027 = [3300, 6600] := by decide

theorem zeileZwangsgeld : zwangsgeld .j2026 = [200000] ∧ zwangsgeld .j2027 = [200000] := by decide

/-- § 10 Abs 3 Bgld. SHG 2024: Das Schonvermögen ist das Sechsfache des Höchstsatzes (hier Eingabe 1 000 Euro): 6 000 Euro bleiben
    frei, darüber wird gezählt, und erst seit dem 30. Dezember 2025. -/
theorem schonvermoegen_bgld :
    BgldSHG.Anspruch.ueberSchonvermoegenCent ⟨2025, 12, 30⟩ 600000 100000 = some 0 ∧
    BgldSHG.Anspruch.ueberSchonvermoegenCent ⟨2026, 1, 15⟩ 700000 100000 = some 100000 ∧
    BgldSHG.Anspruch.ueberSchonvermoegenCent ⟨2025, 12, 29⟩ 600000 100000 = none := by decide

end AustrianLawLean.Betraege.Uebersicht
