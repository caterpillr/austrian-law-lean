import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittel: Krisenregeln (§§ 94d, 94e AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 94d (`NOR40256859`), § 94e (`NOR40253478`).

Zitate:
* **§ 94d Abs 1:** Bei Krisen und ernstlich und erheblich gefährdeter Versorgung hat der Minister durch Verordnung „Ausnahmen von § 4, den Bestimmungen des II., III., VI. und VII. Abschnitts“ zu treffen,
  „soweit und solange dies auf Grund der besonderen Situation erforderlich ist und der Schutz des Lebens und der Gesundheit gewahrt bleibt.“
* **§ 94d Abs 3:** In der Verordnung „ist vorzusehen, dass diese spätestens ein Jahr nach ihrem Inkrafttreten außer Kraft tritt.“
* **§ 94e Abs 3:** Bevorratete Arzneispezialitäten dürfen auch nach dem Verfalldatum abgegeben werden, wenn Untersuchungen des Bundesamts ergeben haben, „dass ihre Qualität und Wirkung weiterhin gewährleistet sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit „AMG §N“ und „AMG 1983 §N“ bei Justiz, VwGH und VfGH, nur in den Rechtssätzen (nicht in den Entscheidungstexten). Für §§ 94d und 94e keine Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **§ 94d Abs 3:** Der Tag, ein Jahr nach dem Inkrafttreten, ist offen (ob die Verordnung an ihm noch gilt, legt der Text nicht fest). Früher endet sie, wenn sie selbst es so bestimmt.
* **Längere Geltung als ein Jahr:** Abs 3 richtet sich an den Minister („ist vorzusehen“). Sieht die Verordnung ein späteres oder kein Ende vor, ist sie gesetzwidrig, gilt aber, bis der Verfassungsgerichtshof sie aufhebt (Art 139 B-VG);
  ab dem Jahrestag ist das Ergebnis deshalb `offen`, nicht `nein`.

## Nicht modelliert

* @nicht-modelliert p94d/abs3/satz1: Rückwirkende Erlassung; Ermächtigung ohne eigene Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94d, 94e AMG: Krisenverordnungen (welche Abschnitte, ein Jahr), Abgabe bevorrateter, auch abgelaufener Arzneimittel, Auseinzeln von COVID-19-Impfstoff | `amg_krise_nicht_werbung_und_pharmakovigilanz`, `amg_krisenverordnung_ein_jahr`

namespace AustrianLawLean.AMG.Krise

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- Teile des Gesetzes, von denen eine Krisenverordnung abweichen könnte. -/
inductive Bereich where
  | paragraph4
  | abschnitt1
  | abschnitt2
  | abschnitt3
  | abschnitt4
  | abschnitt5
  | abschnitt6
  | abschnitt7
  | abschnitt8
  | abschnitt9
  | abschnittAbZehn
  deriving DecidableEq, Repr

/-- § 94d Abs 1: Darf die Verordnung davon abweichen? Nur von § 4 und den Abschnitten II, III, VI und VII (samt den Verordnungen dazu).
    * @key p94d/abs1/satz1 -/
def ausnehmbar : Bereich → Bool
  | .paragraph4 | .abschnitt2 | .abschnitt3 | .abschnitt6 | .abschnitt7 => true
  | _ => false

/-- § 94d Abs 1 Satz 1: Muss der Minister eine Ausnahmeverordnung erlassen?
    * @key p94d/abs1/satz2 -/
def ausnahmeVerordnungPflicht (krisensituation versorgungSonstErheblichGefaehrdet erforderlich schutzGewahrt : Wertung) : Wertung :=
  Wertung.und krisensituation (Wertung.und versorgungSonstErheblichGefaehrdet (Wertung.und erforderlich schutzGewahrt))

/-- Wem eine Versorgungs- oder Bereitstellungspflicht auferlegt werden kann (§ 94d Abs 2). -/
inductive Verpflichteter where
  | zulassungsinhaber
  | depositeur
  | hersteller
  | vollgrosshaendler
  | grosshaendler
  | oeffentlicheApotheke
  | andere
  deriving DecidableEq, Repr

/-- § 94d Abs 2: Kann eine Verordnung über Versorgungs- und Bereitstellungspflichten für diese Person erlassen werden?
    * @key p94d/abs2 -/
def versorgungsVerordnungMoeglich (p : Verpflichteter) (krisensituation versorgungSonstErheblichGefaehrdet erforderlich : Wertung) : Wertung :=
  if p = .andere then .offen
  else Wertung.und krisensituation (Wertung.und versorgungSonstErheblichGefaehrdet erforderlich)

/-- § 94d Abs 3: Gilt eine Krisenverordnung am Tag `heute` noch? `endeLautVerordnung`: letzter Tag, den die Verordnung selbst vorsieht. Will sie länger
    als ein Jahr gelten, ist sie danach gesetzwidrig; ob sie noch gilt, hängt von einer Aufhebung ab (`offen`).
    * @key p94d/abs3/satz2 -/
def verordnungGilt (inkraft endeLautVerordnung heute : Datum) : Wertung :=
  if Datum.lt heute inkraft then .nein
  else if Datum.lt endeLautVerordnung heute then .nein
  else if Datum.lt heute (Datum.plusJahre inkraft 1) then .ja
  else .offen

/-- Wer im ersten Schritt der Impfstoffverteilung abgibt (§ 94e Abs 1 Z 1). -/
inductive Abgeber where
  | hersteller
  | zulassungsinhaber
  | andere
  deriving DecidableEq, Repr

/-- Empfänger des Impfstoffs. -/
inductive Impfempfaenger where
  | gebietskoerperschaft
  /-- Von der öffentlichen Hand bestimmtes Verteilungszentrum. -/
  | verteilungszentrum
  /-- Von der öffentlichen Hand bestimmte Impfstelle. -/
  | impfstelle
  | andere
  deriving DecidableEq, Repr

/-- § 94e Abs 1 Z 1: Darf der Impfstoff gegen Neue Influenza A (H1N1) während einer von der WHO ausgerufenen Influenzapandemie direkt abgegeben werden?
    * @key p94e/abs1/satz1
    * @key p94e/abs1/z1/satz1
    * @key p94e/abs1/z1/lita
    * @key p94e/abs1/z1/litb
    * @key p94e/abs1/z1/s1 -/
def impfstoffDirektAbgabe (whoPandemieAusgerufen zugelassenH1N1Impfstoff : Bool) (von_ : Abgeber) (an_ : Impfempfaenger) : Wertung :=
  if whoPandemieAusgerufen && zugelassenH1N1Impfstoff && von_ != .andere && (an_ = .gebietskoerperschaft || an_ = .verteilungszentrum) then .ja else .offen

/-- § 94e Abs 1 Z 2: Darf von der Gebietskörperschaft oder dem Verteilungszentrum an eine Impfstelle weitergegeben werden? Dritte dürfen dabei helfen.
    * @key p94e/abs1/z2/satz1
    * @key p94e/abs1/z2/satz2 -/
def impfstoffWeitergabe (whoPandemieAusgerufen zugelassenH1N1Impfstoff : Bool) (von_ an_ : Impfempfaenger) : Wertung :=
  if whoPandemieAusgerufen && zugelassenH1N1Impfstoff && (von_ = .gebietskoerperschaft || von_ = .verteilungszentrum) && an_ = .impfstelle then .ja else .offen

/-- Wer bevorratete Arzneimittel zurückbekommen darf (§ 94e Abs 2). -/
inductive Ruecknehmer where
  | hersteller
  | depositeur
  | grosshaendler
  | oeffentlicheApotheke
  | anstaltsapotheke
  | andere
  deriving DecidableEq, Repr

/-- § 94e Abs 2: Darf ein für Krisen vorrätig gehaltenes Arzneimittel in der Originalpackung zurückgegeben werden?
    * @key p94e/abs2 -/
def krisenVorratRueckgabe (alsKrisenVorratAnStellenNach57Abs1 originalverpackung : Bool) (an_ : Ruecknehmer) : Wertung :=
  if alsKrisenVorratAnStellenNach57Abs1 && originalverpackung && an_ != .andere then .ja else .offen

/-- Wofür abgelaufene Ware verwendet werden soll. -/
inductive Verwendung where
  | vorraetigHalten
  | abgabeZurVorratshaltung
  | abgabeBeiKonkreterGefahr (gefahrEingetreten : Bool)
  deriving DecidableEq, Repr

/-- § 94e Abs 3: Darf eine Arzneispezialität aus dem Krisenvorrat einer Gebietskörperschaft auch nach dem Verfalldatum weiter verwendet werden? Nur wenn das Bundesamt fachlich Qualität und Wirkung festgestellt hat;
    sonst sagt diese Regel nichts.
    * @key p94e/abs3 -/
def abgelaufenAusKrisenvorrat (vorratEinerGebietskoerperschaft basgQualitaetFestgestellt : Bool) (v : Verwendung) : Wertung :=
  if vorratEinerGebietskoerperschaft && basgQualitaetFestgestellt then
    match v with
    | .vorraetigHalten | .abgabeZurVorratshaltung => .ja
    | .abgabeBeiKonkreterGefahr g => if g then .ja else .offen
  else .offen

/-- Welche Packung geöffnet werden soll (§ 94e Abs 4). -/
inductive Packung where
  | covid19Impfstoff
  | zurVerimpfungNotwendig
  | andere
  deriving DecidableEq, Repr

/-- § 94e Abs 4: Darf der Arzneimittel-Großhändler die Handelspackung öffnen und Dosen auszählen? Bei Abgabe von COVID-19-Impfstoffen an Gebietskörperschaften.
    * @key p94e/abs4/satz1
    * @key p94e/abs4/z1
    * @key p94e/abs4/z2
    * @key p94e/abs4/s1 -/
def auseinzelnErlaubt (grosshaendler anGebietskoerperschaftCovidAbgabe : Bool) (p : Packung) : Wertung :=
  if grosshaendler && anGebietskoerperschaftCovidAbgabe && p != .andere then .ja else .offen

/-- Werbung (V.) und Pharmakovigilanz (IX.) sind nicht ausnehmbar. -/
theorem amg_krise_nicht_werbung_und_pharmakovigilanz :
    ausnehmbar .paragraph4 = true ∧ ausnehmbar .abschnitt2 = true ∧ ausnehmbar .abschnitt3 = true ∧ ausnehmbar .abschnitt6 = true ∧ ausnehmbar .abschnitt7 = true ∧
    ausnehmbar .abschnitt1 = false ∧ ausnehmbar .abschnitt4 = false ∧ ausnehmbar .abschnitt5 = false ∧ ausnehmbar .abschnitt8 = false ∧
    ausnehmbar .abschnitt9 = false ∧ ausnehmbar .abschnittAbZehn = false := by decide

/-- Inkraft am 1. März 2027: gilt noch am 29. Februar 2028, ab dem 1. März 2028 offen, weil ein späteres Ende gesetzwidrig, aber bis zur Aufhebung wirksam wäre; ein früheres Ende der Verordnung geht vor. -/
theorem amg_krisenverordnung_ein_jahr :
    verordnungGilt ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ ⟨2027, 2, 28⟩ = .nein ∧ verordnungGilt ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    verordnungGilt ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ ⟨2028, 2, 29⟩ = .ja ∧ verordnungGilt ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ ⟨2028, 3, 1⟩ = .offen ∧
    verordnungGilt ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ ⟨2028, 3, 2⟩ = .offen ∧ verordnungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = .ja ∧
    verordnungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = .nein := by decide +kernel

/-- Pflicht und Möglichkeit, Verteilung, Rückgabe und Auseinzeln. -/
theorem amg_krise_uebrige :
    ausnahmeVerordnungPflicht .ja .ja .ja .ja = .ja ∧ ausnahmeVerordnungPflicht .ja .ja .ja .nein = .nein ∧ ausnahmeVerordnungPflicht .nein .ja .ja .ja = .nein ∧
    ausnahmeVerordnungPflicht .ja .nein .ja .ja = .nein ∧ ausnahmeVerordnungPflicht .ja .ja .nein .ja = .nein ∧ ausnahmeVerordnungPflicht .ja .offen .ja .ja = .offen ∧
    versorgungsVerordnungMoeglich .oeffentlicheApotheke .ja .ja .ja = .ja ∧ versorgungsVerordnungMoeglich .hersteller .nein .ja .ja = .nein ∧
    versorgungsVerordnungMoeglich .andere .ja .ja .ja = .offen ∧
    versorgungsVerordnungMoeglich .hersteller .ja .nein .ja = .nein ∧ versorgungsVerordnungMoeglich .hersteller .ja .ja .nein = .nein ∧
    impfstoffDirektAbgabe true true .hersteller .gebietskoerperschaft = .ja ∧ impfstoffDirektAbgabe true true .zulassungsinhaber .verteilungszentrum = .ja ∧
    impfstoffDirektAbgabe false true .hersteller .gebietskoerperschaft = .offen ∧ impfstoffDirektAbgabe true false .hersteller .gebietskoerperschaft = .offen ∧
    impfstoffDirektAbgabe true true .andere .gebietskoerperschaft = .offen ∧ impfstoffDirektAbgabe true true .hersteller .impfstelle = .offen ∧
    impfstoffWeitergabe true true .gebietskoerperschaft .impfstelle = .ja ∧ impfstoffWeitergabe true true .verteilungszentrum .impfstelle = .ja ∧
    impfstoffWeitergabe true true .andere .impfstelle = .offen ∧ impfstoffWeitergabe true true .gebietskoerperschaft .andere = .offen ∧
    impfstoffWeitergabe false true .gebietskoerperschaft .impfstelle = .offen ∧ impfstoffWeitergabe true false .gebietskoerperschaft .impfstelle = .offen ∧
    krisenVorratRueckgabe true true .oeffentlicheApotheke = .ja ∧ krisenVorratRueckgabe true true .andere = .offen ∧
    krisenVorratRueckgabe false true .hersteller = .offen ∧ krisenVorratRueckgabe true false .hersteller = .offen ∧
    abgelaufenAusKrisenvorrat true true .vorraetigHalten = .ja ∧ abgelaufenAusKrisenvorrat true true .abgabeZurVorratshaltung = .ja ∧
    abgelaufenAusKrisenvorrat true true (.abgabeBeiKonkreterGefahr true) = .ja ∧ abgelaufenAusKrisenvorrat true true (.abgabeBeiKonkreterGefahr false) = .offen ∧
    abgelaufenAusKrisenvorrat true false .vorraetigHalten = .offen ∧ abgelaufenAusKrisenvorrat false true .vorraetigHalten = .offen ∧
    auseinzelnErlaubt true true .covid19Impfstoff = .ja ∧ auseinzelnErlaubt true true .zurVerimpfungNotwendig = .ja ∧ auseinzelnErlaubt true true .andere = .offen ∧
    auseinzelnErlaubt false true .covid19Impfstoff = .offen ∧ auseinzelnErlaubt true false .covid19Impfstoff = .offen := by decide

end AustrianLawLean.AMG.Krise
