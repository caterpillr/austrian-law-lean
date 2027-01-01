import AustrianLawLean.AMG.Antrag
import AustrianLawLean.Grundlagen.Fristende

/-!
# Traditionelle pflanzliche Arzneispezialitäten: Registrierung (§§ 12 bis 13 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 1 (`NOR40256788`), § 12 (`NOR40071219`), § 12a (`NOR40071220`), § 13 (`NOR40256804`).

* **Nur registriert:** „Traditionelle pflanzliche Arzneispezialitäten dürfen im Inland nur abgegeben oder für die Abgabe bereitgehalten werden, wenn sie beim Bundesamt für Sicherheit im Gesundheitswesen angemeldet und gemäß § 27 Abs. 1 Z 3 registriert wurden.“ (§ 12 Abs 1)
* **Fünf Bedingungen:** Anwendungsgebiete ohne Verschreibung, bestimmte Stärke und Dosierung, oral, äußerlich oder Inhalation, Tradition abgelaufen und ausreichend belegt (§ 12 Abs 2).
* **Tradition:** seit mindestens 30 Jahren, davon mindestens 15 Jahre im EWR (§ 12a Abs 2 Z 2). Sind es weniger als 15 Jahre, gibt es ein Verfahren mit dem Ausschuss für pflanzliche Arzneimittel (§ 13 Abs 5).
* **Ablehnung:** neun Gründe (§ 13 Abs 2), darunter der Vorrang von Zulassung und homöopathischer Registrierung (Z 4).
* **Seit wann:** §§ 12 und 12a in dieser Fassung seit 2. Jänner 2006, § 13 seit 1. Jänner 2024.

## Rechtsprechung

Gesucht über die Norm `AMG §12` bei OGH und VwGH (1. Jänner 2027); die Treffer betreffen zum Teil frühere Fassungen. Nichts daraus ist hier übernommen.

## Spannungen

### Vitamine in § 12 Abs 3 und der Begriff des § 1 Abs 22

* **Art:** Wortlaut.
* **Wortlaut:** Pflanzliche Arzneimittel sind nach § 1 Abs 22 Arzneimittel, „die als Wirkstoffe ausschließlich“ pflanzliche Stoffe oder Zubereitungen enthalten. § 12 Abs 3 lässt die Registrierung „auch“ zu, wenn die Spezialität „Vitamine oder Mineralstoffe enthält“, die die Wirkung ergänzen.
* **Rechtsprechung:** Keine gefunden.
* **Modell:** `vitamineUndMineralstoffeMoeglich` folgt § 12 Abs 3 als der besonderen Regel.

## Annahmen

* **Frist des § 13 Abs 3:** „innerhalb von drei Monaten ab Streichung“ wird als Monatsfrist ab dem Tag der Streichung gerechnet; fällt das Ende auf einen freien Tag, gilt der nächste Werktag, wie es § 33 Abs 2 AVG und Art 5 des Europäischen Fristenübereinkommens übereinstimmend vorsehen (Lesart: die Unterlagen gehen an eine Behörde).

## Nicht modelliert

* @nicht-modelliert p12/abs2/z4/satz2: Zum Nachweis der Tradition ist keine frühere Zulassung oder Registrierung nötig; dafür gibt es keine Eingabe.
* @nicht-modelliert p12/abs2/z4/satz3: Herabgesetzte Zahl oder Menge der Inhaltsstoffe ist unerheblich; dafür gibt es keine Eingabe.
* @nicht-modelliert p12/abs4/satz2: Nur die Überschrift des folgenden Paragraphen, die im Text angehängt ist.
* @nicht-modelliert p12a/abs1/satz2: Beilage der Kopien früherer Genehmigungen und Versagungen, Inhalt von Beilagen.
* @nicht-modelliert p12a/abs2/satz1: Einleitung der Aufzählung.
* @nicht-modelliert p12a/abs2/z1: Zusammenfassung der pharmazeutischen Daten, Inhalt.
* @nicht-modelliert p12a/abs2/z3-5: Überblick zur Unbedenklichkeit und Nachweise zur Pharmakovigilanz, Inhalt von Beilagen.
* @nicht-modelliert p12a/abs2/s1: Zusätzliche Angaben, soweit das Bundesamt sie für nötig hält.
* @nicht-modelliert p13/abs1/satz2: Einbeziehen der Registrierungen anderer EWR-Staaten in die Beurteilung, Gewichtung.
* @nicht-modelliert p13/abs1/satz3-4: Auflagen, auch nachträglich; ob sie erforderlich sind, ist Wertung.
* @nicht-modelliert p13/abs4: Das Bundesamt kann den Ausschuss um Stellungnahme ersuchen; Erlaubnis ohne Rechtsfolge.
* @nicht-modelliert p13/abs6: Mitteilung ablehnender Entscheidungen an Kommission und Behörden auf Wunsch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 12a, 13 AMG: Bedingungen, Tradition, Ablehnungsgründe, Aufhebung nach Streichung aus der Liste | `amg_tradition_beispiele`, `amg_vorrang_der_zulassung`, `amg_streichung_frist`

namespace AustrianLawLean.AMG.Pflanzlich

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- § 12 Abs 1: Die Abgabe verlangt die Registrierung. `nein` ohne Registrierung.
    * @key p12/abs1 -/
def abgabeErlaubt (registriert : Bool) : Wertung := if registriert then .ja else .nein

/-! ## § 12a Abs 2 Z 2 und § 13 Abs 5: Tradition -/

/-- Ergebnis zur Tradition. -/
inductive Tradition where
  /-- 30 Jahre, davon 15 im EWR, unschädlich und plausibel. -/
  | belegt
  /-- Alles übrige erfüllt, aber weniger als 15 Jahre im EWR: Verfahren nach Art 16c Abs 4 (§ 13 Abs 5). -/
  | verfahrenMitAusschuss
  /-- Nicht belegt. -/
  | nichtBelegt
  /-- Offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12a Abs 2 Z 2, § 13 Abs 5: Ist die Tradition belegt? `jahre`: Jahre der medizinischen Verwendung insgesamt, `jahreEwr`: davon im EWR. `unschaedlich` und `plausibel` sind die Wertungen der Z 2.
    * @key p12a/abs2/z2
    * @key p13/abs5 -/
def tradition (jahre jahreEwr : Nat) (unschaedlich plausibel : Wertung) : Tradition :=
  if !decide (30 ≤ jahre) then .nichtBelegt
  else match und unschaedlich plausibel with
    | .nein => .nichtBelegt
    | .offen => .offen
    | .ja => if decide (15 ≤ jahreEwr) then .belegt else .verfahrenMitAusschuss

/-- Tradition an den Grenzen. -/
theorem amg_tradition_beispiele :
    tradition 30 15 .ja .ja = .belegt ∧ tradition 29 15 .ja .ja = .nichtBelegt ∧ tradition 30 14 .ja .ja = .verfahrenMitAusschuss ∧
    tradition 40 0 .ja .ja = .verfahrenMitAusschuss ∧ tradition 30 15 .nein .ja = .nichtBelegt ∧ tradition 30 15 .ja .nein = .nichtBelegt ∧
    tradition 30 15 .offen .ja = .offen ∧ tradition 30 14 .offen .ja = .offen := by
  decide

/-! ## § 12 Abs 2 und 3 -/

/-- Die fünf Bedingungen des § 12 Abs 2. -/
structure Bedingungen where
  /-- Z 1: Anwendungsgebiete ausschließlich wie bei Mitteln, die ohne Verschreibung angewendet werden sollen. -/
  anwendungsgebieteOhneVerschreibung : Wertung
  /-- Z 2: ausschließlich in bestimmter Stärke und Dosierung. -/
  bestimmteStaerke : Bool
  /-- Z 3: ausschließlich oral, äußerlich oder zur Inhalation. -/
  oralAeusserlichInhalation : Bool
  /-- Z 4: der Zeitraum der traditionellen Verwendung ist verstrichen. -/
  zeitraumVerstrichen : Bool
  /-- Z 5: Angaben über die Tradition einschließlich Unbedenklichkeit und Plausibilität ausreichend belegt. -/
  ausreichendBelegt : Wertung

/-- § 12 Abs 2: Sind die fünf Voraussetzungen erfüllt?
    * @key p12/abs2/satz1
    * @key p12/abs2/z1
    * @key p12/abs2/z2
    * @key p12/abs2/z3
    * @key p12/abs2/z4/satz1
    * @key p12/abs2/z5 -/
def voraussetzungenErfuellt (b : Bedingungen) : Wertung :=
  und b.anwendungsgebieteOhneVerschreibung (und (ofBool (b.bestimmteStaerke && b.oralAeusserlichInhalation && b.zeitraumVerstrichen)) b.ausreichendBelegt)

/-- § 12 Abs 3: Dürfen Vitamine oder Mineralstoffe enthalten sein? Nur wenn sie die Wirkung der pflanzlichen Wirkstoffe ergänzen.
    * @key p12/abs3 -/
def vitamineUndMineralstoffeMoeglich (enthalten : Bool) (ergaenzend : Wertung) : Wertung := if enthalten then ergaenzend else .ja

/-- § 12 Abs 4 Satz 1: Antragsberechtigt ist, wer nach § 9 Abs 1 berechtigt ist.
    * @key p12/abs4/satz1 -/
def antragsberechtigt (a : Antrag.Antragsteller) : Bool := Antrag.antragsberechtigt a

/-! ## § 12a Abs 3 bis 5 -/

/-- § 12a Abs 3: Entsprechendes Arzneimittel: dieselben Wirkstoffe (Hilfsstoffe zählen nicht), derselbe oder ähnliche Zweck, äquivalente Stärke und Dosierung, derselbe oder ähnliche Weg.
    * @key p12a/abs3 -/
def entsprechend (dieselbenWirkstoffe aehnlicherZweck aequivalenteStaerke aehnlicherWeg : Wertung) : Wertung :=
  und dieselbenWirkstoffe (und aehnlicherZweck (und aequivalenteStaerke aehnlicherWeg))

/-- § 12a Abs 4: Bei Kombinationen mit Vitaminen oder Mineralstoffen oder mehreren pflanzlichen Wirkstoffen sind die Angaben für die Kombination vorzulegen.
    * @key p12a/abs4/satz1 -/
def angabenZurKombination (mitVitaminenNachAbs3 mehrerePflanzlicheWirkstoffe : Bool) : Bool := mitVitaminenNachAbs3 || mehrerePflanzlicheWirkstoffe

/-- § 12a Abs 4 Satz 2: Sind die einzelnen Wirkstoffe nicht belegt, sind auch Angaben zu ihnen zu machen.
    * @key p12a/abs4/satz2 -/
def angabenZuEinzelnen (kombination traditionDerEinzelnenBelegt : Bool) : Bool := kombination && !traditionDerEinzelnenBelegt

/-- Was nach § 12a Abs 5 entfallen kann. -/
inductive Nachweis where
  /-- Abs 1 letzter Satz: Kopien früherer Genehmigungen. -/
  | kopienGenehmigungen
  /-- Abs 2 Z 2: Angaben zur Tradition. -/
  | tradition
  /-- Abs 2 Z 3: Überblick zur Unbedenklichkeit. -/
  | unbedenklichkeit
  deriving DecidableEq, Repr

/-- § 12a Abs 5: Entfällt der Nachweis? `monographie`: Bezug auf eine Monographie des Ausschusses (Satz 1); `aufListe`: Stoff oder Zubereitung steht in der Liste nach Art 16f (Satz 2).
    * @key p12a/abs5/satz1
    * @key p12a/abs5/satz2 -/
def entfaelltNachAbs5 (monographie aufListe : Bool) : Nachweis → Bool
  | .kopienGenehmigungen => aufListe
  | .tradition => monographie || aufListe
  | .unbedenklichkeit => monographie || aufListe

/-- Bedingungen, Vitamine, Entsprechung, Kombinationen und Entfall. -/
theorem amg_bedingungen_beispiele :
    voraussetzungenErfuellt ⟨.ja, true, true, true, .ja⟩ = .ja ∧ voraussetzungenErfuellt ⟨.nein, true, true, true, .ja⟩ = .nein ∧
    voraussetzungenErfuellt ⟨.ja, false, true, true, .ja⟩ = .nein ∧ voraussetzungenErfuellt ⟨.ja, true, false, true, .ja⟩ = .nein ∧
    voraussetzungenErfuellt ⟨.ja, true, true, false, .ja⟩ = .nein ∧ voraussetzungenErfuellt ⟨.ja, true, true, true, .nein⟩ = .nein ∧
    voraussetzungenErfuellt ⟨.ja, true, true, true, .offen⟩ = .offen ∧
    vitamineUndMineralstoffeMoeglich false .nein = .ja ∧ vitamineUndMineralstoffeMoeglich true .nein = .nein ∧ vitamineUndMineralstoffeMoeglich true .ja = .ja ∧
    entsprechend .ja .ja .ja .ja = .ja ∧ entsprechend .nein .ja .ja .ja = .nein ∧ entsprechend .ja .nein .ja .ja = .nein ∧ entsprechend .ja .ja .nein .ja = .nein ∧ entsprechend .ja .ja .ja .nein = .nein ∧
    angabenZurKombination true false = true ∧ angabenZurKombination false true = true ∧ angabenZurKombination false false = false ∧
    angabenZuEinzelnen true false = true ∧ angabenZuEinzelnen true true = false ∧ angabenZuEinzelnen false false = false ∧
    entfaelltNachAbs5 true false .tradition = true ∧ entfaelltNachAbs5 true false .unbedenklichkeit = true ∧ entfaelltNachAbs5 true false .kopienGenehmigungen = false ∧
    entfaelltNachAbs5 false true .kopienGenehmigungen = true ∧ entfaelltNachAbs5 false true .tradition = true ∧ entfaelltNachAbs5 false false .tradition = false ∧
    abgabeErlaubt true = .ja ∧ abgabeErlaubt false = .nein ∧ antragsberechtigt ⟨false, true, false, false⟩ = true ∧ antragsberechtigt ⟨false, false, false, false⟩ = false := by
  decide

/-! ## § 13 Abs 1 und 2: Entscheidung -/

/-- § 13 Abs 1 Satz 1: Für die Entscheidung gilt § 18, also dessen Frist von sieben Monaten. Das Ende rechnet `AMG.Zulassung.fristEnde`.
    * @key p13/abs1/satz1 -/
def entscheidungsfristEnde (k : AustrianLawLean.AVG.Fristen.Kalender) (einlangen : Grundlagen.Datum) (gehemmteTage : Nat) : AustrianLawLean.AVG.Fristen.Tag :=
  Zulassung.fristEnde k .zulassungOderRegistrierung einlangen gehemmteTage

/-- Merkmale für die neun Ablehnungsgründe des § 13 Abs 2. Jedes Feld ist wahr, wenn der Grund vorliegt. -/
structure Gruende where
  /-- Z 1: nicht zur Anmeldung berechtigt. -/
  nichtBerechtigt : Wertung
  /-- Z 2: unrichtige, unvollständige oder unzureichende Angaben oder Unterlagen. -/
  angabenMangelhaft : Wertung
  /-- Z 3: Zusammensetzung entspricht den Angaben nicht oder Qualität nicht angemessen. -/
  qualitaetMangelhaft : Wertung
  /-- Z 4: erfüllt die Voraussetzungen einer Zulassung nach § 7 oder Registrierung nach § 11. -/
  zulassungOderHomoeopathieMoeglich : Wertung
  /-- Z 5: die Voraussetzungen des § 12 Abs 2 Z 1 bis 5 sind nicht erfüllt. -/
  voraussetzungenFehlen : Wertung
  /-- Z 6: kann bei Gebrauch schädlich sein. -/
  schaedlich : Wertung
  /-- Z 7: Unbedenklichkeit der Vitamine oder Mineralstoffe nicht nachgewiesen oder § 12a Abs 4 nicht erfüllt. -/
  vitamineOderKombinationMangelhaft : Wertung
  /-- Z 8: Angaben zur Tradition unzureichend oder Wirkung nicht plausibel. -/
  traditionMangelhaft : Wertung
  /-- Z 9: Voraussetzungen des § 18a Abs 5 liegen vor. -/
  grundNachP18a : Wertung

/-- Kein Grund. -/
def keinGrund : Gruende := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- § 13 Abs 2: Ist die Registrierung abzulehnen?
    * @key p13/abs2/satz1
    * @key p13/abs2/z1
    * @key p13/abs2/z2
    * @key p13/abs2/z3
    * @key p13/abs2/z4
    * @key p13/abs2/z5
    * @key p13/abs2/z6
    * @key p13/abs2/z7
    * @key p13/abs2/z8
    * @key p13/abs2/z9 -/
def ablehnen (g : Gruende) : Wertung :=
  oder g.nichtBerechtigt (oder g.angabenMangelhaft (oder g.qualitaetMangelhaft (oder g.zulassungOderHomoeopathieMoeglich (oder g.voraussetzungenFehlen
    (oder g.schaedlich (oder g.vitamineOderKombinationMangelhaft (oder g.traditionMangelhaft g.grundNachP18a)))))))

/-- **Vorrang der Zulassung:** Erfüllt das Mittel die Voraussetzungen einer Zulassung oder homöopathischen Registrierung, ist die Registrierung abzulehnen. -/
theorem amg_vorrang_der_zulassung : ablehnen { keinGrund with zulassungOderHomoeopathieMoeglich := .ja } = .ja := by decide

/-- Jeder der neun Gründe allein genügt; ohne Grund wird nicht nach Abs 2 abgelehnt. -/
theorem amg_pflanzlich_ablehnung_beispiele :
    ablehnen keinGrund = .nein ∧ ablehnen { keinGrund with nichtBerechtigt := .ja } = .ja ∧ ablehnen { keinGrund with angabenMangelhaft := .ja } = .ja ∧
    ablehnen { keinGrund with qualitaetMangelhaft := .ja } = .ja ∧ ablehnen { keinGrund with voraussetzungenFehlen := .ja } = .ja ∧
    ablehnen { keinGrund with schaedlich := .ja } = .ja ∧ ablehnen { keinGrund with vitamineOderKombinationMangelhaft := .ja } = .ja ∧
    ablehnen { keinGrund with traditionMangelhaft := .ja } = .ja ∧ ablehnen { keinGrund with grundNachP18a := .ja } = .ja ∧
    ablehnen { keinGrund with schaedlich := .offen } = .offen := by
  decide

/-- Die Entscheidungsfrist nach § 13 Abs 1 ist die des § 18 für Registrierungen. -/
theorem amg_entscheidungsfrist_wie_zulassung (k : AustrianLawLean.AVG.Fristen.Kalender) (d : Grundlagen.Datum) (n : Nat) :
    entscheidungsfristEnde k d n = Zulassung.fristEnde k .zulassungOderRegistrierung d n := rfl

/-! ## § 13 Abs 3: Streichung aus der Liste -/

/-- Wann die Unterlagen vorgelegt wurden. -/
inductive Vorlage where
  | keine
  | am (tag : Datum)
  deriving DecidableEq, Repr

/-- § 13 Abs 3: Ist die Registrierung am Tag `heute` aufzuheben? `aufListeBeruhend`: Sie wurde nach § 12a Abs 5 Satz 2 erteilt. Läuft die Frist noch, ist sie nicht aufzuheben.
    * @key p13/abs3 -/
def aufzuheben (aufListeBeruhend : Bool) (streichung heute : Datum) (v : Vorlage) : Wertung :=
  if !aufListeBeruhend then .nein
  else if Datum.lt heute streichung then .nein
  else match v with
    | .am tag => (Fristende.rechtzeitigAvgOderArt5 (streichung.plusMonate 3) tag).nicht
    | .keine => (Fristende.rechtzeitigAvgOderArt5 (streichung.plusMonate 3) heute).nicht

/-- **Drei Monate:** Am letzten Tag noch nicht, am Tag danach schon; fällt das Ende auf ein Wochenende, läuft die Frist bis zum Montag. -/
theorem amg_streichung_frist :
    aufzuheben true ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ .keine = .nein ∧ aufzuheben true ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ .keine = .ja ∧
    aufzuheben true ⟨2026, 3, 10⟩ ⟨2026, 8, 1⟩ (.am ⟨2026, 6, 10⟩) = .nein ∧ aufzuheben true ⟨2026, 3, 10⟩ ⟨2026, 8, 1⟩ (.am ⟨2026, 6, 11⟩) = .ja ∧
    aufzuheben false ⟨2026, 3, 10⟩ ⟨2026, 8, 1⟩ .keine = .nein ∧ aufzuheben true ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ .keine = .nein ∧
    aufzuheben true ⟨2026, 3, 13⟩ ⟨2026, 6, 15⟩ .keine = .nein ∧ aufzuheben true ⟨2026, 3, 13⟩ ⟨2026, 6, 16⟩ .keine = .ja := by
  decide +kernel

/-- Der Überblick zur Unbedenklichkeit entfällt bei Monographie oder Liste. -/
theorem amg_entfall_unbedenklichkeit :
    entfaelltNachAbs5 false true .unbedenklichkeit = true ∧ entfaelltNachAbs5 true false .unbedenklichkeit = true ∧
    entfaelltNachAbs5 false false .unbedenklichkeit = false := by
  decide

end AustrianLawLean.AMG.Pflanzlich
