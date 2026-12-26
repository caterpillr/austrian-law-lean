import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VGG.Mangel

/-!
# Verbrauchergewährleistung: Frist, Vermutung und Verjährung beim Warenkauf (§§ 10, 11, 28, 29 VGG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Verbrauchergewährleistungsgesetz (VGG,
Gesetzesnummer `20011654`) § 10 (`NOR40279639`, seit 1. Oktober 2026), § 11 (`NOR40237872`), § 28 (`NOR40237889`),
§ 29 (`NOR40279642`, seit 30. Juli 2026). § 10 lautete bis 30. September 2026 anders (`NOR40237871`): Abs 2a
(Verlängerung nach Verbesserung) gab es nicht. Nach § 29 Abs 4 gilt die neue Fassung nur für Verträge, die nach dem
30. September 2026 geschlossen werden; bis dahin geschlossene Verträge bleiben bei der alten Fassung. Für Vergleiche
mit dem ABGB: § 924 (`NOR40018129`, sechs Monate Vermutung) und § 933 (`NOR40237220`). Eine kundgemachte Fassung ab
1. Jänner 2027 oder später gibt es für diese Bestimmungen nicht (Stichtag 1. Jänner 2028).

Zitate:
* **§ 10 Abs 1 VGG:** „Der Unternehmer leistet Gewähr für jeden Mangel, der bei Übergabe der Ware vorliegt und
  innerhalb von zwei Jahren nach diesem Zeitpunkt hervorkommt.“
* **§ 10 Abs 2 VGG:** „Wenn bei einer Ware mit digitalen Elementen die digitale Leistung nach dem Vertrag fortlaufend
  über einen bestimmten oder unbestimmten Zeitraum bereitzustellen ist, leistet der Unternehmer auch Gewähr für
  jeden Mangel der digitalen Leistung, der während der Dauer dieser Bereitstellungspflicht auftritt oder hervorkommt,
  im Fall einer Bereitstellungspflicht von weniger als zwei Jahren jedoch für jeden Mangel der digitalen Leistung, der
  innerhalb von zwei Jahren nach Übergabe der Ware auftritt oder hervorkommt.“
* **§ 10 Abs 2a VGG:** „Kommt es nach § 12 Abs. 2 zu einer Verbesserung, um den mangelfreien Zustand der Ware
  herzustellen, so verlängert sich die Gewährleistungsfrist einmal um ein Jahr.“
* **§ 10 Abs 4 VGG:** „Bei gebrauchten Waren kann die Gewährleistungsfrist vertraglich auf ein Jahr verkürzt werden,
  sofern dies im Einzelnen ausgehandelt wird. Bei Kraftfahrzeugen ist eine solche Verkürzung nur dann wirksam, wenn
  seit dem Tag der ersten Zulassung mehr als ein Jahr verstrichen ist.“
* **§ 11 Abs 1 VGG:** „Bei einem Mangel, der innerhalb eines Jahres nach Übergabe der Ware hervorkommt, wird vermutet,
  dass er bereits bei Übergabe vorgelegen ist. Diese Vermutung tritt nicht ein, wenn sie mit der Art der Ware oder des
  Mangels unvereinbar ist.“ **Abs 2:** „Wenn bei einer Ware mit digitalen Elementen die digitale Leistung nach dem
  Vertrag fortlaufend über einen bestimmten oder unbestimmten Zeitraum bereitzustellen ist, so trägt bei Hervorkommen
  eines Mangels während des in § 10 Abs. 2 genannten Zeitraums der Unternehmer die Beweislast dafür, dass die digitale
  Leistung während dieses Zeitraums dem Vertrag entsprochen hat.“
* **§ 28 Abs 1 VGG:** „Die Rechte des Verbrauchers aus der Gewährleistung sowie die Ansprüche aus einer
  Preisminderung oder Vertragsauflösung verjähren drei Monate nach Ablauf der jeweiligen Gewährleistungsfrist.“
  **Abs 2 (Satz 1):** „Bei Rechtsmängeln tritt die Verjährung zwei Jahre nach dem Zeitpunkt ein, zu dem der Mangel dem
  Verbraucher bekannt wird; die zweijährige Frist beginnt aber frühestens mit der Übergabe (§ 10 Abs. 1) oder der
  Bereitstellung (§ 18 Abs. 1).“ **Abs 3:** „Wenn der Verbraucher dem Unternehmer den Mangel innerhalb der
  Verjährungsfrist anzeigt, kann er den Mangel zeitlich unbeschränkt durch Einrede gegen die Entgeltforderung des
  Unternehmers geltend machen.“
* **§ 29 Abs 4 VGG:** „§ 6 Abs. 2 Z 5, § 10 Abs. 2a, § 12 Abs. 2a, § 13 Abs. 1a und 2 sowie § 31 in der Fassung des
  Warenreparaturrichtlinie-Umsetzungsgesetzes, BGBl. I Nr. 60/2026, treten mit 1. Oktober 2026 in Kraft und sind auf
  Verträge anzuwenden, die nach dem 30. September 2026 geschlossen werden.“
* **§ 924 ABGB (zum Vergleich):** „Der Übergeber leistet Gewähr für Mängel, die bei der Übergabe vorhanden sind. Dies
  wird bis zum Beweis des Gegenteils vermutet, wenn der Mangel innerhalb von sechs Monaten nach der Übergabe
  hervorkommt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `python3 tools/ris.py judikatur "VGG §11" --gericht Justiz --text` (und `"VGG §10"`, `"VGG §28"`).
* **OGH RS0124354** (`ECLI:AT:OGH0002:2008:RS0124354`, Normen ABGB § 924; VGG § 11 Abs 1): »§ 924 Satz 2 ABGB berührt in
  keiner Weise die Beweislast für das Vorliegen eines Mangels an sich. Die Beweislast dafür, dass die übergebene Sache
  (beziehungsweise Leistung aus Werkvertrag) überhaupt mangelhaft ist, trägt somit (weiterhin) der Übernehmer der Sache
  (Leistung).« Das Modell folgt dem: Die Vermutung betrifft nur den Zeitpunkt (bei Übergabe vorhanden), nicht den Mangel
  an sich (der Verbraucher muss das Hervorkommen eines Mangels immer zeigen; das Modell kennt keine Beweislage, die ihm
  das erlässt).
Zu § 10 und § 28 VGG kein Rechtssatz.

## Befunde

* **Die Reparatur verlängert die Gewährleistung nur einmal und nur für Verträge ab 1. Oktober 2026
  (`verbesserung_verlaengert_einmalig`, `alter_vertrag_keine_verlaengerung`).** Wer am 30. September 2026 gekauft hat,
  bleibt bei 24 Monaten, wer am 1. Oktober 2026 kauft, hat nach einer Reparatur 36 Monate; eine zweite Reparatur
  ändert daran nichts.
* **Die Vermutungsfrist ist beim Verbrauchervertrag doppelt so lang wie beim Privatkauf
  (`vermutung_vgg_laenger_als_abgb`):** Ein Mangel im 9. Monat nach Übergabe wird beim Händler vermutet, beim Kauf von
  Privat nicht.
* **Verkürzte Frist bei Gebrauchtwagen (`gebrauchtwagen_verkuerzung_nur_nach_einem_jahr`):** Auf ein Jahr verkürzen
  darf man nur im Einzelnen Ausgehandeltes und beim Kfz nur, wenn die Erstzulassung länger als ein Jahr zurückliegt.
* **Verjährung drei Monate nach der Frist (`verjaehrung_nach_frist`, an Beispielen):** Die Rechte verjähren erst drei
  Monate nach dem Ende der Gewährleistungsfrist, an einem freien Tag erst am nächsten Werktag; wer den Mangel angezeigt
  hat, kann ihn danach noch einredeweise geltend machen (`einrede_nach_anzeige`, `verjaehrung_am_freien_tag`).
* **Ausgewiesen:** `verbesserung_verlaengert_einmalig`, `alter_vertrag_keine_verlaengerung`, `verlaengerung_nie_kuerzer`
  und `vermutung_vgg_laenger_als_abgb` entfalten nur `fristMonate` und `vermutungsMonate`; die Rechtsaussage steckt in den
  Definitionen und im Stichtag der Fassung (`fassung`).

## Modellannahmen

* **Monatsrechnung:** Fristen nach Monaten und Jahren enden nach § 902 Abs 2 ABGB (`Grundlagen.Datum.plusMonate`, mit
  Klemmregel). Die drei Monate des § 28 Abs 1 werden an das Ende der Gewährleistungsfrist angehängt (Datum plus
  Monate, zweimal gerechnet), nicht auf den Übergabetag.
* **Freie Tage:** Die Gewährleistungsfrist (§ 10) und die Vermutungsfrist sind Zeiträume, in denen ein Mangel hervorkommen muss;
  eine Handlung hängt nicht am Ende, sie enden am rechnerischen Tag (Lesart; Gegenlesart: auch sie rücken nach § 903 Satz 3
  ABGB). Die Verjährung (§ 28 Abs 1 und 2) endet bei einem freien Tag nach der Regel `r` (Voreinstellung
  `Grundlagen.Fristende.Regel.zivilrecht`, § 903 Satz 3 ABGB und Art 5 EuFrÜb, OGH 1 Ob 55/13i und RS0017550, siehe
  `Grundlagen.Fristende`); am Karfreitag kann das Ende `offen` sein.
* **Kfz-Frist:** „seit dem Tag der ersten Zulassung mehr als ein Jahr verstrichen“: Das Gesetz nennt keinen
  Bezugszeitpunkt (Vertragsabschluss, Übergabe); das Modell nimmt den Vertragsabschluss (Lesart, nicht durch
  Rechtsprechung belegt). Das Modell rechnet mit Tagen: Es muss nach `Datum.plusJahre` der Tag der ersten Zulassung
  plus ein Jahr vor dem Vertragsabschluss liegen. `FAGG.Verbraucherkauf.verkuerzungAuf1JahrZulaessig` rechnet dagegen mit
  einer Zahl von Monaten (`12 < monate`); beide stimmen überein, wenn dort angefangene Monate eingesetzt werden (genau ein
  Jahr = 12, ein Tag mehr = 13). Mit ganzen Monaten (Zulassung 31. Jänner 2026, Vertrag 15. Februar 2027: 12 ganze Monate)
  fiele dort ein Vertrag heraus, den dieses Modul zulässt (`#eval` im Review `reviews/2026-12-09-ap149.md`).
* **Ein Jahr einmal, unabhängig von Zeitpunkt und Teil (Lesart, gestützt auf die Materialien; keine Entscheidung):** § 10 Abs 2a („so verlängert sich die
  Gewährleistungsfrist einmal um ein Jahr“) lässt die Frage offen, was bei mehreren Mängeln oder bei einer Verbesserung eines Teils der Ware gilt. Die Erläuterungen
  zur Regierungsvorlage 530 der Beilagen XXVIII. GP (WaRUG, zu Z 2, § 10 Abs 2a VGG; die Erläuterungen gehören zur Regierungsvorlage, das Gesetz wurde danach
  geändert, BGBl. I Nr. 60/2026) sagen: „Kommen zeitlich versetzt mehrere Mängel hervor, die jeweils durch Verbesserung beseitigt werden, so kommt es nach § 10 Abs. 2a nur zu
  einer einmaligen Verlängerung um ein Jahr. Unabhängig vom Zeitpunkt der Verbesserung wird die Gewährleistungsfrist demnach durch § 10 Abs. 2a auf insgesamt drei Jahre
  verlängert.“ und „Die Verlängerung der Gewährleistungsfrist ist nicht auf den verbesserten Teil der Ware eingeschränkt.“ Das Modell (`fristMonate`: höchstens 12 Monate
  zusätzlich, einerlei wie viele Verbesserungen; `frist_nach_reparatur`, `display_beweislast` im Fall) stimmt damit überein. Die Unterbrechung der Verjährung durch Anerkennung des
  Mangels (§ 1497 ABGB) bleibt daneben bestehen (nicht modelliert). Offen laut den Materialien: ob die Verlängerung nur eintritt, wenn der Verbraucher auch den Austausch hätte wählen
  können („lässt diese Richtlinie offen“).
* **Gewährleistungsfrist bei verkürzter Gebrauchtware:** Die Verlängerung nach Abs 2a addiert sich zu den 12 Monaten
  (Wortlaut: „verlängert sich die Gewährleistungsfrist“; nicht durch Rechtsprechung belegt).

## Nicht modelliert

* Abs 3 (Rechtsmängel bei Übergabe) und Abs 2 der Digitalelemente über die Mindestfrist hinaus; Fristen für
  Tiere und Immobilien (ABGB).
* Der Fristbeginn bei Übergabe: Ort, Verzug der Annahme; ob die Reparatur den Fristablauf hemmt (nach dem Gesetz
  nein, nur § 10 Abs 2a).
* Hemmung und Unterbrechung der Verjährung (`ABGB.VerjaehrungHemmung`), Verjährung bei Rechtsmängeln nur nach Satz 1 des
  § 28 Abs 2 (Satz 2, Bereitstellungszeiträume, fehlt).
* Die Art der Ware, die mit der Vermutung unvereinbar ist (Abs 1 Satz 2): Parameter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 28, 29 VGG, § 924 ABGB (Gewährleistungsfrist in zwei Fassungen, Verlängerung nach Verbesserung, Vermutung, Verjährung), OGH RS0124354 | `verbesserung_verlaengert_einmalig`, `alter_vertrag_keine_verlaengerung`, `verlaengerung_nie_kuerzer`, `vermutung_vgg_laenger_als_abgb`, `gebrauchtwagen_verkuerzung_nur_nach_einem_jahr`, `verjaehrung_nach_frist`, `einrede_nach_anzeige`

namespace AustrianLawLean.VGG.Frist

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (tagNr)

/-- Fassung des VGG, die für einen Vertrag gilt (§ 29 Abs 4 VGG). -/
inductive Fassung where
  /-- Vertrag bis 30. September 2026 geschlossen: § 10 ohne Abs 2a (`NOR40237871`). -/
  | bis30September2026
  /-- Vertrag ab 1. Oktober 2026 geschlossen: § 10 mit Abs 2a (`NOR40279639`). -/
  | ab1Oktober2026
  deriving DecidableEq, Repr

/-- Fassung nach dem Tag des Vertragsabschlusses: ab 1. Oktober 2026 die neue (§ 29 Abs 4 VGG). -/
def fassung (vertragsschluss : Datum) : Fassung :=
  if (Datum.mk 2026 10 1).toTag ≤ vertragsschluss.toTag then .ab1Oktober2026 else .bis30September2026

/-- Gewährleistungsfrist beim Warenkauf in Monaten (§ 10 Abs 1, 2a und 4 VGG). verkuerztGebraucht: Verkürzung
    auf ein Jahr nach Abs 4 ist vereinbart und wirksam (`verkuerzungWirksam`); verbesserungen: Zahl der
    Verbesserungen nach § 12 Abs 2 (nur die erste verlängert, einmal um 12 Monate). -/
def fristMonate (f : Fassung) (verkuerztGebraucht : Bool) (verbesserungen : Nat) : Nat :=
  (if verkuerztGebraucht then 12 else 24) +
    (if f = .ab1Oktober2026 && 0 < verbesserungen then 12 else 0)

/-- § 10 Abs 4: Ist eine Verkürzung der Gewährleistungsfrist auf ein Jahr wirksam? Nur bei gebrauchten Waren, nur wenn
    im Einzelnen ausgehandelt, und bei Kraftfahrzeugen nur, wenn seit dem Tag der ersten Zulassung mehr als ein Jahr
    verstrichen ist (erstzulassung: Tag der ersten Zulassung, `none` bei einer Ware, die kein Kraftfahrzeug ist;
    Modellannahme: verstrichen bis zum Vertragsabschluss). -/
def verkuerzungWirksam (gebraucht ausgehandelt : Bool) (erstzulassung : Option Datum)
    (vertragsschluss : Datum) : Bool :=
  gebraucht && ausgehandelt &&
    (match erstzulassung with
     | none => true
     | some z => decide ((Datum.plusJahre z 1).toTag < vertragsschluss.toTag))

/-- Ende der Gewährleistungsfrist: Tag, der monate Monate nach der Übergabe liegt (§ 902 Abs 2 ABGB). -/
def fristEnde (uebergabe : Datum) (monate : Nat) : Datum := Datum.plusMonate uebergabe monate

/-- Ende der Verjährung nach § 28 Abs 1: drei Monate nach dem Ablauf der Gewährleistungsfrist; fällt es auf einen freien
    Tag, rückt es nach der Regel `r` im Kalender `k`. -/
def verjaehrungEnde (uebergabe : Datum) (monate : Nat) (r : Fristende.Regel := .zivilrecht)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Fristende.Ende :=
  r.ende k (Datum.plusMonate (fristEnde uebergabe monate) 3).toTag

/-- Kommt der Mangel (zum Datum hervorgekommen) innerhalb der Gewährleistungsfrist hervor? -/
def innerhalbFrist (uebergabe : Datum) (monate : Nat) (hervorgekommen : Datum) : Bool :=
  decide (uebergabe.toTag ≤ hervorgekommen.toTag) &&
    decide (hervorgekommen.toTag ≤ (fristEnde uebergabe monate).toTag)

/-- Wer muss was beweisen (§ 11 VGG, § 924 ABGB)? -/
inductive Beweislage where
  /-- Es wird vermutet, dass der Mangel schon bei Übergabe vorlag; der Unternehmer kann das Gegenteil beweisen. -/
  | vermutungBeiUebergabe
  /-- Keine Vermutung: Der Verbraucher beweist, dass der Mangel bei Übergabe vorlag. -/
  | verbraucherBeweist
  /-- § 11 Abs 2: Der Unternehmer beweist, dass die fortlaufende digitale Leistung vertragsgemäß war. -/
  | unternehmerBeweistVertragsmaessigkeit
  deriving DecidableEq, Repr

/-- Vermutungsfrist in Monaten: ein Jahr im Verbrauchergeschäft (§ 11 Abs 1 VGG), sechs Monate sonst (§ 924 ABGB). -/
def vermutungsMonate (verbrauchergeschaeft : Bool) : Nat := if verbrauchergeschaeft then 12 else 6

/-- Beweislage nach § 11 Abs 1 VGG bzw. § 924 ABGB: Die Vermutung gilt, wenn der Mangel höchstens `vermutungsMonate`
    nach der Übergabe hervorkommt, und nicht, wenn sie mit der Art der Ware oder des Mangels unvereinbar ist. -/
def beweislage (verbrauchergeschaeft : Bool) (uebergabe hervorgekommen : Datum) (unvereinbar : Bool) : Beweislage :=
  if !unvereinbar &&
      decide (hervorgekommen.toTag ≤ (Datum.plusMonate uebergabe (vermutungsMonate verbrauchergeschaeft)).toTag) then
    .vermutungBeiUebergabe
  else .verbraucherBeweist

/-- § 11 Abs 1 und 2 VGG für Waren mit digitalen Elementen: Bei einmal oder mehrmals einzeln bereitzustellender
    Leistung gilt die Vermutung für Mängel, die innerhalb eines Jahres nach Übergabe hervorkommen (Abs 1); bei
    fortlaufender Bereitstellung trägt der Unternehmer während des Zeitraums des § 10 Abs 2 die Beweislast (Abs 2).
    Beides sind Zeiträume, in denen etwas hervorkommt, keine Handlungsfristen: Sie enden am gleich bezifferten Tag, auch
    wenn er frei ist. -/
def beweislageDigitalesElement (b : Mangel.Bereitstellung) (uebergabe hervorgekommen : Datum) : Beweislage :=
  match b with
  | .einzeln _ =>
    if Datum.le hervorgekommen (Datum.plusJahre uebergabe 1) then .vermutungBeiUebergabe else .verbraucherBeweist
  | _ =>
    -- Zeitraum des § 10 Abs 2: Dauer der Bereitstellung, mindestens zwei Jahre (wie bei der Aktualisierung)
    if Mangel.aktualisierungspflichtNoch true b uebergabe hervorgekommen then .unternehmerBeweistVertragsmaessigkeit
    else .verbraucherBeweist

/-- § 28 Abs 3: Eine Mangelanzeige innerhalb der Verjährungsfrist erhält die Einrede gegen die Entgeltforderung
    zeitlich unbeschränkt. -/
def einredeMoeglich (anzeige : Datum) (uebergabe : Datum) (monate : Nat) (r : Fristende.Regel := .zivilrecht)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Wertung.Wertung :=
  (verjaehrungEnde uebergabe monate r k).rechtzeitig anzeige.toTag

/-- § 28 Abs 2 Satz 1: Verjährung von Rechtsmängeln zwei Jahre nach Kenntnis, frühestens ab Übergabe; ein Ende an einem
    freien Tag rückt nach der Regel `r`. -/
def rechtsmangelVerjaehrungEnde (kenntnis uebergabe : Datum) (r : Fristende.Regel := .zivilrecht)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Fristende.Ende :=
  r.ende k (Datum.plusJahre (if kenntnis.toTag < uebergabe.toTag then uebergabe else kenntnis) 2).toTag

/-! ## Sätze -/

/-- Befund (§ 10 Abs 2a): Eine Verbesserung verlängert nur einmal, egal wie oft repariert wird, und nur in der
    neuen Fassung. -/
theorem verbesserung_verlaengert_einmalig (k n : Nat) (hk : 0 < k) (hn : 0 < n) :
    fristMonate .ab1Oktober2026 false k = fristMonate .ab1Oktober2026 false n ∧
    fristMonate .ab1Oktober2026 false k = fristMonate .bis30September2026 false 0 + 12 := by
  simp [fristMonate, hk, hn]

/-- Befund (§ 29 Abs 4): Bei Verträgen bis 30. September 2026 gibt es keine Verlängerung nach Reparatur. -/
theorem alter_vertrag_keine_verlaengerung (v : Bool) (n : Nat) :
    fristMonate .bis30September2026 v n = fristMonate .bis30September2026 v 0 := by
  simp [fristMonate]

/-- Befund: Eine Verlängerung verkürzt nie, in beiden Fassungen: die Frist ist mit Verbesserung nie kürzer als ohne. -/
theorem verlaengerung_nie_kuerzer (f : Fassung) (v : Bool) (n : Nat) :
    fristMonate f v 0 ≤ fristMonate f v n := by
  cases f <;> cases hn : n <;> simp [fristMonate]

/-- Befund (§ 11 Abs 1 VGG gegen § 924 ABGB): Die Vermutungsfrist im Verbrauchergeschäft ist genau doppelt so lang. -/
theorem vermutung_vgg_laenger_als_abgb :
    vermutungsMonate true = 2 * vermutungsMonate false ∧
    beweislage true ⟨2027, 1, 10⟩ ⟨2027, 9, 10⟩ false = .vermutungBeiUebergabe ∧
    beweislage false ⟨2027, 1, 10⟩ ⟨2027, 9, 10⟩ false = .verbraucherBeweist := by
  decide

/-- Befund (§ 10 Abs 4): Bei einem Kraftfahrzeug ist die Verkürzung nur wirksam, wenn die Erstzulassung mehr als ein
    Jahr zurückliegt (und ausgehandelt); ohne Aushandeln nie. -/
theorem gebrauchtwagen_verkuerzung_nur_nach_einem_jahr :
    verkuerzungWirksam true true (some ⟨2026, 3, 1⟩) ⟨2027, 3, 1⟩ = false ∧
    verkuerzungWirksam true true (some ⟨2026, 3, 1⟩) ⟨2027, 3, 2⟩ = true ∧
    verkuerzungWirksam true false (some ⟨2020, 3, 1⟩) ⟨2027, 3, 2⟩ = false ∧
    verkuerzungWirksam false true none ⟨2027, 3, 2⟩ = false ∧
    verkuerzungWirksam true true none ⟨2027, 3, 2⟩ = true := by
  decide

/-- Befund (§ 28 Abs 1), an Beispielen (kein allgemeiner Satz; `verjaehrungEnde` hängt drei Monate an `fristEnde`): Übergabe
    am 20. November 2026: Frist bis 20. November 2028, Verjährung bis 20. Februar 2029; bei 36 Monaten bis
    20. Februar 2030. -/
theorem verjaehrung_nach_frist :
    fristEnde ⟨2026, 11, 20⟩ 24 = ⟨2028, 11, 20⟩ ∧
    verjaehrungEnde ⟨2026, 11, 20⟩ 24 = .am (tagNr 2029 2 20) ∧
    verjaehrungEnde ⟨2026, 11, 20⟩ 36 = .am (tagNr 2030 2 20) := by
  decide +kernel

/-- Befund (§ 28 Abs 1, freier Tag): Übergabe am 24. November 2026: Das rechnerische Ende der Verjährung, der 24. Februar 2029,
    ist ein Samstag; die Verjährung endet erst am Montag, 26. Februar. Die Gewährleistungsfrist selbst bleibt am rechnerischen Tag. -/
theorem verjaehrung_am_freien_tag :
    fristEnde ⟨2026, 11, 24⟩ 24 = ⟨2028, 11, 24⟩ ∧
    verjaehrungEnde ⟨2026, 11, 24⟩ 24 = .am (tagNr 2029 2 26) ∧
    einredeMoeglich ⟨2029, 2, 26⟩ ⟨2026, 11, 24⟩ 24 = .ja ∧
    einredeMoeglich ⟨2029, 2, 27⟩ ⟨2026, 11, 24⟩ 24 = .nein ∧
    verjaehrungEnde ⟨2026, 11, 24⟩ 24 .keine = .am (tagNr 2029 2 24) ∧
    rechtsmangelVerjaehrungEnde ⟨2027, 2, 24⟩ ⟨2026, 11, 20⟩ = .am (tagNr 2029 2 26) := by
  decide +kernel

/-- Befund (§ 28 Abs 3): Wer den Mangel am letzten Tag der Verjährungsfrist anzeigt, behält die Einrede; einen Tag
    später nicht. -/
theorem einrede_nach_anzeige :
    einredeMoeglich ⟨2029, 2, 20⟩ ⟨2026, 11, 20⟩ 24 = .ja ∧
    einredeMoeglich ⟨2029, 2, 21⟩ ⟨2026, 11, 20⟩ 24 = .nein := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Fassung: Ein Vertrag vom 30. September 2026 gehört zur alten, einer vom 1. Oktober 2026 zur neuen Fassung. -/
theorem beispiele_fassung :
    fassung ⟨2026, 9, 30⟩ = .bis30September2026 ∧ fassung ⟨2026, 10, 1⟩ = .ab1Oktober2026 := by
  decide

/-- Fristen: 24 Monate, nach Reparatur (neuer Vertrag) 36, verkürzter Gebrauchtkauf 12, verkürzter Kauf nach
    Reparatur 24; die Mangelanzeige am letzten Tag der Frist ist noch rechtzeitig, am Tag danach nicht. -/
theorem beispiele_fristen :
    fristMonate .ab1Oktober2026 false 0 = 24 ∧ fristMonate .ab1Oktober2026 false 1 = 36 ∧
    fristMonate .bis30September2026 false 1 = 24 ∧ fristMonate .ab1Oktober2026 true 0 = 12 ∧
    fristMonate .ab1Oktober2026 true 1 = 24 ∧
    innerhalbFrist ⟨2026, 11, 20⟩ 24 ⟨2028, 11, 20⟩ = true ∧
    innerhalbFrist ⟨2026, 11, 20⟩ 24 ⟨2028, 11, 21⟩ = false := by
  decide

/-- Beweislage: Jeder Konstruktor kommt vor (Mangel nach 5 Monaten: Vermutung; nach 13 Monaten: Verbraucher beweist;
    digitales Element mit Abo: Unternehmer beweist). Unvereinbar mit der Art der Ware (verderbliche Ware): keine
    Vermutung. -/
theorem beispiele_beweislage :
    beweislage true ⟨2027, 1, 10⟩ ⟨2027, 6, 10⟩ false = .vermutungBeiUebergabe ∧
    beweislage true ⟨2027, 1, 10⟩ ⟨2028, 2, 10⟩ false = .verbraucherBeweist ∧
    beweislage true ⟨2027, 1, 10⟩ ⟨2027, 6, 10⟩ true = .verbraucherBeweist ∧
    beweislageDigitalesElement (.fortlaufendBefristet 36) ⟨2027, 1, 10⟩ ⟨2029, 7, 10⟩ = .unternehmerBeweistVertragsmaessigkeit ∧
    beweislageDigitalesElement (.fortlaufendBefristet 36) ⟨2027, 1, 10⟩ ⟨2030, 1, 11⟩ = .verbraucherBeweist ∧
    rechtsmangelVerjaehrungEnde ⟨2026, 11, 1⟩ ⟨2026, 11, 20⟩ = .am (tagNr 2028 11 20) := by
  decide +kernel

/-- § 11 Abs 1 und 2 VGG: Grenztage der digitalen Elemente. Übergabe am 12. 3. 2027: bei einzelner Bereitstellung endet die
    Vermutung mit dem 12. 3. 2028 (ein Sonntag; er verschiebt nichts). Fortlaufend für 36 Monate ab dem 13. 3. 2027: bis
    13. 3. 2030. -/
theorem beweislage_digital_grenzen :
    beweislageDigitalesElement (.einzeln 1) ⟨2027, 3, 12⟩ ⟨2028, 3, 12⟩ = .vermutungBeiUebergabe ∧
    beweislageDigitalesElement (.einzeln 1) ⟨2027, 3, 12⟩ ⟨2028, 3, 13⟩ = .verbraucherBeweist ∧
    beweislageDigitalesElement (.fortlaufendBefristet 36) ⟨2027, 3, 13⟩ ⟨2030, 3, 13⟩ = .unternehmerBeweistVertragsmaessigkeit ∧
    beweislageDigitalesElement (.fortlaufendBefristet 36) ⟨2027, 3, 13⟩ ⟨2030, 3, 14⟩ = .verbraucherBeweist := by
  decide +kernel

/-- § 11 Abs 2 mit § 10 Abs 2 VGG: Bei Waren mit digitalen Elementen dauert der Zeitraum mindestens zwei Jahre, auch wenn die
    fortlaufende Bereitstellung nur für zwölf Monate vereinbart ist. -/
theorem beweislage_digital_mindestens_zwei_jahre :
    beweislageDigitalesElement (.fortlaufendBefristet 12) ⟨2027, 3, 13⟩ ⟨2029, 3, 13⟩ = .unternehmerBeweistVertragsmaessigkeit ∧
    beweislageDigitalesElement (.fortlaufendBefristet 12) ⟨2027, 3, 13⟩ ⟨2029, 3, 14⟩ = .verbraucherBeweist := by
  decide +kernel

end AustrianLawLean.VGG.Frist
