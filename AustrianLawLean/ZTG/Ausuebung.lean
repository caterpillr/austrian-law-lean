import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ziviltechnikerinnen und Ziviltechniker: Ausübung der Befugnis (§§ 9, 11, 12, 13, 15, 18, 21, 22 ZTG 2019)

Fassung: RIS, Ziviltechnikergesetz 2019 (ZTG 2019, Gesetzesnummer 20010625, BGBl. I Nr. 29/2019, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 17. Dezember 2026, CC BY 4.0. Dokumentnummern: § 9 (`NOR40213935`), § 11 (`NOR40213937`), § 12 (`NOR40213938`), § 13 (`NOR40213939`), § 15 (`NOR40213941`), § 18 (`NOR40213944`), § 21 (`NOR40232102`), § 22 (`NOR40232103`). Das ZTG 2019 gilt seit 1. Juli 2019
(§ 115 Abs 1).

## Geltungsbeginn

Verglichen mit den RIS-Fassungen vom 1. Juli 2019 und 27. Juli 2021: Von den modellierten Bestimmungen sind §§ 21 und 22 seit 28. Juli 2021
neu gefasst (BGBl. I Nr. 160/2021); die modellierten Sätze (§ 21 Abs 4 Satz 1 und Abs 9, § 22 Abs 7) lauten gleich. Geändert haben sich
dort die Stelle, die die Befugnis aberkennt, und die Bestellung des Substituten, beides nicht modelliert.

Zitate (wörtlich, Auszug):
* **§ 9 Abs 3 ZTG:** „Die Prüfung kann zweimal wiederholt werden.“
* **§ 11 Abs 3 ZTG:** „Vor Ablegung des Eides darf die Befugnis nicht ausgeübt und die Berufsbezeichnung nicht geführt werden.“
* **§ 12 Abs 3 ZTG:** „Die Befugnis eines Ziviltechnikers darf während der Dauer eines öffentlichen Dienstverhältnisses des
  Dienststandes nicht ausgeübt werden.“
* **§ 12 Abs 4 ZTG:** „Während der Dauer eines privaten Dienstverhältnisses, das eine Tätigkeit zum Gegenstand hat, die auch zum
  Befugnisumfang des Ziviltechnikers gehört, darf die Befugnis des Ziviltechnikers nicht ausgeübt werden, sofern es sich nicht um
  ein Dienstverhältnis zu einem Ziviltechniker oder einer Ziviltechnikergesellschaft handelt.“
* **§ 12 Abs 6 ZTG:** „Von den Bestimmungen der Abs. 3, 4 und 5 sind Personen ausgenommen, die als Lehrer an öffentlichen oder mit
  Öffentlichkeitsrecht ausgestatteten Lehranstalten tätig sind.“
* **§ 12 Abs 7 ZTG:** „Die Ausübung eines Gewerbes, das eine Tätigkeit zum Gegenstand hat, die auch zum Befugnisumfang des
  Ziviltechnikers gehört, ist mit der Ausübung der Befugnis des Ziviltechnikers unvereinbar und hat das unverzügliche Ruhen der
  Befugnis zur Folge.“
* **§ 21 Abs 4 ZTG:** „Überschreitet die Dauer der Vertretung ein Jahr, so hat der Vertretene beim Präsidenten der zuständigen
  Landeskammer um Genehmigung anzusuchen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 auf der RIS-Website: VwGH zu „ZTG 2019“, „ZTG 2019 § 12“ und „ZTG 1993“, VfGH und Justiz zu „ZTG 2019“: je
0 Treffer. VwGH zu „ZTKG“ (Vorgängergesetz, Disziplinarrecht): 39 Treffer; in den zehn neuesten Entscheidungstexten (2003 bis 2010)
kommt die Verjährung nicht vor. Die übrigen 29 sind nicht gelesen. Die Modelle folgen dem Wortlaut.

## Befunde

* **Sechs Hindernisse (`darfAusueben_gdw`):** Sicher ausüben darf nur, wer den Eid abgelegt hat, ein genehmigtes Siegel hat,
  dessen Ausübung nicht untersagt ist, wer die Befugnis nicht ruhend gestellt hat, in keinem hindernden Dienstverhältnis steht
  (Ausnahmen: Lehrer, Dienstgeber Ziviltechniker, Zivilingenieure nach dem Gesetz von 1957 beim privaten Dienstverhältnis) und
  kein überschneidendes Gewerbe ausübt.
* **Lehrer (`lehrer_dienst_unschaedlich`):** Für Lehrerinnen und Lehrer hindert das Dienstverhältnis die Ausübung nicht. Von der
  Gewerbeunvereinbarkeit (Abs 7) nimmt Abs 6 sie nicht aus (`lehrer_gewerbe_hindert`).
* **Dienstverhältnis zu Ziviltechnikern (`dienst_bei_zt_unschaedlich`):** Ein privates Dienstverhältnis zu einem Ziviltechniker oder
  einer Ziviltechnikergesellschaft hindert nicht, auch wenn sich die Tätigkeiten überschneiden.

**Annahmen (Lesarten):** (0) Die Ausnahme des Abs 6 erfasst die Person, die als Lehrer tätig ist, auch für ein weiteres privates
Dienstverhältnis (Gegenlesart: nur das Lehrverhältnis). (1) Ob eine Tätigkeit „auch zum Befugnisumfang“ gehört, ist eine Tatsache der Eingabe. (2) Die
Ausnahme für Lehrer (Abs 6) erfasst nur die Abs 3 bis 5, wie der Wortlaut sagt. (3) Fristen nach Wochen werden als 14 Tage
gerechnet. Ob ein Ende am freien Tag rückt, ist für die Anzeigen offen (§ 33 Abs 2 AVG oder Art 5 EuFrÜb).
(4) Das Ansuchen nach § 21 Abs 4 ist fällig, sobald die Vertretung ein Jahr überschreitet; der Jahrestag selbst überschreitet
noch nicht. (5) Sachverhalte vor dem 1. Juli 2019 beurteilt das Modell nicht: Das ZTG 2019 gilt erst seit diesem Tag
(§ 115 Abs 1). Die datierten Funktionen (`…Am`, dazu `anzeigeRechtzeitig` und `genehmigungNoetig`) geben davor `none`;
die Regeln ohne Datum beschreiben den Text.

**COVID-19 (§ 119):** § 119 ermächtigte für die Jahre 2020 bis 2022 dazu, durch Verordnung Fristen zu hemmen. Ob eine Verordnung
erging, ist nicht geprüft; die Antworten dieses Moduls nehmen für diesen Zeitraum an, dass keine die Frist gehemmt hat (die
Unterbrechung des Frühjahrs 2020 bei § 94 Abs 4 steht in `Disziplinar` gesondert).

## Nicht modelliert

* § 12 Abs 1 (Ehre und Würde des Standes: Wertung) und Abs 8 (Fortbildung: Inhalt in Kammerverordnungen), Abs 9 (Berufung auf die
  Vollmacht).
* § 13 Abs 1, § 15 Abs 2 und 4 bis 6 (Verzeichnisse, Signatur, Urkundenarchiv), § 18 Abs 1, 3 und 4, §§ 19 und 20 (Siegel im Übrigen, Ausweis, freiwillige Vertretung).
* §§ 15 Abs 3, 20 Abs 3 und 21 Abs 3 (Ende der Signaturberechtigung beim Ruhen; Vertretung nur im Umfang der Befugnis des
  Vertreters).
* §§ 21 und 22 im Übrigen (Kanzleikurator, Substitut: Bestellung durch die Bundeskammer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 11, 12, 13, 15, 21 ZTG 2019 (Eid, Dienstverhältnisse, Gewerbe, Anzeigefristen, Aufbewahrung) | `darfAusueben_gdw`, `dienst_bei_zt_unschaedlich`, `beurkundung_angehoerige_nie`, `anzeige_grenzen_zt`, `aufbewahrung_dreissig_jahre`

namespace AustrianLawLean.ZTG.Ausuebung

open Grundlagen
open Grundlagen.Wertung
open Grundlagen.Fristende

/-- Tag des Inkrafttretens des ZTG 2019 (§ 115 Abs 1). Frühere Sachverhalte beurteilt das Modell nicht. -/
def inkrafttreten : Datum := ⟨2019, 7, 1⟩

/-! ## Prüfung (§ 9 Abs 3) -/

/-- § 9 Abs 3: Zweimal wiederholbar heißt höchstens drei Antritte. `bisherigeNegative` sind die schon negativ beurteilten. -/
def weitererAntritt (bisherigeNegative : Nat) : Bool := decide (bisherigeNegative < 3)

/-- Nach dem dritten negativen Antritt gibt es keinen vierten, nach dem zweiten noch einen. -/
theorem weitererAntritt_grenze : weitererAntritt 2 = true ∧ weitererAntritt 3 = false := by decide

/-- Für jede Zahl ab drei ist kein weiterer Antritt möglich. -/
theorem kein_vierter_antritt (n : Nat) (h : 3 ≤ n) : weitererAntritt n = false := by
  simp only [weitererAntritt, decide_eq_false_iff_not]; omega

example : weitererAntritt 5 = false := kein_vierter_antritt 5 (by decide)

/-! ## Ausübung (§ 11 Abs 3, § 12 Abs 3 bis 7, § 16 Abs 6) -/

/-- Das Dienstverhältnis der Person. -/
inductive Dienst where
  | keines
  /-- § 12 Abs 3: öffentliches Dienstverhältnis des Dienststandes. -/
  | oeffentlich
  /-- § 12 Abs 4: privates Dienstverhältnis; `ueberschneidend`: die Tätigkeit gehört auch zum Befugnisumfang;
      `dienstgeberZt`: der Dienstgeber ist Ziviltechniker oder Ziviltechnikergesellschaft. -/
  | privat (ueberschneidend dienstgeberZt : Bool)
  deriving DecidableEq, Repr

/-- Die Lage einer Person mit verliehener Befugnis. -/
structure Lage where
  /-- § 11 Abs 1, 3: Der Eid ist abgelegt. -/
  eidAbgelegt : Bool
  /-- § 18 Abs 2: Die Form des Siegels ist genehmigt. -/
  siegelGenehmigt : Bool
  /-- § 95 Abs 1 Z 4: Die Befugnisausübung ist durch Disziplinarstrafe untersagt (und nicht bedingt nachgesehen). -/
  untersagt : Bool
  /-- § 16 Abs 6: Die Befugnis wurde freiwillig ruhend gestellt. -/
  ruhendGestellt : Bool
  dienst : Dienst
  /-- § 12 Abs 6: tätig als Lehrer an öffentlichen oder mit Öffentlichkeitsrecht ausgestatteten Lehranstalten. -/
  lehrer : Bool
  /-- § 117 Abs 2: Befugnis eines Zivilingenieurs nach dem Ziviltechnikergesetz 1957 (BGBl. Nr. 146/1957). -/
  zivilingenieur1957 : Bool
  /-- § 12 Abs 7: Gewerbe, dessen Tätigkeit auch zum Befugnisumfang gehört, wird ausgeübt. -/
  ueberschneidendesGewerbe : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 3, 4 und 6, § 117 Abs 2: Hindert das Dienstverhältnis die Ausübung? -/
def dienstHindert (l : Lage) : Bool :=
  !l.lehrer &&
    match l.dienst with
    | .keines => false
    | .oeffentlich => true
    | .privat ue zt => ue && !zt && !l.zivilingenieur1957

/-- § 11 Abs 3, § 12 Abs 3 bis 7, § 16 Abs 6 und 7, § 18 Abs 2, § 95 Abs 1 Z 4: Darf die Befugnis ausgeübt werden? Erloschene
    oder aberkannte Befugnisse sind nicht erfasst (`Erloeschen`). Für Zivilingenieure nach dem Gesetz von 1957 ist offen, ob die
    Berechtigung zu ausführenden Tätigkeiten (§ 117 Abs 2) die Unvereinbarkeit des Abs 7 aufhebt. -/
def darfAusueben (l : Lage) : Wertung :=
  if !l.eidAbgelegt || !l.siegelGenehmigt || l.untersagt || l.ruhendGestellt || dienstHindert l then .nein
  else if l.ueberschneidendesGewerbe then (if l.zivilingenieur1957 then .offen else .nein)
  else .ja

/-- Die modellierten Hindernisse: Eid, Siegel, Untersagung, Ruhen, Dienstverhältnis, Gewerbe. -/
theorem darfAusueben_gdw (l : Lage) :
    darfAusueben l = .ja ↔
      l.eidAbgelegt = true ∧ l.siegelGenehmigt = true ∧ l.untersagt = false ∧ l.ruhendGestellt = false ∧
        dienstHindert l = false ∧ l.ueberschneidendesGewerbe = false := by
  unfold darfAusueben
  cases l.eidAbgelegt <;> cases l.siegelGenehmigt <;> cases l.untersagt <;> cases l.ruhendGestellt <;>
    cases dienstHindert l <;> cases l.ueberschneidendesGewerbe <;> cases l.zivilingenieur1957 <;> simp

/-- § 12 Abs 4: Bei einem Ziviltechniker angestellt schadet die Überschneidung nicht. -/
theorem dienst_bei_zt_unschaedlich (l : Lage) (ue : Bool) (h : l.dienst = .privat ue true) : dienstHindert l = false := by
  simp [dienstHindert, h]

/-- § 12 Abs 6: Für Lehrer hindert kein Dienstverhältnis. -/
theorem lehrer_dienst_unschaedlich (l : Lage) (h : l.lehrer = true) : dienstHindert l = false := by
  simp [dienstHindert, h]

/-- Lage mit Eid, ohne Dienstverhältnis, ohne Gewerbe. -/
def musterLage : Lage :=
  { eidAbgelegt := true, siegelGenehmigt := true, untersagt := false, ruhendGestellt := false, dienst := .keines, lehrer := false, zivilingenieur1957 := false,
    ueberschneidendesGewerbe := false }

/-- Lesart (0) und Gegenlesart am Beispiel: Wer als Lehrer tätig ist und daneben ein privates Dienstverhältnis mit
    überschneidender Tätigkeit hat, darf nach der Lesart des Modells ausüben; ohne die Ausnahme des Abs 6 (Gegenlesart: sie
    erfasst nur das Lehrverhältnis) nicht. -/
theorem lehrer_zweites_dienstverhaeltnis :
    dienstHindert { musterLage with dienst := .privat true false, lehrer := true } = false ∧
    dienstHindert { musterLage with dienst := .privat true false } = true := by
  decide

/-- § 117 Abs 2: Für Zivilingenieure nach dem Gesetz von 1957 hindert ein privates Dienstverhältnis nicht. -/
theorem zivilingenieur1957_dienst_unschaedlich (l : Lage) (h : l.zivilingenieur1957 = true) (ue zt : Bool)
    (hd : l.dienst = .privat ue zt) : dienstHindert l = false := by
  simp [dienstHindert, h, hd]

/-- Die Ausnahme reicht nicht auf das öffentliche Dienstverhältnis. -/
theorem zivilingenieur1957_oeffentlich_hindert :
    dienstHindert { musterLage with dienst := .oeffentlich, zivilingenieur1957 := true } = true := by decide

example : dienstHindert { musterLage with dienst := .privat true false, zivilingenieur1957 := true } = false :=
  zivilingenieur1957_dienst_unschaedlich _ rfl true false rfl

/-- § 12 Abs 7 gilt auch für Lehrer. -/
theorem lehrer_gewerbe_hindert :
    darfAusueben { musterLage with lehrer := true, ueberschneidendesGewerbe := true } = .nein := by decide

example : darfAusueben musterLage = .ja := by decide
example : darfAusueben { musterLage with eidAbgelegt := false } = .nein := by decide
example : darfAusueben { musterLage with siegelGenehmigt := false } = .nein := by decide
example : darfAusueben { musterLage with untersagt := true } = .nein := by decide
example : darfAusueben { musterLage with ruhendGestellt := true } = .nein := by decide
example : darfAusueben { musterLage with dienst := .oeffentlich } = .nein := by decide
example : darfAusueben { musterLage with dienst := .oeffentlich, lehrer := true } = .ja := by decide
example : darfAusueben { musterLage with dienst := .privat true false } = .nein := by decide
example : darfAusueben { musterLage with dienst := .privat false false } = .ja := by decide
example : darfAusueben { musterLage with dienst := .privat true true } = .ja := by decide
example : darfAusueben { musterLage with zivilingenieur1957 := true, ueberschneidendesGewerbe := true } = .offen := by decide
example : dienstHindert { musterLage with dienst := .privat true true } = false :=
  dienst_bei_zt_unschaedlich _ true rfl
example : dienstHindert { musterLage with dienst := .oeffentlich, lehrer := true } = false :=
  lehrer_dienst_unschaedlich _ rfl
example : musterLage.eidAbgelegt = true := ((darfAusueben_gdw musterLage).1 (by decide)).1

/-! ## Beurkundungsverbote (§ 12 Abs 2) -/

/-- Verhältnis der beurkundenden Person zu jemandem, der an der Sache beteiligt ist. -/
inductive Beteiligter where
  /-- Z 1: sie selbst. -/
  | selbst
  /-- Z 1: Ehegatte oder eingetragener Partner. -/
  | gattePartner
  /-- Z 1: Verwandte oder Verschwägerte in auf- oder absteigender Linie. -/
  | geradeLinie
  /-- Z 1: Geschwister, deren Ehegatten, eingetragene Partner oder Kinder. -/
  | geschwisterFamilie
  /-- Z 2: Wahl- oder Pflegeeltern, Wahl- oder Pflegekinder. -/
  | wahlPflege
  /-- Z 2: Personen, deren gesetzliche Vertretung die beurkundende Person ist. -/
  | vertreten
  /-- Sonstige Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Z 1 und 2: Die genannten Verhältnisse. -/
def Beteiligter.genannt : Beteiligter → Bool
  | .sonstige => false
  | _ => true

/-- § 12 Abs 2: Darf beurkundet werden? Z 1 und 2 stehen fest; für sonstige Personen entscheidet Z 3 (Gründe, die die volle
    Unbefangenheit in Zweifel ziehen), eine Wertung. -/
def darfBeurkunden (b : Beteiligter) (befangenheitsgrund : Wertung) : Wertung :=
  if b.genannt then .nein else Wertung.nicht befangenheitsgrund

/-- Wer in Z 1 oder 2 genannt ist, darf nie beurkunden, auch wenn die Befangenheit verneint wird. -/
theorem beurkundung_angehoerige_nie (b : Beteiligter) (h : b.genannt = true) (w : Wertung) : darfBeurkunden b w = .nein := by
  simp [darfBeurkunden, h]

example : darfBeurkunden .gattePartner .nein = .nein := beurkundung_angehoerige_nie _ rfl _

/-- Z 3 für alle anderen: ohne Grund darf beurkundet werden, mit Grund nicht, ungeklärt offen. -/
theorem beurkundung_sonstige :
    darfBeurkunden .sonstige .nein = .ja ∧ darfBeurkunden .sonstige .ja = .nein ∧
    darfBeurkunden .sonstige .offen = .offen := by decide

/-! ## Anzeigen an die Landeskammer (§ 12 Abs 5 und 7, § 13 Abs 2, § 16 Abs 6 und 9) -/

/-- Schriftliche Anzeige „innerhalb von zwei Wochen“ ab dem Ereignis (Eintritt in den Dienst, Gewerbeausübung, Sitzverlegung,
    Ruhen). `none` vor dem 1. Juli 2019. -/
def anzeigeRechtzeitig (ereignis anzeige : Datum) : Option Wertung :=
  if Datum.lt ereignis inkrafttreten then none
  else some (rechtzeitigAvgOderArt5 (Datum.plusTage ereignis 14) anzeige)

/-- Grenzen: Ereignis am Montag, 2. November 2026; der 14. Tag ist der 16. (rechtzeitig), der 17. nicht. Fällt der 14. Tag auf
    einen Sonntag (15. November 2026 bei Ereignis am 1.), ist auch der Montag rechtzeitig. Vor dem Inkrafttreten: keine Aussage. -/
theorem anzeige_grenzen_zt :
    anzeigeRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 11, 1⟩ ⟨2026, 11, 15⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 11, 1⟩ ⟨2026, 11, 16⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2019, 6, 30⟩ ⟨2019, 7, 1⟩ = none := by
  decide +kernel

/-- § 16 Abs 9: Die Wiederaufnahme der Ausübung ist „vorher“ schriftlich anzuzeigen. Am Tag der Wiederaufnahme selbst ist
    offen, was früher war. `none` vor dem 1. Juli 2019. -/
def wiederaufnahmeAnzeigeRechtzeitig (anzeige wiederaufnahme : Datum) : Option Wertung :=
  if Datum.lt wiederaufnahme inkrafttreten then none
  else some (if Datum.lt anzeige wiederaufnahme then .ja else if Datum.lt wiederaufnahme anzeige then .nein else .offen)

example : wiederaufnahmeAnzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = some .offen ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2019, 6, 1⟩ ⟨2019, 6, 30⟩ = none ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2019, 6, 30⟩ ⟨2019, 7, 1⟩ = some .ja := by decide

/-! ## Stellvertretung über ein Jahr (§ 21 Abs 4) -/

/-- § 21 Abs 4: Überschreitet die Vertretung vom `beginn` bis `heute` ein Jahr? `none` für Vertretungen, die vor dem 1. Juli 2019
    begonnen haben: Diese beurteilt das Modell nicht (Annahme; § 117 Abs 11 regelt nur anhängige Verfahren). -/
def genehmigungNoetig (beginn heute : Datum) : Option Bool :=
  if Datum.lt beginn inkrafttreten then none else some (Datum.lt (Datum.plusJahre beginn 1) heute)

/-- § 21 Abs 4 Satz 2: Die Genehmigung ist zu verweigern, wenn die Verhinderung nicht mehr gegeben ist. Ob sie sonst zu
    erteilen ist, sagt der Text nicht (`offen`). -/
def genehmigung (verhinderungBesteht : Bool) : Wertung := if verhinderungBesteht then .offen else .nein

/-- Am ersten Jahrestag noch nicht, am Tag danach schon. -/
theorem genehmigung_jahr_grenze :
    genehmigungNoetig ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = some false ∧ genehmigungNoetig ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = some true ∧
    genehmigungNoetig ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ = some true ∧ genehmigungNoetig ⟨2019, 6, 30⟩ ⟨2026, 1, 1⟩ = none := by
  decide +kernel

/-- Ohne Verhinderung ist die Genehmigung zu verweigern. -/
theorem genehmigung_verweigern : genehmigung false = .nein ∧ genehmigung true = .offen := by decide

/-! ## Entlohnung von Kanzleikurator und Substitut (§ 21 Abs 9, § 22 Abs 7) -/

/-- § 21 Abs 9 Z 2 und § 22 Abs 7: Die Festsetzung der Bundeskammer übersteigt 65 Prozent der Betriebsleistung nicht. Eine
    Vereinbarung nach § 21 Abs 9 Z 1 ist an diese Grenze nicht gebunden (ausdrücklich nur für die Festsetzung). -/
def festsetzungZulaessig (betragCent betriebsleistungCent : Nat) : Bool :=
  decide (100 * betragCent ≤ 65 * betriebsleistungCent)

/-- 65 Prozent sind noch zulässig, ein Cent mehr nicht. -/
theorem festsetzung_grenze_zt : festsetzungZulaessig 65000 100000 = true ∧ festsetzungZulaessig 65001 100000 = false := by
  decide

/-! ## Aufbewahrung der Urkunden (§ 15 Abs 1) -/

/-- § 15 Abs 1: „für die Dauer von mindestens dreißig Jahren“. Ist die Aufbewahrungspflicht nach § 15 für die Urkunde vom Datum `ausfertigung` am Tag
    `heute` abgelaufen? Ob andere Vorschriften die Aufbewahrung verlangen, sagt das Modell nicht. Für Urkunden vor dem 1. Juli 2019 (altes Recht) offen. Sonst vor Ablauf nein. Ab dem Tag nach dem dreißigsten Jahrestag offen, weil die Standesregeln eine längere
    Dauer festlegen können (`standesregelnJahre`: `none` unbekannt). Am Jahrestag selbst offen. -/
def pflichtAbgelaufen (ausfertigung heute : Datum) (standesregelnJahre : Option Nat) : Wertung :=
  if Datum.lt ausfertigung inkrafttreten then .offen
  else if Datum.lt heute (Datum.plusJahre ausfertigung 30) then .nein
  else
    match standesregelnJahre with
    | none => .offen
    | some n =>
        let ende := Datum.plusJahre ausfertigung (max n 30)
        if Datum.lt ende heute then .ja else if Datum.lt heute ende then .nein else .offen

/-- Dreißig Jahre sind die Untergrenze: vorher nie, auch nicht bei kürzeren Standesregeln. -/
theorem aufbewahrung_dreissig_jahre (a h : Datum) (s : Option Nat) (ha : Datum.lt a inkrafttreten = false)
    (hv : Datum.lt h (Datum.plusJahre a 30) = true) : pflichtAbgelaufen a h s = .nein := by
  simp [pflichtAbgelaufen, ha, hv]

example : pflichtAbgelaufen ⟨2020, 1, 15⟩ ⟨2049, 1, 15⟩ (some 10) = .nein :=
  aufbewahrung_dreissig_jahre _ _ _ (by decide) (by decide +kernel)

/-- Grenzen: Ausfertigung 15. Jänner 2020; ohne Verlängerung ist die Pflicht nach § 15 ab 16. Jänner 2050 abgelaufen, mit 35 Jahren
    Standesregeln erst ab 2055. -/
theorem pflichtAbgelaufen_grenzen :
    pflichtAbgelaufen ⟨2020, 1, 15⟩ ⟨2050, 1, 15⟩ (some 30) = .offen ∧ pflichtAbgelaufen ⟨2020, 1, 15⟩ ⟨2050, 1, 16⟩ (some 30) = .ja ∧
    pflichtAbgelaufen ⟨2020, 1, 15⟩ ⟨2050, 1, 16⟩ (some 35) = .nein ∧ pflichtAbgelaufen ⟨2020, 1, 15⟩ ⟨2055, 1, 16⟩ (some 35) = .ja ∧
    pflichtAbgelaufen ⟨2020, 1, 15⟩ ⟨2050, 1, 16⟩ none = .offen ∧ pflichtAbgelaufen ⟨2019, 6, 30⟩ ⟨2026, 1, 1⟩ (some 30) = .offen := by
  decide +kernel

/-! ## Datiert -/

/-- `weitererAntritt` für eine Prüfung am `tag`. -/
def weitererAntrittAm (tag : Datum) (bisherigeNegative : Nat) : Option Bool :=
  if Datum.lt tag inkrafttreten then none else some (weitererAntritt bisherigeNegative)

/-- `darfAusueben` am Tag `tag`. -/
def darfAusuebenAm (tag : Datum) (l : Lage) : Option Wertung :=
  if Datum.lt tag inkrafttreten then none else some (darfAusueben l)

/-- `darfBeurkunden` am Tag `tag`. -/
def darfBeurkundenAm (tag : Datum) (b : Beteiligter) (befangenheitsgrund : Wertung) : Option Wertung :=
  if Datum.lt tag inkrafttreten then none else some (darfBeurkunden b befangenheitsgrund)

/-- `genehmigung` über ein Ansuchen am `tag`. -/
def genehmigungAm (tag : Datum) (verhinderungBesteht : Bool) : Option Wertung :=
  if Datum.lt tag inkrafttreten then none else some (genehmigung verhinderungBesteht)

/-- `festsetzungZulaessig` für eine Festsetzung am `tag`. -/
def festsetzungZulaessigAm (tag : Datum) (betragCent betriebsleistungCent : Nat) : Option Bool :=
  if Datum.lt tag inkrafttreten then none else some (festsetzungZulaessig betragCent betriebsleistungCent)

/-- Der Tag vor dem Inkrafttreten und der erste Tag. -/
example : weitererAntrittAm ⟨2019, 6, 30⟩ 0 = none ∧ weitererAntrittAm ⟨2019, 7, 1⟩ 0 = some true ∧
    darfAusuebenAm ⟨2019, 6, 30⟩ musterLage = none ∧ darfAusuebenAm ⟨2019, 7, 1⟩ musterLage = some .ja ∧
    darfBeurkundenAm ⟨2019, 6, 30⟩ .selbst .nein = none ∧ darfBeurkundenAm ⟨2019, 7, 1⟩ .selbst .nein = some .nein ∧
    genehmigungAm ⟨2019, 6, 30⟩ false = none ∧ genehmigungAm ⟨2019, 7, 1⟩ false = some .nein ∧
    festsetzungZulaessigAm ⟨2019, 6, 30⟩ 1 100 = none ∧ festsetzungZulaessigAm ⟨2019, 7, 1⟩ 1 100 = some true := by
  decide

end AustrianLawLean.ZTG.Ausuebung
