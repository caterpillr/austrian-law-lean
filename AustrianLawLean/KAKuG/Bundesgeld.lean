import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Wertung

/-!
# Geld vom Bund für die Spitäler und seine Aufteilung auf die Länder (§§ 55, 57, 57a, 58, 59, 59c KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 55 (`NOR40179637`), § 57 (`NOR40258578`), § 57a (`NOR40241869`), § 58 (`NOR40093970`), § 59 (`NOR40258579`), § 59c (`NOR40150357`).

* **Weg des Geldes:** Der Bund zahlt an die Bundesgesundheitsagentur. Sie verteilt das meiste nach festen Schlüsseln an die neun Landesgesundheitsfonds.
* **Zusätzliches Geld 2024 bis 2028:** 300 Millionen Euro im Jahr für Praxen außerhalb der Spitäler, zusammen rund drei Milliarden für Ambulanzen und Reformen, drei Millionen im Jahr für Medikamente.
* **Unikliniken:** Der Bund ersetzt öffentlichen Spitälern die Mehrkosten, die durch den Unterricht entstehen.
* **Druckmittel:** Verstößt ein Land maßgeblich gegen Pläne oder Vorgaben zu Qualität und Dokumentation, bekommt es einen Teil des Geldes erst, wenn es den Mangel nachweislich angeht.
* **Bundesrecht:** Diese Regeln gelten unmittelbar in ganz Österreich.
* **Seit wann:** §§ 57 und 59 gelten in dieser Fassung seit 1. Jänner 2024, § 57a seit 1. Jänner 2021, § 55 seit 24. Februar 2016, § 59c seit 1. Jänner 2013, § 58 seit 1. Jänner 2008. Frühere Zeiten sind nicht geprüft.

Wer die Verluste eines Spitals trägt, steht in `KAKuG/Finanzierung.lean`. Wofür die Agentur das Geld verwenden darf, steht in `KAKuG/Bundesgesundheitsagentur.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu diesen Paragrafen, dazu „klinischer Mehraufwand“ und „Bundesgesundheitsagentur“ in den Entscheidungstexten. Zu §§ 57a, 58, 59 und 59c war keine einschlägige dabei.

* **VfGH 26. 6. 1991, A 39/85:** Zum Unterricht in § 55 zählt auch die Forschung der Universität. Der Bund muss »die Mehrkosten sowohl der universitären Lehre als auch der universitären Forschung« ersetzen. Anderer Unterricht zählt nicht, etwa die Ausbildung von Krankenpflegepersonal. Forschung zählt nur, soweit sie über das hinausgeht, was in Zentralkrankenanstalten nötig und üblich ist. Es ging um den Betrieb des AKH in Wien (§ 55 Z 2).
* **VfGH 26. 2. 2011, A 13/09:** Das Land kann den Ersatz beim VfGH gegen den Bund einklagen, auch wenn eine eigene Gesellschaft das Spital betreibt. Bund und Land dürfen einen festen Schlüssel vereinbaren. Es ging um Innsbruck.

## Zweifel

* **Verweise ins Leere:** § 57 Abs 4, § 58 und § 59 verweisen auf Anteile nach „§ 57 Abs. 2 Z 1“ oder „Abs. 2 Z 2“. Abs 2 hat heute keine Ziffern mehr. Er regelt etwas anderes, den Ersatz für den entfallenen Kostenbeitrag.
* **Altes Finanzausgleichsgesetz:** § 57 nennt noch das FAG 2017. Inzwischen gilt das FAG 2024 (BGBl. I Nr. 168/2023).
* **Unterricht und Forschung (§ 55):** Bei Errichtung und Betrieb folgt das Modell dem VfGH. Er hat nur über den Betrieb entschieden, Z 1 verwendet dieselben Worte. Für aufgenommene Personen verweist Z 3 auf § 43, und der nennt Unterricht und Forschung getrennt. Wurde jemand nur für die Forschung oder für anderen Unterricht aufgenommen, ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p57/abs1/satz1: Der Bund zahlt für öffentliche und gemeinnützige private Spitäler, allgemeine Beschreibung.
* @nicht-modelliert 10010285/p57/abs1/z1: 0,453115 Prozent bestimmter gemeinsamer Steuern. Wie viel Geld das ist, hängt von den Einnahmen ab.
* @nicht-modelliert 10010285/p57/abs1/z2: Weitere 0,411633 Prozent dieser Steuern.
* @nicht-modelliert 10010285/p57/abs3: Fester Jahresbetrag der Sozialversicherung, ohne Bedingung.
* @nicht-modelliert 10010285/p57/abs4/satz1: Einleitung der Beiträge an die Fonds.
* @nicht-modelliert 10010285/p57/abs4/z1: Der erste Anteil geht ganz an die Fonds.
* @nicht-modelliert 10010285/p57/abs4/z3/satz2: Der Jahresbetrag der Sozialversicherung geht ganz an die Fonds.
* @nicht-modelliert 10010285/p57a/abs1/satz1: Einleitung zum Geld aus dem COVID-19-Fonds.
* @nicht-modelliert 10010285/p57a/abs1/z1: Ausgleich für Mehrausgaben, nur Zweck.
* @nicht-modelliert 10010285/p57a/abs1/z2: Ausgleich für Mindereinnahmen 2020 und 2021, nur Zweck.
* @nicht-modelliert 10010285/p57a/abs3: Bericht der Länder bis 30. Juni 2023, erledigt.
* @nicht-modelliert 10010285/p58/abs1/satz1: Monatliche Vorschüsse des Bundes an die Agentur.
* @nicht-modelliert 10010285/p58/abs1/satz2: Vorläufige Werte nach einer Prognose.
* @nicht-modelliert 10010285/p58/abs1/satz3: Abrechnung nach dem Finanzausgleich.
* @nicht-modelliert 10010285/p58/abs1/satz4: Ausgleich von Unterschieden bei der Abrechnung.
* @nicht-modelliert 10010285/p58/abs2: Zahlungstermine zwischen Bund und Agentur.
* @nicht-modelliert 10010285/p58/abs3: Zahlungstermine der Sozialversicherung.
* @nicht-modelliert 10010285/p58/abs4: Zahlungstermine zwischen Bund und Agentur.
* @nicht-modelliert 10010285/p58/abs5/satz1: Vorschüsse ab 2009.
* @nicht-modelliert 10010285/p58/abs5/satz2: Höhe der Vorschüsse nach einer Prognose.
* @nicht-modelliert 10010285/p58/abs5/satz3: Abrechnung nach dem Finanzausgleich.
* @nicht-modelliert 10010285/p58/abs5/satz4: Ausgleich von Unterschieden bei der Abrechnung.
* @nicht-modelliert 10010285/p59/abs2/satz1: Monatliche Vorschüsse der Agentur an die Fonds.
* @nicht-modelliert 10010285/p59/abs2/satz2: Vorläufige Werte nach einer Prognose.
* @nicht-modelliert 10010285/p59/abs2/satz3: Abrechnung nach dem Finanzausgleich.
* @nicht-modelliert 10010285/p59/abs2/satz4: Ausgleich von Unterschieden bei der Abrechnung.
* @nicht-modelliert 10010285/p59/abs3: Zahlungstermine zwischen Agentur und Fonds.
* @nicht-modelliert 10010285/p59/abs5: Zahlungstermine zwischen Agentur und Fonds.
* @nicht-modelliert 10010285/p59/abs6/satz1: Einleitung der Aufteilung.
* @nicht-modelliert 10010285/p59/abs6/z2/s1: Die Agentur behält diese Beträge ein und verwendet sie für die genannten Zwecke.
* @nicht-modelliert 10010285/p59/abs6/z3: Abzug für Behandlungen im Ausland, Höhe nicht genannt.
* @nicht-modelliert 10010285/p59/abs6/z5: Erträge und nicht verbrauchtes Geld gehen nach demselben Schlüssel an die Fonds.
* @nicht-modelliert 10010285/p59/abs7: Zahlungstermine zwischen Agentur und Fonds.
* @nicht-modelliert 10010285/p59/abs8/satz1: Einleitung der Aufteilung.
* @nicht-modelliert 10010285/p59/abs9: Zahlungstermine zwischen Agentur und Fonds.
* @nicht-modelliert 10010285/p59/abs10/satz1: Vorschüsse ab 2009.
* @nicht-modelliert 10010285/p59/abs10/satz2: Höhe der Vorschüsse nach einer Prognose.
* @nicht-modelliert 10010285/p59/abs10/satz3: Abrechnung nach dem Finanzausgleich.
* @nicht-modelliert 10010285/p59/abs10/satz4: Ausgleich von Unterschieden bei der Abrechnung.
* @nicht-modelliert 10010285/p59/abs11/satz1: Zahlungstermin für das Geld an die Sozialversicherung.
* @nicht-modelliert 10010285/p59/abs11/satz2: Überweisung nach dem Jahresprogramm.
* @nicht-modelliert 10010285/p59/abs13/satz1: Zahlungstermin für das zusätzliche Geld an die Fonds.
* @nicht-modelliert 10010285/p59/abs13/satz2: Überweisung nach dem Jahresprogramm.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 55, 57, 57a, 58, 59, 59c KAKuG: Geld des Bundes für Spitäler, Aufteilung auf die Länder, Mehrkosten der Unikliniken, Zurückhalten bei Verstößen | `zusaetzliches_geld_bis_2028`, `anteile_der_laender`, `mehrkosten_der_uniklinik`, `geld_zurueckhalten`

namespace AustrianLawLean.KAKuG.Bundesgeld

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Unikliniken (§ 55) -/

/-- Welche Kosten das Spital hat. -/
inductive Kosten where
  | errichtungUndAusbau
  | betrieb
  /-- Für jemanden, der zum Unterricht nach § 43 aufgenommen ist: die Pflegegebühr der allgemeinen Klasse oder die tatsächlichen Kosten der Unterbringung. -/
  | personFuerUnterricht
  | andere
  deriving DecidableEq, Repr

/-- Wodurch die Kosten entstehen. -/
inductive Anlass where
  /-- Unterricht für Studenten der Universität. -/
  | lehre
  /-- Forschung der Universität, soweit sie über das Übliche in Zentralkrankenanstalten hinausgeht. -/
  | forschung
  /-- Etwa die Ausbildung von Krankenpflegepersonal. -/
  | andererUnterricht
  deriving DecidableEq, Repr

/-- § 55: Muss der Bund diese Kosten ersetzen? `uniklinik`: Es ist ein öffentliches Spital, das zugleich dem Unterricht einer medizinischen Universität oder Fakultät dient. `dadurchEntstanden`: Die Kosten entstehen gerade durch diesen Anlass. Bei Errichtung und Betrieb zählen Lehre und Forschung, anderer Unterricht nicht (VfGH A 39/85). Bei aufgenommenen Personen ist nur die Lehre sicher erfasst. `nein` heißt nur, dass § 55 keinen Ersatz vorsieht.
    * @key 10010285/p55/t1/satz1
    * @key 10010285/p55/z1
    * @key 10010285/p55/z2
    * @key 10010285/p55/z3 -/
def bundErsetzt (uniklinik : Bool) (k : Kosten) (anlass : Anlass) (dadurchEntstanden : Wertung) : Wertung :=
  if !uniklinik then .nein else match k, anlass with
    | .andere, _ => .nein
    | _, .lehre => dadurchEntstanden
    | .personFuerUnterricht, _ => und .offen dadurchEntstanden
    | _, .forschung => dadurchEntstanden
    | _, .andererUnterricht => .nein

/-- **Mehrkosten der Uniklinik:** Der Bund zahlt, was bei Errichtung und Betrieb durch Lehre und Forschung der Universität zusätzlich anfällt, aber nicht die Ausbildung von Pflegepersonal. Ob er auch für Personen zahlt, die nur für die Forschung aufgenommen sind, ist offen. -/
theorem mehrkosten_der_uniklinik :
    [Kosten.errichtungUndAusbau, .betrieb, .personFuerUnterricht].all (fun k => bundErsetzt true k .lehre .ja == .ja && bundErsetzt true k .lehre .nein == .nein && bundErsetzt false k .lehre .ja == .nein) = true ∧
    [Kosten.errichtungUndAusbau, .betrieb].all (fun k => bundErsetzt true k .forschung .ja == .ja && bundErsetzt true k .forschung .nein == .nein && bundErsetzt true k .andererUnterricht .ja == .nein) = true ∧
    [Anlass.forschung, .andererUnterricht].all (fun a => bundErsetzt true .personFuerUnterricht a .ja == .offen && bundErsetzt true .personFuerUnterricht a .nein == .nein && bundErsetzt false .personFuerUnterricht a .ja == .nein) = true ∧
    [Anlass.lehre, .forschung, .andererUnterricht].all (fun a => bundErsetzt true .andere a .ja == .nein) = true := by decide

/-! ## Zusätzliches Geld 2024 bis 2028 (§ 57 Abs 1a) -/

/-- Wofür das zusätzliche Geld da ist. -/
inductive Zweck where
  /-- Ärzte und Zentren außerhalb der Spitäler. -/
  | niedergelassen
  /-- Spitalsambulanzen und Strukturreformen. -/
  | ambulanzen
  | medikamente
  deriving DecidableEq, Repr

/-- § 57 Abs 1a: Wie viel zusätzliches Geld gibt der Bund in diesem Jahr dafür, in Euro? Außerhalb von 2024 bis 2028 nichts nach diesem Absatz.
    * @key 10010285/p57/abs1a/satz1
    * @key 10010285/p57/abs1a/z1
    * @key 10010285/p57/abs1a/z2/satz1
    * @key 10010285/p57/abs1a/z2/lita
    * @key 10010285/p57/abs1a/z2/litb
    * @key 10010285/p57/abs1a/z2/litc
    * @key 10010285/p57/abs1a/z2/litd
    * @key 10010285/p57/abs1a/z2/lite
    * @key 10010285/p57/abs1a/z3 -/
def zusatzgeld (z : Zweck) (jahr : Nat) : Nat :=
  if jahr < 2024 || 2028 < jahr then 0 else match z with
    | .niedergelassen => 300000000
    | .ambulanzen => match jahr with
      | 2024 => 550000000
      | 2025 => 577500000
      | 2026 => 603500000
      | 2027 => 629400000
      | _ => 656500000
    | .medikamente => 3000000

/-- Die Jahre, für die es das zusätzliche Geld gibt. -/
def laufzeit : List Nat := [2024, 2025, 2026, 2027, 2028]

/-- **Zusätzliches Geld bis 2028:** 1,5 Milliarden Euro für Praxen außerhalb der Spitäler, 3 016,9 Millionen für Ambulanzen und Reformen, 15 Millionen für Medikamente. Das sind genau die Summen, die das Gesetz nennt. -/
theorem zusaetzliches_geld_bis_2028 :
    (laufzeit.map (zusatzgeld .niedergelassen)).sum = 1500000000 ∧ (laufzeit.map (zusatzgeld .ambulanzen)).sum = 3016900000 ∧ (laufzeit.map (zusatzgeld .medikamente)).sum = 15000000 ∧
    laufzeit.map (zusatzgeld .ambulanzen) = [550000000, 577500000, 603500000, 629400000, 656500000] ∧
    [Zweck.niedergelassen, .ambulanzen, .medikamente].all (fun z => zusatzgeld z 2023 == 0 && zusatzgeld z 2029 == 0) = true := by decide

/-! ## Schlüssel für die Länder (§§ 57 Abs 2 und 4, 59) -/

/-- Welcher feste Schlüssel gilt. -/
inductive Schluessel where
  /-- § 59 Abs 1. -/
  | abs1
  /-- § 59 Abs 4. -/
  | abs4
  /-- § 59 Abs 8 Z 2, für die eine Hälfte. Die andere Hälfte geht nach der Einwohnerzahl. -/
  | abs8
  /-- § 59 Abs 12, für das zusätzliche Geld für Ambulanzen und Reformen. -/
  | abs12
  deriving DecidableEq, Repr

/-- § 59: Anteil des Landes in Tausendstel Prozent. 25988 heißt 25,988 Prozent.
    * @key 10010285/p59/abs1
    * @key 10010285/p59/abs4
    * @key 10010285/p59/abs8/z2
    * @key 10010285/p59/abs12 -/
def anteil : Schluessel → Bundesland → Nat
  | .abs1, .burgenland => 2572 | .abs1, .kaernten => 6897 | .abs1, .niederoesterreich => 14451
  | .abs1, .oberoesterreich => 13692 | .abs1, .salzburg => 6429 | .abs1, .steiermark => 12884
  | .abs1, .tirol => 7982 | .abs1, .vorarlberg => 3717 | .abs1, .wien => 31376
  | .abs4, .burgenland => 2559 | .abs4, .kaernten => 6867 | .abs4, .niederoesterreich => 14406
  | .abs4, .oberoesterreich => 13677 | .abs4, .salzburg => 6443 | .abs4, .steiermark => 12869
  | .abs4, .tirol => 8006 | .abs4, .vorarlberg => 3708 | .abs4, .wien => 31465
  | .abs8, .burgenland => 2187 | .abs8, .kaernten => 7544 | .abs8, .niederoesterreich => 16062
  | .abs8, .oberoesterreich => 18348 | .abs8, .salzburg => 6291 | .abs8, .steiermark => 13663
  | .abs8, .tirol => 9371 | .abs8, .vorarlberg => 3498 | .abs8, .wien => 23036
  | .abs12, .burgenland => 2461 | .abs12, .kaernten => 7313 | .abs12, .niederoesterreich => 14500
  | .abs12, .oberoesterreich => 16956 | .abs12, .salzburg => 6438 | .abs12, .steiermark => 14326
  | .abs12, .tirol => 7971 | .abs12, .vorarlberg => 4047 | .abs12, .wien => 25988

/-- Alle neun Länder, in der Reihenfolge des Gesetzes. -/
def laender : List Bundesland := [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- **Vier Schlüssel für die Länder:** Jeder ergibt zusammen genau 100 Prozent. -/
theorem schluessel_ergeben_hundert : [Schluessel.abs1, .abs4, .abs8, .abs12].all (fun s => (laender.map (anteil s)).sum == 100000) = true := by decide

/-- § 59 Abs 12: Wie viel bekommt das Land in diesem Jahr vom zusätzlichen Geld für Ambulanzen und Reformen, in ganzen Euro? -/
def ambulanzgeld (jahr : Nat) (land : Bundesland) : Nat := zusatzgeld .ambulanzen jahr * anteil .abs12 land / 100000

/-- **Anteile der Länder 2026:** Von 603,5 Millionen Euro bekommt Wien rund 156,8 Millionen, das Burgenland rund 14,9 Millionen. -/
theorem anteile_der_laender :
    laender.map (ambulanzgeld 2026) = [14852135, 44133955, 87507500, 102329460, 38853330, 86457410, 48104985, 24423645, 156837580] ∧ (laender.map (ambulanzgeld 2026)).sum = 603500000 := by decide

/-- Die vier Töpfe, in die das zweite Bundesgeld fällt (§ 57 Abs 4 Z 2, 3, 5 und 6). -/
inductive Topf where
  | z2
  | z3
  /-- Von diesem Topf gehen zuerst die Beträge nach § 59 Abs 6 ab. Nur ihn darf die Agentur nach § 59c zurückhalten. -/
  | z5
  | z6
  deriving DecidableEq, Repr

/-- § 57 Abs 4: Anteil des Topfs in Hundertstel Prozent.
    * @key 10010285/p57/abs4/z2
    * @key 10010285/p57/abs4/z3/satz1
    * @key 10010285/p57/abs4/z5
    * @key 10010285/p57/abs4/z6 -/
def topfanteil : Topf → Nat
  | .z2 => 929
  | .z3 => 287
  | .z5 => 4914
  | .z6 => 3870

/-- **Vier Töpfe:** Zusammen sind es genau 100 Prozent, es bleibt nichts übrig. Knapp die Hälfte liegt in dem Topf, den die Agentur zurückhalten darf. -/
theorem vier_toepfe_ergeben_hundert : ([Topf.z2, .z3, .z5, .z6].map topfanteil).sum = 10000 ∧ topfanteil .z5 = 4914 := by decide

/-- § 59 Abs 6 Z 1 und Abs 8 Z 1: Was das Land aus den Töpfen 5 und 6 im Jahr vorweg bekommt, in Euro. Die Beträge aus Topf 5 fließen nur, wenn die Agentur sie nicht nach § 59c zurückhalten muss (§ 59 Abs 7).
    * @key 10010285/p59/abs6/z1/satz1
    * @key 10010285/p59/abs6/z1/lita
    * @key 10010285/p59/abs6/z1/litb
    * @key 10010285/p59/abs6/z1/litc
    * @key 10010285/p59/abs8/z1/satz1
    * @key 10010285/p59/abs8/z1/lita
    * @key 10010285/p59/abs8/z1/litb
    * @key 10010285/p59/abs8/z1/litc
    * @key 10010285/p59/abs8/z1/litd -/
def vorweg : Bundesland → Nat
  | .niederoesterreich => 2000000
  | .oberoesterreich => 3630000 + 2000000
  | .salzburg => 2000000
  | .steiermark => 4360000
  | .tirol => 3630000 + 14000000
  | _ => 0

/-- **Vorweg bezahlt:** Fünf Länder bekommen jedes Jahr zusammen 31,62 Millionen Euro, bevor geteilt wird. Mehr als die Hälfte davon geht an Tirol. 11,62 Millionen kommen aus dem Topf, den die Agentur bei Verstößen zurückhalten muss. -/
theorem vorweg_fuer_fuenf_laender :
    laender.map vorweg = [0, 0, 2000000, 5630000, 2000000, 4360000, 17630000, 0, 0] ∧ (laender.map vorweg).sum = 31620000 := by decide

/-- Wofür die Agentur jedes Jahr Geld einbehält. -/
inductive Einbehalt where
  | transplantationen
  | projekteUndPlanung
  | vorsorge
  | ueberregionaleVorhaben
  | elga
  | digitalisierung
  | gesundheitsreform
  deriving DecidableEq, Repr

/-- § 59 Abs 6 Z 2: Wie viel sie dafür im Jahr einbehält, in Euro. Bei überregionalen Vorhaben kann es mehr werden, wenn Bund, Länder und Sozialversicherung das beschließen. Der Betrag für Projekte gilt ab 2024. Das Geld für ELGA behält sie nur nach Maßgabe von Beschlüssen der Bundes-Zielsteuerungskommission ein.
    * @key 10010285/p59/abs6/z2/satz1
    * @key 10010285/p59/abs6/z2/lita
    * @key 10010285/p59/abs6/z2/litb
    * @key 10010285/p59/abs6/z2/litc
    * @key 10010285/p59/abs6/z2/litd
    * @key 10010285/p59/abs6/z2/lite
    * @key 10010285/p59/abs6/z2/litf
    * @key 10010285/p59/abs6/z2/litg -/
def einbehalten : Einbehalt → Nat
  | .transplantationen => 5000000
  | .projekteUndPlanung => 12500000
  | .vorsorge => 3500000
  | .ueberregionaleVorhaben => 40000000
  | .elga => 3417000
  | .digitalisierung => 17000000
  | .gesundheitsreform => 43000000

/-- **Einbehalten für gemeinsame Aufgaben:** rund 124,4 Millionen Euro im Jahr, wenn auch die 3,4 Millionen für ELGA beschlossen sind, darunter fünf Millionen für Organspenden und Transplantationen. -/
theorem einbehalten_fuer_gemeinsames :
    ([Einbehalt.transplantationen, .projekteUndPlanung, .vorsorge, .ueberregionaleVorhaben, .elga, .digitalisierung, .gesundheitsreform].map einbehalten).sum = 124417000 ∧ einbehalten .transplantationen = 5000000 ∧ einbehalten .vorsorge = 3500000 ∧ einbehalten .ueberregionaleVorhaben = 40000000 := by decide

/-- § 57 Abs 2 und § 59 Abs 6 Z 4: Anteil nach der Einwohnerzahl in Tausendstel Prozent, kaufmännisch gerundet. `gesamt`: Einwohner aller Länder. Für § 57 Abs 2 zählt die Zahl nach dem Finanzausgleichsgesetz, für § 59 die Volkszählung 2001.
    * @key 10010285/p59/abs6/z4 -/
def anteilNachEinwohnern (land gesamt : Nat) : Nat := (2 * land * 100000 + gesamt) / (2 * gesamt)

/-- **Anteil nach Einwohnern:** Drei gleich große Länder bekämen je 33,333 Prozent. Ab der Hälfte wird aufgerundet. -/
theorem anteil_nach_einwohnern : anteilNachEinwohnern 1 3 = 33333 ∧ anteilNachEinwohnern 2 3 = 66667 ∧ anteilNachEinwohnern 1 200000 = 1 ∧ anteilNachEinwohnern 1 200001 = 0 ∧ anteilNachEinwohnern 7 7 = 100000 := by decide

/-- § 57 Abs 2 Satz 1: Fünf Millionen Euro zahlt der Bund im Jahr dafür, dass bestimmte Patienten keinen Kostenbeitrag zahlen (§ 27a Abs 7 KAKuG, § 447f Z 4 ASVG).
    * @key 10010285/p57/abs2/satz1 -/
def ersatzKostenbeitrag : Nat := 5000000

/-- § 57 Abs 2 Satz 2: Wie viel davon bekommt der Fonds des Landes, in ganzen Euro? `land` und `gesamt`: Einwohner nach dem Finanzausgleichsgesetz.
    * @key 10010285/p57/abs2/satz2 -/
def ersatzFuerLand (land gesamt : Nat) : Nat := ersatzKostenbeitrag * anteilNachEinwohnern land gesamt / 100000

/-- **Ersatz für den entfallenen Kostenbeitrag:** Ein Land mit einem Fünftel der Einwohner bekommt eine Million Euro im Jahr. Weil der Anteil gerundet wird, kann die Summe leicht von fünf Millionen abweichen. -/
theorem ersatz_fuer_kostenbeitrag : ersatzFuerLand 1 5 = 1000000 ∧ ersatzFuerLand 1 3 = 1666650 ∧ 3 * ersatzFuerLand 1 3 = ersatzKostenbeitrag - 50 := by decide

/-- § 57a: Einmaliger Ausgleich aus dem COVID-19-Fonds für 2020 und 2021, in Euro.
    * @key 10010285/p57a/abs1/s1/satz1
    * @key 10010285/p57a/abs1/s1/satz2
    * @key 10010285/p57a/abs2 -/
def covidAusgleich : Bundesland → Nat
  | .burgenland => 17702536
  | .kaernten => 53553572
  | .niederoesterreich => 107107144
  | .oberoesterreich => 120000000
  | .salzburg => 55403604
  | .steiermark => 105000000
  | .tirol => 76847407
  | .vorarlberg => 31158442
  | .wien => 183227295

/-- **Ausgleich für die Pandemie:** Die neun Beträge ergeben genau die 750 Millionen Euro im Gesetz. -/
theorem covid_ausgleich_ergibt_750_millionen : (laender.map covidAusgleich).sum = 750000000 := by decide

/-! ## Zurückhalten (§ 59c) -/

/-- § 59c: Muss die Agentur den Anteil des Landes am Topf nach § 57 Abs 4 Z 5 zurückhalten? `verstoss`: Es gibt einen maßgeblichen Verstoß gegen festgelegte Pläne oder gegen Vorgaben zu Qualität oder Dokumentation. `massnahmenGesetzt`: Land oder Fonds haben nachweislich das Nötige getan, um das zu beheben.
    * @key 10010285/p59c/t1 -/
def zurueckhalten (verstoss massnahmenGesetzt : Wertung) : Wertung := und verstoss massnahmenGesetzt.nicht

/-- **Geld zurückhalten:** Es geht nur um maßgebliche Verstöße. Sobald das Land nachweislich gegensteuert, ist wieder zu zahlen. -/
theorem geld_zurueckhalten : zurueckhalten .ja .nein = .ja ∧ zurueckhalten .ja .ja = .nein ∧ zurueckhalten .nein .nein = .nein ∧ zurueckhalten .offen .nein = .offen := by decide

end AustrianLawLean.KAKuG.Bundesgeld
