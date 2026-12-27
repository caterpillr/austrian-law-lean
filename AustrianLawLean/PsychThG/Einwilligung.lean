import AustrianLawLean.ABGB.KindEinwilligung
import AustrianLawLean.ABGB.ErwachsenenschutzBehandlung
import AustrianLawLean.PsychThG.Pflichten

/-!
# Einwilligung, Aufklärung, Auskunft und Aufnahmen in der Psychotherapie (§§ 40, 42 bis 44, 46 PThG 2024)

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer
`20012578`. Dokumentnummern: § 40 (`NOR40261811`), § 42 (`NOR40261813`), § 43 (`NOR40261814`), § 44 (`NOR40261815`), § 46
(`NOR40261817`). Allgemeines bürgerliches Gesetzbuch: § 173 (`NOR40192988`), §§ 252 bis 254 (`NOR40193058`, `NOR40193059`,
`NOR40193060`), § 181 (`NOR40192990`).

Zitate (am 27. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 40 Abs 3 PThG 2024:** „Berufsangehörige dürfen unbeschadet der §§ 252 ff. ABGB Personen nur nach deren Einwilligung
  diagnostizieren, behandeln, beraten, begleiten bzw. betreuen. Bei fehlender Entscheidungsfähigkeit ist die Zustimmung der
  gesetzlichen Vertreterin bzw. des gesetzlichen Vertreters der behandelten oder betreuten Person erforderlich.“
* **§ 40 Abs 6 PThG 2024:** „sofern die Leistungen nicht direkt mit einem inländischen Träger der Sozialversicherung oder der
  Krankenfürsorge verrechnet werden, eine klare Preisinformation zur Verfügung zu stellen“
* **§ 40 Abs 8 PThG 2024:** „dürfen erste psychotherapeutische Hilfe gegenüber diesen Dritten, insbesondere im Falle drohender
  Lebensgefahr, nicht verweigern, sofern dies in der konkreten Situation zumutbar ist.“
* **§ 42 Abs 2 Z 5 PThG 2024:** „den Preis für die zu erbringenden Leistungen, sofern nicht eine direkte Abrechnung mit einem
  inländischen Träger der Sozialversicherung oder der Krankenfürsorge erfolgt,“
* **§ 43 Abs 2 PThG 2024:** „insoweit Auskünfte über die von ihnen erbrachten psychotherapeutischen Leistungen zu erteilen, sofern
  das Vertrauensverhältnis zu der Patientin bzw. dem Patienten nicht gefährdet wird.“
* **§ 44 Abs 5 PThG 2024:** „Ton- und Bildaufnahmen psychotherapeutischer Tätigkeit bedürfen der vorherigen schriftlichen
  Einwilligung der Patientin bzw. des Patienten und unterliegen dem Geheimnisschutz.“
* **§ 46 Abs 2 PThG 2024:** „§ 173 ABGB ist anzuwenden. Verfügt die Patientin bzw. der Patient nicht über die behandlungsbezogene
  Entscheidungsfähigkeit, sind Berufsangehörige verpflichtet, die Einwilligung einer der mit der Obsorge betrauten Personen zur
  psychotherapeutischen Leistung einzuholen. Können sich die mit der Obsorge betrauten Personen nicht einigen, ist die
  Durchführung einer psychotherapeutischen Leistung noch nicht entscheidungsfähiger Patientinnen bzw. Patienten in den Fällen des
  § 181 ABGB von einer gerichtlichen Entscheidung abhängig.“
* **§ 46 Abs 3 PThG 2024:** „Die Einwilligung der mit der Obsorge betrauten Personen setzt deren umfassende Aufklärung gemäß § 42
  voraus.“
* **§ 46 Abs 4 PThG 2024:** „Ihre Einwilligung in die psychotherapeutische Leistung ist nach Aufklärung vorab einzuholen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die §§ 40 bis 46 gelten seit 1. Jänner 2025 (§ 67 Abs 1). Die Funktionen mit `stichtag` geben für frühere Tage `none`; das
Psychotherapiegesetz BGBl. Nr. 361/1990 ist für Einwilligung und Aufklärung nicht gelesen. Die anderen Funktionen formulieren die Regel
der gelesenen Fassung. §§ 63 bis 68 enthalten keine Übergangsregel für laufende Behandlungen.

§§ 40 bis 50 PThG 2024 sind auf Personen in Fachausbildung unter Lehrsupervision sinngemäß anzuwenden (§ 17 Abs 3 Satz 2, ab 1. Oktober 2026, § 67 Abs 2,
`NOR40261788`); was hier für Berufsangehörige steht, gilt sinngemäß für sie.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim OGH (Justiz) und VwGH: ‚PsychotherapieG 2024 §46‘ und ‚PsychotherapieG §14‘/‚§15‘ (Vorgänger):
zu den hier modellierten Regeln kein Rechtssatz.

## Befunde

* **Ein Kind, das die Behandlung versteht, entscheidet selbst.** § 46 Abs 2 wendet § 173 ABGB an: Ist die oder der Minderjährige
  behandlungsbezogen entscheidungsfähig, genügt die Zustimmung der Eltern ohne seine eigene Einwilligung nicht, außer bei
  Gefahr in Verzug (`kind_faehig_ohne_eigene_einwilligung`); ab 14
  wird die Fähigkeit im Zweifel vermutet (`vermutung_ab_14`).
* **Ohne umfassende Aufklärung zählt keine Einwilligung** (`ohne_aufklaerung_nie`), weder die der Eltern (Abs 3) noch die eigene
  (Abs 4). Anders ist es nur bei Gefahr in Verzug und wenn das Gericht bei Uneinigkeit entschieden oder die Einwilligung ersetzt
  hat.
* **Das Gericht kann eine fehlende Zustimmung ersetzen** (§ 181 Abs 1, § 254 Abs 2 ABGB), aber nicht die Einwilligung der
  entscheidungsfähigen Person selbst.
* **Bei Uneinigkeit der Obsorgeberechtigten sagt das Gesetz nur die Fälle des § 181 ABGB.** Außerhalb davon gibt
  `minderjaehrigReicht` bei einer aufgeklärten Einwilligung `offen`: Ob die Einwilligung ‚einer‘ Person dann genügt, ist aus dem
  Wortlaut nicht sicher.

## Spannungen

### Die Materialien halten widersprüchliche Elternerklärungen für keine Einwilligung
**Art:** Materialien

**Wortlaut:** § 46 Abs 2 PThG 2024 (`NOR40261817`): „die Einwilligung einer der mit der Obsorge betrauten Personen“.

**Materialien:** ErläutRV 2503 BlgNR 27. GP, Zu § 46: ‚Wenn die Eltern gleichzeitig Gegenteiliges erklären, liegt keine
Einwilligung vor.‘ Sie nennen das die Ansicht des Gesundheitsressorts und verweisen auf die Anregung beim Pflegschaftsgericht, das die
Einwilligung ersetzen kann.

**Modell:** Bei Uneinigkeit außerhalb der Fälle des § 181 ABGB und einer aufgeklärten Einwilligung gibt `minderjaehrigReicht` `offen`, weil der Wortlaut nur eine
Person verlangt und die Uneinigkeit nur für § 181 regelt.

## Nicht modelliert

* § 40 Abs 1, 2, 4, 5 und 7 (Sorgfalt, persönliche Ausübung, Beschränkung auf Kompetenzen, Rechtzeitigkeit der Mitteilung beim
  Rücktritt, Qualitätsberichte), § 46 Abs 1 (Sorgfalt, Einbeziehung von Bezugspersonen).
* § 42 Abs 2 Schlussteil (Information über institutionelle Rahmenbedingungen).
* Ob eine Behandlung nach § 173 Abs 2 ABGB schwer beeinträchtigt und ob Gefahr in Verzug vorliegt, sind Wertungen. Bei
  psychotherapeutischen Leistungen an Erwachsenen gelten die §§ 252 bis 254 ABGB sinngemäß (§ 252 Abs 1 letzter Satz); die
  gerichtliche Genehmigung und Ersetzung sind Eingaben.
* § 39 (Online-Psychotherapie: nur bei begründeter Notwendigkeit, im Einvernehmen, mit Dokumentation): eigene Voraussetzung der
  Erbringungsform, neben der Einwilligung in die Behandlung; nicht modelliert.
* § 44 Abs 5 Satz 2, erster Teil: die Pflicht, über das Recht auf Löschung zu informieren (`aufnahmeDarfBleiben` prüft nur
  das Verlangen und die Frist).
* § 40 Abs 6 Satz 2: Rechnung im Sinn der Richtlinie 2011/24/EU nach objektiven, nichtdiskriminierenden Kriterien
  (`preisUndRechnungGeschuldet` betrifft nur Satz 1).
* § 46 Abs 5 Satz 1 ist nur für die Auskunft an die Vertretung berücksichtigt (`auskunft`), nicht für Mitteilungen der
  Obsorgeberechtigten oder Bezugspersonen gegenüber der oder dem Minderjährigen.

* @nicht-modelliert 10001622/p173/abs1: in `ABGB/KindEinwilligung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p173/abs2: in `ABGB/KindEinwilligung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p173/abs3: in `ABGB/KindEinwilligung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p181/abs1: Gefährdung des Kindeswohls und Entziehung der Obsorge: hier nur als Wertung `fall181` und Gerichtsentscheidung `gerichtDafuer`.
* @nicht-modelliert 10001622/p181/abs2: Gefährdung des Kindeswohls und Entziehung der Obsorge: hier nur als Wertung `fall181` und Gerichtsentscheidung `gerichtDafuer`.
* @nicht-modelliert 10001622/p181/abs3: Gefährdung des Kindeswohls und Entziehung der Obsorge: hier nur als Wertung `fall181` und Gerichtsentscheidung `gerichtDafuer`.
* @nicht-modelliert 10001622/p181/abs4: Gefährdung des Kindeswohls und Entziehung der Obsorge: hier nur als Wertung `fall181` und Gerichtsentscheidung `gerichtDafuer`.
* @nicht-modelliert 10001622/p252/abs1: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p252/abs2: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p252/abs3: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p252/abs4: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p253/abs1: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p253/abs2: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p253/abs3: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p253/abs4: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p254/abs1: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p254/abs2: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 10001622/p254/abs3: in `ABGB/ErwachsenenschutzBehandlung.lean` modelliert, hier nur angewendet.
* @nicht-modelliert 20012578/p40/abs1: Sorgfalt und Wohl der Kranken: Wertungen ohne Maß.
* @nicht-modelliert 20012578/p40/abs2: persönliche und unmittelbare Ausübung, Hilfspersonen: Organisationspflicht.
* @nicht-modelliert 20012578/p40/abs4: Beschränkung auf nachgewiesene Kompetenzen: Tatsachenfrage.
* @nicht-modelliert 20012578/p40/abs5: rechtzeitige Mitteilung beim Rücktritt: ‚rechtzeitig‘ ohne Maß.
* @nicht-modelliert 20012578/p40/abs7: Qualitätsberichterstattung und Befragungen.
* @nicht-modelliert 20012578/p43/abs4: Informationen über die Berufshaftpflichtversicherung: ohne Voraussetzung.

## Annahmen

Alter in vollendeten Jahren. „Einwilligung“ und „Zustimmung“ sind erklärte Tatsachen; ob sie wirksam widerrufen wurde, ist in der
Eingabe enthalten. Die behandlungsbezogene Entscheidungsfähigkeit ist eine Wertung.
-/

-- Modultabelle: §§ 40, 42 bis 44, 46 PThG 2024 | `kind_faehig_ohne_eigene_einwilligung`, `ohne_aufklaerung_nie`, `eltern_allein_reichen_ohne_faehigkeit`

namespace AustrianLawLean.PsychThG.Einwilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Geltung (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-! ## § 46: Minderjährige -/

/-- Behandlung einer oder eines Minderjährigen. -/
structure Minderjaehrigenfall where
  /-- Vollendete Jahre. -/
  alter : Nat
  /-- Behandlungsbezogene Entscheidungsfähigkeit (Wertung). -/
  faehig : Wertung
  /-- Gewöhnlich schwere oder nachhaltige Beeinträchtigung (§ 173 Abs 2 ABGB). -/
  schwer : Wertung
  /-- Gefahr in Verzug im Sinn des § 173 Abs 3 ABGB (§ 46 Abs 4 Satz 3). -/
  dringend : Wertung
  /-- Die oder der Minderjährige willigt ein. -/
  kindWilligtEin : Bool
  /-- Die oder der Minderjährige wurde umfassend nach § 42 aufgeklärt. -/
  kindAufgeklaert : Bool
  /-- Eine mit der Obsorge betraute Person willigt ein. -/
  elternWilligenEin : Bool
  /-- Diese Person wurde umfassend nach § 42 aufgeklärt. -/
  elternAufgeklaert : Bool
  /-- Mehrere Obsorgeberechtigte sind sich nicht einig. -/
  uneinig : Bool
  /-- Ein Fall des § 181 ABGB. -/
  fall181 : Wertung
  /-- Bei Uneinigkeit der Obsorgeberechtigten in einem Fall des § 181 ABGB hat das Gericht für die Behandlung entschieden (§ 46
  Abs 2 Satz 4). Das Feld wirkt nur in diesem Fall; ein anderer Beschluss, der die Einwilligung ersetzt, ist `gerichtErsetzt`. -/
  gerichtDafuer : Bool
  /-- Das Gericht hat eine fehlende Einwilligung der Obsorgeberechtigten ersetzt (§ 181 Abs 1 ABGB). -/
  gerichtErsetzt : Bool

/-- Eine wirksame Einwilligung des Kindes setzt Aufklärung voraus (Abs 4). -/
def kindGueltig (f : Minderjaehrigenfall) : Bool := f.kindWilligtEin && f.kindAufgeklaert

/-- Eine wirksame Einwilligung der Obsorgeberechtigten setzt Aufklärung voraus (Abs 3). -/
def elternGueltig (f : Minderjaehrigenfall) : Bool := f.elternWilligenEin && f.elternAufgeklaert

/-- Wenn die Fähigkeit feststeht (nach der Vermutung des § 173 Abs 1 ABGB). Sind sich die Obsorgeberechtigten nicht einig und
braucht es nach § 173 Abs 2 ABGB ihre Zustimmung, bleibt es `offen`, auch wenn eine Person zustimmt: Das Gesetz sagt dazu nichts
(Lesart wie außerhalb des § 181 ABGB). -/
def beiFaehig (f : Minderjaehrigenfall) : Wertung :=
  if !kindGueltig f then .nein
  else if f.gerichtErsetzt then .ja
  else match f.schwer with
    | .nein => .ja
    | .ja => if elternGueltig f then (if f.uneinig then .offen else .ja) else .nein
    | .offen => if elternGueltig f && !f.uneinig then .ja else .offen

/-- Wenn die Fähigkeit fehlt (§ 46 Abs 2 Sätze 3 und 4, § 181 Abs 1 ABGB): Hat das Gericht die Einwilligung ersetzt, genügt das.
Sind sich die Obsorgeberechtigten nicht einig, ist außerhalb des § 181 ABGB ‚offen‘, ob eine aufgeklärte Einwilligung reicht; ohne
eine solche und ohne Gericht steht ‚nein‘ fest (Abs 3). -/
def beiUnfaehig (f : Minderjaehrigenfall) : Wertung :=
  if f.gerichtErsetzt then .ja
  else if f.uneinig then
    match f.fall181 with
    | .ja => Wertung.ofBool f.gerichtDafuer
    | .nein => if elternGueltig f then .offen else .nein
    | .offen => if elternGueltig f || f.gerichtDafuer then .offen else .nein
  else Wertung.ofBool (elternGueltig f)

/-- § 46 Abs 2 bis 4 mit § 173 ABGB: Reichen die Einwilligungen für die psychotherapeutische Leistung? `none` für Volljährige. Bei
Gefahr in Verzug ist nach § 173 Abs 3 ABGB keine Einwilligung erforderlich. Ist die Fähigkeit offen, antwortet das Modell nur,
wenn beide Wege dasselbe ergeben.
@key 20012578/p46/abs2
@key 20012578/p46/abs3
@key 20012578/p46/abs4 -/
def minderjaehrigReicht (f : Minderjaehrigenfall) : Option Wertung :=
  if !decide (f.alter < 18) then none
  else some <|
    match f.dringend with
    | .ja => .ja
    | d =>
      let ohneNot :=
        match ABGB.KindEinwilligung.entscheidungsfaehigkeit f.alter f.faehig with
        | .ja => beiFaehig f
        | .nein => beiUnfaehig f
        | .offen => if beiFaehig f = beiUnfaehig f then beiFaehig f else .offen
      match d with
      | .offen => if ohneNot = .ja then .ja else .offen
      | _ => ohneNot

/-- Der Grundfall: 15 Jahre, fähig, nicht schwer, keine Gefahr, Kind aufgeklärt und einverstanden. -/
def muster : Minderjaehrigenfall :=
  { alter := 15, faehig := .ja, schwer := .nein, dringend := .nein, kindWilligtEin := true, kindAufgeklaert := true,
    elternWilligenEin := false, elternAufgeklaert := false, uneinig := false, fall181 := .nein, gerichtDafuer := false,
    gerichtErsetzt := false }

/-- **Ein fähiges Kind, das nicht wirksam einwilligt, wird nicht behandelt**, auch wenn die Eltern einverstanden sind. -/
theorem kind_faehig_ohne_eigene_einwilligung (f : Minderjaehrigenfall) (ha : f.alter < 18) (hf : f.faehig = .ja)
    (hd : f.dringend = .nein) (hk : kindGueltig f = false) : minderjaehrigReicht f = some .nein := by
  simp [minderjaehrigReicht, ha, hd, ABGB.KindEinwilligung.entscheidungsfaehigkeit, hf, beiFaehig, hk]

example : minderjaehrigReicht { muster with kindWilligtEin := false, elternWilligenEin := true, elternAufgeklaert := true }
    = some .nein := by decide

/-- **Die Vermutung ab 14** (§ 173 Abs 1 Satz 1 ABGB): Ist die Fähigkeit offen und das Kind zwischen 14 und 17, wird so entschieden
wie bei feststehender Fähigkeit. -/
theorem vermutung_ab_14 (f : Minderjaehrigenfall) (h1 : 14 ≤ f.alter) (h2 : f.alter < 18) :
    minderjaehrigReicht { f with faehig := .offen } = minderjaehrigReicht { f with faehig := .ja } := by
  have hv : ABGB.KindEinwilligung.entscheidungsfaehigkeit f.alter .offen = .ja :=
    ABGB.KindEinwilligung.vermutung_muendig f.alter h1 h2
  have hj : ABGB.KindEinwilligung.entscheidungsfaehigkeit f.alter .ja = .ja := rfl
  simp only [minderjaehrigReicht, hv, hj]
  rfl

example : minderjaehrigReicht { muster with alter := 14, faehig := .offen } = some .ja := by decide
example : minderjaehrigReicht { muster with alter := 13, faehig := .offen } = some .offen := by decide
example : minderjaehrigReicht { muster with alter := 18 } = none := by decide
example : minderjaehrigReicht { muster with alter := 17 } = some .ja := by decide

/-- **Ohne Aufklärung zählt keine Einwilligung** (Abs 3 und 4), auch bei Uneinigkeit; anders nur bei Gefahr in Verzug und wenn das
Gericht bei Uneinigkeit entschieden oder die Einwilligung ersetzt hat. -/
theorem ohne_aufklaerung_nie (f : Minderjaehrigenfall) (ha : f.alter < 18) (hd : f.dringend = .nein)
    (hg : f.gerichtDafuer = false) (hr : f.gerichtErsetzt = false)
    (hk : f.kindAufgeklaert = false) (he : f.elternAufgeklaert = false) : minderjaehrigReicht f = some .nein := by
  have h1 : kindGueltig f = false := by simp [kindGueltig, hk]
  have h2 : elternGueltig f = false := by simp [elternGueltig, he]
  have h3 : beiFaehig f = .nein := by simp [beiFaehig, h1]
  have h4 : beiUnfaehig f = .nein := by
    unfold beiUnfaehig
    rw [hr, h2, hg]
    cases f.uneinig <;> cases f.fall181 <;> rfl
  simp only [minderjaehrigReicht, ha, hd, h3, h4]
  cases ABGB.KindEinwilligung.entscheidungsfaehigkeit f.alter f.faehig <;> simp

/-- Fehlt die Fähigkeit und sind die Eltern nicht uneinig, entscheidet allein die aufgeklärte Einwilligung einer Person mit Obsorge. -/
theorem eltern_allein_reichen_ohne_faehigkeit (f : Minderjaehrigenfall) (ha : f.alter < 18) (hf : f.faehig = .nein)
    (hd : f.dringend = .nein) (hu : f.uneinig = false) (hr : f.gerichtErsetzt = false) :
    minderjaehrigReicht f = some (Wertung.ofBool (elternGueltig f)) := by
  simp [minderjaehrigReicht, ha, hd, ABGB.KindEinwilligung.entscheidungsfaehigkeit, hf, beiUnfaehig, hu, hr]

example : minderjaehrigReicht
    { muster with alter := 9, faehig := .nein, kindWilligtEin := false, elternWilligenEin := true, elternAufgeklaert := true }
    = some .ja := by decide
/-- Uneinig in einem Fall des § 181 ABGB: ohne Gericht nicht, mit Gericht ja; sonst offen. -/
example : minderjaehrigReicht { muster with alter := 9, faehig := .nein, uneinig := true, fall181 := .ja } = some .nein := by decide
example : minderjaehrigReicht { muster with alter := 9, faehig := .nein, uneinig := true, fall181 := .ja, gerichtDafuer := true }
    = some .ja := by decide
example : minderjaehrigReicht
    { muster with alter := 9, faehig := .nein, uneinig := true, elternWilligenEin := true, elternAufgeklaert := true }
    = some .offen := by decide
example : minderjaehrigReicht { muster with alter := 9, faehig := .nein, uneinig := true } = some .nein := by decide
/-- § 181 Abs 1 ABGB: Die ersetzte Einwilligung genügt, auch wenn die Eltern verweigern; das fähige Kind muss selbst einwilligen. -/
example : minderjaehrigReicht { muster with alter := 9, faehig := .nein, gerichtErsetzt := true } = some .ja := by decide
example : minderjaehrigReicht { muster with schwer := .ja, gerichtErsetzt := true } = some .ja := by decide
example : minderjaehrigReicht { muster with kindWilligtEin := false, gerichtErsetzt := true } = some .nein := by decide
/-- § 173 Abs 2 ABGB: Bei schwerer Beeinträchtigung braucht das fähige Kind auch die Eltern. -/
example : minderjaehrigReicht { muster with schwer := .ja } = some .nein := by decide
example : minderjaehrigReicht { muster with schwer := .ja, elternWilligenEin := true, elternAufgeklaert := true } = some .ja := by
  decide
example : minderjaehrigReicht { muster with schwer := .offen } = some .offen := by decide
/-- Uneinigkeit bei fähigem Kind und schwerer Beeinträchtigung: offen. -/
example : minderjaehrigReicht
    { muster with schwer := .ja, uneinig := true, elternWilligenEin := true, elternAufgeklaert := true } = some .offen := by decide
example : minderjaehrigReicht { muster with uneinig := true } = some .ja := by decide
/-- Gefahr in Verzug: keine Einwilligung nötig; offene Dringlichkeit lässt ein ‚nein‘ offen. -/
example : minderjaehrigReicht { muster with kindWilligtEin := false, dringend := .ja } = some .ja := by decide
example : minderjaehrigReicht { muster with kindWilligtEin := false, dringend := .offen } = some .offen := by decide
example : minderjaehrigReicht { muster with dringend := .offen } = some .ja := by decide

/-- § 46 Abs 2 bis 4 am Tag der Leistung. -/
def minderjaehrigReichtAm (stichtag : Datum) (f : Minderjaehrigenfall) : Option Wertung :=
  if Datum.lt stichtag inkraft then none else minderjaehrigReicht f

example : minderjaehrigReichtAm ⟨2024, 12, 31⟩ muster = none := by decide +kernel
example : minderjaehrigReichtAm ⟨2025, 1, 1⟩ muster = some .ja := by decide +kernel

/-! ## § 40 Abs 3: Erwachsene -/

/-- Behandlung einer volljährigen Person: die Regeln der §§ 252 bis 254 ABGB (§ 252 Abs 1 letzter Satz: sinngemäß für andere
Gesundheitsberufe), dazu die erklärten Einwilligungen. -/
structure Erwachsenenfall where
  lage : ABGB.ErwachsenenschutzBehandlung.Behandlung
  /-- Die Person willigt selbst ein. -/
  selbst : Bool
  /-- Die Vertretung stimmt zu. -/
  vertretung : Bool
  /-- Das Gericht hat genehmigt. -/
  gericht : Bool
  /-- Das Gericht hat die Zustimmung der Vertretung ersetzt (§ 254 Abs 2 ABGB). -/
  ersetzt : Bool

/-- § 40 Abs 3: Reicht, was erklärt wurde? Aufklärung ist nach § 42 eigens zu prüfen. Ohne zuständige Vertretung nein, die
Bestellung steht aus.
@key 20012578/p40/abs3 -/
def erwachsenReicht (f : Erwachsenenfall) : Wertung :=
  match f.lage.zustimmung with
  | .patientSelbst => Wertung.ofBool f.selbst
  | .vertreter => Wertung.ofBool (f.vertretung || f.ersetzt)
  | .vertreterMitGericht => Wertung.ofBool ((f.vertretung && f.gericht) || f.ersetzt)
  | .unterbleibt => .nein
  | .keineZustimmungNoetigNotfall => .ja
  | .zustimmungFehlt => .nein

/-- Eine entscheidungsfähige Person wird nur mit eigener Einwilligung behandelt, gleich was Vertretung oder Gericht erklären. -/
theorem faehig_nur_selbst (f : Erwachsenenfall) (h : f.lage.entscheidungsfaehig = true) :
    erwachsenReicht f = Wertung.ofBool f.selbst := by
  simp [erwachsenReicht, ABGB.ErwachsenenschutzBehandlung.Behandlung.zustimmung, h]

/-- Eine verbindliche Patientenverfügung ohne Zweifel an ihrer Wirksamkeit schließt aus, auch mit Vertretung und Gericht. -/
theorem verfuegung_schliesst_aus (f : Erwachsenenfall) (h : f.lage.entscheidungsfaehig = false)
    (v : f.lage.verbindlichAbgelehnt = true) (u : f.lage.hinweiseUnwirksam = false) : erwachsenReicht f = .nein := by
  simp [erwachsenReicht, ABGB.ErwachsenenschutzBehandlung.Behandlung.zustimmung, h, v, u]

/-- Beispiel: eine entscheidungsunfähige Person mit Erwachsenenvertreterin. -/
def musterErwachsen : Erwachsenenfall :=
  { lage := { entscheidungsfaehig := false, vertreterBereiche := [.medizin] }, selbst := false, vertretung := true,
    gericht := false, ersetzt := false }

example : erwachsenReicht { musterErwachsen with vertretung := false } = .nein := by decide
example : erwachsenReicht { musterErwachsen with vertretung := false, ersetzt := true } = .ja := by decide
example : erwachsenReicht
    { musterErwachsen with lage := { entscheidungsfaehig := true }, selbst := false, ersetzt := true } = .nein := by decide
example : erwachsenReicht musterErwachsen = .ja := by decide
example : erwachsenReicht { musterErwachsen with lage := { musterErwachsen.lage with lehntAb := true } } = .nein := by decide
example : erwachsenReicht { musterErwachsen with lage := { musterErwachsen.lage with lehntAb := true }, gericht := true } = .ja := by
  decide
example : erwachsenReicht { musterErwachsen with lage := { entscheidungsfaehig := false } } = .nein := by decide
example : erwachsenReicht { musterErwachsen with lage := { entscheidungsfaehig := true }, selbst := false } = .nein := by decide

/-! ## §§ 40 Abs 6 und 42: Aufklärung und Preis -/

/-- Die acht Punkte des § 42 Abs 2. -/
inductive Punkt where
  | diagnostik
  | methodeDauerFrequenz
  | folgen
  | alternativen
  | preis
  | absage
  | abaenderungsgruende
  | daten
  deriving DecidableEq, Repr

/-- § 42 Abs 2: die Punkte, die „insbesondere“ zu erklären sind (nicht abschließend). Der Preis nur ohne Direktverrechnung.
@key 20012578/p42/abs2 -/
def aufklaerungspunkte (direktVerrechnet : Bool) : List Punkt :=
  [.diagnostik, .methodeDauerFrequenz, .folgen, .alternativen] ++ (if direktVerrechnet then [] else [.preis])
    ++ [.absage, .abaenderungsgruende, .daten]

/-- Der Preis gehört genau dann zur Aufklärung, wenn nicht direkt verrechnet wird (ausgewiesen: folgt unmittelbar aus der
Definition). -/
theorem preis_gdw (d : Bool) : Punkt.preis ∈ aufklaerungspunkte d ↔ d = false := by
  cases d <;> decide

/-- Alle übrigen Punkte gelten in beiden Fällen. -/
theorem uebrige_immer (d : Bool) (p : Punkt) (h : p ≠ .preis) : p ∈ aufklaerungspunkte d := by
  cases d <;> cases p <;> first | exact absurd rfl h | decide

/-- § 40 Abs 6: Ohne Direktverrechnung sind Preisinformation und Rechnung geschuldet, sonst nach dieser Bestimmung nicht.
@key 20012578/p40/abs6 -/
def preisUndRechnungGeschuldet (direktVerrechnet : Bool) : Bool := !direktVerrechnet

example : preisUndRechnungGeschuldet false = true ∧ preisUndRechnungGeschuldet true = false := by decide

/-- § 42 Abs 1: vor der Leistung aufzuklären; Änderungen während der Leistung lösen erneute Aufklärung aus.
@key 20012578/p42/abs1 -/
def aufklaerungGenuegt (vorBeginn aenderungImVerlauf erneutAufgeklaert : Bool) : Bool :=
  vorBeginn && (!aenderungImVerlauf || erneutAufgeklaert)

example : aufklaerungGenuegt true true false = false ∧ aufklaerungGenuegt true false false = true
    ∧ aufklaerungGenuegt false false true = false := by decide

/-- § 40 Abs 8: Erste Hilfe gegenüber Dritten in offensichtlicher psychischer Not darf nicht verweigert werden, soweit zumutbar.
@key 20012578/p40/abs8 -/
def verweigernVerboten (offensichtlicheNot zumutbar : Wertung) : Wertung := offensichtlicheNot.und zumutbar

example : verweigernVerboten .ja .ja = .ja ∧ verweigernVerboten .ja .nein = .nein ∧ verweigernVerboten .offen .ja = .offen := by
  decide

/-! ## § 43: Auskunft -/

/-- Wer Auskunft verlangt. -/
inductive Empfaenger where
  | patientin
  /-- `geheimnis`: Verlangt wird ein anvertrautes Geheimnis, nicht bloß Auskunft über die erbrachten Leistungen. -/
  | gesetzlicheVertretung (vertrauenGefaehrdet : Wertung) (geheimnis : Bool)
  /-- Nur für Patientinnen, die Leistungen dieses Kostenträgers in Anspruch nehmen wollen (§ 43 Abs 3). -/
  | kostentraeger (wesentlich : Wertung)
  | benanntePerson
  deriving DecidableEq, Repr

/-- § 43 Abs 1 bis 3: Ist Auskunft über die erbrachten Leistungen zu erteilen? Anvertraute Geheimnisse bekommt die Vertretung nicht
(§ 45 Abs 1, bei Minderjährigen ausdrücklich § 46 Abs 5 Satz 1; Materialien zu § 45). Eine von der Patientin benannte Person nennt
§ 43 nicht (anders als § 36 Abs 2 Z 2 Psychologengesetz 2013): `none`.
@key 20012578/p43/abs1
@key 20012578/p43/abs2
@key 20012578/p43/abs3 -/
def auskunft : Empfaenger → Option Wertung
  | .patientin => some .ja
  | .gesetzlicheVertretung g geheimnis => some (if geheimnis then .nein else g.nicht)
  | .kostentraeger w => some w
  | .benanntePerson => none

/-- Ohne Gefährdung des Vertrauensverhältnisses erhält die Vertretung Auskunft, mit Gefährdung nicht. -/
theorem vertretung_nur_ohne_gefaehrdung (g : Wertung) :
    auskunft (.gesetzlicheVertretung g false) = some .ja ↔ g = .nein := by
  cases g <;> decide

/-- Geheimnisse bekommt die Vertretung nie, auch ohne Gefährdung (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem geheimnis_nie (g : Wertung) : auskunft (.gesetzlicheVertretung g true) = some .nein := by rfl

example : auskunft .patientin = some .ja ∧ auskunft .benanntePerson = none
    ∧ auskunft (.kostentraeger .ja) = some .ja ∧ auskunft (.gesetzlicheVertretung .ja false) = some .nein := by decide

/-! ## § 44 Abs 5: Ton- und Bildaufnahmen -/

/-- § 44 Abs 5 Satz 1: Aufnahme nur mit vorheriger schriftlicher Einwilligung der Patientin oder des Patienten.
@key 20012578/p44/abs5/satz1 -/
def aufnahmeZulaessig (vorher schriftlich einwilligung : Bool) : Bool := vorher && schriftlich && einwilligung

/-- Die Einwilligung muss alle drei Merkmale haben (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem aufnahme_einwilligung_gdw (v s e : Bool) : aufnahmeZulaessig v s e = true ↔ v = true ∧ s = true ∧ e = true := by
  cases v <;> cases s <;> cases e <;> decide

/-- § 44 Abs 5 Sätze 2 und 3: Darf die Aufnahme am Tag `tag` noch aufbewahrt werden? Auf Verlangen der Patientin ist sie zu
vernichten; sonst endet die Aufbewahrung spätestens mit der Zehnjahresfrist des Abs 3. `none` vor dem 1. Jänner 2025.
@key 20012578/p44/abs5/satz2
@key 20012578/p44/abs5/satz3 -/
def aufnahmeDarfBleiben (loeschungVerlangt : Bool) (leistungsende tag : Datum) : Option Bool :=
  (PsychThG.Pflichten.aufbewahren leistungsende tag).map (fun b => b && !loeschungVerlangt)

/-- Wird die Löschung verlangt, darf die Aufnahme an keinem Tag bleiben, für den das Modell antwortet. -/
theorem loeschung_beendet (e t : Datum) (b : Bool) (h : aufnahmeDarfBleiben true e t = some b) : b = false := by
  unfold aufnahmeDarfBleiben at h
  cases hp : PsychThG.Pflichten.aufbewahren e t <;> simp_all

example : aufnahmeDarfBleiben false ⟨2025, 6, 30⟩ ⟨2035, 6, 30⟩ = some true := by decide +kernel
example : aufnahmeDarfBleiben false ⟨2025, 6, 30⟩ ⟨2035, 7, 1⟩ = some false := by decide +kernel
example : aufnahmeDarfBleiben true ⟨2025, 6, 30⟩ ⟨2026, 1, 1⟩ = some false := by decide +kernel

end AustrianLawLean.PsychThG.Einwilligung
