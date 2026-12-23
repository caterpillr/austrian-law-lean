import AustrianLawLean.FinStrG.Zustaendigkeit

/-!
# Finanzstrafbehörden und ihre Zuständigkeit (§§ 58, 59, 61, 62, 64 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 58 `NOR40218773`, § 59 `NOR40218774`, § 61 `NOR40144882`, § 62 `NOR40178608`, § 64 `NOR40218775`. § 60 ist seit 2021 aufgehoben, § 63 seit 2014. Die Wertgrenzen des § 58 Abs 2 lit a stehen in `Zustaendigkeit`.

* **§ 58 Abs 1:** Das Zollamt Österreich ist zuständig „für Finanzvergehen, die bei oder im Zusammenhang mit der Ein-, Aus- oder Durchfuhr von Waren begangen werden sowie für Abgabenhehlerei und Monopolhehlerei“ und für andere Verletzungen von Vorschriften, „deren Handhabung der Zollverwaltung oder ihren Organen obliegt“; „für alle übrigen Finanzvergehen das Amt für Betrugsbekämpfung“.
* **§ 58 Abs 2 lit b:** „Im Fall eines vorausgegangenen vereinfachten Verfahrens (§ 143) ist ein solcher Antrag im Einspruch gegen die Strafverfügung, in den übrigen Fällen bis zum Beginn der mündlichen Verhandlung oder, wenn eine solche gemäß § 125 Abs. 3 nicht stattfindet, bis zur Abgabe der Verzichtserklärung zu stellen.“
* **§ 59:** Für alle Beteiligten und Hehler, „mit Ausnahme jener, die keinen Einspruch gegen die Strafverfügung erhoben haben“, ist ein Spruchsenat berufen, „wenn die Voraussetzungen des § 58 Abs. 2 auch nur hinsichtlich einer dieser Personen zutreffen“.
* **§ 61 Abs 1:** Die Behörde hat „die Strafverfahren wegen aller Taten zu verbinden“; nach Abs 2 kann sie davon absehen, wenn dies „dienlich scheint“.
* **§ 62 Abs 2:** Ein Senat des Bundesfinanzgerichts entscheidet, „wenn die Beschwerde sich gegen ein Erkenntnis oder einen sonstigen Bescheid eines Spruchsenates richtet“ oder der Beschuldigte oder ein Nebenbeteiligter es in der Beschwerde gegen ein Erkenntnis oder einen Bescheid nach § 149 Abs 4 begehrt; sonst ein Richter „als Einzelrichter“ (Abs 3).
* **§ 64 Abs 1:** „Untersuchungshandlungen sind nicht deswegen anfechtbar, weil sie von einer unzuständigen Behörde vorgenommen wurden.“
* **§ 64 Abs 2:** „Der Spruchsenat hat auch dann das Verfahren zu Ende zu führen, wenn sich im Zuge der mündlichen Verhandlung ergibt, daß die im § 58 Abs. 2 umschriebenen Voraussetzungen für seine Entscheidungsbefugnis nicht gegeben sind.“
* **§ 64 Abs 3:** Streiten zwei Senate, führt jener weiter, „der zuerst mit der Sache befasst wurde“.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 58 (VwGH 35, zwanzig gelesen; Justiz 2), § 59 (VwGH 4), § 61 (VwGH 5), § 62 (VwGH 20, fünfzehn gelesen), § 64 (VwGH 9). Volltext »§ 58 Abs. 2 UND Spruchsenat UND Zeitpunkt UND Zuständigkeit« (VwGH 4). Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 95/16/0131:** § 64 Abs 2 heilt auch den Fall, dass der Spruchsenat von Anfang an unzuständig war, »wie eben auch im Falle des Fehlens einer rechtzeitigen Antragstellung«.
* **VwGH 87/14/0134:** Die Behörde ohne Senat hat dagegen »die Grenzen ihrer Zuständigkeit einschränkungslos jederzeit von Amts wegen wahrzunehmen«.
* **VwGH 92/14/0164:** Über die Grenze zum Gericht entscheidet das Gericht, für die Behörden bindend; der Ausspruch des Spruchsenates ist »nur eine verfahrensleitende Anordnung«.
* **VwGH 2008/15/0008:** Die Verbindung ist eine Anordnung, »der kein Bescheidcharakter zukommt«; eine gemeinsame Verhandlung genügt.
* **VwGH Ra 2017/16/0101:** Der Spruchsenat ist »nicht eigene Finanzstrafbehörde«; eine Beschwerde gegen sein Erkenntnis ist bei der Finanzstrafbehörde einzubringen.
* **VwGH 95/16/0287:** Dem Spruchsenat nach § 58 Abs 2 lit b kommt »Tribunalqualität iSd Art 6 MRK« zu.

## Befunde

* **Schmuggel und Steuerhinterziehung im Inland werden nicht zusammengerechnet** (`schmuggel_und_inlandssteuer_getrennt`): Seit 2021 ist für das eine das Zollamt Österreich zuständig, für das andere das Amt für Betrugsbekämpfung. § 53 Abs 1 rechnet nur zusammen, was unter dieselbe Behörde fällt. Das betrifft Issue #42; entschieden ist es nicht, die Issue bleibt offen.
* **Wer nur Einspruch erhebt, verliert den Spruchsenat** (`finstrg_antrag_beispiele`): Nach einer Strafverfügung muss der Antrag im Einspruch selbst stehen.
* **Ein Mitbeschuldigter genügt** (`spruchsenat_fuer_alle`): Hat einer Anspruch auf den Senat, entscheidet er über alle, die keine Strafverfügung hingenommen haben.

## Auslegung

* **§ 59, „dieser Personen“:** Zählt auch, wer die Strafverfügung hingenommen hat? Das Modell bejaht es, weil die Ausnahme nur sagt, für wen kein Senat berufen ist (`spruchsenatFuer`). Gegenlesart: Die Ausgenommenen gehören gar nicht zu ‚diesen Personen‘ (`spruchsenatFuerNurMitEinspruch`, Beispiel in `spruchsenat_lesarten_59`).

## Nicht modelliert

* Dass Untersuchungshandlungen einer unzuständigen Behörde nicht deshalb anfechtbar sind (§ 64 Abs 1): Text oben, keine Funktion.
* Welche Behörde vor 2021 zuständig war (`none`), Amts- und Rechtshilfe (§ 58 Abs 3), Geschäftsverteilung der Behörde.
* Ob ein Finanzvergehen zum Warenverkehr gehört und ob Taten zusammenhängen: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58, 59, 61, 62, 64 FinStrG (Zollamt oder Amt für Betrugsbekämpfung, Spruchsenat, Verbindung, Beschwerde), VwGH 95/16/0131, 92/14/0164 | `schmuggel_und_inlandssteuer_getrennt`, `finstrg_antrag_beispiele`, `spruchsenat_fuer_alle`, `spruchsenat_lesarten_59`, `finstrg_entscheider_beispiele`

namespace AustrianLawLean.FinStrG.Behoerden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open Zustaendigkeit (Organ)

/-! ## Welche Finanzstrafbehörde? (§ 58 Abs 1) -/

/-- Die beiden Finanzstrafbehörden seit 2021. -/
inductive Behoerde where
  | zollamtOesterreich
  | amtFuerBetrugsbekaempfung
  deriving DecidableEq, Repr

/-- Finanzvergehen, wie § 58 Abs 1 lit a und b sie einteilt. -/
inductive Bereich where
  /-- „bei oder im Zusammenhang mit der Ein-, Aus- oder Durchfuhr von Waren“ begangen. -/
  | warenverkehr
  /-- Abgabenhehlerei oder Monopolhehlerei. -/
  | hehlerei
  /-- Sonst Vorschriften verletzt, deren Handhabung der Zollverwaltung oder ihren Organen obliegt. -/
  | andereZollvorschrift
  /-- Alle übrigen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 58 Abs 1 (seit 2021): zuständige Finanzstrafbehörde. Beim Vollrausch (lit c) ist der Bereich des Vergehens einzusetzen, das dem Berauschten nicht zugerechnet wird. `none` vor 2021 (viele örtlich zuständige Finanz- und Zollämter). -/
def behoerde (tag : Datum) (b : Bereich) : Option Behoerde :=
  if !seit .organisation2021 tag then none
  else some (match b with
    | .warenverkehr | .hehlerei | .andereZollvorschrift => .zollamtOesterreich
    | .uebrige => .amtFuerBetrugsbekaempfung)

/-- § 53 Abs 1 und 3 (‚dieselbe Finanzstrafbehörde‘): Fallen alle diese Finanzvergehen nach heutigem Recht unter dieselbe Behörde? -/
def sachlichDieselbe : List Bereich → Bool
  | [] => true
  | b :: bs => bs.all fun c => decide (behoerde Zustaendigkeit.heute c = behoerde Zustaendigkeit.heute b)

/-- Beispiele und Grenztag: Schmuggel, Hehlerei und Hinterziehung; vor 2021 keine Aussage. -/
theorem finstrg_behoerde_beispiele :
    behoerde ⟨2026, 3, 2⟩ .warenverkehr = some .zollamtOesterreich ∧ behoerde ⟨2026, 3, 2⟩ .hehlerei = some .zollamtOesterreich ∧ behoerde ⟨2026, 3, 2⟩ .andereZollvorschrift = some .zollamtOesterreich ∧
    behoerde ⟨2026, 3, 2⟩ .uebrige = some .amtFuerBetrugsbekaempfung ∧ behoerde ⟨2020, 12, 31⟩ .uebrige = none ∧ behoerde ⟨2021, 1, 1⟩ .uebrige = some .amtFuerBetrugsbekaempfung := by
  decide +kernel

/-- **Befund:** Schmuggel und Hinterziehung von Umsatzsteuer im Inland fallen unter verschiedene Behörden; ihre Beträge werden deshalb nach § 53 Abs 1 nicht zusammengerechnet. -/
theorem schmuggel_und_inlandssteuer_getrennt :
    sachlichDieselbe [.warenverkehr, .uebrige] = false ∧ sachlichDieselbe [.warenverkehr, .hehlerei, .andereZollvorschrift] = true ∧ sachlichDieselbe [.uebrige, .uebrige] = true ∧ sachlichDieselbe [] = true ∧
    (let zoll : Zustaendigkeit.Vergehen := { wertCent := 7000000, vorsaetzlich := true, art := .eingangsAusgangsabgaben }
     let ust : Zustaendigkeit.Vergehen := { wertCent := 10000000, vorsaetzlich := true }
     Zustaendigkeit.organ zoll [zoll, ust] (sachlichDieselbe [.warenverkehr, .uebrige]) false = .spruchsenatWertbetrag) := by
  decide +kernel

/-! ## Der Spruchsenat auf Antrag und für alle Beteiligten (§§ 58 Abs 2 lit b, 59) -/

/-- Verfahren, in dem der Antrag auf Entscheidung durch einen Spruchsenat gestellt wird. -/
inductive Verfahrensart where
  /-- Ihm ist eine Strafverfügung vorausgegangen (§ 143). -/
  | nachStrafverfuegung
  /-- Ohne Strafverfügung, mit mündlicher Verhandlung. -/
  | mitVerhandlung
  /-- Ohne Strafverfügung und ohne Verhandlung, weil darauf verzichtet wurde (§ 125 Abs 3). -/
  | ohneVerhandlung
  deriving DecidableEq, Repr

/-- Wann und wo der Antrag gestellt wurde. -/
structure Antrag where
  /-- Er steht im Einspruch gegen die Strafverfügung. -/
  imEinspruch : Bool
  /-- Er ist bis zum Beginn der mündlichen Verhandlung gestellt. -/
  bisVerhandlungsbeginn : Bool
  /-- Er ist bis zur Abgabe der Verzichtserklärung gestellt. -/
  bisVerzicht : Bool
  deriving DecidableEq, Repr

/-- § 58 Abs 2 lit b Satz 2: Ist der Antrag rechtzeitig? Nach einer Strafverfügung zählt nur der Einspruch, in den übrigen Fällen der Beginn der Verhandlung oder, ohne Verhandlung, die Verzichtserklärung. -/
def antragRechtzeitig (art : Verfahrensart) (a : Antrag) : Bool :=
  match art with
  | .nachStrafverfuegung => a.imEinspruch
  | .mitVerhandlung => a.bisVerhandlungsbeginn
  | .ohneVerhandlung => a.bisVerzicht

/-- Beispiele zum Antrag: Derselbe Antrag, vor Beginn der Verhandlung, aber nicht im Einspruch gestellt, ist ohne Strafverfügung rechtzeitig und nach einer Strafverfügung zu spät. -/
theorem finstrg_antrag_beispiele :
    antragRechtzeitig .mitVerhandlung ⟨false, true, false⟩ = true ∧ antragRechtzeitig .nachStrafverfuegung ⟨false, true, true⟩ = false ∧ antragRechtzeitig .nachStrafverfuegung ⟨true, true, false⟩ = true ∧ antragRechtzeitig .mitVerhandlung ⟨false, false, true⟩ = false ∧
    antragRechtzeitig .ohneVerhandlung ⟨false, false, true⟩ = true ∧ antragRechtzeitig .ohneVerhandlung ⟨false, true, false⟩ = false := by
  decide

/-- Eine Person, die an derselben Tat beteiligt war oder deren Beute gehehlt hat (§ 59). -/
structure Beteiligter where
  /-- Wer nach § 58 Abs 2 für sie allein entscheiden würde. -/
  organAllein : Organ
  /-- Gegen sie ist eine Strafverfügung ergangen und sie hat keinen Einspruch erhoben. -/
  ohneEinspruch : Bool
  deriving DecidableEq, Repr

/-- Entscheidet ein Spruchsenat, wegen des Wertbetrags oder auf Antrag? -/
def istSpruchsenat : Organ → Bool
  | .spruchsenatWertbetrag | .spruchsenatAufAntrag => true
  | .gericht | .finanzstrafbehoerde => false

/-- § 59: Entscheidet über die Person `p` ein Spruchsenat? Ja, wenn die Voraussetzungen „auch nur hinsichtlich einer dieser Personen zutreffen“, außer sie hat gegen die Strafverfügung keinen Einspruch erhoben oder gehört selbst vor das Gericht (§ 58 Abs 2: „soweit nicht gerichtliche Zuständigkeit gemäß § 53 gegeben ist“).
    „dieser Personen“ umfasst hier alle, auch jene ohne Einspruch; zur engeren Lesart `spruchsenatFuerNurMitEinspruch`. -/
def spruchsenatFuer (p : Beteiligter) (alle : List Beteiligter) : Bool :=
  !p.ohneEinspruch && decide (p.organAllein ≠ .gericht) && (istSpruchsenat p.organAllein || alle.any fun q => istSpruchsenat q.organAllein)

/-- Engere Lesart zu § 59: Wer die Strafverfügung hingenommen hat, zählt auch für die anderen nicht mehr mit. -/
def spruchsenatFuerNurMitEinspruch (p : Beteiligter) (alle : List Beteiligter) : Bool := spruchsenatFuer p (alle.filter fun q => !q.ohneEinspruch)

/-- Wo sich die Lesarten zu § 59 unterscheiden: Der Mitbeschuldigte mit dem großen Betrag hat keinen Einspruch erhoben. Nach der weiten Lesart kommt der andere trotzdem vor den Senat, nach der engeren nicht. Hat auch jener Einspruch erhoben, sagen beide dasselbe. -/
theorem spruchsenat_lesarten_59 :
    let klein : Beteiligter := ⟨.finanzstrafbehoerde, false⟩
    spruchsenatFuer klein [klein, ⟨.spruchsenatWertbetrag, true⟩] = true ∧ spruchsenatFuerNurMitEinspruch klein [klein, ⟨.spruchsenatWertbetrag, true⟩] = false ∧
    spruchsenatFuer klein [klein, ⟨.spruchsenatWertbetrag, false⟩] = true ∧ spruchsenatFuerNurMitEinspruch klein [klein, ⟨.spruchsenatWertbetrag, false⟩] = true := by
  decide

/-- Beispiel: Ein Beteiligter mit kleinem Betrag kommt vor den Senat, weil der andere einen großen hat; wer die Strafverfügung hinnimmt, nicht, und wer vor das Gericht gehört, auch nicht. -/
theorem spruchsenat_fuer_alle :
    let klein : Beteiligter := ⟨.finanzstrafbehoerde, false⟩
    let gross : Beteiligter := ⟨.spruchsenatWertbetrag, false⟩
    spruchsenatFuer klein [klein] = false ∧ spruchsenatFuer klein [klein, gross] = true ∧ spruchsenatFuer klein [klein, ⟨.spruchsenatAufAntrag, false⟩] = true ∧ spruchsenatFuer gross [gross] = true ∧ spruchsenatFuer gross [] = true ∧
    spruchsenatFuer ⟨.finanzstrafbehoerde, true⟩ [klein, gross] = false ∧ spruchsenatFuer klein [klein, ⟨.gericht, false⟩] = false ∧ spruchsenatFuer ⟨.gericht, false⟩ [gross] = false := by
  decide

/-! ## Verbinden und Trennen (§ 61) -/

/-- § 61: Hat die Finanzstrafbehörde die Verfahren zu verbinden? `zusammenhang`: mehrere Taten eines Täters, mehrere Beteiligte an einer Tat oder sonst ein enger Zusammenhang; `dieselbeBehoerde`: in allen Fällen zuständig. Dient die Trennung der Beschleunigung oder
    kürzerer Haft (`trennungDienlich`), „kann“ sie absehen: Das Ergebnis ist dann `offen` (Ermessen). -/
def verbinden (zusammenhang : Wertung) (dieselbeBehoerde : Bool) (trennungDienlich : Wertung) : Wertung :=
  match Wertung.und zusammenhang (Wertung.ofBool dieselbeBehoerde), trennungDienlich with
  | .ja, .nein => .ja
  | .nein, _ => .nein
  | _, _ => .offen

/-- Beispiele zur Verbindung. -/
theorem verbinden_beispiele :
    verbinden .ja true .nein = .ja ∧ verbinden .ja false .nein = .nein ∧ verbinden .nein true .nein = .nein ∧ verbinden .ja true .ja = .offen ∧ verbinden .offen true .nein = .offen := by
  decide

/-! ## Wenn sich der Spruchsenat für unzuständig hält (§ 64) -/

/-- Was sich in der mündlichen Verhandlung vor dem Spruchsenat ergibt. -/
inductive Verhandlungsergebnis where
  /-- Es bleibt bei der Zuständigkeit. -/
  | bleibt
  /-- Die Voraussetzungen des § 58 Abs 2 fehlen (Betrag zu klein, kein rechtzeitiger Antrag). -/
  | voraussetzungenFehlen
  /-- Das Gericht wäre zuständig. -/
  | gerichtZustaendig
  /-- Ein anderer Senat wäre zuständig. -/
  | andererSenat
  deriving DecidableEq, Repr

/-- § 64 Abs 2: Hat der Spruchsenat trotzdem zu Ende zu führen (`true`) oder seine Nichtzuständigkeit auszusprechen (`false`)? -/
def senatFuehrtZuEnde : Verhandlungsergebnis → Bool
  | .bleibt | .voraussetzungenFehlen => true
  | .gerichtZustaendig | .andererSenat => false

/-- § 64 Abs 3: Zwei Senate streiten über die Zuständigkeit. Es führt weiter, wer „zuerst mit der Sache befasst wurde“ (`true`: der erste). Bei gleichem Tag sagt das Datum nichts aus (`none`). -/
def ersterFuehrtWeiter (befasstErster befasstZweiter : Datum) : Option Bool :=
  if Datum.lt befasstErster befasstZweiter then some true else if Datum.lt befasstZweiter befasstErster then some false else none

/-- Beispiele zu § 64. -/
theorem senat_unzustaendig_beispiele :
    senatFuehrtZuEnde .bleibt = true ∧ senatFuehrtZuEnde .voraussetzungenFehlen = true ∧ senatFuehrtZuEnde .gerichtZustaendig = false ∧ senatFuehrtZuEnde .andererSenat = false ∧
    ersterFuehrtWeiter ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some true ∧ ersterFuehrtWeiter ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ = some false ∧ ersterFuehrtWeiter ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = none := by
  decide +kernel

/-! ## Wer entscheidet über die Beschwerde? (§ 62) -/

/-- Wogegen sich die Beschwerde richtet. -/
inductive Anfechtungsgegenstand where
  /-- Erkenntnis oder sonstiger Bescheid eines Spruchsenates. -/
  | spruchsenat
  /-- Erkenntnis der Finanzstrafbehörde ohne Senat. -/
  | erkenntnisEinzelorgan
  /-- Bescheid nach § 149 Abs 4. -/
  | bescheid149
  /-- Jeder andere Bescheid oder jede andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Entscheider beim Bundesfinanzgericht. -/
inductive Entscheider where
  /-- Senat für Finanzstrafrecht. -/
  | senat
  /-- Der Senatsvorsitzende allein, weil keine mündliche Verhandlung stattfindet (§ 160 Abs 1) und die Parteien dazu Stellung nehmen konnten. -/
  | senatsvorsitzender
  /-- Ein Richter des Senates als Einzelrichter. -/
  | einzelrichter
  deriving DecidableEq, Repr

/-- § 62 (seit 2014): Wer entscheidet? `begehrt`: Der Beschuldigte oder ein Nebenbeteiligter begehrt den Senat in der Beschwerde. `ohneVerhandlung`: Eine Verhandlung findet aus den Gründen des § 160 Abs 1 nicht statt und die Parteien konnten Stellung nehmen
    (seit 29. Dezember 2015). `none` vor 2014 (unabhängiger Finanzsenat). -/
def entscheider (tag : Datum) (a : Anfechtungsgegenstand) (begehrt ohneVerhandlung : Bool) : Option Entscheider :=
  if !seit .bundesfinanzgericht2014 tag then none
  else some (
    if decide (a = .spruchsenat) || (begehrt && decide (a ≠ .andere)) then (if ohneVerhandlung && seit .rueckfall2015 tag then .senatsvorsitzender else .senat)
    else .einzelrichter)

/-- Beispiele und Grenztage zu § 62. -/
theorem finstrg_entscheider_beispiele :
    entscheider ⟨2026, 3, 2⟩ .spruchsenat false false = some .senat ∧ entscheider ⟨2026, 3, 2⟩ .spruchsenat false true = some .senatsvorsitzender ∧ entscheider ⟨2026, 3, 2⟩ .erkenntnisEinzelorgan false false = some .einzelrichter ∧
    entscheider ⟨2026, 3, 2⟩ .erkenntnisEinzelorgan true false = some .senat ∧ entscheider ⟨2026, 3, 2⟩ .bescheid149 true false = some .senat ∧ entscheider ⟨2026, 3, 2⟩ .andere true false = some .einzelrichter ∧
    entscheider ⟨2013, 12, 31⟩ .spruchsenat false false = none ∧ entscheider ⟨2014, 1, 1⟩ .spruchsenat false true = some .senat ∧ entscheider ⟨2015, 12, 28⟩ .spruchsenat false true = some .senat ∧ entscheider ⟨2015, 12, 29⟩ .spruchsenat false true = some .senatsvorsitzender := by
  decide +kernel

end AustrianLawLean.FinStrG.Behoerden
