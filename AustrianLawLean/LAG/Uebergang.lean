import AustrianLawLean.LAG.Elternkarenz

/-!
# Landarbeitsgesetz 2021: Übergang, Vollziehung, Inkrafttreten, Ausnahmen (§§ 428 bis 431 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 428 (`NOR40261128`), § 429 (`NOR40233048`), § 430 (`NOR40280861`), § 431 (`NOR40233050`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1); die Inkrafttretensdaten späterer Novellen rechnet `lag_inKraft`.

Zitate:
* **§ 428 Abs 1:** „Ansprüche, die Arbeitnehmerinnen und Arbeitnehmer bis zum Ablauf des 30. Juni 2021“
* **§ 428 Abs 3:** „In jenen Ländern in denen keine Ausführungsbestimmungen“
* **§ 430 Abs 22 Satz 2:** „an die Stelle von Regelungen über Kündigungsfristen, die kürzer als zwei Wochen sind, Kündigungsfristen im Ausmaß von zwei Wochen treten“

## Rechtsprechung

Nicht abgefragt: Übergangsbestimmungen.

## Vergleich mit dem ArbVG

Kein Vergleich; die Bestimmungen sind Besonderheiten des LAG.

## Bereits anderswo gerechnet

* § 428 Abs 4: `LAG.Gleichbehandlung.lag_berichtspflicht`, `lag_berichtBis`.
* § 430 Abs 8 Satz 2: `LAG.Elternkarenz.neuesKarenzrecht`.
* § 430 Abs 19 Satz 2: `LAG.Kollektivvertrag`.

## Annahmen (Lesarten)

* § 430 Abs 16, 17: „vor Ablauf des 31. März 2025 vereinbart“ schließt den 31. März ein.
* § 430 Abs 22: „neu aufgenommen“ zwischen 1. Jänner 2018 und 30. Juni 2025, Randtage eingeschlossen.

## Nicht modelliert

* `@nicht-modelliert 20011524/p428/abs8: Fortbestand der Bestellungen ohne eigene Bedingung`
* `@nicht-modelliert 20011524/p428/abs9: Kollektivverträge zur Lehrlingsentschädigung bleiben unberührt; Inhalt je Land`
* `@nicht-modelliert 20011524/p428/abs12: Bescheide bleiben aufrecht, ohne eigene Bedingung`
* `@nicht-modelliert 20011524/p429/t1/satz1: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/satz1: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/lita: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/litb: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/litc: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/litd: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/lite: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/litf: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z1/litg: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p429/z2: Vollziehungsklausel`
* `@nicht-modelliert 20011524/p430/abs6: Inkrafttreten hängt vom Kundmachungstag ab`
* `@nicht-modelliert 20011524/p430/abs10: Inkrafttreten hängt vom Kundmachungstag ab`
* `@nicht-modelliert 20011524/p430/abs11/satz1: Inkrafttreten hängt vom Kundmachungstag ab`
* `@nicht-modelliert 20011524/p430/abs11/satz2: Inkrafttreten hängt vom Kundmachungstag ab; die Regel steht in LAG.Arbeitsvertrag`
* `@nicht-modelliert 20011524/p430/abs12: Inkrafttreten hängt vom Kundmachungstag ab`
* `@nicht-modelliert 20011524/p430/abs14/satz3: Inkrafttreten hängt vom Kundmachungstag ab`
* `@nicht-modelliert 20011524/p430/abs15: Inkrafttreten hängt vom Kundmachungstag ab`
* `@nicht-modelliert 20011524/p430/abs19/satz3: Erstreckung der Kollektivvertragsfähigkeit ohne eigene Bedingung`
* `@nicht-modelliert 20011524/p430/abs19/satz4: Geltungsbereich bestehender Kollektivverträge bleibt unberührt`
* `@nicht-modelliert 20011524/p431/abs4/satz1: Befristung und Auflagen im Ermessen der Behörde`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 428 bis 431 LAG (Übergang, Inkrafttreten, Ausnahmen) | `lag_uebergang_inkraft_rand`, `lag_uebergang_einigungskommission`, `lag_uebergang_kvFrist`, `lag_uebergang_ausnahme`

namespace AustrianLawLean.LAG.Uebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.LAG.Elternkarenz (neuesKarenzrecht)

/-! ## Übergang (§ 428) und außer Kraft getretene Vorschriften -/

/-- § 430 Abs 1 bis 3: Gilt am `tag` noch das alte Recht (LAG 1984 und Landarbeitsordnungen)? Bis 30. Juni 2021.
    @key 20011524/p430/abs1/satz1, 20011524/p430/abs2, 20011524/p430/abs3/satz1
    @key 20011524/p430/abs3/z1, 20011524/p430/abs3/z2, 20011524/p430/abs3/z3, 20011524/p430/abs3/z4/satz1, 20011524/p430/abs3/z4/satz2
    @key 20011524/p430/abs3/z5, 20011524/p430/abs3/z6, 20011524/p430/abs3/z7, 20011524/p430/abs3/z8, 20011524/p430/abs3/z9, 20011524/p430/abs3/z10 -/
def lag_altesRechtGilt (tag : Datum) : Bool := Datum.lt tag ⟨2021, 7, 1⟩

/-- § 428 Abs 1: Bis 30. Juni 2021 erworbene Ansprüche bleiben aufrecht; über spätere sagt der Absatz nichts.
    @key 20011524/p428/abs1 -/
def lag_anspruchBleibt (erworben : Datum) : Wertung := if lag_altesRechtGilt erworben then ja else offen

/-- § 428 Abs 2: Die Ausführungsbestimmungen zu §§ 14a Abs 2, 14c, 14d und 40g Abs 2 bis 5 LAG 1984 gelten weiter für noch nicht verjährte Sachverhalte vor dem 1. Jänner 2017. Nur für sie antwortet die Funktion.
    @key 20011524/p428/abs2 -/
def lag_altesStrafrecht (sachverhalt : Datum) (verjaehrt : Bool) : Wertung :=
  if Datum.lt sachverhalt ⟨2017, 1, 1⟩ && !verjaehrt then ja else offen

/-- § 428 Abs 3: In Ländern ohne Ausführungsbestimmungen zu § 26i LAG 1984 gilt § 43 Abs 1 Satz 3 seit dem 1. Juli 2021 für ab dem 1. Februar 2020 geborene, adoptierte oder in Pflege genommene Kinder.
    @key 20011524/p428/abs3 -/
def lag_p43Satz3 (landOhneAusfuehrung : Bool) (kind : Datum) : Wertung :=
  if landOhneAusfuehrung then ofBool (Datum.le ⟨2020, 2, 1⟩ kind) else offen

/-- § 428 Abs 5: Abschnitt 20 gilt bis 31. März 2022 als eingehalten, wenn das Verhalten dem alten Recht entsprochen hätte.
    @key 20011524/p428/abs5 -/
def lag_abschnitt20Eingehalten (tag : Datum) (altRechtEntsprochen : Bool) : Wertung :=
  if altRechtEntsprochen && Datum.le tag ⟨2022, 3, 31⟩ then ja else offen

/-- § 428 Abs 6 und 7: Muss die Fachkenntnis nachgewiesen sein? Früher erforderliche ja; neu erforderliche erst nach dem 1. Juli 2022. Alte Nachweise zählen.
    @key 20011524/p428/abs6/satz1, 20011524/p428/abs6/satz2, 20011524/p428/abs7 -/
def lag_nachweisNoetig (tag : Datum) (fruehererNachweisNoetig : Bool) : Bool := fruehererNachweisNoetig || Datum.lt ⟨2022, 7, 1⟩ tag

/-- § 428 Abs 13: Bestehen die am 1. Juli 2021 eingerichteten Organe noch? Bis zum letzten Tag der Tätigkeitsdauer, ohne Verschiebung bei freien Tagen. Vor dem 1. Juli 2021 `offen`.
    @key 20011524/p428/abs13 -/
def lag_altOrganBesteht (tag taetigkeitsEnde : Datum) : Wertung :=
  if lag_altesRechtGilt tag then offen else ofBool (Datum.le tag taetigkeitsEnde)

/-- § 428 Abs 14 und § 430 Abs 4 Satz 3: Gilt eine alte Verordnung weiter? Solange sie nicht aufgehoben und nicht durch eine neue ersetzt ist.
    @key 20011524/p428/abs14, 20011524/p430/abs4/satz3 -/
def lag_altVerordnungGilt (ausdruecklichAufgehoben neueErlassen : Bool) : Bool := !ausdruecklichAufgehoben && !neueErlassen

/-- Wer ein Verfahren zur Betriebsverfassung erledigt. -/
inductive Stelle where
  | erledigt
  | einigungskommission
  | obereinigungskommission
  deriving DecidableEq, Repr

/-- § 428 Abs 10: Am 1. Juli 2021 anhängige Verfahren: die befasste Einigungskommission bis 30. Juni 2022, danach und nach Aufhebung durch VwGH oder VfGH die Obereinigungskommission, nach altem Recht.
    @key 20011524/p428/abs10/satz1, 20011524/p428/abs10/satz2, 20011524/p428/abs10/satz3 -/
def lag_verfahrensStelle (tag : Datum) (rechtskraeftigErledigt nachHoechstgerichtNeu : Bool) : Stelle :=
  if rechtskraeftigErledigt && !nachHoechstgerichtNeu then .erledigt
  else if Datum.lt ⟨2022, 6, 30⟩ tag then .obereinigungskommission else .einigungskommission

/-- § 428 Abs 11: Sonstige beim Inkrafttreten anhängige Verwaltungsverfahren laufen nach altem Recht, außer sie betreffen Ausnahmen von außer Kraft tretenden Bestimmungen.
    @key 20011524/p428/abs11/satz1, 20011524/p428/abs11/satz2 -/
def lag_verfahrenAltesRecht (anhaengigBeiInkrafttreten ausnahmeVonWegfallenden : Bool) : Bool := anhaengigBeiInkrafttreten && !ausnahmeVonWegfallenden

/-! ## Inkrafttreten (§ 430) -/

/-- Bestimmungen des § 430 mit festem Inkrafttretensdatum. -/
inductive Novelle where
  /-- Abs 5 (§§ 115, 194, 245, 246, 250a, 338, 354). -/
  | abs5
  /-- Abs 7, 8 Satz 1, 9 (1. November 2023). -/
  | elternRecht2023
  /-- Abs 13 Satz 1 (§ 87 Abs 5, rückwirkend). -/
  | p87abs5
  /-- Abs 14 Satz 1 (§§ 13, 257, 345). -/
  | telearbeit2025
  /-- Abs 16 Satz 1, 17 Satz 1 und 4 (1. April 2025). -/
  | bildung2025
  /-- Abs 18, 19 Satz 1, 20, 21 (1. Jänner 2026). -/
  | jaenner2026
  /-- Abs 22 Satz 1 (§ 107 Abs 2, 4, rückwirkend). -/
  | kuendigungKv
  /-- Abs 23 (§ 95). -/
  | p95
  deriving DecidableEq, Repr

/-- § 430: Inkrafttretenstag. -/
def lag_stichtag : Novelle → Datum
  | .abs5 => ⟨2022, 7, 1⟩
  | .elternRecht2023 => ⟨2023, 11, 1⟩
  | .p87abs5 => ⟨2022, 9, 1⟩
  | .telearbeit2025 => ⟨2025, 1, 1⟩
  | .bildung2025 => ⟨2025, 4, 1⟩
  | .jaenner2026 => ⟨2026, 1, 1⟩
  | .kuendigungKv => ⟨2025, 7, 1⟩
  | .p95 => ⟨2028, 1, 1⟩

/-- § 430 Abs 5, 7, 8, 9, 13, 14, 16 bis 23: Gilt die Fassung am `tag` schon?
    @key 20011524/p430/abs5, 20011524/p430/abs7, 20011524/p430/abs8/satz1, 20011524/p430/abs13/satz1, 20011524/p430/abs14/satz1
    @key 20011524/p430/abs16/satz1, 20011524/p430/abs17/satz1, 20011524/p430/abs17/satz4, 20011524/p430/abs18, 20011524/p430/abs19/satz1
    @key 20011524/p430/abs21, 20011524/p430/abs22/satz1, 20011524/p430/abs23 -/
def lag_inKraft (n : Novelle) (tag : Datum) : Bool := Datum.le (lag_stichtag n) tag

/-- § 430 Abs 1 Satz 2 und Abs 3a: § 107 nur für Kündigungen ab 1. Oktober 2021; vorher gelten die alten Ausführungsbestimmungen.
    @key 20011524/p430/abs1/satz2, 20011524/p430/abs3a -/
def lag_p107Anwendbar (kuendigung : Datum) : Bool := Datum.le ⟨2021, 10, 1⟩ kuendigung

/-- § 430 Abs 4 Satz 1: Von wann an kann eine Verordnung erlassen werden? Ab dem Tag nach der Kundmachung.
    @key 20011524/p430/abs4/satz1 -/
def lag_verordnungErlassbar (kundmachung erlassen : Datum) : Bool := Datum.lt kundmachung erlassen

/-- § 430 Abs 4 Satz 2: Wann tritt sie frühestens in Kraft? Nicht vor dem 1. Juli 2021.
    @key 20011524/p430/abs4/satz2 -/
def lag_verordnungWirksamAb (gewollt : Datum) : Datum := if Datum.lt gewollt ⟨2021, 7, 1⟩ then ⟨2021, 7, 1⟩ else gewollt

/-- § 430 Abs 8 Satz 2: Neues Karenzrecht nach dem Geburtstag des Kindes.
    @key 20011524/p430/abs8/satz2 -/
def lag_neuesKarenzrecht (kind : Datum) : Bool := neuesKarenzrecht kind

/-- § 430 Abs 8 Satz 3 und Abs 9: Elternteilzeit nach der Bekanntgabe, Entgeltfortzahlung nach Arbeitsverhinderung ab dem 1. November 2023.
    @key 20011524/p430/abs8/satz3, 20011524/p430/abs9 -/
def lag_abNovember2023 (anknuepfung : Datum) : Bool := lag_inKraft .elternRecht2023 anknuepfung

/-- § 430 Abs 13: § 87 Abs 5 für Zeitpunkte nach § 120 Z 3 ASVG ab 1. September 2022; lagen sie vor der Kundmachung, nur mit bewilligtem Antrag.
    @key 20011524/p430/abs13/satz2 -/
def lag_p87abs5Anwendbar (zeitpunkt : Datum) (vorKundmachung antragBewilligt : Bool) : Bool :=
  lag_inKraft .p87abs5 zeitpunkt && (!vorKundmachung || antragBewilligt)

/-- § 430 Abs 14 Satz 2: § 13 neu für ab 2025 geschlossene Vereinbarungen und bestehende nach § 13 Abs 2 alt.
    @key 20011524/p430/abs14/satz2 -/
def lag_p13Neu (abschluss : Datum) (bestandNachAltemAbs2 : Bool) : Bool := lag_inKraft .telearbeit2025 abschluss || bestandNachAltemAbs2

/-- § 430 Abs 16, 17: Bleibt die alte Bestimmung (§§ 59, 86 Abs 8, 87 Abs 8 und 9) für vor Ablauf des 31. März 2025 Vereinbartes mit laufender Förderung?
    @key 20011524/p430/abs16/satz2, 20011524/p430/abs17/satz2, 20011524/p430/abs17/satz3, 20011524/p430/abs17/satz5 -/
def lag_altesBildungsrecht (vereinbart : Datum) (gefoerdert : Bool) : Bool := Datum.le vereinbart ⟨2025, 3, 31⟩ && gefoerdert

/-- § 430 Abs 20: Bleibt eine von § 107 Abs 6 abweichende Vereinbarung eines freien Dienstverhältnisses aufrecht, die mit Ablauf des 31. Dezember 2025 bestand? `abschluss`: Tag der Vereinbarung, die an diesem Tag noch galt.
    @key 20011524/p430/abs20 -/
def lag_altVereinbarungBleibt (abschluss : Datum) (abweichend : Bool) : Bool := Datum.lt abschluss ⟨2026, 1, 1⟩ && abweichend

/-- § 430 Abs 22 Satz 2: Kündigungsfrist in Tagen aus einer abweichenden Kollektivvertragsregel, die von 2018 bis 30. Juni 2025 neu aufgenommen wurde: mindestens zwei Wochen; längere bleiben. Sonst `none`. § 10 Abs 1 bleibt unberührt.
    @key 20011524/p430/abs22/satz2 -/
def lag_kvKuendigungsfrist (aufgenommen : Datum) (ordnungsgemaessKundgemacht : Bool) (tage : Nat) : Option Nat :=
  if Datum.le ⟨2018, 1, 1⟩ aufgenommen && Datum.le aufgenommen ⟨2025, 6, 30⟩ && ordnungsgemaessKundgemacht then some (max tage 14) else none

/-- § 430 Abs 22 Z 1 und 2: Nach der Kundmachung darf der Geltungsbereich nicht ausgedehnt werden; befristete Regeln dürfen verlängert werden.
    @key 20011524/p430/abs22/z1, 20011524/p430/abs22/z2 -/
def lag_kvAenderung (geltungsbereichAusgedehnt nurBefristetVerlaengert : Bool) : Wertung :=
  if geltungsbereichAusgedehnt then nein else if nurBefristetVerlaengert then ja else offen

/-- § 430 Abs 22 Z 3: Neue Abweichungen bei wirksam kürzeren Fristen: gleicher Geltungsbereich, gleiche Parteien, nicht ungünstiger.
    @key 20011524/p430/abs22/z3 -/
def lag_kvNeueAbweichung (wirksamKuerzerBisher gleicherBereich gleicheParteien : Bool) (unguenstiger : Wertung) : Wertung :=
  if wirksamKuerzerBisher && gleicherBereich && gleicheParteien then .nicht unguenstiger else offen

/-! ## Ausnahmen vom Arbeitnehmerschutz (§ 431) -/

/-- § 431 Abs 1: Darf die Verordnung zu Abschnitt 20 von den Anforderungen der Unterabschnitte 20a bis 20f abweichen? Aus wichtigen Gründen und bei gewährleisteter Sicherheit.
    @key 20011524/p431/abs1 -/
def lag_voAbweichung (wichtigeGruende sicherheitGewaehrleistet : Wertung) : Wertung :=
  wichtigeGruende.und sicherheitGewaehrleistet

/-- § 431 Abs 2 und 3: Darf die Bezirksverwaltungsbehörde im Einzelfall ausnehmen? Begründeter Antrag, Schutz gewährleistet oder gleichwertige Maßnahme, nicht in der Verordnung ausgeschlossen.
    `verordnung20b20e`: Es geht um eine Verordnung zu den Unterabschnitten 20b bis 20e; zu anderen sagt Abs 2 nichts (`offen`).
    @key 20011524/p431/abs2/satz1, 20011524/p431/abs2/z1, 20011524/p431/abs2/z2, 20011524/p431/abs3 -/
def lag_bvbAusnahmeZulaessig (verordnung20b20e begruendeterAntrag : Bool) (schutzGewaehrleistet gleichwertigeMassnahme : Wertung) (ausgeschlossen : Bool) : Wertung :=
  if !verordnung20b20e then offen
  else (ofBool (begruendeterAntrag && !ausgeschlossen)).und (schutzGewaehrleistet.oder gleichwertigeMassnahme)

/-- § 431 Abs 4 Satz 2: Muss die Ausnahme aufgehoben werden? Bei nicht eingehaltenen Auflagen oder weggefallenen Voraussetzungen.
    @key 20011524/p431/abs4/satz2 -/
def lag_ausnahmeAufheben (auflagenEingehalten voraussetzungenVorhanden : Bool) : Bool := !auflagenEingehalten || !voraussetzungenVorhanden

/-- § 431 Abs 5: Bleibt die Ausnahme bei einem Wechsel der Arbeitgeberin bzw. des Arbeitgebers wirksam? Bei unverändertem Sachverhalt ja.
    @key 20011524/p431/abs5 -/
def lag_ausnahmeNachWechsel (sachverhaltGeaendert : Bool) : Wertung := if sachverhaltGeaendert then offen else ja

/-! ## Sätze -/

/-- Inkrafttretenstage: Vortag nein, Tag ja. -/
theorem lag_uebergang_inkraft_rand :
    lag_inKraft .abs5 ⟨2022, 6, 30⟩ = false ∧ lag_inKraft .abs5 ⟨2022, 7, 1⟩ = true ∧
    lag_inKraft .elternRecht2023 ⟨2023, 10, 31⟩ = false ∧ lag_inKraft .elternRecht2023 ⟨2023, 11, 1⟩ = true ∧
    lag_inKraft .p87abs5 ⟨2022, 8, 31⟩ = false ∧ lag_inKraft .p87abs5 ⟨2022, 9, 1⟩ = true ∧
    lag_inKraft .telearbeit2025 ⟨2024, 12, 31⟩ = false ∧ lag_inKraft .telearbeit2025 ⟨2025, 1, 1⟩ = true ∧
    lag_inKraft .bildung2025 ⟨2025, 3, 31⟩ = false ∧ lag_inKraft .bildung2025 ⟨2025, 4, 1⟩ = true ∧
    lag_inKraft .jaenner2026 ⟨2025, 12, 31⟩ = false ∧ lag_inKraft .jaenner2026 ⟨2026, 1, 1⟩ = true ∧
    lag_inKraft .kuendigungKv ⟨2025, 6, 30⟩ = false ∧ lag_inKraft .kuendigungKv ⟨2025, 7, 1⟩ = true ∧
    lag_inKraft .p95 ⟨2027, 12, 31⟩ = false ∧ lag_inKraft .p95 ⟨2028, 1, 1⟩ = true ∧
    lag_p107Anwendbar ⟨2021, 9, 30⟩ = false ∧ lag_p107Anwendbar ⟨2021, 10, 1⟩ = true ∧
    lag_altesRechtGilt ⟨2021, 6, 30⟩ = true ∧ lag_altesRechtGilt ⟨2021, 7, 1⟩ = false := by decide

/-- Die Übergangsfristen des § 428 an ihren Rändern. -/
theorem lag_uebergang_altfaelle :
    lag_anspruchBleibt ⟨2021, 6, 30⟩ = ja ∧ lag_anspruchBleibt ⟨2021, 7, 1⟩ = offen ∧
    lag_altesStrafrecht ⟨2016, 12, 31⟩ false = ja ∧ lag_altesStrafrecht ⟨2017, 1, 1⟩ false = offen ∧ lag_altesStrafrecht ⟨2016, 12, 31⟩ true = offen ∧
    lag_p43Satz3 true ⟨2020, 1, 31⟩ = nein ∧ lag_p43Satz3 true ⟨2020, 2, 1⟩ = ja ∧ lag_p43Satz3 false ⟨2020, 2, 1⟩ = offen ∧
    lag_abschnitt20Eingehalten ⟨2022, 3, 31⟩ true = ja ∧ lag_abschnitt20Eingehalten ⟨2022, 4, 1⟩ true = offen ∧
    lag_abschnitt20Eingehalten ⟨2022, 3, 31⟩ false = offen ∧
    lag_nachweisNoetig ⟨2022, 7, 1⟩ false = false ∧ lag_nachweisNoetig ⟨2022, 7, 2⟩ false = true ∧ lag_nachweisNoetig ⟨2021, 7, 1⟩ true = true ∧
    lag_altOrganBesteht ⟨2021, 6, 30⟩ ⟨2024, 3, 1⟩ = offen ∧ lag_altOrganBesteht ⟨2021, 7, 1⟩ ⟨2024, 3, 1⟩ = ja ∧ lag_altOrganBesteht ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ = ja ∧
    lag_altOrganBesteht ⟨2024, 3, 2⟩ ⟨2024, 3, 1⟩ = nein ∧ lag_altOrganBesteht ⟨2024, 3, 4⟩ ⟨2024, 3, 3⟩ = nein ∧
    lag_altVerordnungGilt false false = true ∧ lag_altVerordnungGilt true false = false ∧ lag_altVerordnungGilt false true = false ∧
    lag_verfahrenAltesRecht true false = true ∧ lag_verfahrenAltesRecht true true = false ∧ lag_verfahrenAltesRecht false false = false := by decide +kernel

/-- Einigungskommission bis 30. Juni 2022, danach Obereinigungskommission. -/
theorem lag_uebergang_einigungskommission :
    lag_verfahrensStelle ⟨2022, 6, 30⟩ false false = .einigungskommission ∧ lag_verfahrensStelle ⟨2022, 7, 1⟩ false false = .obereinigungskommission ∧
    lag_verfahrensStelle ⟨2022, 7, 1⟩ true false = .erledigt ∧ lag_verfahrensStelle ⟨2022, 7, 1⟩ true true = .obereinigungskommission ∧
    lag_verfahrensStelle ⟨2022, 6, 30⟩ true true = .einigungskommission ∧ lag_verfahrensStelle ⟨2022, 6, 30⟩ true false = .erledigt := by decide

/-- Abweichende Kollektivvertragsfristen: mindestens zwei Wochen. -/
theorem lag_uebergang_kvFrist :
    lag_kvKuendigungsfrist ⟨2018, 1, 1⟩ true 7 = some 14 ∧ lag_kvKuendigungsfrist ⟨2025, 6, 30⟩ true 21 = some 21 ∧
    lag_kvKuendigungsfrist ⟨2017, 12, 31⟩ true 7 = none ∧ lag_kvKuendigungsfrist ⟨2025, 7, 1⟩ true 7 = none ∧
    lag_kvKuendigungsfrist ⟨2020, 1, 1⟩ false 7 = none ∧
    lag_kvAenderung true true = nein ∧ lag_kvAenderung false true = ja ∧ lag_kvAenderung false false = offen ∧
    lag_kvNeueAbweichung true true true nein = ja ∧ lag_kvNeueAbweichung true true true ja = nein ∧ lag_kvNeueAbweichung false true true nein = offen ∧
    lag_kvNeueAbweichung true false true nein = offen ∧ lag_kvNeueAbweichung true true false nein = offen := by decide +kernel

/-- Verordnungen, Vereinbarungen und altes Bildungsrecht an den Stichtagen. -/
theorem lag_uebergang_stichtage :
    lag_verordnungErlassbar ⟨2021, 5, 1⟩ ⟨2021, 5, 1⟩ = false ∧ lag_verordnungErlassbar ⟨2021, 5, 1⟩ ⟨2021, 5, 2⟩ = true ∧
    lag_verordnungWirksamAb ⟨2021, 6, 30⟩ = ⟨2021, 7, 1⟩ ∧ lag_verordnungWirksamAb ⟨2021, 7, 2⟩ = ⟨2021, 7, 2⟩ ∧
    lag_neuesKarenzrecht ⟨2023, 10, 31⟩ = false ∧ lag_neuesKarenzrecht ⟨2023, 11, 1⟩ = true ∧
    lag_abNovember2023 ⟨2023, 10, 31⟩ = false ∧ lag_abNovember2023 ⟨2023, 11, 1⟩ = true ∧
    lag_p87abs5Anwendbar ⟨2022, 9, 1⟩ false false = true ∧ lag_p87abs5Anwendbar ⟨2022, 9, 1⟩ true false = false ∧
    lag_p87abs5Anwendbar ⟨2022, 9, 1⟩ true true = true ∧ lag_p87abs5Anwendbar ⟨2022, 8, 31⟩ true true = false ∧
    lag_p13Neu ⟨2024, 12, 31⟩ false = false ∧ lag_p13Neu ⟨2025, 1, 1⟩ false = true ∧ lag_p13Neu ⟨2024, 12, 31⟩ true = true ∧
    lag_altesBildungsrecht ⟨2025, 3, 31⟩ true = true ∧ lag_altesBildungsrecht ⟨2025, 4, 1⟩ true = false ∧ lag_altesBildungsrecht ⟨2025, 3, 31⟩ false = false ∧
    lag_altVereinbarungBleibt ⟨2025, 12, 31⟩ true = true ∧ lag_altVereinbarungBleibt ⟨2026, 1, 1⟩ true = false ∧
    lag_altVereinbarungBleibt ⟨2025, 12, 31⟩ false = false := by decide +kernel

/-- Ausnahme nur mit Antrag und Schutz; sie bleibt beim Arbeitgeberwechsel bei gleichem Sachverhalt. -/
theorem lag_uebergang_ausnahme :
    lag_voAbweichung nein ja = nein ∧ lag_voAbweichung ja ja = ja ∧ lag_voAbweichung ja offen = offen ∧ lag_voAbweichung ja nein = nein ∧
    lag_bvbAusnahmeZulaessig true true ja nein false = ja ∧ lag_bvbAusnahmeZulaessig true true nein ja false = ja ∧
    lag_bvbAusnahmeZulaessig true true nein nein false = nein ∧ lag_bvbAusnahmeZulaessig true false ja ja false = nein ∧
    lag_bvbAusnahmeZulaessig true true ja ja true = nein ∧ lag_bvbAusnahmeZulaessig true true offen nein false = offen ∧
    lag_bvbAusnahmeZulaessig false true ja ja false = offen ∧
    lag_ausnahmeAufheben true true = false ∧ lag_ausnahmeAufheben false true = true ∧ lag_ausnahmeAufheben true false = true ∧
    lag_ausnahmeNachWechsel false = ja ∧ lag_ausnahmeNachWechsel true = offen := by decide

end AustrianLawLean.LAG.Uebergang
