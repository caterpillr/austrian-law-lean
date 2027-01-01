import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.GlBG.Belaestigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Landarbeitsgesetz 2021: Gleichbehandlung in der Arbeitswelt (§§ 133 bis 141 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 133 (`NOR40255870`), § 134 (`NOR40232753`), § 135 (`NOR40232754`), § 135a (`NOR40255873`), § 136 (`NOR40232755`), § 137 (`NOR40232756`), § 138 (`NOR40232757`), § 139 (`NOR40232758`), § 140 (`NOR40232759`), § 141 (`NOR40232760`).

Zitate:
* **§ 134 Abs 1 LAG** (gekürzt): „Auf Grund des Geschlechtes, insbesondere unter Bezugnahme auf den Familienstand oder den Umstand, ob jemand Kinder hat, darf im Zusammenhang mit einem Arbeitsverhältnis niemand unmittelbar oder mittelbar diskriminiert werden“.
* **§ 138 Abs 2 LAG** (gekürzt): das Verhalten muss „für die betroffene Person unerwünscht“ sein.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt. Entscheidungen zum GlBG sind Entscheidungen zu einem anderen Gesetz.

## Vergleich mit dem GlBG

| LAG | GlBG | Ergebnis |
|---|---|---|
| § 134 Abs 1, Abs 2, § 135, § 136 | §§ 3, 5, 17, 19, 20 | gleich, `GlBG.Tatbestaende.pruefe` |
| § 134 Abs 3 | § 17 Abs 2 | gleich |
| § 137 (drei Tatformen) | § 6 (auch außerhalb des Arbeitsverhältnisses) | **abweichend**, `lag_sexuelleBelaestigung` |
| § 138 (alle Gründe: unerwünscht, Umfeld oder Entscheidungsgrundlage) | § 7 (Geschlecht), § 21 (andere Gründe: unerwünscht, unangebracht oder anstößig, nur Umfeld) | **abweichend** für die Gründe des § 134 Abs 2, `lag_belaestigung`: weiter, weil die Entscheidungsgrundlage ohne Umfeld genügt; enger, weil nur „unerwünscht“ zählt und nicht auch „unangebracht oder anstößig“ |
| § 139 | § 8, § 22 | Verglichen nur der Wortlaut des § 139: Einzelzusagen sind nicht genannt |
| § 140 | §§ 9, 23 | gleich im Aufbau; Strafe siehe `LAG.GleichbehandlungFolgen` |
| § 141 | §§ 11, 11a | Schwelle über den Verweis auf § 428 Abs 4 (mehr als 150 ab 2023) |

## Annahmen und Lesarten

1. Die Wertungen (etwa ob ein Verhalten die Würde beeinträchtigt) sind Eingaben.
2. Nach § 140 Abs 5 sind die Ausnahmen für Leitungsorgane Ausnahmen zu Abs 5, also nur zu Arbeitsverträgen ohne kollektiv geregeltes Mindestentgelt.
3. § 140 Abs 1 Satz 2 (Anmerkungen, die auf ein Geschlecht schließen lassen) nennt selbst keine Ausnahme. Lesart: Die Ausnahme des Satzes 1 (unverzichtbares Geschlecht) gilt auch hier.
4. § 141 Abs 6: Ob sich das Ende der sechs Wochen an einem freien Tag verschiebt, ist offen; dann ist das Ergebnis `none`.
5. § 135a gilt seit 1. November 2023 (§ 430 Abs 8); für frühere Sachverhalte ist die Antwort offen.
6. Die Zahl der dauernd Beschäftigten ist eine Eingabe. Die erstmaligen Berichtsjahre stehen in § 428 Abs 4, der nicht zu diesem Paket gehört.

## Nicht modelliert

* `@nicht-modelliert 20011524/p133/t1: Zielbestimmung ohne eigenen Tatbestand.`
* `@nicht-modelliert 20011524/p141/abs2/s1/satz3: Bildung von Funktionsgruppen ohne Verwendungsgruppenschema.`
* `@nicht-modelliert 20011524/p141/abs3/satz1: Anonymisierung ist eine Tatfrage.`
* `@nicht-modelliert 20011524/p141/abs4/satz2: Beratung auf Verlangen des Betriebsrats, ein Recht ohne weitere Voraussetzung.`
* `@nicht-modelliert 20011524/p141/abs4/satz5: Verweis auf das Benachteiligungsverbot des § 144 (`LAG.GleichbehandlungFolgen.lag_benachteiligungVerboten`).`
* `@nicht-modelliert 20011524/p141/abs4/satz3: Auskunft durch die Organe ist ein Recht ohne Voraussetzung.`
* `@nicht-modelliert 20011524/p141/abs6/satz2: Verweis auf § 56 VStG.`
* `@nicht-modelliert 20011524/p141/abs6/satz3: Absehen von Strafe ist Ermessen.`
* `@nicht-modelliert 20011524/p141/abs6/satz4: Ermahnung ist Ermessen.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133 bis 141 LAG (Diskriminierung, Belästigung, Ausschreibung, Einkommensbericht) | `lag_belaestigung_weiter_als_glbg`, `lag_keine_dritte_ausserhalb`, `lag_entgeltangabe_grenzen`

namespace AustrianLawLean.LAG.Gleichbehandlung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.GlBG

/-- §§ 134, 135, 136 LAG: Liegt eine Diskriminierung vor? Wortlaut und Ausnahmen entsprechen dem GlBG, darum wird dort gerechnet.
    @key 20011524/p134/abs1/satz1, 20011524/p134/abs1/z1, 20011524/p134/abs1/z2, 20011524/p134/abs1/z3, 20011524/p134/abs1/z4, 20011524/p134/abs1/z5, 20011524/p134/abs1/z6, 20011524/p134/abs1/z7, 20011524/p134/abs2/satz1, 20011524/p134/abs2/z1, 20011524/p134/abs2/z2, 20011524/p134/abs2/z3, 20011524/p134/abs2/z4, 20011524/p134/abs2/z5, 20011524/p134/abs2/z6, 20011524/p134/abs2/z7, 20011524/p134/abs3, 20011524/p135/abs1, 20011524/p135/abs2, 20011524/p135/abs3, 20011524/p135/abs4, 20011524/p136/abs1, 20011524/p136/abs2, 20011524/p136/abs3/satz1, 20011524/p136/abs3/z1, 20011524/p136/abs3/z2, 20011524/p136/abs3/z3, 20011524/p136/abs4/satz1, 20011524/p136/abs4/z1, 20011524/p136/abs4/z2, 20011524/p136/abs4/z3, 20011524/p136/abs5 -/
def lag_diskriminierung (s : Tatbestaende.Sachverhalt) : Tatbestaende.Ergebnis :=
  Tatbestaende.pruefe s

/-- Die Rechte, bei deren Ausübung der Abschnitt nach § 135a auch ohne den Grund Geschlecht gilt. `sonstige` steht für alles andere. -/
inductive Familienrecht
  | vaterschaftsurlaub
  | elternkarenz
  | elternteilzeit
  | lageDerArbeitszeit
  | dringendePflegefreistellung
  | rechteNach61bis66
  | sonstige
  deriving DecidableEq, Repr

/-- § 135a: Gilt der Abschnitt bei einer Benachteiligung wegen dieses Rechts? Die Anwendbarkeit seit 1. November 2023 folgt aus § 430 Abs 8; für frühere Ereignisse ist die Antwort offen. Bei der Pflegefreistellung kommt es auf die unmittelbare Anwesenheit (`anwesenheit`) an.
    @key 20011524/p135a/t1/satz1, 20011524/p135a/z1, 20011524/p135a/z2, 20011524/p135a/z3, 20011524/p135a/s1 -/
def lag_familienrechtErfasst (r : Familienrecht) (anwesenheit : Wertung) (ereignis : Datum) : Wertung :=
  if Datum.lt ereignis ⟨2023, 11, 1⟩ then .offen
  else match r with
    | .dringendePflegefreistellung => anwesenheit
    | .sonstige => .nein
    | _ => .ja

/-- § 137 Abs 1 bis 4: sexuelle Belästigung. Anders als § 6 GlBG kennt § 137 keine Belästigung außerhalb des Zusammenhangs mit dem Arbeitsverhältnis.
    @key 20011524/p137/abs1/satz1, 20011524/p137/abs1/z1, 20011524/p137/abs1/z2, 20011524/p137/abs1/z3, 20011524/p137/abs2/satz1, 20011524/p137/abs2/z1, 20011524/p137/abs2/z2, 20011524/p137/abs3, 20011524/p137/abs4 -/
def lag_sexuelleBelaestigung (s : Belaestigung.Sachverhalt) : Belaestigung.Ergebnis :=
  if s.form = .durchDritteAusserhalb then .nichtErfasst .keinPassendesVerhalten
  else Belaestigung.pruefe { s with art := .sexuell }

/-- § 138 Abs 1 bis 4: Belästigung aus Gründen des Geschlechtes (`andererGrund = false`) oder nach § 134 Abs 2. Für beide Gruppen genügt ein unerwünschtes Verhalten und entweder das feindselige Umfeld oder die Entscheidungsgrundlage.
    @key 20011524/p138/abs1/satz1, 20011524/p138/abs1/z1, 20011524/p138/abs1/z2, 20011524/p138/abs1/z3, 20011524/p138/abs2/satz1, 20011524/p138/abs2/z1, 20011524/p138/abs2/z2, 20011524/p138/abs3, 20011524/p138/abs4 -/
def lag_belaestigung (andererGrund : Bool) (s : Belaestigung.Sachverhalt) : Belaestigung.Ergebnis :=
  if s.form = .durchDritteAusserhalb then .nichtErfasst .keinPassendesVerhalten
  else
    let r := Belaestigung.pruefe { s with art := .geschlechtsbezogen }
    match r, andererGrund with
    | .liegtVor _ f, true => .liegtVor .andererGrund f
    | r, _ => r

/-- **Abweichung vom GlBG:** Bei einem Grund nach § 134 Abs 2 reicht im LAG die Entscheidungsgrundlage ohne feindseliges Umfeld; nach § 21 GlBG reicht sie nicht. -/
theorem lag_belaestigung_weiter_als_glbg :
    let s : Belaestigung.Sachverhalt :=
      { art := .andererGrund, form := .durchArbeitgeber, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja,
        umfeld := .nein, entscheidungsgrundlage := .ja }
    lag_belaestigung true s = .liegtVor .andererGrund .durchArbeitgeber ∧
      Belaestigung.pruefe s = .nichtErfasst .keinUmfeld := by decide

/-- **Abweichung vom GlBG:** Eine Belästigung außerhalb des Arbeitsverhältnisses erfasst das LAG nicht. -/
theorem lag_keine_dritte_ausserhalb (s : Belaestigung.Sachverhalt) (h : s.form = .durchDritteAusserhalb) (b : Bool) :
    lag_sexuelleBelaestigung s = .nichtErfasst .keinPassendesVerhalten ∧
      lag_belaestigung b s = .nichtErfasst .keinPassendesVerhalten := by
  simp [lag_sexuelleBelaestigung, lag_belaestigung, h]

/-- Die Quelle einer Fördermaßnahme. -/
inductive Quelle
  | gesetz
  | verordnung
  | kollektiveRechtsgestaltung
  | generelleVerfuegung
  | einzelzusage
  deriving DecidableEq, Repr

/-- § 139: Schützt diese Vorschrift die Fördermaßnahme davor, als Diskriminierung zu gelten? Eine Einzelzusage nennt der Wortlaut nicht. `nein` heißt nur, dass § 139 nicht hilft; ob eine Diskriminierung vorliegt, sagt `lag_diskriminierung`.
    @key 20011524/p139/t1 -/
def lag_positiveMassnahme (q : Quelle) (foerdertGleichstellung : Wertung) : Wertung :=
  match q with
  | .einzelzusage => .nein
  | _ => foerdertGleichstellung

/-- § 140 Abs 1 und 2: Verstoß gegen die neutrale Ausschreibung. `ausnahme` ist bei Geschlecht die unverzichtbare Voraussetzung, sonst die wesentliche und entscheidende Anforderung; für die Anmerkungen nach Abs 1 Satz 2 ist das eine Lesart (Annahme 3). Die Vorschrift gilt nach Abs 3 auch für Vermittler, darum braucht es hier keine Unterscheidung. Ein Vertauschen der beiden Wertungen ändert nichts, dieser Mutant ist gleichwertig.
    @key 20011524/p140/abs1/satz1, 20011524/p140/abs1/satz2, 20011524/p140/abs2, 20011524/p140/abs3 -/
def lag_ausschreibungVerstoss (beschraenkt ausnahme : Wertung) : Wertung :=
  Wertung.und beschraenkt (Wertung.nicht ausnahme)

/-- Rolle, deren Entgelt nach § 140 Abs 5 nicht angegeben werden muss. -/
inductive Rolle
  | gewoehnlich
  | geschaeftsfuehrerKapitalgesellschaft
  | leitendMitMassgebendemEinfluss
  deriving DecidableEq, Repr

/-- § 140 Abs 4 und 5: Muss das Mindestentgelt angegeben werden? Bei kollektiv geregeltem Mindestentgelt immer; sonst (Verhandlungsgrundlage) nicht für die in Abs 5 Z 1 und 2 genannten Leitungsrollen.
    @key 20011524/p140/abs4, 20011524/p140/abs5/satz1, 20011524/p140/abs5/satz2, 20011524/p140/abs5/z1, 20011524/p140/abs5/z2 -/
def lag_entgeltangabePflicht (mindestentgeltGeregelt : Bool) (r : Rolle) : Bool :=
  mindestentgeltGeregelt || r == .gewoehnlich

/-- **Grenzfälle:** Mit kollektivvertraglichem Mindestentgelt gibt es keine Ausnahme, ohne ein solches schon. -/
theorem lag_entgeltangabe_grenzen :
    lag_entgeltangabePflicht true .geschaeftsfuehrerKapitalgesellschaft = true ∧
      lag_entgeltangabePflicht false .geschaeftsfuehrerKapitalgesellschaft = false ∧
      lag_entgeltangabePflicht false .leitendMitMassgebendemEinfluss = false ∧
      lag_entgeltangabePflicht false .gewoehnlich = true := by decide

/-- § 141 Abs 1: Eine Einstufungsregel verstößt, wenn sie zu einer Diskriminierung wegen des Geschlechtes oder eines Grundes nach § 134 Abs 2 führt. Ein Vertauschen der beiden Wertungen ändert nichts, dieser Mutant ist gleichwertig.
    @key 20011524/p141/abs1 -/
def lag_einstufungVerstoss (fuehrtZuDiskriminierungGeschlecht fuehrtZuDiskriminierungAndere : Wertung) : Wertung :=
  Wertung.oder fuehrtZuDiskriminierungGeschlecht fuehrtZuDiskriminierungAndere

/-- § 141 Abs 2 in Verbindung mit § 428 Abs 4: Ist für dieses Berichtsjahr ein Einkommensbericht zu erstellen? `beschaeftigte` ist die dauernde Zahl. Vor 2020 gibt es keinen Bericht nach diesem Gesetz. `letztesBerichtsjahr` ist das Jahr des letzten Berichts (`none`: noch keiner); danach ist der nächste erst für das übernächste Jahr fällig („alle zwei Jahre“).
    @key 20011524/p141/abs2/satz1
    @key 20011524/p428/abs4/satz1, 20011524/p428/abs4/satz2, 20011524/p428/abs4/satz3, 20011524/p428/abs4/satz4 -/
def lag_berichtspflicht (beschaeftigte berichtsjahr : Nat) (letztesBerichtsjahr : Option Nat) : Bool :=
  let schwelle := if berichtsjahr = 2020 then 1000 else if berichtsjahr = 2021 then 500 else if berichtsjahr = 2022 then 250 else 150
  decide (2020 ≤ berichtsjahr) && decide (schwelle < beschaeftigte) &&
    match letztesBerichtsjahr with
    | none => true
    | some j => decide (j + 2 ≤ berichtsjahr)

/-- § 141 Abs 2 Z 1 bis 3 und die Hochrechnung: Ist der Bericht vollständig? Die Zahlen je Verwendungsgruppenjahr (Z 2) braucht er nur, wenn es solche Jahre gibt (`jahreVerfuegbar`).
    @key 20011524/p141/abs2/satz2, 20011524/p141/abs2/z1, 20011524/p141/abs2/z2, 20011524/p141/abs2/z3, 20011524/p141/abs2/s1/satz1, 20011524/p141/abs2/s1/satz2, 20011524/p141/abs3/satz2 -/
def lag_berichtVollstaendig (anzahlJeGruppe jahreVerfuegbar anzahlJeJahr entgeltJeGruppe hochgerechnet keineRueckschluesse : Bool) : Bool :=
  anzahlJeGruppe && (!jahreVerfuegbar || anzahlJeJahr) && entgeltJeGruppe && hochgerechnet && keineRueckschluesse

/-- § 141 Abs 4: Letzter Tag für die Übermittlung oder Auflage (erstes Quartal des Folgejahres); für 2020 nach § 428 Abs 4 erst 30. November 2021.
    @key 20011524/p141/abs4/satz1, 20011524/p141/abs4/satz4 -/
def lag_berichtBis (berichtsjahr : Nat) : Datum :=
  if berichtsjahr = 2020 then ⟨2021, 11, 30⟩ else ⟨berichtsjahr + 1, 3, 31⟩

/-- § 141 Abs 5: Verletzt die Weitergabe die Verschwiegenheit? Erlaubt sind Rechtsauskunft bei verschwiegenen Stellen und die Durchsetzung von Ansprüchen.
    @key 20011524/p141/abs5/satz1, 20011524/p141/abs5/satz2 -/
def lag_verschwiegenheitVerletzt (weitergegeben fuerRechtsberatungVerschwiegen fuerVerfahren : Bool) : Bool :=
  weitergegeben && !fuerRechtsberatungVerschwiegen && !fuerVerfahren

/-- § 141 Abs 6: Höchste Geldstrafe für Arbeitnehmer in Cent, wenn der Arbeitgeber binnen sechs Wochen (42 Tage) ab Kenntnis den Strafantrag stellt und keine strengere Strafe droht; sonst null. `none`: Antrag vor der Kenntnis, darüber sagt das Gesetz nichts, oder Antrag erst nach einem freien 42. Tag (Annahme 4).
    @key 20011524/p141/abs6/satz1 -/
def lag_verschwiegenheitStrafeCent (verletzt strengereStrafeDroht : Bool) (kenntnis antrag : Datum) : Option Nat :=
  if antrag.toTag < kenntnis.toTag then none
  else if !verletzt || strengereStrafeDroht then some 0
  else match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (kenntnis.plusTage 42) antrag with
    | .ja => some 36000
    | .nein => some 0
    | .offen => none

/-- § 141 Abs 7: Letzter Tag, an dem der Anspruch auf den Bericht gerichtlich geltend gemacht werden kann. Drei Jahre ab Ablauf des ersten Quartals nach dem Berichtsjahr (§ 1486 ABGB); die Verschiebung eines freien Tages bleibt offen.
    @key 20011524/p141/abs7/satz1, 20011524/p141/abs7/satz2, 20011524/p141/abs7/satz3 -/
def lag_berichtsanspruchBis (berichtsjahr : Nat) : Datum := ⟨berichtsjahr + 4, 3, 31⟩

/-- **Grenzfälle Einkommensbericht:** „dauernd mehr als 150“ erst seit 2023; 150 genügen nicht, 151 genügen. -/
theorem lag_bericht_grenzen :
    lag_berichtspflicht 150 2023 none = false ∧ lag_berichtspflicht 151 2023 none = true ∧
      lag_berichtspflicht 1000 2020 none = false ∧ lag_berichtspflicht 1001 2020 none = true ∧
      lag_berichtspflicht 5000 2019 none = false ∧
      lag_berichtspflicht 500 2021 none = false ∧ lag_berichtspflicht 501 2021 none = true ∧
      lag_berichtBis 2026 = ⟨2027, 3, 31⟩ ∧ lag_berichtBis 2020 = ⟨2021, 11, 30⟩ ∧
      lag_berichtsanspruchBis 2026 = ⟨2030, 3, 31⟩ := by decide

/-- **Alle zwei Jahre:** Wer für 2020 berichtet hat, muss für 2021 nicht, für 2022 wieder. -/
theorem lag_bericht_alle_zwei_jahre :
    lag_berichtspflicht 1001 2021 (some 2020) = false ∧ lag_berichtspflicht 1001 2022 (some 2020) = true ∧
      lag_berichtspflicht 1001 2023 (some 2020) = true ∧ lag_berichtspflicht 150 2026 (some 2023) = false := by decide

/-- **Strafantrag:** vor der Kenntnis offen; am Tag der Kenntnis und am 42. Tag möglich, am 43. nicht mehr. Fällt der 42. Tag auf einen Samstag, ist der Antrag am Montag danach offen, am Dienstag zu spät. -/
theorem lag_strafantrag_grenzen :
    lag_verschwiegenheitStrafeCent true false ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
      lag_verschwiegenheitStrafeCent true false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some 36000 ∧
      lag_verschwiegenheitStrafeCent true false ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some 36000 ∧
      lag_verschwiegenheitStrafeCent true false ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some 0 ∧
      lag_verschwiegenheitStrafeCent true false ⟨2026, 3, 7⟩ ⟨2026, 4, 18⟩ = some 36000 ∧
      lag_verschwiegenheitStrafeCent true false ⟨2026, 3, 7⟩ ⟨2026, 4, 20⟩ = none ∧
      lag_verschwiegenheitStrafeCent true false ⟨2026, 3, 7⟩ ⟨2026, 4, 21⟩ = some 0 ∧
      lag_verschwiegenheitStrafeCent true true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some 0 ∧
      lag_verschwiegenheitStrafeCent false false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some 0 := by decide +kernel

/-- Der Stichtag 1. November 2023 und die Zweige des § 135a. -/
theorem lag_familienrecht_stichtag :
    lag_familienrechtErfasst .elternkarenz .ja ⟨2023, 10, 31⟩ = .offen ∧
      lag_familienrechtErfasst .elternkarenz .ja ⟨2023, 11, 1⟩ = .ja ∧
      lag_familienrechtErfasst .sonstige .ja ⟨2023, 11, 1⟩ = .nein ∧
      lag_familienrechtErfasst .dringendePflegefreistellung .offen ⟨2023, 11, 1⟩ = .offen := by decide

/-- Förderung durch Einzelzusage, Ausschreibung und Einstufung an je einem Fall. -/
theorem lag_foerderung_faelle :
    lag_positiveMassnahme .einzelzusage .ja = .nein ∧
      lag_ausschreibungVerstoss .ja .nein = .ja ∧ lag_ausschreibungVerstoss .ja .ja = .nein ∧
      lag_ausschreibungVerstoss .nein .nein = .nein ∧
      lag_einstufungVerstoss .ja .nein = .ja ∧ lag_einstufungVerstoss .nein .ja = .ja ∧
      lag_einstufungVerstoss .nein .nein = .nein := by decide

/-- Die Schwelle 2022: mehr als 250 Beschäftigte. -/
theorem lag_berichtspflicht_2022 :
    lag_berichtspflicht 250 2022 none = false ∧ lag_berichtspflicht 251 2022 none = true := by decide

/-- Der Bericht braucht alle Angaben; die Zahlen je Verwendungsgruppenjahr nur, wenn es solche Jahre gibt. -/
theorem lag_bericht_alle_angaben :
    lag_berichtVollstaendig true true true true true true = true ∧
      lag_berichtVollstaendig false true true true true true = false ∧
      lag_berichtVollstaendig true true false true true true = false ∧
      lag_berichtVollstaendig true false false true true true = true ∧
      lag_berichtVollstaendig true true true false true true = false ∧
      lag_berichtVollstaendig true true true true false true = false ∧
      lag_berichtVollstaendig true true true true true false = false := by decide

/-- Die Verschwiegenheit ist nur ohne die beiden Ausnahmen verletzt. -/
theorem lag_verschwiegenheit_ausnahmen :
    lag_verschwiegenheitVerletzt true false false = true ∧
      lag_verschwiegenheitVerletzt false false false = false ∧
      lag_verschwiegenheitVerletzt true true false = false ∧
      lag_verschwiegenheitVerletzt true false true = false := by decide

end AustrianLawLean.LAG.Gleichbehandlung
